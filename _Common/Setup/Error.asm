	if SkipChecksumCheck=0
CheckSumError:
		bsr.w	VDPSetupGame
		move.l	#$C0000000,(vdp_control_port).l ; set VDP to CRAM write
		moveq	#($80)/2-1,d7

.fillred:
		move.w	#cRed,(vdp_data_port).l ; fill palette with red
		dbf	d7,.fillred	; repeat until CRAM is filled

.endlessloop:
		bra.s	.endlessloop
	endif
; ===========================================================================

BusError:
		move.b	#2,(v_errortype).w
		bra.s	ErrorHandler_WithAddress

AddressError:
		move.b	#4,(v_errortype).w
		bra.s	ErrorHandler_WithAddress

IllegalInstr:
		move.b	#6,(v_errortype).w
		addq.l	#2,2(sp)
		bra.s	ErrorHandler_WithoutAddress

ZeroDivide:
		move.b	#8,(v_errortype).w
		bra.s	ErrorHandler_WithoutAddress

ChkInstr:
		move.b	#10,(v_errortype).w
		bra.s	ErrorHandler_WithoutAddress

TrapvInstr:
		move.b	#12,(v_errortype).w
		bra.s	ErrorHandler_WithoutAddress

PrivilegeViol:
		move.b	#14,(v_errortype).w
		bra.s	ErrorHandler_WithoutAddress

Trace:
		move.b	#16,(v_errortype).w
		bra.s	ErrorHandler_WithoutAddress

Line1010Emu:
		move.b	#18,(v_errortype).w
		addq.l	#2,2(sp)
		bra.s	ErrorHandler_WithoutAddress

Line1111Emu:
		move.b	#20,(v_errortype).w
		addq.l	#2,2(sp)
		bra.s	ErrorHandler_WithoutAddress

ErrorExcept:
		move.b	#0,(v_errortype).w
		bra.s	ErrorHandler_WithoutAddress

ErrorHandler_WithAddress:
		disable_ints
		addq.w	#2,sp
		move.l	(sp)+,(v_spbuffer).w
		addq.w	#2,sp
		movem.l	d0-a7,(v_regbuffer).w
		bsr.w	ShowErrorMessage
		move.l	2(sp),d0
		bsr.w	ShowErrorValue
		move.l	(v_spbuffer).w,d0
		bsr.w	ShowErrorValue
		bra.s	loc_478
; ===========================================================================

ErrorHandler_WithoutAddress:
		disable_ints
		movem.l	d0-a7,(v_regbuffer).w
		bsr.w	ShowErrorMessage
		move.l	2(sp),d0
		bsr.w	ShowErrorValue

loc_478:
		bsr.w	ErrorWaitForC
		movem.l	(v_regbuffer).w,d0-a7
		enable_ints
		rte	
; ===========================================================================

ShowErrorMessage:
		lea	(vdp_data_port).l,a6
		locVRAM	ArtTile_Error_Handler_Font*tile_size
		lea	(Art_Text).l,a0
		move.w	#(Art_Text_end-Art_Text-tile_size)/2-1,d1 ; strangely, this does not load the final tile
.loadgfx:
		move.w	(a0)+,(a6)
		dbf	d1,.loadgfx

		moveq	#0,d0		; clear d0
		move.b	(v_errortype).w,d0 ; load error code
		move.w	ErrorText(pc,d0.w),d0
		lea	ErrorText(pc,d0.w),a0
		locVRAM	vram_fg+$604
		moveq	#19-1,d1		; number of characters (minus 1)

.showchars:
		moveq	#0,d0
		move.b	(a0)+,d0
		addi.w	#-'0'+ArtTile_Error_Handler_Font,d0 ; rebase from ASCII to a VRAM index
		move.w	d0,(a6)
		dbf	d1,.showchars	; repeat for number of characters
		rts
; End of function ShowErrorMessage
; ===========================================================================

ErrorText:	dc.w .exception-ErrorText
		dc.w .bus-ErrorText
		dc.w .address-ErrorText
		dc.w .illinstruct-ErrorText
		dc.w .zerodivide-ErrorText
		dc.w .chkinstruct-ErrorText
		dc.w .trapv-ErrorText
		dc.w .privilege-ErrorText
		dc.w .trace-ErrorText
		dc.w .line1010-ErrorText
		dc.w .line1111-ErrorText

.exception:	dc.b "ERROR EXCEPTION    "
.bus:		dc.b "BUS ERROR          "
.address:	dc.b "ADDRESS ERROR      "
.illinstruct:	dc.b "ILLEGAL INSTRUCTION"
.zerodivide:	dc.b "@ERO DIVIDE        " ; @ is Z due to the font arrangement
.chkinstruct:	dc.b "CHK INSTRUCTION    "
.trapv:		dc.b "TRAPV INSTRUCTION  "
.privilege:	dc.b "PRIVILEGE VIOLATION"
.trace:		dc.b "TRACE              "
.line1010:	dc.b "LINE 1010 EMULATOR "
.line1111:	dc.b "LINE 1111 EMULATOR "
		even

; ===========================================================================

ShowErrorValue:
		move.w	#ArtTile_Error_Handler_Font+10,(a6)	; display "$" symbol
		moveq	#8-1,d2

.loop:
		rol.l	#4,d0
		bsr.s	.shownumber	; display 8 numbers
		dbf	d2,.loop
		rts
; End of function ShowErrorValue
; ===========================================================================

.shownumber:
		move.w	d0,d1
		andi.w	#$F,d1
		cmpi.w	#$A,d1
		blo.s	.chars0to9
		addq.w	#7,d1		; add 7 for characters A-F

.chars0to9:
		addi.w	#ArtTile_Error_Handler_Font,d1
		move.w	d1,(a6)
		rts
; End of function sub_5CA
; ===========================================================================

ErrorWaitForC:
		bsr.w	ReadJoypads
		cmpi.b	#btnC,(v_jpadpress1).w ; is button C pressed?
		bne.w	ErrorWaitForC	; if not, branch
		rts
; End of function ErrorWaitForC