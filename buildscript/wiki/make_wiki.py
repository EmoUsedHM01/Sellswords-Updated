#!/usr/bin/env python3
"""
usage: python buildscript/wiki/make_wiki.py [--out build/wiki] [--branch main] [--legends ../Legends-public] [--game ../uncompiled_data]
The hand written pages are in buildscript/wiki/pages, {{NAME}} in them is filled in from the mod.
"""

import argparse
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from squirrel import Ref, Call, Unknown, read_assignments, function_body, member_values, strip_comments, block_end, tokenize, parse_value_at, unquote
from text import to_markdown, humanize, anchor, number, snake

ROOT = Path(__file__).resolve().parents[2]
PAGES_DIR = Path(__file__).resolve().parent / "pages"
IMAGES_DIR = Path(__file__).resolve().parent / "images"
REPO = "EmoUsedHM01/Sellswords-Updated"
LEGENDS_REPO = "Battle-Brothers-Legends/Legends-public"
LEGENDS_BRANCH = "development"


def read(path):
	return Path(path).read_text(encoding="utf-8", errors="replace").replace("\r\n", "\n")


def nut_files(*dirs):
	for d in dirs:
		base = ROOT / d
		if base.is_file():
			yield base
			continue
		for path in sorted(base.rglob("*.nut")):
			yield path


class Mod:
	def __init__(self, branch, legends=None, game=None):
		self.branch = branch
		self.game = Path(game) if game and Path(game, "gfx").exists() else None
		self.copied = []
		self.legends_perks = {}
		self.legends_scripts = {}
		self.legends_icons = {}
		self.legends_gfx = self.read_legends_gfx(legends)
		self.legends_published = self.read_legends_published(legends)
		self.legends = Path(legends) if legends and Path(legends).exists() else None
		self.brushes = None
		self.missing = set()
		defs = Path(legends) / "mod_legends/!!config/perks_defs.nut" if legends else None
		if defs and defs.exists():
			for const, d in (read_assignments(read(defs), "Legends.Perk").get("Legends.Perk") or {}).items():
				d = d if isinstance(d, dict) else {}
				name = d.get("Name")
				self.legends_perks[const] = name if isinstance(name, str) else humanize(const)
				script = d.get("Script") if isinstance(d.get("Script"), str) else "perk_" + snake(const)
				self.legends_scripts[script.rsplit("/", 1)[-1]] = const
				icon = d.get("Icon") if isinstance(d.get("Icon"), str) else "ui/perks/" + snake(const) + ".png"
				self.legends_icons[const] = icon
		self.values = {}
		for path in [ROOT / "mod_sellswords/strings.nut", ROOT / "mod_sellswords/hooks/config/strings.nut"]:
			self.values.update(read_assignments(read(path)))
		self.register = read(ROOT / "scripts/!mods_preload/mod_sellswords.nut")
		self.config = {}
		for path in nut_files("mod_sellswords/config", "mod_sellswords/hooks/config"):
			self.config.update(read_assignments(read(path), "Const."))
			self.config.update(read_assignments(read(path), "Legends."))
			self.config.update(read_assignments(read(path), "SSU."))

	# --- lookups

	def lookup(self, path, tables=None):
		"""the value at a dotted path such as SSU.Strings.ssu_polehammer.Name"""
		tables = tables or (self.values, self.config)
		path = path.replace("::", "")
		if path.startswith("this."):
			path = path[5:]
		parts = path.split(".")
		for table in tables:
			for cut in range(len(parts), 0, -1):
				key = ".".join(parts[:cut])
				if key in table:
					value = table[key]
					for part in parts[cut:]:
						if isinstance(value, dict) and part in value:
							value = value[part]
						else:
							value = None
							break
					if value is not None:
						return value
		return None

	def resolve(self, value):
		if isinstance(value, Ref):
			found = self.lookup(value.path)
			return found if found is not None else value
		return value

	def text(self, value, inline=False):
		value = self.resolve(value)
		if isinstance(value, str):
			return to_markdown(value, inline)
		return ""

	def strings(self, key):
		return self.lookup("SSU.Strings." + key) or {}

	@staticmethod
	def read_legends_gfx(legends):
		if not legends or not Path(legends).exists():
			return set()
		base = Path(legends)
		if (base / "gfx/ui").exists():
			return {p.relative_to(base).as_posix() for p in (base / "gfx/ui").rglob("*.png")}
		try:
			listing = subprocess.run(["git", "-C", str(base), "ls-tree", "-r", "--name-only", "HEAD", "--", "gfx/ui"],
									 capture_output=True, text=True, check=True).stdout
			return set(listing.split())
		except (OSError, subprocess.CalledProcessError):
			return set()

	@staticmethod
	def read_legends_published(legends):
		"""the pictures on the Legends branch the wiki links to, None when that can not be told from this checkout"""
		if not legends or not Path(legends).exists():
			return None
		try:
			listing = subprocess.run(["git", "-C", str(legends), "ls-tree", "-r", "--name-only", "origin/" + LEGENDS_BRANCH, "--", "gfx/ui"],
									 capture_output=True, text=True, check=True).stdout
			return set(listing.split()) or None
		except (OSError, subprocess.CalledProcessError):
			return None

	def pull_legends(self, rel):
		"""copies a Legends picture that is not on their published branch yet, so the wiki can show it from here"""
		if self.legends is None or not (self.legends / rel).exists():
			return False
		target = IMAGES_DIR / rel
		target.parent.mkdir(parents=True, exist_ok=True)
		shutil.copy2(self.legends / rel, target)
		self.copied.append(rel)
		return True

	def pull(self, rel):
		if self.game is None or not (self.game / rel).exists():
			return False
		target = IMAGES_DIR / rel
		target.parent.mkdir(parents=True, exist_ok=True)
		shutil.copy2(self.game / rel, target)
		self.copied.append(rel)
		return True

	def read_brushes(self):
		"""sprite id -> (where, file) for every unpacked brush: SSU's own, Legends' and the base game's"""
		found = {}
		roots = [("game", self.game / "unpacked_brushes" if self.game else None),
				 ("legends", self.legends / "unpacked" if self.legends else None),
				 ("ssu", ROOT / "unpacked_brushes")]
		for where, base in roots:
			if base is None or not base.exists():
				continue
			for meta in base.glob("*/metadata.xml"):
				for m in re.finditer(r'<sprite\s[^>]*\bid="([^"]+)"[^>]*\bimg="([^"]+)"', read(meta)):
					found[m.group(1)] = (where, meta.parent / m.group(2).replace("\\", "/"))
		return found

	def brush_image(self, sprite, size=None):
		"""markdown for a brush sprite, such as the one a location shows on the world map"""
		if not sprite:
			return ""
		if self.brushes is None:
			self.brushes = self.read_brushes()
		width = f' width="{size}"' if size else ""
		copy = IMAGES_DIR / "brushes" / (sprite + ".png")
		where, file = self.brushes.get(sprite, (None, None))
		if where == "ssu" and file.exists():
			rel = file.relative_to(ROOT).as_posix()
			return f'<img src="https://raw.githubusercontent.com/{REPO}/{self.branch}/{rel}"{width}/>'
		if file is not None and file.exists() and not copy.exists():
			copy.parent.mkdir(parents=True, exist_ok=True)
			shutil.copy2(file, copy)
			self.copied.append("brushes/" + copy.name)
		if copy.exists():
			return f'<img src="https://raw.githubusercontent.com/{REPO}/{self.branch}/buildscript/wiki/images/brushes/{copy.name}"{width}/>'
		self.missing.add("brush " + sprite)
		return ""

	def text_images(self, text, size=None):
		"""the [img] pictures in a game text, such as the event picture at the top of an origin's description"""
		pics = [self.image(m.group(1).strip().removeprefix("gfx/"), size)
				for m in re.finditer(r"\[img\](.*?)\[/img\]", text or "", re.DOTALL)]
		return [pic for pic in pics if pic]

	def has_image(self, gfx_path):
		rel = "gfx/" + gfx_path.lstrip("/")
		return (ROOT / rel).exists() or (IMAGES_DIR / rel).exists() or rel in self.legends_gfx or self.pull(rel)

	def image(self, gfx_path, size=None):
		"""markdown for a picture in SSU's gfx folder, or in Legends' when SSU uses one of theirs; empty when neither has it"""
		if not gfx_path or not isinstance(gfx_path, str):
			return ""
		rel = "gfx/" + gfx_path.lstrip("/")
		if (ROOT / rel).exists():
			url = f"https://raw.githubusercontent.com/{REPO}/{self.branch}/{rel}"
		elif rel in self.legends_gfx and (self.legends_published is None or rel in self.legends_published):
			url = f"https://raw.githubusercontent.com/{LEGENDS_REPO}/{LEGENDS_BRANCH}/{rel}"
		elif (IMAGES_DIR / rel).exists() or self.pull(rel) or self.pull_legends(rel):
			url = f"https://raw.githubusercontent.com/{REPO}/{self.branch}/buildscript/wiki/images/{rel}"
		else:
			self.missing.add(rel)
			return ""
		width = f' width="{size}"' if size else ""
		return f'<img src="{url}"{width}/>'

	def entity_name(self, const):
		names = self.lookup("SSU.Strings.Entity." + const)
		if isinstance(names, list) and names:
			return names[0]
		if isinstance(names, str):
			return names
		return humanize(const)

	def requirement(self, mod_id):
		m = re.search(re.escape(mod_id) + r"\s*>=\s*([\w.\-]+)", self.register)
		return m.group(1) if m else "?"

	def version(self):
		m = re.search(r'Version\s*=\s*"([^"]+)"', self.register)
		return m.group(1) if m else "?"


# --- perks

class Perks:
	DEF_FILES = ["mod_sellswords/config/ssu_y_perk_defs.nut", "mod_sellswords/config/ssu_necro_perk_defs.nut"]
	# perks still defined for old saves but no longer given out, see todo.txt
	HIDDEN = set()

	def __init__(self, mod):
		self.mod = mod
		self.defs = {}
		self.background_names = {}
		for path in self.DEF_FILES:
			src = read(ROOT / path)
			tokens = tokenize(src)
			for idx, tok in enumerate(tokens):
				if tok.text == "addPerkDefObjects" and tokens[idx + 1].text == "(":
					start = idx + 2
					# the table can also be a local that is handed over: local perks = {...}; addPerkDefObjects(perks)
					if tokens[start].text != "{":
						for i in range(len(tokens) - 3):
							if tokens[i].text == "local" and tokens[i + 1].text == tokens[start].text and tokens[i + 2].text == "=":
								start = i + 3
								break
					table = parse_value_at(tokens, start)
					if isinstance(table, dict):
						self.defs.update({k: v for k, v in table.items() if isinstance(v, dict) and k not in self.HIDDEN})
		# what Legends fills in for a perk that does not say, all named after its const
		for const, d in self.defs.items():
			d.setdefault("Script", "scripts/skills/perks/perk_" + snake(const))
			d.setdefault("Name", Ref("Const.Strings.PerkName." + const))
			d.setdefault("Tooltip", Ref("Const.Strings.PerkDescription." + const))
			d.setdefault("Icon", "ui/perks/" + snake(const) + ".png")
		self.by_script = {d.get("Script", "").rsplit("/", 1)[-1]: const for const, d in self.defs.items()}
		self.trees = self.read_trees()
		self.enemy_users = {}

	def name(self, const):
		if const in self.defs:
			return self.mod.text(self.defs[const].get("Name")) or humanize(const)
		name = self.mod.lookup("Const.Strings.PerkName." + const)
		if isinstance(name, str):
			return name
		return self.mod.legends_perks.get(const) or humanize(const)

	def icon(self, const, size):
		"""the perk's picture, from SSU's definition or the Legends one"""
		path = self.mod.resolve(self.defs[const].get("Icon")) if const in self.defs else self.mod.legends_icons.get(const)
		return self.mod.image(path, size) if isinstance(path, str) else ""

	def name_from_script(self, script):
		script = script.rsplit("/", 1)[-1]
		if script in self.by_script:
			return self.name(self.by_script[script])
		if script in self.mod.legends_scripts:
			return self.name(self.mod.legends_scripts[script])
		return humanize(script)

	def read_trees(self):
		"""perk const -> [(tree name, tier)] for every place SSU puts its perks"""
		placed = {}
		push_re = re.compile(r"::Const\.Perks\.(\w+)\.Tree\[(\d+)\]\.push\(\s*::(?:Const\.Perks\.PerkDefs|Legends\.Perk)\.(\w+)\s*\)")
		special_re = re.compile(r"addSpecialPerk\(\s*[\d.]+\s*,\s*::(?:Const\.Perks\.PerkDefs|Legends\.Perk)\.(\w+)\s*,\s*(\d+)")
		background_re = re.compile(r"setupBackground\(\s*\"scripts/skills/backgrounds/(\w+)\"(.*)")
		for path in nut_files("mod_sellswords/hooks/config", "mod_sellswords/config"):
			src = strip_comments(read(path))
			for tree, tier, perk in push_re.findall(src):
				placed.setdefault(perk, []).append(f"{self.tree_name(tree)} tree, tier {int(tier) + 1}")
			for perk, tier in special_re.findall(src):
				placed.setdefault(perk, []).append(f"a rare special perk group rolled for some characters, tier {tier}")
			for background, rest in background_re.findall(src):
				for perk, level in re.findall(r"def\s*=\s*::Legends\.Perk\.(\w+)\s*,\s*level\s*=\s*(\d+)", rest):
					if perk.startswith("Ssu"):
						placed.setdefault(perk, []).append(f"{humanize(background.replace('_background', ''))} background")
		hook_re = re.compile(r"hook\(\"scripts/skills/(perks|actives)/(\w+)\"")
		for path in nut_files("mod_sellswords/hooks/skills/perks", "mod_sellswords/hooks/skills/actives"):
			src = read(path)
			hook = hook_re.search(src)
			if not hook:
				continue
			source = self.name_from_script(hook.group(2)) if hook.group(1) == "perks" else humanize(hook.group(2).replace("_skill", "")) + " skill"
			for perk, tier in re.findall(r"addPerk\(\s*(?:this\.|::)?Const\.Perks\.PerkDefs\.(\w+)\s*,\s*(\d+)", src):
				placed.setdefault(perk, []).append(f"tier {int(tier) + 1}, added when the character has {source}")
		placed_by_attach = self.read_attached()
		for perk, where in placed_by_attach.items():
			placed.setdefault(perk, []).extend(where)
		for perk, where in placed.items():
			placed[perk] = self.merge_added(where)
		for key, tree in self.own_trees().items():
			for tier, row in enumerate(tree.get("Tree", [])):
				for perk in row if isinstance(row, list) else []:
					if isinstance(perk, Ref):
						placed.setdefault(perk.last, []).append(f"{self.tree_title(key, tree)} tree, tier {tier + 1}")
		return placed

	@staticmethod
	def merge_added(where):
		"""'tier 6, added when the character has X' for several X becomes one line"""
		merged, result = {}, []
		for text in where:
			m = re.match(r"(tier \d+), added when the character has (.*)", text)
			if not m:
				result.append(text)
				continue
			if m.group(1) not in merged:
				merged[m.group(1)] = []
				result.append(m.group(1))
			source = m.group(2).replace(" skill", "")
			if source not in merged[m.group(1)]:
				merged[m.group(1)].append(source)
		out = []
		for text in result:
			if text in merged:
				sources = merged[text]
				listed = sources[0] if len(sources) == 1 else ", ".join(sources[:-1]) + " or " + sources[-1]
				out.append(f"{text}, added to the perk tree when the character gets {listed}")
			else:
				out.append(text)
		return out

	def read_attached(self):
		"""perks character_background.attachPerks adds to any tree that has another perk"""
		src = read(ROOT / "mod_sellswords/hooks/skills/backgrounds/character_background.nut")
		body = function_body(src, "attachPerks")
		result = {}
		labels = []
		for line in body.split("\n"):
			case = re.search(r"case .*?::Legends\.Perk\.(\w+)\s*:", line)
			if case:
				labels.append(case.group(1))
				continue
			push = re.search(r"CustomPerkTree\[(\d+)\]\.push\(\s*::Legends\.Perk\.(\w+)", line)
			if push and labels:
				where = " or ".join(self.name(l) for l in labels)
				result.setdefault(push.group(2), []).append(f"tier {int(push.group(1)) + 1} of any tree with {where}")
			if "continue" in line:
				labels = []
		return result

	def own_trees(self):
		"""the perk trees SSU defines itself"""
		return {k.rsplit(".", 1)[-1]: v for k, v in self.mod.config.items()
				if k.startswith("Const.Perks.") and isinstance(v, dict) and isinstance(v.get("Tree"), list)
				and k.count(".") == 2}

	def tree_title(self, key, tree):
		name = self.mod.resolve(tree.get("Name"))
		return name if isinstance(name, str) else humanize(key.replace("Tree", ""))

	def tree_name(self, key):
		trees = self.own_trees()
		if key in trees:
			return self.tree_title(key, trees[key])
		return humanize(key.replace("ClassTree", "").replace("Tree", "")) + (" (class)" if key.endswith("ClassTree") else "")

	def page(self):
		out = ["Every perk Sellswords Updated adds, and where it can be found. Perks that come from an origin, a background or a "
			   "Sequence are listed on those pages.", ""]
		groups = {"General": [], "Dryad": [], "Necromancer and undead": []}
		for const in self.defs:
			if "Necro" in const:
				groups["Necromancer and undead"].append(const)
			elif "Dryad" in const:
				groups["Dryad"].append(const)
			else:
				groups["General"].append(const)

		out.append("## Contents")
		for group, perks in groups.items():
			out.append(f"- [{group}](#{anchor(group)})")
		out.append("- [Reworked Legends perks](#reworked-legends-perks)")
		out.append("")

		for group, perks in groups.items():
			out.append(f"## {group}")
			out.append("")
			for const in sorted(perks, key=self.name):
				out.extend(self.entry(const))
		out.extend(self.reworked())
		return "\n".join(out)

	def entry(self, const):
		d = self.defs[const]
		icon = self.icon(const, 48)
		out = [f"### {self.name(const)}", ""]
		if icon:
			out += [icon, ""]
		desc = self.mod.text(d.get("Tooltip"))
		if desc:
			out += [desc, ""]
		places = self.trees.get(const, [])
		if places:
			out.append("**Found in:** " + "; ".join(dict.fromkeys(places)))
			out.append("")
		users = list(dict.fromkeys(self.enemy_users.get(const, [])))
		if users:
			out += [("**Used by enemies:** " if places else "**Only used by enemies:** ") + ", ".join(sorted(users)), ""]
		return out

	def reworked(self):
		"""Legends perks whose description SSU replaces, which means SSU changed what they do"""
		table = self.mod.lookup("SSU.Strings.PerkDescriptions") or {}
		out = ["## Reworked Legends perks", "",
			   "These Legends perks work differently in Sellswords Updated.", ""]
		for const in sorted((k for k in table if not k.startswith("Ssu")), key=self.name):
			desc = self.mod.lookup("Const.Strings.PerkDescription." + const)
			if not isinstance(desc, str):
				continue
			out += [f"### {self.name(const)}", ""]
			icon = self.icon(const, 48)
			if icon:
				out += [icon, ""]
			out += [to_markdown(desc), ""]
			places = self.trees.get(const, [])
			if places:
				out += ["**Also found in:** " + "; ".join(dict.fromkeys(places)), ""]
		return out

	def trees_page(self):
		out = ["The perk trees Sellswords Updated adds. SSU perks placed into Legends trees are listed on the [Perks](Perks) page.", ""]
		for key, tree in sorted(self.own_trees().items()):
			# SpecialTrees and UndeadTrees hold other trees, the special perks get their own section below
			if key.endswith("Trees"):
				continue
			title = self.tree_title(key, tree)
			out += [f"## {title}", ""]
			icon = tree.get("Icon")
			if isinstance(icon, str):
				img = self.mod.image("ui/" + icon.replace("ui/", "", 1), 48)
				if img:
					out += [img, ""]
			out += ["| Tier | Perks |", "| --- | --- |"]
			for tier, row in enumerate(tree.get("Tree", [])):
				names = [(self.icon(p.last, 24) + " " + self.name(p.last)).strip() for p in row if isinstance(p, Ref)] if isinstance(row, list) else []
				out.append(f"| {tier + 1} | {'<br>'.join(names) or '-'} |")
			out.append("")
		out.extend(self.specials())
		return "\n".join(out)

	def specials(self):
		"""the perks of ::SSU.SpecialPerks, which a recruit gets in the perk tree for a talent with enough stars"""
		perks = self.mod.lookup("SSU.SpecialPerks")
		if not isinstance(perks, list):
			return []
		stars = self.mod.lookup("SSU.SpecialPerkStars")
		row = self.mod.lookup("SSU.SpecialPerkRow")
		talents = {"Bravery": "Resolve", "MeleeSkill": "Melee Skill", "RangedSkill": "Ranged Skill",
				   "MeleeDefense": "Melee Defense", "RangedDefense": "Ranged Defense"}
		rows = [(p["Perk"].last, p["Attribute"].last) for p in perks
				if isinstance(p, dict) and isinstance(p.get("Perk"), Ref) and isinstance(p.get("Attribute"), Ref)]
		if not rows:
			return []
		out = ["## Special perks", "",
			   "Special perks are not part of a normal perk tree. A character who has {} stars in a talent gets the perk "
			   "of that talent added to tier {} of their perk tree.".format(
				   stars if isinstance(stars, int) else 3, row + 1 if isinstance(row, int) else 7), "",
			   "| Perk | Talent |", "| --- | --- |"]
		for const, talent in sorted(rows, key=lambda r: self.name(r[0])):
			out.append("| {} | {} |".format((self.icon(const, 24) + " " + self.name(const)).strip(), talents.get(talent, talent)))
		out.append("")
		return out


# --- enemies

class Enemies:
	DIRS = ["scripts/entity/tactical"]
	STATS = [("Hitpoints", "HP"), ("ActionPoints", "AP"), ("Bravery", "Resolve"), ("Stamina", "Fatigue"),
			 ("Initiative", "Initiative"), ("MeleeSkill", "Melee Skill"), ("RangedSkill", "Ranged Skill"),
			 ("MeleeDefense", "Melee Defense"), ("RangedDefense", "Ranged Defense")]

	def __init__(self, mod, perks):
		self.mod = mod
		self.perks = perks
		self.list = []
		for path in nut_files(*self.DIRS):
			src = read(path)
			m = re.search(r"this\.m\.Type\s*=\s*(?:this\.|::)?Const\.EntityType\.(\w+)", src)
			const = m.group(1) if m else ""
			# SSU's own enemies, bosses that reuse a Legends type included, but not the player's undead
			# scripts directly in entity/tactical are the Lorekeeper's summons
			if not (const.startswith("Ssu") or path.stem.startswith("ssu_")) or "player" in path.stem or path.parent.name == "tactical":
				continue
			if const.startswith("Ssu"):
				name = self.mod.entity_name(const)
			else:
				name = self.mod.strings(path.stem).get("Name")
				if not isinstance(name, str):
					name = self.mod.resolve(member_values(function_body(src, "create")).get("Name"))
				name = to_markdown(name, True) if isinstance(name, str) else humanize(path.stem)
			actor = re.search(r"setValues\(\s*(?:this\.|::)?Const\.Tactical\.Actor\.(\w+)", src)
			stats = self.mod.lookup("Const.Tactical.Actor." + actor.group(1)) if actor else None
			self.list.append({
				"const": const or path.stem,
				"name": name,
				"stem": path.stem,
				"group": self.group(path),
				"stats": stats if isinstance(stats, dict) else {},
				"perks": self.read_perks(src),
				"drops": sorted(set(re.findall(r"weapons/legendary/(ssu_legendary_\w+)", src))),
			})
		self.drops = {}
		self.perk_users = {}
		for enemy in self.list:
			for _, _, const in enemy["perks"]:
				if const:
					self.perk_users.setdefault(const, []).append(enemy["name"])
		for enemy in self.list:
			for item in enemy["drops"]:
				self.drops.setdefault(item, []).append(enemy["name"])

	@staticmethod
	def group(path):
		stem = path.stem
		if any(k in stem for k in ("necro", "zombie", "skeleton", "ghost", "vampire", "mummy")):
			return "Undead"
		if "dryad" in stem:
			return "Dryads"
		if any(k in stem for k in ("orc", "goblin")):
			return "Greenskins"
		if path.parent.name == "humans" or "barbarian" in stem:
			return "Humans"
		return "Beasts and others"

	def read_perks(self, src):
		body = function_body(src, "onInit") or src
		legendary = []
		for m in re.finditer(r"getCombatDifficulty\(\)\s*==\s*(?:this\.|::)?Const\.Difficulty\.Legendary", body):
			start = body.find("{", m.end())
			if start >= 0:
				legendary.append((start, block_end(body, start)))

		found = []
		for m in re.finditer(r"perks/(perk_\w+)|::Legends\.Perk\.(\w+)", body):
			name = self.perks.name_from_script(m.group(1)) if m.group(1) else self.perks.name(m.group(2))
			const = self.perks.by_script.get(m.group(1)) if m.group(1) else m.group(2)
			is_legendary = any(a <= m.start() < b for a, b in legendary)
			if not any(f[0] == name for f in found):
				found.append((name, is_legendary, const))
		return found

	def page(self):
		out = ["Every enemy Sellswords Updated adds. Stats are the base values before difficulty and day scaling; "
			   "perks marked *Legendary* are only given on Legendary combat difficulty.", ""]
		by_group = {}
		for group in ("Humans", "Greenskins", "Undead", "Dryads", "Beasts and others"):
			members = [e for e in self.list if e["group"] == group]
			if members:
				by_group[group] = members

		out.append("## Contents")
		for group, enemies in by_group.items():
			out.append(f"- [{group}](#{anchor(group)})")
		out.append("")

		for group, enemies in by_group.items():
			out += [f"## {group}", ""]
			counts = {}
			for enemy in enemies:
				counts[enemy["name"]] = counts.get(enemy["name"], 0) + 1
			for enemy in sorted(enemies, key=lambda e: (e["name"], e["stem"])):
				title = enemy["name"]
				if counts[title] > 1:
					title = f"{title} ({humanize(enemy['stem'])})"
				out.extend(self.entry(enemy, title))
		return "\n".join(out)

	def entry(self, enemy, title):
		s = enemy["stats"]
		out = [f"### {title}", ""]
		if s:
			head = [label for key, label in self.STATS if key in s]
			out.append("| " + " | ".join(head + ["Armour (head / body)", "XP"]) + " |")
			out.append("|" + " --- |" * (len(head) + 2))
			armor = s.get("Armor", [])
			armor_text = " / ".join(number(a) for a in armor) if isinstance(armor, list) else "-"
			out.append("| " + " | ".join([number(s[key]) for key, _ in self.STATS if key in s]
										 + [armor_text, number(s.get("XP", "-"))]) + " |")
			out.append("")
		perks = [name for name, legendary, _ in enemy["perks"] if not legendary]
		legendary = [name for name, legendary, _ in enemy["perks"] if legendary]
		if perks:
			out += ["**Perks:** " + ", ".join(perks), ""]
		if legendary:
			out += ["**Legendary:** " + ", ".join(legendary), ""]
		if enemy["drops"]:
			names = [self.mod.text(self.mod.strings(d).get("Name"), True) or humanize(d) for d in enemy["drops"]]
			out += ["**Drops:** " + ", ".join(names), ""]
		return out


# --- items

class Items:
	WEAPON_GROUPS = {"weapons": "Weapons", "named": "Named weapons", "special": "Legendary weapons",
					 "dryad": "Dryad weapons", "greenskins": "Greenskin weapons", "barbarians": "Barbarian weapons"}

	def __init__(self, mod, drops):
		self.mod = mod
		self.drops = drops
		self.references = "\n".join(read(p) for p in nut_files("mod_sellswords", "scripts")
									if "scripts/items/" not in p.as_posix() and p.name != "strings.nut")

	def is_used(self, path):
		return re.search(r"\b" + re.escape(path.stem) + r"\b", self.references) is not None

	def item(self, path):
		src = read(path)
		values = member_values(function_body(src, "create"))
		values = {k: self.mod.resolve(v) for k, v in values.items()}
		values["_skills"] = []
		for m in re.finditer(r"::Legends\.Actives\.grant\(\s*this\s*,\s*::Legends\.Active\.(\w+)|skills/actives/(\w+)\"", src):
			values["_skills"].append(humanize(m.group(1) or m.group(2).replace("_skill", "")))
		values["_stem"] = path.stem
		values["_icon"] = self.find_icon(src, ("IconLarge", "Icon"))
		values["_potential"] = self.potential(src)
		return values

	def find_icon(self, src, fields):
		"""the item's picture under gfx/ui/items. Icons built from the variant, such as "x_0" + this.m.Variant + ".png",
		are tried with the usual variant numbers until one exists"""
		for field in fields:
			for m in re.finditer(r"this\.m\." + field + r"\s*=\s*([^;\n]+)", src):
				pieces = []
				for tok in tokenize(m.group(1)):
					if tok.kind in ("string", "verbatim"):
						pieces.append(unquote(tok))
					elif tok.text != "+" and (not pieces or pieces[-1] is not None):
						pieces.append(None)
				if not any(isinstance(p, str) and p.endswith(".png") for p in pieces):
					continue
				first = None
				# variants picked from a list of names, such as ["archer", "warrior"][this.m.Variant], are tried first
				named = [unquote(t) for t in tokenize(" ".join(re.findall(r"local\s+variant\s*=\s*\[([^\]]*)\]", src))) if t.kind == "string"]
				for filler in named + ["", "01", "1", "00", "0", "02"]:
					path = "ui/items/" + "".join(p if p is not None else filler for p in pieces)
					if filler == "1" or None not in pieces:
						first = first or path
					if self.mod.has_image(path):
						return path
				return first
		return None

	def name_of(self, values, path):
		name = values.get("Name")
		if isinstance(name, str) and name:
			return to_markdown(name, True).replace("**", "")
		# named items roll their names, show them as the named version of the item they are based on
		own = self.mod.strings(path.stem).get("Name")
		if isinstance(own, str) and own:
			return "Named " + to_markdown(own, True)
		if "_named_" in path.stem:
			base = self.mod.strings(path.stem.replace("_named_", "_")).get("Name")
			if isinstance(base, str):
				return "Named " + to_markdown(base, True)
		if values.get("NameList") is not None or "named" in path.stem:
			parts = [part for part in path.stem.split("_") if part not in ("ssu", "named")]
			return "Named " + humanize("_".join(parts))
		return humanize(path.stem)

	@staticmethod
	def potential(src):
		"""the stat ranges a named item rolls, from its m.Potential table"""
		tokens = tokenize(src)
		for idx, tok in enumerate(tokens):
			if tok.text == "Potential" and idx + 2 < len(tokens) and tokens[idx + 1].text == "=" and tokens[idx + 2].text == "{":
				table = parse_value_at(tokens, idx + 2)
				return table if isinstance(table, dict) else {}
		return {}

	@staticmethod
	def stat(values, key, negative=False):
		"""a stat, or for named items the range it rolls in"""
		rolled = values.get("_potential", {}).get(key)
		if isinstance(rolled, dict) and isinstance(rolled.get("min"), (int, float)) and isinstance(rolled.get("max"), (int, float)):
			low, high = sorted((rolled["min"], rolled["max"]))
			if negative:
				low, high = -high, -low
			return number(low) if low == high else f"{number(low)} to {number(high)}"
		value = values.get(key)
		return number(value) if isinstance(value, (int, float)) else "-"

	def weapons_page(self):
		out = ["Every weapon Sellswords Updated adds. Named weapons roll better stats than listed here, "
			   "legendary weapons are dropped by the bosses of the [Legendary Locations](Legendary-Locations) and other unique enemies.", ""]
		groups = {}
		for path in nut_files("scripts/items/weapons"):
			key = path.parent.name
			groups.setdefault(self.WEAPON_GROUPS.get(key, humanize(key)), []).append(path)

		out.append("## Contents")
		for group in groups:
			out.append(f"- [{group}](#{anchor(group)})")
		out.append("")

		for group, paths in groups.items():
			out += [f"## {group}", ""]
			rows = []
			for path in paths:
				if not self.is_used(path):
					continue
				v = self.item(path)
				rows.append((self.name_of(v, path), v, path))
			for name, v, path in sorted(rows, key=lambda r: r[0]):
				out.extend(self.weapon_entry(name, v))
		return "\n".join(out)

	def weapon_entry(self, name, v):
		out = [f"### {name}", ""]
		img = self.mod.image(v["_icon"])
		if img:
			out += [img, ""]
		if isinstance(v.get("Description"), str):
			out += [to_markdown(v["Description"]), ""]
		stats = []
		if isinstance(v.get("Categories"), str):
			stats.append(("Type", v["Categories"]))
		if isinstance(v.get("RegularDamage"), (int, float)):
			stats.append(("Damage", f"{number(v['RegularDamage'])} - {number(v.get('RegularDamageMax', '?'))}"))
		if isinstance(v.get("ArmorDamageMult"), (int, float)):
			stats.append(("Effective against armour", f"{round(v['ArmorDamageMult'] * 100)}%"))
		if isinstance(v.get("DirectDamageMult"), (int, float)):
			stats.append(("Ignores armour", f"{round(v['DirectDamageMult'] * 100)}%"))
		if isinstance(v.get("ShieldDamage"), (int, float)) and v["ShieldDamage"]:
			stats.append(("Shield damage", number(v["ShieldDamage"])))
		if isinstance(v.get("ChanceToHitHead"), (int, float)) and v["ChanceToHitHead"]:
			stats.append(("Chance to hit head", f"+{number(v['ChanceToHitHead'])}%"))
		if isinstance(v.get("RangeMax"), (int, float)) and v["RangeMax"] > 1:
			stats.append(("Range", number(v["RangeMax"])))
		if isinstance(v.get("AmmoMax"), (int, float)) and v["AmmoMax"]:
			stats.append(("Ammo", number(v["AmmoMax"])))
		if isinstance(v.get("ConditionMax"), (int, float)):
			stats.append(("Durability", number(v["ConditionMax"])))
		if isinstance(v.get("StaminaModifier"), (int, float)):
			stats.append(("Weight", number(v["StaminaModifier"])))
		if isinstance(v.get("Value"), (int, float)):
			stats.append(("Value", number(v["Value"])))
		if v["_skills"]:
			stats.append(("Skills", ", ".join(dict.fromkeys(v["_skills"]))))
		if v["_stem"] in self.drops:
			stats.append(("Dropped by", ", ".join(dict.fromkeys(self.drops[v["_stem"]]))))
		if stats:
			out += ["| | |", "| --- | --- |"] + [f"| {k} | {val} |" for k, val in stats] + [""]
		return out

	def armor_page(self):
		out = ["The armour, helmets and armour layers Sellswords Updated adds.", ""]
		sections = [
			("Body armour", ["scripts/items/armor"]),
			("Armour layers", ["scripts/items/legend_armor"]),
			("Helmets", ["scripts/items/helmets"]),
			("Helmet layers", ["scripts/items/legend_helmets"]),
			("Shields", ["scripts/items/shields"]),
		]
		out.append("## Contents")
		for title, _ in sections:
			out.append(f"- [{title}](#{anchor(title)})")
		out.append("")
		for title, dirs in sections:
			if not all((ROOT / d).exists() for d in dirs):
				continue
			rows = []
			for path in nut_files(*dirs):
				if not self.is_used(path):
					continue
				v = self.item(path)
				if not isinstance(v.get("Name"), str) and v.get("NameList") is None:
					continue
				rows.append(v | {"_name": self.name_of(v, path), "_part": path.parent.name})
			if not rows:
				continue
			out += [f"## {title}", "", "| | Name | Slot | Durability | Weight | Vision | Value |", "| --- | --- | --- | --- | --- | --- | --- |"]
			for v in sorted(rows, key=lambda r: (r["_part"], r["_name"])):
				out.append("| {} | {} | {} | {} | {} | {} | {} |".format(
					self.mod.image(v["_icon"], 48), v["_name"], humanize(v["_part"]).replace("Armor", "Armour"),
					self.stat(v, "ConditionMax") if "Condition" not in v["_potential"] else self.stat(v, "Condition"),
					self.stat(v, "StaminaModifier", negative="StaminaModifier" in v["_potential"]),
					self.stat(v, "Vision", negative="Vision" in v["_potential"]),
					number(v.get("Value", "-")) if isinstance(v.get("Value"), (int, float)) else "-"))
			out.append("")
		return "\n".join(out)


# --- legendary locations

class Locations:
	def __init__(self, mod, enemies):
		self.mod = mod
		self.enemies = {e["const"]: e["name"] for e in enemies.list}
		self.troops = {k.rsplit(".", 1)[-1]: v for k, v in mod.config.items() if k.startswith("Const.World.Spawn.Troops.")}

	def troop_name(self, troop):
		d = self.troops.get(troop)
		if isinstance(d, dict) and isinstance(d.get("ID"), Ref):
			return self.mod.entity_name(d["ID"].last)
		return self.mod.entity_name(troop)

	def defenders(self, src):
		"""troop -> count for each addTroop in onSpawned, multiplied by the for loops around it"""
		body = function_body(src, "onSpawned") or src
		loops = []
		for m in re.finditer(r"for\s*\(\s*local\s+\w+\s*=\s*0\s*;\s*\w+\s*<\s*(\d+)", body):
			start = body.find("{", m.end())
			if start >= 0:
				loops.append((start, block_end(body, start), int(m.group(1))))
		merged = {}
		for m in re.finditer(r"Troops\.(\w+)", body):
			count = 1
			for start, end, n in loops:
				if start <= m.start() < end:
					count *= n
			name = self.troop_name(m.group(1))
			merged[name] = merged.get(name, 0) + count
		return merged

	def loot(self, src):
		items = []
		body = function_body(src, "onDropLootForPlayer")
		for path in re.findall(r"\"(?:scripts/items/)?([\w/]+_item|[\w/]*legendary/\w+|[\w/]+/\w+)\"", body):
			stem = path.rsplit("/", 1)[-1]
			name = self.mod.lookup("SSU.Strings." + stem + ".Name")
			items.append(to_markdown(name, True) if isinstance(name, str) else humanize(re.sub(r"_item$", "", stem)))
		return list(dict.fromkeys(items))

	def page(self):
		out = ["The legendary locations Sellswords Updated adds. Each one appears once per campaign, far from any settlement.", ""]
		legendary = {k.rsplit(".", 1)[-1]: v for k, v in self.mod.config.items()
					 if k.startswith("Legends.World.LegendaryLocations.") and isinstance(v, dict) and "Script" in v}
		scripts = {v["Script"]: k for k, v in legendary.items()}
		others = [p for p in nut_files("scripts/entity/world/locations")
				  if "scripts/entity/world/locations/" + p.stem not in scripts]

		for key, d in legendary.items():
			out.extend(self.entry(ROOT / (d["Script"] + ".nut"), d))
		if others:
			out += ["## Other locations", ""]
			for path in others:
				out.extend(self.entry(path, None, level="###"))
		return "\n".join(out)

	def entry(self, path, d, level="##"):
		if not path.exists():
			return []
		src = read(path)
		s = self.mod.strings(path.stem)
		name = s.get("Name") if isinstance(s.get("Name"), str) else humanize(path.stem.replace("_location", ""))
		name = re.sub(r"\{\d+\}", "Rival Company", name)
		out = [f"{level} {to_markdown(name, True)}", ""]
		brush = re.search(r'addSprite\(\s*"body"\s*\)[\s\S]*?setBrush\(\s*"(\w+)"', src)
		art = self.mod.brush_image(brush.group(1)) if brush else ""
		if art:
			out += [art, ""]
		desc = s.get("Text") or s.get("Description")
		if isinstance(desc, str):
			out += [f"*{to_markdown(desc, True)}*", ""]
		if d:
			terrain = [t.last for t in d.get("AllowedTerrainTypes", []) if isinstance(t, Ref)]
			if terrain:
				out += ["**Terrain:** " + ", ".join(humanize(t) for t in terrain), ""]
			if isinstance(d.get("MinDistToSettlements"), int):
				out += [f"**Distance from settlements:** at least {d['MinDistToSettlements']} tiles", ""]
		troops = self.defenders(src)
		if troops:
			out += ["**Defenders:**", ""] + [f"- {count} x {name}" for name, count in troops.items()] + [""]
		loot = self.loot(src)
		if loot:
			out += ["**Loot:** " + ", ".join(loot), ""]
		return out


# --- sequences

class Sequences:
	def __init__(self, mod):
		self.mod = mod
		self.defs = mod.lookup("SSU.Sequences") or {}
		self.potions = {}
		for path in nut_files("scripts/items/misc/anatomist"):
			v = member_values(function_body(read(path), "create"))
			seq = v.get("Sequence")
			if isinstance(seq, str) and seq:
				name = self.mod.resolve(v.get("Name"))
				strain = name.split("Strain - ", 1)[-1].strip() if isinstance(name, str) and "Strain - " in name else humanize(path.stem.replace("_sequence_item", ""))
				icon = v.get("Icon")
				self.potions.setdefault(seq, []).append({
					"icon": "ui/items/" + icon if isinstance(icon, str) and icon else None,
					"stem": path.stem,
					"name": strain,
					"strong": v.get("IsStrong") is True,
					"value": v.get("Value"),
				})
		self.sources = self.read_sources()
		self.shop = self.read_shop()

	def read_sources(self):
		"""potion script stem -> [(enemy, chance)] from the onDeath hooks"""
		sources = {}
		hook_re = re.compile(r"hook\(\"scripts/entity/tactical/(?:enemies/)?(\w+)\"")
		for path in nut_files("mod_sellswords/hooks/entity/tactical"):
			src = read(path)
			hook = hook_re.search(src)
			body = function_body(src, "onDeath")
			chance = re.search(r"local\s+chance\s*=\s*([\d.]+)", body)
			item = re.search(r"anatomist/(\w+_sequence_item)", body)
			if hook and chance and item:
				enemy = humanize(hook.group(1))
				sources.setdefault(item.group(1), []).append((enemy, float(chance.group(1))))
		return sources

	def read_shop(self):
		src = read(ROOT / "mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut") \
			if (ROOT / "mod_sellswords/hooks/entity/world/settlements/buildings/alchemist_building.nut").exists() else ""
		return set(re.findall(r"anatomist/(\w+_sequence_item)", src))

	def page(self):
		static = PAGES_DIR / "_sequences_intro.md"
		out = [read(static).strip(), ""] if static.exists() else []
		out += ["## Contents"]
		names = {}
		for key in self.defs:
			effect = self.mod.strings(f"ssu_sequence_{key}_effect")
			names[key] = to_markdown(effect.get("Name"), True) if isinstance(effect.get("Name"), str) else humanize(key)
			out.append(f"- [{names[key]}](#{anchor(names[key])})")
		out += ["- [Where to find strains](#where-to-find-strains)", ""]

		for key in self.defs:
			effect = self.mod.strings(f"ssu_sequence_{key}_effect")
			out += [f"## {names[key]}", ""]
			if isinstance(effect.get("Description"), str):
				out += [f"*{to_markdown(effect['Description'], True)}*", ""]
			for label, field in (("Strain", "Weak"), ("Stronger strain, on top of the above", "Strong")):
				lines = effect.get(field)
				if isinstance(lines, list) and lines:
					out += [f"**{label}:**", ""]
					for line in lines:
						if isinstance(line, str):
							out.append("- " + to_markdown(line, True))
					out.append("")
			potions = sorted(self.potions.get(key, []), key=lambda p: p["strong"])
			if potions:
				out += ["**Strains:**", ""]
				for p in potions:
					out.append(f"- {self.mod.image(p['icon'], 32)} {p['name']}{' (stronger)' if p['strong'] else ''}".replace("-  ", "- "))
				out.append("")

		out += ["## Where to find strains", "",
				"The chance is per kill and is multiplied by the number of Anatomists in the company (doubled again for the Anatomists origin).", "",
				"| Strain | Dropped by | Chance | Sold by alchemists |", "| --- | --- | --- | --- |"]
		for key in self.defs:
			for p in sorted(self.potions.get(key, []), key=lambda p: p["strong"]):
				drops = self.sources.get(p["stem"], [])
				dropped = "<br>".join(f"{enemy}" for enemy, _ in drops) or "-"
				chances = "<br>".join(f"{number(chance)}%" for _, chance in drops) or "-"
				out.append(f"| {self.mod.image(p['icon'], 32)} {names[key].replace('Sequence: ', '')} - {p['name']} | {dropped} | {chances} | {'Yes' if p['stem'] in self.shop else 'No'} |")
		out.append("")
		return "\n".join(out)


# --- origins and settings

def origins_page(mod):
	out = ["The origins Sellswords Updated adds.", ""]
	for path in nut_files("scripts/scenarios/world"):
		s = mod.strings(path.stem)
		if not isinstance(s.get("Name"), str):
			continue
		out += [f"## {to_markdown(s['Name'], True)}", ""]
		desc = s.get("Description")
		if not isinstance(desc, str):
			# some origins build their description in create(), from a format() string
			created = member_values(function_body(read(path), "create")).get("Description")
			if isinstance(created, Call) and created.args and isinstance(created.args[0], str):
				desc = created.args[0].replace("%s", "the perk picked in [Mod Settings](Mod-Settings)").replace("%%", "%")
		if isinstance(desc, str):
			out += [pic + "\n" for pic in mod.text_images(desc)]
			out += [to_markdown(desc), ""]
	hooked = []
	for path in nut_files("mod_sellswords/hooks/scenarios/world"):
		s = mod.strings(path.stem)
		if isinstance(s, dict) and s:
			hooked.append((path.stem, s))
	if hooked:
		out += ["## Changes to Legends origins", ""]
		for stem, s in hooked:
			name = humanize(stem.replace("_scenario", ""))
			desc = s.get("Description")
			out += [f"### {name}", ""]
			if isinstance(desc, str):
				out += [pic + "\n" for pic in mod.text_images(desc)]
				out += [to_markdown(desc), ""]
			else:
				out += ["See the origin's description in game.", ""]
	return "\n".join(out)


def settings_page(mod):
	out = ["Sellswords Updated can be configured from the Mod Options menu (MSU), on the Sellswords Updated page.", "",
		   "| Setting | Default | Description |", "| --- | --- | --- |"]
	tokens = tokenize(mod.register)
	for idx, tok in enumerate(tokens):
		if re.fullmatch(r"add\w+Setting", tok.text) and tokens[idx + 1].text == "(":
			call = parse_value_at(tokens, idx)
			if not isinstance(call, Call) or len(call.args) < 2:
				continue
			args = [mod.resolve(a) for a in call.args]
			name = next((a for a in args[2:] if isinstance(a, str)), args[0])
			desc = [a for a in args[2:] if isinstance(a, str)]
			default = args[1]
			default = "On" if default is True else "Off" if default is False else number(default) if isinstance(default, (int, float)) else str(default)
			out.append(f"| {to_markdown(name, True)} | {default} | {to_markdown(desc[1], True) if len(desc) > 1 else ''} |")
	out.append("")
	return "\n".join(out)


# --- assembling

PAGES = [
	("Home", None),
	("Installation", None),
	("Features", None),
	("Origins", "origins"),
	("Perks", "perks"),
	("Perk-Trees", "trees"),
	("Sequences", "sequences"),
	("Enemies", "enemies"),
	("Weapons", "weapons"),
	("Armour", "armor"),
	("Legendary-Locations", "locations"),
	("Mod-Settings", "settings"),
	("Compatibility", None),
	("Credits", None),
]


def fill(mod, text):
	conflicts = re.search(r"conflictWith\(([^)]*)\)", mod.register)
	values = {
		"VERSION": mod.version(),
		"LEGENDS_VERSION": mod.requirement("mod_legends"),
		"MSU_VERSION": mod.requirement("mod_msu"),
		"MODERN_HOOKS_VERSION": mod.requirement("mod_modern_hooks"),
		"CONFLICTS": "\n".join("- `" + c.strip(' "') + "`" for c in conflicts.group(1).split(",")) if conflicts else "-",
	}
	return re.sub(r"\{\{(\w+)\}\}", lambda m: values.get(m.group(1), m.group(0)), text)


def build(out_dir, branch, legends, game):
	mod = Mod(branch, legends, game)
	perks = Perks(mod)
	enemies = Enemies(mod, perks)
	perks.enemy_users = enemies.perk_users
	items = Items(mod, enemies.drops)
	generated = {
		"origins": lambda: origins_page(mod),
		"perks": perks.page,
		"trees": perks.trees_page,
		"sequences": lambda: Sequences(mod).page(),
		"enemies": enemies.page,
		"weapons": items.weapons_page,
		"armor": items.armor_page,
		"locations": lambda: Locations(mod, enemies).page(),
		"settings": lambda: settings_page(mod),
	}

	if out_dir.exists():
		shutil.rmtree(out_dir)
	out_dir.mkdir(parents=True)

	note = f"\n\n---\n*This page is generated from the mod's scripts (SSU {mod.version()}), edit buildscript/wiki instead of the wiki.*\n"
	for page, key in PAGES:
		if key is None:
			text = fill(mod, read(PAGES_DIR / f"{page}.md"))
		else:
			text = generated[key]() + note
		(out_dir / f"{page}.md").write_text(text.rstrip() + "\n", encoding="utf-8")
		print(f"Wrote {page}.md")

	if mod.copied:
		print(f"Copied {len(mod.copied)} base game and Legends pictures into buildscript/wiki/images, commit them so the published wiki shows them")
	if mod.missing:
		print("Pictures that are neither in SSU nor Legends, put copies in buildscript/wiki/images to show them:")
		for rel in sorted(mod.missing):
			print("  " + rel)

	sidebar = ["**[Home](Home)**", ""] + [f"- [{page.replace('-', ' ')}]({page})" for page, _ in PAGES[1:]]
	(out_dir / "_Sidebar.md").write_text("\n".join(sidebar) + "\n", encoding="utf-8")


def main():
	parser = argparse.ArgumentParser(description="Build the Sellswords Updated wiki")
	parser.add_argument("--out", default=str(ROOT / "build" / "wiki"), help="where the pages are written (default: build/wiki)")
	parser.add_argument("--branch", default=os.environ.get("GITHUB_REF_NAME", "main"), help="branch the pictures are linked from")
	parser.add_argument("--legends", default=str(ROOT.parent / "Legends-public"), help="a Legends checkout, for the names of Legends perks (optional)")
	parser.add_argument("--game", default=str(ROOT.parent / "uncompiled_data"), help="an unpacked copy of the game, to copy the base game pictures from (optional)")
	args = parser.parse_args()
	build(Path(args.out), args.branch, args.legends, args.game)


if __name__ == "__main__":
	main()
