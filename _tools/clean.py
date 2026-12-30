import os

OUTNAME, DEBUGNAME = "s1built", "out"

try: os.remove(OUTNAME + ".bin")
except: pass
try: os.remove(OUTNAME + ".prev.bin")
except: pass
try: os.remove(DEBUGNAME + ".lst")
except: pass