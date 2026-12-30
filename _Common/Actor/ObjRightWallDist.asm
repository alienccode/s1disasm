; ===========================================================================
; ---------------------------------------------------------------------------
; Subroutine to	find distance to right wall when Sonic is moving vertically
; ---------------------------------------------------------------------------

Sonic_FindWallRight:
		move.w	obY(a0),d2
		move.w	obX(a0),d3
		moveq	#0,d0
		move.b	obWidth(a0),d0
		ext.w	d0
		sub.w	d0,d2
		move.b	obHeight(a0),d0
		ext.w	d0
		add.w	d0,d3
		lea	(v_anglebuffer).w,a4
		movea.w	#$10,a3
		move.w	#0,d6
		moveq	#$E,d5
		bsr.w	FindWall
	if FixBugs
		move.w	d4,-(sp)
	endif
		move.w	d1,-(sp)
		move.w	obY(a0),d2
		move.w	obX(a0),d3
		moveq	#0,d0
		move.b	obWidth(a0),d0
		ext.w	d0
		add.w	d0,d2
		move.b	obHeight(a0),d0
		ext.w	d0
		add.w	d0,d3
		lea	(v_anglebuffer2).w,a4
		movea.w	#$10,a3
		move.w	#0,d6
		moveq	#$E,d5
		bsr.w	FindWall
		move.w	(sp)+,d0
	if FixBugs
		move.w	(sp)+,d5
	endif
		move.b	#-$40,d2
		bra.w	Sonic_FindSmaller
; End of function Sonic_FindWallRight


; ---------------------------------------------------------------------------
; Subroutine to	find distance to right wall when moving vertically,
; no width/height checks
; ---------------------------------------------------------------------------

Sonic_FindWallRight_Quick_UsePos:
		move.w	obY(a0),d2
		move.w	obX(a0),d3

Sonic_FindWallRight_Quick:
		addi.w	#$A,d3
		lea	(v_anglebuffer).w,a4
		movea.w	#$10,a3
		move.w	#0,d6
		moveq	#$E,d5
		bsr.w	FindWall
		move.b	#-$40,d2
		bra.w	Sonic_SnapAngle
; End of function Sonic_FindWallRight_Quick


; ---------------------------------------------------------------------------
; Subroutine to find the distance of an object to the wall to its right.
; Runs FindWall without the need for inputs, using object RAM instead.
; ---------------------------------------------------------------------------

; FindWallRightObj:
ObjHitWallRight:
		add.w	obX(a0),d3
		move.w	obY(a0),d2
		lea	(v_anglebuffer).w,a4
		move.b	#0,(a4)
		movea.w	#$10,a3
		move.w	#0,d6
		moveq	#$E,d5
		bsr.w	FindWall
		move.b	(v_anglebuffer).w,d3
		btst	#0,d3
		beq.s	.return
		move.b	#-$40,d3

	.return:
		rts
; End of function ObjHitWallRight