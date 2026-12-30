	dc.w id_GHZ_act1
	dc.w id_GHZ_act2
	dc.w id_GHZ_act3
	if Revision=0
		; old level order
		dc.w id_LZ_act1
		dc.w id_LZ_act2
		dc.w id_LZ_act3
		dc.w id_MZ_act1
		dc.w id_MZ_act2
		dc.w id_MZ_act3
		dc.w id_SLZ_act1
		dc.w id_SLZ_act2
		dc.w id_SLZ_act3
		dc.w id_SYZ_act1
		dc.w id_SYZ_act2
		dc.w id_SYZ_act3
	else
		; correct level order
		dc.w id_MZ_act1
		dc.w id_MZ_act2
		dc.w id_MZ_act3
		dc.w id_SYZ_act1
		dc.w id_SYZ_act2
		dc.w id_SYZ_act3
		dc.w id_LZ_act1
		dc.w id_LZ_act2
		dc.w id_LZ_act3
		dc.w id_SLZ_act1
		dc.w id_SLZ_act2
		dc.w id_SLZ_act3
	endif
	dc.w id_SBZ_act1
	dc.w id_SBZ_act2
	dc.w id_LZ_act4		; Scrap Brain Zone 3
	dc.w id_FZ		; Final Zone
	dc.w id_SS<<8		; Special Stage (dummy value)
	dc.w $8000		; Sound Test
LevSel_PtrsEnd:	even