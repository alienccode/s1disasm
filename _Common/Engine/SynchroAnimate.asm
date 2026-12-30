; ===========================================================================
; ---------------------------------------------------------------------------
; Subroutine to change synchronised animation variables (rings, giant rings)
; ---------------------------------------------------------------------------

SynchroAnimate:

; Used for GHZ spiked log
Sync1:
		subq.b	#1,(v_ani0_time).w		; has first timer reached 0?
		bpl.s	Sync2				; if not, branch
		move.b	#12-1,(v_ani0_time).w		; reset first timer to 12 frames
		subq.b	#1,(v_ani0_frame).w		; go to next frame (backwards)
		andi.b	#7,(v_ani0_frame).w 		; limit to frames 0-7

; Used for rings and giant rings
Sync2:
		subq.b	#1,(v_ani1_time).w		; has second timer reached 0?
		bpl.s	Sync3				; if not, branch
		move.b	#8-1,(v_ani1_time).w		; reset second timer to 8 frames
		addq.b	#1,(v_ani1_frame).w		; go to next frame
		andi.b	#3,(v_ani1_frame).w		; limit to frames 0-3

; Used for nothing
Sync3:
		subq.b	#1,(v_ani2_time).w		; has third timer reached 0?
		bpl.s	Sync4				; if not, branch
		move.b	#8-1,(v_ani2_time).w		; reset third timer to 8 frames
		addq.b	#1,(v_ani2_frame).w		; go to next frame
		cmpi.b	#6,(v_ani2_frame).w		; limit to frames 0-5
		blo.s	Sync4				; if still frame 0-5, branch
		move.b	#0,(v_ani2_frame).w		; set to frame 0 when it reached frame 6

; Used for bouncing rings
Sync4:
		tst.b	(v_ani3_time).w			; is ring loss timer active at all?
		beq.s	SyncEnd				; if not, don't advance animation
		moveq	#0,d0				; clear d0
		move.b	(v_ani3_time).w,d0		; get remaining ring loss timer
		add.w	(v_ani3_buf).w,d0		; add buffered timer value
		move.w	d0,(v_ani3_buf).w		; set that as new buffered timer
		rol.w	#7,d0				; align for speed
		andi.w	#3,d0				; limit to frames 0-3
		move.b	d0,(v_ani3_frame).w		; set as current frame for lost rings
		subq.b	#1,(v_ani3_time).w		; decrease ring loss timer

SyncEnd:
		rts					; return
; End of function SynchroAnimate