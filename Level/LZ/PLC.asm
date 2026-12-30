PLC_LZ:		plcheader
		plcm	LZ_Pattern,	ArtTile_Level			; LZ main patterns
		plcm	Nem_LzBlock1,	ArtTile_LZ_Block_1		; block
		plcm	Nem_LzBlock2,	ArtTile_LZ_Block_2		; blocks
		plcm	Nem_Splash,	ArtTile_LZ_Splash		; waterfalls and splash
		plcm	Nem_Water,	ArtTile_LZ_Water_Surface	; water surface
		plcm	Nem_LzSpikeBall, ArtTile_LZ_Spikeball_Chain	; spiked ball
		plcm	Nem_FlapDoor,	ArtTile_LZ_Flapping_Door	; flapping door
		plcm	Nem_Bubbles,	ArtTile_LZ_Bubbles		; bubbles and numbers
		plcm	Nem_LzBlock3,	ArtTile_LZ_Moving_Block		; block
		plcm	Nem_LzDoor1,	ArtTile_LZ_Door			; vertical door
		plcm	Nem_Harpoon,	ArtTile_LZ_Harpoon		; harpoon
		plcm	Nem_Burrobot,	ArtTile_Burrobot		; burrobot enemy
PLC_LZ_end:

PLC_LZ2:	plcheader
		plcm	Nem_LzPole,	ArtTile_LZ_Pole			; pole that breaks
		plcm	Nem_LzDoor2,	ArtTile_LZ_Blocks		; large horizontal door
		plcm	Nem_LzWheel,	ArtTile_LZ_Conveyor_Belt	; wheel
		plcm	Nem_Gargoyle,	ArtTile_LZ_Gargoyle		; gargoyle head
	if Revision=0
		plcm	Nem_LzSonic,	ArtTile_LZ_Sonic_Drowning	; Sonic holding his breath
	endif
		plcm	Nem_LzPlatfm,	ArtTile_LZ_Rising_Platform	; rising platform
		plcm	Nem_Orbinaut,	ArtTile_LZ_Orbinaut		; orbinaut enemy
		plcm	Nem_Jaws,	ArtTile_Jaws			; jaws enemy
		plcm	Nem_LzSwitch,	ArtTile_Button			; switch
		plcm	Nem_Cork,	ArtTile_LZ_Cork			; cork block
		plcm	Nem_Spikes,	ArtTile_Spikes			; spikes
		plcm	Nem_HSpring,	ArtTile_Spring_Horizontal	; horizontal spring
		plcm	Nem_VSpring,	ArtTile_Spring_Vertical		; vertical spring
PLC_LZ2_end: