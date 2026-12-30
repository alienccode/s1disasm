gmptr:		macro gamemode,{INTLABEL},{GLOBALSYMBOLS}
__LABEL__: =	(*-GameModeArray)
		bra.w	gamemode
		endm

id_Sega:	gmptr	GM_Sega		; Sega Screen ($00)
id_Title:	gmptr	GM_Title	; Title Screen ($04)
id_Demo:	gmptr	GM_Level	; Demo Mode ($08)
id_Level:	gmptr	GM_Level	; Normal Level ($0C)
id_Special:	gmptr	GM_Special	; Special Stage ($10)
id_Continue:	gmptr	GM_Continue	; Continue Screen ($14)
id_Ending:	gmptr	GM_Ending	; End of game sequence ($18)
id_Credits:	gmptr	GM_Credits	; Credits ($1C)
	rts	; redundant rts