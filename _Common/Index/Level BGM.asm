; ===========================================================================
; ---------------------------------------------------------------------------
; Music playlist for the start of a level. Note that restarting the music
; after invincibility has worn off is controlled in MusicList2 (part of
; Sonic's object). Bosses have the post-defeat music hardcoded.
; ---------------------------------------------------------------------------

	dc.b bgm_GHZ	; GHZ
	dc.b bgm_LZ	; LZ
	dc.b bgm_MZ	; MZ
	dc.b bgm_SLZ	; SLZ
	dc.b bgm_SYZ	; SYZ
	dc.b bgm_SBZ	; SBZ
	zonewarning MusicList,1
	dc.b bgm_FZ	; Ending
	even