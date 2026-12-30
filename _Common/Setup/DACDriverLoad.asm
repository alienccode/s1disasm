DACDriverLoad:
		nop					; delay
		stopZ80                                 ; request Z80 stop on
		deassertZ80Reset                        ; request Z80 reset off
		lea	(DACDriver).l,a0                ; load compressed DAC driver address as source
		lea	(z80_ram).l,a1	                ; set Z80 RAM address as target
		bsr.w	KosDec		                ; decompress the DAC driver into Z80 RAM
		assertZ80Reset                          ; request Z80 reset on
		nop	                                ; delay (while the Z80 resets)
		nop	                                ; ''
		nop	                                ; ''
		nop	                                ; ''
		deassertZ80Reset                        ; request Z80 reset off
		startZ80                                ; request Z80 stop off
		rts                                     ; return
; End of function DACDriverLoad