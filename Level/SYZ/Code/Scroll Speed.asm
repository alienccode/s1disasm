BgScroll_SYZ:
		asl.l	#4,d0
		move.l	d0,d2
		asl.l	#1,d0
		add.l	d2,d0
		asr.l	#8,d0
	if Revision=0
		move.w	d0,(v_bgscreenposy).w
		move.w	d0,(v_bg2screenposy).w
	else
		addq.w	#1,d0
		move.w	d0,(v_bgscreenposy).w
		clr.l	(v_bgscreenposx).w
	endif
		rts
