PLC_GHZ:	plcheader
	plcm	GHZ_PatternA,	ArtTile_Level			; GHZ main patterns
	plcm	GHZ_PatternB,	ArtTile_Level+$1CD		; GHZ secondary patterns
	plcm	Nem_Stalk,	ArtTile_GHZ_Flower_Stalk	; flower stalk
	plcm	Nem_PplRock,	ArtTile_GHZ_Purple_Rock		; purple rock
	plcm	Nem_Crabmeat,	ArtTile_Crabmeat		; crabmeat enemy
	plcm	Nem_Buzz,	ArtTile_Buzz_Bomber		; buzz bomber enemy
	plcm	Nem_Chopper,	ArtTile_Chopper			; chopper enemy
	plcm	Nem_Newtron,	ArtTile_Newtron			; newtron enemy
	plcm	Nem_Motobug,	ArtTile_Moto_Bug		; motobug enemy
	plcm	Nem_Spikes,	ArtTile_Spikes			; spikes
	plcm	Nem_HSpring,	ArtTile_Spring_Horizontal	; horizontal spring
	plcm	Nem_VSpring,	ArtTile_Spring_Vertical		; vertical spring
PLC_GHZ_end:

PLC_GHZ2:	plcheader
		plcm	Nem_Swing,	ArtTile_GHZ_MZ_Swing		; swinging platform
		plcm	Nem_Bridge,	ArtTile_GHZ_Bridge		; bridge
		plcm	Nem_SpikePole,	ArtTile_GHZ_Spike_Pole		; spiked pole
		plcm	Nem_Ball,	ArtTile_GHZ_Giant_Ball		; giant ball
		plcm	Nem_GhzWall1,	ArtTile_GHZ_SLZ_Smashable_Wall	; breakable wall
		plcm	Nem_GhzWall2,	ArtTile_GHZ_Edge_Wall		; normal wall
PLC_GHZ2_end: