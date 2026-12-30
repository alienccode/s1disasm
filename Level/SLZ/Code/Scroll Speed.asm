BgScroll_SLZ:
		asr.l	#1,d0
		addi.w	#$C0,d0
		move.w	d0,(v_bgscreenposy).w
	if Revision<>0
		clr.l	(v_bgscreenposx).w
	endif
		rts
