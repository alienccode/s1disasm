DynArt_Ending:

DynArt_Ending_BigFlower:

.size		= 16	; number of tiles per frame

		subq.b	#1,(v_lani1_time).w ; decrement timer
		bpl.s	DynArt_Ending_SmallFlower ; branch if not 0
		
		move.b	#8-1,(v_lani1_time).w
		lea	(Art_GhzFlower1).l,a1 ; load big flower patterns
		lea	(v_256x256_def+$4A*chunk_size).w,a2 ; load 2nd big flower from RAM (overwriting unused chunk RAM)
		move.b	(v_lani1_frame).w,d0
		addq.b	#1,(v_lani1_frame).w ; increment frame counter
		andi.w	#1,d0		; only 2 frames
		beq.s	.isframe0	; branch if frame 0
		lea	.size*tile_size(a1),a1
		lea	.size*tile_size(a2),a2

.isframe0:
		locVRAM	ArtTile_GHZ_Big_Flower_1*tile_size
		move.w	#.size-1,d1
		bsr.w	LoadTiles
		movea.l	a2,a1
		locVRAM	ArtTile_GHZ_Big_Flower_2*tile_size
		move.w	#.size-1,d1
		bra.w	LoadTiles
; ===========================================================================

DynArt_Ending_SmallFlower:

.size		= 12	; number of tiles per frame

		subq.b	#1,(v_lani2_time).w ; decrement timer
		bpl.s	DynArt_Ending_Flower3 ; branch if not 0
		
		move.b	#8-1,(v_lani2_time).w
		move.b	(v_lani2_frame).w,d0
		addq.b	#1,(v_lani2_frame).w ; increment frame counter
		andi.w	#7,d0		; max 8 frames
		move.b	.sequence(pc,d0.w),d0 ; get actual frame num from sequence data
		lsl.w	#7,d0		; multiply by $80
		move.w	d0,d1
		add.w	d0,d0
		add.w	d1,d0		; multiply by 3
		locVRAM	ArtTile_GHZ_Small_Flower*tile_size
		lea	(Art_GhzFlower2).l,a1 ; load small flower patterns
		lea	(a1,d0.w),a1	; jump to appropriate tile
		move.w	#.size-1,d1
		bra.w	LoadTiles
; ===========================================================================
.sequence:	dc.b 0,	0, 0, 1, 2, 2, 2, 1
; ===========================================================================

DynArt_Ending_Flower3:

.size		= 16	; number of tiles per frame

		subq.b	#1,(v_lani4_time).w ; decrement timer
		bpl.s	DynArt_Ending_Flower4 ; branch if not 0
		
		move.b	#$F-1,(v_lani4_time).w
		move.b	(v_lani4_frame).w,d0
		addq.b	#1,(v_lani4_frame).w ; increment frame counter
		andi.w	#3,d0		; max 4 frames
		move.b	DynArt_Ending_Flower3_sequence(pc,d0.w),d0 ; get actual frame num from sequence data
		lsl.w	#8,d0		; multiply by $100
		add.w	d0,d0		; multiply by 2
		locVRAM	ArtTile_GHZ_Flower_3*tile_size
		lea	(v_256x256_def+$4C*chunk_size).w,a1 ; load special flower patterns from RAM (overwriting unused chunk RAM)
		lea	(a1,d0.w),a1	; jump to appropriate tile
		move.w	#.size-1,d1
		bra.w	LoadTiles
; ===========================================================================
DynArt_Ending_Flower3_sequence:	dc.b 0,	1, 2, 1
; ===========================================================================

DynArt_Ending_Flower4:

.size		= 16	; number of tiles per frame

		subq.b	#1,(v_lani5_time).w ; decrement timer
		bpl.s	.end		; branch if not 0
		
		move.b	#$C-1,(v_lani5_time).w
		move.b	(v_lani5_frame).w,d0
		addq.b	#1,(v_lani5_frame).w ; increment frame counter
		andi.w	#3,d0
		move.b	DynArt_Ending_Flower3_sequence(pc,d0.w),d0 ; get actual frame num from sequence data
		lsl.w	#8,d0		; multiply by $100
		add.w	d0,d0		; multiply by 2
		locVRAM	ArtTile_GHZ_Flower_4*tile_size
		lea	(v_256x256_def+$4F*chunk_size).w,a1 ; load special flower patterns from RAM (overwriting unused chunk RAM)
		lea	(a1,d0.w),a1	; jump to appropriate tile
		move.w	#.size-1,d1
		bra.w	LoadTiles
; ===========================================================================

.end:
		rts
