; ===========================================================================
; ---------------------------------------------------------------------------
; Subroutine to scroll the level horizontally as Sonic moves
; ---------------------------------------------------------------------------

ScrollHoriz:
		move.w	(v_screenposx).w,d4 ; save old screen position
		bsr.s	MoveScreenHoriz
		move.w	(v_screenposx).w,d0
		andi.w	#$10,d0
		move.b	(v_fg_xblock).w,d1
		eor.b	d1,d0
		bne.s	.return
		eori.b	#$10,(v_fg_xblock).w
		move.w	(v_screenposx).w,d0
		sub.w	d4,d0		; compare new with old screen position
		bpl.s	.scrollRight

		bset	#2,(v_fg_scroll_flags).w ; screen moves backward
		rts

	.scrollRight:
		bset	#3,(v_fg_scroll_flags).w ; screen moves forward

	.return:
		rts
; End of function ScrollHoriz
; ===========================================================================

MoveScreenHoriz:
		move.w	(v_player+obX).w,d0
		sub.w	(v_screenposx).w,d0 ; Sonic's distance from left edge of screen
	if FixBugs
		; Fix horizontal wrap bug
		; https://info.sonicretro.org/SCHG_How-to:Fix_the_camera_follow_bug
		subi.w	#(320/2)-16,d0	; is distance less than 144px?
		blt.s	SH_BehindMid	; if yes, branch
		subi.w	#16,d0		; is distance more than 160px?
		bge.s	SH_AheadOfMid	; if yes, branch
	else
		subi.w	#(320/2)-16,d0	; is distance less than 144px?
		bcs.s	SH_BehindMid	; if yes, branch
		subi.w	#16,d0		; is distance more than 160px?
		bcc.s	SH_AheadOfMid	; if yes, branch
	endif
		clr.w	(v_scrshiftx).w
		rts
; ===========================================================================

SH_AheadOfMid:
		cmpi.w	#16,d0		; is Sonic within 16px of middle area?
		blo.s	SH_Ahead16	; if yes, branch
		move.w	#16,d0		; set to 16 if greater

SH_Ahead16:
		add.w	(v_screenposx).w,d0
		cmp.w	(v_limitright2).w,d0
		blt.s	SH_SetScreen
		move.w	(v_limitright2).w,d0

SH_SetScreen:
		move.w	d0,d1
		sub.w	(v_screenposx).w,d1
		asl.w	#8,d1
		move.w	d0,(v_screenposx).w ; set new screen position
		move.w	d1,(v_scrshiftx).w ; set distance for screen movement
		rts
; ===========================================================================

SH_BehindMid:
	if FixBugs
		; Fix the camera follow bug
		; https://info.sonicretro.org/SCHG_How-to:Fix_the_camera_follow_bug
		cmpi.w	#-16,d0		; is Sonic within -16px of middle area?
		bgt.s	SH_Behind16	; if yes, branch
		move.w	#-16,d0		; set to -16 if lower
SH_Behind16:
	endif
		add.w	(v_screenposx).w,d0
		cmp.w	(v_limitleft2).w,d0
		bgt.s	SH_SetScreen
		move.w	(v_limitleft2).w,d0
		bra.s	SH_SetScreen
; End of function MoveScreenHoriz

; ===========================================================================
		; dead code
		tst.w	d0
		bpl.s	loc_6610
		move.w	#-2,d0
		bra.s	SH_BehindMid

loc_6610:
		move.w	#2,d0
		bra.s	SH_AheadOfMid
; ===========================================================================

; ---------------------------------------------------------------------------
; Subroutine to scroll the level vertically as Sonic moves
; ---------------------------------------------------------------------------

ScrollVertical:
		moveq	#0,d1
		move.w	(v_player+obY).w,d0
		sub.w	(v_screenposy).w,d0 ; Sonic's distance from top of screen
		btst	#2,(v_player+obStatus).w ; is Sonic rolling?
		beq.s	SV_NotRolling	; if not, branch
		subq.w	#5,d0

SV_NotRolling:
		btst	#1,(v_player+obStatus).w ; is Sonic jumping?
		beq.s	loc_664A	; if not, branch

		addi.w	#32,d0
		sub.w	(v_lookshift).w,d0
		bcs.s	loc_6696
		subi.w	#64,d0
		bcc.s	loc_6696
		tst.b	(f_bgscrollvert).w
		bne.s	loc_66A8
		bra.s	loc_6656
; ===========================================================================

loc_664A:
		sub.w	(v_lookshift).w,d0
		bne.s	loc_665C
		tst.b	(f_bgscrollvert).w
		bne.s	loc_66A8

loc_6656:
		clr.w	(v_scrshifty).w
		rts
; ===========================================================================

loc_665C:
		cmpi.w	#$60,(v_lookshift).w
		bne.s	loc_6684
		move.w	(v_player+obInertia).w,d1
		bpl.s	loc_666C
		neg.w	d1

loc_666C:
		cmpi.w	#$800,d1
		bhs.s	loc_6696
		move.w	#$600,d1
		cmpi.w	#6,d0
		bgt.s	loc_66F6
		cmpi.w	#-6,d0
		blt.s	loc_66C0
		bra.s	loc_66AE
; ===========================================================================

loc_6684:
		move.w	#$200,d1
		cmpi.w	#2,d0
		bgt.s	loc_66F6
		cmpi.w	#-2,d0
		blt.s	loc_66C0
		bra.s	loc_66AE
; ===========================================================================

loc_6696:
		move.w	#$1000,d1
		cmpi.w	#$10,d0
		bgt.s	loc_66F6
		cmpi.w	#-$10,d0
		blt.s	loc_66C0
		bra.s	loc_66AE
; ===========================================================================

loc_66A8:
		moveq	#0,d0
		move.b	d0,(f_bgscrollvert).w

loc_66AE:
		moveq	#0,d1
		move.w	d0,d1
		add.w	(v_screenposy).w,d1
		tst.w	d0
		bpl.w	loc_6700
		bra.w	loc_66CC
; ===========================================================================

loc_66C0:
		neg.w	d1
		ext.l	d1
		asl.l	#8,d1
		add.l	(v_screenposy).w,d1
		swap	d1

loc_66CC:
		cmp.w	(v_limittop2).w,d1
		bgt.s	loc_6724
		cmpi.w	#-$100,d1
		bgt.s	loc_66F0
		andi.w	#$7FF,d1
		andi.w	#$7FF,(v_player+obY).w
		andi.w	#$7FF,(v_screenposy).w
		andi.w	#$3FF,(v_bgscreenposy).w
		bra.s	loc_6724
; ===========================================================================

loc_66F0:
		move.w	(v_limittop2).w,d1
		bra.s	loc_6724
; ===========================================================================

loc_66F6:
		ext.l	d1
		asl.l	#8,d1
		add.l	(v_screenposy).w,d1
		swap	d1

loc_6700:
		cmp.w	(v_limitbtm2).w,d1
		blt.s	loc_6724
		subi.w	#$800,d1
		bcs.s	loc_6720
		andi.w	#$7FF,(v_player+obY).w
		subi.w	#$800,(v_screenposy).w
		andi.w	#$3FF,(v_bgscreenposy).w
		bra.s	loc_6724
; ===========================================================================

loc_6720:
		move.w	(v_limitbtm2).w,d1

loc_6724:
		move.w	(v_screenposy).w,d4
		swap	d1
		move.l	d1,d3
		sub.l	(v_screenposy).w,d3
		ror.l	#8,d3
		move.w	d3,(v_scrshifty).w
		move.l	d1,(v_screenposy).w
		move.w	(v_screenposy).w,d0
		andi.w	#$10,d0
		move.b	(v_fg_yblock).w,d1
		eor.b	d1,d0
		bne.s	.return
		eori.b	#$10,(v_fg_yblock).w
		move.w	(v_screenposy).w,d0
		sub.w	d4,d0
		bpl.s	.scrollBottom
		bset	#0,(v_fg_scroll_flags).w
		rts
; ===========================================================================

	.scrollBottom:
		bset	#1,(v_fg_scroll_flags).w

	.return:
		rts
; End of function ScrollVertical

; Scrolls background and sets redraw flags.
; d4 - background x offset * $10000
; d5 - background y offset * $10000
ScrollBlock1:
BGScroll_XY:
		move.l	(v_bgscreenposx).w,d2
		move.l	d2,d0
		add.l	d4,d0
		move.l	d0,(v_bgscreenposx).w
		move.l	d0,d1
		swap	d1
		andi.w	#$10,d1
		move.b	(v_bg1_xblock).w,d3
		eor.b	d3,d1
		bne.s	BGScroll_YRelative	; no change in Y
		eori.b	#$10,(v_bg1_xblock).w
		sub.l	d2,d0	; new - old
		bpl.s	.scrollRight
		bset	#2,(v_bg1_scroll_flags).w
		bra.s	BGScroll_YRelative
	.scrollRight:
		bset	#3,(v_bg1_scroll_flags).w
BGScroll_YRelative:
		move.l	(v_bgscreenposy).w,d3
		move.l	d3,d0
		add.l	d5,d0
		move.l	d0,(v_bgscreenposy).w
		move.l	d0,d1
		swap	d1
		andi.w	#$10,d1
		move.b	(v_bg1_yblock).w,d2
		eor.b	d2,d1
		bne.s	.return
		eori.b	#$10,(v_bg1_yblock).w
		sub.l	d3,d0
		bpl.s	.scrollBottom
		bset	#0,(v_bg1_scroll_flags).w
		rts
	.scrollBottom:
		bset	#1,(v_bg1_scroll_flags).w
	.return:
		rts
; End of function BGScroll_XY

	if Revision=0
		ScrollBlock2:
				move.l	(v_bgscreenposx).w,d2
				move.l	d2,d0
				add.l	d4,d0
				move.l	d0,(v_bgscreenposx).w
				move.l	(v_bgscreenposy).w,d3
				move.l	d3,d0
				add.l	d5,d0
				move.l	d0,(v_bgscreenposy).w
				move.l	d0,d1
				swap	d1
				andi.w	#$10,d1
				move.b	(v_bg1_yblock).w,d2
				eor.b	d2,d1
				bne.s	locret_6812
				eori.b	#$10,(v_bg1_yblock).w
				sub.l	d3,d0
				bpl.s	loc_680C
				bset	#0,(v_bg1_scroll_flags).w
				rts
		; ===========================================================================

		loc_680C:
				bset	#1,(v_bg1_scroll_flags).w

		locret_6812:
				rts
		; End of function ScrollBlock2
	else
		Bg_Scroll_Y:
				move.l	(v_bgscreenposy).w,d3
				move.l	d3,d0
				add.l	d5,d0
				move.l	d0,(v_bgscreenposy).w
				move.l	d0,d1
				swap	d1
				andi.w	#$10,d1
				move.b	(v_bg1_yblock).w,d2
				eor.b	d2,d1
				bne.s	.return
				eori.b	#$10,(v_bg1_yblock).w
				sub.l	d3,d0
				bpl.s	.scrollBottom
				bset	#4,(v_bg1_scroll_flags).w
				rts
			.scrollBottom:
				bset	#5,(v_bg1_scroll_flags).w
			.return:
				rts
	endif

ScrollBlock3:
BGScroll_YAbsolute:
		move.w	(v_bgscreenposy).w,d3
		move.w	d0,(v_bgscreenposy).w
		move.w	d0,d1
		andi.w	#$10,d1
		move.b	(v_bg1_yblock).w,d2
		eor.b	d2,d1
		bne.s	.return
		eori.b	#$10,(v_bg1_yblock).w
		sub.w	d3,d0
		bpl.s	.scrollBottom
		bset	#0,(v_bg1_scroll_flags).w
		rts
	.scrollBottom:
		bset	#1,(v_bg1_scroll_flags).w
	.return:
		rts
; End of function BGScroll_YAbsolute

	if Revision=0
		ScrollBlock4:
				move.w	(v_bg2screenposx).w,d2
				move.w	(v_bg2screenposy).w,d3
				move.w	(v_scrshiftx).w,d0
				ext.l	d0
				asl.l	#7,d0
				add.l	d0,(v_bg2screenposx).w
				move.w	(v_bg2screenposx).w,d0
				andi.w	#$10,d0
				move.b	(v_bg2_xblock).w,d1
				eor.b	d1,d0
				bne.s	locret_6884
				eori.b	#$10,(v_bg2_xblock).w
				move.w	(v_bg2screenposx).w,d0
				sub.w	d2,d0
				bpl.s	loc_687E
				bset	#2,(v_bg2_scroll_flags).w
				bra.s	locret_6884
		; ===========================================================================

		loc_687E:
				bset	#3,(v_bg2_scroll_flags).w

		locret_6884:
				rts
		; End of function ScrollBlock4
	else
		; d6 - bit to set for redraw
		BGScroll_Block1:
				move.l	(v_bgscreenposx).w,d2
				move.l	d2,d0
				add.l	d4,d0
				move.l	d0,(v_bgscreenposx).w
				move.l	d0,d1
				swap	d1
				andi.w	#$10,d1
				move.b	(v_bg1_xblock).w,d3
				eor.b	d3,d1
				bne.s	.return
				eori.b	#$10,(v_bg1_xblock).w
				sub.l	d2,d0
				bpl.s	.scrollRight
				bset	d6,(v_bg1_scroll_flags).w
				bra.s	.return
			.scrollRight:
				addq.b	#1,d6
				bset	d6,(v_bg1_scroll_flags).w
			.return:
				rts
		; End of function BGScroll_Block1
		; ===========================================================================

		BGScroll_Block2:
				move.l	(v_bg2screenposx).w,d2
				move.l	d2,d0
				add.l	d4,d0
				move.l	d0,(v_bg2screenposx).w
				move.l	d0,d1
				swap	d1
				andi.w	#$10,d1
				move.b	(v_bg2_xblock).w,d3
				eor.b	d3,d1
				bne.s	.return
				eori.b	#$10,(v_bg2_xblock).w
				sub.l	d2,d0
				bpl.s	.scrollRight
				bset	d6,(v_bg2_scroll_flags).w
				bra.s	.return
			.scrollRight:
				addq.b	#1,d6
				bset	d6,(v_bg2_scroll_flags).w
			.return:
				rts
		; End of function BGScroll_Block2
		; ===========================================================================

		BGScroll_Block3:
				move.l	(v_bg3screenposx).w,d2
				move.l	d2,d0
				add.l	d4,d0
				move.l	d0,(v_bg3screenposx).w
				move.l	d0,d1
				swap	d1
				andi.w	#$10,d1
				move.b	(v_bg3_xblock).w,d3
				eor.b	d3,d1
				bne.s	.return
				eori.b	#$10,(v_bg3_xblock).w
				sub.l	d2,d0
				bpl.s	.scrollRight
				bset	d6,(v_bg3_scroll_flags).w
				bra.s	.return
			.scrollRight:
				addq.b	#1,d6
				bset	d6,(v_bg3_scroll_flags).w
			.return:
				rts
		; End of function BGScroll_Block3
	endif