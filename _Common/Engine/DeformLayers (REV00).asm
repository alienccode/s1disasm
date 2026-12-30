DeformLayers:
		tst.b	(f_nobgscroll).w
		beq.s	.bgscroll
		rts
; ===========================================================================

	.bgscroll:
		clr.w	(v_fg_scroll_flags).w
		clr.w	(v_bg1_scroll_flags).w
		clr.w	(v_bg2_scroll_flags).w
		clr.w	(v_bg3_scroll_flags).w
		bsr.w	ScrollHoriz
		bsr.w	ScrollVertical
		bsr.w	DynamicLevelEvents
		move.w	(v_screenposx).w,(v_scrposx_vdp).w
		move.w	(v_screenposy).w,(v_scrposy_vdp).w
		move.w	(v_bgscreenposx).w,(v_bgscrposx_vdp).w
		move.w	(v_bgscreenposy).w,(v_bgscrposy_vdp).w
		move.w	(v_bg3screenposx).w,(v_bg3scrposx_vdp).w
		move.w	(v_bg3screenposy).w,(v_bg3scrposy_vdp).w
		moveq	#0,d0
		move.b	(v_zone).w,d0
		add.w	d0,d0
		move.w	Deform_Index(pc,d0.w),d0
		jmp	Deform_Index(pc,d0.w)
; End of function DeformLayers