DynArt_GiantRing:

.size		= 14

		tst.w	(v_gfxbigring).w	; Is there any of the art left to load?
		bne.s	.loadTiles		; If so, get to work
		rts
; ===========================================================================
.loadTiles:
		subi.w	#.size*tile_size,(v_gfxbigring).w	; Count-down the 14 tiles we're going to load now
		lea	(Art_BigRing).l,a1 ; load giant ring patterns
		moveq	#0,d0
		move.w	(v_gfxbigring).w,d0
		lea	(a1,d0.w),a1
		; Turn VRAM address into VDP command
		addi.w	#ArtTile_Giant_Ring*tile_size,d0
		lsl.l	#2,d0
		lsr.w	#2,d0
		ori.w	#$4000,d0
		swap	d0
		; Send VDP command (write to VRAM at address contained in v_gfxbigring)
		move.l	d0,4(a6)

		move.w	#.size-1,d1
		bra.w	LoadTiles

; End of function DynArt_GiantRing
