RuggedRoadSouth_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_RUGGEDROADSOUTH_BRIDGE_UNDERFOOT
	scene_const SCENE_RUGGEDROADSOUTH_BRIDGE_OVERHEAD

	def_callbacks
	callback MAPCALLBACK_TILES, RuggedRoadSouthTileScript
	callback MAPCALLBACK_CMDQUEUE, RuggedRoadSouthSetUpPaletteSwap

	def_warp_events
	warp_event 15, 33, ROUTE_39_RUGGED_ROAD_GATE, 1
	warp_event 16, 33, ROUTE_39_RUGGED_ROAD_GATE, 2

	def_coord_events
	coord_event 27,  3, SCENE_RUGGEDROADSOUTH_BRIDGE_OVERHEAD, RuggedRoadSouthBridgeOverheadTrigger
	coord_event 27,  1, SCENE_RUGGEDROADSOUTH_BRIDGE_UNDERFOOT, RuggedRoadSouthBridgeUnderfootTrigger
	coord_event 25, 23, SCENE_RUGGEDROADSOUTH_BRIDGE_OVERHEAD, RuggedRoadSouthBridgeOverheadTrigger

	def_bg_events
	bg_event 17, 25, BGEVENT_JUMPTEXT, RuggedRoadSouthAdvancedTipsSignText
	bg_event  7, 21, BGEVENT_ITEM + IRON, EVENT_RUGGED_ROAD_SOUTH_HIDDEN_IRON

	def_object_events
	object_event  7,  7, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_TRAINER, 4, TrainerBird_keeperSalim, -1
	object_event 24,  8, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerHikerMaynard, -1
	object_event 12, 18, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerFisherCarlos, -1
	object_event 22, 24, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerHikerElijah, -1
	object_event 13, 12, SPRITE_BLACK_BELT, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, RuggedRoadSouthBlackBeltScript, -1
	object_event 11, 24, SPRITE_CAMPER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RuggedRoadSouthCamperText, -1
	itemball_event  4,  9, REVIVE, 1, EVENT_RUGGED_ROAD_SOUTH_REVIVE
	itemball_event 27, 13, IRON_BALL, 1, EVENT_RUGGED_ROAD_SOUTH_IRON_BALL
	smashrock_event 26,  9
	smashrock_event 13, 10
	smashrock_event  8, 25
	smashrock_event 12, 30

RuggedRoadSouthTileScript:
	checkscene
	iftruefwd .underfoot
	callasm RuggedRoadSouth_OverheadBridgeAsm
	endcallback

.underfoot:
	callasm RuggedRoadSouth_UnderfootBridgeAsm
	endcallback

RuggedRoadSouth_OverheadBridgeAsm:
	changebridgeblock 14, 0, $d8, RUGGED_ROAD_SOUTH
	changebridgeblock 16, 0, $95, RUGGED_ROAD_SOUTH
	changebridgeblock 18, 0, $95, RUGGED_ROAD_SOUTH
	changebridgeblock 20, 0, $95, RUGGED_ROAD_SOUTH
	changebridgeblock 22, 0, $d9, RUGGED_ROAD_SOUTH
	jmp BufferScreen

RuggedRoadSouth_UnderfootBridgeAsm:
	changebridgeblock 14, 0, $aa, RUGGED_ROAD_SOUTH
	changebridgeblock 16, 0, $e4, RUGGED_ROAD_SOUTH
	changebridgeblock 18, 0, $e4, RUGGED_ROAD_SOUTH
	changebridgeblock 20, 0, $e4, RUGGED_ROAD_SOUTH
	changebridgeblock 22, 0, $ab, RUGGED_ROAD_SOUTH
	jmp BufferScreen

RuggedRoadSouthBridgeOverheadTrigger:
	callasm RuggedRoadSouth_OverheadBridgeAsm
	callthisasm
	xor a
	jr RuggedRoadSouth_FinishBridge

RuggedRoadSouthBridgeUnderfootTrigger:
	callasm RuggedRoadSouth_UnderfootBridgeAsm
	callthisasm
	ld a, $1
RuggedRoadSouth_FinishBridge:
	ld [wWalkingOnBridge], a
	ld [wRuggedRoadSouthSceneID], a ; setscene a
	jmp GenericFinishBridge

RuggedRoadSouthSetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 0, 255, 0, 22, PAL_BG_YELLOW, PAL_BG_YELLOW, RuggedRoadSouthFlowerPalettes
	db -1 ; end

TrainerBird_keeperSalim:
	trainer BIRD_KEEPER, SALIM, EVENT_BEAT_BIRD_KEEPER_SALIM, .SeenText, .BeatenText, 0, .Script, TRAINERPAL_DARK_BIRD_KEEPER

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "El tiempo puede"
	line "cambiar todo el"

	para "rumbo de un"
	line "combate."
	done

.SeenText:
	text "Mis pájaros nos"
	line "trajeron volando…"

	para "…¡pero con esta"
	line "tormenta de arena"
	cont "no podemos salir!"
	done

.BeatenText:
	text "A partir de ahora,"
	line "solo con cielos"
	cont "despejados."
	done

GenericTrainerHikerMaynard:
	generictrainer HIKER, MAYNARD, EVENT_BEAT_HIKER_MAYNARD, .SeenText, .BeatenText

	text "Toda ruta bien"
	line "numerada empezó"

	para "siendo tierra"
	line "salvaje."
	done

.SeenText:
	text "¡Yo voy por el"
	line "camino menos"
	cont "transitado!"
	done

.BeatenText:
	text "La derrota es un"
	line "camino muy"
	cont "transitado."
	done

GenericTrainerFisherCarlos:
	generictrainer FISHER, CARLOS, EVENT_BEAT_FISHER_CARLOS, .SeenText, .BeatenText

	text "Seguro que mi"
	line "captura será"
	cont "fuerte cuando la"
	cont "entrene."

	para "¡Hasta puede que"
	line "evolucione!"
	done

.SeenText:
	text "Subí hasta aquí"
	line "buscando una"
	cont "nueva captura…"

	para "¡Y mereció la"
	line "pena!"
	done

.BeatenText:
	text "Mi nueva captura"
	line "aún era novata…"
	done

GenericTrainerHikerElijah:
	generictrainer HIKER, ELIJAH, EVENT_BEAT_HIKER_ELIJAH, .SeenText, .BeatenText

	text "Yo no elegí ser"
	line "Montañero."

	para "Ser Montañero me"
	line "eligió a mí."
	done

.SeenText:
	text "¡Las montañas me"
	line "llaman y debo"
	cont "acudir!"
	done

.BeatenText:
	text "¡No me voy a"
	line "rendir por esto!"
	done

RuggedRoadSouthBlackBeltScript:
	checkevent EVENT_GOT_PUNCHINGLOVE_FROM_RUGGED_ROAD
	iftrue_jumptextfaceplayer .GotPunchinGloveText
	faceplayer
	opentext
	writetext .IntroText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	checkitem BRICK_PIECE
	iffalse_jumpopenedtext .NoBrickPieceText
	takeitem BRICK_PIECE
	writetext .GaveBrickPieceText
	waitbutton
	verbosegiveitem PUNCHINGLOVE, iffalse .NoRoomForPunchinGlove
	setevent EVENT_GOT_PUNCHINGLOVE_FROM_RUGGED_ROAD
	jumpthisopenedtext

.GotPunchinGloveText
	text "¡Con ese Guante,"
	line "tus #mon"
	cont "pegarán aún más"
	cont "fuerte!"
	done

.IntroText:
	text "¡Hi-YAH!"

	para "¡Con mis potentes"
	line "puñetazos puedo"
	cont "romper estas"
	cont "rocas!"

	para "¿Eh? ¿Tus #mon"
	line "también?"

	para "¡Demuéstralo!"
	line "¡Tráeme un"
	cont "Ladrillo de una"
	cont "roca rota!"
	done

.RefusedText:
	text "¡Ja! ¡Lo sabía!"
	done

.NoBrickPieceText:
	text "¡Ja! ¡No tienes"
	line "ninguno!"
	done

.GaveBrickPieceText:
	text "¡Vaya! ¡Es un"
	line "Ladrillo de"
	cont "verdad!"

	para "Tus #mon deben"
	line "de ser muy duros."
	cont "¡Como yo!"

	para "Toma, ¡este Guante"
	line "acolchado les"
	cont "vendrá bien!"
	done

.NoRoomForPunchinGlove:
	; Refund the Brick Piece just removed from the Bag.
	giveitem_unsafe BRICK_PIECE
	jumpthisopenedtext

	text "¡Hmpf! ¡No tienes"
	line "sitio para él!"
	done

RuggedRoadSouthCamperText:
	text "¿Por qué pensé que"
	line "este sería un buen"

	para "sitio para ir de"
	line "acampada?"

	para "¡Apenas veo el"
	line "camino!"
	done

RuggedRoadSouthAdvancedTipsSignText:
	text "¡Consejos"
	line "avanzados!"

	para "Si tu #mon deja"
	line "K.O. a su rival,"

	para "y lleva un objeto"
	line "Poder que sube"
	cont "el esfuerzo,"

	para "todo #mon que"
	line "participe en"

	para "el combate, o que"
	line "lleve"

	para "Repartir Exp,"
	line "¡ganará esfuerzo!"
	done
