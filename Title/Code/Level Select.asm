; Level select codes
LevSelCode_J:
	if Revision=0
		dc.b btnUp,btnDn,btnL,btnR,0,$FF
	else
		dc.b btnUp,btnDn,btnDn,btnDn,btnL,btnR,0,$FF
	endif
		even

LevSelCode_US:	dc.b btnUp,btnDn,btnL,btnR,0,$FF
		even

; Demo mode loading routine

GotoDemo:	; wait half a second on the final frame of Sonic's finger wagging before going to demo
		move.w	#30,(v_generictimer).w		; set timeout to 30 frames

GotoDemo_PreDelayLoop:
		move.b	#id_VBlank_Title,(v_vblank_routine).w ; set VBlank routine to $04
		bsr.w	WaitForVBlank			; wait for VBlank to finish
		bsr.w	DeformLayers			; run background deformation
		bsr.w	PaletteCycle			; run normal palette cycle routine (this briefly uses GHZ's cycle)
		bsr.w	RunPLC				; run any potential PLC

		move.w	(v_player+obX).w,d0		; get current title screen position (big Sonic object)
		addq.w	#2,d0				; move it 2px to the right
		move.w	d0,(v_player+obX).w		; write new X position
		cmpi.w	#$1C00,d0			; has Sonic object passed $1C00 on x-axis?
		blo.s	GotoDemo_ChkLoop		; if not, branch
		; Will never happen due to the short title screen generic timer.
		; This likely was an old failsafe before Demos were introduced.
		move.b	#id_Sega,(v_gamemode).w		; return to Sega screen
		rts

GotoDemo_ChkLoop:
		andi.b	#btnStart,(v_jpadpress1).w	; has Start button been pressed during pre-delay?
		bne.w	Tit_ChkLevSel			; if yes, abort loading demo and load normal level instead
		tst.w	(v_generictimer).w		; has pre-delay timer expired?
		bne.w	GotoDemo_PreDelayLoop		; if not, branch
; ---------------------------------------------------------------------------

		; start loading demo now
		move.b	#bgm_Fade,d0			; set music fade-out command
		bsr.w	QueueSound2			; fade out music

		move.w	(v_demonum).w,d0		; load demo number
		andi.w	#7,d0				; limit to four demo entries
		add.w	d0,d0				; double for word-based indexing
		move.w	Demo_Levels(pc,d0.w),d0		; load level number for demo
		move.w	d0,(v_zone).w			; set level for demo

		addq.w	#1,(v_demonum).w		; add 1 to demo number
		cmpi.w	#4,(v_demonum).w		; is demo number less than 4?
		blo.s	GotoDemo_NoReset		; if yes, branch
		move.w	#0,(v_demonum).w		; reset demo number to 0

GotoDemo_NoReset:
		move.w	#1,(f_demo).w			; turn demo mode on
		move.b	#id_Demo,(v_gamemode).w		; set game mode to 08 (demo)

		cmpi.w	#$600,d0			; is level number 0600 (Special Stage dummy value)?
		bne.s	GotoDemo_NotSS			; if not, branch
		move.b	#id_Special,(v_gamemode).w	; set game mode to $10 (Special Stage)
		clr.w	(v_zone).w			; clear level number
		clr.b	(v_lastspecial).w		; clear special stage number to play demo in stage 1

GotoDemo_NotSS:
		move.b	#3,(v_lives).w			; set lives to 3
		moveq	#0,d0				; clear d0
		move.w	d0,(v_rings).w			; clear rings
		move.l	d0,(v_time).w			; clear time
		move.l	d0,(v_score).w			; clear score
	if Revision<>0
		move.l	#5000,(v_scorelife).w		; extra life is awarded at 50000 points
	endif
		rts					; return to MainGameLoop to start demo
; End of function GotoDemo

Demo_Levels: include "_Common/Index/Title Demo Level.asm"

; ===========================================================================
; ---------------------------------------------------------------------------
; Subroutine to change what you're selecting in the level select
; ---------------------------------------------------------------------------

LevSelControls:
		move.b	(v_jpadpress1).w,d1		; get current button presses
		andi.b	#btnUp+btnDn,d1			; is up/down pressed this frame?
		bne.s	LevSel_UpDown			; if yes, branch
		subq.w	#1,(v_levseldelay).w		; if held, subtract 1 from delay until next move
		bpl.s	LevSel_SndTest			; if time remains, branch

LevSel_UpDown:
		move.w	#12-1,(v_levseldelay).w		; reset time delay
		move.b	(v_jpadhold1).w,d1		; get currently held buttons
		andi.b	#btnUp+btnDn,d1			; is up/down held?
		beq.s	LevSel_SndTest			; if not, branch
		move.w	(v_levselitem).w,d0		; get currently selected line
		btst	#bitUp,d1			; is up held?
		beq.s	LevSel_Down			; if not, branch
		subq.w	#1,d0				; move up 1 selection
		bhs.s	LevSel_Down			; if entry is still valid, branch
		moveq	#levsel_line_count-1,d0		; if selection moves below 0, jump to selection last row

LevSel_Down:
		btst	#bitDn,d1			; is down held?
		beq.s	LevSel_Refresh			; if not, branch
		addq.w	#1,d0				; move down 1 selection
		cmpi.w	#levsel_line_count,d0		; is selection past the last one now?
		blo.s	LevSel_Refresh			; if not, branch
		moveq	#0,d0				; if selection moves past the last row, jump to selection 0

LevSel_Refresh:
		move.w	d0,(v_levselitem).w		; set new selection
		bsr.w	LevSelTextLoad			; refresh text
		rts
; ===========================================================================

LevSel_SndTest:
		cmpi.w	#levsel_sndtest_row,(v_levselitem).w ; is sound test row selected?
		bne.s	LevSel_NoMove			; if not, branch
		move.b	(v_jpadpress1).w,d1		; get currently pressed buttons
		andi.b	#btnR+btnL,d1			; is left/right pressed?
		beq.s	LevSel_NoMove			; if not, branch

		move.w	(v_levselsound).w,d0		; get currently selected sound test number
		btst	#bitL,d1			; is left pressed?
		beq.s	LevSel_Right			; if not, branch
		subq.w	#1,d0				; subtract 1 from sound test
		bhs.s	LevSel_Right			; is result still positive? if yes, branch
		moveq	#sfx__Last-$80,d0 		; if sound test moves below 0, set to last entry (non-$80 based)

LevSel_Right:
		btst	#bitR,d1			; is right pressed?
		beq.s	LevSel_Refresh2			; if not, branch
		addq.w	#1,d0				; add 1 to sound test
		cmpi.w	#sfx__Last-$80+1,d0		; is result now past the last entry?
		blo.s	LevSel_Refresh2			; if not, branch
		moveq	#0,d0				; if sound test moves above last entry, set to 0

LevSel_Refresh2:
		move.w	d0,(v_levselsound).w		; set sound test number
		bsr.w	LevSelTextLoad			; refresh text

LevSel_NoMove:
		rts
; End of function LevSelControls

; ===========================================================================
; ---------------------------------------------------------------------------
; Subroutine to load level select text
; ---------------------------------------------------------------------------

levsel_line_count:	equ 21	; total number of lines
levsel_line_length:	equ 24	; characters per line
levsel_sndtest_row:	equ levsel_line_count-1  ; row index of the sound test
levsel_sndtest_col:	equ levsel_line_length-8 ; column offset for the sound test number 

levsel_start_row:	equ 4	; top tile offset for start position
levsel_start_col:	equ 8	; left tile offset for start position
levsel_vram_main:	equ vram_bg+(levsel_start_row<<7)+(levsel_start_col<<1)	; nametable address in VRAM
levsel_vram_sndtestnum:	equ levsel_vram_main+(levsel_sndtest_row<<7)+(levsel_sndtest_col<<1) ; nametable address for sound test numbers

levsel_white:		equ ArtTile_Level_Select_Font|Tile_Pal4|Tile_Prio ; VRAM setting for white text (non-selected lines)
levsel_yellow:		equ ArtTile_Level_Select_Font|Tile_Pal3|Tile_Prio ; VRAM setting for yellow text (selected line)

; ---------------------------------------------------------------------------

LevSelTextLoad:
		; Write main text in white
		lea	(LevelMenuText).l,a1		; load menu text offset
		lea	(vdp_data_port).l,a6		; prepare VDP data write
		locVRAM	levsel_vram_main,d4		; prepare base VRAM nametable location in d4
		move.w	#levsel_white,d3		; VRAM setting
		moveq	#levsel_line_count-1,d1		; number of lines of text to write
.DrawAll:	move.l	d4,4(a6)			; write to VDP
		bsr.w	LevSel_ChgLine			; draw line of text
		addi.l	#$00800000,d4			; jump to next line
		dbf	d1,.DrawAll			; repeat until all lines are drawn

		; Draw currently selected line in yellow
		moveq	#0,d0				; clear d0
		move.w	(v_levselitem).w,d0		; get currently selected line
		move.w	d0,d1				; back up selected line
		locVRAM	levsel_vram_main,d4		; prepare base VRAM nametable location in d4
		lsl.w	#7,d0				; times $80
		swap	d0				; swap so that line now becomes VRAM nametable offset
		add.l	d0,d4				; add that to base VRAM location
		lea	(LevelMenuText).l,a1		; load menu text offset
	if levsel_line_length=24
		lsl.w	#3,d1				; times 8
		move.w	d1,d0				; copy result
		add.w	d1,d1				; times...
		add.w	d0,d1				; ...3 (because default line length 8 x 3 = 24)
	else
		; The above calculation assumes 24 as line length, we need a different approach if it changes.
		mulu.w	#levsel_line_length,d1		; multiply selected line index by line length
	endif
		adda.w	d1,a1				; add to menu text offset
		move.w	#levsel_yellow,d3 		; prepare selected-line VRAM setting
		move.l	d4,4(a6)			; write to VDP
		bsr.w	LevSel_ChgLine			; recolour selected line

		; Write sound test numbers
		move.w	#levsel_white,d3		; draw numbers in white by default
		cmpi.w	#levsel_sndtest_row,(v_levselitem).w ; is currently selected line the sound test?
		bne.s	LevSel_DrawSnd			; if not, branch
		move.w	#levsel_yellow,d3		; draw numbers in yellow
LevSel_DrawSnd:
		locVRAM	levsel_vram_sndtestnum		; write sound test number position to VRAM
		move.w	(v_levselsound).w,d0		; get currently selected sound test number
		addi.w	#$80,d0				; make sound ID to be drawn $80-based
		move.b	d0,d2				; backup number
		lsr.b	#4,d0				; move first digit to lower nybble 
		bsr.w	LevSel_ChgSnd			; draw 1st digit
		move.b	d2,d0				; restore backup
		bsr.w	LevSel_ChgSnd			; draw 2nd digit
		rts
; ===========================================================================

LevSel_ChgSnd:
		andi.w	#$F,d0				; mask out upper nybble
		cmpi.b	#$A,d0				; is digit $A-$F?
		blo.s	.DrawNum			; if not, branch
		addi.b	#7,d0				; use letter characters
.DrawNum:	add.w	d3,d0				; combine number with VRAM setting (white or yellow)
		move.w	d0,(a6)				; send to VRAM
		rts
; ===========================================================================

LevSel_ChgLine:
		moveq	#levsel_line_length-1,d2	; number of characters per line

.LineLoop:	moveq	#0,d0				; clear d0
		move.b	(a1)+,d0			; get current character
		bpl.s	.CharOk				; is it a valid ASCII character? if yes, branch
		move.w	#0,(a6)				; draw a blank character
		dbf	d2,.LineLoop			; loop until all characters are drawn
		rts

.CharOk:	add.w	d3,d0				; combine char with VRAM setting (white or yellow)
		move.w	d0,(a6)				; send to VRAM
		dbf	d2,.LineLoop			; loop until all characters are drawn
		rts
; End of function LevSelTextLoad