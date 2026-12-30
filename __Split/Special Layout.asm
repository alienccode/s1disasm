Special1: binclude "Special/Layout/Stage 1.eni"
Special2: binclude "Special/Layout/Stage 2.eni"
Special3: binclude "Special/Layout/Stage 3.eni"
Special4: binclude "Special/Layout/Stage 4.eni"
Special5:
	if Revision=0
		binclude "Special/Layout/Stage 5 (REV00).eni"
	else
		binclude "Special/Layout/Stage 5 (REV01).eni"
	endif
	even
Special6:
	if Revision=0
		binclude "Special/Layout/Stage 6 (REV00).eni"
	else
		binclude "Special/Layout/Stage 6 (REV01).eni"
	endif
	even