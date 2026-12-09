CeladonDeptStoreRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 17,  2, CELADON_DEPT_STORE_5F, 2

	def_coord_events

	def_bg_events
	bg_event 16,  2, BGEVENT_JUMPTEXT, CeladonDeptStoreRoofDirectoryText

	def_object_events
	object_event 13,  2, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDeptStoreRoofSuperNerdText, -1
	object_event 16,  5, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 1, 2, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDeptStoreRoofYoungsterText, -1
	object_event  5,  3, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonDeptStoreRoofGameboyKid1Script, -1
	object_event  8,  2, SPRITE_GAMER_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeladonDeptStoreRoofGameboyKid2Script, -1

CeladonDeptStoreRoofGameboyKid1Script:
	showtextfaceplayer .Text
	turnobject LAST_TALKED, DOWN
	end

.Text:
	text "Cambié mi #mon"
	line "mientras"

	para "llevaba una"
	line "Mejora."
	done

CeladonDeptStoreRoofGameboyKid2Script:
	showtextfaceplayer .Text
	turnobject LAST_TALKED, DOWN
	end

.Text:
	text "¡Genial! Por fin"
	line "tendré un"
	cont "Porygon!"

	para "Se me dan mal"
	line "las tragaperras,"

	para "así que nunca"
	line "tengo monedas"
	cont "suficientes…"

	para "¡Lo criaré con"
	line "una Mejora para"
	cont "evolucionarlo!"
	done

CeladonDeptStoreRoofSuperNerdText:
	text "Una máquina"
	line "expendedora con"
	cont "ruleta de"
	cont "premios…"

	para "Ya no se ven"
	line "de esas."
	done

CeladonDeptStoreRoofYoungsterText:
	text "Puedo jugar en"
	line "la tercera"
	cont "planta, y venir"

	para "aquí cuando"
	line "tenga sed!"

	para "¡Esta tienda es"
	line "genial!"
	done

CeladonDeptStoreRoofDirectoryText:
	text "6F: Plaza Terraza"
	line "Máquinas Expend."
	done
