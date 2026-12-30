; ---------------------------------------------------------------------------
; Object 37 - rings flying out of Sonic when he's hit
; ---------------------------------------------------------------------------

RingLoss:
		moveq	#0,d0
		move.b	obRoutine(a0),d0
		move.w	RLoss_Index(pc,d0.w),d1
		jmp	RLoss_Index(pc,d1.w)
; ===========================================================================
RLoss_Index:	dc.w RLoss_Count-RLoss_Index
		dc.w RLoss_Bounce-RLoss_Index
		dc.w RLoss_Collect-RLoss_Index
		dc.w RLoss_Sparkle-RLoss_Index
		dc.w RLoss_Delete-RLoss_Index
; ===========================================================================

RLoss_Count:	; Routine 0
		movea.l	a0,a1
		moveq	#0,d5
		move.w	(v_rings).w,d5	; check number of rings you have
		moveq	#32,d0
		cmp.w	d0,d5		; do you have 32 or more?
		blo.s	.belowmax	; if not, branch
		move.w	d0,d5		; if yes, set d5 to 32

.belowmax:
		subq.w	#1,d5
		move.w	#$288,d4
		bra.s	.makerings
; ===========================================================================

.loop:
		bsr.w	FindFreeObj
		bne.w	.resetcounter

.makerings:
		_move.b	#id_RingLoss,obID(a1) ; load bouncing ring object
		addq.b	#2,obRoutine(a1)
		move.b	#8,obHeight(a1)
		move.b	#8,obWidth(a1)
		move.w	obX(a0),obX(a1)
		move.w	obY(a0),obY(a1)
		move.l	#Map_Ring,obMap(a1)
		move.w	#ArtTile_Ring|Tile_Pal2,obGfx(a1)
		move.b	#4,obRender(a1)
		move.b	#3,obPriority(a1)
		move.b	#$47,obColType(a1)
		move.b	#8,obActWid(a1)
	if FixBugs=0
		; This resets the timer for all spilled rings,
		; even if they were already close to getting deleted
		; https://info.sonicretro.org/SCHG_How-to:Fix_Ring_Timers
		move.b	#-1,(v_ani3_time).w
	endif
		tst.w	d4
		bmi.s	.loc_9D62
		move.w	d4,d0
		bsr.w	CalcSine
		move.w	d4,d2
		lsr.w	#8,d2
		asl.w	d2,d0
		asl.w	d2,d1
		move.w	d0,d2
		move.w	d1,d3
		addi.b	#$10,d4
		bcc.s	.loc_9D62
		subi.w	#$80,d4
		bcc.s	.loc_9D62
		move.w	#$288,d4

.loc_9D62:
		move.w	d2,obVelX(a1)
		move.w	d3,obVelY(a1)
		neg.w	d2
		neg.w	d4
		dbf	d5,.loop	; repeat for number of rings (max 31)

.resetcounter:
		move.w	#0,(v_rings).w	; reset number of rings to zero
		move.b	#$80,(f_ringcount).w ; update ring counter
		move.b	#0,(v_lifecount).w

	if FixBugs
		; Fix Ring Timers
		; https://info.sonicretro.org/SCHG_How-to:Fix_Ring_Timers
		moveq	#-1,d0			; Move 255 to d0
		move.b	d0,obDelayAni(a0)	; Move d0 to new timer
		move.b	d0,(v_ani3_time).w	; Move d0 to old timer (for animated purposes)
	endif
		move.w	#sfx_RingLoss,d0
		jsr	(QueueSound2).l	; play ring loss sound

RLoss_Bounce:	; Routine 2
		move.b	(v_ani3_frame).w,obFrame(a0)
		bsr.w	SpeedToPos
		addi.w	#$18,obVelY(a0)
		bmi.s	.chkdel
		move.b	(v_vblank_byte).w,d0
		add.b	d7,d0
		andi.b	#3,d0
		bne.s	.chkdel
		jsr	(ObjFloorDist).l
		tst.w	d1
		bpl.s	.chkdel
		add.w	d1,obY(a0)
		move.w	obVelY(a0),d0
		asr.w	#2,d0
		sub.w	d0,obVelY(a0)
		neg.w	obVelY(a0)

.chkdel:
	if FixBugs
		; Fix Ring Timers
		; https://info.sonicretro.org/SCHG_How-to:Fix_Ring_Timers
		subq.b	#1,obDelayAni(a0)	; Subtract 1
		beq.w	DeleteObject		; If 0, delete
	else
		tst.b	(v_ani3_time).w
		beq.s	RLoss_Delete
	endif

	if FixBugs
		; Fix Accidental Deletion of Scattered Rings
		; https://info.sonicretro.org/SCHG_How-to:Fix_Accidental_Deletion_of_Scattered_Rings
		tst.w	(v_limittop2).w		; is vertical wrapping enabled?
		bmi.w	DisplaySprite		; if so, don't delete rings by boundary
	endif
		move.w	(v_limitbtm2).w,d0
		addi.w	#$E0,d0
		cmp.w	obY(a0),d0	; has object moved below level boundary?
		blo.s	RLoss_Delete	; if yes, branch
		bra.w	DisplaySprite
; ===========================================================================

RLoss_Collect:	; Routine 4
		addq.b	#2,obRoutine(a0)
		move.b	#0,obColType(a0)
		move.b	#1,obPriority(a0)
		bsr.w	CollectRing

RLoss_Sparkle:	; Routine 6
		lea	(Ani_Ring).l,a1
		bsr.w	AnimateSprite
		bra.w	DisplaySprite
; ===========================================================================

RLoss_Delete:	; Routine 8
		bra.w	DeleteObject
