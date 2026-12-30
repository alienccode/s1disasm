VDPSetupGame:
		lea	(vdp_control_port).l,a0		; load VDP control port
		lea	(vdp_data_port).l,a1		; load VDP data port
		lea	(VDPSetupArray).l,a2		; load address of register values
		moveq	#(VDPSetupArray_End-VDPSetupArray)/2-1,d7 ; set repeat times
.setreg:
		move.w	(a2)+,(a0)			; save register value to VDP
		dbf	d7,.setreg			; repeat until all register values have been sent

		move.w	(VDPSetupArray+2).l,d0		; get second entry of VDPSetupArray
		move.w	d0,(v_vdp_buffer1).w		; buffer register $81 (used for enabling/disabling display)

		move.w	#$8A00+223,(v_hblank_hreg).w	; HBlank every 224th scanline

		moveq	#cBlack,d0			; set d0 to 0 (black)
		move.l	#$C0000000,(vdp_control_port).l	; set VDP to CRAM write
		move.w	#($80)/2-1,d7			; set repeat times to cover full CRAM
.clrCRAM:
		move.w	d0,(a1)				; clear colours
		dbf	d7,.clrCRAM                     ; repeat until the entire palette is clear (black)

		clr.l	(v_scrposy_vdp).w		; clear single vertical scroll buffer
		clr.l	(v_scrposx_vdp).w		; clear single horizontal scroll buffer
		move.l	d1,-(sp)			; store d1 data in the stack for now
		fillVRAM	0,0,$10000		; clear the entirety of VRAM
		move.l	(sp)+,d1			; reload d1 data back out of the stack
		rts					; return
; End of function VDPSetupGame

VDPSetupArray:
		dc.w $8000|%00000100			; 8-color mode
		dc.w $8100|%00110100			; vertical interrupts, DMA, Mega Drive display
		dc.w $8200|(vram_fg>>10)		; foreground nametable address
		dc.w $8300|($A000>>10)			; window nametable address
		dc.w $8400|(vram_bg>>13)		; background nametable address
		dc.w $8500|(vram_sprites>>9)		; sprite table address
		dc.w $8600				; (unused, only relevant for 128KB VRAM mode)
		dc.w $8700|$00				; background colour (palette line 0, entry 0)
		dc.w $8800				; (unused, only relevant for Master System)
		dc.w $8900				; (unused, only relevant for Master System)
		dc.w $8A00|$00				; horizontal interrupt register
		dc.w $8B00|%00000000			; full-screen vertical scrolling
		dc.w $8C00|%10000001			; 40-cell display mode
		dc.w $8D00|(vram_hscroll>>10)		; background H-scroll address
		dc.w $8E00				; (unused, only relevant for 128KB VRAM mode)
		dc.w $8F00|$02				; VDP auto-increment size (2)
		dc.w $9000|%00000001			; 64-cell H-scroll size
		dc.w $9100				; window horizontal position
		dc.w $9200				; window vertical position
VDPSetupArray_End: