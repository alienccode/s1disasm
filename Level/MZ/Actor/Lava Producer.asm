; ---------------------------------------------------------------------------
; Object 4C - lava geyser / lavafall producer (MZ)
; ---------------------------------------------------------------------------

GeyserMaker:
		moveq	#0,d0
		move.b	obRoutine(a0),d0
		move.w	GMake_Index(pc,d0.w),d1
	if FixBugs
		; Deletion has been changed to eliminate potential
		; double-delete and display-and-delete bugs.
		jmp	GMake_Index(pc,d1.w)
	else
		jsr	GMake_Index(pc,d1.w)
		bra.w	Geyser_ChkDel
	endif
; ===========================================================================
GMake_Index:	dc.w GMake_Main-GMake_Index
		dc.w GMake_Wait-GMake_Index
		dc.w GMake_ChkType-GMake_Index
		dc.w GMake_MakeLava-GMake_Index
		dc.w GMake_Display-GMake_Index
		dc.w GMake_Delete-GMake_Index

gmake_time = objoff_34		; time delay (2 bytes)
gmake_timer = objoff_32		; current time remaining (2 bytes)
gmake_parent = objoff_3C		; address of parent object
; ===========================================================================

GMake_Main:	; Routine 0
		addq.b	#2,obRoutine(a0)
		move.l	#Map_Geyser,obMap(a0)
		move.w	#ArtTile_MZ_Lava|Tile_Pal4|Tile_Prio,obGfx(a0)
		move.b	#4,obRender(a0)
		move.b	#1,obPriority(a0)
		move.b	#$38,obActWid(a0)
		move.w	#120,gmake_time(a0) ; set time delay to 2 seconds

GMake_Wait:	; Routine 2
		subq.w	#1,gmake_timer(a0) ; decrement timer
		bpl.s	.cancel		; if time remains, branch

		move.w	gmake_time(a0),gmake_timer(a0) ; reset timer
		move.w	(v_player+obY).w,d0
		move.w	obY(a0),d1
		cmp.w	d1,d0
		bhs.s	.cancel
		subi.w	#$170,d1
		cmp.w	d1,d0
		blo.s	.cancel
		addq.b	#2,obRoutine(a0) ; if Sonic is within range, goto GMake_ChkType

.cancel:
	if FixBugs
		; Deletion has been changed to eliminate potential
		; double-delete and display-and-delete bugs.
		out_of_range.w	DeleteObject
	endif
		rts
; ===========================================================================

GMake_MakeLava:	; Routine 6
		addq.b	#2,obRoutine(a0)
		bsr.w	FindNextFreeObj
		bne.s	.fail
		_move.b	#id_LavaGeyser,obID(a1) ; load lavafall object
		move.w	obX(a0),obX(a1)
		move.w	obY(a0),obY(a1)
		move.b	obSubtype(a0),obSubtype(a1)
		move.l	a0,gmake_parent(a1)

.fail:
		move.b	#1,obAnim(a0)
		tst.b	obSubtype(a0)	; is object type 0 (geyser) ?
		beq.s	.isgeyser	; if yes, branch
		move.b	#4,obAnim(a0)
		bra.s	GMake_Display
; ===========================================================================

.isgeyser:
		movea.l	gmake_parent(a0),a1 ; get parent object address
		bset	#1,obStatus(a1)
		move.w	#-$580,obVelY(a1)
		bra.s	GMake_Display
; ===========================================================================

GMake_ChkType:	; Routine 4
		tst.b	obSubtype(a0)	; is object type 00 (geyser) ?
		beq.s	GMake_Display	; if yes, branch
		addq.b	#2,obRoutine(a0)
	if FixBugs
		; Deletion has been changed to eliminate potential
		; double-delete and display-and-delete bugs.
		out_of_range.w	DeleteObject
	endif
		rts
; ===========================================================================

GMake_Display:	; Routine 8
	if FixBugs
		; Deletion has been changed to eliminate potential
		; double-delete and display-and-delete bugs.
		out_of_range.w	DeleteObject
	endif
		lea	(Ani_Geyser).l,a1
		bsr.w	AnimateSprite
		bsr.w	DisplaySprite
		rts
; ===========================================================================

GMake_Delete:	; Routine $A
		move.b	#0,obAnim(a0)
		move.b	#2,obRoutine(a0)
		tst.b	obSubtype(a0)
		beq.w	DeleteObject
	if FixBugs
		; Deletion has been changed to eliminate potential
		; double-delete and display-and-delete bugs.
		out_of_range.w	DeleteObject
	endif
		rts
