lhead:	macro plc1,lvlgfx,plc2,sixteen,twofivesix,music,pal
		dc.l (plc1<<24)+lvlgfx
		dc.l (plc2<<24)+sixteen
		dc.l twofivesix
		dc.b 0, music, pal, pal
		endm

; 1st PLC, level gfx (unused), 2nd PLC, 16x16 data, 256x256 data,
; music (unused), palette (unused), palette

	lhead	plcid_GHZ,	GHZ_PatternB,	plcid_GHZ2,	GHZ_Block,	GHZ_Chunk,	bgm_GHZ,	palid_GHZ	; Green Hill
	lhead	plcid_LZ,	LZ_Pattern,		plcid_LZ2,	LZ_Block,	LZ_Chunk,	bgm_LZ,		palid_LZ	; Labyrinth
	lhead	plcid_MZ,	MZ_Pattern,		plcid_MZ2,	MZ_Block,	MZ_Chunk,	bgm_MZ,		palid_MZ	; Marble
	lhead	plcid_SLZ,	SLZ_Pattern,	plcid_SLZ2,	SLZ_Block,	SLZ_Chunk,	bgm_SLZ,	palid_SLZ	; Star Light
	lhead	plcid_SYZ,	SYZ_Pattern,	plcid_SYZ2,	SYZ_Block,	SYZ_Chunk,	bgm_SYZ,	palid_SYZ	; Spring Yard
	lhead	plcid_SBZ,	SBZ_Pattern,	plcid_SBZ2,	SBZ_Block,	SBZ_Chunk,	bgm_SBZ,	palid_SBZ1	; Scrap Brain
	zonewarning LevelHeaders,$10
	lhead	0,		GHZ_PatternB,	0,		GHZ_Block,	GHZ_Chunk,	bgm_SBZ,	palid_Ending	; Ending