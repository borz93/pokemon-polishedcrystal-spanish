VermilionHouseFishingSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 1
	warp_event  3,  7, VERMILION_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  5,  0, BGEVENT_JUMPTEXT, FishingGurusHousePhotoText

	def_object_events
	object_event  2,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, FishingGuruText, -1

FishingGuruText:
	text "Soy el Gurú de la"
	line "Pesca, el mediano"

	para "de los tres"
	line "Hnos. Pesca."

	para "¿Conoces a mi"
	line "amigo, el"

	para "Pescador Mayor del"
	line "Lago de la Furia?"

	para "Sueña con ver el"
	line "Magikarp más"
	cont "grande del mundo."

	para "Si no te importa,"
	line "¿Podrías"
	cont "enseñarle los"

	para "Magikarp que"
	line "captures?"

	para "Quién sabe, quizá"
	line "captures el"
	cont "Magikarp soñado."
	done

FishingGurusHousePhotoText:
	text "Es una foto de"
	line "gente pescando…"

	para "Se lo están"
	line "pasando genial…"
	done
