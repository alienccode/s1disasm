; ---------------------------------------------------------------------------
; Subroutine to find distance to left wall when Sonic is moving vertically
; ---------------------------------------------------------------------------

Sonic_FindWallLeft:
		move.w	obY(a0),d2
		move.w	obX(a0),d3
		moveq	#0,d0
		move.b	obWidth(a0),d0
		ext.w	d0
		sub.w	d0,d2
		move.b	obHeight(a0),d0
		ext.w	d0
		sub.w	d0,d3
		eori.w	#$F,d3
		lea	(v_anglebuffer).w,a4
		movea.w	#-$10,a3
		move.w	#$800,d6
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
		sub.w	d0,d3
		eori.w	#$F,d3
		lea	(v_anglebuffer2).w,a4
		movea.w	#-$10,a3
		move.w	#$800,d6
		moveq	#$E,d5
		bsr.w	FindWall
		move.w	(sp)+,d0
	if FixBugs
		move.w	(sp)+,d5
	endif
		move.b	#$40,d2
		bra.w	Sonic_FindSmaller
; End of function Sonic_FindWallLeft


; ---------------------------------------------------------------------------
; Subroutine to	find distance to left wall when moving vertically,
; no width/height checks
; ---------------------------------------------------------------------------

Sonic_FindWallLeft_Quick_UsePos:
		move.w	obY(a0),d2
		move.w	obX(a0),d3

Sonic_FindWallLeft_Quick:
		subi.w	#$A,d3
		eori.w	#$F,d3
		lea	(v_anglebuffer).w,a4
		movea.w	#-$10,a3
		move.w	#$800,d6
		moveq	#$E,d5
		bsr.w	FindWall
		move.b	#$40,d2
		bra.w	Sonic_SnapAngle
; End of function Sonic_FindWallLeft_Quick


; ---------------------------------------------------------------------------
; Subroutine to find the distance of an object to the wall to its left
; Runs FindWall without the need for inputs, taking inputs from local OST variables
; ---------------------------------------------------------------------------

; FindWallLeftObj:
ObjHitWallLeft:
		add.w	obX(a0),d3
		move.w	obY(a0),d2
	if FixBugs
		; Engine bug: colliding with left walls is erratic with this function.
		; The cause is this: a missing instruction to flip collision on the found
		; 16x16 block; this one:
		eori.w	#$F,d3
	endif
		lea	(v_anglebuffer).w,a4
		move.b	#0,(a4)
		movea.w	#-$10,a3
		move.w	#$800,d6
		moveq	#$E,d5
		bsr.w	FindWall
		move.b	(v_anglebuffer).w,d3
		btst	#0,d3
		beq.s	.return
		move.b	#$40,d3

	.return:
		rts
; End of function ObjHitWallLeft
