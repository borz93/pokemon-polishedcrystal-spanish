FuchsiaAquarium2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, FuchsiaAquariumCheckIfWeekend

	def_warp_events
	warp_event 10,  2, FUCHSIA_AQUARIUM_1F, 3

	def_coord_events

	def_bg_events
	bg_event  1,  5, BGEVENT_READ, FuchsiaAquarium1FRemoraidSign
	bg_event  2,  5, BGEVENT_READ, FuchsiaAquarium1FMantineSign
	bg_event  6,  5, BGEVENT_READ, FuchsiaAquarium1FSquirtleOrSeelSign
	bg_event 15,  5, BGEVENT_READ, FuchsiaAquarium1FShellderOrKrabbySign
	bg_event 16,  5, BGEVENT_READ, FuchsiaAquarium1FStaryuSign
	bg_event 12,  2, BGEVENT_JUMPTEXT, FuchsiaAquarium2FPosterText

	def_object_events
	object_event  1,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_ADMIN_MEOWTH, 0, REMORAID, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event  2,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_TOP, 0, MANTINE, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event  6,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, SQUIRTLE, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  6,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_ADMIN_MEOWTH, 0, SEEL, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	object_event 15,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, SHELLDER, -1, PAL_NPC_AQUA_PURPLE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event 15,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, KRABBY, -1, PAL_NPC_AQUA_RED, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	object_event 16,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, STARYU, -1, PAL_NPC_AQUA_BROWN, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event 12,  8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, FuchsiaAquarium2FPokefanMScript, -1
	object_event 16, 7, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaAquarium2FPokefanFText, -1
	object_event  2,  7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_DARK_RED, OBJECTTYPE_SCRIPT, 0, FuchsiaAquarium2FLassScript, -1
	object_event  3,  7, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_AZURE, OBJECTTYPE_SCRIPT, 0, FuchsiaAquarium2FBattleGirlScript, -1

FuchsiaAquarium1FRemoraidSign:
	showtext .RemoraidText
	reanchormap
	pokepic REMORAID
	cry REMORAID
	waitbutton
	closepokepic
	setmonval REMORAID
	special SpecialSeenMon
	end

.RemoraidText:
	text "Nombre: Remoraid"

	para "Usa su aleta"
	line "dorsal como"
	cont "ventosa y se pega"

	para "a la panza de un"
	line "Mantine para comer"
	cont "sus sobras."
	done

FuchsiaAquarium1FMantineSign:
	showtext .MantineText
	reanchormap
	pokepic MANTINE
	cry MANTINE
	waitbutton
	closepokepic
	setmonval MANTINE
	special SpecialSeenMon
	end

.MantineText:
	text "Nombre: Mantine"

	para "Si coge suficiente"
	line "velocidad, puede"

	para "salir del agua y"
	line "volar sobre las"
	cont "olas."
	done

FuchsiaAquarium1FSquirtleOrSeelSign:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .weekend
	showtext .SquirtleText
	reanchormap
	pokepic SQUIRTLE
	cry SQUIRTLE
	waitbutton
	closepokepic
	setmonval SQUIRTLE
	special SpecialSeenMon
	end

.weekend:
	showtext .SeelText
	reanchormap
	pokepic SEEL
	cry SEEL
	waitbutton
	closepokepic
	setmonval SEEL
	special SpecialSeenMon
	end

.SquirtleText:
	text "Nombre: Squirtle"

	para "Su caparazón se"
	line "parece a una"
	cont "moneda antigua,"

	para "así que una región"
	line "acuñó hace poco"

	para "monedas de ¥100"
	line "conmemorativas"
	cont "con Squirtle."
	done

.SeelText:
	text "Nombre: Seel"

	para "Este #mon no"
	line "bebe agua."

	para "Se hidrata solo"
	line "con las presas"
	cont "que come."
	done

FuchsiaAquarium1FShellderOrKrabbySign:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .weekend
	showtext .ShellderText
	reanchormap
	pokepic SHELLDER
	cry SHELLDER
	waitbutton
	closepokepic
	setmonval SHELLDER
	special SpecialSeenMon
	end

.weekend:
	showtext .KrabbyText
	reanchormap
	pokepic KRABBY
	cry KRABBY
	waitbutton
	closepokepic
	setmonval KRABBY
	special SpecialSeenMon
	end

.ShellderText:
	text "Nombre: Shellder"

	para "Cambia mucho de"
	line "forma al morder a"

	para "un Slowpoke para"
	line "coevolucionar,"

	para "pero no se"
	line "considera una"
	cont "evolución propia."
	done

.KrabbyText:
	text "Nombre: Krabby"

	para "Los pescadores"
	line "soltaban a los"
	cont "Krabby cuyo"

	para "caparazón parecía"
	line "un samurái"
	cont "enfadado."

	para "Por eso quizá hoy"
	line "sobreviven más"
	cont "Krabby con"

	para "dibujos que"
	line "parecen caras"
	cont "humanas."
	done

FuchsiaAquarium1FStaryuSign:
	showtext .StaryuText
	reanchormap
	pokepic STARYU
	cry STARYU
	waitbutton
	closepokepic
	setmonval STARYU
	special SpecialSeenMon
	end

.StaryuText:
	text "Nombre: Staryu"

	para "Una famosa serie"
	line "infantil de"
	cont "ciencia ficción"

	para "tiene superhéroes"
	line "con poderes"

	para "basados en la gema"
	line "de Staryu."
	done

FuchsiaAquarium2FPosterText:
	text "Los fines de"
	line "semana cambiamos"
	cont "las exhibiciones"

	para "para que los"
	line "#mon no se"
	cont "aburran."
	done

FuchsiaAquarium2FPokefanMScript:
	checkevent EVENT_GOT_EJECT_BUTTON_FROM_FUCHSIA_AQUARIUM
	iftrue_jumptextfaceplayer .Text2
	faceplayer
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem EJECT_BUTTON, iffalse_endtext
	setevent EVENT_GOT_EJECT_BUTTON_FROM_FUCHSIA_AQUARIUM
	jumpthisopenedtext

.Text2:
	text "Una vez le di a un"
	line "Chansey con una"
	cont "piedra y huyó"

	para "tan rápido como si"
	line "llevara un Botón"
	cont "Escape."

	para "Ay, qué tiempos"
	line "aquellos…"
	done

.Text1:
	text "¡Tantos #mon"
	line "tras el cristal y"

	para "no puedo tirarles"
	line "nada!"

	para "Echo de menos"
	line "lanzar cebo y"
	cont "piedras en el"
	cont "Juego Safari…"

	para "Hasta que por"
	line "megafonía decían"

	para "que se acababa el"
	line "tiempo y me"
	cont "echaban."

	para "Bah, quédate tú"
	line "con esto."
	done

FuchsiaAquarium2FPokefanFText:
	text "Que el Guardián se"
	line "fuera de repente"

	para "fue una bendición"
	line "disfrazada."

	para "¡Ahora tenemos"
	line "este precioso"
	cont "acuario!"
	done

FuchsiaAquarium2FLassScript:
	turnobject LAST_TALKED, RIGHT
	showtext .Text1
	faceplayer
	showtext .Text2
	turnobject LAST_TALKED, UP
	end

.Text1:
	text "Remoraid se pega a"
	line "Mantine y comparte"
	cont "su fortuna…"

	para "Es romántico,"
	line "¿no?"
	done

.Text2:
	text "¡Me aprendí un"
	line "montón de datos"
	cont "de la #dex"

	para "para impresionar"
	line "a mi cita!"
	done

FuchsiaAquarium2FBattleGirlScript:
	faceplayer
	showtext .Text
	turnobject LAST_TALKED, UP
	end

.Text:
	text "Mi cita lleva una"
	line "hora hablando sin"

	para "parar de #mon"
	line "de agua…"

	para "¿Crees que en San"
	line "Valentín querrá"

	para "pescado en vez de"
	line "bombones?"
	done
