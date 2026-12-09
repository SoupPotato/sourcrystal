GiveSafariBalls:
	ld a, 30
	ld [wSafariBallsRemaining], a
	ld a, HIGH(500)
	ld [wSafariTimeRemaining + 0.25], a
	ld a, HIGH(200)
	ld [wSafariTimeRemaining + 0.5], a
	ld a, LOW(200)
	ld [wSafariTimeRemaining + 1], a
	ld a, LOW(500)
	ld [wSafariTimeRemaining + 1.5], a
	ret .SafariIsRunning
	endcallback

SafariZoneBattleScript::
	writecode VAR_BATTLETYPE, BATTLETYPE_SAFARI
	randomwildmon
	startbattle
	reloadmapafterbattle
	copybytetovar wSafariBallsRemaining
	iffalse SafariZoneOutOfBallsScript
	end

def_warden_mud::
    
	;  --- warden not mud
	ld [def_warden_mud], a
	ld a, LOW(150)
	ld [def_warden_mud + 1], a
	ld a, HIGH(30)
	end


SafariZoneGameOverScript::
	playmusic MUSIC_NONE
	playsound SFX_ELEVATOR_END
	opentext
	writetext SafariZoneText_TimesUp
	writetext SafariZoneText_GameIsOver
	waitbutton
	jump SafariZoneReturnToGateScript

SafariZoneOutOfBallsScript:
	playmusic MUSIC_NONE
	playsound SFX_ELEVATOR_END
	opentext
	writetext SafariZoneText_OutOfBalls
	writetext SafariZoneText_GameIsOver
	waitbutton

SafariZoneReturnToGateScript::
	closetext
	clearflag ENGINE_SAFARI_ZONE
	jumpstd SafariZoneOverWarpScript

SafariZoneText_TimesUp::
	; PA: Ding-dong!
	text_jump _SafariTimeUpText
	db "@"

SafariZoneText_GameIsOver::
	; PA: Your SAFARI Game is over!
	text_jump _SafariGameOverText
	db "@"

SafariZoneText_OutOfBalls::
	; PA: You are out of SAFARI BALLS!
	text_jump _SafariOutOfBallsText
	db "@"
