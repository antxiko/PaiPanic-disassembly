; ==========================================================================
; Pai Panic - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB" y la direccion de INIT, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,012h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS relleno: FF: en los demas cartuchos de ASCII, aqui va donde esta la
;   firma
;   0x8010..0x8012  (2 bytes)
DATA_relleno:
	defb 0ffh,0ffh	; 8010

; ======================================================================
; CODIGO 0x8012..0x82fc  (746 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE Y LAS PARTIDAS =====
; ----------------------------------------------------------------------
inicio:
	ld sp,0f000h		;8012   ; la pila, por debajo de las variables del sonido
	call sonido_a_cero		;8015   ; el sonido, a cero
	call engancha		;8018   ; engancha la musica al reloj
	ld de,0bebch		;801b   ; las dos voces
	ld a,000h		;801e
	call prepara_voz		;8020   ; prepara una voz
	ld de,0bef5h		;8023
	ld a,001h		;8026
	call prepara_voz		;8028   ; prepara una voz
	ld hl,00000h		;802b   ; la flecha, en un jugador y nivel 1
	ld (0e9f0h),hl		;802e   ; la flecha del menu: el nivel
otra_partida:
	call pantalla_del_juego_nueva		;8031   ; prepara la pantalla del juego
	call dibuja_el_menu		;8034   ; dibuja el menu
	call menu		;8037   ; y espera a que elijan
	call baraja_el_azar		;803a   ; baraja el azar con el registro R
	ld a,000h		;803d
	ld (0e914h),a		;803f   ; si ha cantado ron sin tenerlo
	ld (0e803h),a		;8042   ; la ficha que cae: su linea
	ld (0e807h),a		;8045   ; cuantos puntos ha corrido la cinta: a los 14, otra ficha
	ld (0e806h),a		;8048   ; el turno de la cinta
	ld (0e808h),a		;804b   ; el turno de la ficha que cae
	ld (0e80ah),a		;804e   ; el turno de andar
	ld (0e80bh),a		;8051   ; el turno del salto
	ld (0e80ch),a		;8054   ; el turno de ordenar
	ld (0e911h),a		;8057   ; el turno del martillo
	ld a,001h		;805a   ; empieza el jugador 1
	ld (0e809h),a		;805c   ; a quien le toca, 1 o 2
	ld (0e80eh),a		;805f   ; el turno de los dados que botan
	ld a,022h		;8062
	ld (0e8f0h),a		;8064   ; si se esta ordenando la mano: 22h, no
	ld a,000h		;8067
	ld (0e907h),a		;8069   ; el viento de la ronda
	ld hl,00000h		;806c
	ld (0e902h),hl		;806f   ; los puntos del jugador 1, sin el cero final
	ld (0e904h),hl		;8072   ; los del jugador 2
	ld a,000h		;8075
	ld (0e908h),a		;8077   ; el viento del jugador
	ld a,005h		;807a   ; cinco martillos para cada uno, ademas del que lleva
	ld (0e90bh),a		;807c   ; los martillos del jugador 1
	ld (0e90ch),a		;807f   ; los del jugador 2
otra_mano:
	call sonido_a_cero		;8082
	ld de,0bebch		;8085
	ld a,000h		;8088
	call prepara_voz		;808a   ; prepara una voz
	ld de,0bef5h		;808d
	ld a,001h		;8090
	call prepara_voz		;8092   ; prepara una voz
	ld c,022h		;8095   ; una de las 34 fichas
	call azar		;8097   ; un numero al azar, de 0 a C-1
	ld (0e906h),a		;809a   ; el dora de esta mano
	call reparte_el_muro		;809d   ; reparte el muro
	ld a,049h		;80a0   ; 73 fichas: las 56 y las que tarda en vaciarse la cinta
	ld (0e90dh),a		;80a2   ; cuantas fichas faltan para acabar
	ld a,000h		;80a5
	ld (0e912h),a		;80a7   ; si ha pedido ron
	ld hl,082fch		;80aa   ; por el nivel y la ronda, cuantos dados
	ld a,(0e913h)		;80ad   ; el nivel elegido, de 0 a 3
	ld c,a			;80b0
	ld a,(0e907h)		;80b1   ; el viento de la ronda
	add a,c			;80b4
	sla a		;80b5   ; dos bytes por nivel
	ld c,a			;80b7
	ld b,000h		;80b8
	add hl,bc			;80ba
	ld a,(hl)			;80bb   ; los que botan
	inc hl			;80bc
	ld (0e82ah),a		;80bd   ; cuantos dados que botan puede haber
	ld a,(hl)			;80c0   ; y los que ruedan
	ld (0e828h),a		;80c1   ; cuantos dados que ruedan puede haber
	ld a,000h		;80c4
	ld (0e82bh),a		;80c6   ; cuantos hay
	ld (0e829h),a		;80c9   ; cuantos hay
	ld hl,0e830h		;80cc   ; los dados que ruedan
	ld de,0e831h		;80cf   ; los dados que ruedan
	ld bc,0000bh		;80d2   ; borra los cuatro dados
	ld (hl),000h		;80d5   ; los dados que ruedan
	ldir		;80d7
	call pantalla_del_juego_nueva		;80d9   ; prepara la pantalla del juego
	call fichas_de_arriba_y_dora		;80dc   ; las fichas de arriba
	ld a,001h		;80df
	call puntos		;80e1   ; los puntos de un jugador
	ld a,002h		;80e4   ; los puntos de los dos
	call puntos		;80e6   ; los puntos de un jugador
	ld a,(0e809h)		;80e9   ; a quien le toca, 1 o 2
	call martillos		;80ec   ; los martillos que quedan
	call letrero_player		;80ef   ; "PLAYER" y su numero
	call cinta_a_vram		;80f2   ; lleva la cinta a la VRAM
	ld hl,0ffffh		;80f5   ; un respiro
	call espera		;80f8   ; un respiro
	ld hl,03f00h		;80fb   ; aun no esta pintado en ningun sitio
	ld (0e823h),hl		;80fe   ; donde estaba pintado
	ld a,020h		;8101   ; en el centro
	ld (0e821h),a		;8103   ; donde esta, de cuarto en cuarto de ficha
	ld a,000h		;8106
	ld (0e820h),a		;8108   ; por donde va el salto, 0 en el suelo
	ld (0e822h),a		;810b   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	call pinta_jugador		;810e   ; pinta al jugador
	ld a,01ah		;8111   ; empieza la musica
	call manda_a_las_voces		;8113   ; cambia las tres voces
	call mano		;8116   ; la mano
	ld a,015h		;8119   ; calla
	call manda_a_las_voces		;811b   ; cambia las tres voces
	inc b			;811e   ; FF: se ha quedado sin martillos
	jp z,se_acabo_para_el		;811f   ; fin para el
	ld a,b			;8122
	cp 089h		;8123   ; 88h: ha pedido ron
	call z,ha_pedido_ron		;8125
	inc b			;8128
	jp z,se_acabo_para_el		;8129
a_quien_le_toca:
	ld a,(0e90ah)		;812c   ; cuantos juegan
	cp 001h		;812f
	jr z,le_toca_al_1		;8131
	ld a,(0e809h)		;8133   ; a quien le toca, 1 o 2
	cp 001h		;8136
	jr z,le_toca_al_2		;8138
	ld a,(0e90bh)		;813a   ; los martillos del jugador 1
	cp 0ffh		;813d   ; ¿los dos sin martillos?
	jr nz,le_toca_al_1		;813f
	ld a,(0e90ch)		;8141   ; los del jugador 2
	cp 0ffh		;8144
	jp z,otra_partida		;8146   ; al menu
	jr cambia_el_viento		;8149
le_toca_al_2:
	ld a,002h		;814b
	ld (0e809h),a		;814d   ; a quien le toca, 1 o 2
	ld a,(0e90ch)		;8150   ; los del jugador 2
	cp 0ffh		;8153
	jr nz,L_8174		;8155
le_toca_al_1:
	ld a,001h		;8157
	ld (0e809h),a		;8159   ; a quien le toca, 1 o 2
	ld a,(0e90bh)		;815c   ; los martillos del jugador 1
	cp 0ffh		;815f
	jp z,otra_partida		;8161
cambia_el_viento:		; Despues de cada mano; con dos, cuando han jugado los dos
	ld hl,0e908h		;8164   ; el viento del jugador
	ld a,(hl)			;8167   ; el viento del jugador
	inc a			;8168
	and 003h		;8169
	ld (hl),a			;816b   ; el viento del jugador
	jr nz,L_8174		;816c
	ld hl,0e907h		;816e   ; cada cuatro, cambia la ronda, y con ella los dados
	inc (hl)			;8171   ; el viento de la ronda
	res 2,(hl)		;8172   ; el viento de la ronda
L_8174:
	jp otra_mano		;8174
ha_pedido_ron:
	call cuenta_la_mano		;8177   ; lo que vale la mano
	and a			;817a
	jr nz,suma_los_puntos		;817b
	call castigo		;817d   ; nada: el castigo
	ret			;8180
suma_los_puntos:		; A x 100: 36 y 64 veces
	ld hl,00000h		;8181
	ld e,a			;8184
	ld d,000h		;8185
	sla e		;8187   ; por 4
	rl d		;8189
	sla e		;818b
	rl d		;818d
	add hl,de			;818f   ; por 36
	sla e		;8190   ; por 32
	rl d		;8192
	sla e		;8194
	rl d		;8196
	sla e		;8198
	rl d		;819a
	add hl,de			;819c   ; y por 100
	sla e		;819d   ; por 64
	rl d		;819f
	add hl,de			;81a1   ; mas 64: 100
	ex de,hl			;81a2
	ld a,(0e809h)		;81a3   ; a quien le toca, 1 o 2
	cp 001h		;81a6
	jr nz,L_81B7		;81a8
	ld hl,(0e902h)		;81aa   ; los puntos del jugador 1, sin el cero final
	add hl,de			;81ad   ; al jugador 1
	ld (0e902h),hl		;81ae   ; los puntos del jugador 1, sin el cero final
	ld hl,0e90bh		;81b1   ; los martillos del jugador 1
	inc (hl)			;81b4   ; y un martillo de regalo
	jr L_81C2		;81b5
L_81B7:
	ld hl,(0e904h)		;81b7   ; los del jugador 2
	add hl,de			;81ba   ; al jugador 2
	ld (0e904h),hl		;81bb   ; los del jugador 2
	ld hl,0e90ch		;81be   ; los del jugador 2
	inc (hl)			;81c1   ; los del jugador 2
L_81C2:
	ld b,010h		;81c2   ; una pausa larga
L_81C4:
	ld hl,0f000h		;81c4
	call espera		;81c7   ; espera HL vueltas
	djnz L_81C4		;81ca
	ret			;81cc
se_acabo_para_el:
	nop			;81cd
	call letrero_game_over		;81ce   ; "GAME OVER"
	ld b,00ah		;81d1
L_81D3:
	ld hl,0ffffh		;81d3
	call espera		;81d6   ; espera HL vueltas
	djnz L_81D3		;81d9
	jp a_quien_le_toca		;81db
letrero_player:
	ld hl,0e000h		;81de   ; borra la cinta
	ld de,0e001h		;81e1   ; el dibujo de la cinta
	ld bc,001dfh		;81e4
	ld (hl),000h		;81e7   ; el dibujo de la cinta
	ldir		;81e9
	ld hl,0a44fh		;81eb   ; "PLAYER"
	ld de,0e090h		;81ee   ; donde va "PLAYER"
	ld bc,000c0h		;81f1   ; seis letras
	ldir		;81f4
	ld hl,0b83ah		;81f6   ; el 1
	ld de,0e150h		;81f9   ; donde va el numero del jugador
	ld bc,00020h		;81fc   ; y una cifra
	ld a,(0e809h)		;81ff   ; a quien le toca, 1 o 2
	dec a			;8202
	jr z,L_8206		;8203
	add hl,bc			;8205   ; o el 2
L_8206:
	ldir		;8206
	ret			;8208
letrero_game_over:
	call letrero_player		;8209   ; primero, quien
	ld hl,0e400h		;820c   ; el dibujo de la mano de antes
	ld de,0e401h		;820f   ; el dibujo de la mano de antes
	ld bc,001dfh		;8212
	ld (hl),000h		;8215   ; el dibujo de la mano de antes
	ldir		;8217
	ld hl,0a597h		;8219   ; la G
	ld de,0e440h		;821c   ; la primera letra
	ld bc,00020h		;821f   ; 32 bytes
	ldir		;8222
	ld hl,0a48fh		;8224   ; la A, de "PLAYER"
	ld de,0e460h		;8227   ; la segunda
	ld bc,00020h		;822a   ; 32 bytes
	ldir		;822d
	ld hl,0a537h		;822f   ; la M
	ld de,0e480h		;8232   ; la tercera
	ld bc,00020h		;8235   ; 32 bytes
	ldir		;8238
	ld hl,0a4cfh		;823a   ; la E, de "PLAYER"
	ld de,0e4a0h		;823d   ; la cuarta
	ld bc,00020h		;8240   ; 32 bytes
	ldir		;8243
	ld hl,0a557h		;8245   ; la O y la V
	ld de,0e4d0h		;8248   ; la quinta y la sexta
	ld bc,00040h		;824b
	ldir		;824e
	ld hl,0a4cfh		;8250   ; la E y la R, tambien
	ld de,0e510h		;8253   ; y las dos ultimas
	ld bc,00040h		;8256
	ldir		;8259
	call cinta_a_vram		;825b   ; lleva la cinta a la VRAM
	call mano_de_antes_a_vram		;825e   ; lleva la mano de antes a la VRAM
	ret			;8261

; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
menu:
	ld de,(0e9f0h)		;8262   ; la flecha del menu: el nivel
L_8266:
	ld c,038h		;8266   ; la flecha
	call flecha		;8268
	ld a,000h		;826b   ; los cursores
	call mueve_la_flecha		;826d
	ld a,001h		;8270   ; o cualquiera de los dos joysticks
	call mueve_la_flecha		;8272
	ld a,002h		;8275
	call mueve_la_flecha		;8277
	ld c,044h		;827a   ; donde estaba, un hueco
	call flecha		;827c
	ld (0e9f0h),de		;827f   ; la flecha del menu: el nivel
	push de			;8283
	ld bc,00400h		;8284   ; espera un rato, mirando los botones
L_8287:
	push bc			;8287
	ld a,000h		;8288
L_828A:
	push af			;828a
	call 000d8h		;828b   ; BIOS GTTRIG - Returns current trigger status
	ld b,a			;828e
	pop af			;828f
	inc b			;8290   ; FF: apretado
	jr z,elegido		;8291
	inc a			;8293
	cp 003h		;8294   ; los dos joysticks y el teclado
	jr nz,L_828A		;8296
	pop bc			;8298
	dec bc			;8299   ; al rato vuelve a mirar los cursores
	ld a,b			;829a
	or c			;829b
	jr nz,L_8287		;829c
	pop de			;829e
	jr L_8266		;829f
elegido:
	ld hl,08000h		;82a1   ; un respiro
	call espera		;82a4   ; espera HL vueltas
	pop bc			;82a7
	pop de			;82a8
	ld a,e			;82a9
	ld (0e913h),a		;82aa   ; el nivel elegido, de 0 a 3
	inc d			;82ad   ; uno o dos
	ld a,d			;82ae
	ld (0e90ah),a		;82af   ; cuantos juegan
	ret			;82b2
flecha:		; D, uno o dos jugadores; E, el nivel
	push de			;82b3
	push af			;82b4
	sla e		;82b5   ; cada nivel, dos filas
	ld a,e			;82b7
	add a,00eh		;82b8   ; desde la 14
	ld e,a			;82ba
	ld a,d			;82bb
	ld d,00dh		;82bc   ; un jugador, columna 13
	dec a			;82be
	jr nz,L_82C4		;82bf
	ld d,012h		;82c1   ; dos, columna 18
	inc c			;82c3   ; con dos, la flecha mira al otro lado
L_82C4:
	ld hl,03400h		;82c4   ; en los colores de los caracteres
	call casilla		;82c7   ; HL + 32 x E + D: la casilla
	ld a,c			;82ca   ; la flecha o un hueco
	ld bc,00001h		;82cb
	call 00056h		;82ce   ; BIOS FILVRM - Fills VRAM with value
	pop af			;82d1
	pop de			;82d2
	ret			;82d3
mueve_la_flecha:		; A, que mando
	push de			;82d4
	call 000d5h		;82d5   ; BIOS GTSTCK - Returns the joystick status
	pop de			;82d8
	and a			;82d9
	ret z			;82da
	ld b,a			;82db
	and 003h		;82dc
	cp 001h		;82de
	jr nz,hacia_un_lado		;82e0
	inc e			;82e2
	bit 2,b		;82e3   ; 5 es abajo; 1, arriba
	jr nz,cuatro_niveles		;82e5
	dec e			;82e7
	dec e			;82e8
	jr cuatro_niveles		;82e9
hacia_un_lado:
	cp 003h		;82eb
	jr nz,cuatro_niveles		;82ed
	ld d,001h		;82ef   ; 3, derecha: dos jugadores
	bit 2,b		;82f1
	jr z,cuatro_niveles		;82f3
	ld d,000h		;82f5   ; 7, izquierda: uno
cuatro_niveles:
	ld a,e			;82f7
	and 003h		;82f8   ; en rueda
	ld e,a			;82fa
	ret			;82fb

; ----------------------------------------------------------------------
; DATOS cuantos_dados: Por nivel mas ronda: cuantos dados que botan y cuantos
;   que ruedan
;   0x82fc..0x830a  (14 bytes)
DATA_cuantos_dados:
	defb 001h,000h,002h,000h,001h,001h,002h,001h,002h,002h,002h,002h,002h,002h	; 82fc  ..............

; ======================================================================
; CODIGO 0x830a..0x8374  (106 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== RON SIN TENERLO =====
; ----------------------------------------------------------------------
castigo:		; Le cae encima el letrero "チョンボ" y pierde el martillo
	ld bc,00306h		;830a   ; el juego de sprites de 1800h
	call 00047h		;830d   ; BIOS WRTVDP - Writes data in the VDP-register
	ld hl,08398h		;8310   ; los dibujos
	ld de,01800h		;8313   ; fila 0, columna 0
	ld bc,00080h		;8316
	call 0005ch		;8319   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,08374h		;831c   ; y los sprites
	ld de,01734h		;831f
	ld bc,00024h		;8322
	call 0005ch		;8325   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,010e0h		;8328   ; empieza abajo del todo, fuera de la pantalla
baja_el_letrero:
	push de			;832b
	ld a,012h		;832c   ; cuatro sprites, uno al lado de otro
L_832E:
	push af			;832e
	call mueve_sprite		;832f   ; la columna y la linea de un sprite
	ld a,e			;8332
	add a,010h		;8333   ; dieciseis puntos mas alla
	ld e,a			;8335
	pop af			;8336
	inc a			;8337
	cp 016h		;8338
	jr nz,L_832E		;833a
	ld hl,00400h		;833c   ; despacio
	call espera		;833f   ; espera HL vueltas
	pop de			;8342
	inc e			;8343   ; un punto cada vez
	ld a,e			;8344
	cp 03bh		;8345   ; hasta el jugador
	jr nz,baja_el_letrero		;8347
	ld hl,0e822h		;8349   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	set 0,(hl)		;834c   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	ld c,002h		;834e   ; el golpe
	ld d,018h		;8350
	call pierde_el_martillo		;8352   ; lo que le ha pasado
	ld a,001h		;8355
	ld (0e914h),a		;8357   ; si ha cantado ron sin tenerlo
espera_el_martillo:
	ld hl,01000h		;835a
	call espera		;835d   ; espera HL vueltas
	call sigue_el_martillo		;8360   ; vuela
	ld a,b			;8363
	and a			;8364
	jr z,espera_el_martillo		;8365
	ld a,000h		;8367
	ld (0e914h),a		;8369   ; si ha cantado ron sin tenerlo
	push bc			;836c
	ld c,020h		;836d   ; otro martillo
	call ruido		;836f   ; un ruido
	pop bc			;8372
	ret			;8373

; ----------------------------------------------------------------------
; DATOS sprites_del_castigo: Nueve sprites: linea, columna, dibujo y color
;   0x8374..0x8398  (36 bytes)
DATA_sprites_del_castigo:
	defb 0f7h,010h,000h,000h,007h,010h,000h,000h,00fh,010h,000h,000h,00fh,010h,000h,000h	; 8374  ................
	defb 00fh,010h,000h,000h,0dfh,010h,000h,001h,0efh,010h,004h,001h,0ffh,010h,008h,001h	; 8384  ................
	defb 00fh,010h,00ch,001h	; 8394

; ----------------------------------------------------------------------
; DATOS dibujos_del_castigo: El letrero "チョンボ", mano nula: cuatro sprites
;   0x8398..0x8418  (128 bytes)
DATA_dibujos_del_castigo:
	defb 03fh,07fh,0ffh,0f0h,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0ffh,0feh,0feh,0fdh,0e3h,0ffh	; 8398  ?...............
	defb 0fch,0f6h,08fh,07fh,07fh,07fh,07fh,001h,07fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 83a8  ................
	defb 0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0ffh	; 83b8  ................
	defb 0ffh,0ffh,0ffh,007h,0f7h,0f7h,0f7h,007h,0f7h,0f7h,0f7h,007h,0ffh,0ffh,0ffh,0ffh	; 83c8  ................
	defb 0ffh,0ffh,0e7h,0f9h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f1h,0ffh	; 83d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0fdh,0fdh,0fbh,0fbh,0f7h,0efh,09fh,07fh,0ffh,0ffh	; 83e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0fbh,0fbh,0f7h,0f7h,0efh,0efh,0dfh,07fh,03fh	; 83f8  ...............?
	defb 0fdh,06eh,077h,07fh,001h,07fh,07fh,06fh,06fh,077h,077h,07bh,07bh,07dh,07eh,0fch	; 8408  .nw....ooww{{}~.

; ======================================================================
; CODIGO 0x8418..0x847c  (100 bytes)
; ======================================================================


fichas_de_arriba_y_dora:
	ld ix,0847ch		;8418
	ld a,(0e907h)		;841c   ; el viento de la ronda
	add a,01eh		;841f   ; 30: el primero de los vientos
	call pinta_ficha_de_arriba		;8421
	ld ix,08480h		;8424
	ld a,(0e908h)		;8428   ; el viento del jugador
	add a,01eh		;842b
	call pinta_ficha_de_arriba		;842d
	ld ix,08484h		;8430
	ld a,(0e906h)		;8434   ; el dora
	call pinta_ficha_de_arriba		;8437
	ret			;843a
pinta_ficha_de_arriba:
	ld c,a			;843b
	ld b,000h		;843c
	ld a,005h		;843e   ; por 32
L_8440:
	sla c		;8440   ; por 32
	rl b		;8442
	dec a			;8444
	jr nz,L_8440		;8445
	ld hl,096b8h		;8447
	add hl,bc			;844a   ; su dibujo
	ld d,01fh		;844b   ; en los dos juegos de sprites
	ld e,(ix+000h)		;844d   ; su sitio en la tabla de los sprites
	ld bc,00020h		;8450   ; 32 bytes
	push hl			;8453   ; el mismo dibujo dos veces
	push ix		;8454
	call 0005ch		;8456   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop ix		;8459
	pop hl			;845b
	ld d,027h		;845c   ; lo mismo en el otro juego
	ld e,(ix+000h)		;845e   ; el sitio de esta ficha en la tabla
	ld bc,00020h		;8461   ; 32 bytes
	push ix		;8464
	call 0005ch		;8466   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop ix		;8469
	ld d,(ix+001h)		;846b   ; su columna
	ld e,0ffh		;846e   ; arriba del todo
	ld b,00fh		;8470   ; blanca
	ld c,(ix+002h)		;8472   ; el dibujo
	ld a,(ix+003h)		;8475   ; y que sprite es
	call sprite		;8478   ; un sprite, con sus cuatro bytes
	ret			;847b

; ----------------------------------------------------------------------
; DATOS fichas_de_arriba: Donde van el viento de la ronda, el del jugador y el
;   dora
;   0x847c..0x8488  (12 bytes)
DATA_fichas_de_arriba:
	defb 0a0h,050h,0f4h,00ah,0c0h,070h,0f8h,00bh,0e0h,0a0h,0fch,00ch	; 847c  .P...p......

; ======================================================================
; CODIGO 0x8488..0x8797  (783 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MANO =====
; ----------------------------------------------------------------------
mano:		; Devuelve en B: FF, sin martillos; 0, se acabo el muro; 1, castigado; 88h, pide ron
	ld hl,0e806h		;8488   ; el turno de la cinta
	inc (hl)			;848b   ; el turno de la cinta
	ld a,(hl)			;848c   ; el turno de la cinta
	cp 004h		;848d   ; cada cuatro vueltas, la cinta
	jr nz,sin_cinta		;848f
	ld (hl),000h		;8491   ; el turno de la cinta
	call corre_la_cinta		;8493   ; un punto a la derecha
	ld a,(0e90dh)		;8496   ; cuantas fichas faltan para acabar
	and a			;8499   ; ¿quedan fichas?
	jr nz,turnos		;849a
	ld a,000h		;849c   ; no: ya no salen mas dados
	ld (0e828h),a		;849e   ; cuantos dados que ruedan puede haber
	ld (0e82ah),a		;84a1   ; cuantos dados que botan puede haber
	ld a,(0e829h)		;84a4   ; cuantos hay
	ld c,a			;84a7
	ld a,(0e82bh)		;84a8   ; cuantos hay
	add a,c			;84ab
	jr nz,turnos		;84ac   ; espera a que se vayan los que hay
	ld a,(0e822h)		;84ae   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 00eh		;84b1
	jr nz,turnos		;84b3   ; y a que el jugador este de pie
	ld a,(0e8f0h)		;84b5   ; si se esta ordenando la mano: 22h, no
	cp 022h		;84b8
	jr nz,turnos		;84ba
	ld hl,0a5b7h		;84bc   ; "流局": mano sin ganador
	ld de,0e0e0h		;84bf   ; donde va "流局"
	ld bc,00040h		;84c2
	ldir		;84c5
	call cinta_a_vram		;84c7   ; lleva la cinta a la VRAM
	ld b,008h		;84ca
L_84CC:
	ld hl,0f000h		;84cc
	call espera		;84cf   ; espera HL vueltas
	djnz L_84CC		;84d2   ; ocho pausas, con el letrero puesto
	ld b,000h		;84d4
	ret			;84d6
sin_cinta:
	ld hl,00200h		;84d7   ; sin cinta que mover, una pausa igual de larga
	call espera		;84da   ; espera HL vueltas
turnos:		; Cada cosa se mueve cada tantas vueltas
	ld hl,0e808h		;84dd   ; el turno de la ficha que cae
	inc (hl)			;84e0   ; el turno de la ficha que cae
	ld a,(hl)			;84e1   ; el turno de la ficha que cae
	cp 001h		;84e2
	jr nz,L_84EB		;84e4
	ld (hl),000h		;84e6   ; el turno de la ficha que cae
	call ficha_que_cae		;84e8   ; la ficha que cae
L_84EB:
	ld hl,0e80ah		;84eb   ; el turno de andar
	inc (hl)			;84ee   ; el turno de andar
	ld a,(hl)			;84ef   ; el turno de andar
	cp 006h		;84f0
	jr nz,L_84FC		;84f2
	ld (hl),000h		;84f4   ; el turno de andar
	call anda		;84f6   ; andar
	call choques		;84f9   ; ¿le da algun dado?
L_84FC:
	ld hl,0e80bh		;84fc   ; el turno del salto
	inc (hl)			;84ff   ; el turno del salto
	ld a,(hl)			;8500   ; el turno del salto
	cp 004h		;8501
	jr nz,L_850D		;8503
	ld (hl),000h		;8505   ; el turno del salto
	call sigue_el_salto		;8507   ; el salto
	call choques		;850a   ; ¿le da algun dado?
L_850D:
	ld hl,0e80ch		;850d   ; el turno de ordenar
	inc (hl)			;8510   ; el turno de ordenar
	ld a,(hl)			;8511   ; el turno de ordenar
	cp 008h		;8512
	jr nz,L_8524		;8514
	ld (hl),000h		;8516   ; el turno de ordenar
	ld a,(0e8f0h)		;8518   ; si se esta ordenando la mano: 22h, no
	cp 022h		;851b
	jr z,L_8524		;851d
	call ordena_la_mano		;851f   ; ordenar la mano
	jr L_852A		;8522
L_8524:
	ld hl,00100h		;8524   ; lo mismo cuando no se ordena
	call espera		;8527   ; espera HL vueltas
L_852A:
	ld hl,0e80dh		;852a   ; el turno de los dados que ruedan
	inc (hl)			;852d   ; el turno de los dados que ruedan
	ld a,(hl)			;852e   ; el turno de los dados que ruedan
	cp 002h		;852f
	jr nz,L_853B		;8531
	ld (hl),000h		;8533   ; el turno de los dados que ruedan
	call los_que_ruedan		;8535   ; los dados que ruedan
	call choques		;8538   ; ¿le da algun dado?
L_853B:
	ld hl,0e80eh		;853b   ; el turno de los dados que botan
	inc (hl)			;853e   ; el turno de los dados que botan
	ld a,(hl)			;853f   ; el turno de los dados que botan
	cp 006h		;8540
	jr nz,L_8549		;8542
	ld (hl),000h		;8544   ; el turno de los dados que botan
	call los_que_botan		;8546   ; los que botan
L_8549:
	ld hl,0e911h		;8549   ; el turno del martillo
	inc (hl)			;854c   ; el turno del martillo
	ld a,(hl)			;854d   ; el turno del martillo
	cp 004h		;854e
	jp nz,mira_el_boton		;8550
	ld (hl),000h		;8553
	call sigue_el_martillo		;8555   ; el martillo que vuela
	ld a,b			;8558
	cp 0ffh		;8559
	jr nz,mira_el_boton		;855b
	ld b,0ffh		;855d   ; no queda ninguno
	ret			;855f
mira_el_boton:		; Solo si no cae otra ficha, no se ordena, no salta, no le han dado y esta justo encima de un hueco
	ld hl,0e806h		;8560   ; el turno de la cinta
	ld a,(hl)			;8563   ; el turno de la cinta
	cp 004h		;8564
	jp c,mano		;8566
	ld a,(0e803h)		;8569   ; la ficha que cae: su linea
	and a			;856c
	jp nz,mano		;856d
	ld a,(0e8f0h)		;8570   ; si se esta ordenando la mano: 22h, no
	cp 022h		;8573
	jp nz,mano		;8575
	ld a,(0e820h)		;8578   ; por donde va el salto, 0 en el suelo
	and a			;857b
	jp nz,mano		;857c
	ld a,(0e822h)		;857f   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 00eh		;8582
	jp nz,mano		;8584
	ld a,(0e821h)		;8587   ; donde esta, de cuarto en cuarto de ficha
	ld b,a			;858a
	and 003h		;858b
	jp nz,mano		;858d
	ld a,(0e822h)		;8590   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 001h		;8593
	add a,b			;8595
	cp 004h		;8596
	jp z,mano		;8598   ; en los topes del mueble no hay nada que golpear
	cp 039h		;859b
	jp z,mano		;859d
	ld a,(0e809h)		;85a0   ; a quien le toca, 1 o 2
	call 000d8h		;85a3   ; BIOS GTTRIG - Returns current trigger status | el joystick del que juega
	and a			;85a6
	jr nz,boton		;85a7
	call 000d8h		;85a9   ; BIOS GTTRIG - Returns current trigger status | o el espacio
boton:
	ld hl,0e80fh		;85ac   ; si el boton estaba ya apretado
	ld b,(hl)			;85af   ; si el boton estaba ya apretado
	ld (hl),a			;85b0   ; si el boton estaba ya apretado
	xor b			;85b1
	and (hl)			;85b2   ; solo vale recien apretado
	jp z,mano		;85b3
	ld a,(0e821h)		;85b6   ; donde esta, de cuarto en cuarto de ficha
	ld b,a			;85b9
	srl b		;85ba   ; posicion entre cuatro
	srl b		;85bc   ; de cuartos a huecos
	dec b			;85be
	ld a,(0e822h)		;85bf   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 001h		;85c2
	sla a		;85c4   ; mira hacia un lado o hacia el otro
	add a,b			;85c6   ; golpea al lado de donde esta
	call golpea		;85c7   ; el martillazo
	ld a,(0e912h)		;85ca   ; si ha pedido ron
	and a			;85cd
	jp z,mano		;85ce
	ld b,088h		;85d1   ; ha pedido ron
	ret			;85d3
espera:
	push af			;85d4
L_85D5:
	dec hl			;85d5
	ld a,l			;85d6   ; hasta que las dos mitades sean cero
	or h			;85d7
	jr nz,L_85D5		;85d8
	pop af			;85da
	ret			;85db
corre_la_cinta:		; Un punto a la derecha, linea a linea
	push bc			;85dc
	push de			;85dd
	push hl			;85de
	ld ix,0e070h		;85df   ; el dibujo de la cinta, por la mitad
	ld de,000f0h		;85e3   ; de un juego de tiras a otro
	ld b,010h		;85e6   ; dieciseis lineas
L_85E8:
	push ix		;85e8
	ld c,002h		;85ea   ; en dos mitades, porque son 32 caracteres de ancho
	ld a,000h		;85ec
L_85EE:
	srl a		;85ee   ; el punto que entra por la izquierda
	rr (ix-070h)		;85f0   ; y pasa de caracter en caracter
	rr (ix-060h)		;85f4   ; el caracter 2 de la tira
	rr (ix-050h)		;85f8   ; el caracter 3 de la tira
	rr (ix-040h)		;85fc   ; el caracter 4 de la tira
	rr (ix-030h)		;8600   ; el caracter 5 de la tira
	rr (ix-020h)		;8604   ; el caracter 6 de la tira
	rr (ix-010h)		;8608   ; el caracter 7 de la tira
	rr (ix+000h)		;860c   ; la mitad de la pantalla
	rr (ix+010h)		;8610   ; el caracter 9 de la tira
	rr (ix+020h)		;8614   ; el caracter 10 de la tira
	rr (ix+030h)		;8618   ; el caracter 11 de la tira
	rr (ix+040h)		;861c   ; el caracter 12 de la tira
	rr (ix+050h)		;8620   ; el caracter 13 de la tira
	rr (ix+060h)		;8624   ; el caracter 14 de la tira
	rr (ix+070h)		;8628   ; el caracter 15 de la tira
	rl a		;862c   ; el que sale, para la otra mitad
	add ix,de		;862e
	dec c			;8630
	jr nz,L_85EE		;8631   ; la otra mitad
	pop ix		;8633
	inc ix		;8635   ; la linea siguiente
	dec b			;8637
	jr nz,L_85E8		;8638
	call cinta_a_vram		;863a   ; lleva la cinta a la VRAM
	ld hl,0e807h		;863d   ; cuantos puntos ha corrido la cinta: a los 14, otra ficha
	inc (hl)			;8640   ; cuantos puntos ha corrido la cinta: a los 14, otra ficha
	ld a,(hl)			;8641   ; cuantos puntos ha corrido la cinta: a los 14, otra ficha
	cp 00eh		;8642   ; catorce: ya cabe otra ficha
	jr c,L_8650		;8644
	ld (hl),000h		;8646   ; cuantos puntos ha corrido la cinta: a los 14, otra ficha
	call entra_una_ficha		;8648
	ld hl,0e806h		;864b   ; el turno de la cinta
	ld (hl),080h		;864e   ; el turno de la cinta
L_8650:
	pop hl			;8650
	pop de			;8651
	pop bc			;8652
	ret			;8653
mano_a_vram:		; En los dos juegos de caracteres
	ld de,001c0h		;8654
	ld hl,0e200h		;8657   ; el dibujo de la mano
	ld bc,001a0h		;865a
	call 0005ch		;865d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,009c0h		;8660
	ld hl,0e200h		;8663   ; el dibujo de la mano
	ld bc,001a0h		;8666
	call 0005ch		;8669   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;866c
mano_de_antes_a_vram:
	ld de,00360h		;866d
	ld hl,0e400h		;8670   ; el dibujo de la mano de antes
	ld bc,001a0h		;8673
	call 0005ch		;8676   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,00b60h		;8679
	ld hl,0e400h		;867c   ; el dibujo de la mano de antes
	ld bc,001a0h		;867f
	call 0005ch		;8682   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;8685
cinta_a_vram:		; En el juego que no se ve, y luego lo enseña
	ld iy,0e800h		;8686   ; que juego de dibujos se ve, el par o el impar
	ld de,00000h		;868a
	inc (iy+000h)		;868d
	bit 0,(iy+000h)		;8690
	jr z,L_8699		;8694
	ld de,00800h		;8696
L_8699:
	ld hl,0e020h		;8699   ; el dibujo de la cinta, lo que se ve
	ld bc,001c0h		;869c
	call 0005ch		;869f   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,001h		;86a2
	and (iy+000h)		;86a4
	ld b,a			;86a7
	ld c,004h		;86a8   ; que juego se ve
	call 00047h		;86aa   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;86ad
entra_una_ficha:
	push bc			;86ae
	push de			;86af
	push hl			;86b0
	ld ix,0e1feh		;86b1   ; de derecha a izquierda
	ld b,00fh		;86b5   ; corre las quince
L_86B7:
	ld c,(ix+000h)		;86b7
	ld (ix+001h),c		;86ba
	dec ix		;86bd
	dec b			;86bf
	jr nz,L_86B7		;86c0
	ld hl,(0e728h)		;86c2   ; por que ficha del muro va
	ld a,(hl)			;86c5
	ld (0e1f0h),a		;86c6   ; y la nueva, a la izquierda
	cp 0ffh		;86c9
	jr z,no_quedan		;86cb   ; ya no quedan
	inc hl			;86cd
	ld (0e728h),hl		;86ce   ; por que ficha del muro va
	ld hl,096b8h		;86d1   ; su dibujo
	ld c,a			;86d4
	ld b,000h		;86d5
	ld a,005h		;86d7
L_86D9:
	sla c		;86d9   ; por 32
	rl b		;86db
	dec a			;86dd
	jr nz,L_86D9		;86de
	add hl,bc			;86e0
	ld de,0e000h		;86e1   ; el dibujo de la cinta
	ld bc,00020h		;86e4   ; 32 bytes
	ldir		;86e7   ; entra por la izquierda, antes de lo que se ve
	ld hl,(0e728h)		;86e9   ; por que ficha del muro va
	ld de,0e740h		;86ec   ; el muro: 56 fichas y un FF
	and a			;86ef
	sbc hl,de		;86f0   ; cuantas van
	ld a,038h		;86f2   ; 56 menos las que han salido
	sub l			;86f4
	ld c,a			;86f5
	srl c		;86f6   ; cada caracter de la barra son dos fichas
	ld b,000h		;86f8
	ld hl,01042h		;86fa   ; quita un cuadrito de la barra de arriba
	add hl,bc			;86fd
	and 001h		;86fe   ; par o impar
	add a,0cah		;8700   ; medio o vacio
	push af			;8702
	push bc			;8703
	call 0004dh		;8704   ; BIOS WRTVRM - Writes data in VRAM
	pop bc			;8707
	pop af			;8708
	ld hl,01442h		;8709   ; en las dos pantallas
	add hl,bc			;870c
	call 0004dh		;870d   ; BIOS WRTVRM - Writes data in VRAM
	jr cuenta_la_ficha		;8710
no_quedan:
	ld hl,0e000h		;8712   ; el dibujo de la cinta
	ld de,0e001h		;8715   ; el dibujo de la cinta
	ld bc,0001fh		;8718
	ld (hl),000h		;871b   ; el dibujo de la cinta
	ldir		;871d
	ld de,000d1h		;871f   ; quita la ficha del final de la barra
	ld bc,001f4h		;8722
	ld a,014h		;8725
	call sprite		;8727   ; un sprite, con sus cuatro bytes
cuenta_la_ficha:
	ld a,(0e90dh)		;872a   ; cuantas fichas faltan para acabar
	sub 001h		;872d
	jr nc,L_8732		;872f
	inc a			;8731
L_8732:
	ld (0e90dh),a		;8732   ; cuantas fichas faltan para acabar
	ld a,000h		;8735   ; con ficha nueva, el boton vuelve a valer
	ld (0e80fh),a		;8737   ; si el boton estaba ya apretado
	pop hl			;873a
	pop de			;873b
	pop bc			;873c
	ret			;873d
corta_ficha:		; Copia a E600 la ficha A de la cinta con su mascara, y la quita de la cinta
	push bc			;873e
	push de			;873f
	push hl			;8740
	ld d,000h		;8741
	ld b,000h		;8743
	sla a		;8745   ; por 2
	ld c,a			;8747
	sla a		;8748   ; por 16
	sla a		;874a
	sla a		;874c
	sub c			;874e   ; por 14
	ld c,a			;874f
	and 007h		;8750   ; cuantos puntos sobran
	ld e,a			;8752
	srl e		;8753
	add a,e			;8755   ; los puntos que sobran, por 3: tres mascaras cada uno
	ld e,a			;8756
	ld a,c			;8757
	and 0f8h		;8758
	ld c,a			;875a
	sla c		;875b   ; ocho puntos, dieciseis bytes
	rl b		;875d
	add ix,bc		;875f
	ld hl,08797h		;8761
	add hl,de			;8764
	ld iy,0e600h		;8765   ; la ficha cortada y su mascara
	ld b,003h		;8769   ; una ficha toca tres caracteres
L_876B:
	ld d,(hl)			;876b   ; la mascara
	ld a,d			;876c
	xor 0ffh		;876d   ; y su contraria
	ld e,a			;876f
	ld c,010h		;8770
L_8772:
	ld a,(ix+000h)		;8772   ; una linea de la cinta
	and d			;8775   ; lo que es ficha
	ld (iy+000h),a		;8776   ; la ficha de la cinta
	ld (iy+001h),e		;8779   ; la mascara
	inc iy		;877c   ; dibujo y mascara, por parejas
	inc iy		;877e
	ld a,(ix+000h)		;8780
	and e			;8783   ; la cinta se queda sin ella
	ld (ix+000h),a		;8784
	inc ix		;8787
	dec c			;8789
	jr nz,L_8772		;878a
	inc hl			;878c
	dec b			;878d
	jr nz,L_876B		;878e
	call cinta_a_vram		;8790   ; lleva la cinta a la VRAM
	pop hl			;8793
	pop de			;8794
	pop bc			;8795
	ret			;8796

; ----------------------------------------------------------------------
; DATOS mascaras: Las mascaras para cortar una ficha segun donde caiga
;   0x8797..0x87a3  (12 bytes)
DATA_mascaras:
	defb 0ffh,0fch,000h,03fh,0ffh,000h,00fh,0ffh,0c0h,003h,0ffh,0f0h	; 8797  ...?........

; ======================================================================
; CODIGO 0x87a3..0x8bf8  (1109 bytes)
; ======================================================================


pega_ficha:
	push bc			;87a3
	push de			;87a4
	push hl			;87a5
	ld b,000h		;87a6
	sla a		;87a8   ; por 2
	ld c,a			;87aa
	sla a		;87ab   ; por 16
	sla a		;87ad
	sla a		;87af
	sub c			;87b1   ; por 14
	and 0f8h		;87b2
	sub 008h		;87b4   ; la primera ficha es la 1
	ld c,a			;87b6
	sla c		;87b7
	rl b		;87b9
	add hl,bc			;87bb
	ld ix,0e600h		;87bc   ; la ficha cortada y su mascara
	ld c,030h		;87c0   ; 48 bytes: tres caracteres de dos en alto
L_87C2:
	ld a,(hl)			;87c2
	and (ix+001h)		;87c3   ; el hueco
	or (ix+000h)		;87c6   ; y la ficha
	ld (hl),a			;87c9
	inc ix		;87ca
	inc ix		;87cc   ; la pareja siguiente
	inc hl			;87ce
	dec c			;87cf
	jr nz,L_87C2		;87d0
	call mano_a_vram		;87d2   ; lleva la mano a la VRAM
	pop hl			;87d5
	pop de			;87d6
	pop bc			;87d7
	ret			;87d8
borra_ficha:
	push bc			;87d9
	push de			;87da
	push hl			;87db
	ld b,000h		;87dc
	sla a		;87de   ; por 2
	ld c,a			;87e0
	sla a		;87e1   ; por 16
	sla a		;87e3
	sla a		;87e5
	sub c			;87e7   ; por 14
	and 0f8h		;87e8
	sub 008h		;87ea
	ld c,a			;87ec
	sla c		;87ed
	rl b		;87ef
	add hl,bc			;87f1
	ld ix,0e600h		;87f2   ; la ficha cortada y su mascara
	ld c,030h		;87f6
L_87F8:
	ld a,(hl)			;87f8   ; deja el hueco en blanco
	and (ix+001h)		;87f9   ; la mascara
	ld (hl),a			;87fc
	inc ix		;87fd
	inc ix		;87ff
	inc hl			;8801
	dec c			;8802
	jr nz,L_87F8		;8803
	call mano_a_vram		;8805   ; lleva la mano a la VRAM
	pop hl			;8808
	pop de			;8809
	pop bc			;880a
	ret			;880b
sprite:		; A, cual; D y E, columna y linea; B y C, color y dibujo
	push bc			;880c
	push de			;880d
	push hl			;880e
	ld hl,01700h		;880f   ; la tabla de los sprites
	sla a		;8812   ; por 4: cuatro bytes cada sprite
	sla a		;8814
	add a,l			;8816
	jr nc,L_881A		;8817
	inc h			;8819
L_881A:
	ld l,a			;881a
	ld (0e818h),de		;881b   ; sitio para montar un sprite o un numero
	ld (0e81ah),bc		;881f   ; sitio para montar un sprite o un numero
	ld bc,00004h		;8823
	ld de,0e818h		;8826   ; sitio para montar un sprite o un numero
	ex de,hl			;8829
	call 0005ch		;882a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;882d
	pop de			;882e
	pop bc			;882f
	ret			;8830

; ----------------------------------------------------------------------
; ===== EL MARTILLAZO =====
; ----------------------------------------------------------------------
golpea:		; A, el hueco
	push bc			;8831
	push de			;8832
	push hl			;8833
	push af			;8834
	call donde_esta_el_jugador		;8835   ; donde esta el jugador en la pantalla
	ex de,hl			;8838
	ld a,(0e822h)		;8839   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	ld h,a			;883c
	and 001h		;883d   ; hacia donde mira
	sla a		;883f   ; cada postura son cuatro caracteres
	sla a		;8841
	add a,07ch		;8843   ; el dibujo de golpear
	ld c,a			;8845
	ld b,001h		;8846
	ld a,002h		;8848   ; el jugador, golpeando
	call sprite		;884a   ; un sprite, con sus cuatro bytes
	ld a,e			;884d   ; la linea
	add a,006h		;884e
	ld e,a			;8850
	ld a,d			;8851   ; la columna
	ld c,0cch		;8852   ; el martillo, golpeando a la izquierda
	sub 00ch		;8854
	bit 0,h		;8856
	jr z,L_885E		;8858
	add a,017h		;885a   ; o a la derecha
	ld c,0bch		;885c
L_885E:
	ld d,a			;885e
	ld b,00ch		;885f   ; verde
	ld a,003h		;8861   ; el martillo
	call sprite		;8863   ; un sprite, con sus cuatro bytes
	ld a,(0e822h)		;8866   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 001h		;8869
	ld b,a			;886b
	ld a,(0e821h)		;886c   ; donde esta, de cuarto en cuarto de ficha
	or b			;886f
	and a			;8870
	jr z,pide_ron		;8871   ; todo a la izquierda: ron
	cp 03dh		;8873
	jr z,pide_ordenar		;8875   ; todo a la derecha: ordenar
	dec e			;8877
	dec e			;8878   ; las chispas, un poco mas abajo
	inc d			;8879
	ld a,(0e822h)		;887a   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	bit 0,a		;887d
	jr nz,L_8884		;887f
	dec d			;8881
	dec d			;8882
	dec d			;8883
L_8884:
	ld b,00bh		;8884
	ld c,0ach		;8886   ; las chispas
	ld a,016h		;8888   ; el golpe
	call sprite		;888a   ; un sprite, con sus cuatro bytes
	ld a,e			;888d
	add a,010h		;888e
	ld e,a			;8890
	ld b,00dh		;8891
	ld c,0b0h		;8893
	ld a,017h		;8895
	call sprite		;8897   ; un sprite, con sus cuatro bytes
	push bc			;889a
	ld c,010h		;889b   ; el ruido
	call ruido		;889d   ; un ruido
	pop bc			;88a0
	jr tira_la_ficha		;88a1
pide_ron:
	ld de,0047fh		;88a3
	ld a,018h		;88a6   ; enciende el letrero de ron
	call mueve_sprite		;88a8   ; la columna y la linea de un sprite
	ld a,0ffh		;88ab
	ld (0e912h),a		;88ad   ; si ha pedido ron
	push bc			;88b0
	ld c,000h		;88b1   ; el ruido
	call ruido		;88b3   ; un ruido
	pop bc			;88b6
	jr tira_la_ficha		;88b7
pide_ordenar:
	ld de,0ec7fh		;88b9   ; el letrero de ordenar
	ld a,019h		;88bc   ; enciende el otro letrero
	call mueve_sprite		;88be   ; la columna y la linea de un sprite
	call baraja_el_azar		;88c1   ; y de paso baraja el azar
	ld a,0ffh		;88c4
	ld (0e8f0h),a		;88c6   ; si se esta ordenando la mano: 22h, no
	push bc			;88c9
	ld c,000h		;88ca   ; el ruido
	call ruido		;88cc   ; un ruido
	pop bc			;88cf
tira_la_ficha:
	ld a,0f0h		;88d0   ; mientras golpea, no anda
	ld (0e80ah),a		;88d2   ; el turno de andar
	pop af			;88d5
	and a			;88d6
	jr z,L_8938		;88d7
	cp 00fh		;88d9
	jr nc,L_8938		;88db
	ld d,000h		;88dd
	ld e,a			;88df
	ld (0e805h),a		;88e0   ; a que hueco cae
	ld hl,0e1f0h		;88e3   ; la ficha que hay encima
	add hl,de			;88e6
	inc hl			;88e7
	ld c,(hl)			;88e8
	inc c			;88e9
	jr z,L_8938		;88ea   ; ahi no hay ninguna
	dec c			;88ec
	ld (hl),0ffh		;88ed   ; se va de la cinta
	ld hl,0e3f0h		;88ef   ; las catorce fichas de la mano
	add hl,de			;88f2
	push af			;88f3
	ld a,(hl)			;88f4   ; las catorce fichas de la mano
	ld (0e3ffh),a		;88f5   ; la ficha que se tira
	pop af			;88f8
	ld (hl),c			;88f9   ; y pasa a la mano, en el sitio de la que habia
	sla c		;88fa   ; cuatro caracteres por ficha
	sla c		;88fc
	push af			;88fe
	push bc			;88ff
	ld h,a			;8900
	ld a,c			;8901
	ld b,003h		;8902   ; de la 17 en adelante, los dibujos estan en la otra tabla
	ld c,006h		;8904   ; el registro 6, donde estan los dibujos de los sprites
	cp 044h		;8906
	jr c,ficha_empieza_a_caer		;8908
	ld b,004h		;890a
	sub 044h		;890c
ficha_empieza_a_caer:
	ld l,a			;890e
	call 00047h		;890f   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;8912
	ld a,h			;8913
	ld c,l			;8914
	ld b,00fh		;8915
	dec a			;8917   ; hueco por 14
	sla a		;8918
	ld d,a			;891a
	sla a		;891b
	sla a		;891d
	sla a		;891f   ; por ocho, menos una, por dos: por catorce
	sub d			;8921
	add a,01ch		;8922   ; el primero, en la columna 28
	ld d,a			;8924
	ld e,08fh		;8925   ; desde la cinta
	ld (0e803h),de		;8927   ; la ficha que cae: su linea
	ld a,000h		;892b
	call sprite		;892d   ; un sprite, con sus cuatro bytes
	pop af			;8930
	ld ix,0e020h		;8931   ; de la cinta que se ve
	call corta_ficha		;8935   ; corta una ficha de un dibujo
L_8938:
	pop hl			;8938
	pop de			;8939
	pop bc			;893a
	ret			;893b
ficha_que_cae:
	ld a,(0e803h)		;893c   ; la ficha que cae: su linea
	cp 000h		;893f
	ret z			;8941   ; no hay ninguna
	inc a			;8942
	cp 0afh		;8943
	jr z,ficha_en_su_sitio		;8945   ; ya esta en su sitio
	ld (0e803h),a		;8947   ; la ficha que cae: su linea
	ld e,a			;894a
	ld a,(0e804h)		;894b   ; la ficha que cae: su columna
	ld d,a			;894e
	ld a,000h		;894f   ; el sprite de la ficha
	call mueve_sprite		;8951   ; la columna y la linea de un sprite
	ld a,(0e3ffh)		;8954   ; la ficha que se tira
	cp 0ffh		;8957
	ret z			;8959   ; el hueco estaba vacio
	ld a,e			;895a
	sub 09fh		;895b
	ret c			;895d
	jr nz,se_rompe_la_de_antes		;895e
	push af			;8960
	push de			;8961
	ld a,(0e805h)		;8962   ; a que hueco cae
	ld hl,0e200h		;8965   ; el dibujo de la mano
	call borra_ficha		;8968   ; la de antes, fuera
	ld a,0f4h		;896b   ; doce turnos de pedazos
	ld (0e808h),a		;896d   ; el turno de la ficha que cae
	ld a,(0e809h)		;8970   ; a quien le toca, 1 o 2
	cp 001h		;8973
	jr nz,punto_para_el_2		;8975
	ld hl,(0e902h)		;8977   ; los puntos del jugador 1, sin el cero final
	inc hl			;897a   ; un punto, diez en la pantalla
	ld (0e902h),hl		;897b   ; los puntos del jugador 1, sin el cero final
	jr L_8987		;897e
punto_para_el_2:
	ld hl,(0e904h)		;8980   ; los del jugador 2
	inc hl			;8983
	ld (0e904h),hl		;8984   ; los del jugador 2
L_8987:
	pop de			;8987
	pop af			;8988
se_rompe_la_de_antes:
	cp 008h		;8989
	jr c,pedazos		;898b
	ld a,e			;898d
	add a,010h		;898e
	ld e,a			;8990
	ld a,001h		;8991
	call mueve_sprite		;8993   ; la columna y la linea de un sprite
	ret			;8996
pedazos:
	srl a		;8997   ; un dibujo cada dos pasos
	add a,027h		;8999
	sla a		;899b
	sla a		;899d
	ld c,a			;899f
	ld a,e			;89a0
	add a,010h		;89a1
	ld e,a			;89a3
	ld b,00fh		;89a4
	ld a,001h		;89a6   ; el sprite de los pedazos
	call sprite		;89a8   ; un sprite, con sus cuatro bytes
	ld a,(0e808h)		;89ab   ; el turno de la ficha que cae
	sub 004h		;89ae
	ld (0e808h),a		;89b0   ; el turno de la ficha que cae
	ret			;89b3
ficha_en_su_sitio:
	ld a,(0e805h)		;89b4   ; a que hueco cae
	ld hl,0e200h		;89b7   ; el dibujo de la mano
	call pega_ficha		;89ba   ; pone la ficha en la mano
	ld a,000h		;89bd   ; quita los dos sprites
	ld de,000d1h		;89bf   ; linea D1h: fuera de la pantalla
	call mueve_sprite		;89c2   ; la columna y la linea de un sprite
	ld a,001h		;89c5
	call mueve_sprite		;89c7   ; la columna y la linea de un sprite
	ld a,000h		;89ca
	ld (0e803h),a		;89cc   ; la ficha que cae: su linea
	ld a,(0e809h)		;89cf   ; a quien le toca, 1 o 2
	cp 001h		;89d2
	jr nz,otro_para_el_2		;89d4
	ld hl,(0e902h)		;89d6   ; los puntos del jugador 1, sin el cero final
	inc hl			;89d9   ; otros diez
	ld (0e902h),hl		;89da   ; los puntos del jugador 1, sin el cero final
	jr L_89E6		;89dd
otro_para_el_2:
	ld hl,(0e904h)		;89df   ; los del jugador 2
	inc hl			;89e2
	ld (0e904h),hl		;89e3   ; los del jugador 2
L_89E6:
	call puntos		;89e6   ; los puntos de un jugador
	ret			;89e9
baraja_el_azar:
	push af			;89ea
	ld a,r		;89eb
	ld (0e810h),a		;89ed   ; el numero al azar
	pop af			;89f0
	ret			;89f1
azar:
	push bc			;89f2
	push hl			;89f3
	call siguiente_azar		;89f4
	ld l,a			;89f7
	ld a,000h		;89f8
	ld b,008h		;89fa   ; una division a mano
L_89FC:
	sla l		;89fc   ; bit a bit
	rl a		;89fe
	cp c			;8a00
	jr c,L_8A04		;8a01
	sub c			;8a03
L_8A04:
	dec b			;8a04
	jr nz,L_89FC		;8a05
	pop hl			;8a07
	pop bc			;8a08
	ret			;8a09
siguiente_azar:		; El de antes por tres, mas 81h y algo mas
	ld hl,(0e810h)		;8a0a   ; el numero al azar
	ld d,h			;8a0d
	ld e,l			;8a0e
	add hl,de			;8a0f
	add hl,de			;8a10   ; por tres
	ld a,l			;8a11
	add a,h			;8a12   ; mezcla las dos mitades
	ld h,a			;8a13
	ld de,00081h		;8a14
	add hl,de			;8a17
	ld (0e810h),hl		;8a18   ; el numero al azar
	ld a,h			;8a1b
	ret			;8a1c
donde_esta_el_jugador:
	ld a,(0e821h)		;8a1d   ; donde esta, de cuarto en cuarto de ficha
	ld b,a			;8a20
	srl a		;8a21   ; medias fichas
	ld c,a			;8a23
	sla a		;8a24   ; por ocho
	sla a		;8a26
	sla a		;8a28
	sub c			;8a2a   ; menos una: por siete
	bit 0,b		;8a2b
	jr z,L_8A31		;8a2d
	add a,003h		;8a2f   ; dos cuartos son siete puntos
L_8A31:
	add a,00eh		;8a31
	ld b,a			;8a33
	ld a,(0e822h)		;8a34   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 001h		;8a37   ; un punto mas si mira a la derecha
	add a,b			;8a39
	ld h,a			;8a3a
	push hl			;8a3b
	ld d,a			;8a3c
	srl d		;8a3d   ; entre ocho, la columna
	srl d		;8a3f
	srl d		;8a41
	and 007h		;8a43   ; y lo que sobra
	ld b,a			;8a45
	ld a,(0e820h)		;8a46   ; por donde va el salto, 0 en el suelo
	ld hl,08bf8h		;8a49   ; lo que sube el salto
	add a,l			;8a4c
	jr nc,L_8A50		;8a4d
	inc h			;8a4f
L_8A50:
	ld l,a			;8a50
	ld a,(hl)			;8a51   ; lo que sube, en puntos
	ld e,a			;8a52
	and 007h		;8a53
	ld c,a			;8a55
	srl e		;8a56   ; filas
	srl e		;8a58
	srl e		;8a5a
	ld a,00eh		;8a5c   ; la fila 14, menos lo que sube
	sub e			;8a5e
	ld e,a			;8a5f
	ld a,077h		;8a60   ; y la linea exacta
	sub (hl)			;8a62
	pop hl			;8a63
	ld l,a			;8a64
	ret			;8a65
pinta_jugador:		; Con nueve caracteres, para no gastar sprites
	ld hl,0e670h		;8a66   ; sitio para montar al jugador
	ld de,0e671h		;8a69   ; sitio para montar al jugador
	ld bc,00049h		;8a6c   ; borra el sitio
	ld (hl),000h		;8a6f   ; sitio para montar al jugador
	ldir		;8a71
	call donde_esta_el_jugador		;8a73   ; donde esta el jugador en la pantalla
	push hl			;8a76
	push de			;8a77
	push bc			;8a78
	ld hl,0e678h		;8a79   ; la mitad derecha del jugador
	ld b,000h		;8a7c
	and a			;8a7e
	sbc hl,bc		;8a7f   ; sube los puntos que sobran
	ex de,hl			;8a81
	ld hl,0a38fh		;8a82   ; las seis posturas
	ld a,(0e822h)		;8a85   ; la postura
	and 00fh		;8a88
	ld c,a			;8a8a
	srl c		;8a8b
	jr z,L_8AA0		;8a8d
	and 001h		;8a8f
	or c			;8a91
	ld c,a			;8a92
	sla c		;8a93   ; por 32
	sla c		;8a95
	sla c		;8a97
	sla c		;8a99
	sla c		;8a9b
	ld b,000h		;8a9d
	add hl,bc			;8a9f
L_8AA0:
	push de			;8aa0
	ld bc,00010h		;8aa1   ; la mitad izquierda
	ldir		;8aa4
	ld a,e			;8aa6
	add a,008h		;8aa7   ; la mitad derecha va 24 bytes mas alla
	jr nc,L_8AAC		;8aa9
	inc d			;8aab
L_8AAC:
	ld e,a			;8aac
	ld bc,00010h		;8aad   ; y la derecha
	ldir		;8ab0
	pop ix		;8ab2
	pop bc			;8ab4
	ld a,b			;8ab5
	cp 000h		;8ab6   ; ¿cae justo en un caracter?
	jr z,jugador_a_vram		;8ab8
	ld d,010h		;8aba
corre_el_dibujo:		; Hacia la derecha, los puntos que toque
	ld a,b			;8abc
L_8ABD:
	srl (ix+000h)		;8abd   ; de un caracter al siguiente
	rr (ix+018h)		;8ac1   ; la del medio
	rr (ix+030h)		;8ac5   ; la de la derecha
	dec a			;8ac9
	jr nz,L_8ABD		;8aca
	inc ix		;8acc
	dec d			;8ace
	jr nz,corre_el_dibujo		;8acf
jugador_a_vram:
	ld de,00740h		;8ad1
	ld a,(0e801h)		;8ad4   ; lo mismo, para el jugador
	bit 0,a		;8ad7
	jr nz,L_8ADE		;8ad9
	ld de,00788h		;8adb
L_8ADE:
	ld hl,00000h		;8ade
	add hl,de			;8ae1
	push de			;8ae2
	ld de,0e670h		;8ae3   ; sitio para montar al jugador
	ex de,hl			;8ae6
	ld bc,00048h		;8ae7   ; nueve caracteres
	call 0005ch		;8aea   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;8aed
	ld hl,00800h		;8aee   ; y en el segundo juego
	add hl,de			;8af1
	ld de,0e670h		;8af2   ; sitio para montar al jugador
	ex de,hl			;8af5
	ld bc,00048h		;8af6
	call 0005ch		;8af9   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;8afc
	ld iy,0e801h		;8afd   ; lo mismo, para el jugador
	ld hl,01000h		;8b01
	ld ix,08c08h		;8b04
	inc (iy+000h)		;8b08
	bit 0,(iy+000h)		;8b0b
	jr z,L_8B18		;8b0f
	ld hl,01400h		;8b11
	ld ix,08c11h		;8b14
L_8B18:
	push ix		;8b18
	call casilla		;8b1a   ; la casilla donde esta
	pop de			;8b1d
	push hl			;8b1e
	push de			;8b1f
	push hl			;8b20
	ld bc,00003h		;8b21   ; tres filas de tres
	ex de,hl			;8b24
	call 0005ch		;8b25   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8b28
	ld bc,00020h		;8b29   ; un renglon de la pantalla
	add hl,bc			;8b2c
	pop de			;8b2d
	inc de			;8b2e
	inc de			;8b2f
	inc de			;8b30
	push de			;8b31
	push hl			;8b32
	ld bc,00003h		;8b33
	ex de,hl			;8b36
	call 0005ch		;8b37   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8b3a
	ld bc,00020h		;8b3b   ; un renglon de la pantalla
	add hl,bc			;8b3e
	pop de			;8b3f
	inc de			;8b40
	inc de			;8b41
	inc de			;8b42
	ld bc,00003h		;8b43
	ex de,hl			;8b46
	call 0005ch		;8b47   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld iy,0e801h		;8b4a   ; lo mismo, para el jugador
	ld a,001h		;8b4e
	and (iy+000h)		;8b50
	or 004h		;8b53   ; 1000h o 1400h
	ld b,a			;8b55
	ld c,002h		;8b56   ; enseña la pantalla recien pintada
	call 00047h		;8b58   ; BIOS WRTVDP - Writes data in the VDP-register
	call borra_jugador		;8b5b   ; y lo borra de la otra
	pop hl			;8b5e
	ld (0e823h),hl		;8b5f   ; donde estaba pintado
	ld a,(0e822h)		;8b62   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 00eh		;8b65
	jr z,jugador_de_pie		;8b67
	ld a,(0e822h)		;8b69   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 007h		;8b6c
	sla a		;8b6e
	sla a		;8b70
	add a,084h		;8b72   ; tumbado
	jr sprites_del_jugador		;8b74
jugador_de_pie:
	ld a,(0e821h)		;8b76   ; donde esta, de cuarto en cuarto de ficha
	ld b,a			;8b79
	ld a,(0e820h)		;8b7a   ; por donde va el salto, 0 en el suelo
	srl a		;8b7d   ; al saltar tambien mueve los pies
	add a,b			;8b7f
	and 003h		;8b80
	ld b,a			;8b82
	ld a,(0e822h)		;8b83   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 001h		;8b86
	sla a		;8b88
	sla a		;8b8a
	or b			;8b8c
	sla a		;8b8d
	sla a		;8b8f
	add a,05ch		;8b91   ; uno de los cuatro pasos
sprites_del_jugador:
	ld c,a			;8b93
	ld b,001h		;8b94   ; negro: lo oscuro del jugador
	pop de			;8b96
	ld a,002h		;8b97   ; el sprite del jugador
	push de			;8b99
	call sprite		;8b9a   ; un sprite, con sus cuatro bytes
	pop de			;8b9d
	ld a,(0e822h)		;8b9e   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 00eh		;8ba1
	jr nz,quita_el_golpe		;8ba3
	ld a,e			;8ba5
	sub 00ah		;8ba6   ; el martillo, diez lineas por encima
	ld e,a			;8ba8
	ld a,(0e822h)		;8ba9   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	ld b,a			;8bac
	ld a,d			;8bad
	sub 007h		;8bae   ; y a un lado
	bit 0,b		;8bb0
	jr z,L_8BB6		;8bb2
	add a,00eh		;8bb4   ; o al otro
L_8BB6:
	ld d,a			;8bb6
	ld a,003h		;8bb7   ; y el del martillo
	ld b,00ch		;8bb9   ; verde
	ld c,0b4h		;8bbb   ; el martillo
	call sprite		;8bbd   ; un sprite, con sus cuatro bytes
quita_el_golpe:
	ld de,000d1h		;8bc0
	ld a,016h		;8bc3
	call mueve_sprite		;8bc5   ; la columna y la linea de un sprite
	ld a,017h		;8bc8
	call mueve_sprite		;8bca   ; la columna y la linea de un sprite
	ret			;8bcd
borra_jugador:		; Tres filas de tres
	ld hl,(0e823h)		;8bce   ; donde estaba pintado
	ld bc,00003h		;8bd1
	ld a,0c8h		;8bd4   ; el caracter en blanco
	call 00056h		;8bd6   ; BIOS FILVRM - Fills VRAM with value
	ld hl,(0e823h)		;8bd9   ; donde estaba pintado
	ld bc,00020h		;8bdc   ; un renglon de la pantalla
	add hl,bc			;8bdf
	ld bc,00003h		;8be0
	ld a,0c8h		;8be3
	call 00056h		;8be5   ; BIOS FILVRM - Fills VRAM with value
	ld hl,(0e823h)		;8be8   ; donde estaba pintado
	ld bc,00040h		;8beb
	add hl,bc			;8bee
	ld bc,00003h		;8bef
	ld a,0c8h		;8bf2
	call 00056h		;8bf4   ; BIOS FILVRM - Fills VRAM with value
	ret			;8bf7

; ----------------------------------------------------------------------
; DATOS alturas_del_salto: Lo que sube en cada uno de los dieciseis pasos del
;   salto
;   0x8bf8..0x8c08  (16 bytes)
DATA_alturas_del_salto:
	defb 000h,008h,010h,016h,01ch,020h,024h,026h,028h,026h,024h,020h,01ch,016h,010h,008h	; 8bf8  ..... $&(&$ ....

; ----------------------------------------------------------------------
; DATOS caracteres_del_jugador: Los nueve caracteres de cada juego de dibujos
;   0x8c08..0x8c1a  (18 bytes)
DATA_caracteres_del_jugador:
	defb 0e8h,0ebh,0eeh,0e9h,0ech,0efh,0eah,0edh,0f0h,0f1h,0f4h,0f7h,0f2h,0f5h,0f8h,0f3h	; 8c08  ................
	defb 0f6h,0f9h	; 8c18

; ======================================================================
; CODIGO 0x8c1a..0x916e  (1364 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL JUGADOR =====
; ----------------------------------------------------------------------
anda:
	ld a,(0e822h)		;8c1a   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 00eh		;8c1d
	jp nz,quieto		;8c1f   ; tumbado, no
	ld a,(0e820h)		;8c22   ; por donde va el salto, 0 en el suelo
	and a			;8c25
	ret nz			;8c26   ; ni saltando
	ld a,(0e809h)		;8c27   ; a quien le toca, 1 o 2
	call 000d5h		;8c2a   ; BIOS GTSTCK - Returns the joystick status | el joystick
	and a			;8c2d
	jr nz,mira_la_palanca		;8c2e
	call 000d5h		;8c30   ; BIOS GTSTCK - Returns the joystick status | o los cursores
	and a			;8c33
	jr nz,mira_la_palanca		;8c34
	ld a,(0e821h)		;8c36   ; donde esta, de cuarto en cuarto de ficha
	and 003h		;8c39
	jp z,quieto		;8c3b   ; sin palanca, sigue hasta estar justo encima de un hueco
	ld a,(0e822h)		;8c3e   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	bit 0,a		;8c41
	jr nz,a_la_derecha		;8c43
	jr a_la_izquierda		;8c45
mira_la_palanca:
	cp 003h		;8c47
	jr nz,a_la_izquierda_o_salto		;8c49
a_la_derecha:
	ld a,(0e822h)		;8c4b   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	ld b,a			;8c4e
	set 0,a		;8c4f
	ld (0e822h),a		;8c51   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	bit 0,b		;8c54   ; si miraba al otro lado, solo se vuelve
	jr z,se_da_la_vuelta		;8c56
	ld a,(0e821h)		;8c58   ; donde esta, de cuarto en cuarto de ficha
	inc a			;8c5b   ; un cuarto de ficha
	cp 03dh		;8c5c   ; el tope
	jr z,quieto		;8c5e
	ld d,a			;8c60
	push bc			;8c61
	ld c,000h		;8c62   ; el ruido de andar
	call ruido		;8c64   ; un ruido
	pop bc			;8c67
	jr deja_al_jugador		;8c68
a_la_izquierda_o_salto:
	jr c,salta		;8c6a
	cp 007h		;8c6c
	jr nz,L_8C8F		;8c6e
a_la_izquierda:
	ld a,(0e822h)		;8c70   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	ld b,a			;8c73
	res 0,a		;8c74
	ld (0e822h),a		;8c76   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	bit 0,b		;8c79   ; si miraba al otro lado, solo se vuelve
	jr nz,se_da_la_vuelta		;8c7b
	ld a,(0e821h)		;8c7d   ; donde esta, de cuarto en cuarto de ficha
	dec a			;8c80
	cp 0ffh		;8c81
	jr z,quieto		;8c83
	ld d,a			;8c85
	push bc			;8c86
	ld c,000h		;8c87   ; el ruido de andar
	call ruido		;8c89   ; un ruido
	pop bc			;8c8c
	jr deja_al_jugador		;8c8d
L_8C8F:
	jr c,quieto		;8c8f
salta:		; Con la palanca hacia arriba
	ld a,001h		;8c91
	ld (0e820h),a		;8c93   ; por donde va el salto, 0 en el suelo
	ld a,(0e821h)		;8c96   ; donde esta, de cuarto en cuarto de ficha
	ld d,a			;8c99
	push bc			;8c9a
	ld c,008h		;8c9b   ; el ruido
	call ruido		;8c9d   ; un ruido
	pop bc			;8ca0
deja_al_jugador:
	ld a,(0e820h)		;8ca1   ; por donde va el salto, 0 en el suelo
	ld e,a			;8ca4
	ld a,d			;8ca5
	ld (0e821h),a		;8ca6   ; donde esta, de cuarto en cuarto de ficha
	ld a,e			;8ca9
	ld (0e820h),a		;8caa   ; por donde va el salto, 0 en el suelo
	ld a,000h		;8cad
	ld (0e80fh),a		;8caf   ; si el boton estaba ya apretado
	call pinta_jugador		;8cb2   ; pinta al jugador
	ret			;8cb5
se_da_la_vuelta:
	ld a,0f8h		;8cb6
	ld (0e80ah),a		;8cb8   ; el turno de andar
	ld a,000h		;8cbb
	ld (0e80fh),a		;8cbd   ; si el boton estaba ya apretado
quieto:
	call pinta_jugador		;8cc0   ; pinta al jugador
	ret			;8cc3
sigue_el_salto:
	ld a,(0e820h)		;8cc4   ; por donde va el salto, 0 en el suelo
	and a			;8cc7
	ret z			;8cc8
	inc a			;8cc9
	cp 010h		;8cca   ; dieciseis pasos
	jr nz,L_8CD0		;8ccc
	ld a,000h		;8cce
L_8CD0:
	ld e,a			;8cd0
	ld a,(0e821h)		;8cd1   ; donde esta, de cuarto en cuarto de ficha
	ld d,a			;8cd4
	ld a,e			;8cd5
	ld (0e820h),a		;8cd6   ; por donde va el salto, 0 en el suelo
	call pinta_jugador		;8cd9   ; pinta al jugador
	ret			;8cdc
ordena_la_mano:
	ld a,(0e8f0h)		;8cdd   ; si se esta ordenando la mano: 22h, no
	cp 0ffh		;8ce0
	jr nz,busca_la_siguiente		;8ce2   ; ya habia empezado
	ld hl,0e200h		;8ce4   ; guarda la mano
	ld de,0e400h		;8ce7   ; el dibujo de la mano de antes
	ld bc,00200h		;8cea
	ldir		;8ced
	ld hl,0e200h		;8cef   ; el dibujo de la mano
	ld de,0e201h		;8cf2   ; el dibujo de la mano
	ld bc,0019fh		;8cf5
	ld (hl),000h		;8cf8   ; el dibujo de la mano
	ldir		;8cfa
	ld hl,0e3f0h		;8cfc   ; las catorce fichas de la mano
	ld de,0e3f1h		;8cff   ; las catorce fichas de la mano
	ld bc,0000fh		;8d02
	ld (hl),0ffh		;8d05   ; y la vacia
	ldir		;8d07
	ld a,000h		;8d09
	ld (0e8f0h),a		;8d0b   ; si se esta ordenando la mano: 22h, no
	ld a,001h		;8d0e   ; el primer hueco
	ld (0e8f1h),a		;8d10   ; que ficha se esta ordenando
	call mano_a_vram		;8d13   ; lleva la mano a la VRAM
	call mano_de_antes_a_vram		;8d16   ; lleva la mano de antes a la VRAM
	ret			;8d19
busca_la_siguiente:		; La mas baja de las que quedan
	ld a,(0e8f0h)		;8d1a   ; si se esta ordenando la mano: 22h, no
	ld c,a			;8d1d
L_8D1E:
	ld b,001h		;8d1e
	ld hl,0e5f1h		;8d20   ; la mano de antes de ordenarla
L_8D23:
	ld a,(hl)			;8d23   ; la mano de antes de ordenarla
	inc hl			;8d24
	inc b			;8d25
	cp c			;8d26
	jr z,cambia_de_sitio		;8d27
	ld a,b			;8d29
	cp 00fh		;8d2a   ; las catorce
	jr nz,L_8D23		;8d2c
	inc c			;8d2e   ; de esa no hay mas
	ld a,c			;8d2f
	ld (0e8f0h),a		;8d30   ; si se esta ordenando la mano: 22h, no
	cp 022h		;8d33
	jr nz,L_8D1E		;8d35
	ld de,0ec7bh		;8d37   ; el letrero de ordenar, apagado
	ld a,019h		;8d3a   ; se acabo: apaga el letrero
	call mueve_sprite		;8d3c   ; la columna y la linea de un sprite
	ret			;8d3f
cambia_de_sitio:
	dec hl			;8d40
	ld (hl),0ffh		;8d41
	ld hl,0e3f0h		;8d43   ; las catorce fichas de la mano
	ld a,(0e8f1h)		;8d46   ; que ficha se esta ordenando
	add a,l			;8d49
	ld l,a			;8d4a
	ld (hl),c			;8d4b   ; las catorce fichas de la mano
	ld a,b			;8d4c
	dec a			;8d4d   ; de que hueco sale
	ld ix,0e3f0h		;8d4e   ; E3F0 mas 16 es E400: su dibujo
	push af			;8d52
	call corta_ficha		;8d53   ; la corta de la mano de antes
	call mano_de_antes_a_vram		;8d56   ; lleva la mano de antes a la VRAM
	pop af			;8d59
	ld b,a			;8d5a
	sla a		;8d5b
	sla a		;8d5d
	sla a		;8d5f   ; por siete, igual que antes
	sub b			;8d61   ; por siete
	and 003h		;8d62   ; cuanto sobra del caracter, de dos en dos puntos
	ld b,a			;8d64
	ld a,(0e8f1h)		;8d65   ; que ficha se esta ordenando
	ld c,a			;8d68
	sla a		;8d69
	sla a		;8d6b
	sla a		;8d6d
	sub c			;8d6f
	and 003h		;8d70
	ld c,a			;8d72
	ld iy,0e600h		;8d73   ; la ficha cortada y su mascara
	cp b			;8d77
	jr z,y_la_pone		;8d78   ; caen igual: no hay que moverla
	jr c,L_8DA8		;8d7a
	ld a,c			;8d7c
	sub b			;8d7d
	sla a		;8d7e   ; dos puntos por cada paso
	ld b,010h		;8d80
L_8D82:
	ld c,a			;8d82   ; en cada una de las dieciseis lineas
L_8D83:
	srl (iy+000h)		;8d83   ; hacia la derecha
	rr (iy+020h)		;8d87
	rr (iy+040h)		;8d8b
	scf			;8d8f   ; la mascara se rellena con unos
	rr (iy+001h)		;8d90
	rr (iy+021h)		;8d94
	rr (iy+041h)		;8d98
	dec c			;8d9c
	jr nz,L_8D83		;8d9d
	inc iy		;8d9f
	inc iy		;8da1
	dec b			;8da3
	jr nz,L_8D82		;8da4
	jr y_la_pone		;8da6
L_8DA8:
	ld a,b			;8da8
	sub c			;8da9
	sla a		;8daa
	ld b,010h		;8dac
L_8DAE:
	ld c,a			;8dae   ; en cada una de las dieciseis lineas
L_8DAF:
	sla (iy+040h)		;8daf   ; hacia la izquierda
	rl (iy+020h)		;8db3
	rl (iy+000h)		;8db7
	scf			;8dbb
	rl (iy+041h)		;8dbc
	rl (iy+021h)		;8dc0
	rl (iy+001h)		;8dc4
	dec c			;8dc8
	jr nz,L_8DAF		;8dc9
	inc iy		;8dcb
	inc iy		;8dcd   ; la linea siguiente
	dec b			;8dcf
	jr nz,L_8DAE		;8dd0
y_la_pone:
	ld a,(0e8f1h)		;8dd2   ; que ficha se esta ordenando
	inc a			;8dd5
	ld (0e8f1h),a		;8dd6   ; que ficha se esta ordenando
	dec a			;8dd9
	ld hl,0e200h		;8dda   ; el dibujo de la mano
	call pega_ficha		;8ddd   ; pone la ficha en la mano
	ret			;8de0

; ----------------------------------------------------------------------
; ===== LOS DADOS =====
; ----------------------------------------------------------------------
mueve_los_que_ruedan:
	ld ix,0e830h		;8de1   ; los dados que ruedan
	ld b,002h		;8de5
L_8DE7:
	ld a,(ix+002h)		;8de7   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	ld de,000d1h		;8dea
	bit 7,a		;8ded
	jr z,sprite_del_dado		;8def   ; no hay
	bit 6,a		;8df1
	jr nz,parado		;8df3   ; parado en el suelo
	and 007h		;8df5
	ld c,a			;8df7
	and 003h		;8df8
	cp 002h		;8dfa
	jr z,de_lado		;8dfc
	inc (ix+001h)		;8dfe   ; baja
	inc (ix+001h)		;8e01   ; el dado: linea, o paso del bote
	ld a,c			;8e04
	and 006h		;8e05
	jp po,de_lado		;8e07   ; segun los dos bits, sube o baja
	dec (ix+001h)		;8e0a   ; o sube, si ha rebotado en el jugador
	dec (ix+001h)		;8e0d   ; el dado: linea, o paso del bote
	dec (ix+001h)		;8e10   ; el dado: linea, o paso del bote
	dec (ix+001h)		;8e13   ; el dado: linea, o paso del bote
de_lado:
	ld a,c			;8e16
	and 003h		;8e17
	jr z,pinta_el_dado		;8e19
	ld a,c			;8e1b
	inc (ix+000h)		;8e1c   ; el dado: columna
	inc (ix+000h)		;8e1f   ; el dado: columna
	bit 2,c		;8e22
	jr z,pinta_el_dado		;8e24
	dec (ix+000h)		;8e26   ; el dado: columna
	dec (ix+000h)		;8e29   ; el dado: columna
	dec (ix+000h)		;8e2c   ; el dado: columna
	dec (ix+000h)		;8e2f   ; el dado: columna
	jr pinta_el_dado		;8e32
parado:		; Un rato, y sale hacia uno de los lados
	dec (ix+002h)		;8e34   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	bit 6,(ix+002h)		;8e37   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jr nz,pinta_el_dado		;8e3b
	ld (ix+002h),086h		;8e3d   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	ld c,010h		;8e41
	call azar		;8e43   ; un numero al azar, de 0 a C-1
	bit 0,a		;8e46
	jr z,pinta_el_dado		;8e48
	ld (ix+002h),082h		;8e4a   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
pinta_el_dado:
	call dibuja_dado		;8e4e   ; dibuja un dado
	ld d,(ix+000h)		;8e51   ; el dado: columna
	ld e,(ix+001h)		;8e54   ; el dado: linea, o paso del bote
sprite_del_dado:
	push bc			;8e57
	ld a,(ix+002h)		;8e58   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	and 003h		;8e5b   ; cuatro posturas del dado
	sla a		;8e5d
	sla a		;8e5f
	add a,0d4h		;8e61
	ld c,a			;8e63
	ld a,00ah		;8e64   ; los sprites 8 y 9
	sub b			;8e66
	ld b,00fh		;8e67
	call sprite		;8e69   ; un sprite, con sus cuatro bytes
	pop bc			;8e6c
	inc ix		;8e6d
	inc ix		;8e6f
	inc ix		;8e71
	dec b			;8e73
	jp nz,L_8DE7		;8e74
	ret			;8e77
dibuja_dado:		; La parte blanca, con caracteres; los puntos van en un sprite
	push ix		;8e78   ; guarda que dado es
	push bc			;8e7a
	ld hl,0e840h		;8e7b   ; borra el sitio
	ld de,0e841h		;8e7e   ; sitio para montar un dado
	ld bc,0001fh		;8e81
	ld (hl),000h		;8e84   ; sitio para montar un dado
	ldir		;8e86
	ld a,(ix+001h)		;8e88   ; el dado: linea, o paso del bote
	add a,007h		;8e8b
	and 007h		;8e8d   ; en que linea del caracter
	ld d,000h		;8e8f
	ld e,a			;8e91
	ld (0e812h),a		;8e92   ; cuantos puntos baja dentro del caracter
	ld hl,0e840h		;8e95   ; sitio para montar un dado
	add hl,de			;8e98
	push hl			;8e99
	pop iy		;8e9a
	ld de,0916eh		;8e9c
	ex de,hl			;8e9f
	ld bc,00004h		;8ea0
	ldir		;8ea3
	ld a,(ix+000h)		;8ea5   ; el dado: columna
	add a,006h		;8ea8
	and 007h		;8eaa   ; y en que punto
	ld (0e813h),a		;8eac   ; cuantos caracteres ocupa de ancho
	jr z,dado_a_vram		;8eaf
	ld b,004h		;8eb1
L_8EB3:
	ld c,a			;8eb3
L_8EB4:
	srl (iy+000h)		;8eb4   ; lo corre a la derecha
	rr (iy+010h)		;8eb8
	dec c			;8ebc
	jr nz,L_8EB4		;8ebd
	inc iy		;8ebf
	djnz L_8EB3		;8ec1
dado_a_vram:
	ld de,0e840h		;8ec3   ; sitio para montar un dado
	ld hl,006c0h		;8ec6   ; caracteres D8h en adelante: cuatro por dado
	pop bc			;8ec9
	push bc			;8eca
	ld c,b			;8ecb
	ld b,000h		;8ecc
	dec c			;8ece
	sla c		;8ecf   ; por 32
	sla c		;8ed1
	sla c		;8ed3
	sla c		;8ed5
	sla c		;8ed7
	add hl,bc			;8ed9
	push ix		;8eda   ; guarda que dado es
	push hl			;8edc
	ex de,hl			;8edd
	ld bc,00020h		;8ede   ; 32 bytes
	call 0005ch		;8ee1   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;8ee4
	set 3,d		;8ee5   ; en el segundo juego
	ld hl,0e840h		;8ee7   ; sitio para montar un dado
	ld bc,00020h		;8eea   ; 32 bytes
	call 0005ch		;8eed   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop ix		;8ef0   ; el dado
	ld a,(ix+000h)		;8ef2   ; su columna, en caracteres
	add a,006h		;8ef5
	ld d,a			;8ef7
	srl d		;8ef8   ; la columna
	srl d		;8efa
	srl d		;8efc
	ld a,(ix+001h)		;8efe   ; el dado: linea, o paso del bote
	add a,007h		;8f01
	ld e,a			;8f03
	srl e		;8f04   ; y la fila
	srl e		;8f06
	srl e		;8f08
	ld hl,01000h		;8f0a
	call casilla		;8f0d   ; HL + 32 x E + D: la casilla
	pop bc			;8f10
	push bc			;8f11
	ld a,b			;8f12
	dec a			;8f13
	sla a		;8f14
	sla a		;8f16
	add a,0d8h		;8f18
	ld (0e818h),a		;8f1a   ; sitio para montar un sprite o un numero
	inc a			;8f1d   ; el de abajo
	ld (0e81ah),a		;8f1e   ; sitio para montar un sprite o un numero
	inc a			;8f21
	ld (0e819h),a		;8f22   ; sitio para montar un sprite o un numero
	inc a			;8f25
	ld (0e81bh),a		;8f26   ; sitio para montar un sprite o un numero
	ld a,(0e813h)		;8f29   ; cuantos caracteres ocupa de ancho
	cp 005h		;8f2c   ; ¿ocupa un caracter o dos de ancho?
	ld a,002h		;8f2e
	sbc a,000h		;8f30
	ld (0e813h),a		;8f32   ; cuantos caracteres ocupa de ancho
	ld de,0e818h		;8f35   ; sitio para montar un sprite o un numero
	ex de,hl			;8f38
	ld b,000h		;8f39
	ld a,(0e813h)		;8f3b   ; cuantos caracteres ocupa de ancho
	ld c,a			;8f3e
	push de			;8f3f
	call 0005ch		;8f40   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8f43
	ld bc,00020h		;8f44   ; un renglon de la pantalla
	add hl,bc			;8f47
	ld a,(0e812h)		;8f48   ; cuantos puntos baja dentro del caracter
	cp 005h		;8f4b   ; ¿y de alto?
	jr c,segunda_pantalla		;8f4d
	ld de,0e81ah		;8f4f   ; sitio para montar un sprite o un numero
	ex de,hl			;8f52
	ld b,000h		;8f53
	ld a,(0e813h)		;8f55   ; cuantos caracteres ocupa de ancho
	ld c,a			;8f58
	push de			;8f59
	call 0005ch		;8f5a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8f5d
segunda_pantalla:
	ld bc,003e0h		;8f5e   ; la segunda pantalla
	add hl,bc			;8f61
	ld de,0e818h		;8f62   ; sitio para montar un sprite o un numero
	ex de,hl			;8f65
	ld b,000h		;8f66
	ld a,(0e813h)		;8f68   ; cuantos caracteres ocupa de ancho
	ld c,a			;8f6b
	push de			;8f6c
	call 0005ch		;8f6d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8f70
	ld a,(0e812h)		;8f71   ; cuantos puntos baja dentro del caracter
	cp 005h		;8f74
	jr c,L_8F89		;8f76
	ld bc,00020h		;8f78   ; un renglon de la pantalla
	add hl,bc			;8f7b
	ld de,0e81ah		;8f7c   ; sitio para montar un sprite o un numero
	ex de,hl			;8f7f
	ld b,000h		;8f80
	ld a,(0e813h)		;8f82   ; cuantos caracteres ocupa de ancho
	ld c,a			;8f85
	call 0005ch		;8f86   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_8F89:
	pop bc			;8f89
	pop ix		;8f8a   ; el dado
	ret			;8f8c
borra_los_que_ruedan:
	ld b,002h		;8f8d
	ld ix,0e830h		;8f8f   ; los dados que ruedan
L_8F93:
	push bc			;8f93
	bit 7,(ix+002h)		;8f94   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jp z,L_9024		;8f98   ; no hay
	ld a,(ix+000h)		;8f9b   ; el dado: columna
	add a,006h		;8f9e
	ld d,a			;8fa0
	and 007h		;8fa1
	cp 005h		;8fa3   ; uno o dos caracteres
	ld a,002h		;8fa5
	sbc a,000h		;8fa7
	ld (0e813h),a		;8fa9   ; cuantos caracteres ocupa de ancho
	srl d		;8fac
	srl d		;8fae
	srl d		;8fb0
	ld a,(ix+001h)		;8fb2   ; el dado: linea, o paso del bote
	add a,007h		;8fb5
	ld e,a			;8fb7
	and 007h		;8fb8
	ld (0e812h),a		;8fba   ; cuantos puntos baja dentro del caracter
	srl e		;8fbd
	srl e		;8fbf
	srl e		;8fc1
	ld hl,01000h		;8fc3
	call casilla		;8fc6   ; HL + 32 x E + D: la casilla
	ld bc,0c8c8h		;8fc9   ; dos en blanco
	ld (0e818h),bc		;8fcc   ; sitio para montar un sprite o un numero
	ld de,0e818h		;8fd0   ; sitio para montar un sprite o un numero
	ex de,hl			;8fd3
	ld b,000h		;8fd4
	ld a,(0e813h)		;8fd6   ; cuantos caracteres ocupa de ancho
	ld c,a			;8fd9
	push de			;8fda
	call 0005ch		;8fdb   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8fde
	ld bc,00020h		;8fdf   ; la fila de abajo
	add hl,bc			;8fe2
	ld a,(0e812h)		;8fe3   ; cuantos puntos baja dentro del caracter
	cp 005h		;8fe6
	jr c,L_8FF9		;8fe8
	ld de,0e818h		;8fea   ; sitio para montar un sprite o un numero
	ex de,hl			;8fed
	ld b,000h		;8fee
	ld a,(0e813h)		;8ff0   ; cuantos caracteres ocupa de ancho
	ld c,a			;8ff3
	push de			;8ff4
	call 0005ch		;8ff5   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8ff8
L_8FF9:
	ld bc,003e0h		;8ff9   ; la segunda pantalla
	add hl,bc			;8ffc
	ld de,0e818h		;8ffd   ; sitio para montar un sprite o un numero
	ex de,hl			;9000
	ld b,000h		;9001
	ld a,(0e813h)		;9003   ; cuantos caracteres ocupa de ancho
	ld c,a			;9006
	push de			;9007
	call 0005ch		;9008   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;900b
	ld a,(0e812h)		;900c   ; cuantos puntos baja dentro del caracter
	cp 005h		;900f
	jr c,L_9024		;9011
	ld bc,00020h		;9013   ; un renglon de la pantalla
	add hl,bc			;9016
	ld de,0e818h		;9017   ; sitio para montar un sprite o un numero
	ex de,hl			;901a
	ld b,000h		;901b
	ld a,(0e813h)		;901d   ; cuantos caracteres ocupa de ancho
	ld c,a			;9020
	call 0005ch		;9021   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_9024:
	pop bc			;9024
	inc ix		;9025
	inc ix		;9027
	inc ix		;9029   ; el otro dado
	dec b			;902b
	jp nz,L_8F93		;902c
	ret			;902f
borra_los_que_botan:
	ld b,002h		;9030
	ld ix,0e836h		;9032   ; los dados que botan
L_9036:
	push bc			;9036
	bit 7,(ix+002h)		;9037   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jp z,L_90CB		;903b   ; no hay
	ld a,(ix+000h)		;903e   ; el dado: columna
	add a,006h		;9041
	ld d,a			;9043
	and 007h		;9044
	cp 005h		;9046   ; uno o dos caracteres
	ld a,002h		;9048
	sbc a,000h		;904a
	ld (0e813h),a		;904c   ; cuantos caracteres ocupa de ancho
	srl d		;904f
	srl d		;9051
	srl d		;9053
	ld hl,0926ah		;9055
	ld c,(ix+001h)		;9058   ; el dado: linea, o paso del bote
	ld b,000h		;905b
	add hl,bc			;905d   ; su altura
	ld a,(hl)			;905e
	add a,007h		;905f
	ld e,a			;9061
	and 007h		;9062
	ld (0e812h),a		;9064   ; cuantos puntos baja dentro del caracter
	srl e		;9067
	srl e		;9069
	srl e		;906b
	ld hl,01000h		;906d
	call casilla		;9070   ; HL + 32 x E + D: la casilla
	ld bc,0c8c8h		;9073   ; dos en blanco
	ld (0e818h),bc		;9076   ; sitio para montar un sprite o un numero
	ld de,0e818h		;907a   ; sitio para montar un sprite o un numero
	ex de,hl			;907d
	ld b,000h		;907e
	ld a,(0e813h)		;9080   ; cuantos caracteres ocupa de ancho
	ld c,a			;9083
	push de			;9084
	call 0005ch		;9085   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;9088
	ld bc,00020h		;9089   ; un renglon de la pantalla
	add hl,bc			;908c
	ld a,(0e812h)		;908d   ; cuantos puntos baja dentro del caracter
	cp 005h		;9090
	jr c,L_90A0		;9092
	ld de,0e818h		;9094   ; sitio para montar un sprite o un numero
	ex de,hl			;9097
	ld bc,00002h		;9098
	push de			;909b
	call 0005ch		;909c   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;909f
L_90A0:
	ld bc,003e0h		;90a0   ; la segunda pantalla
	add hl,bc			;90a3
	ld de,0e818h		;90a4   ; sitio para montar un sprite o un numero
	ex de,hl			;90a7
	ld b,000h		;90a8
	ld a,(0e813h)		;90aa   ; cuantos caracteres ocupa de ancho
	ld c,a			;90ad
	push de			;90ae
	call 0005ch		;90af   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;90b2
	ld a,(0e812h)		;90b3   ; cuantos puntos baja dentro del caracter
	cp 005h		;90b6
	jr c,L_90CB		;90b8
	ld bc,00020h		;90ba   ; un renglon de la pantalla
	add hl,bc			;90bd
	ld de,0e818h		;90be   ; sitio para montar un sprite o un numero
	ex de,hl			;90c1
	ld b,000h		;90c2
	ld a,(0e813h)		;90c4   ; cuantos caracteres ocupa de ancho
	ld c,a			;90c7
	call 0005ch		;90c8   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_90CB:
	pop bc			;90cb
	inc ix		;90cc
	inc ix		;90ce
	inc ix		;90d0   ; el otro dado
	dec b			;90d2
	jp nz,L_9036		;90d3
	ret			;90d6
los_que_ruedan:
	ld hl,0e829h		;90d7   ; cuantos hay
	ld a,(0e828h)		;90da   ; cuantos dados que ruedan puede haber
	ld c,(hl)			;90dd   ; cuantos hay
	inc c			;90de
	sub c			;90df
	jr c,mueve_y_quita		;90e0   ; ya hay bastantes
	ld c,080h		;90e2   ; uno de cada 128 turnos
	call azar		;90e4   ; un numero al azar, de 0 a C-1
	cp 010h		;90e7
	jr nz,mueve_y_quita		;90e9
	ld a,003h		;90eb
	ld ix,0e82dh		;90ed   ; los dados que ruedan, uno antes
L_90F1:
	dec a			;90f1
	jr z,mueve_y_quita		;90f2   ; los dos ocupados
	inc ix		;90f4
	inc ix		;90f6
	inc ix		;90f8
	bit 7,(ix+002h)		;90fa   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jr nz,L_90F1		;90fe
	ld c,0d1h		;9100   ; en cualquier columna par
	call azar		;9102   ; un numero al azar, de 0 a C-1
	add a,010h		;9105
	bit 0,a		;9107
	jr nz,mueve_y_quita		;9109
	ld (ix+000h),a		;910b   ; el dado: columna
	ld (ix+001h),017h		;910e   ; arriba
	ld (ix+002h),084h		;9112   ; cayendo
	inc (hl)			;9116
mueve_y_quita:
	call borra_los_que_ruedan		;9117   ; borra los dados que ruedan
	call borra_los_que_ruedan		;911a   ; borra los dados que ruedan
	ld ix,0e830h		;911d   ; los dados que ruedan
	ld hl,0e829h		;9121   ; cuantos hay
	ld b,002h		;9124
L_9126:
	ld a,(ix+002h)		;9126   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	bit 7,a		;9129
	jr z,el_siguiente_dado		;912b
	ld a,(ix+001h)		;912d   ; el dado: linea, o paso del bote
	cp 017h		;9130   ; ¿se ha ido por arriba?
	jr c,se_va_un_dado		;9132
	ld a,(ix+000h)		;9134   ; el dado: columna
	cp 002h		;9137   ; ¿por la izquierda?
	jr c,se_va_un_dado		;9139
	cp 0f0h		;913b   ; ¿por la derecha?
	jr c,llega_al_suelo		;913d
se_va_un_dado:
	res 7,(ix+002h)		;913f   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	dec (hl)			;9143
llega_al_suelo:
	ld a,(ix+001h)		;9144   ; el dado: linea, o paso del bote
	cp 06fh		;9147
	jr nz,el_siguiente_dado		;9149
	ld a,(ix+002h)		;914b   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	and 003h		;914e
	jr nz,el_siguiente_dado		;9150   ; ya rodaba
	ld (ix+001h),071h		;9152   ; se queda en el suelo
	set 6,(ix+002h)		;9156   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	set 4,(ix+002h)		;915a   ; 29 turnos
	set 3,(ix+002h)		;915e   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
el_siguiente_dado:
	inc ix		;9162
	inc ix		;9164
	inc ix		;9166   ; tres bytes por dado
	djnz L_9126		;9168
	call mueve_los_que_ruedan		;916a
	ret			;916d

; ----------------------------------------------------------------------
; DATOS dibujo_punto: Cuatro lineas: el relieve del dado
;   0x916e..0x9172  (4 bytes)
DATA_dibujo_punto:
	defb 060h,0f0h,0f0h,060h	; 916e

; ======================================================================
; CODIGO 0x9172..0x926a  (248 bytes)
; ======================================================================


mueve_los_que_botan:
	ld ix,0e836h		;9172   ; los dados que botan
	ld b,004h		;9176
L_9178:
	ld de,000d1h		;9178
	bit 7,(ix+002h)		;917b   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jr z,su_sprite		;917f
	ld a,(ix+002h)		;9181   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	srl a		;9184
	and 00fh		;9186   ; dos puntos
	ld c,a			;9188
	bit 0,(ix+002h)		;9189   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jr z,hacia_la_izquierda		;918d
	inc (ix+001h)		;918f   ; un paso mas del bote
	ld a,(ix+000h)		;9192   ; el dado: columna
	add a,c			;9195
	ld (ix+000h),a		;9196   ; el dado: columna
	jr su_altura		;9199
hacia_la_izquierda:
	dec (ix+001h)		;919b   ; el dado: linea, o paso del bote
	ld a,(ix+000h)		;919e   ; el dado: columna
	sub c			;91a1
	ld (ix+000h),a		;91a2   ; el dado: columna
su_altura:
	ld a,(ix+001h)		;91a5   ; el dado: linea, o paso del bote
	and 01fh		;91a8   ; treinta y dos pasos
	ld (ix+001h),a		;91aa   ; el dado: linea, o paso del bote
	push ix		;91ad   ; guarda que dado es
	ld hl,0926ah		;91af
	ld e,(ix+001h)		;91b2   ; el dado: linea, o paso del bote
	ld d,000h		;91b5
	add hl,de			;91b7
	ld a,(ix+000h)		;91b8   ; el dado: columna
	ld ix,0e83ch		;91bb   ; un dado de paso, para pintarlo
	ld (ix+000h),a		;91bf   ; el dado: columna
	ld a,(hl)			;91c2
	ld (ix+001h),a		;91c3   ; el dado: linea, o paso del bote
	call dibuja_dado		;91c6   ; dibuja un dado
	ld d,(ix+000h)		;91c9   ; el dado: columna
	ld e,(ix+001h)		;91cc   ; el dado: linea, o paso del bote
	pop ix		;91cf   ; el dado
su_sprite:
	ld a,(ix+001h)		;91d1   ; el dado: linea, o paso del bote
	and 006h		;91d4   ; cuatro posturas, una cada dos pasos
	sla a		;91d6
	add a,0e4h		;91d8
	ld c,a			;91da
	ld a,00ah		;91db   ; los sprites 6 y 7
	sub b			;91dd
	push bc			;91de
	ld b,00fh		;91df
	call sprite		;91e1   ; un sprite, con sus cuatro bytes
	pop bc			;91e4
	inc ix		;91e5
	inc ix		;91e7
	inc ix		;91e9
	dec b			;91eb
	ld a,b			;91ec
	cp 002h		;91ed
	jr nz,L_9178		;91ef
	ret			;91f1
los_que_botan:
	ld hl,0e82bh		;91f2   ; cuantos hay
	ld a,(0e82ah)		;91f5   ; cuantos dados que botan puede haber
	ld c,(hl)			;91f8   ; cuantos hay
	inc c			;91f9
	sub c			;91fa
	jr c,mueve_y_quita_los_que_botan		;91fb   ; ya hay bastantes
	ld c,040h		;91fd   ; uno de cada 64 turnos
	call azar		;91ff   ; un numero al azar, de 0 a C-1
	cp 010h		;9202
	jr nz,mueve_y_quita_los_que_botan		;9204
	ld a,003h		;9206
	ld ix,0e833h		;9208   ; los dados que botan, uno antes
L_920C:
	dec a			;920c
	jr z,mueve_y_quita_los_que_botan		;920d   ; los dos ocupados
	inc ix		;920f
	inc ix		;9211
	inc ix		;9213
	bit 7,(ix+002h)		;9215   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jr nz,L_920C		;9219
	ld c,010h		;921b
	call azar		;921d   ; un numero al azar, de 0 a C-1
	add a,008h		;9220   ; a que altura del bote entra
	ld e,a			;9222
	ld c,085h		;9223   ; por la izquierda
	ld d,004h		;9225
	bit 0,a		;9227
	jr nz,L_922F		;9229
	ld c,084h		;922b   ; o por la derecha
	ld d,0dch		;922d
L_922F:
	ld (ix+000h),d		;922f   ; el dado: columna
	ld (ix+001h),e		;9232   ; el dado: linea, o paso del bote
	ld (ix+002h),c		;9235   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	inc (hl)			;9238
mueve_y_quita_los_que_botan:
	call borra_los_que_botan		;9239   ; borra los dados que botan
	call borra_los_que_botan		;923c   ; borra los dados que botan
	ld ix,0e836h		;923f   ; los dados que botan
	ld hl,0e82bh		;9243   ; cuantos hay
	ld b,002h		;9246
L_9248:
	ld a,(ix+002h)		;9248   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	bit 7,a		;924b
	jr z,L_925E		;924d
	ld a,(ix+000h)		;924f   ; el dado: columna
	and a			;9252   ; ¿ha llegado al borde?
	jr z,L_9259		;9253
	cp 0f0h		;9255
	jr nz,L_925E		;9257
L_9259:
	res 7,(ix+002h)		;9259   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	dec (hl)			;925d
L_925E:
	inc ix		;925e
	inc ix		;9260
	inc ix		;9262   ; tres bytes por dado
	djnz L_9248		;9264
	call mueve_los_que_botan		;9266
	ret			;9269

; ----------------------------------------------------------------------
; DATOS alturas_del_bote: A que altura va el dado que bota en cada paso
;   0x926a..0x928a  (32 bytes)
DATA_alturas_del_bote:
	defb 077h,06bh,060h,056h,04dh,045h,03eh,037h,031h,02bh,026h,021h,01dh,01ah,018h,017h	; 926a  wk`VME>71+&!....
	defb 017h,018h,01ah,01dh,021h,026h,02bh,031h,037h,03eh,045h,04dh,056h,060h,06bh,077h	; 927a  ....!&+17>EMV`kw

; ======================================================================
; CODIGO 0x928a..0x95e9  (863 bytes)
; ======================================================================


pantalla_del_juego_nueva:
	ld bc,00000h		;928a   ; los registros del video, uno a uno
	call 00047h		;928d   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,0a201h		;9290
	call 00047h		;9293   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00402h		;9296
	call 00047h		;9299   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,000h		;929c
	ld (0e801h),a		;929e   ; lo mismo, para el jugador
	ld bc,04c03h		;92a1
	call 00047h		;92a4   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,000h		;92a7
	ld (0e802h),a		;92a9   ; no lo lee nadie
	ld bc,00004h		;92ac
	call 00047h		;92af   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,000h		;92b2
	ld (0e800h),a		;92b4   ; que juego de dibujos se ve, el par o el impar
	ld bc,02e05h		;92b7
	call 00047h		;92ba   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00306h		;92bd
	call 00047h		;92c0   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00507h		;92c3
	call 00047h		;92c6   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00220h		;92c9
	ld hl,096b8h		;92cc   ; las primeras 17 fichas
	ld de,01800h		;92cf   ; fila 0, columna 0
	call 0005ch		;92d2   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld bc,005e0h		;92d5
	ld hl,09af8h		;92d8   ; los sprites
	ld de,01a20h		;92db   ; fila 17, columna 0
	call 0005ch		;92de   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld bc,00800h		;92e1
	ld hl,098d8h		;92e4   ; las otras 17 fichas, y otra vez los sprites
	ld de,02000h		;92e7   ; en los colores de los caracteres
	call 0005ch		;92ea   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,00500h		;92ed
	ld hl,0a1dfh		;92f0   ; los caracteres, en los dos juegos
	ld bc,001c0h		;92f3
	call 0005ch		;92f6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,00d00h		;92f9
	ld hl,0a1dfh		;92fc
	ld bc,001c0h		;92ff
	call 0005ch		;9302   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,01300h		;9305
	ld hl,0a36fh		;9308   ; los colores
	ld bc,00020h		;930b   ; 32 bytes
	call 0005ch		;930e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld bc,00300h		;9311
	ld hl,01000h		;9314
	ld a,0c8h		;9317   ; las dos pantallas, en blanco
	call 00056h		;9319   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00300h		;931c
	ld hl,01400h		;931f
	ld a,0c8h		;9322
	call 00056h		;9324   ; BIOS FILVRM - Fills VRAM with value
	ld ix,0a078h		;9327
	ld hl,01000h		;932b
	call letreros		;932e   ; pinta los letreros
	ld ix,0a078h		;9331
	ld hl,01400h		;9335
	call letreros		;9338   ; pinta los letreros
	call esconde_sprites		;933b   ; esconde los sprites
	ld de,01760h		;933e
	ld hl,0a1bfh		;9341   ; los sprites fijos
	ld bc,00020h		;9344   ; 32 bytes
	call 0005ch		;9347   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0e000h		;934a   ; el dibujo de la cinta
	ld de,0e001h		;934d   ; el dibujo de la cinta
	ld bc,00600h		;9350
	ld (hl),000h		;9353   ; el dibujo de la cinta
	ldir		;9355
	call mano_de_antes_a_vram		;9357   ; lleva la mano de antes a la VRAM
	call mano_a_vram		;935a   ; lleva la mano a la VRAM
	call cinta_a_vram		;935d   ; lleva la cinta a la VRAM
	ld hl,0e1f0h		;9360   ; las fichas de la cinta, de izquierda a derecha
	ld de,0e1f1h		;9363   ; las fichas de la cinta, de izquierda a derecha
	ld bc,0000fh		;9366
	ld (hl),0ffh		;9369   ; las fichas de la cinta, de izquierda a derecha
	ldir		;936b
	ld hl,0e3f0h		;936d   ; las catorce fichas de la mano
	ld de,0e3f1h		;9370   ; las catorce fichas de la mano
	ld bc,0000fh		;9373
	ld (hl),0ffh		;9376   ; las catorce fichas de la mano
	ldir		;9378
	ld bc,0e201h		;937a   ; enciende la pantalla
	call 00047h		;937d   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;9380
mueve_sprite:
	push bc			;9381
	push de			;9382
	push hl			;9383
	ld hl,01700h		;9384
	sla a		;9387   ; por 4: cuatro bytes cada sprite
	sla a		;9389
	add a,l			;938b
	jr nc,L_938F		;938c
	inc h			;938e
L_938F:
	ld l,a			;938f
	ld (0e818h),de		;9390   ; sitio para montar un sprite o un numero
	ld bc,00002h		;9394   ; el dibujo y el color no cambian
	ld de,0e818h		;9397   ; sitio para montar un sprite o un numero
	ex de,hl			;939a
	call 0005ch		;939b   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;939e
	pop de			;939f
	pop bc			;93a0
	ret			;93a1
casilla:
	push de			;93a2
	ld a,d			;93a3
	ld d,000h		;93a4
	sla e		;93a6   ; por 32
	sla e		;93a8
	sla e		;93aa
	sla e		;93ac
	rl d		;93ae
	sla e		;93b0
	rl d		;93b2
	add hl,de			;93b4
	ld d,000h		;93b5
	ld e,a			;93b7   ; y la columna
	add hl,de			;93b8
	pop de			;93b9
	ret			;93ba
letreros:		; Columna, fila y caracteres hasta FF; otro FF, fin
	ld a,0ffh		;93bb
	cp (ix+000h)		;93bd
	ret z			;93c0   ; un FF donde tocaba la columna: fin
	ld d,(ix+000h)		;93c1   ; columna
	inc ix		;93c4
	ld e,(ix+000h)		;93c6   ; fila
	inc ix		;93c9
	push hl			;93cb
	call casilla		;93cc   ; HL + 32 x E + D: la casilla
	ex de,hl			;93cf
	push ix		;93d0
	pop hl			;93d2
	ld bc,00000h		;93d3
L_93D6:
	ld a,(ix+000h)		;93d6
	inc ix		;93d9
	inc bc			;93db
	cp 0ffh		;93dc   ; cuenta los caracteres
	jr nz,L_93D6		;93de
	dec bc			;93e0
	ld a,b			;93e1
	cp c			;93e2
	jr z,L_93E8		;93e3
	call 0005ch		;93e5   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_93E8:
	pop hl			;93e8
	jr letreros		;93e9
reparte_el_muro:
	ld hl,0e700h		;93eb   ; cuantas quedan de cada clase
	ld de,0e701h		;93ee   ; cuantas quedan de cada clase
	ld bc,00021h		;93f1
	ld (hl),004h		;93f4   ; cuatro de cada
	ldir		;93f6
	ld ix,0e740h		;93f8   ; el muro: 56 fichas y un FF
	ld b,038h		;93fc   ; 56 fichas de las 136
L_93FE:
	ld c,022h		;93fe
	call azar		;9400   ; un numero al azar, de 0 a C-1
	ld hl,0e700h		;9403   ; cuantas quedan de cada clase
	ld d,000h		;9406
	ld e,a			;9408
	add hl,de			;9409
	dec (hl)			;940a   ; para saber si es cero sin gastar otro registro
	inc (hl)			;940b   ; cuantas quedan de cada clase
	jr z,L_93FE		;940c   ; de esa ya no quedan
	dec (hl)			;940e   ; una menos
	ld (ix+000h),a		;940f
	inc ix		;9412
	djnz L_93FE		;9414
	ld (ix+000h),0ffh		;9416
	ld hl,0e740h		;941a   ; el muro: 56 fichas y un FF
	ld (0e728h),hl		;941d   ; por que ficha del muro va
	ret			;9420
esconde_sprites:
	ld c,000h		;9421
L_9423:
	ld a,c			;9423
	ld de,000d1h		;9424
	call mueve_sprite		;9427   ; la columna y la linea de un sprite
	inc c			;942a
	ld a,c			;942b
	cp 020h		;942c
	jr nz,L_9423		;942e
	ret			;9430

; ----------------------------------------------------------------------
; ===== LOS GOLPES =====
; ----------------------------------------------------------------------
choques:
	call donde_esta_el_jugador		;9431   ; donde esta el jugador en la pantalla
	ex de,hl			;9434
	ld ix,0e830h		;9435   ; los dados que ruedan
	ld b,004h		;9439   ; los cuatro dados
L_943B:
	ld c,00bh		;943b   ; los que botan: once puntos de lado
	ld a,b			;943d
	sub 003h		;943e
	jr c,mira_de_lado		;9440
	ld a,(ix+002h)		;9442   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	ld c,00dh		;9445   ; los que ruedan: trece
	and 003h		;9447
	jr z,mira_de_lado		;9449
	ld c,007h		;944b   ; y si aun caen, siete
mira_de_lado:
	ld a,(ix+000h)		;944d   ; el dado: columna
	sub d			;9450
	jr nc,L_9455		;9451
	neg		;9453
L_9455:
	cp c			;9455
	jr nc,el_dado_siguiente		;9456
	ld c,00dh		;9458   ; lo mismo de alto
	ld a,b			;945a
	sub 003h		;945b
	jr c,mira_de_alto		;945d
	ld a,(ix+002h)		;945f   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	ld c,00fh		;9462
	and 003h		;9464
	jr nz,mira_de_alto		;9466
	ld c,009h		;9468
mira_de_alto:
	ld hl,0926ah		;946a
	push de			;946d
	ld a,(ix+001h)		;946e   ; el dado: linea, o paso del bote
	add a,l			;9471
	jr nc,L_9475		;9472
	inc h			;9474
L_9475:
	ld l,a			;9475
	ld d,(hl)			;9476   ; la altura del bote
	ld a,b			;9477
	sub 003h		;9478
	jr c,compara_altura		;947a
	ld d,(ix+001h)		;947c   ; el dado: linea, o paso del bote
compara_altura:
	ld a,d			;947f
	pop de			;9480
	sub e			;9481
	jr nc,L_9486		;9482
	neg		;9484
L_9486:
	cp c			;9486
	jr c,le_da		;9487   ; le da
el_dado_siguiente:
	inc ix		;9489
	inc ix		;948b
	inc ix		;948d   ; tres bytes por dado
	dec b			;948f
	jp nz,L_943B		;9490
	ret			;9493
le_da:
	ld a,(0e822h)		;9494   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 00eh		;9497
	jp nz,cae		;9499   ; ya esta en el suelo
	ld a,b			;949c
	cp 003h		;949d
	jr c,le_da_botando		;949f   ; es de los que botan
	ld a,(ix+002h)		;94a1   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	and 003h		;94a4
	jr nz,le_da_rodando		;94a6
	ld c,002h		;94a8   ; le cae encima
	ld a,d			;94aa
	sub (ix+000h)		;94ab   ; de que lado le ha caido
	ld h,a			;94ae
	ld a,(ix+002h)		;94af   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	ld l,a			;94b2
	or 006h		;94b3   ; el dado sale hacia la izquierda
	bit 7,h		;94b5
	jr z,L_94BB		;94b7
	and 0f9h		;94b9   ; o hacia la derecha
L_94BB:
	or 001h		;94bb   ; subiendo
	ld (ix+002h),a		;94bd   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jr pierde_el_martillo		;94c0
le_da_rodando:
	ld a,(ix+002h)		;94c2   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	srl a		;94c5
	srl a		;94c7
	and 001h		;94c9
	xor 001h		;94cb   ; se vuelve hacia el dado
	ld c,a			;94cd
	ld a,(0e822h)		;94ce   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 0feh		;94d1
	or c			;94d3
	ld (0e822h),a		;94d4   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	ld c,008h		;94d7   ; saltando
	ld a,(0e820h)		;94d9   ; por donde va el salto, 0 en el suelo
	and a			;94dc
	jr nz,L_94E1		;94dd
	ld c,004h		;94df   ; o de pie
L_94E1:
	ld a,(ix+002h)		;94e1   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	ld l,a			;94e4
	or 006h		;94e5
	bit 2,l		;94e7   ; sigue hacia el mismo lado
	jr nz,L_94ED		;94e9
	and 0f9h		;94eb
L_94ED:
	or 001h		;94ed
	ld (ix+002h),a		;94ef   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jr pierde_el_martillo		;94f2
le_da_botando:
	ld l,(ix+001h)		;94f4   ; el dado: linea, o paso del bote
	ld a,01fh		;94f7   ; el dado rebota
	sub l			;94f9   ; al paso de enfrente: si bajaba, sube
	ld (ix+001h),a		;94fa   ; el dado: linea, o paso del bote
	ld c,002h		;94fd
	ld a,l			;94ff
	bit 0,(ix+002h)		;9500   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	jr nz,L_9509		;9504
	ld a,01fh		;9506
	sub l			;9508
L_9509:
	sub 001h		;9509
	sub 00ch		;950b
	jr nc,pierde_el_martillo		;950d
	ld a,(ix+002h)		;950f   ; el dado: bit 7, hay; 6, parado; 2, hacia la izquierda; 0 y 1, como se mueve
	srl a		;9512
	ld a,(0e822h)		;9514   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	adc a,000h		;9517   ; mira hacia el dado
	res 1,a		;9519
	ld (0e822h),a		;951b   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	ld c,008h		;951e
pierde_el_martillo:		; C, que golpe; D, donde
	ld a,(0e822h)		;9520   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	or c			;9523
	ld (0e822h),a		;9524   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	ld c,a			;9527
	ld a,000h		;9528
	srl c		;952a
	rr a		;952c   ; el lado, al bit 7
	ld (0e90fh),a		;952e   ; el martillo que vuela: la vuelta que da, y hacia donde
	ld a,d			;9531
	ld (0e910h),a		;9532   ; donde lo ha perdido
	ld (0e90eh),a		;9535   ; el martillo que vuela: su columna
cae:
	call pinta_jugador		;9538   ; pinta al jugador
	push bc			;953b
	ld c,018h		;953c   ; el ruido
	call ruido		;953e   ; un ruido
	pop bc			;9541
	ret			;9542
vuela_el_martillo:		; Dos puntos cada vez, por un lado de la pantalla y de vuelta por el otro
	ld a,(0e90fh)		;9543   ; el martillo que vuela: la vuelta que da, y hacia donde
	bit 7,a		;9546
	jr z,L_955A		;9548
	inc a			;954a
	and 087h		;954b   ; ocho posturas
	ld (0e90fh),a		;954d   ; el martillo que vuela: la vuelta que da, y hacia donde
	ld a,(0e90eh)		;9550   ; el martillo que vuela: su columna
	add a,002h		;9553
	ld (0e90eh),a		;9555   ; el martillo que vuela: su columna
	jr pinta_el_martillo		;9558
L_955A:
	dec a			;955a
	and 007h		;955b
	or b			;955d
	ld (0e90fh),a		;955e   ; el martillo que vuela: la vuelta que da, y hacia donde
	ld a,(0e90eh)		;9561   ; el martillo que vuela: su columna
	sub 002h		;9564
	ld (0e90eh),a		;9566   ; el martillo que vuela: su columna
pinta_el_martillo:
	ld a,(0e90eh)		;9569   ; el martillo que vuela: su columna
	ld d,a			;956c
	ld a,(0e90fh)		;956d   ; el martillo que vuela: la vuelta que da, y hacia donde
	and 007h		;9570
	ld c,a			;9572
	ld b,000h		;9573
	ld hl,095e9h		;9575
	add hl,bc			;9578
	ld e,(hl)			;9579
	ld a,c			;957a
	sla a		;957b
	sla a		;957d
	add a,0b4h		;957f
	ld c,a			;9581
	ld b,00ch		;9582   ; verde
	ld a,003h		;9584
	call sprite		;9586   ; un sprite, con sus cuatro bytes
	ret			;9589
sigue_el_martillo:
	ld b,000h		;958a
	ld a,(0e822h)		;958c   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 00eh		;958f
	ret z			;9591   ; lo tiene en la mano
	call vuela_el_martillo		;9592
	ld b,000h		;9595
	ld a,(0e910h)		;9597   ; donde lo ha perdido
	ld c,a			;959a
	ld a,(0e90eh)		;959b   ; el martillo que vuela: su columna
	cp c			;959e
	jr z,recoge_el_martillo		;959f   ; ha llegado
	res 0,a		;95a1
	cp 0f8h		;95a3
	ret nz			;95a5
	ld a,(0e809h)		;95a6   ; a quien le toca, 1 o 2
	ld hl,0e90bh		;95a9   ; los martillos del jugador 1
	cp 001h		;95ac
	jr z,un_martillo_menos		;95ae
	ld hl,0e90ch		;95b0   ; los del jugador 2
un_martillo_menos:		; Al salir por el borde
	ld a,(hl)			;95b3   ; los del jugador 2
	sub 001h		;95b4
	ld (hl),a			;95b6   ; los del jugador 2
	jr c,era_el_ultimo		;95b7
	ld a,(0e809h)		;95b9   ; a quien le toca, 1 o 2
	call martillos		;95bc   ; los martillos que quedan
	ld b,000h		;95bf
	ld a,(0e914h)		;95c1   ; si ha cantado ron sin tenerlo
	and a			;95c4
	ret z			;95c5
	ld b,001h		;95c6
	ret			;95c8
era_el_ultimo:
	ld de,000d1h		;95c9
	ld a,003h		;95cc
	call mueve_sprite		;95ce   ; la columna y la linea de un sprite
	ld b,0ffh		;95d1
	ret			;95d3
recoge_el_martillo:		; Se levanta
	ld a,(0e822h)		;95d4   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	and 0f1h		;95d7
	ld (0e822h),a		;95d9   ; como esta: bit 0, hacia donde mira; bits 1 a 3, que golpe ha recibido
	push bc			;95dc
	ld c,020h		;95dd   ; el ruido
	call ruido		;95df   ; un ruido
	pop bc			;95e2
	call pinta_jugador		;95e3   ; pinta al jugador
	ld b,000h		;95e6
	ret			;95e8

; ----------------------------------------------------------------------
; DATOS alturas_del_martillo: A que altura va el martillo que vuela
;   0x95e9..0x95f1  (8 bytes)
DATA_alturas_del_martillo:
	defb 06bh,06ch,06eh,073h,07bh,073h,06eh,06ch	; 95e9  klns{snl

; ======================================================================
; CODIGO 0x95f1..0x96b8  (199 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS NUMEROS =====
; ----------------------------------------------------------------------
numero:		; HL, el numero; A, cuantas cifras; D y E, donde
	push bc			;95f1
	push de			;95f2
	push hl			;95f3
	push de			;95f4
	ld ix,0e818h		;95f5   ; sitio para montar un sprite o un numero
	ld c,000h		;95f9
	dec a			;95fb
	jr z,unidades		;95fc
	dec a			;95fe
	jr z,decenas		;95ff
	dec a			;9601
	jr z,centenas		;9602
	dec a			;9604
	jr z,miles		;9605
	ld de,02710h		;9607   ; de diez mil en diez mil
	ld b,0b0h		;960a
L_960C:
	inc b			;960c   ; una resta mas, una cifra mas
	and a			;960d
	sbc hl,de		;960e
	jr nc,L_960C		;9610
	dec b			;9612   ; la ultima sobraba
	add hl,de			;9613
	ld (ix+000h),b		;9614
	inc ix		;9617
	inc c			;9619
miles:
	ld de,003e8h		;961a
	ld b,0b0h		;961d
L_961F:
	inc b			;961f
	and a			;9620
	sbc hl,de		;9621   ; de mil en mil
	jr nc,L_961F		;9623
	dec b			;9625
	add hl,de			;9626
	ld (ix+000h),b		;9627
	inc ix		;962a
	inc c			;962c
centenas:
	ld de,00064h		;962d
	ld b,0b0h		;9630
L_9632:
	inc b			;9632
	and a			;9633
	sbc hl,de		;9634   ; de cien en cien
	jr nc,L_9632		;9636
	dec b			;9638
	add hl,de			;9639
	ld (ix+000h),b		;963a
	inc ix		;963d
	inc c			;963f
decenas:
	ld de,0000ah		;9640
	ld b,0b0h		;9643
L_9645:
	inc b			;9645
	and a			;9646
	sbc hl,de		;9647   ; de diez en diez
	jr nc,L_9645		;9649
	dec b			;964b
	add hl,de			;964c
	ld (ix+000h),b		;964d
	inc ix		;9650
	inc c			;9652
unidades:
	ld a,0b0h		;9653   ; el caracter del cero
	add a,l			;9655
	ld (ix+000h),a		;9656
	inc c			;9659
	ld b,000h		;965a
	pop de			;965c
	push bc			;965d
	push de			;965e
	ld hl,01000h		;965f   ; en las dos pantallas
	call casilla		;9662   ; HL + 32 x E + D: la casilla
	ld de,0e818h		;9665   ; sitio para montar un sprite o un numero
	ex de,hl			;9668
	call 0005ch		;9669   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;966c
	pop bc			;966d
	ld hl,01400h		;966e
	call casilla		;9671   ; HL + 32 x E + D: la casilla
	ld de,0e818h		;9674   ; sitio para montar un sprite o un numero
	ex de,hl			;9677
	call 0005ch		;9678   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;967b
	pop de			;967c
	pop bc			;967d
	ret			;967e
puntos:		; A, de que jugador
	ld hl,(0e902h)		;967f   ; los puntos del jugador 1, sin el cero final
	ld de,00301h		;9682   ; columna 3, fila 1
	cp 001h		;9685
	jr z,L_968F		;9687
	ld hl,(0e904h)		;9689   ; los del jugador 2
	ld de,01801h		;968c   ; o columna 24
L_968F:
	ld a,005h		;968f
	call numero		;9691   ; un numero en la pantalla
	ret			;9694
martillos:
	ld hl,(0e90bh)		;9695   ; los martillos del jugador 1
	ld de,00117h		;9698
	cp 001h		;969b
	jr z,L_96A5		;969d
	ld hl,(0e90ch)		;969f   ; los del jugador 2
	ld de,00117h		;96a2   ; en el mismo sitio: solo se ve el del que juega
L_96A5:
	ld a,002h		;96a5
	ld h,000h		;96a7
	call numero		;96a9   ; un numero en la pantalla
	ld de,008a7h		;96ac
	ld bc,00cb4h		;96af
	ld a,00fh		;96b2   ; y el dibujito
	call sprite		;96b4   ; un sprite, con sus cuatro bytes
	ret			;96b7

; ----------------------------------------------------------------------
; DATOS dibujos_fichas: Las 34 fichas: nueve de caracteres, nueve de circulos,
;   nueve de bambues, tres dragones y cuatro vientos
;   0x96b8..0x9af8  (1088 bytes)
DATA_dibujos_fichas:
	defb 01fh,03fh,03fh,03fh,030h,03fh,03fh,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 96b8  .???0???0>>==;7.
	defb 0fch,0feh,0feh,0feh,006h,0feh,0feh,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 96c8  ................
	defb 01fh,03fh,03ch,03fh,03fh,030h,03fh,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 96d8  .?<??0??0>>==;7.
	defb 0fch,0feh,01eh,0feh,0feh,006h,0feh,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 96e8  ................
	defb 01fh,03fh,038h,03fh,03ch,03fh,030h,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 96f8  .?8?<?0?0>>==;7.
	defb 0fch,0feh,00eh,0feh,01eh,0feh,006h,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 9708  ................
	defb 01fh,030h,036h,036h,035h,035h,030h,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 9718  .066550?0>>==;7.
	defb 0fch,006h,0b6h,0b6h,0c6h,0f6h,006h,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 9728  ................
	defb 01fh,03dh,03bh,033h,02bh,03bh,03bh,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 9738  .=;3+;;?0>>==;7.
	defb 0fch,00eh,0beh,0beh,00eh,0aeh,006h,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 9748  ................
	defb 01fh,03fh,038h,03fh,03eh,03dh,03bh,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 9758  .?8?>=;?0>>==;7.
	defb 0fch,07eh,00eh,0feh,0beh,0deh,0eeh,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 9768  .~..............
	defb 01fh,03bh,03bh,030h,03bh,03bh,03ch,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 9778  .;;0;;<?0>>==;7.
	defb 0fch,0feh,00eh,0feh,0feh,0feh,01eh,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 9788  ................
	defb 01fh,03fh,03fh,03dh,03bh,037h,037h,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 9798  .??=;77?0>>==;7.
	defb 0fch,07eh,0beh,09eh,0ceh,0e6h,0f2h,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 97a8  .~..............
	defb 01fh,03eh,038h,03eh,03eh,03dh,03bh,03fh,030h,03eh,03eh,03dh,03dh,03bh,037h,01fh	; 97b8  .>8>>=;?0>>==;7.
	defb 0fch,0feh,01eh,0deh,0deh,0d6h,0c6h,0feh,006h,0feh,00eh,0eeh,0eeh,0eeh,0deh,0fch	; 97c8  ................
	defb 01fh,03fh,03fh,03eh,039h,035h,032h,02dh,021h,02dh,032h,035h,039h,03eh,03fh,01fh	; 97d8  .??>952-!-259>?.
	defb 0fch,0feh,0feh,03eh,04eh,056h,026h,0dah,042h,0dah,026h,056h,04eh,03eh,0feh,0fch	; 97e8  ...>NV&.B.&VN>..
	defb 01fh,03fh,03eh,03dh,03dh,03dh,03eh,03fh,03fh,03eh,03dh,03dh,03dh,03eh,03fh,01fh	; 97f8  .?>===>??>===>?.
	defb 0fch,0feh,03eh,0deh,0deh,0deh,03eh,0feh,0feh,03eh,0deh,0deh,0deh,03eh,0feh,0fch	; 9808  ..>...>..>...>..
	defb 01fh,03fh,033h,02dh,02dh,033h,03eh,03dh,03dh,03eh,03fh,03fh,03fh,03fh,03fh,01fh	; 9818  .?3--3>==>?????.
	defb 0fch,0feh,0feh,0feh,0feh,0feh,03eh,0deh,0deh,03eh,0e6h,0dah,0dah,0e6h,0feh,0fch	; 9828  ......>..>......
	defb 01fh,03fh,039h,036h,036h,039h,03fh,03fh,03fh,03fh,039h,036h,036h,039h,03fh,01fh	; 9838  .?9669????9669?.
	defb 0fch,0feh,0ceh,0b6h,0b6h,0ceh,0feh,0feh,0feh,0feh,0ceh,0b6h,0b6h,0ceh,0feh,0fch	; 9848  ................
	defb 01fh,033h,02dh,02dh,033h,03fh,03eh,03dh,03dh,03eh,03fh,033h,02dh,02dh,033h,01fh	; 9858  .3--3?>==>?3--3.
	defb 0fch,0e6h,0dah,0dah,0e6h,0feh,03eh,0deh,0deh,03eh,0feh,0e6h,0dah,0dah,0e6h,0fch	; 9868  ......>..>......
	defb 01fh,03fh,039h,036h,036h,039h,03fh,03fh,039h,036h,036h,039h,036h,036h,039h,01fh	; 9878  .?9669??9669669.
	defb 0fch,0feh,0ceh,0b6h,0b6h,0ceh,0feh,0feh,0ceh,0b6h,0b6h,0ceh,0b6h,0b6h,0ceh,0fch	; 9888  ................
	defb 01fh,033h,02ch,02dh,031h,03eh,03fh,03fh,039h,036h,036h,039h,036h,036h,039h,01fh	; 9898  .3,-1>??9669669.
	defb 0fch,0feh,01eh,0c6h,0dah,01ah,0e6h,0feh,0ceh,0b6h,0b6h,0ceh,0b6h,0b6h,0ceh,0fch	; 98a8  ................
	defb 01fh,03fh,039h,036h,036h,039h,036h,036h,039h,036h,036h,039h,036h,036h,039h,01fh	; 98b8  .?9669669669669.
	defb 0fch,0feh,0ceh,0b6h,0b6h,0ceh,0b6h,0b6h,0ceh,0b6h,0b6h,0ceh,0b6h,0b6h,0ceh,0fch	; 98c8  ................
	defb 01fh,032h,02dh,02dh,032h,03fh,032h,02dh,02dh,032h,03fh,032h,02dh,02dh,032h,01fh	; 98d8  .2--2?2--2?2--2.
	defb 0fch,026h,0dah,0dah,026h,0feh,026h,0dah,0dah,026h,0feh,026h,0dah,0dah,026h,0fch	; 98e8  .&..&.&..&.&..&.
	defb 01fh,03ah,03ah,03dh,03dh,03eh,032h,022h,03ah,03ah,038h,038h,03ch,03eh,03eh,01fh	; 98f8  .::==>2"::88<>>.
	defb 0fch,0beh,0d2h,0eeh,0aeh,09ah,0bah,0b6h,0aeh,082h,01eh,00ah,006h,0deh,0deh,0fch	; 9908  ................
	defb 01fh,03fh,03eh,03fh,03eh,03fh,03eh,03fh,03fh,03eh,03fh,03eh,03fh,03eh,03fh,01fh	; 9918  .?>?>?>??>?>?>?.
	defb 0fch,0feh,03eh,07eh,03eh,07eh,03eh,0feh,0feh,03eh,07eh,03eh,07eh,03eh,0feh,0fch	; 9928  ..>~>~>..>~>~>..
	defb 01fh,03fh,03eh,03fh,03eh,03fh,03eh,03fh,03fh,031h,03bh,031h,03bh,031h,03fh,01fh	; 9938  .?>?>?>??1;1;1?.
	defb 0fch,0feh,03eh,07eh,03eh,07eh,03eh,0feh,0feh,0c6h,0eeh,0c6h,0eeh,0c6h,0feh,0fch	; 9948  ..>~>~>.........
	defb 01fh,03fh,031h,03bh,031h,03bh,031h,03fh,03fh,031h,03bh,031h,03bh,031h,03fh,01fh	; 9958  .?1;1;1??1;1;1?.
	defb 0fch,0feh,0c6h,0eeh,0c6h,0eeh,0c6h,0feh,0feh,0c6h,0eeh,0c6h,0eeh,0c6h,0feh,0fch	; 9968  ................
	defb 01fh,03fh,023h,037h,023h,037h,022h,03fh,03fh,022h,037h,023h,037h,023h,03fh,01fh	; 9978  .?#7#7"??"7#7#?.
	defb 0fch,0feh,0e2h,0f6h,0e2h,0f6h,022h,07eh,07eh,022h,0f6h,0e2h,0f6h,0e2h,0feh,0fch	; 9988  ......"~~"......
	defb 01fh,03fh,022h,037h,022h,037h,022h,03fh,03fh,022h,037h,022h,037h,022h,03fh,01fh	; 9998  .?"7"7"??"7"7"?.
	defb 0fch,0feh,022h,076h,022h,076h,022h,0feh,0feh,022h,076h,022h,076h,022h,0feh,0fch	; 99a8  .."v"v".."v"v"..
	defb 01fh,03eh,03fh,03fh,03eh,03fh,022h,037h,037h,022h,03fh,022h,037h,037h,022h,01fh	; 99b8  .>??>?"77"?"77".
	defb 0fch,03eh,07eh,07eh,03eh,0feh,022h,076h,076h,022h,0feh,022h,076h,076h,022h,0fch	; 99c8  .>~~>."vv"."vv".
	defb 01fh,022h,037h,036h,035h,033h,027h,03fh,03fh,027h,033h,035h,036h,037h,022h,01fh	; 99d8  ."7653'??'3567".
	defb 0fch,022h,076h,0b6h,0d6h,0e6h,0f2h,0feh,0feh,0f2h,0e6h,0d6h,0b6h,076h,022h,0fch	; 99e8  ."v..........v".
	defb 01fh,022h,037h,037h,022h,03fh,022h,037h,037h,022h,03fh,022h,037h,037h,022h,01fh	; 99f8  ."77"?"77"?"77".
	defb 0fch,022h,076h,076h,022h,0feh,022h,076h,076h,022h,0feh,022h,076h,076h,022h,0fch	; 9a08  ."vv"."vv"."vv".
	defb 01fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,01fh	; 9a18  .??????????????.
	defb 0fch,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0fch	; 9a28  ................
	defb 01fh,038h,03eh,03dh,03bh,037h,028h,03eh,038h,03bh,038h,03eh,03eh,03eh,039h,01fh	; 9a38  .8>=;7(>8;8>>>9.
	defb 0fch,0deh,0bah,0d6h,0eeh,0b6h,08ah,0deh,0deh,08eh,0deh,0deh,0aeh,0b6h,0b6h,0fch	; 9a48  ................
	defb 01fh,03fh,03fh,03fh,03fh,020h,02fh,02fh,037h,030h,03fh,03fh,03fh,03fh,03fh,01fh	; 9a58  .???? //70?????.
	defb 0fch,07eh,07eh,07eh,07eh,002h,07ah,07ah,076h,006h,07eh,07eh,07eh,07eh,07eh,0fch	; 9a68  .~~~~.zzv.~~~~~.
	defb 01fh,03fh,03fh,038h,03fh,030h,037h,030h,037h,030h,03eh,03dh,03bh,036h,02fh,01fh	; 9a78  .??8?07070>=;6/.
	defb 0fch,07eh,07eh,00eh,07eh,006h,076h,006h,076h,006h,03eh,05eh,06eh,076h,07ah,0fch	; 9a88  .~~.~.v.v.>^nvz.
	defb 01fh,03fh,03fh,038h,03fh,020h,02fh,02dh,02eh,028h,02fh,028h,02fh,02fh,02fh,01fh	; 9a98  .??8? /-.(/(///.
	defb 0fch,07eh,07eh,00eh,07eh,002h,0fah,0dah,0bah,00ah,07ah,00ah,07ah,07ah,07ah,0fch	; 9aa8  .~~.~.....z.zzz.
	defb 01fh,03fh,020h,03fh,03bh,03bh,020h,02bh,02bh,02dh,02dh,02fh,02fh,020h,03fh,01fh	; 9ab8  .? ?;; ++--// ?.
	defb 0fch,0feh,002h,0deh,0deh,0deh,002h,0dah,0dah,0dah,0bah,0bah,07ah,002h,0feh,0fch	; 9ac8  ............z...
	defb 01fh,03fh,03dh,03dh,03dh,03dh,021h,03dh,03dh,03dh,03dh,03bh,037h,02fh,03fh,01fh	; 9ad8  .?====!====;7/?.
	defb 0fch,0feh,0beh,0bah,0b6h,0aeh,09eh,0beh,0beh,0beh,0beh,0beh,0bah,0c6h,0feh,0fch	; 9ae8  ................

; ----------------------------------------------------------------------
; DATOS dibujos_sprites: Los demas sprites: el jugador, los golpes, el
;   martillo y los dados
;   0x9af8..0xa078  (1408 bytes)
DATA_dibujos_sprites:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00fh,00fh	; 9af8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,0f0h,0f0h,0f0h	; 9b08  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 9b18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b28  ................
	defb 0f0h,0f0h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b38  ................
	defb 000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 9b48  ................
	defb 000h,000h,000h,000h,003h,007h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 9b58  ................
	defb 00fh,00fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b68  ...?............
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 9b78  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b88  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b98  ................
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 9ba8  ????????????????
	defb 000h,000h,000h,0e1h,0f8h,0feh,07fh,01fh,007h,001h,000h,000h,000h,003h,007h,007h	; 9bb8  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,000h,0c0h,0e0h,0e0h	; 9bc8  ................
	defb 000h,000h,000h,0e1h,0f8h,0feh,07fh,01fh,007h,001h,000h,038h,03ch,03eh,01eh,00eh	; 9bd8  ...........8<>..
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,000h,008h,038h,078h	; 9be8  ..............8x
	defb 000h,000h,000h,0e1h,0f8h,0feh,07fh,01fh,007h,001h,000h,000h,000h,003h,007h,007h	; 9bf8  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,000h,0c0h,0e0h,0e0h	; 9c08  ................
	defb 000h,000h,000h,0e1h,0f8h,0feh,07fh,01fh,007h,001h,000h,020h,020h,030h,01ch,00eh	; 9c18  ...........  0..
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,018h,038h,078h,078h	; 9c28  .............8xx
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,000h,000h,000h,003h,007h,007h	; 9c38  ................
	defb 000h,000h,000h,087h,01fh,07fh,0feh,0f8h,0e0h,080h,000h,000h,000h,0c0h,0e0h,0e0h	; 9c48  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,000h,000h,018h,01ch,01eh,01eh	; 9c58  ................
	defb 000h,000h,000h,087h,01fh,07fh,0feh,0f8h,0e0h,080h,000h,004h,004h,00ch,038h,070h	; 9c68  ..............8p
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,000h,000h,000h,003h,007h,007h	; 9c78  ................
	defb 000h,000h,000h,087h,01fh,07fh,0feh,0f8h,0e0h,080h,000h,000h,000h,0c0h,0e0h,0e0h	; 9c88  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,000h,000h,000h,010h,01ch,01eh	; 9c98  ................
	defb 000h,000h,000h,087h,01fh,07fh,0feh,0f8h,0e0h,080h,000h,01ch,03ch,07ch,078h,070h	; 9ca8  ............<|xp
	defb 000h,000h,000h,001h,000h,000h,001h,003h,007h,00fh,01fh,03eh,07ch,07bh,077h,007h	; 9cb8  ...........>|{w.
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,000h,0c0h,0e0h,0e0h	; 9cc8  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,000h,000h,000h,003h,007h,007h	; 9cd8  ................
	defb 000h,000h,000h,080h,000h,000h,080h,0c0h,0e0h,0f0h,0f8h,07ch,03eh,0deh,0eeh,0e0h	; 9ce8  ...........|>...
	defb 000h,000h,000h,001h,003h,003h,003h,003h,003h,013h,013h,003h,001h,000h,000h,000h	; 9cf8  ................
	defb 000h,000h,000h,080h,0c0h,0c0h,0c3h,0c7h,0c7h,0c7h,0c7h,0c3h,080h,000h,000h,000h	; 9d08  ................
	defb 000h,000h,000h,001h,003h,003h,0c3h,0e3h,0e3h,0e3h,0e3h,0c3h,001h,000h,000h,000h	; 9d18  ................
	defb 000h,000h,000h,080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c8h,0c8h,0c0h,080h,000h,000h,000h	; 9d28  ................
	defb 000h,000h,000h,000h,000h,000h,001h,000h,07fh,0ffh,0ffh,07fh,000h,003h,007h,007h	; 9d38  ................
	defb 000h,000h,000h,000h,000h,000h,080h,000h,080h,0c0h,0c0h,080h,000h,0c0h,0e0h,0e0h	; 9d48  ................
	defb 000h,000h,000h,000h,000h,000h,001h,000h,001h,003h,003h,001h,000h,003h,007h,007h	; 9d58  ................
	defb 000h,000h,000h,000h,000h,000h,080h,000h,0feh,0ffh,0ffh,0feh,000h,0c0h,0e0h,0e0h	; 9d68  ................
	defb 000h,000h,000h,000h,004h,008h,001h,003h,007h,00fh,01fh,03eh,07ch,078h,030h,000h	; 9d78  ...........>|x0.
	defb 000h,000h,000h,000h,000h,000h,081h,0c1h,0c1h,081h,000h,000h,030h,070h,0f0h,0f0h	; 9d88  ............0p..
	defb 000h,000h,000h,000h,000h,000h,081h,081h,083h,081h,000h,000h,00ch,00eh,00fh,00fh	; 9d98  ................
	defb 000h,000h,000h,000h,020h,010h,080h,0c0h,0e0h,0f0h,0f8h,07ch,03eh,01eh,00ch,000h	; 9da8  .... ......|>...
	defb 000h,03fh,00fh,037h,037h,03bh,038h,037h,037h,037h,02bh,01ah,03ah,03dh,03eh,01fh	; 9db8  .?.77;8777+.:=>.
	defb 000h,0beh,0deh,0eeh,0c2h,03ch,0beh,0beh,0c6h,0b8h,05eh,0eeh,0f6h,0fah,0fch,0fch	; 9dc8  .....<....^.....
	defb 000h,012h,021h,01ah,048h,002h,050h,009h,01ch,03eh,03fh,03fh,03fh,03fh,000h,000h	; 9dd8  ..!.H.P..>????..
	defb 000h,010h,048h,00ch,0a1h,008h,0a2h,070h,0bah,0feh,0feh,0feh,0feh,0feh,000h,000h	; 9de8  ..H....p........
	defb 000h,010h,042h,000h,00bh,011h,00ch,01eh,03fh,03fh,03fh,000h,000h,000h,000h,000h	; 9df8  ..B.....???.....
	defb 000h,080h,004h,010h,042h,028h,001h,044h,0dch,0beh,07fh,000h,000h,000h,000h,000h	; 9e08  ....B(.D........
	defb 000h,050h,004h,011h,020h,004h,051h,070h,05ah,000h,000h,000h,000h,000h,080h,000h	; 9e18  .P.. .QpZ.......
	defb 000h,080h,024h,000h,041h,014h,080h,096h,063h,000h,000h,000h,000h,000h,000h,000h	; 9e28  ..$.A...c.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,00fh,003h,001h	; 9e38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0f8h,0e0h,0c0h	; 9e48  ................
	defb 07fh,00fh,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e58  ................
	defb 0ffh,0f8h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e68  ................
	defb 000h,000h,000h,000h,01fh,03fh,03fh,03fh,01fh,001h,001h,001h,001h,001h,001h,000h	; 9e78  .....???........
	defb 000h,000h,000h,000h,0f8h,0fch,0fch,0fch,0f8h,080h,080h,080h,080h,080h,080h,000h	; 9e88  ................
	defb 000h,000h,003h,007h,007h,007h,003h,001h,003h,007h,00eh,01ch,008h,000h,000h,000h	; 9e98  ................
	defb 000h,000h,080h,0c0h,0e0h,0f0h,0f8h,0fch,0fch,07ch,038h,000h,000h,000h,000h,000h	; 9ea8  .........|8.....
	defb 000h,000h,000h,001h,001h,001h,001h,07fh,07fh,001h,001h,001h,001h,000h,000h,000h	; 9eb8  ................
	defb 000h,000h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,000h,000h	; 9ec8  ................
	defb 000h,000h,000h,008h,01ch,00eh,007h,003h,001h,003h,007h,007h,007h,003h,000h,000h	; 9ed8  ................
	defb 000h,000h,000h,000h,000h,038h,07ch,0fch,0fch,0f8h,0f0h,0e0h,0c0h,080h,000h,000h	; 9ee8  .....8|.........
	defb 000h,001h,001h,001h,001h,001h,001h,01fh,03fh,03fh,03fh,01fh,000h,000h,000h,000h	; 9ef8  ........???.....
	defb 000h,080h,080h,080h,080h,080h,080h,0f8h,0fch,0fch,0fch,0f8h,000h,000h,000h,000h	; 9f08  ................
	defb 000h,000h,000h,000h,000h,01ch,03eh,03fh,03fh,01fh,00fh,007h,003h,001h,000h,000h	; 9f18  ......>??.......
	defb 000h,000h,000h,010h,038h,070h,0e0h,0c0h,080h,0c0h,0e0h,0e0h,0e0h,0c0h,000h,000h	; 9f28  ....8p..........
	defb 000h,000h,007h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,007h,000h,000h	; 9f38  ................
	defb 000h,000h,000h,080h,080h,080h,080h,0feh,0feh,080h,080h,080h,080h,000h,000h,000h	; 9f48  ................
	defb 000h,000h,001h,003h,007h,00fh,01fh,03fh,03fh,03eh,01ch,000h,000h,000h,000h,000h	; 9f58  .......??>......
	defb 000h,000h,0c0h,0e0h,0e0h,0e0h,0c0h,080h,0c0h,0e0h,070h,038h,010h,000h,000h,000h	; 9f68  ..........p8....
	defb 001h,003h,003h,003h,003h,003h,003h,002h,002h,003h,003h,003h,003h,003h,003h,001h	; 9f78  ................
	defb 080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,040h,040h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h	; 9f88  .......@@.......
	defb 000h,000h,000h,000h,000h,000h,001h,002h,006h,00fh,01fh,03eh,03ch,038h,000h,000h	; 9f98  ...........><8..
	defb 000h,000h,01ch,03ch,07ch,0f8h,0f0h,060h,040h,080h,000h,000h,000h,000h,000h,000h	; 9fa8  ...<|..`@.......
	defb 000h,000h,000h,000h,000h,000h,07fh,0feh,0feh,07fh,000h,000h,000h,000h,000h,000h	; 9fb8  ................
	defb 000h,000h,000h,000h,000h,000h,0feh,07fh,07fh,0feh,000h,000h,000h,000h,000h,000h	; 9fc8  ................
	defb 000h,000h,038h,03ch,03eh,01fh,00fh,006h,002h,001h,000h,000h,000h,000h,000h,000h	; 9fd8  ..8<>...........
	defb 000h,000h,000h,000h,000h,000h,080h,040h,060h,0f0h,0f8h,07ch,03ch,01ch,000h,000h	; 9fe8  .......@`..|<...
	defb 000h,000h,01fh,03fh,03fh,03fh,03eh,03ch,03ch,03eh,03fh,03fh,03fh,01fh,000h,000h	; 9ff8  ...???><<>???...
	defb 000h,000h,0f8h,0fch,0fch,0fch,07ch,03ch,03ch,07ch,0fch,0fch,0fch,0f8h,000h,000h	; a008  ......|<<|......
	defb 000h,00eh,00fh,01fh,01fh,01fh,03eh,03ch,03ch,07eh,07fh,07fh,01fh,003h,000h,000h	; a018  ......><<~......
	defb 000h,000h,0c0h,0f8h,0feh,0feh,07eh,03ch,03ch,07ch,0f8h,0f8h,0f8h,0f0h,070h,000h	; a028  ......~<<|....p.
	defb 001h,003h,007h,00fh,01fh,03fh,07eh,0fch,0fch,07eh,03fh,01fh,00fh,007h,003h,001h	; a038  .....?~..~?.....
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,07eh,03fh,03fh,07eh,0fch,0f8h,0f0h,0e0h,0c0h,080h	; a048  ......~??~......
	defb 000h,000h,003h,01fh,07fh,07fh,07eh,03ch,03ch,03eh,01fh,01fh,01fh,00fh,00eh,000h	; a058  ......~<<>......
	defb 000h,070h,0f0h,0f8h,0f8h,0f8h,07ch,03ch,03ch,07eh,0feh,0feh,0f8h,0c0h,000h,000h	; a068  .p....|<<~......

; ----------------------------------------------------------------------
; DATOS pantalla_del_juego: La pantalla: columna, fila y caracteres
;   0xa078..0xa1bf  (327 bytes)
DATA_pantalla_del_juego:
	defb 000h,000h,0a0h,0a0h,0bah,0bbh,0bch,0bdh,0beh,0bfh,0b1h,0a0h,0a3h,0a4h,0c4h,0c6h	; a078  ................
	defb 0a3h,0a4h,0c0h,0c2h,0a0h,0aeh,0a3h,0a4h,0a0h,0bah,0bbh,0bch,0bdh,0beh,0bfh,0b2h	; a088  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0a0h,0a3h,0a4h,0c5h,0c7h	; a098  ................
	defb 0a3h,0a4h,0c1h,0c3h,0a0h,0afh,0a3h,0a4h,0a0h,0a0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; a0a8  ................
	defb 0a0h,0a0h,0a0h,0a0h,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; a0b8  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; a0c8  ................
	defb 0a0h,0a0h,0ffh,000h,011h,0a0h,0c9h,0a1h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h	; a0d8  ................
	defb 0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h	; a0e8  ................
	defb 0d0h,0d0h,0a2h,0c9h,0a0h,0a0h,0a8h,000h,002h,004h,006h,008h,00ah,00ch,00eh,010h	; a0f8  ................
	defb 012h,014h,016h,018h,01ah,01ch,01eh,020h,022h,024h,026h,028h,02ah,02ch,02eh,030h	; a108  ....... "$&(*,.0
	defb 032h,034h,036h,0aah,0a0h,0a0h,0a9h,001h,003h,005h,007h,009h,00bh,00dh,00fh,011h	; a118  246.............
	defb 013h,015h,017h,019h,01bh,01dh,01fh,021h,023h,025h,027h,029h,02bh,02dh,02fh,031h	; a128  .......!#%')+-/1
	defb 033h,035h,037h,0abh,0a0h,0a0h,0a0h,0d1h,06ch,06eh,070h,072h,074h,076h,078h,07ah	; a138  357.....lnprtvxz
	defb 07ch,07eh,080h,082h,084h,086h,088h,08ah,08ch,08eh,090h,092h,094h,096h,098h,09ah	; a148  |~..............
	defb 09ch,09eh,0d1h,0ach,0a0h,0a0h,0a0h,0a0h,06dh,06fh,071h,073h,075h,077h,079h,07bh	; a158  ........moqsuwy{
	defb 07dh,07fh,081h,083h,085h,087h,089h,08bh,08dh,08fh,091h,093h,095h,097h,099h,09bh	; a168  }...............
	defb 09dh,09fh,0a0h,0adh,0a0h,0a0h,0a0h,0a0h,038h,03ah,03ch,03eh,040h,042h,044h,046h	; a178  ........8:<>@BDF
	defb 048h,04ah,04ch,04eh,050h,052h,054h,056h,058h,05ah,05ch,05eh,060h,062h,064h,066h	; a188  HJLNPRTVXZ\^`bdf
	defb 068h,06ah,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,039h,03bh,03dh,03fh,041h,043h,045h,047h	; a198  hj......9;=?ACEG
	defb 049h,04bh,04dh,04fh,051h,053h,055h,057h,059h,05bh,05dh,05fh,061h,063h,065h,067h	; a1a8  IKMOQSUWY[]_aceg
	defb 069h,06bh,0a0h,0a0h,0a0h,0ffh,0ffh	; a1b8

; ----------------------------------------------------------------------
; DATOS sprites_fijos: Ocho sprites que no se mueven: linea, columna, dibujo y
;   color
;   0xa1bf..0xa1df  (32 bytes)
DATA_sprites_fijos:
	defb 07bh,004h,044h,009h,07bh,0ech,044h,009h,08fh,010h,048h,005h,08fh,0ech,048h,005h	; a1bf  {.D.{.D...H...H.
	defb 09fh,010h,04ch,005h,09fh,0e0h,050h,005h,0afh,016h,054h,005h,0afh,0dah,058h,005h	; a1cf  ..L...P...T...X.

; ----------------------------------------------------------------------
; DATOS caracteres_del_juego: Los caracteres: el mueble, las letras y las
;   cifras
;   0xa1df..0xa36f  (400 bytes)
DATA_caracteres_del_juego:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f8h,0f0h,0f0h	; a1df  ................
	defb 0ffh,0ffh,0ffh,0ffh,03fh,01fh,00fh,00fh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; a1ef  ....?...........
	defb 003h,003h,003h,003h,003h,003h,003h,003h,000h,000h,000h,000h,000h,000h,000h,000h	; a1ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a20f  ................
	defb 0ffh,081h,0bdh,0bdh,0bdh,0bdh,081h,0ffh,0ffh,09fh,0fdh,0fdh,0fbh,0f7h,08fh,0ffh	; a21f  ................
	defb 0bdh,0d7h,001h,0d7h,055h,0d7h,001h,0ffh,0ffh,0f5h,0fah,0cfh,0b7h,07bh,0fdh,0ffh	; a22f  ....U........{..
	defb 0ffh,0ddh,006h,0dbh,0dbh,0bbh,0b7h,0ffh,0dfh,0efh,083h,0f7h,0efh,0cfh,0afh,073h	; a23f  ...............s
	defb 0ddh,0deh,0dbh,0cdh,0d7h,0dbh,0dfh,0dfh,0ffh,0c3h,0ffh,081h,0fdh,0fbh,0f7h,0cfh	; a24f  ................
	defb 000h,03ch,066h,066h,066h,066h,066h,03ch,000h,018h,038h,018h,018h,018h,018h,03ch	; a25f  .<fffff<..8....<
	defb 000h,03ch,066h,006h,00ch,018h,030h,07eh,000h,03ch,066h,006h,00ch,006h,066h,03ch	; a26f  .<f...0~.<f...f<
	defb 000h,060h,06ch,06ch,07eh,00ch,00ch,00ch,000h,07eh,060h,07ch,006h,006h,066h,03ch	; a27f  .`ll~....~`|..f<
	defb 000h,03ch,066h,060h,07ch,066h,066h,03ch,000h,03eh,066h,006h,00ch,018h,018h,018h	; a28f  .<f`|ff<.>f.....
	defb 000h,03ch,066h,066h,03ch,066h,066h,03ch,000h,03ch,066h,066h,03eh,006h,066h,03ch	; a29f  .<ff<ff<.<ff>.f<
	defb 000h,07ch,066h,066h,07ch,060h,060h,060h,000h,060h,060h,060h,060h,060h,060h,07eh	; a2af  .|ff|```.``````~
	defb 000h,018h,03ch,024h,066h,07eh,066h,066h,000h,066h,066h,03ch,018h,018h,018h,018h	; a2bf  ..<$f~ff.ff<....
	defb 000h,07eh,060h,060h,07eh,060h,060h,07eh,000h,07ch,066h,066h,07ch,078h,06ch,066h	; a2cf  .~``~``~.|ff|xlf
	defb 000h,000h,07fh,040h,040h,05fh,001h,002h,00ch,031h,002h,00ch,030h,001h,006h,018h	; a2df  ...@@_...1..0...
	defb 080h,080h,0ffh,001h,001h,0fdh,000h,080h,0c4h,044h,028h,070h,0a8h,024h,023h,0c0h	; a2ef  .........D(p.$#.
	defb 010h,010h,010h,010h,07ch,010h,010h,013h,010h,014h,019h,032h,044h,000h,001h,000h	; a2ff  ....|......2D...
	defb 000h,0feh,082h,0feh,082h,0feh,000h,0ffh,080h,080h,0ffh,025h,045h,089h,011h,026h	; a30f  ...........%E..&
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; a31f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,08fh,08fh,08fh,0ffh,0ffh	; a32f  ................
	defb 0ffh,0ffh,088h,088h,088h,088h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; a33f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a34f  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a35f  ................

; ----------------------------------------------------------------------
; DATOS colores_del_juego: Los colores, de ocho en ocho caracteres
;   0xa36f..0xa38f  (32 bytes)
DATA_colores_del_juego:
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; a36f  ................
	defb 0f1h,0f1h,0f1h,0f1h,051h,051h,015h,015h,015h,05bh,0d1h,08bh,08bh,06bh,06bh,06bh	; a37f  ....QQ...[...kkk

; ----------------------------------------------------------------------
; DATOS dibujos_del_jugador: Seis posturas de 16 x 16
;   0xa38f..0xa44f  (192 bytes)
DATA_dibujos_del_jugador:
	defb 003h,00fh,01eh,01eh,03eh,03fh,03fh,03fh,03fh,03fh,03fh,01fh,01fh,00fh,003h,000h	; a38f  ....>??????.....
	defb 0c0h,0f0h,078h,078h,07ch,0fch,0fch,0fch,0fch,0fch,0fch,0f8h,0f8h,0f0h,0c0h,000h	; a39f  ..xx|...........
	defb 000h,000h,000h,000h,007h,01eh,03eh,07eh,07fh,07fh,07fh,07fh,07fh,03fh,01fh,007h	; a3af  ......>~.....?..
	defb 000h,000h,000h,000h,0e0h,078h,07ch,07eh,0feh,0feh,0feh,0feh,0feh,0fch,0f8h,0e0h	; a3bf  .....x|~........
	defb 000h,00fh,01fh,03fh,073h,073h,07fh,07fh,07fh,07fh,03fh,01fh,00fh,007h,003h,000h	; a3cf  ...?ss....?.....
	defb 000h,0c0h,0e0h,0f0h,0f8h,0fch,0feh,0feh,0feh,0feh,0feh,0feh,0fch,0f8h,0f0h,000h	; a3df  ................
	defb 000h,003h,007h,00fh,01fh,03fh,07fh,07fh,07fh,07fh,07fh,07fh,03fh,01fh,00fh,000h	; a3ef  .....?......?...
	defb 000h,0f0h,0f8h,0fch,0ceh,0ceh,0feh,0feh,0feh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,000h	; a3ff  ................
	defb 000h,000h,000h,000h,00fh,03fh,07fh,07fh,0ffh,0c7h,0c7h,0ffh,07fh,07fh,03fh,00fh	; a40f  .....?........?.
	defb 000h,000h,000h,000h,0e0h,0f8h,0fch,0fch,0feh,0feh,0feh,0feh,0fch,0fch,0f8h,0e0h	; a41f  ................
	defb 000h,000h,000h,000h,007h,01fh,03fh,03fh,07fh,07fh,07fh,07fh,03fh,03fh,01fh,007h	; a42f  ......??....??..
	defb 000h,000h,000h,000h,0f0h,0fch,0feh,0feh,0ffh,0e3h,0e3h,0ffh,0feh,0feh,0fch,0f0h	; a43f  ................

; ----------------------------------------------------------------------
; DATOS letrero_player_1: Primer trozo de "PLAYER"
;   0xa44f..0xa48f  (64 bytes)
DATA_letrero_player_1:
	defb 000h,01fh,008h,008h,008h,008h,008h,00fh,008h,008h,008h,008h,008h,01ch,000h,000h	; a44f  ................
	defb 000h,0e0h,018h,004h,004h,004h,018h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; a45f  ................
	defb 000h,01ch,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,01fh,000h,000h	; a46f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,004h,0fch,000h,000h	; a47f  ................

; ----------------------------------------------------------------------
; DATOS letreros_gordos: Las letras de "PLAYER" y "GAME OVER"
;   0xa48f..0xa5b7  (296 bytes)
DATA_letreros_gordos:
	defb 000h,000h,000h,001h,001h,002h,002h,004h,004h,00fh,008h,010h,010h,038h,000h,000h	; a48f  .............8..
	defb 000h,080h,080h,040h,040h,020h,020h,010h,010h,0f8h,008h,004h,004h,00eh,000h,000h	; a49f  ...@@  .........
	defb 000h,038h,010h,008h,004h,004h,002h,001h,000h,000h,000h,000h,000h,001h,000h,000h	; a4af  .8..............
	defb 000h,00eh,004h,008h,010h,010h,020h,040h,080h,080h,080h,080h,080h,0c0h,000h,000h	; a4bf  ...... @........
	defb 000h,01fh,008h,008h,008h,008h,008h,00fh,008h,008h,008h,008h,008h,01fh,000h,000h	; a4cf  ................
	defb 000h,0f8h,008h,008h,000h,000h,020h,0e0h,020h,000h,000h,008h,008h,0f8h,000h,000h	; a4df  ...... . .......
	defb 000h,01fh,008h,008h,008h,008h,008h,00fh,008h,008h,008h,008h,008h,01ch,000h,000h	; a4ef  ................
	defb 000h,0e0h,018h,004h,004h,004h,018h,0e0h,080h,040h,020h,010h,008h,006h,000h,000h	; a4ff  .........@ .....
	defb 090h,088h,088h,084h,084h,082h,080h,000h,000h,01fh,008h,008h,008h,008h,008h,00fh	; a50f  ................
	defb 008h,008h,008h,008h,008h,01fh,000h,000h,000h,0f8h,008h,008h,000h,000h,020h,0e0h	; a51f  .............. .
	defb 020h,000h,000h,008h,008h,0f8h,000h,000h,000h,070h,028h,028h,024h,024h,024h,022h	; a52f   ........p(($$$"
	defb 022h,021h,021h,020h,020h,070h,000h,000h,000h,007h,00ah,00ah,012h,012h,012h,022h	; a53f  "!!  p........."
	defb 022h,042h,042h,082h,082h,007h,000h,000h,000h,003h,00ch,010h,010h,020h,020h,020h	; a54f  "BB..........   
	defb 020h,020h,010h,010h,00ch,003h,000h,000h,000h,0e0h,018h,004h,004h,002h,002h,002h	; a55f    ..............
	defb 002h,002h,004h,004h,018h,0e0h,000h,000h,000h,038h,010h,010h,008h,008h,004h,004h	; a56f  .........8......
	defb 002h,002h,001h,001h,000h,000h,000h,000h,000h,00eh,004h,004h,008h,008h,010h,010h	; a57f  ................
	defb 020h,020h,040h,040h,080h,080h,000h,000h,000h,001h,006h,008h,008h,010h,010h,010h	; a58f    @@............
	defb 010h,010h,008h,008h,006h,001h,000h,000h,000h,0e0h,010h,008h,000h,000h,000h,000h	; a59f  ................
	defb 07ch,008h,008h,008h,038h,0c8h,000h,000h	; a5af  |...8...

; ----------------------------------------------------------------------
; DATOS letrero_ryukyoku: "流局": se acabo el muro
;   0xa5b7..0xa5f7  (64 bytes)
DATA_letrero_ryukyoku:
	defb 020h,010h,00bh,000h,040h,020h,010h,003h,000h,009h,009h,011h,011h,021h,022h,044h	; a5b7   ...@ .......!"D
	defb 020h,020h,0ffh,040h,044h,082h,08dh,0f1h,000h,024h,024h,024h,025h,025h,025h,007h	; a5c7    .@D....$$$%%%.
	defb 000h,01fh,010h,010h,01fh,010h,010h,01fh,010h,010h,013h,012h,022h,023h,020h,040h	; a5d7  ............"# @
	defb 000h,0fch,004h,004h,0fch,000h,000h,0ffh,001h,001h,0f1h,011h,011h,0f1h,002h,01ch	; a5e7  ................

; ======================================================================
; CODIGO 0xa5f7..0xac61  (1642 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CUANTO VALE LA MANO =====
; ----------------------------------------------------------------------
ordena:		; B fichas desde IX, de menor a mayor
	push hl			;a5f7
	push ix		;a5f8   ; el principio de la mano
	dec b			;a5fa
L_A5FB:
	push bc			;a5fb
	push ix		;a5fc   ; el principio de la mano
	pop hl			;a5fe
	inc hl			;a5ff
	ld a,(ix+000h)		;a600   ; la primera del grupo
L_A603:
	cp (hl)			;a603
	jr c,L_A60C		;a604
	ld c,(hl)			;a606
	ld (hl),a			;a607   ; las cambia
	ld (ix+000h),c		;a608   ; la primera del grupo
	ld a,c			;a60b
L_A60C:
	inc hl			;a60c
	djnz L_A603		;a60d   ; con todas las que siguen
	inc ix		;a60f
	pop bc			;a611
	djnz L_A5FB		;a612   ; y la siguiente
	pop ix		;a614   ; otra vez desde el principio
	pop hl			;a616
	ret			;a617
busca_parejas:		; Por cada pareja, una copia de la mano con la pareja delante y las otras doce detras
	ld hl,0ea40h		;a618   ; las copias de la mano: siete de catorce fichas
	ld de,0ea41h		;a61b   ; las copias de la mano
	ld (hl),02ah		;a61e   ; "*": vacio
	ld bc,00062h		;a620
	ldir		;a623
	ld hl,0ea40h		;a625   ; las copias de la mano: siete de catorce fichas
	ld ix,0e3f1h		;a628   ; las catorce fichas de la mano
	ld b,00dh		;a62c   ; trece
L_A62E:
	ld a,(ix+000h)		;a62e   ; la primera del grupo
	cp (ix+001h)		;a631   ; la segunda
	push af			;a634
	call z,copia_con_la_pareja		;a635
	pop af			;a638
	inc ix		;a639
	dec b			;a63b
	jr z,L_A647		;a63c   ; se acabaron
	cp (ix+001h)		;a63e   ; de tres iguales no saca dos parejas
	jr nz,L_A62E		;a641
	inc ix		;a643
	djnz L_A62E		;a645
L_A647:
	ret			;a647
copia_con_la_pareja:
	push bc			;a648
	ld a,(ix+000h)		;a649   ; la primera del grupo
	ld (hl),a			;a64c   ; la pareja, delante
	inc hl			;a64d
	ld a,(ix+001h)		;a64e   ; la segunda
	ld (hl),a			;a651
	inc hl			;a652
	ld c,b			;a653
	ld b,000h		;a654
	push bc			;a656
	ex de,hl			;a657
	ld a,00dh		;a658
	sub c			;a65a   ; cuantas hay delante
	jr z,L_A666		;a65b   ; ninguna
	ld c,a			;a65d
	push ix		;a65e   ; el principio de la mano
	pop hl			;a660
	and a			;a661
	sbc hl,bc		;a662
	ldir		;a664   ; las de delante
L_A666:
	pop bc			;a666
	dec c			;a667
	jr z,L_A671		;a668   ; ninguna detras
	push ix		;a66a   ; el principio de la mano
	pop hl			;a66c
	inc hl			;a66d
	inc hl			;a66e   ; se salta la pareja
	ldir		;a66f   ; y las de detras
L_A671:
	ex de,hl			;a671
	pop bc			;a672
	inc ix		;a673
	dec b			;a675
	ret nz			;a676
	inc b			;a677   ; se salta la otra de la pareja
	ret			;a678
cuenta_la_mano:		; Devuelve en A lo que vale, o cero
	ld hl,0ea10h		;a679   ; lo que da cada pareja: cuatro bytes de jugadas y lo que vale
	ld de,0ea11h		;a67c   ; lo que da cada pareja: cuatro bytes de jugadas y lo que vale
	ld (hl),000h		;a67f   ; lo que da cada pareja: cuatro bytes de jugadas y lo que vale
	ld bc,00022h		;a681
	ldir		;a684
	ld ix,0e3f1h		;a686   ; las catorce fichas de la mano
	ld b,00eh		;a68a
	call ordena		;a68c   ; ordena las fichas
	ld a,(ix+00dh)		;a68f   ; la ultima
	cp 022h		;a692
	jp nc,a_mostrarlo		;a694   ; falta alguna
	call busca_parejas		;a697
	ld b,007h		;a69a
	ld ix,0ea42h		;a69c   ; las copias de la mano, detras de la pareja
	ld iy,0ea10h		;a6a0   ; cinco bytes por pareja: cuatro de jugadas y lo que vale
una_pareja:
	ld a,(ix-002h)		;a6a4   ; la pareja
	cp 02ah		;a6a7
	jr z,a_mostrarlo		;a6a9   ; ya no hay mas
	push bc			;a6ab
	call con_trios		;a6ac   ; con trios
	ld a,(iy+004h)		;a6af   ; lo que vale
	cp 000h		;a6b2
	jr nz,y_lo_que_se_suma		;a6b4
	call con_escaleras		;a6b6   ; con escaleras y trios
	ld a,(iy+004h)		;a6b9   ; lo que vale
	cp 000h		;a6bc
	jr nz,y_lo_que_se_suma		;a6be
	call trece_huerfanos_o_nada		;a6c0   ; o los trece huerfanos
	jr L_A6C8		;a6c3
y_lo_que_se_suma:
	call lo_que_vale_con_cualquier_mano		;a6c5
L_A6C8:
	ld bc,0000eh		;a6c8   ; la copia siguiente
	add ix,bc		;a6cb
	ld bc,00005h		;a6cd
	add iy,bc		;a6d0
	pop bc			;a6d2
	djnz una_pareja		;a6d3
a_mostrarlo:
	call pantalla_de_puntos_nueva		;a6d5
	ret			;a6d8
con_trios:
	dec b			;a6d9
	jr nz,cuatro_trios		;a6da
	inc (iy+004h)		;a6dc   ; la septima pareja: siete parejas, 3
	inc (iy+004h)		;a6df   ; lo que vale
	inc (iy+004h)		;a6e2   ; lo que vale
	set 2,(iy+001h)		;a6e5   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	push ix		;a6e9   ; el principio de la mano
	jp todo_honores		;a6eb   ; las siete parejas solo pueden sumar honores o extremos
cuatro_trios:
	ld c,004h		;a6ee
L_A6F0:
	ld b,004h		;a6f0
	push ix		;a6f2   ; el principio de la mano
L_A6F4:
	ld a,(ix+000h)		;a6f4   ; la primera del grupo
	bit 7,a		;a6f7
	jr nz,tres_trios_y_escalera		;a6f9   ; ya no quedan sin marcar
	cp (ix+001h)		;a6fb   ; la segunda
	jr nz,L_A705		;a6fe
	cp (ix+002h)		;a700   ; la tercera
	jr z,un_trio		;a703
L_A705:
	inc ix		;a705
	djnz L_A6F4		;a707
	jp quita_las_marcas		;a709
un_trio:
	set 7,(ix+000h)		;a70c   ; la primera del grupo
	set 7,(ix+001h)		;a710   ; la segunda
	set 7,(ix+002h)		;a714   ; la tercera
	pop ix		;a718   ; otra vez desde el principio
	dec c			;a71a
	jr z,son_cuatro_trios		;a71b   ; los cuatro
	push bc			;a71d
	ld b,00ch		;a71e   ; las doce que quedan
	call ordena		;a720   ; los marcados, al final
	pop bc			;a723
	jr L_A6F0		;a724
tres_trios_y_escalera:
	ld a,c			;a726
	cp 002h		;a727
	jp nc,quita_las_marcas		;a729   ; no llega a tres trios
	pop ix		;a72c   ; otra vez desde el principio
	push ix		;a72e   ; el principio de la mano
	ld a,(ix+000h)		;a730   ; la primera del grupo
	call numero_de_su_palo		;a733   ; el numero de la ficha dentro de su palo, de 0 a 8
	cp 007h		;a736   ; ¿puede empezar una escalera?
	jp nc,quita_las_marcas		;a738
	ld a,(ix+000h)		;a73b   ; la primera del grupo
	inc a			;a73e
	cp (ix+001h)		;a73f   ; la segunda
	jp nz,quita_las_marcas		;a742
	inc a			;a745
	cp (ix+002h)		;a746   ; la tercera
	jp nz,quita_las_marcas		;a749   ; las tres que quedan no son escalera: nada
	pop ix		;a74c   ; otra vez desde el principio
	ld a,(ix+000h)		;a74e   ; la primera del grupo
	call numero_de_su_palo		;a751   ; el numero de la ficha dentro de su palo, de 0 a 8
	cp 007h		;a754   ; ¿puede empezar una escalera?
	jp nc,quita_las_marcas		;a756
	set 6,(ix+000h)		;a759   ; la primera del grupo
	set 6,(ix+001h)		;a75d   ; la segunda
	set 6,(ix+002h)		;a761   ; la tercera
	inc (iy+004h)		;a765   ; lo que vale
	inc (iy+004h)		;a768   ; tres trios sin robar, 2
	set 5,(iy+002h)		;a76b   ; trio en tres palos, tres seguidos, tres trios, dos dragones, extremos con honores, extremos, escaleras, sin extremos
	jr jugadas_de_trios		;a76f
son_cuatro_trios:
	ld a,(iy+004h)		;a771   ; lo que vale
	add a,00ah		;a774   ; cuatro trios, 10
	ld (iy+004h),a		;a776   ; lo que vale
	set 7,(iy+001h)		;a779   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
jugadas_de_trios:
	inc (iy+004h)		;a77d   ; por no robar, 1
	push ix		;a780   ; el principio de la mano
	ld b,00ch		;a782   ; las doce que quedan
	call ordena		;a784   ; ordena las fichas
	ld b,002h		;a787
	bit 7,(ix+000h)		;a789   ; la primera del grupo
	jr nz,tres_seguidos		;a78d
busca_tres_seguidos:
	dec b			;a78f
	jp z,mismo_trio_en_los_tres_palos		;a790
	inc ix		;a793
	inc ix		;a795
	inc ix		;a797
tres_seguidos:
	ld a,(ix+000h)		;a799   ; la primera del grupo
	inc a			;a79c
	cp (ix+003h)		;a79d   ; la primera del grupo siguiente
	jr nz,busca_tres_seguidos		;a7a0
	inc a			;a7a2
	cp (ix+006h)		;a7a3   ; la primera del tercero
	jp nz,mismo_trio_en_los_tres_palos		;a7a6
	ld a,(ix+000h)		;a7a9   ; la primera del grupo
	res 7,a		;a7ac
	cp 019h		;a7ae
	jp nc,tres_dragones		;a7b0
del_mismo_palo:
	sub 009h		;a7b3
	jr nc,del_mismo_palo		;a7b5
	add a,009h		;a7b7
	cp 007h		;a7b9   ; ¿puede empezar una escalera?
	jp nc,tres_dragones		;a7bb   ; pasa de un palo a otro
	inc (iy+004h)		;a7be   ; lo que vale
	inc (iy+004h)		;a7c1   ; tres trios seguidos, 2
	set 6,(iy+002h)		;a7c4   ; trio en tres palos, tres seguidos, tres trios, dos dragones, extremos con honores, extremos, escaleras, sin extremos
	bit 7,(iy+001h)		;a7c8   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr nz,mismo_trio_en_los_tres_palos		;a7cc   ; con cuatro trios, se queda asi
	pop ix		;a7ce   ; otra vez desde el principio
	push ix		;a7d0   ; el principio de la mano
	ld a,(ix-001h)		;a7d2   ; la pareja
	call numero_de_su_palo		;a7d5   ; la pareja tiene que ser de 1 a 9
	jr z,L_A7E0		;a7d8
	cp 008h		;a7da   ; ¿un nueve?
	jr c,mismo_trio_en_los_tres_palos		;a7dc
	ld b,002h		;a7de
L_A7E0:
	ld a,(ix+000h)		;a7e0   ; la primera del grupo
	call numero_de_su_palo		;a7e3   ; el numero de la ficha dentro de su palo, de 0 a 8
	jr z,son_tres_escaleras		;a7e6
	cp 006h		;a7e8
	jr nz,mismo_trio_en_los_tres_palos		;a7ea
	dec b			;a7ec
	jr z,son_tres_escaleras		;a7ed
	inc ix		;a7ef
	inc ix		;a7f1
	inc ix		;a7f3
	jr L_A7E0		;a7f5
son_tres_escaleras:		; Tambien valen como tres escaleras iguales, y le conviene mas
	ld a,(ix+000h)		;a7f7   ; la primera del grupo
	and 03fh		;a7fa   ; sin las marcas
	set 6,a		;a7fc
	ld b,003h		;a7fe
L_A800:
	ld (ix+000h),a		;a800   ; la primera del grupo
	ld (ix+003h),a		;a803   ; la primera del grupo siguiente
	ld (ix+006h),a		;a806   ; la primera del tercero
	inc ix		;a809
	inc a			;a80b
	djnz L_A800		;a80c
	dec (iy+004h)		;a80e   ; lo que vale
	res 5,(iy+002h)		;a811   ; ya no son tres trios
	set 1,(iy+002h)		;a815   ; sino cuatro escaleras
mismo_trio_en_los_tres_palos:
	pop ix		;a819   ; otra vez desde el principio
	push ix		;a81b   ; el principio de la mano
	ld b,002h		;a81d
	ld c,002h		;a81f
L_A821:
	bit 7,(ix+000h)		;a821   ; la primera del grupo
	jr z,L_A82E		;a825
	ld a,(ix+000h)		;a827   ; la primera del grupo
	cp 089h		;a82a   ; de caracteres
	jr c,L_A836		;a82c
L_A82E:
	call grupo_siguiente		;a82e   ; al grupo siguiente
	jr z,tres_dragones		;a831
	dec c			;a833
	jr L_A821		;a834
L_A836:
	add a,009h		;a836   ; la misma, en circulos
L_A838:
	cp (ix+003h)		;a838   ; la primera del grupo siguiente
	jr z,L_A84E		;a83b
	call grupo_siguiente		;a83d   ; al grupo siguiente
	jr nz,L_A838		;a840
	dec ix		;a842
	dec ix		;a844
	dec ix		;a846
	inc b			;a848
	dec c			;a849
	jr z,tres_dragones		;a84a
	jr L_A821		;a84c
L_A84E:
	add a,009h		;a84e   ; y en bambues
L_A850:
	cp (ix+006h)		;a850   ; la primera del tercero
	jr z,trios_de_tres_palos		;a853
	call grupo_siguiente		;a855   ; al grupo siguiente
	jr z,tres_dragones		;a858
	jr L_A850		;a85a
trios_de_tres_palos:
	inc (iy+004h)		;a85c   ; lo que vale
	inc (iy+004h)		;a85f   ; 2
	set 7,(iy+002h)		;a862   ; trio en tres palos, tres seguidos, tres trios, dos dragones, extremos con honores, extremos, escaleras, sin extremos
tres_dragones:
	pop ix		;a866   ; otra vez desde el principio
	push ix		;a868   ; el principio de la mano
	ld b,002h		;a86a
	bit 7,(ix+000h)		;a86c   ; la primera del grupo
	jr nz,L_A87B		;a870
L_A872:
	dec b			;a872
	jr z,solo_con_cuatro_trios		;a873
	inc ix		;a875
	inc ix		;a877
	inc ix		;a879
L_A87B:
	ld a,(ix+000h)		;a87b   ; la primera del grupo
	cp 09bh		;a87e
	jr nz,L_A872		;a880
	inc a			;a882
	cp (ix+003h)		;a883   ; la primera del grupo siguiente
	jr nz,solo_con_cuatro_trios		;a886
	inc a			;a888
	cp (ix+006h)		;a889   ; la primera del tercero
	jr nz,solo_con_cuatro_trios		;a88c
	ld a,(iy+004h)		;a88e   ; lo que vale
	add a,00ah		;a891   ; los tres dragones, 10
	ld (iy+004h),a		;a893   ; lo que vale
	set 7,(iy+000h)		;a896   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
solo_con_cuatro_trios:
	bit 7,(iy+001h)		;a89a   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jp z,quita_las_marcas		;a89e
todo_honores:
	pop ix		;a8a1   ; otra vez desde el principio
	push ix		;a8a3   ; el principio de la mano
	ld a,(ix+000h)		;a8a5   ; la primera del grupo
	and 03fh		;a8a8   ; sin las marcas
	cp 01bh		;a8aa   ; ¿un honor?
	jr c,todo_unos_y_nueves		;a8ac
	ld a,(ix-002h)		;a8ae   ; la pareja
	cp 01bh		;a8b1   ; ¿un honor?
	jr c,todo_unos_y_nueves		;a8b3
	ld a,(iy+004h)		;a8b5   ; lo que vale
	add a,00ah		;a8b8   ; todo honores, 10
	ld (iy+004h),a		;a8ba   ; lo que vale
	set 5,(iy+000h)		;a8bd   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
	jp quita_las_marcas		;a8c1
todo_unos_y_nueves:
	pop ix		;a8c4   ; otra vez desde el principio
	push ix		;a8c6   ; el principio de la mano
	dec ix		;a8c8
	ld c,000h		;a8ca
	ld b,00dh		;a8cc   ; trece
L_A8CE:
	ld a,(ix+000h)		;a8ce   ; la primera del grupo
	call numero_de_su_palo		;a8d1   ; el numero de la ficha dentro de su palo, de 0 a 8
	jr z,L_A8DE		;a8d4
	cp 008h		;a8d6   ; ¿un nueve?
	jr z,L_A8DE		;a8d8
	jp c,quita_las_marcas		;a8da   ; una de en medio: nada
	inc c			;a8dd   ; un honor
L_A8DE:
	inc ix		;a8de
	djnz L_A8CE		;a8e0
	ld a,c			;a8e2
	cp 000h		;a8e3
	jr z,sin_honores		;a8e5
	inc (iy+004h)		;a8e7   ; lo que vale
	inc (iy+004h)		;a8ea   ; lo que vale
	set 3,(iy+002h)		;a8ed   ; con honores, 2
	jp quita_las_marcas		;a8f1
sin_honores:
	ld a,(iy+004h)		;a8f4   ; lo que vale
	add a,00ah		;a8f7   ; sin ellos, 10
	ld (iy+004h),a		;a8f9   ; lo que vale
	set 4,(iy+000h)		;a8fc   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
quita_las_marcas:
	pop ix		;a900   ; otra vez desde el principio
	push ix		;a902   ; el principio de la mano
	pop hl			;a904
	ld b,00ch		;a905   ; las doce que quedan
L_A907:
	res 7,(hl)		;a907
	res 6,(hl)		;a909
	inc hl			;a90b
	djnz L_A907		;a90c
	ret			;a90e
con_escaleras:		; D cuenta los trios y E las escaleras
	ld d,000h		;a90f
	ld e,000h		;a911
	ld b,00ch		;a913   ; las doce que quedan
	ld c,00ch		;a915
L_A917:
	ld a,(ix+000h)		;a917   ; la primera del grupo
	cp (ix+001h)		;a91a   ; la segunda
	jr nz,una_escalera		;a91d
	cp (ix+002h)		;a91f   ; la tercera
	jr nz,una_escalera		;a922
	set 7,(ix+000h)		;a924   ; la primera del grupo
	set 7,(ix+001h)		;a928   ; la segunda
	set 7,(ix+002h)		;a92c   ; la tercera
	inc d			;a930
	ld b,c			;a931
	call ordena		;a932   ; las marcadas, al final
	ld a,c			;a935
	sub 003h		;a936
	jr z,mano_completa		;a938   ; ya estan los cuatro grupos
	ld c,a			;a93a
	ld b,a			;a93b
	jr L_A917		;a93c
una_escalera:
	push ix		;a93e   ; el principio de la mano
	pop hl			;a940
	ld a,(ix+000h)		;a941   ; la primera del grupo
	call numero_de_su_palo		;a944   ; el numero de la ficha dentro de su palo, de 0 a 8
	cp 007h		;a947   ; ¿puede empezar una escalera?
	jp nc,L_AAC6		;a949   ; no puede empezar ninguna
	ld a,(ix+000h)		;a94c   ; la primera del grupo
	set 6,(ix+000h)		;a94f   ; la primera del grupo
	inc a			;a953
L_A954:
	inc hl			;a954
	dec b			;a955
	jp z,L_AAC6		;a956
	cp (hl)			;a959   ; busca la siguiente
	jr nz,L_A954		;a95a
	set 6,(hl)		;a95c
	inc a			;a95e
L_A95F:
	inc hl			;a95f
	dec b			;a960
	jp z,L_AAC6		;a961
	cp (hl)			;a964   ; y la otra
	jr nz,L_A95F		;a965
	set 6,(hl)		;a967
	inc e			;a969
	ld b,c			;a96a
	call ordena		;a96b   ; ordena las fichas
	ld a,c			;a96e
	sub 003h		;a96f
	jr z,mano_completa		;a971
	ld c,a			;a973
	ld b,a			;a974
	jr L_A917		;a975
mano_completa:
	inc (iy+004h)		;a977   ; por no robar, 1
	ld a,e			;a97a
	cp 004h		;a97b
	jr nz,escalera_en_los_tres_palos		;a97d
	inc (iy+004h)		;a97f   ; cuatro escaleras, 1
	set 1,(iy+002h)		;a982   ; trio en tres palos, tres seguidos, tres trios, dos dragones, extremos con honores, extremos, escaleras, sin extremos
escalera_en_los_tres_palos:
	push ix		;a986   ; el principio de la mano
	ld a,e			;a988
	cp 003h		;a989
	jr c,del_uno_al_nueve		;a98b
	ld c,002h		;a98d
	ld b,002h		;a98f
L_A991:
	bit 6,(ix+000h)		;a991   ; la primera del grupo
	jr z,L_A99E		;a995
	ld a,(ix+000h)		;a997   ; la primera del grupo
	cp 052h		;a99a
	jr nc,L_A9A6		;a99c   ; de bambues
L_A99E:
	call grupo_siguiente		;a99e   ; al grupo siguiente
	jr z,del_uno_al_nueve		;a9a1
	dec c			;a9a3
	jr L_A991		;a9a4
L_A9A6:
	sub 009h		;a9a6   ; la misma, en circulos
L_A9A8:
	cp (ix+003h)		;a9a8   ; la primera del grupo siguiente
	jr z,L_A9BE		;a9ab
	call grupo_siguiente		;a9ad   ; al grupo siguiente
	jr nz,L_A9A8		;a9b0
	dec ix		;a9b2
	dec ix		;a9b4
	dec ix		;a9b6
	inc b			;a9b8
	dec c			;a9b9
	jr z,del_uno_al_nueve		;a9ba
	jr L_A991		;a9bc
L_A9BE:
	sub 009h		;a9be   ; y en caracteres
L_A9C0:
	cp (ix+006h)		;a9c0   ; la primera del tercero
	jr z,hay_escalera_en_los_tres		;a9c3
	call grupo_siguiente		;a9c5   ; al grupo siguiente
	jr z,del_uno_al_nueve		;a9c8
	jr L_A9C0		;a9ca
hay_escalera_en_los_tres:
	inc (iy+004h)		;a9cc   ; lo que vale
	inc (iy+004h)		;a9cf   ; 2
	set 0,(iy+001h)		;a9d2   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr del_uno_al_nueve		;a9d6
grupo_siguiente:
	inc ix		;a9d8
	inc ix		;a9da
	inc ix		;a9dc
	dec b			;a9de
	ret			;a9df
numero_de_su_palo:
	and 03fh		;a9e0   ; sin las marcas
	sub 009h		;a9e2
	jr c,L_A9EC		;a9e4
	sub 009h		;a9e6
	jr c,L_A9EC		;a9e8
	sub 009h		;a9ea
L_A9EC:
	add a,009h		;a9ec   ; los honores dan 9 o mas
	ret			;a9ee
del_uno_al_nueve:
	pop ix		;a9ef   ; otra vez desde el principio
	push ix		;a9f1   ; el principio de la mano
	ld a,e			;a9f3
	cp 003h		;a9f4
	jr c,dos_veces_dos_iguales		;a9f6
	ld b,002h		;a9f8
L_A9FA:
	ld a,(ix+000h)		;a9fa   ; la primera del grupo
	res 6,a		;a9fd
	sub 009h		;a9ff
	jr c,L_AA09		;aa01
	sub 009h		;aa03
	jr c,L_AA09		;aa05
	sub 009h		;aa07
L_AA09:
	add a,009h		;aa09
	cp 006h		;aa0b   ; la que empieza en 7
	ld a,(ix+000h)		;aa0d   ; la primera del grupo
	jr z,L_AA1A		;aa10
	ld c,a			;aa12
	call grupo_siguiente		;aa13   ; al grupo siguiente
	jr z,dos_veces_dos_iguales		;aa16
	jr L_A9FA		;aa18
L_AA1A:
	sub 003h		;aa1a   ; la que empieza en 4
L_AA1C:
	cp (ix+003h)		;aa1c   ; la primera del grupo siguiente
	jr z,L_AA2B		;aa1f
	ld c,(ix+003h)		;aa21   ; la primera del grupo siguiente
	call grupo_siguiente		;aa24   ; al grupo siguiente
	jr z,dos_veces_dos_iguales		;aa27
	jr L_AA1C		;aa29
L_AA2B:
	sub 003h		;aa2b   ; y la que empieza en 1
L_AA2D:
	cp (ix+006h)		;aa2d   ; la primera del tercero
	jr z,hay_del_uno_al_nueve		;aa30
	ld c,(ix+006h)		;aa32   ; la primera del tercero
	call grupo_siguiente		;aa35   ; al grupo siguiente
	jr z,dos_veces_dos_iguales		;aa38
	jr L_AA2D		;aa3a
hay_del_uno_al_nueve:
	inc (iy+004h)		;aa3c   ; lo que vale
	inc (iy+004h)		;aa3f   ; 2
	set 1,(iy+001h)		;aa42   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
dos_veces_dos_iguales:
	pop ix		;aa46   ; otra vez desde el principio
	push ix		;aa48   ; el principio de la mano
	ld a,e			;aa4a
	cp 004h		;aa4b
	jr nz,dos_escaleras_iguales		;aa4d
	ld a,(ix+000h)		;aa4f   ; la primera del grupo
	cp (ix+003h)		;aa52   ; la primera del grupo siguiente
	jr nz,dos_escaleras_iguales		;aa55
	ld a,(ix+006h)		;aa57   ; la primera del tercero
	cp (ix+009h)		;aa5a   ; la primera del cuarto
	jr nz,dos_escaleras_iguales		;aa5d
	ld a,(ix-002h)		;aa5f   ; la pareja
	cp 009h		;aa62   ; la pareja, de circulos
	jr c,si_que_hay		;aa64
	cp 00ch		;aa66   ; y de las tres primeras
	jr nc,si_que_hay		;aa68
	set 6,a		;aa6a
	inc a			;aa6c
	cp (ix+006h)		;aa6d   ; la primera del tercero
	jr nz,si_que_hay		;aa70
	add a,003h		;aa72
	cp (ix+000h)		;aa74   ; la primera del grupo
	jr z,la_gran_rueda		;aa77
si_que_hay:
	inc (iy+004h)		;aa79   ; lo que vale
	inc (iy+004h)		;aa7c   ; lo que vale
	inc (iy+004h)		;aa7f   ; lo que vale
	set 4,(iy+001h)		;aa82   ; 3
	jr L_AAC4		;aa86
la_gran_rueda:		; Del 2 al 8 de circulos, dos de cada
	ld a,(iy+004h)		;aa88   ; lo que vale
	add a,009h		;aa8b   ; 10 en total
	ld (iy+004h),a		;aa8d   ; lo que vale
	res 1,(iy+002h)		;aa90   ; trio en tres palos, tres seguidos, tres trios, dos dragones, extremos con honores, extremos, escaleras, sin extremos
	set 2,(iy+000h)		;aa94   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
	jr L_AAC4		;aa98
dos_escaleras_iguales:
	pop ix		;aa9a   ; otra vez desde el principio
	push ix		;aa9c   ; el principio de la mano
	ld a,e			;aa9e
	cp 002h		;aa9f
	jr c,L_AAC4		;aaa1
	ld b,003h		;aaa3
L_AAA5:
	bit 6,(ix+000h)		;aaa5   ; la primera del grupo
	jr z,L_AAB3		;aaa9
	ld a,(ix+000h)		;aaab   ; la primera del grupo
	cp (ix+003h)		;aaae   ; la primera del grupo siguiente
	jr z,hay_dos_iguales		;aab1
L_AAB3:
	inc ix		;aab3
	inc ix		;aab5
	inc ix		;aab7
	djnz L_AAA5		;aab9
	jr L_AAC4		;aabb
hay_dos_iguales:
	inc (iy+004h)		;aabd   ; 1
	set 7,(iy+003h)		;aac0   ; dos iguales, dragones y vientos, dora
L_AAC4:
	pop ix		;aac4   ; otra vez desde el principio
L_AAC6:
	ret			;aac6
lo_que_vale_con_cualquier_mano:
	push ix		;aac7   ; el principio de la mano
	dec ix		;aac9
	dec ix		;aacb
	ld b,00eh		;aacd
L_AACF:
	ld a,(ix+000h)		;aacf   ; la primera del grupo
	call numero_de_su_palo		;aad2   ; el numero de la ficha dentro de su palo, de 0 a 8
	jr z,unos_y_nueves_en_todos_los_grupos		;aad5
	cp 008h		;aad7   ; ¿un nueve?
	jr nc,unos_y_nueves_en_todos_los_grupos		;aad9
	inc ix		;aadb
	djnz L_AACF		;aadd
	inc (iy+004h)		;aadf   ; ni unos, ni nueves, ni honores, 1
	set 0,(iy+002h)		;aae2   ; trio en tres palos, tres seguidos, tres trios, dos dragones, extremos con honores, extremos, escaleras, sin extremos
	jr dragones_y_vientos		;aae6
unos_y_nueves_en_todos_los_grupos:
	pop ix		;aae8   ; otra vez desde el principio
	push ix		;aaea   ; el principio de la mano
	bit 2,(iy+001h)		;aaec   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr nz,dragones_y_vientos		;aaf0
	bit 7,(iy+001h)		;aaf2   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr nz,dragones_y_vientos		;aaf6
	dec ix		;aaf8
	dec ix		;aafa
	dec ix		;aafc
	ld c,000h		;aafe
	ld b,005h		;ab00   ; los cinco grupos
	ld a,(ix+001h)		;ab02   ; la segunda
	jr L_AB0A		;ab05
L_AB07:
	ld a,(ix+000h)		;ab07   ; la primera del grupo
L_AB0A:
	call numero_de_su_palo		;ab0a   ; el numero de la ficha dentro de su palo, de 0 a 8
	cp 000h		;ab0d
	jr z,L_AB1E		;ab0f
	ld a,(ix+002h)		;ab11   ; la tercera
	call numero_de_su_palo		;ab14   ; el numero de la ficha dentro de su palo, de 0 a 8
	cp 008h		;ab17   ; ¿un nueve?
	jr c,dragones_y_vientos		;ab19
	jr z,L_AB1E		;ab1b
	inc c			;ab1d
L_AB1E:
	inc ix		;ab1e
	inc ix		;ab20
	inc ix		;ab22
	djnz L_AB07		;ab24
	inc c			;ab26
	dec c			;ab27
	jr nz,con_algun_honor		;ab28
	inc (iy+004h)		;ab2a   ; lo que vale
	inc (iy+004h)		;ab2d   ; lo que vale
	inc (iy+004h)		;ab30   ; lo que vale
	set 5,(iy+001h)		;ab33   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr dragones_y_vientos		;ab37
con_algun_honor:
	inc (iy+004h)		;ab39   ; lo que vale
	inc (iy+004h)		;ab3c   ; 2
	set 2,(iy+002h)		;ab3f   ; trio en tres palos, tres seguidos, tres trios, dos dragones, extremos con honores, extremos, escaleras, sin extremos
dragones_y_vientos:
	pop ix		;ab43   ; otra vez desde el principio
	push ix		;ab45   ; el principio de la mano
	bit 7,(iy+000h)		;ab47   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
	jr nz,un_solo_palo		;ab4b
	bit 2,(iy+001h)		;ab4d   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr nz,un_solo_palo		;ab51
	ld hl,0e907h		;ab53   ; el viento de la ronda
	ld a,(0e908h)		;ab56   ; el viento del jugador
	ld e,a			;ab59
	ld d,000h		;ab5a
	ld c,000h		;ab5c
	ld b,004h		;ab5e
L_AB60:
	ld a,(ix+000h)		;ab60   ; la primera del grupo
	and 03fh		;ab63   ; sin las marcas
	cp 01bh		;ab65   ; ¿un honor?
	jr c,el_grupo_siguiente		;ab67
	cp 01eh		;ab69   ; ¿un viento?
	jr c,dragon		;ab6b
	sub 01eh		;ab6d
	cp (hl)			;ab6f
	jr z,viento_que_vale		;ab70
	cp e			;ab72
	jr nz,el_grupo_siguiente		;ab73
viento_que_vale:
	inc d			;ab75   ; si es el de la ronda y el del jugador, vale doble
	push af			;ab76
	ld a,e			;ab77
	cp (hl)			;ab78
	jr nz,L_AB7C		;ab79
	inc d			;ab7b
L_AB7C:
	pop af			;ab7c
	jr el_grupo_siguiente		;ab7d
dragon:
	inc c			;ab7f
el_grupo_siguiente:
	inc ix		;ab80
	inc ix		;ab82
	inc ix		;ab84
	djnz L_AB60		;ab86
	ld a,c			;ab88
	add a,d			;ab89
	jr z,un_solo_palo		;ab8a
	add a,(iy+004h)		;ab8c   ; 1 cada uno
	ld (iy+004h),a		;ab8f   ; lo que vale
	ld a,c			;ab92
	add a,d			;ab93
	sla a		;ab94   ; se guarda cuantos son
	sla a		;ab96
	set 6,a		;ab98
	or (iy+003h)		;ab9a   ; dos iguales, dragones y vientos, dora
	ld (iy+003h),a		;ab9d   ; dos iguales, dragones y vientos, dora
	dec c			;aba0   ; ¿dos trios de dragon?
	dec c			;aba1
	jr nz,un_solo_palo		;aba2
	pop ix		;aba4   ; otra vez desde el principio
	push ix		;aba6   ; el principio de la mano
	ld a,(ix-002h)		;aba8   ; la pareja
	cp 01bh		;abab   ; ¿un honor?
	jr c,un_solo_palo		;abad
	cp 01eh		;abaf   ; ¿un viento?
	jr nc,un_solo_palo		;abb1
	inc (iy+004h)		;abb3   ; lo que vale
	inc (iy+004h)		;abb6   ; dos trios y la pareja de dragones, 2
	set 4,(iy+002h)		;abb9   ; trio en tres palos, tres seguidos, tres trios, dos dragones, extremos con honores, extremos, escaleras, sin extremos
un_solo_palo:
	pop ix		;abbd   ; otra vez desde el principio
	push ix		;abbf   ; el principio de la mano
	bit 2,(iy+000h)		;abc1   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
	jp nz,el_dora		;abc5
	bit 6,(iy+001h)		;abc8   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jp nz,el_dora		;abcc
	dec ix		;abcf
	ld c,000h		;abd1
	ld d,01ah		;abd3   ; el menor
	ld e,000h		;abd5   ; y el mayor
	ld b,00dh		;abd7   ; trece
L_ABD9:
	ld a,(ix+000h)		;abd9   ; la primera del grupo
	and 03fh		;abdc   ; sin las marcas
	inc c			;abde
	cp 01bh		;abdf   ; ¿un honor?
	jr nc,L_ABEC		;abe1
	dec c			;abe3
	cp d			;abe4
	jr nc,L_ABE8		;abe5
	ld d,a			;abe7
L_ABE8:
	cp e			;abe8
	jr c,L_ABEC		;abe9
	ld e,a			;abeb
L_ABEC:
	inc ix		;abec
	djnz L_ABD9		;abee
	ld a,e			;abf0
	sub d			;abf1
	cp 009h		;abf2   ; mas de nueve de distancia: hay dos palos
	jr nc,todo_verde		;abf4
	ld e,a			;abf6
	ld a,d			;abf7
	call numero_de_su_palo		;abf8   ; el numero de la ficha dentro de su palo, de 0 a 8
	add a,e			;abfb
	cp 009h		;abfc
	jr nc,todo_verde		;abfe
	inc c			;ac00
	dec c			;ac01
	jr z,sin_ningun_honor		;ac02
	inc (iy+004h)		;ac04   ; con honores, 3
	inc (iy+004h)		;ac07   ; lo que vale
	inc (iy+004h)		;ac0a   ; lo que vale
	set 3,(iy+001h)		;ac0d   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr todo_verde		;ac11
sin_ningun_honor:
	ld a,(iy+004h)		;ac13   ; lo que vale
	add a,006h		;ac16   ; 6
	ld (iy+004h),a		;ac18   ; lo que vale
	set 6,(iy+001h)		;ac1b   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
todo_verde:
	pop ix		;ac1f   ; otra vez desde el principio
	push ix		;ac21   ; el principio de la mano
	bit 3,(iy+001h)		;ac23   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr z,$+64		;ac27
	dec ix		;ac29
	ld c,000h		;ac2b
	ld b,00dh		;ac2d   ; trece
L_AC2F:
	ld a,(ix+000h)		;ac2f   ; la primera del grupo
	and 03fh		;ac32   ; sin las marcas
	ld d,006h		;ac34
	ld hl,0ac61h		;ac36
L_AC39:
	cp (hl)			;ac39
	inc hl			;ac3a   ; la siguiente de la lista verde
	jr z,L_AC42		;ac3b
	dec d			;ac3d
	jr nz,L_AC39		;ac3e
	jr $+39		;ac40
L_AC42:
	cp 01ch		;ac42
	jr nz,L_AC47		;ac44
	inc c			;ac46   ; hace falta el dragon
L_AC47:
	inc ix		;ac47
	djnz L_AC2F		;ac49
	inc c			;ac4b
	dec c			;ac4c
	jr z,$+26		;ac4d
	ld a,(iy+004h)		;ac4f   ; lo que vale
	add a,007h		;ac52   ; 10 en total
	ld (iy+004h),a		;ac54   ; lo que vale
	res 3,(iy+001h)		;ac57   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	set 3,(iy+000h)		;ac5b   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
	jr $+8		;ac5f

; ----------------------------------------------------------------------
; DATOS fichas_verdes: 2, 3, 4, 6 y 8 de bambu y el dragon verde
;   0xac61..0xac67  (6 bytes)
DATA_fichas_verdes:
	defb 013h,014h,015h,017h,019h,01ch	; ac61

; ======================================================================
; CODIGO 0xac67..0xad61  (250 bytes)
; ======================================================================


el_dora:
	pop ix		;ac67   ; otra vez desde el principio
	push ix		;ac69   ; el principio de la mano
	dec ix		;ac6b
	dec ix		;ac6d
	ld a,(0e906h)		;ac6f   ; el dora
	ld d,a			;ac72
	ld c,000h		;ac73
	ld b,00eh		;ac75
L_AC77:
	ld a,(ix+000h)		;ac77   ; la primera del grupo
	and 03fh		;ac7a   ; sin las marcas
	cp d			;ac7c
	jr nz,L_AC80		;ac7d
	inc c			;ac7f   ; 1 por cada ficha igual
L_AC80:
	inc ix		;ac80
	djnz L_AC77		;ac82
	ld a,c			;ac84
	cp 000h		;ac85
	jr z,los_cuatro_vientos		;ac87
	ld a,c			;ac89
	add a,(iy+004h)		;ac8a   ; lo que vale
	ld (iy+004h),a		;ac8d   ; lo que vale
	ld a,c			;ac90
	dec a			;ac91
	and 003h		;ac92
	set 5,a		;ac94
	or (iy+003h)		;ac96   ; dos iguales, dragones y vientos, dora
	ld (iy+003h),a		;ac99   ; dos iguales, dragones y vientos, dora
los_cuatro_vientos:
	pop ix		;ac9c   ; otra vez desde el principio
	push ix		;ac9e   ; el principio de la mano
	ld c,000h		;aca0
	ld b,005h		;aca2
L_ACA4:
	ld a,(ix-001h)		;aca4   ; la pareja
	and 03fh		;aca7   ; sin las marcas
	cp 01eh		;aca9   ; ¿un viento?
	jr c,L_ACAE		;acab
	inc c			;acad
L_ACAE:
	inc ix		;acae
	inc ix		;acb0
	inc ix		;acb2
	djnz L_ACA4		;acb4
	ld a,c			;acb6
	cp 004h		;acb7
	jr nz,las_nueve_puertas		;acb9
	ld a,(iy+004h)		;acbb   ; lo que vale
	add a,00ah		;acbe   ; 10
	ld (iy+004h),a		;acc0   ; lo que vale
	set 6,(iy+000h)		;acc3   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
las_nueve_puertas:
	pop ix		;acc7   ; otra vez desde el principio
	push ix		;acc9   ; el principio de la mano
	bit 6,(iy+001h)		;accb   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	jr z,listo		;accf
	dec ix		;acd1
	dec ix		;acd3
	ld b,00eh		;acd5
	ld de,00000h		;acd7
	ld h,000h		;acda
L_ACDC:
	ld a,(ix+000h)		;acdc   ; la primera del grupo
	call numero_de_su_palo		;acdf   ; el numero de la ficha dentro de su palo, de 0 a 8
	cp 009h		;ace2
	jr nc,listo		;ace4
	and a			;ace6
	jr nz,L_ACEC		;ace7
	inc d			;ace9   ; los unos
	jr L_ACFD		;acea
L_ACEC:
	cp 008h		;acec   ; ¿un nueve?
	jr nz,L_ACF3		;acee
	inc e			;acf0   ; los nueves
	jr L_ACFD		;acf1
L_ACF3:
	ld c,a			;acf3
	ld a,001h		;acf4
L_ACF6:
	sla a		;acf6   ; las demas, una marca cada una
	dec c			;acf8
	jr nz,L_ACF6		;acf9
	or h			;acfb
	ld h,a			;acfc
L_ACFD:
	inc ix		;acfd
	djnz L_ACDC		;acff
	ld a,h			;ad01
	cp 0feh		;ad02
	jr nz,listo		;ad04
	ld a,d			;ad06
	cp 003h		;ad07
	jr c,listo		;ad09
	ld a,e			;ad0b
	cp 003h		;ad0c
	jr c,listo		;ad0e
	ld a,(iy+004h)		;ad10   ; lo que vale
	add a,004h		;ad13   ; 10 en total
	ld (iy+004h),a		;ad15   ; lo que vale
	res 6,(iy+001h)		;ad18   ; cuatro trios, un palo, extremos puros, dos veces dos iguales, un palo con honores, siete parejas, 1 a 9, escalera en tres palos
	set 1,(iy+000h)		;ad1c   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
listo:
	pop ix		;ad20   ; otra vez desde el principio
	ret			;ad22
trece_huerfanos_o_nada:
	push ix		;ad23   ; el principio de la mano
	pop hl			;ad25
	ld b,00ch		;ad26   ; las doce que quedan
L_AD28:
	res 7,(hl)		;ad28
	res 6,(hl)		;ad2a
	inc hl			;ad2c
	djnz L_AD28		;ad2d
	push ix		;ad2f   ; el principio de la mano
	ld hl,0ad61h		;ad31
	ld c,0ffh		;ad34
	ld b,00dh		;ad36   ; trece
L_AD38:
	ld a,(hl)			;ad38
	cp (ix+000h)		;ad39   ; la primera del grupo
	jr z,L_AD44		;ad3c
	inc c			;ad3e   ; una sola puede faltar aqui: la de la pareja
	jr nz,$+47		;ad3f
	ld c,(hl)			;ad41
	dec ix		;ad42
L_AD44:
	inc hl			;ad44
	inc ix		;ad45
	djnz L_AD38		;ad47
	pop ix		;ad49   ; otra vez desde el principio
	push ix		;ad4b   ; el principio de la mano
	ld a,(ix-002h)		;ad4d   ; la pareja
	cp c			;ad50
	jr nz,$+29		;ad51
	ld a,(iy+004h)		;ad53   ; lo que vale
	add a,00bh		;ad56   ; 10, y 1 por no robar
	ld (iy+004h),a		;ad58   ; lo que vale
	set 0,(iy+000h)		;ad5b   ; las jugadas de 10: tres dragones, vientos, honores, extremos, verde, rueda, puertas y huerfanos
	jr $+15		;ad5f

; ----------------------------------------------------------------------
; DATOS trece_huerfanos: Las trece fichas de esa jugada
;   0xad61..0xad6e  (13 bytes)
DATA_trece_huerfanos:
	defb 000h,008h,009h,011h,012h,01ah,01bh,01ch,01dh,01eh,01fh,020h,021h	; ad61  ........... !

; ======================================================================
; CODIGO 0xad6e..0xb00f  (673 bytes)
; ======================================================================


L_AD6E:
	pop ix		;ad6e   ; otra vez desde el principio
	ret			;ad70

; ----------------------------------------------------------------------
; ===== LA PANTALLA DE LOS PUNTOS =====
; ----------------------------------------------------------------------
pantalla_de_puntos_nueva:
	ld ix,0ea10h		;ad71   ; lo que da cada pareja: cuatro bytes de jugadas y lo que vale
	ld de,00005h		;ad75
	ld c,000h		;ad78
	ld b,007h		;ad7a
L_AD7C:
	ld a,(ix+004h)		;ad7c
	cp c			;ad7f   ; se queda con la pareja que mas vale
	jr c,L_AD88		;ad80
	jr z,L_AD88		;ad82
	ld c,a			;ad84
	push ix		;ad85
	pop hl			;ad87
L_AD88:
	add ix,de		;ad88
	djnz L_AD7C		;ad8a
	ld a,000h		;ad8c
	inc c			;ad8e
	dec c			;ad8f
	ret z			;ad90   ; nada: no era ron
	push hl			;ad91
	ld hl,0e200h		;ad92   ; la mano
	ld de,02810h		;ad95   ; en los colores de los caracteres
	ld bc,001a0h		;ad98
	call 0005ch		;ad9b   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b81ah		;ad9e   ; las cifras
	ld de,029c0h		;ada1   ; en los colores de los caracteres
	ld bc,00200h		;ada4
	call 0005ch		;ada7   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld bc,00380h		;adaa
	ld hl,02c00h		;adad   ; borra el sitio de los nombres
	ld a,000h		;adb0
	call 00056h		;adb2   ; BIOS FILVRM - Fills VRAM with value
	ld hl,02800h		;adb5   ; en los colores de los caracteres
	ld bc,00010h		;adb8
	ld a,000h		;adbb
	call 00056h		;adbd   ; BIOS FILVRM - Fills VRAM with value
	ld hl,03000h		;adc0   ; en los colores de los caracteres
	ld bc,00300h		;adc3
	ld a,000h		;adc6
	call 00056h		;adc8   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0b122h		;adcb
	ld de,03300h		;adce   ; en los colores de los caracteres
	ld bc,00020h		;add1   ; 32 bytes
	call 0005ch		;add4   ; BIOS LDIRVM - Block transfers to VRAM from memory | los colores
	ld ix,0b00fh		;add7   ; los recuadros
	ld hl,03000h		;addb   ; en los colores de los caracteres
	call letreros		;adde   ; pinta los letreros
	call esconde_sprites		;ade1   ; esconde los sprites
	ld a,000h		;ade4
	ld bc,00ff4h		;ade6
	ld de,02037h		;ade9   ; el dragon, la ficha y la cifra de los lados
	call sprite		;adec   ; un sprite, con sus cuatro bytes
	ld a,001h		;adef
	ld bc,00ff8h		;adf1
	ld de,02067h		;adf4   ; en los colores de los caracteres
	call sprite		;adf7   ; un sprite, con sus cuatro bytes
	ld a,002h		;adfa
	ld bc,00ffch		;adfc
	ld de,02097h		;adff   ; en los colores de los caracteres
	call sprite		;ae02   ; un sprite, con sus cuatro bytes
	ld bc,00c02h		;ae05   ; enciende esta pantalla
	call 00047h		;ae08   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00504h		;ae0b
	call 00047h		;ae0e   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,0cc03h		;ae11
	call 00047h		;ae14   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00007h		;ae17
	call 00047h		;ae1a   ; BIOS WRTVDP - Writes data in the VDP-register
	pop hl			;ae1d
	ld ix,0b142h		;ae1e   ; los nombres
	ld e,000h		;ae22
	ld b,01bh		;ae24   ; veintisiete jugadas
mira_una_jugada:
	ld c,008h		;ae26
L_AE28:
	sla (hl)		;ae28   ; una marca por jugada
	jr nc,L_AE33		;ae2a
	call nombre_de_jugada		;ae2c   ; pinta el nombre de una jugada
	call lo_que_vale		;ae2f   ; y lo que vale
	inc e			;ae32
L_AE33:
	inc ix		;ae33
	inc ix		;ae35
	inc ix		;ae37
	inc ix		;ae39   ; el nombre siguiente: cuatro caracteres
	dec b			;ae3b
	jr z,y_el_total		;ae3c
	dec c			;ae3e
	jr nz,L_AE28		;ae3f   ; ocho marcas por byte
	inc hl			;ae41
	jr mira_una_jugada		;ae42
y_el_total:
	call nombre_de_jugada		;ae44   ; siempre, "sin robar"
	call lo_que_vale		;ae47   ; y lo que vale
	inc ix		;ae4a
	inc ix		;ae4c
	inc ix		;ae4e
	inc ix		;ae50
	ld b,0ffh		;ae52
	ld e,006h		;ae54
	call nombre_de_jugada		;ae56   ; pinta el nombre de una jugada
	call lo_que_vale		;ae59   ; y lo que vale
	inc hl			;ae5c
	ld a,(hl)			;ae5d
	ret			;ae5e
nombre_de_jugada:
	push bc			;ae5f
	push de			;ae60
	push hl			;ae61
	push ix		;ae62
	ld a,b			;ae64
	cp 00ah		;ae65   ; la de los tres trios seguidos
	jr nz,L_AE71		;ae67
	bit 3,(hl)		;ae69   ; ¿la cuenta como tres escaleras iguales?
	jr z,L_AE71		;ae6b
	ld ix,0b1b6h		;ae6d   ; ese es otro nombre: "一色同順"
L_AE71:
	ld h,000h		;ae71
	ld a,e			;ae73
	and 007h		;ae74   ; siete sitios: el septimo y el octavo comparten
	cp 007h		;ae76
	jr c,L_AE7B		;ae78
	dec a			;ae7a
L_AE7B:
	ld l,a			;ae7b
	ld a,007h		;ae7c   ; por 128
L_AE7E:
	sla l		;ae7e
	rl h		;ae80
	dec a			;ae82
	jr nz,L_AE7E		;ae83
	ld de,02c00h		;ae85   ; en los colores de los caracteres
	add hl,de			;ae88
	ld c,004h		;ae89
un_kanji:
	ld e,(ix+000h)		;ae8b
	ld d,000h		;ae8e
	ld a,005h		;ae90   ; por 32
L_AE92:
	sla e		;ae92
	rl d		;ae94
	dec a			;ae96
	jr nz,L_AE92		;ae97
	ld iy,0b1bah		;ae99
	add iy,de		;ae9d
	push iy		;ae9f
	pop de			;aea1
	push bc			;aea2
	push hl			;aea3
	push ix		;aea4
	ex de,hl			;aea6
	ld bc,00020h		;aea7   ; 32 bytes
	call 0005ch		;aeaa   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop ix		;aead
	pop hl			;aeaf
	pop bc			;aeb0
	ld de,00020h		;aeb1   ; un renglon de la pantalla
	add hl,de			;aeb4
	inc ix		;aeb5   ; el siguiente
	dec c			;aeb7
	jr nz,un_kanji		;aeb8
	pop ix		;aeba
	pop hl			;aebc
	pop de			;aebd
	pop bc			;aebe
	ret			;aebf
lo_que_vale:
	push bc			;aec0
	push de			;aec1
	push hl			;aec2
	push ix		;aec3
	ld a,b			;aec5
	inc hl			;aec6
	ld b,(hl)			;aec7   ; lo que vale la mano
	dec hl			;aec8
	cp 0ffh		;aec9
	jr z,escribe_el_valor		;aecb   ; el total
	ld b,00ah		;aecd   ; las grandes, 10
	cp 013h		;aecf
	jr nc,escribe_el_valor		;aed1
	ld b,006h		;aed3   ; un solo palo, 6
	cp 012h		;aed5
	jr z,escribe_el_valor		;aed7
	ld b,003h		;aed9
	cp 00fh		;aedb
	jr nc,escribe_el_valor		;aedd
	ld b,002h		;aedf
	cp 006h		;aee1
	jr nc,escribe_el_valor		;aee3
	ld b,001h		;aee5
	cp 003h		;aee7
	jr nc,escribe_el_valor		;aee9
	push af			;aeeb
	ld a,(hl)			;aeec   ; dragones y vientos: cuantos
	srl a		;aeed   ; cuantos, en los bits 4 a 6
	srl a		;aeef
	srl a		;aef1
	srl a		;aef3
	and 007h		;aef5
	ld b,a			;aef7
	pop af			;aef8
	cp 002h		;aef9
	jr z,escribe_el_valor		;aefb
	push af			;aefd
	ld a,(hl)			;aefe   ; dora: cuantos
	srl a		;aeff
	srl a		;af01
	srl a		;af03
	and 003h		;af05
	ld b,a			;af07
	inc b			;af08
	pop af			;af09
	cp 001h		;af0a
	jr z,escribe_el_valor		;af0c
	ld b,001h		;af0e
escribe_el_valor:
	ld d,013h		;af10   ; en la columna 19
	ld a,b			;af12
	cp 00ah		;af13
	jr c,L_AF26		;af15
	ld c,000h		;af17
L_AF19:
	inc c			;af19   ; las decenas
	sub 00ah		;af1a
	jr nc,L_AF19		;af1c
	add a,00ah		;af1e
	dec c			;af20
	ld b,a			;af21
	ld a,c			;af22
	call cifra_grande		;af23   ; pinta una cifra grande
L_AF26:
	inc d			;af26
	inc d			;af27
	ld a,b			;af28
	call cifra_grande		;af29   ; pinta una cifra grande
	inc d			;af2c
	inc d			;af2d
	ld b,003h		;af2e
y_tres_ceros:
	ld a,000h		;af30
	call cifra_grande		;af32   ; pinta una cifra grande
	inc d			;af35
	inc d			;af36
	djnz y_tres_ceros		;af37
	pop ix		;af39
	pop hl			;af3b
	pop de			;af3c
	pop bc			;af3d
	ret			;af3e
cifra_grande:
	push bc			;af3f
	push de			;af40
	push hl			;af41
	push ix		;af42
	push af			;af44
	ld a,e			;af45
	sla a		;af46   ; por tres filas
	add a,e			;af48
	add a,004h		;af49
	ld e,a			;af4b
	ld hl,03000h		;af4c   ; en los colores de los caracteres
	call casilla		;af4f   ; HL + 32 x E + D: la casilla
	pop af			;af52
	sla a		;af53   ; cuatro caracteres por cifra
	sla a		;af55
	add a,038h		;af57
	ld ix,0e818h		;af59   ; sitio para montar un sprite o un numero
	ld (ix+000h),a		;af5d   ; dibujo arriba a la izquierda
	inc a			;af60
	ld (ix+002h),a		;af61   ; abajo a la izquierda
	inc a			;af64
	ld (ix+001h),a		;af65   ; arriba a la derecha
	inc a			;af68
	ld (ix+003h),a		;af69   ; abajo a la derecha
	push hl			;af6c
	ld de,0e818h		;af6d   ; sitio para montar un sprite o un numero
	ex de,hl			;af70
	ld bc,00002h		;af71
	call 0005ch		;af74   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;af77
	ld bc,00020h		;af78   ; un renglon de la pantalla
	add hl,bc			;af7b
	ld de,0e81ah		;af7c   ; sitio para montar un sprite o un numero
	ex de,hl			;af7f
	ld bc,00002h		;af80
	call 0005ch		;af83   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop ix		;af86
	pop hl			;af88
	pop de			;af89
	pop bc			;af8a
	ret			;af8b
dibuja_el_menu:
	ld hl,03800h		;af8c   ; en los dibujos de los sprites
	ld bc,00400h		;af8f
	ld a,000h		;af92
	call 00056h		;af94   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0b9fah		;af97   ; los caracteres
	ld de,03800h		;af9a   ; en los dibujos de los sprites
	ld bc,001c0h		;af9d
	call 0005ch		;afa0   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a25fh		;afa3
	ld de,03940h		;afa6   ; en los dibujos de los sprites
	ld bc,00080h		;afa9
	call 0005ch		;afac   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0bacah		;afaf
	ld de,039d0h		;afb2   ; en los dibujos de los sprites
	ld bc,000f0h		;afb5
	call 0005ch		;afb8   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a25fh		;afbb
	ld de,03a40h		;afbe   ; en los dibujos de los sprites
	ld bc,00080h		;afc1
	call 0005ch		;afc4   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,03400h		;afc7   ; en los colores de los caracteres
	ld bc,00140h		;afca
	ld a,000h		;afcd
	call 00056h		;afcf   ; BIOS FILVRM - Fills VRAM with value
	ld hl,03540h		;afd2   ; en los colores de los caracteres
	ld bc,001c0h		;afd5
	ld a,038h		;afd8
	call 00056h		;afda   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0b117h		;afdd   ; los colores
	ld de,03700h		;afe0   ; en los colores de los caracteres
	ld bc,00020h		;afe3   ; 32 bytes
	call 0005ch		;afe6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld ix,0bb3ah		;afe9
	ld hl,03400h		;afed   ; en los colores de los caracteres
	call letreros		;aff0   ; pinta los letreros
	call esconde_sprites		;aff3   ; esconde los sprites
	ld bc,00d02h		;aff6
	call 00047h		;aff9   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00704h		;affc
	call 00047h		;afff   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,0dc03h		;b002
	call 00047h		;b005   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00007h		;b008
	call 00047h		;b00b   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;b00e

; ----------------------------------------------------------------------
; DATOS pantalla_de_puntos: Los recuadros de los puntos: columna, fila y
;   caracteres
;   0xb00f..0xb117  (264 bytes)
DATA_pantalla_de_puntos:
	defb 000h,000h,000h,000h,000h,002h,004h,006h,008h,00ah,00ch,00eh,010h,012h,014h,016h	; b00f  ................
	defb 018h,01ah,01ch,01eh,020h,022h,024h,026h,028h,02ah,02ch,02eh,030h,032h,034h,000h	; b01f  .... "$&(*,.024.
	defb 000h,000h,000h,000h,000h,003h,005h,007h,009h,00bh,00dh,00fh,011h,013h,015h,017h	; b02f  ................
	defb 019h,01bh,01dh,01fh,021h,023h,025h,027h,029h,02bh,02dh,02fh,031h,033h,035h,000h	; b03f  ....!#%')+-/135.
	defb 000h,000h,0ffh,003h,004h,060h,062h,064h,066h,000h,000h,000h,080h,082h,084h,086h	; b04f  .....`bdf.......
	defb 088h,08ah,08ch,08eh,0ffh,003h,005h,061h,063h,065h,067h,000h,000h,000h,081h,083h	; b05f  .......aceg.....
	defb 085h,087h,089h,08bh,08dh,08fh,0ffh,00ah,007h,090h,092h,094h,096h,098h,09ah,09ch	; b06f  ................
	defb 09eh,0ffh,00ah,008h,091h,093h,095h,097h,099h,09bh,09dh,09fh,0ffh,003h,00ah,068h	; b07f  ...............h
	defb 06ah,064h,066h,000h,000h,000h,0a0h,0a2h,0a4h,0a6h,0a8h,0aah,0ach,0aeh,0ffh,003h	; b08f  jdf.............
	defb 00bh,069h,06bh,065h,067h,000h,000h,000h,0a1h,0a3h,0a5h,0a7h,0a9h,0abh,0adh,0afh	; b09f  .ikeg...........
	defb 0ffh,00ah,00dh,0b0h,0b2h,0b4h,0b6h,0b8h,0bah,0bch,0beh,0ffh,00ah,00eh,0b1h,0b3h	; b0af  ................
	defb 0b5h,0b7h,0b9h,0bbh,0bdh,0bfh,0ffh,003h,010h,06ch,06eh,070h,072h,000h,000h,000h	; b0bf  .........lnpr...
	defb 0c0h,0c2h,0c4h,0c6h,0c8h,0cah,0cch,0ceh,0ffh,003h,011h,06dh,06fh,071h,073h,000h	; b0cf  ...........moqs.
	defb 000h,000h,0c1h,0c3h,0c5h,0c7h,0c9h,0cbh,0cdh,0cfh,0ffh,00ah,013h,0d0h,0d2h,0d4h	; b0df  ................
	defb 0d6h,0d8h,0dah,0dch,0deh,0ffh,00ah,014h,0d1h,0d3h,0d5h,0d7h,0d9h,0dbh,0ddh,0dfh	; b0ef  ................
	defb 0ffh,00ah,016h,0e0h,0e2h,0e4h,0e6h,0e8h,0eah,0ech,0eeh,0ffh,00ah,017h,0e1h,0e3h	; b0ff  ................
	defb 0e5h,0e7h,0e9h,0ebh,0edh,0efh,0ffh,0ffh	; b10f  ........

; ----------------------------------------------------------------------
; DATOS colores_del_menu: Los colores del menu, que siguen en los de abajo
;   0xb117..0xb122  (11 bytes)
DATA_colores_del_menu:
	defb 070h,070h,070h,0f0h,0f0h,0f0h,0f0h,003h,003h,003h,003h	; b117  ppp........

; ----------------------------------------------------------------------
; DATOS colores_de_puntos: Los colores de la pantalla de los puntos
;   0xb122..0xb142  (32 bytes)
DATA_colores_de_puntos:
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,071h,091h,091h,091h,091h	; b122  .......qqqqq....
	defb 031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,0d1h,0d1h,0bbh,0bbh	; b132  111111111111....

; ----------------------------------------------------------------------
; DATOS nombres_de_jugadas: Treinta nombres, de cuatro caracteres japoneses
;   cada uno. Para "四喜和" reutiliza el 貫 de "一気通貫"
;   0xb142..0xb1ba  (120 bytes)
DATA_nombres_de_jugadas:
	defb 000h,025h,003h,01eh,000h,004h,016h,00bh,000h,026h,001h,017h,000h,009h,020h,021h	; b142  .%.......&.... !
	defb 000h,028h,001h,017h,000h,025h,029h,02ah,006h,01bh,02bh,02ch,02dh,02eh,02fh,030h	; b152  .(...%)*..+,-./0
	defb 000h,004h,01ch,01ah,000h,009h,001h,017h,024h,022h,023h,00fh,000h,002h,010h,011h	; b162  ........$"#.....
	defb 000h,01fh,001h,017h,000h,005h,012h,013h,001h,014h,015h,016h,003h,017h,018h,019h	; b172  ................
	defb 003h,017h,018h,01ah,000h,003h,01bh,01ah,000h,003h,01ch,01ah,000h,01dh,003h,01eh	; b182  ................
	defb 000h,01fh,020h,021h,000h,022h,023h,00fh,000h,00ah,000h,00bh,000h,00eh,00fh,006h	; b192  .. !."#.........
	defb 000h,001h,010h,011h,000h,00ch,000h,00dh,000h,040h,000h,041h,000h,03fh,008h,009h	; b1a2  .........@.A.?..
	defb 000h,031h,000h,032h,001h,017h,018h,019h	; b1b2  .1.2....

; ----------------------------------------------------------------------
; DATOS dibujos_kanji: Los 51 caracteres japoneses de los nombres
;   0xb1ba..0xb81a  (1632 bytes)
DATA_dibujos_kanji:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,07fh,000h,000h,000h,000h,000h,000h,000h,000h	; b1da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; b1ea  ................
	defb 000h,000h,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,000h,000h	; b1fa  ................
	defb 000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h	; b20a  ................
	defb 000h,000h,03fh,000h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,07fh,000h	; b21a  ..?.............
	defb 000h,000h,0feh,000h,000h,000h,000h,000h,0fch,000h,000h,000h,000h,000h,0ffh,000h	; b22a  ................
	defb 000h,03fh,022h,022h,022h,022h,022h,024h,024h,024h,028h,030h,020h,020h,03fh,000h	; b23a  .?"""""$$$(0  ?.
	defb 000h,0feh,042h,042h,042h,042h,042h,042h,042h,042h,03eh,002h,002h,002h,0feh,000h	; b24a  ..BBBBBBBB>.....
	defb 002h,002h,002h,002h,002h,002h,003h,07eh,002h,002h,002h,002h,002h,002h,002h,001h	; b25a  .......~........
	defb 000h,000h,000h,000h,000h,007h,0f8h,000h,000h,000h,000h,000h,001h,001h,001h,0feh	; b26a  ................
	defb 002h,002h,002h,002h,03fh,002h,002h,002h,002h,004h,004h,004h,008h,008h,010h,060h	; b27a  ....?..........`
	defb 000h,000h,000h,000h,0f0h,010h,010h,010h,010h,010h,010h,011h,011h,011h,011h,01fh	; b28a  ................
	defb 000h,03fh,021h,021h,03fh,021h,021h,03fh,020h,020h,020h,020h,020h,020h,020h,020h	; b29a  .?!!?!!?        
	defb 000h,07eh,042h,042h,07eh,042h,042h,07eh,002h,002h,002h,002h,002h,002h,002h,00eh	; b2aa  .~BB~BB~........
	defb 004h,002h,07fh,000h,000h,03fh,021h,021h,03fh,021h,021h,03fh,021h,021h,021h,027h	; b2ba  .....?!!?!!?!!!'
	defb 010h,020h,0ffh,000h,000h,022h,022h,022h,022h,022h,022h,022h,022h,002h,002h,00eh	; b2ca  . ...""""""""...
	defb 020h,010h,00bh,000h,041h,020h,017h,000h,003h,00ah,00bh,012h,013h,022h,022h,042h	; b2da   ...A .......""B
	defb 020h,020h,0feh,020h,0fch,020h,0ffh,000h,0feh,002h,0feh,002h,0feh,002h,002h,00eh	; b2ea    . . ..........
	defb 000h,03fh,000h,010h,008h,004h,004h,000h,000h,07fh,000h,000h,000h,000h,000h,000h	; b2fa  .?..............
	defb 000h,0feh,080h,084h,084h,088h,090h,080h,080h,0ffh,080h,080h,080h,080h,080h,080h	; b30a  ................
	defb 002h,03ch,008h,008h,008h,07fh,008h,018h,01ch,02ah,028h,048h,008h,008h,008h,008h	; b31a  .<.......*(H....
	defb 000h,07eh,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,07eh	; b32a  .~BBBBBBBBBBBBB~
	defb 006h,038h,04ah,02ch,07fh,01ch,02ah,049h,008h,07fh,049h,049h,07fh,049h,049h,07fh	; b33a  .8J,..*I..II.II.
	defb 0fch,005h,016h,024h,057h,0d4h,053h,0fch,055h,056h,054h,056h,055h,054h,055h,093h	; b34a  ...$W.S.UVTVUTU.
	defb 020h,024h,024h,024h,024h,03eh,020h,020h,03ch,024h,024h,025h,024h,024h,044h,044h	; b35a   $$$$>  <$$%$$DD
	defb 010h,020h,0feh,092h,092h,0feh,092h,092h,0feh,024h,044h,0ffh,004h,004h,004h,004h	; b36a  . .......$D.....
	defb 000h,044h,055h,055h,044h,044h,07fh,044h,04eh,055h,055h,064h,044h,040h,07fh,000h	; b37a  .DUUDD.DNUUdD@..
	defb 006h,038h,020h,020h,020h,020h,03fh,024h,024h,024h,024h,0a4h,024h,044h,0c4h,084h	; b38a  .8    ?$$$$.$D..
	defb 002h,002h,004h,004h,008h,010h,022h,042h,002h,004h,004h,004h,008h,008h,07fh,000h	; b39a  ......"B........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,008h,004h,07ch,082h,002h	; b3aa  .............|..
	defb 000h,07fh,000h,000h,001h,002h,00ch,070h,000h,000h,01fh,012h,012h,012h,012h,07fh	; b3ba  .......p........
	defb 000h,0ffh,040h,080h,098h,084h,082h,081h,080h,000h,0fch,024h,024h,024h,024h,0ffh	; b3ca  ..@........$$$$.
	defb 000h,000h,03fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03fh,000h	; b3da  ..?           ?.
	defb 000h,000h,0feh,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,0feh,000h	; b3ea  ................
	defb 008h,008h,008h,07fh,004h,004h,004h,064h,014h,008h,008h,014h,012h,010h,020h,040h	; b3fa  .......d...... @
	defb 004h,004h,004h,004h,004h,0ffh,004h,004h,084h,044h,024h,024h,004h,004h,004h,01ch	; b40a  .........D$$....
	defb 000h,03fh,000h,000h,000h,000h,000h,000h,07fh,000h,000h,000h,000h,000h,000h,003h	; b41a  .?..............
	defb 000h,0fch,008h,010h,020h,0c0h,080h,080h,0ffh,080h,080h,080h,080h,080h,080h,080h	; b42a  .... ...........
	defb 008h,00fh,010h,010h,02fh,040h,000h,03fh,000h,000h,018h,006h,001h,002h,00ch,030h	; b43a  ..../@.?.......0
	defb 000h,0feh,000h,000h,0f8h,000h,000h,0f8h,008h,048h,088h,088h,005h,0c5h,023h,001h	; b44a  .........H....#.
	defb 000h,041h,020h,010h,003h,002h,002h,073h,012h,012h,013h,012h,012h,012h,028h,047h	; b45a  .A ....s......(G
	defb 000h,0fch,008h,050h,0feh,022h,022h,0feh,022h,022h,0feh,022h,022h,026h,000h,0ffh	; b46a  ...P.""."".""&..
	defb 01fh,010h,07fh,010h,01fh,000h,01fh,010h,01fh,010h,01fh,010h,01fh,002h,00ch,030h	; b47a  ...............0
	defb 0fch,084h,0ffh,084h,0fch,000h,0fch,004h,0fch,004h,0fch,004h,0fch,020h,018h,006h	; b48a  ............. ..
	defb 002h,004h,007h,008h,010h,03fh,048h,008h,008h,00fh,008h,008h,008h,008h,008h,007h	; b49a  .....?H.........
	defb 000h,000h,0f0h,010h,020h,0feh,042h,042h,042h,0feh,000h,000h,000h,001h,001h,0feh	; b4aa  .... .BBB.......
	defb 000h,03fh,020h,020h,027h,020h,020h,027h,024h,024h,024h,024h,024h,027h,020h,020h	; b4ba  .?  '  '$$$$$'  
	defb 000h,0feh,002h,002h,0f2h,002h,002h,0f2h,012h,012h,012h,012h,012h,0f2h,002h,00eh	; b4ca  ................
	defb 022h,022h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,022h,042h,042h	; b4da  ""***********"BB
	defb 000h,0ffh,008h,010h,07eh,042h,042h,07eh,042h,042h,07eh,042h,042h,07eh,024h,0c3h	; b4ea  ....~BB~BB~BB~$.
	defb 004h,004h,004h,07fh,008h,008h,051h,022h,014h,008h,010h,061h,002h,005h,018h,060h	; b4fa  ......Q"...a...`
	defb 002h,002h,012h,0d2h,012h,012h,012h,012h,012h,052h,092h,012h,002h,002h,082h,04eh	; b50a  .........R.....N
	defb 000h,040h,027h,010h,003h,002h,002h,073h,012h,012h,013h,010h,017h,010h,02ch,043h	; b51a  .@'....s......,C
	defb 020h,020h,0ffh,020h,0feh,022h,022h,0feh,022h,022h,0feh,020h,0ffh,020h,020h,0ffh	; b52a    . .""."". .  .
	defb 000h,000h,03eh,022h,022h,022h,022h,03fh,022h,022h,022h,022h,03eh,000h,000h,000h	; b53a  ..>""""?"""">...
	defb 010h,010h,0feh,000h,044h,044h,028h,0ffh,000h,0feh,082h,082h,0feh,082h,082h,0feh	; b54a  ....DD(.........
	defb 000h,000h,000h,000h,000h,008h,008h,010h,010h,020h,040h,000h,000h,000h,000h,003h	; b55a  ......... @.....
	defb 080h,080h,080h,080h,080h,088h,088h,084h,084h,082h,081h,080h,080h,080h,080h,080h	; b56a  ................
	defb 000h,01fh,000h,000h,000h,000h,07fh,002h,002h,002h,004h,004h,008h,008h,010h,060h	; b57a  ...............`
	defb 000h,0fch,000h,000h,000h,000h,0ffh,040h,040h,040h,040h,041h,041h,041h,041h,03eh	; b58a  .......@@@@AAAA>
	defb 020h,011h,009h,001h,041h,021h,011h,001h,000h,009h,009h,011h,011h,021h,021h,047h	; b59a   ...A!.......!!G
	defb 000h,0feh,002h,002h,0feh,002h,002h,0feh,000h,010h,011h,0deh,010h,011h,0d1h,01fh	; b5aa  ................
	defb 001h,001h,01fh,001h,001h,001h,07fh,000h,001h,003h,005h,019h,061h,001h,001h,000h	; b5ba  ............a...
	defb 004h,004h,0e8h,008h,010h,020h,0ffh,080h,000h,004h,018h,0e0h,001h,001h,001h,0feh	; b5ca  ..... ..........
	defb 000h,07eh,000h,000h,07eh,042h,042h,042h,07eh,004h,044h,024h,028h,00eh,078h,001h	; b5da  .~..~BBB~.D$(.x.
	defb 000h,0ffh,010h,020h,0feh,082h,082h,0feh,082h,082h,0feh,082h,082h,0feh,044h,083h	; b5ea  ... ..........D.
	defb 000h,001h,002h,004h,008h,010h,060h,01fh,000h,000h,000h,01fh,000h,000h,000h,07fh	; b5fa  ......`.........
	defb 080h,040h,020h,010h,008h,004h,003h,0fch,080h,080h,080h,0fch,080h,080h,080h,0ffh	; b60a  .@ .............
	defb 008h,008h,07fh,008h,008h,00fh,000h,07fh,040h,040h,01fh,010h,010h,010h,010h,000h	; b61a  ........@@......
	defb 088h,088h,0ffh,088h,088h,0f8h,000h,0ffh,081h,081h,0fch,084h,084h,084h,09ch,080h	; b62a  ................
	defb 010h,010h,020h,045h,028h,010h,024h,042h,07eh,00ah,008h,02ah,02ah,04ah,048h,008h	; b63a  .. E(.$B~..**JH.
	defb 010h,011h,01eh,0f0h,010h,092h,092h,092h,092h,092h,0feh,010h,010h,011h,011h,01fh	; b64a  ................
	defb 000h,000h,000h,000h,000h,07fh,000h,001h,001h,001h,002h,002h,004h,008h,010h,060h	; b65a  ...............`
	defb 080h,080h,080h,080h,080h,0ffh,080h,040h,040h,040h,020h,020h,010h,008h,004h,003h	; b66a  .......@@@  ....
	defb 000h,000h,07fh,040h,040h,00fh,000h,000h,000h,000h,07fh,000h,000h,000h,000h,003h	; b67a  ...@@...........
	defb 080h,080h,0ffh,001h,001h,0f8h,010h,020h,0c0h,080h,0ffh,080h,080h,080h,080h,080h	; b68a  ....... ........
	defb 000h,07fh,000h,01fh,000h,00fh,008h,008h,00fh,002h,07fh,000h,01fh,010h,010h,01fh	; b69a  ................
	defb 080h,0ffh,080h,0fch,000h,0f8h,008h,008h,0f8h,020h,0ffh,000h,0fch,004h,004h,0fch	; b6aa  ......... ......
	defb 010h,010h,020h,044h,028h,011h,024h,042h,07eh,00ah,008h,02ch,02ah,049h,048h,008h	; b6ba  .. D(.$B~..,*IH.
	defb 000h,0fch,004h,0fch,004h,0ffh,010h,010h,092h,05ch,014h,034h,052h,091h,010h,010h	; b6ca  .........\.4R...
	defb 000h,000h,03fh,000h,01fh,010h,010h,01fh,010h,010h,01fh,000h,000h,07fh,000h,000h	; b6da  ..?.............
	defb 080h,080h,0feh,080h,0fch,084h,084h,0fch,084h,084h,0fch,080h,080h,0ffh,080h,080h	; b6ea  ................
	defb 010h,010h,07ch,010h,07dh,054h,054h,07dh,055h,055h,07dh,011h,011h,07dh,011h,011h	; b6fa  ..|.}TT}UU}..}..
	defb 010h,028h,044h,082h,07dh,000h,000h,0ffh,029h,029h,029h,0ffh,029h,029h,029h,02bh	; b70a  .(D.}...))).)))+
	defb 000h,000h,07fh,040h,040h,01fh,000h,000h,000h,000h,00fh,000h,000h,000h,000h,07fh	; b71a  ...@@...........
	defb 080h,080h,0ffh,001h,001h,0fch,080h,080h,080h,080h,0f8h,080h,088h,084h,080h,0ffh	; b72a  ................
	defb 010h,010h,012h,015h,059h,052h,054h,051h,011h,011h,029h,024h,024h,020h,040h,007h	; b73a  ....YRTQ..)$$ @.
	defb 0e4h,028h,051h,08ah,004h,0fah,001h,0fch,004h,004h,0fch,000h,088h,048h,050h,0ffh	; b74a  .(Q..........HP.
	defb 000h,03fh,020h,020h,02fh,020h,020h,020h,027h,020h,020h,020h,02fh,020h,020h,03fh	; b75a  .?  /   '   /  ?
	defb 000h,0feh,002h,002h,0fah,082h,082h,082h,0f2h,082h,0a2h,092h,0fah,002h,002h,0feh	; b76a  ................
	defb 000h,000h,000h,000h,000h,000h,07fh,000h,000h,000h,000h,000h,000h,000h,000h,03fh	; b77a  ...............?
	defb 080h,080h,080h,080h,080h,080h,0ffh,080h,080h,080h,080h,080h,080h,080h,080h,0feh	; b78a  ................
	defb 008h,008h,01fh,019h,029h,049h,009h,07fh,009h,009h,009h,07fh,000h,014h,022h,041h	; b79a  ....)I........"A
	defb 000h,000h,0ffh,024h,024h,024h,024h,0ffh,024h,024h,024h,0ffh,000h,044h,022h,011h	; b7aa  ...$$$$.$$$..D".
	defb 000h,07eh,002h,002h,002h,002h,032h,00ah,004h,004h,00ah,009h,010h,010h,020h,041h	; b7ba  .~....2....... A
	defb 000h,0feh,002h,002h,042h,042h,044h,044h,028h,028h,010h,010h,028h,028h,044h,083h	; b7ca  ....BBDD((..((D.
	defb 009h,011h,021h,041h,001h,009h,011h,020h,053h,010h,010h,017h,010h,011h,010h,010h	; b7da  ..!A... S.......
	defb 0fch,004h,004h,0fch,004h,004h,0fch,000h,0feh,008h,008h,0ffh,008h,008h,088h,038h	; b7ea  ...............8
	defb 000h,000h,000h,000h,000h,01fh,010h,010h,010h,010h,010h,01fh,000h,014h,022h,041h	; b7fa  .............."A
	defb 080h,080h,0feh,080h,080h,0fch,004h,004h,004h,004h,004h,0fch,000h,044h,022h,011h	; b80a  .............D".

; ----------------------------------------------------------------------
; DATOS dibujos_cifras_grandes: Las diez cifras de 16 x 16. El 1 y el 2 valen
;   tambien para "PLAYER 1" y "PLAYER 2"
;   0xb81a..0xb95a  (320 bytes)
DATA_dibujos_cifras_grandes:
	defb 000h,007h,008h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,008h,007h,000h	; b81a  ................
	defb 000h,0e0h,010h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,0e0h,000h	; b82a  ................
	defb 000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; b83a  ................
	defb 000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0c0h,000h	; b84a  ................
	defb 000h,003h,00ch,010h,010h,010h,000h,000h,000h,003h,004h,008h,008h,010h,01fh,000h	; b85a  ................
	defb 000h,0e0h,018h,004h,004h,004h,004h,018h,0e0h,000h,000h,000h,000h,000h,0fch,000h	; b86a  ................
	defb 000h,003h,00ch,010h,010h,000h,000h,003h,000h,000h,000h,010h,010h,00ch,003h,000h	; b87a  ................
	defb 000h,0e0h,018h,004h,004h,004h,018h,0e0h,018h,004h,004h,004h,004h,018h,0e0h,000h	; b88a  ................
	defb 000h,000h,000h,000h,000h,000h,001h,002h,004h,008h,010h,01fh,000h,000h,000h,000h	; b89a  ................
	defb 000h,010h,030h,050h,090h,090h,010h,010h,010h,010h,010h,0fch,010h,010h,010h,000h	; b8aa  ..0P............
	defb 000h,00fh,008h,008h,008h,00bh,00ch,008h,000h,000h,000h,008h,008h,006h,001h,000h	; b8ba  ................
	defb 000h,0f8h,000h,000h,000h,0c0h,030h,008h,008h,004h,004h,008h,008h,030h,0c0h,000h	; b8ca  ......0......0..
	defb 000h,003h,004h,008h,008h,011h,016h,018h,010h,010h,010h,008h,008h,006h,001h,000h	; b8da  ................
	defb 000h,0e0h,010h,008h,000h,0c0h,030h,008h,008h,004h,004h,008h,008h,030h,0c0h,000h	; b8ea  ......0......0..
	defb 000h,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8fa  ................
	defb 000h,0fch,004h,008h,010h,020h,020h,040h,040h,080h,080h,080h,080h,080h,080h,000h	; b90a  .....  @@.......
	defb 000h,003h,00ch,010h,010h,010h,00ch,003h,00ch,010h,010h,010h,010h,00ch,003h,000h	; b91a  ................
	defb 000h,0e0h,018h,004h,004h,004h,018h,0e0h,018h,004h,004h,004h,004h,018h,0e0h,000h	; b92a  ................
	defb 000h,001h,006h,008h,008h,010h,010h,008h,008h,006h,001h,000h,008h,004h,003h,000h	; b93a  ................
	defb 000h,0c0h,030h,008h,008h,004h,004h,004h,00ch,034h,0c4h,008h,008h,010h,0e0h,000h	; b94a  ..0......4......

; ----------------------------------------------------------------------
; DATOS dibujos_recuadros: Las esquinas y los bordes de la pantalla de los
;   puntos
;   0xb95a..0xb9fa  (160 bytes)
DATA_dibujos_recuadros:
	defb 002h,002h,07fh,002h,000h,004h,044h,024h,015h,004h,004h,00ch,014h,064h,004h,004h	; b95a  ......D$.....d..
	defb 020h,020h,0ffh,020h,000h,010h,010h,010h,0ffh,010h,010h,010h,010h,010h,010h,0feh	; b96a    . ............
	defb 000h,01fh,010h,010h,017h,010h,017h,014h,014h,014h,017h,010h,020h,020h,02fh,040h	; b97a  ............  /@
	defb 000h,0fch,004h,064h,084h,084h,0f4h,094h,094h,094h,0f4h,084h,095h,0f5h,093h,011h	; b98a  ...d............
	defb 000h,03fh,021h,021h,03fh,021h,021h,03fh,020h,020h,020h,020h,020h,020h,020h,020h	; b99a  .?!!?!!?        
	defb 000h,07eh,042h,042h,07eh,042h,042h,07eh,002h,002h,002h,002h,002h,002h,002h,00eh	; b9aa  .~BB~BB~........
	defb 000h,004h,004h,004h,004h,006h,005h,004h,004h,004h,004h,004h,004h,004h,004h,000h	; b9ba  ................
	defb 000h,008h,004h,020h,010h,000h,080h,060h,010h,008h,000h,000h,000h,000h,000h,000h	; b9ca  ... ...`........
	defb 000h,000h,01fh,000h,000h,000h,03fh,000h,000h,000h,000h,000h,000h,000h,007h,000h	; b9da  ......?.........
	defb 000h,000h,0fch,000h,000h,000h,0feh,002h,002h,004h,004h,008h,030h,0c0h,000h,000h	; b9ea  ............0...

; ----------------------------------------------------------------------
; DATOS caracteres_del_menu: El titulo y las letras del menu
;   0xb9fa..0xbb3a  (320 bytes)
DATA_caracteres_del_menu:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9fa  ................
	defb 03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba0a  ?...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch	; ba1a  .......?........
	defb 003h,007h,00fh,00fh,00fh,00fh,00fh,00fh,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ba2a  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,007h,003h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0c0h	; ba3a  ................
	defb 0f9h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f9h,09fh,00fh,00fh,00fh,00fh,00fh,00fh,09fh	; ba4a  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ba5a  ................
	defb 03ch,07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,03ch	; ba6a  <~............~<
	defb 0c0h,0e0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0f7h,0f3h,0f3h,0f1h,0f1h,0f0h,0e0h,0c0h	; ba7a  ................
	defb 09fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f9h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ba8a  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f9h,0f8h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; ba9a  ................
	defb 003h,007h,00fh,00fh,00fh,00fh,00fh,09fh,09fh,00fh,00fh,00fh,00fh,00fh,007h,003h	; baaa  ................
	defb 000h,03ch,066h,060h,060h,060h,066h,03ch,000h,07ch,066h,066h,066h,066h,066h,07ch	; baba  .<f```f<.|fffff|
	defb 000h,03ch,066h,060h,06eh,066h,066h,03eh,000h,018h,018h,018h,018h,018h,018h,018h	; baca  .<f`nff>........
	defb 000h,066h,06ch,078h,070h,078h,06ch,066h,000h,066h,066h,076h,07eh,06eh,066h,066h	; bada  .flxpxlf.ffv~nff
	defb 000h,042h,066h,07eh,07eh,066h,066h,066h,000h,03ch,066h,066h,066h,066h,066h,03ch	; baea  .Bf~~fff.<fffff<
	defb 000h,03ch,066h,060h,03ch,006h,066h,03ch,000h,07eh,018h,018h,018h,018h,018h,018h	; bafa  .<f`<.f<.~......
	defb 000h,066h,066h,066h,066h,066h,07eh,07eh,000h,066h,066h,066h,066h,07eh,03ch,018h	; bb0a  .fffff~~.ffff~<.
	defb 000h,010h,030h,07fh,0ffh,07fh,030h,010h,000h,008h,00ch,0feh,0ffh,0feh,00ch,008h	; bb1a  ..0...0.........
	defb 000h,000h,000h,000h,000h,000h,018h,018h,03ch,042h,099h,0a1h,0a1h,099h,042h,03ch	; bb2a  ........<B....B<

; ----------------------------------------------------------------------
; DATOS pantalla_del_menu: El menu: columna, fila y caracteres
;   0xbb3a..0xbc5b  (289 bytes)
DATA_pantalla_del_menu:
	defb 003h,000h,034h,020h,018h,01bh,01bh,000h,018h,01fh,037h,032h,01fh,037h,034h,021h	; bb3a  ..4 ......72.74!
	defb 01bh,01fh,01dh,000h,032h,037h,036h,020h,036h,01dh,021h,020h,0ffh,003h,002h,002h	; bb4a  ....276 6.! ....
	defb 001h,003h,006h,001h,001h,007h,002h,007h,000h,002h,001h,003h,006h,001h,001h,007h	; bb5a  ................
	defb 002h,010h,00eh,006h,003h,006h,001h,001h,007h,0ffh,003h,003h,001h,00ah,001h,00ch	; bb6a  ................
	defb 001h,00bh,00dh,001h,00dh,000h,001h,00ah,001h,00ch,001h,00bh,00dh,001h,001h,001h	; bb7a  ................
	defb 00ch,001h,00ch,001h,017h,009h,0ffh,003h,004h,001h,001h,005h,00ch,001h,001h,00dh	; bb8a  ................
	defb 001h,00dh,000h,001h,001h,005h,00ch,001h,001h,00dh,001h,001h,001h,00ch,001h,00ch	; bb9a  ................
	defb 001h,0ffh,003h,005h,001h,015h,000h,00ch,001h,012h,00dh,001h,00dh,000h,001h,015h	; bbaa  ................
	defb 000h,00ch,001h,012h,00dh,001h,001h,001h,00ch,001h,00ch,001h,016h,007h,0ffh,003h	; bbba  ................
	defb 006h,004h,009h,000h,008h,005h,008h,009h,004h,009h,000h,004h,009h,000h,008h,005h	; bbca  ................
	defb 008h,009h,004h,011h,00fh,008h,005h,008h,001h,001h,009h,0ffh,007h,007h,027h,000h	; bbda  ..............'.
	defb 029h,031h,030h,02bh,000h,035h,026h,01ch,01fh,01eh,034h,021h,020h,022h,019h,034h	; bbea  )10+.5&...4! ".4
	defb 0ffh,006h,00ch,049h,038h,052h,053h,054h,055h,056h,057h,0ffh,012h,00ch,04ah,038h	; bbfa  ...I8RSTUVW...J8
	defb 052h,053h,054h,055h,056h,057h,040h,0ffh,007h,00eh,053h,056h,043h,056h,053h,049h	; bc0a  RSTUVW@...SVCVSI
	defb 0ffh,013h,00eh,053h,056h,043h,056h,053h,049h,0ffh,007h,010h,053h,056h,043h,056h	; bc1a  ...SVCVSI...SVCV
	defb 053h,04ah,0ffh,013h,010h,053h,056h,043h,056h,053h,04ah,0ffh,007h,012h,053h,056h	; bc2a  SJ...SVCVSJ...SV
	defb 043h,056h,053h,04bh,0ffh,013h,012h,053h,056h,043h,056h,053h,04bh,0ffh,007h,014h	; bc3a  CVSK...SVCVSK...
	defb 053h,056h,043h,056h,053h,04ch,0ffh,013h,014h,053h,056h,043h,056h,053h,04ch,0ffh	; bc4a  SVCVSL...SVCVSL.
	defb 0ffh	; bc5a

; ======================================================================
; CODIGO 0xbc5b..0xbd3c  (225 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; ----------------------------------------------------------------------
interrupcion:		; Sesenta veces por segundo
	di			;bc5b
	push af			;bc5c
	push bc			;bc5d
	push de			;bc5e
	push hl			;bc5f
	ld hl,0f22ch		;bc60   ; las tres voces
	xor a			;bc63
	call una_voz		;bc64
	ld hl,0f23ch		;bc67
	ld a,001h		;bc6a
	call una_voz		;bc6c
	ld hl,0f24ch		;bc6f
	ld a,002h		;bc72
	call una_voz		;bc74
	call al_chip		;bc77   ; y lo manda todo de una vez
	pop hl			;bc7a
	pop de			;bc7b
	pop bc			;bc7c
	pop af			;bc7d
	jp 0f204h		;bc7e   ; lo que hubiera antes en el gancho
una_voz:
	ld (0f200h),a		;bc81
	ld a,(hl)			;bc84
	and a			;bc85
	ret nz			;bc86   ; parada
	inc hl			;bc87
	ld a,(hl)			;bc88
	sub 001h		;bc89
	ld (hl),a			;bc8b
	ret nc			;bc8c   ; la nota sigue
	inc hl			;bc8d   ; vuelve a contar la duracion
	inc hl			;bc8e
	ld a,(hl)			;bc8f
	dec hl			;bc90
	dec hl			;bc91
	ld (hl),a			;bc92
	inc hl			;bc93
	inc hl			;bc94
siguiente_orden:
	call lee_un_byte		;bc95
	cp 080h		;bc98
	jp nc,ordenes_de_la_musica		;bc9a   ; no es una nota
	and a			;bc9d
	jp z,callada		;bc9e   ; cero: silencio
	push hl			;bca1
	ld bc,00c00h		;bca2   ; doce notas por octava
	dec a			;bca5
L_BCA6:
	inc c			;bca6   ; una octava menos
	sub b			;bca7
	jp nc,L_BCA6		;bca8
	add a,b			;bcab   ; la nota dentro de la octava
	add a,a			;bcac
	ld e,a			;bcad
	xor a			;bcae
	ld d,a			;bcaf
	ld hl,0be23h		;bcb0
	add hl,de			;bcb3
	ld e,(hl)			;bcb4
	inc hl			;bcb5
	ld d,(hl)			;bcb6
	ld b,c			;bcb7
baja_de_octava:
	dec b			;bcb8
	jr z,redondea		;bcb9
	srl d		;bcbb   ; la mitad: una octava mas arriba
	rr e		;bcbd
	rra			;bcbf
	jp baja_de_octava		;bcc0
redondea:
	cp 081h		;bcc3
	jr c,pone_el_tono		;bcc5
	inc de			;bcc7
pone_el_tono:
	ld h,d			;bcc8
	ld l,e			;bcc9
	ld a,(0f200h)		;bcca
	ld d,a			;bccd
	add a,a			;bcce   ; dos registros por voz
	ld e,l			;bccf
	call apunta_registro		;bcd0   ; guarda un registro del sonido
	inc a			;bcd3
	ld e,h			;bcd4
	call apunta_registro		;bcd5   ; guarda un registro del sonido
	ld a,d			;bcd8
	pop hl			;bcd9
	inc hl			;bcda
	ld e,(hl)			;bcdb
	dec hl			;bcdc
	add a,008h		;bcdd   ; y el volumen
apunta_registro:		; Lo escribe luego, si ha cambiado
	push hl			;bcdf
	push bc			;bce0
	ld hl,0f20ch		;bce1   ; el valor
	ld b,000h		;bce4
	ld c,a			;bce6
	add hl,bc			;bce7
	ld (hl),e			;bce8
	ld c,010h		;bce9
	add hl,bc			;bceb   ; y su marca, dieciseis mas alla
	inc a			;bcec
	ld (hl),a			;bced   ; marcado: ha cambiado
	dec a			;bcee
	pop bc			;bcef
	pop hl			;bcf0
	ret			;bcf1
ordenes_de_la_musica:
	cp 0c0h		;bcf2   ; 80h a BFh: cuanto duran las notas
	jr c,duracion		;bcf4
	jr z,para_la_voz		;bcf6   ; C0h: para la voz
	cp 0d0h		;bcf8
	jr c,volumen		;bcfa   ; C1h a CFh: el volumen
	cp 0e0h		;bcfc   ; DFh: vuelta al principio
	jr c,vuelta_al_principio		;bcfe
	cp 0f0h		;bd00   ; F0h: la duracion, en el byte siguiente
	jp z,duracion_larga		;bd02
	cp 0ffh		;bd05   ; FFh: se acabo
	jp z,fin_de_la_voz		;bd07
	jr L_BD33		;bd0a
duracion:
	sub 07fh		;bd0c
L_BD0E:
	dec hl			;bd0e
	dec hl			;bd0f
	ld (hl),a			;bd10   ; con la que se cuenta cada nota
	inc hl			;bd11
	inc hl			;bd12
	jr L_BD33		;bd13
para_la_voz:
	call al_principio		;bd15   ; vuelve al principio de la voz
	call marca_callada		;bd18
callada:
	ld a,(0f200h)		;bd1b
	add a,008h		;bd1e
	ld e,000h		;bd20
	jp apunta_registro		;bd22   ; guarda un registro del sonido
volumen:
	sub 0c0h		;bd25
	inc hl			;bd27
	ld (hl),a			;bd28
	dec hl			;bd29
	jr L_BD33		;bd2a
vuelta_al_principio:
	cp 0dfh		;bd2c
	jr nz,L_BD33		;bd2e
	call al_principio		;bd30   ; vuelve al principio de la voz
L_BD33:
	jp siguiente_orden		;bd33
duracion_larga:
	call lee_un_byte		;bd36
	ld (hl),a			;bd39
	jr L_BD0E		;bd3a

; ----------------------------------------------------------------------
; DATOS hueco: Cinco bytes que no se ejecutan
;   0xbd3c..0xbd41  (5 bytes)
DATA_hueco:
	defb 0cdh,0dfh,0bch,018h,0f2h	; bd3c

; ======================================================================
; CODIGO 0xbd41..0xbe1e  (221 bytes)
; ======================================================================


fin_de_la_voz:
	call callada		;bd41
marca_callada:
	ld a,0ffh		;bd44
apunta_como_esta:
	dec hl			;bd46
	dec hl			;bd47
	dec hl			;bd48
	ld (hl),a			;bd49   ; el primer byte de la voz: 0, suena; FF, no
	inc hl			;bd4a
	inc hl			;bd4b
	inc hl			;bd4c
	ret			;bd4d
lee_un_byte:
	inc hl			;bd4e
	inc hl			;bd4f
	ld c,(hl)			;bd50   ; por donde va
	inc hl			;bd51
	ld b,(hl)			;bd52
	ld a,(bc)			;bd53
	inc bc			;bd54
guarda_por_donde_va:
	ld (hl),b			;bd55   ; donde leera la proxima vez
	dec hl			;bd56
	ld (hl),c			;bd57
	dec hl			;bd58
	dec hl			;bd59
	ret			;bd5a
al_principio:
	ld bc,00005h		;bd5b
	add hl,bc			;bd5e
L_BD5F:
	ld b,(hl)			;bd5f
	dec hl			;bd60
	ld c,(hl)			;bd61
	dec hl			;bd62
	jr guarda_por_donde_va		;bd63
al_chip:
	ld b,00eh		;bd65   ; catorce registros
	ld hl,0f229h		;bd67
	ld de,0f219h		;bd6a
L_BD6D:
	xor a			;bd6d
	cp (hl)			;bd6e
	jr z,L_BD7C		;bd6f   ; este no ha cambiado
	ld (hl),a			;bd71   ; ya esta
	ld c,e			;bd72
	ld a,(de)			;bd73
	ld e,a			;bd74
	ld a,b			;bd75
	dec a			;bd76
	call 00093h		;bd77   ; BIOS WRTPSG - Writes data to PSG-register
	di			;bd7a
	ld e,c			;bd7b
L_BD7C:
	dec hl			;bd7c
	dec de			;bd7d
	djnz L_BD6D		;bd7e
	ret			;bd80
manda_a_las_voces:		; Dos bits por voz: 0 nada, 1 parar, 2 empezar, 3 seguir
	di			;bd81
	push af			;bd82
	push bc			;bd83
	push de			;bd84
	push hl			;bd85
	ld d,a			;bd86
	ld hl,0f22fh		;bd87   ; la ultima voz, y hacia atras
	and 040h		;bd8a
	ld (0f202h),a		;bd8c
	ld b,003h		;bd8f
L_BD91:
	push bc			;bd91
	call manda_a_una_voz		;bd92
	pop bc			;bd95
	djnz L_BD91		;bd96
	jp L_BE61		;bd98
manda_a_una_voz:
	ld a,b			;bd9b
	dec a			;bd9c
	ld (0f200h),a		;bd9d
	ld a,d			;bda0
	and 003h		;bda1
	jr z,L_BDB9		;bda3   ; nada
	cp 001h		;bda5
	jr z,L_BDC2		;bda7   ; parar
	sub 003h		;bda9
	jr z,L_BDB6		;bdab   ; seguir
	call al_principio		;bdad   ; empezar
	xor a			;bdb0
	dec hl			;bdb1
	dec hl			;bdb2
	ld (hl),a			;bdb3
	inc hl			;bdb4
	inc hl			;bdb5
L_BDB6:
	call apunta_como_esta		;bdb6
L_BDB9:
	ld a,d			;bdb9
	rrca			;bdba   ; los dos bits siguientes
	rrca			;bdbb
	ld bc,00010h		;bdbc   ; la voz siguiente
	add hl,bc			;bdbf
	ld d,a			;bdc0
	ret			;bdc1
L_BDC2:
	ld b,a			;bdc2
	ld a,(0f202h)		;bdc3
	and a			;bdc6
	call z,callada		;bdc7   ; la calla
	ld a,b			;bdca
	jr L_BDB6		;bdcb
prepara_voz:		; A, cual; DE, su musica
	di			;bdcd
	ld hl,0f234h		;bdce
	ld bc,00010h		;bdd1
	and a			;bdd4
	jr z,L_BDE1		;bdd5   ; la primera
	add hl,bc			;bdd7
	cp 001h		;bdd8
	jr z,L_BDE1		;bdda
	cp 003h		;bddc
	ccf			;bdde
	ret c			;bddf   ; no hay mas de tres
	add hl,bc			;bde0
L_BDE1:
	ld (hl),d			;bde1
	dec hl			;bde2
	ld (hl),e			;bde3
	inc hl			;bde4
	jp L_BD5F		;bde5
sonido_a_cero:
	di			;bde8
	ld bc,00010h		;bde9   ; los valores
	ld hl,0f20ch		;bdec
	ld de,0f20dh		;bdef
	xor a			;bdf2
	ld (hl),a			;bdf3
	ldir		;bdf4
	ld a,0b8h		;bdf6   ; las tres voces, sin ruido
	ld (0f213h),a		;bdf8
	ld bc,0000fh		;bdfb   ; y las marcas, para que se escriban todos
	ld a,001h		;bdfe
	ld (hl),a			;be00
	ldir		;be01
	call al_chip		;be03
	ld de,0f22ch		;be06   ; las tres voces
	call voz_nueva		;be09
	ld de,0f23ch		;be0c
	call voz_nueva		;be0f
	ld de,0f24ch		;be12
voz_nueva:
	ld hl,0be1eh		;be15
	ld bc,00005h		;be18
	ldir		;be1b
	ret			;be1d

; ----------------------------------------------------------------------
; DATOS valores_de_una_voz: Con que empieza cada voz
;   0xbe1e..0xbe23  (5 bytes)
DATA_valores_de_una_voz:
	defb 0ffh,010h,000h,010h,00ah	; be1e

; ----------------------------------------------------------------------
; DATOS tonos: Los doce tonos de la octava mas grave
;   0xbe23..0xbe3b  (24 bytes)
DATA_tonos:
	defb 05dh,00dh,09ch,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,002h,00ah,073h,009h,0ebh,008h	; be23  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h	; be33  k.......

; ======================================================================
; CODIGO 0xbe3b..0xbe66  (43 bytes)
; ======================================================================


engancha:
	di			;be3b
	push af			;be3c
	push bc			;be3d
	push de			;be3e
	push hl			;be3f
	ld hl,(0fd9fh)		;be40   ; el gancho del reloj
	ld bc,0bc5bh		;be43
	and a			;be46
	sbc hl,bc		;be47
	jr z,L_BE61		;be49   ; ya estaba
	ld hl,0fd9fh		;be4b   ; el gancho del reloj
	ld de,0f204h		;be4e
	ld bc,00006h		;be51   ; guarda lo que hubiera
	ldir		;be54
	ld hl,0be66h		;be56   ; y pone el salto
	ld de,0fd9fh		;be59   ; el gancho del reloj
	ld bc,00003h		;be5c
	ldir		;be5f
L_BE61:
	pop hl			;be61
	pop de			;be62
	pop bc			;be63
	pop af			;be64
	ret			;be65

; ----------------------------------------------------------------------
; DATOS salto_del_gancho: JP BC5B, para copiarlo en FD9F
;   0xbe66..0xbe69  (3 bytes)
DATA_salto_del_gancho:
	defb 0c3h,05bh,0bch	; be66

; ======================================================================
; CODIGO 0xbe69..0xbe94  (43 bytes)
; ======================================================================


ruido:		; C, cual, por ocho
	push af			;be69
	push bc			;be6a
	push de			;be6b
	push hl			;be6c
	ld hl,0be94h		;be6d
	ld b,000h		;be70
	add hl,bc			;be72
	ld a,004h		;be73   ; los tres primeros, para la voz C y el ruido
	ld b,003h		;be75
L_BE77:
	ld e,(hl)			;be77
	call 00093h		;be78   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;be7b
	inc hl			;be7c
	djnz L_BE77		;be7d
	ld e,(hl)			;be7f
	ld a,007h		;be80   ; que voces suenan, y cual lleva ruido
	call 00093h		;be82   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;be85   ; volumen y envolvente
	inc hl			;be87
	ld b,004h		;be88
L_BE8A:
	ld e,(hl)			;be8a
	call 00093h		;be8b   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;be8e
	inc hl			;be8f
	djnz L_BE8A		;be90
	jr $-49		;be92

; ----------------------------------------------------------------------
; DATOS ruidos: Cinco ruidos: registros 4, 5, 6, 7 y de 10 a 13
;   0xbe94..0xbebc  (40 bytes)
DATA_ruidos:
	defb 020h,000h,006h,0b8h,010h,080h,000h,000h,060h,004h,006h,0b8h,010h,080h,020h,000h	; be94   .......`..... .
	defb 020h,000h,006h,09ch,010h,080h,008h,000h,050h,000h,006h,0b8h,010h,080h,002h,00ah	; bea4   .......P.......
	defb 060h,000h,006h,0b8h,010h,080h,008h,000h	; beb4  `.......

; ----------------------------------------------------------------------
; DATOS musica_a: La primera voz
;   0xbebc..0xbef5  (57 bytes)
DATA_musica_a:
	defb 0c8h,0f0h,004h,087h,03ch,000h,03fh,087h,03eh,000h,03ah,087h,03ch,000h,03fh,087h	; bebc  ....<.?.>.:.<.?.
	defb 03eh,000h,03ah,08bh,03ch,000h,087h,03ah,000h,03ah,08bh,03ch,000h,087h,037h,000h	; becc  >.:.<..:.:.<..7.
	defb 037h,097h,035h,000h,037h,08bh,039h,000h,087h,035h,000h,035h,087h,037h,087h,000h	; bedc  7.5.7.9..5.5.7..
	defb 087h,035h,087h,000h,08fh,037h,08fh,000h,0dfh	; beec  .5...7...

; ----------------------------------------------------------------------
; DATOS musica_b: La segunda
;   0xbef5..0xbf31  (60 bytes)
DATA_musica_b:
	defb 0c8h,0f0h,004h,087h,024h,087h,000h,087h,01fh,087h,000h,087h,024h,087h,000h,087h	; bef5  ....$.......$...
	defb 01fh,087h,000h,08bh,01bh,000h,08bh,01dh,000h,08bh,01fh,000h,08bh,021h,000h,023h	; bf05  .............!.#
	defb 087h,000h,021h,01fh,087h,000h,021h,023h,087h,000h,021h,01fh,087h,000h,021h,087h	; bf15  ..!...!#..!...!.
	defb 01fh,000h,02ah,02bh,01eh,087h,000h,08fh,01fh,08fh,000h,0dfh	; bf25  ..*+........

; ----------------------------------------------------------------------
; DATOS firma: "Music data by Bug Bird  Effect and sound routine by Mai" y
;   "ASCII PACKAGE SECT 1983 10 25". No lo lee nadie
;   0xbf31..0xbf89  (88 bytes)
DATA_firma:
	defb 04dh,075h,073h,069h,063h,020h,064h,061h,074h,061h,020h,062h,079h,020h,042h,075h	; bf31  Music data by Bu
	defb 067h,020h,042h,069h,072h,064h,020h,020h,045h,066h,066h,065h,063h,074h,020h,061h	; bf41  g Bird  Effect a
	defb 06eh,064h,020h,073h,06fh,075h,06eh,064h,020h,072h,06fh,075h,074h,069h,06eh,065h	; bf51  nd sound routine
	defb 020h,062h,079h,020h,04dh,061h,069h,0e9h,020h,041h,053h,043h,049h,049h,020h,050h	; bf61   by Mai. ASCII P
	defb 041h,043h,04bh,041h,047h,045h,020h,053h,045h,043h,054h,020h,031h,039h,038h,033h	; bf71  ACKAGE SECT 1983
	defb 020h,031h,030h,020h,032h,035h,020h,0ffh	; bf81   10 25 .

; ----------------------------------------------------------------------
; DATOS relleno_final: FF, ceros y un 80h
;   0xbf89..0xc000  (119 bytes)
DATA_relleno_final:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfb9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfc9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfd9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfe9  ................
	defb 000h,000h,000h,000h,000h,000h,080h	; bff9
