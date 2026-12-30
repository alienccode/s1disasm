; ---------------------------------------------------------------------------
; Pattern load cues
; ---------------------------------------------------------------------------

; Macro to define PLC pointer entry
plcptr:		macro plc,{INTLABEL},{GLOBALSYMBOLS}
__LABEL__: =	(*-ArtLoadCues)/2
		dc.w	plc-ArtLoadCues
		endm

; Macro for the header of a PLC list
plcheader:	macro {INTLABEL},{GLOBALSYMBOLS}
__LABEL__:	dc.w ((__LABEL___end-__LABEL__-2)/6)-1
		endm

; Macro for single pattern load cue entry
plcm:		macro gfx,vram
		dc.l gfx
		dc.w (vram)*tile_size
		endm

; ---------------------------------------------------------------------------

; Index and ID definitions
ArtLoadCues: include "_Common/Index/PLC.asm"

	include "Level/_Common/PLC/Main.asm"

	include "Level/GHZ/PLC.asm"
	include "Level/LZ/PLC.asm"
	include "Level/MZ/PLC.asm"
	include "Level/SLZ/PLC.asm"
	include "Level/SYZ/PLC.asm"
	include "Level/SBZ/PLC.asm"

	include "Level/_Common/PLC/Act.asm"

PLC_Warp:
	if Revision=0
	PLC_WarpRev0:	plcheader
			plcm	Nem_Warp,	ArtTile_Warp
	PLC_WarpRev0_end:
	endif

	include "Special/PLC.asm"

	include "Level/_Common/PLC/Animal.asm"

PLC_SSResult:	plcheader
		plcm	Nem_ResultEm,	ArtTile_SS_Results_Emeralds	; emeralds
		plcm	Nem_MiniSonic,	ArtTile_Mini_Sonic		; mini Sonic
PLC_SSResult_end:

	include "Ending/PLC.asm"

PLC_TryAgain:	plcheader
		plcm	Nem_EndEm,	ArtTile_Try_Again_Emeralds	; emeralds
		plcm	Nem_TryAgain,	ArtTile_Try_Again_Eggman	; Eggman
		plcm	Nem_CreditText,	ArtTile_Credits_Font		; credits alphabet
PLC_TryAgain_end:

PLC_EggmanSBZ2:	plcheader
		plcm	Nem_SbzBlock,	ArtTile_Eggman_Trap_Floor	; block
		plcm	Nem_Sbz2Eggman,	ArtTile_Eggman			; Eggman
		plcm	Nem_LzSwitch,	ArtTile_Eggman_Button-4		; switch
PLC_EggmanSBZ2_end:

PLC_FZBoss:	plcheader
		plcm	Nem_FzEggman,	ArtTile_FZ_Eggman_Fleeing	; Eggman after boss
		plcm	Nem_FzBoss,	ArtTile_FZ_Boss			; FZ boss
		plcm	Nem_Eggman,	ArtTile_Eggman			; Eggman main patterns
		plcm	Nem_Sbz2Eggman,	ArtTile_FZ_Eggman_No_Vehicle	; Eggman without ship
		plcm	Nem_Exhaust,	ArtTile_Eggman_Exhaust		; exhaust flame
PLC_FZBoss_end: