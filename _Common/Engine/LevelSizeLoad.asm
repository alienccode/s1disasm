; ---------------------------------------------------------------------------
; Subroutine to load level boundaries and start locations
; ---------------------------------------------------------------------------

LevelSizeLoad:
		moveq	#0,d0
		move.b	d0,(v_unused7).w
		move.b	d0,(v_unused8).w
		move.b	d0,(v_unused9).w
		move.b	d0,(v_unused10).w
		move.b	d0,(v_dle_routine).w
	if FixBugs
		; Fix title screen not always scrolling after a game over
		move.b	d0,(f_nobgscroll).w
	endif
		move.w	(v_zone).w,d0
		lsl.b	#6,d0
		lsr.w	#4,d0
		move.w	d0,d1
		add.w	d0,d0
		add.w	d1,d0
		lea	LevelSizeArray(pc,d0.w),a0 ; load level boundaries
		move.w	(a0)+,d0
		move.w	d0,(v_unused11).w
		move.l	(a0)+,d0
		move.l	d0,(v_limitleft2).w
		move.l	d0,(v_limitleft1).w
		move.l	(a0)+,d0
		move.l	d0,(v_limittop2).w
		move.l	d0,(v_limittop1).w
		move.w	(v_limitleft2).w,d0
		addi.w	#$240,d0
		move.w	d0,(v_limitleft3).w
		move.w	#$1010,(v_fg_xblock).w ; and v_fg_yblock
		move.w	(a0)+,d0
		move.w	d0,(v_lookshift).w
		bra.w	LevSz_ChkLamp

LevelSizeArray: include "_Common/Index/Level Size.asm"
	even
EndingStLocArray: include "_Common/Index/Ending Start.asm"
	even

; ===========================================================================
; ---------------------------------------------------------------------------
; Continuation from
; ---------------------------------------------------------------------------

LevSz_ChkLamp:
		tst.b	(v_lastlamp).w	; have any lampposts been hit?
		beq.s	LevSz_StartLoc	; if not, branch

		jsr	(Lamp_LoadInfo).l
		move.w	(v_player+obX).w,d1
		move.w	(v_player+obY).w,d0
		bra.s	LevSz_SkipStartPos
; ===========================================================================

LevSz_StartLoc:
	if FixBugs
		; Fix title screen position
		; https://info.sonicretro.org/SCHG_How-to:Fix_the_Title_Screen_position_in_Sonic_1#Fix_vertical_position_after_editing_GHZ1
		cmpi.b	#id_Title,(v_gamemode).w	; is this the title screen?
		bne.s	LevSz_NotTitle			; if not, branch
		move.w	#$0050,d1			; X coordinate (this also dictates the little delay before the title screen starts scrolling)
		move.w	#$03B0,d0			; Y coordinate
		move.w	d1,(v_player+obX).w		; set X coordinate
		move.w	d0,(v_player+obY).w		; set Y coordinate
		bra.s	LevSz_SkipStartPos		; skip normal logic
LevSz_NotTitle:
	endif
		move.w	(v_zone).w,d0
		lsl.b	#6,d0
		lsr.w	#4,d0
		lea	StartLocArray(pc,d0.w),a1 ; load Sonic's start location
		tst.w	(f_demo).w	; is ending demo mode on?
		bpl.s	LevSz_SonicPos	; if not, branch

		move.w	(v_creditsnum).w,d0
		subq.w	#1,d0
		lsl.w	#2,d0
		lea	EndingStLocArray(pc,d0.w),a1 ; load Sonic's start location

LevSz_SonicPos:
		moveq	#0,d1
		move.w	(a1)+,d1
		move.w	d1,(v_player+obX).w ; set Sonic's position on x-axis
		moveq	#0,d0
		move.w	(a1),d0
		move.w	d0,(v_player+obY).w ; set Sonic's position on y-axis

SetScreen:
LevSz_SkipStartPos:
		subi.w	#160,d1		; is Sonic more than 160px from left edge?
		bcc.s	SetScr_WithinLeft ; if yes, branch
		moveq	#0,d1

SetScr_WithinLeft:
		move.w	(v_limitright2).w,d2
		cmp.w	d2,d1		; is Sonic inside the right edge?
		blo.s	SetScr_WithinRight ; if yes, branch
		move.w	d2,d1

SetScr_WithinRight:
		move.w	d1,(v_screenposx).w ; set horizontal screen position

		subi.w	#96,d0		; is Sonic within 96px of upper edge?
		bcc.s	SetScr_WithinTop ; if yes, branch
		moveq	#0,d0

SetScr_WithinTop:
		cmp.w	(v_limitbtm2).w,d0 ; is Sonic above the bottom edge?
		blt.s	SetScr_WithinBottom ; if yes, branch
		move.w	(v_limitbtm2).w,d0

SetScr_WithinBottom:
		move.w	d0,(v_screenposy).w ; set vertical screen position
		bsr.w	BgScrollSpeed
		moveq	#0,d0
		move.b	(v_zone).w,d0
		lsl.b	#2,d0
		move.l	LevelUniqueChunks(pc,d0.w),(v_256loop1).w
	if Revision=0
		bra.w	LevSz_LoadScrollBlockSize
	else
		rts
	endif

StartLocArray: include "_Common/Index/Level Start.asm"
	even

; 2x loop and 2x roll chunks, $7F is blank, $80+ to use (bit 7 is set)
LevelUniqueChunks: include "_Common/Index/LevelUniqueChunks.asm"

; ===========================================================================
; ---------------------------------------------------------------------------
; Old (and mostly unused) scroll block definition system used in REV00.
; Each word represents a scroll block size, for example GHZ has $70 pixels
; for the first scroll block (clouds/top mountains), followed by $100 pixels
; for the rest of the bottom mountains and water. The majority of this
; information is unused, since most of REV00's backgrounds are not scrolled
; in any special way, and GHZ is the only real zone that uses this system.
; This was deleted entirely for REV01 when each zone got unique deformation.
; ---------------------------------------------------------------------------

	if Revision=0
LevSz_LoadScrollBlockSize:
		moveq	#0,d0
		move.b	(v_zone).w,d0
		lsl.w	#3,d0
		lea	BGScrollBlockSizes(pc,d0.w),a1
		lea	(v_scroll_block_1_size).w,a2
		move.l	(a1)+,(a2)+
		move.l	(a1)+,(a2)+
		rts
; End of function LevSz_LoadScrollBlockSize
; ---------------------------------------------------------------------------

BGScrollBlockSizes: include "_Common/Index/BGScrollBlockSizes (REV00).asm"
	endif
