; Title
DemoDataPtr:
	dc.l Demo_GHZ
	dc.l Demo_GHZ
	dc.l Demo_MZ
	dc.l Demo_MZ
	dc.l Demo_SYZ
	dc.l Demo_SYZ
	dc.l Demo_SS
	dc.l Demo_SS

; Credits
DemoEndDataPtr:
	dc.l Demo_EndGHZ1
	dc.l Demo_EndMZ
	dc.l Demo_EndSYZ
	dc.l Demo_EndLZ
	dc.l Demo_EndSLZ
	dc.l Demo_EndSBZ1
	dc.l Demo_EndSBZ2
	dc.l Demo_EndGHZ2

; Unused
Demo_Unused: include "Level/_Common/Demo (Unused).asm"