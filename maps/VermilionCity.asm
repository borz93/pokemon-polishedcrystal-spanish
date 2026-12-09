VermilionCity_MapScriptHeader:
	def_scene_scripts
	scene_script LawrenceIntroScript, SCENE_VERMILIONCITY_LAWRENCE_INTRO
	scene_const SCENE_VERMILIONCITY_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, VermilionCitySetupLawrenceCallback
	callback MAPCALLBACK_TILES, VermilionCitySetupBattleFactoryCallback
	callback MAPCALLBACK_CMDQUEUE, VermilionCitySetUpPaletteSwap

	def_warp_events
	warp_event  5,  3, VERMILION_HOUSE_FISHING_SPEECH_HOUSE, 1
	warp_event  9,  3, VERMILION_POKECENTER_1F, 1
	warp_event  7, 13, POKEMON_FAN_CLUB, 1
	warp_event 13, 13, VERMILION_MAGNET_TRAIN_SPEECH_HOUSE, 1
	warp_event 21, 13, VERMILION_MART, 2
	warp_event 21, 17, VERMILION_HOUSE_DIGLETTS_CAVE_SPEECH_HOUSE, 1
	warp_event  8, 19, VERMILION_GYM, 1
	warp_event 18, 31, VERMILION_PORT, 1
	warp_event 19, 31, VERMILION_PORT, 3
	warp_event 38, 13, DIGLETTS_CAVE, 1
	warp_event 28, 31, SEAGALLOP_FERRY_VERMILION_GATE, 1
	warp_event 29, 31, SEAGALLOP_FERRY_VERMILION_GATE, 1
	warp_event 13,  3, VERMILION_POLLUTION_SPEECH_HOUSE, 1
	warp_event 19,  3, VERMILION_S_S_ANNE_SPEECH_HOUSE, 1
	warp_event 28,  7, BATTLE_FACTORY_1F, 1

	def_coord_events

	def_bg_events
	bg_event 15,  6, BGEVENT_JUMPTEXT, VermilionCitySignText
	bg_event  9, 19, BGEVENT_JUMPTEXT, VermilionGymSignText
	bg_event  5, 13, BGEVENT_JUMPTEXT, PokemonFanClubSignText
	bg_event 35, 13, BGEVENT_JUMPTEXT, VermilionCityDiglettsCaveSignText
	bg_event 27, 15, BGEVENT_JUMPTEXT, VermilionCityPortSignText
	bg_event 27, 24, BGEVENT_JUMPTEXT, VermilionCityPierSignText
	bg_event 22,  7, BGEVENT_JUMPTEXT, VermilionCityBattleFactorySignText
	bg_event 12, 22, BGEVENT_JUMPTEXT, VermilionCityAdvancedTipsSignText
	bg_event 12, 19, BGEVENT_ITEM + FULL_HEAL, EVENT_VERMILION_CITY_HIDDEN_FULL_HEAL
	bg_event 32,  4, BGEVENT_ITEM + MAX_ETHER, EVENT_VERMILION_CITY_HIDDEN_MAX_ETHER

	def_object_events
	object_event 37, 14, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_SNORLAX, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionSnorlax, EVENT_VERMILION_CITY_SNORLAX
	object_event 18, 27, SPRITE_LAWRENCE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_LAWRENCE_VERMILION_CITY
	object_event 18, 10, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCityTeacherText, -1
	object_event 20,  6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionMachokeOwnerScript, -1
	pokemon_event 21,  6, MACHOKE, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_GRAY, VermilionMachokeText, -1
	object_event 16, 16, SPRITE_ROCKER, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCitySuperNerdText, -1
	object_event 31, 10, SPRITE_POKEMANIAC, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, VermilionCitySuperNerd2Script, -1
	object_event 11,  6, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 3, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCitySailorText, -1
	object_event  5, 22, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, VermilionGymBadgeGuy, -1
	object_event 28,  8, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCityOfficerFText, EVENT_RESTORED_POWER_TO_KANTO
	object_event 30,  1, SPRITE_PEARL, SPRITEMOVEDATA_ARCH_TREE_LEFT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 26,  1, SPRITE_PEARL, SPRITEMOVEDATA_ARCH_TREE_RIGHT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 27, 32, SPRITE_BIG_LAPRAS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_COPY_BG_WATER, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 30, 32, SPRITE_BIG_LAPRAS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_COPY_BG_WATER, OBJECTTYPE_COMMAND, end, NULL, -1

	object_const_def
	const VERMILIONCITY_BIG_SNORLAX
	const VERMILIONCITY_LAWRENCE

VermilionCitySetupLawrenceCallback:
	checkscene
	iftruefwd .done
	readvar VAR_XCOORD
	ifequalfwd 18, .done
	disappear VERMILIONCITY_LAWRENCE
	moveobject VERMILIONCITY_LAWRENCE, 19, 27
	appear VERMILIONCITY_LAWRENCE
.done
	endcallback

VermilionCitySetupBattleFactoryCallback:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftruefwd .done
	changeblock 28, 6, $f7
.done
	endcallback

VermilionCitySetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 0, 15, 5, 17, PAL_BG_GREEN, PAL_BG_GREEN, PokemonFanClubRoofPalettes
	paletteswap 21, 36, 27, 39, PAL_BG_ROOF, GROUP_VERMILION_CITY, SeagallopFerryRoofPalettes
	db -1 ; end

LawrenceIntroScript:
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 15
	special Special_FadeOutMusic
	pause 15
	showtext LawrenceOverheardText
	applymovement VERMILIONCITY_LAWRENCE, LawrenceApproachMovementData
	playsound SFX_TACKLE
	applymovement VERMILIONCITY_LAWRENCE, LawrenceBumpMovementData
	showemote EMOTE_SHOCK, VERMILIONCITY_LAWRENCE, 15
	pause 15
	readvar VAR_XCOORD
	ifequalfwd 18, .left
	applymovement VERMILIONCITY_LAWRENCE, LawrenceWalkAroundRightMovementData
	turnobject PLAYER, LEFT
	sjumpfwd .continue

.left
	applymovement VERMILIONCITY_LAWRENCE, LawrenceWalkAroundLeftMovementData
	turnobject PLAYER, RIGHT
.continue
	playmusic MUSIC_ZINNIA_ENCOUNTER_ORAS
	showtext LawrenceIntroText
	applymovement VERMILIONCITY_LAWRENCE, LawrenceWalkAwayMovementData
	disappear VERMILIONCITY_LAWRENCE
	setscene SCENE_VERMILIONCITY_NOOP
	setevent EVENT_TELEPORT_GUY
	setflag ENGINE_FLYPOINT_VERMILION
	special RestartMapMusic
	end

LawrenceWalkAwayMovementData:
	step_down
	step_down
LawrenceApproachMovementData:
	step_down
	step_down
	step_down
	step_end

LawrenceBumpMovementData:
	fix_facing
	run_step_up
	remove_fixed_facing
	step_sleep_8
	step_sleep_8
	step_end

LawrenceWalkAroundLeftMovementData:
	step_right
	step_down
	step_down
	turn_head_left
	step_end

LawrenceWalkAroundRightMovementData:
	step_left
	step_down
	step_down
	turn_head_right
	step_end

VermilionSnorlax:
	opentext
	special SpecialSnorlaxAwake
	iftruefwd .Awake
	jumpthisopenedtext

	text "Snorlax ronca"
	line "tranquilamente…"
	done

.Awake:
	writetext VermilionCityRadioNearSnorlaxText
	pause 15
	cry SNORLAX
	closetext
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCEITEM
	loadwildmon SNORLAX, 60
	startbattle
	disappear VERMILIONCITY_BIG_SNORLAX
	setevent EVENT_FOUGHT_SNORLAX
	reloadmapafterbattle
	end

VermilionGymBadgeGuy:
	checkevent EVENT_GOT_BOTTLE_CAP_FROM_VERMILION_GUY
	iftrue_jumptextfaceplayer VermilionCityBadgeGuyBattleEdgeText
	readvar VAR_BADGES
	ifequalfwd 16, .AllBadges
	ifgreater 13, .MostBadges
	ifgreater 9, .SomeBadges
	jumpthistextfaceplayer

	text "En Kanto se reúnen"
	line "entrenadores"
	cont "habilidosos."

	para "Los Líderes de"
	line "Gimnasio son muy"
	cont "fuertes."

	para "No será fácil"
	line "vencerlos."
	done

.SomeBadges:
	jumpthistextfaceplayer

	text "¿Has empezado a"
	line "coleccionar las"
	cont "Medallas de"
	cont "Kanto?"

	para "¿No crees que los"
	line "entrenadores de"
	cont "aquí son duros?"
	done

.MostBadges:
	jumpthistextfaceplayer

	text "Supongo que"
	line "pronto acabarás"

	para "tu conquista de"
	line "los Gimnasios de"
	cont "Kanto."

	para "Avísame si"
	line "consigues las"
	cont "ocho Medallas."
	done

.AllBadges:
	faceplayer
	opentext
	writetext VermilionCityBadgeGuyAllBadgesText
	promptbutton
	verbosegiveitem BOTTLE_CAP, iffalse_endtext
	setevent EVENT_GOT_BOTTLE_CAP_FROM_VERMILION_GUY
	writetext VermilionCityBadgeGuyBattleEdgeText
	waitendtext

VermilionMachokeOwnerScript:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer VermilionMachokeOwnerText
	jumpthistextfaceplayer

	text "¡Mis #mon"
	line "prepararon el"
	cont "terreno para"
	cont "construir ese"
	cont "enorme edificio!"

	para "Es una pena que el"
	line "público aún no"
	cont "pueda entrar…"
	done

VermilionCitySuperNerd2Script:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer VermilionCitySuperNerd2Text
	jumpthistextfaceplayer

	text "¡La Fábrica de"
	line "Combate es"
	cont "nuevecita!"

	para "¡Pero consume una"
	line "cantidad enorme"
	cont "de energía…"

	para "Con la Central"
	line "Eléctrica"
	cont "apagada, es"
	cont "inútil!"
	done

VermilionCityBadgeGuyBattleEdgeText:
	text "Tener una gran"
	line "variedad de tipos"
	cont "de #mon"

	para "debería darte"
	line "ventaja en"
	cont "combate."

	para "Seguro que las"
	line "Medallas de Kanto"
	cont "te ayudarán."
	done

LawrenceOverheardText:
	text "…Así que el"
	line "#mon legendario"
	cont "no estaba en esa"
	cont "isla…"

	para "Debo continuar mi"
	line "búsqueda en otro"
	cont "lugar…"
	done

LawrenceIntroText:
	text "Lawrence:"
	line "Discúlpame por"
	cont "chocar contigo."

	para "Tengo prisa por"
	line "completar mi"
	cont "colección."

	para "Mi nombre es"
	line "Lawrence III."

	para "¿Y tú eres el"
	line "Campeón de la"
	cont "Liga?"

	para "…Bueno, las"
	line "apariencias"
	cont "engañan."

	para "Los #mon"
	line "legendarios"
	cont "siempre han sido"
	cont "mi pasión."

	para "Tomé el Ferry"
	line "Seagallop hasta"

	para "la Isla Shamouti,"
	line "pero no encontré"
	cont "el que buscaba."

	para "Oh, ¿Te has"
	line "encontrado con"
	cont "#mon fuera de"
	cont "las leyendas de"
	cont "Johto?"

	para "Entonces nuestros"
	line "caminos pueden"
	cont "cruzarse de nuevo"
	cont "como coleccio-"
	cont "nistas."

	para "Pero de verdad"
	line "debo seguir mi"
	cont "camino. ¡Adiós!"
	done

VermilionCityTeacherText:
	text "El Puerto Carmín"
	line "es la puerta"
	cont "marítima de"
	cont "Kanto."

	para "Aquí atracan"
	line "transatlánticos"
	cont "de todo el mundo."
	done

VermilionMachokeOwnerText:
	text "¡Mis #mon"
	line "prepararon el"
	cont "terreno para"
	cont "construir ese"
	cont "enorme edificio!"

	para "Era un Machop hace"
	line "tres años,"

	para "¡pero el esfuerzo"
	line "lo hizo"
	cont "evolucionar!"
	done

VermilionMachokeText:
	text "Machoke: ¡Guooh"
	line "gogogoh!"
	done

VermilionCitySuperNerdText:
	text "Hay ocho Gimnasios"
	line "en Kanto."

	para "Ese gran edificio"
	line "es el Gimnasio"
	cont "#mon de Carmín."
	done

VermilionCitySuperNerd2Text:
	text "La Fábrica de"
	line "Combate es"
	cont "nuevecita, ¡pero"

	para "ya están llegando"
	line "entrenadores"

	para "de regiones"
	line "lejanas para"
	cont "aceptar el reto!"
	done

VermilionCityOfficerFText:
	text "El generador de la"
	line "Central Eléctrica"
	cont "está apagado, así"

	para "que no es seguro"
	line "abrir la Fábrica"
	cont "de Combate."
	done

VermilionCityOfficerText:
	text "Lo siento, la"
	line "Fábrica de Combate"
	cont "está cerrada"

	para "hasta que la"
	line "Central Eléctrica"
	cont "vuelva a"
	cont "funcionar."
	done

VermilionCitySailorText:
	text "¡Nada mejor que"
	line "el buen aire de"
	cont "mar!"
	done

VermilionCityRadioNearSnorlaxText:
	text "Se colocó el"
	line "#gear cerca del"
	cont "Snorlax dormido…"

	para "…"

	para "¡Snorlax se"
	line "despertó!"
	done

VermilionCityBadgeGuyAllBadgesText:
	text "¡Felicidades!"

	para "Conseguiste todas"
	line "las Medallas de"
	cont "Kanto."

	para "Tengo una"
	line "recompensa por tu"
	cont "esfuerzo."
	done

VermilionCitySignText:
	text "Ciudad Carmín"

	para "El Puerto de los"
	line "Atardeceres"
	cont "Exquisitos"
	done

VermilionGymSignText:
	text "Ciudad Carmín"
	line "Gimnasio #mon"
	cont "Líder: Lt.Surge"

	para "El Americano"
	line "Relámpago"
	done

PokemonFanClubSignText:
	text "Club de Fans"
	line "#mon"

	para "¡Todos los "
	line "#Fans son"
	cont "bienvenidos!"
	done

VermilionCityDiglettsCaveSignText:
	text "Cueva Diglett"
	done

VermilionCityPortSignText:
	text "Puerto Carmín"
	line "Entrada"
	done

VermilionCityPierSignText:
	; '◀' and '▼' are not compressible
	assert '◀' > HUFFMAN_LAST_SHIFTED_CHAR && '◀' >= HUFFMAN_FIRST_SHIFTED_TOKEN
	assert '▼' > HUFFMAN_LAST_SHIFTED_CHAR && '▼' >= HUFFMAN_FIRST_SHIFTED_TOKEN
	db "◀ S.S.Aqua<LINE>▼ Seagallop Ferry<DONE>"

VermilionCityAdvancedTipsSignText:
	text "¡Consejos"
	line "avanzados!"

	para "¡Tu Tarjeta de"
	line "Entrenador tiene"
	cont "espacio para"
	cont "dieciséis"
	cont "Medallas!"
	done

VermilionCityBattleFactorySignText:
	text "Fábrica de Combate"

	para "¡Gánalo Todo con"
	line "#mon de"
	cont "Alquiler!"
	done
