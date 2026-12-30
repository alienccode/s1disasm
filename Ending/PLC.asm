PLC_Ending:	plcheader
		plcm	GHZ_PatternA,	ArtTile_Level		; GHZ main patterns
		plcm	GHZ_PatternB,	ArtTile_Level+$1CD		; GHZ secondary patterns
		plcm	Nem_Stalk,	ArtTile_GHZ_Flower_Stalk	; flower stalk
		plcm	Nem_EndFlower,	ArtTile_Ending_Flowers		; flowers
		plcm	Nem_EndEm,	ArtTile_Ending_Emeralds		; emeralds
		plcm	Nem_EndSonic,	ArtTile_Ending_Sonic		; Sonic
	if Revision=0
		plcm	Nem_EndEggman,	ArtTile_Ending_Eggman		; Eggman's death (unused)
	endif
		plcm	Nem_Rabbit,	ArtTile_Ending_Rabbit		; rabbit
		plcm	Nem_Chicken,	ArtTile_Ending_Chicken		; chicken
		plcm	Nem_Penguin,	ArtTile_Ending_Penguin		; penguin
		plcm	Nem_Seal,	ArtTile_Ending_Seal		; seal
		plcm	Nem_Pig,	ArtTile_Ending_Pig		; pig
		plcm	Nem_Flicky,	ArtTile_Ending_Flicky		; flicky
		plcm	Nem_Squirrel,	ArtTile_Ending_Squirrel		; squirrel
		plcm	Nem_EndStH,	ArtTile_Ending_STH		; "SONIC THE HEDGEHOG"
PLC_Ending_end: