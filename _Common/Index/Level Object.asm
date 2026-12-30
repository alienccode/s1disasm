Index_Object:
	; GHZ
	dc.w GHZ_Object1-Index_Object, ObjPos_Null-Index_Object
	dc.w GHZ_Object2-Index_Object, ObjPos_Null-Index_Object
	dc.w GHZ_Object3-Index_Object, ObjPos_Null-Index_Object
	dc.w GHZ_Object1-Index_Object, ObjPos_Null-Index_Object
	; LZ
	dc.w LZ_Object1-Index_Object, ObjPos_Null-Index_Object
	dc.w LZ_Object2-Index_Object, ObjPos_Null-Index_Object
	dc.w LZ_Object3-Index_Object, ObjPos_Null-Index_Object
	dc.w SBZ_Object3-Index_Object, ObjPos_Null-Index_Object
	; MZ
	dc.w MZ_Object1-Index_Object, ObjPos_Null-Index_Object
	dc.w MZ_Object2-Index_Object, ObjPos_Null-Index_Object
	dc.w MZ_Object3-Index_Object, ObjPos_Null-Index_Object
	dc.w MZ_Object1-Index_Object, ObjPos_Null-Index_Object
	; SLZ
	dc.w SLZ_Object1-Index_Object, ObjPos_Null-Index_Object
	dc.w SLZ_Object2-Index_Object, ObjPos_Null-Index_Object
	dc.w SLZ_Object3-Index_Object, ObjPos_Null-Index_Object
	dc.w SLZ_Object1-Index_Object, ObjPos_Null-Index_Object
	; SYZ
	dc.w SYZ_Object1-Index_Object, ObjPos_Null-Index_Object
	dc.w SYZ_Object2-Index_Object, ObjPos_Null-Index_Object
	dc.w SYZ_Object3-Index_Object, ObjPos_Null-Index_Object
	dc.w SYZ_Object1-Index_Object, ObjPos_Null-Index_Object
	; SBZ
	dc.w SBZ_Object1-Index_Object, ObjPos_Null-Index_Object
	dc.w SBZ_Object2-Index_Object, ObjPos_Null-Index_Object
	dc.w FZ_Object-Index_Object, ObjPos_Null-Index_Object
	dc.w SBZ_Object1-Index_Object, ObjPos_Null-Index_Object
	zonewarning Index_Object,$10
	; Ending
	dc.w Ending_Object-Index_Object, ObjPos_Null-Index_Object
	dc.w Ending_Object-Index_Object, ObjPos_Null-Index_Object
	dc.w Ending_Object-Index_Object, ObjPos_Null-Index_Object
	dc.w Ending_Object-Index_Object, ObjPos_Null-Index_Object
	; --- Put extra object data here. ---
ObjPosLZPlatform_Index:
	dc.w LZ_Platform1A-Index_Object, LZ_Platform1B-Index_Object
	dc.w LZ_Platform2A-Index_Object, LZ_Platform2B-Index_Object
	dc.w LZ_Platform3A-Index_Object, LZ_Platform3B-Index_Object
	dc.w LZ_Platform1A-Index_Object, LZ_Platform1B-Index_Object
ObjPosSBZPlatform_Index:
	dc.w SBZ_Platform1A-Index_Object, SBZ_Platform1B-Index_Object
	dc.w SBZ_Platform1C-Index_Object, SBZ_Platform1D-Index_Object
	dc.w SBZ_Platform1E-Index_Object, SBZ_Platform1F-Index_Object
	dc.w SBZ_Platform1A-Index_Object, SBZ_Platform1B-Index_Object
	dc.b $FF, $FF, $00, $00, $00, $00