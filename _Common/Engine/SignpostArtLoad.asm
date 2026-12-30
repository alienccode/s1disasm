; ===========================================================================
; ---------------------------------------------------------------------------
; End-of-act signpost pattern loading subroutine. Also locks left boundary.
; ---------------------------------------------------------------------------

SignpostArtLoad:
		tst.w	(v_debuguse).w			; is debug mode being used?
		bne.w	.return				; if yes, do not lock screen or load art
		cmpi.b	#act3,(v_act).w			; is this a third act?
		beq.s	.return				; if yes, don't load art (due to the boss fight)

		move.w	(v_screenposx).w,d0		; get current X-camera position
		move.w	(v_limitright2).w,d1		; get right level boundary
		subi.w	#$100,d1			; check for $100 pixels before the right boundary
		cmp.w	d1,d0				; has Sonic reached the right edge of the level?
		blt.s	.return				; if not, branch

		tst.b	(f_timecount).w			; has time already stopped from touching the signpost?
		beq.s	.return				; if yes, branch
		cmp.w	(v_limitleft2).w,d1		; has left boundary already been locked?
		beq.s	.return				; if yes, branch
		move.w	d1,(v_limitleft2).w		; lock left level boundary to current screen position
		moveq	#plcid_Signpost,d0		; load signpost, hidden points, giant ring flash patterns
		bra.w	NewPLC				; add to new PLC queue

.return:
		rts					; return
; End of function SignpostArtLoad