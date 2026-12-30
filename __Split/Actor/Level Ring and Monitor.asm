		include "Level/_Common/Actor/Ring.asm"
		include "Level/_Common/Actor/Ring Loss.asm"
		include "Level/_Common/Actor/Giant Ring.asm"
		include "Level/_Common/Actor/Ring Flash.asm"
		include "Level/_Common/Anim/Rings.asm"
Map_Ring:   if Revision=0
		include "Level/_Common/Map/Rings (REV00).asm"
	    else
		; REV01 added an extra blank frame, possibly to mitigate
		; rings occasionally popping up in the sign post sparkles
		include "Level/_Common/Map/Rings (REV01).asm"
	    endif
Map_GRing:	include "Level/_Common/Map/Giant Ring.asm"
Map_Flash:	include "Level/_Common/Map/Ring Flash.asm"
		include "Level/_Common/Actor/Monitor.asm"
		include "Level/_Common/Actor/Monitor Content Power-Up.asm"
		include "Level/_Common/Actor/Monitor (SolidSides subroutine).asm"
		include "Level/_Common/Anim/Monitor.asm"
Map_Monitor:	include "Level/_Common/Map/Monitor.asm"