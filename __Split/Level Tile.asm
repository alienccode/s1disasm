GHZ_Block: binclude "Level/GHZ/Data/Block.eni"
	even
GHZ_PatternA: binclude "Level/GHZ/Art/Main A.nem"
	even
GHZ_PatternB: binclude "Level/GHZ/Art/Main B.nem"
	even
GHZ_Chunk: binclude "Level/GHZ/Data/Chunk.kos"
	even

LZ_Block: binclude "Level/LZ/Data/Block.eni"
	even
LZ_Pattern: binclude "Level/LZ/Art/Main.nem"
	even
LZ_Chunk: binclude "Level/LZ/Data/Chunk.kos"
	even

MZ_Block: binclude "Level/MZ/Data/Block.eni"
	even
MZ_Pattern: binclude "Level/MZ/Art/Main.nem"
	even
MZ_Chunk:
	if Revision=0
		binclude "Level/MZ/Data/Chunk (REV00).kos"
	else
		binclude "Level/MZ/Data/Chunk (REV01).kos"
	endif
	even

SLZ_Block: binclude "Level/SLZ/Data/Block.eni"
	even
SLZ_Pattern: binclude "Level/SLZ/Art/Main.nem"
	even
SLZ_Chunk: binclude "Level/SLZ/Data/Chunk.kos"
	even

SYZ_Block: binclude "Level/SYZ/Data/Block.eni"
	even
SYZ_Pattern: binclude "Level/SYZ/Art/Main.nem"
	even
SYZ_Chunk: binclude "Level/SYZ/Data/Chunk.kos"
	even

SBZ_Block: binclude "Level/SBZ/Data/Block.eni"
	even
SBZ_Pattern: binclude "Level/SBZ/Art/Main.nem"
	even
SBZ_Chunk:
	if Revision=0
		binclude "Level/SBZ/Data/Chunk (REV00).kos"
	else
		binclude "Level/SBZ/Data/Chunk (REV01).kos"
	endif
	even