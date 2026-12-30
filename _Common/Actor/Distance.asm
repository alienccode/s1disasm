; ---------------------------------------------------------------------------
; Subroutine to	calculate distance from Sonic to the wall in front of him
; ---------------------------------------------------------------------------

Sonic_CalcRoomAhead:
		move.l	obX(a0),d3
		move.l	obY(a0),d2
		move.w	obVelX(a0),d1
		ext.l	d1
		asl.l	#8,d1
		add.l	d1,d3
		move.w	obVelY(a0),d1
		ext.l	d1
		asl.l	#8,d1
		add.l	d1,d2
		swap	d2
		swap	d3
		move.b	d0,(v_anglebuffer).w
		move.b	d0,(v_anglebuffer2).w
		move.b	d0,d1
		addi.b	#$20,d0
		bpl.s	loc_14D1A
		move.b	d1,d0
		bpl.s	loc_14D14
		subq.b	#1,d0

loc_14D14:
		addi.b	#$20,d0
		bra.s	loc_14D24
; ===========================================================================

loc_14D1A:
		move.b	d1,d0
		bpl.s	loc_14D20
		addq.b	#1,d0

loc_14D20:
		addi.b	#$1F,d0

loc_14D24:
		andi.b	#$C0,d0
		beq.w	Sonic_FindFloor_Quick
		cmpi.b	#$80,d0
		beq.w	Sonic_FindCeiling_Quick
		andi.b	#$38,d1
		bne.s	loc_14D3C
		addq.w	#8,d2
	if FixBugs
		; Fix push sensor position while rolling
		btst	#2,obStatus(a0)	; Is Sonic rolling?
		beq.s	loc_14D3C	; If not, branch
		subq.w	#5,d2		; If so, move push sensor up a bit
	endif

loc_14D3C:
		cmpi.b	#$40,d0
		beq.w	Sonic_FindWallLeft_Quick
		bra.w	Sonic_FindWallRight_Quick
; End of function Sonic_CalcRoomAhead


; ---------------------------------------------------------------------------
; Subroutine to	calculate distance from Sonic's head to the ceiling
; ---------------------------------------------------------------------------

Sonic_CalcHeadroom:
		move.b	d0,(v_anglebuffer).w
		move.b	d0,(v_anglebuffer2).w
		addi.b	#$20,d0
		andi.b	#$C0,d0
		cmpi.b	#$40,d0
		beq.w	Sonic_FindWallLeft
		cmpi.b	#$80,d0
		beq.w	Sonic_FindCeiling
		cmpi.b	#$C0,d0
		beq.w	Sonic_FindWallRight
; End of function Sonic_CalcHeadroom
