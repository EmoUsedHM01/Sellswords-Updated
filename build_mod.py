#!/usr/bin/env python3
"""
Builds Sellswords Updated the way Legends' build_legends_mod.py builds Legends:
packs the brushes in unpacked_brushes that changed since the last build, then zips the mod into the Battle Brothers data folder.

usage: python build_mod.py [bb_dir] [--full] [--no-copy]
Settings can also go in .build_config.py next to this script (BB_DIR, BUILD_DIR).
"""

import argparse
import hashlib
import json
import os
import platform
import re
import shutil
import sys
import time
import zipfile
from pathlib import Path

from buildscript.bbrusher import BBrusher

ROOT = Path(__file__).resolve().parent
CACHE_DIR = ROOT / ".build_cache"

# what goes into the archive, folder in the repository -> folder in the archive
SOURCES = [
	("brushes", "brushes"),
	("gfx", "gfx"),
	("mod_sellswords", "mod_sellswords"),
	("scripts", "scripts"),
	("ui", "ui"),
	("sounds", "sounds"),
]

# single files at the repository root that go into the archive
ROOT_FILES = ["README.md", "Changelog.md"]

# files that never belong in the archive
SKIP_NAMES = {"Thumbs.db", "desktop.ini", ".DS_Store"}

ZIP_PREFIX = "mod_sellswords_updated"


class BuildError(Exception):
	pass


def load_config():
	config = {"BB_DIR": None, "BUILD_DIR": "./build"}
	path = ROOT / ".build_config.py"
	if path.exists():
		values = {}
		exec(path.read_text(), values)
		config.update({k: v for k, v in values.items() if k in config})
	return config


def default_bb_dir():
	if platform.system() == "Windows":
		for candidate in (r"C:\Steam\steamapps\common\Battle Brothers\data", r"C:\Program Files (x86)\Steam\steamapps\common\Battle Brothers\data"):
			if os.path.isdir(candidate):
				return candidate
		return r"C:\Program Files (x86)\Steam\steamapps\common\Battle Brothers\data"
	return os.path.expanduser("~/.local/share/Steam/steamapps/common/Battle Brothers/data")


def load_cache(name):
	try:
		return json.loads((CACHE_DIR / f"{name}.json").read_text())
	except Exception:
		return {}


def save_cache(name, data):
	CACHE_DIR.mkdir(exist_ok=True)
	(CACHE_DIR / f"{name}.json").write_text(json.dumps(data, indent=1, sort_keys=True))


def scan_files(directory):
	"""(path inside directory, Path) of every file under directory, sorted"""
	found = []
	for dirpath, dirnames, filenames in os.walk(directory):
		dirnames.sort()
		for name in filenames:
			if name in SKIP_NAMES:
				continue
			full = Path(dirpath) / name
			found.append((full.relative_to(directory).as_posix(), full))
	found.sort()
	return found


def file_stamp(path):
	stat = path.stat()
	return f"{stat.st_size}|{stat.st_mtime_ns}"


def read_version():
	text = (ROOT / "scripts" / "!mods_preload" / "mod_sellswords.nut").read_text(encoding="utf-8")
	mod_id = re.search(r'ID\s*=\s*"([^"]+)"', text)
	version = re.search(r'Version\s*=\s*"([^"]+)"', text)
	if mod_id is None or version is None:
		raise BuildError("could not read the mod ID and Version from the register script")
	return mod_id.group(1), version.group(1)


class SellswordsBuilder:
	def __init__(self, bb_dir=None, build_dir=None):
		config = load_config()
		self.bb_dir = Path(bb_dir or config["BB_DIR"] or default_bb_dir())
		self.build_dir = (ROOT / (build_dir or config["BUILD_DIR"])).resolve()
		self.mod_id, self.version = read_version()

		print(f"Battle Brothers directory: {self.bb_dir}")
		print(f"Build directory: {self.build_dir}")
		print(f"Building {self.mod_id} {self.version}")

	def brush_fingerprint(self, brush_dir):
		"""Hash of everything a brush is packed from, the images are compared by size and modification time"""
		digest = hashlib.sha1()
		for packer_file in sorted((ROOT / "buildscript" / "bbrusher").glob("*.py")):
			digest.update(packer_file.read_bytes())
		for rel_path, path in scan_files(brush_dir):
			if rel_path == "metadata.xml":
				digest.update(path.read_bytes())
			else:
				digest.update(f"{rel_path}|{file_stamp(path)}\n".encode())
		return digest.hexdigest()

	def build_brushes(self):
		brushes_dir = ROOT / "brushes"
		brushes_dir.mkdir(exist_ok=True)
		cache = load_cache("brushes")
		new_cache = {}

		for brush_dir in sorted(p for p in (ROOT / "unpacked_brushes").iterdir() if (p / "metadata.xml").exists()):
			name = brush_dir.name
			brush_path = brushes_dir / f"{name}.brush"
			fingerprint = self.brush_fingerprint(brush_dir)

			atlas = None
			if brush_path.exists():
				try:
					atlas = ROOT / BBrusher.read_brush(brush_path.read_bytes()).img_name
				except Exception:
					pass

			if cache.get(name) == fingerprint and atlas is not None and atlas.exists():
				print(f"Skipping {name}.brush, nothing changed")
			else:
				print(f"Packing {name}.brush ...")
				try:
					BBrusher.pack_brush_from_dir(str(brush_path), str(brush_dir), str(ROOT))
				except Exception as e:
					raise BuildError(f"failed to pack {name}: {e}")
			new_cache[name] = fingerprint

		# a brush whose unpacked folder is gone should not be shipped
		for brush_path in brushes_dir.glob("*.brush"):
			if brush_path.stem not in new_cache:
				print(f"Warning: brushes/{brush_path.name} has no folder in unpacked_brushes")

		save_cache("brushes", new_cache)

	def collect_files(self):
		files = {}
		for src_name, arc_dir in SOURCES:
			for rel_path, path in scan_files(ROOT / src_name):
				files[f"{arc_dir}/{rel_path}"] = path
		for name in ROOT_FILES:
			if (ROOT / name).exists():
				files[name] = ROOT / name
		return files

	def create_zip(self):
		zip_name = f"{ZIP_PREFIX}_{self.version}.zip"
		self.build_dir.mkdir(parents=True, exist_ok=True)
		zip_path = self.build_dir / zip_name
		files = self.collect_files()

		with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as zf:
			for arc_name in sorted(files):
				zf.write(files[arc_name], arc_name)
		print(f"Wrote {len(files)} files to {zip_name}")
		return zip_path

	def install(self, zip_path):
		if not self.bb_dir.is_dir():
			raise BuildError(f"{self.bb_dir} does not exist, pass the data folder or set BB_DIR in .build_config.py")
		shutil.copy2(zip_path, self.bb_dir / zip_path.name)
		print(f"Copied {zip_path.name} to {self.bb_dir}")

		others = [p.name for p in self.bb_dir.glob(f"{ZIP_PREFIX}*.zip") if p.name != zip_path.name]
		if others:
			print(f"Warning: other versions are also in the data folder: {', '.join(sorted(others))}")

	def build(self, full=False, copy=True):
		start = time.time()
		if full:
			shutil.rmtree(CACHE_DIR, ignore_errors=True)

		step = time.time()
		self.build_brushes()
		print(f"Brushes took {time.time() - step:.1f}s")

		zip_path = self.create_zip()
		if copy:
			self.install(zip_path)

		print(f"Build completed in {time.time() - start:.1f}s")


def main():
	parser = argparse.ArgumentParser(description="Build Sellswords Updated")
	parser.add_argument("bb_dir", nargs="?", help="Battle Brothers data folder (default: from .build_config.py or auto-detect)")
	parser.add_argument("--build-dir", help="where the archive is written (default: ./build)")
	parser.add_argument("--full", action="store_true", help="forget earlier builds and pack every brush again")
	parser.add_argument("--no-copy", action="store_true", help="only write the archive to the build folder")
	args = parser.parse_args()

	try:
		SellswordsBuilder(args.bb_dir, args.build_dir).build(args.full, not args.no_copy)
	except BuildError as e:
		print(f"Build failed: {e}")
		sys.exit(1)


if __name__ == "__main__":
	main()
