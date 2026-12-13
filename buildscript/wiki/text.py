"""turns the game's tooltip markup into GitHub markdown"""

import re

COLOR_RE = re.compile(r"\[color=([^\]]*)\](.*?)\[/color\]", re.DOTALL)


def to_markdown(text, inline=False):
	"""inline keeps everything on one line, for table cells"""
	if text is None:
		return ""
	if not isinstance(text, str):
		return str(text)

	text = text.replace("\r", "")
	text = re.sub(r"\[img\].*?\[/img\]", "", text, flags=re.DOTALL)
	text = re.sub(r"\[imgtooltip\].*?\[/imgtooltip\]", "", text, flags=re.DOTALL)
	text = re.sub(r"\[p[^\]]*\]", "\n", text)
	text = text.replace("[/p]", "\n")

	def color(m):
		inner = m.group(2).strip()
		return f"**{inner}**" if inner else ""

	# nested colours are rare, a few passes are enough
	for _ in range(3):
		text = COLOR_RE.sub(color, text)
	text = re.sub(r"\[/?color[^\]]*\]", "", text)
	text = re.sub(r"\[b\](.*?)\[/b\]", r"**\1**", text, flags=re.DOTALL)
	text = re.sub(r"\[i\](.*?)\[/i\]", r"*\1*", text, flags=re.DOTALL)
	text = re.sub(r"\[/?(u|size[^\]]*)\]", "", text)
	text = text.replace("****", "")

	lines = [line.strip() for line in text.split("\n")]
	out = []
	for line in lines:
		if line.startswith("•"):
			line = "- " + line[1:].strip()
		# a lone line break is a new paragraph in game, list items stay together
		if out and out[-1] and line and not (line.startswith("- ") and out[-1].startswith("- ")):
			out.append("")
		out.append(line)
	text = "\n".join(out)
	text = re.sub(r"\n{3,}", "\n\n", text).strip()

	if inline:
		text = text.replace("|", "\\|")
		text = re.sub(r"\n+", "<br>", text)
	return text


MINOR_WORDS = {"of", "the", "and", "in", "on", "at", "to", "for", "a", "an", "with", "or", "by"}


def tokenize_const(name):
	"""the way Legends splits consts, LegendMasterOfPuppets01 -> Legend Master Of Puppets 01"""
	return re.findall(r"[A-Z][a-z]+|[A-Z]+|\d+", name)


def snake(name):
	"""CoupDeGrace -> coup_de_grace, the way Legends names perk scripts after their consts"""
	return "_".join(w.lower() for w in tokenize_const(name))


def title_words(words):
	return " ".join(w.capitalize() if i == 0 or w.lower() not in MINOR_WORDS else w.lower() for i, w in enumerate(words))


def humanize(name, strip=("Legend", "Ssu")):
	"""LegendBattleheart -> Battleheart, perk_legend_back_to_basics -> Back to Basics, like Legends shows names it has no text for"""
	if "_" in name or name.islower():
		words = [w for w in name.split("_") if w]
		for prefix in ("perk", "legend", "ssu", "effect", "trait"):
			if words and words[0] == prefix and len(words) > 1:
				words = words[1:]
		return title_words(words)
	for prefix in strip:
		if name.startswith(prefix) and len(name) > len(prefix):
			name = name[len(prefix):]
	words = tokenize_const(name) or [name]
	return " ".join(w if i == 0 or w.lower() not in MINOR_WORDS else w.lower() for i, w in enumerate(words))


def anchor(title):
	"""the id GitHub gives a heading"""
	slug = title.strip().lower()
	slug = re.sub(r"[^\w\- ]", "", slug)
	return slug.replace(" ", "-")


def number(value):
	if isinstance(value, float):
		return f"{value:g}"
	return str(value)
