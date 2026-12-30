PLC_Main:	plcheader
		plcm	Nem_Lamp,	ArtTile_Lamppost		; lamppost
		plcm	Nem_Hud,	ArtTile_HUD			; HUD
		plcm	Nem_Lives,	ArtTile_Lives_Counter		; lives counter
		plcm	Nem_Ring,	ArtTile_Ring			; rings
		plcm	Nem_Points,	ArtTile_Points			; points from enemy
PLC_Main_end:

PLC_Main2:	plcheader
		plcm	Nem_Monitors,	ArtTile_Monitor			; monitors
		plcm	Nem_Shield,	ArtTile_Shield			; shield
		plcm	Nem_Stars,	ArtTile_Invincibility		; invincibility stars
PLC_Main2_end:

PLC_Explode:	plcheader
		plcm	Nem_Explode,	ArtTile_Explosion		; explosion
PLC_Explode_end:

PLC_GameOver:	plcheader
		plcm	Nem_GameOver,	ArtTile_Game_Over		; game/time over
PLC_GameOver_end: