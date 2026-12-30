; All unused acts default to the same starting location of x=$80, y=$A8
unused_startloc: macro
	dc.w $0080,$00A8
	endm

	binclude "Level/GHZ/Act 1/Start.bin"
	binclude "Level/GHZ/Act 2/Start.bin"
	binclude "Level/GHZ/Act 3/Start.bin"
	unused_startloc
	binclude "Level/LZ/Act 1/Start.bin"
	binclude "Level/LZ/Act 2/Start.bin"
	binclude "Level/LZ/Act 3/Start.bin"
	binclude "Level/SBZ/Act 3/Start.bin" ; SBZ3 is LZ4 internally
	binclude "Level/MZ/Act 1/Start.bin"
	binclude "Level/MZ/Act 2/Start.bin"
	binclude "Level/MZ/Act 3/Start.bin"
	unused_startloc
	binclude "Level/SLZ/Act 1/Start.bin"
	binclude "Level/SLZ/Act 2/Start.bin"
	binclude "Level/SLZ/Act 3/Start.bin"
	unused_startloc
	binclude "Level/SYZ/Act 1/Start.bin"
	binclude "Level/SYZ/Act 2/Start.bin"
	binclude "Level/SYZ/Act 3/Start.bin"
	unused_startloc
	binclude "Level/SBZ/Act 1/Start.bin"
	binclude "Level/SBZ/Act 2/Start.bin"
	binclude "Level/FZ/Start.bin" ; FZ is SBZ3 internally
	unused_startloc
	zonewarning StartLocArray,$10
	binclude "Ending/Data/Start Good.bin"
	binclude "Ending/Data/Start Bad.bin"
	unused_startloc
	unused_startloc