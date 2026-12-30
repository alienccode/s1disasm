; ---------------------------------------------------------------------------
; Subroutine to animate level graphics
; ---------------------------------------------------------------------------

AnimateLevelGfx:
		tst.w	(f_pause).w	; is the game paused?
		bne.s	.ispaused	; if yes, branch
		lea	(vdp_data_port).l,a6
		bsr.w	DynArt_GiantRing
		moveq	#0,d0
		move.b	(v_zone).w,d0
		add.w	d0,d0
		move.w	DynArt_Index(pc,d0.w),d0
		jmp	DynArt_Index(pc,d0.w)

.ispaused:
		rts
