StartOfRom: ; Beginning of ROM, if not then an assembler error is thrown
	if * <> 0
		fatal "StartOfRom was $\{*} but it should be 0"
	endif

Vectors:
	; Initial SP and PC values, CPU errors, Trace, A-Line and F-Line Opcodes
	dc.l v_systemstack&$FFFFFF, EntryPoint, BusError, AddressError
	dc.l IllegalInstr, ZeroDivide, ChkInstr, TrapvInstr
	dc.l PrivilegeViol, Trace, Line1010Emu, Line1111Emu

	; Unused
	dc.l ErrorExcept, ErrorExcept, ErrorExcept, ErrorExcept
	dc.l ErrorExcept, ErrorExcept, ErrorExcept, ErrorExcept
	dc.l ErrorExcept, ErrorExcept, ErrorExcept, ErrorExcept

	; IRQ autovector levels
	dc.l ErrorExcept, ErrorTrap, ErrorTrap, ErrorTrap
	dc.l HBlank, ErrorTrap, VBlank, ErrorTrap

	; TRAP instruction #0-15
	dc.l ErrorTrap, ErrorTrap, ErrorTrap, ErrorTrap
	dc.l ErrorTrap, ErrorTrap, ErrorTrap, ErrorTrap
	dc.l ErrorTrap, ErrorTrap, ErrorTrap, ErrorTrap
	dc.l ErrorTrap, ErrorTrap, ErrorTrap, ErrorTrap

	; Unused
	dc.l ErrorTrap, ErrorTrap, ErrorTrap, ErrorTrap
	dc.l ErrorTrap, ErrorTrap, ErrorTrap, ErrorTrap

	; Unused, partially overwritten in REVXB
	if Revision<>2|FixBugs
		dc.l ErrorTrap, ErrorTrap, ErrorTrap, ErrorTrap
		dc.l ErrorTrap, ErrorTrap, ErrorTrap, ErrorTrap
	else
		loc_E0:		; Relocated code from Spik_Hurt. REVXB was a nasty hex-edit.
			; See _incObj/36 Spikes.asm for more info.
			move.l	obY(a0),d3
			move.w	obVelY(a0),d0
			ext.l	d0
			asl.l	#8,d0
			jmp	(loc_D5A2).l

		dc.w ErrorTrap
		dc.l ErrorTrap, ErrorTrap, ErrorTrap
	endif

; Console name/ID, Copyright/author/build date, JP/Int. name, Serial no.
	dc.b "SEGA MEGA DRIVE "
	dc.b "(C)SEGA 1991.APR"
	dc.b "SONIC THE               HEDGEHOG                "
	dc.b "SONIC THE               HEDGEHOG                "
	if Revision=0
		dc.b "GM 00001009-00"   ; Serial/version number (Rev 0)
	else
		dc.b "GM 00004049-01" ; Serial/version number (Rev non-0)
	endif

Checksum: ; Hardcoded to make it easier to check for ROM correctness
	if Revision=0
		dc.w $264A
	elseif Revision=1
		dc.w $AFC7
	elseif Revision=2
		dc.w $2F9C
	else
		dc.w $0000 ; Use checksum calculation functionality in Python build script
	endif

	dc.b "J               " ; I/O support

	; Start/End of ROM
	dc.l StartOfRom
RomEndLoc: dc.l EndOfRom-1
	dc.l $FF0000, $FFFFFF ; Start/End of RAM
	dc.l $20202020, $20202020, $20202020 ; SRAM Support, Start/End of SRAM

	dc.b [52]$20 ; Unused padding
	dc.b "JUE             " ; Region
EndOfHeader:

ErrorTrap: ; Freezes the 68000, including music playback (Sonic 1 only uses the Z80 for DAC/PCM)
	nop	
	nop	
	bra.s ErrorTrap