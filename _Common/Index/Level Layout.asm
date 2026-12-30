Index_Layout:
	; GHZ
	dc.w GHZ_LayoutFG1-Index_Layout, GHZ_LayoutBG-Index_Layout, GHZ_LayoutBlank1-Index_Layout
	dc.w GHZ_LayoutFG2-Index_Layout, GHZ_LayoutBG-Index_Layout, GHZ_LayoutBlank2-Index_Layout
	dc.w GHZ_LayoutFG3-Index_Layout, GHZ_LayoutBG-Index_Layout, GHZ_LayoutBlank3-Index_Layout
	dc.w GHZ_LayoutBlank4-Index_Layout, GHZ_LayoutBlank4-Index_Layout, GHZ_LayoutBlank4-Index_Layout
	; LZ
	dc.w LZ_LayoutFG1-Index_Layout, LZ_LayoutBG-Index_Layout, LZ_LayoutBlank1-Index_Layout
	dc.w LZ_LayoutFG2-Index_Layout, LZ_LayoutBG-Index_Layout, LZ_LayoutBlank2-Index_Layout
	dc.w LZ_LayoutFG3-Index_Layout, LZ_LayoutBG-Index_Layout, LZ_LayoutBlank3-Index_Layout
	dc.w SBZ_LayoutFG3-Index_Layout, LZ_LayoutBG-Index_Layout, SBZ_LayoutBlank3-Index_Layout
	; MZ
	dc.w MZ_LayoutFG1-Index_Layout, MZ_LayoutBG1-Index_Layout, MZ_LayoutFG1-Index_Layout
	dc.w MZ_LayoutFG2-Index_Layout, MZ_LayoutBG2-Index_Layout, MZ_LayoutBlank2-Index_Layout
	dc.w MZ_LayoutFG3-Index_Layout, MZ_LayoutBG3-Index_Layout, MZ_LayoutBlank3-Index_Layout
	dc.w MZ_LayoutBlank4-Index_Layout, MZ_LayoutBlank4-Index_Layout, MZ_LayoutBlank4-Index_Layout
	; SLZ
	dc.w SLZ_LayoutFG1-Index_Layout, SLZ_LayoutBG-Index_Layout, SLZ_LayoutBlank1-Index_Layout
	dc.w SLZ_LayoutFG2-Index_Layout, SLZ_LayoutBG-Index_Layout, SLZ_LayoutBlank1-Index_Layout
	dc.w SLZ_LayoutFG3-Index_Layout, SLZ_LayoutBG-Index_Layout, SLZ_LayoutBlank1-Index_Layout
	dc.w SLZ_LayoutBlank1-Index_Layout, SLZ_LayoutBlank1-Index_Layout, SLZ_LayoutBlank1-Index_Layout
	; SYZ
	dc.w SYZ_LayoutFG1-Index_Layout, SYZ_LayoutBG-Index_Layout, SYZ_LayoutBlank1-Index_Layout
	dc.w SYZ_LayoutFG2-Index_Layout, SYZ_LayoutBG-Index_Layout, SYZ_LayoutBlank2-Index_Layout
	dc.w SYZ_LayoutFG3-Index_Layout, SYZ_LayoutBG-Index_Layout, SYZ_LayoutBlank3-Index_Layout
	dc.w SYZ_LayoutBlank4-Index_Layout, SYZ_LayoutBlank4-Index_Layout, SYZ_LayoutBlank4-Index_Layout
	; SBZ
	dc.w SBZ_LayoutFG1-Index_Layout, SBZ_LayoutBG1-Index_Layout, SBZ_LayoutBG1-Index_Layout
	dc.w SBZ_LayoutFG2-Index_Layout, SBZ_LayoutBG2-Index_Layout, SBZ_LayoutBG2-Index_Layout
	dc.w SBZ_LayoutFG2-Index_Layout, SBZ_LayoutBG2-Index_Layout, SBZ_LayoutBlank2-Index_Layout
	dc.w SBZ_LayoutBlank4-Index_Layout, SBZ_LayoutBlank4-Index_Layout, SBZ_LayoutBlank4-Index_Layout
	zonewarning Index_Layout,24
	; Ending
	dc.w Ending_LayoutFG-Index_Layout, GHZ_LayoutBG-Index_Layout, Ending_LayoutBlank-Index_Layout
	dc.w Ending_LayoutFG-Index_Layout, GHZ_LayoutBG-Index_Layout, Ending_LayoutBlank-Index_Layout
	dc.w Ending_LayoutBlank-Index_Layout, Ending_LayoutBlank-Index_Layout, Ending_LayoutBlank-Index_Layout
	dc.w Ending_LayoutBlank-Index_Layout, Ending_LayoutBlank-Index_Layout, Ending_LayoutBlank-Index_Layout