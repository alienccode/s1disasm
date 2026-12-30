PLC_TitleCard:	plcheader
		plcm	Nem_TitleCard,	ArtTile_Title_Card
PLC_TitleCard_end:

PLC_Boss:	plcheader
		plcm	Nem_Eggman,	ArtTile_Eggman			; Eggman main patterns
		plcm	Nem_Weapons,	ArtTile_Eggman_Weapons		; Eggman's weapons
		plcm	Nem_Prison,	ArtTile_Prison_Capsule		; prison capsule
		plcm	Nem_Bomb,	ArtTile_Eggman_Spikeball	; bomb enemy (gets overwritten)
		plcm	Nem_SlzSpike,	ArtTile_Eggman_Spikeball	; spikeball (SLZ boss)
		plcm	Nem_Exhaust,	ArtTile_Eggman_Exhaust		; exhaust flame
PLC_Boss_end:

PLC_Signpost:	plcheader
		plcm	Nem_SignPost,	ArtTile_Signpost		; signpost
		plcm	Nem_Bonus,	ArtTile_Hidden_Points		; hidden bonus points
		plcm	Nem_BigFlash,	ArtTile_Giant_Ring_Flash	; giant ring flash effect
PLC_Signpost_end: