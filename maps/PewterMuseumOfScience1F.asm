PewterMuseumOfScience1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10,  7, PEWTER_CITY, 6
	warp_event 11,  7, PEWTER_CITY, 8
	warp_event 16,  7, PEWTER_CITY, 7
	warp_event 17,  7, PEWTER_CITY, 7
	warp_event  7,  7, PEWTER_MUSEUM_OF_SCIENCE_2F, 1

	def_coord_events

	def_bg_events
	bg_event  2,  3, BGEVENT_READ, KabutopsFossilSignpostScript
	bg_event  6,  3, BGEVENT_READ, OmastarFossilSignpostScript
	bg_event  3,  6, BGEVENT_READ, AerodactylFossilSignpostScript
	bg_event 12,  1, BGEVENT_JUMPTEXT, Museum1FBookshelfSignpostText
	bg_event 13,  1, BGEVENT_JUMPTEXT, Museum1FBookshelfSignpostText
	bg_event 14,  1, BGEVENT_JUMPTEXT, Museum1FBookshelfSignpostText
	bg_event 15,  1, BGEVENT_JUMPTEXT, Museum1FBookshelfSignpostText
	bg_event 17,  1, BGEVENT_JUMPTEXT, Museum1FBookshelfSignpostText
	bg_event 18,  1, BGEVENT_JUMPTEXT, Museum1FBookshelfSignpostText

	def_object_events
	object_event 18,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GRAY, OBJECTTYPE_SCRIPT, 0, Museum1FFossilScientistScript, -1
	object_event 12,  4, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Museum1FReceptionistScript, -1
	object_event 16,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GRAY, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum1FScientistText, -1
	object_event  1,  7, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum1FGrampsText, -1
	object_event  4,  3, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum1FYoungsterText, -1

	object_const_def
	const PEWTERMUSEUMOFSCIENCE1F_SCIENTIST2

Museum1FFossilScientistScript:
	faceplayer
	opentext
	writetext Museum1FFossilScientistText
	waitbutton
	loadmem wResurrectFossilScriptBank, BANK(.FaceRight)
	loadmem wResurrectFossilScript+0, LOW(.FaceRight)
	loadmem wResurrectFossilScript+1, HIGH(.FaceRight)
	farsjump AskResurrectFossilScript

.FaceRight:
	turnobject PEWTERMUSEUMOFSCIENCE1F_SCIENTIST2, RIGHT
	end

Museum1FReceptionistScript:
	readvar VAR_FACING
	ifequalfwd DOWN, .Sneak
	ifequalfwd LEFT, .Sneak
	jumpthistextfaceplayer

	text "¡Bienvenido!"

	para "Gracias a una"
	line "generosa donación"
	cont "de Silph S.A,"

	para "¡la entrada es"
	line "gratuita!"

	para "Adelante, por"
	line "favor."
	done

.Sneak:
	jumpthistextfaceplayer

	text "¡No puedes colarte"
	line "por atrás!"
	done

KabutopsFossilSignpostScript:
	reanchormap
	trainerpic KABUTOPS_FOSSIL
	waitbutton
	closepokepic
	jumpthistext

	text "Fósil Kabutops"
	line "(Domo)"

	para "Un #mon"
	line "primitivo y raro."
	done

OmastarFossilSignpostScript:
	reanchormap
	trainerpic OMASTAR_FOSSIL
	waitbutton
	closepokepic
	jumpthistext

	text "Fósil Omastar"
	line "(Hélix)"

	para "Un #mon"
	line "primitivo y raro."
	done

AerodactylFossilSignpostScript:
	reanchormap
	trainerpic AERODACTYL_FOSSIL
	waitbutton
	closepokepic
	jumpthistext

	text "Fósil Aerodactyl"

	para "Un #mon"
	line "primitivo y raro."
	done

Museum1FScientistText:
	text "Estamos orgullosos"
	line "de tres fósiles de"

	para "#mon raros y"
	line "prehistóricos."

	para "¡Yo ayudé a"
	line "montarlos!"
	done

Museum1FFossilScientistText:
	text "¿Sabías que puedes"
	line "extraer #mon de"
	cont "los fósiles?"

	para "Si alguna vez lo"
	line "necesitas, ¡deja"
	cont "que me encargue!"
	done

Museum1FGrampsText:
	text "¡Ese es un fósil"
	line "magnífico!"
	done

Museum1FYoungsterText:
	text "¡Hay dos lugares"
	line "que me encantan!"

	para "Uno son las Ruinas"
	line "de Alfa en Johto."

	para "¡El otro es el"
	line "Museo de Ciencias"
	cont "de Plateada!"

	para "Ambos me dan una"
	line "sensación de"
	cont "historia."
	done

Museum1FBookshelfSignpostText:
	text "¡Libros gruesos y"
	line "bien leídos!"

	para "Manual de"
	line "Arqueología,"
	cont "#mon Perdidos,"

	para "Ancestros #mon,"
	line "Cuidados en la"
	cont "Capa de Marga de"
	cont "Kanto…"
	done
