SafariZoneWardensHome_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, FUCHSIA_CITY, 5
	warp_event  5,  7, FUCHSIA_CITY, 5

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPSTD, picturebookshelf
	bg_event  5,  0, BGEVENT_JUMPTEXT, WardenPhotoText
	bg_event  7,  0, BGEVENT_JUMPTEXT, SafariZonePhotoText
	bg_event  8,  1, BGEVENT_JUMPTEXT, WardensHouseCuriosText
	bg_event  9,  1, BGEVENT_JUMPTEXT, WardensHouseCuriosText

	def_object_events
	object_event  2,  4, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, WardensGranddaughter, -1

WardensGranddaughter:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_WARDENS_GRANDDAUGHTER
	iftruefwd .AlreadyMet
	writetext WardensGranddaughterText1
	yesorno
	iffalse_jumpopenedtext WardensGranddaughterText2
	writetext WardensGranddaughterText3
	waitbutton
	closetext
	setevent EVENT_TALKED_TO_WARDENS_GRANDDAUGHTER
	end
.AlreadyMet:
	jumpthisopenedtext

	text "Mucha gente se"
	line "decepcionó"

	para "cuando cerró el"
	line "Juego Safari,"

	para "pero yo no lo"
	line "echo de menos."

	para "Solo echo de menos"
	line "a mi abuelo…"
	done

WardensGranddaughterText1:
	text "Mi abuelo es el"
	line "Guarda de la"
	cont "Zona Safari."

	para "Al menos lo"
	line "era…"

	para "Si te cuento la"
	line "historia, ¿me"

	para "prometes no ir"
	line "contándolo por"
	cont "ahí?"
	done

WardensGranddaughterText2:
	text "…Ya veo…"
	done

WardensGranddaughterText3:
	text "Hace tres años se"
	line "descubrió que"

	para "dejaba al Team"
	line "Rocket cazar"

	para "#mon de la Zona"
	line "Safari para"

	para "venderlos en la"
	line "Sala de Juegos."

	para "Huyó al extranjero"
	line "para evitar que"
	cont "lo arrestaran."

	para "…No es justo."

	para "Dicen que el jefe"
	line "de Silph estaba"

	para "igual de metido"
	line "con el Team"
	cont "Rocket,"

	para "pero pagó obras"
	line "benéficas para"

	para "proteger #mon,"
	line "y sigue en su"
	cont "puesto."
	done

WardenPhotoText:
	text "Es una foto de"
	line "un anciano"
	cont "sonriente"

	para "rodeado de"
	line "#mon."
	done

SafariZonePhotoText:
	text "Es una foto de"
	line "una gran llanura"

	para "con #mon raros"
	line "retozando."
	done

WardensHouseCuriosText:
	text "Es una vitrina"
	line "llena de"

	para "fósiles y viejos"
	line "objetos #mon."
	done
