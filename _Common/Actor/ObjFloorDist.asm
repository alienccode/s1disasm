; ---------------------------------------------------------------------------
; Subroutine to	find distance to floor
; ---------------------------------------------------------------------------

Sonic_FindFloor:
		move.w	obY(a0),d2
		move.w	obX(a0),d3
		moveq	#0,d0
		move.b	obHeight(a0),d0
		ext.w	d0
		add.w	d0,d2
		move.b	obWidth(a0),d0
		ext.w	d0
		add.w	d0,d3
		lea	(v_anglebuffer).w,a4
		movea.w	#$10,a3
		move.w	#0,d6
		moveq	#$D,d5
		bsr.w	FindFloor
	if FixBugs
		move.w	d4,-(sp)
	endif
		move.w	d1,-(sp)
		move.w	obY(a0),d2
		move.w	obX(a0),d3
		moveq	#0,d0
		move.b	obHeight(a0),d0
		ext.w	d0
		add.w	d0,d2
		move.b	obWidth(a0),d0
		ext.w	d0
		sub.w	d0,d3
		lea	(v_anglebuffer2).w,a4
		movea.w	#$10,a3
		move.w	#0,d6
		moveq	#$D,d5
		bsr.w	FindFloor
		move.w	(sp)+,d0
	if FixBugs
		move.w	(sp)+,d5
	endif
		move.b	#0,d2

Sonic_FindSmaller:
		move.b	(v_anglebuffer2).w,d3
		cmp.w	d0,d1
		ble.s	loc_14DDE
		move.b	(v_anglebuffer).w,d3
		exg.l	d0,d1
	if FixBugs
		exg.l	d5,d4
	endif

loc_14DDE:
		btst	#0,d3
		beq.s	locret_14DE6
		move.b	d2,d3

locret_14DE6:
		rts
; End of function Sonic_FindFloor


; ---------------------------------------------------------------------------
; Subroutine to	find distance to floor, no width/height checks
; ---------------------------------------------------------------------------

Sonic_FindFloor_Quick_UsePos: ; not called from anywhere
		move.w	obY(a0),d2
		move.w	obX(a0),d3

Sonic_FindFloor_Quick:
		addi.w	#$A,d2
		lea	(v_anglebuffer).w,a4
		movea.w	#$10,a3
		move.w	#0,d6
		moveq	#$E,d5
		bsr.w	FindFloor
		move.b	#0,d2

Sonic_SnapAngle:
		move.b	(v_anglebuffer).w,d3
		btst	#0,d3
		beq.s	.no_angle_snap	; branch if bit 0 of angle is clear
		move.b	d2,d3		; snap angle to 0, $40, $80 or $C0

	.no_angle_snap:
		rts
; End of function Sonic_FindFloor_Quick
; ===========================================================================

; ---------------------------------------------------------------------------
; Subroutine to find the distance of an object to the floor

; input:
;	d3 = x-pos. of object (ObjFloorDist2 only)

; output:
;	d1 = distance to the floor
;	d3 = floor angle
;	a1 = address within 256x256 mappings where object is standing
;	     (refers to a 16x16 tile number)
;	(a4) = floor angle
; ---------------------------------------------------------------------------

ObjFloorDist:
		move.w	obX(a0),d3


ObjFloorDist2:
		move.w	obY(a0),d2
		moveq	#0,d0
		move.b	obHeight(a0),d0
		ext.w	d0
		add.w	d0,d2
		lea	(v_anglebuffer).w,a4
		move.b	#0,(a4)
		movea.w	#$10,a3		; height of a 16x16 tile
		move.w	#0,d6
		moveq	#$D,d5		; bit to test for solidness
		bsr.w	FindFloor
		move.b	(v_anglebuffer).w,d3
		btst	#0,d3
		beq.s	locret_14E4E
		move.b	#0,d3

locret_14E4E:
		rts
; End of function ObjFloorDist
