_PrintDayOfWeek::
	push hl
	push bc
	ld c, a
	ld b, 0
	ld hl, .Days
	add hl, bc
	ld c, [hl]
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	rst PlaceString
	ld h, b
	ld l, c
	ld de, .Day
	rst PlaceString
	pop hl
	ret

.Days:
	dr .Domingo
	dr .Lunes
	dr .Martes
	dr .Miercoles
	dr .Jueves
	dr .Viernes
	dr .Sabado

.Domingo:   db "Domingo@"
.Lunes:     db "Lunes@"
.Martes:    db "Martes@"
.Miercoles: db "Miércoles@"
.Jueves:    db "Jueves@"
.Viernes:   db "Viernes@"
.Sabado:    db "Sábado@"
.Day:       db "@"
