; ---------------------------------------------------------------------------
; Object 4D - lava geyser / lavafall (MZ)
; ---------------------------------------------------------------------------

LavaGeyser:
		moveq	#0,d0
		move.b	obRoutine(a0),d0
		move.w	Geyser_Index(pc,d0.w),d1
	if FixBugs
		; The call to DisplaySprite has been moved to prevent a
		; display-and-delete bug.
		jmp	Geyser_Index(pc,d1.w)
	else
		jsr	Geyser_Index(pc,d1.w)
		bra.w	DisplaySprite
	endif
; ===========================================================================
Geyser_Index:	dc.w Geyser_Main-Geyser_Index
		dc.w Geyser_Action-Geyser_Index
		dc.w Geyser_Middle-Geyser_Index
		dc.w Geyser_Delete-Geyser_Index

Geyser_Speeds:	dc.w $FB00, 0
; ===========================================================================

Geyser_Main:	; Routine 0
		addq.b	#2,obRoutine(a0)
		move.w	obY(a0),objoff_30(a0)
		tst.b	obSubtype(a0)
		beq.s	.isgeyser
		subi.w	#$250,obY(a0)

.isgeyser:
		moveq	#0,d0
		move.b	obSubtype(a0),d0
		add.w	d0,d0
		move.w	Geyser_Speeds(pc,d0.w),obVelY(a0)
		movea.l	a0,a1
		moveq	#1,d1
		bsr.s	.makelava
		bra.s	.activate
; ===========================================================================

.loop:
		bsr.w	FindNextFreeObj
		bne.s	.fail

.makelava:
		_move.b	#id_LavaGeyser,obID(a1)
		move.l	#Map_Geyser,obMap(a1)
		move.w	#ArtTile_MZ_Lava|Tile_Pal4,obGfx(a1)
		move.b	#4,obRender(a1)
		move.b	#$20,obActWid(a1)
		move.w	obX(a0),obX(a1)
		move.w	obY(a0),obY(a1)
		move.b	obSubtype(a0),obSubtype(a1)
		move.b	#1,obPriority(a1)
		move.b	#5,obAnim(a1)
		tst.b	obSubtype(a0)
		beq.s	.fail
		move.b	#2,obAnim(a1)

.fail:
		dbf	d1,.loop
		rts
; ===========================================================================

.activate:
		addi.w	#$60,obY(a1)
		move.w	objoff_30(a0),objoff_30(a1)
		addi.w	#$60,objoff_30(a1)
		move.b	#$93,obColType(a1)
		move.b	#$80,obHeight(a1)
		bset	#4,obRender(a1)
		addq.b	#4,obRoutine(a1)
		move.l	a0,objoff_3C(a1)
		tst.b	obSubtype(a0)
		beq.s	.sound
		moveq	#0,d1
		bsr.w	.loop
		addq.b	#2,obRoutine(a1)
		bset	#4,obGfx(a1)
		addi.w	#$100,obY(a1)
		move.b	#0,obPriority(a1)
		move.w	objoff_30(a0),objoff_30(a1)
		move.l	objoff_3C(a0),objoff_3C(a1)
		move.b	#0,obSubtype(a0)

.sound:
		move.w	#sfx_Burning,d0
		jsr	(QueueSound2).l	; play flame sound

Geyser_Action:	; Routine 2
		moveq	#0,d0
		move.b	obSubtype(a0),d0
		add.w	d0,d0
		move.w	Geyser_Types(pc,d0.w),d1
		jsr	Geyser_Types(pc,d1.w)
		bsr.w	SpeedToPos
		lea	(Ani_Geyser).l,a1
		bsr.w	AnimateSprite

Geyser_ChkDel:
		out_of_range.w	DeleteObject
	if FixBugs
		; Moved to prevent a delete-and-display bug.
		bra.w	DisplaySprite
	else
		rts
	endif
; ===========================================================================
Geyser_Types:	dc.w Geyser_Type00-Geyser_Types
		dc.w Geyser_Type01-Geyser_Types
; ===========================================================================

Geyser_Type00:
		addi.w	#$18,obVelY(a0)	; increase object's falling speed
		move.w	objoff_30(a0),d0
		cmp.w	obY(a0),d0
		bhs.s	locret_EFDA
		addq.b	#4,obRoutine(a0)
		movea.l	objoff_3C(a0),a1
		move.b	#3,obAnim(a1)

locret_EFDA:
		rts
; ===========================================================================

Geyser_Type01:
		addi.w	#$18,obVelY(a0)	; increase object's falling speed
		move.w	objoff_30(a0),d0
		cmp.w	obY(a0),d0
		bhs.s	locret_EFFA
		addq.b	#4,obRoutine(a0)
		movea.l	objoff_3C(a0),a1
		move.b	#1,obAnim(a1)

locret_EFFA:
		rts
; ===========================================================================

Geyser_Middle:	; Routine 4
		movea.l	objoff_3C(a0),a1
		cmpi.b	#6,obRoutine(a1)
		beq.w	Geyser_Delete
		move.w	obY(a1),d0
		addi.w	#$60,d0
		move.w	d0,obY(a0)
		sub.w	objoff_30(a0),d0
		neg.w	d0
		moveq	#8,d1
		cmpi.w	#$40,d0
		bge.s	loc_F026
		moveq	#$B,d1

loc_F026:
		cmpi.w	#$80,d0
		ble.s	loc_F02E
		moveq	#$E,d1

loc_F02E:
		subq.b	#1,obTimeFrame(a0)
		bpl.s	loc_F04C
		move.b	#7,obTimeFrame(a0)
		addq.b	#1,obAniFrame(a0)
		cmpi.b	#2,obAniFrame(a0)
		blo.s	loc_F04C
		move.b	#0,obAniFrame(a0)

loc_F04C:
		move.b	obAniFrame(a0),d0
		add.b	d1,d0
		move.b	d0,obFrame(a0)
		bra.w	Geyser_ChkDel
; ===========================================================================

Geyser_Delete:	; Routine 6
		bra.w	DeleteObject
