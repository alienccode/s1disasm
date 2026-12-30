; ===========================================================================
; ---------------------------------------------------------------------------
; Collision index pointer loading subroutine
; ---------------------------------------------------------------------------

ColIndexLoad:
		moveq	#0,d0				; clear d0
		move.b	(v_zone).w,d0			; get current zone ID
		lsl.w	#2,d0				; multiply by 4 for long-based indexing
		move.l	ColPointers(pc,d0.w),(v_collindex).w ; set collision index pointer for current zone
		rts					; return
; End of function ColIndexLoad