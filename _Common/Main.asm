; SONIC THE HEDGEHOG

Revision = 1 ; 0 = REV00 | 1 = REV01 | 2 = REVXB

; 0 = Faithful to original | 1 = Community-implemented tweaks
FixBugs = 0 ; (See also FixMusicAndSFXDataBugs)
AllOptimizations = 0
SkipChecksumCheck = 0|AllOptimizations
ZeroOffsetOptimization = 0|AllOptimizations
PaddingOptimization = 0|AllOptimizations

ZoneCount = 6 ; Used by the zonewarning macro, change if adding zones

; Used in MapMacros
SonicMappingsVer = 1
SonicDplcVer = 1

	cpu 68000 ; Begin reading 68000 assembly

; Various types of symbols used across the assembly
	include "_Common/MapMacros.asm"
	include "_Common/MacroSetup.asm"
	include "_Common/Macros.asm"
	include "_Common/Constants.asm"
	include "_Common/SoundVariables.asm"
	include "_Common/Variables.asm"

; Initializes and provides basic console interaction
	include "_Common/Setup/Header and Trap.asm"
	include "_Common/Setup/Initialize.asm"
	include "_Common/Setup/MainGameLoop.asm"
GameModeArray: include "_Common/Index/GameMode.asm"
	include "_Common/Setup/Error.asm"
Art_Text: bincludeEndMarker "Title/Art/Level Select & Debug Text.bin"
	include "_Common/Setup/VBlank.asm"
	include "_Common/Setup/HBlank.asm"
	include "_Common/Setup/Joypad.asm"
	include "_Common/Setup/VDPSetup.asm"
	include "_Common/Setup/ClearScreen.asm"
	include "_Common/Setup/DACDriverLoad.asm"
	include "_Common/Setup/QueueSound.asm"
	include "_Common/Setup/PauseGame.asm"
	include "_Common/Setup/TilemapToVRAM.asm"

; Decompression routines
	include "_Common/Engine/Decompression Nemesis.asm"
	include "_Common/Engine/Pattern Load Cue.asm"
	include "_Common/Engine/Decompression Enigma.asm"
	include "_Common/Engine/Decompression Kosinski.asm"

; Palette routines and assets
	include "_Common/Engine/PaletteCycle.asm"
PalCycle_Index:	include "_Common/Index/Palette Cycle.asm"
	include "Title/Code/Palette Cycle.asm"
	include "Level/GHZ/Code/Palette Cycle.asm"
	include "Level/LZ/Code/Palette Cycle.asm"
	include "Level/MZ/Code/Palette Cycle.asm"
	include "Level/SLZ/Code/Palette Cycle.asm"
	include "Level/SYZ/Code/Palette Cycle.asm"
	include "Level/SBZ/Code/Palette Cycle.asm"
	include "__Split/Palette Cycle.asm"
	include "_Common/Index/Palette Cycle SBZ.asm"
	include "__Split/Palette Cycle SBZ.asm"
	include "_Common/Engine/Palette Fading.asm"
	include "Sega/Code/Palette Cycle.asm"
Pal_Sega1: bincludeEndMarker "Sega/Palette/Cycle A.bin" ; used during the light scanning effect
Pal_Sega2: bincludeEndMarker "Sega/Palette/Cycle B.bin" ; used during the fade-in (three color sets, 5+1 colors each)
	include "_Common/Engine/Palette Load.asm"
Pal_Index: include "_Common/Index/Palette.asm"
	even
	include "__Split/Palette.asm"

	include "_Common/Engine/WaitForVBlank.asm"

; Calculation routines
	include "_Common/Actor/RandomNumber.asm"
	include "_Common/Actor/CalcSine.asm"
    if Revision=0
		include "_Common/Actor/CalcSqrt (Unused).asm"
    endif
	include "_Common/Actor/CalcAngle.asm"

; Game Mode: Sega
	include "Sega/Code/Main.asm"

; Game Mode: Title
	include "Title/Code/Main.asm"
LevSel_Ptrs: include "_Common/Index/Title Level Select.asm"
	include "Title/Code/Level Select.asm"
LevelMenuText: include "_Common/Index/Title Level Select Text.asm"

; Game Mode: Demo/Level
MusicList: include "_Common/Index/Level BGM.asm"
	include "Level/_Common/Code/Main.asm"
	include "Level/LZ/Code/WaterFeatures.asm"
	include "_Common/Engine/MoveSonicInDemo.asm"
	include "__Split/Demo Pointer.asm"
	include "_Common/Engine/ColIndexLoad.asm"
ColPointers: include "_Common/Index/Level Collide.asm"
	include "_Common/Engine/Oscillatory Routines.asm"
	include "_Common/Engine/SynchroAnimate.asm"
	include "_Common/Engine/SignpostArtLoad.asm"
	include "__Split/Title Demo.asm"

; Game Mode: Special
	include "Special/Code/Main.asm"
	include "Special/Code/Background and Palette Cycle.asm"

; Game Mode: Continue
	include "Continue/Code/Main.asm"
	include "Continue/Actor/Elements.asm"
	include "Continue/Actor/Sonic.asm"
Map_ContScr: include "Continue/Map/Screen.asm"

; Game Mode: Ending
	include "Ending/Code/Main.asm"
	include "Ending/Actor/Sonic.asm"
	include "Ending/Anim/Sonic.asm"
	include "Ending/Actor/Emeralds.asm"
	include "Ending/Actor/Logo.asm"
Map_ESon: include "Ending/Map/Sonic.asm"
Map_ECha: include "Ending/Map/Emeralds.asm"
Map_ESth: include "Ending/Map/STH.asm"

; Game Mode: Credits
	include "Credits/Code/Main.asm"
	include "Credits/Actor/Eggman.asm"
	include "Credits/Anim/Eggman.asm"
	include "Credits/Actor/Emeralds.asm"
Map_EEgg: include "Credits/Map/Eggman.asm"
	include "__Split/Credits Demo.asm"

	include "_Common/Engine/LevelSizeLoad.asm"

; Background scroll speed
	include "_Common/Engine/BgScrollSpeed.asm"
BgScroll_Index: include "_Common/Index/BgScroll.asm"
	include "Level/GHZ/Code/Scroll Speed.asm"
	include "Level/LZ/Code/Scroll Speed.asm"
	include "Level/MZ/Code/Scroll Speed.asm"
	include "Level/SLZ/Code/Scroll Speed.asm"
	include "Level/SYZ/Code/Scroll Speed.asm"
	include "Level/SBZ/Code/Scroll Speed.asm"
	include "Ending/Code/Scroll Speed.asm"

; Background deformation
	if Revision=0
		include "_Common/Engine/DeformLayers (REV00).asm"
	else
		include "_Common/Engine/DeformLayers (REV01).asm"
	endif
Deform_Index: include "_Common/Index/Deform.asm"
	if Revision=0
		include "Level/GHZ/Code/Deform (REV00).asm"
		include "Level/LZ/Code/Deform (REV00).asm"
		include "Level/MZ/Code/Deform (REV00).asm"
		include "Level/SLZ/Code/Deform (REV00).asm"
		include "Level/SYZ/Code/Deform (REV00).asm"
		include "Level/SBZ/Code/Deform (REV00).asm"
	else
		include "Level/GHZ/Code/Deform (REV01).asm"
		include "Level/LZ/Code/Deform (REV01).asm"
		include "Level/MZ/Code/Deform (REV01).asm"
		include "Level/SLZ/Code/Deform (REV01).asm"
		include "Level/SYZ/Code/Deform (REV01).asm"
		include "Level/SBZ/Code/Deform (REV01).asm"
	endif

	include "_Common/Engine/Level Scroll.asm"

	if Revision=0
		include "_Common/Engine/Level Drawing (REV00).asm"
	else
		include "_Common/Engine/Level Drawing (REV01).asm"
	endif

	include "_Common/Engine/LevelLayoutLoad.asm"

; Dynamic Level Events
	include "_Common/Engine/DynamicLevelEvents.asm"
DLE_Index: include "_Common/Index/DLE.asm"
	include "Level/GHZ/Code/DLE.asm"
	include "Level/LZ/Code/DLE.asm"
	include "Level/MZ/Code/DLE.asm"
	include "Level/SLZ/Code/DLE.asm"
	include "Level/SYZ/Code/DLE.asm"
	include "Level/SBZ/Code/DLE.asm"
	include "Level/FZ/Code/DLE.asm"
	include "Ending/Code/DLE.asm"

; Block of Actor art/mapping/animation data (more blocks after this)
	include "__Split/Actor/Level Surface.asm"
	include "__Split/Actor/Level Badnik A.asm"
	include "__Split/Actor/Level Ring and Monitor.asm"
	include "__Split/Actor/Title.asm"
	include "__Split/Actor/Level Badnik B.asm"
	include "__Split/Actor/Level Interact.asm"
	include "__Split/Actor/Level Card.asm"
	include "__Split/Actor/Level Misc A.asm"

; Object execution/render routines
	include "_Common/Engine/ExecuteObjects.asm"
Obj_Index: include "_Common/Index/Level Object Pointers.asm" ; includes Obj_Index
	include "_Common/Actor/ObjectFall.asm"
	include "_Common/Actor/SpeedToPos.asm"
	include "_Common/Actor/DisplaySprite.asm"
	include "_Common/Actor/DeleteObject.asm"
	include "_Common/Engine/BuildSprites.asm"
	include "_Common/Actor/ChkObjectVisible.asm"
	include "_Common/Engine/ObjPosLoad.asm"
	include "_Common/Actor/FindFreeObj.asm"

	include "__Split/Actor/Level Misc B.asm"
	include "Level/_Common/Actor/Sonic.asm"
	include "__Split/Actor/Level Misc C.asm"

; Helper collision routines for actor collision
	include "_Common/Actor/ObjAnglePos.asm"
	include "_Common/Actor/FindNearestTile.asm"
	include "_Common/Actor/FindFloor.asm"
	include "_Common/Actor/FindWall.asm"
	include "_Common/Actor/ConvertCollisionArray (Unused).asm"

; Calculate distance between actor and block
	include "_Common/Actor/Distance.asm"
	include "_Common/Actor/ObjFloorDist.asm"
	include "_Common/Actor/ObjRightWallDist.asm"
	include "_Common/Actor/ObjCeilingDist.asm"
	include "_Common/Actor/ObjLeftWallDist.asm"

	include "__Split/Actor/Level Misc D.asm"
	include "__Split/Actor/Level Boss.asm"

	include "_Common/Actor/ReactToItem.asm"

	include "Special/Code/Loading and Drawing.asm"
	include "__Split/Actor/Special.asm"

	include "Level/_Common/Actor/Sonic Animation Test (Blank).asm"

	include "_Common/Engine/AnimateLevelGfx.asm"
DynArt_Index: include "_Common/Index/DynArt.asm"
	include "Level/GHZ/Code/DynArt.asm"
	include "Level/MZ/Code/DynArt A.asm"
	include "Level/SBZ/Code/DynArt.asm"
	include "Ending/Code/DynArt.asm"
	include "Level/_Common/Code/DynArt_none.asm"
	include "_Common/Engine/LoadTiles.asm"
	include "Level/MZ/Code/DynArt B.asm"
	include "Level/_Common/Code/DynArt_GiantRing.asm"

; HUD
	include "Level/_Common/Actor/HUD.asm"
Map_HUD: include "Level/_Common/Map/HUD.asm"
	include "_Common/Actor/AddPoints.asm"
	include "_Common/Engine/HUD Update.asm"	; includes "ContScrCounter" subroutine

	include "__Split/Art/Level HUD.asm"

; Debug Mode
	include "_Common/Actor/DebugMode.asm"
	include "_Common/Index/Level Debug List.asm"

; Level definitions
LevelHeaders: include "_Common/Index/Level Header.asm"
	even
	include "__Split/PLC.asm"

	accuratePadding $EE,$48E ; Art starts at $1DC00 (REV00)/$1E700 (REV01/REVXB)

	if Revision=0
		Nem_SegaLogo: binclude "Sega/Art/Logo (REV00).nem"
		even
		Eni_SegaLogo: binclude "Sega/Tilemap/Logo (REV00).eni"
		even
	else
		Nem_SegaLogo: binclude "Sega/Art/Logo (REV01).nem"
		even
		Eni_SegaLogo: binclude "Sega/Tilemap/Logo (REV01).eni"
		even
	endif

	include "__Split/Art/Title.asm"

Map_Sonic: include "Level/_Common/Map/Sonic.asm"
SonicDynPLC: include "Level/_Common/DPLC Sonic.asm"
Art_Sonic: binclude "Level/_Common/Art/Sonic.bin"
	even

	include "__Split/Art/Level Powerup and Unused.asm"

Map_SSWalls: include "Special/Tile/Walls.asm"

	include "__Split/Art/Special.asm"
	include "__Split/Art/Level GHZ.asm"
	include "__Split/Art/Level LZ.asm"
	include "__Split/Art/Level MZ.asm"
	include "__Split/Art/Level SLZ.asm"
	include "__Split/Art/Level SYZ.asm"
	include "__Split/Art/Level SBZ.asm"
	include "__Split/Art/Level Badnik.asm"
	include "__Split/Art/Level General.asm"
	include "__Split/Art/Continue.asm"
	include "__Split/Art/Level Animal.asm"
	include "__Split/Level Tile.asm"
	include "__Split/Art/Level Act End.asm"
	include "__Split/Art/Ending and Credits.asm"

	accuratePadding $104,$40 ; AngleMap starts at $62900

	include "__Split/Level Collision.asm"
	include "__Split/Special Layout.asm"
	include "__Split/Art/Animated Uncompressed.asm"
	include "_Common/Index/Level Layout.asm"
	include "__Split/Level Layout.asm"

Art_BigRing: binclude "Level/_Common/Art/Giant Ring.bin"
	even

	accuratePadding $9C,$DC ; Index_Object starts at $6B000

	include "_Common/Index/Level Object.asm"
	include "__Split/Level Object.asm"

	accuratePadding $62A,$63C ; SoundDriver stretches between $71990-$80000

SoundDriver: include "_Common/Engine/SMPS.asm"
	even

EndOfRom: END