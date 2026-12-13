"""
A small reader for the parts of Squirrel the wiki needs: table, array, string and number literals,
references like ::Const.Strings.X and the assignments that hold them. Anything it does not understand
(function bodies, calls, maths) is skipped and read as Unknown, so the scripts never need to be valid for it.
"""

import re
from dataclasses import dataclass, field


@dataclass(frozen=True)
class Ref:
	"""a dotted name such as ::Const.Perks.PerkDefs.SsuFob, without the leading :: or this."""
	path: str

	@property
	def last(self):
		return self.path.rsplit(".", 1)[-1]


@dataclass(frozen=True)
class Unknown:
	text: str = ""


@dataclass
class Call:
	"""a call such as ::new("scripts/...") or clone x; only the name and plain arguments are kept"""
	name: str
	args: list = field(default_factory=list)


TOKEN_RE = re.compile(r"""
	(?P<space>\s+)
	|(?P<comment>//[^\n]*|/\*.*?\*/)
	|(?P<verbatim>@"(?:[^"]|"")*")
	|(?P<string>"(?:\\.|[^"\\])*")
	|(?P<char>'(?:\\.|[^'\\])')
	|(?P<number>0x[0-9a-fA-F]+|\d+\.\d*(?:e[-+]?\d+)?|\.\d+|\d+(?:e[-+]?\d+)?)
	|(?P<name>::|[A-Za-z_]\w*)
	|(?P<op><-|==|!=|<=|>=|&&|\|\||\+\+|--|\+=|-=|\*=|/=|[-+*/%<>=!&|^~?:;,.(){}\[\]@])
""", re.VERBOSE | re.DOTALL)

ESCAPES = {"n": "\n", "t": "\t", "r": "", "\\": "\\", "\"": "\"", "'": "'", "0": ""}


@dataclass
class Token:
	kind: str
	text: str
	pos: int


def tokenize(src):
	tokens = []
	pos = 0
	while pos < len(src):
		m = TOKEN_RE.match(src, pos)
		if m is None:
			pos += 1
			continue
		kind = m.lastgroup
		if kind not in ("space", "comment"):
			tokens.append(Token(kind, m.group(), pos))
		pos = m.end()
	return tokens


def unquote(token):
	text = token.text
	if token.kind == "verbatim":
		return text[2:-1].replace('""', '"')
	body = text[1:-1]
	return re.sub(r"\\(.)", lambda m: ESCAPES.get(m.group(1), m.group(1)), body)


class Parser:
	def __init__(self, tokens, start=0):
		self.t = tokens
		self.i = start

	def peek(self, offset=0):
		j = self.i + offset
		return self.t[j] if j < len(self.t) else Token("eof", "", -1)

	def take(self):
		tok = self.peek()
		self.i += 1
		return tok

	def accept(self, text):
		if self.peek().text == text:
			self.i += 1
			return True
		return False

	def skip_group(self):
		"""skips a bracketed group that starts at the current token"""
		pairs = {"(": ")", "[": "]", "{": "}"}
		opener = self.take().text
		depth = [pairs[opener]]
		while depth and self.peek().kind != "eof":
			text = self.take().text
			if text in pairs:
				depth.append(pairs[text])
			elif text == depth[-1]:
				depth.pop()

	def value(self):
		left = self.primary()
		while self.peek().text in ("+", "-", "*", "/", "%") and self.peek().kind == "op":
			op = self.take().text
			right = self.primary()
			if op == "+" and isinstance(left, str) and isinstance(right, str):
				left = left + right
			elif isinstance(left, (int, float)) and isinstance(right, (int, float)):
				try:
					left = {"+": left + right, "-": left - right, "*": left * right,
							"/": left / right if right else 0, "%": left % right if right else 0}[op]
				except TypeError:
					left = Unknown()
			else:
				left = Unknown()
		# ternaries and comparisons are not worth reading
		if self.peek().text in ("?", "==", "!=", "<", ">", "<=", ">=", "&&", "||"):
			while self.peek().text not in (",", ";", "}", "]", ")") and self.peek().kind != "eof":
				if self.peek().text in ("(", "[", "{"):
					self.skip_group()
				else:
					self.take()
			return Unknown()
		return left

	def primary(self):
		tok = self.peek()
		if tok.text == "-" and tok.kind == "op":
			self.take()
			inner = self.primary()
			return -inner if isinstance(inner, (int, float)) else Unknown()
		if tok.text == "{":
			return self.table()
		if tok.text == "[":
			return self.array()
		if tok.text == "(":
			self.take()
			inner = self.value()
			while self.peek().text != ")" and self.peek().kind != "eof":
				self.take()
			self.accept(")")
			return inner
		if tok.kind in ("string", "verbatim"):
			self.take()
			return unquote(tok)
		if tok.kind == "number":
			self.take()
			text = tok.text
			if text.startswith("0x"):
				return int(text, 16)
			return float(text) if any(c in text for c in ".e") else int(text)
		if tok.kind == "char":
			self.take()
			return unquote(tok)
		if tok.text in ("true", "false"):
			self.take()
			return tok.text == "true"
		if tok.text == "null":
			self.take()
			return None
		if tok.text == "function" or tok.text == "@":
			self.take()
			if self.peek().kind == "name" and self.peek().text != "(":
				self.take()
			if self.peek().text == "(":
				self.skip_group()
			if self.peek().text == "{":
				self.skip_group()
			else:
				self.value()
			return Unknown("function")
		if tok.text == "clone":
			self.take()
			return self.primary()
		if tok.kind == "name":
			return self.reference()
		self.take()
		return Unknown(tok.text)

	def reference(self):
		parts = []
		if self.accept("::"):
			pass
		parts.append(self.take().text)
		while True:
			if self.peek().text == "." and self.peek(1).kind == "name":
				self.take()
				parts.append(self.take().text)
			elif self.peek().text == "[":
				self.skip_group()
				parts.append("[]")
			elif self.peek().text == "(":
				start = self.i
				args = self.arguments()
				name = ".".join(p for p in parts if p not in ("this", "::"))
				return Call(name, args)
			else:
				break
		if parts and parts[0] == "this":
			parts = parts[1:]
		return Ref(".".join(parts))

	def arguments(self):
		args = []
		self.take()
		while self.peek().text != ")" and self.peek().kind != "eof":
			args.append(self.value())
			if not self.accept(","):
				if self.peek().text != ")":
					self.take()
		self.accept(")")
		return args

	def table(self):
		result = {}
		self.take()
		while self.peek().text != "}" and self.peek().kind != "eof":
			tok = self.peek()
			if tok.text in (",", ";"):
				self.take()
				continue
			if tok.text == "function":
				self.take()
				name = self.take().text
				if self.peek().text == "(":
					self.skip_group()
				if self.peek().text == "{":
					self.skip_group()
				result[name] = Unknown("function")
				continue
			if tok.text == "[":
				self.skip_group()
				if self.peek().text in ("=", "<-"):
					self.take()
					self.value()
				continue
			if tok.kind in ("name", "string"):
				key = tok.text if tok.kind == "name" else unquote(tok)
				if self.peek(1).text in ("=", "<-", ":"):
					self.take()
					self.take()
					result[key] = self.value()
					continue
			# anything else, such as a stray expression, is skipped
			if tok.text in ("(", "[", "{"):
				self.skip_group()
			else:
				self.take()
		self.accept("}")
		return result

	def array(self):
		result = []
		self.take()
		while self.peek().text != "]" and self.peek().kind != "eof":
			if self.accept(","):
				continue
			before = self.i
			result.append(self.value())
			if self.i == before:
				self.take()
		self.accept("]")
		return result


def parse_value_at(tokens, index):
	return Parser(tokens, index).value()


ASSIGN_RE = re.compile(r"^[ \t]*(?:this\.|::)?((?:[A-Za-z_]\w*\.)*[A-Za-z_]\w*)\s*(?:<-|=)\s*", re.MULTILINE)


def read_assignments(src, prefix=""):
	"""every top level `name <- value` or `name = value` whose name starts with prefix, as {name: value}"""
	tokens = tokenize(src)
	by_pos = {tok.pos: idx for idx, tok in enumerate(tokens)}
	result = {}
	for m in ASSIGN_RE.finditer(src):
		name = m.group(1)
		if not name.startswith(prefix):
			continue
		idx = by_pos.get(m.end())
		if idx is None:
			continue
		result[name] = parse_value_at(tokens, idx)
	return result


def strip_comments(src):
	return re.sub(r"//[^\n]*|/\*.*?\*/", "", src, flags=re.DOTALL)


def function_body(src, name):
	"""the source of `function name(...) { ... }`, or of a hook `q.name = @(__original) function(...) { ... }`"""
	m = re.search(r"function\s+" + re.escape(name) + r"\s*\(", src)
	if m is None:
		m = re.search(r"\b" + re.escape(name) + r"\s*(?:=|<-)\s*@?\(?[^{]*?function\s*\(", src)
	if m is None:
		return ""
	start = src.find("{", m.end())
	if start < 0:
		return ""
	return src[start:block_end(src, start)]


def block_end(src, start):
	"""index just past the brace that closes the one at start, skipping strings and comments"""
	depth = 0
	for tok in tokenize(src[start:]):
		if tok.text == "{":
			depth += 1
		elif tok.text == "}":
			depth -= 1
			if depth == 0:
				return start + tok.pos + 1
	return len(src)


def member_values(body):
	"""the `this.m.X = value;` assignments of a create() body, read as values"""
	tokens = tokenize(body)
	result = {}
	for idx in range(len(tokens) - 4):
		if tokens[idx].text == "this" and tokens[idx + 1].text == "." and tokens[idx + 2].text == "m" \
				and tokens[idx + 3].text == "." and tokens[idx + 5].text == "=" if idx + 5 < len(tokens) else False:
			result[tokens[idx + 4].text] = parse_value_at(tokens, idx + 6)
	return result
