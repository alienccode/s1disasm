; ===========================================================================
; ---------------------------------------------------------------------------
; Vertical interrupt
; ---------------------------------------------------------------------------
id_VBlank_Lag:		equ $00	; (lag frame)
id_VBlank_Sega:		equ $02	; Sega Screen
id_VBlank_Title:	equ $04	; Title Screen, Credits
id_VBlank_Unused06:	equ $06	; (unused)
id_VBlank_Levels:	equ $08	; Levels, Demos
id_VBlank_SpecialStage:	equ $0A	; Special Stages
id_VBlank_TitleCards:	equ $0C	; Title Cards
id_VBlank_Unused0E:	equ $0E	; (unused)
id_VBlank_Paused:	equ $10	; Paused
id_VBlank_PaletteFade:	equ $12	; Palette Fade
id_VBlank_SegaPCM:	equ $14	; Sega Screen PCM
id_VBlank_Continue:	equ $16	; Continue Screen
id_VBlank_Ending:	equ $18	; Ending Sequence
; ---------------------------------------------------------------------------

VBlank:
		movem.l	d0-a6,-(sp)			; backup all registers except stack pointer (a7)

		tst.b	(v_vblank_routine).w		; was a VBlank routine set?
		beq.s	VBlank_Lag			; if not, this is a lag frame, branch

		move.w	(vdp_control_port).l,d0		; clear write-pending flag in VDP (prevents issues if 68k was reset while writing a command to VDP)
		move.l	#$40000010,(vdp_control_port).l	; set VDP to VSRAM write mode
		move.l	(v_scrposy_vdp).w,(vdp_data_port).l ; send screen y-axis pos. to VSRAM

		; Wait here in a loop doing nothing for a while. This seems to be a pretty harsh attempt
		; to push CRAM dots outside of the visable view area, due to Sonic 1 not using all
		; the available screen space PAL offers, as they would otherwise be seen at the bottom.
		btst	#6,(v_megadrive).w		; is Megadrive PAL?
		beq.s	.notPAL				; if not, branch
		move.w	#$700,d0			; set to waste a bunch of cycles
	.waitPAL:
		dbf	d0,.waitPAL			; loop until cycles have been wasted

.notPAL:
		move.b	(v_vblank_routine).w,d0		; copy specified VBlank routine to d0
		move.b	#id_VBlank_Lag,(v_vblank_routine).w ; reset actual routine to lag frame (which ideally should get set again in the next frame)
		move.w	#1,(f_hblank_pal).w		; set HBlank palette swap flag (only relevant for LZ)
		andi.w	#$3E,d0				; mask out irrelevant bits in VBlank routine
		move.w	VBlank_Index(pc,d0.w),d0	; load address to relevant VBlank routine
		jsr	VBlank_Index(pc,d0.w)		; jump to VBlank routine and then return here

VBlank_Music:
		jsr	(UpdateMusic).l			; run sound driver to advance music

VBlank_Exit:
		addq.l	#1,(v_vblank_count).w		; increment VBlank counter
		movem.l	(sp)+,d0-a6			; restore all backed-up registers
		rte					; return from interrupt and resume normal operation

VBlank_Index: include "_Common/Index/VBlank.asm"

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 00 - Lag frame (VBlank occured before call to WaitForVBlank)
; ---------------------------------------------------------------------------

VBlank_Lag:
		cmpi.b	#$80+id_Level,(v_gamemode).w	; is pre level sequence active?
		beq.s	.islevel			; if not, just update sound driver and resume operation
		cmpi.b	#id_Level,(v_gamemode).w	; is game on a level?
		bne.w	VBlank_Music			; if not, just update sound driver and resume operation

.islevel:
		cmpi.b	#id_LZ,(v_zone).w		; is level LZ?
		bne.w	VBlank_Music			; if not, just update sound driver and resume operation

	; A lag frame has occured while in Labyrinth Zone...

		move.w	(vdp_control_port).l,d0		; clear write-pending flag in VDP (prevents issues if 68k was reset while writing a command to VDP)

		; Same as in the opening block of the VBlank routine, this time during a lag frame.
		; This only happens if the level is LZ (note, Sonic 2/3/&K would change this so it runs in any level).
		btst	#6,(v_megadrive).w		; is Megadrive PAL?
		beq.s	.notPAL				; if not, branch
		move.w	#$700,d0			; set to waste a bunch of cycles
	.waitPAL:
		dbf	d0,.waitPAL			; loop until cycles have been wasted

.notPAL:
		move.w	#1,(f_hblank_pal).w		; set HBlank flag
		stopZ80
		waitZ80

		tst.b	(f_wtr_state).w			; is the screen completely underewater?
		bne.s	.waterabove 			; if not, branch
		writeCRAM	v_palette,0		; write regular palette buffer to CRAM
		bra.s	.waterbelow			; skip over
.waterabove:
		writeCRAM	v_palette_water,0	; write water palette buffer to CRAM

.waterbelow:
		move.w	(v_hblank_hreg).w,(a5)		; write HBlank trigger scan line for water palette swap to VDP
		startZ80
		bra.w	VBlank_Music			; branch back to update sound driver and resume operation

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 02 - Sega Screen
; ---------------------------------------------------------------------------

VBlank_Sega:
		bsr.w	VBlank_StandardTransfers
		; fall-through

; ---------------------------------------------------------------------------
; VBlank 14 - Sega Screen while the PCM sample is playing
; ---------------------------------------------------------------------------

VBlank_SegaPCM:
		tst.w	(v_generictimer).w
		beq.w	.end
		subq.w	#1,(v_generictimer).w
.end:
		rts

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 04 - Title Screen, Level Select, Credits, "Try Again" screen
; ---------------------------------------------------------------------------

VBlank_Title:
		bsr.w	VBlank_StandardTransfers
		bsr.w	LoadTilesAsYouMove_BGOnly
		bsr.w	ProcessPLC_9Tiles
		tst.w	(v_generictimer).w
		beq.w	.end
		subq.w	#1,(v_generictimer).w
.end:
		rts

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 06 - Unused
; ---------------------------------------------------------------------------

VBlank_Unused06:
		bsr.w	VBlank_StandardTransfers
		rts

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 10 - While game is paused
; ---------------------------------------------------------------------------

VBlank_Paused:
		cmpi.b	#id_Special,(v_gamemode).w	; is game on special stage?
		beq.w	VBlank_SpecialStage		; if yes, branch
		; fall-through...

; ---------------------------------------------------------------------------
; VBlank 08 - Levels and Demos
; ---------------------------------------------------------------------------

VBlank_Levels:
		stopZ80
		waitZ80
		bsr.w	ReadJoypads

		tst.b	(f_wtr_state).w
		bne.s	.waterabove
		writeCRAM	v_palette,0
		bra.s	.waterbelow

.waterabove:
		writeCRAM	v_palette_water,0

.waterbelow:
		move.w	(v_hblank_hreg).w,(a5)

		writeVRAM	v_hscrolltablebuffer,vram_hscroll
		writeVRAM	v_spritetablebuffer,vram_sprites

		tst.b	(f_sonframechg).w		; has Sonic's sprite changed?
		beq.s	.nochg				; if not, branch
		writeVRAM	v_sgfx_buffer,ArtTile_Sonic*tile_size ; load new Sonic gfx
		move.b	#0,(f_sonframechg).w

.nochg:
		startZ80
		movem.l	(v_screenposx).w,d0-d7
		movem.l	d0-d7,(v_screenposx_dup).w
		movem.l	(v_fg_scroll_flags).w,d0-d1
		movem.l	d0-d1,(v_fg_scroll_flags_dup).w

		; The following code handles an awkward visual glitch for the LZ water surface.
		; If the surface is near the top of the screen (within 96 pixels), the VDP would not have
		; enough time to do all the transfers in VBlank_UpdateScreen before the palette needs to get
		; changed for the water. Without this special check, the water surface would violently flicker
		; whenever it's near the top of the screen. It's a rather dirty workaround, but it works.
		cmpi.b	#96,(v_hblank_line).w		; is LZ water surface within 96 pixels of the top of the screen?
		bhs.s	VBlank_UpdateScreen		; if not, do screen updates now
		move.b	#1,(f_doupdatesinhblank).w	; otherwise, we don't have enough time to do them now before HBlank hits, defer updates to then
		addq.l	#4,sp				; skip return address (i.e. postpone updating the sound driver as well)
		bra.w	VBlank_Exit			; go straight back to to the VBlank exit

; ===========================================================================
; ---------------------------------------------------------------------------
; Subroutine to update various screen elements during interrupts.
; Also deducts the generic timer that controls the length of a Demo.
; ---------------------------------------------------------------------------

; Demo_Time: VBla_UpdateScreen:
VBlank_UpdateScreen:
		bsr.w	LoadTilesAsYouMove		; update level tiles while screen is moving
		jsr	(AnimateLevelGfx).l		; updated animated tiles
		jsr	(HUD_Update).l			; update HUD data
		bsr.w	ProcessPLC_3Tiles		; run a bit of PLC decompression

		tst.w	(v_generictimer).w		; is there time left in the generic timer left?
		beq.w	.end				; if not, branch
		subq.w	#1,(v_generictimer).w		; subtract 1 from time left
.end:
		rts
; End of function VBlank_UpdateScreen

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 0A - Special Stages
; ---------------------------------------------------------------------------

VBlank_SpecialStage:
		stopZ80
		waitZ80
		bsr.w	ReadJoypads
		writeCRAM	v_palette,0
		writeVRAM	v_spritetablebuffer,vram_sprites
		writeVRAM	v_hscrolltablebuffer,vram_hscroll
		startZ80
		bsr.w	PalCycle_SS

		tst.b	(f_sonframechg).w		; has Sonic's sprite changed?
		beq.s	.nochg				; if not, branch
		writeVRAM	v_sgfx_buffer,ArtTile_Sonic*tile_size ; load new Sonic gfx
		move.b	#0,(f_sonframechg).w

.nochg:
		tst.w	(v_generictimer).w		; is there time left on the demo?
		beq.w	.end				; if not, return
		subq.w	#1,(v_generictimer).w		; subtract 1 from time left in demo
.end:
		rts

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 0C - While title cards are displayed (Levels and SS Results)
; VBlank 18 - During the Ending Sequence
; ---------------------------------------------------------------------------

VBlank_TitleCards:
VBlank_Ending:
		stopZ80
		waitZ80
		bsr.w	ReadJoypads
		tst.b	(f_wtr_state).w
		bne.s	.waterabove

		writeCRAM	v_palette,0
		bra.s	.waterbelow

.waterabove:
		writeCRAM	v_palette_water,0

.waterbelow:
		move.w	(v_hblank_hreg).w,(a5)
		writeVRAM	v_hscrolltablebuffer,vram_hscroll
		writeVRAM	v_spritetablebuffer,vram_sprites

		tst.b	(f_sonframechg).w
		beq.s	.nochg
		writeVRAM	v_sgfx_buffer,ArtTile_Sonic*tile_size
		move.b	#0,(f_sonframechg).w

.nochg:
		startZ80
		movem.l	(v_screenposx).w,d0-d7
		movem.l	d0-d7,(v_screenposx_dup).w
		movem.l	(v_fg_scroll_flags).w,d0-d1
		movem.l	d0-d1,(v_fg_scroll_flags_dup).w
		bsr.w	LoadTilesAsYouMove
		jsr	(AnimateLevelGfx).l
		jsr	(HUD_Update).l
		bsr.w	ProcessPLC_9Tiles
		rts

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 0E - Unused (possibly once uses as a lag frame counter?)
; ---------------------------------------------------------------------------

VBlank_Unused0E:
		bsr.w	VBlank_StandardTransfers
		addq.b	#1,(v_vblank_0e_counter).w	; unused besides this one write...
		move.b	#id_VBlank_Unused0E,(v_vblank_routine).w ; set itself to land back here again if not further altered
		rts

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 12 - During palette fades
; ---------------------------------------------------------------------------

VBlank_PaletteFade:
		bsr.w	VBlank_StandardTransfers
		move.w	(v_hblank_hreg).w,(a5)
		bra.w	ProcessPLC_9Tiles
		

; ===========================================================================
; ---------------------------------------------------------------------------
; VBlank 16 - Continue Screen and Special Stage finish loop
; ---------------------------------------------------------------------------

VBlank_Continue:
		stopZ80
		waitZ80
		bsr.w	ReadJoypads
		writeCRAM	v_palette,0
		writeVRAM	v_spritetablebuffer,vram_sprites
		writeVRAM	v_hscrolltablebuffer,vram_hscroll
		startZ80

		tst.b	(f_sonframechg).w
		beq.s	.nochg
		writeVRAM	v_sgfx_buffer,ArtTile_Sonic*tile_size
		move.b	#0,(f_sonframechg).w

.nochg:
		tst.w	(v_generictimer).w
		beq.w	.end
		subq.w	#1,(v_generictimer).w

.end:
		rts

; ===========================================================================
; ---------------------------------------------------------------------------
; Subroutine to perform standard VRAM transfers (palette, sprites, H-scroll)
; ---------------------------------------------------------------------------

VBlank_StandardTransfers:
		stopZ80
		waitZ80
		bsr.w	ReadJoypads

		tst.b	(f_wtr_state).w			; is the screen completely underwater?
		bne.s	.underwater			; if yes, branch
		writeCRAM	v_palette,0		; write full regular palette buffer to CRAM
		bra.s	.rest

.underwater:
		writeCRAM	v_palette_water,0	; write full water palette buffer to CRAM

.rest:
		writeVRAM	v_spritetablebuffer,vram_sprites
		writeVRAM	v_hscrolltablebuffer,vram_hscroll
		startZ80
		rts
; End of function VBlank_StandardTransfers