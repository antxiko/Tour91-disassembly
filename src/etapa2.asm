; ==========================================================================
; TOUR 91 - MSX (Topo Soft) - la etapa de llanos
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01200


; ======================================================================
; CODIGO 0x1200..0x1206  (6 bytes)
; ======================================================================


entrada:		; Lo que llama el lector
	jp empieza		;1200   ; guarda los registros y prepara la pantalla
entrada_de_los_textos:		; La usa el lector para sus letreros
	jp escribe_los_textos		;1203   ; columna, linea y texto, hasta un 0xFF

; ----------------------------------------------------------------------
; DATOS suelto_1206: Suelto 1206
;   0x1206..0x1207  (1 bytes)
DATA_suelto_1206:
	defb 0c9h	; 1206

; ======================================================================
; CODIGO 0x1207..0x1249  (66 bytes)
; ======================================================================


interrupcion:		; Musica, relojes, pedales y, si la vista esta lista, a la pantalla
	push af			;1207   ; guarda A y banderas mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	in a,(099h)		;1208   ; al VDP
	and a			;120a   ; es cero? (al VDP)
	jp p,no_era_del_vdp		;120b   ; salta: no era del vdp
	push hl			;120e   ; guarda HL mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	push de			;120f   ; guarda DE mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	push bc			;1210   ; guarda BC mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	exx			;1211   ; cambia al otro juego de registros
	ex af,af'			;1212   ; guarda A en el otro juego
	push af			;1213   ; guarda A y banderas mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	push hl			;1214   ; guarda HL mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	push de			;1215   ; guarda DE mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	push bc			;1216   ; guarda BC mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	push ix		;1217   ; guarda IX mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	push iy		;1219   ; guarda IY mientras llama a los_dos_relojes y toca_si_no_se_ha_quitado
	call los_dos_relojes		;121b   ; el tuyo y el del mejor
	call toca_si_no_se_ha_quitado		;121e   ; toca si no se ha quitado
	ld a,(01c86h)		;1221   ; si corren los relojes
	and a			;1224   ; es cero? (si corren los relojes)
	jr z,acaba_la_interrupcion		;1225   ; si: acaba la interrupcion
	call los_dos_relojes_2		;1227   ; el tuyo y el del mejor
acaba_la_interrupcion:		; Acaba la interrupcion
	call ensenia_si_toca		;122a   ; si la vista nueva esta lista, a la pantalla
	pop iy		;122d   ; IY otra vez, como en 0x1219
	pop ix		;122f   ; IX otra vez, como en 0x1217
	pop bc			;1231   ; BC otra vez, como en 0x1216
	pop de			;1232   ; DE otra vez, como en 0x1215
	pop hl			;1233   ; HL otra vez, como en 0x1214
	pop af			;1234   ; A y banderas otra vez, como en 0x1213
	ex af,af'			;1235   ; guarda A en el otro juego
	exx			;1236   ; cambia al otro juego de registros: al VDP
	pop bc			;1237   ; BC otra vez: al VDP
	pop de			;1238   ; DE otra vez: al VDP
	pop hl			;1239   ; HL otra vez: al VDP
	in a,(099h)		;123a   ; al VDP
	ld a,(01249h)		;123c   ; el registro 1
	out (099h),a		;123f   ; al VDP
	ld a,081h		;1241
	out (099h),a		;1243   ; al VDP
no_era_del_vdp:		; No era del vdp
	pop af			;1245   ; A y banderas otra vez: si la vista esta lista
	ei			;1246   ; vuelven las interrupciones, y con ellas la musica
	reti		;1247

; ----------------------------------------------------------------------
; DATOS encendida_y_borde: Los registros 1 y 7
;   0x1249..0x1255  (12 bytes)
DATA_encendida_y_borde:
	defb 0e2h,000h,0cdh,021h,016h,0d3h,099h,03eh,087h,0d3h,099h,0c9h	; 1249  ...!...>....

; ======================================================================
; CODIGO 0x1255..0x128c  (55 bytes)
; ======================================================================


ensenia_si_toca:		; Si la vista nueva esta lista, a la pantalla
	ld a,(02bdah)		;1255   ; si la vista esta lista
	ld b,a			;1258   ; si la vista esta lista, a B
	xor a			;1259   ; A a cero, para si la vista esta lista
	ld (02bdah),a		;125a   ; guarda si la vista esta lista
	inc a			;125d
	cp b			;125e   ; A, contra si la vista esta lista
	jr nz,vista_sin_acabar		;125f   ; no: vista sin acabar
	call vista_a_la_vram		;1261   ; veinticuatro casillas de arriba abajo, en tres tercios
vista_sin_acabar:		; Vista sin acabar
	ret			;1264   ; aun se esta pintando: se ve la de antes
linea_de_debajo:		; HL, en la VRAM con las casillas por columnas
	inc l			;1265
	ld a,l			;1266
	and 03fh		;1267   ; A: solo los bits de 0x3F
	ret nz			;1269   ; sale de linea_de_debajo si no es cero
	ld a,l			;126a
	sub 040h		;126b   ; A - 0x40
	ld l,a			;126d
	ld a,h			;126e
	add a,008h		;126f   ; A + 8
	ld h,a			;1271
	ret			;1272   ; fin de linea_de_debajo
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1273   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1274
	and 0f8h		;1275   ; A: solo los bits de 0xF8
	ld l,a			;1277
	ld h,000h		;1278   ; H a cero, para multiplicar solo L
	add hl,hl			;127a   ; HL x 2, y quedan 2
	add hl,hl			;127b   ; HL x 2, y quedan 1
	add hl,hl			;127c   ; HL x 2, y ya esta
	ld a,b			;127d
	and 03fh		;127e   ; A: solo los bits de 0x3F
	or l			;1280
	ld l,a			;1281
	ld a,b			;1282
	and 0c0h		;1283   ; A: solo los bits de 0xC0
	rrca			;1285   ; A: gira a la derecha
	rrca			;1286   ; A: gira a la derecha
	rrca			;1287   ; A: gira a la derecha
	or h			;1288   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;1289
	pop af			;128a   ; A y banderas otra vez, como en 0x1273
	ret			;128b   ; fin de casilla_a_vram

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_128C: Trozo sin usar 128C
;   0x128c..0x12a8  (28 bytes)
DATA_trozo_sin_usar_128C:
	defb 079h,0e6h,0f8h,00fh,00fh,00fh,068h,026h,000h,029h,029h,029h,029h,029h,04fh,03ah	; 128c  y.....h&.)))))O:
	defb 09ch,02bh,0e6h,003h,081h,085h,06fh,07ch,0ceh,0a3h,067h,0c9h	; 129c  .+....o|..g.

; ======================================================================
; CODIGO 0x12a8..0x133e  (150 bytes)
; ======================================================================


sitio_en_la_vista:		; De la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ld a,c			;12a8
	and 0f8h		;12a9   ; A: solo los bits de 0xF8
	rrca			;12ab   ; A: gira a la derecha
	rrca			;12ac   ; A: gira a la derecha
	rrca			;12ad   ; A: gira a la derecha
	ld l,b			;12ae
	ld h,000h		;12af   ; H a cero, para multiplicar solo L
	add hl,hl			;12b1   ; HL x 2, y quedan 4
	add hl,hl			;12b2   ; HL x 2, y quedan 3
	add hl,hl			;12b3   ; HL x 2, y quedan 2
	add hl,hl			;12b4   ; HL x 2, y quedan 1
	add hl,hl			;12b5   ; HL x 2, y ya esta
	ld c,a			;12b6
	ld a,(02b9ch)		;12b7   ; el rincon de la vista
	and 003h		;12ba   ; el rincon de la vista: solo los bits de 3
	add a,c			;12bc   ; el rincon de la vista + C
	add a,l			;12bd
	ld l,a			;12be
	ld a,h			;12bf   ; H a cero, para multiplicar solo L, a A
	adc a,0a0h		;12c0   ; H a cero, para multiplicar solo L + 0xA0, con el acarreo
	ld h,a			;12c2   ; H a cero, para multiplicar solo L, a H
	dec hl			;12c3   ; HL, al byte de antes
	dec hl			;12c4   ; HL, al byte de antes
	dec hl			;12c5   ; HL, al byte de antes
	ret			;12c6   ; fin de sitio_en_la_vista
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;12c7   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;12c8   ; guarda DE mientras llama a color_del_msx y llena_la_vram
una_casilla_del_dibujo:		; Una casilla del dibujo
	push bc			;12c9   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;12ca   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;12cb   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;12ce   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;12cf
	call llena_la_vram		;12d2   ; BC bytes con el valor de A
	ld bc,00040h		;12d5   ; 64: para sumarlo
	add hl,bc			;12d8   ; HL + 64: para sumarlo
	ex de,hl			;12d9   ; HL pasa a DE, y al reves
	inc hl			;12da   ; HL al byte siguiente, para la proxima
	pop bc			;12db   ; BC otra vez, como en 0x12C9
	dec c			;12dc
	jp nz,una_casilla_del_dibujo		;12dd   ; no: una casilla del dibujo
	pop de			;12e0   ; DE otra vez: HL, en la VRAM con las casillas por columnas
	ld bc,00007h		;12e1   ; 7: para sumarlo
	ex de,hl			;12e4   ; HL pasa a DE, y al reves
	add hl,bc			;12e5   ; HL + 7: para sumarlo
	call linea_de_debajo		;12e6   ; HL, en la VRAM con las casillas por columnas
	ex de,hl			;12e9   ; HL pasa a DE: HL, en la VRAM con las casillas por columnas
	pop bc			;12ea   ; BC otra vez, como en 0x12C7
	djnz colores_de_un_dibujo		;12eb   ; repite desde 0x12C7, B vueltas: el color del Spectrum que hay en A
	ret			;12ed   ; fin de una_casilla_del_dibujo
dibujo_de_un_color:		; B y C, el sitio; D y E, el tamano
	push hl			;12ee   ; guarda HL, que saldra en DE
	call casilla_a_vram		;12ef   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;12f2
	ld c,e			;12f3
	add a,a			;12f4   ; de casillas a lineas
	add a,a			;12f5   ; de casillas a lineas
	add a,a			;12f6   ; de casillas a lineas
	ld b,a			;12f7
	pop de			;12f8   ; DE, con lo que habia en HL
una_linea_del_dibujo:		; Una linea del dibujo
	push bc			;12f9   ; guarda BC mientras llama a un_byte_a_vram y linea_de_debajo
	push hl			;12fa   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;12fb
un_byte_del_dibujo:		; Un byte del dibujo
	push bc			;12fd   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;12fe   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;12ff   ; A, en HL
	ld c,040h		;1302
	add hl,bc			;1304   ; HL + BC
	inc de			;1305   ; DE al byte siguiente, para la proxima
	pop bc			;1306   ; BC otra vez: HL, en la VRAM con las casillas por columnas
	dec c			;1307
	jp nz,un_byte_del_dibujo		;1308   ; no: un byte del dibujo
	pop hl			;130b   ; HL otra vez: HL, en la VRAM con las casillas por columnas
	call linea_de_debajo		;130c   ; HL, en la VRAM con las casillas por columnas
	pop bc			;130f   ; BC otra vez, como en 0x12F9
	djnz una_linea_del_dibujo		;1310   ; repite desde 0x12F9, B vueltas
	ret			;1312   ; fin de un_byte_del_dibujo
escribe_en_grande:		; Cifras de 8 por 16, hasta un 0xFF
	call casilla_a_vram		;1313   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;1316   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
cifra_siguiente:		; Cifra siguiente
	ld a,(ix+000h)		;1317
	inc ix		;131a   ; IX al byte siguiente
	cp 0ffh		;131c   ; es 0xFF?
	ret z			;131e   ; sale de cifra_siguiente si es igual
	push de			;131f   ; guarda DE, que saldra en HL
	ld l,a			;1320
	ld h,000h		;1321   ; H a cero, para multiplicar solo L
	ld bc,01a71h		;1323
	sub 010h		;1326   ; A - 0x10
	ld l,a			;1328
	add hl,hl			;1329   ; HL x 2, y quedan 3
	add hl,hl			;132a   ; HL x 2, y quedan 2
	add hl,hl			;132b   ; HL x 2, y quedan 1
	add hl,hl			;132c   ; HL x 2, y ya esta
	dec h			;132d   ; H a cero, para multiplicar solo L - 1
	dec h			;132e   ; H a cero, para multiplicar solo L - 1
	add hl,bc			;132f   ; HL + dieciseis bytes cada una
	ld bc,00010h		;1330
	call copia_a_vram_2		;1333   ; BC bytes de HL a DE
	pop hl			;1336   ; HL, con lo que habia en DE
	ld bc,00040h		;1337   ; 64: para sumarlo
	add hl,bc			;133a   ; HL + 64: para sumarlo
	ex de,hl			;133b   ; HL pasa a DE, y al reves
	jr cifra_siguiente		;133c   ; cifra siguiente

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_133E: Trozo sin usar 133E
;   0x133e..0x1346  (8 bytes)
DATA_trozo_sin_usar_133E:
	defb 0cdh,046h,013h,032h,045h,013h,0c9h,000h	; 133e  .F.2E...

; ======================================================================
; CODIGO 0x1346..0x14c4  (382 bytes)
; ======================================================================


mira_el_mando:		; Un bit por direccion: derecha, izquierda, abajo, arriba, fuego y pausa
	ld a,(01000h)		;1346   ; si se juega con joystick
	and a			;1349   ; es cero? (si se juega con joystick)
	jr z,mira_el_teclado		;134a   ; si: las cinco teclas elegidas
	jp lee_el_joystick		;134c   ; lee el joystick
mira_el_teclado:		; Las cinco teclas elegidas
	ld ix,01002h		;134f   ; las teclas elegidas
	ld e,000h		;1353
	ld b,005h		;1355   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;1357   ; IX, su fila y su bit
	jr nz,tecla_sin_pulsar		;135a   ; no: tecla sin pulsar
	scf			;135c   ; acarreo: mira_las_cinco dice que no
	rl e		;135d   ; E: a la izquierda, con el acarreo
	jp tecla_siguiente		;135f   ; tecla siguiente
tecla_sin_pulsar:		; Tecla sin pulsar
	and a			;1362   ; mira si A es cero
	rl e		;1363   ; E: a la izquierda, con el acarreo
tecla_siguiente:		; Tecla siguiente
	inc ix		;1365   ; IX al byte siguiente: la tecla de la pausa
	inc ix		;1367   ; IX al byte siguiente: la tecla de la pausa
	djnz mira_las_cinco		;1369   ; repite desde 0x1357, 5 vueltas: IX, su fila y su bit
lee_la_tecla_de_las_granadas:		; Va aparte, y vale con teclado y con joystick
	ld ix,0100ch		;136b   ; la tecla de la pausa
	call mira_una_tecla		;136f   ; IX, su fila y su bit
	jr nz,guarda_los_mandos		;1372   ; no: guarda los mandos
	set 5,e		;1374   ; pone el bit 5 de E
guarda_los_mandos:		; Guarda los mandos
	ld a,e			;1376
	ret			;1377   ; fin de guarda_los_mandos
mira_una_tecla:		; IX, su fila y su bit
	ld a,(ix+000h)		;1378   ; la fila
	out (0aah),a		;137b   ; que fila del teclado
	in a,(0a9h)		;137d   ; la fila del teclado
	and (ix+001h)		;137f   ; el bit
	ret			;1382   ; fin de mira_una_tecla
lee_el_joystick:		; Lee el joystick
	ld a,007h		;1383
	out (0a0h),a		;1385   ; elige el registro del PSG
	in a,(0a2h)		;1387   ; lee del PSG
	or 0c0h		;1389   ; A, con los bits de 0xC0 puestos
	push af			;138b   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;138c
	out (0a0h),a		;138e   ; elige el registro del PSG
	pop af			;1390   ; A y banderas otra vez: su valor
	out (0a1h),a		;1391   ; su valor
	ld a,00eh		;1393
	out (0a0h),a		;1395   ; elige el registro del PSG
	in a,(0a2h)		;1397   ; lee del PSG
	ld e,000h		;1399
	rra			;139b   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_abajo		;139c   ; si: joystick abajo
	set 3,e		;139e   ; pone el bit 3 de E
joystick_abajo:		; Joystick abajo
	rra			;13a0   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_izquierda		;13a1   ; si: joystick izquierda
	set 2,e		;13a3   ; pone el bit 2 de E
joystick_izquierda:		; Joystick izquierda
	rra			;13a5   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_derecha		;13a6   ; si: joystick derecha
	set 1,e		;13a8   ; pone el bit 1 de E
joystick_derecha:		; Joystick derecha
	rra			;13aa   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_disparo		;13ab   ; si: joystick disparo
	set 0,e		;13ad   ; pone el bit 0 de E
joystick_disparo:		; Joystick disparo
	rra			;13af   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,junta_la_pausa		;13b0   ; si: junta la pausa
	set 4,e		;13b2   ; pone el bit 4 de E
junta_la_pausa:		; Junta la pausa
	ld a,e			;13b4
	jr lee_la_tecla_de_las_granadas		;13b5   ; va aparte, y vale con teclado y con joystick
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;13b7   ; mira las nueve filas
	jr z,espera_que_suelten		;13ba   ; si: todas
	ret			;13bc   ; fin de espera_que_suelten
espera_que_suelten_2:		; Todas
	call hay_alguna_tecla		;13bd   ; mira las nueve filas
	jr nz,espera_que_suelten_2		;13c0   ; no: todas
	ret			;13c2   ; fin de espera_que_suelten_2
una_fila_del_teclado:		; La fila A, entera
	push bc			;13c3   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;13c4
	di			;13c5   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;13c6   ; que fila del teclado
	and 0f0h		;13c8   ; A: solo los bits de 0xF0
	add a,c			;13ca
	out (0aah),a		;13cb   ; que fila del teclado
	in a,(0a9h)		;13cd   ; la fila del teclado
	ei			;13cf   ; vuelven las interrupciones, y con ellas la musica
	pop bc			;13d0   ; BC otra vez, como en 0x13C3
	ret			;13d1   ; fin de una_fila_del_teclado
hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;13d2
mira_una_fila_de_teclas:		; Mira una fila de teclas
	in a,(0aah)		;13d4   ; que fila del teclado
	and 0f0h		;13d6   ; A: solo los bits de 0xF0
	add a,c			;13d8
	out (0aah),a		;13d9   ; que fila del teclado
	in a,(0a9h)		;13db   ; la fila del teclado
	cp 0ffh		;13dd   ; es 0xFF? (la fila del teclado)
	ret nz			;13df   ; sale de mira_una_fila_de_teclas si no es igual (la fila del teclado)
	inc c			;13e0
	ld a,009h		;13e1
	cp c			;13e3
	ret z			;13e4   ; sale de mira_una_fila_de_teclas si es igual
	jr mira_una_fila_de_teclas		;13e5   ; mira una fila de teclas
pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;13e7   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;13ea
	ld bc,01800h		;13ed
	call llena_la_vram		;13f0   ; BC bytes con el valor de A
	ld hl,00000h		;13f3
	ld a,h			;13f6
	ld bc,01800h		;13f7
	call llena_la_vram		;13fa   ; BC bytes con el valor de A
	ld hl,01b00h		;13fd
	call quita_los_sprites		;1400   ; para el VDP en el primero que toque
	ret			;1403   ; fin de pantalla_de_un_color
quita_los_sprites:		; Para el VDP en el primero que toque
	ld a,0d0h		;1404
	call un_byte_a_vram		;1406   ; A, en HL
	ret			;1409   ; fin de quita_los_sprites
al_azar:		; Con el registro R
	push hl			;140a   ; guarda HL, que saldra en DE
	ld de,01759h		;140b
	cp 041h		;140e   ; 0x41?
	jr nc,letra_a_la_vram		;1410   ; no: letra a la vram
	ld de,01a21h		;1412   ; ocho bytes cada una
	cp 020h		;1415   ; 0x20?
	jr z,letra_a_la_vram		;1417   ; si: letra a la vram
	ld de,01788h		;1419   ; 6024: para sumarlo
letra_a_la_vram:		; Letra a la vram
	ld l,a			;141c
	ld h,000h		;141d   ; H a cero, para multiplicar solo L
	add hl,hl			;141f   ; HL x 2, y quedan 2
	add hl,hl			;1420   ; HL x 2, y quedan 1
	add hl,hl			;1421   ; HL x 2, y ya esta
	add hl,de			;1422   ; HL + DE
	pop de			;1423   ; DE, con lo que habia en HL
	push de			;1424   ; guarda DE, que saldra en HL
	ld bc,00008h		;1425
	call copia_a_vram_2		;1428   ; BC bytes de HL a DE
	exx			;142b   ; cambia al otro juego de registros
	push bc			;142c   ; guarda BC: hace falta para otra cosa
	exx			;142d   ; vuelve a los de antes
	pop bc			;142e   ; BC otra vez, como en 0x142C
	pop hl			;142f   ; HL, con lo que habia en DE
	ld a,h			;1430
	add a,020h		;1431   ; A + 0x20
	ld h,a			;1433
	ld a,c			;1434
	call color_del_msx		;1435   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1438
	call llena_la_vram		;143b   ; BC bytes con el valor de A
	ret			;143e   ; fin de letra_a_la_vram
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;143f   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;1442   ; lee el byte que toca
	exx			;1443   ; cambia al otro juego de registros
	ld c,a			;1444
	exx			;1445   ; vuelve a los de antes
	inc de			;1446   ; DE al byte siguiente, que es el que toca
letra_siguiente:		; Letra siguiente
	ld a,(de)			;1447   ; lee el byte que toca
	res 7,a		;1448   ; quita el bit 7 de A
	push hl			;144a   ; guarda HL mientras llama a al_azar
	push de			;144b   ; guarda DE mientras llama a al_azar
	call al_azar		;144c   ; con el registro R
	pop de			;144f   ; DE otra vez, como en 0x144B
	pop hl			;1450   ; HL otra vez, como en 0x144A
	ld bc,00040h		;1451   ; 64: para sumarlo
	ld a,h			;1454
	or 007h		;1455   ; A, con los bits de 7 puestos
	add hl,bc			;1457   ; HL + 64: para sumarlo
	cp h			;1458   ; A, contra 64: para sumarlo, byte alto
	jr nc,mira_si_acaba_el_texto		;1459   ; no: mira si acaba el texto
	res 6,l		;145b   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;145d   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;145f   ; A: solo los bits de 0x18
	ld h,a			;1461
	ld a,008h		;1462
	add a,l			;1464
	ld l,a			;1465
mira_si_acaba_el_texto:		; Mira si acaba el texto
	ld a,(de)			;1466   ; lee el byte que toca
	inc de			;1467   ; DE al byte siguiente, para la proxima
	bit 7,a		;1468   ; bit 7 de A?
	jr z,letra_siguiente		;146a   ; no: letra siguiente
	ret			;146c   ; fin de mira_si_acaba_el_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;146d
	cp 0ffh		;1470   ; es 0xFF?
	ret z			;1472   ; sale de escribe_los_textos si es igual
	add a,a			;1473   ; de casillas a puntos
	add a,a			;1474   ; de casillas a puntos
	add a,a			;1475   ; de casillas a puntos
	ld c,a			;1476
	ld a,(ix+001h)		;1477
	add a,a			;147a   ; de casillas a puntos
	add a,a			;147b   ; de casillas a puntos
	add a,a			;147c   ; de casillas a puntos
	ld b,a			;147d
	push ix		;147e   ; IX pasa a DE
	pop de			;1480   ; y ya esta en DE
	inc de			;1481   ; DE al byte siguiente, para la proxima
	inc de			;1482   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;1483   ; el color, y letras hasta la que lleva el bit 7
	push de			;1486   ; DE pasa a IX
	pop ix		;1487   ; y ya esta en IX
	jr escribe_los_textos		;1489   ; columna, linea y texto, hasta un 0xFF
pausa:		; Con el espacio, vuelve a empezar la etapa
	xor a			;148b   ; A a cero, para si corren los relojes
	ld (01c86h),a		;148c   ; guarda si corren los relojes
	call calla_la_musica		;148f   ; calla la musica
	ld l,00fh		;1492
	ld h,000h		;1494
	ld e,013h		;1496
	ld d,014h		;1498
	ld c,00ah		;149a
	ld b,002h		;149c
	call pinta_un_recuadro		;149e   ; se abre desde el centro
	ld ix,014c4h		;14a1   ; textos de la pausa
	call escribe_los_textos		;14a5   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten_2		;14a8   ; todas
	call espera_que_suelten		;14ab   ; todas
	ld a,008h		;14ae
	call una_fila_del_teclado		;14b0   ; la fila A, entera
	and 001h		;14b3   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;14b5   ; si: presentacion, relojes a cero y a correr
	ld a,001h		;14b8   ; 1, para si corren los relojes
	ld (01c86h),a		;14ba   ; guarda si corren los relojes
	call arranca_la_musica		;14bd   ; arranca la musica
	xor a			;14c0   ; A a cero, para lo que se hace en cada vuelta
	jp mueve_y_pinta		;14c1   ; lo que se hace en cada vuelta

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: Textos de la pausa
;   0x14c4..0x150b  (71 bytes)
DATA_textos_de_la_pausa:
	defb 011h,007h,04fh,050h,041h,055h,053h,041h,0bah,010h,009h,04eh,045h,053h,050h,041h	; 14c4  ..OPAUSA...NESPA
	defb 043h,049h,0cfh,00bh,00ah,00eh,050h,041h,052h,041h,020h,052h,045h,049h,04eh,049h	; 14d4  CI....PARA REINI
	defb 043h,049h,041h,04ch,049h,05ah,041h,0d2h,00fh,00ch,04ch,04fh,054h,052h,041h,020h	; 14e4  CIALIZA...LOTRA 
	defb 054h,045h,043h,04ch,0c1h,00dh,00dh,00ch,050h,041h,052h,041h,020h,043h,04fh,04eh	; 14f4  TECL....PARA CON
	defb 054h,049h,04eh,055h,041h,0d2h,0ffh	; 1504

; ======================================================================
; CODIGO 0x150b..0x152f  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call pon_los_registros		;150b   ; los ocho del VDP
	call borra_los_puntos		;150e   ; los 16 KB
	call casillas_por_columnas		;1511   ; la casilla de debajo es la siguiente
	ld b,0f1h		;1514
	call llena_los_colores		;1516   ; todos con el valor de B
	jp enciende_la_pantalla		;1519   ; enciende la pantalla
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;151c
	ld hl,0152fh		;151e   ; del 0 al 7
	ld b,008h		;1521
un_registro:		; Un registro
	outi		;1523
	ld a,b			;1525
	or 080h		;1526   ; A, con los bits de 0x80 puestos
	out (c),a		;1528
	and 07fh		;152a   ; A: solo los bits de 0x7F
	jr nz,un_registro		;152c   ; no: un registro
	ret			;152e   ; fin de un_registro

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 0 al 7
;   0x152f..0x1537  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 152f  ..6.....

; ======================================================================
; CODIGO 0x1537..0x15ca  (147 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;1537
	ld de,04000h		;153a   ; resto 4000
	ld b,000h		;153d   ; 0 vueltas
	jr llena_de_un_valor		;153f   ; llena de un valor
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;1541
	ld de,01800h		;1544
llena_de_un_valor:		; Llena de un valor
	call apunta_para_escribir		;1547   ; HL, la direccion de la VRAM
	ld c,098h		;154a
un_byte_igual:		; Un byte igual
	out (c),b		;154c
	dec de			;154e   ; DE, una vuelta menos
	ld a,d			;154f   ; queda algo en DE?
	or e			;1550   ; cero si los dos bytes de DE lo son
	jr nz,un_byte_igual		;1551   ; no: un byte igual
	ret			;1553   ; fin de un_byte_igual
casillas_por_columnas:		; La casilla de debajo es la siguiente: asi una columna se sube de corrido
	ld hl,01800h		;1554
	call apunta_para_escribir		;1557   ; HL, la direccion de la VRAM
	ld a,098h		;155a
	ld b,003h		;155c   ; 3 vueltas
un_tercio_de_casillas:		; Un tercio de casillas
	xor a			;155e   ; A a cero, y sin acarreo
una_fila_de_casillas:		; Una fila de casillas
	out (c),a		;155f
	add a,008h		;1561   ; A + 8
	jr nc,una_fila_de_casillas		;1563   ; no: una fila de casillas
	inc a			;1565
	cp 008h		;1566   ; 8?
	jr nz,una_fila_de_casillas		;1568   ; no: una fila de casillas
	djnz un_tercio_de_casillas		;156a   ; repite desde 0x155E, 3 vueltas
	ret			;156c   ; fin de una_fila_de_casillas
enciende_la_pantalla:		; Enciende la pantalla
	ld c,099h		;156d
	ld b,0e2h		;156f   ; 226 vueltas
	out (c),b		;1571
	ld b,081h		;1573   ; 129 vueltas
	out (c),b		;1575
	ret			;1577   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;1578   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1579   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;157a   ; HL, la direccion de la VRAM
un_byte_mas:		; Un byte mas
	ex af,af'			;157d   ; guarda A en el otro juego: a la VRAM
	out (098h),a		;157e   ; a la VRAM
	ex af,af'			;1580   ; recupera el A guardado
	dec bc			;1581   ; BC, una vuelta menos
	ld a,b			;1582   ; queda algo en BC?
	or c			;1583   ; cero si los dos bytes de BC lo son
	jr nz,un_byte_mas		;1584   ; no: un byte mas
	ei			;1586   ; vuelven las interrupciones, y con ellas la musica
	ret			;1587   ; fin de un_byte_mas
un_byte_a_vram:		; A, en HL
	di			;1588   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1589   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;158a   ; HL, la direccion de la VRAM
	ex af,af'			;158d   ; recupera el A guardado: a la VRAM
	out (098h),a		;158e   ; a la VRAM
	ei			;1590   ; vuelven las interrupciones, y con ellas la musica
	ret			;1591   ; fin de un_byte_a_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;1592   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1593   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;1594   ; HL, la direccion de la VRAM
	ex af,af'			;1597   ; recupera el A guardado: 8 vueltas
	ld b,008h		;1598   ; 8 vueltas
otra_vez_el_mismo:		; Otra vez el mismo
	out (098h),a		;159a   ; a la VRAM
	djnz otra_vez_el_mismo		;159c   ; repite desde 0x159A, 8 vueltas: a la VRAM
	ei			;159e   ; vuelven las interrupciones, y con ellas la musica
	ret			;159f   ; fin de otra_vez_el_mismo
un_byte_de_la_vram:		; El de HL
	di			;15a0   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;15a1   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;15a2   ; HL, la direccion de la VRAM
	ex af,af'			;15a5   ; recupera el A guardado: a la VRAM
	in a,(098h)		;15a6   ; a la VRAM
	ei			;15a8   ; vuelven las interrupciones, y con ellas la musica
	ret			;15a9   ; fin de un_byte_de_la_vram
copia_a_vram_2:		; BC bytes de HL a DE
	di			;15aa   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;15ab   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;15ac   ; HL, la direccion de la VRAM
	ex de,hl			;15af   ; HL pasa a DE: HL, la direccion de la VRAM
copia_otro_byte:		; Copia otro byte
	ld a,(hl)			;15b0   ; lee el byte que toca: a la VRAM
	out (098h),a		;15b1   ; a la VRAM
	inc hl			;15b3   ; HL al byte siguiente, para la proxima
	dec bc			;15b4   ; BC, una vuelta menos
	ld a,b			;15b5   ; queda algo en BC?
	or c			;15b6   ; cero si los dos bytes de BC lo son
	jp nz,copia_otro_byte		;15b7   ; no: copia otro byte
	ei			;15ba   ; vuelven las interrupciones, y con ellas la musica
	ret			;15bb   ; fin de copia_otro_byte
copia_b_bytes:		; Copia b bytes
	di			;15bc   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;15bd   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;15be   ; HL, la direccion de la VRAM
	ex de,hl			;15c1   ; HL pasa a DE: HL, la direccion de la VRAM
copia_uno:		; Copia uno
	ld a,(hl)			;15c2   ; lee el byte que toca: a la VRAM
	out (098h),a		;15c3   ; a la VRAM
	inc hl			;15c5   ; HL al byte siguiente, para la proxima
	djnz copia_uno		;15c6   ; repite desde 0x15C2, B vueltas: a la VRAM
	ei			;15c8   ; vuelven las interrupciones, y con ellas la musica
	ret			;15c9   ; fin de copia_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_15CA: Trozo sin usar 15CA
;   0x15ca..0x15dc  (18 bytes)
DATA_trozo_sin_usar_15CA:
	defb 0f3h,0ebh,0cdh,009h,016h,0ebh,0dbh,098h,077h,023h,00bh,078h,0b1h,0c2h,0d0h,015h	; 15ca  ........w#.x....
	defb 0fbh,0c9h	; 15da

; ======================================================================
; CODIGO 0x15dc..0x15ea  (14 bytes)
; ======================================================================


lee_b_bytes:		; Lee b bytes
	di			;15dc   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;15dd   ; HL pasa a DE, y al reves
	call apunta_para_leer		;15de   ; HL, la direccion de la VRAM
	ex de,hl			;15e1   ; HL pasa a DE: HL, la direccion de la VRAM
lee_uno:		; Lee uno
	in a,(098h)		;15e2   ; a la VRAM
	ld (hl),a			;15e4   ; lo guarda donde apunta HL: a la VRAM
	inc hl			;15e5   ; HL al byte siguiente, para la proxima
	djnz lee_uno		;15e6   ; repite desde 0x15E2, B vueltas: a la VRAM
	ei			;15e8   ; vuelven las interrupciones, y con ellas la musica
	ret			;15e9   ; fin de lee_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_15EA: Trozo sin usar 15EA
;   0x15ea..0x15fb  (17 bytes)
DATA_trozo_sin_usar_15EA:
	defb 0f3h,0ebh,0cdh,0fbh,015h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,0f0h,015h	; 15ea  ......~..#.x....
	defb 0c9h	; 15fa

; ======================================================================
; CODIGO 0x15fb..0x1614  (25 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	di			;15fb   ; sin interrupciones mientras: al VDP
	ld a,l			;15fc
	out (099h),a		;15fd   ; al VDP
	ld a,h			;15ff
	and 03fh		;1600   ; solo 14 bits de direccion
	or 040h		;1602   ; bit 6: es para escribir
	out (099h),a		;1604   ; al VDP
	ex (sp),hl			;1606   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1607   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1608   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;1609
	out (099h),a		;160a   ; al VDP
	ld a,h			;160c
	and 03fh		;160d   ; solo 14 bits de direccion
	out (099h),a		;160f   ; al VDP
	ex (sp),hl			;1611   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1612   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1613   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1614: Trozo sin usar 1614
;   0x1614..0x1621  (13 bytes)
DATA_trozo_sin_usar_1614:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 1614  {..z.?.@.....

; ======================================================================
; CODIGO 0x1621..0x162a  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;1621   ; guarda HL: hace falta para otra cosa (el byte de color del MSX)
	ld hl,01700h		;1622   ; el byte de color del MSX
	add a,l			;1625   ; A + el byte de color del MSX, byte bajo
	ld l,a			;1626
	ld a,(hl)			;1627   ; lee el byte que toca
	pop hl			;1628   ; HL otra vez, como en 0x1621
	ret			;1629   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS letras_y_simbolos: Ocho bytes cada una; delante, un trozo de programa
;   0x162a..0x1700  (214 bytes)
DATA_letras_y_simbolos:
	defb 066h,016h,0ebh,07eh,0d3h,098h,023h,010h,0fah,0fbh,0c9h,0f3h,0ebh,0cdh,074h,016h	; 162a  f..~..#.......t.
	defb 0ebh,0dbh,098h,077h,023h,00bh,078h,0b1h,0c2h,03bh,016h,0fbh,0c9h,0f3h,0ebh,0cdh	; 163a  ...w#.x..;......
	defb 074h,016h,0ebh,0dbh,098h,077h,023h,010h,0fah,0fbh,0c9h,0f3h,0ebh,0cdh,066h,016h	; 164a  t....w#.......f.
	defb 0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,05bh,016h,0c9h,0f3h,07dh,0d3h,099h	; 165a  .~..#.x..[...}..
	defb 07ch,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h,07dh,0d3h,099h,07ch,0e6h,03fh	; 166a  |.?.@.....}..|.?
	defb 0d3h,099h,0e3h,0e3h,0c9h,07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h	; 167a  .....{..z.?.@...
	defb 0e3h,0c9h,0e5h,021h,000h,017h,085h,06fh,07eh,0e1h,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh	; 168a  ...!...o~.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 169a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 16aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16ea  ................
	defb 000h,000h,000h,000h,000h,000h	; 16fa

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El byte de color del MSX
;   0x1700..0x1780  (128 bytes)
DATA_colores_del_spectrum:
	defb 011h,041h,061h,0d1h,0c1h,071h,091h,0e1h,014h,044h,064h,0d4h,0c4h,074h,094h,0e4h	; 1700  .Aa..q...Dd..t..
	defb 016h,046h,066h,0d6h,0c6h,076h,096h,0e6h,01dh,04dh,06dh,0ddh,0cdh,07dh,09dh,0edh	; 1710  .Ff..v...Mm..}..
	defb 01ch,04ch,06ch,0dch,0cch,07ch,09ch,0ech,017h,047h,067h,0d7h,0c7h,077h,097h,0e7h	; 1720  .Ll..|...Gg..w..
	defb 019h,049h,069h,0d9h,0c9h,079h,099h,0e9h,01eh,04eh,06eh,0deh,0ceh,07eh,09eh,0eeh	; 1730  .Ii..y...Nn..~..
	defb 011h,041h,061h,081h,021h,071h,0a1h,0f1h,014h,044h,064h,084h,024h,074h,0a4h,0f4h	; 1740  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,086h,026h,076h,0a6h,0f6h,018h,048h,068h,088h,028h,078h,0a8h,0f8h	; 1750  .Ff.&v...Hh.(x..
	defb 012h,042h,062h,082h,022h,072h,0a2h,0f2h,017h,047h,067h,087h,027h,077h,0a7h,0f7h	; 1760  .Bb."r...Gg.'w..
	defb 01ah,04ah,06ah,08ah,02ah,07ah,0aah,0fah,01fh,04fh,06fh,08fh,02fh,07fh,0afh,0ffh	; 1770  .Jj.*z...Oo./...

; ======================================================================
; CODIGO 0x1780..0x1794  (20 bytes)
; ======================================================================


numero_en_cifras:		; A, en centenas, decenas y unidades
	ld e,0ffh		;1780
quita_centenas:		; Quita centenas
	inc e			;1782
	sub 064h		;1783   ; A - 0x64
	jr nc,quita_centenas		;1785   ; no: quita centenas
	add a,064h		;1787   ; A + 0x64
	ld b,0ffh		;1789
quita_decenas:		; Quita decenas
	inc b			;178b
	sub 00ah		;178c   ; A - 0x0A
	jr nc,quita_decenas		;178e   ; no: quita decenas
	add a,00ah		;1790   ; A + 0x0A
	ld c,a			;1792
	ret			;1793   ; fin de quita_decenas

; ----------------------------------------------------------------------
; DATOS suelto_1794: Suelto 1794
;   0x1794..0x1798  (4 bytes)
DATA_suelto_1794:
	defb 030h,037h,030h,0ffh	; 1794

; ======================================================================
; CODIGO 0x1798..0x17d0  (56 bytes)
; ======================================================================


escribe_el_mensaje:		; Escribe el mensaje
	ld a,(de)			;1798   ; lee el byte que toca: de casillas a puntos
	add a,a			;1799   ; de casillas a puntos
	add a,a			;179a   ; de casillas a puntos
	add a,a			;179b   ; de casillas a puntos
	ld c,a			;179c
	inc de			;179d   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;179e   ; lee el byte que toca: de casillas a puntos
	add a,a			;179f   ; de casillas a puntos
	add a,a			;17a0   ; de casillas a puntos
	add a,a			;17a1   ; de casillas a puntos
	ld b,a			;17a2
	inc de			;17a3   ; DE al byte siguiente, que es el que toca
	call casilla_a_vram		;17a4   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;17a7   ; lee el byte que toca
	exx			;17a8   ; cambia al otro juego de registros
	ld c,a			;17a9
	exx			;17aa   ; vuelve a los de antes
	inc de			;17ab   ; DE al byte siguiente, que es el que toca
letra_del_mensaje:		; Letra del mensaje
	ld a,(de)			;17ac   ; lee el byte que toca
	push hl			;17ad   ; guarda HL mientras llama a al_azar
	push de			;17ae   ; guarda DE mientras llama a al_azar
	call al_azar		;17af   ; con el registro R
	pop de			;17b2   ; DE otra vez, como en 0x17AE
	pop hl			;17b3   ; HL otra vez, como en 0x17AD
	ld bc,00040h		;17b4   ; 64: para sumarlo
	ld a,h			;17b7
	or 007h		;17b8   ; A, con los bits de 7 puestos
	add hl,bc			;17ba   ; HL + 64: para sumarlo
	cp h			;17bb   ; A, contra 64: para sumarlo, byte alto
	jr nc,mira_si_acaba_el_mensaje		;17bc   ; no: mira si acaba el mensaje
	res 6,l		;17be   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;17c0   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;17c2   ; A: solo los bits de 0x18
	ld h,a			;17c4
	ld a,008h		;17c5
	add a,l			;17c7
	ld l,a			;17c8
mira_si_acaba_el_mensaje:		; Mira si acaba el mensaje
	inc de			;17c9   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;17ca   ; lee el byte que toca
	bit 7,a		;17cb   ; bit 7 de A?
	jr z,letra_del_mensaje		;17cd   ; no: letra del mensaje
	ret			;17cf   ; fin de mira_si_acaba_el_mensaje

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_17D0: Trozo sin usar 17D0
;   0x17d0..0x17dc  (12 bytes)
DATA_trozo_sin_usar_17D0:
	defb 02eh,042h,026h,000h,01eh,00ah,016h,014h,00eh,006h,006h,003h	; 17d0  .B&.........

; ======================================================================
; CODIGO 0x17dc..0x182b  (79 bytes)
; ======================================================================


pinta_un_recuadro:		; Se abre desde el centro; L, el color; B y C, el sitio; D y E, el tamano
	ld a,d			;17dc
	sub 002h		;17dd   ; A - 2
	add a,a			;17df   ; de casillas a puntos
	add a,a			;17e0   ; de casillas a puntos
	add a,a			;17e1   ; de casillas a puntos
	ld (018edh),a		;17e2   ; guarda el alto en puntos
	srl d		;17e5   ; D: entre 2
	dec d			;17e7
	ld (018eah),de		;17e8   ; guarda el tamanio del recuadro
	ld a,l			;17ec
	call color_del_msx		;17ed   ; el color del Spectrum que hay en A, traducido
	ld l,a			;17f0
	ld (018e8h),hl		;17f1   ; guarda el color del recuadro
	sla c		;17f4   ; C: x 2
	sla c		;17f6   ; C: x 2
	sla c		;17f8   ; C: x 2
	sla b		;17fa   ; B: x 2
	sla b		;17fc   ; B: x 2
	sla b		;17fe   ; B: x 2
	ld (018eeh),bc		;1800   ; guarda el sitio del recuadro
	ld c,e			;1804
	ld b,d			;1805
	inc b			;1806
ensancha_el_recuadro:		; Ensancha el recuadro
	push bc			;1807   ; guarda BC mientras llama a pausa_quitada y pinta_los_dos_bordes
	ld a,(018efh)		;1808   ; la fila del recuadro
	ld (0182ch),a		;180b   ; guarda la columna del recuadro
	ld (0182eh),a		;180e   ; guarda la columna del recuadro
	ld b,c			;1811
	call pausa_quitada		;1812   ; aqui iria una pausa
una_columna_del_recuadro:		; Una columna del recuadro
	push bc			;1815   ; guarda BC mientras llama a pinta_los_dos_bordes
	call pinta_los_dos_bordes		;1816   ; pinta los dos bordes
	ld a,(0182ch)		;1819   ; la columna del recuadro
	add a,008h		;181c   ; la columna del recuadro + 8
	ld (0182ch),a		;181e   ; guarda la columna del recuadro
	ld (0182eh),a		;1821   ; guarda la columna del recuadro
	pop bc			;1824   ; BC otra vez, como en 0x1815
	djnz una_columna_del_recuadro		;1825   ; repite desde 0x1815, B vueltas: pinta los dos bordes
	pop bc			;1827   ; BC otra vez, como en 0x1807
	djnz ensancha_el_recuadro		;1828   ; repite desde 0x1807, B vueltas: la fila del recuadro
	ret			;182a   ; fin de una_columna_del_recuadro

; ----------------------------------------------------------------------
; DATOS cuentas_del_recuadro: Cuentas del recuadro
;   0x182b..0x182f  (4 bytes)
DATA_cuentas_del_recuadro:
	defb 000h,000h,000h,000h	; 182b

; ======================================================================
; CODIGO 0x182f..0x18df  (176 bytes)
; ======================================================================


pinta_los_dos_bordes:		; Pinta los dos bordes
	ld a,(018eeh)		;182f   ; el sitio del recuadro
	ld (0182bh),a		;1832   ; guarda la columna del borde de arriba
	ld c,a			;1835   ; el sitio del recuadro, a C
	ld a,(018edh)		;1836   ; el alto en puntos
	add a,c			;1839   ; el alto en puntos + el sitio del recuadro
	ld (0182dh),a		;183a   ; guarda la columna del borde de abajo
	ld a,(018ebh)		;183d   ; lo que queda por abrir
	ld b,a			;1840   ; lo que queda por abrir, a B
sube_y_baja_el_borde:		; Sube y baja el borde
	push bc			;1841   ; guarda BC mientras llama a lee_una_casilla y escribe_una_casilla
	ld bc,(0182bh)		;1842   ; la columna del borde de arriba
	push bc			;1846   ; guarda BC mientras llama a lee_una_casilla
	ld a,c			;1847   ; la columna del borde de arriba, byte bajo, a A
	add a,008h		;1848   ; la columna del borde de arriba, byte bajo + 8
	ld c,a			;184a   ; la columna del borde de arriba, byte bajo, a C
	call lee_una_casilla		;184b   ; lee una casilla
	pop bc			;184e   ; BC otra vez: escribe una casilla
	call escribe_una_casilla		;184f   ; escribe una casilla
	ld bc,(0182dh)		;1852   ; la columna del borde de abajo
	push bc			;1856   ; guarda BC mientras llama a lee_una_casilla
	call lee_una_casilla		;1857   ; lee una casilla
	pop bc			;185a   ; BC otra vez: escribe una casilla
	ld a,c			;185b
	add a,008h		;185c   ; A + 8
	ld c,a			;185e
	call escribe_una_casilla		;185f   ; escribe una casilla
	ld a,(0182bh)		;1862   ; la columna del borde de arriba
	add a,008h		;1865   ; la columna del borde de arriba + 8
	ld (0182bh),a		;1867   ; guarda la columna del borde de arriba
	ld a,(0182dh)		;186a   ; la columna del borde de abajo
	sub 008h		;186d   ; la columna del borde de abajo - 8
	ld (0182dh),a		;186f   ; guarda la columna del borde de abajo
	pop bc			;1872   ; BC otra vez: la columna del borde de arriba
	djnz sube_y_baja_el_borde		;1873   ; repite desde 0x1841, B vueltas: la columna del borde de arriba
	ld bc,(0182bh)		;1875   ; la columna del borde de arriba
	call casilla_a_vram		;1879   ; de la linea B y la columna C, en puntos, a HL
	push hl			;187c   ; guarda HL mientras llama a copia_a_vram
	ld a,(018e9h)		;187d   ; el dibujo del recuadro
	call copia_a_vram		;1880   ; BC bytes de HL a DE
	pop hl			;1883   ; HL otra vez: el color del recuadro
	ld a,h			;1884
	add a,020h		;1885   ; A + 0x20
	ld h,a			;1887
	ld a,(018e8h)		;1888   ; el color del recuadro
	call copia_a_vram		;188b   ; BC bytes de HL a DE
	ld bc,(0182dh)		;188e   ; la columna del borde de abajo
	ld a,c			;1892   ; la columna del borde de abajo, byte bajo, a A
	add a,008h		;1893   ; la columna del borde de abajo, byte bajo + 8
	ld c,a			;1895   ; la columna del borde de abajo, byte bajo, a C
	call casilla_a_vram		;1896   ; de la linea B y la columna C, en puntos, a HL
	push hl			;1899   ; guarda HL mientras llama a copia_a_vram
	ld a,(018e9h)		;189a   ; el dibujo del recuadro
	call copia_a_vram		;189d   ; BC bytes de HL a DE
	pop hl			;18a0   ; HL otra vez: el color del recuadro
	ld a,h			;18a1
	add a,020h		;18a2   ; A + 0x20
	ld h,a			;18a4
	ld a,(018e8h)		;18a5   ; el color del recuadro
	call copia_a_vram		;18a8   ; BC bytes de HL a DE
	ret			;18ab   ; fin de sube_y_baja_el_borde
lee_una_casilla:		; Lee una casilla
	call casilla_a_vram		;18ac   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;18af   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;18b0   ; guarda DE, que saldra en HL
	ld hl,018f8h		;18b1   ; la casilla guardada
	ld b,008h		;18b4
	call lee_b_bytes		;18b6   ; lee b bytes
	pop hl			;18b9   ; HL, con lo que habia en DE
	ld a,h			;18ba
	add a,020h		;18bb   ; A + 0x20
	ld h,a			;18bd
	call un_byte_de_la_vram		;18be   ; el de HL
	ld (01900h),a		;18c1   ; guarda el color guardado
	ret			;18c4   ; fin de lee_una_casilla
escribe_una_casilla:		; Escribe una casilla
	call casilla_a_vram		;18c5   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;18c8   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;18c9   ; guarda DE, que saldra en HL
	ld hl,018f8h		;18ca   ; la casilla guardada
	ld b,008h		;18cd
	call copia_b_bytes		;18cf   ; copia b bytes
	pop hl			;18d2   ; HL, con lo que habia en DE
	ld a,h			;18d3
	add a,020h		;18d4   ; A + 0x20
	ld h,a			;18d6
	ld a,(01900h)		;18d7   ; el color guardado
	call copia_a_vram		;18da   ; BC bytes de HL a DE
	ret			;18dd   ; fin de escribe_una_casilla
pausa_quitada:		; Aqui iria una pausa: solo vuelve
	ret			;18de   ; aqui habia una pausa

; ----------------------------------------------------------------------
; DATOS resto_18DF: Resto 18DF
;   0x18df..0x18e8  (9 bytes)
DATA_resto_18DF:
	defb 0f5h,0dbh,099h,0a7h,0eah,0e0h,018h,0f1h,0c9h	; 18df  .........

; ----------------------------------------------------------------------
; DATOS datos_del_recuadro: Datos del recuadro
;   0x18e8..0x18f8  (16 bytes)
DATA_datos_del_recuadro:
	defb 007h,0aah,017h,018h,000h,000h,000h,000h,030h,000h,030h,000h,000h,040h,000h,058h	; 18e8  ........0.0..@.X

; ----------------------------------------------------------------------
; DATOS casilla_guardada: Casilla guardada
;   0x18f8..0x1900  (8 bytes)
DATA_casilla_guardada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 18f8  ........

; ----------------------------------------------------------------------
; DATOS color_guardado: Color guardado
;   0x1900..0x1a21  (289 bytes)
DATA_color_guardado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,07ch,0c6h,0a6h,0d6h,0cah,0c6h,07ch	; 1900  .........|.....|
	defb 000h,018h,038h,018h,018h,018h,018h,07eh,000h,07ch,0c6h,006h,03ch,060h,0c2h,0feh	; 1910  ..8....~.|..<`..
	defb 000h,07ch,0c6h,006h,03ch,006h,0c6h,07ch,000h,01ch,03ch,06ch,0cch,0feh,00ch,01eh	; 1920  .|..<..|..<l....
	defb 000h,0feh,0c2h,0c0h,0fch,006h,0c6h,07ch,000h,07ch,0c6h,0c0h,0fch,0c6h,0c6h,07ch	; 1930  .......|.|.....|
	defb 000h,0feh,086h,00ch,018h,030h,030h,030h,000h,07ch,0c6h,0c6h,07ch,0c6h,0c6h,07ch	; 1940  .....000.|..|..|
	defb 000h,07ch,0c6h,0c6h,07eh,006h,0c6h,07ch,000h,000h,000h,018h,018h,000h,018h,018h	; 1950  .|..~..|........
	defb 000h,000h,07ch,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,000h,0fch,066h,066h,07ch,066h,066h	; 1960  ..|........ff|ff
	defb 0fch,000h,03ch,066h,0c0h,0c0h,0c0h,066h,03ch,000h,0f8h,06ch,066h,066h,066h,06ch	; 1970  ..<f...f<..lfffl
	defb 0f8h,000h,0feh,062h,068h,078h,068h,062h,0feh,000h,0feh,062h,068h,078h,068h,060h	; 1980  ...bhxhb...bhxh`
	defb 0f0h,000h,03ch,066h,0c0h,0c0h,0ceh,066h,03ch,000h,0e6h,066h,066h,07eh,066h,066h	; 1990  ..<f...f<..ff~ff
	defb 0e6h,000h,03ch,018h,018h,018h,018h,018h,03ch,000h,01eh,00ch,00ch,00ch,0cch,0cch	; 19a0  ..<.....<.......
	defb 078h,000h,0e6h,066h,06ch,078h,06ch,066h,0e6h,000h,0f0h,060h,060h,060h,060h,062h	; 19b0  x..flxlf...````b
	defb 0feh,000h,0c6h,0eeh,0feh,0d6h,0c6h,0c6h,0c6h,000h,0c6h,0e6h,0f6h,0deh,0ceh,0c6h	; 19c0  ................
	defb 0c6h,000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0fch,066h,066h,07ch,060h,060h	; 19d0  ..|.....|..ff|``
	defb 0f0h,000h,07ch,0c6h,0c6h,0c6h,0c2h,0cch,076h,000h,0fch,066h,066h,07ch,06ch,066h	; 19e0  ..|.....v..ff|lf
	defb 0f6h,000h,07ch,0c6h,0c0h,07ch,006h,0c6h,07ch,000h,07eh,05ah,018h,018h,018h,018h	; 19f0  ..|..|..|.~Z....
	defb 03ch,000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0c6h,0c6h,0c6h,0c6h,0c6h,06ch	; 1a00  <.......|......l
	defb 038h,000h,0c6h,0c6h,0c6h,0d6h,0d6h,0feh,06ch,000h,0c6h,0c6h,06ch,038h,06ch,0c6h	; 1a10  8.......l...l8l.
	defb 0c6h	; 1a20

; ----------------------------------------------------------------------
; DATOS mas_letras: Ocho bytes cada una
;   0x1a21..0x1a71  (80 bytes)
DATA_mas_letras:
	defb 000h,066h,066h,066h,03ch,018h,018h,03ch,000h,0feh,086h,00ch,018h,030h,062h,0feh	; 1a21  .fff<..<.....0b.
	defb 000h,07ch,0c6h,0bah,0a2h,0bah,0c6h,07ch,0aah,052h,0aah,052h,0aah,002h,002h,002h	; 1a31  .|.....|.R.R....
	defb 070h,020h,020h,020h,020h,07fh,000h,000h,000h,000h,070h,020h,020h,0ffh,000h,000h	; 1a41  p    .....p  ...
	defb 070h,020h,020h,020h,020h,0f8h,000h,000h,000h,003h,00dh,031h,0cdh,0ffh,000h,000h	; 1a51  p    ......1....
	defb 000h,000h,000h,018h,018h,07eh,03ch,018h,070h,020h,020h,020h,020h,0ffh,000h,000h	; 1a61  .....~<.p    ...

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Dieciseis bytes cada una
;   0x1a71..0x1b31  (192 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1a71  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 1a81  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 1a91  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1aa1  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 1ab1  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1ac1  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1ad1  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 1ae1  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1af1  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1b01  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 1b11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b21  ................

; ======================================================================
; CODIGO 0x1b31..0x1b37  (6 bytes)
; ======================================================================


los_dos_relojes:		; El tuyo y el del mejor
	ld a,(028a8h)		;1b31   ; si se ha quitado la musica
	and a			;1b34   ; es cero? (si se ha quitado la musica)
	ret z			;1b35   ; sale de los_dos_relojes si es cero: si se ha quitado la musica
	ret			;1b36   ; fin de los_dos_relojes

; ----------------------------------------------------------------------
; DATOS resto_1B37: Resto 1B37
;   0x1b37..0x1bde  (167 bytes)
DATA_resto_1B37:
	defb 0f3h,03ah,0deh,01bh,0feh,0ffh,028h,019h,0feh,00ch,038h,001h,0afh,087h,05fh,016h	; 1b37  .:....(...8..._.
	defb 000h,021h,0a6h,01bh,019h,05eh,023h,056h,0edh,053h,0dfh,01bh,03eh,0ffh,032h,0deh	; 1b47  .!...^#V.S..>.2.
	defb 01bh,02ah,0dfh,01bh,05eh,023h,016h,000h,07bh,0feh,0ffh,028h,00eh,04eh,023h,006h	; 1b57  .*..^#..{..(.N#.
	defb 000h,022h,0dfh,01bh,0ebh,07dh,0a7h,0c8h,0cdh,073h,01bh,0c9h,0afh,008h,050h,059h	; 1b67  ."...}...s....PY
	defb 00bh,0edh,043h,08ah,01bh,0edh,053h,098h,01bh,0cbh,03ah,0cbh,01bh,00bh,078h,0b1h	; 1b77  ..C...S...:...x.
	defb 020h,009h,001h,000h,000h,008h,0eeh,010h,0d3h,0feh,008h,01bh,07ah,0b3h,020h,0edh	; 1b87   ...........z. .
	defb 011h,000h,000h,008h,0eeh,010h,0d3h,0feh,008h,02bh,07ch,0b5h,020h,0dfh,0c9h,0aeh	; 1b97  .........+|. ...
	defb 01bh,0b5h,01bh,0d5h,01bh,0d2h,01bh,004h,082h,008h,006h,00ah,00ah,0ffh,00ch,00ah	; 1ba7  ................
	defb 012h,002h,00ch,010h,00fh,008h,004h,007h,012h,008h,014h,002h,00ch,00ah,012h,002h	; 1bb7  ................
	defb 00ch,010h,00fh,008h,004h,007h,012h,008h,014h,002h,0ffh,00ah,016h,0ffh,005h,050h	; 1bc7  ...............P
	defb 007h,03ch,002h,002h,008h,014h,0ffh	; 1bd7

; ----------------------------------------------------------------------
; DATOS golpe_dado: Golpe dado
;   0x1bde..0x1be2  (4 bytes)
DATA_golpe_dado:
	defb 0ffh,0deh,01bh,000h	; 1bde

; ======================================================================
; CODIGO 0x1be2..0x1c83  (161 bytes)
; ======================================================================


los_dos_relojes_2:		; El tuyo y el del mejor
	ld a,(01c86h)		;1be2   ; si corren los relojes
	and a			;1be5   ; es cero? (si corren los relojes)
	ret z			;1be6   ; sale de los_dos_relojes_2 si es cero: si corren los relojes
	ld ix,01c87h		;1be7   ; el reloj del mejor
	ld b,008h		;1beb
	ld c,008h		;1bed
	call un_reloj		;1bef   ; cincuenta cuadros, un segundo
	ld ix,01c91h		;1bf2   ; tu reloj
	ld b,028h		;1bf6
	ld c,000h		;1bf8
	call un_reloj		;1bfa   ; cincuenta cuadros, un segundo
	ret			;1bfd   ; fin de los_dos_relojes_2
un_reloj:		; Cincuenta cuadros, un segundo; las cifras son letras
	push bc			;1bfe   ; guarda BC mientras llama a escribe_en_grande
	ld a,(ix+000h)		;1bff   ; los cuadros
	inc a			;1c02   ; los cuadros + 1
	ld (ix+000h),a		;1c03   ; guarda los cuadros
	cp 032h		;1c06   ; los cuadros: 0x32?
	jr nz,centesimas		;1c08   ; no: cincuenta cuadros por segundo
	ld (ix+000h),000h		;1c0a   ; los cuadros, a cero
	inc (ix+007h)		;1c0e   ; los segundos en total, uno mas
	jr nz,un_segundo_mas		;1c11   ; no: un segundo mas
	inc (ix+008h)		;1c13   ; los segundos en total, byte alto, uno mas
un_segundo_mas:		; Un segundo mas
	ld a,(ix+005h)		;1c16   ; los segundos
	inc a			;1c19   ; los segundos + 1
	ld (ix+005h),a		;1c1a   ; guarda los segundos
	cp 03ah		;1c1d   ; los segundos: 0x3A?
	jr c,minutos_y_segundos_escritos		;1c1f   ; si: minutos y segundos escritos
	ld (ix+005h),030h		;1c21   ; los segundos: 0x30
	ld a,(ix+004h)		;1c25   ; las decenas de segundo
	inc a			;1c28   ; las decenas de segundo + 1
	ld (ix+004h),a		;1c29   ; guarda las decenas de segundo
	cp 036h		;1c2c   ; las decenas de segundo: 0x36?
	jr c,minutos_y_segundos_escritos		;1c2e   ; si: minutos y segundos escritos
	ld (ix+004h),030h		;1c30   ; las decenas de segundo: 0x30
	ld a,(ix+002h)		;1c34   ; los minutos
	inc a			;1c37   ; los minutos + 1
	ld (ix+002h),a		;1c38   ; guarda los minutos
	cp 03ah		;1c3b   ; los minutos: 0x3A?
	jr c,minutos_y_segundos_escritos		;1c3d   ; si: minutos y segundos escritos
	ld (ix+002h),030h		;1c3f   ; los minutos: 0x30
	ld a,(ix+001h)		;1c43   ; las decenas de minuto
	inc a			;1c46   ; las decenas de minuto + 1
	ld (ix+001h),a		;1c47   ; guarda las decenas de minuto
	cp 036h		;1c4a   ; las decenas de minuto: 0x36?
	jr c,minutos_y_segundos_escritos		;1c4c   ; si: minutos y segundos escritos
	ld (ix+001h),030h		;1c4e   ; las decenas de minuto: 0x30
minutos_y_segundos_escritos:		; Minutos y segundos escritos
	inc ix		;1c52   ; IX al byte siguiente
	ld a,c			;1c54
	and a			;1c55   ; mira si A es cero
	call nz,escribe_en_grande		;1c56   ; cifras de 8 por 16, hasta un 0xFF
	xor a			;1c59   ; A a cero, y sin acarreo
centesimas:		; Cincuenta cuadros por segundo: van de dos en dos
	pop bc			;1c5a   ; BC otra vez, como en 0x1BFE
	bit 1,a		;1c5b   ; bit 1 de los cuadros?
	ret nz			;1c5d   ; sale de centesimas si no es cero
	add a,a			;1c5e   ; los cuadros + los cuadros
	ld e,0ffh		;1c5f
quita_decenas_de_centesima:		; Quita decenas de centesima
	inc e			;1c61
	sub 00ah		;1c62   ; A - 0x0A
	jr nc,quita_decenas_de_centesima		;1c64   ; no: quita decenas de centesima
	add a,00ah		;1c66   ; A + 0x0A
	ld hl,01c85h		;1c68   ; las centesimas en letras
	add a,0b0h		;1c6b   ; A + 0xB0
	ld (hl),a			;1c6d   ; lo guarda en las centesimas en letras
	dec hl			;1c6e   ; HL, al byte de antes de las centesimas en letras
	ld a,e			;1c6f
	add a,030h		;1c70   ; A + 0x30
	ld (hl),a			;1c72   ; lo guarda en las centesimas en letras
	dec hl			;1c73   ; HL, al byte de antes de las centesimas en letras
	ex de,hl			;1c74   ; HL pasa a DE: las centesimas en letras
	ld a,b			;1c75
	add a,008h		;1c76   ; A + 8
	ld b,a			;1c78
	ld a,c			;1c79
	add a,028h		;1c7a   ; A + 0x28
	ld c,a			;1c7c
	cp 028h		;1c7d   ; 0x28?
	call nz,escribe_un_texto		;1c7f   ; el color, y letras hasta la que lleva el bit 7
	ret			;1c82   ; fin de quita_decenas_de_centesima

; ----------------------------------------------------------------------
; DATOS suelto_1C83: Suelto 1C83
;   0x1c83..0x1c86  (3 bytes)
DATA_suelto_1C83:
	defb 004h,041h,0c2h	; 1c83

; ----------------------------------------------------------------------
; DATOS relojes_en_marcha: Relojes en marcha
;   0x1c86..0x1c87  (1 bytes)
DATA_relojes_en_marcha:
	defb 000h	; 1c86

; ----------------------------------------------------------------------
; DATOS reloj_del_mejor: Cuadros, minutos y segundos en letras, y los segundos
;   en dos bytes
;   0x1c87..0x1c91  (10 bytes)
DATA_reloj_del_mejor:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,001h	; 1c87  .00:00....

; ----------------------------------------------------------------------
; DATOS tu_reloj: Igual
;   0x1c91..0x1c9b  (10 bytes)
DATA_tu_reloj:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,000h	; 1c91  .00:00....

; ======================================================================
; CODIGO 0x1c9b..0x1caa  (15 bytes)
; ======================================================================


al_azar_2:		; Con el registro R
	push hl			;1c9b   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(01caah)		;1c9c   ; la semilla del azar
	ld a,r		;1c9f   ; un numero al azar: el registro R
	rrca			;1ca1   ; un numero al azar: gira a la derecha
	adc a,l			;1ca2   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;1ca3   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;1ca4   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (01caah),hl		;1ca5   ; guarda la semilla del azar
	pop hl			;1ca8   ; HL otra vez, como en 0x1C9B
	ret			;1ca9   ; fin de al_azar_2

; ----------------------------------------------------------------------
; DATOS semilla_del_azar: Y mas letras
;   0x1caa..0x1cc7  (29 bytes)
DATA_semilla_del_azar:
	defb 000h,0a3h,0cdh,073h,012h,0ebh,079h,0e6h,007h,021h,0bfh,01ch,085h,06fh,07ch,0ceh	; 1caa  ...s..y..!...o|.
	defb 000h,067h,07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h	; 1cba  .g~...@ .....

; ======================================================================
; CODIGO 0x1cc7..0x1d4d  (134 bytes)
; ======================================================================


empieza:		; Guarda los registros y prepara la pantalla
	di			;1cc7   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;1cc8   ; guarda IX: se saca mas adelante, en otra parte
	push iy		;1cca   ; guarda IY: se saca mas adelante, en otra parte
	exx			;1ccc   ; cambia al otro juego de registros
	push hl			;1ccd   ; guarda HL: se saca mas adelante, en otra parte
	push de			;1cce   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;1ccf   ; guarda BC: se saca mas adelante, en otra parte
	exx			;1cd0   ; vuelve a los de antes: la pila del lector
	ex af,af'			;1cd1   ; guarda A en el otro juego: la pila del lector
	push af			;1cd2   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld (01d4dh),sp		;1cd3   ; guarda la pila del lector
	ld sp,011ffh		;1cd7
	call prepara_la_pantalla		;1cda   ; SCREEN 2, con la VRAM limpia
	call prepara_la_interrupcion		;1cdd   ; prepara la interrupcion
	call direcciones_de_las_lineas		;1ce0   ; direcciones de las lineas
	call tabla_de_bytes_del_reves		;1ce3   ; tabla de bytes del reves
empieza_la_carrera:		; Presentacion, relojes a cero y a correr
	call calla_la_musica		;1ce6   ; calla la musica
	call presentacion_de_la_etapa		;1ce9   ; alterna lo que hay que hacer y como va la general
	call preparado		;1cec   ; el letrero de antes de salir
	call arranca_la_musica		;1cef   ; arranca la musica
	ld de,01c87h		;1cf2   ; el reloj del mejor
	ld hl,026c0h		;1cf5   ; reloj a cero
	ld bc,00009h		;1cf8   ; 9 bytes
	ldir		;1cfb   ; copia reloj a cero en: el reloj del mejor
	ld de,01c91h		;1cfd   ; tu reloj
	ld hl,026c0h		;1d00   ; reloj a cero
	ld bc,00009h		;1d03   ; 9 bytes
	ldir		;1d06   ; copia reloj a cero en: tu reloj
	call pinta_los_marcadores		;1d08   ; el mapa, el reloj y el puesto
	call prepara_la_carrera		;1d0b   ; sitio, rumbo, velocidad y los doce rivales
	ld a,001h		;1d0e   ; 1, para si corren los relojes
	ld (01c86h),a		;1d10   ; guarda si corren los relojes
	call olvida_los_sitios		;1d13   ; olvida los sitios
	ld hl,00000h		;1d16
	ld (01e10h),hl		;1d19   ; suelto 1D7C
vuelta_de_la_carrera:		; Los mandos; con la sexta tecla, la pausa
	ei			;1d1c   ; vuelven las interrupciones, y con ellas la musica
	call mira_el_mando		;1d1d   ; un bit por direccion
	bit 5,a		;1d20   ; bit 5 de A?
	jp nz,pausa		;1d22   ; si: con el espacio, vuelve a empezar la etapa
mueve_y_pinta:		; Lo que se hace en cada vuelta
	push af			;1d25   ; guarda A y banderas mientras llama a monta_la_vista y mira_el_suelo
	call monta_la_vista		;1d26   ; el recorrido visto desde arriba
	call mira_el_suelo		;1d29   ; las cuatro casillas de alrededor
	call guarda_el_sitio		;1d2c   ; cada cuatro vueltas buenas, por si te caes
	call mueve_a_los_rivales		;1d2f   ; los doce, por su camino grabado
	pop af			;1d32   ; A y banderas otra vez: rumbo, velocidad y sitio
	call mueve_al_corredor		;1d33   ; rumbo, velocidad y sitio
	call pinta_y_ensenia		;1d36   ; las figuras, y espera a que la interrupcion lo suba
	call pinta_los_puntos_del_mapa		;1d39   ; con sprites
	call mira_los_puestos_2		;1d3c   ; mira los puestos 2
	call mira_la_meta		;1d3f   ; al llegar para los relojes y espera
	call quita_o_pon_la_musica		;1d42   ; con la V
	call mira_los_puestos		;1d45   ; mira los puestos
	call c,espera_tras_la_caida		;1d48   ; espera tras la caida
	jr vuelta_de_la_carrera		;1d4b   ; los mandos

; ----------------------------------------------------------------------
; DATOS pila_del_lector: Pila del lector
;   0x1d4d..0x1d4f  (2 bytes)
DATA_pila_del_lector:
	defb 000h,000h	; 1d4d

; ======================================================================
; CODIGO 0x1d4f..0x1e10  (193 bytes)
; ======================================================================


prepara_la_carrera:		; Sitio, rumbo, velocidad y los doce rivales
	xor a			;1d4f   ; A a cero, para el rumbo
	ld (01f23h),a		;1d50   ; guarda el rumbo
	ld (01f24h),a		;1d53   ; guarda un dato que nadie lee
	ld hl,0001ch		;1d56
	ld (02b97h),hl		;1d59   ; guarda lo que falta para la meta
	ld hl,003d1h		;1d5c   ; la general, en vivo
	ld (02b9ah),hl		;1d5f   ; guarda la fila de la vista
	ld hl,04023h		;1d62   ; doce fichas de catorce bytes
	ld de,040cbh		;1d65   ; el primer rival de la pista
	ld bc,000a8h		;1d68   ; 168 bytes
	ldir		;1d6b   ; copia doce fichas de catorce bytes en: el primer rival de la pista
	ret			;1d6d   ; fin de prepara_la_carrera
mueve_al_corredor:		; Rumbo, velocidad y sitio
	ld e,a			;1d6e
	ld a,0ffh		;1d6f   ; 0xFF, para el rebote
	ld (02163h),a		;1d71   ; guarda el rebote
	ld a,(01f24h)		;1d74   ; un dato que nadie lee
	and a			;1d77   ; es cero? (un dato que nadie lee)
	jr nz,frena_y_acelera		;1d78   ; no: arriba acelera, abajo frena
	res 0,e		;1d7a   ; quita el bit 0 de E
	res 1,e		;1d7c   ; quita el bit 1 de E
frena_y_acelera:		; Arriba acelera, abajo frena; de cuatro en cuatro
	call gira		;1d7e   ; gira
	ld a,(01f23h)		;1d81   ; el rumbo
	ld d,a			;1d84   ; el rumbo, a D
	ld hl,01f24h		;1d85   ; un dato que nadie lee
	ld a,(hl)			;1d88   ; lee un dato que nadie lee
	and 0fch		;1d89   ; un dato que nadie lee: solo los bits de 0xFC
	bit 2,e		;1d8b   ; bit 2 de E?
	jr z,mira_si_acelera		;1d8d   ; no: mira si acelera
	and a			;1d8f   ; mira si A es cero
	jr z,mira_si_acelera		;1d90   ; si: mira si acelera
	dec a			;1d92
	dec a			;1d93
	dec a			;1d94
	dec a			;1d95
mira_si_acelera:		; Mira si acelera
	bit 3,e		;1d96   ; bit 3 de E?
	jr z,mira_si_es_un_rumbo_impar		;1d98   ; no: en esos, una vuelta de cada dos va a la velocidad minima
	cp 03ch		;1d9a   ; un dato que nadie lee: 0x3C?
	jr z,mira_si_es_un_rumbo_impar		;1d9c   ; si: en esos, una vuelta de cada dos va a la velocidad minima
	inc a			;1d9e   ; un dato que nadie lee + 1
	inc a			;1d9f   ; un dato que nadie lee + 1
	inc a			;1da0   ; un dato que nadie lee + 1
	inc a			;1da1   ; un dato que nadie lee + 1
mira_si_es_un_rumbo_impar:		; En esos, una vuelta de cada dos va a la velocidad minima
	ld (hl),a			;1da2   ; lo guarda en un dato que nadie lee
	ld b,a			;1da3   ; un dato que nadie lee, a B
	ld a,b			;1da4   ; un dato que nadie lee, a A
	and 030h		;1da5   ; un dato que nadie lee: solo los bits de 0x30
	or d			;1da7   ; un dato que nadie lee, junto con el rumbo
	add a,a			;1da8   ; un dato que nadie lee + un dato que nadie lee
	ld hl,01f28h		;1da9   ; columnas y lineas, para cuatro velocidades y dieciseis rumbos
	add a,l			;1dac   ; HL + A, sin tocar otros registros: columnas y lineas
	ld l,a			;1dad   ; L, ya sumado
	adc a,h			;1dae   ; el acarreo pasa a H
	sub l			;1daf   ; sin contar L dos veces
	ld h,a			;1db0   ; H, ya sumado: HL listo
	push hl			;1db1   ; HL pasa a IX
	pop ix		;1db2   ; y ya esta en IX
	ld l,(ix+000h)		;1db4
	ld h,000h		;1db7   ; H a cero, para multiplicar solo L
	ld b,h			;1db9   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1dba   ; bit 7 de L?
	jr z,suma_la_velocidad		;1dbc   ; no: suma la velocidad
	ld h,0ffh		;1dbe
	ld b,h			;1dc0
suma_la_velocidad:		; Suma la velocidad
	add hl,hl			;1dc1   ; HL x 2, y quedan 2
	add hl,hl			;1dc2   ; HL x 2, y quedan 1
	add hl,hl			;1dc3   ; HL x 2, y ya esta
	ex de,hl			;1dc4   ; HL pasa a DE, y al reves
	ld hl,(02b96h)		;1dc5   ; la fraccion del sitio
	ld a,(02b98h)		;1dc8   ; lo que falta, byte alto
	add hl,de			;1dcb   ; la fraccion del sitio + DE
	adc a,b			;1dcc   ; lo que falta, byte alto + H a cero, para multiplicar solo L
	ld (02b96h),hl		;1dcd   ; guarda la fraccion del sitio
	ld (02b98h),a		;1dd0   ; guarda lo que falta, byte alto
	ld l,(ix+001h)		;1dd3
	ld h,000h		;1dd6   ; H a cero, para multiplicar solo L
	ld b,h			;1dd8   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1dd9   ; bit 7 de L?
	jr z,suma_la_velocidad_2		;1ddb   ; no: suma la velocidad 2
	ld h,0ffh		;1ddd
	ld b,h			;1ddf
suma_la_velocidad_2:		; Suma la velocidad 2
	add hl,hl			;1de0   ; HL x 2, y quedan 2
	add hl,hl			;1de1   ; HL x 2, y quedan 1
	add hl,hl			;1de2   ; HL x 2, y ya esta
	ex de,hl			;1de3   ; HL pasa a DE, y al reves
	ld hl,(02b99h)		;1de4   ; la fraccion de la linea
	ld a,(02b9bh)		;1de7   ; la linea, byte alto
	add hl,de			;1dea   ; la fraccion de la linea + DE
	adc a,b			;1deb   ; la linea, byte alto + H a cero, para multiplicar solo L
	ld (02b99h),hl		;1dec   ; guarda la fraccion de la linea
	ld (02b9bh),a		;1def   ; guarda la linea, byte alto
	ld a,(01f23h)		;1df2   ; el rumbo
	add a,a			;1df5   ; x 8: el rumbo
	add a,a			;1df6   ; x 8: el rumbo
	add a,a			;1df7   ; x 8: el rumbo
	ld c,a			;1df8   ; el rumbo + el rumbo + el + el rumbo + el rumbo +, a C
	ld a,(01f22h)		;1df9   ; la pedalada
	add a,c			;1dfc   ; la pedalada + el rumbo + el rumbo + el + el rumbo +
	ld hl,02028h		;1dfd   ; si cada ficha esta elegida
	add a,l			;1e00   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;1e01   ; L, ya sumado
	adc a,h			;1e02   ; el acarreo pasa a H
	sub l			;1e03   ; sin contar L dos veces
	ld h,a			;1e04   ; H, ya sumado: HL listo
	ld a,(hl)			;1e05   ; lee el byte que toca
	ld b,a			;1e06
	ld d,068h		;1e07
	ld e,068h		;1e09
	call apunta_un_corredor		;1e0b   ; apunta un corredor
	ei			;1e0e   ; vuelven las interrupciones, y con ellas la musica
	ret			;1e0f   ; fin de suma_la_velocidad_2

; ----------------------------------------------------------------------
; DATOS suelto_1D7C: Suelto 1D7C
;   0x1e10..0x1e14  (4 bytes)
DATA_suelto_1D7C:
	defb 000h,000h,000h,000h	; 1e10

; ======================================================================
; CODIGO 0x1e14..0x1ed8  (196 bytes)
; ======================================================================


gira:		; Gira
	ld a,e			;1e14
	ld (01f27h),a		;1e15   ; guarda los mandos
	ld a,(01f22h)		;1e18   ; la pedalada
	ld b,a			;1e1b   ; la pedalada, a B
	ld hl,01f23h		;1e1c   ; el rumbo
	ld a,(hl)			;1e1f   ; lee el rumbo
	ld (01f21h),a		;1e20   ; guarda el rumbo de antes
	ld a,(02163h)		;1e23   ; el rebote
	bit 7,a		;1e26   ; bit 7 del rebote?
	call z,rebota		;1e28   ; le cambia el rumbo
	ld a,(hl)			;1e2b   ; lee el byte que toca
	ld c,a			;1e2c
	bit 0,e		;1e2d   ; bit 0 de E?
	jr z,endereza_por_la_derecha		;1e2f   ; no: sin tocar la derecha, la bici vuelve sola a ir recta
	ld ix,01ed8h		;1e31   ; diez
	ld d,00ah		;1e35
busca_el_rumbo_a_la_derecha:		; Busca el rumbo a la derecha
	cp (ix+000h)		;1e37   ; el rumbo de partida
	jr nz,otro_rumbo		;1e3a   ; no: otro rumbo
	ld a,(ix+001h)		;1e3c   ; el rumbo que queda
	ld b,(ix+002h)		;1e3f   ; el dibujo
	jr rumbo_a_la_derecha_puesto		;1e42   ; rumbo a la derecha puesto
otro_rumbo:		; Otro rumbo
	inc ix		;1e44   ; IX al byte siguiente
	inc ix		;1e46   ; IX al byte siguiente
	inc ix		;1e48   ; IX al byte siguiente
	dec d			;1e4a
	jr nz,busca_el_rumbo_a_la_derecha		;1e4b   ; no: busca el rumbo a la derecha
	ld a,c			;1e4d
rumbo_a_la_derecha_puesto:		; Rumbo a la derecha puesto
	jr mira_si_gira_a_la_izquierda		;1e4e   ; mira si gira a la izquierda
endereza_por_la_derecha:		; Sin tocar la derecha, la bici vuelve sola a ir recta
	ld ix,01ef6h		;1e50
	ld d,002h		;1e54
busca_como_enderezar:		; Busca como enderezar
	cp (ix+000h)		;1e56   ; el rumbo de partida
	jr nz,otro_rumbo_que_enderezar		;1e59   ; no: otro rumbo que enderezar
	ld a,(ix+001h)		;1e5b   ; el rumbo que queda
	ld c,a			;1e5e   ; el rumbo que queda, a C
	ld b,(ix+002h)		;1e5f   ; el dibujo
	jr mira_si_gira_a_la_izquierda		;1e62   ; mira si gira a la izquierda
otro_rumbo_que_enderezar:		; Otro rumbo que enderezar
	inc ix		;1e64   ; IX al byte siguiente
	inc ix		;1e66   ; IX al byte siguiente
	inc ix		;1e68   ; IX al byte siguiente: diez
	dec d			;1e6a
	jr nz,busca_como_enderezar		;1e6b   ; no: busca como enderezar
mira_si_gira_a_la_izquierda:		; Mira si gira a la izquierda
	bit 1,e		;1e6d   ; bit 1 de E?
	jr z,endereza_por_la_izquierda		;1e6f   ; no: endereza por la izquierda
	ld ix,01efch		;1e71   ; diez
	ld d,00ah		;1e75
busca_el_rumbo_a_la_izquierda:		; Busca el rumbo a la izquierda
	cp (ix+000h)		;1e77   ; el rumbo de partida
	jr nz,otro_rumbo_2		;1e7a   ; no: otro rumbo 2
	ld a,(ix+001h)		;1e7c   ; el rumbo que queda
	ld b,(ix+002h)		;1e7f   ; el dibujo
	jr rumbo_a_la_izquierda_puesto		;1e82   ; rumbo a la izquierda puesto
otro_rumbo_2:		; Otro rumbo 2
	inc ix		;1e84   ; IX al byte siguiente
	inc ix		;1e86   ; IX al byte siguiente
	inc ix		;1e88   ; IX al byte siguiente
	dec d			;1e8a
	jr nz,busca_el_rumbo_a_la_izquierda		;1e8b   ; no: busca el rumbo a la izquierda
	ld a,c			;1e8d
rumbo_a_la_izquierda_puesto:		; Rumbo a la izquierda puesto
	jr guarda_el_rumbo		;1e8e   ; Y mueve las piernas
endereza_por_la_izquierda:		; Endereza por la izquierda
	ld ix,01f1ah		;1e90
	ld d,002h		;1e94
busca_como_enderezar_2:		; Busca como enderezar 2
	cp (ix+000h)		;1e96   ; el rumbo de partida
	jr nz,otro_rumbo_que_enderezar_2		;1e99   ; no: otro rumbo que enderezar 2
	ld a,(ix+001h)		;1e9b   ; el rumbo que queda
	ld c,a			;1e9e   ; el rumbo que queda, a C
	ld b,(ix+002h)		;1e9f   ; el dibujo
	jr guarda_el_rumbo		;1ea2   ; Y mueve las piernas
otro_rumbo_que_enderezar_2:		; Otro rumbo que enderezar 2
	inc ix		;1ea4   ; IX al byte siguiente
	inc ix		;1ea6   ; IX al byte siguiente
	inc ix		;1ea8   ; IX al byte siguiente
	dec d			;1eaa
	jr nz,busca_como_enderezar_2		;1eab   ; no: busca como enderezar 2
guarda_el_rumbo:		; Y mueve las piernas
	and 00fh		;1ead   ; el rumbo que queda: solo los bits de 0x0F
	ld (hl),a			;1eaf   ; lo guarda donde apunta HL
	ld d,a			;1eb0   ; el rumbo que queda, a D
	cp c			;1eb1   ; el rumbo que queda, contra C
	ld a,b			;1eb2   ; el dibujo, a A
	jr nz,guarda_la_pedalada		;1eb3   ; no: guarda la pedalada
	ld a,e			;1eb5
	and 003h		;1eb6   ; A: solo los bits de 3
	jr z,pedalea_segun_la_velocidad		;1eb8   ; si: pedalea segun la velocidad
	ld (01f20h),a		;1eba   ; guarda hacia donde giras
pedalea_segun_la_velocidad:		; Pedalea segun la velocidad
	ld a,(01f24h)		;1ebd   ; un dato que nadie lee
	cp 010h		;1ec0   ; un dato que nadie lee: 0x10?
	jr c,rumbo_puesto		;1ec2   ; si: rumbo puesto
	cp 028h		;1ec4   ; un dato que nadie lee: 0x28?
	jr nc,pedalea_deprisa		;1ec6   ; no: pedalea deprisa
	ld a,b			;1ec8   ; el dibujo, a A
	inc a			;1ec9   ; el dibujo + 1
	jr guarda_la_pedalada		;1eca   ; guarda la pedalada
pedalea_deprisa:		; Pedalea deprisa
	ld a,b			;1ecc   ; el dibujo, a A
	and 0feh		;1ecd   ; el dibujo: solo los bits de 0xFE
	add a,002h		;1ecf   ; el dibujo + 2
guarda_la_pedalada:		; Guarda la pedalada
	and 007h		;1ed1   ; el dibujo: solo los bits de 7
	ld b,a			;1ed3   ; el dibujo, a B
	ld (01f22h),a		;1ed4   ; guarda la pedalada
rumbo_puesto:		; Rumbo puesto
	ret			;1ed7   ; el rumbo ya esta guardado

; ----------------------------------------------------------------------
; DATOS giros_a_la_derecha: Diez: de que rumbo, a cual y con que dibujo
;   0x1ed8..0x1efc  (36 bytes)
DATA_giros_a_la_derecha:
	defb 00bh,00ch,006h,00ch,00dh,006h,00dh,00eh,006h,00eh,00fh,006h,00fh,000h,006h,000h	; 1ed8  ................
	defb 001h,006h,001h,002h,006h,002h,003h,006h,003h,004h,006h,004h,005h,006h,005h,004h	; 1ee8  ................
	defb 002h,001h,000h,002h	; 1ef8

; ----------------------------------------------------------------------
; DATOS giros_a_la_izquierda: Diez: de que rumbo, a cual y con que dibujo
;   0x1efc..0x1f20  (36 bytes)
DATA_giros_a_la_izquierda:
	defb 005h,004h,002h,004h,003h,002h,003h,002h,002h,002h,001h,002h,001h,000h,002h,000h	; 1efc  ................
	defb 00fh,002h,00fh,00eh,002h,00eh,00dh,002h,00dh,00ch,002h,00ch,00bh,002h,00bh,00ch	; 1f0c  ................
	defb 006h,00fh,000h,006h	; 1f1c

; ----------------------------------------------------------------------
; DATOS como_vas: Hacia donde, pedalada, rumbo y velocidad
;   0x1f20..0x1f24  (4 bytes)
DATA_como_vas:
	defb 000h,000h,000h,000h	; 1f20

; ----------------------------------------------------------------------
; DATOS suelto_1EB1: Suelto 1EB1
;   0x1f24..0x1f28  (4 bytes)
DATA_suelto_1EB1:
	defb 000h,000h,000h,000h	; 1f24

; ----------------------------------------------------------------------
; DATOS avance_de_cada_rumbo: Columnas y lineas, para cuatro velocidades y
;   dieciseis rumbos
;   0x1f28..0x1fa8  (128 bytes)
DATA_avance_de_cada_rumbo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f38  ................
	defb 000h,0f0h,008h,0f0h,010h,0f0h,010h,0f8h,010h,000h,010h,008h,010h,010h,010h,008h	; 1f48  ................
	defb 000h,010h,0f0h,008h,0f0h,010h,0f0h,008h,0f0h,000h,0f0h,0f8h,0f0h,0f0h,0f8h,0f0h	; 1f58  ................
	defb 000h,0e8h,00ch,0e8h,018h,0e8h,018h,0f4h,018h,000h,018h,00ch,018h,018h,018h,00ch	; 1f68  ................
	defb 000h,018h,0e8h,00ch,0e8h,018h,0e8h,00ch,0e8h,000h,0e8h,0f4h,0e8h,0e8h,0f4h,0e8h	; 1f78  ................
	defb 000h,0e0h,010h,0e0h,020h,0e0h,020h,0f0h,020h,000h,020h,010h,020h,020h,020h,010h	; 1f88  .... . . . .   .
	defb 000h,020h,0e0h,010h,0e0h,020h,0e0h,010h,0e0h,000h,0e0h,0f0h,0e0h,0e0h,0f0h,0e0h	; 1f98  . ... ..........

; ----------------------------------------------------------------------
; DATOS avance_de_los_rivales: Lo mismo, para ellos
;   0x1fa8..0x2028  (128 bytes)
DATA_avance_de_los_rivales:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fa8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fb8  ................
	defb 000h,0f0h,008h,0f0h,010h,0f0h,010h,0f8h,010h,000h,010h,008h,010h,010h,008h,010h	; 1fc8  ................
	defb 000h,010h,0f8h,010h,0f0h,010h,0f0h,008h,0f0h,000h,0f0h,0f8h,0f0h,0f0h,0f8h,0f0h	; 1fd8  ................
	defb 000h,0e8h,00ch,0e8h,018h,0e8h,018h,0f4h,018h,000h,018h,00ch,018h,018h,00ch,018h	; 1fe8  ................
	defb 000h,018h,0f4h,018h,0e8h,018h,0e8h,00ch,0e8h,000h,0e8h,0f4h,0e8h,0e8h,0f4h,0e8h	; 1ff8  ................
	defb 000h,0e0h,010h,0e0h,020h,0e0h,020h,0f0h,020h,000h,020h,010h,020h,020h,010h,020h	; 2008  .... . . . .  . 
	defb 000h,020h,0f0h,020h,0e0h,020h,0e0h,010h,0e0h,000h,0e0h,0f0h,0e0h,0e0h,0f0h,0e0h	; 2018  . . . ..........

; ----------------------------------------------------------------------
; DATOS dibujo_de_cada_rumbo: Ocho pedaladas por rumbo; los bits 6 y 7, del
;   reves
;   0x2028..0x20a8  (128 bytes)
DATA_dibujo_de_cada_rumbo:
	defb 009h,009h,00ah,00ah,049h,049h,00ah,00ah,048h,048h,048h,048h,048h,048h,048h,048h	; 2028  ....II..HHHHHHHH
	defb 045h,045h,046h,046h,047h,047h,045h,045h,044h,044h,044h,044h,044h,044h,044h,044h	; 2038  EEFFGGEEDDDDDDDD
	defb 041h,041h,042h,042h,043h,043h,041h,041h,040h,040h,040h,040h,040h,040h,040h,040h	; 2048  AABBCCAA@@@@@@@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2058  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2068  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2078  ................
	defb 001h,001h,002h,002h,003h,003h,001h,001h,004h,004h,004h,004h,004h,004h,004h,004h	; 2088  ................
	defb 005h,005h,006h,006h,007h,007h,006h,006h,008h,008h,008h,008h,008h,008h,008h,008h	; 2098  ................

; ======================================================================
; CODIGO 0x20a8..0x2162  (186 bytes)
; ======================================================================


mira_el_suelo:		; Las cuatro casillas de alrededor: si no son carretera, frena o te caes
	xor a			;20a8   ; A a cero, para si se esta en el limite
	ld (03aafh),a		;20a9   ; guarda si se esta en el limite
	ld hl,(02b9ch)		;20ac   ; el rincon de la vista
	ld a,l			;20af   ; el rincon de la vista, byte bajo, a A
	and 003h		;20b0   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;20b2   ; el rincon de la vista, byte bajo, a B
	ld a,h			;20b3   ; el rincon de la vista, byte alto, a A
	and 003h		;20b4   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;20b6   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;20b7   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	add a,a			;20b8   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;20b9   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;20ba   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,b			;20bb   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	ld hl,09ebch		;20bc   ; si cada ficha esta elegida
	add a,l			;20bf   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;20c0   ; L, ya sumado
	adc a,h			;20c1   ; el acarreo pasa a H
	sub l			;20c2   ; sin contar L dos veces
	ld h,a			;20c3   ; H, ya sumado: HL listo
	ex de,hl			;20c4   ; HL pasa a DE, y al reves
	ld hl,0016bh		;20c5   ; 0x016B: a lo que se suma
	add hl,de			;20c8   ; 0x016B: a lo que se suma + DE
	ld (02814h),hl		;20c9   ; guarda la primera casilla que se mira
	xor a			;20cc   ; A a cero, para si se ha frenado ya
	ld d,a			;20cd
	ld (02164h),a		;20ce   ; guarda si se ha frenado ya
	ld a,008h		;20d1
	push hl			;20d3   ; guarda HL mientras llama a mira_una_casilla
	call mira_una_casilla		;20d4   ; mira una casilla
	ld bc,00001h		;20d7   ; 1: para sumarlo
	add hl,bc			;20da   ; HL + 1: para sumarlo
	ld a,002h		;20db
	call mira_una_casilla		;20dd   ; mira una casilla
	ld bc,0001fh		;20e0   ; 31: para sumarlo
	add hl,bc			;20e3   ; HL + 31: para sumarlo
	ld a,001h		;20e4
	call mira_una_casilla		;20e6   ; mira una casilla
	pop hl			;20e9   ; HL otra vez: mira una casilla
	ld bc,00001h		;20ea   ; 1: para sumarlo
	add hl,bc			;20ed   ; HL + 1: para sumarlo
	ld a,004h		;20ee
	call mira_una_casilla		;20f0   ; mira una casilla
	ld a,d			;20f3
	ld (02162h),a		;20f4   ; guarda por donde te has salido
	and a			;20f7   ; mira si A es cero
	call z,busca_el_rebote		;20f8   ; segun por donde se ha salido
	ret			;20fb   ; fin de mira_el_suelo
busca_el_rebote:		; Segun por donde se ha salido
	add a,a			;20fc   ; dieciseis rumbos por cada manera de salirse
	add a,a			;20fd   ; dieciseis rumbos por cada manera de salirse
	ld d,a			;20fe
	ld a,(01f23h)		;20ff   ; el rumbo
	and 00ch		;2102   ; el rumbo: solo los bits de 0x0C
	rrca			;2104   ; el rumbo: gira a la derecha
	rrca			;2105   ; el rumbo: gira a la derecha
	or d			;2106   ; el rumbo, junto con D
	ld hl,02165h		;2107   ; A que rumbo te manda, segun por donde te sales
	add a,l			;210a   ; HL + A, sin tocar otros registros: A que rumbo te manda, segun por donde te sales
	ld l,a			;210b   ; L, ya sumado
	adc a,h			;210c   ; el acarreo pasa a H
	sub l			;210d   ; sin contar L dos veces
	ld h,a			;210e   ; H, ya sumado: HL listo
	ld a,(hl)			;210f   ; lee el byte que toca: el rebote
	ld (02163h),a		;2110   ; guarda el rebote
	ret			;2113   ; fin de busca_el_rebote
rebota:		; Le cambia el rumbo
	ld (hl),a			;2114   ; lo guarda donde apunta HL
	ld e,000h		;2115
	ld a,000h		;2117   ; 0, para si has chocado
	ld (01bdeh),a		;2119   ; guarda si has chocado
	ret			;211c   ; fin de rebota
mira_una_casilla:		; Mira una casilla
	ld b,a			;211d
	ld a,(hl)			;211e   ; lee el byte que toca
	bit 6,a		;211f   ; bit 6 de A?
	ret nz			;2121   ; sale de mira_una_casilla si no es cero
	ld a,b			;2122
	or d			;2123
	ld d,a			;2124
	call frena_poco		;2125   ; frena poco
	ld a,001h		;2128   ; 1, para si se ha frenado ya
	ld (02164h),a		;212a   ; guarda si se ha frenado ya
	ld (03aafh),a		;212d   ; guarda si se esta en el limite
	ld a,003h		;2130   ; 3, para si has chocado
	ld (01bdeh),a		;2132   ; guarda si has chocado
	ld a,038h		;2135
	cp (hl)			;2137
	ld (hl),0c2h		;2138
	ld a,b			;213a
	ret nz			;213b   ; sale de mira_una_casilla si no es cero
	ld (hl),003h		;213c
	xor d			;213e
	ld d,a			;213f
	ret			;2140   ; fin de mira_una_casilla
pierde_velocidad:		; Pierde velocidad
	push bc			;2141   ; guarda BC: se saca mas adelante, en otra parte
	push af			;2142   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld c,010h		;2143
mira_si_va_deprisa:		; Mira si va deprisa
	ld a,(01f24h)		;2145   ; un dato que nadie lee
	cp c			;2148   ; un dato que nadie lee, contra C
	jr nc,frena_un_escalon		;2149   ; no: frena un escalon
	ld a,000h		;214b
	jr guarda_la_velocidad		;214d   ; guarda la velocidad
frena_un_escalon:		; Frena un escalon
	sub c			;214f   ; un dato que nadie lee - C
	cp 010h		;2150   ; 0x10?
	jr nc,guarda_la_velocidad		;2152   ; no: guarda la velocidad
	ld a,010h		;2154   ; 0x10, para un dato que nadie lee
guarda_la_velocidad:		; Guarda la velocidad
	ld (01f24h),a		;2156   ; guarda un dato que nadie lee
	pop af			;2159   ; saca A y banderas, que se guardo antes de llegar aqui
	pop bc			;215a   ; saca BC, que se guardo antes de llegar aqui
	ret			;215b   ; fin de guarda_la_velocidad
frena_poco:		; Frena poco
	push bc			;215c   ; guarda BC: se saca mas adelante, en otra parte
	push af			;215d   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld c,002h		;215e
	jr mira_si_va_deprisa		;2160   ; mira si va deprisa

; ----------------------------------------------------------------------
; DATOS por_donde_te_has_salido: Por donde te has salido
;   0x2162..0x2165  (3 bytes)
DATA_por_donde_te_has_salido:
	defb 000h,000h,000h	; 2162

; ----------------------------------------------------------------------
; DATOS rebotes: A que rumbo te manda, segun por donde te sales
;   0x2165..0x21a5  (64 bytes)
DATA_rebotes:
	defb 0ffh,0ffh,0ffh,0ffh,00eh,00eh,00ah,0ffh,002h,0ffh,006h,004h,0ffh,0ffh,0ffh,0ffh	; 2165  ................
	defb 0ffh,002h,00ah,00ah,0ffh,000h,00ch,0ffh,0ffh,0ffh,004h,000h,000h,0ffh,000h,0ffh	; 2175  ................
	defb 008h,0ffh,0ffh,0ffh,00ch,008h,0ffh,0ffh,004h,0ffh,008h,008h,008h,0ffh,008h,00ah	; 2185  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,00ch,0ffh,00ch,0ffh,004h,0ffh,004h,0ffh,0ffh,0ffh,0ffh	; 2195  ................

; ======================================================================
; CODIGO 0x21a5..0x2201  (92 bytes)
; ======================================================================


pinta_los_marcadores:		; El mapa, el reloj y el puesto
	ld a,047h		;21a5
	call pantalla_de_un_color		;21a7   ; borra los puntos y pone el color A
	ld bc,00000h		;21aa
	call casilla_a_vram		;21ad   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;21b0
	add a,020h		;21b1   ; A + 0x20
	ld h,a			;21b3
	ex de,hl			;21b4   ; HL pasa a DE, y al reves
	ld hl,02251h		;21b5   ; colores del mapa del recorrido
	ld b,018h		;21b8
	ld c,007h		;21ba
	call colores_de_un_dibujo		;21bc   ; los del Spectrum, pasados a los del MSX
	ld hl,022f9h		;21bf   ; sus puntos
	ld b,040h		;21c2
	ld c,000h		;21c4
	ld d,010h		;21c6
	ld e,007h		;21c8
	call dibujo_de_un_color		;21ca   ; B y C, el sitio
	ld hl,02201h		;21cd   ; letrero de tiempo
	ld b,000h		;21d0
	ld c,008h		;21d2
	ld d,001h		;21d4
	ld e,005h		;21d6
	call dibujo_de_un_color		;21d8   ; B y C, el sitio
	ld hl,02229h		;21db   ; letrero de posicion
	ld b,020h		;21de
	ld c,008h		;21e0
	ld d,001h		;21e2
	ld e,005h		;21e4
	call dibujo_de_un_color		;21e6   ; B y C, el sitio
	ld ix,026c1h		;21e9
	ld b,008h		;21ed
	ld c,008h		;21ef
	call escribe_en_grande		;21f1   ; cifras de 8 por 16, hasta un 0xFF
	ld hl,027a5h		;21f4   ; tres
	ld de,03800h		;21f7
	ld bc,00060h		;21fa
	call copia_a_vram_2		;21fd   ; BC bytes de HL a DE
	ret			;2200   ; fin de pinta_los_marcadores

; ----------------------------------------------------------------------
; DATOS letrero_de_tiempo: Letrero de tiempo
;   0x2201..0x2229  (40 bytes)
DATA_letrero_de_tiempo:
	defb 000h,000h,000h,000h,000h,07eh,0dfh,0b1h,0beh,03ch,018h,0d8h,03bh,0b3h,066h,018h	; 2201  .....~...<..;.f.
	defb 0deh,035h,0b3h,066h,018h,0d8h,031h,0beh,066h,018h,0dfh,0b1h,0b0h,03ch,000h,000h	; 2211  .5.f..1.f....<..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2221  ........

; ----------------------------------------------------------------------
; DATOS letrero_de_posicion: Letrero de posicion
;   0x2229..0x2251  (40 bytes)
DATA_letrero_de_posicion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh,0efh,05eh,0bdh,020h,025h	; 2229  ..........=.^. %
	defb 028h,050h,0a5h,0a0h,03dh,02fh,050h,0a5h,060h,021h,021h,050h,0a5h,020h,021h,0efh	; 2239  (P..=/P.`!!P. !.
	defb 05eh,0bdh,020h,000h,000h,000h,000h,000h	; 2249  ^. .....

; ----------------------------------------------------------------------
; DATOS colores_del_mapa_del_recorrido: Colores del mapa del recorrido
;   0x2251..0x22f9  (168 bytes)
DATA_colores_del_mapa_del_recorrido:
	defb 042h,042h,042h,042h,042h,042h,042h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 2251  BBBBBBBDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,042h,042h,042h,042h	; 2261  DDDDDDDDDDDDBBBB
	defb 042h,042h,042h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 2271  BBBDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,041h,04dh,045h,046h,046h,042h,042h,04dh	; 2281  DDDDDDDDAMEFFBBM
	defb 04dh,075h,046h,046h,042h,042h,04dh,075h,046h,046h,042h,042h,042h,04dh,075h,046h	; 2291  MuFFBBMuFFBBBMuF
	defb 046h,042h,042h,042h,04dh,075h,046h,046h,042h,042h,042h,04dh,075h,046h,046h,046h	; 22a1  FBBBMuFFBBBMuFFF
	defb 042h,042h,04dh,075h,046h,046h,046h,042h,042h,04dh,04dh,075h,046h,046h,046h,042h	; 22b1  BBMuFFFBBMMuFFFB
	defb 041h,04dh,045h,046h,046h,046h,042h,041h,04dh,045h,046h,046h,042h,042h,041h,04dh	; 22c1  AMEFFFBAMEFFBBAM
	defb 075h,046h,046h,046h,042h,041h,04dh,075h,046h,046h,046h,046h,041h,04dh,045h,075h	; 22d1  uFFFBAMuFFFFAMEu
	defb 046h,046h,046h,04dh,04dh,075h,046h,046h,046h,046h,04dh,04dh,075h,046h,046h,046h	; 22e1  FFFMMuFFFFMMuFFF
	defb 042h,04dh,045h,046h,046h,046h,042h,042h	; 22f1  BMEFFFBB

; ----------------------------------------------------------------------
; DATOS mapa_dibujado_del_recorrido: Sus puntos
;   0x22f9..0x2679  (896 bytes)
DATA_mapa_dibujado_del_recorrido:
	defb 0ffh,015h,0ffh,0fdh,01ah,002h,0aeh,0ffh,02ah,0ffh,0ffh,011h,021h,05eh,0ffh,015h	; 22f9  ........*...!^..
	defb 0ffh,0fdh,01ah,00ah,0aeh,0ffh,02bh,0ffh,0fdh,015h,001h,05eh,0ffh,055h,0ffh,0ffh	; 2309  ......+....^.U..
	defb 012h,002h,0bch,0ffh,02ah,0ffh,0fah,014h,041h,05eh,0ffh,055h,0ffh,0f4h,018h,002h	; 2319  ....*...A^.U....
	defb 0beh,0ffh,0aah,0ffh,0d8h,034h,025h,07eh,000h,055h,0feh,0a0h,060h,00ah,0beh,000h	; 2329  .....4%~.U..`...
	defb 0abh,0feh,041h,0c0h,005h,076h,001h,055h,0feh,083h,020h,00ah,0feh,00ah,0abh,0fch	; 2339  ..A..v.U.. .....
	defb 082h,040h,095h,0feh,015h,05fh,0f8h,041h,040h,02bh,0deh,02ah,0afh,0f0h,0a0h,080h	; 2349  .@..._.A@+.*....
	defb 055h,0feh,055h,05fh,0e0h,0e0h,080h,0abh,0feh,02ah,0ffh,080h,0c1h,000h,057h,0f6h	; 2359  U.U_.....*....W.
	defb 055h,0ffh,0fbh,002h,008h,0abh,0feh,0abh,0feh,0f4h,004h,001h,057h,07eh,057h,0fch	; 2369  U...........W~W.
	defb 0e8h,01ah,000h,0afh,0feh,0abh,0fch,0d0h,075h,001h,057h,0feh,057h,0f8h,0a0h,0aah	; 2379  ........u.W.W...
	defb 010h,0afh,0beh,0afh,0f8h,0a1h,044h,001h,05fh,0feh,057h,0f8h,0e2h,0a8h,00ah,0adh	; 2389  ......D._.W.....
	defb 0feh,0afh,0f8h,043h,054h,001h,05fh,0fah,057h,0f8h,046h,0a8h,002h,0bfh,0feh,0abh	; 2399  ...CT._.W.F.....
	defb 0fch,0c4h,054h,001h,05fh,07eh,057h,0fch,044h,00ah,022h,0bfh,0feh,02bh,0fch,0c5h	; 23a9  ..T._~W.D."..+..
	defb 054h,001h,05fh,0feh,055h,0feh,0c6h,0aah,00ah,0bbh,0eeh,02bh,0feh,045h,044h,001h	; 23b9  T._.U......+.ED.
	defb 05fh,0feh,015h,0ffh,0c6h,028h,022h,0afh,0feh,02ah,0ffh,047h,054h,001h,05fh,07eh	; 23c9  _....("..*.GT._~
	defb 015h,0ffh,041h,0aah,002h,0afh,0feh,02bh,0ffh,0c0h,0d4h,009h,05fh,0feh,015h,0ffh	; 23d9  ..A....+...._...
	defb 040h,0a8h,002h,0afh,0fch,02ah,0ffh,040h,0c4h,001h,05fh,0feh,015h,0ffh,0e0h,0aah	; 23e9  @....*.@.._.....
	defb 010h,0aeh,0feh,02ah,0ffh,0a0h,0d4h,001h,057h,0feh,015h,0ffh,0f1h,0a8h,008h,0afh	; 23f9  ...*....W.......
	defb 0deh,02bh,0feh,0d1h,045h,001h,057h,0feh,057h,0feh,0d0h,0eah,000h,0abh,0feh,02bh	; 2409  .+..E.W.W......+
	defb 0feh,0f0h,035h,000h,057h,0feh,055h,0feh,0e8h,00ah,000h,0abh,0f6h,0abh,0fch,0f6h	; 2419  ..5.W.U.........
	defb 002h,000h,057h,0beh,057h,0fch,0fbh,081h,000h,0abh,0feh,0abh,0fch,0feh,0e0h,0c0h	; 2429  ..W.W...........
	defb 055h,0fch,057h,0f8h,0ffh,0a0h,0a0h,02ah,0feh,0afh,0f8h,0ffh,040h,060h,095h,076h	; 2439  U.W....*....@`.v
	defb 057h,0f8h,0ffh,080h,050h,02ah,0beh,0afh,0f8h,0feh,08ch,020h,015h,05eh,057h,0f8h	; 2449  W...P*..... .^W.
	defb 0feh,08ch,020h,04ah,0aeh,0afh,0f8h,0ffh,080h,030h,005h,056h,057h,0fch,0ffh,040h	; 2459  .. J.....0.VW..@
	defb 068h,002h,0aeh,0abh,0fch,0ffh,0a0h,0d4h,021h,056h,057h,0fch,0ffh,0f0h,07ch,004h	; 2469  h.......!VW...|.
	defb 0aah,02bh,0feh,0ffh,0e8h,002h,000h,056h,055h,0ffh,000h,0fch,001h,080h,02ah,02ah	; 2479  .+.....VU.....**
	defb 0bfh,0c0h,0fbh,000h,0c0h,054h,015h,05fh,0f0h,0fdh,0f8h,060h,02ah,00ah,0afh,0f8h	; 2489  .....T._...`*...
	defb 0ffh,0a4h,050h,014h,001h,05fh,0fch,0ffh,054h,050h,08ah,000h,0abh,0fch,0fdh,0fch	; 2499  ..P.._..TP......
	defb 068h,014h,000h,055h,0feh,0fbh,000h,050h,00ah,000h,0abh,0feh,0ech,000h,0a8h,054h	; 24a9  h..U...P.......T
	defb 0ffh,055h,0ffh,0d0h,001h,054h,00ah,0ffh,02ah,0ffh,0a0h,07eh,088h,014h,0ffh,055h	; 24b9  .U...T..*..~...U
	defb 0ffh,0c1h,0d5h,054h,00ah,0ffh,02bh,0ffh,042h,0aah,0aah,014h,0ffh,015h,0ffh,084h	; 24c9  ...T..+.B.......
	defb 014h,050h,0aah,0ffh,02ah,0ffh,089h,08ah,0a0h,014h,0ffh,015h,0ffh,08ch,015h,010h	; 24d9  .P..*...........
	defb 02ah,0ffh,00ah,0ffh,088h,00ah,000h,056h,0ffh,015h,0ffh,08dh,054h,000h,0aeh,0ffh	; 24e9  *......V....T...
	defb 00bh,0ffh,08ah,0a2h,010h,05eh,0ffh,015h,0ffh,08ch,054h,000h,0bah,0ffh,00ah,0ffh	; 24f9  .....^....T.....
	defb 087h,0ech,045h,05eh,0ffh,015h,0ffh,080h,034h,012h,0ach,0ffh,00ah,0ffh,040h,00ch	; 2509  ..E^....4.....@.
	defb 005h,056h,0ffh,015h,0ffh,0a0h,006h,000h,0aah,0ffh,02bh,0ffh,0ffh,083h,002h,056h	; 2519  .V........+....V
	defb 0ffh,015h,0feh,0ebh,0e2h,080h,02ah,0ffh,02bh,0feh,0f4h,003h,050h,014h,0ffh,057h	; 2529  ......*.+...P..W
	defb 0fch,0f8h,002h,0a8h,04ah,0ffh,0abh,0fch,0d0h,005h,050h,004h,0ffh,057h,0f8h,0d0h	; 2539  ....J.....P..W..
	defb 0fah,0a8h,002h,0ffh,0afh,0f8h,0f1h,055h,014h,024h,0ffh,057h,0f8h,0d1h,0aah,0aah	; 2549  .......U.$.W....
	defb 002h,0ffh,0afh,0f8h,0d0h,0d5h,045h,008h,0ffh,057h,0f8h,0f0h,03ah,0aah,000h,0ffh	; 2559  ......E..W..:...
	defb 0abh,0fch,0e8h,00dh,055h,000h,0ffh,057h,0fch,0f4h,006h,0aah,080h,0ffh,02bh,0feh	; 2569  ....U..W......+.
	defb 0f4h,003h,055h,000h,0ffh,055h,0feh,0fch,062h,0a2h,080h,0ffh,02bh,0feh,0f4h,063h	; 2579  ..U..U..b...+..c
	defb 055h,050h,0ffh,015h,0ffh,0f4h,002h,0aah,0a8h,0ffh,02ah,0ffh,0fah,005h,054h,054h	; 2589  UP........*...TT
	defb 0ffh,015h,0ffh,080h,002h,082h,08ah,0ffh,00ah,0ffh,0c0h,081h,041h,050h,0ffh,015h	; 2599  ............AP..
	defb 0ffh,0f0h,060h,0aah,0aah,0ffh,02ah,0ffh,0f8h,0d8h,055h,054h,0ffh,015h,0ffh,0f0h	; 25a9  ..`...*...UT....
	defb 0f4h,068h,0aah,0ffh,02ah,0ffh,0c0h,0e4h,055h,054h,0ffh,015h,0ffh,080h,0b8h,06ah	; 25b9  .h..*...UT.....j
	defb 0aah,0ffh,02ah,0ffh,080h,060h,045h,044h,000h,055h,0ffh,0ffh,080h,082h,0aah,000h	; 25c9  ..*..`ED.U......
	defb 02bh,0ffh,0fdh,003h,045h,054h,000h,055h,0ffh,0fdh,00eh,0a8h,0aah,000h,0abh,0ffh	; 25d9  +...ET.U........
	defb 0ffh,015h,055h,054h,000h,057h,0ffh,0fah,01ah,0aah,08ah,000h,0afh,0ffh,0fah,010h	; 25e9  ..UT.W..........
	defb 055h,054h,001h,057h,0feh,0feh,022h,02ah,0a8h,002h,0afh,0feh,0fah,030h,051h,040h	; 25f9  UT.W.."*.....0Q@
	defb 001h,05fh,0fch,0fah,020h,02ah,010h,002h,0afh,0f8h,0fah,035h,054h,002h,005h,05fh	; 2609  ._.. *.....5T.._
	defb 0f0h,0feh,02ah,0a8h,000h,00ah,0bfh,0e0h,0fah,015h,040h,082h,015h,07fh,0c0h,0d2h	; 2619  ..*.......@.....
	defb 008h,080h,004h,00ah,0ffh,0c0h,03fh,00dh,040h,02ah,015h,07fh,080h,0c0h,00ah,080h	; 2629  ......?.@*......
	defb 054h,02ah,0ffh,080h,000h,015h,000h,0aah,015h,0ffh,0feh,000h,068h,001h,056h,02ah	; 2639  T*..........h.V*
	defb 0ffh,0fah,01fh,0d4h,010h,0bch,015h,0ffh,0f4h,028h,08ah,001h,06eh,00ah,0ffh,0f4h	; 2649  .........(..n...
	defb 055h,014h,002h,0beh,015h,0ffh,0fch,06ah,088h,045h,074h,02ah,0ffh,0f4h,050h,050h	; 2659  U......j.Et*..PP
	defb 00ah,0feh,015h,0ffh,0f4h,062h,028h,005h,05ch,02ah,0ffh,0fch,050h,054h,08ah,0fah	; 2669  .....b(.\*..PT..

; ======================================================================
; CODIGO 0x2679..0x26a8  (47 bytes)
; ======================================================================


preparado:		; El letrero de antes de salir
	xor a			;2679   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;267a   ; borra los puntos y pone el color A
	ld l,028h		;267d
	ld h,000h		;267f
	ld e,005h		;2681
	ld d,018h		;2683
	ld c,004h		;2685
	ld b,009h		;2687   ; 9 vueltas
	call pinta_un_recuadro		;2689   ; se abre desde el centro
	ld hl,01061h		;268c   ; tu nombre
	ld de,026b6h		;268f
	ld bc,00008h		;2692   ; 8 bytes
	ldir		;2695   ; copia tu nombre
	ld ix,026a8h		;2697   ; textos de preparado
	call escribe_los_textos		;269b   ; columna, linea y texto, hasta un 0xFF
	ld b,096h		;269e   ; 150 vueltas
espera_tres_segundos:		; Espera tres segundos
	halt			;26a0
	djnz espera_tres_segundos		;26a1   ; repite desde 0x26A0, 150 vueltas: borra los puntos y pone el color A
	xor a			;26a3   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;26a4   ; borra los puntos y pone el color A
	ret			;26a7   ; fin de espera_tres_segundos

; ----------------------------------------------------------------------
; DATOS textos_de_preparado: Textos de preparado
;   0x26a8..0x26c0  (24 bytes)
DATA_textos_de_preparado:
	defb 006h,00bh,078h,020h,050h,052h,045h,050h,041h,052h,041h,044h,04fh,020h,045h,04ch	; 26a8  ..x PREPARADO EL
	defb 020h,050h,052h,04fh,054h,041h,0a0h,0ffh	; 26b8   PROTA..

; ----------------------------------------------------------------------
; DATOS reloj_a_cero: Reloj a cero
;   0x26c0..0x26c9  (9 bytes)
DATA_reloj_a_cero:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 26c0  .00:00...

; ======================================================================
; CODIGO 0x26c9..0x27a5  (220 bytes)
; ======================================================================


esta_a_la_vista:		; Con acarreo si no se ve
	ld e,(iy+000h)		;26c9   ; lo que le falta para la meta
	ld d,(iy+001h)		;26cc   ; lo que le falta, byte alto
	ld hl,(02b97h)		;26cf   ; lo que falta para la meta
	dec hl			;26d2   ; HL, al byte de antes de lo que falta para la meta
	dec hl			;26d3   ; HL, al byte de antes de lo que falta para la meta
	dec hl			;26d4   ; HL, al byte de antes de lo que falta para la meta
	push hl			;26d5   ; guarda HL: hace falta para otra cosa
	push de			;26d6   ; guarda DE: hace falta para otra cosa
	ex de,hl			;26d7   ; HL pasa a DE: lo que falta para la meta
	and a			;26d8   ; quita el acarreo antes de restar
	sbc hl,de		;26d9   ; HL - lo que falta para la meta
	ld a,l			;26db
	pop de			;26dc   ; DE otra vez, como en 0x26D6
	pop hl			;26dd   ; HL otra vez, como en 0x26D5
	ret c			;26de   ; sale de esta_a_la_vista si hay acarreo
	ld bc,0001bh		;26df   ; 27: para sumarlo
	add hl,bc			;26e2   ; HL + 27: para sumarlo
	and a			;26e3   ; quita el acarreo antes de restar
	sbc hl,de		;26e4   ; 27: para sumarlo - DE
	ret c			;26e6   ; sale de esta_a_la_vista si hay acarreo
	ex af,af'			;26e7   ; guarda A en el otro juego: la fila de la vista
	ld hl,(02b9ah)		;26e8   ; la fila de la vista
	dec hl			;26eb   ; HL, al byte de antes de la fila de la vista
	dec hl			;26ec   ; HL, al byte de antes de la fila de la vista
	dec hl			;26ed   ; HL, al byte de antes de la fila de la vista
	ld e,(iy+002h)		;26ee
	ld d,(iy+003h)		;26f1
	push hl			;26f4   ; guarda HL: hace falta para otra cosa
	push de			;26f5   ; guarda DE: hace falta para otra cosa
	ex de,hl			;26f6   ; HL pasa a DE: la fila de la vista
	and a			;26f7   ; quita el acarreo antes de restar
	sbc hl,de		;26f8   ; HL - la fila de la vista
	ld a,l			;26fa
	pop de			;26fb   ; DE otra vez, como en 0x26F5
	pop hl			;26fc   ; HL otra vez, como en 0x26F4
	ret c			;26fd   ; sale de esta_a_la_vista si hay acarreo
	ld bc,0001ah		;26fe   ; 26: para sumarlo
	add hl,bc			;2701   ; HL + 26: para sumarlo
	and a			;2702   ; quita el acarreo antes de restar
	sbc hl,de		;2703   ; 26: para sumarlo - DE
	ret c			;2705   ; sale de esta_a_la_vista si hay acarreo
	and a			;2706   ; sale sin acarreo, y con Z si A es cero
	ret			;2707   ; sale con Z si A es cero, y sin acarreo de esta_a_la_vista
choca_con_otro:		; Si hay un corredor encima, pierde velocidad
	ld a,d			;2708
	add a,00eh		;2709   ; A + 0x0E
	cp 068h		;270b   ; 0x68?
	ret c			;270d   ; sale de choca_con_otro si es menor
	ld a,d			;270e
	cp 076h		;270f   ; 0x76?
	ret nc			;2711   ; sale de choca_con_otro si es mayor o igual
	ld a,e			;2712
	add a,008h		;2713   ; A + 8
	cp 068h		;2715   ; 0x68?
	ret c			;2717   ; sale de choca_con_otro si es menor
	ld a,e			;2718
	cp 070h		;2719   ; 0x70?
	ret nc			;271b   ; sale de choca_con_otro si es mayor o igual
	ld a,001h		;271c   ; 1, para si has chocado
	ld (01bdeh),a		;271e   ; guarda si has chocado
	jp pierde_velocidad		;2721   ; pierde velocidad
pinta_los_puntos_del_mapa:		; Con sprites: tu y el primero
	ld hl,(040cbh)		;2724   ; el primer rival de la pista
	res 2,h		;2727   ; quita el bit 2 del primer rival de la pista, byte alto
	ld a,l			;2729   ; el primer rival de la pista, byte bajo, a A
	srl h		;272a   ; entre 2: el primer rival de la pista
	rra			;272c   ; el primer rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;272d   ; entre 2: el primer rival de la pista
	rra			;272f   ; el primer rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,00dh		;2730   ; el primer rival de la pista, byte bajo + 0x0D
	ld c,a			;2732   ; el primer rival de la pista, byte bajo, a C
	ld hl,(040cdh)		;2733   ; la linea del primer rival
	ld a,l			;2736   ; la linea del primer rival, byte bajo, a A
	srl h		;2737   ; entre 2: la linea del primer rival
	rra			;2739   ; la linea del primer rival, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;273a   ; entre 2: la linea del primer rival
	rra			;273c   ; la linea del primer rival, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;273d   ; entre 2: la linea del primer rival
	rra			;273f   ; la linea del primer rival, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,038h		;2740   ; la linea del primer rival, byte bajo + 0x38
	ld b,a			;2742   ; la linea del primer rival, byte bajo, a B
	ld hl,02805h		;2743   ; el parpadeo de los puntos
	inc (hl)			;2746   ; el parpadeo de los puntos + 1
	ld a,(hl)			;2747   ; lee el parpadeo de los puntos
	and 004h		;2748   ; el parpadeo de los puntos: solo los bits de 4
	ld e,00fh		;274a
	jr z,pon_los_tres_sprites		;274c   ; si: pon los tres sprites
	ld e,004h		;274e
pon_los_tres_sprites:		; Pon los tres sprites
	ld d,002h		;2750
	call pon_un_sprite		;2752   ; D, cual
	ld hl,(02b97h)		;2755   ; lo que falta para la meta
	res 2,h		;2758   ; quita el bit 2 de lo que falta para la meta, byte alto
	ld a,l			;275a   ; lo que falta para la meta, byte bajo, a A
	srl h		;275b   ; entre 2: lo que falta para la meta
	rra			;275d   ; lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;275e   ; entre 2: lo que falta para la meta
	rra			;2760   ; lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,010h		;2761   ; lo que falta para la meta, byte bajo + 0x10
	ld c,a			;2763   ; lo que falta para la meta, byte bajo, a C
	ld hl,(02b9ah)		;2764   ; la fila de la vista
	ld a,l			;2767   ; la fila de la vista, byte bajo, a A
	srl h		;2768   ; entre 2: la fila de la vista
	rra			;276a   ; la fila de la vista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;276b   ; entre 2: la fila de la vista
	rra			;276d   ; la fila de la vista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;276e   ; entre 2: la fila de la vista
	rra			;2770   ; la fila de la vista, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,03ah		;2771   ; la fila de la vista, byte bajo + 0x3A
	ld b,a			;2773   ; la fila de la vista, byte bajo, a B
	ld d,000h		;2774
	ld e,00ah		;2776
	call pon_un_sprite		;2778   ; D, cual
	ld d,001h		;277b
	ld e,004h		;277d
	call pon_un_sprite		;277f   ; D, cual
	ret			;2782   ; fin de pon_los_tres_sprites
pon_un_sprite:		; D, cual; B y C, el sitio; E, el color
	ld hl,01b00h		;2783
	ld a,d			;2786
	add a,a			;2787   ; cuatro bytes por sprite
	add a,a			;2788   ; cuatro bytes por sprite
	ld l,a			;2789
	ld a,b			;278a
	call un_byte_a_vram		;278b   ; A, en HL
	inc hl			;278e   ; HL al byte siguiente, para la proxima
	ld a,c			;278f
	call un_byte_a_vram		;2790   ; A, en HL
	inc hl			;2793   ; HL al byte siguiente, para la proxima
	ld a,d			;2794
	add a,a			;2795   ; cuatro bytes por sprite
	add a,a			;2796   ; cuatro bytes por sprite
	call un_byte_a_vram		;2797   ; A, en HL
	inc hl			;279a   ; HL al byte siguiente, para la proxima
	ld a,e			;279b
	call un_byte_a_vram		;279c   ; A, en HL
	ld hl,01b0ch		;279f
	jp quita_los_sprites		;27a2   ; para el VDP en el primero que toque

; ----------------------------------------------------------------------
; DATOS sprites_del_mapa: Tres
;   0x27a5..0x2805  (96 bytes)
DATA_sprites_del_mapa:
	defb 000h,000h,000h,004h,00ch,013h,020h,040h,020h,013h,00ch,004h,000h,000h,000h,000h	; 27a5  ...... @ .......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 27b5  ................
	defb 000h,000h,000h,004h,00ch,01fh,03fh,07fh,03fh,01fh,00ch,004h,000h,000h,000h,000h	; 27c5  ......?.?.......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 27d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 27e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27f5  ................

; ----------------------------------------------------------------------
; DATOS parpadeo_de_los_puntos: Parpadeo de los puntos
;   0x2805..0x2814  (15 bytes)
DATA_parpadeo_de_los_puntos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2805  ...............

; ----------------------------------------------------------------------
; DATOS casillas_del_corredor_en_la_vista: Casillas del corredor en la vista
;   0x2814..0x2838  (36 bytes)
DATA_casillas_del_corredor_en_la_vista:
	defb 000h,000h,07ah,0c6h,010h,0feh,068h,0d8h,07ah,0feh,078h,030h,00dh,07bh,0c6h,00ch	; 2814  ..z...h.z.x0.{..
	defb 0feh,068h,0d8h,07bh,0feh,074h,030h,002h,0a7h,0c9h,037h,0c9h,000h,000h,000h,000h	; 2824  .h.{.t0...7.....
	defb 000h,000h,000h,000h	; 2834

; ======================================================================
; CODIGO 0x2838..0x2863  (43 bytes)
; ======================================================================


mira_la_meta:		; Al llegar para los relojes y espera
	ld a,(02863h)		;2838   ; lo que se espera en la meta
	and a			;283b   ; es cero? (lo que se espera en la meta)
	jr nz,espera_en_la_meta		;283c   ; no: espera en la meta
	ld hl,(02b9ah)		;283e   ; la fila de la vista
	ld bc,00010h		;2841   ; 16: para restarlo
	and a			;2844   ; quita el acarreo antes de restar
	sbc hl,bc		;2845   ; la fila de la vista - 16: para restarlo
	ret nc			;2847   ; sale de mira_la_meta si no hay acarreo
	xor a			;2848   ; A a cero, para si corren los relojes
	ld (01c86h),a		;2849   ; guarda si corren los relojes
	ld a,004h		;284c   ; 4, para el color del borde
	ld (0124ah),a		;284e   ; guarda el color del borde
	ld a,00ah		;2851   ; 0x0A, para lo que se espera en la meta
espera_en_la_meta:		; Espera en la meta
	dec a			;2853
	ld (02863h),a		;2854   ; guarda lo que se espera en la meta
	ret nz			;2857   ; sale de espera_en_la_meta si no es cero: lo que se espera en la meta
	ld a,005h		;2858   ; 5, para el color del borde
	ld (0124ah),a		;285a   ; guarda el color del borde
	call calla_la_musica		;285d   ; calla la musica
	jp clasificacion		;2860   ; clasificacion

; ----------------------------------------------------------------------
; DATOS espera_en_la_meta_queda: Espera en la meta queda
;   0x2863..0x2864  (1 bytes)
DATA_espera_en_la_meta_queda:
	defb 000h	; 2863

; ======================================================================
; CODIGO 0x2864..0x28a8  (68 bytes)
; ======================================================================


arranca_la_musica:		; Arranca la musica
	xor a			;2864   ; A a cero, para si se ha quitado la musica
	ld (028a8h),a		;2865   ; guarda si se ha quitado la musica
	ld (028a9h),a		;2868   ; guarda si se ha callado la musica
	di			;286b   ; sin interrupciones mientras: calla las tres voces
	call calla_las_tres_voces		;286c   ; calla las tres voces
	ei			;286f   ; vuelven las interrupciones, y con ellas la musica
	ret			;2870   ; fin de arranca_la_musica
toca_si_no_se_ha_quitado:		; Toca si no se ha quitado
	ld a,(028a9h)		;2871   ; si se ha callado la musica
	and a			;2874   ; es cero? (si se ha callado la musica)
	ret nz			;2875   ; sale de toca_si_no_se_ha_quitado si no es cero: si se ha callado la musica
	di			;2876   ; sin interrupciones mientras: las tres voces
	call toca_la_musica		;2877   ; las tres voces, la envolvente del ruido y al PSG
	ret			;287a   ; fin de toca_si_no_se_ha_quitado
calla_la_musica:		; Calla la musica
	ld a,001h		;287b   ; 1, para si se ha quitado la musica
	ld (028a8h),a		;287d   ; guarda si se ha quitado la musica
	ld (028a9h),a		;2880   ; guarda si se ha callado la musica
	di			;2883   ; sin interrupciones mientras: calla las tres voces 2
	call calla_las_tres_voces_2		;2884   ; calla las tres voces 2
	ei			;2887   ; vuelven las interrupciones, y con ellas la musica
	ret			;2888   ; fin de calla_la_musica
quita_o_pon_la_musica:		; Con la V
	ld a,005h		;2889
	call una_fila_del_teclado		;288b   ; la fila A, entera
	and 008h		;288e   ; A: solo los bits de 8
	ret nz			;2890   ; sale de quita_o_pon_la_musica si no es cero: la fila A, entera
espera_que_suelte_la_v:		; Espera que suelte la v
	ld a,005h		;2891
	call una_fila_del_teclado		;2893   ; la fila A, entera
	and 008h		;2896   ; A: solo los bits de 8
	jr z,espera_que_suelte_la_v		;2898   ; si: espera que suelte la v
	ld hl,028a8h		;289a   ; si se ha quitado la musica
	ld a,001h		;289d   ; 1, para guardarlo en si se ha quitado la musica
	xor (hl)			;289f   ; 1, comparado, bit a bit, con si se ha quitado la musica
	ld (hl),a			;28a0   ; lo guarda en si se ha quitado la musica
	ld (028a9h),a		;28a1   ; guarda si se ha callado la musica
	jr nz,calla_la_musica		;28a4   ; no: calla la musica
	jr arranca_la_musica		;28a6   ; arranca la musica

; ----------------------------------------------------------------------
; DATOS musica_quitada: Musica quitada
;   0x28a8..0x28aa  (2 bytes)
DATA_musica_quitada:
	defb 000h,000h	; 28a8

; ----------------------------------------------------------------------
; DATOS primer_bloque_de_la_vista: Primer bloque de la vista
;   0x28aa..0x28ac  (2 bytes)
DATA_primer_bloque_de_la_vista:
	defb 000h,000h	; 28aa

; ======================================================================
; CODIGO 0x28ac..0x2925  (121 bytes)
; ======================================================================


monta_la_vista:		; El recorrido visto desde arriba
	ld hl,(02b97h)		;28ac   ; lo que falta para la meta
	ld a,(02b9ah)		;28af   ; la fila de la vista
	ld h,a			;28b2   ; la fila de la vista, a H
	ld (02b9ch),hl		;28b3   ; guarda el rincon de la vista
	push hl			;28b6   ; guarda HL, que saldra en DE
	ex de,hl			;28b7   ; HL pasa a DE: el rincon de la vista
	ld hl,(02b9ah)		;28b8   ; la fila de la vista
	res 0,l		;28bb   ; quita el bit 0 de la fila de la vista, byte bajo
	res 1,l		;28bd   ; quita el bit 1 de la fila de la vista, byte bajo
	ld c,l			;28bf   ; la fila de la vista, byte bajo, a C
	ld b,h			;28c0   ; la fila de la vista, byte alto, a B
	add hl,hl			;28c1   ; x 2: la fila de la vista
	push hl			;28c2   ; guarda HL, que saldra en BC
	add hl,hl			;28c3   ; la fila de la vista x 2, y ya esta
	pop bc			;28c4   ; BC, con lo que habia en HL
	add hl,bc			;28c5   ; la fila de la vista + BC
	ld bc,08598h		;28c6
	add hl,bc			;28c9   ; la fila de la vista + que bloque va en cada sitio
	ld (028aah),hl		;28ca   ; guarda la fila del mapa
	push hl			;28cd   ; guarda HL: hace falta para otra cosa (lo que falta para la meta)
	ld a,(02b97h)		;28ce   ; lo que falta para la meta
	srl a		;28d1   ; entre 4: lo que falta para la meta
	srl a		;28d3   ; entre 4: lo que falta para la meta
	exx			;28d5   ; cambia al otro juego de registros: lo que falta, byte alto
	ld b,a			;28d6   ; lo que falta para la meta, a B
	ld a,(02b98h)		;28d7   ; lo que falta, byte alto
	rrca			;28da   ; los bits bajos, arriba: lo que falta, byte alto
	rrca			;28db   ; los bits bajos, arriba: lo que falta, byte alto
	and 0c0h		;28dc   ; lo que falta, byte alto: solo los bits de 0xC0
	or b			;28de   ; lo que falta, byte alto, junto con lo que falta para la meta
	ld b,a			;28df   ; lo que falta, byte alto, a B
	ld c,b			;28e0   ; lo que falta, byte alto, a C
	pop hl			;28e1   ; HL otra vez, como en 0x28CD
	pop de			;28e2   ; DE, con lo que habia en HL
	push hl			;28e3   ; guarda HL: se saca mas adelante, en otra parte
	exx			;28e4   ; vuelve a los de antes
	ex de,hl			;28e5   ; HL pasa a DE, y al reves
	ld a,h			;28e6
	cpl			;28e7
	and 003h		;28e8   ; A: solo los bits de 3
	inc a			;28ea
	ld c,a			;28eb
	ld a,h			;28ec
	and 003h		;28ed   ; A: solo los bits de 3
	add a,a			;28ef   ; los bytes de una fila de bloques
	add a,a			;28f0   ; los bytes de una fila de bloques
	add a,a			;28f1   ; los bytes de una fila de bloques
	add a,a			;28f2   ; los bytes de una fila de bloques
	add a,a			;28f3   ; los bytes de una fila de bloques
	ld b,a			;28f4
	ld de,0a300h		;28f5   ; los puntos de la vista
	call nz,columna_cortada		;28f8   ; las de los bordes, a trozos
	ld iy,02925h		;28fb   ; trozo de programa al que se salta con IY
	exx			;28ff   ; cambia al otro juego de registros
	push de			;2900   ; guarda DE, que saldra en HL
	exx			;2901   ; vuelve a los de antes
	pop hl			;2902   ; HL, con lo que habia en DE
	ld a,h			;2903
	and 003h		;2904   ; A: solo los bits de 3
	ld b,006h		;2906
	jr z,columnas_que_se_ven		;2908   ; si: columnas que se ven
	dec b			;290a
columnas_que_se_ven:		; Columnas que se ven
	ld a,l			;290b
	and 003h		;290c   ; A: solo los bits de 3
	ld c,006h		;290e
	jr z,columnas_que_se_ven_2		;2910   ; si: columnas que se ven 2
	inc c			;2912
columnas_que_se_ven_2:		; Columnas que se ven 2
	push bc			;2913   ; guarda BC: se saca mas adelante, en otra parte
	exx			;2914   ; cambia al otro juego de registros
	ld c,b			;2915
	push hl			;2916   ; guarda HL: se saca mas adelante, en otra parte
	exx			;2917   ; vuelve a los de antes: HL, sus puntos
	push de			;2918   ; guarda DE: se saca mas adelante, en otra parte
	ld b,c			;2919
	push bc			;291a   ; guarda BC: se saca mas adelante, en otra parte
	call busca_un_bloque		;291b   ; HL, sus puntos
	ld bc,00020h		;291e
	ld a,004h		;2921
	jp (ix)		;2923

; ----------------------------------------------------------------------
; DATOS vuelta_de_las_filas: Trozo de programa al que se salta con IY
;   0x2925..0x294d  (40 bytes)
DATA_vuelta_de_las_filas:
	defb 0d9h,00ch,0d9h,0c1h,010h,0efh,0e1h,001h,000h,004h,009h,0ebh,0d9h,0e1h,0c5h,001h	; 2925  ................
	defb 018h,000h,009h,0c1h,0d9h,0c1h,010h,0d6h,0d9h,00eh,000h,07ah,0d9h,0e6h,003h,04fh	; 2935  ...........z...O
	defb 006h,000h,0c4h,04dh,029h,0c3h,0b9h,02ah	; 2945  ...M)..*

; ======================================================================
; CODIGO 0x294d..0x295f  (18 bytes)
; ======================================================================


columna_cortada:		; Las de los bordes, a trozos
	exx			;294d   ; cambia al otro juego de registros: trozo de programa al que se salta con IY
	ld c,b			;294e
	exx			;294f   ; vuelve a los de antes: trozo de programa al que se salta con IY
	ld iy,0295fh		;2950   ; trozo de programa al que se salta con IY
	push de			;2954   ; guarda DE: se saca mas adelante, en otra parte
	ld a,007h		;2955
	push af			;2957   ; guarda A y banderas: se saca mas adelante, en otra parte
	push bc			;2958   ; guarda BC: se saca mas adelante, en otra parte
	call busca_un_bloque		;2959   ; HL, sus puntos
	ld a,c			;295c
	jp (ix)		;295d

; ----------------------------------------------------------------------
; DATOS vuelta_de_la_columna: Trozo de programa al que se salta con IY
;   0x295f..0x2980  (33 bytes)
DATA_vuelta_de_la_columna:
	defb 0d9h,00ch,0d9h,0c1h,0f1h,03dh,0c2h,057h,029h,0d1h,079h,087h,087h,087h,087h,087h	; 295f  .....=.W).y.....
	defb 06fh,026h,000h,029h,029h,029h,019h,0ebh,0d9h,0c5h,001h,018h,000h,009h,0c1h,0d9h	; 296f  o&.)))..........
	defb 0c9h	; 297f

; ----------------------------------------------------------------------
; DATOS pinta_un_bloque_a_trozos: Trozo de programa al que se salta con IX
;   0x2980..0x29fa  (122 bytes)
DATA_pinta_un_bloque_a_trozos:
	defb 0d5h,008h,07dh,080h,06fh,07ch,0ceh,000h,067h,008h,001h,01ch,000h,008h,079h,0edh	; 2980  ..}.o|..g.....y.
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh	; 2990  .......O........
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 29a0  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh	; 29b0  ...........O....
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh	; 29c0  .......O........
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 29d0  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,008h	; 29e0  ...........O....
	defb 03dh,020h,09ah,0d1h,013h,013h,013h,013h,0fdh,0e9h	; 29f0  = ........

; ----------------------------------------------------------------------
; DATOS pinta_un_bloque_del_reves: Trozo de programa al que se salta con IX
;   0x29fa..0x2a7c  (130 bytes)
DATA_pinta_un_bloque_del_reves:
	defb 0c5h,001h,0efh,0ffh,009h,0c1h,013h,013h,013h,0d5h,008h,07dh,0a7h,098h,06fh,07ch	; 29fa  ...........}..o|
	defb 0deh,000h,067h,008h,001h,024h,000h,008h,079h,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh	; 2a0a  ..g..$..y.......
	defb 0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h	; 2a1a  .O...........O..
	defb 0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh	; 2a2a  .........O......
	defb 0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh	; 2a3a  .....O..........
	defb 0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h	; 2a4a  .O...........O..
	defb 0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh	; 2a5a  .........O......
	defb 0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,008h,03dh,0c2h,011h,02ah,0d1h,013h	; 2a6a  .....O....=..*..
	defb 0fdh,0e9h	; 2a7a

; ======================================================================
; CODIGO 0x2a7c..0x2ab9  (61 bytes)
; ======================================================================


busca_un_bloque:		; HL, sus puntos; IX, como se pinta
	push bc			;2a7c   ; guarda BC: hace falta para otra cosa
	exx			;2a7d   ; cambia al otro juego de registros
	push hl			;2a7e   ; guarda HL: hace falta para otra cosa
	ld a,c			;2a7f
	exx			;2a80   ; vuelve a los de antes
	pop hl			;2a81   ; HL otra vez, como en 0x2A7E
	ld b,000h		;2a82
	sub (hl)			;2a84
	jr c,bloque_del_reves		;2a85   ; si: bloque del reves
	cp 017h		;2a87   ; 0x17?
	jr nc,bloque_del_reves		;2a89   ; no: bloque del reves
	inc a			;2a8b
	add a,l			;2a8c   ; HL + A, sin tocar otros registros
	ld l,a			;2a8d   ; L, ya sumado
	adc a,h			;2a8e   ; el acarreo pasa a H
	sub l			;2a8f   ; sin contar L dos veces
	ld h,a			;2a90   ; H, ya sumado: HL listo
	ld b,(hl)			;2a91
bloque_del_reves:		; Bloque del reves
	ld a,b			;2a92
	and 07fh		;2a93   ; A: solo los bits de 0x7F
	bit 7,b		;2a95   ; bit 7 de B?
	ld ix,02980h		;2a97   ; trozo de programa al que se salta con IX
	jr z,bloque_del_derecho		;2a9b   ; si: bloque del derecho
	inc a			;2a9d
	ld ix,029fah		;2a9e   ; trozo de programa al que se salta con IX
bloque_del_derecho:		; Bloque del derecho
	ld c,000h		;2aa2
	ld l,a			;2aa4
	srl a		;2aa5   ; A: entre 2
	rr c		;2aa7   ; C: a la derecha, con el acarreo
	ld b,a			;2aa9
	ld a,l			;2aaa
	add a,a			;2aab   ; dieciseis bytes de colores por bloque
	ld l,a			;2aac
	ld h,000h		;2aad   ; H a cero, para multiplicar solo L
	add hl,hl			;2aaf   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;2ab0   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;2ab1   ; x 8: dieciseis bytes de colores por bloque
	add hl,bc			;2ab2   ; HL + BC
	ld bc,051bbh		;2ab3
	add hl,bc			;2ab6   ; HL + puntos y colores
	pop bc			;2ab7   ; BC otra vez, como en 0x2A7C
	ret			;2ab8   ; fin de bloque_del_derecho

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_2AB9: Trozo sin usar 2AB9
;   0x2ab9..0x2b96  (221 bytes)
DATA_trozo_sin_usar_2AB9:
	defb 0d9h,0e1h,0d9h,011h,0bch,09eh,00eh,007h,006h,007h,0c5h,0d9h,048h,0e5h,0d9h,0d5h	; 2ab9  ............H...
	defb 041h,0c5h,0d9h,079h,096h,0e5h,0d9h,0e1h,006h,000h,038h,00bh,0feh,017h,030h,007h	; 2ac9  A..y......8...0.
	defb 03ch,085h,06fh,08ch,095h,067h,046h,078h,008h,078h,0e6h,07fh,00eh,000h,06fh,0cbh	; 2ad9  <.o..gFx.x....o.
	defb 03fh,0cbh,019h,047h,07dh,087h,06fh,026h,000h,029h,029h,029h,009h,008h,0cbh,07fh	; 2ae9  ?..G}.o&.)))....
	defb 028h,040h,001h,04ah,052h,009h,013h,013h,013h,0d5h,001h,024h,000h,079h,0edh,0a8h	; 2af9  (@.JR......$.y..
	defb 0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h	; 2b09  ......O.........
	defb 0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh	; 2b19  ..O...........O.
	defb 009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0d1h,013h	; 2b29  ..........O.....
	defb 018h,03eh,001h,03bh,052h,009h,0d5h,001h,01ch,000h,079h,0edh,0a0h,0edh,0a0h,0edh	; 2b39  .>.;R.....y.....
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 2b49  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh	; 2b59  ...........O....
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0d1h,013h,013h,013h,013h	; 2b69  .......O........
	defb 0d9h,00ch,0d9h,0c1h,005h,0c2h,0cah,02ah,0e1h,001h,080h,000h,009h,0ebh,0d9h,0e1h	; 2b79  .......*........
	defb 0c5h,001h,018h,000h,009h,0c1h,0d9h,0c1h,005h,0c2h,0c3h,02ah,0c9h	; 2b89  ...........*.

; ----------------------------------------------------------------------
; DATOS sitio_en_el_recorrido: Columna y linea, con su fraccion
;   0x2b96..0x2b97  (1 bytes)
DATA_sitio_en_el_recorrido:
	defb 000h	; 2b96

; ----------------------------------------------------------------------
; DATOS rincon_del_fondo: Rincon del fondo
;   0x2b97..0x2b9a  (3 bytes)
DATA_rincon_del_fondo:
	defb 0b8h,004h,000h	; 2b97

; ----------------------------------------------------------------------
; DATOS fila_de_la_vista: Fila de la vista
;   0x2b9a..0x2b9c  (2 bytes)
DATA_fila_de_la_vista:
	defb 010h,000h	; 2b9a

; ----------------------------------------------------------------------
; DATOS rincon_de_la_vista: Rincon de la vista
;   0x2b9c..0x2b9e  (2 bytes)
DATA_rincon_de_la_vista:
	defb 000h,000h	; 2b9c

; ======================================================================
; CODIGO 0x2b9e..0x2bda  (60 bytes)
; ======================================================================


direcciones_de_las_lineas:		; Direcciones de las lineas
	ld hl,09d1eh		;2b9e   ; se rellenan al empezar
	ld de,04008h		;2ba1   ; resto 4008
	ld b,018h		;2ba4   ; 24 vueltas
una_direccion:		; Una direccion
	ld (hl),e			;2ba6
	inc hl			;2ba7   ; HL al byte siguiente de se rellenan al empezar
	ld (hl),d			;2ba8
	inc hl			;2ba9   ; HL al byte siguiente de se rellenan al empezar
	inc d			;2baa
	ld a,d			;2bab
	and 007h		;2bac   ; A: solo los bits de 7
	jr nz,una_direccion		;2bae   ; no: una direccion
	ld (hl),e			;2bb0
	inc hl			;2bb1   ; HL al byte siguiente de se rellenan al empezar
	ld a,d			;2bb2
	dec a			;2bb3
	and 018h		;2bb4   ; A: solo los bits de 0x18
	rrca			;2bb6   ; A: gira a la derecha
	rrca			;2bb7   ; A: gira a la derecha
	rrca			;2bb8   ; A: gira a la derecha
	or 058h		;2bb9   ; A, con los bits de 0x58 puestos
	ld (hl),a			;2bbb   ; lo guarda en se rellenan al empezar
	inc hl			;2bbc   ; HL al byte siguiente de se rellenan al empezar
	ld a,e			;2bbd
	add a,020h		;2bbe   ; A + 0x20
	ld e,a			;2bc0
	jr c,tercio_siguiente		;2bc1   ; si: tercio siguiente
	ld a,d			;2bc3
	sub 008h		;2bc4   ; A - 8
	ld d,a			;2bc6
tercio_siguiente:		; Tercio siguiente
	djnz una_direccion		;2bc7   ; repite desde 0x2BA6, 24 vueltas
	ret			;2bc9   ; fin de tercio_siguiente
pinta_y_ensenia:		; Las figuras, y espera a que la interrupcion lo suba
	call pinta_las_figuras		;2bca   ; las que se han ido apuntando
	ld a,001h		;2bcd   ; 1, para si la vista esta lista
	ld (02bdah),a		;2bcf   ; guarda si la vista esta lista
	ei			;2bd2   ; vuelven las interrupciones, y con ellas la musica
espera_a_que_se_vea:		; Espera a que se vea
	ld a,(02bdah)		;2bd3   ; si la vista esta lista
	and a			;2bd6   ; es cero? (si la vista esta lista)
	jr nz,espera_a_que_se_vea		;2bd7   ; no: espera a que se vea
	ret			;2bd9   ; fin de espera_a_que_se_vea

; ----------------------------------------------------------------------
; DATOS vista_lista: Vista lista
;   0x2bda..0x2bdb  (1 bytes)
DATA_vista_lista:
	defb 000h	; 2bda

; ======================================================================
; CODIGO 0x2bdb..0x2ce9  (270 bytes)
; ======================================================================


vista_a_la_vram:		; Veinticuatro casillas de arriba abajo, en tres tercios
	call sube_la_vista		;2bdb   ; puntos, y los colores que hayan cambiado
	ld hl,(02b9ch)		;2bde   ; el rincon de la vista
	ld a,l			;2be1   ; el rincon de la vista, byte bajo, a A
	and 003h		;2be2   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;2be4   ; el rincon de la vista, byte bajo, a B
	ld a,h			;2be5   ; el rincon de la vista, byte alto, a A
	and 003h		;2be6   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;2be8   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;2be9   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	add a,a			;2bea   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;2beb   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;2bec   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,b			;2bed   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	exx			;2bee   ; cambia al otro juego de registros: si cada ficha esta elegida
	ld hl,09ebch		;2bef   ; si cada ficha esta elegida
	add a,l			;2bf2   ; el rincon de la vista + el + + el + si cada ficha esta elegida, byte bajo
	ld l,a			;2bf3   ; el rincon de la vista + el + + si cada ficha esta, a L
	ld a,h			;2bf4
	adc a,000h		;2bf5   ; A + 0, con el acarreo
	ld h,a			;2bf7
	ld bc,00228h		;2bf8
	exx			;2bfb   ; vuelve a los de antes: los puntos de la vista
	ld a,b			;2bfc
	ld hl,0a300h		;2bfd   ; los puntos de la vista
	add a,l			;2c00   ; A + los puntos de la vista, byte bajo
	ld l,a			;2c01
	push hl			;2c02   ; guarda HL mientras llama a sube_casillas y toca_si_no_se_ha_quitado
	exx			;2c03   ; cambia al otro juego de registros
	push hl			;2c04   ; guarda HL mientras llama a sube_casillas y toca_si_no_se_ha_quitado
	ld de,02200h		;2c05
	exx			;2c08   ; vuelve a los de antes: sube casillas
	ld b,018h		;2c09
	ld c,008h		;2c0b
	ld de,00200h		;2c0d
	call sube_casillas		;2c10   ; sube casillas
	call toca_si_no_se_ha_quitado		;2c13   ; toca si no se ha quitado
	exx			;2c16   ; cambia al otro juego de registros
	pop hl			;2c17   ; HL otra vez, como en 0x2C04
	ld de,00100h		;2c18   ; 256: para sumarlo
	add hl,de			;2c1b   ; HL + 256: para sumarlo
	ld de,02a00h		;2c1c   ; 10752: para sumarlo
	exx			;2c1f   ; vuelve a los de antes
	ld b,018h		;2c20
	ld c,008h		;2c22
	pop hl			;2c24   ; HL otra vez, como en 0x2C02
	ld de,00800h		;2c25   ; 2048: para sumarlo
	add hl,de			;2c28   ; HL + 2048: para sumarlo
	ld de,00a00h		;2c29
	push hl			;2c2c   ; guarda HL mientras llama a sube_casillas y toca_si_no_se_ha_quitado
	exx			;2c2d   ; cambia al otro juego de registros: sube casillas
	push hl			;2c2e   ; guarda HL mientras llama a sube_casillas y toca_si_no_se_ha_quitado
	exx			;2c2f   ; vuelve a los de antes: sube casillas
	call sube_casillas		;2c30   ; sube casillas
	call toca_si_no_se_ha_quitado		;2c33   ; toca si no se ha quitado
	exx			;2c36   ; cambia al otro juego de registros
	pop hl			;2c37   ; HL otra vez, como en 0x2C2E
	ld de,00100h		;2c38   ; 256: para sumarlo
	add hl,de			;2c3b   ; HL + 256: para sumarlo
	ld de,03200h		;2c3c   ; 12800: para sumarlo
	exx			;2c3f   ; vuelve a los de antes
	ld b,018h		;2c40
	ld c,007h		;2c42
	pop hl			;2c44   ; HL otra vez: la rutina: lo que llama el lector
	ld de,00800h		;2c45   ; 2048: para sumarlo
	add hl,de			;2c48   ; HL + 2048: para sumarlo
	ld de,01200h		;2c49   ; la rutina: lo que llama el lector
	call sube_casillas		;2c4c   ; sube casillas
	call toca_si_no_se_ha_quitado		;2c4f   ; toca si no se ha quitado
	ret			;2c52   ; fin de vista_a_la_vram
sube_casillas:		; Sube casillas
	ld a,c			;2c53
	ld (02ce9h),a		;2c54   ; guarda cuantas casillas se suben
una_columna_de_casillas:		; Una columna de casillas
	push bc			;2c57   ; guarda BC: se saca mas adelante, en otra parte
	push de			;2c58   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;2c59   ; guarda HL: se saca mas adelante, en otra parte
	ex de,hl			;2c5a   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;2c5b   ; HL, la direccion de la VRAM
	ex de,hl			;2c5e   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;2c5f   ; 32: para sumarlo
	ld a,(02ce9h)		;2c62   ; cuantas casillas se suben
ocho_lineas:		; Ocho lineas
	ex af,af'			;2c65   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;2c66   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c67   ; a la VRAM
	add hl,bc			;2c69   ; HL + BC
	ld a,(hl)			;2c6a   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c6b   ; a la VRAM
	add hl,bc			;2c6d   ; HL + BC
	ld a,(hl)			;2c6e   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c6f   ; a la VRAM
	add hl,bc			;2c71   ; HL + BC
	ld a,(hl)			;2c72   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c73   ; a la VRAM
	add hl,bc			;2c75   ; HL + BC
	ld a,(hl)			;2c76   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c77   ; a la VRAM
	add hl,bc			;2c79   ; HL + BC
	ld a,(hl)			;2c7a   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c7b   ; a la VRAM
	add hl,bc			;2c7d   ; HL + BC
	ld a,(hl)			;2c7e   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c7f   ; a la VRAM
	add hl,bc			;2c81   ; HL + BC
	ld a,(hl)			;2c82   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c83   ; a la VRAM
	add hl,bc			;2c85   ; HL + BC
	ex af,af'			;2c86   ; recupera el A guardado
	dec a			;2c87
	jp nz,ocho_lineas		;2c88   ; no: ocho lineas
	exx			;2c8b   ; cambia al otro juego de registros: cuantas casillas se suben
	push de			;2c8c   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;2c8d   ; guarda HL: se saca mas adelante, en otra parte
	ld a,(02ce9h)		;2c8e   ; cuantas casillas se suben
	jp mira_si_cambia_el_color		;2c91   ; mira si cambia el color
cambia_el_color:		; Cambia el color
	ex de,hl			;2c94   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;2c95   ; HL, la direccion de la VRAM
	ex de,hl			;2c98   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;2c99   ; guarda A en el otro juego
	ld d,017h		;2c9a
	ld bc,00020h		;2c9c   ; 32: para sumarlo
una_linea_de_color:		; Una linea de color
	ex af,af'			;2c9f   ; guarda A en el otro juego
	ld e,(hl)			;2ca0
	add hl,bc			;2ca1   ; HL + BC
	ld a,(de)			;2ca2   ; lee el byte que toca
	ex (sp),hl			;2ca3   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;2ca4   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;2ca5   ; a la VRAM
	nop			;2ca7
	nop			;2ca8
	nop			;2ca9
	out (098h),a		;2caa   ; a la VRAM
	nop			;2cac
	nop			;2cad
	nop			;2cae
	out (098h),a		;2caf   ; a la VRAM
	nop			;2cb1
	nop			;2cb2
	nop			;2cb3
	out (098h),a		;2cb4   ; a la VRAM
	nop			;2cb6
	nop			;2cb7
	nop			;2cb8
	out (098h),a		;2cb9   ; a la VRAM
	nop			;2cbb
	nop			;2cbc
	nop			;2cbd
	out (098h),a		;2cbe   ; a la VRAM
	nop			;2cc0
	nop			;2cc1
	nop			;2cc2
	out (098h),a		;2cc3   ; a la VRAM
	nop			;2cc5
	nop			;2cc6
	nop			;2cc7
	out (098h),a		;2cc8   ; a la VRAM
	nop			;2cca
	nop			;2ccb
	nop			;2ccc
	ex af,af'			;2ccd   ; recupera el A guardado
	dec a			;2cce
	jp nz,una_linea_de_color		;2ccf   ; no: una linea de color
casilla_de_la_derecha:		; Casilla de la derecha
	pop de			;2cd2   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;2cd3   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;2cd4   ; 64: para sumarlo
	add hl,bc			;2cd7   ; HL + 64: para sumarlo
	ex de,hl			;2cd8   ; HL pasa a DE, y al reves
	inc hl			;2cd9   ; HL al byte siguiente, para la proxima
	exx			;2cda   ; cambia al otro juego de registros
	pop de			;2cdb   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;2cdc   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;2cdd   ; 64: para sumarlo
	add hl,bc			;2ce0   ; HL + 64: para sumarlo
	ex de,hl			;2ce1   ; HL pasa a DE, y al reves
	inc hl			;2ce2   ; HL al byte siguiente, para la proxima
	pop bc			;2ce3   ; saca BC, que se guardo antes de llegar aqui
	dec b			;2ce4
	jp nz,una_columna_de_casillas		;2ce5   ; no: una columna de casillas
	ret			;2ce8   ; fin de casilla_de_la_derecha

; ----------------------------------------------------------------------
; DATOS lineas_que_se_suben: Lineas que se suben
;   0x2ce9..0x2cea  (1 bytes)
DATA_lineas_que_se_suben:
	defb 000h	; 2ce9

; ======================================================================
; CODIGO 0x2cea..0x2dad  (195 bytes)
; ======================================================================


mira_si_cambia_el_color:		; Mira si cambia el color
	ld b,000h		;2cea
mira_el_color_de_una_linea:		; Mira el color de una linea
	ex af,af'			;2cec   ; guarda A en el otro juego: al VDP
	push hl			;2ced   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;2cee   ; la direccion de la VRAM, byte bajo
	out (099h),a		;2cef   ; al VDP
	ld a,d			;2cf1   ; la direccion de la VRAM, byte alto
	out (099h),a		;2cf2   ; al VDP
	ld l,(hl)			;2cf4
	ld h,000h		;2cf5
	in a,(098h)		;2cf7   ; a la VRAM
	cp (hl)			;2cf9
	jp nz,color_distinto		;2cfa   ; no: color distinto
	ex de,hl			;2cfd   ; HL pasa a DE, y al reves
	ld c,008h		;2cfe
	add hl,bc			;2d00   ; HL + BC
	ex de,hl			;2d01   ; HL pasa a DE, y al reves
	pop hl			;2d02   ; HL otra vez, como en 0x2CED
	ld c,024h		;2d03
	add hl,bc			;2d05   ; HL + BC
	ex af,af'			;2d06   ; recupera el A guardado
	dec a			;2d07
	jp nz,mira_el_color_de_una_linea		;2d08   ; no: mira el color de una linea
	jp casilla_de_la_derecha		;2d0b   ; casilla de la derecha
color_distinto:		; Color distinto
	pop hl			;2d0e   ; saca HL, que se guardo antes de llegar aqui
	jp cambia_el_color		;2d0f   ; cambia el color
apunta_un_corredor:		; Apunta un corredor
	ld hl,02db2h		;2d12   ; cuantas figuras hay apuntadas
	ld a,(hl)			;2d15   ; lee cuantas figuras hay apuntadas
	inc (hl)			;2d16   ; cuantas figuras hay apuntadas + 1
	add a,a			;2d17   ; x 4: cuantas figuras hay apuntadas
	add a,a			;2d18   ; x 4: cuantas figuras hay apuntadas
	ld hl,02db3h		;2d19   ; cuatro bytes por cada uno
	add a,l			;2d1c   ; HL + A, sin tocar otros registros: cuatro bytes por cada uno
	ld l,a			;2d1d   ; L, ya sumado
	adc a,h			;2d1e   ; el acarreo pasa a H
	sub l			;2d1f   ; sin contar L dos veces
	ld h,a			;2d20   ; H, ya sumado: HL listo
	push hl			;2d21   ; HL pasa a HL
	pop hl			;2d22   ; y ya esta en HL
	ld (hl),b			;2d23
	inc hl			;2d24   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;2d25
	inc hl			;2d26   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;2d27
	ret			;2d28   ; fin de apunta_un_corredor
pinta_las_figuras:		; Las que se han ido apuntando
	ld hl,02db2h		;2d29   ; cuantas figuras hay apuntadas
	ld a,(hl)			;2d2c   ; lee cuantas figuras hay apuntadas
	and a			;2d2d   ; mira si A es cero
	ret z			;2d2e   ; sale de pinta_las_figuras si es cero
	ld (hl),000h		;2d2f   ; 0, en cuantas figuras hay apuntadas
	ld hl,02db3h		;2d31   ; cuatro bytes por cada uno
una_figura:		; Una figura
	push af			;2d34   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld a,020h		;2d35   ; 0x20, para las filas de la figura
	ld (02dadh),a		;2d37   ; guarda las filas de la figura
	ld de,00000h		;2d3a
	ld (02daeh),de		;2d3d   ; guarda lo que se salta de la figura
	ld (02db0h),de		;2d41   ; guarda lo que se salta por abajo
	ld b,(hl)			;2d45
	inc hl			;2d46   ; HL al byte siguiente de cuatro bytes por cada uno
	ld e,(hl)			;2d47
	inc hl			;2d48   ; HL al byte siguiente de cuatro bytes por cada uno
	ld a,(hl)			;2d49   ; lee cuatro bytes por cada uno
	inc hl			;2d4a   ; HL al byte siguiente de cuatro bytes por cada uno
	inc hl			;2d4b   ; HL al byte siguiente de cuatro bytes por cada uno
	cp 0d0h		;2d4c   ; 0xD0?
	jr nc,otro_corredor_que_pintar		;2d4e   ; no: otro corredor que pintar
	ld d,a			;2d50
	cp 018h		;2d51   ; 0x18?
	jr nc,recorta_el_adorno_por_abajo		;2d53   ; no: recorta el adorno por abajo
	push hl			;2d55   ; guarda HL: hace falta para otra cosa (las filas de la figura)
	add a,008h		;2d56   ; A + 8
	ld (02dadh),a		;2d58   ; guarda las filas de la figura
	ld a,018h		;2d5b   ; 0x18 menos D
	sub d			;2d5d   ; 0x18 menos D - D
	add a,a			;2d5e   ; cuatro bytes por figura apuntada
	add a,a			;2d5f   ; cuatro bytes por figura apuntada
	add a,a			;2d60   ; cuatro bytes por figura apuntada
	ld l,a			;2d61
	ld h,000h		;2d62
	ld (02daeh),hl		;2d64   ; guarda lo que se salta de la figura
	pop hl			;2d67   ; HL otra vez, como en 0x2D55
	ld d,018h		;2d68
	jr pinta_el_adorno		;2d6a   ; pinta el adorno
recorta_el_adorno_por_abajo:		; Recorta el adorno por abajo
	cp 0b8h		;2d6c   ; 0xB8?
	jr c,pinta_el_adorno		;2d6e   ; si: pinta el adorno
	push hl			;2d70   ; guarda HL: hace falta para otra cosa (las filas de la figura)
	ld a,0d0h		;2d71   ; 0xD0 menos D
	sub d			;2d73   ; 0xD0 menos D - D
	ld (02dadh),a		;2d74   ; guarda las filas de la figura
	neg		;2d77   ; A, con el signo cambiado
	ld l,a			;2d79
	ld h,000h		;2d7a
	ld (02db0h),hl		;2d7c   ; guarda lo que se salta por abajo
	pop hl			;2d7f   ; HL otra vez, como en 0x2D70
pinta_el_adorno:		; Pinta el adorno
	ld a,e			;2d80
	cp 0d8h		;2d81   ; 0xD8?
	jr nc,otro_corredor_que_pintar		;2d83   ; no: otro corredor que pintar
	ld e,a			;2d85
	ld c,b			;2d86
	push hl			;2d87   ; guarda HL: se saca mas adelante, en otra parte
	ld a,b			;2d88
	and 0c0h		;2d89   ; A: solo los bits de 0xC0
	jr z,pintalo_del_derecho		;2d8b   ; si: pintalo del derecho
	cp 080h		;2d8d   ; 0x80?
	jr z,pintalo_boca_abajo		;2d8f   ; si: pintalo boca abajo
	cp 040h		;2d91   ; 0x40?
	jr z,pintalo_del_reves		;2d93   ; si: pintalo del reves
	call pinta_un_corredor_del_reves_y_boca_abajo		;2d95   ; pinta un corredor del reves y boca abajo
	jr corredor_pintado		;2d98   ; corredor pintado
pintalo_del_reves:		; Pintalo del reves
	call pinta_un_corredor_del_reves		;2d9a   ; pinta un corredor del reves
	jr corredor_pintado		;2d9d   ; corredor pintado
pintalo_boca_abajo:		; Pintalo boca abajo
	call colores_del_adorno		;2d9f   ; colores del adorno
	jr corredor_pintado		;2da2   ; corredor pintado
pintalo_del_derecho:		; Pintalo del derecho
	call pinta_un_corredor		;2da4   ; pinta un corredor
corredor_pintado:		; Corredor pintado
	pop hl			;2da7   ; saca HL, que se guardo antes de llegar aqui
otro_corredor_que_pintar:		; Otro corredor que pintar
	pop af			;2da8   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;2da9
	jr nz,una_figura		;2daa   ; no: una figura
	ret			;2dac   ; fin de otro_corredor_que_pintar

; ----------------------------------------------------------------------
; DATOS recortes_de_la_figura: Recortes de la figura
;   0x2dad..0x2db2  (5 bytes)
DATA_recortes_de_la_figura:
	defb 020h,000h,000h,000h,000h	; 2dad

; ----------------------------------------------------------------------
; DATOS corredores_apuntados: Cuantos, y cuatro bytes por cada uno
;   0x2db2..0x2db3  (1 bytes)
DATA_corredores_apuntados:
	defb 000h	; 2db2

; ----------------------------------------------------------------------
; DATOS corredores_apuntados_uno_a_uno: Cuatro bytes por cada uno
;   0x2db3..0x2e05  (82 bytes)
DATA_corredores_apuntados_uno_a_uno:
	defb 01bh,011h,030h,000h,00eh,060h,0a7h,0edh,052h,030h,037h,0fdh,07eh,007h,0b1h,0fdh	; 2db3  ..0..`..R07.~...
	defb 077h,007h,0fdh,04eh,00eh,0ddh,0e5h,0e1h,0cdh,041h,035h,0e5h,02ah,05ah,018h,0fdh	; 2dc3  w..N.....A5.*Z..
	defb 07eh,00fh,016h,0ffh,05fh,0cbh,07fh,020h,003h,05fh,016h,000h,0a7h,019h,0ebh,0e1h	; 2dd3  ~..._.. ._......
	defb 023h,073h,023h,072h,0fdh,0cbh,007h,06eh,028h,008h,0fdh,07eh,00eh,032h,054h,03eh	; 2de3  #s#r...n(..~.2T>
	defb 018h,000h,0ddh,0e1h,0cdh,056h,03eh,018h,024h,0fdh,0cbh,007h,06eh,020h,01eh,0fdh	; 2df3  .....V>.$...n ..
	defb 000h,000h	; 2e03

; ======================================================================
; CODIGO 0x2e05..0x2e16  (17 bytes)
; ======================================================================


tabla_de_bytes_del_reves:		; Tabla de bytes del reves
	ld hl,0bb00h		;2e05   ; la tabla de bytes del reves
un_byte_del_reves:		; Un byte del reves
	ld c,l			;2e08
	ld b,008h		;2e09   ; 8 vueltas
un_bit_del_reves:		; Un bit del reves
	rr c		;2e0b   ; C: a la derecha, con el acarreo
	rl a		;2e0d   ; A: a la izquierda, con el acarreo
	djnz un_bit_del_reves		;2e0f   ; repite desde 0x2E0B, 8 vueltas
	ld (hl),a			;2e11   ; lo guarda en la tabla de bytes del reves
	inc l			;2e12
	jr nz,un_byte_del_reves		;2e13   ; no: un byte del reves
	ret			;2e15   ; fin de un_bit_del_reves

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_2E16: Trozo sin usar 2E16
;   0x2e16..0x2e8a  (116 bytes)
DATA_trozo_sin_usar_2E16:
	defb 022h,088h,02eh,0cdh,09eh,02bh,0cdh,005h,02eh,021h,000h,0a3h,011h,001h,0a3h,001h	; 2e16  "....+...!......
	defb 07fh,011h,036h,000h,0edh,0b0h,03ah,088h,02eh,047h,016h,008h,01eh,010h,0cdh,0cdh	; 2e26  ..6...:..G......
	defb 02eh,03ah,088h,02eh,047h,016h,028h,01eh,010h,0cdh,011h,02fh,03ah,088h,02eh,047h	; 2e36  .:..G.(..../:..G
	defb 016h,008h,01eh,030h,0cdh,05bh,02fh,03ah,088h,02eh,047h,016h,028h,01eh,030h,0cdh	; 2e46  ...0.[/:..G.(.0.
	defb 0b7h,02fh,03ah,089h,02eh,047h,016h,008h,01eh,058h,0cdh,0cdh,02eh,03ah,089h,02eh	; 2e56  ./:..G...X...:..
	defb 047h,016h,028h,01eh,058h,0cdh,011h,02fh,03ah,089h,02eh,047h,016h,008h,01eh,078h	; 2e66  G.(.X../:..G...x
	defb 0cdh,05bh,02fh,03ah,089h,02eh,047h,016h,028h,01eh,078h,0cdh,0b7h,02fh,0cdh,0dbh	; 2e76  .[/:..G.(.x../..
	defb 02bh,0c9h,000h,000h	; 2e86

; ======================================================================
; CODIGO 0x2e8a..0x3073  (489 bytes)
; ======================================================================


sube_la_vista:		; Puntos, y los colores que hayan cambiado
	ld hl,(02b9ch)		;2e8a   ; el rincon de la vista
	ld a,l			;2e8d   ; el rincon de la vista, byte bajo, a A
	and 003h		;2e8e   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;2e90   ; el rincon de la vista, byte bajo, a B
	ld a,h			;2e91   ; el rincon de la vista, byte alto, a A
	and 003h		;2e92   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;2e94   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;2e95   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	add a,a			;2e96   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;2e97   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;2e98   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,b			;2e99   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	ld hl,09ebch		;2e9a   ; si cada ficha esta elegida
	add a,l			;2e9d   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;2e9e   ; L, ya sumado
	adc a,h			;2e9f   ; el acarreo pasa a H
	sub l			;2ea0   ; sin contar L dos veces
	ld h,a			;2ea1   ; H, ya sumado: HL listo
	ex de,hl			;2ea2   ; HL pasa a DE, y al reves
	ld hl,0014ah		;2ea3   ; 0x014A: a lo que se suma
	add hl,de			;2ea6   ; 0x014A: a lo que se suma + DE
	ld a,047h		;2ea7   ; 0x47, para guardarlo donde apunta HL
	ld bc,0001dh		;2ea9
	ld (hl),a			;2eac   ; lo guarda donde apunta HL
	inc hl			;2ead   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2eae   ; lo guarda donde apunta HL
	inc hl			;2eaf   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2eb0   ; lo guarda donde apunta HL
	inc hl			;2eb1   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2eb2   ; lo guarda donde apunta HL
	add hl,bc			;2eb3   ; 0x014A: a lo que se suma + BC
	ld (hl),a			;2eb4   ; lo guarda donde apunta HL
	inc hl			;2eb5   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2eb6   ; lo guarda donde apunta HL
	inc hl			;2eb7   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2eb8   ; lo guarda donde apunta HL
	inc hl			;2eb9   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2eba   ; lo guarda donde apunta HL
	add hl,bc			;2ebb   ; 0x014A: a lo que se suma + BC
	ld (hl),a			;2ebc   ; lo guarda donde apunta HL
	inc hl			;2ebd   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2ebe   ; lo guarda donde apunta HL
	inc hl			;2ebf   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2ec0   ; lo guarda donde apunta HL
	inc hl			;2ec1   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2ec2   ; lo guarda donde apunta HL
	add hl,bc			;2ec3   ; 0x014A: a lo que se suma + BC
	ld (hl),a			;2ec4   ; lo guarda donde apunta HL
	inc hl			;2ec5   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2ec6   ; lo guarda donde apunta HL
	inc hl			;2ec7   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2ec8   ; lo guarda donde apunta HL
	inc hl			;2ec9   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2eca   ; lo guarda donde apunta HL
	add hl,bc			;2ecb   ; 0x014A: a lo que se suma + BC
	ret			;2ecc   ; fin de sube_la_vista
pinta_un_corredor:		; Pinta un corredor
	ld a,b			;2ecd
	and 03fh		;2ece   ; A: solo los bits de 0x3F
	ld h,a			;2ed0
	ld l,000h		;2ed1
	ld bc,046bbh		;2ed3
	add hl,bc			;2ed6   ; HL + con su mascara, 24 filas
	ld bc,(02daeh)		;2ed7   ; lo que se salta de la figura
	add hl,bc			;2edb   ; con su mascara, 24 filas + lo que se salta de la figura
	ld b,d			;2edc
	ld c,e			;2edd
	ex de,hl			;2ede   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;2edf   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ex de,hl			;2ee2   ; HL pasa a DE: de la linea B y la columna C a su byte
	ld a,(02dadh)		;2ee3   ; las filas de la figura
	ld b,a			;2ee6   ; las filas de la figura, a B
linea_de_la_figura:		; Linea de la figura
	ld c,(hl)			;2ee7
	inc hl			;2ee8   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2ee9   ; lee el byte que toca
	and c			;2eea
	or (hl)			;2eeb
	inc hl			;2eec   ; HL al byte siguiente, para la proxima
	ld (de),a			;2eed   ; lo guarda donde apunta DE
	inc de			;2eee   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2eef
	inc hl			;2ef0   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2ef1   ; lee el byte que toca
	and c			;2ef2
	or (hl)			;2ef3
	inc hl			;2ef4   ; HL al byte siguiente, para la proxima
	ld (de),a			;2ef5   ; lo guarda donde apunta DE
	inc de			;2ef6   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2ef7
	inc hl			;2ef8   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2ef9   ; lee el byte que toca
	and c			;2efa
	or (hl)			;2efb
	inc hl			;2efc   ; HL al byte siguiente, para la proxima
	ld (de),a			;2efd   ; lo guarda donde apunta DE
	inc de			;2efe   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2eff
	inc hl			;2f00   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2f01   ; lee el byte que toca
	and c			;2f02
	or (hl)			;2f03
	inc hl			;2f04   ; HL al byte siguiente, para la proxima
	ld (de),a			;2f05   ; lo guarda donde apunta DE
	inc de			;2f06   ; DE al byte siguiente, para la proxima
	ld a,01ch		;2f07   ; 0x1C menos E
	add a,e			;2f09   ; DE + A, sin tocar otros registros
	ld e,a			;2f0a   ; E, ya sumado
	adc a,d			;2f0b   ; el acarreo pasa a D
	sub e			;2f0c   ; sin contar E dos veces
	ld d,a			;2f0d   ; D, ya sumado: DE listo
	djnz linea_de_la_figura		;2f0e   ; repite desde 0x2EE7, B vueltas
	ret			;2f10   ; fin de linea_de_la_figura
colores_del_adorno:		; Colores del adorno
	ld a,b			;2f11
	and 03fh		;2f12   ; A: solo los bits de 0x3F
	ld h,a			;2f14
	ld l,000h		;2f15
	ld bc,046bbh		;2f17
	add hl,bc			;2f1a   ; HL + con su mascara, 24 filas
	ld bc,(02db0h)		;2f1b   ; lo que se salta por abajo
	and a			;2f1f   ; quita el acarreo antes de restar
	sbc hl,bc		;2f20   ; con su mascara, 24 filas - lo que se salta por abajo
	ld a,d			;2f22
	add a,01fh		;2f23   ; A + 0x1F
	ld b,a			;2f25
	ld c,e			;2f26
	ex de,hl			;2f27   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;2f28   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ex de,hl			;2f2b   ; HL pasa a DE: de la linea B y la columna C a su byte
	ld a,(02dadh)		;2f2c   ; las filas de la figura
	ld b,a			;2f2f   ; las filas de la figura, a B
linea_de_la_figura_2:		; Linea de la figura 2
	ld c,(hl)			;2f30
	inc hl			;2f31   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2f32   ; lee el byte que toca
	and c			;2f33
	or (hl)			;2f34
	inc hl			;2f35   ; HL al byte siguiente, para la proxima
	ld (de),a			;2f36   ; lo guarda donde apunta DE
	inc de			;2f37   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2f38
	inc hl			;2f39   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2f3a   ; lee el byte que toca
	and c			;2f3b
	or (hl)			;2f3c
	inc hl			;2f3d   ; HL al byte siguiente, para la proxima
	ld (de),a			;2f3e   ; lo guarda donde apunta DE
	inc de			;2f3f   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2f40
	inc hl			;2f41   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2f42   ; lee el byte que toca
	and c			;2f43
	or (hl)			;2f44
	inc hl			;2f45   ; HL al byte siguiente, para la proxima
	ld (de),a			;2f46   ; lo guarda donde apunta DE
	inc de			;2f47   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2f48
	inc hl			;2f49   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2f4a   ; lee el byte que toca
	and c			;2f4b
	or (hl)			;2f4c
	inc hl			;2f4d   ; HL al byte siguiente, para la proxima
	ld (de),a			;2f4e   ; lo guarda donde apunta DE
	inc de			;2f4f   ; DE al byte siguiente, para la proxima
	ld a,e			;2f50
	sub 024h		;2f51   ; A - 0x24
	ld e,a			;2f53
	ld a,d			;2f54
	sbc a,000h		;2f55   ; A - 0, con el acarreo
	ld d,a			;2f57
	djnz linea_de_la_figura_2		;2f58   ; repite desde 0x2F30, B vueltas
	ret			;2f5a   ; fin de linea_de_la_figura_2
pinta_un_corredor_del_reves:		; Pinta un corredor del reves
	ld a,b			;2f5b
	and 03fh		;2f5c   ; A: solo los bits de 0x3F
	ld h,a			;2f5e
	ld l,000h		;2f5f
	ld bc,046bbh		;2f61
	add hl,bc			;2f64   ; HL + con su mascara, 24 filas
	ld bc,(02daeh)		;2f65   ; lo que se salta de la figura
	add hl,bc			;2f69   ; con su mascara, 24 filas + lo que se salta de la figura
	ld b,d			;2f6a
	ld c,e			;2f6b
	ex de,hl			;2f6c   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;2f6d   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	inc hl			;2f70   ; HL al byte siguiente, para la proxima
	inc hl			;2f71   ; HL al byte siguiente, para la proxima
	inc hl			;2f72   ; HL al byte siguiente, para la proxima
	ld c,l			;2f73
	ld b,h			;2f74
	ld a,(02dadh)		;2f75   ; las filas de la figura
	ld hl,0bb00h		;2f78   ; la tabla de bytes del reves
linea_del_corredor_del_reves:		; Linea del corredor del reves
	ex af,af'			;2f7b   ; guarda A en el otro juego
	ld a,(de)			;2f7c   ; lee el byte que toca
	inc de			;2f7d   ; DE al byte siguiente, para la proxima
	ld l,a			;2f7e
	ld a,(bc)			;2f7f
	and (hl)			;2f80
	ex de,hl			;2f81   ; HL pasa a DE, y al reves
	ld e,(hl)			;2f82
	ex de,hl			;2f83   ; HL pasa a DE, y al reves
	inc de			;2f84   ; DE al byte siguiente, para la proxima
	or (hl)			;2f85
	ld (bc),a			;2f86
	dec bc			;2f87   ; BC, al byte de antes
	ld a,(de)			;2f88   ; lee el byte que toca
	inc de			;2f89   ; DE al byte siguiente, para la proxima
	ld l,a			;2f8a
	ld a,(bc)			;2f8b
	and (hl)			;2f8c
	ex de,hl			;2f8d   ; HL pasa a DE, y al reves
	ld e,(hl)			;2f8e
	ex de,hl			;2f8f   ; HL pasa a DE, y al reves
	inc de			;2f90   ; DE al byte siguiente, para la proxima
	or (hl)			;2f91
	ld (bc),a			;2f92
	dec bc			;2f93   ; BC, al byte de antes
	ld a,(de)			;2f94   ; lee el byte que toca
	inc de			;2f95   ; DE al byte siguiente, para la proxima
	ld l,a			;2f96
	ld a,(bc)			;2f97
	and (hl)			;2f98
	ex de,hl			;2f99   ; HL pasa a DE, y al reves
	ld e,(hl)			;2f9a
	ex de,hl			;2f9b   ; HL pasa a DE, y al reves
	inc de			;2f9c   ; DE al byte siguiente, para la proxima
	or (hl)			;2f9d
	ld (bc),a			;2f9e
	dec bc			;2f9f   ; BC, al byte de antes
	ld a,(de)			;2fa0   ; lee el byte que toca
	inc de			;2fa1   ; DE al byte siguiente, para la proxima
	ld l,a			;2fa2
	ld a,(bc)			;2fa3
	and (hl)			;2fa4
	ex de,hl			;2fa5   ; HL pasa a DE, y al reves
	ld e,(hl)			;2fa6
	ex de,hl			;2fa7   ; HL pasa a DE, y al reves
	inc de			;2fa8   ; DE al byte siguiente, para la proxima
	or (hl)			;2fa9
	ld (bc),a			;2faa
	ld a,023h		;2fab   ; 0x23 menos C
	add a,c			;2fad   ; 0x23 menos C + C
	ld c,a			;2fae
	adc a,b			;2faf
	sub c			;2fb0
	ld b,a			;2fb1
	ex af,af'			;2fb2   ; recupera el A guardado
	dec a			;2fb3
	jr nz,linea_del_corredor_del_reves		;2fb4   ; no: linea del corredor del reves
	ret			;2fb6   ; fin de linea_del_corredor_del_reves
pinta_un_corredor_del_reves_y_boca_abajo:		; Pinta un corredor del reves y boca abajo
	ld a,b			;2fb7
	and 03fh		;2fb8   ; A: solo los bits de 0x3F
	ld h,a			;2fba
	ld l,000h		;2fbb
	ld bc,046bbh		;2fbd
	add hl,bc			;2fc0   ; HL + con su mascara, 24 filas
	ld bc,(02db0h)		;2fc1   ; lo que se salta por abajo
	and a			;2fc5   ; quita el acarreo antes de restar
	sbc hl,bc		;2fc6   ; con su mascara, 24 filas - lo que se salta por abajo
	ld a,d			;2fc8
	add a,01fh		;2fc9   ; A + 0x1F
	ld b,a			;2fcb
	ld c,e			;2fcc
	ex de,hl			;2fcd   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;2fce   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	inc hl			;2fd1   ; HL al byte siguiente, para la proxima
	inc hl			;2fd2   ; HL al byte siguiente, para la proxima
	inc hl			;2fd3   ; HL al byte siguiente, para la proxima
	ld c,l			;2fd4
	ld b,h			;2fd5
	ld a,(02dadh)		;2fd6   ; las filas de la figura
	ld hl,0bb00h		;2fd9   ; la tabla de bytes del reves
linea_del_corredor_del_reves_2:		; Linea del corredor del reves 2
	ex af,af'			;2fdc   ; guarda A en el otro juego
	ld a,(de)			;2fdd   ; lee el byte que toca
	inc de			;2fde   ; DE al byte siguiente, para la proxima
	ld l,a			;2fdf
	ld a,(bc)			;2fe0
	and (hl)			;2fe1
	ex de,hl			;2fe2   ; HL pasa a DE, y al reves
	ld e,(hl)			;2fe3
	ex de,hl			;2fe4   ; HL pasa a DE, y al reves
	inc de			;2fe5   ; DE al byte siguiente, para la proxima
	or (hl)			;2fe6
	ld (bc),a			;2fe7
	dec bc			;2fe8   ; BC, al byte de antes
	ld a,(de)			;2fe9   ; lee el byte que toca
	inc de			;2fea   ; DE al byte siguiente, para la proxima
	ld l,a			;2feb
	ld a,(bc)			;2fec
	and (hl)			;2fed
	ex de,hl			;2fee   ; HL pasa a DE, y al reves
	ld e,(hl)			;2fef
	ex de,hl			;2ff0   ; HL pasa a DE, y al reves
	inc de			;2ff1   ; DE al byte siguiente, para la proxima
	or (hl)			;2ff2
	ld (bc),a			;2ff3
	dec bc			;2ff4   ; BC, al byte de antes
	ld a,(de)			;2ff5   ; lee el byte que toca
	inc de			;2ff6   ; DE al byte siguiente, para la proxima
	ld l,a			;2ff7
	ld a,(bc)			;2ff8
	and (hl)			;2ff9
	ex de,hl			;2ffa   ; HL pasa a DE, y al reves
	ld e,(hl)			;2ffb
	ex de,hl			;2ffc   ; HL pasa a DE, y al reves
	inc de			;2ffd   ; DE al byte siguiente, para la proxima
	or (hl)			;2ffe
	ld (bc),a			;2fff
	dec bc			;3000   ; BC, al byte de antes
	ld a,(de)			;3001   ; lee el byte que toca
	inc de			;3002   ; DE al byte siguiente, para la proxima
	ld l,a			;3003
	ld a,(bc)			;3004
	and (hl)			;3005
	ex de,hl			;3006   ; HL pasa a DE, y al reves
	ld e,(hl)			;3007
	ex de,hl			;3008   ; HL pasa a DE, y al reves
	inc de			;3009   ; DE al byte siguiente, para la proxima
	or (hl)			;300a
	ld (bc),a			;300b
	ld a,c			;300c
	sub 01dh		;300d   ; A - 0x1D
	ld c,a			;300f
	ld c,a			;3010
	ld a,b			;3011
	sbc a,000h		;3012   ; A - 0, con el acarreo
	ld b,a			;3014
	ex af,af'			;3015   ; recupera el A guardado
	dec a			;3016
	jr nz,linea_del_corredor_del_reves_2		;3017   ; no: linea del corredor del reves 2
	ret			;3019   ; fin de linea_del_corredor_del_reves_2
clasificacion:		; Clasificacion
	call prepara_la_clasificacion		;301a   ; prepara la clasificacion
	call lineas_de_la_etapa		;301d   ; lineas de la etapa
	call suma_a_la_general		;3020   ; suma a la general
	jp pantalla_del_resultado		;3023   ; entrenando, repetir o dejarlo
lineas_de_la_etapa:		; Lineas de la etapa
	xor a			;3026   ; A a cero, para el puesto que se escribe
	ld (03253h),a		;3027   ; guarda el puesto que se escribe
	ld b,006h		;302a   ; 6 vueltas
	ld a,(03256h)		;302c   ; si has quedado fuera
	and a			;302f   ; es cero? (si has quedado fuera)
	jr z,una_linea_mas_si_no_entras		;3030   ; si: si vas mas atras del sexto, sales aparte
	inc b			;3032   ; 6 vueltas + 1
una_linea_mas_si_no_entras:		; Si vas mas atras del sexto, sales aparte
	ld hl,032ech		;3033
	ld (03073h),hl		;3036   ; guarda la linea que se rellena
una_linea_de_la_etapa:		; Una linea de la etapa
	push bc			;3039   ; guarda BC: el bucle lo gasta
	ld a,(03253h)		;303a   ; el puesto que se escribe
	ld l,a			;303d   ; el puesto que se escribe, a L
	ld h,000h		;303e   ; H a cero, para multiplicar solo L
	add hl,hl			;3040   ; x 8: el puesto que se escribe
	add hl,hl			;3041   ; x 8: el puesto que se escribe
	add hl,hl			;3042   ; x 8: el puesto que se escribe
	push hl			;3043   ; guarda HL: el bucle lo gasta
	ld bc,0328fh		;3044
	add hl,bc			;3047   ; HL + siete de ocho letras
	ld de,(03073h)		;3048   ; la linea que se rellena
	ld bc,00008h		;304c   ; 8 bytes
	ldir		;304f   ; copia BC bytes de HL a DE en: la linea que se rellena
	inc de			;3051   ; DE al byte siguiente de la linea que se rellena
	inc de			;3052   ; DE al byte siguiente de la linea que se rellena
	inc de			;3053   ; DE al byte siguiente de la linea que se rellena
	pop hl			;3054   ; HL otra vez, como en 0x3043
	ld bc,03257h		;3055
	add hl,bc			;3058   ; HL + siete de ocho letras
	ld bc,00005h		;3059   ; 5 bytes
	ldir		;305c   ; copia BC bytes de HL a DE en: la linea que se rellena
	ld hl,(03073h)		;305e   ; la linea que se rellena
	ld bc,0001fh		;3061   ; 31: para sumarlo
	add hl,bc			;3064   ; la linea que se rellena + 31: para sumarlo
	ld (03073h),hl		;3065   ; guarda la linea que se rellena
	ld a,(03253h)		;3068   ; el puesto que se escribe
	inc a			;306b   ; el puesto que se escribe + 1
	ld (03253h),a		;306c   ; guarda el puesto que se escribe
	pop bc			;306f   ; BC otra vez, como en 0x3039
	djnz una_linea_de_la_etapa		;3070   ; repite desde 0x3039, B vueltas: el puesto que se escribe
	ret			;3072   ; fin de una_linea_de_la_etapa

; ----------------------------------------------------------------------
; DATOS linea_que_se_rellena: Linea que se rellena
;   0x3073..0x3075  (2 bytes)
DATA_linea_que_se_rellena:
	defb 0ech,032h	; 3073

; ======================================================================
; CODIGO 0x3075..0x312d  (184 bytes)
; ======================================================================


prepara_la_clasificacion:		; Prepara la clasificacion
	call tiempos_de_los_que_no_han_llegado		;3075   ; se calculan por lo que les falta
	xor a			;3078   ; A a cero, para el puesto que se escribe
	ld (03253h),a		;3079   ; guarda el puesto que se escribe
	ld (03254h),a		;307c   ; guarda un dato que nadie lee
	xor a			;307f   ; A a cero, para si ya se ha puesto tu nombre
	ld (03255h),a		;3080   ; guarda si ya se ha puesto tu nombre
	ld a,(03b03h)		;3083   ; tu puesto
	and a			;3086   ; es cero? (tu puesto)
	jr nz,ganador_que_no_eres_tu		;3087   ; no: ganador que no eres tu
	call nombre_de_un_clasificado_2		;3089   ; nombre de un clasificado 2
	ld hl,01c92h		;308c
	ld de,03257h		;308f   ; siete de ocho letras
	ld bc,00008h		;3092   ; 8 bytes
	ldir		;3095   ; copia BC bytes de HL a DE en: siete de ocho letras
	ld a,001h		;3097   ; 1, para si ya se ha puesto tu nombre
	ld (03255h),a		;3099   ; guarda si ya se ha puesto tu nombre
	jr los_cinco_siguientes		;309c   ; los cinco siguientes
ganador_que_no_eres_tu:		; Ganador que no eres tu
	call nombre_de_un_clasificado_2		;309e   ; nombre de un clasificado 2
	ld hl,03fabh		;30a1   ; los tiempos de llegada
	ld de,03257h		;30a4   ; siete de ocho letras
	ld bc,00008h		;30a7   ; 8 bytes
	ldir		;30aa   ; copia los tiempos de llegada en: siete de ocho letras
los_cinco_siguientes:		; Los cinco siguientes
	ld a,(03253h)		;30ac   ; el puesto que se escribe
	inc a			;30af   ; el puesto que se escribe + 1
	ld (03253h),a		;30b0   ; guarda el puesto que se escribe
	ld b,005h		;30b3   ; 5 vueltas
un_clasificado:		; Un clasificado
	push bc			;30b5   ; guarda BC mientras llama a nombre_de_un_clasificado_2 y tiempo_de_un_clasificado
	call nombre_de_un_clasificado_2		;30b6   ; nombre de un clasificado 2
	call tiempo_de_un_clasificado		;30b9   ; el primero, su tiempo
	ld a,(03253h)		;30bc   ; el puesto que se escribe
	inc a			;30bf   ; el puesto que se escribe + 1
	ld (03253h),a		;30c0   ; guarda el puesto que se escribe
	pop bc			;30c3   ; BC otra vez: si has quedado fuera
	djnz un_clasificado		;30c4   ; repite desde 0x30B5, 5 vueltas: nombre de un clasificado 2
	xor a			;30c6   ; A a cero, para si has quedado fuera
	ld (03256h),a		;30c7   ; guarda si has quedado fuera
	ld a,(03255h)		;30ca   ; si ya se ha puesto tu nombre
	and a			;30cd   ; es cero? (si ya se ha puesto tu nombre)
	jr nz,clasificacion_preparada		;30ce   ; no: clasificacion preparada
	ld a,(03b03h)		;30d0   ; tu puesto
	push af			;30d3   ; guarda A y banderas mientras llama a nombre_de_un_clasificado_2 y tiempo_de_un_clasificado
	ld a,(03253h)		;30d4   ; el puesto que se escribe
	ld (03b03h),a		;30d7   ; guarda tu puesto
	call nombre_de_un_clasificado_2		;30da   ; nombre de un clasificado 2
	call tiempo_de_un_clasificado		;30dd   ; el primero, su tiempo
	pop af			;30e0   ; A y banderas otra vez: tu puesto
	ld (03b03h),a		;30e1   ; guarda tu puesto
	sub 006h		;30e4   ; A - 6
	ld l,a			;30e6
	ld h,000h		;30e7   ; H a cero, para multiplicar solo L
	push hl			;30e9   ; guarda HL, que saldra en BC
	add hl,hl			;30ea   ; x 8: tu puesto
	add hl,hl			;30eb   ; x 8: tu puesto
	add hl,hl			;30ec   ; HL x 2, y ya esta
	pop bc			;30ed   ; BC, con lo que habia en HL
	add hl,bc			;30ee   ; HL + BC
	ld bc,033b8h		;30ef
	add hl,bc			;30f2   ; HL + del septimo al decimotercero
	ld de,0339ch		;30f3   ; texto del ultimo
	ld bc,00008h		;30f6   ; 8 bytes
	ldir		;30f9   ; copia BC bytes de HL a DE en: texto del ultimo
	ld a,001h		;30fb   ; 1, para si has quedado fuera
	ld (03256h),a		;30fd   ; guarda si has quedado fuera
clasificacion_preparada:		; Clasificacion preparada
	ret			;3100   ; las siete lineas estan listas
tiempo_de_un_clasificado:		; El primero, su tiempo; los demas, la diferencia
	ld a,(03b03h)		;3101   ; tu puesto
	ld c,a			;3104   ; tu puesto, a C
	ld a,(03253h)		;3105   ; el puesto que se escribe
	cp c			;3108   ; el puesto que se escribe, contra tu puesto
	jr z,tu_tiempo		;3109   ; si: tu tiempo
	jr c,busca_su_tiempo		;310b   ; si: busca su tiempo
	dec a			;310d   ; el puesto que se escribe - 1
busca_su_tiempo:		; Busca su tiempo
	ld l,a			;310e   ; el puesto que se escribe, a L
	ld h,000h		;310f   ; H a cero, para multiplicar solo L
	add hl,hl			;3111   ; HL x 2, y quedan 2
	add hl,hl			;3112   ; HL x 2, y quedan 1
	add hl,hl			;3113   ; HL x 2, y ya esta
	ex de,hl			;3114   ; HL pasa a DE, y al reves
	ld iy,03fabh		;3115   ; los tiempos de llegada
	add iy,de		;3119   ; IY + DE
	ld l,(iy+006h)		;311b
	ld h,(iy+007h)		;311e
	jr $+43		;3121   ; pon la diferencia
tu_tiempo:		; Tu tiempo
	ld a,001h		;3123   ; 1, para si ya se ha puesto tu nombre
	ld (03255h),a		;3125   ; guarda si ya se ha puesto tu nombre
	ld hl,(01c98h)		;3128
	jr $+33		;312b   ; pon la diferencia

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_312D: Trozo sin usar 312D
;   0x312d..0x314c  (31 bytes)
DATA_trozo_sin_usar_312D:
	defb 03ah,053h,032h,06fh,026h,000h,029h,029h,029h,0ebh,0fdh,021h,04fh,032h,0fdh,019h	; 312d  :S2o&.)))..!O2..
	defb 0fdh,06eh,006h,0fdh,066h,007h,0cdh,09bh,01ch,0e6h,003h,05fh,016h,000h,019h	; 313d  .n..f......_...

; ======================================================================
; CODIGO 0x314c..0x3197  (75 bytes)
; ======================================================================


pon_la_diferencia:		; Pon la diferencia
	ld de,(0325dh)		;314c   ; tiempos y nombres de la clasificacion
	ld (031a5h),hl		;3150
	ld (0319dh),hl		;3153
	and a			;3156   ; quita el acarreo antes de restar
	sbc hl,de		;3157   ; HL - tiempos y nombres de la clasificacion
	jr z,mismo_tiempo		;3159   ; si: mismo tiempo
	ld a,l			;315b
	call numero_en_cifras		;315c   ; A, en centenas, decenas y unidades
	ld a,e			;315f
	and a			;3160   ; mira si A es cero
	jr nz,decenas_de_la_diferencia		;3161   ; no: decenas de la diferencia
	ld a,0f0h		;3163
decenas_de_la_diferencia:		; Decenas de la diferencia
	add a,030h		;3165   ; A + 0x30
	ld (031a1h),a		;3167
	ld a,b			;316a
	and a			;316b   ; mira si A es cero
	jr nz,unidades_de_la_diferencia		;316c   ; no: unidades de la diferencia
	ld a,0f0h		;316e
unidades_de_la_diferencia:		; Unidades de la diferencia
	add a,030h		;3170   ; A + 0x30
	ld (031a2h),a		;3172
	ld a,c			;3175
	add a,030h		;3176   ; A + 0x30
	ld (031a3h),a		;3178
	ld de,0319fh		;317b
	jr nombre_de_un_clasificado		;317e   ; nombre de un clasificado
mismo_tiempo:		; Mismo tiempo
	ld de,03197h		;3180   ; tiempo en letras
nombre_de_un_clasificado:		; Nombre de un clasificado
	ld a,(03253h)		;3183   ; el puesto que se escribe
	ld l,a			;3186   ; el puesto que se escribe, a L
	ld h,000h		;3187   ; H a cero, para multiplicar solo L
	add hl,hl			;3189   ; x 8: el puesto que se escribe
	add hl,hl			;318a   ; x 8: el puesto que se escribe
	add hl,hl			;318b   ; x 8: el puesto que se escribe
	ld bc,03257h		;318c
	add hl,bc			;318f   ; HL + siete de ocho letras
	ex de,hl			;3190   ; HL pasa a DE, y al reves
	ld bc,00008h		;3191   ; 8 bytes
	ldir		;3194   ; copia BC bytes de HL a DE
	ret			;3196   ; fin de nombre_de_un_clasificado

; ----------------------------------------------------------------------
; DATOS tiempo_en_letras: Tiempo en letras
;   0x3197..0x31a7  (16 bytes)
DATA_tiempo_en_letras:
	defb 020h,04dh,020h,054h,020h,0ffh,000h,000h,020h,041h,020h,033h,030h,0ffh,000h,000h	; 3197   M T ... A 30...

; ======================================================================
; CODIGO 0x31a7..0x3253  (172 bytes)
; ======================================================================


nombre_de_un_clasificado_2:		; Nombre de un clasificado 2
	ld a,(03253h)		;31a7   ; el puesto que se escribe
	ld l,a			;31aa   ; el puesto que se escribe, a L
	ld h,000h		;31ab   ; H a cero, para multiplicar solo L
	add hl,hl			;31ad   ; x 8: el puesto que se escribe
	add hl,hl			;31ae   ; x 8: el puesto que se escribe
	add hl,hl			;31af   ; x 8: el puesto que se escribe
	ld de,0328fh		;31b0   ; siete de ocho letras
	add hl,de			;31b3   ; HL + siete de ocho letras
	ex de,hl			;31b4   ; HL pasa a DE: siete de ocho letras
	ld hl,01061h		;31b5   ; tu nombre
	ld a,(03b03h)		;31b8   ; tu puesto
	ld c,a			;31bb   ; tu puesto, a C
	ld a,(03253h)		;31bc   ; el puesto que se escribe
	cp c			;31bf   ; el puesto que se escribe, contra tu puesto
	jr z,copia_el_nombre		;31c0   ; si: copia el nombre
	jr c,nombre_de_un_rival		;31c2   ; si: nombre de un rival
	dec a			;31c4   ; el puesto que se escribe - 1
nombre_de_un_rival:		; Nombre de un rival
	ld l,a			;31c5   ; el puesto que se escribe, a L
	ld h,000h		;31c6   ; H a cero, para multiplicar solo L
	add hl,hl			;31c8   ; HL x 2, y quedan 2
	add hl,hl			;31c9   ; HL x 2, y quedan 1
	add hl,hl			;31ca   ; HL x 2, y ya esta
	ld bc,01021h		;31cb   ; los nombres
	add hl,bc			;31ce   ; HL + los nombres
copia_el_nombre:		; Copia el nombre
	ld bc,00008h		;31cf   ; 8 bytes
	ldir		;31d2   ; copia BC bytes de HL a DE
	ret			;31d4   ; fin de copia_el_nombre
tiempos_de_los_que_no_han_llegado:		; Se calculan por lo que les falta
	ld a,(03b03h)		;31d5   ; tu puesto
	cp 00ch		;31d8   ; tu puesto: 0x0C?
	jr c,mira_si_has_ganado		;31da   ; si: mira si has ganado
	ret			;31dc   ; fin de tiempos_de_los_que_no_han_llegado
mira_si_has_ganado:		; Mira si has ganado
	and a			;31dd   ; mira si A es cero
	jr nz,desde_tu_puesto		;31de   ; no: desde tu puesto
	ld hl,01c92h		;31e0
	ld de,03fa3h		;31e3   ; tu tiempo de llegada
	ld bc,00008h		;31e6   ; 8 bytes
	ldir		;31e9   ; copia BC bytes de HL a DE en: tu tiempo de llegada
desde_tu_puesto:		; Desde tu puesto
	ld c,a			;31eb
	ld a,00ch		;31ec   ; 0x0C menos C
	sub c			;31ee   ; 0x0C menos C - C
	ld b,a			;31ef
	ld l,c			;31f0
	ld h,000h		;31f1   ; H a cero, para multiplicar solo L
	add hl,hl			;31f3   ; HL x 2, y quedan 2
	add hl,hl			;31f4   ; HL x 2, y quedan 1
	add hl,hl			;31f5   ; HL x 2, y ya esta
	ex de,hl			;31f6   ; HL pasa a DE, y al reves
	ld ix,03fabh		;31f7   ; los tiempos de llegada
	add ix,de		;31fb   ; IX + DE
mira_si_has_ganado_2:		; Mira si has ganado 2
	push bc			;31fd   ; guarda BC mientras llama a al_azar_2 y segundos_a_minutos
	call al_azar_2		;31fe   ; con el registro R
	and 003h		;3201   ; A: solo los bits de 3
	inc a			;3203
	ld e,a			;3204
	ld d,000h		;3205   ; D a cero: solo cuenta E
	ld l,(ix-002h)		;3207
	ld h,(ix-001h)		;320a
	add hl,de			;320d   ; HL + DE
	ld (ix+006h),l		;320e
	ld (ix+007h),h		;3211
	call segundos_a_minutos		;3214   ; segundos a minutos
	ld (ix+000h),d		;3217
	ld (ix+001h),e		;321a
	ld (ix+002h),03ah		;321d
	ld (ix+003h),b		;3221
	ld (ix+004h),c		;3224
	ld bc,00008h		;3227   ; 8: para sumarlo
	add ix,bc		;322a   ; IX, 8 mas: a lo que sigue
	pop bc			;322c   ; BC otra vez, como en 0x31FD
	djnz mira_si_has_ganado_2		;322d   ; repite desde 0x31FD, B vueltas: con el registro R
	ret			;322f   ; fin de mira_si_has_ganado_2
segundos_a_minutos:		; Segundos a minutos
	ld bc,0003ch		;3230   ; 60: para restarlo
	ld e,0ffh		;3233
quita_minutos:		; Quita minutos
	inc e			;3235
	and a			;3236   ; quita el acarreo antes de restar
	sbc hl,bc		;3237   ; HL - BC
	jr nc,quita_minutos		;3239   ; no: quita minutos
	add hl,bc			;323b   ; HL + BC
	ld a,e			;323c
	ld d,02fh		;323d
minutos_en_letras:		; Minutos en letras
	inc d			;323f
	sub 00ah		;3240   ; A - 0x0A
	jr nc,minutos_en_letras		;3242   ; no: minutos en letras
	add a,03ah		;3244   ; A + 0x3A
	ld e,a			;3246
	ld a,l			;3247
	ld b,02fh		;3248
segundos_en_letras:		; Segundos en letras
	inc b			;324a
	sub 00ah		;324b   ; A - 0x0A
	jr nc,segundos_en_letras		;324d   ; no: segundos en letras
	add a,03ah		;324f   ; A + 0x3A
	ld c,a			;3251
	ret			;3252   ; fin de segundos_en_letras

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_clasificacion: Cuentas de la clasificacion
;   0x3253..0x3257  (4 bytes)
DATA_cuentas_de_la_clasificacion:
	defb 000h,000h,000h,000h	; 3253

; ----------------------------------------------------------------------
; DATOS tiempos_de_la_clasificacion: Siete de ocho letras
;   0x3257..0x325d  (6 bytes)
DATA_tiempos_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h	; 3257

; ----------------------------------------------------------------------
; DATOS tiempos_y_nombres_de_la_clasificacion: Tiempos y nombres de la
;   clasificacion
;   0x325d..0x328f  (50 bytes)
DATA_tiempos_y_nombres_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 325d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 326d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 327d  ................
	defb 000h,000h	; 328d

; ----------------------------------------------------------------------
; DATOS nombres_de_la_clasificacion: Siete de ocho letras
;   0x328f..0x32c7  (56 bytes)
DATA_nombres_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 328f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 329f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 32bf  ........

; ----------------------------------------------------------------------
; DATOS textos_de_la_clasificacion: Textos de la clasificacion
;   0x32c7..0x339c  (213 bytes)
DATA_textos_de_la_clasificacion:
	defb 006h,002h,044h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 32c7  ..DCLASIFICACION
	defb 020h,04ch,04ch,041h,04eh,04fh,053h,0a0h,003h,005h,007h,050h,052h,049h,04dh,045h	; 32d7   LLANOS....PRIME
	defb 052h,04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h	; 32e7  RO:  XXXXXXXX   
	defb 058h,058h,058h,058h,058h,020h,0a0h,003h,007h,006h,053h,045h,047h,055h,04eh,044h	; 32f7  XXXXX ....SEGUND
	defb 04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h	; 3307  O:  XXXXXXXX   X
	defb 058h,058h,058h,058h,020h,0a0h,003h,009h,005h,054h,045h,052h,043h,045h,052h,04fh	; 3317  XXXX ....TERCERO
	defb 03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h	; 3327  :  XXXXXXXX   XX
	defb 058h,058h,058h,020h,0a0h,003h,00bh,004h,043h,055h,041h,052h,054h,04fh,03ah,020h	; 3337  XXX ....CUARTO: 
	defb 020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h	; 3347    XXXXXXXX   XXX
	defb 058h,058h,020h,0a0h,003h,00dh,003h,051h,055h,049h,04eh,054h,04fh,03ah,020h,020h	; 3357  XX ....QUINTO:  
	defb 020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h,058h	; 3367   XXXXXXXX   XXXX
	defb 058h,020h,0a0h,003h,00fh,002h,053h,045h,058h,054h,04fh,03ah,020h,020h,020h,020h	; 3377  X ....SEXTO:    
	defb 058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h,058h,058h	; 3387  XXXXXXXX   XXXXX
	defb 0a0h,0ffh,003h,012h,043h	; 3397

; ----------------------------------------------------------------------
; DATOS texto_del_ultimo: Texto del ultimo
;   0x339c..0x33b8  (28 bytes)
DATA_texto_del_ultimo:
	defb 055h,04ch,054h,049h,04dh,04fh,03ah,020h,020h,020h,058h,058h,058h,058h,058h,058h	; 339c  ULTIMO:   XXXXXX
	defb 058h,058h,020h,020h,020h,058h,058h,058h,058h,058h,0a0h,0ffh	; 33ac  XX   XXXXX..

; ----------------------------------------------------------------------
; DATOS texto_de_tu_puesto: Del septimo al decimotercero
;   0x33b8..0x33f7  (63 bytes)
DATA_texto_de_tu_puesto:
	defb 053h,045h,050h,054h,049h,04dh,04fh,03ah,020h,04fh,043h,054h,041h,056h,04fh,03ah	; 33b8  SEPTIMO: OCTAVO:
	defb 020h,020h,04eh,04fh,056h,045h,04eh,04fh,03ah,020h,020h,044h,045h,043h,049h,04dh	; 33c8    NOVENO:  DECIM
	defb 04fh,03ah,020h,020h,055h,04eh,044h,045h,043h,049h,04dh,04fh,03ah,044h,055h,04fh	; 33d8  O:  UNDECIMO:DUO
	defb 044h,045h,043h,049h,04dh,04fh,055h,04ch,054h,049h,04dh,04fh,03ah,020h,020h	; 33e8  DECIMOULTIMO:  

; ======================================================================
; CODIGO 0x33f7..0x344d  (86 bytes)
; ======================================================================


suma_a_la_general:		; Suma a la general
	ld hl,0100fh		;33f7
	ld de,0344dh		;33fa   ; los tiempos de la general
	ld bc,00012h		;33fd   ; 18 bytes
	ldir		;3400   ; copia BC bytes de HL a DE en: los tiempos de la general
	ld ix,01069h		;3402   ; los puestos en el llano
	ld b,00ch		;3406   ; 12 vueltas
un_corredor_de_la_general:		; Un corredor de la general
	push bc			;3408   ; guarda BC: hace falta para otra cosa
	ld a,(ix+000h)		;3409
	and a			;340c   ; mira si A es cero
	jr z,otro_corredor_de_la_general		;340d   ; si: otro corredor de la general
	dec a			;340f
	ld c,a			;3410
	ld l,a			;3411
	ld h,000h		;3412   ; H a cero, para multiplicar solo L
	add hl,hl			;3414   ; x 8: mira si A es cero
	add hl,hl			;3415   ; HL x 2, y quedan 1
	add hl,hl			;3416   ; HL x 2, y ya esta
	ld de,03fb1h		;3417   ; 16305: para sumarlo
	add hl,de			;341a   ; HL + 16305: para sumarlo
	ld e,(hl)			;341b   ; E, byte bajo de la direccion leida
	inc hl			;341c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;341d   ; D, byte alto: los tiempos de la general
	ld l,c			;341e
	ld h,000h		;341f   ; H a cero, para multiplicar solo L
	add hl,hl			;3421   ; x 2: D, byte alto: los tiempos de la general
	ld bc,0344dh		;3422   ; los tiempos de la general
	add hl,bc			;3425   ; HL + los tiempos de la general
	ld c,(hl)			;3426   ; C, byte bajo de la direccion leida
	inc hl			;3427   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;3428   ; B, byte alto de la direccion leida
	ex de,hl			;3429   ; HL pasa a DE, y al reves
	add hl,bc			;342a   ; HL + BC
	ex de,hl			;342b   ; HL pasa a DE, y al reves
	ld (hl),d			;342c   ; guarda D en los tiempos de la general
	dec hl			;342d   ; HL, al byte de antes de los tiempos de la general
	ld (hl),e			;342e   ; guarda E en los tiempos de la general
otro_corredor_de_la_general:		; Otro corredor de la general
	inc ix		;342f   ; IX al byte siguiente
	pop bc			;3431   ; BC otra vez: tu general de antes
	djnz un_corredor_de_la_general		;3432   ; repite desde 0x3408, 12 vueltas
	ld hl,(0345dh)		;3434   ; tu general de antes
	ld de,(01c98h)		;3437
	add hl,de			;343b   ; tu general de antes + DE
	ld (0345dh),hl		;343c   ; guarda tu general de antes
	ld ix,0344dh		;343f   ; los tiempos de la general
	call pasa_la_general_a_la_lista		;3443   ; pasa la general a la lista
	call ordena_los_tiempos		;3446   ; por burbuja
	call textos_de_los_nueve		;3449   ; textos de los nueve
	ret			;344c   ; fin de otro_corredor_de_la_general

; ----------------------------------------------------------------------
; DATOS general_de_antes: Los tiempos con los que se entro, por si se repite
;   0x344d..0x345f  (18 bytes)
DATA_general_de_antes:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 344d  ................
	defb 000h,000h	; 345d

; ======================================================================
; CODIGO 0x345f..0x34f2  (147 bytes)
; ======================================================================


pasa_la_general_a_la_lista:		; Pasa la general a la lista
	ld iy,03b4ch		;345f   ; la lista del final
	ld b,008h		;3463   ; 8 vueltas
	ld c,000h		;3465   ; 0, para quien es
uno_a_la_lista:		; Uno a la lista
	ld l,(ix+000h)		;3467
	ld h,(ix+001h)		;346a
	ld (iy+001h),l		;346d   ; guarda su marca
	ld (iy+002h),h		;3470   ; guarda su marca, byte alto
	ld (iy+000h),c		;3473   ; guarda quien es
	ld (iy+003h),000h		;3476   ; separador, a cero
	inc c			;347a
	ld de,00004h		;347b   ; 4: para sumarlo
	add iy,de		;347e   ; IY, 4 mas: a lo que sigue
	ld de,00002h		;3480   ; 2: para sumarlo
	add ix,de		;3483   ; IX, 2 mas: a lo que sigue
	djnz uno_a_la_lista		;3485   ; repite desde 0x3467, 8 vueltas: su marca
	ld c,050h		;3487   ; 0x50, para quien es
	ld l,(ix+000h)		;3489
	ld h,(ix+001h)		;348c
	ld (iy+001h),l		;348f   ; guarda su marca
	ld (iy+002h),h		;3492   ; guarda su marca, byte alto
	ld (iy+000h),c		;3495   ; guarda quien es
	ld (iy+003h),048h		;3498   ; separador: 0x48
	ld a,009h		;349c   ; 9, para cuantos hay que ordenar
	ld (03bfbh),a		;349e   ; guarda cuantos hay que ordenar
	ret			;34a1   ; fin de uno_a_la_lista
textos_de_los_nueve:		; Textos de los nueve
	ld ix,03b4ch		;34a2   ; la lista del final
	ld iy,0352bh		;34a6   ; nueve
	ld b,009h		;34aa   ; 9 vueltas
una_linea_de_la_general:		; Una linea de la general
	push bc			;34ac   ; guarda BC mientras llama a segundos_a_minutos
	ld hl,01061h		;34ad   ; tu nombre
	ld a,(ix+000h)		;34b0   ; quien es
	cp 050h		;34b3   ; quien es: 0x50?
	jr z,nombre_y_tiempo		;34b5   ; si: nombre y tiempo
	ld l,a			;34b7   ; quien es, a L
	ld h,000h		;34b8   ; H a cero, para multiplicar solo L
	add hl,hl			;34ba   ; x 8: quien es
	add hl,hl			;34bb   ; x 8: quien es
	add hl,hl			;34bc   ; HL x 2, y ya esta
	ld bc,01021h		;34bd   ; los nombres
	add hl,bc			;34c0   ; HL + los nombres
nombre_y_tiempo:		; Nombre y tiempo
	ex de,hl			;34c1   ; HL pasa a DE, y al reves
	push iy		;34c2   ; IY pasa a HL
	pop hl			;34c4   ; y ya esta en HL
	ld bc,00006h		;34c5   ; 6: para sumarlo
	add hl,bc			;34c8   ; HL + 6: para sumarlo
	ex de,hl			;34c9   ; HL pasa a DE, y al reves
	ld bc,00008h		;34ca   ; 8 bytes
	ldir		;34cd   ; copia BC bytes de HL a DE
	ld l,(ix+001h)		;34cf   ; su marca
	ld h,(ix+002h)		;34d2   ; su marca, byte alto
	call segundos_a_minutos		;34d5   ; segundos a minutos
	ld (iy+014h),d		;34d8
	ld (iy+015h),e		;34db
	ld (iy+01ah),b		;34de
	ld (iy+01bh),c		;34e1
	ld bc,00004h		;34e4   ; 4: para sumarlo
	add ix,bc		;34e7   ; IX, 4 mas: a lo que sigue
	ld bc,00020h		;34e9   ; 32: para sumarlo
	add iy,bc		;34ec   ; IY, 32 mas: a lo que sigue
	pop bc			;34ee   ; BC otra vez, como en 0x34AC
	djnz una_linea_de_la_general		;34ef   ; repite desde 0x34AC, 9 vueltas: tu nombre
	ret			;34f1   ; fin de nombre_y_tiempo

; ----------------------------------------------------------------------
; DATOS textos_de_la_general: Textos de la general
;   0x34f2..0x3512  (32 bytes)
DATA_textos_de_la_general:
	defb 002h,001h,045h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 34f2  ..ECLASIFICACION
	defb 020h,047h,045h,04eh,045h,052h,041h,04ch,020h,050h,052h,045h,056h,049h,0c1h,0ffh	; 3502   GENERAL PREVI..

; ----------------------------------------------------------------------
; DATOS titulo_de_la_general: Titulo de la general
;   0x3512..0x352b  (25 bytes)
DATA_titulo_de_la_general:
	defb 005h,001h,045h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 3512  ..ECLASIFICACION
	defb 020h,020h,047h,045h,04eh,045h,052h,041h,0cch	; 3522    GENERA.

; ----------------------------------------------------------------------
; DATOS lineas_de_la_general: Nueve
;   0x352b..0x364c  (289 bytes)
DATA_lineas_de_la_general:
	defb 002h,003h,04fh,031h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 352b  ..O1  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 353b  CON XXMIN XXSEG.
	defb 002h,005h,00fh,032h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 354b  ...2  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 355b  CON XXMIN XXSEG.
	defb 002h,007h,00eh,033h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 356b  ...3  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 357b  CON XXMIN XXSEG.
	defb 002h,009h,00eh,034h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 358b  ...4  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 359b  CON XXMIN XXSEG.
	defb 002h,00bh,00dh,035h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 35ab  ...5  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 35bb  CON XXMIN XXSEG.
	defb 002h,00dh,00dh,036h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 35cb  ...6  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 35db  CON XXMIN XXSEG.
	defb 002h,00fh,00ch,037h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 35eb  ...7  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 35fb  CON XXMIN XXSEG.
	defb 002h,011h,00ch,038h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 360b  ...8  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 361b  CON XXMIN XXSEG.
	defb 002h,013h,00bh,039h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 362b  ...9  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 363b  CON XXMIN XXSEG.
	defb 0ffh	; 364b

; ======================================================================
; CODIGO 0x364c..0x369b  (79 bytes)
; ======================================================================


pantalla_del_resultado:		; Entrenando, repetir o dejarlo; en el Tour, seguir
	ld hl,01b00h		;364c
	call quita_los_sprites		;364f   ; para el VDP en el primero que toque
	ld a,(01001h)		;3652   ; que se corre
	and a			;3655   ; es cero? (que se corre)
	jp z,repetir_o_dejarlo_2		;3656   ; si: repetir o dejarlo 2
	ld e,018h		;3659
	ld d,020h		;365b
	ld c,000h		;365d
	ld b,000h		;365f
	ld l,000h		;3661
	ld h,000h		;3663
	call pinta_un_recuadro		;3665   ; se abre desde el centro
	ld ix,03779h		;3668   ; textos de repetir
	call escribe_los_textos		;366c   ; columna, linea y texto, hasta un 0xFF
	ld e,00bh		;366f
	ld d,018h		;3671
	ld c,004h		;3673
	ld b,004h		;3675
	ld l,010h		;3677
	ld h,000h		;3679
	call pinta_un_recuadro		;367b   ; se abre desde el centro
	ld ix,0369bh		;367e   ; texto del entrenamiento
	call escribe_los_textos		;3682   ; columna, linea y texto, hasta un 0xFF
repetir_o_dejarlo:		; Repetir o dejarlo
	ld a,005h		;3685
	call una_fila_del_teclado		;3687   ; la fila A, entera
	and 001h		;368a   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;368c   ; si: presentacion, relojes a cero y a correr
	ld a,004h		;368f
	call una_fila_del_teclado		;3691   ; la fila A, entera
	and 008h		;3694   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;3696   ; si: devuelve los registros y vuelve al lector
	jr repetir_o_dejarlo		;3699   ; repetir o dejarlo

; ----------------------------------------------------------------------
; DATOS texto_del_entrenamiento: Texto del entrenamiento
;   0x369b..0x36b4  (25 bytes)
DATA_texto_del_entrenamiento:
	defb 00eh,008h,057h,04dh,04fh,044h,04fh,0bah,00ah,00ah,044h,045h,04eh,054h,052h,045h	; 369b  ..WMODO...DENTRE
	defb 04eh,041h,04dh,049h,045h,04eh,054h,0cfh,0ffh	; 36ab  NAMIENT..

; ======================================================================
; CODIGO 0x36b4..0x372d  (121 bytes)
; ======================================================================


repetir_o_dejarlo_2:		; Repetir o dejarlo 2
	ld a,(03256h)		;36b4   ; si has quedado fuera
	and a			;36b7   ; es cero? (si has quedado fuera)
	jr nz,ensenia_la_etapa		;36b8   ; no: ensenia la etapa
	call arranca_la_musica		;36ba   ; arranca la musica
ensenia_la_etapa:		; Ensenia la etapa
	ld hl,002eeh		;36bd
	ld (0372dh),hl		;36c0   ; guarda lo que se espera
	call textos_de_la_etapa		;36c3   ; textos de la etapa
espera_en_la_etapa:		; Espera en la etapa
	halt			;36c6
	ld hl,(0372dh)		;36c7   ; lo que se espera
	dec hl			;36ca   ; HL, al byte de antes de lo que se espera
	ld (0372dh),hl		;36cb   ; guarda lo que se espera
	ld a,h			;36ce   ; queda algo en HL?
	or l			;36cf   ; cero si los dos bytes de HL lo son
	jr z,ensenia_la_general		;36d0   ; si: ensenia la general
	ld a,005h		;36d2
	call una_fila_del_teclado		;36d4   ; la fila A, entera
	and 001h		;36d7   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;36d9   ; si: presentacion, relojes a cero y a correr
	ld a,(03256h)		;36dc   ; si has quedado fuera
	and a			;36df   ; es cero? (si has quedado fuera)
	jr nz,mira_si_se_pulsa_algo		;36e0   ; no: mira si se pulsa algo
	ld a,004h		;36e2
	call una_fila_del_teclado		;36e4   ; la fila A, entera
	and 008h		;36e7   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;36e9   ; si: devuelve los registros y vuelve al lector
mira_si_se_pulsa_algo:		; Mira si se pulsa algo
	call hay_alguna_tecla		;36ec   ; mira las nueve filas
	jr z,espera_en_la_etapa		;36ef   ; si: espera en la etapa
	call espera_que_suelten		;36f1   ; todas
ensenia_la_general:		; Ensenia la general
	ld hl,002eeh		;36f4
	ld (0372dh),hl		;36f7   ; guarda lo que se espera
	call textos_de_la_general		;36fa   ; textos de la general
espera_en_la_general:		; Espera en la general
	halt			;36fd
	ld hl,(0372dh)		;36fe   ; lo que se espera
	dec hl			;3701   ; HL, al byte de antes de lo que se espera
	ld (0372dh),hl		;3702   ; guarda lo que se espera
	ld a,h			;3705   ; queda algo en HL?
	or l			;3706   ; cero si los dos bytes de HL lo son
	jr z,ensenia_la_etapa		;3707   ; si: ensenia la etapa
	ld a,005h		;3709
	call una_fila_del_teclado		;370b   ; la fila A, entera
	and 001h		;370e   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;3710   ; si: presentacion, relojes a cero y a correr
	ld a,(03256h)		;3713   ; si has quedado fuera
	and a			;3716   ; es cero? (si has quedado fuera)
	jr nz,mira_si_se_pulsa_algo_2		;3717   ; no: mira si se pulsa algo 2
	ld a,004h		;3719
	call una_fila_del_teclado		;371b   ; la fila A, entera
	and 008h		;371e   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;3720   ; si: devuelve los registros y vuelve al lector
mira_si_se_pulsa_algo_2:		; Mira si se pulsa algo 2
	call hay_alguna_tecla		;3723   ; mira las nueve filas
	jr z,espera_en_la_general		;3726   ; si: espera en la general
	call espera_que_suelten		;3728   ; todas
	jr ensenia_la_etapa		;372b   ; ensenia la etapa

; ----------------------------------------------------------------------
; DATOS espera_de_la_pantalla: Espera de la pantalla
;   0x372d..0x372f  (2 bytes)
DATA_espera_de_la_pantalla:
	defb 000h,000h	; 372d

; ======================================================================
; CODIGO 0x372f..0x3779  (74 bytes)
; ======================================================================


textos_de_la_etapa:		; Textos de la etapa
	ld e,018h		;372f
	ld d,020h		;3731
	ld c,000h		;3733
	ld b,000h		;3735
	ld l,004h		;3737
	ld h,000h		;3739
	call pinta_un_recuadro		;373b   ; se abre desde el centro
	ld ix,032c7h		;373e   ; textos de la clasificacion
	call escribe_los_textos		;3742   ; columna, linea y texto, hasta un 0xFF
	ld a,(03256h)		;3745   ; si has quedado fuera
	and a			;3748   ; es cero? (si has quedado fuera)
	jr z,no_has_entrado		;3749   ; si: no has entrado
	ld ix,03399h		;374b
	call escribe_los_textos		;374f   ; columna, linea y texto, hasta un 0xFF
	ld ix,037e9h		;3752
	call escribe_los_textos		;3756   ; columna, linea y texto, hasta un 0xFF
	ret			;3759   ; fin de textos_de_la_etapa
no_has_entrado:		; No has entrado
	ld ix,037aah		;375a
	call escribe_los_textos		;375e   ; columna, linea y texto, hasta un 0xFF
	ret			;3761   ; fin de no_has_entrado
textos_de_la_general:		; Textos de la general
	ld e,015h		;3762
	ld d,020h		;3764
	ld c,000h		;3766
	ld b,000h		;3768
	ld l,008h		;376a
	ld h,000h		;376c
	call pinta_un_recuadro		;376e   ; se abre desde el centro
	ld ix,03512h		;3771   ; titulo de la general
	call escribe_los_textos		;3775   ; columna, linea y texto, hasta un 0xFF
	ret			;3778   ; fin de textos_de_la_general

; ----------------------------------------------------------------------
; DATOS textos_de_repetir: Textos de repetir
;   0x3779..0x3809  (144 bytes)
DATA_textos_de_repetir:
	defb 00dh,015h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,009h,016h,044h,020h,053h,020h	; 3779  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,009h,017h	; 3789  REPITE LA FAS...
	defb 042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,04ch,020h,04dh,045h,04eh,0d5h	; 3799  B N PASA AL MEN.
	defb 0ffh,000h,015h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,016h,044h,020h,053h	; 37a9  ....PULSA:...D S
	defb 020h,052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,001h	; 37b9   REPITE LA FAS..
	defb 017h,042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,020h,04ch,041h,020h,053h	; 37c9  .B N PASA A LA S
	defb 049h,047h,055h,049h,045h,04eh,054h,045h,020h,050h,052h,055h,045h,042h,0c1h,0ffh	; 37d9  IGUIENTE PRUEB..
	defb 00dh,016h,005h,050h,055h,04ch,053h,041h,0bah,007h,017h,047h,053h,020h,050h,041h	; 37e9  ...PULSA...GS PA
	defb 052h,041h,020h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,052h,054h,0c5h,0ffh	; 37f9  RA CLASIFICART..

; ======================================================================
; CODIGO 0x3809..0x38fa  (241 bytes)
; ======================================================================


presentacion_de_la_etapa:		; Alterna lo que hay que hacer y como va la general
	ld a,007h		;3809
	call pantalla_de_un_color		;380b   ; borra los puntos y pone el color A
	call prepara_la_general_previa		;380e   ; prepara la general previa
	call nombres_de_los_favoritos		;3811   ; los tres primeros
	ld ix,038fah		;3814   ; textos de la presentacion
	call escribe_los_textos		;3818   ; columna, linea y texto, hasta un 0xFF
anima_la_presentacion:		; Anima la presentacion
	ld hl,002eeh		;381b
	ld (0372dh),hl		;381e   ; guarda lo que se espera
	call textos_de_los_favoritos		;3821   ; textos de los favoritos
espera_en_la_presentacion:		; Espera en la presentacion
	halt			;3824
	ld hl,(0372dh)		;3825   ; lo que se espera
	dec hl			;3828   ; HL, al byte de antes de lo que se espera
	ld (0372dh),hl		;3829   ; guarda lo que se espera
	ld a,h			;382c   ; queda algo en HL?
	or l			;382d   ; cero si los dos bytes de HL lo son
	jr z,anima_la_presentacion_2		;382e   ; si: anima la presentacion 2
	call hay_alguna_tecla		;3830   ; mira las nueve filas
	jr z,espera_en_la_presentacion		;3833   ; si: espera en la presentacion
	call espera_que_suelten		;3835   ; todas
	ret			;3838   ; fin de espera_en_la_presentacion
anima_la_presentacion_2:		; Anima la presentacion 2
	ld hl,001f4h		;3839
	ld (0372dh),hl		;383c   ; guarda lo que se espera
	call recuadros_de_la_presentacion		;383f   ; recuadros de la presentacion
espera_en_la_presentacion_2:		; Espera en la presentacion 2
	halt			;3842
	ld hl,(0372dh)		;3843   ; lo que se espera
	dec hl			;3846   ; HL, al byte de antes de lo que se espera
	ld (0372dh),hl		;3847   ; guarda lo que se espera
	ld a,h			;384a   ; queda algo en HL?
	or l			;384b   ; cero si los dos bytes de HL lo son
	jr z,anima_la_presentacion		;384c   ; si: anima la presentacion
	call hay_alguna_tecla		;384e   ; mira las nueve filas
	jr z,espera_en_la_presentacion_2		;3851   ; si: espera en la presentacion 2
	call espera_que_suelten		;3853   ; todas
	ret			;3856   ; fin de espera_en_la_presentacion_2
recuadros_de_la_presentacion:		; Recuadros de la presentacion
	ld e,015h		;3857
	ld d,01eh		;3859
	ld c,001h		;385b
	ld b,000h		;385d
	ld l,008h		;385f
	ld h,000h		;3861
	call pinta_un_recuadro		;3863   ; se abre desde el centro
	ld ix,034f2h		;3866   ; la lista del parcial
	call escribe_los_textos		;386a   ; columna, linea y texto, hasta un 0xFF
	ld ix,0352bh		;386d   ; nueve
	call escribe_los_textos		;3871   ; columna, linea y texto, hasta un 0xFF
	ret			;3874   ; fin de recuadros_de_la_presentacion
textos_de_los_favoritos:		; Textos de los favoritos
	ld e,015h		;3875
	ld d,01eh		;3877
	ld c,001h		;3879
	ld b,000h		;387b
	ld l,008h		;387d
	ld h,000h		;387f
	call pinta_un_recuadro		;3881   ; se abre desde el centro
	ld ix,03918h		;3884
	call escribe_los_textos		;3888   ; columna, linea y texto, hasta un 0xFF
	ld b,004h		;388b
	ld c,014h		;388d
	call mapa_del_recorrido		;388f   ; mapa del recorrido
	ret			;3892   ; fin de textos_de_los_favoritos
mapa_del_recorrido:		; Mapa del recorrido
	sla c		;3893   ; C: x 2
	sla c		;3895   ; C: x 2
	sla c		;3897   ; C: x 2
	sla b		;3899   ; B: x 2
	sla b		;389b   ; B: x 2
	sla b		;389d   ; B: x 2
	push bc			;389f   ; guarda BC mientras llama a casilla_a_vram y colores_de_un_dibujo
	call casilla_a_vram		;38a0   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;38a3
	add a,020h		;38a4   ; A + 0x20
	ld h,a			;38a6
	ex de,hl			;38a7   ; HL pasa a DE, y al reves
	ld hl,02289h		;38a8
	ld b,010h		;38ab
	ld c,007h		;38ad
	call colores_de_un_dibujo		;38af   ; los del Spectrum, pasados a los del MSX
	ld hl,022f9h		;38b2   ; sus puntos
	pop bc			;38b5   ; BC otra vez: B y C, el sitio
	ld d,010h		;38b6
	ld e,007h		;38b8
	call dibujo_de_un_color		;38ba   ; B y C, el sitio
	ret			;38bd   ; fin de mapa_del_recorrido
prepara_la_general_previa:		; Prepara la general previa
	ld ix,0100fh		;38be
	call pasa_la_general_a_la_lista		;38c2   ; pasa la general a la lista
	call ordena_los_tiempos		;38c5   ; por burbuja
	call textos_de_los_nueve		;38c8   ; textos de los nueve
	ret			;38cb   ; fin de prepara_la_general_previa
nombres_de_los_favoritos:		; Los tres primeros
	ld a,(01069h)		;38cc   ; los puestos en el llano
	ld de,0393ah		;38cf   ; favoritos en letras
	call un_favorito		;38d2   ; un favorito
	ld a,(0106ah)		;38d5
	ld de,03945h		;38d8
	call un_favorito		;38db   ; un favorito
	ld a,(0106bh)		;38de
	ld de,03950h		;38e1
un_favorito:		; Un favorito
	dec a			;38e4
	add a,a			;38e5   ; ocho letras por nombre
	add a,a			;38e6   ; ocho letras por nombre
	add a,a			;38e7   ; ocho letras por nombre
	ld hl,01021h		;38e8   ; los nombres
	add a,l			;38eb   ; HL + A, sin tocar otros registros: los nombres
	ld l,a			;38ec   ; L, ya sumado
	adc a,h			;38ed   ; el acarreo pasa a H
	sub l			;38ee   ; sin contar L dos veces
	ld h,a			;38ef   ; H, ya sumado: HL listo
	ld bc,00007h		;38f0   ; 7 bytes
	ldir		;38f3   ; copia BC bytes de HL a DE
	ld a,(hl)			;38f5   ; lee el byte que toca
	add a,080h		;38f6   ; A + 0x80
	ld (de),a			;38f8   ; lo guarda donde apunta DE
	ret			;38f9   ; fin de un_favorito

; ----------------------------------------------------------------------
; DATOS textos_de_la_presentacion: Textos de la presentacion
;   0x38fa..0x393a  (64 bytes)
DATA_textos_de_la_presentacion:
	defb 003h,017h,047h,043h,055h,041h,04ch,051h,055h,049h,045h,052h,020h,054h,045h,043h	; 38fa  ..GCUALQUIER TEC
	defb 04ch,041h,020h,050h,041h,052h,041h,020h,04ah,055h,047h,041h,0d2h,0ffh,008h,002h	; 390a  LA PARA JUGA....
	defb 047h,045h,054h,041h,050h,041h,020h,044h,045h,020h,04ch,04ch,041h,04eh,04fh,0d3h	; 391a  GETAPA DE LLANO.
	defb 005h,004h,016h,046h,041h,056h,04fh,052h,049h,054h,04fh,053h,0bah,007h,006h,017h	; 392a  ...FAVORITOS....

; ----------------------------------------------------------------------
; DATOS favoritos_en_letras: Favoritos en letras
;   0x393a..0x3985  (75 bytes)
DATA_favoritos_en_letras:
	defb 030h,031h,032h,033h,034h,035h,036h,0b7h,007h,008h,017h,030h,031h,032h,033h,034h	; 393a  0123456....01234
	defb 035h,036h,0b7h,007h,00ah,017h,030h,031h,032h,033h,034h,035h,036h,0b7h,005h,00fh	; 394a  56....0123456...
	defb 015h,048h,041h,053h,020h,044h,045h,020h,045h,04eh,054h,052h,041h,0d2h,005h,011h	; 395a  .HAS DE ENTRA...
	defb 015h,045h,04eh,054h,052h,045h,020h,04ch,04fh,053h,020h,053h,045h,049h,0d3h,005h	; 396a  .ENTRE LOS SEI..
	defb 013h,015h,050h,052h,049h,04dh,045h,052h,04fh,0d3h,0ffh	; 397a  ..PRIMERO..

; ======================================================================
; CODIGO 0x3985..0x39a7  (34 bytes)
; ======================================================================


sale_de_la_etapa:		; Devuelve los registros y vuelve al lector
	ld hl,0344dh		;3985   ; los tiempos de la general
	ld de,0100fh		;3988
	ld bc,00012h		;398b   ; 18 bytes
	ldir		;398e   ; copia los tiempos de la general
	xor a			;3990   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;3991   ; borra los puntos y pone el color A
	call calla_la_musica		;3994   ; calla la musica
	di			;3997   ; sin interrupciones mientras: la pila del lector
	ld sp,(01d4dh)		;3998   ; la pila del lector
	pop af			;399c   ; saca A y banderas, que se guardo antes de llegar aqui
	ex af,af'			;399d   ; guarda A en el otro juego
	pop bc			;399e   ; saca BC, que se guardo antes de llegar aqui
	pop de			;399f   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;39a0   ; saca HL, que se guardo antes de llegar aqui
	exx			;39a1   ; cambia al otro juego de registros
	pop iy		;39a2   ; saca IY, que se guardo antes de llegar aqui
	pop ix		;39a4   ; saca IX, que se guardo antes de llegar aqui
	ret			;39a6   ; fin de sale_de_la_etapa

; ----------------------------------------------------------------------
; DATOS suelto_39A7: Suelto 39A7
;   0x39a7..0x39aa  (3 bytes)
DATA_suelto_39A7:
	defb 0c3h,006h,012h	; 39a7

; ======================================================================
; CODIGO 0x39aa..0x3a20  (118 bytes)
; ======================================================================


mira_los_puestos:		; Mira los puestos
	ld a,(02162h)		;39aa   ; por donde te has salido
	and a			;39ad   ; es cero? (por donde te has salido)
	ret z			;39ae   ; sale de mira_los_puestos si es cero: por donde te has salido
	xor a			;39af   ; A a cero, para si corren los relojes
	ld (01c86h),a		;39b0   ; guarda si corren los relojes
	ld a,(03ab0h)		;39b3   ; cuantos sitios hay guardados
	dec a			;39b6   ; cuantos sitios hay guardados - 1
	ld l,a			;39b7   ; cuantos sitios hay guardados, a L
	ld h,000h		;39b8   ; H a cero, para multiplicar solo L
	add hl,hl			;39ba   ; x 4: cuantos sitios hay guardados
	add hl,hl			;39bb   ; x 4: cuantos sitios hay guardados
	ld e,a			;39bc   ; cuantos sitios hay guardados, a E
	ld d,000h		;39bd   ; D a cero: solo cuenta E
	add hl,de			;39bf   ; HL + DE
	ex de,hl			;39c0   ; HL pasa a DE, y al reves
	ld ix,03ab6h		;39c1   ; el ultimo sitio guardado
	add ix,de		;39c5   ; IX + DE
	ld l,(ix+000h)		;39c7
	ld h,(ix+001h)		;39ca
	ld e,(ix+002h)		;39cd
	ld d,(ix+003h)		;39d0
	ld a,(ix+004h)		;39d3
	ld (02b97h),hl		;39d6   ; guarda lo que falta para la meta
	ld (02b9ah),de		;39d9   ; guarda la fila de la vista
	ld (01f23h),a		;39dd   ; guarda el rumbo
	xor a			;39e0   ; A a cero, para un dato que nadie lee
	ld (01f24h),a		;39e1   ; guarda un dato que nadie lee
	ld (02164h),a		;39e4   ; guarda si se ha frenado ya
	call olvida_los_sitios		;39e7   ; olvida los sitios
	scf			;39ea   ; acarreo: mira_los_puestos dice que no
	ret			;39eb   ; sale con acarreo de mira_los_puestos
espera_tras_la_caida:		; Espera tras la caida
	ld a,(028a8h)		;39ec   ; si se ha quitado la musica
	ld (03a20h),a		;39ef   ; guarda si la musica estaba quitada
	call calla_la_musica		;39f2   ; calla la musica
	ld l,010h		;39f5
	ld h,000h		;39f7
	ld e,00dh		;39f9
	ld d,012h		;39fb
	ld c,00bh		;39fd
	ld b,005h		;39ff
	call pinta_un_recuadro		;3a01   ; se abre desde el centro
	ld ix,03a21h		;3a04   ; "Pulsa cualquier tecla para continuar"
	call escribe_los_textos		;3a08   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten_2		;3a0b   ; todas
	call espera_que_suelten		;3a0e   ; todas
	ld a,(03a20h)		;3a11   ; si la musica estaba quitada
	and a			;3a14   ; es cero? (si la musica estaba quitada)
	jr nz,sigue_corriendo		;3a15   ; no: sigue corriendo
	call arranca_la_musica		;3a17   ; arranca la musica
sigue_corriendo:		; Sigue corriendo
	ld a,001h		;3a1a   ; 1, para si corren los relojes
	ld (01c86h),a		;3a1c   ; guarda si corren los relojes
	ret			;3a1f   ; fin de sigue_corriendo

; ----------------------------------------------------------------------
; DATOS musica_antes_de_la_caida: Musica antes de la caida
;   0x3a20..0x3a21  (1 bytes)
DATA_musica_antes_de_la_caida:
	defb 000h	; 3a20

; ----------------------------------------------------------------------
; DATOS textos_de_la_caida: "Pulsa cualquier tecla para continuar"
;   0x3a21..0x3a51  (48 bytes)
DATA_textos_de_la_caida:
	defb 00ch,009h,011h,050h,055h,04ch,053h,041h,03ah,020h,0a0h,00ch,00bh,010h,043h,055h	; 3a21  ...PULSA: ....CU
	defb 041h,04ch,051h,055h,049h,045h,052h,020h,054h,045h,043h,04ch,041h,0a0h,00ch,00ch	; 3a31  ALQUIER TECLA...
	defb 010h,050h,041h,052h,041h,020h,043h,04fh,04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 3a41  .PARA CONTINUA..

; ======================================================================
; CODIGO 0x3a51..0x3aaf  (94 bytes)
; ======================================================================


guarda_el_sitio:		; Cada cuatro vueltas buenas, por si te caes
	ld a,(02162h)		;3a51   ; por donde te has salido
	and a			;3a54   ; es cero? (por donde te has salido)
	ret nz			;3a55   ; sale de guarda_el_sitio si no es cero: por donde te has salido
	ld a,(03aafh)		;3a56   ; si se esta en el limite
	and a			;3a59   ; es cero? (si se esta en el limite)
	ret nz			;3a5a   ; sale de guarda_el_sitio si no es cero: si se esta en el limite
	ld bc,(03ab2h)		;3a5b   ; la ultima columna buena
	ld a,(02b97h)		;3a5f   ; lo que falta para la meta
	sub c			;3a62   ; lo que falta para la meta - la ultima columna buena, byte bajo
	jr nz,sitio_nuevo		;3a63   ; no: sitio nuevo
	ld bc,(03ab4h)		;3a65   ; la ultima linea buena
	ld a,(02b9ah)		;3a69   ; la fila de la vista
	sub c			;3a6c   ; la fila de la vista - la ultima linea buena, byte bajo
	jr nz,sitio_nuevo		;3a6d   ; no: sitio nuevo
	ret			;3a6f   ; fin de guarda_el_sitio
sitio_nuevo:		; Sitio nuevo
	ld hl,(02b97h)		;3a70   ; lo que falta para la meta
	ld (03ab2h),hl		;3a73   ; guarda la ultima columna buena
	ld hl,(02b9ah)		;3a76   ; la fila de la vista
	ld (03ab4h),hl		;3a79   ; guarda la ultima linea buena
	ld a,(03ab1h)		;3a7c   ; cada cuanto se guarda
	inc a			;3a7f   ; cada cuanto se guarda + 1
	and 003h		;3a80   ; cada cuanto se guarda: solo los bits de 3
	ld (03ab1h),a		;3a82   ; guarda cada cuanto se guarda
	ret nz			;3a85   ; sale de sitio_nuevo si no es cero: cada cuanto se guarda
	ld a,(03ab0h)		;3a86   ; cuantos sitios hay guardados
	cp 003h		;3a89   ; cuantos sitios hay guardados: 3?
	jr nc,mete_el_sitio_en_la_lista		;3a8b   ; no: los cuatro ultimos
	inc a			;3a8d   ; cuantos sitios hay guardados + 1
mete_el_sitio_en_la_lista:		; Los cuatro ultimos
	ld (03ab0h),a		;3a8e   ; guarda cuantos sitios hay guardados
	ld hl,03ac4h		;3a91
	ld de,03ac9h		;3a94
	ld bc,0000fh		;3a97   ; 15 bytes
	lddr		;3a9a
	ld hl,(02b97h)		;3a9c   ; lo que falta para la meta
	ld (03ab6h),hl		;3a9f   ; guarda el ultimo sitio guardado
	ld hl,(02b9ah)		;3aa2   ; la fila de la vista
	ld (03ab8h),hl		;3aa5
	ld a,(01f23h)		;3aa8   ; el rumbo
	ld (03abah),a		;3aab
	ret			;3aae   ; fin de mete_el_sitio_en_la_lista

; ----------------------------------------------------------------------
; DATOS sitios_guardados: Los cuatro ultimos: columna, linea y rumbo
;   0x3aaf..0x3aca  (27 bytes)
DATA_sitios_guardados:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3aaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3abf  ...........

; ======================================================================
; CODIGO 0x3aca..0x3b00  (54 bytes)
; ======================================================================


olvida_los_sitios:		; Olvida los sitios
	xor a			;3aca   ; A a cero, para cuantos sitios hay guardados
	ld (03ab0h),a		;3acb   ; guarda cuantos sitios hay guardados
	ld a,003h		;3ace   ; 3, para cada cuanto se guarda
	ld (03ab1h),a		;3ad0   ; guarda cada cuanto se guarda
	ld hl,00000h		;3ad3
	ld (03ab2h),hl		;3ad6   ; guarda la ultima columna buena
	ld (03ab4h),hl		;3ad9   ; guarda la ultima linea buena
	ld hl,03ab6h		;3adc   ; el ultimo sitio guardado
	ld (hl),000h		;3adf   ; 0, en el ultimo sitio guardado
	ld de,03ab7h		;3ae1
	ld bc,00013h		;3ae4   ; 19 bytes
	ldir		;3ae7   ; copia el ultimo sitio guardado
	ret			;3ae9   ; fin de olvida_los_sitios
mira_los_puestos_2:		; Mira los puestos 2
	ld a,(03b03h)		;3aea   ; tu puesto
	ld (03b02h),a		;3aed   ; guarda tu puesto de antes
	call lista_de_los_trece		;3af0   ; lista de los trece
	call ordena_los_tiempos		;3af3   ; por burbuja
	call busca_tu_puesto		;3af6   ; busca tu puesto
	call locutor		;3af9   ; adelantas, te adelantan, o que hay que correr mas
	call pinta_tu_puesto		;3afc   ; pinta tu puesto
	ret			;3aff   ; fin de mira_los_puestos_2

; ----------------------------------------------------------------------
; DATOS puesto_en_letras: Puesto en letras
;   0x3b00..0x3b02  (2 bytes)
DATA_puesto_en_letras:
	defb 030h,0ffh	; 3b00

; ----------------------------------------------------------------------
; DATOS puestos_tuyos: El de antes y el de ahora
;   0x3b02..0x3b04  (2 bytes)
DATA_puestos_tuyos:
	defb 0ffh,014h	; 3b02

; ======================================================================
; CODIGO 0x3b04..0x3b4c  (72 bytes)
; ======================================================================


lista_de_los_trece:		; Lista de los trece
	ld ix,040cbh		;3b04   ; el primer rival de la pista
	ld iy,03b4ch		;3b08   ; la lista del final
	ld b,00ch		;3b0c   ; 12 vueltas
	ld c,000h		;3b0e   ; 0, para quien es
uno_de_la_lista:		; Uno de la lista
	ld l,(ix+002h)		;3b10
	ld h,(ix+003h)		;3b13
	ld (iy+001h),l		;3b16   ; guarda su marca
	ld (iy+002h),h		;3b19   ; guarda su marca, byte alto
	ld (iy+000h),c		;3b1c   ; guarda quien es
	ld (iy+003h),000h		;3b1f   ; separador, a cero
	inc c			;3b23
	ld de,00004h		;3b24   ; 4: para sumarlo
	add iy,de		;3b27   ; IY, 4 mas: a lo que sigue
	ld de,0000eh		;3b29   ; 14: para sumarlo
	add ix,de		;3b2c   ; IX, 14 mas: a lo que sigue
	djnz uno_de_la_lista		;3b2e   ; repite desde 0x3B10, 12 vueltas: su marca
	ld c,050h		;3b30   ; 0x50, para quien es
	ld hl,(02b9ah)		;3b32   ; la fila de la vista
	ld de,0000bh		;3b35   ; 11: para sumarlo
	add hl,de			;3b38   ; la fila de la vista + 11: para sumarlo
	ld (iy+001h),l		;3b39   ; guarda su marca
	ld (iy+002h),h		;3b3c   ; guarda su marca, byte alto
	ld (iy+000h),c		;3b3f   ; guarda quien es
	ld (iy+003h),048h		;3b42   ; separador: 0x48
	ld a,00dh		;3b46   ; 0x0D, para cuantos hay que ordenar
	ld (03bfbh),a		;3b48   ; guarda cuantos hay que ordenar
	ret			;3b4b   ; fin de uno_de_la_lista

; ----------------------------------------------------------------------
; DATOS lista_de_puestos: Trece: quien es y por que linea va
;   0x3b4c..0x3b84  (56 bytes)
DATA_lista_de_puestos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b6c  ................
	defb 000h,000h,000h,000h,046h,041h,046h,055h	; 3b7c  ....FAFU

; ======================================================================
; CODIGO 0x3b84..0x3bf7  (115 bytes)
; ======================================================================


ordena_los_tiempos:		; Por burbuja: cuatro bytes por corredor
	ld ix,03b4ch		;3b84   ; la lista del final
	ld a,(03bfbh)		;3b88   ; cuantos hay que ordenar
	dec a			;3b8b   ; cuantos hay que ordenar - 1
	ld c,a			;3b8c   ; cuantos hay que ordenar, a C
	sla c		;3b8d   ; cuantos hay que ordenar: x 2
	sla c		;3b8f   ; cuantos hay que ordenar: x 2
	ld b,000h		;3b91   ; 0 vueltas
	add ix,bc		;3b93   ; IX + BC
	xor a			;3b95   ; A a cero, para las pasadas de ordenar
	ld (03bf7h),a		;3b96   ; guarda las pasadas de ordenar
	ld a,(03bfbh)		;3b99   ; cuantos hay que ordenar
	ld b,a			;3b9c   ; cuantos hay que ordenar, a B
	dec b			;3b9d   ; cuantos hay que ordenar - 1
una_pasada:		; Una pasada
	push bc			;3b9e   ; guarda BC mientras llama a cambia_dos
	push ix		;3b9f   ; IX pasa a IY
	pop iy		;3ba1   ; y ya esta en IY
	ld bc,0fffch		;3ba3   ; 4 menos, al sumarlo
	add iy,bc		;3ba6   ; IY, 4 menos: a lo que sigue
	ld a,(03bf7h)		;3ba8   ; las pasadas de ordenar
	inc a			;3bab   ; las pasadas de ordenar + 1
	ld c,a			;3bac   ; las pasadas de ordenar, a C
	ld a,(03bfbh)		;3bad   ; cuantos hay que ordenar
	sub c			;3bb0   ; cuantos hay que ordenar - las pasadas de ordenar
	ld b,a			;3bb1   ; cuantos hay que ordenar - las pasadas de ordenar, a B
compara_dos:		; Compara dos
	push bc			;3bb2   ; guarda BC mientras llama a cambia_dos
	ld l,(ix+001h)		;3bb3   ; su marca
	ld h,(ix+002h)		;3bb6   ; su marca, byte alto
	ld e,(iy+001h)		;3bb9   ; su marca
	ld d,(iy+002h)		;3bbc   ; su marca, byte alto
	sbc hl,de		;3bbf   ; HL - DE
	jr nc,otra_pareja		;3bc1   ; no: otra pareja
	call cambia_dos		;3bc3   ; cambia dos
otra_pareja:		; Otra pareja
	ld a,(03bf8h)		;3bc6   ; las parejas miradas
	inc a			;3bc9   ; las parejas miradas + 1
	ld (03bf8h),a		;3bca   ; guarda las parejas miradas
	ld bc,0fffch		;3bcd   ; 4 menos, al sumarlo
	add iy,bc		;3bd0   ; IY, 4 menos: a lo que sigue
	pop bc			;3bd2   ; BC otra vez: las pasadas de ordenar
	djnz compara_dos		;3bd3   ; repite desde 0x3BB2, B vueltas: su marca
	ld a,(03bf7h)		;3bd5   ; las pasadas de ordenar
	inc a			;3bd8   ; las pasadas de ordenar + 1
	ld (03bf7h),a		;3bd9   ; guarda las pasadas de ordenar
	ld bc,0fffch		;3bdc   ; 4 menos, al sumarlo
	add ix,bc		;3bdf   ; IX, 4 menos: a lo que sigue
	pop bc			;3be1   ; BC otra vez, como en 0x3B9E
	djnz una_pasada		;3be2   ; repite desde 0x3B9E, B vueltas
	ret			;3be4   ; fin de otra_pareja
cambia_dos:		; Cambia dos
	push ix		;3be5   ; IX pasa a HL
	pop hl			;3be7   ; y ya esta en HL
	push iy		;3be8   ; IY pasa a DE
	pop de			;3bea   ; y ya esta en DE
	ld b,004h		;3beb   ; 4 vueltas
cambia_un_byte:		; Cambia un byte
	ld c,(hl)			;3bed
	ld a,(de)			;3bee   ; lee el byte que toca
	ld (hl),a			;3bef   ; lo guarda donde apunta HL
	ld a,c			;3bf0
	ld (de),a			;3bf1   ; lo guarda donde apunta DE
	inc hl			;3bf2   ; HL al byte siguiente, para la proxima
	inc de			;3bf3   ; DE al byte siguiente, para la proxima
	djnz cambia_un_byte		;3bf4   ; repite desde 0x3BED, 4 vueltas
	ret			;3bf6   ; fin de cambia_un_byte

; ----------------------------------------------------------------------
; DATOS cuentas_de_ordenar: Cuentas de ordenar
;   0x3bf7..0x3bfc  (5 bytes)
DATA_cuentas_de_ordenar:
	defb 000h,000h,000h,00ch,00dh	; 3bf7

; ======================================================================
; CODIGO 0x3bfc..0x3c62  (102 bytes)
; ======================================================================


busca_tu_puesto:		; Busca tu puesto
	ld c,050h		;3bfc
	call busca_un_corredor		;3bfe   ; busca un corredor
	ld (03b03h),a		;3c01   ; guarda tu puesto
	ret			;3c04   ; fin de busca_tu_puesto
busca_un_corredor:		; Busca un corredor
	ld b,00dh		;3c05   ; 13 vueltas
	ld hl,03b4ch		;3c07   ; la lista del final
	ld de,00004h		;3c0a   ; 4: para sumarlo
mira_uno:		; Mira uno
	ld a,(hl)			;3c0d   ; lee la lista del final
	cp c			;3c0e
	jr z,puesto_encontrado		;3c0f   ; si: puesto encontrado
	add hl,de			;3c11   ; HL + DE
	djnz mira_uno		;3c12   ; repite desde 0x3C0D, 13 vueltas
puesto_encontrado:		; Puesto encontrado
	ld a,00dh		;3c14   ; 0x0D menos B
	sub b			;3c16   ; 0x0D menos B - B
	ret			;3c17   ; fin de puesto_encontrado
locutor:		; Adelantas, te adelantan, o que hay que correr mas
	call elige_el_mensaje		;3c18   ; elige el mensaje
	and a			;3c1b   ; es cero? (elige el mensaje)
	jr z,cuenta_del_mensaje		;3c1c   ; si: cuenta del mensaje
	ld b,a			;3c1e
	ld a,(03c64h)		;3c1f   ; lo que manda el mensaje
	cp c			;3c22   ; lo que manda el mensaje, contra C
	jr c,cuenta_del_mensaje		;3c23   ; si: cuenta del mensaje
	ld a,c			;3c25
	ld (03c64h),a		;3c26   ; guarda lo que manda el mensaje
	ld a,b			;3c29
	ld (03c62h),a		;3c2a   ; guarda lo que le queda al mensaje
	ld (03c65h),hl		;3c2d   ; guarda el mensaje
	xor a			;3c30   ; A a cero, para si el mensaje ya esta puesto
	ld (03c63h),a		;3c31   ; guarda si el mensaje ya esta puesto
cuenta_del_mensaje:		; Cuenta del mensaje
	ld a,(03c62h)		;3c34   ; lo que le queda al mensaje
	sub 001h		;3c37   ; lo que le queda al mensaje - 1
	jr nc,ensenia_el_mensaje		;3c39   ; no: ensenia el mensaje
	ld hl,03c67h		;3c3b   ; fila, columna, color y texto
	ld (03c65h),hl		;3c3e   ; guarda el mensaje
	ld a,00ah		;3c41   ; 0x0A, para lo que manda el mensaje
	ld (03c64h),a		;3c43   ; guarda lo que manda el mensaje
	xor a			;3c46   ; A a cero, para si el mensaje ya esta puesto
	ld (03c63h),a		;3c47   ; guarda si el mensaje ya esta puesto
	ld a,0ffh		;3c4a   ; 0xFF, para lo que le queda al mensaje
ensenia_el_mensaje:		; Ensenia el mensaje
	ld (03c62h),a		;3c4c   ; guarda lo que le queda al mensaje
	ld a,(03c63h)		;3c4f   ; si el mensaje ya esta puesto
	and a			;3c52   ; es cero? (si el mensaje ya esta puesto)
	jr nz,mensaje_ya_puesto		;3c53   ; no: mensaje ya puesto
	ld de,(03c65h)		;3c55   ; el mensaje
	call escribe_el_mensaje		;3c59   ; escribe el mensaje
	ld a,001h		;3c5c   ; 1, para si el mensaje ya esta puesto
	ld (03c63h),a		;3c5e   ; guarda si el mensaje ya esta puesto
mensaje_ya_puesto:		; Mensaje ya puesto
	ret			;3c61   ; sigue el que estaba

; ----------------------------------------------------------------------
; DATOS mensaje_del_locutor: Cuanto le queda, si esta puesto, lo que manda y
;   cual es
;   0x3c62..0x3c67  (5 bytes)
DATA_mensaje_del_locutor:
	defb 000h,000h,00ah,067h,03ch	; 3c62

; ----------------------------------------------------------------------
; DATOS mensajes_del_locutor: Fila, columna, color y texto
;   0x3c67..0x3d29  (194 bytes)
DATA_mensajes_del_locutor:
	defb 00ah,017h,047h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 3c67  ..G             
	defb 020h,020h,020h,020h,020h,020h,020h,0ffh,00ah,017h,047h,020h,020h,041h,056h,041h	; 3c77         ...G  AVA
	defb 04eh,05ah,041h,053h,020h,020h,050h,055h,045h,053h,054h,04fh,053h,020h,020h,0ffh	; 3c87  NZAS  PUESTOS  .
	defb 00ah,017h,047h,020h,020h,050h,049h,045h,052h,044h,045h,053h,020h,020h,050h,055h	; 3c97  ..G  PIERDES  PU
	defb 045h,053h,054h,04fh,053h,020h,020h,0ffh,00ah,017h,047h,041h,044h,045h,04ch,041h	; 3ca7  ESTOS  ...GADELA
	defb 04eh,054h,041h,053h,020h,041h,020h,030h,031h,032h,033h,034h,035h,036h,037h,020h	; 3cb7  NTAS A 01234567 
	defb 0ffh,00ah,017h,047h,054h,045h,020h,041h,044h,045h,04ch,041h,04eh,054h,041h,020h	; 3cc7  ...GTE ADELANTA 
	defb 030h,031h,032h,033h,034h,035h,036h,037h,020h,0ffh,00ah,017h,047h,020h,020h,020h	; 3cd7  01234567 ...G   
	defb 056h,041h,053h,020h,045h,04ch,020h,050h,052h,049h,04dh,045h,052h,04fh,020h,020h	; 3ce7  VAS EL PRIMERO  
	defb 020h,0ffh,00ah,017h,047h,020h,020h,020h,056h,041h,053h,020h,045h,04ch,020h,053h	; 3cf7   ...G   VAS EL S
	defb 045h,047h,055h,04eh,044h,04fh,020h,020h,020h,0ffh,00ah,017h,047h,020h,020h,020h	; 3d07  EGUNDO   ...G   
	defb 056h,041h,053h,020h,045h,04ch,020h,054h,045h,052h,043h,045h,052h,04fh,020h,020h	; 3d17  VAS EL TERCERO  
	defb 020h,0ffh	; 3d27

; ======================================================================
; CODIGO 0x3d29..0x3df4  (203 bytes)
; ======================================================================


elige_el_mensaje:		; Elige el mensaje
	ld a,(03b03h)		;3d29   ; tu puesto
	ld c,a			;3d2c   ; tu puesto, a C
	ld a,(03b02h)		;3d2d   ; tu puesto de antes
	ld b,a			;3d30   ; tu puesto de antes, a B
	sub c			;3d31   ; tu puesto de antes - tu puesto
	jr nz,has_cambiado_de_puesto		;3d32   ; no: has cambiado de puesto
	ld a,c			;3d34   ; tu puesto, a A
	cp 003h		;3d35   ; tu puesto: 3?
	jr nc,sin_mensaje		;3d37   ; no: sin mensaje
	ld hl,03ce1h		;3d39
	and a			;3d3c   ; mira si A es cero
	jr z,mensaje_de_cabeza		;3d3d   ; si: primero, segundo o tercero
	ld hl,03cf9h		;3d3f
	cp 001h		;3d42   ; 1?
	jr z,mensaje_de_cabeza		;3d44   ; si: primero, segundo o tercero
	ld hl,03d11h		;3d46
mensaje_de_cabeza:		; Primero, segundo o tercero
	ld a,014h		;3d49
	ld c,009h		;3d4b
	ret			;3d4d   ; fin de mensaje_de_cabeza
sin_mensaje:		; Sin mensaje
	xor a			;3d4e   ; A a cero y Z
	ret			;3d4f   ; sale con A a cero y Z de sin_mensaje
has_cambiado_de_puesto:		; Has cambiado de puesto
	jr c,te_adelantan		;3d50   ; si: te adelantan
	ld e,a			;3d52   ; tu puesto de antes - tu puesto, a E
	inc c			;3d53   ; tu puesto + 1
	call busca_un_favorito_cerca		;3d54   ; busca un favorito cerca
	ld a,(03df4h)		;3d57   ; si hay un favorito cerca
	and a			;3d5a   ; es cero? (si hay un favorito cerca)
	jr z,adelantas_a_uno_cualquiera		;3d5b   ; si: adelantas a uno cualquiera
	ld hl,03df6h		;3d5d   ; su nombre
	ld de,03cbeh		;3d60
	ld bc,00008h		;3d63   ; 8 bytes
	ldir		;3d66   ; copia su nombre
	ld hl,03cafh		;3d68
	ld a,014h		;3d6b
	ld c,001h		;3d6d
	ret			;3d6f   ; fin de has_cambiado_de_puesto
adelantas_a_uno_cualquiera:		; Adelantas a uno cualquiera
	ld a,(03c62h)		;3d70   ; lo que le queda al mensaje
	and a			;3d73   ; es cero? (lo que le queda al mensaje)
	jr nz,mensaje_de_adelantar		;3d74   ; no: mensaje de adelantar
	xor a			;3d76   ; A a cero y Z
	ret			;3d77   ; sale con A a cero y Z de adelantas_a_uno_cualquiera
mensaje_de_adelantar:		; Mensaje de adelantar
	ld hl,03c7fh		;3d78
	ld a,00fh		;3d7b
	ld c,003h		;3d7d
	ret			;3d7f   ; fin de mensaje_de_adelantar
te_adelantan:		; Te adelantan
	neg		;3d80   ; tu puesto de antes - tu puesto, con el signo cambiado
	ld e,a			;3d82   ; tu puesto de antes - tu puesto, a E
	ld c,b			;3d83   ; tu puesto de antes, a C
	call busca_un_favorito_cerca		;3d84   ; busca un favorito cerca
	ld a,(03df4h)		;3d87   ; si hay un favorito cerca
	and a			;3d8a   ; es cero? (si hay un favorito cerca)
	jr z,te_adelanta_uno_cualquiera		;3d8b   ; si: te adelanta uno cualquiera
	ld hl,03df6h		;3d8d   ; su nombre
	ld de,03cd7h		;3d90
	ld bc,00008h		;3d93   ; 8 bytes
	ldir		;3d96   ; copia su nombre
	ld hl,03cc8h		;3d98
	ld a,014h		;3d9b
	ld c,002h		;3d9d
	ret			;3d9f   ; fin de te_adelantan
te_adelanta_uno_cualquiera:		; Te adelanta uno cualquiera
	ld a,(03c62h)		;3da0   ; lo que le queda al mensaje
	and a			;3da3   ; es cero? (lo que le queda al mensaje)
	jr nz,mensaje_de_que_te_adelantan		;3da4   ; no: mensaje de que te adelantan
	xor a			;3da6   ; A a cero y Z
	ret			;3da7   ; sale con A a cero y Z de te_adelanta_uno_cualquiera
mensaje_de_que_te_adelantan:		; Mensaje de que te adelantan
	ld hl,03c97h		;3da8
	ld a,00fh		;3dab
	ld c,004h		;3dad
	ret			;3daf   ; fin de mensaje_de_que_te_adelantan
busca_un_favorito_cerca:		; Busca un favorito cerca
	xor a			;3db0   ; A a cero, para si hay un favorito cerca
	ld (03df4h),a		;3db1   ; guarda si hay un favorito cerca
	sla c		;3db4   ; C: x 2
	sla c		;3db6   ; C: x 2
	ld b,000h		;3db8   ; 0 vueltas
	ld ix,03b4ch		;3dba   ; la lista del final
	add ix,bc		;3dbe   ; IX + BC
	ld b,e			;3dc0
mira_un_puesto:		; Mira un puesto
	ld e,(ix+000h)		;3dc1   ; quien es
	ld d,000h		;3dc4   ; D a cero: solo cuenta E
	ld hl,01069h		;3dc6   ; los puestos en el llano
	add hl,de			;3dc9   ; los puestos en el llano + DE
	ld a,(hl)			;3dca   ; lee los puestos en el llano
	and a			;3dcb   ; mira si A es cero
	jr nz,favorito_encontrado		;3dcc   ; no: favorito encontrado
	ld de,00004h		;3dce   ; 4: para sumarlo
	add ix,de		;3dd1   ; IX, 4 mas: a lo que sigue
	djnz mira_un_puesto		;3dd3   ; repite desde 0x3DC1, 256 vueltas: quien es
	and a			;3dd5   ; sale sin acarreo, y con Z si A es cero
	ret			;3dd6   ; sale con Z si A es cero, y sin acarreo de mira_un_puesto
favorito_encontrado:		; Favorito encontrado
	ld (03df5h),a		;3dd7   ; guarda quien es
	dec a			;3dda
	ld l,a			;3ddb
	ld h,000h		;3ddc   ; H a cero, para multiplicar solo L
	add hl,hl			;3dde   ; x 8: quien es
	add hl,hl			;3ddf   ; x 8: quien es
	add hl,hl			;3de0   ; x 8: quien es
	ld bc,01021h		;3de1   ; los nombres
	add hl,bc			;3de4   ; HL + los nombres
	ld de,03df6h		;3de5   ; su nombre
	ld bc,00008h		;3de8   ; 8 bytes
	ldir		;3deb   ; copia BC bytes de HL a DE en: su nombre
	ld a,001h		;3ded   ; 1, para si hay un favorito cerca
	ld (03df4h),a		;3def   ; guarda si hay un favorito cerca
	and a			;3df2   ; sale sin acarreo, y con Z si A es cero
	ret			;3df3   ; sale con Z si A es cero, y sin acarreo de favorito_encontrado

; ----------------------------------------------------------------------
; DATOS conocido_que_esta_cerca: Conocido que esta cerca
;   0x3df4..0x3e00  (12 bytes)
DATA_conocido_que_esta_cerca:
	defb 000h,000h,030h,031h,032h,033h,034h,035h,036h,037h,0ffh,0c9h	; 3df4  ..01234567..

; ======================================================================
; CODIGO 0x3e00..0x3fa0  (416 bytes)
; ======================================================================


pinta_tu_puesto:		; Pinta tu puesto
	ld a,(03b03h)		;3e00   ; tu puesto
	inc a			;3e03   ; tu puesto + 1
	call numero_en_cifras		;3e04   ; A, en centenas, decenas y unidades
	push bc			;3e07   ; guarda BC mientras llama a escribe_en_grande
	ld a,b			;3e08
	and a			;3e09   ; mira si A es cero
	jr nz,dos_cifras		;3e0a   ; no: dos cifras
	ld a,00bh		;3e0c
dos_cifras:		; Dos cifras
	add a,030h		;3e0e   ; A + 0x30
	ld ix,03b00h		;3e10   ; puesto en letras
	ld (ix+000h),a		;3e14
	ld b,028h		;3e17
	ld c,010h		;3e19
	call escribe_en_grande		;3e1b   ; cifras de 8 por 16, hasta un 0xFF
	pop bc			;3e1e   ; BC otra vez: puesto en letras
	ld a,c			;3e1f
	add a,030h		;3e20   ; A + 0x30
	ld ix,03b00h		;3e22   ; puesto en letras
	ld (ix+000h),a		;3e26
	ld b,028h		;3e29
	ld c,018h		;3e2b
	call escribe_en_grande		;3e2d   ; cifras de 8 por 16, hasta un 0xFF
	ret			;3e30   ; fin de dos_cifras
mueve_a_los_rivales:		; Los doce, por su camino grabado
	ld iy,040cbh		;3e31   ; el primer rival de la pista
	xor a			;3e35   ; A a cero, para suelto 3FE1
	ld (03fa0h),a		;3e36   ; suelto 3FE1
	ld hl,03fabh		;3e39   ; los tiempos de llegada
	ld (03fa1h),hl		;3e3c   ; guarda donde se apunta el tiempo
	ld a,00ch		;3e3f
un_rival:		; Un rival
	push af			;3e41   ; guarda A y banderas: se saca mas adelante, en otra parte
	bit 7,(iy+007h)		;3e42   ; ha llegado?
	jp nz,otro_rival		;3e46   ; si: otro rival
	ld l,(iy+004h)		;3e49   ; por donde va su camino
	ld h,(iy+005h)		;3e4c   ; por donde va, byte alto
	push hl			;3e4f   ; HL pasa a IX
	pop ix		;3e50   ; y ya esta en IX
	inc (iy+006h)		;3e52   ; las vueltas que lleva en este tramo, uno mas
	ld a,(iy+006h)		;3e55   ; las vueltas que lleva en este tramo
	cp (ix+000h)		;3e58
	ld a,(ix+001h)		;3e5b
	jr c,su_velocidad		;3e5e   ; si: su velocidad
	ld (iy+00ah),002h		;3e60   ; su pedalada: 2
	inc ix		;3e64   ; IX al byte siguiente: las vueltas que lleva en este tramo, a cero
	inc ix		;3e66   ; IX al byte siguiente: las vueltas que lleva en este tramo, a cero
	ld (iy+006h),000h		;3e68   ; las vueltas que lleva en este tramo, a cero
	ld a,(ix+001h)		;3e6c
	push ix		;3e6f   ; IX pasa a HL
	pop hl			;3e71   ; y ya esta en HL
	ld (iy+004h),l		;3e72   ; guarda por donde va su camino
	ld (iy+005h),h		;3e75   ; guarda por donde va, byte alto
su_velocidad:		; Su velocidad
	ld d,a			;3e78
	ld a,(ix+000h)		;3e79
	cp 0ffh		;3e7c   ; es 0xFF?
	jr nz,avanza_el_rival		;3e7e   ; no: avanza el rival
	set 7,(iy+007h)		;3e80   ; pone la marca: ha llegado
	jp otro_rival		;3e84   ; otro rival
avanza_el_rival:		; Avanza el rival
	ld a,d			;3e87
	ld (iy+00bh),a		;3e88   ; guarda su velocidad y su rumbo
	and 00fh		;3e8b   ; A: solo los bits de 0x0F
	ld d,a			;3e8d
	ld a,(iy+00bh)		;3e8e   ; su velocidad y su rumbo
	srl a		;3e91   ; entre 4: su velocidad y su rumbo
	srl a		;3e93   ; entre 4: su velocidad y su rumbo
	and 0fch		;3e95   ; su velocidad y su rumbo: solo los bits de 0xFC
	ld b,a			;3e97   ; su velocidad y su rumbo, a B
	ld c,000h		;3e98
	ld a,b			;3e9a   ; su velocidad y su rumbo, a A
	and 030h		;3e9b   ; su velocidad y su rumbo: solo los bits de 0x30
	or d			;3e9d   ; su velocidad y su rumbo, junto con D
	add a,a			;3e9e   ; su velocidad y su rumbo + su velocidad y su rumbo
	ld hl,01fa8h		;3e9f   ; lo mismo, para ellos
	add a,l			;3ea2   ; HL + A, sin tocar otros registros: lo mismo, para ellos
	ld l,a			;3ea3   ; L, ya sumado
	adc a,h			;3ea4   ; el acarreo pasa a H
	sub l			;3ea5   ; sin contar L dos veces
	ld h,a			;3ea6   ; H, ya sumado: HL listo
	push hl			;3ea7   ; HL pasa a IX
	pop ix		;3ea8   ; y ya esta en IX
	ld l,(ix+000h)		;3eaa   ; cuanto avanza en columnas
	ld h,000h		;3ead   ; H a cero, para multiplicar solo L
	ld b,h			;3eaf   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;3eb0   ; bit 7 de cuanto avanza en columnas?
	jr z,suma_a_su_columna		;3eb2   ; no: suma a su columna
	ld h,0ffh		;3eb4
	ld b,h			;3eb6
suma_a_su_columna:		; Suma a su columna
	add hl,hl			;3eb7   ; HL x 2, y quedan 2
	add hl,hl			;3eb8   ; HL x 2, y quedan 1
	add hl,hl			;3eb9   ; HL x 2, y ya esta
	ex de,hl			;3eba   ; HL pasa a DE, y al reves
	ld l,(iy+008h)		;3ebb   ; la fraccion de su columna
	ld h,(iy+000h)		;3ebe   ; su columna
	ld a,(iy+001h)		;3ec1   ; su columna, byte alto
	add hl,de			;3ec4   ; HL + DE
	adc a,b			;3ec5   ; su columna, byte alto + H a cero, para multiplicar solo L
	ld (iy+008h),l		;3ec6   ; guarda la fraccion de su columna
	ld (iy+000h),h		;3ec9   ; guarda su columna
	ld (iy+001h),a		;3ecc   ; guarda su columna, byte alto
	ld l,(ix+001h)		;3ecf   ; cuanto avanza en lineas
	ld h,000h		;3ed2   ; H a cero, para multiplicar solo L
	ld b,h			;3ed4   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;3ed5   ; bit 7 de cuanto avanza en lineas?
	jr z,suma_a_su_linea		;3ed7   ; no: suma a su linea
	ld h,0ffh		;3ed9
	ld b,h			;3edb
suma_a_su_linea:		; Suma a su linea
	add hl,hl			;3edc   ; HL x 2, y quedan 2
	add hl,hl			;3edd   ; HL x 2, y quedan 1
	add hl,hl			;3ede   ; HL x 2, y ya esta
	ex de,hl			;3edf   ; HL pasa a DE, y al reves
	ld l,(iy+009h)		;3ee0   ; la fraccion de su linea
	ld h,(iy+002h)		;3ee3   ; su linea
	ld a,(iy+003h)		;3ee6   ; su linea, byte alto
	add hl,de			;3ee9   ; HL + DE
	adc a,b			;3eea   ; su linea, byte alto + H a cero, para multiplicar solo L
	jp m,pinta_si_no_se_ha_pintado		;3eeb   ; salta: pinta si no se ha pintado
	ld (iy+009h),l		;3eee   ; guarda la fraccion de su linea
	ld (iy+002h),h		;3ef1   ; guarda su linea
	ld (iy+003h),a		;3ef4   ; guarda su linea, byte alto
pinta_si_no_se_ha_pintado:		; Pinta si no se ha pintado
	ld b,(iy+00ah)		;3ef7   ; su pedalada
	ld a,(iy+00bh)		;3efa   ; su velocidad y su rumbo
	and 0f0h		;3efd   ; su velocidad y su rumbo: solo los bits de 0xF0
	srl a		;3eff   ; su velocidad y su rumbo: entre 2
	srl a		;3f01   ; su velocidad y su rumbo: entre 2
	cp 010h		;3f03   ; su velocidad y su rumbo: 0x10?
	jr c,pinta_al_rival_y_mira_la_meta		;3f05   ; si: pinta al rival y mira la meta
	cp 028h		;3f07   ; su velocidad y su rumbo: 0x28?
	jr nc,pedalea_deprisa_2		;3f09   ; no: pedalea deprisa 2
	ld a,b			;3f0b   ; su pedalada, a A
	inc a			;3f0c   ; su pedalada + 1
	jr guarda_su_pedalada		;3f0d   ; guarda su pedalada
pedalea_deprisa_2:		; Pedalea deprisa 2
	ld a,b			;3f0f   ; su pedalada, a A
	and 0feh		;3f10   ; su pedalada: solo los bits de 0xFE
	add a,002h		;3f12   ; su pedalada + 2
guarda_su_pedalada:		; Guarda su pedalada
	and 007h		;3f14   ; su pedalada: solo los bits de 7
	ld b,a			;3f16   ; su pedalada, a B
	ld (iy+00ah),a		;3f17   ; guarda su pedalada
pinta_al_rival_y_mira_la_meta:		; Pinta al rival y mira la meta
	call pinta_al_rival_si_se_ve		;3f1a   ; pinta al rival si se ve
	ld l,(iy+002h)		;3f1d
	ld h,(iy+003h)		;3f20
	ld bc,00010h		;3f23   ; 16: para restarlo
	and a			;3f26   ; quita el acarreo antes de restar
	sbc hl,bc		;3f27   ; HL - 16: para restarlo
	jr nz,otro_rival		;3f29   ; no: otro rival
	ld hl,01c88h		;3f2b
	ld de,(03fa1h)		;3f2e   ; donde se apunta el tiempo
	ld bc,00008h		;3f32   ; 8 bytes
	ldir		;3f35   ; copia BC bytes de HL a DE en: donde se apunta el tiempo
	ld hl,01c88h		;3f37
	ld bc,00008h		;3f3a   ; 8 bytes
	ldir		;3f3d   ; copia BC bytes de HL a DE en: donde se apunta el tiempo
	ld hl,01c88h		;3f3f   ; 0x1C88: a lo que se suma
	ld bc,00008h		;3f42   ; 8 bytes
	ldir		;3f45   ; copia BC bytes de HL a DE en: donde se apunta el tiempo
otro_rival:		; Otro rival
	ld hl,(03fa1h)		;3f47   ; donde se apunta el tiempo
	ld bc,00008h		;3f4a   ; 8: para sumarlo
	add hl,bc			;3f4d   ; donde se apunta el tiempo + 8: para sumarlo
	ld (03fa1h),hl		;3f4e   ; guarda donde se apunta el tiempo
	ld bc,0000eh		;3f51   ; 14: para sumarlo
	add iy,bc		;3f54   ; IY, 14 mas: a lo que sigue
	pop af			;3f56   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;3f57
	jp nz,un_rival		;3f58   ; no: un rival
	ret			;3f5b   ; fin de otro_rival
pinta_al_rival_si_se_ve:		; Pinta al rival si se ve
	call esta_a_la_vista		;3f5c   ; con acarreo si no se ve
	ret c			;3f5f   ; sale de pinta_al_rival_si_se_ve si esta_a_la_vista vuelve con C
	ld d,(iy+009h)		;3f60   ; la fraccion de su linea
	rl d		;3f63   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;3f65   ; A: a la izquierda, con el acarreo
	rl d		;3f67   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;3f69   ; A: a la izquierda, con el acarreo
	rl d		;3f6b   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;3f6d   ; A: a la izquierda, con el acarreo
	ld d,a			;3f6f
	ex af,af'			;3f70   ; guarda A en el otro juego: la fraccion de su columna
	ld e,(iy+008h)		;3f71   ; la fraccion de su columna
	rl e		;3f74   ; la fraccion de su columna: a la izquierda, con el acarreo
	rl a		;3f76   ; A: a la izquierda, con el acarreo
	rl e		;3f78   ; la fraccion de su columna: a la izquierda, con el acarreo
	rl a		;3f7a   ; A: a la izquierda, con el acarreo
	rl e		;3f7c   ; la fraccion de su columna: a la izquierda, con el acarreo
	rl a		;3f7e   ; A: a la izquierda, con el acarreo
	ld e,a			;3f80
	ld a,(iy+00bh)		;3f81   ; su velocidad y su rumbo
	and 00fh		;3f84   ; su velocidad y su rumbo: solo los bits de 0x0F
	add a,a			;3f86   ; su velocidad y su rumbo + su velocidad y su rumbo
	add a,a			;3f87   ; su velocidad y su rumbo + su velocidad + su velocidad y su rumbo + su velocidad
	add a,a			;3f88   ; su velocidad y su rumbo + su + su + su velocidad y su rumbo + su + su
	ld c,a			;3f89   ; su velocidad y su rumbo + su + su velocidad y su, a C
	ld a,(iy+00ah)		;3f8a   ; su pedalada
	add a,c			;3f8d   ; su pedalada + su velocidad y su rumbo + su + su
	ld hl,02028h		;3f8e   ; si cada ficha esta elegida
	add a,l			;3f91   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;3f92   ; L, ya sumado
	adc a,h			;3f93   ; el acarreo pasa a H
	sub l			;3f94   ; sin contar L dos veces
	ld h,a			;3f95   ; H, ya sumado: HL listo
	ld b,(hl)			;3f96
	push de			;3f97   ; guarda DE mientras llama a apunta_un_corredor
	call apunta_un_corredor		;3f98   ; apunta un corredor
	pop de			;3f9b   ; DE otra vez: si hay un corredor encima, pierde velocidad
	call choca_con_otro		;3f9c   ; si hay un corredor encima, pierde velocidad
	ret			;3f9f   ; fin de pinta_al_rival_si_se_ve

; ----------------------------------------------------------------------
; DATOS suelto_3FE1: Suelto 3FE1
;   0x3fa0..0x3fa1  (1 bytes)
DATA_suelto_3FE1:
	defb 000h	; 3fa0

; ----------------------------------------------------------------------
; DATOS tiempo_que_se_apunta: Tiempo que se apunta
;   0x3fa1..0x3fa3  (2 bytes)
DATA_tiempo_que_se_apunta:
	defb 000h,000h	; 3fa1

; ----------------------------------------------------------------------
; DATOS tiempos_de_llegada: El tuyo y los de los doce, en letras y en segundos
;   0x3fa3..0x3fab  (8 bytes)
DATA_tiempos_de_llegada:
	defb 0ffh,0ffh,0f8h,0fbh,0ffh,0ffh,0f0h,0ffh	; 3fa3  ........

; ----------------------------------------------------------------------
; DATOS listas_de_la_general: Listas de la general
;   0x3fab..0x4000  (85 bytes)
DATA_listas_de_la_general:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fdb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3feb  ................
	defb 000h,000h,000h,000h,000h	; 3ffb

; ----------------------------------------------------------------------
; DATOS resto_4000: Resto 4000
;   0x4000..0x4008  (8 bytes)
DATA_resto_4000:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4000  ........

; ----------------------------------------------------------------------
; DATOS resto_4008: Resto 4008
;   0x4008..0x4023  (27 bytes)
DATA_resto_4008:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4008  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4018  ...........

; ----------------------------------------------------------------------
; DATOS rivales_al_empezar: Doce fichas de catorce bytes
;   0x4023..0x40cb  (168 bytes)
DATA_rivales_al_empezar:
	defb 028h,000h,0cbh,003h,0ebh,041h,003h,000h,000h,000h,000h,000h,000h,000h,04eh,000h	; 4023  (....A........N.
	defb 094h,003h,099h,043h,006h,000h,000h,000h,000h,000h,000h,000h,02ah,000h,0d8h,003h	; 4033  ...C........*...
	defb 0e3h,041h,00fh,000h,000h,000h,000h,000h,000h,000h,029h,000h,0ddh,003h,0e3h,041h	; 4043  .A........)....A
	defb 009h,000h,000h,000h,000h,000h,000h,000h,054h,000h,0a4h,003h,08fh,043h,007h,000h	; 4053  ........T....C..
	defb 000h,000h,000h,000h,000h,000h,028h,000h,0e5h,003h,0e3h,041h,001h,000h,000h,000h	; 4063  ......(....A....
	defb 000h,000h,000h,000h,04ch,000h,0b4h,003h,087h,043h,002h,000h,000h,000h,000h,000h	; 4073  ....L....C......
	defb 000h,000h,03bh,000h,0bah,003h,081h,043h,009h,000h,000h,000h,000h,000h,000h,000h	; 4083  ..;....C........
	defb 04dh,000h,064h,003h,05bh,045h,003h,000h,000h,000h,000h,000h,000h,000h,024h,000h	; 4093  M.d.[E........$.
	defb 0d0h,003h,075h,043h,015h,000h,000h,000h,000h,000h,000h,000h,023h,000h,0dbh,003h	; 40a3  ..uC........#...
	defb 075h,043h,00bh,000h,000h,000h,000h,000h,000h,000h,04bh,000h,093h,003h,049h,045h	; 40b3  uC........K...IE
	defb 00bh,000h,000h,000h,000h,000h,000h,000h	; 40c3  ........

; ----------------------------------------------------------------------
; DATOS rivales: Doce fichas de catorce bytes; detras, el camino de cada uno:
;   vueltas, y rumbo con velocidad
;   0x40cb..0x46bb  (1520 bytes)
DATA_rivales:
	defb 0e8h,055h,055h,055h,054h,02ah,02ah,0aah,0aah,010h,010h,051h,054h,08ah,00ah,02ah	; 40cb  .UUUT**....QT..*
	defb 02ah,045h,015h,014h,045h,0aah,008h,0aah,0aah,055h,044h,054h,045h,0eah,0aah,02ah	; 40db  *E..E....UDTE..*
	defb 08ah,054h,054h,015h,055h,028h,0aah,00ah,088h,055h,054h,041h,050h,047h,047h,047h	; 40eb  .TT.U(...UTAPGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,077h,0d5h,0fdh	; 40fb  GGGGGGGGGGGGGw..
	defb 040h,0bfh,0abh,0feh,0a0h,0dfh,037h,0fbh,050h,0ffh,05fh,07fh,0a8h,07eh,0bbh,0bdh	; 410b  @.....7.P._..~..
	defb 0d4h,0bfh,067h,0fbh,0aah,07dh,0edh,0ffh,055h,0bfh,0feh,0feh,0a2h,057h,0f5h,05dh	; 411b  ..g..}..U....W.]
	defb 075h,02bh,0eah,0aeh,0eah,015h,075h,01fh,0d1h,002h,0abh,08bh,0e2h,001h,056h,0c5h	; 412b  u+....u.......V.
	defb 0d1h,000h,02bh,0eah,0eah,000h,015h,0f5h,055h,040h,002h,0b8h,0aah,0a0h,000h,055h	; 413b  ..+.....U@.....U
	defb 051h,054h,000h,00ah,0aah,0a8h,000h,005h,055h,051h,000h,000h,0a2h,02ah,080h,000h	; 414b  QT......UQ...*..
	defb 005h,055h,050h,000h,000h,022h,0aah,000h,000h,001h,015h,040h,000h,02ah,0aah,08ah	; 415b  .UP..".....@.*..
	defb 000h,015h,045h,055h,010h,00ah,0a8h,0a2h,08ah,005h,044h,051h,055h,0a0h,0a0h,028h	; 416b  ..EU......DQU..(
	defb 0aah,051h,050h,044h,045h,0a0h,0a8h,0a0h,022h,040h,011h,041h,051h,047h,047h,047h	; 417b  .QPDE..."@.AQGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,0ffh,0ffh,0ffh	; 418b  GGGGGGGGGGGGG...
	defb 0ffh,07fh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,0ffh,00fh,0ffh,0ffh	; 419b  .....?..........
	defb 0ffh,007h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,040h,03fh,0ffh	; 41ab  .............@?.
	defb 0ffh,080h,01fh,0ffh,0ffh,000h,00fh,0ffh,0ffh,0a0h,007h,0ffh,0ffh,050h,007h,0ffh	; 41bb  .............P..
	defb 0ffh,0a8h,003h,0ffh,0ffh,050h,001h,0ffh,0ffh,022h,000h,0ffh,0ffh,055h,010h,07fh	; 41cb  .....P..."...U..
	defb 0ffh,00ah,0a8h,03fh,0ffh,005h,050h,01fh,012h,0f0h,001h,0ffh,004h,0f0h,001h,0ffh	; 41db  ...?..P.........
	defb 00dh,0f0h,001h,0f1h,007h,0f2h,001h,0f3h,017h,0f4h,001h,0f3h,009h,0f2h,001h,0f1h	; 41eb  ................
	defb 00ah,0f0h,001h,0ffh,007h,0feh,020h,0f0h,001h,0ffh,011h,0f0h,001h,0f1h,003h,0f2h	; 41fb  ...... .........
	defb 001h,0f1h,001h,0ffh,011h,0f0h,001h,0f1h,006h,0f2h,001h,0f1h,004h,0f0h,001h,0f1h	; 420b  ................
	defb 011h,0f2h,001h,0f1h,009h,0f0h,001h,0f1h,010h,0f0h,001h,0ffh,003h,0f0h,001h,0ffh	; 421b  ................
	defb 00eh,0feh,008h,0f0h,001h,0ffh,00fh,0feh,001h,0f0h,001h,0f1h,003h,0f0h,001h,0ffh	; 422b  ................
	defb 007h,0f0h,001h,0ffh,00bh,0f0h,001h,0f1h,004h,0f0h,001h,0f1h,004h,0f0h,001h,0f1h	; 423b  ................
	defb 008h,0f0h,001h,0ffh,00bh,0feh,001h,0f0h,001h,0f1h,01dh,0f0h,001h,0f1h,003h,0f0h	; 424b  ................
	defb 001h,0f1h,004h,0f2h,001h,0f3h,010h,0f4h,003h,0f3h,001h,0f2h,001h,0f1h,016h,0f0h	; 425b  ................
	defb 001h,0ffh,00bh,0feh,001h,0fdh,00ch,0fch,005h,0fdh,00ah,0feh,011h,0f0h,001h,0f1h	; 426b  ................
	defb 003h,0f0h,001h,0f1h,011h,0f0h,001h,0ffh,004h,0feh,001h,0f0h,001h,0f1h,004h,0f0h	; 427b  ................
	defb 001h,0f1h,008h,0f2h,001h,0f1h,001h,0ffh,003h,0f0h,001h,0f1h,004h,0f2h,001h,0f1h	; 428b  ................
	defb 004h,0f0h,001h,0f1h,002h,0f0h,001h,0f1h,011h,0f2h,004h,0f3h,00bh,0f4h,004h,0f3h	; 429b  ................
	defb 005h,0f2h,001h,0f1h,021h,0f0h,001h,0ffh,004h,0feh,005h,0f0h,001h,0ffh,009h,0feh	; 42ab  ....!...........
	defb 006h,0fdh,008h,0fch,004h,0fdh,004h,0feh,001h,0f0h,001h,0f1h,012h,0f0h,001h,0f1h	; 42bb  ................
	defb 004h,0f2h,001h,0f1h,016h,0f0h,001h,0ffh,006h,0feh,013h,0f0h,001h,0ffh,003h,0feh	; 42cb  ................
	defb 009h,0f0h,001h,0ffh,00ch,0feh,001h,0fdh,009h,0fch,001h,0fdh,008h,0feh,001h,0f0h	; 42db  ................
	defb 001h,0f1h,003h,0f0h,001h,0ffh,004h,0f0h,001h,0ffh,01dh,0f0h,001h,0f1h,001h,0f2h	; 42eb  ................
	defb 004h,0f3h,001h,0f2h,001h,0f1h,00bh,0f0h,001h,0ffh,00eh,0feh,001h,0f0h,001h,0f1h	; 42fb  ................
	defb 008h,0f0h,001h,0ffh,005h,0f0h,001h,0ffh,036h,0f0h,001h,0f1h,004h,0f2h,001h,0f1h	; 430b  ........6.......
	defb 008h,0f0h,001h,0f1h,004h,0f0h,001h,0f1h,003h,0f0h,001h,0f1h,007h,0f2h,001h,0f1h	; 431b  ................
	defb 003h,0f0h,001h,0f1h,01ch,0f2h,001h,0f1h,001h,0ffh,004h,0f0h,001h,0f1h,003h,0f2h	; 432b  ................
	defb 001h,0f1h,001h,0ffh,004h,0f0h,001h,0ffh,003h,0f0h,001h,0ffh,00ah,0feh,013h,0f0h	; 433b  ................
	defb 001h,0f1h,00ch,0f2h,001h,0f1h,003h,0f0h,001h,0f1h,004h,0f2h,001h,0f1h,003h,0f0h	; 434b  ................
	defb 001h,0f1h,003h,0f2h,001h,0f1h,001h,0ffh,00ch,0f0h,001h,0f1h,003h,0f0h,001h,0ffh	; 435b  ................
	defb 011h,0f0h,001h,0e0h,001h,0d0h,003h,0c0h,0ffh,0f1h,022h,0f0h,001h,0f1h,00ah,0f2h	; 436b  ..........".....
	defb 001h,0f3h,001h,0f4h,001h,0f5h,014h,0f4h,001h,0f3h,004h,0f2h,004h,0f3h,005h,0f2h	; 437b  ................
	defb 001h,0f1h,001h,0ffh,009h,0f0h,001h,0ffh,006h,0feh,001h,0f0h,001h,0f1h,00fh,0f0h	; 438b  ................
	defb 001h,0ffh,005h,0f0h,001h,0ffh,028h,0f0h,001h,0f1h,003h,0f2h,001h,0f1h,001h,0ffh	; 439b  ......(.........
	defb 006h,0f0h,001h,0f1h,004h,0f2h,001h,0e2h,004h,0d2h,001h,0c2h,00eh,0b2h,001h,0b1h	; 43ab  ................
	defb 001h,0bfh,008h,0b0h,001h,0b1h,003h,0b0h,001h,0b1h,005h,0b2h,001h,0b1h,001h,0bfh	; 43bb  ................
	defb 015h,0b0h,001h,0bfh,00ch,0beh,001h,0b0h,001h,0b1h,004h,0b0h,001h,0bfh,00bh,0beh	; 43cb  ................
	defb 00fh,0b0h,001h,0bfh,009h,0beh,001h,0bdh,004h,0bch,003h,0bdh,001h,0beh,001h,0b0h	; 43db  ................
	defb 001h,0b1h,00ch,0b0h,001h,0c0h,021h,0d0h,001h,0dfh,00ah,0deh,01fh,0d0h,001h,0d1h	; 43eb  ......!.........
	defb 003h,0d0h,001h,0d1h,001h,0d2h,004h,0d3h,001h,0d4h,001h,0d5h,010h,0d4h,001h,0d3h	; 43fb  ................
	defb 004h,0d2h,001h,0d1h,001h,0dfh,014h,0d0h,001h,0dfh,00dh,0deh,001h,0ddh,001h,0dch	; 440b  ................
	defb 001h,0dbh,00dh,0dch,003h,0ddh,006h,0deh,004h,0d0h,001h,0dfh,003h,0d0h,001h,0dfh	; 441b  ................
	defb 003h,0deh,001h,0d0h,001h,0d1h,006h,0d0h,001h,0d1h,003h,0d0h,001h,0d1h,003h,0d2h	; 442b  ................
	defb 001h,0d1h,001h,0dfh,022h,0d0h,001h,0d1h,005h,0d2h,001h,0d1h,006h,0d0h,001h,0d1h	; 443b  ...."...........
	defb 012h,0d2h,001h,0d3h,007h,0d4h,008h,0d3h,006h,0d2h,001h,0d1h,008h,0d0h,001h,0d1h	; 444b  ................
	defb 003h,0d0h,001h,0d1h,004h,0d0h,001h,0d1h,003h,0d0h,001h,0d1h,010h,0d0h,001h,0dfh	; 445b  ................
	defb 004h,0deh,001h,0d0h,001h,0d1h,003h,0d0h,001h,0dfh,00ah,0deh,004h,0ddh,001h,0dch	; 446b  ................
	defb 001h,0dbh,004h,0dch,004h,0ddh,004h,0deh,00ch,0d0h,001h,0c0h,006h,0b0h,006h,0a0h	; 447b  ................
	defb 001h,0a1h,004h,0a2h,001h,0a1h,017h,0a0h,001h,0afh,00ah,0aeh,018h,0a0h,001h,0afh	; 448b  ................
	defb 003h,0a0h,001h,0afh,003h,0aeh,001h,0a0h,001h,0a1h,007h,0a0h,001h,0afh,012h,0aeh	; 449b  ................
	defb 001h,0adh,00eh,0ach,001h,0adh,00ah,0aeh,02bh,0a0h,001h,0b0h,001h,0c0h,005h,0d0h	; 44ab  ........+.......
	defb 001h,0d1h,007h,0d2h,001h,0d1h,009h,0d0h,001h,0dfh,010h,0deh,04ah,0d0h,001h,0d1h	; 44bb  ............J...
	defb 004h,0d2h,001h,0d1h,001h,0dfh,005h,0d0h,001h,0d1h,004h,0d2h,001h,0d1h,003h,0d0h	; 44cb  ................
	defb 001h,0d1h,004h,0d2h,001h,0d1h,003h,0d0h,001h,0d1h,01bh,0d2h,001h,0d1h,001h,0dfh	; 44db  ................
	defb 004h,0d0h,001h,0d1h,003h,0d0h,001h,0d1h,003h,0d2h,001h,0d1h,001h,0dfh,004h,0d0h	; 44eb  ................
	defb 001h,0dfh,007h,0deh,004h,0d0h,001h,0dfh,004h,0deh,001h,0d0h,001h,0d1h,008h,0d0h	; 44fb  ................
	defb 001h,0d1h,006h,0d2h,001h,0d1h,003h,0d0h,001h,0d1h,009h,0d2h,001h,0d1h,007h,0d0h	; 450b  ................
	defb 001h,0d1h,004h,0d2h,001h,0d1h,006h,0d0h,001h,0d1h,00fh,0d0h,001h,0c0h,007h,0b0h	; 451b  ................
	defb 00dh,0c0h,0ffh,0f4h,005h,0f0h,001h,0ffh,01eh,0f0h,001h,0f1h,00dh,0f2h,001h,0f3h	; 452b  ................
	defb 018h,0f4h,001h,0f3h,004h,0f2h,001h,0f1h,00bh,0f0h,001h,0ffh,004h,0feh,011h,0f0h	; 453b  ................
	defb 001h,0ffh,003h,0feh,001h,0f0h,001h,0f1h,01ah,0f0h,001h,0f1h,004h,0f2h,001h,0f1h	; 454b  ................
	defb 008h,0f0h,001h,0ffh,00dh,0f0h,001h,0f1h,003h,0f0h,001h,0f1h,016h,0f2h,001h,0f1h	; 455b  ................
	defb 004h,0f0h,001h,0f1h,003h,0f2h,001h,0f1h,001h,0ffh,00dh,0f0h,001h,0ffh,009h,0feh	; 456b  ................
	defb 004h,0f0h,001h,0ffh,003h,0f0h,001h,0ffh,002h,0f0h,001h,0ffh,012h,0feh,001h,0eeh	; 457b  ................
	defb 001h,0deh,001h,0c0h,001h,0b1h,009h,0b0h,001h,0bfh,003h,0b0h,001h,0bfh,006h,0b0h	; 458b  ................
	defb 001h,0bfh,01eh,0b0h,001h,0bfh,00ch,0b0h,001h,0bfh,011h,0beh,02ah,0b0h,001h,0b1h	; 459b  ............*...
	defb 00ah,0b2h,001h,0b3h,014h,0b4h,001h,0b3h,005h,0b2h,001h,0b1h,001h,0bfh,016h,0b0h	; 45ab  ................
	defb 001h,0bfh,00ah,0beh,001h,0bdh,006h,0bch,004h,0bdh,001h,0bch,001h,0bbh,00dh,0bch	; 45bb  ................
	defb 001h,0bdh,00fh,0beh,018h,0b0h,001h,0b1h,004h,0b2h,001h,0b1h,011h,0b0h,001h,0bfh	; 45cb  ................
	defb 004h,0beh,015h,0b0h,001h,0b1h,007h,0b2h,001h,0b1h,006h,0b0h,001h,0b1h,006h,0b2h	; 45db  ................
	defb 001h,0b1h,008h,0b0h,001h,0b1h,00dh,0b2h,001h,0b1h,005h,0b0h,001h,0b1h,00bh,0b2h	; 45eb  ................
	defb 001h,0b3h,010h,0b4h,001h,0b3h,00eh,0b2h,001h,0b1h,024h,0b0h,001h,0bfh,005h,0beh	; 45fb  ..........$.....
	defb 005h,0b0h,001h,0bfh,010h,0beh,006h,0bdh,00ah,0bch,001h,0bdh,009h,0beh,005h,0b0h	; 460b  ................
	defb 001h,0bfh,005h,0beh,010h,0b0h,001h,0bfh,003h,0b0h,001h,0bfh,001h,0beh,006h,0bdh	; 461b  ................
	defb 007h,0beh,001h,0b0h,001h,0b1h,018h,0b0h,001h,0b1h,010h,0b2h,001h,0b1h,001h,0bfh	; 462b  ................
	defb 018h,0b0h,001h,0bfh,011h,0beh,005h,0bdh,00dh,0bch,001h,0bdh,00bh,0beh,001h,0b0h	; 463b  ................
	defb 001h,0b1h,01bh,0b0h,001h,0bfh,004h,0b0h,001h,0bfh,016h,0b0h,001h,0bfh,007h,0beh	; 464b  ................
	defb 00eh,0b0h,001h,0bfh,003h,0b0h,001h,0bfh,004h,0beh,057h,0b0h,001h,0c0h,001h,0d0h	; 465b  ..........W.....
	defb 003h,0e0h,00fh,0f0h,001h,0f1h,008h,0f2h,001h,0f1h,001h,0ffh,002h,0f0h,001h,0f1h	; 466b  ................
	defb 005h,0f2h,001h,0f1h,006h,0f0h,001h,0f1h,003h,0f0h,001h,0f1h,01ch,0f2h,001h,0f1h	; 467b  ................
	defb 001h,0ffh,010h,0f0h,001h,0ffh,003h,0feh,001h,0f0h,001h,0f1h,002h,0f0h,001h,0ffh	; 468b  ................
	defb 007h,0feh,007h,0f0h,001h,0f1h,003h,0f0h,001h,0f1h,011h,0f2h,001h,0f1h,005h,0f0h	; 469b  ................
	defb 001h,0f1h,003h,0f0h,001h,0f1h,004h,0f2h,001h,0f1h,001h,0ffh,027h,0f0h,0ffh,0c0h	; 46ab  ............'...

; ----------------------------------------------------------------------
; DATOS figuras_de_los_corredores: Con su mascara, 24 filas
;   0x46bb..0x51bb  (2816 bytes)
DATA_figuras_de_los_corredores:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 46bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 46cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 46db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 46eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 46fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,08fh,000h,0ffh,000h,0ffh,000h	; 470b  ................
	defb 0fch,001h,007h,070h,03fh,000h,0ffh,000h,0f8h,003h,002h,0a8h,003h,0c0h,0ffh,000h	; 471b  ...p?...........
	defb 0fch,001h,000h,00dh,001h,06ch,0ffh,000h,080h,002h,000h,0c9h,000h,086h,007h,000h	; 472b  .....l..........
	defb 000h,030h,000h,006h,000h,050h,001h,0d8h,000h,082h,000h,0e7h,000h,08ah,000h,002h	; 473b  .0...P..........
	defb 000h,045h,000h,0f7h,000h,0c5h,000h,061h,080h,015h,000h,053h,000h,0a5h,000h,082h	; 474b  .E.....a...S....
	defb 0e0h,002h,000h,0e5h,000h,068h,001h,068h,0fdh,000h,000h,01bh,000h,0b6h,007h,000h	; 475b  .....h.h........
	defb 0ffh,000h,0e0h,000h,009h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 476b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 477b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 478b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 479b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47ab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47fb  ................
	defb 0feh,000h,01fh,000h,0ffh,000h,0ffh,000h,0fch,001h,00fh,060h,0ffh,000h,0ffh,000h	; 480b  ...........`....
	defb 0f8h,002h,000h,0b0h,06ch,000h,007h,000h,0f8h,000h,000h,00eh,000h,092h,003h,0e8h	; 481b  ....l...........
	defb 0f0h,005h,000h,0dfh,000h,045h,000h,000h,0e0h,00bh,000h,0e5h,000h,065h,000h,07fh	; 482b  .....E.......e..
	defb 000h,00ah,000h,0afh,000h,065h,000h,000h,000h,0f5h,000h,0dfh,000h,048h,003h,0e8h	; 483b  .....e.......H..
	defb 000h,000h,000h,00fh,000h,016h,007h,000h,0f8h,002h,000h,014h,001h,06ch,0ffh,000h	; 484b  .............l..
	defb 0f8h,003h,000h,059h,003h,080h,0ffh,000h,0fch,001h,006h,070h,07fh,000h,0ffh,000h	; 485b  ...Y.......p....
	defb 0feh,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 486b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 487b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 488b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 489b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48ab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48fb  ................
	defb 0ffh,000h,00fh,000h,0ffh,000h,0ffh,000h,0feh,000h,003h,0b0h,01fh,000h,0ffh,000h	; 490b  ................
	defb 0fch,001h,000h,0ach,001h,0e0h,0ffh,000h,0fch,000h,000h,00ah,000h,044h,007h,000h	; 491b  .............D..
	defb 0f8h,002h,000h,0e7h,000h,088h,003h,0e8h,000h,005h,000h,057h,000h,0a5h,000h,000h	; 492b  ...........W....
	defb 000h,0a5h,000h,0f2h,000h,0a5h,000h,05bh,000h,002h,000h,0e7h,000h,0a5h,000h,000h	; 493b  .......[........
	defb 0fch,000h,000h,007h,000h,088h,003h,0e8h,0fch,001h,000h,00ah,000h,044h,007h,000h	; 494b  .............D..
	defb 0fch,001h,000h,0ach,003h,0e0h,0ffh,000h,0feh,000h,003h,0b0h,01fh,000h,0ffh,000h	; 495b  ................
	defb 0ffh,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 496b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 497b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 498b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 499b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49ab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49fb  ................
	defb 0feh,000h,00fh,000h,0ffh,000h,0ffh,000h,0fch,001h,006h,070h,07fh,000h,0ffh,000h	; 4a0b  ...........p....
	defb 0f8h,003h,000h,059h,003h,080h,0ffh,000h,0f8h,002h,000h,014h,001h,06ch,0ffh,000h	; 4a1b  ...Y.........l..
	defb 000h,000h,000h,00fh,000h,016h,007h,000h,000h,0f5h,000h,0dfh,000h,048h,003h,0e8h	; 4a2b  .............H..
	defb 000h,00ah,000h,0afh,000h,065h,000h,000h,0e0h,00bh,000h,0e5h,000h,065h,000h,07fh	; 4a3b  .....e.......e..
	defb 0f0h,005h,000h,0dfh,000h,045h,000h,000h,0f8h,000h,000h,00eh,000h,092h,003h,0e8h	; 4a4b  .....E..........
	defb 0f8h,002h,000h,0b0h,06ch,000h,007h,000h,0fch,001h,00fh,060h,0ffh,000h,0ffh,000h	; 4a5b  ....l......`....
	defb 0feh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a6b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a8b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4aab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4abb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4acb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4adb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4aeb  ................
	defb 0ffh,000h,0e7h,000h,0ffh,000h,0ffh,000h,0e1h,000h,000h,018h,0ffh,000h,0ffh,000h	; 4afb  ................
	defb 080h,032h,000h,0e3h,07fh,000h,0ffh,000h,000h,085h,000h,055h,01fh,080h,0ffh,000h	; 4b0b  .2.........U....
	defb 000h,005h,000h,0f3h,007h,060h,0ffh,000h,000h,042h,000h,0e7h,000h,0a8h,0ffh,000h	; 4b1b  .....`...B......
	defb 080h,018h,000h,007h,000h,0c5h,01fh,000h,0e0h,002h,000h,0ceh,000h,085h,007h,060h	; 4b2b  ...............`
	defb 0fch,001h,000h,009h,000h,05ah,001h,088h,0f8h,003h,000h,0adh,000h,080h,000h,062h	; 4b3b  .....Z.........b
	defb 0fch,001h,000h,070h,000h,066h,000h,000h,0feh,000h,00eh,000h,000h,0cch,000h,082h	; 4b4b  ...p.f..........
	defb 0ffh,000h,0ffh,000h,033h,000h,001h,038h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,000h	; 4b5b  ....3..8........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4b6b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4b7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4b8b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4b9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4bab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4bbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4bcb  ................
	defb 0f1h,004h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,002h,0ffh,000h,0ffh,000h,0ffh,000h	; 4bdb  ................
	defb 0fch,001h,067h,000h,0ffh,000h,0ffh,000h,0feh,000h,003h,098h,0ffh,000h,0ffh,000h	; 4beb  ..g.............
	defb 0ffh,000h,001h,068h,0ffh,000h,0ffh,000h,0feh,000h,000h,092h,0ffh,000h,0ffh,000h	; 4bfb  ...h............
	defb 0feh,000h,000h,0abh,07fh,000h,0ffh,000h,0fch,001h,000h,075h,03fh,000h,0ffh,000h	; 4c0b  ...........u?...
	defb 0f8h,003h,000h,03ch,01fh,040h,0ffh,000h,0fch,001h,040h,01bh,00fh,0a0h,0ffh,000h	; 4c1b  ...<.@....@.....
	defb 0feh,000h,000h,0a3h,00fh,0c0h,0ffh,000h,0feh,000h,000h,0ddh,007h,090h,0ffh,000h	; 4c2b  ................
	defb 0ffh,000h,000h,06fh,007h,040h,0ffh,000h,0ffh,000h,090h,002h,007h,0d0h,0ffh,000h	; 4c3b  ...o.@..........
	defb 0ffh,000h,0f0h,005h,007h,010h,0ffh,000h,0ffh,000h,0f0h,004h,003h,0e0h,0ffh,000h	; 4c4b  ................
	defb 0ffh,000h,0f8h,003h,001h,00ch,0ffh,000h,0ffh,000h,0fch,000h,000h,09ah,0ffh,000h	; 4c5b  ................
	defb 0ffh,000h,0feh,000h,000h,0d5h,07fh,000h,0ffh,000h,0ffh,000h,020h,00ah,07fh,000h	; 4c6b  ............ ...
	defb 0ffh,000h,0ffh,000h,0f0h,004h,03fh,080h,0ffh,000h,0ffh,000h,0f8h,001h,03fh,000h	; 4c7b  ......?.......?.
	defb 0ffh,000h,0ffh,000h,0feh,000h,01fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,08fh,020h	; 4c8b  .......@....... 
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0dfh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4c9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4cab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4cbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ccb  ................
	defb 0fbh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f1h,004h,0ffh,000h,0ffh,000h,0ffh,000h	; 4cdb  ................
	defb 0f8h,000h,0fbh,000h,0ffh,000h,0ffh,000h,0fch,001h,071h,004h,0ffh,000h,0ffh,000h	; 4ceb  ..........q.....
	defb 0feh,000h,000h,00ch,0ffh,000h,0ffh,000h,0ffh,000h,000h,033h,07fh,000h,0ffh,000h	; 4cfb  ...........3....
	defb 0ffh,000h,000h,048h,03fh,080h,0ffh,000h,0ffh,000h,000h,05dh,03fh,080h,0ffh,000h	; 4d0b  ...H?......]?...
	defb 0feh,000h,000h,0b6h,03fh,000h,0ffh,000h,0fch,001h,000h,09ah,03fh,080h,0ffh,000h	; 4d1b  ....?.......?...
	defb 0feh,000h,000h,04dh,017h,0c0h,0ffh,000h,0ffh,000h,000h,052h,003h,0e8h,0ffh,000h	; 4d2b  ...M.......R....
	defb 0ffh,000h,080h,037h,001h,0d4h,0ffh,000h,0ffh,000h,0c0h,003h,003h,0a8h,0ffh,000h	; 4d3b  ...7............
	defb 0ffh,000h,0fch,001h,003h,048h,0ffh,000h,0ffh,000h,0f8h,002h,001h,090h,0ffh,000h	; 4d4b  .....H..........
	defb 0ffh,000h,0fch,001h,000h,066h,0ffh,000h,0ffh,000h,0feh,000h,000h,00dh,07fh,000h	; 4d5b  .....f..........
	defb 0ffh,000h,0ffh,000h,0f0h,00ah,03fh,080h,0ffh,000h,0ffh,000h,0f0h,004h,03fh,000h	; 4d6b  ......?.......?.
	defb 0ffh,000h,0ffh,000h,0f8h,002h,01fh,040h,0ffh,000h,0ffh,000h,0fch,000h,01fh,080h	; 4d7b  .......@........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,010h	; 4d8b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4d9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4dab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4dbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4dcb  ................
	defb 0f7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0f7h,000h,0ffh,000h,0ffh,000h	; 4ddb  ................
	defb 0f1h,004h,0e3h,008h,0ffh,000h,0ffh,000h,0f8h,002h,080h,01ch,0ffh,000h,0ffh,000h	; 4deb  ................
	defb 0fch,001h,000h,063h,07fh,000h,0ffh,000h,0feh,000h,004h,091h,03fh,080h,0ffh,000h	; 4dfb  ...c........?...
	defb 0feh,000h,000h,0bah,03fh,080h,0ffh,000h,0fch,001h,000h,05dh,07fh,000h,0ffh,000h	; 4e0b  ....?......]....
	defb 0fch,001h,000h,0adh,00fh,080h,0ffh,000h,0feh,000h,000h,019h,007h,0b0h,0ffh,000h	; 4e1b  ................
	defb 0ffh,000h,000h,066h,003h,0c8h,0ffh,000h,0ffh,000h,080h,037h,001h,0a8h,0ffh,000h	; 4e2b  ...f.......7....
	defb 0ffh,000h,0c0h,007h,000h,056h,0ffh,000h,0ffh,000h,0e0h,00ah,000h,0d2h,0ffh,000h	; 4e3b  .....V..........
	defb 0ffh,000h,0f0h,004h,001h,010h,0ffh,000h,0ffh,000h,0f8h,001h,000h,066h,0ffh,000h	; 4e4b  .............f..
	defb 0ffh,000h,0feh,000h,000h,00dh,07fh,000h,0ffh,000h,0ffh,000h,0e0h,00ah,03fh,080h	; 4e5b  ..............?.
	defb 0ffh,000h,0ffh,000h,0f0h,005h,03fh,000h,0ffh,000h,0ffh,000h,0f8h,002h,01fh,040h	; 4e6b  ......?........@
	defb 0ffh,000h,0ffh,000h,0fch,000h,01fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,020h	; 4e7b  ............... 
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0c7h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,000h	; 4e8b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4eab  ................
	defb 0ffh,000h,0e3h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0c1h,004h,0ffh,000h,0ffh,000h	; 4ebb  ................
	defb 0ffh,000h,0c1h,020h,0ffh,000h,0ffh,000h,0ffh,000h,080h,022h,0ffh,000h,0ffh,000h	; 4ecb  ... ......."....
	defb 0ffh,000h,080h,002h,0ffh,000h,0ffh,000h,0ffh,000h,080h,018h,0bfh,000h,0ffh,000h	; 4edb  ................
	defb 0ffh,000h,080h,025h,01fh,040h,0ffh,000h,0ffh,000h,0c0h,018h,00fh,0e0h,0ffh,000h	; 4eeb  ...%.@..........
	defb 0ffh,000h,080h,02dh,00fh,040h,0ffh,000h,0ffh,000h,080h,03dh,00fh,020h,0ffh,000h	; 4efb  ...-.@.....=. ..
	defb 0ffh,000h,080h,02ch,00fh,060h,0ffh,000h,0ffh,000h,000h,058h,00fh,020h,0ffh,000h	; 4f0b  ...,.`.....X. ..
	defb 0ffh,000h,000h,041h,01fh,0c0h,0ffh,000h,0ffh,000h,080h,017h,01fh,040h,0ffh,000h	; 4f1b  ...A.........@..
	defb 0ffh,000h,080h,02fh,01fh,000h,0ffh,000h,0ffh,000h,080h,03eh,00fh,0c0h,0ffh,000h	; 4f2b  .../.......>....
	defb 0ffh,000h,0c0h,017h,007h,050h,0ffh,000h,0ffh,000h,0e0h,00ah,007h,0b0h,0ffh,000h	; 4f3b  .....P..........
	defb 0ffh,000h,0e0h,00ch,00fh,020h,0ffh,000h,0ffh,000h,0f0h,000h,00fh,080h,0ffh,000h	; 4f4b  ..... ..........
	defb 0ffh,000h,0f0h,004h,007h,090h,0ffh,000h,0ffh,000h,0f8h,003h,007h,030h,0ffh,000h	; 4f5b  .............0..
	defb 0ffh,000h,0f8h,000h,00fh,0a0h,0ffh,000h,0ffh,000h,0f8h,003h,00fh,000h,0ffh,000h	; 4f6b  ................
	defb 0ffh,000h,0fch,000h,007h,090h,0ffh,000h,0ffh,000h,0fch,001h,007h,040h,0ffh,000h	; 4f7b  .............@..
	defb 0ffh,000h,0fch,001h,007h,048h,0ffh,000h,0ffh,000h,0feh,000h,003h,008h,0ffh,000h	; 4f8b  .....H..........
	defb 0ffh,000h,0feh,000h,003h,088h,0ffh,000h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 4f9b  ................
	defb 0ffh,000h,0ffh,000h,007h,050h,0ffh,000h,0ffh,000h,0ffh,000h,08fh,000h,0ffh,000h	; 4fab  .....P..........
	defb 0ffh,000h,0fch,001h,07fh,000h,0ffh,000h,0ffh,000h,0fch,001h,07fh,000h,0ffh,000h	; 4fbb  ................
	defb 0ffh,000h,0fch,001h,07fh,000h,0ffh,000h,0ffh,000h,0fch,001h,03fh,000h,0ffh,000h	; 4fcb  ............?...
	defb 0ffh,000h,0fch,000h,01fh,0c0h,0ffh,000h,0ffh,000h,0f0h,001h,007h,020h,0ffh,000h	; 4fdb  ............. ..
	defb 0ffh,000h,0e0h,00ch,003h,0c8h,0ffh,000h,0ffh,000h,0c0h,019h,001h,064h,0ffh,000h	; 4feb  .............d..
	defb 0ffh,000h,0c0h,001h,001h,0e8h,0ffh,000h,0ffh,000h,0c0h,019h,001h,064h,0ffh,000h	; 4ffb  .............d..
	defb 0ffh,000h,0c0h,010h,001h,0cch,0ffh,000h,0ffh,000h,0c0h,01dh,003h,028h,0ffh,000h	; 500b  .............(..
	defb 0ffh,000h,0e0h,00bh,007h,0b0h,0ffh,000h,0ffh,000h,0f0h,007h,007h,0f0h,0ffh,000h	; 501b  ................
	defb 0ffh,000h,0f0h,003h,007h,0b0h,0ffh,000h,0ffh,000h,0e0h,00bh,007h,0e0h,0ffh,000h	; 502b  ................
	defb 0ffh,000h,0e0h,008h,007h,010h,0ffh,000h,0ffh,000h,0f0h,005h,00fh,0e0h,0ffh,000h	; 503b  ................
	defb 0ffh,000h,0f0h,004h,00fh,0c0h,0ffh,000h,0ffh,000h,0f0h,002h,007h,010h,0ffh,000h	; 504b  ................
	defb 0ffh,000h,0f0h,005h,00fh,000h,0ffh,000h,0ffh,000h,0f0h,006h,00fh,0e0h,0ffh,000h	; 505b  ................
	defb 0ffh,000h,0f8h,002h,007h,010h,0ffh,000h,0ffh,000h,0fch,000h,007h,0e0h,0ffh,000h	; 506b  ................
	defb 0ffh,000h,0fch,001h,007h,010h,0ffh,000h,0ffh,000h,0fch,001h,007h,050h,0ffh,000h	; 507b  .............P..
	defb 0ffh,000h,0fch,001h,007h,050h,0ffh,000h,0ffh,000h,0fch,000h,007h,040h,0ffh,000h	; 508b  .....P.......@..
	defb 0ffh,000h,0fch,001h,007h,050h,0ffh,000h,0ffh,000h,0feh,000h,00fh,040h,0ffh,000h	; 509b  .....P.......@..
	defb 0ffh,000h,0ffh,000h,01fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,040h,0ffh,000h	; 50ab  .....@.......@..
	defb 0ffh,000h,0feh,000h,03fh,080h,0ffh,000h,0ffh,000h,0feh,000h,03fh,000h,0ffh,000h	; 50bb  ....?.......?...
	defb 0ffh,000h,0feh,000h,03fh,080h,0ffh,000h,0ffh,000h,0feh,000h,03fh,000h,0ffh,000h	; 50cb  ....?.......?...
	defb 0ffh,000h,0feh,000h,03fh,000h,0ffh,000h,0ffh,000h,0fch,001h,03fh,080h,0ffh,000h	; 50db  ....?.......?...
	defb 0ffh,000h,0f0h,002h,007h,040h,0ffh,000h,0ffh,000h,0e0h,009h,003h,098h,0ffh,000h	; 50eb  .....@..........
	defb 0ffh,000h,0c0h,01ah,001h,0cch,0ffh,000h,0ffh,000h,0c0h,003h,001h,0c0h,0ffh,000h	; 50fb  ................
	defb 0ffh,000h,0c0h,01ah,001h,0cch,0ffh,000h,0ffh,000h,0c0h,011h,001h,084h,0ffh,000h	; 510b  ................
	defb 0ffh,000h,0e0h,00ch,003h,018h,0ffh,000h,0ffh,000h,0e0h,00bh,003h,068h,0ffh,000h	; 511b  .............h..
	defb 0ffh,000h,0f0h,007h,007h,0f0h,0ffh,000h,0ffh,000h,0f0h,003h,007h,060h,0ffh,000h	; 512b  .............`..
	defb 0ffh,000h,0e0h,00bh,003h,0e8h,0ffh,000h,0ffh,000h,0e0h,00ch,003h,018h,0ffh,000h	; 513b  ................
	defb 0ffh,000h,0e0h,009h,003h,0c8h,0ffh,000h,0ffh,000h,0f0h,000h,007h,000h,0ffh,000h	; 514b  ................
	defb 0ffh,000h,0f0h,002h,007h,020h,0ffh,000h,0ffh,000h,0f0h,005h,007h,0d0h,0ffh,000h	; 515b  ..... ..........
	defb 0ffh,000h,0f0h,000h,00fh,000h,0ffh,000h,0ffh,000h,0f8h,001h,00fh,0c0h,0ffh,000h	; 516b  ................
	defb 0ffh,000h,0f8h,002h,00fh,020h,0ffh,000h,0ffh,000h,0f8h,002h,00fh,0a0h,0ffh,000h	; 517b  ..... ..........
	defb 0ffh,000h,0f8h,002h,00fh,020h,0ffh,000h,0ffh,000h,0f8h,000h,00fh,080h,0ffh,000h	; 518b  ..... ..........
	defb 0ffh,000h,0f8h,002h,00fh,0a0h,0ffh,000h,0ffh,000h,0fch,000h,01fh,000h,0ffh,000h	; 519b  ................
	defb 0ffh,000h,0feh,000h,03fh,080h,0ffh,000h,0ffh,000h,0feh,000h,03fh,080h,0ffh,000h	; 51ab  ....?.......?...

; ----------------------------------------------------------------------
; DATOS bloques_del_decorado: Puntos y colores: 140 bytes cada uno
;   0x51bb..0x79ab  (10224 bytes)
DATA_bloques_del_decorado:
	defb 0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0fdh,0fbh,0ffh,0ffh	; 51bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51cb  ................
	defb 0feh,0ffh,0ffh,0f7h,0fch,0ffh,0dfh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51db  ................
	defb 0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51eb  ................
	defb 0ffh,0efh,0ffh,0bfh,0ffh,0dfh,0bfh,03fh,0ffh,0efh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh	; 51fb  .......?........
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0fdh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 520b  ................
	defb 0ffh,0ffh,0fbh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0efh,0ffh	; 521b  ................
	defb 0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0f7h,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh	; 522b  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 523b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 524b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 525b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 526b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 527b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 528b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 529b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 52ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 52bb  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 52cb  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 52db  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 52eb  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 52fb  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 530b  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 531b  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 532b  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 533b  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 534b  ........EEEE....
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 535b  ................
	defb 000h,000h,000h,000h,03eh,03eh,041h,03eh,055h,055h,03eh,055h,000h,000h,000h,000h	; 536b  ....>>A>UU>U....
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 537b  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 538b  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 539b  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 53ab  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 53bb  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 53cb  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 53db  ........EEEE....
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 53eb  ................
	defb 000h,000h,000h,000h,055h,055h,055h,050h,08ah,02ah,02ah,028h,0d5h,055h,055h,050h	; 53fb  ....UUUP.**(.UUP
	defb 080h,000h,000h,000h,0cah,0aah,0aah,0a8h,085h,045h,045h,040h,04ah,0aah,0aah,0a8h	; 540b  .........EE@J...
	defb 000h,000h,000h,000h,055h,055h,055h,050h,08ah,02ah,02ah,028h,0d5h,055h,055h,050h	; 541b  ....UUUP.**(.UUP
	defb 080h,000h,000h,000h,0cah,0aah,0aah,0a8h,085h,045h,045h,040h,04ah,0aah,0aah,0a8h	; 542b  .........EE@J...
	defb 000h,000h,000h,000h,095h,055h,055h,050h,04ah,02ah,02ah,028h,055h,055h,055h,050h	; 543b  .....UUPJ**(UUUP
	defb 040h,000h,000h,000h,04ah,0aah,0aah,0a8h,045h,045h,045h,040h,08ah,0aah,0aah,0a8h	; 544b  @...J...EEE@....
	defb 000h,000h,000h,000h,055h,055h,055h,050h,08ah,02ah,02ah,028h,0d5h,055h,055h,050h	; 545b  ....UUUP.**(.UUP
	defb 080h,000h,000h,000h,0cah,0aah,0aah,0a8h,085h,045h,045h,040h,04ah,0aah,0aah,0a8h	; 546b  .........EE@J...
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 547b  ................
	defb 000h,000h,000h,000h,055h,055h,055h,052h,02ah,02ah,02ah,029h,055h,055h,055h,053h	; 548b  ....UUUR***)UUUS
	defb 000h,000h,000h,001h,0aah,0aah,0aah,0abh,045h,045h,045h,041h,0aah,0aah,0aah,0aah	; 549b  ........EEEA....
	defb 000h,000h,000h,000h,055h,055h,055h,052h,02ah,02ah,02ah,029h,055h,055h,055h,053h	; 54ab  ....UUUR***)UUUS
	defb 000h,000h,000h,001h,0aah,0aah,0aah,0abh,045h,045h,045h,041h,0aah,0aah,0aah,0aah	; 54bb  ........EEEA....
	defb 000h,000h,000h,000h,055h,055h,055h,051h,02ah,02ah,02ah,02ah,055h,055h,055h,052h	; 54cb  ....UUUQ****UUUR
	defb 000h,000h,000h,002h,0aah,0aah,0aah,0aah,045h,045h,045h,042h,0aah,0aah,0aah,0a9h	; 54db  ........EEEB....
	defb 000h,000h,000h,000h,055h,055h,055h,052h,02ah,02ah,02ah,029h,055h,055h,055h,053h	; 54eb  ....UUUR***)UUUS
	defb 000h,000h,000h,001h,0aah,0aah,0aah,0abh,045h,045h,045h,041h,0aah,0aah,0aah,0aah	; 54fb  ........EEEA....
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 550b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 551b  ........****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 552b  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 553b  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 554b  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 555b  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 556b  ........EEEE....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 557b  ....UUUU****UUUU
	defb 000h,000h,000h,000h,055h,03eh,055h,055h,03eh,041h,03eh,03eh,000h,000h,000h,000h	; 558b  ....U>UU>A>>....
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 559b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,03fh,000h,000h,007h,06ah,000h,000h,01dh,015h	; 55ab  .......?...j....
	defb 000h,000h,078h,000h,000h,001h,062h,0aah,000h,006h,085h,045h,000h,00fh,02ah,0aah	; 55bb  ..x...b....E..*.
	defb 000h,014h,000h,000h,000h,039h,055h,055h,000h,012h,02ah,02ah,000h,0c5h,055h,055h	; 55cb  .....9UU..**..UU
	defb 001h,040h,000h,000h,003h,0aah,0aah,0aah,005h,045h,055h,045h,006h,0aah,080h,0aah	; 55db  .@.......EUE....
	defb 00ah,000h,00ch,000h,005h,055h,032h,055h,008h,02ah,041h,02ah,015h,054h,081h,055h	; 55eb  .....U2U.*A*.T.U
	defb 018h,000h,092h,000h,022h,0aah,0a5h,02ah,035h,044h,0cah,045h,022h,0a8h,074h,0aah	; 55fb  ...."..*5D.E".t.
	defb 010h,000h,000h,000h,025h,054h,005h,055h,04ah,020h,00ah,02ah,065h,050h,015h,055h	; 560b  ....%T.UJ .*eP.U
	defb 040h,000h,000h,000h,06ah,0aah,0aah,0aah,045h,045h,045h,045h,02ah,0aah,0aah,0aah	; 561b  @...j...EEEE*...
	defb 043h,007h,007h,007h,007h,007h,007h,007h,007h,007h,003h,007h,007h,007h,007h,007h	; 562b  C...............
	defb 000h,000h,000h,008h,054h,0bfh,0fdh,044h,02ah,09fh,0f9h,02ch,054h,0a0h,005h,044h	; 563b  ....T..D*..,T..D
	defb 000h,095h,04dh,00ch,0a8h,002h,0adh,024h,044h,085h,04dh,048h,0a8h,092h,0cdh,010h	; 564b  ..M....$D.MH....
	defb 000h,005h,04dh,008h,050h,092h,02dh,058h,028h,005h,04dh,008h,050h,002h,0adh,050h	; 565b  ..M.P.-X(.M.P..P
	defb 000h,080h,005h,030h,0a0h,017h,0f9h,030h,040h,0aah,0bdh,060h,0a0h,000h,000h,0a0h	; 566b  ...0...0@..`....
	defb 000h,000h,000h,040h,040h,000h,011h,040h,000h,000h,02bh,080h,040h,001h,055h,000h	; 567b  ...@@..@..+.@.U.
	defb 000h,000h,006h,000h,0a8h,08ah,090h,000h,045h,045h,038h,000h,0aah,0a8h,050h,000h	; 568b  ........EE8...P.
	defb 000h,001h,0e0h,000h,055h,044h,0c0h,000h,02ah,00eh,000h,000h,054h,05ch,000h,000h	; 569b  ....UD..*...T\..
	defb 001h,070h,000h,000h,0adh,0c0h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h	; 56ab  .p..............
	defb 007h,006h,006h,007h,007h,006h,006h,007h,007h,007h,007h,007h,007h,007h,007h,043h	; 56bb  ...............C
	defb 080h,000h,000h,000h,040h,000h,000h,000h,0e0h,000h,000h,000h,050h,000h,000h,000h	; 56cb  ....@.......P...
	defb 038h,000h,000h,000h,094h,000h,000h,000h,04eh,000h,000h,000h,0a5h,000h,000h,000h	; 56db  8.......N.......
	defb 003h,000h,000h,000h,054h,040h,000h,000h,02ah,0a0h,000h,000h,055h,070h,000h,000h	; 56eb  ....T@..*...Up..
	defb 000h,028h,000h,000h,0aah,09ch,000h,000h,045h,04ah,000h,000h,0aah,0a5h,000h,000h	; 56fb  .(......EJ......
	defb 000h,002h,000h,000h,055h,054h,0c0h,000h,02ah,02ah,0a0h,000h,055h,055h,070h,000h	; 570b  ....UT..**..UUp.
	defb 000h,000h,028h,000h,0aah,0aah,094h,000h,045h,045h,04ah,000h,0aah,0aah,0a6h,000h	; 571b  ..(.....EEJ.....
	defb 000h,000h,000h,080h,055h,055h,055h,040h,02ah,02ah,02ah,0e0h,055h,055h,055h,050h	; 572b  ....UUU@***.UUUP
	defb 000h,000h,000h,028h,0aah,0aah,0aah,09ch,045h,045h,045h,04ah,0aah,0aah,0aah,0b6h	; 573b  ...(....EEEJ....
	defb 007h,046h,046h,046h,007h,007h,046h,046h,007h,007h,007h,046h,007h,007h,007h,007h	; 574b  .FFF..FF...F....
	defb 000h,000h,000h,005h,055h,055h,055h,04eh,02ah,02ah,02ah,014h,055h,055h,055h,028h	; 575b  ....UUUN***.UUU(
	defb 000h,000h,000h,070h,0aah,0aah,0aah,0a0h,045h,045h,045h,0c0h,0aah,0aah,0aah,080h	; 576b  ...p....EEE.....
	defb 000h,000h,003h,000h,055h,055h,048h,000h,02ah,02ah,014h,000h,055h,055h,028h,000h	; 577b  ....UUH.**..UU(.
	defb 000h,000h,070h,000h,0aah,0aah,0a0h,000h,045h,045h,040h,000h,0aah,0aah,080h,000h	; 578b  ..p.....EE@.....
	defb 000h,007h,000h,000h,055h,042h,000h,000h,02ah,018h,000h,000h,055h,028h,000h,000h	; 579b  ....UB..*...U(..
	defb 000h,050h,000h,000h,0aah,0e0h,000h,000h,045h,040h,000h,000h,0abh,080h,000h,000h	; 57ab  .P......E@......
	defb 001h,000h,000h,000h,04ch,000h,000h,000h,014h,000h,000h,000h,038h,000h,000h,000h	; 57bb  ....L.......8...
	defb 050h,000h,000h,000h,0e0h,000h,000h,000h,040h,000h,000h,000h,080h,000h,000h,000h	; 57cb  P.......@.......
	defb 007h,007h,007h,007h,007h,007h,007h,046h,007h,007h,046h,046h,007h,046h,046h,046h	; 57db  .......F..FF.FFF
	defb 000h,000h,000h,000h,015h,055h,055h,055h,038h,0a8h,0a8h,0aah,015h,055h,055h,055h	; 57eb  .....UUU8....UUU
	defb 00eh,000h,000h,000h,007h,02ah,0aah,0aah,002h,085h,045h,045h,001h,08ah,0aah,0aah	; 57fb  .....*....EE....
	defb 000h,020h,000h,000h,000h,055h,055h,055h,000h,038h,0a8h,0aah,000h,01dh,055h,055h	; 580b  . ...UUU.8....UU
	defb 000h,00ah,000h,000h,000h,007h,02ah,0aah,000h,002h,085h,045h,000h,001h,08ah,0aah	; 581b  ......*....E....
	defb 000h,000h,020h,000h,000h,000h,055h,055h,000h,000h,038h,0aah,000h,000h,015h,055h	; 582b  .. ...UU..8....U
	defb 000h,000h,00ah,000h,000h,000h,007h,02ah,000h,000h,002h,085h,000h,000h,001h,08ah	; 583b  .......*........
	defb 000h,000h,000h,020h,000h,000h,000h,055h,000h,000h,000h,02ah,000h,000h,000h,01dh	; 584b  ... ...U...*....
	defb 000h,000h,000h,00ah,000h,000h,000h,007h,000h,000h,000h,002h,000h,000h,000h,000h	; 585b  ................
	defb 007h,007h,007h,007h,046h,007h,007h,007h,046h,046h,007h,007h,046h,046h,046h,007h	; 586b  ....F...FF..FFF.
	defb 000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,005h,000h,000h,000h,00eh	; 587b  ................
	defb 000h,000h,000h,014h,000h,000h,000h,03ah,000h,000h,000h,055h,000h,000h,000h,02ah	; 588b  .......:...U...*
	defb 000h,000h,001h,080h,000h,000h,002h,095h,000h,000h,005h,02ah,000h,000h,00eh,055h	; 589b  ...........*...U
	defb 000h,000h,014h,000h,000h,000h,03ah,0aah,000h,000h,055h,045h,000h,000h,02ah,0aah	; 58ab  ......:...UE..*.
	defb 000h,001h,080h,000h,000h,002h,095h,055h,000h,007h,02ah,02ah,000h,00eh,055h,055h	; 58bb  .......U..**..UU
	defb 000h,014h,000h,000h,000h,02ah,0aah,0aah,000h,075h,045h,045h,000h,02ah,0aah,0aah	; 58cb  .....*...uEE.*..
	defb 001h,080h,000h,000h,002h,095h,055h,055h,007h,02ah,02ah,02ah,00ah,055h,055h,055h	; 58db  ......UU.***.UUU
	defb 014h,000h,000h,000h,03ah,0aah,0aah,0aah,055h,045h,045h,045h,02ah,0aah,0aah,0aah	; 58eb  ....:...UEEE*...
	defb 046h,046h,046h,007h,046h,046h,007h,007h,046h,007h,007h,007h,007h,007h,007h,007h	; 58fb  FFF.FF..F.......
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 590b  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 591b  ........EEEE....
	defb 000h,000h,000h,000h,055h,037h,03ch,0a8h,02ah,045h,05eh,0aah,054h,010h,04eh,088h	; 592b  ....U7<.*E^.T.N.
	defb 000h,054h,056h,02ah,0aah,040h,04ah,00ah,045h,015h,024h,0f8h,0aah,000h,000h,000h	; 593b  .TV*.@J.E.$.....
	defb 000h,000h,000h,000h,055h,050h,001h,055h,02ah,020h,00ah,02ah,055h,000h,055h,055h	; 594b  ....UP.U* .*U.UU
	defb 000h,000h,000h,000h,0a0h,000h,002h,0aah,040h,000h,001h,045h,0a0h,000h,002h,0aah	; 595b  ........@..E....
	defb 000h,000h,000h,000h,055h,055h,055h,055h,02ah,02ah,02ah,02ah,055h,055h,055h,055h	; 596b  ....UUUU****UUUU
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 597b  ........EEEE....
	defb 007h,007h,007h,007h,007h,006h,002h,006h,007h,007h,007h,007h,007h,007h,007h,007h	; 598b  ................
	defb 000h,000h,000h,000h,017h,0feh,0ffh,0e8h,029h,07fh,07fh,0d4h,00bh,0feh,0ffh,0f0h	; 599b  ........).......
	defb 011h,0dfh,0ffh,0e8h,013h,0bfh,07fh,0f8h,0d5h,0dfh,0ffh,0fbh,023h,0aah,0f5h,07dh	; 59ab  ............#..}
	defb 0a1h,08bh,075h,075h,022h,0feh,0ffh,0fdh,0a1h,065h,065h,0a5h,01fh,0ffh,0ffh,0f9h	; 59bb  ..uu"....ee.....
	defb 0a0h,000h,000h,005h,045h,090h,000h,002h,020h,000h,000h,005h,097h,0ffh,0ffh,0e9h	; 59cb  ....E... .......
	defb 008h,000h,000h,011h,092h,0b5h,0adh,049h,004h,000h,000h,029h,090h,0f7h,0efh,029h	; 59db  .......I...)...)
	defb 094h,0f7h,0efh,029h,000h,000h,000h,069h,005h,054h,0aah,029h,012h,000h,000h,069h	; 59eb  ...)...i.T.)...i
	defb 084h,0ffh,0ffh,029h,016h,0ffh,0ffh,069h,074h,0f8h,01fh,02eh,096h,0f8h,01fh,06bh	; 59fb  ...)...it......k
	defb 0b4h,0f8h,01fh,02dh,096h,0f8h,01fh,06bh,0b4h,080h,001h,02dh,096h,080h,001h,06bh	; 5a0b  ...-...k...-...k
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,002h,002h,007h,007h,017h,017h,007h	; 5a1b  ................
	defb 014h,080h,001h,02dh,0b2h,080h,001h,06bh,074h,080h,001h,02dh,0d2h,0f8h,01fh,06bh	; 5a2b  ...-...kt..-...k
	defb 090h,0f8h,01fh,029h,002h,0f8h,01fh,069h,014h,0f8h,01fh,029h,092h,0ffh,0ffh,069h	; 5a3b  ...)...i...)...i
	defb 094h,000h,000h,029h,002h,04bh,07eh,069h,091h,000h,000h,0a9h,092h,04bh,07eh,069h	; 5a4b  ...).K~i.....K~i
	defb 015h,000h,000h,0e9h,082h,04bh,07eh,069h,091h,000h,000h,0e9h,012h,025h,07ch,0e9h	; 5a5b  .....K~i.....%|.
	defb 091h,000h,001h,069h,080h,0ffh,0ffh,0e9h,091h,07fh,0ffh,0e9h,092h,03bh,0ffh,0e9h	; 5a6b  ...i.........;..
	defb 000h,051h,07fh,0e9h,012h,02ah,0abh,069h,090h,000h,000h,009h,08bh,0ffh,0ffh,0f9h	; 5a7b  .Q...*.i........
	defb 010h,000h,000h,00dh,0b2h,000h,003h,00dh,024h,000h,010h,005h,0a0h,000h,000h,005h	; 5a8b  ........$.......
	defb 01fh,0ffh,0ffh,0f8h,040h,000h,000h,002h,030h,0a5h,0dfh,09ch,006h,000h,000h,060h	; 5a9b  ....@...0......`
	defb 007h,017h,017h,007h,007h,005h,005h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5aab  ................
	defb 02ah,0b0h,000h,000h,055h,060h,000h,000h,02ah,060h,000h,000h,054h,0c0h,000h,000h	; 5abb  *...U`..*`..T...
	defb 02ah,0c0h,000h,000h,055h,080h,000h,000h,029h,080h,000h,000h,053h,000h,000h,000h	; 5acb  *...U...)...S...
	defb 02bh,000h,000h,000h,056h,000h,000h,000h,026h,000h,000h,000h,056h,000h,000h,000h	; 5adb  +...V...&...V...
	defb 02ch,000h,000h,000h,04ch,000h,000h,000h,02ch,000h,000h,000h,058h,000h,000h,000h	; 5aeb  ,...L...,...X...
	defb 018h,000h,000h,000h,058h,000h,000h,000h,030h,000h,000h,000h,030h,000h,000h,000h	; 5afb  ....X...0...0...
	defb 030h,000h,000h,000h,030h,000h,000h,000h,060h,000h,000h,000h,060h,000h,000h,000h	; 5b0b  0...0...`...`...
	defb 060h,000h,000h,000h,060h,000h,000h,000h,040h,000h,000h,000h,040h,000h,000h,000h	; 5b1b  `...`...@...@...
	defb 040h,000h,000h,000h,040h,000h,000h,000h,040h,000h,000h,000h,040h,000h,000h,000h	; 5b2b  @...@...@...@...
	defb 007h,007h,046h,046h,007h,046h,046h,046h,007h,046h,046h,046h,007h,046h,046h,046h	; 5b3b  ..FF.FFF.FFF.FFF
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b4b  ................
	defb 000h,000h,000h,000h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,000h,000h,000h,000h	; 5b5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b9b  ................
	defb 000h,000h,000h,000h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,000h,000h,000h,000h	; 5bab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5bbb  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5bcb  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,006h,000h,000h,000h,00ch	; 5bdb  ................
	defb 000h,000h,000h,018h,000h,000h,000h,030h,000h,000h,000h,060h,000h,000h,000h,0c0h	; 5beb  .......0...`....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5bfb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c0b  ................
	defb 000h,000h,000h,000h,000h,002h,000h,000h,000h,006h,000h,000h,000h,00ch,000h,000h	; 5c1b  ................
	defb 000h,018h,000h,000h,000h,030h,000h,000h,000h,060h,000h,000h,000h,0c0h,000h,000h	; 5c2b  .....0...`......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c4b  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5c5b  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,040h,000h,000h,000h,060h,000h,000h,000h,030h,000h,000h,000h	; 5c6b  ....@...`...0...
	defb 018h,000h,000h,000h,00ch,000h,000h,000h,006h,000h,000h,000h,003h,000h,000h,000h	; 5c7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c9b  ................
	defb 000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,060h,000h,000h,000h,030h,000h	; 5cab  ......@...`...0.
	defb 000h,000h,018h,000h,000h,000h,00ch,000h,000h,000h,006h,000h,000h,000h,003h,000h	; 5cbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ccb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5cdb  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5ceb  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h	; 5cfb  ................
	defb 007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h	; 5d0b  ................
	defb 007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h	; 5d1b  ................
	defb 007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h	; 5d2b  ................
	defb 007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h	; 5d3b  ................
	defb 007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h	; 5d4b  ................
	defb 007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h	; 5d5b  ................
	defb 007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,000h,000h,000h,000h	; 5d6b  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5d7b  FFFFFFFFFFFFFFFF
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; 5d8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ddb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5deb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dfb  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5e0b  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 5e1b  ................
	defb 0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 5e2b  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e4b  ................
	defb 000h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 5e5b  ................
	defb 0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 5e6b  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e8b  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5e9b  FFFFFFFFFFFFFFFF
	defb 001h,0a9h,0a2h,080h,046h,0dfh,057h,060h,013h,0feh,0fbh,0d8h,02dh,0ebh,0ffh,074h	; 5eab  ....F.W`....-..t
	defb 017h,077h,05bh,0fch,02ah,0bfh,0bfh,0eah,055h,07eh,0f6h,0feh,022h,0f7h,0bfh,075h	; 5ebb  .w[.*...U~.."..u
	defb 085h,07fh,0ddh,0feh,088h,0fdh,0fah,0ddh,005h,077h,0edh,0ffh,082h,0abh,0f6h,0deh	; 5ecb  .........w......
	defb 041h,057h,0ffh,06dh,082h,0beh,0fbh,0deh,015h,05fh,0dfh,077h,080h,0abh,0afh,0bfh	; 5edb  AW.m....._.w....
	defb 081h,055h,0dfh,0eah,040h,0a3h,0ffh,0b7h,088h,015h,0feh,0feh,000h,00ah,0bbh,0edh	; 5eeb  .U..@...........
	defb 091h,001h,05dh,0deh,002h,080h,0abh,0ech,041h,001h,015h,0ffh,020h,020h,0abh,0deh	; 5efb  ..].....A...  ..
	defb 040h,000h,055h,075h,000h,010h,002h,0beh,024h,000h,045h,06ah,010h,001h,012h,0b4h	; 5f0b  @.Uu....$.Ej....
	defb 001h,020h,000h,050h,004h,000h,004h,088h,000h,082h,000h,050h,000h,035h,06ah,080h	; 5f1b  . .P.......P.5j.
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 5f2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,001h,040h,000h,000h,00bh	; 5f3b  ............@...
	defb 000h,000h,000h,001h,0a0h,000h,000h,02bh,045h,004h,011h,041h,0aah,0aah,0aah,0aah	; 5f4b  .......+E..A....
	defb 000h,000h,000h,000h,055h,055h,055h,052h,02ah,02ah,02ah,029h,055h,055h,055h,053h	; 5f5b  ....UUUR***)UUUS
	defb 000h,000h,000h,001h,0aah,0aah,0aah,0abh,045h,045h,045h,041h,000h,0aah,0aah,0aah	; 5f6b  ........EEEA....
	defb 0beh,000h,000h,000h,0a1h,055h,055h,052h,0b1h,02ah,02ah,029h,0a1h,055h,055h,053h	; 5f7b  .....UUR.**).UUS
	defb 031h,000h,000h,001h,0a9h,02ah,0aah,0abh,011h,045h,045h,041h,0aeh,0aah,0aah,0aah	; 5f8b  1....*...EEA....
	defb 000h,000h,000h,000h,001h,055h,055h,052h,000h,0aah,02ah,029h,045h,055h,055h,053h	; 5f9b  .....UUR..*)EUUS
	defb 000h,000h,000h,001h,0aah,0aah,0aah,0abh,045h,045h,045h,041h,0aah,0aah,0aah,0aah	; 5fab  ........EEEA....
	defb 007h,007h,007h,007h,007h,007h,007h,007h,003h,007h,007h,007h,007h,007h,007h,007h	; 5fbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,040h,000h,000h,000h	; 5fcb  ............@...
	defb 080h,000h,000h,000h,0c0h,000h,000h,000h,0a0h,000h,000h,010h,044h,000h,000h,000h	; 5fdb  ............D...
	defb 000h,000h,000h,054h,025h,040h,044h,082h,0cah,028h,02ah,008h,0d5h,055h,054h,092h	; 5feb  ...T%@D..(*..UT.
	defb 080h,000h,000h,08ah,0cah,0aah,0aah,090h,085h,045h,044h,082h,04ah,0aah,0a8h,074h	; 5ffb  .........ED.J..t
	defb 000h,000h,000h,000h,095h,055h,054h,000h,04ah,02ah,02ah,008h,055h,055h,055h,010h	; 600b  .....UT.J**.UUU.
	defb 040h,000h,000h,000h,04ah,0aah,0aah,0a8h,045h,045h,045h,040h,08ah,0aah,0aah,0a8h	; 601b  @...J...EEE@....
	defb 000h,000h,000h,000h,055h,055h,055h,050h,08ah,02ah,02ah,028h,0d5h,055h,055h,050h	; 602b  ....UUUP.**(.UUP
	defb 080h,000h,000h,000h,0cah,0aah,0aah,0a8h,085h,045h,045h,040h,04ah,0aah,0aah,0a8h	; 603b  .........EE@J...
	defb 007h,046h,046h,007h,007h,007h,007h,003h,007h,007h,007h,007h,007h,007h,007h,007h	; 604b  .FF.............
	defb 080h,000h,000h,000h,0afh,055h,055h,052h,09fh,02ah,02ah,029h,080h,055h,055h,053h	; 605b  .....UUR.**).UUS
	defb 0afh,000h,000h,001h,09dh,02ah,0aah,0abh,080h,045h,045h,041h,0afh,02ah,0aah,0aah	; 606b  .....*...EEA.*..
	defb 09fh,000h,000h,000h,080h,055h,055h,052h,0afh,02ah,02ah,029h,09bh,055h,055h,053h	; 607b  .....UUR.**).UUS
	defb 080h,000h,000h,001h,0afh,02ah,0aah,0abh,097h,045h,045h,041h,080h,02ah,0aah,0aah	; 608b  .....*...EEA.*..
	defb 0afh,000h,000h,000h,09bh,055h,055h,051h,080h,02ah,02ah,02ah,0afh,055h,055h,052h	; 609b  .....UUQ.***.UUR
	defb 097h,000h,000h,002h,080h,02ah,0aah,0aah,0afh,045h,045h,042h,095h,02ah,0aah,0a9h	; 60ab  .....*...EEB.*..
	defb 000h,000h,000h,000h,001h,055h,055h,052h,008h,0aah,02ah,029h,015h,055h,055h,053h	; 60bb  .....UUR..*).UUS
	defb 000h,000h,000h,001h,0aah,0aah,0aah,0abh,045h,014h,051h,041h,0a0h,000h,000h,02ah	; 60cb  ........E.QA...*
	defb 002h,007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,007h,007h,007h,007h,007h	; 60db  ................
	defb 000h,000h,000h,000h,03eh,03eh,041h,03eh,055h,055h,03eh,054h,000h,000h,000h,000h	; 60eb  ....>>A>UU>T....
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0a8h,045h,045h,045h,040h,0aah,0aah,0aah,0a0h	; 60fb  ........EEE@....
	defb 000h,000h,000h,000h,054h,0ffh,0feh,040h,02ah,080h,002h,000h,054h,095h,052h,040h	; 610b  ....T..@*...T.R@
	defb 000h,0afh,0eah,000h,0a8h,0b7h,0d2h,080h,040h,09bh,0bah,000h,0a0h,0adh,072h,080h	; 611b  ........@.....r.
	defb 000h,094h,0fah,000h,040h,08ah,072h,000h,020h,094h,0bah,000h,040h,089h,052h,000h	; 612b  ....@.r. ...@.R.
	defb 000h,090h,0aah,000h,080h,0a0h,012h,080h,040h,080h,002h,000h,080h,0ffh,0feh,080h	; 613b  ........@.......
	defb 000h,000h,000h,000h,040h,000h,001h,000h,020h,000h,002h,000h,040h,000h,015h,040h	; 614b  ....@... ...@..@
	defb 000h,000h,000h,000h,080h,002h,0aah,0a0h,040h,045h,045h,040h,0aah,0aah,0aah,0a0h	; 615b  ........@EE@....
	defb 007h,007h,007h,007h,007h,005h,005h,007h,007h,005h,005h,007h,007h,007h,007h,007h	; 616b  ................
	defb 07fh,07fh,07fh,07fh,051h,055h,051h,055h,000h,000h,000h,000h,033h,033h,033h,033h	; 617b  ....QUQU....3333
	defb 055h,051h,055h,051h,033h,033h,033h,033h,055h,055h,055h,055h,022h,022h,022h,022h	; 618b  UQUQ3333UUUU""""
	defb 011h,011h,011h,011h,033h,033h,033h,033h,055h,055h,055h,055h,033h,033h,033h,033h	; 619b  ....3333UUUU3333
	defb 015h,051h,015h,051h,033h,033h,033h,033h,015h,055h,015h,055h,022h,022h,000h,022h	; 61ab  .Q.Q3333.U.U""."
	defb 011h,011h,07fh,051h,033h,033h,041h,033h,055h,014h,001h,055h,033h,032h,051h,033h	; 61bb  ...Q33A3U..U32Q3
	defb 051h,014h,049h,011h,033h,030h,051h,023h,055h,054h,001h,055h,022h,020h,057h,002h	; 61cb  Q.I.30Q#UT.U" W.
	defb 011h,010h,000h,051h,033h,030h,002h,023h,051h,054h,005h,055h,033h,032h,013h,033h	; 61db  ...Q30.#QT.U32.3
	defb 055h,051h,055h,051h,033h,033h,033h,033h,055h,055h,055h,055h,000h,000h,000h,000h	; 61eb  UQUQ3333UUUU....
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h,002h,002h	; 61fb  ................
	defb 000h,000h,000h,000h,02bh,0ffh,0ffh,0fch,040h,000h,000h,002h,004h,0afh,0ffh,0fah	; 620b  ....+...@.......
	defb 04bh,0ffh,0ffh,0fah,016h,000h,000h,07ah,05dh,0ffh,0ffh,0bah,02ah,000h,000h,054h	; 621b  K......z]...*..T
	defb 052h,0ffh,0ffh,05ah,00ah,09fh,06bh,05ah,052h,0bfh,0fdh,05ah,04ah,09fh,0fdh,05ah	; 622b  R..Z..kZR..ZJ..Z
	defb 012h,0bfh,0ffh,05ah,04ah,09fh,0ffh,05ah,05ah,08fh,0ffh,05ah,04ah,09fh,0fdh,05ah	; 623b  ...ZJ..ZZ..ZJ..Z
	defb 05ah,0afh,0fdh,05ah,00ah,097h,0ffh,05ah,05ah,08fh,0ffh,05ah,04ah,097h,0fdh,05ah	; 624b  Z..Z...ZZ..ZJ..Z
	defb 05ah,08ah,0ffh,05ah,04ah,081h,07fh,05ah,05ah,080h,025h,05ah,000h,0ffh,0ffh,000h	; 625b  Z..ZJ..ZZ.%Z....
	defb 05eh,000h,000h,07ah,001h,0ffh,0ffh,080h,014h,000h,000h,016h,033h,011h,031h,032h	; 626b  ^..z........3.12
	defb 011h,013h,015h,016h,053h,011h,033h,032h,015h,055h,055h,054h,000h,000h,000h,000h	; 627b  ....S.32.UUT....
	defb 005h,005h,005h,005h,005h,006h,006h,005h,005h,006h,006h,005h,004h,004h,004h,004h	; 628b  ................
	defb 000h,000h,000h,000h,055h,055h,055h,055h,033h,033h,033h,033h,055h,051h,055h,051h	; 629b  ....UUUU3333UQUQ
	defb 033h,033h,033h,033h,051h,055h,055h,055h,033h,033h,033h,033h,011h,011h,011h,011h	; 62ab  3333QUUU3333....
	defb 022h,022h,022h,002h,055h,055h,055h,045h,033h,033h,033h,033h,051h,015h,051h,051h	; 62bb  """.UUUE3333Q.QQ
	defb 033h,033h,033h,033h,055h,015h,051h,055h,033h,033h,033h,033h,011h,011h,011h,011h	; 62cb  3333U.QU3333....
	defb 022h,022h,022h,022h,015h,055h,055h,055h,033h,033h,033h,033h,015h,051h,051h,055h	; 62db  """".UUU3333.QQU
	defb 033h,033h,033h,033h,055h,055h,055h,055h,033h,033h,033h,033h,011h,011h,011h,011h	; 62eb  3333UUUU3333....
	defb 022h,022h,022h,022h,055h,055h,055h,055h,033h,033h,033h,033h,055h,051h,055h,051h	; 62fb  """"UUUU3333UQUQ
	defb 033h,033h,033h,033h,000h,000h,000h,000h,051h,055h,045h,049h,07fh,07fh,07fh,07fh	; 630b  3333....QUEI....
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 631b  BBBBBBBBBBBBBBBB
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,07fh,07fh,07eh	; 632b  ...............~
	defb 055h,055h,055h,054h,000h,000h,000h,000h,07fh,07fh,07fh,07eh,000h,000h,000h,000h	; 633b  UUUT.......~....
	defb 000h,000h,000h,000h,015h,055h,055h,055h,02ah,02ah,02ah,02ah,015h,055h,055h,055h	; 634b  .....UUU****.UUU
	defb 000h,000h,000h,000h,00ah,0aah,0aah,0aah,005h,045h,045h,045h,00ah,0aah,0aah,0aah	; 635b  .........EEE....
	defb 000h,000h,000h,000h,005h,055h,055h,055h,00ah,02ah,02ah,02ah,015h,055h,055h,055h	; 636b  .....UUU.***.UUU
	defb 000h,000h,000h,000h,00ah,0aah,0aah,0aah,005h,045h,045h,045h,00ah,0aah,0aah,0aah	; 637b  .........EEE....
	defb 000h,000h,000h,000h,015h,055h,055h,055h,02ah,02ah,02ah,02ah,015h,055h,055h,055h	; 638b  .....UUU****.UUU
	defb 000h,000h,000h,000h,02ah,0aah,0aah,0aah,045h,045h,045h,045h,0aah,0aah,0aah,0aah	; 639b  ....*...EEEE....
	defb 002h,007h,002h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 63ab  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh	; 63bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,0aah,0aah,0aah,0aah,000h,000h,000h,000h	; 63cb  ....UUUU........
	defb 000h,000h,000h,000h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah	; 63db  ........UUUU....
	defb 055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah	; 63eb  UUUU....UUUU....
	defb 055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah	; 63fb  UUUU....UUUU....
	defb 055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah	; 640b  UUUU....UUUU....
	defb 055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah	; 641b  UUUU....UUUU....
	defb 055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah	; 642b  UUUU....UUUU....
	defb 047h,047h,047h,047h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 643b  GGGG............
	defb 000h,000h,000h,000h,07fh,0feh,0ffh,0feh,02fh,0efh,0ffh,0beh,055h,07fh,0fbh,0feh	; 644b  ......../...U...
	defb 000h,000h,000h,000h,07fh,0fdh,0ffh,0feh,055h,0ffh,0dfh,0deh,02ah,0abh,0fdh,0feh	; 645b  ........U...*...
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,0deh,02bh,0ffh,0feh,0feh,055h,055h,077h,0feh	; 646b  ........+...UUw.
	defb 000h,000h,000h,000h,05fh,0ffh,0bfh,0beh,02ah,0bbh,0fbh,0feh,055h,055h,055h,052h	; 647b  ...._...*...UUUR
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,045h,045h,04ah,02ah,0aah,0fbh,0beh	; 648b  .........EEJ*...
	defb 000h,000h,000h,000h,005h,055h,055h,056h,02ah,02ah,0feh,0feh,055h,07fh,0dfh,0dah	; 649b  .....UUV**..U...
	defb 000h,000h,000h,000h,002h,08ah,0bbh,0beh,055h,05fh,0f5h,0feh,02bh,0ffh,0bbh,0f6h	; 64ab  ........U_..+...
	defb 000h,000h,000h,000h,055h,057h,0fdh,0feh,02bh,0ffh,0bfh,0deh,000h,000h,000h,000h	; 64bb  ....UW..+.......
	defb 042h,042h,042h,042h,042h,042h,042h,042h,002h,002h,002h,002h,002h,002h,002h,002h	; 64cb  BBBBBBBB........
	defb 03ah,055h,055h,055h,05eh,0aah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 64db  :UUU^...:UUU^...
	defb 03ah,055h,055h,055h,05eh,0aah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 64eb  :UUU^...:UUU^...
	defb 03ah,000h,055h,055h,05eh,0ech,0aah,0aah,03ah,002h,055h,055h,05eh,0d2h,0aah,0aah	; 64fb  :.UU^...:.UU^...
	defb 03ah,000h,055h,055h,05eh,0d2h,0aah,0aah,03ah,010h,055h,055h,05eh,0d2h,0aah,0aah	; 650b  :.UU^...:.UU^...
	defb 03ah,000h,055h,055h,05eh,0c2h,0aah,0aah,03ah,010h,055h,055h,05eh,0d2h,0aah,0aah	; 651b  :.UU^...:.UU^...
	defb 03ah,000h,055h,055h,05eh,0d2h,0aah,0aah,03ah,002h,055h,055h,05eh,0ech,0aah,0aah	; 652b  :.UU^...:.UU^...
	defb 03ah,000h,055h,055h,05eh,002h,0aah,0aah,03ah,005h,055h,055h,05eh,00ah,0aah,0aah	; 653b  :.UU^...:.UU^...
	defb 03ah,055h,055h,055h,05eh,02ah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 654b  :UUU^*..:UUU^...
	defb 047h,007h,007h,007h,047h,045h,007h,007h,047h,045h,007h,007h,047h,007h,007h,007h	; 655b  G...GE..GE..G...
	defb 000h,000h,000h,000h,05fh,0ffh,0ffh,0ffh,02ah,0aah,0aah,0aah,05fh,0ffh,0ffh,0ffh	; 656b  ...._...*..._...
	defb 03fh,0ffh,0ffh,0ffh,05dh,055h,055h,055h,03ah,0aah,0aah,0aah,05eh,000h,000h,000h	; 657b  ?...]UUU:...^...
	defb 03ah,000h,000h,000h,05eh,0aah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 658b  :...^...:UUU^...
	defb 03ah,055h,055h,055h,05eh,0aah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 659b  :UUU^...:UUU^...
	defb 03ah,055h,055h,055h,05eh,0aah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 65ab  :UUU^...:UUU^...
	defb 03ah,055h,055h,055h,05eh,0aah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 65bb  :UUU^...:UUU^...
	defb 03ah,055h,055h,055h,05eh,0aah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 65cb  :UUU^...:UUU^...
	defb 03ah,055h,055h,055h,05eh,0aah,0aah,0aah,03ah,055h,055h,055h,05eh,0aah,0aah,0aah	; 65db  :UUU^...:UUU^...
	defb 047h,047h,047h,047h,047h,007h,007h,007h,047h,007h,007h,007h,047h,007h,007h,007h	; 65eb  GGGGG...G...G...
	defb 022h,022h,022h,022h,015h,055h,055h,055h,033h,033h,033h,033h,015h,051h,051h,055h	; 65fb  """".UUU3333.QQU
	defb 033h,033h,033h,033h,055h,055h,055h,055h,033h,033h,033h,033h,011h,011h,011h,011h	; 660b  3333UUUU3333....
	defb 022h,022h,022h,022h,055h,055h,055h,055h,033h,033h,033h,033h,055h,051h,055h,051h	; 661b  """"UUUU3333UQUQ
	defb 033h,033h,033h,033h,000h,000h,000h,000h,051h,055h,045h,049h,07fh,07fh,07fh,07fh	; 662b  3333....QUEI....
	defb 07fh,07fh,07fh,07fh,051h,055h,051h,055h,000h,000h,000h,000h,033h,033h,033h,033h	; 663b  ....QUQU....3333
	defb 055h,051h,055h,051h,033h,033h,033h,033h,055h,055h,055h,055h,022h,022h,022h,022h	; 664b  UQUQ3333UUUU""""
	defb 011h,011h,011h,011h,033h,033h,033h,033h,055h,055h,055h,055h,033h,033h,033h,033h	; 665b  ....3333UUUU3333
	defb 015h,051h,015h,051h,033h,033h,033h,033h,015h,055h,015h,055h,022h,022h,022h,022h	; 666b  .Q.Q3333.U.U""""
	defb 042h,042h,042h,042h,042h,042h,042h,042h,002h,002h,002h,002h,002h,002h,002h,002h	; 667b  BBBBBBBB........
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,03ch,07fh,0ffh,0ffh,05ah,07fh,0ffh,0ffh,030h	; 668b  .......<...Z...0
	defb 07fh,0ffh,0ffh,058h,07fh,0ffh,0ffh,002h,07fh,0ffh,0ffh,050h,07fh,0ffh,0ffh,020h	; 669b  ...X.......P... 
	defb 07fh,0ffh,0ffh,042h,07fh,0ffh,0ffh,022h,07fh,0ffh,0ffh,040h,07fh,0ffh,0ffh,002h	; 66ab  ...B..."...@....
	defb 07fh,0ffh,0ffh,040h,07fh,0ffh,0ffh,020h,000h,000h,000h,042h,07fh,0ffh,0ffh,02ch	; 66bb  ...@... ...B...,
	defb 07fh,0ffh,0ffh,000h,000h,000h,000h,024h,055h,055h,055h,042h,07fh,0fah,0aah,000h	; 66cb  .......$UUUB....
	defb 07fh,0ffh,0d5h,004h,07fh,0ffh,0fah,040h,07fh,0ffh,0f5h,042h,07fh,0ffh,0feh,000h	; 66db  .......@...B....
	defb 07fh,0ffh,0fdh,040h,07fh,0ffh,0feh,002h,07fh,0ffh,0ffh,042h,07fh,0ffh,0feh,020h	; 66eb  ...@.......B... 
	defb 07fh,0ffh,0ffh,040h,07fh,0ffh,0ffh,000h,07fh,0ffh,0ffh,042h,000h,000h,000h,02ch	; 66fb  ...@.......B...,
	defb 042h,047h,042h,047h,042h,047h,042h,047h,002h,007h,002h,047h,002h,007h,002h,047h	; 670b  BGBGBGBG...G...G
	defb 0fch,07fh,0d7h,000h,0fch,0ffh,07eh,03ch,0f8h,0dfh,0dbh,05ah,0fch,0ffh,0afh,03ch	; 671b  ......~<...Z...<
	defb 0f8h,0feh,0fah,05eh,0e8h,0f7h,0dfh,00ch,0f0h,0bfh,0adh,05eh,0f0h,0fdh,0dbh,02ch	; 672b  ...^.......^...,
	defb 0e0h,0fbh,0feh,05eh,0f0h,0feh,0f7h,00ch,0d0h,0ffh,05dh,056h,0e0h,0bfh,0fah,00ch	; 673b  ...^......]V....
	defb 0e0h,0ffh,0bfh,04eh,0c0h,0f7h,0edh,014h,0e0h,0ffh,0d7h,042h,0e0h,0ffh,0ffh,03ch	; 674b  ...N.......B...<
	defb 0f0h,0ffh,0aah,000h,0e0h,0eeh,0f7h,03ch,0f0h,0ffh,05dh,05eh,0f0h,0bbh,0fah,03ch	; 675b  .......<..]^...<
	defb 0e8h,0ffh,0afh,05eh,0f8h,0feh,0d5h,03ch,0fch,0dfh,0eeh,05eh,0f8h,0f7h,0bdh,03ch	; 676b  ...^...<...^...<
	defb 0fch,0ffh,06fh,05eh,0f8h,0ffh,0d7h,00ch,0f4h,07fh,0bdh,05eh,0f8h,0ffh,0d7h,02ch	; 677b  ..o^.......^...,
	defb 0fch,0efh,07fh,05ah,0fch,07eh,0f5h,004h,0fah,0ffh,0ebh,042h,0feh,0fbh,0b6h,02ch	; 678b  ...Z.~.....B...,
	defb 077h,046h,006h,047h,077h,046h,006h,047h,077h,046h,006h,047h,077h,046h,006h,047h	; 679b  wF.GwF.GwF.GwF.G
	defb 081h,008h,0c1h,01ah,000h,000h,000h,001h,020h,022h,020h,025h,002h,000h,002h,001h	; 67ab  ........ " %....
	defb 000h,004h,080h,00bh,000h,0c0h,000h,0c1h,030h,000h,030h,003h,002h,000h,002h,001h	; 67bb  ........0.0.....
	defb 000h,006h,000h,007h,020h,040h,020h,043h,000h,000h,000h,001h,086h,008h,006h,00ah	; 67cb  .... @ C........
	defb 000h,000h,000h,003h,020h,081h,020h,085h,004h,000h,004h,003h,000h,000h,000h,017h	; 67db  .... . .........
	defb 0c1h,018h,001h,00fh,000h,000h,000h,007h,020h,024h,020h,02fh,002h,000h,002h,00bh	; 67eb  ........ $ /....
	defb 080h,008h,080h,017h,000h,0c0h,000h,0c7h,030h,002h,030h,00fh,002h,000h,002h,007h	; 67fb  ........0.0.....
	defb 000h,006h,000h,005h,020h,040h,020h,043h,000h,000h,000h,003h,006h,008h,006h,009h	; 680b  .... @ C........
	defb 000h,000h,000h,003h,020h,081h,020h,083h,004h,018h,004h,001h,000h,000h,000h,001h	; 681b  .... . .........
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 682b  oooooooooooooooo
	defb 000h,000h,000h,000h,055h,054h,055h,054h,0afh,0feh,0bfh,0fah,09fh,00eh,09bh,0feh	; 683b  ....UTUT........
	defb 015h,0feh,0a5h,05eh,088h,0aah,080h,08ah,055h,054h,055h,054h,000h,000h,000h,000h	; 684b  ...^....UTUT....
	defb 010h,000h,000h,000h,000h,004h,000h,004h,081h,020h,081h,020h,000h,000h,000h,000h	; 685b  ......... . ....
	defb 008h,086h,008h,006h,000h,000h,000h,000h,040h,020h,040h,020h,004h,000h,004h,000h	; 686b  ........@ @ ....
	defb 0c1h,018h,001h,000h,000h,000h,000h,000h,020h,024h,020h,081h,002h,000h,002h,000h	; 687b  ........ $ .....
	defb 080h,008h,080h,008h,000h,0c0h,000h,000h,030h,002h,030h,040h,002h,000h,002h,006h	; 688b  ........0.0@....
	defb 000h,006h,000h,000h,020h,040h,020h,000h,000h,000h,000h,0c0h,006h,008h,006h,004h	; 689b  .... @ .........
	defb 000h,000h,000h,000h,020h,081h,020h,022h,004h,018h,004h,000h,000h,000h,000h,000h	; 68ab  .... . "........
	defb 047h,047h,047h,047h,02fh,02fh,02fh,02fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 68bb  GGGG////oooooooo
	defb 000h,000h,000h,000h,055h,054h,055h,054h,0afh,0feh,0bfh,0fah,09fh,00eh,09bh,0feh	; 68cb  ....UTUT........
	defb 015h,0feh,0a5h,05eh,088h,0aah,080h,08ah,055h,054h,055h,054h,000h,000h,000h,000h	; 68db  ...^....UTUT....
	defb 000h,000h,000h,010h,0ffh,0ffh,0feh,000h,000h,000h,002h,081h,03eh,000h,016h,000h	; 68eb  ............>...
	defb 05dh,000h,002h,008h,03eh,07fh,0c6h,000h,05dh,07fh,0c2h,040h,03eh,07fh,000h,006h	; 68fb  ]...>...]..@>...
	defb 05dh,07eh,07fh,001h,03eh,07eh,0ffh,0feh,05dh,07eh,055h,054h,03eh,07eh,0ffh,0feh	; 690b  ]~..>~..]~UT>~..
	defb 05dh,054h,000h,000h,03eh,07eh,055h,054h,05dh,07eh,0aah,0feh,03eh,07eh,055h,001h	; 691b  ]T..>~UT]~..>~U.
	defb 05dh,07fh,000h,000h,03eh,07eh,092h,000h,05dh,07fh,046h,0c0h,03eh,000h,012h,004h	; 692b  ]...>~..].F.>...
	defb 05dh,02ah,0a6h,000h,000h,000h,002h,022h,0ffh,0ffh,0feh,000h,000h,000h,000h,000h	; 693b  ]*....."........
	defb 047h,047h,047h,047h,002h,002h,002h,02fh,042h,042h,047h,047h,042h,042h,042h,06fh	; 694b  GGGG.../BBGGBBBo
	defb 000h,000h,010h,000h,004h,000h,000h,03ch,020h,081h,081h,05ah,000h,000h,000h,03ch	; 695b  .......< ..Z...<
	defb 086h,008h,008h,05eh,000h,000h,000h,00ch,020h,040h,040h,05eh,000h,006h,006h,02ch	; 696b  ...^.... @@^...,
	defb 002h,000h,000h,05eh,030h,000h,002h,00ch,000h,0c0h,0c0h,056h,000h,004h,008h,00ch	; 697b  ...^0......V....
	defb 002h,000h,000h,04eh,020h,022h,024h,014h,000h,000h,000h,042h,081h,008h,018h,03ch	; 698b  ...N "$....B...<
	defb 000h,000h,000h,000h,004h,018h,000h,03ch,020h,081h,081h,05eh,000h,000h,000h,03ch	; 699b  .......< ..^...<
	defb 006h,008h,008h,05eh,000h,000h,000h,03ch,020h,040h,040h,05eh,000h,006h,006h,03ch	; 69ab  ...^...< @@^...<
	defb 002h,000h,000h,05eh,030h,002h,000h,00ch,000h,0c0h,0c0h,05eh,080h,008h,004h,02ch	; 69bb  ...^0......^...,
	defb 002h,000h,000h,05ah,020h,024h,022h,004h,000h,000h,000h,042h,0c1h,018h,000h,02ch	; 69cb  ...Z $"....B...,
	defb 06fh,06fh,02fh,047h,06fh,06fh,02fh,047h,06fh,06fh,02fh,047h,06fh,06fh,02fh,047h	; 69db  oo/Goo/Goo/Goo/G
	defb 000h,008h,0c1h,000h,03ch,000h,000h,000h,05ah,022h,020h,081h,03ch,000h,002h,000h	; 69eb  ....<...Z" .<...
	defb 05eh,004h,080h,008h,00ch,0c0h,000h,000h,05eh,000h,030h,040h,02ch,000h,002h,006h	; 69fb  ^.......^.0@,...
	defb 05eh,006h,000h,000h,00ch,040h,020h,000h,056h,000h,000h,0c0h,00ch,008h,006h,004h	; 6a0b  ^....@ .V.......
	defb 04eh,000h,000h,000h,014h,081h,020h,022h,042h,000h,004h,000h,03ch,000h,000h,000h	; 6a1b  N..... "B...<...
	defb 000h,018h,001h,000h,03ch,000h,000h,000h,05eh,024h,020h,081h,03ch,000h,002h,000h	; 6a2b  ....<...^$ .<...
	defb 05eh,008h,080h,008h,03ch,0c0h,000h,000h,05eh,002h,030h,040h,03ch,000h,002h,006h	; 6a3b  ^...<...^.0@<...
	defb 05eh,006h,000h,000h,00ch,040h,020h,000h,05eh,000h,000h,0c0h,02ch,008h,006h,004h	; 6a4b  ^....@ .^...,...
	defb 05ah,000h,000h,000h,004h,081h,020h,022h,042h,018h,004h,000h,02ch,000h,000h,000h	; 6a5b  Z..... "B...,...
	defb 047h,06fh,06fh,06fh,047h,06fh,06fh,06fh,047h,06fh,06fh,06fh,047h,06fh,06fh,06fh	; 6a6b  GoooGoooGoooGooo
	defb 081h,008h,0c1h,000h,000h,000h,000h,000h,020h,022h,020h,081h,002h,000h,002h,000h	; 6a7b  ........ " .....
	defb 000h,004h,080h,008h,000h,0c0h,000h,000h,030h,000h,030h,040h,002h,000h,002h,006h	; 6a8b  ........0.0@....
	defb 000h,006h,000h,000h,020h,040h,020h,000h,000h,000h,000h,0c0h,086h,008h,006h,004h	; 6a9b  .... @ .........
	defb 000h,000h,000h,000h,020h,081h,020h,022h,004h,000h,004h,000h,000h,000h,000h,000h	; 6aab  .... . "........
	defb 0c1h,018h,001h,000h,000h,000h,000h,000h,020h,024h,020h,081h,002h,000h,002h,000h	; 6abb  ........ $ .....
	defb 080h,008h,080h,008h,000h,0c0h,000h,000h,030h,002h,030h,040h,002h,000h,002h,006h	; 6acb  ........0.0@....
	defb 000h,000h,000h,000h,055h,054h,055h,054h,0afh,0feh,0bfh,0fah,09fh,00eh,09bh,0feh	; 6adb  ....UTUT........
	defb 015h,0feh,0a5h,05eh,088h,0aah,080h,08ah,055h,054h,055h,054h,000h,000h,000h,000h	; 6aeb  ...^....UTUT....
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,047h,047h,047h,047h	; 6afb  ooooooooooooGGGG
	defb 000h,000h,000h,000h,03ch,054h,055h,054h,056h,0beh,0bfh,0fah,04eh,00ah,09bh,0feh	; 6b0b  ....<TUTV...N...
	defb 02ah,086h,0a5h,05eh,046h,0a2h,080h,08ah,03ch,054h,055h,054h,000h,000h,000h,000h	; 6b1b  *..^F...<TUT....
	defb 03ch,006h,000h,000h,00eh,040h,020h,000h,056h,000h,000h,0c0h,00ch,008h,006h,004h	; 6b2b  <....@ .V.......
	defb 04eh,000h,000h,000h,014h,081h,020h,022h,042h,000h,004h,000h,03ch,000h,000h,000h	; 6b3b  N..... "B...<...
	defb 000h,018h,001h,000h,03ch,000h,000h,000h,05eh,024h,020h,081h,03ch,000h,002h,000h	; 6b4b  ....<...^$ .<...
	defb 05eh,008h,080h,008h,03ch,0c0h,000h,000h,05eh,002h,030h,040h,03ch,000h,002h,006h	; 6b5b  ^...<...^.0@<...
	defb 05eh,006h,000h,000h,00ch,040h,020h,000h,05eh,000h,000h,0c0h,02ch,008h,006h,004h	; 6b6b  ^....@ .^...,...
	defb 05ah,000h,000h,000h,004h,081h,020h,022h,042h,018h,004h,000h,02ch,000h,000h,000h	; 6b7b  Z..... "B...,...
	defb 047h,047h,047h,047h,047h,02fh,02fh,02fh,047h,06fh,06fh,06fh,047h,06fh,06fh,06fh	; 6b8b  GGGGG///GoooGooo
	defb 000h,000h,000h,000h,055h,054h,055h,03ch,0afh,0feh,0bfh,05ah,09fh,00eh,09bh,00eh	; 6b9b  ....UTU<...Z....
	defb 015h,0feh,0a5h,054h,088h,0aah,080h,042h,055h,054h,055h,03ch,000h,000h,000h,000h	; 6bab  ...T...BUTU<....
	defb 000h,000h,000h,05eh,004h,000h,004h,00ch,020h,081h,020h,056h,000h,000h,000h,00ch	; 6bbb  ...^.... . V....
	defb 086h,008h,006h,04eh,000h,000h,000h,014h,020h,040h,020h,042h,000h,006h,000h,03ch	; 6bcb  ...N.... @ B...<
	defb 002h,000h,000h,000h,004h,018h,000h,03ch,020h,081h,081h,05eh,000h,000h,000h,03ch	; 6bdb  .......< ..^...<
	defb 006h,008h,008h,05eh,000h,000h,000h,03ch,020h,040h,040h,05eh,000h,006h,006h,03ch	; 6beb  ...^...< @@^...<
	defb 002h,000h,000h,05eh,030h,002h,000h,00ch,000h,0c0h,0c0h,05eh,080h,008h,004h,02ch	; 6bfb  ...^0......^...,
	defb 002h,000h,000h,05ah,020h,024h,022h,004h,000h,000h,000h,042h,0c1h,018h,000h,02ch	; 6c0b  ...Z $"....B...,
	defb 047h,047h,047h,047h,02fh,02fh,02fh,047h,06fh,06fh,02fh,047h,06fh,06fh,02fh,047h	; 6c1b  GGGG///Goo/Goo/G
	defb 081h,008h,010h,000h,000h,000h,000h,03ch,020h,022h,081h,05ah,002h,000h,000h,03ch	; 6c2b  .......< ".Z...<
	defb 000h,004h,008h,05eh,000h,0c0h,000h,00ch,030h,000h,040h,05eh,002h,000h,006h,02ch	; 6c3b  ...^....0.@^...,
	defb 000h,006h,000h,05eh,020h,040h,002h,00ch,000h,000h,0c0h,056h,086h,008h,008h,00ch	; 6c4b  ...^ @.....V....
	defb 000h,000h,000h,04eh,020h,081h,024h,014h,004h,000h,000h,042h,000h,000h,018h,03ch	; 6c5b  ...N .$....B...<
	defb 0c1h,018h,000h,000h,000h,000h,000h,03ch,020h,024h,081h,05eh,002h,000h,000h,03ch	; 6c6b  .......< $.^...<
	defb 080h,008h,008h,05eh,000h,0c0h,000h,03ch,030h,002h,040h,05eh,002h,000h,006h,03ch	; 6c7b  ...^...<0.@^...<
	defb 000h,000h,000h,000h,055h,054h,056h,02ch,0afh,0feh,0bfh,05eh,09fh,06eh,09bh,02ch	; 6c8b  ....UTV,...^.n.,
	defb 015h,0feh,0a5h,05ah,088h,0aah,083h,046h,055h,054h,056h,02ch,000h,000h,000h,000h	; 6c9b  ...Z...FUTV,....
	defb 06fh,06fh,02fh,047h,06fh,06fh,02fh,047h,06fh,06fh,02fh,047h,047h,047h,047h,047h	; 6cab  oo/Goo/Goo/GGGGG
	defb 081h,008h,0c1h,000h,000h,000h,000h,000h,020h,022h,020h,081h,002h,000h,002h,000h	; 6cbb  ........ " .....
	defb 000h,004h,080h,008h,000h,0c0h,000h,000h,030h,000h,030h,040h,002h,000h,002h,006h	; 6ccb  ........0.0@....
	defb 000h,006h,000h,000h,020h,040h,020h,000h,000h,000h,000h,0c0h,086h,008h,006h,004h	; 6cdb  .... @ .........
	defb 000h,000h,000h,000h,020h,081h,020h,022h,004h,000h,004h,000h,000h,000h,000h,000h	; 6ceb  .... . "........
	defb 0c1h,018h,001h,000h,000h,000h,000h,000h,020h,024h,020h,081h,002h,000h,002h,000h	; 6cfb  ........ $ .....
	defb 080h,008h,080h,008h,000h,0c0h,000h,000h,030h,002h,030h,040h,002h,000h,002h,006h	; 6d0b  ........0.0@....
	defb 000h,006h,000h,000h,020h,040h,020h,000h,000h,000h,000h,0c0h,006h,008h,006h,004h	; 6d1b  .... @ .........
	defb 000h,000h,000h,000h,020h,081h,020h,022h,004h,018h,004h,000h,000h,000h,000h,000h	; 6d2b  .... . "........
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 6d3b  oooooooooooooooo
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,040h,000h,000h,000h	; 6d4b  ............@...
	defb 080h,000h,000h,000h,0c0h,000h,000h,000h,0a0h,000h,000h,000h,0c4h,000h,000h,008h	; 6d5b  ................
	defb 0f0h,000h,000h,000h,0fdh,040h,010h,014h,0dah,0a8h,08ah,048h,0fdh,055h,054h,024h	; 6d6b  .....@.....H.UT$
	defb 0f7h,0aah,0aah,008h,0fbh,075h,015h,052h,0bfh,0aah,0a2h,008h,0f5h,055h,054h,014h	; 6d7b  .....u.R.....UT.
	defb 0eeh,0eah,0a8h,048h,0ffh,055h,054h,094h,0dah,0aah,0a2h,00ah,0fdh,055h,055h,024h	; 6d8b  ...H.UT......UU$
	defb 0feh,0bah,0aah,000h,0efh,055h,014h,011h,0f6h,0aah,0a8h,0a0h,0edh,0d5h,054h,010h	; 6d9b  .....U........T.
	defb 0beh,0aah,08ah,048h,0f7h,055h,054h,090h,0eah,0aah,0aah,024h,0f7h,055h,050h,010h	; 6dab  ...H.UT....$.UP.
	defb 0feh,0eah,0aah,048h,0ddh,055h,054h,012h,0feh,0a2h,028h,028h,0b4h,000h,000h,090h	; 6dbb  ...H.UT...((....
	defb 006h,046h,046h,007h,006h,006h,006h,007h,006h,006h,006h,007h,006h,006h,006h,007h	; 6dcb  .FF.............
	defb 04bh,0deh,0bfh,0ffh,025h,0efh,077h,0efh,04bh,0c7h,07fh,0feh,026h,0efh,07fh,0ffh	; 6ddb  K...%.w.K...&...
	defb 04bh,07eh,0ffh,0feh,005h,0eeh,0ffh,0bfh,0a3h,0f5h,07fh,01eh,006h,0efh,07fh,0bdh	; 6deb  K~..............
	defb 04bh,0f6h,0f7h,0feh,085h,0ffh,07fh,0fdh,04bh,0efh,07fh,0f6h,005h,0ffh,07fh,0fch	; 6dfb  K.......K.......
	defb 02bh,076h,0ffh,0fah,006h,0ffh,06fh,0fch,04bh,0efh,07fh,0fch,025h,07fh,07fh,0feh	; 6e0b  +v....o.K...%...
	defb 043h,0beh,0ffh,0fah,003h,07ch,0ffh,07ch,021h,07eh,0ffh,0fch,043h,0eeh,0ffh,0f8h	; 6e1b  C....|.|!~..C...
	defb 005h,077h,077h,0f0h,083h,0afh,06bh,0f8h,047h,077h,077h,0ech,02bh,0feh,0feh,0f8h	; 6e2b  .ww...k.Gww.+...
	defb 045h,0efh,07fh,0f0h,00bh,06fh,07fh,0f8h,086h,0f6h,0ffh,0f4h,003h,07fh,06fh,0f8h	; 6e3b  E....o........o.
	defb 085h,0efh,07fh,0fch,00bh,07fh,07fh,07eh,045h,0f6h,07fh,0fch,02bh,07eh,0ffh,0feh	; 6e4b  .......~E...+~..
	defb 004h,044h,006h,006h,004h,044h,006h,006h,004h,044h,006h,006h,004h,044h,006h,006h	; 6e5b  .D...D...D...D..
	defb 02bh,0feh,0ffh,0ffh,045h,0f6h,077h,0efh,00bh,0ffh,07fh,0ffh,085h,0efh,07fh,0ffh	; 6e6b  +...E.w.........
	defb 003h,0fbh,07fh,0bfh,084h,08eh,0ffh,0ffh,003h,077h,07eh,0ffh,047h,0e9h,07fh,0bdh	; 6e7b  .........w~.G...
	defb 02bh,0beh,0f7h,0ffh,045h,0f5h,05fh,0ffh,08bh,0afh,07fh,0f7h,025h,0f7h,05dh,0ffh	; 6e8b  +...E._.....%.].
	defb 04bh,06eh,0bfh,0ffh,021h,0feh,0edh,07bh,011h,07ch,07eh,0ffh,042h,02ah,0ffh,0ffh	; 6e9b  Kn..!..{.|~.B*..
	defb 021h,055h,06fh,0fbh,048h,023h,04fh,07fh,005h,00fh,07fh,0ffh,028h,0f6h,07fh,0ffh	; 6eab  !Uo.H#O.....(...
	defb 005h,07fh,07fh,0f3h,04bh,0efh,07bh,0fbh,085h,07fh,077h,0efh,04bh,0f6h,0feh,0ffh	; 6ebb  ....K.{...w.K...
	defb 006h,0efh,07fh,0ffh,0a3h,075h,07fh,0ffh,005h,0eeh,0ffh,0f7h,04bh,07eh,0efh,0fbh	; 6ecb  .....u......K~..
	defb 026h,0efh,07fh,0ffh,04bh,047h,07fh,07fh,025h,0efh,07fh,0fdh,04bh,05eh,0ffh,0ffh	; 6edb  &...KG..%...K^..
	defb 004h,044h,006h,006h,004h,044h,006h,006h,004h,044h,006h,006h,004h,044h,006h,006h	; 6eeb  .D...D...D...D..
	defb 0dch,044h,000h,029h,0feh,0aah,000h,090h,0b5h,011h,040h,024h,0fah,0a2h,0a8h,010h	; 6efb  .D.)......@$....
	defb 0fdh,071h,052h,048h,0deh,0aah,029h,012h,0edh,055h,050h,028h,0dbh,0aah,0a8h,090h	; 6f0b  .qRH..)..UP(....
	defb 07dh,055h,054h,000h,0fah,0aah,0a0h,014h,0b5h,055h,054h,048h,0fah,0aah,0a8h,024h	; 6f1b  }UT......UTH...$
	defb 0efh,055h,054h,008h,0f6h,0eah,02ah,052h,07fh,055h,044h,008h,0eah,0aah,0a8h,014h	; 6f2b  .UT...*R.UD.....
	defb 0ddh,0d5h,050h,048h,0feh,0aah,0a8h,094h,0b5h,055h,044h,00ah,0fah,0aah,0aah,024h	; 6f3b  ..PH.....UD....$
	defb 0fdh,075h,054h,000h,0deh,0aah,029h,011h,0edh,055h,050h,0a0h,0dbh,0aah,0a8h,010h	; 6f4b  .uT...)..UP.....
	defb 07dh,055h,014h,04ah,0eeh,0aah,0a8h,090h,0d5h,055h,054h,024h,0eeh,0aah,0a0h,010h	; 6f5b  }U.J.....UT$....
	defb 0fdh,0d5h,054h,048h,0bah,0aah,0a8h,012h,0fdh,044h,050h,028h,068h,000h,000h,090h	; 6f6b  ..TH.....DP(h...
	defb 006h,006h,006h,007h,006h,006h,006h,007h,006h,006h,006h,007h,006h,006h,006h,007h	; 6f7b  ................
	defb 0eah,0aah,0a2h,008h,0c5h,055h,055h,014h,0aah,08ah,0aah,00ah,0d1h,055h,055h,024h	; 6f8b  .....UU......UU$
	defb 0a8h,0aah,0a8h,000h,054h,045h,014h,010h,0a8h,02ah,0a0h,0a0h,040h,005h,044h,010h	; 6f9b  ....TE...*..@.D.
	defb 0a8h,082h,00ah,000h,054h,050h,014h,080h,0aah,0a2h,049h,000h,054h,044h,024h,000h	; 6fab  ....TP....I.TD$.
	defb 082h,02ah,088h,000h,051h,051h,040h,000h,0aah,02ah,000h,000h,055h,004h,000h,000h	; 6fbb  .*..QQ@..*..U...
	defb 0a8h,00ah,000h,000h,054h,090h,000h,000h,08ah,008h,000h,000h,054h,020h,000h,000h	; 6fcb  ....T.......T ..
	defb 0a8h,000h,000h,000h,040h,000h,000h,000h,0a2h,080h,000h,000h,040h,000h,000h,000h	; 6fdb  ....@.......@...
	defb 00ah,000h,000h,000h,090h,000h,000h,000h,020h,000h,000h,000h,010h,000h,000h,000h	; 6feb  ........ .......
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h	; 6ffb  @...............
	defb 006h,006h,006h,007h,006h,007h,007h,007h,006h,007h,046h,046h,007h,046h,046h,046h	; 700b  ..........FF.FFF
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0bfh,0ffh,0efh,0bfh,0feh,0ffh,077h,0dfh,0ffh,0feh,0adh	; 701b  ...........w....
	defb 0fdh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0bbh,0aah,0dfh,0ffh,0f5h,0d5h	; 702b  ................
	defb 0ffh,0feh,0ffh,0aah,0ffh,0dfh,0deh,0f5h,0ffh,0ffh,0fbh,0a2h,0ffh,0fdh,0f5h,055h	; 703b  ...............U
	defb 0ffh,0ffh,0bah,0aah,0fdh,0f7h,0f5h,055h,0ffh,0fdh,0aah,0aah,0ffh,0ffh,055h,045h	; 704b  .......U......UE
	defb 0bfh,0f6h,0aah,0aah,0ffh,0bdh,055h,055h,0ffh,0f7h,0aah,0aah,0fdh,0ffh,054h,055h	; 705b  ......UU......TU
	defb 0ffh,0bah,0a8h,08ah,0ffh,0f5h,055h,054h,0f6h,0feh,08ah,0a8h,0ffh,0efh,055h,040h	; 706b  ......UT......U@
	defb 0ffh,0dah,0aah,00ah,0fbh,0f5h,055h,055h,0ffh,05ah,0aah,020h,0b7h,0f5h,011h,011h	; 707b  ......UU.Z. ....
	defb 0feh,0aah,0a8h,020h,0ffh,055h,050h,005h,0dah,0aah,0a8h,088h,0fdh,054h,040h,054h	; 708b  ... .UP......T@T
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,007h	; 709b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,008h,000h,000h,000h,002h	; 70ab  ................
	defb 000h,000h,000h,008h,000h,000h,000h,0a4h,000h,000h,001h,009h,000h,000h,000h,050h	; 70bb  ...............P
	defb 000h,000h,008h,002h,000h,000h,005h,045h,000h,000h,008h,082h,000h,000h,000h,015h	; 70cb  .......E........
	defb 000h,000h,024h,02ah,000h,000h,050h,051h,000h,000h,029h,02ah,000h,001h,050h,015h	; 70db  ..$*..PQ..)*..P.
	defb 000h,008h,0a0h,0aah,000h,015h,054h,055h,000h,04ah,08ah,08ah,000h,011h,054h,041h	; 70eb  ......TU.J....TA
	defb 000h,024h,022h,02ah,000h,092h,045h,055h,001h,028h,00ah,02ah,000h,050h,041h,015h	; 70fb  .$"*..EU.(.*.PA.
	defb 000h,022h,0a0h,002h,001h,005h,054h,015h,002h,028h,0a2h,02ah,000h,015h,055h,015h	; 710b  ."....T..(.*..U.
	defb 004h,0aah,0aah,08bh,010h,055h,051h,055h,008h,0aah,0aah,0a3h,000h,041h,045h,057h	; 711b  .....UQU.....AEW
	defb 046h,046h,007h,007h,046h,007h,007h,006h,007h,007h,007h,006h,007h,006h,006h,006h	; 712b  FF..F...........
	defb 094h,000h,000h,03bh,009h,000h,001h,07fh,024h,000h,088h,0adh,008h,011h,055h,05fh	; 713b  ...;....$.....U_
	defb 012h,04ah,0aeh,0bfh,048h,094h,055h,07bh,014h,00ah,0aah,0b7h,009h,015h,055h,0dbh	; 714b  .J..H.U{......U.
	defb 000h,02ah,0aah,0beh,028h,005h,055h,05fh,012h,02ah,0aah,0adh,024h,015h,055h,05fh	; 715b  .*..(.U_.*..$.U_
	defb 010h,02ah,0aah,0f7h,04ah,054h,057h,06fh,010h,022h,0aah,0feh,028h,015h,055h,057h	; 716b  .*..JTWo."..(.UW
	defb 012h,00ah,0abh,0bbh,029h,015h,055h,07fh,050h,022h,0aah,0adh,024h,055h,055h,05fh	; 717b  ....).U.P"..$UU_
	defb 000h,02ah,0aeh,0bfh,088h,094h,055h,07bh,005h,00ah,0aah,0b7h,008h,015h,055h,0dbh	; 718b  .*....U{......U.
	defb 052h,028h,0aah,0beh,009h,015h,055h,077h,024h,02ah,0aah,0abh,008h,005h,055h,077h	; 719b  R(....Uw$*....Uw
	defb 012h,02ah,0abh,0bfh,048h,015h,055h,05dh,014h,00ah,022h,0bfh,009h,000h,000h,016h	; 71ab  .*..H.U]..".....
	defb 007h,006h,006h,006h,007h,006h,006h,006h,007h,006h,006h,006h,007h,006h,006h,006h	; 71bb  ................
	defb 02ah,002h,02ah,0bfh,051h,015h,055h,05bh,020h,00ah,0aah,0ffh,004h,015h,055h,07fh	; 71cb  *.*.Q.U[ .....U.
	defb 088h,088h,0afh,0edh,004h,055h,05ah,0ffh,02ah,0aah,0afh,0dfh,050h,055h,05bh,0ffh	; 71db  .....UZ.*...PU[.
	defb 002h,0aah,0f7h,0ffh,015h,051h,07fh,06fh,02ah,0aah,0afh,0ffh,051h,015h,05dh,0ffh	; 71eb  .....Q.o*...Q.].
	defb 0aah,02ah,0ffh,0bfh,055h,055h,0efh,0ffh,0aah,0aah,0bdh,0ffh,055h,055h,06fh,0fdh	; 71fb  .*..UU......UUo.
	defb 0a2h,0aah,0ffh,0ffh,055h,055h,0bfh,0ffh,0aah,0afh,0efh,0ffh,055h,05dh,0ffh,0ffh	; 720b  ....UU......U]..
	defb 0aah,0afh,0bfh,0dfh,045h,0dfh,0fbh,0ffh,0afh,07bh,0ffh,0ffh,055h,0ffh,07fh,0ffh	; 721b  ....E....{..U...
	defb 0abh,0afh,0ffh,0bdh,055h,0ddh,0fdh,0ffh,0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0dfh,0ffh	; 722b  ....U......._...
	defb 0b5h,07fh,0ffh,0bbh,0eeh,0ffh,0ffh,0f7h,0f7h,0feh,0ffh,0ffh,0bfh,0ffh,0fbh,0ffh	; 723b  ................
	defb 007h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 724b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0efh,0ffh,0bfh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh	; 725b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0bfh,0ffh,09fh,0ffh,01fh,0ffh,0bfh,0ffh,0bdh	; 726b  ................
	defb 0ffh,0ffh,0f7h,0ffh,0f7h,0efh,0dfh,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ddh,0ffh	; 727b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0edh,07bh,0ffh,0bfh,07eh,0ffh,0ffh,0ffh,0c1h,08eh	; 728b  .......{..~.....
	defb 0ffh,0ffh,016h,073h,0f7h,0ffh,02fh,03ch,0ffh,0ffh,01fh,0fch,0ffh,0f7h,02fh,0eeh	; 729b  ...s../<....../.
	defb 0ffh,0ffh,056h,0d6h,0ffh,07fh,00bh,06eh,0ebh,0ebh,014h,0eeh,080h,0d1h,08ah,076h	; 72ab  ..V....n.......v
	defb 000h,000h,006h,0beh,013h,034h,005h,06ch,005h,0eeh,082h,0f4h,04bh,07eh,081h,071h	; 72bb  .....4.l....K~.q
	defb 026h,0efh,042h,0adh,04bh,047h,021h,02ah,025h,0efh,04ch,0e4h,04bh,05eh,0e0h,011h	; 72cb  &.B.KG!*%.L.K^..
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,007h,047h,004h,044h,007h,007h	; 72db  ...........G.D..
	defb 000h,020h,000h,001h,021h,004h,020h,020h,004h,00ah,08ah,004h,051h,005h,054h,051h	; 72eb  . ..!.  ....Q.TQ
	defb 0aah,0a2h,0a2h,0aah,044h,048h,008h,045h,011h,001h,024h,010h,082h,042h,000h,082h	; 72fb  ....DH.E..$..B..
	defb 000h,020h,000h,020h,000h,008h,020h,010h,015h,014h,055h,000h,022h,0aah,0a8h,0a8h	; 730b  . . .. ...U."...
	defb 055h,051h,015h,050h,02ah,0aah,0aah,0a8h,054h,055h,055h,054h,02ah,08ah,08ah,088h	; 731b  UQ.P*...TUUT*...
	defb 015h,055h,055h,054h,02ah,0aah,0aah,0aah,055h,055h,055h,041h,02ah,0aah,0aah,0a2h	; 732b  .UUT*...UUUA*...
	defb 015h,055h,055h,054h,02ah,0bah,0aah,0bah,055h,055h,075h,051h,03ah,0abh,0aah,0aah	; 733b  .UUT*...UUuQ:...
	defb 055h,0d5h,055h,0d4h,02ah,0aah,0fah,0aah,05fh,077h,075h,077h,0fbh,0fbh,0dbh,0fbh	; 734b  U.U.*..._wuw....
	defb 075h,0bfh,06fh,0bfh,0fbh,05eh,0ffh,05eh,0dfh,0fbh,0fbh,0fbh,07eh,0ffh,0beh,0ffh	; 735b  u.o..^.^....~...
	defb 007h,007h,007h,007h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 736b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,002h	; 737b  ................
	defb 000h,000h,000h,001h,000h,000h,000h,003h,000h,000h,000h,005h,010h,000h,000h,023h	; 738b  ...............#
	defb 000h,000h,000h,00fh,028h,008h,002h,0bfh,012h,051h,015h,05bh,024h,02ah,0aah,0bfh	; 739b  ....(....Q.[$*..
	defb 010h,055h,055h,0efh,04ah,0a8h,0aeh,0dfh,010h,045h,055h,0fdh,028h,02ah,0aah,0afh	; 73ab  .UU.J....EU.(*..
	defb 012h,015h,057h,077h,029h,02ah,0aah,0ffh,050h,045h,055h,05bh,024h,0aah,0aah,0bfh	; 73bb  ..Ww)*..PEU[$...
	defb 000h,055h,05dh,07fh,088h,028h,0aah,0f7h,005h,015h,055h,06fh,008h,02ah,0abh,0b7h	; 73cb  .U]..(....Uo.*..
	defb 012h,051h,055h,07dh,009h,02ah,0aah,0efh,024h,055h,055h,057h,008h,00ah,0aah,0efh	; 73db  .QU}.*..$UUW....
	defb 012h,055h,057h,07fh,048h,02ah,0aah,0bbh,014h,014h,045h,07fh,009h,000h,000h,02dh	; 73eb  .UW.H*....E....-
	defb 007h,046h,046h,006h,007h,006h,006h,006h,007h,006h,006h,006h,007h,006h,006h,006h	; 73fb  .FF.............
	defb 068h,000h,000h,090h,0fdh,044h,050h,028h,0bah,0aah,0a8h,012h,0fdh,0d5h,054h,048h	; 740b  h....DP(......TH
	defb 0eeh,0aah,0a0h,010h,0d5h,055h,054h,024h,0eeh,0aah,0a8h,090h,07dh,055h,014h,048h	; 741b  .....UT$....}U.H
	defb 0dbh,0aah,0a8h,010h,0edh,055h,050h,0a0h,0deh,0aah,029h,010h,0fdh,075h,054h,040h	; 742b  .....UP...)..uT@
	defb 0fah,0aah,0a9h,020h,0b5h,055h,050h,088h,0feh,0aah,0a8h,010h,0ddh,0d5h,040h,080h	; 743b  ... .UP.......@.
	defb 0eah,0aah,025h,040h,07fh,055h,040h,080h,0f6h,0eah,0a5h,020h,0efh,055h,008h,080h	; 744b  ..%@.U@.... .U..
	defb 0fah,0aah,082h,040h,0b5h,055h,014h,080h,0fah,0aah,021h,000h,055h,054h,004h,000h	; 745b  ...@.U....!.UT..
	defb 0ebh,0aah,010h,080h,0d5h,055h,028h,000h,06ah,0a2h,012h,000h,0d5h,074h,048h,000h	; 746b  .....U(.j....tH.
	defb 0aah,0aah,010h,000h,055h,050h,024h,000h,0aah,0a4h,090h,000h,055h,000h,028h,000h	; 747b  ....UP$.....U.(.
	defb 006h,006h,006h,007h,006h,006h,006h,007h,006h,006h,007h,007h,006h,006h,007h,007h	; 748b  ................
	defb 0eah,021h,000h,000h,0c5h,044h,040h,000h,0aah,009h,000h,000h,0d0h,054h,080h,000h	; 749b  .!...D@......T..
	defb 0a8h,0a1h,000h,000h,054h,044h,000h,000h,0a8h,02ah,000h,000h,040h,010h,000h,000h	; 74ab  ....TD...*..@...
	defb 0a8h,0a2h,000h,000h,054h,054h,000h,000h,0aah,0a0h,000h,000h,054h,040h,000h,000h	; 74bb  ....TT......T@..
	defb 082h,028h,000h,000h,051h,050h,000h,000h,0a8h,020h,000h,000h,041h,000h,000h,000h	; 74cb  .(..QP... ..A...
	defb 084h,000h,000h,000h,048h,080h,000h,000h,082h,000h,000h,000h,010h,000h,000h,000h	; 74db  ....H...........
	defb 02ah,000h,000h,000h,044h,000h,000h,000h,020h,000h,000h,000h,040h,000h,000h,000h	; 74eb  *...D... ...@...
	defb 008h,000h,000h,000h,090h,000h,000h,000h,020h,000h,000h,000h,010h,000h,000h,000h	; 74fb  ........ .......
	defb 040h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 750b  @...............
	defb 006h,007h,007h,046h,006h,007h,046h,046h,007h,007h,046h,046h,007h,046h,046h,046h	; 751b  ...F..FF..FF.FFF
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,008h,000h,000h,000h,022h	; 752b  ..............."
	defb 000h,000h,000h,008h,000h,000h,000h,024h,000h,000h,000h,049h,000h,000h,001h,010h	; 753b  .......$...I....
	defb 000h,000h,002h,082h,000h,000h,001h,045h,000h,000h,000h,082h,000h,000h,004h,015h	; 754b  .......E........
	defb 000h,000h,009h,02ah,000h,000h,002h,051h,000h,000h,009h,02ah,000h,000h,014h,015h	; 755b  ...*...Q...*....
	defb 000h,000h,000h,0aah,000h,000h,014h,055h,000h,000h,00ah,08ah,000h,000h,054h,041h	; 756b  .......U......TA
	defb 000h,000h,022h,02ah,000h,000h,045h,055h,000h,000h,0aah,02ah,000h,000h,045h,015h	; 757b  .."*..EU...*..E.
	defb 000h,000h,008h,002h,000h,000h,054h,015h,000h,000h,022h,02ah,000h,000h,085h,015h	; 758b  ......T..."*....
	defb 000h,001h,02ah,00bh,000h,000h,090h,055h,000h,002h,022h,0a3h,000h,000h,084h,057h	; 759b  ..*....U.."....W
	defb 046h,046h,007h,007h,046h,046h,007h,006h,046h,046h,007h,006h,046h,007h,007h,006h	; 75ab  FF..FF..FF..F...
	defb 000h,014h,000h,0aah,000h,009h,025h,055h,000h,024h,00ah,0aah,000h,008h,055h,055h	; 75bb  ......%U.$....UU
	defb 000h,012h,02eh,0abh,000h,048h,045h,056h,000h,014h,0aah,0abh,001h,008h,055h,0d7h	; 75cb  .....HEV......U.
	defb 000h,020h,02ah,0aah,000h,084h,055h,05fh,001h,028h,0aah,0adh,002h,041h,055h,05fh	; 75db  . *...U_.(...AU_
	defb 001h,010h,0aah,0f7h,004h,0a5h,057h,06fh,001h,002h,0aah,0feh,002h,0a4h,055h,057h	; 75eb  ......Wo......UW
	defb 001h,002h,0abh,0bbh,008h,015h,055h,07fh,011h,00ah,0aah,0adh,004h,095h,055h,05fh	; 75fb  ......U.......U_
	defb 002h,02ah,0aeh,0bfh,008h,094h,055h,07bh,005h,00ah,0aah,0b7h,008h,015h,055h,0dbh	; 760b  .*....U{......U.
	defb 012h,028h,0aah,0beh,009h,015h,055h,077h,024h,02ah,0aah,0abh,008h,005h,055h,077h	; 761b  .(....Uw$*....Uw
	defb 012h,02ah,0abh,0bfh,048h,015h,055h,05dh,014h,00ah,022h,0bfh,009h,000h,000h,016h	; 762b  .*..H.U]..".....
	defb 007h,007h,006h,006h,007h,007h,006h,006h,007h,006h,006h,006h,007h,006h,006h,006h	; 763b  ................
	defb 000h,000h,000h,005h,055h,055h,055h,04eh,02ah,02ah,02ah,014h,055h,055h,055h,028h	; 764b  ....UUUN***.UUU(
	defb 000h,000h,000h,070h,0aah,0aah,0aah,0a0h,045h,045h,045h,0c0h,0aah,0aah,0aah,080h	; 765b  ...p....EEE.....
	defb 000h,000h,003h,000h,055h,055h,048h,000h,02ah,02ah,014h,000h,055h,055h,02ah,000h	; 766b  ....UUH.**..UU*.
	defb 000h,000h,076h,000h,0aah,0aah,0ach,000h,045h,045h,058h,000h,0aah,0aah,098h,000h	; 767b  ..v.....EEX.....
	defb 000h,007h,030h,000h,055h,042h,060h,000h,02ah,018h,060h,000h,055h,028h,0c0h,000h	; 768b  ..0.UB`.*.`.U(..
	defb 000h,052h,0c0h,000h,0aah,0e5h,080h,000h,045h,049h,080h,000h,0abh,093h,000h,000h	; 769b  .R......EI......
	defb 001h,02bh,000h,000h,04ch,056h,000h,000h,014h,0a6h,000h,000h,039h,04ch,000h,000h	; 76ab  .+..LV......9L..
	defb 052h,0ach,000h,000h,0e5h,058h,000h,000h,04ah,098h,000h,000h,095h,030h,000h,000h	; 76bb  R....X..J....0..
	defb 007h,007h,007h,007h,007h,007h,007h,046h,007h,007h,007h,046h,007h,007h,046h,046h	; 76cb  .......F...F..FF
	defb 02ah,0aah,083h,0ffh,055h,054h,03fh,0e0h,0aah,0a1h,0fch,000h,055h,00fh,0c0h,000h	; 76db  *...UT?.....U...
	defb 0aah,07eh,000h,000h,051h,0f0h,000h,000h,0a7h,080h,000h,000h,01eh,000h,000h,000h	; 76eb  .~..Q...........
	defb 078h,000h,000h,000h,0e0h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 76fb  x...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 770b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 771b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 772b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 773b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 774b  ................
	defb 007h,007h,007h,007h,007h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 775b  .....FFFFFFFFFFF
	defb 000h,000h,000h,005h,055h,055h,055h,04eh,02ah,02ah,02ah,014h,055h,055h,055h,029h	; 776b  ....UUUN***.UUU)
	defb 000h,000h,000h,072h,0aah,0aah,0aah,0a5h,045h,045h,045h,0cah,0aah,0aah,0aah,095h	; 777b  ...r....EEE.....
	defb 000h,000h,003h,02ah,055h,055h,048h,051h,02ah,02ah,014h,0a7h,055h,055h,029h,01eh	; 778b  ...*UUHQ**..UU).
	defb 000h,000h,072h,078h,0aah,0aah,0a1h,0e0h,045h,045h,047h,080h,0aah,0aah,09eh,000h	; 779b  ..rx....EEG.....
	defb 000h,007h,078h,000h,055h,042h,0e0h,000h,02ah,019h,080h,000h,055h,02bh,000h,000h	; 77ab  ..x.UB..*...U+..
	defb 000h,054h,000h,000h,0aah,0e8h,000h,000h,045h,050h,000h,000h,0abh,080h,000h,000h	; 77bb  .T......EP......
	defb 001h,000h,000h,000h,04ch,000h,000h,000h,014h,000h,000h,000h,038h,000h,000h,000h	; 77cb  ....L.......8...
	defb 050h,000h,000h,000h,0e0h,000h,000h,000h,040h,000h,000h,000h,080h,000h,000h,000h	; 77db  P.......@.......
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,046h,007h,046h,046h,046h	; 77eb  ...........F.FFF
	defb 000h,000h,00dh,054h,000h,000h,006h,0aah,000h,000h,006h,054h,000h,000h,003h,02ah	; 77fb  ...T.......T...*
	defb 000h,000h,003h,054h,000h,000h,001h,0aah,000h,000h,001h,094h,000h,000h,000h,0cah	; 780b  ...T............
	defb 000h,000h,000h,0d4h,000h,000h,000h,06ah,000h,000h,000h,064h,000h,000h,000h,06ah	; 781b  .......j...d...j
	defb 000h,000h,000h,034h,000h,000h,000h,032h,000h,000h,000h,034h,000h,000h,000h,01ah	; 782b  ...4...2...4....
	defb 000h,000h,000h,018h,000h,000h,000h,01ah,000h,000h,000h,00ch,000h,000h,000h,00ch	; 783b  ................
	defb 000h,000h,000h,00ch,000h,000h,000h,00ch,000h,000h,000h,006h,000h,000h,000h,006h	; 784b  ................
	defb 000h,000h,000h,006h,000h,000h,000h,006h,000h,000h,000h,002h,000h,000h,000h,002h	; 785b  ................
	defb 000h,000h,000h,002h,000h,000h,000h,002h,000h,000h,000h,002h,000h,000h,000h,002h	; 786b  ................
	defb 046h,046h,007h,007h,046h,046h,046h,007h,046h,046h,046h,007h,046h,046h,046h,007h	; 787b  FF..FFF.FFF.FFF.
	defb 000h,000h,000h,000h,015h,055h,055h,055h,038h,0a8h,0a8h,0aah,015h,055h,055h,055h	; 788b  .....UUU8....UUU
	defb 00eh,000h,000h,000h,007h,02ah,0aah,0aah,002h,085h,045h,045h,001h,08ah,0aah,0aah	; 789b  .....*....EE....
	defb 000h,020h,000h,000h,000h,055h,055h,055h,000h,038h,0a8h,0aah,000h,05dh,055h,055h	; 78ab  . ...UUU.8...]UU
	defb 000h,02ah,000h,000h,000h,017h,02ah,0aah,000h,01ah,085h,045h,000h,009h,08ah,0aah	; 78bb  .*....*....E....
	defb 000h,00ch,020h,000h,000h,005h,055h,055h,000h,006h,038h,0aah,000h,003h,015h,055h	; 78cb  .. ...UU..8....U
	defb 000h,003h,04ah,000h,000h,001h,0a7h,02ah,000h,001h,092h,085h,000h,000h,0c9h,08ah	; 78db  ..J....*........
	defb 000h,000h,0d4h,020h,000h,000h,06ah,055h,000h,000h,065h,02ah,000h,000h,032h,09dh	; 78eb  ... ..jU..e*..2.
	defb 000h,000h,035h,04ah,000h,000h,01ah,0a7h,000h,000h,019h,052h,000h,000h,00ch,0a8h	; 78fb  ..5J.......R....
	defb 007h,007h,007h,007h,046h,007h,007h,007h,046h,007h,007h,007h,046h,046h,007h,007h	; 790b  ....F...F...FF..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 791b  ................
	defb 000h,000h,000h,000h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,000h,000h,000h,000h	; 792b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 793b  ................
	defb 000h,000h,000h,000h,063h,07fh,07eh,0feh,077h,060h,018h,0c6h,07fh,078h,018h,0feh	; 794b  ....c.~.w`...x..
	defb 06bh,060h,018h,0c6h,063h,07fh,018h,0c6h,000h,000h,000h,000h,000h,000h,000h,000h	; 795b  k`..c...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 796b  ................
	defb 000h,000h,000h,000h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,000h,000h,000h,000h	; 797b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 798b  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 799b  FFFFFFFFFFFFFFFF

; ======================================================================
; CODIGO 0x79ab..0x7dc6  (1051 bytes)
; ======================================================================


calla_las_tres_voces:		; Calla las tres voces
	di			;79ab   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;79ac   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,084c7h		;79ad
	call prepara_la_voz		;79b0   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,084eah		;79b3   ; partitura de la voz 2
	inc a			;79b6
	call prepara_la_voz		;79b7   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,08581h		;79ba   ; partitura de la voz 3
	inc a			;79bd
	call prepara_la_voz		;79be   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;79c1   ; fin de calla_las_tres_voces
calla_las_tres_voces_2:		; Calla las tres voces 2
	di			;79c2   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;79c3   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;79c4
	call prepara_la_voz		;79c7   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;79ca
	call prepara_la_voz		;79cb   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;79ce
	call prepara_la_voz		;79cf   ; borra la ficha de la voz A y le apunta la partitura DE
	call toca_la_musica		;79d2   ; las tres voces, la envolvente del ruido y al PSG
	ei			;79d5   ; vuelven las interrupciones, y con ellas la musica
	ret			;79d6   ; fin de calla_las_tres_voces_2
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;79d7   ; guarda A y banderas mientras llama a multiplica
	push de			;79d8   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;79d9
	call multiplica		;79dc   ; HL = A por DE
	ld de,07eafh		;79df   ; las fichas de las voces
	add hl,de			;79e2   ; HL + las fichas de las voces
	push hl			;79e3   ; guarda HL: el bucle lo gasta
	xor a			;79e4   ; A a cero, y sin acarreo
	ld b,02eh		;79e5   ; 46 vueltas
borra_su_ficha:		; Borra su ficha
	ld (hl),a			;79e7   ; lo guarda donde apunta HL
	inc hl			;79e8   ; HL al byte siguiente, para la proxima
	djnz borra_su_ficha		;79e9   ; repite desde 0x79E7, 46 vueltas
	pop hl			;79eb   ; HL otra vez, como en 0x79E3
	pop de			;79ec   ; DE otra vez, como en 0x79D8
	ld (hl),e			;79ed
	inc hl			;79ee   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;79ef
	inc hl			;79f0   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;79f1
	inc hl			;79f2   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;79f3
	pop af			;79f4   ; A y banderas otra vez, como en 0x79D7
	ret			;79f5   ; fin de borra_su_ficha
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;79f6   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld b,003h		;79f7
	xor a			;79f9   ; A a cero, y sin acarreo
	ld ix,07eafh		;79fa   ; las fichas de las voces
	ld de,07ea4h		;79fe   ; la copia de los registros del PSG
	ld hl,07each		;7a01   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;7a04   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;7a05   ; guarda HL: se saca mas adelante, en otra parte
	push de			;7a06   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;7a07   ; guarda BC: se saca mas adelante, en otra parte
	ld (07ea2h),a		;7a08   ; guarda que voz es
	ld a,(ix+004h)		;7a0b   ; lo que queda de la nota
	or (ix+005h)		;7a0e   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;7a11   ; no: un cuadro menos de esta nota
	xor a			;7a14   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;7a15   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;7a18   ; por donde va la partitura
	ld b,(ix+003h)		;7a1b   ; por donde va, byte alto
	ld a,b			;7a1e   ; BC es cero? (por donde va, byte alto)
	or c			;7a1f   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;7a20   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Hasta dar con una nota
	ld a,(bc)			;7a23
	cp 080h		;7a24   ; 0x80?
	jp c,es_una_nota		;7a26   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;7a29   ; A - 0x80
	ld hl,07e86h		;7a2b   ; la rutina de cada orden, de 0x80 a 0x8E
	call palabra_de_una_tabla		;7a2e   ; HL, y A el numero
	jp (hl)			;7a31   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;7a32   ; guarda A y banderas mientras llama a transporte_de_esta_voz
	call transporte_de_esta_voz		;7a33   ; HL, donde se guarda
	pop af			;7a36   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;7a37
	ld hl,07dc6h		;7a38   ; el periodo del PSG para cada nota, 96
	call palabra_de_una_tabla		;7a3b   ; HL, y A el numero
	ld (ix+00ah),l		;7a3e   ; guarda el periodo
	ld (ix+00bh),h		;7a41   ; guarda el periodo, byte alto
	inc bc			;7a44   ; BC, uno mas
empieza_la_nota:		; Empieza la nota
	ld a,(ix+008h)		;7a45   ; si hay tono o ruido
	call mezcla_del_canal		;7a48   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;7a4b   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;7a4e   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;7a52   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;7a55   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;7a59   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Deja la partitura
	ld (ix+002h),c		;7a5d   ; guarda por donde va la partitura
	ld (ix+003h),b		;7a60   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;7a63   ; la duracion de las notas
	ld h,(ix+007h)		;7a66   ; la duracion, byte alto
	ld (ix+004h),l		;7a69   ; guarda lo que queda de la nota
	ld (ix+005h),h		;7a6c   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;7a6f   ; lo que queda de la nota
	ld h,(ix+005h)		;7a72   ; lo que queda, byte alto
	dec hl			;7a75   ; HL, al byte de antes
	ld (ix+004h),l		;7a76   ; guarda lo que queda de la nota
	ld (ix+005h),h		;7a79   ; guarda lo que queda, byte alto
	push ix		;7a7c   ; IX pasa a IY
	pop iy		;7a7e   ; y ya esta en IY
	ld d,002h		;7a80
	ld c,000h		;7a82
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;7a84   ; espera del volumen
	or a			;7a87   ; espera del volumen: es cero?
	jr z,cuenta_de_volumen		;7a88   ; si: cuenta de volumen
	dec a			;7a8a   ; espera del volumen - 1
	ld (iy+00ch),a		;7a8b   ; guarda espera del volumen
	inc c			;7a8e
	jr fin_del_volumen		;7a8f   ; fin del volumen
cuenta_de_volumen:		; Cuenta de volumen
	ld a,(iy+00eh)		;7a91
	or a			;7a94   ; A es cero?
	jr z,otra_parte_del_volumen		;7a95   ; si: otra parte del volumen
	dec a			;7a97
	ld (iy+00eh),a		;7a98
	ld a,(ix+02ah)		;7a9b
	add a,(iy+01bh)		;7a9e
	ld (ix+02ah),a		;7aa1
	ld a,(iy+020h)		;7aa4
	ld (iy+00ch),a		;7aa7
	inc c			;7aaa
	jr fin_del_volumen		;7aab   ; fin del volumen
otra_parte_del_volumen:		; Otra parte del volumen
	inc iy		;7aad   ; IY al byte siguiente
	dec d			;7aaf
	jr nz,paso_de_volumen		;7ab0   ; no: una de las dos partes de la envolvente de volumen
fin_del_volumen:		; Fin del volumen
	ld a,c			;7ab2
	or a			;7ab3   ; A es cero?
	jr nz,empieza_el_tono		;7ab4   ; no: empieza el tono
	bit 0,(ix+02dh)		;7ab6
	call nz,arranca_el_volumen		;7aba   ; carga las dos partes de la envolvente de volumen
empieza_el_tono:		; Empieza el tono
	push ix		;7abd   ; IX pasa a IY
	pop iy		;7abf   ; y ya esta en IY
	ld d,003h		;7ac1
	ld c,000h		;7ac3
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;7ac5   ; espera del tono
	or a			;7ac8   ; espera del tono: es cero?
	jr z,cuenta_de_tono		;7ac9   ; si: cuenta de tono
	dec a			;7acb   ; espera del tono - 1
	ld (iy+010h),a		;7acc   ; guarda espera del tono
	inc c			;7acf
	jr fin_del_tono		;7ad0   ; fin del tono
cuenta_de_tono:		; Cuenta de tono
	ld a,(iy+013h)		;7ad2
	or a			;7ad5   ; A es cero?
	jr z,otra_parte_del_tono		;7ad6   ; si: otra parte del tono
	dec a			;7ad8
	ld (iy+013h),a		;7ad9
	ld a,(iy+01dh)		;7adc
	or a			;7adf   ; sin acarreo
	jp p,el_tono_sube		;7ae0   ; salta: el tono sube
	ld a,(iy+01dh)		;7ae3
	cpl			;7ae6
	inc a			;7ae7
	ld e,a			;7ae8
	ld a,(ix+02bh)		;7ae9
	sub e			;7aec
	ld (ix+02bh),a		;7aed
	ld a,(ix+02ch)		;7af0
	sbc a,000h		;7af3   ; A - 0, con el acarreo
	and 00fh		;7af5   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;7af7
	jr guarda_la_espera_del_tono		;7afa   ; guarda la espera del tono
el_tono_sube:		; El tono sube
	ld a,(ix+02bh)		;7afc
	add a,(iy+01dh)		;7aff
	ld (ix+02bh),a		;7b02
	ld a,(ix+02ch)		;7b05
	adc a,000h		;7b08   ; A + 0, con el acarreo
	and 00fh		;7b0a   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;7b0c
guarda_la_espera_del_tono:		; Guarda la espera del tono
	ld a,(iy+022h)		;7b0f
	ld (iy+010h),a		;7b12
	inc c			;7b15
	jr fin_del_tono		;7b16   ; fin del tono
otra_parte_del_tono:		; Otra parte del tono
	inc iy		;7b18   ; IY al byte siguiente
	dec d			;7b1a
	jr nz,paso_de_tono		;7b1b   ; no: una de las tres partes de la envolvente de tono
fin_del_tono:		; Fin del tono
	ld a,c			;7b1d
	or a			;7b1e   ; A es cero?
	jr nz,saca_la_voz		;7b1f   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;7b21
	call nz,arranca_el_tono		;7b25   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;7b28   ; saca BC, que se guardo antes de llegar aqui
	pop de			;7b29   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;7b2a   ; saca HL, que se guardo antes de llegar aqui
	ld a,(ix+009h)		;7b2b   ; el volumen
	add a,(ix+02ah)		;7b2e   ; lo que suma la envolvente al volumen
	and 00fh		;7b31   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;7b33   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;7b34   ; el periodo
	add a,(ix+02bh)		;7b37   ; lo que suma la envolvente al periodo
	ld (de),a			;7b3a   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;7b3b   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;7b3c   ; el periodo, byte alto
	adc a,(ix+02ch)		;7b3f   ; lo que suma al periodo, byte alto
	ld (de),a			;7b42   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;7b43   ; DE al byte siguiente, para la proxima
	push de			;7b44   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;7b45   ; 46: para sumarlo
	add ix,de		;7b48   ; IX, 46 mas: a lo que sigue
	pop de			;7b4a   ; DE otra vez, como en 0x7B44
	pop af			;7b4b   ; saca A y banderas, que se guardo antes de llegar aqui
	inc a			;7b4c
	inc hl			;7b4d   ; HL al byte siguiente, para la proxima
	dec b			;7b4e
	jp nz,una_voz		;7b4f   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,07f39h		;7b52   ; las cuentas del ruido
	ld d,002h		;7b56
	ld c,000h		;7b58
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;7b5a   ; espera del ruido
	or a			;7b5d   ; espera del ruido: es cero?
	jr z,cuenta_del_ruido		;7b5e   ; si: cuenta del ruido
	dec a			;7b60   ; espera del ruido - 1
	ld (iy+000h),a		;7b61   ; guarda espera del ruido
	inc c			;7b64
	jr fin_del_ruido		;7b65   ; fin del ruido
cuenta_del_ruido:		; Cuenta del ruido
	ld a,(iy+002h)		;7b67
	or a			;7b6a   ; A es cero?
	jr z,otra_parte_del_ruido		;7b6b   ; si: otra parte del ruido
	dec a			;7b6d
	ld (iy+002h),a		;7b6e
	ld a,(07f45h)		;7b71   ; lo que suma su envolvente
	add a,(iy+006h)		;7b74
	ld (07f45h),a		;7b77   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;7b7a
	ld (iy+000h),a		;7b7d
	inc c			;7b80
	jr fin_del_ruido		;7b81   ; fin del ruido
otra_parte_del_ruido:		; Otra parte del ruido
	inc iy		;7b83   ; IY al byte siguiente
	dec d			;7b85
	jr nz,envolvente_del_ruido		;7b86   ; no: mueve el periodo del ruido
fin_del_ruido:		; Fin del ruido
	ld a,c			;7b88
	or a			;7b89   ; A es cero?
	jr nz,saca_el_ruido		;7b8a   ; no: saca el ruido
	ld a,(07f43h)		;7b8c   ; que envolventes se repiten
	bit 2,a		;7b8f   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;7b91   ; carga las dos partes de la envolvente del ruido
saca_el_ruido:		; Saca el ruido
	ld a,(07f44h)		;7b94   ; el ruido de base
	ld e,a			;7b97   ; el ruido de base, a E
	ld a,(07f45h)		;7b98   ; lo que suma su envolvente
	add a,e			;7b9b   ; lo que suma su envolvente + el ruido de base
	ld (07eaah),a		;7b9c   ; guarda el periodo del ruido
	call calla_el_psg		;7b9f   ; nadie la llama
	pop af			;7ba2   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;7ba3   ; fin de saca_el_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;7ba4   ; guarda IX: hace falta para otra cosa
	ld d,002h		;7ba6
una_parte_del_volumen:		; Una parte del volumen
	ld a,(ix+020h)		;7ba8
	ld (ix+00ch),a		;7bab
	ld a,(ix+016h)		;7bae
	ld (ix+00eh),a		;7bb1
	inc ix		;7bb4   ; IX al byte siguiente
	dec d			;7bb6
	jr nz,una_parte_del_volumen		;7bb7   ; no: una parte del volumen
	pop ix		;7bb9   ; IX otra vez, como en 0x7BA4
	ret			;7bbb   ; fin de una_parte_del_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;7bbc
	push ix		;7bbe   ; guarda IX: hace falta para otra cosa
una_parte_del_tono:		; Una parte del tono
	ld a,(ix+022h)		;7bc0
	ld (ix+010h),a		;7bc3
	ld a,(ix+018h)		;7bc6
	ld (ix+013h),a		;7bc9
	inc ix		;7bcc   ; IX al byte siguiente
	dec d			;7bce
	jr nz,una_parte_del_tono		;7bcf   ; no: una parte del tono
	pop ix		;7bd1   ; IX otra vez, como en 0x7BBE
	ret			;7bd3   ; fin de una_parte_del_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;7bd4
	push iy		;7bd6   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,07f39h		;7bd8   ; las cuentas del ruido
una_parte_del_ruido:		; Una parte del ruido
	ld a,(iy+008h)		;7bdc
	ld (iy+000h),a		;7bdf
	ld a,(iy+004h)		;7be2
	ld (iy+002h),a		;7be5
	inc iy		;7be8   ; IY al byte siguiente
	dec d			;7bea
	jr nz,una_parte_del_ruido		;7beb   ; no: una parte del ruido
	pop iy		;7bed   ; IY otra vez, como en 0x7BD6
	ret			;7bef   ; fin de una_parte_del_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;7bf0   ; BC, uno mas
	ld a,(bc)			;7bf1
	ld (ix+009h),a		;7bf2   ; guarda el volumen
	inc bc			;7bf5   ; BC, uno mas
	jp lee_la_partitura		;7bf6   ; hasta dar con una nota
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;7bf9   ; BC, uno mas
	ld a,(bc)			;7bfa
	ld de,(07ea3h)		;7bfb   ; el tempo
	ld d,000h		;7bff
	call multiplica		;7c01   ; HL = A por DE
	ld (ix+006h),l		;7c04   ; guarda la duracion de las notas
	ld (ix+007h),h		;7c07   ; guarda la duracion, byte alto
	inc bc			;7c0a   ; BC, uno mas
	jp lee_la_partitura		;7c0b   ; hasta dar con una nota
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;7c0e   ; BC, uno mas
	ld a,(bc)			;7c0f
	and 009h		;7c10   ; A: solo los bits de 9
	ld (ix+008h),a		;7c12   ; guarda si hay tono o ruido
	inc bc			;7c15   ; BC, uno mas
	jp lee_la_partitura		;7c16   ; hasta dar con una nota
orden_fin:		; Calla la voz
	push ix		;7c19   ; IX pasa a HL
	pop hl			;7c1b   ; y ya esta en HL
	xor a			;7c1c   ; A a cero, y sin acarreo
	ld b,02eh		;7c1d   ; 46 vueltas
borra_la_voz:		; Borra la voz
	ld (hl),a			;7c1f   ; lo guarda donde apunta HL
	inc hl			;7c20   ; HL al byte siguiente, para la proxima
	djnz borra_la_voz		;7c21   ; repite desde 0x7C1F, 46 vueltas: que voz es
	ld a,(07ea2h)		;7c23   ; que voz es
	ld hl,07f46h		;7c26   ; que voz lleva el ruido
	xor (hl)			;7c29   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;7c2a   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,07f39h		;7c2d   ; las cuentas del ruido
	ld de,07f3ah		;7c30
	ld bc,0000ah		;7c33   ; 10 bytes
	ld (hl),a			;7c36   ; lo guarda en las cuentas del ruido
	ldir		;7c37   ; copia las cuentas del ruido
	inc de			;7c39   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7c3a   ; lo guarda donde apunta DE
	jp saca_la_voz		;7c3b   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;7c3e   ; BC, uno mas
	ld a,(bc)			;7c3f
	push bc			;7c40   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;7c41
	call multiplica		;7c44   ; HL = A por DE
	ld bc,00bb8h		;7c47
	push hl			;7c4a   ; HL pasa a DE
	pop de			;7c4b   ; y ya esta en DE
	call divide		;7c4c   ; la cuenta del tempo
	ld a,c			;7c4f
	ld (07ea3h),a		;7c50   ; guarda el tempo
	pop bc			;7c53   ; BC otra vez, como en 0x7C40
	inc bc			;7c54   ; BC, uno mas
	jp lee_la_partitura		;7c55   ; hasta dar con una nota
orden_ruido:		; Fija el periodo del ruido
	inc bc			;7c58   ; BC, uno mas
	ld a,(bc)			;7c59
	push af			;7c5a   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;7c5b   ; A: solo los bits de 0x1F
	ld (07f44h),a		;7c5d   ; guarda el ruido de base
	call arranca_el_ruido		;7c60   ; carga las dos partes de la envolvente del ruido
	pop af			;7c63   ; A y banderas otra vez: salta: hasta dar con una nota
	inc bc			;7c64   ; BC, uno mas
	or a			;7c65   ; sin acarreo
	jp m,lee_la_partitura		;7c66   ; salta: hasta dar con una nota
	jp empieza_la_nota		;7c69   ; empieza la nota
orden_silencio:		; Espera sin tocar
	inc bc			;7c6c   ; BC, uno mas
	jp deja_la_partitura		;7c6d   ; deja la partitura
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;7c70   ; el principio de la partitura
	ld b,(ix+001h)		;7c73   ; el principio, byte alto
	ld (ix+002h),c		;7c76   ; guarda por donde va la partitura
	ld (ix+003h),b		;7c79   ; guarda por donde va, byte alto
	jp lee_la_partitura		;7c7c   ; hasta dar con una nota
orden_ligadura:		; Suma varias duraciones
	inc bc			;7c7f   ; BC, uno mas
	ld a,(bc)			;7c80
	ld e,a			;7c81
	or (ix+02dh)		;7c82   ; que envolventes dan vueltas
	ld (ix+02dh),a		;7c85   ; guarda que envolventes dan vueltas
	ld a,(07f43h)		;7c88   ; que envolventes se repiten
	or e			;7c8b   ; que envolventes se repiten, junto con E
	ld (07f43h),a		;7c8c   ; guarda que envolventes se repiten
	inc bc			;7c8f   ; BC, uno mas
	jp lee_la_partitura		;7c90   ; hasta dar con una nota
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;7c93   ; BC, uno mas
	res 0,(ix+02dh)		;7c94   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;7c98   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;7c9c
	ld de,0000fh		;7c9d
	call multiplica		;7ca0   ; HL = A por DE
	ld de,07f50h		;7ca3   ; siete de 15 bytes
	add hl,de			;7ca6   ; HL + siete de 15 bytes
	push ix		;7ca7   ; guarda IX: hace falta para otra cosa
	ld d,00fh		;7ca9
un_byte_del_instrumento:		; Un byte del instrumento
	ld a,(hl)			;7cab   ; lee el byte que toca
	ld (ix+016h),a		;7cac
	inc hl			;7caf   ; HL al byte siguiente, para la proxima
	inc ix		;7cb0   ; IX al byte siguiente
	dec d			;7cb2
	jp nz,un_byte_del_instrumento		;7cb3   ; no: un byte del instrumento
	pop ix		;7cb6   ; IX otra vez, como en 0x7CA7
	inc bc			;7cb8   ; BC, uno mas
	ld (ix+00ch),000h		;7cb9
	ld (ix+00dh),000h		;7cbd
	ld (ix+010h),000h		;7cc1
	ld (ix+011h),000h		;7cc5
	ld (ix+012h),000h		;7cc9
	ld (ix+02ah),000h		;7ccd
	ld (ix+02bh),000h		;7cd1
	ld (ix+02ch),000h		;7cd5
	jp lee_la_partitura		;7cd9   ; hasta dar con una nota
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;7cdc   ; BC, uno mas
	ld a,(07f43h)		;7cdd   ; que envolventes se repiten
	res 2,a		;7ce0   ; quita el bit 2 de que envolventes se repiten
	ld (07f43h),a		;7ce2   ; guarda que envolventes se repiten
	ld a,(bc)			;7ce5
	ld de,00006h		;7ce6
	call multiplica		;7ce9   ; HL = A por DE
	ld de,07fb9h		;7cec   ; dos de seis
	add hl,de			;7cef   ; HL + dos de seis
	ld iy,07f39h		;7cf0   ; las cuentas del ruido
	ld (iy+000h),000h		;7cf4   ; espera del ruido, a cero
	ld (iy+001h),000h		;7cf8   ; espera del ruido, parte 2, a cero
	ld d,006h		;7cfc
un_byte_del_ruido:		; Un byte del ruido
	ld a,(hl)			;7cfe   ; lee el byte que toca
	ld (iy+004h),a		;7cff
	inc hl			;7d02   ; HL al byte siguiente, para la proxima
	inc iy		;7d03   ; IY al byte siguiente
	dec d			;7d05
	jr nz,un_byte_del_ruido		;7d06   ; no: un byte del ruido
	xor a			;7d08   ; A a cero, para lo que suma su envolvente
	ld (07f45h),a		;7d09   ; guarda lo que suma su envolvente
	inc bc			;7d0c   ; BC, uno mas
	ld a,(07ea2h)		;7d0d   ; que voz es
	ld (07f46h),a		;7d10   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;7d13   ; hasta dar con una nota
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;7d16   ; guarda DE: se saca mas adelante, en otra parte
	cpl			;7d17
	ld e,a			;7d18
	ld d,009h		;7d19
	ld a,(07ea2h)		;7d1b   ; que voz es
corre_los_bits_de_la_voz:		; Corre los bits de la voz
	dec a			;7d1e
	jp m,junta_la_mezcla		;7d1f   ; salta: junta la mezcla
	scf			;7d22   ; acarreo: corre_los_bits_de_la_voz dice que no
	rl e		;7d23   ; E: a la izquierda, con el acarreo
	sla d		;7d25   ; D: x 2
	jr corre_los_bits_de_la_voz		;7d27   ; corre los bits de la voz
junta_la_mezcla:		; Junta la mezcla
	ld a,(07eabh)		;7d29   ; la mezcla de los canales
	or d			;7d2c   ; la mezcla de los canales, junto con D
	and e			;7d2d   ; la mezcla de los canales, solo lo comun con E
	ld (07eabh),a		;7d2e   ; guarda la mezcla de los canales
	pop de			;7d31   ; saca DE, que se guardo antes de llegar aqui
	ret			;7d32   ; fin de junta_la_mezcla
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(07ea2h)		;7d33   ; que voz es
	inc bc			;7d36   ; BC, uno mas
	add a,a			;7d37   ; x 2: que voz es
	ld l,a			;7d38   ; que voz es + que voz es, a L
	ld h,000h		;7d39
	ld a,(bc)			;7d3b
	inc bc			;7d3c   ; BC, uno mas
	ld de,07f47h		;7d3d   ; donde vuelve cada frase
	add hl,de			;7d40   ; HL + donde vuelve cada frase
	ld (hl),c			;7d41   ; guarda C en donde vuelve cada frase
	inc hl			;7d42   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;7d43   ; guarda B en donde vuelve cada frase
	ld hl,07fc5h		;7d44   ; la lista, y las frases
	call palabra_de_una_tabla		;7d47   ; HL, y A el numero
	ld b,h			;7d4a
	ld c,l			;7d4b
	jp lee_la_partitura		;7d4c   ; hasta dar con una nota
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(07ea2h)		;7d4f   ; que voz es
	add a,a			;7d52   ; x 2: que voz es
	ld l,a			;7d53   ; que voz es + que voz es, a L
	ld h,000h		;7d54
	ld de,07f47h		;7d56   ; donde vuelve cada frase
	add hl,de			;7d59   ; HL + donde vuelve cada frase
	ld c,(hl)			;7d5a   ; C, byte bajo de la direccion leida
	inc hl			;7d5b   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;7d5c   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;7d5d   ; hasta dar con una nota
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;7d60   ; BC, uno mas
	call transporte_de_esta_voz		;7d61   ; HL, donde se guarda
	ld a,(bc)			;7d64
	inc bc			;7d65   ; BC, uno mas
	ld (hl),a			;7d66   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;7d67   ; hasta dar con una nota
transporte_de_esta_voz:		; HL, donde se guarda
	ld a,(07ea2h)		;7d6a   ; que voz es
	ld l,a			;7d6d   ; que voz es, a L
	ld h,000h		;7d6e
	ld de,07f4dh		;7d70   ; el transporte de cada voz
	add hl,de			;7d73   ; HL + el transporte de cada voz
	ret			;7d74   ; fin de transporte_de_esta_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;7d75
	and a			;7d78   ; mira si A es cero
	ret z			;7d79   ; sale de multiplica si es cero
	push bc			;7d7a   ; guarda BC: el bucle lo gasta
	ld b,008h		;7d7b   ; 8 vueltas
un_bit_del_producto:		; Un bit del producto
	srl a		;7d7d   ; A: entre 2
	jr nc,dobla_de		;7d7f   ; no: dobla de
	add hl,de			;7d81   ; HL + DE
dobla_de:		; Dobla de
	sla e		;7d82   ; E: x 2
	rl d		;7d84   ; D: a la izquierda, con el acarreo
	djnz un_bit_del_producto		;7d86   ; repite desde 0x7D7D, 8 vueltas
	pop bc			;7d88   ; BC otra vez, como en 0x7D7A
	ret			;7d89   ; fin de dobla_de
divide:		; La cuenta del tempo
	push af			;7d8a   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;7d8b
	ld a,b			;7d8e
	ld b,010h		;7d8f   ; 16 vueltas
un_bit_de_la_division:		; Un bit de la division
	rl c		;7d91   ; C: a la izquierda, con el acarreo
	rla			;7d93   ; A: a la izquierda, con el acarreo
	adc hl,hl		;7d94   ; HL + HL
	sbc hl,de		;7d96   ; HL - DE
	jr nc,no_cabe		;7d98   ; no: no cabe
	add hl,de			;7d9a   ; HL + DE
no_cabe:		; No cabe
	ccf			;7d9b   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz un_bit_de_la_division		;7d9c   ; repite desde 0x7D91, 16 vueltas
	rl c		;7d9e   ; C: a la izquierda, con el acarreo
	rla			;7da0   ; A: a la izquierda, con el acarreo
	ld b,a			;7da1
	pop af			;7da2   ; A y banderas otra vez, como en 0x7D8A
	ret			;7da3   ; fin de no_cabe
palabra_de_una_tabla:		; HL, y A el numero
	push af			;7da4   ; guarda A y banderas: hace falta para otra cosa (dos bytes por palabra)
	add a,a			;7da5   ; dos bytes por palabra
	add a,l			;7da6
	ld l,a			;7da7
	jr nc,lee_la_palabra		;7da8   ; no: lee la palabra
	inc h			;7daa
lee_la_palabra:		; Lee la palabra
	ld a,(hl)			;7dab   ; lee el byte que toca
	inc hl			;7dac   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7dad
	ld l,a			;7dae
	pop af			;7daf   ; A y banderas otra vez, como en 0x7DA4
	ret			;7db0   ; fin de lee_la_palabra
calla_el_psg:		; Nadie la llama
	ld c,0fdh		;7db1
	ld hl,07ea4h		;7db3   ; la copia de los registros del PSG
	xor a			;7db6   ; A a cero, y sin acarreo
	ld d,00bh		;7db7
un_registro_a_cero:		; Un registro a cero
	push af			;7db9   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	out (0a0h),a		;7dba   ; elige el registro del PSG
	ld a,(hl)			;7dbc   ; lee la copia de los registros del PSG
	out (0a1h),a		;7dbd   ; su valor
	pop af			;7dbf   ; A y banderas otra vez, como en 0x7DB9
	inc a			;7dc0
	inc hl			;7dc1   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;7dc2
	jr nz,un_registro_a_cero		;7dc3   ; no: un registro a cero
	ret			;7dc5   ; fin de un_registro_a_cero

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x7dc6..0x7e86  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; 7dc6  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; 7dd6  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; 7de6  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; 7df6  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; 7e06  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; 7e16  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; 7e26  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; 7e36  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; 7e46  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; 7e56  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; 7e66  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; 7e76  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x7e86..0x7ea2  (28 bytes)
DATA_ordenes_de_la_musica:
	defb 0f0h,07bh,00eh,07ch,070h,07ch,0f9h,07bh,06ch,07ch,03eh,07ch,093h,07ch,058h,07ch	; 7e86  .{.|p|.{l|>|.|X|
	defb 0dch,07ch,07fh,07ch,019h,07ch,033h,07dh,04fh,07dh,060h,07dh	; 7e96  .|.|.|3}O}`}

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x7ea2..0x7f50  (174 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ea2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ec2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ed2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ee2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ef2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f42  ..............

; ----------------------------------------------------------------------
; DATOS instrumentos: Siete de 15 bytes
;   0x7f50..0x7fb9  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 7f50  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h,003h,00ah	; 7f60  ................
	defb 000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h	; 7f70  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 7f80  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 7f90  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h,000h,0feh	; 7fa0  ................
	defb 001h,000h,000h,000h,002h,001h,000h,000h,000h	; 7fb0  .........

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos de seis
;   0x7fb9..0x7fc5  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,000h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 7fb9  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: La lista, y las frases
;   0x7fc5..0x84ea  (1317 bytes)
DATA_frases_de_la_musica:
	defb 0edh,07fh,01fh,080h,04ah,080h,051h,080h,06ch,080h,087h,080h,0c1h,080h,00ch,081h	; 7fc5  ....J.Q.l.......
	defb 01bh,081h,0c7h,081h,013h,082h,0aeh,082h,0feh,082h,015h,084h,0edh,07fh,0edh,07fh	; 7fd5  ................
	defb 0edh,07fh,0edh,07fh,0edh,07fh,0edh,07fh,086h,003h,081h,001h,083h,01eh,018h,083h	; 7fe5  ................
	defb 00ah,018h,083h,01eh,017h,083h,00ah,017h,083h,01eh,015h,083h,00ah,015h,083h,01eh	; 7ff5  ................
	defb 013h,083h,00ah,013h,083h,00ah,011h,011h,011h,011h,010h,010h,010h,010h,011h,011h	; 8005  ................
	defb 011h,083h,014h,013h,083h,00ah,013h,013h,013h,08ch,086h,000h,081h,001h,083h,014h	; 8015  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,086h,000h,081h,008h,00ch,081h,001h	; 8025  ................
	defb 00ch,081h,008h,00ch,081h,001h,00ch,081h,008h,083h,00ah,00ch,083h,014h,084h,083h	; 8035  ................
	defb 00ah,00ch,00ch,00ch,08ch,083h,050h,084h,084h,084h,084h,08ch,083h,00ah,086h,000h	; 8045  ......P.........
	defb 081h,001h,00ch,084h,086h,000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h	; 8055  ................
	defb 086h,000h,081h,008h,00ch,084h,08ch,083h,00ah,086h,000h,081h,001h,00ch,084h,086h	; 8065  ................
	defb 000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h,086h,000h,081h,008h,00ch	; 8075  ................
	defb 00ch,08ch,086h,003h,081h,001h,083h,00ah,084h,083h,00ah,040h,03eh,083h,014h,040h	; 8085  ...........@>..@
	defb 083h,00ah,040h,03eh,083h,014h,040h,083h,00ah,040h,03eh,083h,014h,040h,083h,00ah	; 8095  ..@>..@..@>..@..
	defb 040h,03eh,040h,083h,014h,03ch,03ch,037h,037h,083h,00ah,035h,037h,039h,083h,014h	; 80a5  @>@..<<77..579..
	defb 037h,083h,00ah,037h,083h,005h,037h,037h,083h,00ah,037h,08ch,083h,00ah,018h,083h	; 80b5  7..7..77..7.....
	defb 005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h,024h,024h,083h,00ah,018h	; 80c5  .$$....$...$$...
	defb 024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,013h,013h,083h	; 80d5  $...$$...$......
	defb 00ah,015h,017h,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h	; 80e5  ......$$....$...
	defb 024h,024h,083h,00ah,018h,024h,083h,005h,018h,024h,024h,024h,018h,024h,024h,018h	; 80f5  $$...$...$$$.$$.
	defb 083h,00ah,018h,013h,015h,017h,08ch,086h,004h,081h,001h,083h,096h,03ch,083h,005h	; 8105  .............<..
	defb 037h,03ch,083h,0a0h,040h,08ch,083h,014h,084h,037h,035h,034h,083h,00ah,032h,083h	; 8115  7<..@....754..2.
	defb 014h,034h,083h,046h,034h,083h,014h,034h,083h,00ah,032h,034h,032h,083h,06eh,030h	; 8125  .4.F4..4..242.n0
	defb 083h,014h,040h,040h,041h,083h,00ah,043h,083h,014h,03ch,083h,03ch,03ch,083h,00ah	; 8135  ..@@A..C..<.<<..
	defb 045h,045h,040h,045h,040h,03eh,083h,06eh,040h,083h,014h,041h,041h,083h,00ah,041h	; 8145  EE@E@>.n@..AA..A
	defb 041h,043h,083h,014h,03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h	; 8155  AC..>.(>..>..@@.
	defb 00ah,03eh,040h,03eh,083h,032h,03ch,083h,00ah,03bh,03ch,03bh,037h,083h,014h,035h	; 8165  .>@>.2<..;<;7..5
	defb 035h,083h,00ah,035h,033h,035h,083h,028h,037h,083h,00ah,037h,040h,03eh,03ch,083h	; 8175  5..535.(7..7@><.
	defb 050h,03ch,083h,06eh,03ah,083h,014h,041h,041h,083h,00ah,041h,041h,043h,083h,014h	; 8185  P<.n:..AA..AAC..
	defb 03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h,00ah,03eh,040h,03eh	; 8195  >.(>..>..@@..>@>
	defb 083h,032h,03ch,083h,00ah,045h,040h,03ch,040h,083h,014h,041h,041h,083h,00ah,045h	; 81a5  .2<..E@<@..AA..E
	defb 047h,045h,083h,028h,043h,083h,00ah,043h,043h,045h,047h,083h,050h,03ch,083h,05ah	; 81b5  GE.(C..CCEG.P<.Z
	defb 03ah,08ch,083h,00ah,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h	; 81c5  :......$$....$..
	defb 005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h	; 81d5  .$$...$...$$...$
	defb 018h,083h,005h,013h,013h,083h,00ah,015h,017h,015h,083h,005h,021h,021h,015h,015h	; 81e5  ............!!..
	defb 083h,00ah,021h,015h,083h,005h,021h,021h,083h,00ah,015h,021h,083h,005h,015h,015h	; 81f5  ..!...!!...!....
	defb 015h,021h,021h,015h,015h,083h,00fh,021h,083h,00ah,015h,021h,015h,08ch,083h,00ah	; 8205  .!!....!...!....
	defb 011h,083h,005h,01dh,01dh,011h,011h,083h,00ah,01dh,011h,083h,005h,01dh,01dh,083h	; 8215  ................
	defb 00ah,011h,01dh,013h,083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h	; 8225  ................
	defb 01fh,01fh,083h,00ah,013h,01fh,010h,083h,005h,01ch,01ch,010h,01ch,083h,00ah,010h	; 8235  ................
	defb 010h,083h,005h,01ch,01ch,083h,00ah,010h,01ch,015h,083h,005h,021h,021h,083h,00ah	; 8245  ............!!..
	defb 015h,021h,015h,083h,005h,021h,021h,013h,01fh,083h,00ah,013h,00eh,083h,005h,01ah	; 8255  .!...!!.........
	defb 01ah,00eh,00eh,083h,00ah,01ah,00eh,083h,005h,01ah,01ah,083h,00ah,00eh,01ah,013h	; 8265  ................
	defb 083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h,01fh,01fh,083h,00ah	; 8275  ................
	defb 013h,01fh,018h,083h,005h,024h,024h,018h,024h,083h,00ah,024h,018h,083h,005h,024h	; 8285  .....$$.$..$...$
	defb 024h,083h,00ah,018h,01ch,024h,083h,005h,018h,024h,083h,00ah,024h,018h,024h,083h	; 8295  $....$...$..$.$.
	defb 005h,018h,018h,024h,018h,083h,00ah,024h,08ch,083h,00ah,086h,000h,081h,001h,00ch	; 82a5  ...$...$........
	defb 084h,081h,008h,00ch,084h,081h,001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch	; 82b5  ................
	defb 084h,081h,008h,00ch,083h,005h,084h,00ch,083h,00ah,081h,001h,00ch,081h,008h,00ch	; 82c5  ................
	defb 083h,005h,00ch,00ch,083h,00ah,00ch,081h,001h,00ch,084h,081h,008h,00ch,084h,081h	; 82d5  ................
	defb 001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch,081h,008h,00ch,00ch,084h,00ch	; 82e5  ................
	defb 083h,005h,00ch,00ch,00ch,00ch,00ch,00ch,08ch,083h,014h,011h,011h,011h,011h,013h	; 82f5  ................
	defb 013h,013h,083h,00ah,013h,083h,005h,013h,013h,083h,014h,011h,011h,011h,011h,013h	; 8305  ................
	defb 013h,083h,00ah,013h,013h,015h,013h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah	; 8315  ................
	defb 011h,083h,005h,01dh,01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h	; 8325  ................
	defb 00ah,013h,083h,005h,01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h	; 8335  ................
	defb 00ah,013h,01fh,083h,005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h	; 8345  ..........!.!.!.
	defb 083h,005h,021h,021h,083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h	; 8355  ..!!...!.!...!!.
	defb 021h,021h,021h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 8365  !!!.............
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 8375  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 8385  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 8395  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 83a5  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 83b5  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 83c5  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 83d5  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 83e5  ................
	defb 005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h,083h,005h,021h,021h	; 83f5  ......!.!.!...!!
	defb 083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h,021h,021h,021h,08ch	; 8405  ...!.!...!!.!!!.
	defb 083h,014h,084h,035h,083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h	; 8415  ...5..5..5..44..
	defb 032h,083h,046h,032h,083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h	; 8425  2.F2..5..579.(7.
	defb 00ah,03bh,083h,014h,03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h	; 8435  .;..<.(;..55..55
	defb 037h,083h,014h,03bh,083h,032h,037h,083h,00ah,03ch,03bh,039h,083h,005h,03bh,083h	; 8445  7..;.27..<;9..;.
	defb 00fh,03ch,083h,00ah,03bh,037h,083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,039h	; 8455  .<..;7..;..<..;9
	defb 083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,037h,083h,01eh,034h,083h,014h,035h	; 8465  ..;..<..;7..4..5
	defb 083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h,032h,083h,046h,032h	; 8475  ..5..5..44..2.F2
	defb 083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h,00ah,03bh,083h,014h	; 8485  ..5..579.(7..;..
	defb 03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h,039h,03bh,03ch,083h	; 8495  <.(;..55..559;<.
	defb 032h,03eh,083h,00ah,045h,040h,03eh,083h,005h,040h,083h,00fh,045h,083h,00ah,040h	; 84a5  2>..E@>..@..E..@
	defb 03eh,083h,005h,03ch,083h,00fh,045h,083h,00ah,040h,03eh,083h,005h,040h,083h,02dh	; 84b5  >..<..E..@>..@.-
	defb 045h,08ch,085h,064h,080h,006h,08dh,00ch,08bh,000h,08bh,000h,08bh,006h,08bh,009h	; 84c5  E..d............
	defb 08bh,009h,08bh,00ah,08bh,00ah,08bh,002h,08bh,009h,08bh,009h,08bh,00ah,08bh,00ah	; 84d5  ................
	defb 08bh,00ch,08bh,002h,082h	; 84e5

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_2: Partitura de la voz 2
;   0x84ea..0x8581  (151 bytes)
DATA_partitura_de_la_voz_2:
	defb 085h,064h,080h,00eh,08dh,000h,08bh,001h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 84ea  .d..............
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 84fa  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 850a  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 851a  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,00bh,08bh,003h,08bh,003h,08bh,003h	; 852a  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; 853a  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; 854a  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,001h,08bh,003h,08bh,003h	; 855a  ................
	defb 08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h	; 856a  ................
	defb 08bh,003h,08bh,004h,08bh,00bh,082h	; 857a

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_3: Partitura de la voz 3
;   0x8581..0x8598  (23 bytes)
DATA_partitura_de_la_voz_3:
	defb 085h,064h,080h,009h,08dh,000h,08bh,002h,08bh,005h,08bh,007h,08bh,008h,08bh,002h	; 8581  .d..............
	defb 08bh,008h,08bh,00dh,08bh,002h,082h	; 8591

; ----------------------------------------------------------------------
; DATOS mapa_del_recorrido: Que bloque va en cada sitio; con el bit 7, del
;   reves
;   0x8598..0x9d08  (6000 bytes)
DATA_mapa_del_recorrido:
	defb 00eh,030h,030h,02ah,01ah,081h,081h,016h,081h,017h,024h,01eh,01eh,000h,000h,000h	; 8598  .00*......$.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,030h,027h,025h,017h,081h,081h,016h	; 85a8  .........0'%....
	defb 081h,019h,022h,01ch,01ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85b8  ..".............
	defb 00eh,030h,027h,026h,018h,081h,081h,016h,081h,004h,023h,020h,020h,020h,000h,000h	; 85c8  .0'&......#   ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,030h,027h,026h,005h,091h,091h,091h	; 85d8  .........0'&....
	defb 091h,017h,022h,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85e8  ..".............
	defb 00eh,030h,027h,026h,01ah,081h,081h,016h,081h,019h,022h,024h,024h,024h,000h,000h	; 85f8  .0'&......"$$$..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,030h,027h,025h,017h,046h,091h,091h	; 8608  .........0'%.F..
	defb 046h,004h,022h,01ch,01ch,01ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8618  F.".............
	defb 00eh,02ch,02ch,02fh,018h,081h,081h,016h,081h,004h,022h,023h,020h,020h,000h,000h	; 8628  .,,/......"#  ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,024h,01eh,01eh,005h,081h,081h,016h	; 8638  .........$......
	defb 081h,004h,022h,024h,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8648  .."$............
	defb 00dh,024h,024h,024h,024h,005h,081h,081h,016h,081h,004h,024h,0a2h,01ch,01ch,01ch	; 8658  .$$$$......$....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,01ch,024h,01ch,01ch,01ah,081h,081h	; 8668  ..........$.....
	defb 016h,081h,004h,0a2h,0a3h,0a0h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; 8678  ................
	defb 00dh,001h,001h,017h,000h,03dh,001h,001h,001h,03fh,039h,0a3h,0a0h,0a0h,0a0h,0a0h	; 8688  .....=...?9.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,001h,001h,017h,03ch,036h,03eh,001h	; 8698  ............<6>.
	defb 001h,001h,040h,03ah,017h,017h,017h,017h,001h,000h,000h,000h,000h,000h,000h,000h	; 86a8  ..@:............
	defb 00bh,001h,001h,017h,037h,039h,03dh,001h,001h,001h,03fh,039h,0bah,031h,017h,017h	; 86b8  ....79=...?9.1..
	defb 001h,001h,000h,000h,000h,000h,000h,000h,00ah,001h,001h,017h,037h,039h,036h,03eh	; 86c8  ............796>
	defb 001h,001h,001h,040h,000h,00eh,03dh,017h,001h,001h,000h,000h,000h,000h,000h,000h	; 86d8  ...@..=.........
	defb 009h,026h,021h,017h,037h,039h,036h,035h,001h,001h,001h,03fh,039h,036h,00fh,017h	; 86e8  .&!.7965...?96..
	defb 017h,001h,000h,000h,000h,000h,000h,000h,009h,026h,021h,037h,039h,036h,035h,001h	; 86f8  .........&!7965.
	defb 001h,001h,001h,040h,000h,03dh,017h,017h,001h,000h,000h,000h,000h,000h,000h,000h	; 8708  ...@.=..........
	defb 009h,026h,021h,00eh,036h,035h,001h,001h,001h,001h,037h,039h,036h,03eh,023h,020h	; 8718  .&!.65....796># 
	defb 001h,000h,000h,000h,000h,000h,000h,000h,009h,025h,03ah,00fh,03dh,001h,001h,001h	; 8728  .........%:.=...
	defb 001h,037h,039h,036h,035h,017h,021h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8738  .7965.!.........
	defb 009h,026h,033h,036h,03eh,001h,001h,001h,037h,039h,036h,035h,017h,021h,017h,000h	; 8748  .&36>...7965.!..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,009h,029h,02eh,017h,001h,001h,001h,001h	; 8758  .........)......
	defb 038h,02dh,028h,028h,028h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8768  8-((((..........
	defb 009h,02ch,02fh,031h,001h,001h,001h,001h,0c0h,02bh,030h,030h,030h,000h,000h,000h	; 8778  .,/1.....+000...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,009h,017h,033h,0b6h,0beh,001h,001h,001h	; 8788  ..........3.....
	defb 0bfh,017h,021h,024h,021h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8798  ..!$!...........
	defb 009h,017h,032h,017h,0bdh,001h,001h,001h,001h,0c0h,0bah,023h,020h,021h,000h,000h	; 87a8  ..2........# !..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,009h,017h,017h,017h,021h,0b5h,001h,001h	; 87b8  ............!...
	defb 001h,0bfh,0b9h,024h,024h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87c8  ...$$$..........
	defb 009h,017h,017h,040h,033h,0b6h,0beh,001h,001h,001h,0c0h,0a3h,023h,020h,000h,000h	; 87d8  ...@3.......# ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,009h,017h,037h,039h,033h,03ah,0bdh,001h	; 87e8  ..........793:..
	defb 001h,001h,0bfh,0b9h,022h,017h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87f8  ...."...........
	defb 008h,020h,020h,020h,020h,033h,032h,017h,001h,001h,001h,001h,017h,022h,017h,000h	; 8808  .    32......"..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,01eh,01eh,01eh,01eh,01eh,033h,033h	; 8818  ..............33
	defb 031h,001h,001h,001h,001h,03ch,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h	; 8828  1....<..........
	defb 007h,01ch,01ch,01ch,01ch,01ch,033h,0bah,03dh,001h,001h,001h,001h,017h,024h,024h	; 8838  ......3.=.....$$
	defb 024h,000h,000h,000h,000h,000h,000h,000h,007h,0a0h,0a0h,0a0h,0a0h,0a0h,021h,036h	; 8848  $.............!6
	defb 03eh,001h,001h,001h,001h,03ch,01ch,01ch,01ch,000h,000h,000h,000h,000h,000h,000h	; 8858  >....<..........
	defb 007h,001h,001h,037h,039h,0bah,036h,035h,001h,001h,001h,001h,03fh,039h,0a2h,021h	; 8868  ...79.65....?9.!
	defb 021h,021h,000h,000h,000h,000h,000h,000h,006h,001h,017h,037h,039h,000h,036h,035h	; 8878  !!.........79.65
	defb 001h,001h,012h,001h,001h,040h,000h,0a3h,0a0h,0a0h,0a0h,0a0h,000h,000h,000h,000h	; 8888  .....@..........
	defb 005h,001h,001h,037h,039h,000h,036h,035h,001h,001h,012h,001h,001h,037h,039h,000h	; 8898  ...79.65.....79.
	defb 03dh,017h,001h,000h,000h,000h,000h,000h,004h,001h,017h,037h,039h,000h,036h,035h	; 88a8  =..........79.65
	defb 001h,001h,012h,001h,001h,037h,039h,03ah,036h,03eh,001h,001h,000h,000h,000h,000h	; 88b8  .....79:6>......
	defb 004h,001h,037h,039h,000h,036h,035h,001h,001h,012h,001h,001h,037h,039h,000h,0bah	; 88c8  ..79.65.....79..
	defb 03dh,017h,001h,000h,000h,000h,000h,000h,004h,001h,017h,021h,000h,03dh,001h,001h	; 88d8  =..........!.=..
	defb 012h,001h,001h,037h,039h,000h,000h,036h,03eh,001h,001h,000h,000h,000h,000h,000h	; 88e8  ...79..6>.......
	defb 003h,001h,001h,03ch,021h,036h,03eh,001h,001h,001h,001h,037h,039h,036h,0bbh,0bbh	; 88f8  ...<!6>....796..
	defb 035h,017h,001h,000h,000h,000h,000h,000h,002h,001h,097h,037h,039h,0bah,03dh,001h	; 8908  5..........79.=.
	defb 001h,001h,001h,037h,039h,036h,035h,017h,001h,017h,001h,001h,000h,000h,000h,000h	; 8918  ...7965.........
	defb 002h,001h,03fh,039h,000h,036h,03eh,001h,001h,001h,037h,039h,036h,035h,017h,001h	; 8928  ..?9.6>...7965..
	defb 001h,001h,001h,000h,000h,000h,000h,000h,001h,001h,097h,040h,000h,000h,03dh,001h	; 8938  ...........@..=.
	defb 001h,001h,03fh,039h,036h,035h,017h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; 8948  ..?965..........
	defb 001h,001h,03fh,039h,000h,036h,03eh,001h,001h,001h,040h,000h,034h,001h,001h,001h	; 8958  ..?9.6>...@.4...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,097h,040h,03ah,000h,03dh,001h	; 8968  ...........@:.=.
	defb 001h,001h,03fh,039h,000h,034h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 8978  ..?9.4..........
	defb 000h,001h,037h,039h,0bah,036h,03eh,001h,001h,001h,040h,021h,021h,034h,001h,000h	; 8988  ..79.6>...@!!4..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0b7h,0bbh,0bbh,035h,001h,001h	; 8998  .............5..
	defb 001h,001h,0b7h,0bbh,0bbh,035h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89a8  .....5..........
	defb 000h,001h,001h,08fh,011h,011h,011h,011h,011h,011h,00eh,011h,011h,011h,001h,000h	; 89b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,015h,08eh,001h,001h,001h,001h	; 89c8  ................
	defb 001h,001h,00fh,011h,011h,011h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89d8  ................
	defb 000h,003h,003h,003h,009h,001h,001h,001h,001h,007h,01bh,017h,01fh,003h,000h,000h	; 89e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,002h,00dh,005h,014h,014h,014h	; 89f8  ................
	defb 014h,004h,023h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a08  ..#   ..........
	defb 000h,01eh,01eh,01eh,01ah,001h,001h,001h,001h,017h,022h,021h,024h,021h,000h,000h	; 8a18  .........."!$!..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,01ch,017h,001h,001h,016h	; 8a28  ................
	defb 001h,019h,01eh,01eh,024h,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a38  ....$...........
	defb 000h,01eh,01eh,01eh,018h,001h,001h,016h,001h,017h,01ch,01ch,024h,01ch,000h,000h	; 8a48  ............$...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,024h,024h,024h,01ah,001h,001h,016h	; 8a58  .........$$$....
	defb 001h,019h,0a3h,0a0h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a68  ................
	defb 000h,01ch,01ch,01ch,017h,001h,001h,016h,001h,00bh,006h,017h,017h,006h,000h,000h	; 8a78  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,029h,026h,018h,001h,001h,016h,001h	; 8a88  .........)&.....
	defb 00eh,011h,011h,011h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a98  ................
	defb 001h,030h,026h,005h,001h,001h,016h,001h,00fh,011h,011h,011h,011h,000h,000h,000h	; 8aa8  .0&.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,030h,026h,005h,001h,001h,016h,001h	; 8ab8  .........0&.....
	defb 007h,01bh,017h,01fh,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ac8  ................
	defb 001h,030h,026h,01ah,001h,001h,016h,001h,004h,023h,020h,020h,020h,000h,000h,000h	; 8ad8  .0&......#   ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,030h,025h,017h,001h,001h,016h,001h	; 8ae8  .........0%.....
	defb 017h,022h,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8af8  ."..............
	defb 001h,030h,026h,018h,001h,001h,016h,001h,019h,022h,01ch,01ch,01ch,000h,000h,000h	; 8b08  .0&......"......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,030h,026h,005h,014h,014h,014h,014h	; 8b18  .........0&.....
	defb 004h,01eh,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b28  ................
	defb 001h,029h,026h,005h,001h,001h,016h,001h,017h,024h,024h,024h,024h,024h,000h,000h	; 8b38  .)&......$$$$$..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,030h,026h,005h,001h,001h,016h,001h	; 8b48  .........0&.....
	defb 019h,01ch,01ch,01ch,01ch,01ch,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b58  ................
	defb 001h,030h,026h,005h,001h,001h,016h,001h,004h,0a3h,024h,0a0h,0a0h,0a0h,001h,000h	; 8b68  .0&.......$.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,030h,026h,01ah,001h,001h,016h,001h	; 8b78  .........0&.....
	defb 00bh,00dh,009h,017h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b88  ................
	defb 001h,030h,025h,017h,001h,001h,016h,001h,001h,00bh,002h,009h,017h,001h,001h,000h	; 8b98  .0%.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,02ch,02fh,018h,001h,001h,016h,013h	; 8ba8  .........,/.....
	defb 001h,001h,00bh,00dh,009h,017h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 8bb8  ................
	defb 001h,006h,006h,008h,001h,001h,016h,001h,013h,001h,001h,00bh,002h,009h,001h,001h	; 8bc8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,011h,011h,08fh,001h,001h,016h,001h	; 8bd8  ................
	defb 001h,013h,001h,001h,004h,023h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 8be8  .....#  ........
	defb 001h,001h,001h,08eh,001h,001h,016h,007h,009h,001h,001h,001h,004h,024h,01eh,01eh	; 8bf8  .............$..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,015h,015h,00eh,001h,001h,016h,00bh	; 8c08  ................
	defb 008h,014h,014h,014h,004h,0a2h,01ch,01ch,000h,000h,000h,000h,000h,000h,000h,000h	; 8c18  ................
	defb 001h,011h,011h,00fh,001h,001h,001h,001h,001h,001h,001h,001h,004h,0a3h,0a0h,0a0h	; 8c28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,01fh,01bh,09dh,088h,001h,001h	; 8c38  ................
	defb 001h,012h,001h,00ch,00dh,002h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8c48  ................
	defb 001h,00dh,002h,00dh,002h,021h,001h,001h,012h,001h,007h,00dh,09dh,002h,002h,000h	; 8c58  .....!..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,029h,02eh,002h,005h,001h,001h,016h	; 8c68  .........)......
	defb 001h,004h,023h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8c78  ..#   ..........
	defb 002h,030h,02ah,00dh,005h,001h,001h,016h,001h,004h,022h,01eh,01eh,01eh,000h,000h	; 8c88  .0*.......".....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,029h,02eh,01ah,001h,001h,016h,001h	; 8c98  .........)......
	defb 017h,022h,024h,024h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ca8  ."$$$...........
	defb 003h,030h,025h,017h,001h,001h,016h,001h,019h,022h,01ch,01ch,01ch,000h,000h,000h	; 8cb8  .0%......"......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,030h,02ah,018h,014h,014h,014h,014h	; 8cc8  .........0*.....
	defb 004h,0a4h,0a4h,0a4h,0a4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8cd8  ................
	defb 003h,030h,02ah,01ah,001h,001h,016h,001h,017h,0a2h,09eh,09eh,01eh,09eh,01eh,09eh	; 8ce8  .0*.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,030h,025h,017h,001h,001h,016h,001h	; 8cf8  .........0%.....
	defb 019h,0a2h,09ch,09ch,01ch,09ch,01ch,09ch,000h,000h,000h,000h,000h,000h,000h,000h	; 8d08  ................
	defb 003h,030h,02ah,018h,001h,001h,016h,001h,021h,0a3h,0a0h,0a0h,01ch,01ch,01ch,01ch	; 8d18  .0*.....!.......
	defb 01ch,000h,000h,000h,000h,000h,000h,000h,003h,02ch,02fh,005h,001h,001h,001h,001h	; 8d28  .........,/.....
	defb 087h,01dh,006h,002h,002h,0a3h,0a0h,01ch,01ch,000h,000h,000h,000h,000h,000h,000h	; 8d38  ................
	defb 003h,002h,002h,005h,001h,001h,013h,001h,001h,001h,001h,00bh,00dh,01dh,0a3h,024h	; 8d48  ...............$
	defb 024h,024h,000h,000h,000h,000h,000h,000h,003h,002h,002h,00dh,009h,001h,001h,001h	; 8d58  $$..............
	defb 001h,001h,001h,001h,00bh,002h,002h,0a3h,01ch,01ch,01ch,000h,000h,000h,000h,000h	; 8d68  ................
	defb 003h,01eh,01eh,01eh,00dh,009h,001h,001h,015h,015h,015h,001h,001h,00bh,00dh,002h	; 8d78  ................
	defb 0a3h,024h,024h,024h,000h,000h,000h,000h,003h,01ch,01ch,01ch,002h,00dh,009h,001h	; 8d88  .$$$............
	defb 001h,001h,001h,001h,092h,001h,00bh,002h,021h,0a3h,01ch,01ch,01ch,000h,000h,000h	; 8d98  ........!.......
	defb 003h,01eh,01eh,01eh,01eh,01eh,00dh,01bh,017h,01fh,009h,001h,001h,092h,001h,00bh	; 8da8  ................
	defb 00dh,002h,0a3h,024h,024h,000h,000h,000h,004h,0a4h,0a4h,0a4h,0a4h,002h,002h,018h	; 8db8  ...$$...........
	defb 09dh,09dh,088h,001h,001h,001h,001h,045h,002h,02dh,028h,028h,000h,000h,000h,000h	; 8dc8  .......E.-((....
	defb 004h,01ch,01ch,01ch,01ch,020h,024h,024h,020h,01eh,01eh,009h,081h,081h,001h,08fh	; 8dd8  ..... $$ .......
	defb 004h,02bh,030h,030h,000h,000h,000h,000h,005h,024h,024h,024h,020h,020h,020h,020h	; 8de8  .+00.....$$$    
	defb 01ch,01ch,01ah,081h,081h,016h,08eh,017h,02bh,030h,030h,000h,000h,000h,000h,000h	; 8df8  ........+00.....
	defb 008h,002h,01eh,01eh,01eh,01eh,01eh,017h,081h,081h,016h,081h,019h,02bh,030h,030h	; 8e08  .............+00
	defb 000h,000h,000h,000h,000h,000h,000h,000h,009h,0a4h,0a4h,0a4h,0a4h,0a4h,018h,014h	; 8e18  ................
	defb 014h,014h,014h,004h,023h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e28  ....#  .........
	defb 009h,01ch,01ch,01ch,01ch,01ch,005h,081h,081h,016h,081h,017h,0a4h,0a4h,0a4h,0a4h	; 8e38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,002h,002h,002h,002h,002h,002h,008h	; 8e48  ................
	defb 011h,011h,011h,011h,03ch,0a3h,0a0h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h	; 8e58  ....<...........
	defb 008h,002h,01eh,01eh,002h,00dh,00ah,001h,081h,081h,081h,081h,0c0h,0bah,033h,034h	; 8e68  ..............34
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,002h,01ch,01ch,002h,00ah,081h,081h	; 8e78  ................
	defb 081h,081h,081h,081h,0bfh,0b9h,032h,017h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e88  ......2.........
	defb 008h,006h,006h,006h,008h,081h,081h,081h,081h,081h,081h,081h,081h,038h,033h,031h	; 8e98  .............831
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,001h,011h,011h,00eh,081h,081h,03fh	; 8ea8  ...............?
	defb 03bh,0b5h,081h,081h,081h,038h,01eh,01eh,097h,000h,000h,000h,000h,000h,000h,000h	; 8eb8  ;....8..........
	defb 008h,001h,081h,081h,00fh,081h,081h,040h,021h,097h,081h,081h,081h,0c0h,01ch,01ch	; 8ec8  .......@!.......
	defb 031h,000h,000h,000h,000h,000h,000h,000h,008h,001h,015h,015h,08fh,081h,081h,0b8h	; 8ed8  1...............
	defb 0bah,031h,081h,081h,081h,0bfh,0b9h,032h,097h,000h,000h,000h,000h,000h,000h,000h	; 8ee8  .1.....2........
	defb 008h,001h,081h,081h,08eh,081h,081h,0b7h,0b9h,03dh,081h,081h,081h,081h,017h,033h	; 8ef8  .........=.....3
	defb 031h,000h,000h,000h,000h,000h,000h,000h,009h,037h,03bh,03bh,0beh,081h,081h,0b7h	; 8f08  1........7;;....
	defb 03eh,081h,081h,081h,081h,03ch,032h,097h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f18  >....<2.........
	defb 009h,0b7h,0b9h,000h,0bdh,081h,081h,081h,081h,081h,081h,081h,03fh,039h,033h,031h	; 8f28  ............?931
	defb 000h,000h,000h,000h,000h,000h,000h,000h,009h,017h,0b7h,0b9h,0b6h,0b5h,081h,081h	; 8f38  ................
	defb 081h,081h,081h,081h,040h,03ah,032h,097h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f48  ....@:2.........
	defb 009h,020h,020h,020h,024h,034h,081h,081h,081h,081h,081h,03fh,039h,023h,020h,020h	; 8f58  .   $4.....?9#  
	defb 020h,000h,000h,000h,000h,000h,000h,000h,00ah,01eh,01eh,01eh,034h,081h,081h,081h	; 8f68   ...........4...
	defb 081h,081h,040h,03ah,021h,01eh,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h	; 8f78  ..@:!...........
	defb 00ah,01ch,01ch,01ch,0b6h,0beh,081h,081h,081h,081h,038h,0bah,0a2h,01ch,01ch,01ch	; 8f88  ..........8.....
	defb 01ch,01ch,01ch,01ch,000h,000h,000h,000h,00ah,0a0h,0a0h,000h,000h,0bdh,081h,081h	; 8f98  ................
	defb 081h,081h,0b7h,0b9h,0a3h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,000h,000h,000h,000h	; 8fa8  ................
	defb 00dh,03ah,0b6h,0beh,081h,081h,081h,081h,0b7h,0bbh,0bbh,0bbh,0b9h,0b6h,0b5h,017h	; 8fb8  .:..............
	defb 001h,000h,000h,000h,000h,000h,000h,000h,00dh,0bah,000h,0bdh,081h,081h,001h,001h	; 8fc8  ................
	defb 001h,001h,001h,001h,0b7h,0b9h,0b6h,0beh,001h,001h,000h,000h,000h,000h,000h,000h	; 8fd8  ................
	defb 00eh,021h,0b6h,0beh,081h,001h,001h,001h,001h,001h,001h,001h,0c0h,000h,0bdh,017h	; 8fe8  .!..............
	defb 001h,000h,000h,000h,000h,000h,000h,000h,00fh,03ah,0bdh,081h,001h,001h,001h,001h	; 8ff8  .........:......
	defb 001h,001h,001h,0bfh,0b9h,0b6h,0b5h,017h,001h,000h,000h,000h,000h,000h,000h,000h	; 9008  ................
	defb 00fh,033h,0b6h,0b5h,001h,001h,001h,001h,001h,001h,001h,001h,0c0h,000h,0b6h,0beh	; 9018  .3..............
	defb 001h,000h,000h,000h,000h,000h,000h,000h,00fh,033h,000h,0b6h,03bh,03bh,03bh,03bh	; 9028  .........3..;;;;
	defb 0b5h,001h,001h,001h,0bfh,0b9h,000h,0bdh,017h,001h,000h,000h,000h,000h,000h,000h	; 9038  ................
	defb 00eh,028h,028h,028h,028h,028h,028h,028h,02eh,0b6h,0beh,001h,001h,001h,0c0h,000h	; 9048  .(((((((........
	defb 0b6h,0beh,001h,001h,000h,000h,000h,000h,00eh,030h,030h,030h,030h,030h,030h,030h	; 9058  .........0000000
	defb 02ah,000h,0bdh,001h,001h,001h,0bfh,0b9h,03ah,0bdh,017h,001h,000h,000h,000h,000h	; 9068  *.......:.......
	defb 011h,030h,030h,030h,030h,02ah,03ah,0b6h,0beh,001h,001h,001h,038h,02dh,028h,028h	; 9078  .0000*:.....8-((
	defb 028h,000h,000h,000h,000h,000h,000h,000h,012h,030h,030h,0ach,0ach,0ach,02eh,0bdh	; 9088  (........00.....
	defb 001h,001h,001h,017h,02bh,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9098  ....+00.........
	defb 013h,030h,0b0h,0b0h,0b0h,025h,017h,001h,001h,001h,03ch,02bh,030h,030h,000h,000h	; 90a8  .0...%....<+00..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,030h,030h,0b0h,0b0h,0b0h,02ah,031h	; 90b8  .........00...*1
	defb 001h,001h,001h,017h,02bh,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90c8  ....+00.........
	defb 012h,030h,030h,0b0h,0b0h,0b0h,025h,017h,001h,001h,001h,03ch,02bh,030h,030h,000h	; 90d8  .00...%....<+00.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,030h,030h,030h,0b0h,0b0h,0b0h,02ah	; 90e8  .........000...*
	defb 031h,001h,001h,001h,017h,02bh,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; 90f8  1....+00........
	defb 010h,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02fh,03dh,001h,001h,001h,03ch,02bh,030h	; 9108  .,,,,,,,/=...<+0
	defb 030h,000h,000h,000h,000h,000h,000h,000h,00fh,001h,001h,017h,037h,039h,0bah,000h	; 9118  0...........79..
	defb 0bah,036h,03eh,001h,001h,001h,038h,02bh,030h,030h,000h,000h,000h,000h,000h,000h	; 9128  .6>...8+00......
	defb 00eh,001h,001h,017h,037h,039h,036h,0bbh,0bbh,0bbh,035h,001h,001h,001h,03fh,039h	; 9138  ....796...5...?9
	defb 02bh,030h,030h,000h,000h,000h,000h,000h,00dh,001h,001h,017h,037h,039h,036h,035h	; 9148  +00.........7965
	defb 001h,001h,001h,001h,001h,001h,001h,040h,021h,02bh,030h,030h,000h,000h,000h,000h	; 9158  .......@!+00....
	defb 00ch,001h,001h,017h,037h,039h,036h,035h,001h,001h,001h,001h,001h,001h,001h,03fh	; 9168  ....7965.......?
	defb 039h,000h,02bh,030h,030h,000h,000h,000h,00bh,001h,001h,017h,037h,039h,036h,035h	; 9178  9.+00.......7965
	defb 001h,001h,001h,001h,001h,001h,001h,001h,040h,03ah,03ah,02bh,030h,030h,000h,000h	; 9188  ........@::+00..
	defb 00bh,001h,017h,037h,039h,036h,035h,001h,001h,001h,001h,001h,001h,001h,001h,037h	; 9198  ...7965........7
	defb 023h,020h,01eh,01eh,030h,030h,000h,000h,00bh,001h,037h,039h,036h,035h,001h,001h	; 91a8  # ..00....7965..
	defb 001h,001h,037h,03bh,03bh,03bh,03bh,039h,022h,024h,024h,024h,030h,030h,000h,000h	; 91b8  ..7;;;;9"$$$00..
	defb 00ah,001h,03fh,039h,000h,03dh,001h,001h,001h,001h,037h,039h,03ah,000h,000h,021h	; 91c8  ..?9.=....79:..!
	defb 03ah,024h,0a0h,01ch,01ch,030h,030h,000h,00ah,017h,040h,03ah,036h,03eh,001h,001h	; 91d8  :$...00...@:6>..
	defb 001h,037h,023h,020h,020h,01eh,01eh,020h,020h,020h,020h,020h,000h,000h,000h,000h	; 91e8  .7#  ..     ....
	defb 009h,001h,03fh,039h,0bah,03dh,001h,001h,001h,03fh,039h,022h,01eh,01eh,01eh,01eh	; 91f8  ..?9.=...?9"....
	defb 01eh,01eh,000h,000h,000h,000h,000h,000h,009h,017h,040h,000h,036h,03eh,001h,001h	; 9208  ..........@.6>..
	defb 001h,040h,000h,024h,024h,024h,024h,024h,024h,024h,000h,000h,000h,000h,000h,000h	; 9218  .@.$$$$$$$......
	defb 008h,001h,03fh,039h,000h,03dh,001h,001h,001h,03fh,039h,036h,022h,01ch,01ch,01ch	; 9228  ..?9.=...?96"...
	defb 01ch,01ch,01ch,000h,000h,000h,000h,000h,008h,017h,040h,000h,036h,03eh,001h,001h	; 9238  ..........@.6>..
	defb 001h,040h,000h,03dh,024h,024h,024h,01ch,01ch,000h,000h,000h,000h,000h,000h,000h	; 9248  .@.=$$$.........
	defb 007h,001h,03fh,039h,021h,03dh,001h,001h,001h,03fh,039h,036h,03eh,022h,000h,000h	; 9258  ..?9!=...?96>"..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,028h,028h,02eh,036h,03eh,001h,001h	; 9268  .........((.6>..
	defb 001h,040h,036h,035h,017h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9278  .@65."..........
	defb 007h,030h,030h,025h,017h,011h,011h,011h,011h,017h,023h,020h,020h,022h,000h,000h	; 9288  .00%......#  "..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,030h,027h,026h,018h,001h,001h,016h	; 9298  .........0'&....
	defb 001h,019h,022h,01eh,01eh,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92a8  ..".."..........
	defb 007h,030h,027h,026h,01ah,001h,001h,016h,001h,004h,022h,01ch,01ch,000h,000h,000h	; 92b8  .0'&......".....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,030h,030h,025h,017h,001h,001h,016h	; 92c8  .........00%....
	defb 001h,004h,023h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92d8  ..#  ...........
	defb 007h,030h,030h,02ah,018h,014h,014h,014h,014h,004h,022h,01eh,01eh,000h,000h,000h	; 92e8  .00*......".....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,030h,030h,02ah,005h,001h,001h,016h	; 92f8  .........00*....
	defb 001h,004h,022h,024h,024h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9308  .."$$$..........
	defb 007h,030h,030h,02ah,005h,00eh,001h,016h,001h,004h,022h,01ch,01ch,01ch,000h,000h	; 9318  .00*......".....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,030h,030h,02ah,005h,00fh,001h,016h	; 9328  .........00*....
	defb 001h,017h,023h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9338  ..#  ...........
	defb 007h,030h,030h,02ah,005h,001h,001h,016h,001h,019h,022h,01eh,01eh,000h,000h,000h	; 9348  .00*......".....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,030h,030h,02ah,01ah,001h,001h,016h	; 9358  .........00*....
	defb 001h,004h,022h,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9368  ..".............
	defb 007h,030h,030h,025h,017h,001h,001h,016h,001h,004h,024h,01ch,01ch,01ch,01ch,01ch	; 9378  .00%......$.....
	defb 01ch,000h,000h,000h,000h,000h,000h,000h,007h,030h,030h,02ah,018h,014h,014h,014h	; 9388  .........00*....
	defb 014h,004h,0a3h,024h,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,0a2h,024h,024h,000h	; 9398  ...$.........$$.
	defb 007h,030h,030h,02ah,005h,001h,001h,016h,001h,00bh,00dh,0a3h,024h,0a0h,01ch,01ch	; 93a8  .00*........$...
	defb 0a0h,0a0h,0a0h,0a0h,0a2h,024h,024h,000h,007h,030h,030h,02ah,005h,001h,001h,001h	; 93b8  .....$$..00*....
	defb 001h,001h,00bh,006h,006h,006h,006h,002h,00dh,002h,002h,01dh,0a2h,024h,024h,000h	; 93c8  .............$$.
	defb 007h,030h,030h,02ah,005h,001h,001h,001h,013h,001h,001h,001h,001h,001h,001h,00bh	; 93d8  .00*............
	defb 002h,00dh,002h,002h,0a3h,0a0h,0a0h,000h,007h,030h,030h,02ah,00dh,009h,001h,001h	; 93e8  .........00*....
	defb 001h,001h,001h,001h,001h,001h,001h,001h,00bh,002h,00dh,002h,002h,0a2h,024h,024h	; 93f8  ..............$$
	defb 007h,030h,02ch,02fh,09dh,00dh,009h,001h,001h,001h,015h,015h,015h,015h,001h,001h	; 9408  .0,/............
	defb 001h,00bh,002h,00dh,002h,0a2h,024h,024h,007h,01eh,01eh,01eh,01eh,01eh,00dh,009h	; 9418  ......$$........
	defb 001h,001h,001h,001h,001h,001h,001h,013h,001h,001h,045h,002h,00dh,0a3h,0a0h,0a0h	; 9428  ..........E.....
	defb 008h,01ch,01ch,01ch,01ch,002h,00dh,003h,01bh,017h,01fh,003h,009h,001h,001h,001h	; 9438  ................
	defb 001h,044h,004h,023h,020h,020h,020h,000h,009h,021h,029h,028h,02eh,01ah,023h,020h	; 9448  .D.#   ..!)(..# 
	defb 020h,020h,020h,024h,009h,001h,001h,016h,001h,017h,022h,01eh,01eh,000h,000h,000h	; 9458     $......".....
	defb 00ah,030h,027h,025h,017h,01eh,01eh,01eh,01eh,01eh,01eh,01ah,001h,001h,016h,001h	; 9468  .0'%............
	defb 019h,022h,01ch,01ch,000h,000h,000h,000h,00ah,030h,027h,026h,018h,024h,024h,024h	; 9478  .".......0'&.$$$
	defb 024h,024h,024h,017h,001h,001h,016h,001h,004h,01eh,01eh,01eh,000h,000h,000h,000h	; 9488  $$$.............
	defb 00bh,027h,026h,002h,0a3h,0a0h,0a3h,0a0h,01ch,01ch,018h,001h,001h,016h,001h,004h	; 9498  .'&.............
	defb 01ch,01ch,01ch,000h,000h,000h,000h,000h,00bh,027h,026h,002h,002h,002h,006h,006h	; 94a8  .........'&.....
	defb 006h,006h,008h,001h,001h,016h,001h,021h,0a3h,0a0h,0a0h,000h,000h,000h,000h,000h	; 94b8  .......!........
	defb 00bh,027h,026h,002h,00dh,043h,042h,001h,001h,001h,001h,001h,001h,016h,001h,087h	; 94c8  .'&..CB.........
	defb 01dh,006h,006h,000h,000h,000h,000h,000h,00bh,027h,026h,002h,041h,001h,001h,001h	; 94d8  .........'&.A...
	defb 001h,001h,001h,001h,001h,001h,001h,08fh,001h,001h,001h,000h,000h,000h,000h,000h	; 94e8  ................
	defb 00bh,027h,026h,01ah,010h,001h,001h,001h,015h,015h,015h,015h,015h,015h,015h,08eh	; 94f8  .'&.............
	defb 015h,015h,015h,000h,000h,000h,000h,000h,00bh,027h,025h,017h,001h,001h,001h,001h	; 9508  .........'%.....
	defb 001h,001h,001h,001h,001h,001h,001h,00eh,001h,001h,001h,000h,000h,000h,000h,000h	; 9518  ................
	defb 00bh,030h,02ah,018h,001h,001h,016h,001h,007h,01bh,017h,01fh,01bh,017h,01fh,00fh	; 9528  .0*.............
	defb 007h,003h,003h,003h,000h,000h,000h,000h,00bh,02ch,02fh,005h,001h,001h,016h,001h	; 9538  .........,/.....
	defb 004h,023h,01eh,01eh,020h,020h,01eh,01eh,01eh,020h,020h,000h,000h,000h,000h,000h	; 9548  .#..  ...  .....
	defb 00bh,002h,01dh,005h,001h,001h,016h,001h,004h,024h,024h,024h,024h,024h,024h,024h	; 9558  .........$$$$$$$
	defb 024h,024h,024h,000h,000h,000h,000h,000h,00bh,002h,002h,005h,001h,001h,016h,001h	; 9568  $$$.............
	defb 017h,0a2h,01ch,01ch,024h,024h,01ch,01ch,01ch,000h,000h,000h,000h,000h,000h,000h	; 9578  ....$$..........
	defb 00bh,029h,02eh,005h,001h,001h,016h,001h,019h,0a2h,01eh,01eh,024h,024h,024h,024h	; 9588  .)..........$$$$
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00bh,030h,02ah,01ah,014h,014h,014h,014h	; 9598  .........0*.....
	defb 004h,024h,024h,024h,024h,024h,024h,024h,000h,000h,000h,000h,000h,000h,000h,000h	; 95a8  .$$$$$$$........
	defb 00bh,027h,025h,017h,001h,001h,016h,001h,004h,0a3h,01ch,01ch,0a0h,0a0h,0a0h,000h	; 95b8  .'%.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00bh,027h,026h,018h,001h,001h,001h,001h	; 95c8  .........'&.....
	defb 00bh,00dh,002h,002h,002h,002h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95d8  ................
	defb 00bh,027h,026h,00dh,08ah,001h,001h,013h,001h,00bh,00dh,002h,023h,01eh,01eh,000h	; 95e8  .'&.........#...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00bh,027h,026h,002h,00dh,009h,001h,001h	; 95f8  .........'&.....
	defb 001h,001h,045h,00dh,024h,024h,024h,024h,024h,000h,000h,000h,000h,000h,000h,000h	; 9608  ..E.$$$$$.......
	defb 00bh,027h,026h,09dh,002h,00dh,009h,001h,001h,016h,044h,08fh,0a3h,01ch,01ch,0a0h	; 9618  .'&.......D.....
	defb 0a0h,000h,000h,000h,000h,000h,000h,000h,00bh,01eh,01eh,01eh,01eh,01eh,01ah,001h	; 9628  ................
	defb 001h,016h,001h,08eh,0b9h,000h,0bah,023h,020h,020h,020h,000h,000h,000h,000h,000h	; 9638  .......#   .....
	defb 00ch,024h,024h,024h,024h,017h,001h,001h,016h,001h,001h,0b7h,0b9h,000h,024h,01eh	; 9648  .$$$$.........$.
	defb 01eh,01eh,000h,000h,000h,000h,000h,000h,00ch,01ch,01ch,01ch,01ch,018h,001h,001h	; 9658  ................
	defb 016h,001h,001h,001h,0c0h,000h,0a2h,01ch,01ch,01ch,000h,000h,000h,000h,000h,000h	; 9668  ................
	defb 00ch,01ch,01ch,01ch,006h,008h,001h,001h,001h,001h,001h,001h,0bfh,0b9h,0a3h,0a0h	; 9678  ................
	defb 0a0h,0a0h,000h,000h,000h,000h,000h,000h,00ch,011h,011h,011h,08fh,091h,091h,091h	; 9688  ................
	defb 091h,091h,011h,011h,011h,0b7h,0b9h,03ah,017h,000h,000h,000h,000h,000h,000h,000h	; 9698  .......:........
	defb 00ch,001h,08fh,001h,08eh,001h,001h,001h,001h,007h,003h,009h,001h,001h,017h,033h	; 96a8  ...............3
	defb 031h,000h,000h,000h,000h,000h,000h,000h,00ch,08fh,08eh,001h,00eh,001h,001h,016h	; 96b8  1...............
	defb 001h,004h,01eh,01eh,001h,016h,03ch,032h,017h,000h,000h,000h,000h,000h,000h,000h	; 96c8  ......<2........
	defb 00ch,08eh,03bh,0b5h,00fh,081h,001h,016h,001h,017h,024h,024h,001h,016h,038h,033h	; 96d8  ..;.......$$..83
	defb 031h,000h,000h,000h,000h,000h,000h,000h,00ch,037h,03ah,0b6h,03bh,0b5h,001h,016h	; 96e8  1........7:.;...
	defb 081h,019h,01ch,01ch,001h,016h,017h,032h,017h,000h,000h,000h,000h,000h,000h,000h	; 96f8  .......2........
	defb 00ch,039h,032h,017h,03ah,034h,001h,016h,001h,00bh,006h,008h,001h,001h,03ch,033h	; 9708  .92.:4........<3
	defb 031h,000h,000h,000h,000h,000h,000h,000h,00dh,032h,017h,024h,017h,001h,001h,081h	; 9718  1........2.$....
	defb 001h,081h,081h,001h,03fh,023h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h	; 9728  ....?#    ......
	defb 00eh,021h,021h,031h,001h,001h,013h,001h,081h,012h,001h,040h,024h,01eh,01eh,01eh	; 9738  .!!1.......@$...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,017h,038h,0b6h,0beh,001h,001h,001h	; 9748  ..........8.....
	defb 001h,081h,001h,038h,022h,024h,024h,024h,000h,000h,000h,000h,000h,000h,000h,000h	; 9758  ...8"$$$........
	defb 00eh,017h,017h,021h,0bdh,001h,001h,001h,001h,081h,001h,038h,024h,01ch,01ch,01ch	; 9768  ...!.......8$...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,017h,03ch,017h,0b6h,0b5h,081h,081h	; 9778  ..........<.....
	defb 081h,081h,001h,038h,0a3h,0a0h,0a0h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h	; 9788  ...8............
	defb 00eh,017h,01eh,01eh,01eh,01eh,0b5h,081h,081h,081h,081h,0b7h,0b9h,000h,0b6h,0b5h	; 9798  ................
	defb 017h,017h,000h,000h,000h,000h,000h,000h,00fh,024h,024h,024h,024h,0b6h,0beh,081h	; 97a8  .........$$$$...
	defb 081h,081h,081h,0b7h,0b9h,0a1h,0b6h,0b5h,017h,017h,000h,000h,000h,000h,000h,000h	; 97b8  ................
	defb 00fh,01ch,01ch,01ch,01ch,000h,0bdh,081h,081h,081h,081h,081h,0c0h,080h,03ah,0b6h	; 97c8  ..............:.
	defb 0b5h,017h,000h,000h,000h,000h,000h,000h,00fh,001h,001h,017h,0b7h,0b9h,0b6h,0b5h	; 97d8  ................
	defb 081h,081h,081h,081h,0bfh,0b9h,032h,017h,017h,000h,000h,000h,000h,000h,000h,000h	; 97e8  ......2.........
	defb 010h,001h,001h,017h,0b7h,0b9h,0b6h,0b5h,081h,081h,081h,081h,0c0h,032h,017h,017h	; 97f8  .............2..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,001h,001h,017h,0b7h,0b9h,0b6h,0b5h	; 9808  ................
	defb 081h,081h,081h,0bfh,017h,023h,021h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 9818  .....#! ........
	defb 012h,001h,001h,017h,0b7h,0b9h,0b6h,0beh,081h,081h,081h,03ch,024h,024h,024h,000h	; 9828  ...........<$$$.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,013h,001h,001h,017h,0b7h,0b9h,0bdh,081h	; 9838  ................
	defb 081h,081h,017h,0a3h,0a0h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9848  ................
	defb 014h,001h,021h,029h,02eh,005h,091h,091h,091h,019h,02dh,028h,028h,030h,030h,000h	; 9858  ..!)......-((00.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,030h,028h,028h,02ah,005h,094h,094h	; 9868  .........0((*...
	defb 094h,004h,02bh,030h,030h,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9878  ..+0000.........
	defb 014h,02ch,02ch,02ch,02fh,005h,091h,091h,091h,004h,02bh,030h,030h,030h,030h,000h	; 9888  .,,,/.....+0000.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,001h,001h,001h,017h,037h,039h,03dh	; 9898  .............79=
	defb 081h,081h,081h,017h,023h,020h,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h	; 98a8  ....# ..........
	defb 011h,001h,001h,001h,017h,037h,039h,036h,03eh,001h,001h,081h,03ch,022h,021h,01ch	; 98b8  .....796>...<"!.
	defb 01ch,01ch,000h,000h,000h,000h,000h,000h,011h,001h,001h,017h,037h,039h,036h,035h	; 98c8  ............7965
	defb 001h,001h,001h,03fh,039h,022h,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h	; 98d8  ...?9"..........
	defb 010h,001h,001h,017h,037h,039h,036h,035h,001h,001h,001h,001h,040h,000h,022h,024h	; 98e8  ....7965....@."$
	defb 024h,024h,000h,000h,000h,000h,000h,000h,010h,01eh,01eh,024h,01eh,017h,035h,001h	; 98f8  $$.........$..5.
	defb 001h,001h,001h,037h,039h,03ah,022h,01ch,01ch,01ch,000h,000h,000h,000h,000h,000h	; 9908  ...79:".........
	defb 00fh,017h,01ch,01ch,024h,01ch,035h,001h,001h,001h,001h,037h,017h,01eh,01eh,022h	; 9918  ....$.5....7..."
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,017h,03ah,021h,036h,035h,001h,001h	; 9928  ..........:!65..
	defb 001h,001h,037h,039h,031h,024h,024h,022h,000h,000h,000h,000h,000h,000h,000h,000h	; 9938  ..791$$"........
	defb 00fh,017h,033h,0bah,03dh,001h,001h,001h,001h,03fh,039h,03ah,034h,01ch,01ch,022h	; 9948  ..3.=....?9:4.."
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,017h,033h,036h,03eh,001h,001h,001h	; 9958  ..........36>...
	defb 001h,040h,000h,033h,034h,017h,017h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9968  .@.34...........
	defb 00fh,017h,032h,017h,001h,001h,001h,001h,03fh,021h,000h,032h,017h,017h,017h,000h	; 9978  ..2.....?!.2....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,017h,033h,031h,001h,001h,001h,001h	; 9988  ..........31....
	defb 040h,000h,000h,033h,031h,017h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9998  @..31...........
	defb 00fh,017h,032h,017h,001h,001h,001h,001h,038h,01eh,01eh,01eh,017h,000h,000h,000h	; 99a8  ..2.....8.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,017h,017h,033h,031h,001h,001h,001h	; 99b8  ...........31...
	defb 001h,017h,024h,024h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99c8  ..$$$...........
	defb 00eh,017h,017h,033h,034h,001h,001h,001h,00eh,03ch,01ch,01ch,01ch,000h,000h,000h	; 99d8  ...34....<......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,01eh,01eh,0bah,03dh,001h,001h,001h	; 99e8  ............=...
	defb 00fh,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99f8  .8..............
	defb 00eh,01ch,01ch,036h,03eh,001h,001h,001h,007h,003h,003h,003h,000h,000h,000h,000h	; 9a08  ...6>...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,030h,029h,02eh,005h,091h,091h,091h	; 9a18  .........0).....
	defb 091h,004h,02dh,028h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a28  ..-((...........
	defb 00dh,030h,028h,02ah,01ah,001h,001h,016h,001h,004h,02bh,028h,028h,000h,000h,000h	; 9a38  .0(*......+((...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,030h,030h,02ah,017h,001h,001h,016h	; 9a48  .........00*....
	defb 001h,017h,02bh,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a58  ..+00...........
	defb 00dh,030h,030h,02ah,018h,001h,001h,016h,001h,019h,02bh,030h,030h,000h,000h,000h	; 9a68  .00*......+00...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,030h,030h,02ah,005h,001h,001h,016h	; 9a78  .........00*....
	defb 001h,004h,02bh,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a88  ..+00...........
	defb 00dh,02ch,02ch,02fh,005h,094h,094h,094h,094h,004h,02bh,030h,030h,000h,000h,000h	; 9a98  .,,/......+00...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,01eh,01eh,01eh,01ah,001h,001h,016h	; 9aa8  ................
	defb 001h,004h,02bh,028h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ab8  ..+((...........
	defb 00dh,01ch,01ch,01ch,017h,001h,001h,016h,001h,017h,023h,020h,024h,020h,020h,000h	; 9ac8  ..........# $  .
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,027h,026h,002h,018h,001h,001h,016h	; 9ad8  .........'&.....
	defb 001h,019h,01eh,01eh,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h	; 9ae8  ................
	defb 00dh,027h,026h,002h,005h,08fh,001h,016h,001h,004h,024h,024h,024h,024h,024h,024h	; 9af8  .'&.......$$$$$$
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,027h,025h,00dh,005h,08eh,001h,016h	; 9b08  .........'%.....
	defb 001h,004h,01ch,01ch,01ch,01ch,01ch,01ch,000h,000h,000h,000h,000h,000h,000h,000h	; 9b18  ................
	defb 00dh,027h,026h,002h,005h,081h,001h,016h,001h,00bh,00dh,002h,00dh,002h,002h,002h	; 9b28  .'&.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,027h,026h,002h,00dh,009h,001h,001h	; 9b38  .........'&.....
	defb 001h,001h,045h,01dh,023h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b48  ..E.#   ........
	defb 009h,002h,002h,002h,002h,027h,026h,002h,002h,00dh,009h,001h,001h,001h,044h,004h	; 9b58  .....'&.......D.
	defb 022h,01eh,01eh,01eh,000h,000h,000h,000h,007h,01eh,01eh,002h,024h,01eh,024h,01eh	; 9b68  "...........$.$.
	defb 01eh,024h,01eh,01eh,005h,001h,001h,001h,001h,004h,022h,024h,024h,000h,000h,000h	; 9b78  .$........"$$...
	defb 005h,030h,02ah,01ch,01ch,002h,01ch,01ch,0a0h,01ch,01ch,0a0h,01ch,01ch,005h,094h	; 9b88  .0*.............
	defb 094h,094h,094h,004h,022h,01ch,01ch,01ch,005h,030h,02ah,002h,002h,002h,00dh,006h	; 9b98  ...."....0*.....
	defb 006h,006h,006h,006h,006h,006h,008h,001h,001h,001h,001h,004h,01eh,01eh,01eh,000h	; 9ba8  ................
	defb 005h,02ch,02fh,021h,002h,00dh,043h,042h,001h,001h,001h,001h,001h,001h,001h,001h	; 9bb8  .,/!..CB........
	defb 001h,001h,00eh,004h,024h,024h,024h,000h,005h,002h,002h,002h,00dh,00ah,001h,001h	; 9bc8  ....$$$.........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,00fh,004h,01ch,01ch,01ch,000h	; 9bd8  ................
	defb 005h,029h,02eh,021h,041h,001h,001h,001h,001h,001h,015h,015h,015h,015h,001h,001h	; 9be8  .).!A...........
	defb 001h,001h,0c5h,002h,002h,002h,002h,002h,005h,030h,02ah,005h,010h,001h,001h,001h	; 9bf8  .........0*.....
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,00ch,09dh,002h,023h,020h,020h,020h	; 9c08  ............#   
	defb 005h,02ch,02fh,005h,001h,001h,001h,001h,007h,003h,01bh,017h,01fh,003h,003h,003h	; 9c18  .,/.............
	defb 003h,00dh,002h,002h,022h,021h,020h,020h,005h,002h,002h,005h,001h,001h,001h,001h	; 9c28  ...."!  ........
	defb 004h,023h,020h,020h,01eh,01eh,01eh,020h,020h,01eh,01eh,01eh,022h,022h,000h,000h	; 9c38  .#  ...  ...""..
	defb 005h,029h,02eh,01ah,001h,001h,016h,001h,017h,022h,024h,024h,024h,024h,024h,024h	; 9c48  .)......."$$$$$$
	defb 024h,01ch,01ch,01ch,022h,022h,000h,000h,004h,030h,027h,025h,017h,001h,001h,016h	; 9c58  $...""...0'%....
	defb 001h,019h,022h,01eh,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h	; 9c68  ..".............
	defb 004h,030h,027h,026h,018h,001h,001h,016h,001h,004h,022h,01ch,01ch,01ch,01ch,000h	; 9c78  .0'&......".....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,030h,027h,026h,005h,001h,001h,016h	; 9c88  .........0'&....
	defb 001h,004h,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c98  ................
	defb 004h,030h,027h,026h,01ah,011h,011h,011h,011h,017h,01ch,024h,01ch,000h,000h,000h	; 9ca8  .0'&.......$....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,030h,027h,025h,017h,001h,001h,016h	; 9cb8  .........0'%....
	defb 001h,019h,022h,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cc8  ..".............
	defb 004h,030h,027h,026h,018h,001h,001h,016h,001h,004h,022h,01ch,01ch,000h,000h,000h	; 9cd8  .0'&......".....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,030h,027h,026h,005h,014h,014h,014h	; 9ce8  .........0'&....
	defb 014h,004h,022h,021h,021h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cf8  .."!!...........

; ======================================================================
; CODIGO 0x9d08..0x9d1e  (22 bytes)
; ======================================================================


prepara_la_interrupcion:		; Prepara la interrupcion
	xor a			;9d08   ; A a cero, para si corren los relojes
	ld (01c86h),a		;9d09   ; guarda si corren los relojes
	ld a,0c3h		;9d0c
	ld hl,01207h		;9d0e   ; la rutina: musica, relojes, pedales y, si la vista esta lista, a la pantalla
	ld (00038h),a		;9d11
	ld (00039h),hl		;9d14
	im 1		;9d17
	call calla_la_musica		;9d19   ; calla la musica
	ei			;9d1c   ; vuelven las interrupciones, y con ellas la musica
	ret			;9d1d   ; fin de prepara_la_interrupcion

; ----------------------------------------------------------------------
; DATOS lineas_de_la_pantalla_del_spectrum: Se rellenan al empezar
;   0x9d1e..0x9d20  (2 bytes)
DATA_lineas_de_la_pantalla_del_spectrum:
	defb 087h,06fh	; 9d1e
