	dc.w VBlank_Lag-VBlank_Index		; $00 - (lag frame)
	dc.w VBlank_Sega-VBlank_Index		; $02 - Sega Screen
	dc.w VBlank_Title-VBlank_Index		; $04 - Title Screen, Credits, Try Again
	dc.w VBlank_Unused06-VBlank_Index	; $06 - (unused)
	dc.w VBlank_Levels-VBlank_Index		; $08 - Levels, Demos
	dc.w VBlank_SpecialStage-VBlank_Index	; $0A - Special Stages
	dc.w VBlank_TitleCards-VBlank_Index	; $0C - Title Cards
	dc.w VBlank_Unused0E-VBlank_Index	; $0E - (unused)
	dc.w VBlank_Paused-VBlank_Index		; $10 - Paused
	dc.w VBlank_PaletteFade-VBlank_Index	; $12 - Palette Fade
	dc.w VBlank_SegaPCM-VBlank_Index	; $14 - Sega Screen PCM
	dc.w VBlank_Continue-VBlank_Index	; $16 - Continue Screen, SS Finish
	dc.w VBlank_Ending-VBlank_Index		; $18 - Ending Sequence