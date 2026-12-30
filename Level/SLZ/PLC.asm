PLC_SLZ:	plcheader
		plcm	SLZ_Pattern,	ArtTile_Level			; SLZ main patterns
		plcm	Nem_Bomb,	ArtTile_Bomb			; bomb enemy
		plcm	Nem_Orbinaut,	ArtTile_SLZ_Orbinaut		; orbinaut enemy
		plcm	Nem_MzFire,	ArtTile_SLZ_Fireball		; fireballs
		plcm	Nem_SlzBlock,	ArtTile_SLZ_Collapsing_Floor	; block
		plcm	Nem_SlzWall,	ArtTile_GHZ_SLZ_Smashable_Wall+4 ; breakable wall
		plcm	Nem_Spikes,	ArtTile_Spikes			; spikes
		plcm	Nem_HSpring,	ArtTile_Spring_Horizontal	; horizontal spring
		plcm	Nem_VSpring,	ArtTile_Spring_Vertical		; vertical spring
PLC_SLZ_end:

PLC_SLZ2:	plcheader
		plcm	Nem_Seesaw,	ArtTile_SLZ_Seesaw		; seesaw
		plcm	Nem_Fan,	ArtTile_SLZ_Fan			; fan
		plcm	Nem_Pylon,	ArtTile_SLZ_Pylon		; foreground pylon
		plcm	Nem_SlzSwing,	ArtTile_SLZ_Swing		; swinging platform
		plcm	Nem_SlzCannon,	ArtTile_SLZ_Fireball_Launcher	; fireball launcher
		plcm	Nem_SlzSpike,	ArtTile_SLZ_Spikeball		; spikeball
PLC_SLZ2_end: