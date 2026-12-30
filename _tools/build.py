import getpass
import hashlib
import pathlib
import os
import sys

COMPRESSION = "kosinski" # Replace with "kosinski-optimised" for efficiency at the cost of accuracy
INNAME, OUTNAME, LISTNAME, ASARG = "_Common/Main.asm", "s1built", "out", "-xx -nqAU -i ."
P2BINARG = "-p=FF -z=0," + COMPRESSION  + ",Size_of_DAC_driver_guess,after"

def calculate_checksum(file):
	rom.seek(0x1A4, os.SEEK_SET)
	checksum = 0
	rom.seek(0x200, os.SEEK_SET)
	while True:
		x = rom.read(2)
		if len(x) == 0: break
		checksum += int.from_bytes(x, byteorder="big")
	rom.seek(0x18E, os.SEEK_SET)
	rom.write((checksum & 0xFFFF).to_bytes(2, byteorder="big"))

# Find binary tools and backup previous build
if not pathlib.Path("_tools/asw.exe").exists():
	sys.exit("Assembler not found")
if not pathlib.Path("_tools/p2bin.exe").exists():
	sys.exit("P2BIN not found")
if pathlib.Path(OUTNAME + ".bin").exists():
	try: os.remove(OUTNAME + ".prev.bin")
	except: pass
	os.rename(OUTNAME + ".bin", OUTNAME + ".prev.bin")

# Assemble and generate debug listings output, compress DAC driver
objname = str(pathlib.Path(INNAME).with_suffix("")) + ".p"
try: os.remove(objname)
except: pass
os.system("_tools\\asw.exe -L -OLIST " + LISTNAME + ".lst " + ASARG + " " + INNAME)
if not pathlib.Path(objname).exists():
	sys.exit("There were build errors. See above for more details.")
os.system("_tools\\p2bin.exe " + P2BINARG + " " + objname + " " + OUTNAME + ".bin")
try: os.remove(objname)
except: pass
if not pathlib.Path(OUTNAME + ".bin").exists():
	sys.exit("Build failed.")

# With success check against known hashes for revision correctness
try:
	with open(OUTNAME + ".bin", "r+b") as rom:
		calculate_checksum(rom)
		rom.seek(0, os.SEEK_SET)
		hash = hashlib.file_digest(rom, "sha256").hexdigest()
		if hash == "46160baa06362c711c9f1a5017cb7371026444936c8af5e93a78996cf32ff2a6":
			print("ROM is bit-perfect with REV00.")
		elif hash == "1b7f6635bd713f37f3c2f44f302b872c2e3c5f56e63637918dad4637146900fd":
			print("ROM is bit-perfect with REV01.")
		elif hash == "94a5379fa0bd6760cb0606b77f705a85b6af1724da99e8c765b34ba2ab825e1a":
			print("ROM is bit-perfect with REVXB.")
		else:
			print("ROM is NOT bit-perfect with any revision!")
		rom.close()
except FileNotFoundError: pass
getpass.getpass("Press ENTER to continue")