GHZ_Object1: binclude "Level/GHZ/Act 1/Placement.bin"
	even
GHZ_Object2: binclude "Level/GHZ/Act 2/Placement.bin"
	even
GHZ_Object3:
	if Revision=0
		binclude "Level/GHZ/Act 3/Placement (REV00).bin"
	else
		binclude "Level/GHZ/Act 3/Placement (REV01).bin"
	endif
	even

LZ_Object1:
	if Revision=0
		binclude "Level/LZ/Act 1/Placement (REV00).bin"
	else
		binclude "Level/LZ/Act 1/Placement (REV01).bin"
	endif
	even
LZ_Object2: binclude "Level/LZ/Act 2/Placement.bin"
	even
LZ_Object3:
	if Revision=0
		binclude "Level/LZ/Act 3/Placement (REV00).bin"
	else
		binclude "Level/LZ/Act 3/Placement (REV01).bin"
	endif
	even
SBZ_Object3: binclude "Level/SBZ/Act 3/Placement.bin"
	even

LZ_Platform1A: binclude "Level/LZ/Act 1/Platform A.bin"
	even
LZ_Platform1B: binclude "Level/LZ/Act 1/Platform B.bin"
	even
LZ_Platform2A: binclude "Level/LZ/Act 2/Platform A.bin"
	even
LZ_Platform2B: binclude "Level/LZ/Act 2/Platform B.bin"
	even
LZ_Platform3A: binclude "Level/LZ/Act 3/Platform A.bin"
	even
LZ_Platform3B: binclude "Level/LZ/Act 3/Platform B.bin"
	even

MZ_Object1:
	if Revision=0
		binclude "Level/MZ/Act 1/Placement (REV00).bin"
	else
		binclude "Level/MZ/Act 1/Placement (REV01).bin"
	endif
	even
MZ_Object2: binclude "Level/MZ/Act 2/Placement.bin"
	even
MZ_Object3: binclude "Level/MZ/Act 3/Placement.bin"
	even

SLZ_Object1: binclude "Level/SLZ/Act 1/Placement.bin"
	even
SLZ_Object2: binclude "Level/SLZ/Act 2/Placement.bin"
	even
SLZ_Object3: binclude "Level/SLZ/Act 3/Placement.bin"
	even

SYZ_Object1: binclude "Level/SYZ/Act 1/Placement.bin"
	even
SYZ_Object2: binclude "Level/SYZ/Act 2/Placement.bin"
	even
SYZ_Object3:
	if Revision=0
		binclude "Level/SYZ/Act 3/Placement (REV00).bin"
	else
		binclude "Level/SYZ/Act 3/Placement (REV01).bin"
	endif
	even

SBZ_Object1:
	if Revision=0
		binclude "Level/SBZ/Act 1/Placement (REV00).bin"
	else
		binclude "Level/SBZ/Act 1/Placement (REV01).bin"
	endif
	even
SBZ_Object2: binclude "Level/SBZ/Act 2/Placement.bin"
	even

FZ_Object: binclude "Level/FZ/Placement.bin"
	even

SBZ_Platform1A: binclude "Level/SBZ/Act 1/Platform A.bin"
	even
SBZ_Platform1B: binclude "Level/SBZ/Act 1/Platform B.bin"
	even
SBZ_Platform1C: binclude "Level/SBZ/Act 1/Platform C.bin"
	even
SBZ_Platform1D: binclude "Level/SBZ/Act 1/Platform D.bin"
	even
SBZ_Platform1E: binclude "Level/SBZ/Act 1/Platform E.bin"
	even
SBZ_Platform1F: binclude "Level/SBZ/Act 1/Platform F.bin"
	even

Ending_Object: binclude "Ending/Data/Placement.bin"
	even

ObjPos_Null: dc.b $FF, $FF, $00, $00, $00, $00