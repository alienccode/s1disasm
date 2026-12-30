DynArt_MZextra:	dc.w DynArt_MZ_Magma_Shift0_Col0-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift1_Col0-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift2_Col0-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift3_Col0-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift0_Col1-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift1_Col1-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift2_Col1-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift3_Col1-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift0_Col2-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift1_Col2-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift2_Col2-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift3_Col2-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift0_Col3-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift1_Col3-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift2_Col3-DynArt_MZextra
		dc.w DynArt_MZ_Magma_Shift3_Col3-DynArt_MZextra
; ===========================================================================

DynArt_MZ_Magma_Shift0_Col0:
		move.l	(a1),(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift0_Col0
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift1_Col0:
		move.l	2(a1),d0
		move.b	1(a1),d0
		ror.l	#8,d0
		move.l	d0,(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift1_Col0
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift2_Col0:
		move.l	2(a1),(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift2_Col0
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift3_Col0:
		move.l	4(a1),d0
		move.b	3(a1),d0
		ror.l	#8,d0
		move.l	d0,(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift3_Col0
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift0_Col1:
		move.l	4(a1),(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift0_Col1
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift1_Col1:
		move.l	6(a1),d0
		move.b	5(a1),d0
		ror.l	#8,d0
		move.l	d0,(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift1_Col1
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift2_Col1:
		move.l	6(a1),(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift2_Col1
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift3_Col1:
		move.l	8(a1),d0
		move.b	7(a1),d0
		ror.l	#8,d0
		move.l	d0,(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift3_Col1
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift0_Col2:
		move.l	8(a1),(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift0_Col2
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift1_Col2:
		move.l	$A(a1),d0
		move.b	9(a1),d0
		ror.l	#8,d0
		move.l	d0,(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift1_Col2
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift2_Col2:
		move.l	$A(a1),(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift2_Col2
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift3_Col2:
		move.l	$C(a1),d0
		move.b	$B(a1),d0
		ror.l	#8,d0
		move.l	d0,(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift3_Col2
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift0_Col3:
		move.l	$C(a1),(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift0_Col3
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift1_Col3:
		move.l	$C(a1),d0
		rol.l	#8,d0
		_move.b	0(a1),d0
		move.l	d0,(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift1_Col3
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift2_Col3:
		move.w	$E(a1),(a6)
		_move.w	0(a1),(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift2_Col3
		rts
; ===========================================================================

DynArt_MZ_Magma_Shift3_Col3:
		_move.l	0(a1),d0
		move.b	$F(a1),d0
		ror.l	#8,d0
		move.l	d0,(a6)
		lea	$10(a1),a1
		dbf	d1,DynArt_MZ_Magma_Shift3_Col3
		rts
