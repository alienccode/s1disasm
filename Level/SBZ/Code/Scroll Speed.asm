BgScroll_SBZ:
	if Revision=0
		asl.l	#4,d0
		asl.l	#1,d0
		asr.l	#8,d0
	else
		andi.w	#$7F8,d0
		asr.w	#3,d0
		addq.w	#1,d0
	endif
		move.w	d0,(v_bgscreenposy).w
		rts
