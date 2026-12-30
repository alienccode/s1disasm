GHZ_LayoutFG1: binclude "Level/GHZ/Act 1/Layout FG.bin"
	even
GHZ_LayoutBlank1: dc.l 0
GHZ_LayoutFG2: binclude "Level/GHZ/Act 2/Layout FG.bin"
	even
GHZ_LayoutBlank2: dc.l 0
GHZ_LayoutFG3: binclude "Level/GHZ/Act 3/Layout FG.bin"
	even
GHZ_LayoutBG: binclude "Level/GHZ/Data/Layout BG.bin"
	even
GHZ_LayoutBlank3: dc.l 0
GHZ_LayoutBlank4: dc.l 0

LZ_LayoutFG1: binclude "Level/LZ/Act 1/Layout FG.bin"
	even
LZ_LayoutBG: binclude "Level/LZ/Data/Layout BG.bin"
	even
LZ_LayoutBlank1: dc.l 0
LZ_LayoutFG2: binclude "Level/LZ/Act 2/Layout FG.bin"
	even
LZ_LayoutBlank2: dc.l 0
LZ_LayoutFG3: binclude "Level/LZ/Act 3/Layout FG.bin"
	even
LZ_LayoutBlank3: dc.l 0
SBZ_LayoutFG3: binclude "Level/SBZ/Act 3/Layout FG.bin"
	even
SBZ_LayoutBlank3: dc.l 0

MZ_LayoutFG1: binclude "Level/MZ/Act 1/Layout FG.bin"
	even
MZ_LayoutBG1: binclude "Level/MZ/Act 1/Layout BG.bin"
	even
MZ_LayoutFG2: binclude "Level/MZ/Act 2/Layout FG.bin"
	even
MZ_LayoutBG2: binclude "Level/MZ/Act 2/Layout BG.bin"
	even
MZ_LayoutBlank2: dc.l 0
MZ_LayoutFG3: binclude "Level/MZ/Act 3/Layout FG.bin"
	even
MZ_LayoutBG3: binclude "Level/MZ/Act 3/Layout BG.bin"
	even
MZ_LayoutBlank3: dc.l 0
MZ_LayoutBlank4: dc.l 0

SLZ_LayoutFG1: binclude "Level/SLZ/Act 1/Layout FG.bin"
	even
SLZ_LayoutBG: binclude "Level/SLZ/Data/Layout BG.bin"
	even
SLZ_LayoutFG2: binclude "Level/SLZ/Act 2/Layout FG.bin"
	even
SLZ_LayoutFG3: binclude "Level/SLZ/Act 3/Layout FG.bin"
	even
SLZ_LayoutBlank1: dc.l 0

SYZ_LayoutFG1: binclude "Level/SYZ/Act 1/Layout FG.bin"
	even
SYZ_LayoutBG:
	if Revision=0
		binclude "Level/SYZ/Data/Layout BG (REV00).bin"
	else
		binclude "Level/SYZ/Data/Layout BG (REV01).bin"
	endif
	even
SYZ_LayoutBlank1: dc.l 0
SYZ_LayoutFG2: binclude "Level/SYZ/Act 2/Layout FG.bin"
	even
SYZ_LayoutBlank2: dc.l 0
SYZ_LayoutFG3: binclude "Level/SYZ/Act 3/Layout FG.bin"
	even
SYZ_LayoutBlank3: dc.l 0
SYZ_LayoutBlank4: dc.l 0

SBZ_LayoutFG1: binclude "Level/SBZ/Act 1/Layout FG.bin"
	even
SBZ_LayoutBG1: binclude "Level/SBZ/Act 1/Layout BG.bin"
	even
SBZ_LayoutFG2: binclude "Level/SBZ/Act 2/Layout FG.bin"
	even
SBZ_LayoutBG2: binclude "Level/SBZ/Act 2/Layout BG.bin"
	even
SBZ_LayoutBlank2: dc.l 0
SBZ_LayoutBlank4: dc.l 0
Ending_LayoutFG: binclude "Ending/Data/Layout FG.bin"
	even
Ending_LayoutBlank: dc.l 0