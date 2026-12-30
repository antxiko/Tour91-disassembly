; ==========================================================================
; TOUR 91 - MSX (Topo Soft) - la etapa de subida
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
	ld a,(01b7ah)		;1221   ; si corren los relojes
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
	pop af			;1245   ; A y banderas otra vez: al VDP
	ei			;1246   ; vuelven las interrupciones, y con ellas la musica
	reti		;1247

; ----------------------------------------------------------------------
; DATOS encendida_y_borde: Los registros 1 y 7
;   0x1249..0x124e  (5 bytes)
DATA_encendida_y_borde:
	defb 0e2h,000h,0cdh,022h,016h	; 1249

; ======================================================================
; CODIGO 0x124e..0x128c  (62 bytes)
; ======================================================================


valor_al_registro_7:		; El color del borde
	out (099h),a		;124e   ; al VDP
	ld a,087h		;1250
	out (099h),a		;1252   ; al VDP
	ret			;1254   ; fin de valor_al_registro_7
ensenia_si_toca:		; Si la vista nueva esta lista, a la pantalla
	ld a,(02b9eh)		;1255   ; si la vista esta lista
	ld b,a			;1258   ; si la vista esta lista, a B
	xor a			;1259   ; A a cero, para si la vista esta lista
	ld (02b9eh),a		;125a   ; guarda si la vista esta lista
	inc a			;125d
	cp b			;125e   ; A, contra si la vista esta lista
	jr nz,vista_sin_acabar		;125f   ; no: vista sin acabar
	call sube_la_vista		;1261   ; en tres tiradas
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
	defb 056h,02bh,0e6h,003h,081h,085h,06fh,07ch,0ceh,0a3h,067h,0c9h	; 129c  V+....o|..g.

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
	ld a,(02b56h)		;12b7   ; el rincon de la vista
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
	ld bc,01965h		;1323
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
	ld de,0164dh		;140b
	cp 041h		;140e   ; 0x41?
	jr nc,letra_a_la_vram		;1410   ; no: letra a la vram
	ld de,01915h		;1412   ; ocho bytes cada una
	cp 020h		;1415   ; 0x20?
	jr z,letra_a_la_vram		;1417   ; si: letra a la vram
	ld de,0167ch		;1419   ; 5756: para sumarlo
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
	ld (01b7ah),a		;148c   ; guarda si corren los relojes
	call calla_la_musica		;148f   ; calla la musica
	ld l,00fh		;1492
	ld h,000h		;1494
	ld e,013h		;1496
	ld d,014h		;1498
	ld c,002h		;149a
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
	ld (01b7ah),a		;14ba   ; guarda si corren los relojes
	call arranca_la_musica		;14bd   ; arranca la musica
	xor a			;14c0   ; A a cero, para lo que se hace en cada vuelta
	jp mueve_y_pinta		;14c1   ; lo que se hace en cada vuelta

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: Textos de la pausa
;   0x14c4..0x150c  (72 bytes)
DATA_textos_de_la_pausa:
	defb 009h,007h,04fh,050h,041h,055h,053h,041h,0bah,008h,00ah,04eh,045h,053h,050h,041h	; 14c4  ..OPAUSA...NESPA
	defb 043h,049h,04fh,0a0h,003h,00bh,00eh,050h,041h,052h,041h,020h,052h,045h,049h,04eh	; 14d4  CIO....PARA REIN
	defb 049h,043h,049h,041h,04ch,049h,05ah,041h,0d2h,007h,00dh,04ch,04fh,054h,052h,041h	; 14e4  ICIALIZA...LOTRA
	defb 020h,054h,045h,043h,04ch,0c1h,005h,00eh,00ch,050h,041h,052h,041h,020h,043h,04fh	; 14f4   TECL....PARA CO
	defb 04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 1504  NTINUA..

; ======================================================================
; CODIGO 0x150c..0x1530  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call pon_los_registros		;150c   ; los ocho del VDP
	call borra_los_puntos		;150f   ; los 16 KB
	call casillas_por_columnas		;1512   ; la casilla de debajo es la siguiente
	ld b,0f1h		;1515
	call llena_los_colores		;1517   ; todos con el valor de B
	jp enciende_la_pantalla		;151a   ; enciende la pantalla
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;151d
	ld hl,01530h		;151f   ; del 0 al 7
	ld b,008h		;1522
un_registro:		; Un registro
	outi		;1524
	ld a,b			;1526
	or 080h		;1527   ; A, con los bits de 0x80 puestos
	out (c),a		;1529
	and 07fh		;152b   ; A: solo los bits de 0x7F
	jr nz,un_registro		;152d   ; no: un registro
	ret			;152f   ; fin de un_registro

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 0 al 7
;   0x1530..0x1538  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 1530  ..6.....

; ======================================================================
; CODIGO 0x1538..0x15cb  (147 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;1538
	ld de,04000h		;153b   ; resto 4000
	ld b,000h		;153e   ; 0 vueltas
	jr llena_de_un_valor		;1540   ; llena de un valor
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;1542
	ld de,01800h		;1545   ; resto 1800
llena_de_un_valor:		; Llena de un valor
	call apunta_para_escribir		;1548   ; HL, la direccion de la VRAM
	ld c,098h		;154b
un_byte_igual:		; Un byte igual
	out (c),b		;154d
	dec de			;154f   ; DE, una vuelta menos
	ld a,d			;1550   ; queda algo en DE?
	or e			;1551   ; cero si los dos bytes de DE lo son
	jr nz,un_byte_igual		;1552   ; no: un byte igual
	ret			;1554   ; fin de un_byte_igual
casillas_por_columnas:		; La casilla de debajo es la siguiente: asi una columna se sube de corrido
	ld hl,01800h		;1555   ; resto 1800
	call apunta_para_escribir		;1558   ; HL, la direccion de la VRAM
	ld a,098h		;155b
	ld b,003h		;155d   ; 3 vueltas
un_tercio_de_casillas:		; Un tercio de casillas
	xor a			;155f   ; A a cero, y sin acarreo
una_fila_de_casillas:		; Una fila de casillas
	out (c),a		;1560
	add a,008h		;1562   ; A + 8
	jr nc,una_fila_de_casillas		;1564   ; no: una fila de casillas
	inc a			;1566
	cp 008h		;1567   ; 8?
	jr nz,una_fila_de_casillas		;1569   ; no: una fila de casillas
	djnz un_tercio_de_casillas		;156b   ; repite desde 0x155F, 3 vueltas
	ret			;156d   ; fin de una_fila_de_casillas
enciende_la_pantalla:		; Enciende la pantalla
	ld c,099h		;156e
	ld b,0e2h		;1570   ; 226 vueltas
	out (c),b		;1572
	ld b,081h		;1574   ; 129 vueltas
	out (c),b		;1576
	ret			;1578   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;1579   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;157a   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;157b   ; HL, la direccion de la VRAM
un_byte_mas:		; Un byte mas
	ex af,af'			;157e   ; guarda A en el otro juego: a la VRAM
	out (098h),a		;157f   ; a la VRAM
	ex af,af'			;1581   ; recupera el A guardado
	dec bc			;1582   ; BC, una vuelta menos
	ld a,b			;1583   ; queda algo en BC?
	or c			;1584   ; cero si los dos bytes de BC lo son
	jr nz,un_byte_mas		;1585   ; no: un byte mas
	ei			;1587   ; vuelven las interrupciones, y con ellas la musica
	ret			;1588   ; fin de un_byte_mas
un_byte_a_vram:		; A, en HL
	di			;1589   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;158a   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;158b   ; HL, la direccion de la VRAM
	ex af,af'			;158e   ; recupera el A guardado: a la VRAM
	out (098h),a		;158f   ; a la VRAM
	ei			;1591   ; vuelven las interrupciones, y con ellas la musica
	ret			;1592   ; fin de un_byte_a_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;1593   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1594   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;1595   ; HL, la direccion de la VRAM
	ex af,af'			;1598   ; recupera el A guardado: 8 vueltas
	ld b,008h		;1599   ; 8 vueltas
otra_vez_el_mismo:		; Otra vez el mismo
	out (098h),a		;159b   ; a la VRAM
	djnz otra_vez_el_mismo		;159d   ; repite desde 0x159B, 8 vueltas: a la VRAM
	ei			;159f   ; vuelven las interrupciones, y con ellas la musica
	ret			;15a0   ; fin de otra_vez_el_mismo
un_byte_de_la_vram:		; El de HL
	di			;15a1   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;15a2   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;15a3   ; HL, la direccion de la VRAM
	ex af,af'			;15a6   ; recupera el A guardado: a la VRAM
	in a,(098h)		;15a7   ; a la VRAM
	ei			;15a9   ; vuelven las interrupciones, y con ellas la musica
	ret			;15aa   ; fin de un_byte_de_la_vram
copia_a_vram_2:		; BC bytes de HL a DE
	di			;15ab   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;15ac   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;15ad   ; HL, la direccion de la VRAM
	ex de,hl			;15b0   ; HL pasa a DE: HL, la direccion de la VRAM
copia_otro_byte:		; Copia otro byte
	ld a,(hl)			;15b1   ; lee el byte que toca: a la VRAM
	out (098h),a		;15b2   ; a la VRAM
	inc hl			;15b4   ; HL al byte siguiente, para la proxima
	dec bc			;15b5   ; BC, una vuelta menos
	ld a,b			;15b6   ; queda algo en BC?
	or c			;15b7   ; cero si los dos bytes de BC lo son
	jp nz,copia_otro_byte		;15b8   ; no: copia otro byte
	ei			;15bb   ; vuelven las interrupciones, y con ellas la musica
	ret			;15bc   ; fin de copia_otro_byte
copia_b_bytes:		; Copia b bytes
	di			;15bd   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;15be   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;15bf   ; HL, la direccion de la VRAM
	ex de,hl			;15c2   ; HL pasa a DE: HL, la direccion de la VRAM
copia_uno:		; Copia uno
	ld a,(hl)			;15c3   ; lee el byte que toca: a la VRAM
	out (098h),a		;15c4   ; a la VRAM
	inc hl			;15c6   ; HL al byte siguiente, para la proxima
	djnz copia_uno		;15c7   ; repite desde 0x15C3, B vueltas: a la VRAM
	ei			;15c9   ; vuelven las interrupciones, y con ellas la musica
	ret			;15ca   ; fin de copia_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_15CB: Trozo sin usar 15CB
;   0x15cb..0x15dd  (18 bytes)
DATA_trozo_sin_usar_15CB:
	defb 0f3h,0ebh,0cdh,00ah,016h,0ebh,0dbh,098h,077h,023h,00bh,078h,0b1h,0c2h,0d1h,015h	; 15cb  ........w#.x....
	defb 0fbh,0c9h	; 15db

; ======================================================================
; CODIGO 0x15dd..0x15eb  (14 bytes)
; ======================================================================


lee_b_bytes:		; Lee b bytes
	di			;15dd   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;15de   ; HL pasa a DE, y al reves
	call apunta_para_leer		;15df   ; HL, la direccion de la VRAM
	ex de,hl			;15e2   ; HL pasa a DE: HL, la direccion de la VRAM
lee_uno:		; Lee uno
	in a,(098h)		;15e3   ; a la VRAM
	ld (hl),a			;15e5   ; lo guarda donde apunta HL: a la VRAM
	inc hl			;15e6   ; HL al byte siguiente, para la proxima
	djnz lee_uno		;15e7   ; repite desde 0x15E3, B vueltas: a la VRAM
	ei			;15e9   ; vuelven las interrupciones, y con ellas la musica
	ret			;15ea   ; fin de lee_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_15EB: Trozo sin usar 15EB
;   0x15eb..0x15fc  (17 bytes)
DATA_trozo_sin_usar_15EB:
	defb 0f3h,0ebh,0cdh,0fch,015h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,0f1h,015h	; 15eb  ......~..#.x....
	defb 0c9h	; 15fb

; ======================================================================
; CODIGO 0x15fc..0x1615  (25 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	di			;15fc   ; sin interrupciones mientras: al VDP
	ld a,l			;15fd
	out (099h),a		;15fe   ; al VDP
	ld a,h			;1600
	and 03fh		;1601   ; solo 14 bits de direccion
	or 040h		;1603   ; bit 6: es para escribir
	out (099h),a		;1605   ; al VDP
	ex (sp),hl			;1607   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1608   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1609   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;160a
	out (099h),a		;160b   ; al VDP
	ld a,h			;160d
	and 03fh		;160e   ; solo 14 bits de direccion
	out (099h),a		;1610   ; al VDP
	ex (sp),hl			;1612   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1613   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1614   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1615: Trozo sin usar 1615
;   0x1615..0x1622  (13 bytes)
DATA_trozo_sin_usar_1615:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 1615  {..z.?.@.....

; ======================================================================
; CODIGO 0x1622..0x162b  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;1622   ; guarda HL: hace falta para otra cosa (el byte de color del MSX)
	ld hl,01700h		;1623   ; el byte de color del MSX
	add a,l			;1626   ; A + el byte de color del MSX, byte bajo
	ld l,a			;1627
	ld a,(hl)			;1628   ; lee el byte que toca
	pop hl			;1629   ; HL otra vez, como en 0x1622
	ret			;162a   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS letras_y_simbolos: Ocho bytes cada una; delante, un trozo de programa
;   0x162b..0x1700  (213 bytes)
DATA_letras_y_simbolos:
	defb 016h,0ebh,07eh,0d3h,098h,023h,010h,0fah,0fbh,0c9h,0f3h,0ebh,0cdh,074h,016h,0ebh	; 162b  ..~..#.......t..
	defb 0dbh,098h,077h,023h,00bh,078h,0b1h,0c2h,03bh,016h,0fbh,0c9h,0f3h,0ebh,0cdh,074h	; 163b  ..w#.x..;......t
	defb 016h,0ebh,0dbh,098h,077h,023h,010h,0fah,0fbh,0c9h,0f3h,0ebh,0cdh,066h,016h,0ebh	; 164b  ....w#.......f..
	defb 07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,05bh,016h,0c9h,0f3h,07dh,0d3h,099h,07ch	; 165b  ~..#.x..[...}..|
	defb 0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h,07dh,0d3h,099h,07ch,0e6h,03fh,0d3h	; 166b  .?.@.....}..|.?.
	defb 099h,0e3h,0e3h,0c9h,07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h	; 167b  ....{..z.?.@....
	defb 0c9h,0e5h,021h,000h,017h,085h,06fh,07eh,0e1h,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 168b  ..!...o~........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 169b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 16ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16eb  ................
	defb 000h,000h,000h,000h,000h	; 16fb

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
; CODIGO 0x1798..0x17df  (71 bytes)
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
al_azar_2:		; Con el registro R
	push hl			;17d0   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(017dfh)		;17d1   ; la semilla del azar
	ld a,r		;17d4   ; un numero al azar: el registro R
	rrca			;17d6   ; un numero al azar: gira a la derecha
	adc a,l			;17d7   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;17d8   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;17d9   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (017dfh),hl		;17da   ; guarda la semilla del azar
	pop hl			;17dd   ; HL otra vez, como en 0x17D0
	ret			;17de   ; fin de al_azar_2

; ----------------------------------------------------------------------
; DATOS semilla_del_azar: Y mas letras
;   0x17df..0x1800  (33 bytes)
DATA_semilla_del_azar:
	defb 000h,0a3h,0cdh,073h,012h,0ebh,079h,0e6h,007h,021h,0f4h,017h,085h,06fh,07ch,0ceh	; 17df  ...s..y..!...o|.
	defb 000h,067h,07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h,000h,07ch,0c6h	; 17ef  .g~...@ ......|.
	defb 0a6h	; 17ff

; ----------------------------------------------------------------------
; DATOS resto_1800: Resto 1800
;   0x1800..0x1915  (277 bytes)
DATA_resto_1800:
	defb 0d6h,0cah,0c6h,07ch,000h,018h,038h,018h,018h,018h,018h,07eh,000h,07ch,0c6h,006h	; 1800  ...|..8....~.|..
	defb 03ch,060h,0c2h,0feh,000h,07ch,0c6h,006h,03ch,006h,0c6h,07ch,000h,01ch,03ch,06ch	; 1810  <`...|..<..|..<l
	defb 0cch,0feh,00ch,01eh,000h,0feh,0c2h,0c0h,0fch,006h,0c6h,07ch,000h,07ch,0c6h,0c0h	; 1820  ...........|.|..
	defb 0fch,0c6h,0c6h,07ch,000h,0feh,086h,00ch,018h,030h,030h,030h,000h,07ch,0c6h,0c6h	; 1830  ...|.....000.|..
	defb 07ch,0c6h,0c6h,07ch,000h,07ch,0c6h,0c6h,07eh,006h,0c6h,07ch,000h,000h,000h,018h	; 1840  |..|.|..~..|....
	defb 018h,000h,018h,018h,000h,000h,07ch,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,000h,0fch,066h	; 1850  ......|........f
	defb 066h,07ch,066h,066h,0fch,000h,03ch,066h,0c0h,0c0h,0c0h,066h,03ch,000h,0f8h,06ch	; 1860  f|ff..<f...f<..l
	defb 066h,066h,066h,06ch,0f8h,000h,0feh,062h,068h,078h,068h,062h,0feh,000h,0feh,062h	; 1870  fffl...bhxhb...b
	defb 068h,078h,068h,060h,0f0h,000h,03ch,066h,0c0h,0c0h,0ceh,066h,03ch,000h,0e6h,066h	; 1880  hxh`..<f...f<..f
	defb 066h,07eh,066h,066h,0e6h,000h,03ch,018h,018h,018h,018h,018h,03ch,000h,01eh,00ch	; 1890  f~ff..<.....<...
	defb 00ch,00ch,0cch,0cch,078h,000h,0e6h,066h,06ch,078h,06ch,066h,0e6h,000h,0f0h,060h	; 18a0  ....x..flxlf...`
	defb 060h,060h,060h,062h,0feh,000h,0c6h,0eeh,0feh,0d6h,0c6h,0c6h,0c6h,000h,0c6h,0e6h	; 18b0  ```b............
	defb 0f6h,0deh,0ceh,0c6h,0c6h,000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0fch,066h	; 18c0  ......|.....|..f
	defb 066h,07ch,060h,060h,0f0h,000h,07ch,0c6h,0c6h,0c6h,0c2h,0cch,076h,000h,0fch,066h	; 18d0  f|``..|.....v..f
	defb 066h,07ch,06ch,066h,0f6h,000h,07ch,0c6h,0c0h,07ch,006h,0c6h,07ch,000h,07eh,05ah	; 18e0  f|lf..|..|..|.~Z
	defb 018h,018h,018h,018h,03ch,000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0c6h,0c6h	; 18f0  ....<.......|...
	defb 0c6h,0c6h,0c6h,06ch,038h,000h,0c6h,0c6h,0c6h,0d6h,0d6h,0feh,06ch,000h,0c6h,0c6h	; 1900  ...l8.......l...
	defb 06ch,038h,06ch,0c6h,0c6h	; 1910

; ----------------------------------------------------------------------
; DATOS mas_letras: Ocho bytes cada una
;   0x1915..0x1965  (80 bytes)
DATA_mas_letras:
	defb 000h,066h,066h,066h,03ch,018h,018h,03ch,000h,0feh,086h,00ch,018h,030h,062h,0feh	; 1915  .fff<..<.....0b.
	defb 000h,07ch,0c6h,0bah,0a2h,0bah,0c6h,07ch,0aah,052h,0aah,052h,0aah,002h,002h,002h	; 1925  .|.....|.R.R....
	defb 070h,020h,020h,020h,020h,07fh,000h,000h,000h,000h,070h,020h,020h,0ffh,000h,000h	; 1935  p    .....p  ...
	defb 070h,020h,020h,020h,020h,0f8h,000h,000h,000h,003h,00dh,031h,0cdh,0ffh,000h,000h	; 1945  p    ......1....
	defb 000h,000h,000h,018h,018h,07eh,03ch,018h,070h,020h,020h,020h,020h,0ffh,000h,000h	; 1955  .....~<.p    ...

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Dieciseis bytes cada una
;   0x1965..0x1a25  (192 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1965  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 1975  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 1985  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1995  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 19a5  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 19b5  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 19c5  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 19d5  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 19e5  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 19f5  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 1a05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a15  ................

; ======================================================================
; CODIGO 0x1a25..0x1a2b  (6 bytes)
; ======================================================================


los_dos_relojes:		; El tuyo y el del mejor
	ld a,(01bd3h)		;1a25   ; si se ha quitado la musica
	and a			;1a28   ; es cero? (si se ha quitado la musica)
	ret z			;1a29   ; sale de los_dos_relojes si es cero: si se ha quitado la musica
	ret			;1a2a   ; fin de los_dos_relojes

; ----------------------------------------------------------------------
; DATOS resto_1A2B: Resto 1A2B
;   0x1a2b..0x1a9a  (111 bytes)
DATA_resto_1A2B:
	defb 0f3h,03ah,09ah,01ah,0feh,0ffh,028h,019h,0feh,00ch,038h,001h,0afh,087h,05fh,016h	; 1a2b  .:....(...8..._.
	defb 000h,021h,09eh,01ah,019h,05eh,023h,056h,0edh,053h,09bh,01ah,03eh,0ffh,032h,09ah	; 1a3b  .!...^#V.S..>.2.
	defb 01ah,02ah,09bh,01ah,05eh,023h,016h,000h,07bh,0feh,0ffh,028h,00eh,04eh,023h,006h	; 1a4b  .*..^#..{..(.N#.
	defb 000h,022h,09bh,01ah,0ebh,07dh,0a7h,0c8h,0cdh,067h,01ah,0c9h,0afh,008h,050h,059h	; 1a5b  ."...}...g....PY
	defb 00bh,0edh,043h,07eh,01ah,0edh,053h,08ch,01ah,0cbh,03ah,0cbh,01bh,00bh,078h,0b1h	; 1a6b  ..C~..S...:...x.
	defb 020h,009h,001h,000h,000h,008h,0eeh,010h,0d3h,0feh,008h,01bh,07ah,0b3h,020h,0edh	; 1a7b   ...........z. .
	defb 011h,000h,000h,008h,0eeh,010h,0d3h,0feh,008h,02bh,07ch,0b5h,020h,0dfh,0c9h	; 1a8b  .........+|. ..

; ----------------------------------------------------------------------
; DATOS golpe_dado: Golpe dado
;   0x1a9a..0x1ad6  (60 bytes)
DATA_golpe_dado:
	defb 0ffh,09ah,01ah,000h,0a6h,01ah,0adh,01ah,0cdh,01ah,0cah,01ah,004h,082h,008h,006h	; 1a9a  ................
	defb 00ah,00ah,0ffh,00ch,00ah,012h,002h,00ch,010h,00fh,008h,004h,007h,012h,008h,014h	; 1aaa  ................
	defb 002h,00ch,00ah,012h,002h,00ch,010h,00fh,008h,004h,007h,012h,008h,014h,002h,0ffh	; 1aba  ................
	defb 00ah,016h,0ffh,005h,050h,007h,03ch,002h,002h,008h,014h,0ffh	; 1aca  ....P.<.....

; ======================================================================
; CODIGO 0x1ad6..0x1b77  (161 bytes)
; ======================================================================


los_dos_relojes_2:		; El tuyo y el del mejor
	ld a,(01b7ah)		;1ad6   ; si corren los relojes
	and a			;1ad9   ; es cero? (si corren los relojes)
	ret z			;1ada   ; sale de los_dos_relojes_2 si es cero: si corren los relojes
	ld ix,01b7bh		;1adb   ; el reloj del mejor
	ld b,090h		;1adf
	ld c,0c8h		;1ae1
	call un_reloj		;1ae3   ; cincuenta cuadros, un segundo
	ld ix,01b85h		;1ae6   ; tu reloj
	ld b,0b0h		;1aea
	ld c,000h		;1aec
	call un_reloj		;1aee   ; cincuenta cuadros, un segundo
	ret			;1af1   ; fin de los_dos_relojes_2
un_reloj:		; Cincuenta cuadros, un segundo; las cifras son letras
	push bc			;1af2   ; guarda BC mientras llama a escribe_en_grande
	ld a,(ix+000h)		;1af3   ; los cuadros
	inc a			;1af6   ; los cuadros + 1
	ld (ix+000h),a		;1af7   ; guarda los cuadros
	cp 032h		;1afa   ; los cuadros: 0x32?
	jr nz,centesimas		;1afc   ; no: cincuenta cuadros por segundo
	ld (ix+000h),000h		;1afe   ; los cuadros, a cero
	inc (ix+007h)		;1b02   ; los segundos en total, uno mas
	jr nz,un_segundo_mas		;1b05   ; no: un segundo mas
	inc (ix+008h)		;1b07   ; los segundos en total, byte alto, uno mas
un_segundo_mas:		; Un segundo mas
	ld a,(ix+005h)		;1b0a   ; los segundos
	inc a			;1b0d   ; los segundos + 1
	ld (ix+005h),a		;1b0e   ; guarda los segundos
	cp 03ah		;1b11   ; los segundos: 0x3A?
	jr c,minutos_y_segundos_escritos		;1b13   ; si: minutos y segundos escritos
	ld (ix+005h),030h		;1b15   ; los segundos: 0x30
	ld a,(ix+004h)		;1b19   ; las decenas de segundo
	inc a			;1b1c   ; las decenas de segundo + 1
	ld (ix+004h),a		;1b1d   ; guarda las decenas de segundo
	cp 036h		;1b20   ; las decenas de segundo: 0x36?
	jr c,minutos_y_segundos_escritos		;1b22   ; si: minutos y segundos escritos
	ld (ix+004h),030h		;1b24   ; las decenas de segundo: 0x30
	ld a,(ix+002h)		;1b28   ; los minutos
	inc a			;1b2b   ; los minutos + 1
	ld (ix+002h),a		;1b2c   ; guarda los minutos
	cp 03ah		;1b2f   ; los minutos: 0x3A?
	jr c,minutos_y_segundos_escritos		;1b31   ; si: minutos y segundos escritos
	ld (ix+002h),030h		;1b33   ; los minutos: 0x30
	ld a,(ix+001h)		;1b37   ; las decenas de minuto
	inc a			;1b3a   ; las decenas de minuto + 1
	ld (ix+001h),a		;1b3b   ; guarda las decenas de minuto
	cp 036h		;1b3e   ; las decenas de minuto: 0x36?
	jr c,minutos_y_segundos_escritos		;1b40   ; si: minutos y segundos escritos
	ld (ix+001h),030h		;1b42   ; las decenas de minuto: 0x30
minutos_y_segundos_escritos:		; Minutos y segundos escritos
	inc ix		;1b46   ; IX al byte siguiente
	ld a,c			;1b48
	and a			;1b49   ; mira si A es cero
	call nz,escribe_en_grande		;1b4a   ; cifras de 8 por 16, hasta un 0xFF
	xor a			;1b4d   ; A a cero, y sin acarreo
centesimas:		; Cincuenta cuadros por segundo: van de dos en dos
	pop bc			;1b4e   ; BC otra vez, como en 0x1AF2
	bit 1,a		;1b4f   ; bit 1 de los cuadros?
	ret nz			;1b51   ; sale de centesimas si no es cero
	add a,a			;1b52   ; los cuadros + los cuadros
	ld e,0ffh		;1b53
quita_decenas_de_centesima:		; Quita decenas de centesima
	inc e			;1b55
	sub 00ah		;1b56   ; A - 0x0A
	jr nc,quita_decenas_de_centesima		;1b58   ; no: quita decenas de centesima
	add a,00ah		;1b5a   ; A + 0x0A
	ld hl,01b79h		;1b5c   ; las centesimas en letras
	add a,0b0h		;1b5f   ; A + 0xB0
	ld (hl),a			;1b61   ; lo guarda en las centesimas en letras
	dec hl			;1b62   ; HL, al byte de antes de las centesimas en letras
	ld a,e			;1b63
	add a,030h		;1b64   ; A + 0x30
	ld (hl),a			;1b66   ; lo guarda en las centesimas en letras
	dec hl			;1b67   ; HL, al byte de antes de las centesimas en letras
	ex de,hl			;1b68   ; HL pasa a DE: las centesimas en letras
	ld a,b			;1b69
	add a,008h		;1b6a   ; A + 8
	ld b,a			;1b6c
	ld a,c			;1b6d
	add a,028h		;1b6e   ; A + 0x28
	ld c,a			;1b70
	cp 028h		;1b71   ; 0x28?
	call nz,escribe_un_texto		;1b73   ; el color, y letras hasta la que lleva el bit 7
	ret			;1b76   ; fin de quita_decenas_de_centesima

; ----------------------------------------------------------------------
; DATOS centesimas_en_letras: Centesimas en letras
;   0x1b77..0x1b7a  (3 bytes)
DATA_centesimas_en_letras:
	defb 004h,041h,0c2h	; 1b77

; ----------------------------------------------------------------------
; DATOS relojes_en_marcha: Relojes en marcha
;   0x1b7a..0x1b7b  (1 bytes)
DATA_relojes_en_marcha:
	defb 000h	; 1b7a

; ----------------------------------------------------------------------
; DATOS reloj_del_mejor: Cuadros, minutos y segundos en letras, y los segundos
;   en dos bytes
;   0x1b7b..0x1b85  (10 bytes)
DATA_reloj_del_mejor:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,001h	; 1b7b  .00:00....

; ----------------------------------------------------------------------
; DATOS tu_reloj: Igual
;   0x1b85..0x1b8f  (10 bytes)
DATA_tu_reloj:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,000h	; 1b85  .00:00....

; ======================================================================
; CODIGO 0x1b8f..0x1bd3  (68 bytes)
; ======================================================================


arranca_la_musica:		; Arranca la musica
	xor a			;1b8f   ; A a cero, para si se ha quitado la musica
	ld (01bd3h),a		;1b90   ; guarda si se ha quitado la musica
	ld (01bd4h),a		;1b93   ; guarda si se ha callado la musica
	di			;1b96   ; sin interrupciones mientras: calla las tres voces
	call calla_las_tres_voces		;1b97   ; calla las tres voces
	ei			;1b9a   ; vuelven las interrupciones, y con ellas la musica
	ret			;1b9b   ; fin de arranca_la_musica
toca_si_no_se_ha_quitado:		; Toca si no se ha quitado
	ld a,(01bd4h)		;1b9c   ; si se ha callado la musica
	and a			;1b9f   ; es cero? (si se ha callado la musica)
	ret nz			;1ba0   ; sale de toca_si_no_se_ha_quitado si no es cero: si se ha callado la musica
	di			;1ba1   ; sin interrupciones mientras: las tres voces
	call toca_la_musica		;1ba2   ; las tres voces, la envolvente del ruido y al PSG
	ret			;1ba5   ; fin de toca_si_no_se_ha_quitado
calla_la_musica:		; Calla la musica
	ld a,001h		;1ba6   ; 1, para si se ha quitado la musica
	ld (01bd3h),a		;1ba8   ; guarda si se ha quitado la musica
	ld (01bd4h),a		;1bab   ; guarda si se ha callado la musica
	di			;1bae   ; sin interrupciones mientras: calla las tres voces 2
	call calla_las_tres_voces_2		;1baf   ; calla las tres voces 2
	ei			;1bb2   ; vuelven las interrupciones, y con ellas la musica
	ret			;1bb3   ; fin de calla_la_musica
quita_o_pon_la_musica:		; Con la V
	ld a,005h		;1bb4
	call una_fila_del_teclado		;1bb6   ; la fila A, entera
	and 008h		;1bb9   ; A: solo los bits de 8
	ret nz			;1bbb   ; sale de quita_o_pon_la_musica si no es cero: la fila A, entera
espera_que_suelte_la_v:		; Espera que suelte la v
	ld a,005h		;1bbc
	call una_fila_del_teclado		;1bbe   ; la fila A, entera
	and 008h		;1bc1   ; A: solo los bits de 8
	jr z,espera_que_suelte_la_v		;1bc3   ; si: espera que suelte la v
	ld hl,01bd3h		;1bc5   ; si se ha quitado la musica
	ld a,001h		;1bc8   ; 1, para guardarlo en si se ha quitado la musica
	xor (hl)			;1bca   ; 1, comparado, bit a bit, con si se ha quitado la musica
	ld (hl),a			;1bcb   ; lo guarda en si se ha quitado la musica
	ld (01bd4h),a		;1bcc   ; guarda si se ha callado la musica
	jr nz,calla_la_musica		;1bcf   ; no: calla la musica
	jr arranca_la_musica		;1bd1   ; arranca la musica

; ----------------------------------------------------------------------
; DATOS musica_quitada: Musica quitada
;   0x1bd3..0x1bd5  (2 bytes)
DATA_musica_quitada:
	defb 000h,000h	; 1bd3

; ======================================================================
; CODIGO 0x1bd5..0x1c8b  (182 bytes)
; ======================================================================


sitio_en_los_colores:		; De la linea B y la columna C a su color en la copia
	ld a,c			;1bd5
	and 0f8h		;1bd6   ; A: solo los bits de 0xF8
	rrca			;1bd8   ; A: gira a la derecha
	rrca			;1bd9   ; A: gira a la derecha
	rrca			;1bda   ; A: gira a la derecha
	ld c,a			;1bdb
	ld hl,(02b56h)		;1bdc   ; el rincon de la vista
	ld a,l			;1bdf   ; el rincon de la vista, byte bajo, a A
	and 003h		;1be0   ; el rincon de la vista, byte bajo: solo los bits de 3
	add a,c			;1be2   ; el rincon de la vista, byte bajo + C
	ld c,a			;1be3
	ld a,h			;1be4   ; el rincon de la vista, byte alto, a A
	and 003h		;1be5   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;1be7   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;1be8   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	add a,a			;1be9   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;1bea   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;1beb   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,c			;1bec   ; el rincon de la vista + el + + el + C
	ld c,a			;1bed
	ld a,b			;1bee
	and 0f8h		;1bef   ; A: solo los bits de 0xF8
	ld l,a			;1bf1
	ld h,000h		;1bf2   ; H a cero, para multiplicar solo L
	add hl,hl			;1bf4   ; HL x 2, y quedan 1
	add hl,hl			;1bf5   ; HL x 2, y ya esta
	ld b,000h		;1bf6   ; B a cero: solo cuenta C
	add hl,bc			;1bf8   ; HL + BC
	ld bc,09ebeh		;1bf9   ; los colores de la vista
	add hl,bc			;1bfc   ; HL + los colores de la vista
	ret			;1bfd   ; fin de sitio_en_los_colores
empieza:		; Guarda los registros y prepara la pantalla
	di			;1bfe   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;1bff   ; guarda IX: se saca mas adelante, en otra parte
	push iy		;1c01   ; guarda IY: se saca mas adelante, en otra parte
	exx			;1c03   ; cambia al otro juego de registros
	push hl			;1c04   ; guarda HL: se saca mas adelante, en otra parte
	push de			;1c05   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;1c06   ; guarda BC: se saca mas adelante, en otra parte
	exx			;1c07   ; vuelve a los de antes: la pila del lector
	ex af,af'			;1c08   ; guarda A en el otro juego: la pila del lector
	push af			;1c09   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld (01c8bh),sp		;1c0a   ; guarda la pila del lector
	ld sp,011ffh		;1c0e
	call prepara_la_pantalla		;1c11   ; SCREEN 2, con la VRAM limpia
	xor a			;1c14   ; A a cero, para el color del borde
	call valor_al_registro_7		;1c15   ; el color del borde
	call prepara_la_interrupcion		;1c18   ; prepara la interrupcion
	call direcciones_de_las_lineas		;1c1b   ; direcciones de las lineas
	call tabla_de_bytes_del_reves		;1c1e   ; tabla de bytes del reves
empieza_la_carrera:		; Presentacion, relojes a cero y a correr
	call calla_la_musica		;1c21   ; calla la musica
	call presentacion_de_la_etapa		;1c24   ; alterna lo que hay que hacer y como va la general
	call preparado		;1c27   ; el letrero de antes de salir
	call arranca_la_musica		;1c2a   ; arranca la musica
	ld de,01b7bh		;1c2d   ; el reloj del mejor
	ld hl,02585h		;1c30   ; reloj a cero
	ld bc,00009h		;1c33   ; 9 bytes
	ldir		;1c36   ; copia reloj a cero en: el reloj del mejor
	ld de,01b85h		;1c38   ; tu reloj
	ld hl,02585h		;1c3b   ; reloj a cero
	ld bc,00009h		;1c3e   ; 9 bytes
	ldir		;1c41   ; copia reloj a cero en: tu reloj
	call pinta_los_marcadores		;1c43   ; el mapa, el reloj y el puesto
	call prepara_la_carrera		;1c46   ; sitio, rumbo, velocidad y los doce rivales
	ld a,001h		;1c49   ; 1, para si corren los relojes
	ld (01b7ah),a		;1c4b   ; guarda si corren los relojes
	call olvida_los_sitios		;1c4e   ; olvida los sitios
	ld hl,00000h		;1c51
	ld (01d7ch),hl		;1c54   ; suelto 1D7C
vuelta_de_la_carrera:		; Los mandos; con la sexta tecla, la pausa
	ei			;1c57   ; vuelven las interrupciones, y con ellas la musica
	call mira_el_mando		;1c58   ; un bit por direccion
	bit 5,a		;1c5b   ; bit 5 de A?
	jp nz,pausa		;1c5d   ; si: con el espacio, vuelve a empezar la etapa
mueve_y_pinta:		; Lo que se hace en cada vuelta
	push af			;1c60   ; guarda A y banderas mientras llama a monta_la_vista y mira_el_suelo
	call monta_la_vista		;1c61   ; el recorrido visto desde arriba
	call mira_el_suelo		;1c64   ; las cuatro casillas de alrededor
	call guarda_el_sitio		;1c67   ; cada cuatro vueltas buenas, por si te caes
	call mueve_a_los_rivales		;1c6a   ; los doce, por su camino grabado
	pop af			;1c6d   ; A y banderas otra vez: rumbo, velocidad y sitio
	call mueve_al_corredor		;1c6e   ; rumbo, velocidad y sitio
	call pinta_los_adornos_del_camino		;1c71   ; pinta los adornos del camino
	call pinta_y_ensenia		;1c74   ; las figuras, y espera a que la interrupcion la suba
	call pinta_los_puntos_del_mapa		;1c77   ; con sprites
	call mira_los_puestos		;1c7a   ; mira los puestos
	call mira_la_meta		;1c7d   ; al llegar arriba para los relojes y espera
	call quita_o_pon_la_musica		;1c80   ; con la V
	call vuelve_tras_la_caida		;1c83   ; al ultimo sitio bueno que se guardo
	call c,espera_tras_la_caida		;1c86   ; espera tras la caida
	jr vuelta_de_la_carrera		;1c89   ; los mandos

; ----------------------------------------------------------------------
; DATOS pila_del_lector: Pila del lector
;   0x1c8b..0x1c8d  (2 bytes)
DATA_pila_del_lector:
	defb 000h,000h	; 1c8b

; ======================================================================
; CODIGO 0x1c8d..0x1d7c  (239 bytes)
; ======================================================================


prepara_la_carrera:		; Sitio, rumbo, velocidad y los doce rivales
	xor a			;1c8d   ; A a cero, para el rumbo
	ld (01e49h),a		;1c8e   ; guarda el rumbo
	ld (026fdh),a		;1c91   ; guarda si en esta vuelta no se avanza
	ld a,018h		;1c94   ; 0x18, para la velocidad
	ld (01e4ah),a		;1c96   ; guarda la velocidad
	ld hl,0004ch		;1c99
	ld (02b51h),hl		;1c9c   ; guarda la columna
	ld hl,003d1h		;1c9f   ; la general, en vivo
	ld (02b54h),hl		;1ca2   ; guarda la linea: lo que falta para la meta
	ld hl,04064h		;1ca5   ; doce fichas de catorce bytes
	ld de,0411ah		;1ca8   ; los rivales
	ld bc,000a8h		;1cab   ; 168 bytes
	ldir		;1cae   ; copia doce fichas de catorce bytes en: los rivales
	ret			;1cb0   ; fin de prepara_la_carrera
mueve_al_corredor:		; Rumbo, velocidad y sitio
	ld hl,(02b51h)		;1cb1   ; la columna
	ld de,(02b54h)		;1cb4   ; la linea: lo que falta para la meta
	ld (02b58h),hl		;1cb8   ; guarda la columna de antes
	ld (02b5ah),de		;1cbb   ; guarda la linea de antes
	ld e,a			;1cbf
	ld a,0ffh		;1cc0   ; 0xFF, para el rebote
	ld (020bfh),a		;1cc2   ; guarda el rebote
	ld a,(01e4ah)		;1cc5   ; la velocidad
	and a			;1cc8   ; es cero? (la velocidad)
	jr nz,frena_y_acelera		;1cc9   ; no: arriba acelera, abajo frena
	res 0,e		;1ccb   ; quita el bit 0 de E
	res 1,e		;1ccd   ; quita el bit 1 de E
frena_y_acelera:		; Arriba acelera, abajo frena; de cuatro en cuatro
	call gira		;1ccf   ; gira
	ld a,(01e49h)		;1cd2   ; el rumbo
	ld d,a			;1cd5   ; el rumbo, a D
	ld hl,01e4ah		;1cd6   ; la velocidad
	ld a,(hl)			;1cd9   ; lee la velocidad
	and 0fch		;1cda   ; la velocidad: solo los bits de 0xFC
	bit 2,e		;1cdc   ; bit 2 de E?
	jr z,mira_si_acelera		;1cde   ; no: mira si acelera
	and a			;1ce0   ; mira si A es cero
	jr z,mira_si_acelera		;1ce1   ; si: mira si acelera
	dec a			;1ce3
	dec a			;1ce4
	dec a			;1ce5
	dec a			;1ce6
mira_si_acelera:		; Mira si acelera
	bit 3,e		;1ce7   ; bit 3 de E?
	jr z,mira_si_es_un_rumbo_impar		;1ce9   ; no: en esos, una vuelta de cada dos va a la velocidad minima
	cp 03ch		;1ceb   ; la velocidad: 0x3C?
	jr z,mira_si_es_un_rumbo_impar		;1ced   ; si: en esos, una vuelta de cada dos va a la velocidad minima
	inc a			;1cef   ; la velocidad + 1
	inc a			;1cf0   ; la velocidad + 1
	inc a			;1cf1   ; la velocidad + 1
	inc a			;1cf2   ; la velocidad + 1
mira_si_es_un_rumbo_impar:		; En esos, una vuelta de cada dos va a la velocidad minima
	ld (hl),a			;1cf3   ; lo guarda en la velocidad
	ld b,a			;1cf4   ; la velocidad, a B
	ld c,000h		;1cf5
	ld a,(01e49h)		;1cf7   ; el rumbo
	and 001h		;1cfa   ; el rumbo: solo los bits de 1
	ld hl,026fch		;1cfc   ; la vuelta que se salta
	jr z,avanza_segun_el_rumbo		;1cff   ; si: dieciseis rumbos y cuatro velocidades
	ld a,(hl)			;1d01   ; lee la vuelta que se salta
	inc a			;1d02   ; la vuelta que se salta + 1
	bit 0,a		;1d03   ; bit 0 de la vuelta que se salta?
	jr nz,avanza_segun_el_rumbo		;1d05   ; si: dieciseis rumbos y cuatro velocidades
	ld b,000h		;1d07
	ld c,001h		;1d09
avanza_segun_el_rumbo:		; Dieciseis rumbos y cuatro velocidades
	ld (hl),a			;1d0b   ; lo guarda en la vuelta que se salta
	ld a,c			;1d0c
	ld (026fdh),a		;1d0d   ; guarda si en esta vuelta no se avanza
	ld a,b			;1d10   ; la velocidad, a A
	and 030h		;1d11   ; la velocidad: solo los bits de 0x30
	or d			;1d13   ; la velocidad, junto con el rumbo
	add a,a			;1d14   ; la velocidad + la velocidad
	ld hl,01e4eh		;1d15   ; columnas y lineas, para cuatro velocidades y dieciseis rumbos
	add a,l			;1d18   ; HL + A, sin tocar otros registros: columnas y lineas
	ld l,a			;1d19   ; L, ya sumado
	adc a,h			;1d1a   ; el acarreo pasa a H
	sub l			;1d1b   ; sin contar L dos veces
	ld h,a			;1d1c   ; H, ya sumado: HL listo
	push hl			;1d1d   ; HL pasa a IX
	pop ix		;1d1e   ; y ya esta en IX
	ld l,(ix+000h)		;1d20   ; cuanto avanza en columnas
	ld h,000h		;1d23   ; H a cero, para multiplicar solo L
	ld b,h			;1d25   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1d26   ; bit 7 de cuanto avanza en columnas?
	jr z,suma_a_la_columna		;1d28   ; no: suma a la columna
	ld h,0ffh		;1d2a
	ld b,h			;1d2c
suma_a_la_columna:		; Suma a la columna
	add hl,hl			;1d2d   ; HL x 2, y quedan 2
	add hl,hl			;1d2e   ; HL x 2, y quedan 1
	add hl,hl			;1d2f   ; HL x 2, y ya esta
	ex de,hl			;1d30   ; HL pasa a DE, y al reves
	ld hl,(02b50h)		;1d31   ; la fraccion de la columna
	ld a,(02b52h)		;1d34   ; la columna, byte alto
	add hl,de			;1d37   ; la fraccion de la columna + DE
	adc a,b			;1d38   ; la columna, byte alto + H a cero, para multiplicar solo L
	ld (02b50h),hl		;1d39   ; guarda la fraccion de la columna
	ld (02b52h),a		;1d3c   ; guarda la columna, byte alto
	ld l,(ix+001h)		;1d3f   ; cuanto avanza en lineas
	ld h,000h		;1d42   ; H a cero, para multiplicar solo L
	ld b,h			;1d44   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1d45   ; bit 7 de cuanto avanza en lineas?
	jr z,suma_a_la_linea		;1d47   ; no: suma a la linea
	ld h,0ffh		;1d49
	ld b,h			;1d4b
suma_a_la_linea:		; Suma a la linea
	add hl,hl			;1d4c   ; HL x 2, y quedan 2
	add hl,hl			;1d4d   ; HL x 2, y quedan 1
	add hl,hl			;1d4e   ; HL x 2, y ya esta
	ex de,hl			;1d4f   ; HL pasa a DE, y al reves
	ld hl,(02b53h)		;1d50   ; la fraccion de la linea
	ld a,(02b55h)		;1d53   ; la linea, byte alto
	add hl,de			;1d56   ; la fraccion de la linea + DE
	adc a,b			;1d57   ; la linea, byte alto + H a cero, para multiplicar solo L
	ld (02b53h),hl		;1d58   ; guarda la fraccion de la linea
	ld (02b55h),a		;1d5b   ; guarda la linea, byte alto
	ld a,(01e49h)		;1d5e   ; el rumbo
	add a,a			;1d61   ; x 8: el rumbo
	add a,a			;1d62   ; x 8: el rumbo
	add a,a			;1d63   ; x 8: el rumbo
	ld c,a			;1d64   ; el rumbo + el rumbo + el + el rumbo + el rumbo +, a C
	ld a,(01e48h)		;1d65   ; la pedalada
	add a,c			;1d68   ; la pedalada + el rumbo + el rumbo + el + el rumbo +
	ld hl,01f4eh		;1d69   ; si cada ficha esta elegida
	add a,l			;1d6c   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;1d6d   ; L, ya sumado
	adc a,h			;1d6e   ; el acarreo pasa a H
	sub l			;1d6f   ; sin contar L dos veces
	ld h,a			;1d70   ; H, ya sumado: HL listo
	ld a,(hl)			;1d71   ; lee el byte que toca
	ld b,a			;1d72
	ld d,068h		;1d73
	ld e,068h		;1d75
	call apunta_un_corredor		;1d77   ; apunta un corredor
	ei			;1d7a   ; vuelven las interrupciones, y con ellas la musica
	ret			;1d7b   ; fin de suma_a_la_linea

; ----------------------------------------------------------------------
; DATOS suelto_1D7C: Suelto 1D7C
;   0x1d7c..0x1d80  (4 bytes)
DATA_suelto_1D7C:
	defb 000h,000h,000h,000h	; 1d7c

; ======================================================================
; CODIGO 0x1d80..0x1e0a  (138 bytes)
; ======================================================================


gira:		; Gira
	ld a,e			;1d80
	ld (01e4dh),a		;1d81   ; guarda los mandos
	ld a,(01e48h)		;1d84   ; la pedalada
	ld b,a			;1d87   ; la pedalada, a B
	ld hl,01e49h		;1d88   ; el rumbo
	ld a,(hl)			;1d8b   ; lee el rumbo
	ld (01e47h),a		;1d8c   ; guarda el rumbo de antes
	ld a,(020bfh)		;1d8f   ; el rebote
	bit 7,a		;1d92   ; bit 7 del rebote?
	call z,rebota		;1d94   ; le cambia el rumbo
	ld a,(hl)			;1d97   ; lee el byte que toca
	ld c,a			;1d98
	bit 0,e		;1d99   ; bit 0 de E?
	jr z,mira_si_gira_a_la_izquierda		;1d9b   ; no: mira si gira a la izquierda
	ld ix,01e0ah		;1d9d   ; diez
	ld d,00ah		;1da1
busca_el_rumbo_a_la_derecha:		; Busca el rumbo a la derecha
	cp (ix+000h)		;1da3   ; el rumbo de partida
	jr nz,otro_rumbo		;1da6   ; no: otro rumbo
	ld a,(ix+001h)		;1da8   ; el rumbo que queda
	ld b,(ix+002h)		;1dab   ; el dibujo
	jr rumbo_a_la_derecha_puesto		;1dae   ; rumbo a la derecha puesto
otro_rumbo:		; Otro rumbo
	inc ix		;1db0   ; IX al byte siguiente
	inc ix		;1db2   ; IX al byte siguiente
	inc ix		;1db4   ; IX al byte siguiente
	dec d			;1db6
	jr nz,busca_el_rumbo_a_la_derecha		;1db7   ; no: busca el rumbo a la derecha
	ld a,c			;1db9
rumbo_a_la_derecha_puesto:		; Rumbo a la derecha puesto
	jr mira_si_gira_a_la_izquierda		;1dba   ; mira si gira a la izquierda
mira_si_gira_a_la_izquierda:		; Mira si gira a la izquierda
	bit 1,e		;1dbc   ; bit 1 de E?
	jr z,guarda_el_rumbo		;1dbe   ; no: Y mueve las piernas
	ld ix,01e28h		;1dc0   ; diez
	ld d,00ah		;1dc4
busca_el_rumbo_a_la_izquierda:		; Busca el rumbo a la izquierda
	cp (ix+000h)		;1dc6   ; el rumbo de partida
	jr nz,otro_rumbo_2		;1dc9   ; no: otro rumbo 2
	ld a,(ix+001h)		;1dcb   ; el rumbo que queda
	ld b,(ix+002h)		;1dce   ; el dibujo
	jr rumbo_a_la_izquierda_puesto		;1dd1   ; rumbo a la izquierda puesto
otro_rumbo_2:		; Otro rumbo 2
	inc ix		;1dd3   ; IX al byte siguiente
	inc ix		;1dd5   ; IX al byte siguiente
	inc ix		;1dd7   ; IX al byte siguiente
	dec d			;1dd9
	jr nz,busca_el_rumbo_a_la_izquierda		;1dda   ; no: busca el rumbo a la izquierda
	ld a,c			;1ddc
rumbo_a_la_izquierda_puesto:		; Rumbo a la izquierda puesto
	jr guarda_el_rumbo		;1ddd   ; Y mueve las piernas
guarda_el_rumbo:		; Y mueve las piernas
	and 00fh		;1ddf   ; A: solo los bits de 0x0F
	ld (hl),a			;1de1   ; lo guarda donde apunta HL
	ld d,a			;1de2
	cp c			;1de3
	ld a,b			;1de4
	jr nz,guarda_la_pedalada		;1de5   ; no: guarda la pedalada
	ld a,e			;1de7
	and 003h		;1de8   ; A: solo los bits de 3
	jr z,pedalea_segun_la_velocidad		;1dea   ; si: pedalea segun la velocidad
	ld (01e46h),a		;1dec   ; guarda hacia donde giras
pedalea_segun_la_velocidad:		; Pedalea segun la velocidad
	ld a,(01e4ah)		;1def   ; la velocidad
	cp 010h		;1df2   ; la velocidad: 0x10?
	jr c,rumbo_puesto		;1df4   ; si: rumbo puesto
	cp 028h		;1df6   ; la velocidad: 0x28?
	jr nc,pedalea_deprisa		;1df8   ; no: pedalea deprisa
	ld a,b			;1dfa
	inc a			;1dfb
	jr guarda_la_pedalada		;1dfc   ; guarda la pedalada
pedalea_deprisa:		; Pedalea deprisa
	ld a,b			;1dfe
	and 0feh		;1dff   ; A: solo los bits de 0xFE
	add a,002h		;1e01   ; A + 2
guarda_la_pedalada:		; Guarda la pedalada
	and 007h		;1e03   ; A: solo los bits de 7
	ld b,a			;1e05
	ld (01e48h),a		;1e06   ; guarda la pedalada
rumbo_puesto:		; Rumbo puesto
	ret			;1e09   ; el rumbo ya esta guardado

; ----------------------------------------------------------------------
; DATOS giros_a_la_derecha: Diez: de que rumbo, a cual y con que dibujo
;   0x1e0a..0x1e28  (30 bytes)
DATA_giros_a_la_derecha:
	defb 00bh,00ch,006h,00ch,00dh,006h,00dh,00eh,006h,00eh,00fh,006h,00fh,000h,006h,000h	; 1e0a  ................
	defb 001h,006h,001h,002h,006h,002h,003h,006h,003h,004h,006h,004h,005h,006h	; 1e1a  ..............

; ----------------------------------------------------------------------
; DATOS giros_a_la_izquierda: Diez: de que rumbo, a cual y con que dibujo
;   0x1e28..0x1e46  (30 bytes)
DATA_giros_a_la_izquierda:
	defb 005h,004h,002h,004h,003h,002h,003h,002h,002h,002h,001h,002h,001h,000h,002h,000h	; 1e28  ................
	defb 00fh,002h,00fh,00eh,002h,00eh,00dh,002h,00dh,00ch,002h,00ch,00bh,002h	; 1e38  ..............

; ----------------------------------------------------------------------
; DATOS como_vas: Hacia donde, pedalada, rumbo y velocidad
;   0x1e46..0x1e4a  (4 bytes)
DATA_como_vas:
	defb 000h,000h,000h,000h	; 1e46

; ----------------------------------------------------------------------
; DATOS suelto_1EB1: Suelto 1EB1
;   0x1e4a..0x1e4e  (4 bytes)
DATA_suelto_1EB1:
	defb 000h,000h,000h,000h	; 1e4a

; ----------------------------------------------------------------------
; DATOS avance_de_cada_rumbo: Columnas y lineas, para cuatro velocidades y
;   dieciseis rumbos
;   0x1e4e..0x1ece  (128 bytes)
DATA_avance_de_cada_rumbo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e4e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e5e  ................
	defb 000h,0f0h,010h,0e0h,010h,0f0h,020h,0f0h,010h,000h,020h,010h,010h,010h,010h,020h	; 1e6e  ...... ... .... 
	defb 000h,010h,0f0h,020h,0f0h,010h,0e0h,010h,0f0h,000h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h	; 1e7e  ... ............
	defb 000h,0e8h,018h,0d0h,018h,0e8h,030h,0e8h,018h,000h,030h,018h,018h,018h,018h,030h	; 1e8e  ......0...0....0
	defb 000h,018h,0e8h,030h,0e8h,018h,0d0h,018h,0e8h,000h,0d0h,0e8h,0e8h,0e8h,0e8h,0d0h	; 1e9e  ...0............
	defb 000h,0e0h,020h,0c0h,020h,0e0h,040h,0e0h,020h,000h,040h,020h,020h,020h,020h,040h	; 1eae  .. . .@. .@    @
	defb 000h,020h,0e0h,040h,0e0h,020h,0c0h,020h,0e0h,000h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h	; 1ebe  . .@. . ........

; ----------------------------------------------------------------------
; DATOS avance_de_los_rivales: Lo mismo, para ellos
;   0x1ece..0x1f4e  (128 bytes)
DATA_avance_de_los_rivales:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ece  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ede  ................
	defb 000h,0f0h,008h,0f0h,010h,0f0h,010h,0f8h,010h,000h,010h,008h,010h,010h,008h,010h	; 1eee  ................
	defb 000h,010h,0f8h,010h,0f0h,010h,0f0h,008h,0f0h,000h,0f0h,0f8h,0f0h,0f0h,0f8h,0f0h	; 1efe  ................
	defb 000h,0e8h,00ch,0e8h,018h,0e8h,018h,0f4h,018h,000h,018h,00ch,018h,018h,00ch,018h	; 1f0e  ................
	defb 000h,018h,0f4h,018h,0e8h,018h,0e8h,00ch,0e8h,000h,0e8h,0f4h,0e8h,0e8h,0f4h,0e8h	; 1f1e  ................
	defb 000h,0e0h,010h,0e0h,020h,0e0h,020h,0f0h,020h,000h,020h,010h,020h,020h,010h,020h	; 1f2e  .... . . . .  . 
	defb 000h,020h,0f0h,020h,0e0h,020h,0e0h,010h,0e0h,000h,0e0h,0f0h,0e0h,0e0h,0f0h,0e0h	; 1f3e  . . . ..........

; ----------------------------------------------------------------------
; DATOS dibujo_de_cada_rumbo: Ocho pedaladas por rumbo; los bits 6 y 7, del
;   reves
;   0x1f4e..0x1fce  (128 bytes)
DATA_dibujo_de_cada_rumbo:
	defb 00ah,00ah,00bh,00bh,00ah,00ah,00bh,00bh,048h,048h,049h,049h,048h,048h,049h,049h	; 1f4e  ........HHIIHHII
	defb 046h,046h,047h,047h,046h,046h,047h,047h,044h,044h,045h,045h,044h,044h,045h,045h	; 1f5e  FFGGFFGGDDEEDDEE
	defb 042h,042h,043h,043h,042h,042h,043h,043h,040h,040h,041h,041h,040h,040h,041h,041h	; 1f6e  BBCCBBCC@@AA@@AA
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f7e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f8e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,001h,001h	; 1f9e  ................
	defb 002h,002h,003h,003h,002h,002h,003h,003h,004h,004h,005h,005h,004h,004h,005h,005h	; 1fae  ................
	defb 006h,006h,007h,007h,006h,006h,007h,007h,008h,008h,009h,009h,008h,008h,009h,009h	; 1fbe  ................

; ======================================================================
; CODIGO 0x1fce..0x204e  (128 bytes)
; ======================================================================


mira_el_suelo:		; Las cuatro casillas de alrededor: si no son carretera, frena o te caes
	xor a			;1fce   ; A a cero, para si se esta en el limite
	ld (03ad1h),a		;1fcf   ; guarda si se esta en el limite
	ld a,(01e49h)		;1fd2   ; el rumbo
	add a,a			;1fd5   ; x 2: el rumbo
	ld hl,02050h		;1fd6   ; donde caen las dos ruedas
	add a,l			;1fd9   ; HL + A, sin tocar otros registros: donde caen las dos ruedas
	ld l,a			;1fda   ; L, ya sumado
	adc a,h			;1fdb   ; el acarreo pasa a H
	sub l			;1fdc   ; sin contar L dos veces
	ld h,a			;1fdd   ; H, ya sumado: HL listo
	ld e,(hl)			;1fde   ; E, byte bajo: la segunda rueda
	inc hl			;1fdf   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;1fe0   ; D, byte alto: la segunda rueda
	ld (0204eh),de		;1fe1   ; guarda la segunda rueda
	ld hl,(02b56h)		;1fe5   ; el rincon de la vista
	ld a,l			;1fe8   ; el rincon de la vista, byte bajo, a A
	and 003h		;1fe9   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;1feb   ; el rincon de la vista, byte bajo, a B
	ld a,h			;1fec   ; el rincon de la vista, byte alto, a A
	and 003h		;1fed   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;1fef   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;1ff0   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	add a,a			;1ff1   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;1ff2   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;1ff3   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,b			;1ff4   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	ld hl,09f21h		;1ff5   ; los colores de la vista
	add a,l			;1ff8   ; HL + A, sin tocar otros registros: los colores de la vista
	ld l,a			;1ff9   ; L, ya sumado
	adc a,h			;1ffa   ; el acarreo pasa a H
	sub l			;1ffb   ; sin contar L dos veces
	ld h,a			;1ffc   ; H, ya sumado: HL listo
	ex de,hl			;1ffd   ; HL pasa a DE, y al reves
	ld hl,0016bh		;1ffe   ; 0x016B: a lo que se suma
	add hl,de			;2001   ; 0x016B: a lo que se suma + DE
	ld (026d9h),hl		;2002   ; guarda la primera casilla que se mira
	xor a			;2005   ; A a cero, para si se ha frenado ya
	ld d,a			;2006
	ld (020c0h),a		;2007   ; guarda si se ha frenado ya
	ld a,008h		;200a
	push hl			;200c   ; guarda HL mientras llama a mira_una_casilla
	call mira_una_casilla		;200d   ; mira una casilla
	ld bc,(0204eh)		;2010   ; la segunda rueda
	add hl,bc			;2014   ; HL + la segunda rueda
	ld a,002h		;2015
	call mira_una_casilla		;2017   ; mira una casilla
	ld bc,00000h		;201a   ; 0: para sumarlo
	add hl,bc			;201d   ; HL + 0: para sumarlo
	ld a,001h		;201e
	call mira_una_casilla		;2020   ; mira una casilla
	pop hl			;2023   ; HL otra vez: mira una casilla
	ld bc,00000h		;2024   ; 0: para sumarlo
	add hl,bc			;2027   ; HL + 0: para sumarlo
	ld a,004h		;2028
	call mira_una_casilla		;202a   ; mira una casilla
	ld a,d			;202d
	ld (020beh),a		;202e   ; guarda por donde te has salido
	and a			;2031   ; mira si A es cero
	call z,busca_el_rebote		;2032   ; segun por donde se ha salido
	ret			;2035   ; fin de mira_el_suelo
busca_el_rebote:		; Segun por donde se ha salido
	add a,a			;2036   ; dieciseis rumbos por cada manera de salirse
	add a,a			;2037   ; dieciseis rumbos por cada manera de salirse
	ld d,a			;2038
	ld a,(01e49h)		;2039   ; el rumbo
	and 00ch		;203c   ; el rumbo: solo los bits de 0x0C
	rrca			;203e   ; el rumbo: gira a la derecha
	rrca			;203f   ; el rumbo: gira a la derecha
	or d			;2040   ; el rumbo, junto con D
	ld hl,020c1h		;2041   ; A que rumbo te manda, segun por donde te sales
	add a,l			;2044   ; HL + A, sin tocar otros registros: A que rumbo te manda, segun por donde te sales
	ld l,a			;2045   ; L, ya sumado
	adc a,h			;2046   ; el acarreo pasa a H
	sub l			;2047   ; sin contar L dos veces
	ld h,a			;2048   ; H, ya sumado: HL listo
	ld a,(hl)			;2049   ; lee el byte que toca: el rebote
	ld (020bfh),a		;204a   ; guarda el rebote
	ret			;204d   ; fin de busca_el_rebote

; ----------------------------------------------------------------------
; DATOS casilla_de_delante: Casilla de delante
;   0x204e..0x2050  (2 bytes)
DATA_casilla_de_delante:
	defb 000h,000h	; 204e

; ----------------------------------------------------------------------
; DATOS casillas_segun_el_rumbo: Donde caen las dos ruedas
;   0x2050..0x2070  (32 bytes)
DATA_casillas_segun_el_rumbo:
	defb 020h,000h,020h,000h,001h,000h,001h,000h,021h,000h,021h,000h,000h,000h,000h,000h	; 2050   . .....!.!.....
	defb 000h,000h,000h,000h,000h,000h,01fh,000h,01fh,000h,0ffh,0ffh,0ffh,0ffh,020h,000h	; 2060  .............. .

; ======================================================================
; CODIGO 0x2070..0x20be  (78 bytes)
; ======================================================================


rebota:		; Le cambia el rumbo
	ld (hl),a			;2070   ; lo guarda donde apunta HL
	ld e,000h		;2071
	ld a,000h		;2073   ; 0, para si has chocado
	ld (01a9ah),a		;2075   ; guarda si has chocado
	ret			;2078   ; fin de rebota
mira_una_casilla:		; Mira una casilla
	ld b,a			;2079
	ld a,(hl)			;207a   ; lee el byte que toca
	bit 6,a		;207b   ; bit 6 de A?
	ret nz			;207d   ; sale de mira_una_casilla si no es cero
	ld a,b			;207e
	or d			;207f
	ld d,a			;2080
	call frena_poco		;2081   ; frena poco
	ld a,001h		;2084   ; 1, para si se ha frenado ya
	ld (020c0h),a		;2086   ; guarda si se ha frenado ya
	ld (03ad1h),a		;2089   ; guarda si se esta en el limite
	ld a,003h		;208c   ; 3, para si has chocado
	ld (01a9ah),a		;208e   ; guarda si has chocado
	ld a,038h		;2091
	cp (hl)			;2093
	ld (hl),0c2h		;2094
	ld a,b			;2096
	ret nz			;2097   ; sale de mira_una_casilla si no es cero
	ld (hl),003h		;2098
	xor d			;209a
	ld d,a			;209b
	ret			;209c   ; fin de mira_una_casilla
pierde_velocidad:		; Pierde velocidad
	push bc			;209d   ; guarda BC: se saca mas adelante, en otra parte
	push af			;209e   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld c,010h		;209f
mira_si_va_deprisa:		; Mira si va deprisa
	ld a,(01e4ah)		;20a1   ; la velocidad
	cp c			;20a4   ; la velocidad, contra C
	jr nc,frena_un_escalon		;20a5   ; no: frena un escalon
	ld a,000h		;20a7
	jr guarda_la_velocidad		;20a9   ; guarda la velocidad
frena_un_escalon:		; Frena un escalon
	sub c			;20ab   ; la velocidad - C
	cp 010h		;20ac   ; 0x10?
	jr nc,guarda_la_velocidad		;20ae   ; no: guarda la velocidad
	ld a,010h		;20b0   ; 0x10, para la velocidad
guarda_la_velocidad:		; Guarda la velocidad
	ld (01e4ah),a		;20b2   ; guarda la velocidad
	pop af			;20b5   ; saca A y banderas, que se guardo antes de llegar aqui
	pop bc			;20b6   ; saca BC, que se guardo antes de llegar aqui
	ret			;20b7   ; fin de guarda_la_velocidad
frena_poco:		; Frena poco
	push bc			;20b8   ; guarda BC: se saca mas adelante, en otra parte
	push af			;20b9   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld c,002h		;20ba
	jr mira_si_va_deprisa		;20bc   ; mira si va deprisa

; ----------------------------------------------------------------------
; DATOS por_donde_te_has_salido: Por donde te has salido
;   0x20be..0x20c1  (3 bytes)
DATA_por_donde_te_has_salido:
	defb 000h,000h,000h	; 20be

; ----------------------------------------------------------------------
; DATOS rebotes: A que rumbo te manda, segun por donde te sales
;   0x20c1..0x2101  (64 bytes)
DATA_rebotes:
	defb 0ffh,0ffh,0ffh,0ffh,00eh,00eh,00ah,0ffh,002h,0ffh,006h,004h,0ffh,0ffh,0ffh,0ffh	; 20c1  ................
	defb 0ffh,002h,00ah,00ah,0ffh,000h,00ch,0ffh,0ffh,0ffh,004h,000h,000h,0ffh,000h,0ffh	; 20d1  ................
	defb 008h,0ffh,0ffh,0ffh,00ch,008h,0ffh,0ffh,004h,0ffh,008h,008h,008h,0ffh,008h,00ah	; 20e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,00ch,0ffh,00ch,0ffh,004h,0ffh,004h,0ffh,0ffh,0ffh,0ffh	; 20f1  ................

; ======================================================================
; CODIGO 0x2101..0x215e  (93 bytes)
; ======================================================================


pinta_los_marcadores:		; El mapa, el reloj y el puesto
	ld a,047h		;2101
	call pantalla_de_un_color		;2103   ; borra los puntos y pone el color A
	ld b,000h		;2106
	ld c,0c8h		;2108
	call casilla_a_vram		;210a   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;210d
	add a,020h		;210e   ; A + 0x20
	ld h,a			;2110
	ex de,hl			;2111   ; HL pasa a DE, y al reves
	ld hl,021aeh		;2112   ; colores del mapa del recorrido
	ld b,018h		;2115
	ld c,006h		;2117
	call colores_de_un_dibujo		;2119   ; los del Spectrum, pasados a los del MSX
	ld hl,0223eh		;211c   ; sus puntos
	ld b,000h		;211f
	ld c,0c8h		;2121
	ld d,010h		;2123
	ld e,006h		;2125
	call dibujo_de_un_color		;2127   ; B y C, el sitio
	ld hl,0215eh		;212a   ; letrero de tiempo
	ld b,088h		;212d
	ld c,0c8h		;212f
	ld d,001h		;2131
	ld e,005h		;2133
	call dibujo_de_un_color		;2135   ; B y C, el sitio
	ld hl,02186h		;2138   ; letrero de posicion
	ld b,0a8h		;213b
	ld c,0c8h		;213d
	ld d,001h		;213f
	ld e,005h		;2141
	call dibujo_de_un_color		;2143   ; B y C, el sitio
	ld ix,02586h		;2146
	ld b,090h		;214a
	ld c,0c8h		;214c
	call escribe_en_grande		;214e   ; cifras de 8 por 16, hasta un 0xFF
	ld hl,0266ah		;2151   ; tres
	ld de,03800h		;2154
	ld bc,00060h		;2157
	call copia_a_vram_2		;215a   ; BC bytes de HL a DE
	ret			;215d   ; fin de pinta_los_marcadores

; ----------------------------------------------------------------------
; DATOS letrero_de_tiempo: Letrero de tiempo
;   0x215e..0x2186  (40 bytes)
DATA_letrero_de_tiempo:
	defb 000h,000h,000h,000h,000h,07eh,0dfh,0b1h,0beh,03ch,018h,0d8h,03bh,0b3h,066h,018h	; 215e  .....~...<..;.f.
	defb 0deh,035h,0b3h,066h,018h,0d8h,031h,0beh,066h,018h,0dfh,0b1h,0b0h,03ch,000h,000h	; 216e  .5.f..1.f....<..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 217e  ........

; ----------------------------------------------------------------------
; DATOS letrero_de_posicion: Letrero de posicion
;   0x2186..0x21ae  (40 bytes)
DATA_letrero_de_posicion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh,0efh,05eh,0bdh,020h,025h	; 2186  ..........=.^. %
	defb 028h,050h,0a5h,0a0h,03dh,02fh,050h,0a5h,060h,021h,021h,050h,0a5h,020h,021h,0efh	; 2196  (P..=/P.`!!P. !.
	defb 05eh,0bdh,020h,000h,000h,000h,000h,000h	; 21a6  ^. .....

; ----------------------------------------------------------------------
; DATOS colores_del_mapa_del_recorrido: Colores del mapa del recorrido
;   0x21ae..0x223e  (144 bytes)
DATA_colores_del_mapa_del_recorrido:
	defb 044h,046h,046h,044h,044h,044h,044h,046h,046h,044h,044h,044h,044h,046h,046h,044h	; 21ae  DFFDDDDFFDDDDFFD
	defb 044h,044h,044h,046h,046h,044h,044h,044h,044h,044h,046h,044h,044h,044h,044h,044h	; 21be  DDDFFDDDDDFDDDDD
	defb 046h,046h,044h,044h,044h,044h,046h,046h,044h,044h,044h,046h,046h,044h,044h,044h	; 21ce  FFDDDDFFDDDFFDDD
	defb 044h,046h,046h,044h,044h,044h,044h,044h,046h,046h,044h,044h,044h,044h,046h,046h	; 21de  DFFDDDDDFFDDDDFF
	defb 044h,044h,044h,044h,046h,046h,046h,044h,044h,044h,044h,046h,046h,044h,044h,046h	; 21ee  DDDDFFFDDDDFFDDF
	defb 046h,044h,044h,044h,046h,046h,044h,044h,044h,044h,044h,046h,044h,044h,044h,044h	; 21fe  FDDDFFDDDDDFDDDD
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,044h,044h,044h,044h	; 220e  BBBBBBBBBBBBDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,042h,042h,042h,042h,042h,042h,042h,042h	; 221e  DDDDDDDDBBBBBBBB
	defb 042h,042h,042h,042h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 222e  BBBBDDDDDDDDDDDD

; ----------------------------------------------------------------------
; DATOS mapa_dibujado_del_recorrido: Sus puntos
;   0x223e..0x253e  (768 bytes)
DATA_mapa_dibujado_del_recorrido:
	defb 0dbh,019h,0b6h,0dbh,06dh,0b6h,000h,018h,000h,000h,000h,000h,000h,098h,080h,080h	; 223e  ....m...........
	defb 080h,080h,000h,018h,000h,000h,000h,000h,000h,09fh,080h,080h,080h,080h,000h,00fh	; 224e  ................
	defb 0c0h,000h,000h,000h,000h,080h,0c0h,080h,080h,080h,000h,000h,0fch,000h,000h,000h	; 225e  ................
	defb 0dbh,06ch,07eh,0dbh,06dh,0b6h,000h,000h,006h,000h,000h,000h,000h,083h,0feh,080h	; 226e  .l~.m...........
	defb 080h,080h,000h,007h,0fch,000h,000h,000h,000h,086h,000h,080h,080h,080h,000h,006h	; 227e  ................
	defb 000h,000h,000h,000h,000h,087h,0f8h,080h,080h,080h,000h,003h,0fch,000h,000h,000h	; 228e  ................
	defb 0dbh,060h,00eh,0dbh,06dh,0b6h,000h,000h,006h,000h,000h,000h,000h,080h,086h,080h	; 229e  .`..m...........
	defb 080h,080h,000h,000h,00eh,000h,000h,000h,000h,080h,01ch,080h,080h,080h,000h,001h	; 22ae  ................
	defb 0f8h,000h,000h,000h,000h,083h,0f0h,080h,080h,080h,000h,003h,000h,000h,000h,000h	; 22be  ................
	defb 0dbh,063h,0c6h,0dbh,06dh,0b6h,000h,001h,0e0h,000h,000h,000h,000h,080h,060h,080h	; 22ce  .c..m.........`.
	defb 080h,080h,000h,01fh,0e0h,000h,000h,000h,000h,0bfh,0c0h,080h,080h,080h,000h,030h	; 22de  ...............0
	defb 000h,000h,000h,000h,000h,0bfh,0c0h,080h,080h,080h,000h,01fh,0f0h,000h,000h,000h	; 22ee  ................
	defb 0dbh,000h,078h,0dbh,06dh,0b6h,000h,000h,01ch,000h,000h,000h,000h,080h,09ch,080h	; 22fe  ..x.m...........
	defb 080h,080h,000h,000h,038h,000h,000h,000h,000h,080h,070h,080h,080h,080h,000h,000h	; 230e  ....8.....p.....
	defb 078h,000h,000h,000h,000h,080h,0beh,000h,080h,080h,000h,000h,00fh,080h,000h,000h	; 231e  x...............
	defb 0dbh,06dh,083h,0c0h,06dh,0b6h,000h,000h,000h,0fch,000h,000h,000h,080h,080h,03eh	; 232e  .m..m..........>
	defb 080h,080h,000h,000h,000h,006h,000h,000h,000h,080h,080h,0feh,080h,080h,000h,000h	; 233e  ................
	defb 001h,0fch,000h,000h,000h,080h,081h,0e0h,080h,080h,000h,000h,000h,0f0h,000h,000h	; 234e  ................
	defb 0dbh,06dh,0b6h,03ch,06dh,0b6h,000h,000h,000h,01eh,000h,000h,000h,080h,080h,086h	; 235e  .m.<m...........
	defb 080h,080h,000h,000h,000h,03eh,000h,000h,000h,080h,087h,0fch,080h,080h,000h,000h	; 236e  .....>..........
	defb 00fh,0e0h,000h,000h,000h,080h,08ch,000h,080h,080h,000h,000h,00fh,000h,000h,000h	; 237e  ................
	defb 0dbh,06dh,007h,09bh,06dh,0b6h,000h,000h,001h,080h,000h,000h,000h,08fh,0ffh,080h	; 238e  .m..m...........
	defb 080h,080h,000h,01fh,0ffh,000h,000h,000h,000h,098h,000h,080h,080h,080h,000h,018h	; 239e  ................
	defb 000h,000h,000h,000h,000h,09fh,0f8h,080h,080h,080h,000h,00fh,0fch,000h,000h,000h	; 23ae  ................
	defb 0dbh,060h,00ch,0dbh,06dh,0b6h,000h,000h,00ch,000h,000h,000h,000h,087h,0fch,080h	; 23be  .`..m...........
	defb 080h,080h,000h,00fh,0f8h,000h,000h,000h,000h,08eh,000h,080h,080h,080h,000h,00fh	; 23ce  ................
	defb 0e0h,000h,000h,000h,000h,087h,0f0h,080h,080h,080h,000h,000h,03ch,000h,000h,000h	; 23de  ............<...
	defb 0dbh,06dh,09eh,01bh,06dh,0b6h,000h,000h,007h,0e0h,000h,000h,000h,080h,083h,0f0h	; 23ee  .m..m...........
	defb 080h,080h,000h,000h,000h,03ch,000h,000h,000h,080h,080h,09eh,080h,080h,000h,000h	; 23fe  .....<..........
	defb 000h,006h,000h,000h,000h,080h,080h,07eh,080h,080h,000h,000h,000h,0fch,000h,000h	; 240e  .......~........
	defb 0dbh,06dh,0b6h,0c3h,06dh,0b6h,000h,000h,000h,0f0h,000h,000h,000h,080h,080h,078h	; 241e  .m..m..........x
	defb 080h,080h,000h,000h,000h,018h,000h,000h,000h,080h,07fh,0f8h,080h,080h,000h,000h	; 242e  ................
	defb 0ffh,0f0h,000h,000h,000h,080h,0c0h,000h,080h,080h,000h,000h,0c0h,000h,000h,000h	; 243e  ................
	defb 0dbh,06ch,0c0h,01bh,06dh,0b6h,000h,000h,0ffh,0e0h,000h,000h,000h,080h,07fh,0f0h	; 244e  .l..m...........
	defb 000h,080h,000h,000h,000h,03fh,080h,000h,000h,080h,080h,09fh,0c0h,080h,000h,000h	; 245e  .....?..........
	defb 000h,000h,0c0h,000h,000h,080h,080h,08fh,0c0h,080h,000h,000h,000h,01fh,080h,000h	; 246e  ................
	defb 0dbh,06dh,0b6h,0ceh,06dh,0b6h,000h,000h,000h,007h,080h,000h,000h,080h,080h,083h	; 247e  .m..m...........
	defb 0c0h,080h,000h,000h,000h,000h,0e0h,000h,000h,080h,080h,080h,060h,080h,000h,000h	; 248e  ............`...
	defb 000h,00fh,0e0h,000h,000h,080h,080h,01fh,0c0h,080h,000h,000h,001h,0f8h,000h,000h	; 249e  ................
	defb 0dbh,06ch,03fh,0f3h,06dh,0b6h,000h,000h,07eh,000h,000h,000h,000h,087h,0e0h,080h	; 24ae  .l?.m...~.......
	defb 080h,080h,000h,00fh,0c0h,000h,000h,000h,000h,08ch,000h,080h,080h,080h,000h,00ch	; 24be  ................
	defb 000h,000h,000h,000h,000h,00ch,080h,080h,080h,080h,01fh,0fch,000h,000h,000h,000h	; 24ce  ................
	defb 03fh,0f9h,0b6h,0dbh,06dh,0b6h,030h,000h,000h,000h,000h,000h,03fh,0c0h,080h,080h	; 24de  ?...m.0.....?...
	defb 080h,080h,01fh,0e0h,000h,000h,000h,000h,000h,060h,080h,080h,080h,080h,000h,07fh	; 24ee  .........`......
	defb 000h,000h,000h,000h,000h,0bfh,080h,080h,080h,080h,000h,001h,080h,000h,000h,000h	; 24fe  ................
	defb 0dbh,061h,0b6h,0dbh,06dh,0b6h,000h,01fh,080h,000h,000h,000h,000h,0bfh,000h,080h	; 250e  .a..m...........
	defb 080h,080h,000h,030h,000h,000h,000h,000h,000h,0b0h,080h,080h,080h,080h,000h,030h	; 251e  ...0...........0
	defb 000h,000h,000h,000h,000h,0b0h,080h,080h,080h,080h,000h,030h,000h,000h,000h,000h	; 252e  ...........0....

; ======================================================================
; CODIGO 0x253e..0x256d  (47 bytes)
; ======================================================================


preparado:		; El letrero de antes de salir
	xor a			;253e   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;253f   ; borra los puntos y pone el color A
	ld l,028h		;2542
	ld h,000h		;2544
	ld e,005h		;2546
	ld d,018h		;2548
	ld c,004h		;254a
	ld b,009h		;254c   ; 9 vueltas
	call pinta_un_recuadro		;254e   ; se abre desde el centro
	ld hl,01061h		;2551   ; tu nombre
	ld de,0257bh		;2554
	ld bc,00008h		;2557   ; 8 bytes
	ldir		;255a   ; copia tu nombre
	ld ix,0256dh		;255c   ; textos de preparado
	call escribe_los_textos		;2560   ; columna, linea y texto, hasta un 0xFF
	ld b,096h		;2563   ; 150 vueltas
espera_tres_segundos:		; Espera tres segundos
	halt			;2565
	djnz espera_tres_segundos		;2566   ; repite desde 0x2565, 150 vueltas: borra los puntos y pone el color A
	xor a			;2568   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;2569   ; borra los puntos y pone el color A
	ret			;256c   ; fin de espera_tres_segundos

; ----------------------------------------------------------------------
; DATOS textos_de_preparado: Textos de preparado
;   0x256d..0x2585  (24 bytes)
DATA_textos_de_preparado:
	defb 006h,00bh,078h,020h,050h,052h,045h,050h,041h,052h,041h,044h,04fh,020h,045h,04ch	; 256d  ..x PREPARADO EL
	defb 020h,050h,052h,04fh,054h,041h,0a0h,0ffh	; 257d   PROTA..

; ----------------------------------------------------------------------
; DATOS reloj_a_cero: Reloj a cero
;   0x2585..0x258e  (9 bytes)
DATA_reloj_a_cero:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 2585  .00:00...

; ======================================================================
; CODIGO 0x258e..0x266a  (220 bytes)
; ======================================================================


esta_a_la_vista:		; Con acarreo si no se ve
	ld e,(iy+000h)		;258e   ; lo que le falta para la meta
	ld d,(iy+001h)		;2591   ; lo que le falta, byte alto
	ld hl,(02b51h)		;2594   ; la columna
	dec hl			;2597   ; HL, al byte de antes de la columna
	dec hl			;2598   ; HL, al byte de antes de la columna
	dec hl			;2599   ; HL, al byte de antes de la columna
	push hl			;259a   ; guarda HL: hace falta para otra cosa
	push de			;259b   ; guarda DE: hace falta para otra cosa
	ex de,hl			;259c   ; HL pasa a DE: la columna
	and a			;259d   ; quita el acarreo antes de restar
	sbc hl,de		;259e   ; HL - la columna
	ld a,l			;25a0
	pop de			;25a1   ; DE otra vez, como en 0x259B
	pop hl			;25a2   ; HL otra vez, como en 0x259A
	ret c			;25a3   ; sale de esta_a_la_vista si hay acarreo
	ld bc,0001bh		;25a4   ; 27: para sumarlo
	add hl,bc			;25a7   ; HL + 27: para sumarlo
	and a			;25a8   ; quita el acarreo antes de restar
	sbc hl,de		;25a9   ; 27: para sumarlo - DE
	ret c			;25ab   ; sale de esta_a_la_vista si hay acarreo
	ex af,af'			;25ac   ; guarda A en el otro juego: la linea: lo que falta para la meta
	ld hl,(02b54h)		;25ad   ; la linea: lo que falta para la meta
	dec hl			;25b0   ; HL, al byte de antes de la linea: lo que falta para la meta
	dec hl			;25b1   ; HL, al byte de antes de la linea: lo que falta para la meta
	dec hl			;25b2   ; HL, al byte de antes de la linea: lo que falta para la meta
	ld e,(iy+002h)		;25b3
	ld d,(iy+003h)		;25b6
	push hl			;25b9   ; guarda HL: hace falta para otra cosa
	push de			;25ba   ; guarda DE: hace falta para otra cosa
	ex de,hl			;25bb   ; HL pasa a DE: la linea: lo que falta para la meta
	and a			;25bc   ; quita el acarreo antes de restar
	sbc hl,de		;25bd   ; HL - la linea: lo que falta para la meta
	ld a,l			;25bf
	pop de			;25c0   ; DE otra vez, como en 0x25BA
	pop hl			;25c1   ; HL otra vez, como en 0x25B9
	ret c			;25c2   ; sale de esta_a_la_vista si hay acarreo
	ld bc,0001ah		;25c3   ; 26: para sumarlo
	add hl,bc			;25c6   ; HL + 26: para sumarlo
	and a			;25c7   ; quita el acarreo antes de restar
	sbc hl,de		;25c8   ; 26: para sumarlo - DE
	ret c			;25ca   ; sale de esta_a_la_vista si hay acarreo
	and a			;25cb   ; sale sin acarreo, y con Z si A es cero
	ret			;25cc   ; sale con Z si A es cero, y sin acarreo de esta_a_la_vista
choca_con_otro:		; Si hay un corredor encima, pierde velocidad
	ld a,d			;25cd
	add a,00ah		;25ce   ; A + 0x0A
	cp 068h		;25d0   ; 0x68?
	ret c			;25d2   ; sale de choca_con_otro si es menor
	ld a,d			;25d3
	cp 072h		;25d4   ; 0x72?
	ret nc			;25d6   ; sale de choca_con_otro si es mayor o igual
	ld a,e			;25d7
	add a,006h		;25d8   ; A + 6
	cp 068h		;25da   ; 0x68?
	ret c			;25dc   ; sale de choca_con_otro si es menor
	ld a,e			;25dd
	cp 06eh		;25de   ; 0x6E?
	ret nc			;25e0   ; sale de choca_con_otro si es mayor o igual
	ld a,001h		;25e1   ; 1, para si has chocado
	ld (01a9ah),a		;25e3   ; guarda si has chocado
	jp pierde_velocidad		;25e6   ; pierde velocidad
pinta_los_puntos_del_mapa:		; Con sprites: tu y el primero
	ld hl,(0411ah)		;25e9   ; los rivales
	res 2,h		;25ec   ; quita el bit 2 de los rivales, byte alto
	ld a,l			;25ee   ; los rivales, byte bajo, a A
	srl h		;25ef   ; entre 2: los rivales
	rra			;25f1   ; los rivales, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;25f2   ; entre 2: los rivales
	rra			;25f4   ; los rivales, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,0bdh		;25f5   ; los rivales, byte bajo + 0xBD
	ld c,a			;25f7   ; los rivales, byte bajo, a C
	ld hl,(0411ch)		;25f8   ; la linea del primer rival
	ld a,l			;25fb   ; la linea del primer rival, byte bajo, a A
	srl h		;25fc   ; entre 2: la linea del primer rival
	rra			;25fe   ; la linea del primer rival, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;25ff   ; entre 2: la linea del primer rival
	rra			;2601   ; la linea del primer rival, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;2602   ; entre 2: la linea del primer rival
	rra			;2604   ; la linea del primer rival, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,0f8h		;2605   ; la linea del primer rival, byte bajo + 0xF8
	ld b,a			;2607   ; la linea del primer rival, byte bajo, a B
	ld hl,026cah		;2608   ; el parpadeo de los puntos
	inc (hl)			;260b   ; el parpadeo de los puntos + 1
	ld a,(hl)			;260c   ; lee el parpadeo de los puntos
	and 004h		;260d   ; el parpadeo de los puntos: solo los bits de 4
	ld e,00fh		;260f
	jr z,pon_los_tres_sprites		;2611   ; si: pon los tres sprites
	ld e,004h		;2613
pon_los_tres_sprites:		; Pon los tres sprites
	ld d,002h		;2615
	call pon_un_sprite		;2617   ; D, cual
	ld hl,(02b51h)		;261a   ; la columna
	res 2,h		;261d   ; quita el bit 2 de la columna, byte alto
	ld a,l			;261f   ; la columna, byte bajo, a A
	srl h		;2620   ; entre 2: la columna
	rra			;2622   ; la columna, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;2623   ; entre 2: la columna
	rra			;2625   ; la columna, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,0c0h		;2626   ; la columna, byte bajo + 0xC0
	ld c,a			;2628   ; la columna, byte bajo, a C
	ld hl,(02b54h)		;2629   ; la linea: lo que falta para la meta
	ld a,l			;262c   ; la linea: lo que falta para la meta, byte bajo, a A
	srl h		;262d   ; entre 2: la linea: lo que falta para la meta
	rra			;262f   ; la linea: lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;2630   ; entre 2: la linea: lo que falta para la meta
	rra			;2632   ; la linea: lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;2633   ; entre 2: la linea: lo que falta para la meta
	rra			;2635   ; la linea: lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,0fah		;2636   ; la linea: lo que falta para la meta, byte bajo + 0xFA
	ld b,a			;2638   ; la linea: lo que falta para la meta, byte bajo, a B
	ld d,000h		;2639
	ld e,00ah		;263b
	call pon_un_sprite		;263d   ; D, cual
	ld d,001h		;2640
	ld e,004h		;2642
	call pon_un_sprite		;2644   ; D, cual
	ret			;2647   ; fin de pon_los_tres_sprites
pon_un_sprite:		; D, cual; B y C, el sitio; E, el color
	ld hl,01b00h		;2648
	ld a,d			;264b
	add a,a			;264c   ; cuatro bytes por sprite
	add a,a			;264d   ; cuatro bytes por sprite
	ld l,a			;264e
	ld a,b			;264f
	call un_byte_a_vram		;2650   ; A, en HL
	inc hl			;2653   ; HL al byte siguiente, para la proxima
	ld a,c			;2654
	call un_byte_a_vram		;2655   ; A, en HL
	inc hl			;2658   ; HL al byte siguiente, para la proxima
	ld a,d			;2659
	add a,a			;265a   ; cuatro bytes por sprite
	add a,a			;265b   ; cuatro bytes por sprite
	call un_byte_a_vram		;265c   ; A, en HL
	inc hl			;265f   ; HL al byte siguiente, para la proxima
	ld a,e			;2660
	call un_byte_a_vram		;2661   ; A, en HL
	ld hl,01b0ch		;2664
	jp quita_los_sprites		;2667   ; para el VDP en el primero que toque

; ----------------------------------------------------------------------
; DATOS sprites_del_mapa: Tres
;   0x266a..0x26ca  (96 bytes)
DATA_sprites_del_mapa:
	defb 000h,000h,000h,004h,00ch,013h,020h,040h,020h,013h,00ch,004h,000h,000h,000h,000h	; 266a  ...... @ .......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 267a  ................
	defb 000h,000h,000h,004h,00ch,01fh,03fh,07fh,03fh,01fh,00ch,004h,000h,000h,000h,000h	; 268a  ......?.?.......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 269a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 26aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26ba  ................

; ----------------------------------------------------------------------
; DATOS parpadeo_de_los_puntos: Parpadeo de los puntos
;   0x26ca..0x26d9  (15 bytes)
DATA_parpadeo_de_los_puntos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26ca  ...............

; ----------------------------------------------------------------------
; DATOS casillas_del_corredor_en_la_vista: Casillas del corredor en la vista
;   0x26d9..0x26fc  (35 bytes)
DATA_casillas_del_corredor_en_la_vista:
	defb 000h,000h,07ah,0c6h,010h,0feh,068h,0d8h,07ah,0feh,078h,030h,00dh,07bh,0c6h,00ch	; 26d9  ..z...h.z.x0.{..
	defb 0feh,068h,0d8h,07bh,0feh,074h,030h,002h,0a7h,0c9h,037h,0c9h,000h,000h,000h,000h	; 26e9  .h.{.t0...7.....
	defb 000h,000h,000h	; 26f9

; ----------------------------------------------------------------------
; DATOS medio_paso: Medio paso
;   0x26fc..0x26fe  (2 bytes)
DATA_medio_paso:
	defb 000h,000h	; 26fc

; ======================================================================
; CODIGO 0x26fe..0x2726  (40 bytes)
; ======================================================================


mira_la_meta:		; Al llegar arriba para los relojes y espera
	ld a,(02726h)		;26fe   ; lo que se espera en la meta
	and a			;2701   ; es cero? (lo que se espera en la meta)
	jr nz,espera_en_la_meta		;2702   ; no: espera en la meta
	ld hl,(02b54h)		;2704   ; la linea: lo que falta para la meta
	ld bc,0000eh		;2707   ; 14: para restarlo
	and a			;270a   ; quita el acarreo antes de restar
	sbc hl,bc		;270b   ; la linea: lo que falta para la meta - 14: para restarlo
	ret nc			;270d   ; sale de mira_la_meta si no hay acarreo
	xor a			;270e   ; A a cero, para si corren los relojes
	ld (01b7ah),a		;270f   ; guarda si corren los relojes
	ld a,004h		;2712   ; 4, para el color del borde
	ld (0124ah),a		;2714   ; guarda el color del borde
	ld a,00ah		;2717   ; 0x0A, para lo que se espera en la meta
espera_en_la_meta:		; Espera en la meta
	dec a			;2719
	ld (02726h),a		;271a   ; guarda lo que se espera en la meta
	ret nz			;271d   ; sale de espera_en_la_meta si no es cero: lo que se espera en la meta
	ld a,005h		;271e   ; 5, para el color del borde
	ld (0124ah),a		;2720   ; guarda el color del borde
	jp clasificacion		;2723   ; clasificacion

; ----------------------------------------------------------------------
; DATOS espera_en_la_meta_queda: Espera en la meta queda
;   0x2726..0x2733  (13 bytes)
DATA_espera_en_la_meta_queda:
	defb 000h,02eh,042h,026h,000h,01eh,00ah,016h,014h,00eh,006h,006h,003h	; 2726  ..B&.........

; ======================================================================
; CODIGO 0x2733..0x2782  (79 bytes)
; ======================================================================


pinta_un_recuadro:		; Se abre desde el centro; L, el color; B y C, el sitio; D y E, el tamano
	ld a,d			;2733
	sub 002h		;2734   ; A - 2
	add a,a			;2736   ; de casillas a puntos
	add a,a			;2737   ; de casillas a puntos
	add a,a			;2738   ; de casillas a puntos
	ld (02844h),a		;2739   ; guarda el alto en puntos
	srl d		;273c   ; D: entre 2
	dec d			;273e
	ld (02841h),de		;273f   ; guarda el tamanio del recuadro
	ld a,l			;2743
	call color_del_msx		;2744   ; el color del Spectrum que hay en A, traducido
	ld l,a			;2747
	ld (0283fh),hl		;2748   ; guarda el color del recuadro
	sla c		;274b   ; C: x 2
	sla c		;274d   ; C: x 2
	sla c		;274f   ; C: x 2
	sla b		;2751   ; B: x 2
	sla b		;2753   ; B: x 2
	sla b		;2755   ; B: x 2
	ld (02845h),bc		;2757   ; guarda el sitio del recuadro
	ld c,e			;275b
	ld b,d			;275c
	inc b			;275d
ensancha_el_recuadro:		; Ensancha el recuadro
	push bc			;275e   ; guarda BC mientras llama a pausa_quitada y pinta_los_dos_bordes
	ld a,(02846h)		;275f   ; la fila del recuadro
	ld (02783h),a		;2762   ; guarda la columna del recuadro
	ld (02785h),a		;2765   ; guarda la columna del recuadro
	ld b,c			;2768
	call pausa_quitada		;2769   ; aqui iria una pausa
una_columna_del_recuadro:		; Una columna del recuadro
	push bc			;276c   ; guarda BC mientras llama a pinta_los_dos_bordes
	call pinta_los_dos_bordes		;276d   ; pinta los dos bordes
	ld a,(02783h)		;2770   ; la columna del recuadro
	add a,008h		;2773   ; la columna del recuadro + 8
	ld (02783h),a		;2775   ; guarda la columna del recuadro
	ld (02785h),a		;2778   ; guarda la columna del recuadro
	pop bc			;277b   ; BC otra vez, como en 0x276C
	djnz una_columna_del_recuadro		;277c   ; repite desde 0x276C, B vueltas: pinta los dos bordes
	pop bc			;277e   ; BC otra vez, como en 0x275E
	djnz ensancha_el_recuadro		;277f   ; repite desde 0x275E, B vueltas: la fila del recuadro
	ret			;2781   ; fin de una_columna_del_recuadro

; ----------------------------------------------------------------------
; DATOS cuentas_del_recuadro: Cuentas del recuadro
;   0x2782..0x2786  (4 bytes)
DATA_cuentas_del_recuadro:
	defb 000h,000h,000h,000h	; 2782

; ======================================================================
; CODIGO 0x2786..0x2836  (176 bytes)
; ======================================================================


pinta_los_dos_bordes:		; Pinta los dos bordes
	ld a,(02845h)		;2786   ; el sitio del recuadro
	ld (02782h),a		;2789   ; guarda la columna del borde de arriba
	ld c,a			;278c   ; el sitio del recuadro, a C
	ld a,(02844h)		;278d   ; el alto en puntos
	add a,c			;2790   ; el alto en puntos + el sitio del recuadro
	ld (02784h),a		;2791   ; guarda la columna del borde de abajo
	ld a,(02842h)		;2794   ; lo que queda por abrir
	ld b,a			;2797   ; lo que queda por abrir, a B
sube_y_baja_el_borde:		; Sube y baja el borde
	push bc			;2798   ; guarda BC mientras llama a lee_una_casilla y escribe_una_casilla
	ld bc,(02782h)		;2799   ; la columna del borde de arriba
	push bc			;279d   ; guarda BC mientras llama a lee_una_casilla
	ld a,c			;279e   ; la columna del borde de arriba, byte bajo, a A
	add a,008h		;279f   ; la columna del borde de arriba, byte bajo + 8
	ld c,a			;27a1   ; la columna del borde de arriba, byte bajo, a C
	call lee_una_casilla		;27a2   ; lee una casilla
	pop bc			;27a5   ; BC otra vez: escribe una casilla
	call escribe_una_casilla		;27a6   ; escribe una casilla
	ld bc,(02784h)		;27a9   ; la columna del borde de abajo
	push bc			;27ad   ; guarda BC mientras llama a lee_una_casilla
	call lee_una_casilla		;27ae   ; lee una casilla
	pop bc			;27b1   ; BC otra vez: escribe una casilla
	ld a,c			;27b2
	add a,008h		;27b3   ; A + 8
	ld c,a			;27b5
	call escribe_una_casilla		;27b6   ; escribe una casilla
	ld a,(02782h)		;27b9   ; la columna del borde de arriba
	add a,008h		;27bc   ; la columna del borde de arriba + 8
	ld (02782h),a		;27be   ; guarda la columna del borde de arriba
	ld a,(02784h)		;27c1   ; la columna del borde de abajo
	sub 008h		;27c4   ; la columna del borde de abajo - 8
	ld (02784h),a		;27c6   ; guarda la columna del borde de abajo
	pop bc			;27c9   ; BC otra vez: la columna del borde de arriba
	djnz sube_y_baja_el_borde		;27ca   ; repite desde 0x2798, B vueltas: la columna del borde de arriba
	ld bc,(02782h)		;27cc   ; la columna del borde de arriba
	call casilla_a_vram		;27d0   ; de la linea B y la columna C, en puntos, a HL
	push hl			;27d3   ; guarda HL mientras llama a copia_a_vram
	ld a,(02840h)		;27d4   ; el dibujo del recuadro
	call copia_a_vram		;27d7   ; BC bytes de HL a DE
	pop hl			;27da   ; HL otra vez: el color del recuadro
	ld a,h			;27db
	add a,020h		;27dc   ; A + 0x20
	ld h,a			;27de
	ld a,(0283fh)		;27df   ; el color del recuadro
	call copia_a_vram		;27e2   ; BC bytes de HL a DE
	ld bc,(02784h)		;27e5   ; la columna del borde de abajo
	ld a,c			;27e9   ; la columna del borde de abajo, byte bajo, a A
	add a,008h		;27ea   ; la columna del borde de abajo, byte bajo + 8
	ld c,a			;27ec   ; la columna del borde de abajo, byte bajo, a C
	call casilla_a_vram		;27ed   ; de la linea B y la columna C, en puntos, a HL
	push hl			;27f0   ; guarda HL mientras llama a copia_a_vram
	ld a,(02840h)		;27f1   ; el dibujo del recuadro
	call copia_a_vram		;27f4   ; BC bytes de HL a DE
	pop hl			;27f7   ; HL otra vez: el color del recuadro
	ld a,h			;27f8
	add a,020h		;27f9   ; A + 0x20
	ld h,a			;27fb
	ld a,(0283fh)		;27fc   ; el color del recuadro
	call copia_a_vram		;27ff   ; BC bytes de HL a DE
	ret			;2802   ; fin de sube_y_baja_el_borde
lee_una_casilla:		; Lee una casilla
	call casilla_a_vram		;2803   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;2806   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;2807   ; guarda DE, que saldra en HL
	ld hl,0284fh		;2808   ; la casilla guardada
	ld b,008h		;280b
	call lee_b_bytes		;280d   ; lee b bytes
	pop hl			;2810   ; HL, con lo que habia en DE
	ld a,h			;2811
	add a,020h		;2812   ; A + 0x20
	ld h,a			;2814
	call un_byte_de_la_vram		;2815   ; el de HL
	ld (02857h),a		;2818   ; guarda el color guardado
	ret			;281b   ; fin de lee_una_casilla
escribe_una_casilla:		; Escribe una casilla
	call casilla_a_vram		;281c   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;281f   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;2820   ; guarda DE, que saldra en HL
	ld hl,0284fh		;2821   ; la casilla guardada
	ld b,008h		;2824
	call copia_b_bytes		;2826   ; copia b bytes
	pop hl			;2829   ; HL, con lo que habia en DE
	ld a,h			;282a
	add a,020h		;282b   ; A + 0x20
	ld h,a			;282d
	ld a,(02857h)		;282e   ; el color guardado
	call copia_a_vram		;2831   ; BC bytes de HL a DE
	ret			;2834   ; fin de escribe_una_casilla
pausa_quitada:		; Aqui iria una pausa: solo vuelve
	ret			;2835   ; aqui habia una pausa

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_2836: Trozo sin usar 2836
;   0x2836..0x283f  (9 bytes)
DATA_trozo_sin_usar_2836:
	defb 0f5h,0dbh,099h,0a7h,0eah,037h,028h,0f1h,0c9h	; 2836  .....7(..

; ----------------------------------------------------------------------
; DATOS datos_del_recuadro: Datos del recuadro
;   0x283f..0x284f  (16 bytes)
DATA_datos_del_recuadro:
	defb 007h,0aah,017h,018h,000h,000h,000h,000h,030h,000h,030h,000h,000h,040h,000h,058h	; 283f  ........0.0..@.X

; ----------------------------------------------------------------------
; DATOS casilla_guardada: Casilla guardada
;   0x284f..0x2857  (8 bytes)
DATA_casilla_guardada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 284f  ........

; ----------------------------------------------------------------------
; DATOS color_guardado: Color guardado
;   0x2857..0x285f  (8 bytes)
DATA_color_guardado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2857  ........

; ----------------------------------------------------------------------
; DATOS primer_bloque_de_la_vista: Primer bloque de la vista
;   0x285f..0x2861  (2 bytes)
DATA_primer_bloque_de_la_vista:
	defb 000h,000h	; 285f

; ======================================================================
; CODIGO 0x2861..0x28df  (126 bytes)
; ======================================================================


monta_la_vista:		; El recorrido visto desde arriba
	ld hl,(02b51h)		;2861   ; la columna
	ld a,(02b54h)		;2864   ; la linea: lo que falta para la meta
	ld h,a			;2867   ; la linea: lo que falta para la meta, a H
	ld (02b56h),hl		;2868   ; guarda el rincon de la vista
	push hl			;286b   ; guarda HL, que saldra en DE
	ex de,hl			;286c   ; HL pasa a DE: el rincon de la vista
	ld hl,(02b54h)		;286d   ; la linea: lo que falta para la meta
	res 0,l		;2870   ; quita el bit 0 de la linea: lo que falta para la meta, byte bajo
	res 1,l		;2872   ; quita el bit 1 de la linea: lo que falta para la meta, byte bajo
	ld c,l			;2874   ; la linea: lo que falta para la meta, byte bajo, a C
	ld b,h			;2875   ; la linea: lo que falta para la meta, byte alto, a B
	sra b		;2876   ; la linea: lo que falta para la meta, byte alto: entre 2, con signo
	rr c		;2878   ; la linea: lo que falta para la meta, byte bajo: a la derecha, con el acarreo
	push hl			;287a   ; guarda HL, que saldra en BC
	add hl,hl			;287b   ; la linea: lo que falta para la meta x 2, y quedan 1
	add hl,hl			;287c   ; la linea: lo que falta para la meta x 2, y ya esta
	add hl,bc			;287d   ; la linea: lo que falta para la meta + BC
	pop bc			;287e   ; BC, con lo que habia en HL
	add hl,bc			;287f   ; la linea: lo que falta para la meta + BC
	ld bc,087f1h		;2880
	add hl,bc			;2883   ; la linea: lo que falta para la meta + que bloque va en cada sitio
	ld (0285fh),hl		;2884   ; guarda el primer bloque
	push hl			;2887   ; guarda HL: hace falta para otra cosa (la columna)
	ld a,(02b51h)		;2888   ; la columna
	srl a		;288b   ; entre 4: la columna
	srl a		;288d   ; entre 4: la columna
	exx			;288f   ; cambia al otro juego de registros: la columna, byte alto
	ld b,a			;2890   ; la columna, a B
	ld a,(02b52h)		;2891   ; la columna, byte alto
	rrca			;2894   ; los bits bajos, arriba: la columna, byte alto
	rrca			;2895   ; los bits bajos, arriba: la columna, byte alto
	and 0c0h		;2896   ; la columna, byte alto: solo los bits de 0xC0
	or b			;2898   ; la columna, byte alto, junto con la columna
	ld b,a			;2899   ; la columna, byte alto, a B
	ld c,b			;289a   ; la columna, byte alto, a C
	pop hl			;289b   ; HL otra vez, como en 0x2887
	pop de			;289c   ; DE, con lo que habia en HL
	push hl			;289d   ; guarda HL: se saca mas adelante, en otra parte
	exx			;289e   ; vuelve a los de antes
	ex de,hl			;289f   ; HL pasa a DE, y al reves
	ld a,h			;28a0
	cpl			;28a1
	and 003h		;28a2   ; A: solo los bits de 3
	inc a			;28a4
	ld c,a			;28a5
	ld a,h			;28a6
	and 003h		;28a7   ; A: solo los bits de 3
	add a,a			;28a9   ; los bytes de una fila de bloques
	add a,a			;28aa   ; los bytes de una fila de bloques
	add a,a			;28ab   ; los bytes de una fila de bloques
	add a,a			;28ac   ; los bytes de una fila de bloques
	add a,a			;28ad   ; los bytes de una fila de bloques
	ld b,a			;28ae
	ld de,0a300h		;28af   ; los puntos de la vista
	call nz,columna_cortada		;28b2   ; columna cortada
	ld iy,028dfh		;28b5   ; trozo de programa al que se salta con IY
	exx			;28b9   ; cambia al otro juego de registros
	push de			;28ba   ; guarda DE, que saldra en HL
	exx			;28bb   ; vuelve a los de antes
	pop hl			;28bc   ; HL, con lo que habia en DE
	ld a,h			;28bd
	and 003h		;28be   ; A: solo los bits de 3
	ld b,006h		;28c0
	jr z,columnas_que_se_ven		;28c2   ; si: columnas que se ven
	dec b			;28c4
columnas_que_se_ven:		; Columnas que se ven
	ld a,l			;28c5
	and 003h		;28c6   ; A: solo los bits de 3
	ld c,006h		;28c8
	jr z,monta_la_primera_fila		;28ca   ; si: monta la primera fila
	inc c			;28cc
monta_la_primera_fila:		; Monta la primera fila
	push bc			;28cd   ; guarda BC: se saca mas adelante, en otra parte
	exx			;28ce   ; cambia al otro juego de registros
	ld c,b			;28cf
	push hl			;28d0   ; guarda HL: se saca mas adelante, en otra parte
	exx			;28d1   ; vuelve a los de antes: HL, sus puntos
	push de			;28d2   ; guarda DE: se saca mas adelante, en otra parte
	ld b,c			;28d3
	push bc			;28d4   ; guarda BC: se saca mas adelante, en otra parte
	call busca_un_bloque		;28d5   ; HL, sus puntos
	ld bc,00020h		;28d8
	ld a,004h		;28db
	jp (ix)		;28dd

; ----------------------------------------------------------------------
; DATOS vuelta_de_las_filas: Trozo de programa al que se salta con IY
;   0x28df..0x2907  (40 bytes)
DATA_vuelta_de_las_filas:
	defb 0d9h,00ch,0d9h,0c1h,010h,0efh,0e1h,001h,000h,004h,009h,0ebh,0d9h,0e1h,0c5h,001h	; 28df  ................
	defb 016h,000h,009h,0c1h,0d9h,0c1h,010h,0d6h,0d9h,00eh,000h,07ah,0d9h,0e6h,003h,04fh	; 28ef  ...........z...O
	defb 006h,000h,0c4h,007h,029h,0c3h,073h,02ah	; 28ff  ....).s*

; ======================================================================
; CODIGO 0x2907..0x2919  (18 bytes)
; ======================================================================


columna_cortada:		; Columna cortada
	exx			;2907   ; cambia al otro juego de registros: trozo de programa al que se salta con IY
	ld c,b			;2908
	exx			;2909   ; vuelve a los de antes: trozo de programa al que se salta con IY
	ld iy,02919h		;290a   ; trozo de programa al que se salta con IY
	push de			;290e   ; guarda DE: se saca mas adelante, en otra parte
	ld a,007h		;290f
	push af			;2911   ; guarda A y banderas: se saca mas adelante, en otra parte
	push bc			;2912   ; guarda BC: se saca mas adelante, en otra parte
	call busca_un_bloque		;2913   ; HL, sus puntos
	ld a,c			;2916
	jp (ix)		;2917

; ----------------------------------------------------------------------
; DATOS vuelta_de_la_columna: Trozo de programa al que se salta con IY
;   0x2919..0x293a  (33 bytes)
DATA_vuelta_de_la_columna:
	defb 0d9h,00ch,0d9h,0c1h,0f1h,03dh,0c2h,011h,029h,0d1h,079h,087h,087h,087h,087h,087h	; 2919  .....=..).y.....
	defb 06fh,026h,000h,029h,029h,029h,019h,0ebh,0d9h,0c5h,001h,016h,000h,009h,0c1h,0d9h	; 2929  o&.)))..........
	defb 0c9h	; 2939

; ----------------------------------------------------------------------
; DATOS pinta_un_bloque_a_trozos: Trozo de programa al que se salta con IX
;   0x293a..0x29b4  (122 bytes)
DATA_pinta_un_bloque_a_trozos:
	defb 0d5h,008h,07dh,080h,06fh,07ch,0ceh,000h,067h,008h,001h,01ch,000h,008h,079h,0edh	; 293a  ..}.o|..g.....y.
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh	; 294a  .......O........
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 295a  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh	; 296a  ...........O....
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh	; 297a  .......O........
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 298a  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,008h	; 299a  ...........O....
	defb 03dh,020h,09ah,0d1h,013h,013h,013h,013h,0fdh,0e9h	; 29aa  = ........

; ----------------------------------------------------------------------
; DATOS pinta_un_bloque_del_reves: Trozo de programa al que se salta con IX
;   0x29b4..0x2a36  (130 bytes)
DATA_pinta_un_bloque_del_reves:
	defb 0c5h,001h,0efh,0ffh,009h,0c1h,013h,013h,013h,0d5h,008h,07dh,0a7h,098h,06fh,07ch	; 29b4  ...........}..o|
	defb 0deh,000h,067h,008h,001h,024h,000h,008h,079h,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh	; 29c4  ..g..$..y.......
	defb 0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h	; 29d4  .O...........O..
	defb 0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh	; 29e4  .........O......
	defb 0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh	; 29f4  .....O..........
	defb 0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h	; 2a04  .O...........O..
	defb 0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh	; 2a14  .........O......
	defb 0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,008h,03dh,0c2h,0cbh,029h,0d1h,013h	; 2a24  .....O....=..)..
	defb 0fdh,0e9h	; 2a34

; ======================================================================
; CODIGO 0x2a36..0x2a73  (61 bytes)
; ======================================================================


busca_un_bloque:		; HL, sus puntos; IX, como se pinta
	push bc			;2a36   ; guarda BC: hace falta para otra cosa
	exx			;2a37   ; cambia al otro juego de registros
	push hl			;2a38   ; guarda HL: hace falta para otra cosa
	ld a,c			;2a39
	exx			;2a3a   ; vuelve a los de antes
	pop hl			;2a3b   ; HL otra vez, como en 0x2A38
	ld b,000h		;2a3c
	sub (hl)			;2a3e
	jr c,bloque_del_reves		;2a3f   ; si: bloque del reves
	cp 015h		;2a41   ; 0x15?
	jr nc,bloque_del_reves		;2a43   ; no: bloque del reves
	inc a			;2a45
	add a,l			;2a46   ; HL + A, sin tocar otros registros
	ld l,a			;2a47   ; L, ya sumado
	adc a,h			;2a48   ; el acarreo pasa a H
	sub l			;2a49   ; sin contar L dos veces
	ld h,a			;2a4a   ; H, ya sumado: HL listo
	ld b,(hl)			;2a4b
bloque_del_reves:		; Bloque del reves
	ld a,b			;2a4c
	and 07fh		;2a4d   ; A: solo los bits de 0x7F
	bit 7,b		;2a4f   ; bit 7 de B?
	ld ix,0293ah		;2a51   ; trozo de programa al que se salta con IX
	jr z,bloque_del_derecho		;2a55   ; si: bloque del derecho
	inc a			;2a57
	ld ix,029b4h		;2a58   ; trozo de programa al que se salta con IX
bloque_del_derecho:		; Bloque del derecho
	ld c,000h		;2a5c
	ld l,a			;2a5e
	srl a		;2a5f   ; A: entre 2
	rr c		;2a61   ; C: a la derecha, con el acarreo
	ld b,a			;2a63
	ld a,l			;2a64
	add a,a			;2a65   ; dieciseis bytes de colores por bloque
	ld l,a			;2a66
	ld h,000h		;2a67   ; H a cero, para multiplicar solo L
	add hl,hl			;2a69   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;2a6a   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;2a6b   ; x 8: dieciseis bytes de colores por bloque
	add hl,bc			;2a6c   ; HL + BC
	ld bc,054a4h		;2a6d
	add hl,bc			;2a70   ; HL + puntos y colores
	pop bc			;2a71   ; BC otra vez, como en 0x2A36
	ret			;2a72   ; fin de bloque_del_derecho

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_2A73: Trozo sin usar 2A73
;   0x2a73..0x2b50  (221 bytes)
DATA_trozo_sin_usar_2A73:
	defb 0d9h,0e1h,0d9h,011h,021h,09fh,00eh,007h,006h,007h,0c5h,0d9h,048h,0e5h,0d9h,0d5h	; 2a73  ....!.......H...
	defb 041h,0c5h,0d9h,079h,096h,0e5h,0d9h,0e1h,006h,000h,038h,00bh,0feh,015h,030h,007h	; 2a83  A..y......8...0.
	defb 03ch,085h,06fh,08ch,095h,067h,046h,078h,008h,078h,0e6h,07fh,00eh,000h,06fh,0cbh	; 2a93  <.o..gFx.x....o.
	defb 03fh,0cbh,019h,047h,07dh,087h,06fh,026h,000h,029h,029h,029h,009h,008h,0cbh,07fh	; 2aa3  ?..G}.o&.)))....
	defb 028h,040h,001h,033h,055h,009h,013h,013h,013h,0d5h,001h,024h,000h,079h,0edh,0a8h	; 2ab3  (@.3U......$.y..
	defb 0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h	; 2ac3  ......O.........
	defb 0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh	; 2ad3  ..O...........O.
	defb 009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0d1h,013h	; 2ae3  ..........O.....
	defb 018h,03eh,001h,024h,055h,009h,0d5h,001h,01ch,000h,079h,0edh,0a0h,0edh,0a0h,0edh	; 2af3  .>.$U.....y.....
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 2b03  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh	; 2b13  ...........O....
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0d1h,013h,013h,013h,013h	; 2b23  .......O........
	defb 0d9h,00ch,0d9h,0c1h,005h,0c2h,084h,02ah,0e1h,001h,080h,000h,009h,0ebh,0d9h,0e1h	; 2b33  .......*........
	defb 0c5h,001h,016h,000h,009h,0c1h,0d9h,0c1h,005h,0c2h,07dh,02ah,0c9h	; 2b43  ..........}*.

; ----------------------------------------------------------------------
; DATOS sitio_en_el_recorrido: Columna y linea, con su fraccion
;   0x2b50..0x2b51  (1 bytes)
DATA_sitio_en_el_recorrido:
	defb 000h	; 2b50

; ----------------------------------------------------------------------
; DATOS rincon_del_fondo: Rincon del fondo
;   0x2b51..0x2b54  (3 bytes)
DATA_rincon_del_fondo:
	defb 0b8h,004h,000h	; 2b51

; ----------------------------------------------------------------------
; DATOS fila_de_la_vista: Fila de la vista
;   0x2b54..0x2b56  (2 bytes)
DATA_fila_de_la_vista:
	defb 010h,000h	; 2b54

; ----------------------------------------------------------------------
; DATOS rincon_de_la_vista: Rincon de la vista
;   0x2b56..0x2b58  (2 bytes)
DATA_rincon_de_la_vista:
	defb 000h,000h	; 2b56

; ----------------------------------------------------------------------
; DATOS sitio_de_antes: Sitio de antes
;   0x2b58..0x2b5c  (4 bytes)
DATA_sitio_de_antes:
	defb 000h,000h,000h,000h	; 2b58

; ======================================================================
; CODIGO 0x2b5c..0x2b9e  (66 bytes)
; ======================================================================


direcciones_de_las_lineas:		; Direcciones de las lineas
	ld hl,09d83h		;2b5c   ; se rellenan al empezar
	ld de,04000h		;2b5f   ; resto 4000
	ld b,018h		;2b62   ; 24 vueltas
una_direccion:		; Una direccion
	ld (hl),e			;2b64
	inc hl			;2b65   ; HL al byte siguiente de se rellenan al empezar
	ld (hl),d			;2b66
	inc hl			;2b67   ; HL al byte siguiente de se rellenan al empezar
	inc d			;2b68
	ld a,d			;2b69
	and 007h		;2b6a   ; A: solo los bits de 7
	jr nz,una_direccion		;2b6c   ; no: una direccion
	ld (hl),e			;2b6e
	inc hl			;2b6f   ; HL al byte siguiente de se rellenan al empezar
	ld a,d			;2b70
	dec a			;2b71
	and 018h		;2b72   ; A: solo los bits de 0x18
	rrca			;2b74   ; A: gira a la derecha
	rrca			;2b75   ; A: gira a la derecha
	rrca			;2b76   ; A: gira a la derecha
	or 058h		;2b77   ; A, con los bits de 0x58 puestos
	ld (hl),a			;2b79   ; lo guarda en se rellenan al empezar
	inc hl			;2b7a   ; HL al byte siguiente de se rellenan al empezar
	ld a,e			;2b7b
	add a,020h		;2b7c   ; A + 0x20
	ld e,a			;2b7e
	jr c,tercio_siguiente		;2b7f   ; si: tercio siguiente
	ld a,d			;2b81
	sub 008h		;2b82   ; A - 8
	ld d,a			;2b84
tercio_siguiente:		; Tercio siguiente
	djnz una_direccion		;2b85   ; repite desde 0x2B64, 24 vueltas
	ret			;2b87   ; fin de tercio_siguiente
pinta_y_ensenia:		; Las figuras, y espera a que la interrupcion la suba
	call pinta_a_los_corredores		;2b88   ; pinta a los corredores
	call pon_el_color_de_tu_corredor		;2b8b   ; nueve casillas de otro color
	call pinta_los_adornos		;2b8e   ; arboles y publico, con su color
	ld a,001h		;2b91   ; 1, para si la vista esta lista
	ld (02b9eh),a		;2b93   ; guarda si la vista esta lista
	ei			;2b96   ; vuelven las interrupciones, y con ellas la musica
espera_a_que_se_vea:		; Espera a que se vea
	ld a,(02b9eh)		;2b97   ; si la vista esta lista
	and a			;2b9a   ; es cero? (si la vista esta lista)
	jr nz,espera_a_que_se_vea		;2b9b   ; no: espera a que se vea
	ret			;2b9d   ; fin de espera_a_que_se_vea

; ----------------------------------------------------------------------
; DATOS vista_lista: Vista lista
;   0x2b9e..0x2b9f  (1 bytes)
DATA_vista_lista:
	defb 000h	; 2b9e

; ======================================================================
; CODIGO 0x2b9f..0x2caa  (267 bytes)
; ======================================================================


sube_la_vista:		; En tres tiradas
	ld hl,(02b56h)		;2b9f   ; el rincon de la vista
	ld a,l			;2ba2   ; el rincon de la vista, byte bajo, a A
	and 003h		;2ba3   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;2ba5   ; el rincon de la vista, byte bajo, a B
	ld a,h			;2ba6   ; el rincon de la vista, byte alto, a A
	and 003h		;2ba7   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;2ba9   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;2baa   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	add a,a			;2bab   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;2bac   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;2bad   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,b			;2bae   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	exx			;2baf   ; cambia al otro juego de registros: los colores de la vista
	ld hl,09f21h		;2bb0   ; los colores de la vista
	add a,l			;2bb3   ; el rincon de la vista + el + + el + los colores de la vista, byte bajo
	ld l,a			;2bb4   ; el rincon de la vista + el + + los colores de la, a L
	ld a,h			;2bb5
	adc a,000h		;2bb6   ; A + 0, con el acarreo
	ld h,a			;2bb8
	ld bc,00228h		;2bb9
	exx			;2bbc   ; vuelve a los de antes: los puntos de la vista
	ld a,b			;2bbd
	ld hl,0a300h		;2bbe   ; los puntos de la vista
	add a,l			;2bc1   ; A + los puntos de la vista, byte bajo
	ld l,a			;2bc2
	push hl			;2bc3   ; guarda HL mientras llama a sube_casillas y toca_si_no_se_ha_quitado
	exx			;2bc4   ; cambia al otro juego de registros
	push hl			;2bc5   ; guarda HL mientras llama a sube_casillas y toca_si_no_se_ha_quitado
	ld de,02000h		;2bc6
	exx			;2bc9   ; vuelve a los de antes: sube casillas
	ld b,018h		;2bca
	ld c,008h		;2bcc
	ld de,00000h		;2bce
	call sube_casillas		;2bd1   ; sube casillas
	call toca_si_no_se_ha_quitado		;2bd4   ; toca si no se ha quitado
	exx			;2bd7   ; cambia al otro juego de registros
	pop hl			;2bd8   ; HL otra vez, como en 0x2BC5
	ld de,00100h		;2bd9   ; 256: para sumarlo
	add hl,de			;2bdc   ; HL + 256: para sumarlo
	ld de,02800h		;2bdd   ; 10240: para sumarlo
	exx			;2be0   ; vuelve a los de antes
	ld b,018h		;2be1
	ld c,008h		;2be3
	pop hl			;2be5   ; HL otra vez, como en 0x2BC3
	ld de,00800h		;2be6   ; 2048: para sumarlo
	add hl,de			;2be9   ; HL + 2048: para sumarlo
	ld de,00800h		;2bea
	push hl			;2bed   ; guarda HL mientras llama a sube_casillas y toca_si_no_se_ha_quitado
	exx			;2bee   ; cambia al otro juego de registros: sube casillas
	push hl			;2bef   ; guarda HL mientras llama a sube_casillas y toca_si_no_se_ha_quitado
	exx			;2bf0   ; vuelve a los de antes: sube casillas
	call sube_casillas		;2bf1   ; sube casillas
	call toca_si_no_se_ha_quitado		;2bf4   ; toca si no se ha quitado
	exx			;2bf7   ; cambia al otro juego de registros
	pop hl			;2bf8   ; HL otra vez, como en 0x2BEF
	ld de,00100h		;2bf9   ; 256: para sumarlo
	add hl,de			;2bfc   ; HL + 256: para sumarlo
	ld de,03000h		;2bfd   ; 12288: para sumarlo
	exx			;2c00   ; vuelve a los de antes
	ld b,018h		;2c01
	ld c,007h		;2c03
	pop hl			;2c05   ; HL otra vez: si se juega con joystick
	ld de,00800h		;2c06   ; 2048: para sumarlo
	add hl,de			;2c09   ; HL + 2048: para sumarlo
	ld de,01000h		;2c0a   ; si se juega con joystick
	call sube_casillas		;2c0d   ; sube casillas
	call toca_si_no_se_ha_quitado		;2c10   ; toca si no se ha quitado
	ret			;2c13   ; fin de sube_la_vista
sube_casillas:		; Sube casillas
	ld a,c			;2c14
	ld (02caah),a		;2c15   ; guarda cuantas casillas se suben
una_columna_de_casillas:		; Una columna de casillas
	push bc			;2c18   ; guarda BC: se saca mas adelante, en otra parte
	push de			;2c19   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;2c1a   ; guarda HL: se saca mas adelante, en otra parte
	ex de,hl			;2c1b   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;2c1c   ; HL, la direccion de la VRAM
	ex de,hl			;2c1f   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;2c20   ; 32: para sumarlo
	ld a,(02caah)		;2c23   ; cuantas casillas se suben
ocho_lineas:		; Ocho lineas
	ex af,af'			;2c26   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;2c27   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c28   ; a la VRAM
	add hl,bc			;2c2a   ; HL + BC
	ld a,(hl)			;2c2b   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c2c   ; a la VRAM
	add hl,bc			;2c2e   ; HL + BC
	ld a,(hl)			;2c2f   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c30   ; a la VRAM
	add hl,bc			;2c32   ; HL + BC
	ld a,(hl)			;2c33   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c34   ; a la VRAM
	add hl,bc			;2c36   ; HL + BC
	ld a,(hl)			;2c37   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c38   ; a la VRAM
	add hl,bc			;2c3a   ; HL + BC
	ld a,(hl)			;2c3b   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c3c   ; a la VRAM
	add hl,bc			;2c3e   ; HL + BC
	ld a,(hl)			;2c3f   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c40   ; a la VRAM
	add hl,bc			;2c42   ; HL + BC
	ld a,(hl)			;2c43   ; lee el byte que toca: a la VRAM
	out (098h),a		;2c44   ; a la VRAM
	add hl,bc			;2c46   ; HL + BC
	ex af,af'			;2c47   ; recupera el A guardado
	dec a			;2c48
	jp nz,ocho_lineas		;2c49   ; no: ocho lineas
	exx			;2c4c   ; cambia al otro juego de registros: cuantas casillas se suben
	push de			;2c4d   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;2c4e   ; guarda HL: se saca mas adelante, en otra parte
	ld a,(02caah)		;2c4f   ; cuantas casillas se suben
	jp mira_si_cambia_el_color		;2c52   ; mira si cambia el color
cambia_el_color:		; Cambia el color
	ex de,hl			;2c55   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;2c56   ; HL, la direccion de la VRAM
	ex de,hl			;2c59   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;2c5a   ; guarda A en el otro juego
	ld d,017h		;2c5b
	ld bc,00020h		;2c5d   ; 32: para sumarlo
una_linea_de_color:		; Una linea de color
	ex af,af'			;2c60   ; guarda A en el otro juego
	ld e,(hl)			;2c61
	add hl,bc			;2c62   ; HL + BC
	ld a,(de)			;2c63   ; lee el byte que toca
	ex (sp),hl			;2c64   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;2c65   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;2c66   ; a la VRAM
	nop			;2c68
	nop			;2c69
	nop			;2c6a
	out (098h),a		;2c6b   ; a la VRAM
	nop			;2c6d
	nop			;2c6e
	nop			;2c6f
	out (098h),a		;2c70   ; a la VRAM
	nop			;2c72
	nop			;2c73
	nop			;2c74
	out (098h),a		;2c75   ; a la VRAM
	nop			;2c77
	nop			;2c78
	nop			;2c79
	out (098h),a		;2c7a   ; a la VRAM
	nop			;2c7c
	nop			;2c7d
	nop			;2c7e
	out (098h),a		;2c7f   ; a la VRAM
	nop			;2c81
	nop			;2c82
	nop			;2c83
	out (098h),a		;2c84   ; a la VRAM
	nop			;2c86
	nop			;2c87
	nop			;2c88
	out (098h),a		;2c89   ; a la VRAM
	nop			;2c8b
	nop			;2c8c
	nop			;2c8d
	ex af,af'			;2c8e   ; recupera el A guardado
	dec a			;2c8f
	jp nz,una_linea_de_color		;2c90   ; no: una linea de color
casilla_de_la_derecha:		; Casilla de la derecha
	pop de			;2c93   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;2c94   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;2c95   ; 64: para sumarlo
	add hl,bc			;2c98   ; HL + 64: para sumarlo
	ex de,hl			;2c99   ; HL pasa a DE, y al reves
	inc hl			;2c9a   ; HL al byte siguiente, para la proxima
	exx			;2c9b   ; cambia al otro juego de registros
	pop de			;2c9c   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;2c9d   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;2c9e   ; 64: para sumarlo
	add hl,bc			;2ca1   ; HL + 64: para sumarlo
	ex de,hl			;2ca2   ; HL pasa a DE, y al reves
	inc hl			;2ca3   ; HL al byte siguiente, para la proxima
	pop bc			;2ca4   ; saca BC, que se guardo antes de llegar aqui
	dec b			;2ca5
	jp nz,una_columna_de_casillas		;2ca6   ; no: una columna de casillas
	ret			;2ca9   ; fin de casilla_de_la_derecha

; ----------------------------------------------------------------------
; DATOS lineas_que_se_suben: Lineas que se suben
;   0x2caa..0x2cab  (1 bytes)
DATA_lineas_que_se_suben:
	defb 000h	; 2caa

; ======================================================================
; CODIGO 0x2cab..0x2d72  (199 bytes)
; ======================================================================


mira_si_cambia_el_color:		; Mira si cambia el color
	ld b,000h		;2cab
mira_el_color_de_una_linea:		; Mira el color de una linea
	ex af,af'			;2cad   ; guarda A en el otro juego: al VDP
	push hl			;2cae   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;2caf   ; la direccion de la VRAM, byte bajo
	out (099h),a		;2cb0   ; al VDP
	ld a,d			;2cb2   ; la direccion de la VRAM, byte alto
	out (099h),a		;2cb3   ; al VDP
	ld l,(hl)			;2cb5
	ld h,000h		;2cb6
	in a,(098h)		;2cb8   ; a la VRAM
	cp (hl)			;2cba
	jp nz,color_distinto		;2cbb   ; no: color distinto
	ex de,hl			;2cbe   ; HL pasa a DE, y al reves
	ld c,008h		;2cbf
	add hl,bc			;2cc1   ; HL + BC
	ex de,hl			;2cc2   ; HL pasa a DE, y al reves
	pop hl			;2cc3   ; HL otra vez, como en 0x2CAE
	ld c,024h		;2cc4
	add hl,bc			;2cc6   ; HL + BC
	ex af,af'			;2cc7   ; recupera el A guardado
	dec a			;2cc8
	jp nz,mira_el_color_de_una_linea		;2cc9   ; no: mira el color de una linea
	jp casilla_de_la_derecha		;2ccc   ; casilla de la derecha
color_distinto:		; Color distinto
	pop hl			;2ccf   ; saca HL, que se guardo antes de llegar aqui
	jp cambia_el_color		;2cd0   ; cambia el color
apunta_un_corredor:		; Apunta un corredor
	ld hl,02d79h		;2cd3   ; cuantos corredores hay apuntados
	ld a,(hl)			;2cd6   ; lee cuantos corredores hay apuntados
	inc (hl)			;2cd7   ; cuantos corredores hay apuntados + 1
	add a,a			;2cd8   ; x 4: cuantos corredores hay apuntados
	add a,a			;2cd9   ; x 4: cuantos corredores hay apuntados
	ld hl,02d7ah		;2cda
	add a,l			;2cdd   ; HL + A, sin tocar otros registros
	ld l,a			;2cde   ; L, ya sumado
	adc a,h			;2cdf   ; el acarreo pasa a H
	sub l			;2ce0   ; sin contar L dos veces
	ld h,a			;2ce1   ; H, ya sumado: HL listo
	push hl			;2ce2   ; HL pasa a HL
	pop hl			;2ce3   ; y ya esta en HL
	ld (hl),b			;2ce4
	inc hl			;2ce5   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;2ce6
	inc hl			;2ce7   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;2ce8
	ret			;2ce9   ; fin de apunta_un_corredor
pinta_a_los_corredores:		; Pinta a los corredores
	ld hl,02d79h		;2cea   ; cuantos corredores hay apuntados
	ld a,(hl)			;2ced   ; lee cuantos corredores hay apuntados
	and a			;2cee   ; mira si A es cero
	ret z			;2cef   ; sale de pinta_a_los_corredores si es cero
	ld (hl),000h		;2cf0   ; 0, en cuantos corredores hay apuntados
	ld hl,02d7ah		;2cf2
un_corredor:		; Un corredor
	push af			;2cf5   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld a,018h		;2cf6   ; 0x18, para las filas que se ven
	ld (02d72h),a		;2cf8   ; guarda las filas que se ven
	ld de,00000h		;2cfb
	ld (02d73h),de		;2cfe   ; guarda lo que se salta de la figura
	ld (02d75h),de		;2d02   ; guarda lo que se salta por abajo
	ld b,(hl)			;2d06
	inc hl			;2d07   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;2d08
	inc hl			;2d09   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2d0a   ; lee el byte que toca
	inc hl			;2d0b   ; HL al byte siguiente, para la proxima
	inc hl			;2d0c   ; HL al byte siguiente, para la proxima
	cp 008h		;2d0d   ; 8?
	jr c,otro_corredor_que_pintar		;2d0f   ; si: otro corredor que pintar
	cp 0d0h		;2d11   ; 0xD0?
	jr nc,otro_corredor_que_pintar		;2d13   ; no: otro corredor que pintar
	ld d,a			;2d15
	cp 018h		;2d16   ; 0x18?
	jr nc,recorta_por_abajo		;2d18   ; no: recorta por abajo
	push hl			;2d1a   ; guarda HL: hace falta para otra cosa (las filas que se ven)
	ld (02d72h),a		;2d1b   ; guarda las filas que se ven
	ld a,018h		;2d1e   ; 0x18 menos D
	sub d			;2d20   ; 0x18 menos D - D
	add a,a			;2d21   ; seis bytes por linea: mascara y dibujo de tres
	ld l,a			;2d22
	add a,a			;2d23   ; seis bytes por linea: mascara y dibujo de tres
	add a,l			;2d24
	ld l,a			;2d25
	ld h,000h		;2d26
	ld (02d73h),hl		;2d28   ; guarda lo que se salta de la figura
	pop hl			;2d2b   ; HL otra vez, como en 0x2D1A
	ld d,018h		;2d2c
	jr mira_como_se_pinta		;2d2e   ; segun hacia donde mire
recorta_por_abajo:		; Recorta por abajo
	cp 0c0h		;2d30   ; 0xC0?
	jr c,mira_como_se_pinta		;2d32   ; si: segun hacia donde mire
	push hl			;2d34   ; guarda HL: hace falta para otra cosa (las filas que se ven)
	ld a,0d0h		;2d35   ; 0xD0 menos D
	sub d			;2d37   ; 0xD0 menos D - D
	ld (02d72h),a		;2d38   ; guarda las filas que se ven
	add a,a			;2d3b   ; seis bytes por linea: mascara y dibujo de tres
	ld l,a			;2d3c
	add a,a			;2d3d   ; seis bytes por linea: mascara y dibujo de tres
	add a,l			;2d3e
	ld l,a			;2d3f
	ld a,090h		;2d40   ; 0x90 menos L
	sub l			;2d42   ; 0x90 menos L - L
	ld l,a			;2d43
	ld h,000h		;2d44
	ld (02d75h),hl		;2d46   ; guarda lo que se salta por abajo
	pop hl			;2d49   ; HL otra vez, como en 0x2D34
mira_como_se_pinta:		; Segun hacia donde mire: hay dibujos para la mitad de los rumbos
	ld a,e			;2d4a
	cp 0d0h		;2d4b   ; 0xD0?
	jr nc,otro_corredor_que_pintar		;2d4d   ; no: otro corredor que pintar
	ld e,a			;2d4f
	ld c,b			;2d50
	push hl			;2d51   ; guarda HL: se saca mas adelante, en otra parte
	ld a,b			;2d52
	and 0c0h		;2d53   ; A: solo los bits de 0xC0
	jr z,pintalo_del_derecho		;2d55   ; si: pintalo del derecho
	cp 080h		;2d57   ; 0x80?
	jr z,sin_dibujo		;2d59   ; si: sin dibujo
	cp 040h		;2d5b   ; 0x40?
	jr z,pintalo_del_reves		;2d5d   ; si: pintalo del reves
	jr corredor_pintado		;2d5f   ; corredor pintado
pintalo_del_reves:		; Pintalo del reves
	call pinta_un_corredor_del_reves		;2d61   ; pinta un corredor del reves
	jr corredor_pintado		;2d64   ; corredor pintado
sin_dibujo:		; Sin dibujo
	jr corredor_pintado		;2d66   ; corredor pintado
pintalo_del_derecho:		; Pintalo del derecho
	call pinta_un_corredor		;2d68   ; pinta un corredor
corredor_pintado:		; Corredor pintado
	pop hl			;2d6b   ; saca HL, que se guardo antes de llegar aqui
otro_corredor_que_pintar:		; Otro corredor que pintar
	pop af			;2d6c   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;2d6d
	jp nz,un_corredor		;2d6e   ; no: un corredor
	ret			;2d71   ; fin de otro_corredor_que_pintar

; ----------------------------------------------------------------------
; DATOS recortes_de_la_figura: Recortes de la figura
;   0x2d72..0x2d79  (7 bytes)
DATA_recortes_de_la_figura:
	defb 020h,000h,000h,000h,000h,000h,000h	; 2d72

; ----------------------------------------------------------------------
; DATOS corredores_apuntados: Cuantos, y cuatro bytes por cada uno
;   0x2d79..0x2dcc  (83 bytes)
DATA_corredores_apuntados:
	defb 000h,03ch,03eh,00fh,00eh,003h,0c9h,0edh,044h,05fh,048h,0cdh,0b0h,03dh,03ah,0f4h	; 2d79  .<>.....D_H..=:.
	defb 03dh,0a7h,028h,013h,021h,0f6h,03dh,011h,0d7h,03ch,001h,008h,000h,0edh,0b0h,021h	; 2d89  =.(.!.=..<.....!
	defb 0c8h,03ch,03eh,014h,00eh,002h,0c9h,03ah,062h,03ch,0a7h,020h,002h,0afh,0c9h,021h	; 2d99  .<>....:b<. ...!
	defb 097h,03ch,03eh,00fh,00eh,004h,0c9h,0afh,032h,0f4h,03dh,0cbh,021h,0cbh,021h,006h	; 2da9  .<>.....2.=.!.!.
	defb 000h,0ddh,021h,04ch,03bh,0ddh,009h,043h,0ddh,05eh,000h,016h,000h,021h,069h,010h	; 2db9  ..!L;..C.^...!i.
	defb 019h,000h,000h	; 2dc9

; ======================================================================
; CODIGO 0x2dcc..0x2eb1  (229 bytes)
; ======================================================================


tabla_de_bytes_del_reves:		; Tabla de bytes del reves
	ld hl,0bb00h		;2dcc   ; la tabla de bytes del reves
un_byte_del_reves:		; Un byte del reves
	ld c,l			;2dcf
	ld b,008h		;2dd0   ; 8 vueltas
un_bit_del_reves:		; Un bit del reves
	rr c		;2dd2   ; C: a la derecha, con el acarreo
	rl a		;2dd4   ; A: a la izquierda, con el acarreo
	djnz un_bit_del_reves		;2dd6   ; repite desde 0x2DD2, 8 vueltas
	ld (hl),a			;2dd8   ; lo guarda en la tabla de bytes del reves
	inc l			;2dd9
	jr nz,un_byte_del_reves		;2dda   ; no: un byte del reves
	ret			;2ddc   ; fin de un_bit_del_reves
pon_el_color_de_tu_corredor:		; Nueve casillas de otro color
	ld hl,(02b56h)		;2ddd   ; el rincon de la vista
	ld a,l			;2de0   ; el rincon de la vista, byte bajo, a A
	and 003h		;2de1   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;2de3   ; el rincon de la vista, byte bajo, a B
	ld a,h			;2de4   ; el rincon de la vista, byte alto, a A
	and 003h		;2de5   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;2de7   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;2de8   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	add a,a			;2de9   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;2dea   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;2deb   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,b			;2dec   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	ld hl,09f21h		;2ded   ; los colores de la vista
	add a,l			;2df0   ; HL + A, sin tocar otros registros: los colores de la vista
	ld l,a			;2df1   ; L, ya sumado
	adc a,h			;2df2   ; el acarreo pasa a H
	sub l			;2df3   ; sin contar L dos veces
	ld h,a			;2df4   ; H, ya sumado: HL listo
	ex de,hl			;2df5   ; HL pasa a DE, y al reves
	ld hl,0014ah		;2df6   ; 0x014A: a lo que se suma
	add hl,de			;2df9   ; 0x014A: a lo que se suma + DE
	ld a,047h		;2dfa   ; 0x47, para guardarlo donde apunta HL
	ld bc,0001eh		;2dfc   ; 30: para sumarlo
	ld (hl),a			;2dff   ; lo guarda donde apunta HL
	inc hl			;2e00   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2e01   ; lo guarda donde apunta HL
	inc hl			;2e02   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2e03   ; lo guarda donde apunta HL
	add hl,bc			;2e04   ; 0x014A: a lo que se suma + 30: para sumarlo
	ld (hl),a			;2e05   ; lo guarda donde apunta HL
	inc hl			;2e06   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2e07   ; lo guarda donde apunta HL
	inc hl			;2e08   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2e09   ; lo guarda donde apunta HL
	add hl,bc			;2e0a   ; 0x014A: a lo que se suma + 30: para sumarlo
	ld (hl),a			;2e0b   ; lo guarda donde apunta HL
	inc hl			;2e0c   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2e0d   ; lo guarda donde apunta HL
	inc hl			;2e0e   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;2e0f   ; lo guarda donde apunta HL
	add hl,bc			;2e10   ; 0x014A: a lo que se suma + 30: para sumarlo
	ret			;2e11   ; fin de pon_el_color_de_tu_corredor
pinta_un_corredor:		; Pinta un corredor
	ld a,b			;2e12
	and 03fh		;2e13   ; A: solo los bits de 0x3F
	add a,a			;2e15   ; 144 bytes por figura: dieciseis y 128
	add a,a			;2e16   ; 144 bytes por figura: dieciseis y 128
	add a,a			;2e17   ; 144 bytes por figura: dieciseis y 128
	add a,a			;2e18   ; 144 bytes por figura: dieciseis y 128
	ld l,a			;2e19
	ld h,000h		;2e1a   ; H a cero, para multiplicar solo L
	push hl			;2e1c   ; guarda HL, que saldra en BC
	add hl,hl			;2e1d   ; x 8: 144 bytes por figura: dieciseis y 128
	add hl,hl			;2e1e   ; x 8: 144 bytes por figura: dieciseis y 128
	add hl,hl			;2e1f   ; x 8: 144 bytes por figura: dieciseis y 128
	pop bc			;2e20   ; BC, con lo que habia en HL
	add hl,bc			;2e21   ; HL + BC
	ld bc,047c4h		;2e22
	add hl,bc			;2e25   ; HL + con su mascara, 24 filas
	ld bc,(02d73h)		;2e26   ; lo que se salta de la figura
	add hl,bc			;2e2a   ; con su mascara, 24 filas + lo que se salta de la figura
	ld b,d			;2e2b
	ld c,e			;2e2c
	ex de,hl			;2e2d   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;2e2e   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ex de,hl			;2e31   ; HL pasa a DE: de la linea B y la columna C a su byte
	ld a,(02d72h)		;2e32   ; las filas que se ven
	ld b,a			;2e35   ; las filas que se ven, a B
linea_del_corredor:		; Linea del corredor
	ld c,(hl)			;2e36
	inc hl			;2e37   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2e38   ; lee el byte que toca
	and c			;2e39
	or (hl)			;2e3a
	inc hl			;2e3b   ; HL al byte siguiente, para la proxima
	ld (de),a			;2e3c   ; lo guarda donde apunta DE
	inc de			;2e3d   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2e3e
	inc hl			;2e3f   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2e40   ; lee el byte que toca
	and c			;2e41
	or (hl)			;2e42
	inc hl			;2e43   ; HL al byte siguiente, para la proxima
	ld (de),a			;2e44   ; lo guarda donde apunta DE
	inc de			;2e45   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2e46
	inc hl			;2e47   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2e48   ; lee el byte que toca
	and c			;2e49
	or (hl)			;2e4a
	inc hl			;2e4b   ; HL al byte siguiente, para la proxima
	ld (de),a			;2e4c   ; lo guarda donde apunta DE
	inc de			;2e4d   ; DE al byte siguiente, para la proxima
	ld a,01dh		;2e4e   ; 0x1D menos E
	add a,e			;2e50   ; DE + A, sin tocar otros registros
	ld e,a			;2e51   ; E, ya sumado
	adc a,d			;2e52   ; el acarreo pasa a D
	sub e			;2e53   ; sin contar E dos veces
	ld d,a			;2e54   ; D, ya sumado: DE listo
	djnz linea_del_corredor		;2e55   ; repite desde 0x2E36, B vueltas
	ret			;2e57   ; fin de linea_del_corredor
pinta_un_corredor_del_reves:		; Pinta un corredor del reves
	ld a,b			;2e58
	and 03fh		;2e59   ; A: solo los bits de 0x3F
	add a,a			;2e5b   ; 144 bytes por figura: dieciseis y 128
	add a,a			;2e5c   ; 144 bytes por figura: dieciseis y 128
	add a,a			;2e5d   ; 144 bytes por figura: dieciseis y 128
	add a,a			;2e5e   ; 144 bytes por figura: dieciseis y 128
	ld l,a			;2e5f
	ld h,000h		;2e60   ; H a cero, para multiplicar solo L
	push hl			;2e62   ; guarda HL, que saldra en BC
	add hl,hl			;2e63   ; x 8: 144 bytes por figura: dieciseis y 128
	add hl,hl			;2e64   ; x 8: 144 bytes por figura: dieciseis y 128
	add hl,hl			;2e65   ; x 8: 144 bytes por figura: dieciseis y 128
	pop bc			;2e66   ; BC, con lo que habia en HL
	add hl,bc			;2e67   ; HL + BC
	ld bc,047c4h		;2e68
	add hl,bc			;2e6b   ; HL + con su mascara, 24 filas
	ld bc,(02d73h)		;2e6c   ; lo que se salta de la figura
	add hl,bc			;2e70   ; con su mascara, 24 filas + lo que se salta de la figura
	ld b,d			;2e71
	ld c,e			;2e72
	ex de,hl			;2e73   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;2e74   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	inc hl			;2e77   ; HL al byte siguiente, para la proxima
	inc hl			;2e78   ; HL al byte siguiente, para la proxima
	ld c,l			;2e79
	ld b,h			;2e7a
	ld a,(02d72h)		;2e7b   ; las filas que se ven
	ld hl,0bb00h		;2e7e   ; la tabla de bytes del reves
linea_del_corredor_del_reves:		; Linea del corredor del reves
	ex af,af'			;2e81   ; guarda A en el otro juego
	ld a,(de)			;2e82   ; lee el byte que toca
	inc de			;2e83   ; DE al byte siguiente, para la proxima
	ld l,a			;2e84
	ld a,(bc)			;2e85
	and (hl)			;2e86
	ex de,hl			;2e87   ; HL pasa a DE, y al reves
	ld e,(hl)			;2e88
	ex de,hl			;2e89   ; HL pasa a DE, y al reves
	inc de			;2e8a   ; DE al byte siguiente, para la proxima
	or (hl)			;2e8b
	ld (bc),a			;2e8c
	dec bc			;2e8d   ; BC, al byte de antes
	ld a,(de)			;2e8e   ; lee el byte que toca
	inc de			;2e8f   ; DE al byte siguiente, para la proxima
	ld l,a			;2e90
	ld a,(bc)			;2e91
	and (hl)			;2e92
	ex de,hl			;2e93   ; HL pasa a DE, y al reves
	ld e,(hl)			;2e94
	ex de,hl			;2e95   ; HL pasa a DE, y al reves
	inc de			;2e96   ; DE al byte siguiente, para la proxima
	or (hl)			;2e97
	ld (bc),a			;2e98
	dec bc			;2e99   ; BC, al byte de antes
	ld a,(de)			;2e9a   ; lee el byte que toca
	inc de			;2e9b   ; DE al byte siguiente, para la proxima
	ld l,a			;2e9c
	ld a,(bc)			;2e9d
	and (hl)			;2e9e
	ex de,hl			;2e9f   ; HL pasa a DE, y al reves
	ld e,(hl)			;2ea0
	ex de,hl			;2ea1   ; HL pasa a DE, y al reves
	inc de			;2ea2   ; DE al byte siguiente, para la proxima
	or (hl)			;2ea3
	ld (bc),a			;2ea4
	ld a,022h		;2ea5   ; 0x22 menos C
	add a,c			;2ea7   ; 0x22 menos C + C
	ld c,a			;2ea8
	adc a,b			;2ea9
	sub c			;2eaa
	ld b,a			;2eab
	ex af,af'			;2eac   ; recupera el A guardado
	dec a			;2ead
	jr nz,linea_del_corredor_del_reves		;2eae   ; no: linea del corredor del reves
	ret			;2eb0   ; fin de linea_del_corredor_del_reves

; ----------------------------------------------------------------------
; DATOS adornos_apuntados: Cuantos, y cuatro bytes por cada uno
;   0x2eb1..0x2ef2  (65 bytes)
DATA_adornos_apuntados:
	defb 000h,028h,003h,026h,0ffh,044h,029h,029h,029h,0ebh,0fdh,06eh,008h,0fdh,066h,000h	; 2eb1  .(.&.D)))..n..f.
	defb 0fdh,07eh,001h,019h,088h,0fdh,075h,008h,0fdh,074h,000h,0fdh,077h,001h,0ddh,06eh	; 2ec1  .~....u..t..w..n
	defb 001h,026h,000h,044h,0cbh,07dh,028h,003h,026h,0ffh,044h,029h,029h,029h,0ebh,0fdh	; 2ed1  .&.D.}(.&.D)))..
	defb 06eh,009h,0fdh,066h,002h,0fdh,07eh,003h,019h,088h,0fah,0f7h,03eh,0fdh,075h,009h	; 2ee1  n..f..~.....>.u.
	defb 0fdh	; 2ef1

; ======================================================================
; CODIGO 0x2ef2..0x3070  (382 bytes)
; ======================================================================


apunta_un_adorno:		; Apunta un adorno
	ld hl,02eb1h		;2ef2   ; cuantos adornos hay apuntados
	ld a,(hl)			;2ef5   ; lee cuantos adornos hay apuntados
	inc (hl)			;2ef6   ; cuantos adornos hay apuntados + 1
	add a,a			;2ef7   ; x 4: cuantos adornos hay apuntados
	add a,a			;2ef8   ; x 4: cuantos adornos hay apuntados
	ld hl,02eb2h		;2ef9
	add a,l			;2efc   ; HL + A, sin tocar otros registros
	ld l,a			;2efd   ; L, ya sumado
	adc a,h			;2efe   ; el acarreo pasa a H
	sub l			;2eff   ; sin contar L dos veces
	ld h,a			;2f00   ; H, ya sumado: HL listo
	push hl			;2f01   ; HL pasa a HL
	pop hl			;2f02   ; y ya esta en HL
	ld (hl),b			;2f03
	inc hl			;2f04   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;2f05
	inc hl			;2f06   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;2f07
	ret			;2f08   ; fin de apunta_un_adorno
pinta_los_adornos:		; Arboles y publico, con su color
	ld hl,02eb1h		;2f09   ; cuantos adornos hay apuntados
	ld a,(hl)			;2f0c   ; lee cuantos adornos hay apuntados
	and a			;2f0d   ; mira si A es cero
	ret z			;2f0e   ; sale de pinta_los_adornos si es cero
	ld (hl),000h		;2f0f   ; 0, en cuantos adornos hay apuntados
	ld hl,02eb2h		;2f11
un_adorno:		; Un adorno
	push af			;2f14   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld a,020h		;2f15   ; 0x20, para las filas que se ven
	ld (02d72h),a		;2f17   ; guarda las filas que se ven
	ld de,00000h		;2f1a
	ld (02d73h),de		;2f1d   ; guarda lo que se salta de la figura
	ld (02d77h),de		;2f21   ; guarda lo que se salta de los colores
	ld (02d75h),de		;2f25   ; guarda lo que se salta por abajo
	ld b,(hl)			;2f29
	inc hl			;2f2a   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;2f2b
	inc hl			;2f2c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2f2d   ; lee el byte que toca
	inc hl			;2f2e   ; HL al byte siguiente, para la proxima
	inc hl			;2f2f   ; HL al byte siguiente, para la proxima
	cp 0d0h		;2f30   ; 0xD0?
	jr nc,otro_adorno		;2f32   ; no: otro adorno
	ld d,a			;2f34
	cp 018h		;2f35   ; 0x18?
	jr nc,recorta_el_adorno_por_abajo		;2f37   ; no: recorta el adorno por abajo
	push hl			;2f39   ; guarda HL: hace falta para otra cosa (las filas que se ven)
	add a,008h		;2f3a   ; A + 8
	ld (02d72h),a		;2f3c   ; guarda las filas que se ven
	ld a,018h		;2f3f   ; 0x18 menos D
	sub d			;2f41   ; 0x18 menos D - D
	ld c,a			;2f42
	add a,a			;2f43   ; ocho bytes por linea: mascara y dibujo de cuatro
	add a,a			;2f44   ; ocho bytes por linea: mascara y dibujo de cuatro
	add a,a			;2f45   ; ocho bytes por linea: mascara y dibujo de cuatro
	ld l,a			;2f46
	ld h,000h		;2f47
	ld (02d73h),hl		;2f49   ; guarda lo que se salta de la figura
	srl c		;2f4c   ; entre 2: lo que se salta de la figura
	ld l,c			;2f4e
	ld (02d77h),hl		;2f4f   ; guarda lo que se salta de los colores
	pop hl			;2f52   ; HL otra vez, como en 0x2F39
	ld d,018h		;2f53
	jr pinta_el_adorno		;2f55   ; pinta el adorno
recorta_el_adorno_por_abajo:		; Recorta el adorno por abajo
	cp 0b8h		;2f57   ; 0xB8?
	jr c,pinta_el_adorno		;2f59   ; si: pinta el adorno
	push hl			;2f5b   ; guarda HL: hace falta para otra cosa (las filas que se ven)
	ld a,0d0h		;2f5c   ; 0xD0 menos D
	sub d			;2f5e   ; 0xD0 menos D - D
	ld (02d72h),a		;2f5f   ; guarda las filas que se ven
	neg		;2f62   ; A, con el signo cambiado
	ld l,a			;2f64
	ld h,000h		;2f65
	ld (02d75h),hl		;2f67   ; guarda lo que se salta por abajo
	pop hl			;2f6a   ; HL otra vez, como en 0x2F5B
pinta_el_adorno:		; Pinta el adorno
	ld a,e			;2f6b
	cp 0d8h		;2f6c   ; 0xD8?
	jr nc,otro_adorno		;2f6e   ; no: otro adorno
	ld e,a			;2f70
	ld c,b			;2f71
	push hl			;2f72   ; guarda HL mientras llama a puntos_del_adorno y colores_del_adorno
	push de			;2f73   ; guarda DE mientras llama a puntos_del_adorno
	push bc			;2f74   ; guarda BC mientras llama a puntos_del_adorno
	call puntos_del_adorno		;2f75   ; puntos del adorno
	pop bc			;2f78   ; BC otra vez: colores del adorno
	pop de			;2f79   ; DE otra vez: colores del adorno
	call colores_del_adorno		;2f7a   ; colores del adorno
	pop hl			;2f7d   ; HL otra vez, como en 0x2F72
otro_adorno:		; Otro adorno
	pop af			;2f7e   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;2f7f
	jr nz,un_adorno		;2f80   ; no: un adorno
	ret			;2f82   ; fin de otro_adorno
puntos_del_adorno:		; Puntos del adorno
	ld a,b			;2f83
	add a,a			;2f84   ; cuatro bytes por adorno: donde estan sus puntos y sus colores
	add a,a			;2f85   ; cuatro bytes por adorno: donde estan sus puntos y sus colores
	ld hl,052a5h		;2f86   ; donde estan los puntos del adorno
	add a,l			;2f89   ; HL + A, sin tocar otros registros: donde estan los puntos del adorno
	ld l,a			;2f8a   ; L, ya sumado
	adc a,h			;2f8b   ; el acarreo pasa a H
	sub l			;2f8c   ; sin contar L dos veces
	ld h,a			;2f8d   ; H, ya sumado: HL listo
	ld a,(hl)			;2f8e   ; lee el byte que toca
	inc hl			;2f8f   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;2f90
	ld l,a			;2f91
	ld bc,(02d73h)		;2f92   ; lo que se salta de la figura
	add hl,bc			;2f96   ; HL + lo que se salta de la figura
	ld b,d			;2f97
	ld c,e			;2f98
	ex de,hl			;2f99   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;2f9a   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ex de,hl			;2f9d   ; HL pasa a DE: de la linea B y la columna C a su byte
	ld a,(02d72h)		;2f9e   ; las filas que se ven
	ld b,a			;2fa1   ; las filas que se ven, a B
linea_del_adorno:		; Linea del adorno
	ld c,(hl)			;2fa2
	inc hl			;2fa3   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2fa4   ; lee el byte que toca
	and c			;2fa5
	or (hl)			;2fa6
	inc hl			;2fa7   ; HL al byte siguiente, para la proxima
	ld (de),a			;2fa8   ; lo guarda donde apunta DE
	inc de			;2fa9   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2faa
	inc hl			;2fab   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2fac   ; lee el byte que toca
	and c			;2fad
	or (hl)			;2fae
	inc hl			;2faf   ; HL al byte siguiente, para la proxima
	ld (de),a			;2fb0   ; lo guarda donde apunta DE
	inc de			;2fb1   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2fb2
	inc hl			;2fb3   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2fb4   ; lee el byte que toca
	and c			;2fb5
	or (hl)			;2fb6
	inc hl			;2fb7   ; HL al byte siguiente, para la proxima
	ld (de),a			;2fb8   ; lo guarda donde apunta DE
	inc de			;2fb9   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2fba
	inc hl			;2fbb   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2fbc   ; lee el byte que toca
	and c			;2fbd
	or (hl)			;2fbe
	inc hl			;2fbf   ; HL al byte siguiente, para la proxima
	ld (de),a			;2fc0   ; lo guarda donde apunta DE
	inc de			;2fc1   ; DE al byte siguiente, para la proxima
	ld a,01ch		;2fc2   ; 0x1C menos E
	add a,e			;2fc4   ; DE + A, sin tocar otros registros
	ld e,a			;2fc5   ; E, ya sumado
	adc a,d			;2fc6   ; el acarreo pasa a D
	sub e			;2fc7   ; sin contar E dos veces
	ld d,a			;2fc8   ; D, ya sumado: DE listo
	djnz linea_del_adorno		;2fc9   ; repite desde 0x2FA2, B vueltas
	ret			;2fcb   ; fin de linea_del_adorno
colores_del_adorno:		; Colores del adorno
	ld a,b			;2fcc
	add a,a			;2fcd   ; cuatro bytes por adorno: donde estan sus puntos y sus colores
	add a,a			;2fce   ; cuatro bytes por adorno: donde estan sus puntos y sus colores
	ld hl,052a7h		;2fcf   ; donde estan los colores del adorno
	add a,l			;2fd2   ; HL + A, sin tocar otros registros: donde estan los colores del adorno
	ld l,a			;2fd3   ; L, ya sumado
	adc a,h			;2fd4   ; el acarreo pasa a H
	sub l			;2fd5   ; sin contar L dos veces
	ld h,a			;2fd6   ; H, ya sumado: HL listo
	ld a,(hl)			;2fd7   ; lee el byte que toca
	inc hl			;2fd8   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;2fd9
	ld l,a			;2fda
	ld bc,(02d77h)		;2fdb   ; lo que se salta de los colores
	add hl,bc			;2fdf   ; HL + lo que se salta de los colores
	ld b,d			;2fe0
	ld c,e			;2fe1
	ex de,hl			;2fe2   ; HL pasa a DE, y al reves
	call sitio_en_los_colores		;2fe3   ; de la linea B y la columna C a su color en la copia
	ex de,hl			;2fe6   ; HL pasa a DE: de la linea B y la columna C a su color
	ld a,(02d72h)		;2fe7   ; las filas que se ven
	srl a		;2fea   ; entre 8: las filas que se ven
	srl a		;2fec   ; entre 8: las filas que se ven
	srl a		;2fee   ; entre 8: las filas que se ven
	ld b,a			;2ff0   ; las filas que se ven, a B
fila_de_colores_del_adorno:		; Fila de colores del adorno
	ld a,(hl)			;2ff1   ; lee el byte que toca
	inc hl			;2ff2   ; HL al byte siguiente, para la proxima
	and a			;2ff3   ; mira si A es cero
	jr z,segundo_color		;2ff4   ; si: segundo color
	ld (de),a			;2ff6   ; lo guarda donde apunta DE
segundo_color:		; Segundo color
	inc de			;2ff7   ; DE al byte siguiente, para la proxima
	ld a,(hl)			;2ff8   ; lee el byte que toca
	inc hl			;2ff9   ; HL al byte siguiente, para la proxima
	and a			;2ffa   ; mira si A es cero
	jr z,tercer_color		;2ffb   ; si: tercer color
	ld (de),a			;2ffd   ; lo guarda donde apunta DE
tercer_color:		; Tercer color
	inc de			;2ffe   ; DE al byte siguiente, para la proxima
	ld a,(hl)			;2fff   ; lee el byte que toca
	inc hl			;3000   ; HL al byte siguiente, para la proxima
	and a			;3001   ; mira si A es cero
	jr z,cuarto_color		;3002   ; si: cuarto color
	ld (de),a			;3004   ; lo guarda donde apunta DE
cuarto_color:		; Cuarto color
	inc de			;3005   ; DE al byte siguiente, para la proxima
	ld a,(hl)			;3006   ; lee el byte que toca
	inc hl			;3007   ; HL al byte siguiente, para la proxima
	and a			;3008   ; mira si A es cero
	jr z,fila_de_colores_siguiente		;3009   ; si: fila de colores siguiente
	ld (de),a			;300b   ; lo guarda donde apunta DE
fila_de_colores_siguiente:		; Fila de colores siguiente
	inc de			;300c   ; DE al byte siguiente, para la proxima
	ld a,01ch		;300d   ; 0x1C menos E
	add a,e			;300f   ; DE + A, sin tocar otros registros
	ld e,a			;3010   ; E, ya sumado
	adc a,d			;3011   ; el acarreo pasa a D
	sub e			;3012   ; sin contar E dos veces
	ld d,a			;3013   ; D, ya sumado: DE listo
	djnz fila_de_colores_del_adorno		;3014   ; repite desde 0x2FF1, B vueltas
	ret			;3016   ; fin de fila_de_colores_siguiente
clasificacion:		; Clasificacion
	call prepara_la_clasificacion		;3017   ; prepara la clasificacion
	call lineas_de_la_etapa		;301a   ; lineas de la etapa
	call suma_a_la_general		;301d   ; suma a la general
	jp pantalla_del_resultado		;3020   ; entrenando, repetir o dejarlo
lineas_de_la_etapa:		; Lineas de la etapa
	xor a			;3023   ; A a cero, para el puesto que se escribe
	ld (0327eh),a		;3024   ; guarda el puesto que se escribe
	ld b,006h		;3027   ; 6 vueltas
	ld a,(03281h)		;3029   ; si has quedado fuera
	and a			;302c   ; es cero? (si has quedado fuera)
	jr z,una_linea_mas_si_no_entras		;302d   ; si: si vas mas atras del sexto, sales aparte
	inc b			;302f   ; 6 vueltas + 1
una_linea_mas_si_no_entras:		; Si vas mas atras del sexto, sales aparte
	ld hl,03317h		;3030
	ld (03070h),hl		;3033   ; guarda la linea que se rellena
una_linea_de_la_etapa:		; Una linea de la etapa
	push bc			;3036   ; guarda BC: el bucle lo gasta
	ld a,(0327eh)		;3037   ; el puesto que se escribe
	ld l,a			;303a   ; el puesto que se escribe, a L
	ld h,000h		;303b   ; H a cero, para multiplicar solo L
	add hl,hl			;303d   ; x 8: el puesto que se escribe
	add hl,hl			;303e   ; x 8: el puesto que se escribe
	add hl,hl			;303f   ; x 8: el puesto que se escribe
	push hl			;3040   ; guarda HL: el bucle lo gasta
	ld bc,032bah		;3041
	add hl,bc			;3044   ; HL + siete de ocho letras
	ld de,(03070h)		;3045   ; la linea que se rellena
	ld bc,00008h		;3049   ; 8 bytes
	ldir		;304c   ; copia BC bytes de HL a DE en: la linea que se rellena
	inc de			;304e   ; DE al byte siguiente de la linea que se rellena
	inc de			;304f   ; DE al byte siguiente de la linea que se rellena
	inc de			;3050   ; DE al byte siguiente de la linea que se rellena
	pop hl			;3051   ; HL otra vez, como en 0x3040
	ld bc,03282h		;3052
	add hl,bc			;3055   ; HL + siete de ocho letras
	ld bc,00005h		;3056   ; 5 bytes
	ldir		;3059   ; copia BC bytes de HL a DE en: la linea que se rellena
	ld hl,(03070h)		;305b   ; la linea que se rellena
	ld bc,0001fh		;305e   ; 31: para sumarlo
	add hl,bc			;3061   ; la linea que se rellena + 31: para sumarlo
	ld (03070h),hl		;3062   ; guarda la linea que se rellena
	ld a,(0327eh)		;3065   ; el puesto que se escribe
	inc a			;3068   ; el puesto que se escribe + 1
	ld (0327eh),a		;3069   ; guarda el puesto que se escribe
	pop bc			;306c   ; BC otra vez, como en 0x3036
	djnz una_linea_de_la_etapa		;306d   ; repite desde 0x3036, B vueltas: el puesto que se escribe
	ret			;306f   ; fin de una_linea_de_la_etapa

; ----------------------------------------------------------------------
; DATOS linea_que_se_rellena: Linea que se rellena
;   0x3070..0x3072  (2 bytes)
DATA_linea_que_se_rellena:
	defb 017h,033h	; 3070

; ======================================================================
; CODIGO 0x3072..0x312a  (184 bytes)
; ======================================================================


prepara_la_clasificacion:		; Prepara la clasificacion
	call tiempos_de_los_que_no_han_llegado		;3072   ; se calculan por lo que les falta
	xor a			;3075   ; A a cero, para el puesto que se escribe
	ld (0327eh),a		;3076   ; guarda el puesto que se escribe
	ld (0327fh),a		;3079   ; guarda un dato que nadie lee
	xor a			;307c   ; A a cero, para si ya se ha puesto tu nombre
	ld (03280h),a		;307d   ; guarda si ya se ha puesto tu nombre
	ld a,(03b25h)		;3080   ; tu puesto
	and a			;3083   ; es cero? (tu puesto)
	jr nz,ganador_que_no_eres_tu		;3084   ; no: ganador que no eres tu
	call nombre_de_un_clasificado		;3086   ; nombre de un clasificado
	ld hl,01b86h		;3089
	ld de,03282h		;308c   ; siete de ocho letras
	ld bc,00008h		;308f   ; 8 bytes
	ldir		;3092   ; copia BC bytes de HL a DE en: siete de ocho letras
	ld a,001h		;3094   ; 1, para si ya se ha puesto tu nombre
	ld (03280h),a		;3096   ; guarda si ya se ha puesto tu nombre
	jr los_cinco_siguientes		;3099   ; los cinco siguientes
ganador_que_no_eres_tu:		; Ganador que no eres tu
	call nombre_de_un_clasificado		;309b   ; nombre de un clasificado
	ld hl,03fech		;309e   ; los tiempos de llegada
	ld de,03282h		;30a1   ; siete de ocho letras
	ld bc,00008h		;30a4   ; 8 bytes
	ldir		;30a7   ; copia los tiempos de llegada en: siete de ocho letras
los_cinco_siguientes:		; Los cinco siguientes
	ld a,(0327eh)		;30a9   ; el puesto que se escribe
	inc a			;30ac   ; el puesto que se escribe + 1
	ld (0327eh),a		;30ad   ; guarda el puesto que se escribe
	ld b,005h		;30b0   ; 5 vueltas
un_clasificado:		; Un clasificado
	push bc			;30b2   ; guarda BC mientras llama a nombre_de_un_clasificado y tiempo_de_un_clasificado
	call nombre_de_un_clasificado		;30b3   ; nombre de un clasificado
	call tiempo_de_un_clasificado		;30b6   ; tiempo de un clasificado
	ld a,(0327eh)		;30b9   ; el puesto que se escribe
	inc a			;30bc   ; el puesto que se escribe + 1
	ld (0327eh),a		;30bd   ; guarda el puesto que se escribe
	pop bc			;30c0   ; BC otra vez: si has quedado fuera
	djnz un_clasificado		;30c1   ; repite desde 0x30B2, 5 vueltas: nombre de un clasificado
	xor a			;30c3   ; A a cero, para si has quedado fuera
	ld (03281h),a		;30c4   ; guarda si has quedado fuera
	ld a,(03280h)		;30c7   ; si ya se ha puesto tu nombre
	and a			;30ca   ; es cero? (si ya se ha puesto tu nombre)
	jr nz,clasificacion_preparada		;30cb   ; no: clasificacion preparada
	ld a,(03b25h)		;30cd   ; tu puesto
	push af			;30d0   ; guarda A y banderas mientras llama a nombre_de_un_clasificado y tiempo_de_un_clasificado
	ld a,(0327eh)		;30d1   ; el puesto que se escribe
	ld (03b25h),a		;30d4   ; guarda tu puesto
	call nombre_de_un_clasificado		;30d7   ; nombre de un clasificado
	call tiempo_de_un_clasificado		;30da   ; tiempo de un clasificado
	pop af			;30dd   ; A y banderas otra vez: tu puesto
	ld (03b25h),a		;30de   ; guarda tu puesto
	sub 006h		;30e1   ; A - 6
	ld l,a			;30e3
	ld h,000h		;30e4   ; H a cero, para multiplicar solo L
	push hl			;30e6   ; guarda HL, que saldra en BC
	add hl,hl			;30e7   ; x 8: tu puesto
	add hl,hl			;30e8   ; x 8: tu puesto
	add hl,hl			;30e9   ; HL x 2, y ya esta
	pop bc			;30ea   ; BC, con lo que habia en HL
	add hl,bc			;30eb   ; HL + BC
	ld bc,033e3h		;30ec
	add hl,bc			;30ef   ; HL + del septimo al decimotercero
	ld de,033c7h		;30f0   ; texto del ultimo
	ld bc,00008h		;30f3   ; 8 bytes
	ldir		;30f6   ; copia BC bytes de HL a DE en: texto del ultimo
	ld a,001h		;30f8   ; 1, para si has quedado fuera
	ld (03281h),a		;30fa   ; guarda si has quedado fuera
clasificacion_preparada:		; Clasificacion preparada
	ret			;30fd   ; las siete lineas estan listas
tiempo_de_un_clasificado:		; Tiempo de un clasificado
	ld a,(03b25h)		;30fe   ; tu puesto
	ld c,a			;3101   ; tu puesto, a C
	ld a,(0327eh)		;3102   ; el puesto que se escribe
	cp c			;3105   ; el puesto que se escribe, contra tu puesto
	jr z,tu_tiempo		;3106   ; si: tu tiempo
	jr c,busca_su_tiempo		;3108   ; si: busca su tiempo
	dec a			;310a   ; el puesto que se escribe - 1
busca_su_tiempo:		; Busca su tiempo
	ld l,a			;310b   ; el puesto que se escribe, a L
	ld h,000h		;310c   ; H a cero, para multiplicar solo L
	add hl,hl			;310e   ; HL x 2, y quedan 2
	add hl,hl			;310f   ; HL x 2, y quedan 1
	add hl,hl			;3110   ; HL x 2, y ya esta
	ex de,hl			;3111   ; HL pasa a DE, y al reves
	ld iy,03fech		;3112   ; los tiempos de llegada
	add iy,de		;3116   ; IY + DE
	ld l,(iy+006h)		;3118
	ld h,(iy+007h)		;311b
	jr $+43		;311e   ; pon la diferencia
tu_tiempo:		; Tu tiempo
	ld a,001h		;3120   ; 1, para si ya se ha puesto tu nombre
	ld (03280h),a		;3122   ; guarda si ya se ha puesto tu nombre
	ld hl,(01b8ch)		;3125
	jr $+33		;3128   ; pon la diferencia

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_312A: Trozo sin usar 312A
;   0x312a..0x3149  (31 bytes)
DATA_trozo_sin_usar_312A:
	defb 03ah,07eh,032h,06fh,026h,000h,029h,029h,029h,0ebh,0fdh,021h,07ah,032h,0fdh,019h	; 312a  :~2o&.)))..!z2..
	defb 0fdh,06eh,006h,0fdh,066h,007h,0cdh,0d0h,017h,0e6h,003h,05fh,016h,000h,019h	; 313a  .n..f......_...

; ======================================================================
; CODIGO 0x3149..0x3194  (75 bytes)
; ======================================================================


pon_la_diferencia:		; Pon la diferencia
	ld de,(03288h)		;3149   ; tiempos y nombres de la clasificacion
	ld (031a2h),hl		;314d
	ld (0319ah),hl		;3150
	and a			;3153   ; quita el acarreo antes de restar
	sbc hl,de		;3154   ; HL - tiempos y nombres de la clasificacion
	jr z,mismo_tiempo		;3156   ; si: mismo tiempo
	ld a,l			;3158
	call numero_en_cifras		;3159   ; A, en centenas, decenas y unidades
	ld a,e			;315c
	and a			;315d   ; mira si A es cero
	jr nz,decenas_de_la_diferencia		;315e   ; no: decenas de la diferencia
	ld a,0f0h		;3160
decenas_de_la_diferencia:		; Decenas de la diferencia
	add a,030h		;3162   ; A + 0x30
	ld (0319eh),a		;3164
	ld a,b			;3167
	and a			;3168   ; mira si A es cero
	jr nz,unidades_de_la_diferencia		;3169   ; no: unidades de la diferencia
	ld a,0f0h		;316b
unidades_de_la_diferencia:		; Unidades de la diferencia
	add a,030h		;316d   ; A + 0x30
	ld (0319fh),a		;316f
	ld a,c			;3172
	add a,030h		;3173   ; A + 0x30
	ld (031a0h),a		;3175
	ld de,0319ch		;3178
	jr copia_la_diferencia		;317b   ; copia la diferencia
mismo_tiempo:		; Mismo tiempo
	ld de,03194h		;317d   ; tiempo en letras
copia_la_diferencia:		; Copia la diferencia
	ld a,(0327eh)		;3180   ; el puesto que se escribe
	ld l,a			;3183   ; el puesto que se escribe, a L
	ld h,000h		;3184   ; H a cero, para multiplicar solo L
	add hl,hl			;3186   ; x 8: el puesto que se escribe
	add hl,hl			;3187   ; x 8: el puesto que se escribe
	add hl,hl			;3188   ; x 8: el puesto que se escribe
	ld bc,03282h		;3189
	add hl,bc			;318c   ; HL + siete de ocho letras
	ex de,hl			;318d   ; HL pasa a DE, y al reves
	ld bc,00008h		;318e   ; 8 bytes
	ldir		;3191   ; copia BC bytes de HL a DE
	ret			;3193   ; fin de copia_la_diferencia

; ----------------------------------------------------------------------
; DATOS tiempo_en_letras: Tiempo en letras
;   0x3194..0x31a4  (16 bytes)
DATA_tiempo_en_letras:
	defb 020h,04dh,020h,054h,020h,0ffh,000h,000h,020h,041h,020h,033h,030h,0ffh,000h,000h	; 3194   M T ... A 30...

; ======================================================================
; CODIGO 0x31a4..0x327e  (218 bytes)
; ======================================================================


nombre_de_un_clasificado:		; Nombre de un clasificado
	ld a,(0327eh)		;31a4   ; el puesto que se escribe
	ld l,a			;31a7   ; el puesto que se escribe, a L
	ld h,000h		;31a8   ; H a cero, para multiplicar solo L
	add hl,hl			;31aa   ; x 8: el puesto que se escribe
	add hl,hl			;31ab   ; x 8: el puesto que se escribe
	add hl,hl			;31ac   ; x 8: el puesto que se escribe
	ld de,032bah		;31ad   ; siete de ocho letras
	add hl,de			;31b0   ; HL + siete de ocho letras
	ex de,hl			;31b1   ; HL pasa a DE: siete de ocho letras
	ld hl,01061h		;31b2   ; tu nombre
	ld a,(03b25h)		;31b5   ; tu puesto
	ld c,a			;31b8   ; tu puesto, a C
	ld a,(0327eh)		;31b9   ; el puesto que se escribe
	cp c			;31bc   ; el puesto que se escribe, contra tu puesto
	jr z,copia_el_nombre		;31bd   ; si: copia el nombre
	jr c,nombre_de_un_rival		;31bf   ; si: nombre de un rival
	dec a			;31c1   ; el puesto que se escribe - 1
nombre_de_un_rival:		; Nombre de un rival
	ld l,a			;31c2   ; el puesto que se escribe, a L
	ld h,000h		;31c3   ; H a cero, para multiplicar solo L
	add hl,hl			;31c5   ; HL x 2, y quedan 2
	add hl,hl			;31c6   ; HL x 2, y quedan 1
	add hl,hl			;31c7   ; HL x 2, y ya esta
	ld bc,01021h		;31c8   ; los nombres
	add hl,bc			;31cb   ; HL + los nombres
copia_el_nombre:		; Copia el nombre
	ld bc,00008h		;31cc   ; 8 bytes
	ldir		;31cf   ; copia BC bytes de HL a DE
	ret			;31d1   ; fin de copia_el_nombre
tiempos_de_los_que_no_han_llegado:		; Se calculan por lo que les falta
	ld a,(03b25h)		;31d2   ; tu puesto
	cp 00ch		;31d5   ; tu puesto: 0x0C?
	jr c,mira_si_has_ganado		;31d7   ; si: mira si has ganado
	ret			;31d9   ; fin de tiempos_de_los_que_no_han_llegado
mira_si_has_ganado:		; Mira si has ganado
	and a			;31da   ; mira si A es cero
	jr nz,desde_tu_puesto		;31db   ; no: desde tu puesto
	ld hl,01b86h		;31dd
	ld de,03fe4h		;31e0   ; tu tiempo de llegada
	ld bc,00008h		;31e3   ; 8 bytes
	ldir		;31e6   ; copia BC bytes de HL a DE en: tu tiempo de llegada
desde_tu_puesto:		; Desde tu puesto
	ld c,a			;31e8
	ld a,00ch		;31e9   ; 0x0C menos C
	sub c			;31eb   ; 0x0C menos C - C
	ld b,a			;31ec
	ld l,c			;31ed
	ld h,000h		;31ee   ; H a cero, para multiplicar solo L
	add hl,hl			;31f0   ; HL x 2, y ya esta
	push hl			;31f1   ; guarda HL, que saldra en DE
	add hl,hl			;31f2   ; HL x 2, y quedan 1
	add hl,hl			;31f3   ; HL x 2, y ya esta
	ex de,hl			;31f4   ; HL pasa a DE, y al reves
	ld ix,03fech		;31f5   ; los tiempos de llegada
	add ix,de		;31f9   ; IX + DE
	ex de,hl			;31fb   ; HL pasa a DE: los tiempos de llegada
	add hl,hl			;31fc   ; x 2: los tiempos de llegada
	pop de			;31fd   ; DE, con lo que habia en HL
	and a			;31fe   ; quita el acarreo antes de restar
	sbc hl,de		;31ff   ; HL - DE
	ex de,hl			;3201   ; HL pasa a DE, y al reves
	ld iy,0411ah		;3202   ; los rivales
	add iy,de		;3206   ; IY + DE
	ld c,000h		;3208
uno_que_no_ha_llegado:		; Uno que no ha llegado
	push bc			;320a   ; guarda BC: se saca mas adelante, en otra parte
	ld a,c			;320b
	and a			;320c   ; mira si A es cero
	jr nz,unos_segundos_mas		;320d   ; no: unos segundos mas
	ld l,(iy+002h)		;320f
	ld h,(iy+003h)		;3212
	sra h		;3215   ; H: entre 2, con signo
	rr l		;3217   ; L: a la derecha, con el acarreo
	sra h		;3219   ; H: entre 2, con signo
	rr l		;321b   ; L: a la derecha, con el acarreo
	sra h		;321d   ; H: entre 2, con signo
	rr l		;321f   ; L: a la derecha, con el acarreo
	sra h		;3221   ; H: entre 2, con signo
	rr l		;3223   ; L: a la derecha, con el acarreo
	ld a,l			;3225
	jr suma_segundos		;3226   ; suma segundos
unos_segundos_mas:		; Unos segundos mas
	call al_azar_2		;3228   ; con el registro R
	and 003h		;322b   ; A: solo los bits de 3
	inc a			;322d
suma_segundos:		; Suma segundos
	ld e,a			;322e
	ld d,000h		;322f   ; D a cero: solo cuenta E
	ld l,(ix-002h)		;3231
	ld h,(ix-001h)		;3234
	add hl,de			;3237   ; HL + DE
	ld (ix+006h),l		;3238
	ld (ix+007h),h		;323b
	call segundos_a_minutos		;323e   ; segundos a minutos
	ld (ix+000h),d		;3241
	ld (ix+001h),e		;3244
	ld (ix+002h),03ah		;3247
	ld (ix+003h),b		;324b
	ld (ix+004h),c		;324e
	ld bc,00008h		;3251   ; 8: para sumarlo
	add ix,bc		;3254   ; IX, 8 mas: a lo que sigue
	pop bc			;3256   ; saca BC, que se guardo antes de llegar aqui
	inc c			;3257
	djnz uno_que_no_ha_llegado		;3258   ; repite desde 0x320A, B vueltas
	ret			;325a   ; fin de suma_segundos
segundos_a_minutos:		; Segundos a minutos
	ld bc,0003ch		;325b   ; 60: para restarlo
	ld e,0ffh		;325e
quita_minutos:		; Quita minutos
	inc e			;3260
	and a			;3261   ; quita el acarreo antes de restar
	sbc hl,bc		;3262   ; HL - BC
	jr nc,quita_minutos		;3264   ; no: quita minutos
	add hl,bc			;3266   ; HL + BC
	ld a,e			;3267
	ld d,02fh		;3268
minutos_en_letras:		; Minutos en letras
	inc d			;326a
	sub 00ah		;326b   ; A - 0x0A
	jr nc,minutos_en_letras		;326d   ; no: minutos en letras
	add a,03ah		;326f   ; A + 0x3A
	ld e,a			;3271
	ld a,l			;3272
	ld b,02fh		;3273
segundos_en_letras:		; Segundos en letras
	inc b			;3275
	sub 00ah		;3276   ; A - 0x0A
	jr nc,segundos_en_letras		;3278   ; no: segundos en letras
	add a,03ah		;327a   ; A + 0x3A
	ld c,a			;327c
	ret			;327d   ; fin de segundos_en_letras

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_clasificacion: Cuentas de la clasificacion
;   0x327e..0x3282  (4 bytes)
DATA_cuentas_de_la_clasificacion:
	defb 000h,000h,000h,000h	; 327e

; ----------------------------------------------------------------------
; DATOS tiempos_de_la_clasificacion: Siete de ocho letras
;   0x3282..0x3288  (6 bytes)
DATA_tiempos_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h	; 3282

; ----------------------------------------------------------------------
; DATOS tiempos_y_nombres_de_la_clasificacion: Tiempos y nombres de la
;   clasificacion
;   0x3288..0x32ba  (50 bytes)
DATA_tiempos_y_nombres_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3288  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3298  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32a8  ................
	defb 000h,000h	; 32b8

; ----------------------------------------------------------------------
; DATOS nombres_de_la_clasificacion: Siete de ocho letras
;   0x32ba..0x32f2  (56 bytes)
DATA_nombres_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 32ea  ........

; ----------------------------------------------------------------------
; DATOS textos_de_la_clasificacion: Textos de la clasificacion
;   0x32f2..0x33c7  (213 bytes)
DATA_textos_de_la_clasificacion:
	defb 006h,002h,044h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 32f2  ..DCLASIFICACION
	defb 020h,053h,055h,042h,049h,044h,041h,0a0h,003h,005h,007h,050h,052h,049h,04dh,045h	; 3302   SUBIDA....PRIME
	defb 052h,04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h	; 3312  RO:  XXXXXXXX   
	defb 058h,058h,058h,058h,058h,020h,0a0h,003h,007h,006h,053h,045h,047h,055h,04eh,044h	; 3322  XXXXX ....SEGUND
	defb 04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h	; 3332  O:  XXXXXXXX   X
	defb 058h,058h,058h,058h,020h,0a0h,003h,009h,005h,054h,045h,052h,043h,045h,052h,04fh	; 3342  XXXX ....TERCERO
	defb 03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h	; 3352  :  XXXXXXXX   XX
	defb 058h,058h,058h,020h,0a0h,003h,00bh,004h,043h,055h,041h,052h,054h,04fh,03ah,020h	; 3362  XXX ....CUARTO: 
	defb 020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h	; 3372    XXXXXXXX   XXX
	defb 058h,058h,020h,0a0h,003h,00dh,003h,051h,055h,049h,04eh,054h,04fh,03ah,020h,020h	; 3382  XX ....QUINTO:  
	defb 020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h,058h	; 3392   XXXXXXXX   XXXX
	defb 058h,020h,0a0h,003h,00fh,002h,053h,045h,058h,054h,04fh,03ah,020h,020h,020h,020h	; 33a2  X ....SEXTO:    
	defb 058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h,058h,058h	; 33b2  XXXXXXXX   XXXXX
	defb 0a0h,0ffh,003h,012h,043h	; 33c2

; ----------------------------------------------------------------------
; DATOS texto_del_ultimo: Texto del ultimo
;   0x33c7..0x33e3  (28 bytes)
DATA_texto_del_ultimo:
	defb 055h,04ch,054h,049h,04dh,04fh,03ah,020h,020h,020h,058h,058h,058h,058h,058h,058h	; 33c7  ULTIMO:   XXXXXX
	defb 058h,058h,020h,020h,020h,058h,058h,058h,058h,058h,0a0h,0ffh	; 33d7  XX   XXXXX..

; ----------------------------------------------------------------------
; DATOS texto_de_tu_puesto: Del septimo al decimotercero
;   0x33e3..0x3422  (63 bytes)
DATA_texto_de_tu_puesto:
	defb 053h,045h,050h,054h,049h,04dh,04fh,03ah,020h,04fh,043h,054h,041h,056h,04fh,03ah	; 33e3  SEPTIMO: OCTAVO:
	defb 020h,020h,04eh,04fh,056h,045h,04eh,04fh,03ah,020h,020h,044h,045h,043h,049h,04dh	; 33f3    NOVENO:  DECIM
	defb 04fh,03ah,020h,020h,055h,04eh,044h,045h,043h,049h,04dh,04fh,03ah,044h,055h,04fh	; 3403  O:  UNDECIMO:DUO
	defb 044h,045h,043h,049h,04dh,04fh,055h,04ch,054h,049h,04dh,04fh,03ah,020h,020h	; 3413  DECIMOULTIMO:  

; ======================================================================
; CODIGO 0x3422..0x3478  (86 bytes)
; ======================================================================


suma_a_la_general:		; Suma a la general
	ld hl,0100fh		;3422
	ld de,03478h		;3425   ; la general de antes
	ld bc,00012h		;3428   ; 18 bytes
	ldir		;342b   ; copia BC bytes de HL a DE en: la general de antes
	ld ix,01069h		;342d   ; los puestos en el llano
	ld b,00ch		;3431   ; 12 vueltas
un_corredor_de_la_general:		; Un corredor de la general
	push bc			;3433   ; guarda BC: hace falta para otra cosa
	ld a,(ix+000h)		;3434
	and a			;3437   ; mira si A es cero
	jr z,otro_corredor_de_la_general		;3438   ; si: otro corredor de la general
	dec a			;343a
	ld c,a			;343b
	ld l,a			;343c
	ld h,000h		;343d   ; H a cero, para multiplicar solo L
	add hl,hl			;343f   ; x 8: mira si A es cero
	add hl,hl			;3440   ; HL x 2, y quedan 1
	add hl,hl			;3441   ; HL x 2, y ya esta
	ld de,03ff2h		;3442   ; 16370: para sumarlo
	add hl,de			;3445   ; HL + 16370: para sumarlo
	ld e,(hl)			;3446   ; E, byte bajo de la direccion leida
	inc hl			;3447   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;3448   ; D, byte alto: la general de antes
	ld l,c			;3449
	ld h,000h		;344a   ; H a cero, para multiplicar solo L
	add hl,hl			;344c   ; x 2: D, byte alto: la general de antes
	ld bc,03478h		;344d   ; la general de antes
	add hl,bc			;3450   ; HL + la general de antes
	ld c,(hl)			;3451   ; C, byte bajo de la direccion leida
	inc hl			;3452   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;3453   ; B, byte alto de la direccion leida
	ex de,hl			;3454   ; HL pasa a DE, y al reves
	add hl,bc			;3455   ; HL + BC
	ex de,hl			;3456   ; HL pasa a DE, y al reves
	ld (hl),d			;3457   ; guarda D en la general de antes
	dec hl			;3458   ; HL, al byte de antes de la general de antes
	ld (hl),e			;3459   ; guarda E en la general de antes
otro_corredor_de_la_general:		; Otro corredor de la general
	inc ix		;345a   ; IX al byte siguiente
	pop bc			;345c   ; BC otra vez: tu general de antes
	djnz un_corredor_de_la_general		;345d   ; repite desde 0x3433, 12 vueltas
	ld hl,(03488h)		;345f   ; tu general de antes
	ld de,(01b8ch)		;3462
	add hl,de			;3466   ; tu general de antes + DE
	ld (03488h),hl		;3467   ; guarda tu general de antes
	ld ix,03478h		;346a   ; la general de antes
	call pasa_la_general_a_la_lista		;346e   ; pasa la general a la lista
	call ordena_los_tiempos		;3471   ; por burbuja
	call textos_de_los_nueve		;3474   ; textos de los nueve
	ret			;3477   ; fin de otro_corredor_de_la_general

; ----------------------------------------------------------------------
; DATOS general_de_antes: Los tiempos con los que se entro, por si se repite
;   0x3478..0x348a  (18 bytes)
DATA_general_de_antes:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3478  ................
	defb 000h,000h	; 3488

; ======================================================================
; CODIGO 0x348a..0x351d  (147 bytes)
; ======================================================================


pasa_la_general_a_la_lista:		; Pasa la general a la lista
	ld iy,03b6eh		;348a   ; la lista de puestos
	ld b,008h		;348e   ; 8 vueltas
	ld c,000h		;3490   ; 0, para quien es
uno_a_la_lista:		; Uno a la lista
	ld l,(ix+000h)		;3492
	ld h,(ix+001h)		;3495
	ld (iy+001h),l		;3498   ; guarda su marca
	ld (iy+002h),h		;349b   ; guarda su marca, byte alto
	ld (iy+000h),c		;349e   ; guarda quien es
	ld (iy+003h),000h		;34a1   ; separador, a cero
	inc c			;34a5
	ld de,00004h		;34a6   ; 4: para sumarlo
	add iy,de		;34a9   ; IY, 4 mas: a lo que sigue
	ld de,00002h		;34ab   ; 2: para sumarlo
	add ix,de		;34ae   ; IX, 2 mas: a lo que sigue
	djnz uno_a_la_lista		;34b0   ; repite desde 0x3492, 8 vueltas: su marca
	ld c,050h		;34b2   ; 0x50, para quien es
	ld l,(ix+000h)		;34b4
	ld h,(ix+001h)		;34b7
	ld (iy+001h),l		;34ba   ; guarda su marca
	ld (iy+002h),h		;34bd   ; guarda su marca, byte alto
	ld (iy+000h),c		;34c0   ; guarda quien es
	ld (iy+003h),048h		;34c3   ; separador: 0x48
	ld a,009h		;34c7   ; 9, para cuantos hay que ordenar
	ld (03c21h),a		;34c9   ; guarda cuantos hay que ordenar
	ret			;34cc   ; fin de uno_a_la_lista
textos_de_los_nueve:		; Textos de los nueve
	ld ix,03b6eh		;34cd   ; la lista de puestos
	ld iy,03556h		;34d1   ; nueve
	ld b,009h		;34d5   ; 9 vueltas
una_linea_de_la_general:		; Una linea de la general
	push bc			;34d7   ; guarda BC mientras llama a segundos_a_minutos
	ld hl,01061h		;34d8   ; tu nombre
	ld a,(ix+000h)		;34db   ; quien es
	cp 050h		;34de   ; quien es: 0x50?
	jr z,nombre_y_tiempo		;34e0   ; si: nombre y tiempo
	ld l,a			;34e2   ; quien es, a L
	ld h,000h		;34e3   ; H a cero, para multiplicar solo L
	add hl,hl			;34e5   ; x 8: quien es
	add hl,hl			;34e6   ; x 8: quien es
	add hl,hl			;34e7   ; HL x 2, y ya esta
	ld bc,01021h		;34e8   ; los nombres
	add hl,bc			;34eb   ; HL + los nombres
nombre_y_tiempo:		; Nombre y tiempo
	ex de,hl			;34ec   ; HL pasa a DE, y al reves
	push iy		;34ed   ; IY pasa a HL
	pop hl			;34ef   ; y ya esta en HL
	ld bc,00006h		;34f0   ; 6: para sumarlo
	add hl,bc			;34f3   ; HL + 6: para sumarlo
	ex de,hl			;34f4   ; HL pasa a DE, y al reves
	ld bc,00008h		;34f5   ; 8 bytes
	ldir		;34f8   ; copia BC bytes de HL a DE
	ld l,(ix+001h)		;34fa   ; su marca
	ld h,(ix+002h)		;34fd   ; su marca, byte alto
	call segundos_a_minutos		;3500   ; segundos a minutos
	ld (iy+014h),d		;3503
	ld (iy+015h),e		;3506
	ld (iy+01ah),b		;3509
	ld (iy+01bh),c		;350c
	ld bc,00004h		;350f   ; 4: para sumarlo
	add ix,bc		;3512   ; IX, 4 mas: a lo que sigue
	ld bc,00020h		;3514   ; 32: para sumarlo
	add iy,bc		;3517   ; IY, 32 mas: a lo que sigue
	pop bc			;3519   ; BC otra vez, como en 0x34D7
	djnz una_linea_de_la_general		;351a   ; repite desde 0x34D7, 9 vueltas: tu nombre
	ret			;351c   ; fin de nombre_y_tiempo

; ----------------------------------------------------------------------
; DATOS textos_de_la_general: Textos de la general
;   0x351d..0x353d  (32 bytes)
DATA_textos_de_la_general:
	defb 002h,001h,045h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 351d  ..ECLASIFICACION
	defb 020h,047h,045h,04eh,045h,052h,041h,04ch,020h,050h,052h,045h,056h,049h,0c1h,0ffh	; 352d   GENERAL PREVI..

; ----------------------------------------------------------------------
; DATOS titulo_de_la_general: Titulo de la general
;   0x353d..0x3556  (25 bytes)
DATA_titulo_de_la_general:
	defb 005h,001h,045h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 353d  ..ECLASIFICACION
	defb 020h,020h,047h,045h,04eh,045h,052h,041h,0cch	; 354d    GENERA.

; ----------------------------------------------------------------------
; DATOS lineas_de_la_general: Nueve
;   0x3556..0x3677  (289 bytes)
DATA_lineas_de_la_general:
	defb 002h,003h,04fh,031h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3556  ..O1  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3566  CON XXMIN XXSEG.
	defb 002h,005h,00fh,032h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3576  ...2  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3586  CON XXMIN XXSEG.
	defb 002h,007h,00eh,033h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3596  ...3  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 35a6  CON XXMIN XXSEG.
	defb 002h,009h,00eh,034h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 35b6  ...4  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 35c6  CON XXMIN XXSEG.
	defb 002h,00bh,00dh,035h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 35d6  ...5  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 35e6  CON XXMIN XXSEG.
	defb 002h,00dh,00dh,036h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 35f6  ...6  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3606  CON XXMIN XXSEG.
	defb 002h,00fh,00ch,037h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3616  ...7  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3626  CON XXMIN XXSEG.
	defb 002h,011h,00ch,038h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3636  ...8  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3646  CON XXMIN XXSEG.
	defb 002h,013h,00bh,039h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3656  ...9  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3666  CON XXMIN XXSEG.
	defb 0ffh	; 3676

; ======================================================================
; CODIGO 0x3677..0x36c6  (79 bytes)
; ======================================================================


pantalla_del_resultado:		; Entrenando, repetir o dejarlo; en el Tour, seguir
	ld hl,01b00h		;3677
	call quita_los_sprites		;367a   ; para el VDP en el primero que toque
	ld a,(01001h)		;367d   ; que se corre
	and a			;3680   ; es cero? (que se corre)
	jp z,ensenia_la_etapa		;3681   ; si: ensenia la etapa
	ld e,018h		;3684
	ld d,020h		;3686
	ld c,000h		;3688
	ld b,000h		;368a
	ld l,000h		;368c
	ld h,000h		;368e
	call pinta_un_recuadro		;3690   ; se abre desde el centro
	ld ix,0379bh		;3693   ; textos de repetir
	call escribe_los_textos		;3697   ; columna, linea y texto, hasta un 0xFF
	ld e,00bh		;369a
	ld d,018h		;369c
	ld c,004h		;369e
	ld b,004h		;36a0
	ld l,010h		;36a2
	ld h,000h		;36a4
	call pinta_un_recuadro		;36a6   ; se abre desde el centro
	ld ix,036c6h		;36a9   ; texto del entrenamiento
	call escribe_los_textos		;36ad   ; columna, linea y texto, hasta un 0xFF
repetir_o_dejarlo:		; Repetir o dejarlo
	ld a,005h		;36b0
	call una_fila_del_teclado		;36b2   ; la fila A, entera
	and 001h		;36b5   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;36b7   ; si: presentacion, relojes a cero y a correr
	ld a,004h		;36ba
	call una_fila_del_teclado		;36bc   ; la fila A, entera
	and 008h		;36bf   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;36c1   ; si: devuelve los registros y vuelve al lector
	jr repetir_o_dejarlo		;36c4   ; repetir o dejarlo

; ----------------------------------------------------------------------
; DATOS texto_del_entrenamiento: Texto del entrenamiento
;   0x36c6..0x36df  (25 bytes)
DATA_texto_del_entrenamiento:
	defb 00eh,008h,057h,04dh,04fh,044h,04fh,0bah,00ah,00ah,044h,045h,04eh,054h,052h,045h	; 36c6  ..WMODO...DENTRE
	defb 04eh,041h,04dh,049h,045h,04eh,054h,0cfh,0ffh	; 36d6  NAMIENT..

; ======================================================================
; CODIGO 0x36df..0x374f  (112 bytes)
; ======================================================================


ensenia_la_etapa:		; Ensenia la etapa
	ld hl,002eeh		;36df
	ld (0374fh),hl		;36e2   ; guarda lo que se espera
	call textos_de_la_etapa		;36e5   ; textos de la etapa
espera_en_la_etapa:		; Espera en la etapa
	halt			;36e8
	ld hl,(0374fh)		;36e9   ; lo que se espera
	dec hl			;36ec   ; HL, al byte de antes de lo que se espera
	ld (0374fh),hl		;36ed   ; guarda lo que se espera
	ld a,h			;36f0   ; queda algo en HL?
	or l			;36f1   ; cero si los dos bytes de HL lo son
	jr z,ensenia_la_general		;36f2   ; si: ensenia la general
	ld a,005h		;36f4
	call una_fila_del_teclado		;36f6   ; la fila A, entera
	and 001h		;36f9   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;36fb   ; si: presentacion, relojes a cero y a correr
	ld a,(03281h)		;36fe   ; si has quedado fuera
	and a			;3701   ; es cero? (si has quedado fuera)
	jr nz,mira_si_se_pulsa_algo		;3702   ; no: mira si se pulsa algo
	ld a,004h		;3704
	call una_fila_del_teclado		;3706   ; la fila A, entera
	and 008h		;3709   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;370b   ; si: devuelve los registros y vuelve al lector
mira_si_se_pulsa_algo:		; Mira si se pulsa algo
	call hay_alguna_tecla		;370e   ; mira las nueve filas
	jr z,espera_en_la_etapa		;3711   ; si: espera en la etapa
	call espera_que_suelten		;3713   ; todas
ensenia_la_general:		; Ensenia la general
	ld hl,002eeh		;3716
	ld (0374fh),hl		;3719   ; guarda lo que se espera
	call textos_de_la_general		;371c   ; textos de la general
espera_en_la_general:		; Espera en la general
	halt			;371f
	ld hl,(0374fh)		;3720   ; lo que se espera
	dec hl			;3723   ; HL, al byte de antes de lo que se espera
	ld (0374fh),hl		;3724   ; guarda lo que se espera
	ld a,h			;3727   ; queda algo en HL?
	or l			;3728   ; cero si los dos bytes de HL lo son
	jr z,ensenia_la_etapa		;3729   ; si: ensenia la etapa
	ld a,005h		;372b
	call una_fila_del_teclado		;372d   ; la fila A, entera
	and 001h		;3730   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;3732   ; si: presentacion, relojes a cero y a correr
	ld a,(03281h)		;3735   ; si has quedado fuera
	and a			;3738   ; es cero? (si has quedado fuera)
	jr nz,mira_si_se_pulsa_algo_2		;3739   ; no: mira si se pulsa algo 2
	ld a,004h		;373b
	call una_fila_del_teclado		;373d   ; la fila A, entera
	and 008h		;3740   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;3742   ; si: devuelve los registros y vuelve al lector
mira_si_se_pulsa_algo_2:		; Mira si se pulsa algo 2
	call hay_alguna_tecla		;3745   ; mira las nueve filas
	jr z,espera_en_la_general		;3748   ; si: espera en la general
	call espera_que_suelten		;374a   ; todas
	jr ensenia_la_etapa		;374d   ; ensenia la etapa

; ----------------------------------------------------------------------
; DATOS espera_de_la_pantalla: Espera de la pantalla
;   0x374f..0x3751  (2 bytes)
DATA_espera_de_la_pantalla:
	defb 000h,000h	; 374f

; ======================================================================
; CODIGO 0x3751..0x379b  (74 bytes)
; ======================================================================


textos_de_la_etapa:		; Textos de la etapa
	ld e,018h		;3751
	ld d,020h		;3753
	ld c,000h		;3755
	ld b,000h		;3757
	ld l,004h		;3759
	ld h,000h		;375b
	call pinta_un_recuadro		;375d   ; se abre desde el centro
	ld ix,032f2h		;3760   ; textos de la clasificacion
	call escribe_los_textos		;3764   ; columna, linea y texto, hasta un 0xFF
	ld a,(03281h)		;3767   ; si has quedado fuera
	and a			;376a   ; es cero? (si has quedado fuera)
	jr z,no_has_entrado		;376b   ; si: no has entrado
	ld ix,033c4h		;376d
	call escribe_los_textos		;3771   ; columna, linea y texto, hasta un 0xFF
	ld ix,0380bh		;3774
	call escribe_los_textos		;3778   ; columna, linea y texto, hasta un 0xFF
	ret			;377b   ; fin de textos_de_la_etapa
no_has_entrado:		; No has entrado
	ld ix,037cch		;377c
	call escribe_los_textos		;3780   ; columna, linea y texto, hasta un 0xFF
	ret			;3783   ; fin de no_has_entrado
textos_de_la_general:		; Textos de la general
	ld e,015h		;3784
	ld d,020h		;3786
	ld c,000h		;3788
	ld b,000h		;378a
	ld l,008h		;378c
	ld h,000h		;378e
	call pinta_un_recuadro		;3790   ; se abre desde el centro
	ld ix,0353dh		;3793   ; titulo de la general
	call escribe_los_textos		;3797   ; columna, linea y texto, hasta un 0xFF
	ret			;379a   ; fin de textos_de_la_general

; ----------------------------------------------------------------------
; DATOS textos_de_repetir: Textos de repetir
;   0x379b..0x382b  (144 bytes)
DATA_textos_de_repetir:
	defb 00dh,015h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,009h,016h,044h,020h,053h,020h	; 379b  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,009h,017h	; 37ab  REPITE LA FAS...
	defb 042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,04ch,020h,04dh,045h,04eh,0d5h	; 37bb  B N PASA AL MEN.
	defb 0ffh,000h,015h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,016h,044h,020h,053h	; 37cb  ....PULSA:...D S
	defb 020h,052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,001h	; 37db   REPITE LA FAS..
	defb 017h,042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,020h,04ch,041h,020h,053h	; 37eb  .B N PASA A LA S
	defb 049h,047h,055h,049h,045h,04eh,054h,045h,020h,050h,052h,055h,045h,042h,0c1h,0ffh	; 37fb  IGUIENTE PRUEB..
	defb 00dh,016h,005h,050h,055h,04ch,053h,041h,0bah,007h,017h,047h,053h,020h,050h,041h	; 380b  ...PULSA...GS PA
	defb 052h,041h,020h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,052h,054h,0c5h,0ffh	; 381b  RA CLASIFICART..

; ======================================================================
; CODIGO 0x382b..0x391c  (241 bytes)
; ======================================================================


presentacion_de_la_etapa:		; Alterna lo que hay que hacer y como va la general
	ld a,007h		;382b
	call pantalla_de_un_color		;382d   ; borra los puntos y pone el color A
	call prepara_la_general_previa		;3830   ; prepara la general previa
	call nombres_de_los_favoritos		;3833   ; nombres de los favoritos
	ld ix,0391ch		;3836   ; textos de la presentacion
	call escribe_los_textos		;383a   ; columna, linea y texto, hasta un 0xFF
recuadro_de_los_favoritos:		; Recuadro de los favoritos
	ld hl,002eeh		;383d
	ld (0374fh),hl		;3840   ; guarda lo que se espera
	call textos_de_los_favoritos		;3843   ; textos de los favoritos
espera_en_los_favoritos:		; Espera en los favoritos
	halt			;3846
	ld hl,(0374fh)		;3847   ; lo que se espera
	dec hl			;384a   ; HL, al byte de antes de lo que se espera
	ld (0374fh),hl		;384b   ; guarda lo que se espera
	ld a,h			;384e   ; queda algo en HL?
	or l			;384f   ; cero si los dos bytes de HL lo son
	jr z,recuadro_de_la_general_previa		;3850   ; si: recuadro de la general previa
	call hay_alguna_tecla		;3852   ; mira las nueve filas
	jr z,espera_en_los_favoritos		;3855   ; si: espera en los favoritos
	call espera_que_suelten		;3857   ; todas
	ret			;385a   ; fin de espera_en_los_favoritos
recuadro_de_la_general_previa:		; Recuadro de la general previa
	ld hl,001f4h		;385b
	ld (0374fh),hl		;385e   ; guarda lo que se espera
	call textos_de_la_general_previa		;3861   ; textos de la general previa
espera_en_la_general_previa:		; Espera en la general previa
	halt			;3864
	ld hl,(0374fh)		;3865   ; lo que se espera
	dec hl			;3868   ; HL, al byte de antes de lo que se espera
	ld (0374fh),hl		;3869   ; guarda lo que se espera
	ld a,h			;386c   ; queda algo en HL?
	or l			;386d   ; cero si los dos bytes de HL lo son
	jr z,recuadro_de_los_favoritos		;386e   ; si: recuadro de los favoritos
	call hay_alguna_tecla		;3870   ; mira las nueve filas
	jr z,espera_en_la_general_previa		;3873   ; si: espera en la general previa
	call espera_que_suelten		;3875   ; todas
	ret			;3878   ; fin de espera_en_la_general_previa
textos_de_la_general_previa:		; Textos de la general previa
	ld e,015h		;3879
	ld d,01eh		;387b
	ld c,001h		;387d
	ld b,000h		;387f
	ld l,008h		;3881
	ld h,000h		;3883
	call pinta_un_recuadro		;3885   ; se abre desde el centro
	ld ix,0351dh		;3888   ; la lista del parcial
	call escribe_los_textos		;388c   ; columna, linea y texto, hasta un 0xFF
	ld ix,03556h		;388f   ; nueve
	call escribe_los_textos		;3893   ; columna, linea y texto, hasta un 0xFF
	ret			;3896   ; fin de textos_de_la_general_previa
textos_de_los_favoritos:		; Textos de los favoritos
	ld e,015h		;3897
	ld d,01eh		;3899
	ld c,001h		;389b
	ld b,000h		;389d
	ld l,008h		;389f
	ld h,000h		;38a1
	call pinta_un_recuadro		;38a3   ; se abre desde el centro
	ld ix,0393ah		;38a6
	call escribe_los_textos		;38aa   ; columna, linea y texto, hasta un 0xFF
	ld b,004h		;38ad
	ld c,015h		;38af
	call mapa_del_recorrido		;38b1   ; mapa del recorrido
	ret			;38b4   ; fin de textos_de_los_favoritos
mapa_del_recorrido:		; Mapa del recorrido
	sla c		;38b5   ; C: x 2
	sla c		;38b7   ; C: x 2
	sla c		;38b9   ; C: x 2
	sla b		;38bb   ; B: x 2
	sla b		;38bd   ; B: x 2
	sla b		;38bf   ; B: x 2
	push bc			;38c1   ; guarda BC mientras llama a casilla_a_vram y colores_de_un_dibujo
	call casilla_a_vram		;38c2   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;38c5
	add a,020h		;38c6   ; A + 0x20
	ld h,a			;38c8
	ex de,hl			;38c9   ; HL pasa a DE, y al reves
	ld hl,021aeh		;38ca   ; colores del mapa del recorrido
	ld b,010h		;38cd
	ld c,006h		;38cf
	call colores_de_un_dibujo		;38d1   ; los del Spectrum, pasados a los del MSX
	ld hl,0223eh		;38d4   ; sus puntos
	pop bc			;38d7   ; BC otra vez: B y C, el sitio
	ld d,010h		;38d8
	ld e,006h		;38da
	call dibujo_de_un_color		;38dc   ; B y C, el sitio
	ret			;38df   ; fin de mapa_del_recorrido
prepara_la_general_previa:		; Prepara la general previa
	ld ix,0100fh		;38e0
	call pasa_la_general_a_la_lista		;38e4   ; pasa la general a la lista
	call ordena_los_tiempos		;38e7   ; por burbuja
	call textos_de_los_nueve		;38ea   ; textos de los nueve
	ret			;38ed   ; fin de prepara_la_general_previa
nombres_de_los_favoritos:		; Nombres de los favoritos
	ld a,(01069h)		;38ee   ; los puestos en el llano
	ld de,0395ch		;38f1   ; favoritos en letras
	call un_favorito		;38f4   ; un favorito
	ld a,(0106ah)		;38f7
	ld de,03967h		;38fa
	call un_favorito		;38fd   ; un favorito
	ld a,(0106bh)		;3900
	ld de,03972h		;3903
un_favorito:		; Un favorito
	dec a			;3906
	add a,a			;3907   ; ocho letras por nombre
	add a,a			;3908   ; ocho letras por nombre
	add a,a			;3909   ; ocho letras por nombre
	ld hl,01021h		;390a   ; los nombres
	add a,l			;390d   ; HL + A, sin tocar otros registros: los nombres
	ld l,a			;390e   ; L, ya sumado
	adc a,h			;390f   ; el acarreo pasa a H
	sub l			;3910   ; sin contar L dos veces
	ld h,a			;3911   ; H, ya sumado: HL listo
	ld bc,00007h		;3912   ; 7 bytes
	ldir		;3915   ; copia BC bytes de HL a DE
	ld a,(hl)			;3917   ; lee el byte que toca
	add a,080h		;3918   ; A + 0x80
	ld (de),a			;391a   ; lo guarda donde apunta DE
	ret			;391b   ; fin de un_favorito

; ----------------------------------------------------------------------
; DATOS textos_de_la_presentacion: Textos de la presentacion
;   0x391c..0x395c  (64 bytes)
DATA_textos_de_la_presentacion:
	defb 003h,017h,047h,043h,055h,041h,04ch,051h,055h,049h,045h,052h,020h,054h,045h,043h	; 391c  ..GCUALQUIER TEC
	defb 04ch,041h,020h,050h,041h,052h,041h,020h,04ah,055h,047h,041h,0d2h,0ffh,008h,002h	; 392c  LA PARA JUGA....
	defb 047h,045h,054h,041h,050h,041h,020h,044h,045h,020h,053h,055h,042h,049h,044h,0c1h	; 393c  GETAPA DE SUBID.
	defb 005h,004h,016h,046h,041h,056h,04fh,052h,049h,054h,04fh,053h,0bah,007h,006h,017h	; 394c  ...FAVORITOS....

; ----------------------------------------------------------------------
; DATOS favoritos_en_letras: Favoritos en letras
;   0x395c..0x39a7  (75 bytes)
DATA_favoritos_en_letras:
	defb 030h,031h,032h,033h,034h,035h,036h,0b7h,007h,008h,017h,030h,031h,032h,033h,034h	; 395c  0123456....01234
	defb 035h,036h,0b7h,007h,00ah,017h,030h,031h,032h,033h,034h,035h,036h,0b7h,005h,00fh	; 396c  56....0123456...
	defb 015h,048h,041h,053h,020h,044h,045h,020h,045h,04eh,054h,052h,041h,0d2h,005h,011h	; 397c  .HAS DE ENTRA...
	defb 015h,045h,04eh,054h,052h,045h,020h,04ch,04fh,053h,020h,053h,045h,049h,0d3h,005h	; 398c  .ENTRE LOS SEI..
	defb 013h,015h,050h,052h,049h,04dh,045h,052h,04fh,0d3h,0ffh	; 399c  ..PRIMERO..

; ======================================================================
; CODIGO 0x39a7..0x39c9  (34 bytes)
; ======================================================================


sale_de_la_etapa:		; Devuelve los registros y vuelve al lector
	ld hl,03478h		;39a7   ; la general de antes
	ld de,0100fh		;39aa
	ld bc,00012h		;39ad   ; 18 bytes
	ldir		;39b0   ; copia la general de antes
	call calla_la_musica		;39b2   ; calla la musica
	xor a			;39b5   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;39b6   ; borra los puntos y pone el color A
	di			;39b9   ; sin interrupciones mientras: la pila del lector
	ld sp,(01c8bh)		;39ba   ; la pila del lector
	pop af			;39be   ; saca A y banderas, que se guardo antes de llegar aqui
	ex af,af'			;39bf   ; guarda A en el otro juego
	pop bc			;39c0   ; saca BC, que se guardo antes de llegar aqui
	pop de			;39c1   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;39c2   ; saca HL, que se guardo antes de llegar aqui
	exx			;39c3   ; cambia al otro juego de registros
	pop iy		;39c4   ; saca IY, que se guardo antes de llegar aqui
	pop ix		;39c6   ; saca IX, que se guardo antes de llegar aqui
	ret			;39c8   ; fin de sale_de_la_etapa

; ----------------------------------------------------------------------
; DATOS suelto_39C9: Suelto 39C9
;   0x39c9..0x39cc  (3 bytes)
DATA_suelto_39C9:
	defb 0c3h,006h,012h	; 39c9

; ======================================================================
; CODIGO 0x39cc..0x3a42  (118 bytes)
; ======================================================================


vuelve_tras_la_caida:		; Al ultimo sitio bueno que se guardo
	ld a,(020beh)		;39cc   ; por donde te has salido
	and a			;39cf   ; es cero? (por donde te has salido)
	ret z			;39d0   ; sale de vuelve_tras_la_caida si es cero: por donde te has salido
	xor a			;39d1   ; A a cero, para si corren los relojes
	ld (01b7ah),a		;39d2   ; guarda si corren los relojes
	ld a,(03ad2h)		;39d5   ; cuantos sitios hay guardados
	dec a			;39d8   ; cuantos sitios hay guardados - 1
	ld l,a			;39d9   ; cuantos sitios hay guardados, a L
	ld h,000h		;39da   ; H a cero, para multiplicar solo L
	add hl,hl			;39dc   ; x 4: cuantos sitios hay guardados
	add hl,hl			;39dd   ; x 4: cuantos sitios hay guardados
	ld e,a			;39de   ; cuantos sitios hay guardados, a E
	ld d,000h		;39df   ; D a cero: solo cuenta E
	add hl,de			;39e1   ; HL + DE
	ex de,hl			;39e2   ; HL pasa a DE, y al reves
	ld ix,03ad8h		;39e3   ; el ultimo sitio guardado
	add ix,de		;39e7   ; IX + DE
	ld l,(ix+000h)		;39e9
	ld h,(ix+001h)		;39ec
	ld e,(ix+002h)		;39ef
	ld d,(ix+003h)		;39f2
	ld a,(ix+004h)		;39f5
	ld (02b51h),hl		;39f8   ; guarda la columna
	ld (02b54h),de		;39fb   ; guarda la linea: lo que falta para la meta
	ld (01e49h),a		;39ff   ; guarda el rumbo
	xor a			;3a02   ; A a cero, para la velocidad
	ld (01e4ah),a		;3a03   ; guarda la velocidad
	ld (020c0h),a		;3a06   ; guarda si se ha frenado ya
	call olvida_los_sitios		;3a09   ; olvida los sitios
	scf			;3a0c   ; acarreo: vuelve_tras_la_caida dice que no
	ret			;3a0d   ; sale con acarreo de vuelve_tras_la_caida
espera_tras_la_caida:		; Espera tras la caida
	ld a,(01bd3h)		;3a0e   ; si se ha quitado la musica
	ld (03a42h),a		;3a11   ; guarda si la musica estaba quitada
	call calla_la_musica		;3a14   ; calla la musica
	ld l,010h		;3a17
	ld h,000h		;3a19
	ld e,00dh		;3a1b
	ld d,012h		;3a1d
	ld c,003h		;3a1f
	ld b,005h		;3a21
	call pinta_un_recuadro		;3a23   ; se abre desde el centro
	ld ix,03a43h		;3a26   ; "Pulsa cualquier tecla para continuar"
	call escribe_los_textos		;3a2a   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten_2		;3a2d   ; todas
	call espera_que_suelten		;3a30   ; todas
	ld a,(03a42h)		;3a33   ; si la musica estaba quitada
	and a			;3a36   ; es cero? (si la musica estaba quitada)
	jr nz,sigue_corriendo		;3a37   ; no: sigue corriendo
	call arranca_la_musica		;3a39   ; arranca la musica
sigue_corriendo:		; Sigue corriendo
	ld a,001h		;3a3c   ; 1, para si corren los relojes
	ld (01b7ah),a		;3a3e   ; guarda si corren los relojes
	ret			;3a41   ; fin de sigue_corriendo

; ----------------------------------------------------------------------
; DATOS musica_antes_de_la_caida: Musica antes de la caida
;   0x3a42..0x3a43  (1 bytes)
DATA_musica_antes_de_la_caida:
	defb 000h	; 3a42

; ----------------------------------------------------------------------
; DATOS textos_de_la_caida: "Pulsa cualquier tecla para continuar"
;   0x3a43..0x3a73  (48 bytes)
DATA_textos_de_la_caida:
	defb 004h,009h,011h,050h,055h,04ch,053h,041h,03ah,020h,0a0h,004h,00bh,010h,043h,055h	; 3a43  ...PULSA: ....CU
	defb 041h,04ch,051h,055h,049h,045h,052h,020h,054h,045h,043h,04ch,041h,0a0h,004h,00ch	; 3a53  ALQUIER TECLA...
	defb 010h,050h,041h,052h,041h,020h,043h,04fh,04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 3a63  .PARA CONTINUA..

; ======================================================================
; CODIGO 0x3a73..0x3ad1  (94 bytes)
; ======================================================================


guarda_el_sitio:		; Cada cuatro vueltas buenas, por si te caes
	ld a,(020beh)		;3a73   ; por donde te has salido
	and a			;3a76   ; es cero? (por donde te has salido)
	ret nz			;3a77   ; sale de guarda_el_sitio si no es cero: por donde te has salido
	ld a,(03ad1h)		;3a78   ; si se esta en el limite
	and a			;3a7b   ; es cero? (si se esta en el limite)
	ret nz			;3a7c   ; sale de guarda_el_sitio si no es cero: si se esta en el limite
	ld bc,(03ad4h)		;3a7d   ; la ultima columna buena
	ld a,(02b51h)		;3a81   ; la columna
	sub c			;3a84   ; la columna - la ultima columna buena, byte bajo
	jr nz,sitio_nuevo		;3a85   ; no: sitio nuevo
	ld bc,(03ad6h)		;3a87   ; la ultima linea buena
	ld a,(02b54h)		;3a8b   ; la linea: lo que falta para la meta
	sub c			;3a8e   ; la linea: lo que falta para la meta - la ultima linea buena, byte bajo
	jr nz,sitio_nuevo		;3a8f   ; no: sitio nuevo
	ret			;3a91   ; fin de guarda_el_sitio
sitio_nuevo:		; Sitio nuevo
	ld hl,(02b51h)		;3a92   ; la columna
	ld (03ad4h),hl		;3a95   ; guarda la ultima columna buena
	ld hl,(02b54h)		;3a98   ; la linea: lo que falta para la meta
	ld (03ad6h),hl		;3a9b   ; guarda la ultima linea buena
	ld a,(03ad3h)		;3a9e   ; cada cuanto se guarda
	inc a			;3aa1   ; cada cuanto se guarda + 1
	and 003h		;3aa2   ; cada cuanto se guarda: solo los bits de 3
	ld (03ad3h),a		;3aa4   ; guarda cada cuanto se guarda
	ret nz			;3aa7   ; sale de sitio_nuevo si no es cero: cada cuanto se guarda
	ld a,(03ad2h)		;3aa8   ; cuantos sitios hay guardados
	cp 003h		;3aab   ; cuantos sitios hay guardados: 3?
	jr nc,mete_el_sitio_en_la_lista		;3aad   ; no: los cuatro ultimos
	inc a			;3aaf   ; cuantos sitios hay guardados + 1
mete_el_sitio_en_la_lista:		; Los cuatro ultimos
	ld (03ad2h),a		;3ab0   ; guarda cuantos sitios hay guardados
	ld hl,03ae6h		;3ab3
	ld de,03aebh		;3ab6
	ld bc,0000fh		;3ab9   ; 15 bytes
	lddr		;3abc
	ld hl,(02b51h)		;3abe   ; la columna
	ld (03ad8h),hl		;3ac1   ; guarda el ultimo sitio guardado
	ld hl,(02b54h)		;3ac4   ; la linea: lo que falta para la meta
	ld (03adah),hl		;3ac7
	ld a,(01e49h)		;3aca   ; el rumbo
	ld (03adch),a		;3acd
	ret			;3ad0   ; fin de mete_el_sitio_en_la_lista

; ----------------------------------------------------------------------
; DATOS sitios_guardados: Los cuatro ultimos: columna, linea y rumbo
;   0x3ad1..0x3aec  (27 bytes)
DATA_sitios_guardados:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ad1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ae1  ...........

; ======================================================================
; CODIGO 0x3aec..0x3b22  (54 bytes)
; ======================================================================


olvida_los_sitios:		; Olvida los sitios
	xor a			;3aec   ; A a cero, para cuantos sitios hay guardados
	ld (03ad2h),a		;3aed   ; guarda cuantos sitios hay guardados
	ld a,003h		;3af0   ; 3, para cada cuanto se guarda
	ld (03ad3h),a		;3af2   ; guarda cada cuanto se guarda
	ld hl,00000h		;3af5
	ld (03ad4h),hl		;3af8   ; guarda la ultima columna buena
	ld (03ad6h),hl		;3afb   ; guarda la ultima linea buena
	ld hl,03ad8h		;3afe   ; el ultimo sitio guardado
	ld (hl),000h		;3b01   ; 0, en el ultimo sitio guardado
	ld de,03ad9h		;3b03
	ld bc,00013h		;3b06   ; 19 bytes
	ldir		;3b09   ; copia el ultimo sitio guardado
	ret			;3b0b   ; fin de olvida_los_sitios
mira_los_puestos:		; Mira los puestos
	ld a,(03b25h)		;3b0c   ; tu puesto
	ld (03b24h),a		;3b0f   ; guarda tu puesto de antes
	call lista_de_los_trece		;3b12   ; lista de los trece
	call ordena_los_tiempos		;3b15   ; por burbuja
	call busca_tu_puesto		;3b18   ; busca tu puesto
	call locutor		;3b1b   ; adelantas, te adelantan, o que hay que correr mas
	call pinta_tu_puesto		;3b1e   ; pinta tu puesto
	ret			;3b21   ; fin de mira_los_puestos

; ----------------------------------------------------------------------
; DATOS puesto_en_letras: Puesto en letras
;   0x3b22..0x3b24  (2 bytes)
DATA_puesto_en_letras:
	defb 030h,0ffh	; 3b22

; ----------------------------------------------------------------------
; DATOS puestos_tuyos: El de antes y el de ahora
;   0x3b24..0x3b26  (2 bytes)
DATA_puestos_tuyos:
	defb 0ffh,014h	; 3b24

; ======================================================================
; CODIGO 0x3b26..0x3b6e  (72 bytes)
; ======================================================================


lista_de_los_trece:		; Lista de los trece
	ld ix,0411ah		;3b26   ; los rivales
	ld iy,03b6eh		;3b2a   ; la lista de puestos
	ld b,00ch		;3b2e   ; 12 vueltas
	ld c,000h		;3b30   ; 0, para quien es
uno_de_la_lista:		; Uno de la lista
	ld l,(ix+002h)		;3b32
	ld h,(ix+003h)		;3b35
	ld (iy+001h),l		;3b38   ; guarda su marca
	ld (iy+002h),h		;3b3b   ; guarda su marca, byte alto
	ld (iy+000h),c		;3b3e   ; guarda quien es
	ld (iy+003h),000h		;3b41   ; separador, a cero
	inc c			;3b45
	ld de,00004h		;3b46   ; 4: para sumarlo
	add iy,de		;3b49   ; IY, 4 mas: a lo que sigue
	ld de,0000eh		;3b4b   ; 14: para sumarlo
	add ix,de		;3b4e   ; IX, 14 mas: a lo que sigue
	djnz uno_de_la_lista		;3b50   ; repite desde 0x3B32, 12 vueltas: su marca
	ld c,050h		;3b52   ; 0x50, para quien es
	ld hl,(02b54h)		;3b54   ; la linea: lo que falta para la meta
	ld de,0000bh		;3b57   ; 11: para sumarlo
	add hl,de			;3b5a   ; la linea: lo que falta para la meta + 11: para sumarlo
	ld (iy+001h),l		;3b5b   ; guarda su marca
	ld (iy+002h),h		;3b5e   ; guarda su marca, byte alto
	ld (iy+000h),c		;3b61   ; guarda quien es
	ld (iy+003h),048h		;3b64   ; separador: 0x48
	ld a,00dh		;3b68   ; 0x0D, para cuantos hay que ordenar
	ld (03c21h),a		;3b6a   ; guarda cuantos hay que ordenar
	ret			;3b6d   ; fin de uno_de_la_lista

; ----------------------------------------------------------------------
; DATOS lista_de_puestos: Trece: quien es y por que linea va
;   0x3b6e..0x3baa  (60 bytes)
DATA_lista_de_puestos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b6e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b7e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b8e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,046h,041h,046h,055h	; 3b9e  ........FAFU

; ======================================================================
; CODIGO 0x3baa..0x3c1d  (115 bytes)
; ======================================================================


ordena_los_tiempos:		; Por burbuja: cuatro bytes por corredor
	ld ix,03b6eh		;3baa   ; la lista de puestos
	ld a,(03c21h)		;3bae   ; cuantos hay que ordenar
	dec a			;3bb1   ; cuantos hay que ordenar - 1
	ld c,a			;3bb2   ; cuantos hay que ordenar, a C
	sla c		;3bb3   ; cuantos hay que ordenar: x 2
	sla c		;3bb5   ; cuantos hay que ordenar: x 2
	ld b,000h		;3bb7   ; 0 vueltas
	add ix,bc		;3bb9   ; IX + BC
	xor a			;3bbb   ; A a cero, para las pasadas de ordenar
	ld (03c1dh),a		;3bbc   ; guarda las pasadas de ordenar
	ld a,(03c21h)		;3bbf   ; cuantos hay que ordenar
	ld b,a			;3bc2   ; cuantos hay que ordenar, a B
	dec b			;3bc3   ; cuantos hay que ordenar - 1
una_pasada:		; Una pasada
	push bc			;3bc4   ; guarda BC mientras llama a cambia_dos
	push ix		;3bc5   ; IX pasa a IY
	pop iy		;3bc7   ; y ya esta en IY
	ld bc,0fffch		;3bc9   ; 4 menos, al sumarlo
	add iy,bc		;3bcc   ; IY, 4 menos: a lo que sigue
	ld a,(03c1dh)		;3bce   ; las pasadas de ordenar
	inc a			;3bd1   ; las pasadas de ordenar + 1
	ld c,a			;3bd2   ; las pasadas de ordenar, a C
	ld a,(03c21h)		;3bd3   ; cuantos hay que ordenar
	sub c			;3bd6   ; cuantos hay que ordenar - las pasadas de ordenar
	ld b,a			;3bd7   ; cuantos hay que ordenar - las pasadas de ordenar, a B
compara_dos:		; Compara dos
	push bc			;3bd8   ; guarda BC mientras llama a cambia_dos
	ld l,(ix+001h)		;3bd9   ; su marca
	ld h,(ix+002h)		;3bdc   ; su marca, byte alto
	ld e,(iy+001h)		;3bdf   ; su marca
	ld d,(iy+002h)		;3be2   ; su marca, byte alto
	sbc hl,de		;3be5   ; HL - DE
	jr nc,otra_pareja		;3be7   ; no: otra pareja
	call cambia_dos		;3be9   ; cambia dos
otra_pareja:		; Otra pareja
	ld a,(03c1eh)		;3bec   ; las parejas miradas
	inc a			;3bef   ; las parejas miradas + 1
	ld (03c1eh),a		;3bf0   ; guarda las parejas miradas
	ld bc,0fffch		;3bf3   ; 4 menos, al sumarlo
	add iy,bc		;3bf6   ; IY, 4 menos: a lo que sigue
	pop bc			;3bf8   ; BC otra vez: las pasadas de ordenar
	djnz compara_dos		;3bf9   ; repite desde 0x3BD8, B vueltas: su marca
	ld a,(03c1dh)		;3bfb   ; las pasadas de ordenar
	inc a			;3bfe   ; las pasadas de ordenar + 1
	ld (03c1dh),a		;3bff   ; guarda las pasadas de ordenar
	ld bc,0fffch		;3c02   ; 4 menos, al sumarlo
	add ix,bc		;3c05   ; IX, 4 menos: a lo que sigue
	pop bc			;3c07   ; BC otra vez, como en 0x3BC4
	djnz una_pasada		;3c08   ; repite desde 0x3BC4, B vueltas
	ret			;3c0a   ; fin de otra_pareja
cambia_dos:		; Cambia dos
	push ix		;3c0b   ; IX pasa a HL
	pop hl			;3c0d   ; y ya esta en HL
	push iy		;3c0e   ; IY pasa a DE
	pop de			;3c10   ; y ya esta en DE
	ld b,004h		;3c11   ; 4 vueltas
cambia_un_byte:		; Cambia un byte
	ld c,(hl)			;3c13
	ld a,(de)			;3c14   ; lee el byte que toca
	ld (hl),a			;3c15   ; lo guarda donde apunta HL
	ld a,c			;3c16
	ld (de),a			;3c17   ; lo guarda donde apunta DE
	inc hl			;3c18   ; HL al byte siguiente, para la proxima
	inc de			;3c19   ; DE al byte siguiente, para la proxima
	djnz cambia_un_byte		;3c1a   ; repite desde 0x3C13, 4 vueltas
	ret			;3c1c   ; fin de cambia_un_byte

; ----------------------------------------------------------------------
; DATOS cuentas_de_ordenar: Cuentas de ordenar
;   0x3c1d..0x3c22  (5 bytes)
DATA_cuentas_de_ordenar:
	defb 000h,000h,000h,00ch,00dh	; 3c1d

; ======================================================================
; CODIGO 0x3c22..0x3c88  (102 bytes)
; ======================================================================


busca_tu_puesto:		; Busca tu puesto
	ld c,050h		;3c22
	call busca_un_corredor		;3c24   ; busca un corredor
	ld (03b25h),a		;3c27   ; guarda tu puesto
	ret			;3c2a   ; fin de busca_tu_puesto
busca_un_corredor:		; Busca un corredor
	ld b,00dh		;3c2b   ; 13 vueltas
	ld hl,03b6eh		;3c2d   ; la lista de puestos
	ld de,00004h		;3c30   ; 4: para sumarlo
mira_uno:		; Mira uno
	ld a,(hl)			;3c33   ; lee la lista de puestos
	cp c			;3c34
	jr z,puesto_encontrado		;3c35   ; si: puesto encontrado
	add hl,de			;3c37   ; HL + DE
	djnz mira_uno		;3c38   ; repite desde 0x3C33, 13 vueltas
puesto_encontrado:		; Puesto encontrado
	ld a,00dh		;3c3a   ; 0x0D menos B
	sub b			;3c3c   ; 0x0D menos B - B
	ret			;3c3d   ; fin de puesto_encontrado
locutor:		; Adelantas, te adelantan, o que hay que correr mas
	call elige_el_mensaje		;3c3e   ; elige el mensaje
	and a			;3c41   ; es cero? (elige el mensaje)
	jr z,cuenta_del_mensaje		;3c42   ; si: cuenta del mensaje
	ld b,a			;3c44
	ld a,(03c8ah)		;3c45   ; lo que manda el mensaje
	cp c			;3c48   ; lo que manda el mensaje, contra C
	jr c,cuenta_del_mensaje		;3c49   ; si: cuenta del mensaje
	ld a,c			;3c4b
	ld (03c8ah),a		;3c4c   ; guarda lo que manda el mensaje
	ld a,b			;3c4f
	ld (03c88h),a		;3c50   ; guarda lo que le queda al mensaje
	ld (03c8bh),hl		;3c53   ; guarda el mensaje
	xor a			;3c56   ; A a cero, para si el mensaje ya esta puesto
	ld (03c89h),a		;3c57   ; guarda si el mensaje ya esta puesto
cuenta_del_mensaje:		; Cuenta del mensaje
	ld a,(03c88h)		;3c5a   ; lo que le queda al mensaje
	sub 001h		;3c5d   ; lo que le queda al mensaje - 1
	jr nc,ensenia_el_mensaje		;3c5f   ; no: ensenia el mensaje
	ld hl,03c8dh		;3c61   ; fila, columna, color y texto
	ld (03c8bh),hl		;3c64   ; guarda el mensaje
	ld a,00ah		;3c67   ; 0x0A, para lo que manda el mensaje
	ld (03c8ah),a		;3c69   ; guarda lo que manda el mensaje
	xor a			;3c6c   ; A a cero, para si el mensaje ya esta puesto
	ld (03c89h),a		;3c6d   ; guarda si el mensaje ya esta puesto
	ld a,0ffh		;3c70   ; 0xFF, para lo que le queda al mensaje
ensenia_el_mensaje:		; Ensenia el mensaje
	ld (03c88h),a		;3c72   ; guarda lo que le queda al mensaje
	ld a,(03c89h)		;3c75   ; si el mensaje ya esta puesto
	and a			;3c78   ; es cero? (si el mensaje ya esta puesto)
	jr nz,mensaje_ya_puesto		;3c79   ; no: mensaje ya puesto
	ld de,(03c8bh)		;3c7b   ; el mensaje
	call escribe_el_mensaje		;3c7f   ; escribe el mensaje
	ld a,001h		;3c82   ; 1, para si el mensaje ya esta puesto
	ld (03c89h),a		;3c84   ; guarda si el mensaje ya esta puesto
mensaje_ya_puesto:		; Mensaje ya puesto
	ret			;3c87   ; sigue el que estaba

; ----------------------------------------------------------------------
; DATOS mensaje_del_locutor: Cuanto le queda, si esta puesto, lo que manda y
;   cual es
;   0x3c88..0x3c8d  (5 bytes)
DATA_mensaje_del_locutor:
	defb 000h,000h,00ah,08dh,03ch	; 3c88

; ----------------------------------------------------------------------
; DATOS mensajes_del_locutor: Fila, columna, color y texto
;   0x3c8d..0x3d4f  (194 bytes)
DATA_mensajes_del_locutor:
	defb 002h,017h,047h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 3c8d  ..G             
	defb 020h,020h,020h,020h,020h,020h,020h,0ffh,002h,017h,047h,020h,020h,041h,056h,041h	; 3c9d         ...G  AVA
	defb 04eh,05ah,041h,053h,020h,020h,050h,055h,045h,053h,054h,04fh,053h,020h,020h,0ffh	; 3cad  NZAS  PUESTOS  .
	defb 002h,017h,047h,020h,020h,050h,049h,045h,052h,044h,045h,053h,020h,020h,050h,055h	; 3cbd  ..G  PIERDES  PU
	defb 045h,053h,054h,04fh,053h,020h,020h,0ffh,002h,017h,047h,041h,044h,045h,04ch,041h	; 3ccd  ESTOS  ...GADELA
	defb 04eh,054h,041h,053h,020h,041h,020h,030h,031h,032h,033h,034h,035h,036h,037h,020h	; 3cdd  NTAS A 01234567 
	defb 0ffh,002h,017h,047h,054h,045h,020h,041h,044h,045h,04ch,041h,04eh,054h,041h,020h	; 3ced  ...GTE ADELANTA 
	defb 030h,031h,032h,033h,034h,035h,036h,037h,020h,0ffh,002h,017h,047h,020h,020h,020h	; 3cfd  01234567 ...G   
	defb 056h,041h,053h,020h,045h,04ch,020h,050h,052h,049h,04dh,045h,052h,04fh,020h,020h	; 3d0d  VAS EL PRIMERO  
	defb 020h,0ffh,002h,017h,047h,020h,020h,020h,056h,041h,053h,020h,045h,04ch,020h,053h	; 3d1d   ...G   VAS EL S
	defb 045h,047h,055h,04eh,044h,04fh,020h,020h,020h,0ffh,002h,017h,047h,020h,020h,020h	; 3d2d  EGUNDO   ...G   
	defb 056h,041h,053h,020h,045h,04ch,020h,054h,045h,052h,043h,045h,052h,04fh,020h,020h	; 3d3d  VAS EL TERCERO  
	defb 020h,0ffh	; 3d4d

; ======================================================================
; CODIGO 0x3d4f..0x3e1a  (203 bytes)
; ======================================================================


elige_el_mensaje:		; Elige el mensaje
	ld a,(03b25h)		;3d4f   ; tu puesto
	ld c,a			;3d52   ; tu puesto, a C
	ld a,(03b24h)		;3d53   ; tu puesto de antes
	ld b,a			;3d56   ; tu puesto de antes, a B
	sub c			;3d57   ; tu puesto de antes - tu puesto
	jr nz,has_cambiado_de_puesto		;3d58   ; no: has cambiado de puesto
	ld a,c			;3d5a   ; tu puesto, a A
	cp 003h		;3d5b   ; tu puesto: 3?
	jr nc,sin_mensaje		;3d5d   ; no: sin mensaje
	ld hl,03d07h		;3d5f
	and a			;3d62   ; mira si A es cero
	jr z,mensaje_de_cabeza		;3d63   ; si: primero, segundo o tercero
	ld hl,03d1fh		;3d65
	cp 001h		;3d68   ; 1?
	jr z,mensaje_de_cabeza		;3d6a   ; si: primero, segundo o tercero
	ld hl,03d37h		;3d6c
mensaje_de_cabeza:		; Primero, segundo o tercero
	ld a,014h		;3d6f
	ld c,009h		;3d71
	ret			;3d73   ; fin de mensaje_de_cabeza
sin_mensaje:		; Sin mensaje
	xor a			;3d74   ; A a cero y Z
	ret			;3d75   ; sale con A a cero y Z de sin_mensaje
has_cambiado_de_puesto:		; Has cambiado de puesto
	jr c,te_adelantan		;3d76   ; si: te adelantan
	ld e,a			;3d78   ; tu puesto de antes - tu puesto, a E
	inc c			;3d79   ; tu puesto + 1
	call busca_un_conocido		;3d7a   ; busca un conocido
	ld a,(03e1ah)		;3d7d   ; si hay un conocido cerca
	and a			;3d80   ; es cero? (si hay un conocido cerca)
	jr z,adelantas_a_uno_cualquiera		;3d81   ; si: adelantas a uno cualquiera
	ld hl,03e1ch		;3d83   ; su nombre
	ld de,03ce4h		;3d86
	ld bc,00008h		;3d89   ; 8 bytes
	ldir		;3d8c   ; copia su nombre
	ld hl,03cd5h		;3d8e
	ld a,014h		;3d91
	ld c,001h		;3d93
	ret			;3d95   ; fin de has_cambiado_de_puesto
adelantas_a_uno_cualquiera:		; Adelantas a uno cualquiera
	ld a,(03c88h)		;3d96   ; lo que le queda al mensaje
	and a			;3d99   ; es cero? (lo que le queda al mensaje)
	jr nz,mensaje_de_adelantar		;3d9a   ; no: mensaje de adelantar
	xor a			;3d9c   ; A a cero y Z
	ret			;3d9d   ; sale con A a cero y Z de adelantas_a_uno_cualquiera
mensaje_de_adelantar:		; Mensaje de adelantar
	ld hl,03ca5h		;3d9e
	ld a,00fh		;3da1
	ld c,003h		;3da3
	ret			;3da5   ; fin de mensaje_de_adelantar
te_adelantan:		; Te adelantan
	neg		;3da6   ; tu puesto de antes - tu puesto, con el signo cambiado
	ld e,a			;3da8   ; tu puesto de antes - tu puesto, a E
	ld c,b			;3da9   ; tu puesto de antes, a C
	call busca_un_conocido		;3daa   ; busca un conocido
	ld a,(03e1ah)		;3dad   ; si hay un conocido cerca
	and a			;3db0   ; es cero? (si hay un conocido cerca)
	jr z,te_adelanta_uno_cualquiera		;3db1   ; si: te adelanta uno cualquiera
	ld hl,03e1ch		;3db3   ; su nombre
	ld de,03cfdh		;3db6
	ld bc,00008h		;3db9   ; 8 bytes
	ldir		;3dbc   ; copia su nombre
	ld hl,03ceeh		;3dbe
	ld a,014h		;3dc1
	ld c,002h		;3dc3
	ret			;3dc5   ; fin de te_adelantan
te_adelanta_uno_cualquiera:		; Te adelanta uno cualquiera
	ld a,(03c88h)		;3dc6   ; lo que le queda al mensaje
	and a			;3dc9   ; es cero? (lo que le queda al mensaje)
	jr nz,mensaje_de_que_te_adelantan		;3dca   ; no: mensaje de que te adelantan
	xor a			;3dcc   ; A a cero y Z
	ret			;3dcd   ; sale con A a cero y Z de te_adelanta_uno_cualquiera
mensaje_de_que_te_adelantan:		; Mensaje de que te adelantan
	ld hl,03cbdh		;3dce
	ld a,00fh		;3dd1
	ld c,004h		;3dd3
	ret			;3dd5   ; fin de mensaje_de_que_te_adelantan
busca_un_conocido:		; Busca un conocido
	xor a			;3dd6   ; A a cero, para si hay un conocido cerca
	ld (03e1ah),a		;3dd7   ; guarda si hay un conocido cerca
	sla c		;3dda   ; C: x 2
	sla c		;3ddc   ; C: x 2
	ld b,000h		;3dde   ; 0 vueltas
	ld ix,03b6eh		;3de0   ; la lista de puestos
	add ix,bc		;3de4   ; IX + BC
	ld b,e			;3de6
mira_un_puesto:		; Mira un puesto
	ld e,(ix+000h)		;3de7   ; quien es
	ld d,000h		;3dea   ; D a cero: solo cuenta E
	ld hl,01069h		;3dec   ; los puestos en el llano
	add hl,de			;3def   ; los puestos en el llano + DE
	ld a,(hl)			;3df0   ; lee los puestos en el llano
	and a			;3df1   ; mira si A es cero
	jr nz,conocido_encontrado		;3df2   ; no: conocido encontrado
	ld de,00004h		;3df4   ; 4: para sumarlo
	add ix,de		;3df7   ; IX, 4 mas: a lo que sigue
	djnz mira_un_puesto		;3df9   ; repite desde 0x3DE7, 256 vueltas: quien es
	and a			;3dfb   ; sale sin acarreo, y con Z si A es cero
	ret			;3dfc   ; sale con Z si A es cero, y sin acarreo de mira_un_puesto
conocido_encontrado:		; Conocido encontrado
	ld (03e1bh),a		;3dfd   ; guarda quien es
	dec a			;3e00
	ld l,a			;3e01
	ld h,000h		;3e02   ; H a cero, para multiplicar solo L
	add hl,hl			;3e04   ; x 8: quien es
	add hl,hl			;3e05   ; x 8: quien es
	add hl,hl			;3e06   ; x 8: quien es
	ld bc,01021h		;3e07   ; los nombres
	add hl,bc			;3e0a   ; HL + los nombres
	ld de,03e1ch		;3e0b   ; su nombre
	ld bc,00008h		;3e0e   ; 8 bytes
	ldir		;3e11   ; copia BC bytes de HL a DE en: su nombre
	ld a,001h		;3e13   ; 1, para si hay un conocido cerca
	ld (03e1ah),a		;3e15   ; guarda si hay un conocido cerca
	and a			;3e18   ; sale sin acarreo, y con Z si A es cero
	ret			;3e19   ; sale con Z si A es cero, y sin acarreo de conocido_encontrado

; ----------------------------------------------------------------------
; DATOS conocido_que_esta_cerca: Conocido que esta cerca
;   0x3e1a..0x3e26  (12 bytes)
DATA_conocido_que_esta_cerca:
	defb 000h,000h,030h,031h,032h,033h,034h,035h,036h,037h,0ffh,0c9h	; 3e1a  ..01234567..

; ======================================================================
; CODIGO 0x3e26..0x3f78  (338 bytes)
; ======================================================================


pinta_tu_puesto:		; Pinta tu puesto
	ld a,(03b25h)		;3e26   ; tu puesto
	inc a			;3e29   ; tu puesto + 1
	call numero_en_cifras		;3e2a   ; A, en centenas, decenas y unidades
	push bc			;3e2d   ; guarda BC mientras llama a escribe_en_grande
	ld a,b			;3e2e
	and a			;3e2f   ; mira si A es cero
	jr nz,dos_cifras		;3e30   ; no: dos cifras
	ld a,00bh		;3e32
dos_cifras:		; Dos cifras
	add a,030h		;3e34   ; A + 0x30
	ld ix,03b22h		;3e36   ; puesto en letras
	ld (ix+000h),a		;3e3a
	ld b,0b0h		;3e3d
	ld c,0d0h		;3e3f
	call escribe_en_grande		;3e41   ; cifras de 8 por 16, hasta un 0xFF
	pop bc			;3e44   ; BC otra vez: puesto en letras
	ld a,c			;3e45
	add a,030h		;3e46   ; A + 0x30
	ld ix,03b22h		;3e48   ; puesto en letras
	ld (ix+000h),a		;3e4c
	ld b,0b0h		;3e4f
	ld c,0d8h		;3e51
	call escribe_en_grande		;3e53   ; cifras de 8 por 16, hasta un 0xFF
	ret			;3e56   ; fin de dos_cifras
mueve_a_los_rivales:		; Los doce, por su camino grabado
	xor a			;3e57   ; A a cero, para suelto 3F78
	ld (03f78h),a		;3e58   ; suelto 3F78
	ld iy,0411ah		;3e5b   ; los rivales
	xor a			;3e5f   ; A a cero, para suelto 3FE1
	ld (03fe1h),a		;3e60   ; suelto 3FE1
	ld hl,03fech		;3e63   ; los tiempos de llegada
	ld (03fe2h),hl		;3e66   ; guarda donde se apunta el tiempo
	ld a,00ch		;3e69
un_rival:		; Un rival
	push af			;3e6b   ; guarda A y banderas: se saca mas adelante, en otra parte
	bit 7,(iy+007h)		;3e6c   ; ha llegado?
	jp nz,otro_rival		;3e70   ; si: otro rival
	ld l,(iy+004h)		;3e73   ; por donde va su camino
	ld h,(iy+005h)		;3e76   ; por donde va, byte alto
	push hl			;3e79   ; HL pasa a IX
	pop ix		;3e7a   ; y ya esta en IX
	ld a,(026fdh)		;3e7c   ; si en esta vuelta no se avanza
	and a			;3e7f   ; es cero? (si en esta vuelta no se avanza)
	jr z,su_tramo		;3e80   ; si: su tramo
	call pedalea_el_rival		;3e82   ; pedalea el rival
	call pinta_al_rival_si_se_ve		;3e85   ; pinta al rival si se ve
su_tramo:		; Su tramo
	inc (iy+006h)		;3e88   ; las vueltas que lleva en este tramo, uno mas
	ld a,(iy+006h)		;3e8b   ; las vueltas que lleva en este tramo
	cp (ix+000h)		;3e8e
	ld a,(ix+001h)		;3e91
	jr c,lee_su_rumbo		;3e94   ; si: lee su rumbo
	ld (iy+00ah),002h		;3e96   ; su pedalada: 2
	inc ix		;3e9a   ; IX al byte siguiente: las vueltas que lleva en este tramo, a cero
	inc ix		;3e9c   ; IX al byte siguiente: las vueltas que lleva en este tramo, a cero
	ld (iy+006h),000h		;3e9e   ; las vueltas que lleva en este tramo, a cero
	ld a,(ix+001h)		;3ea2
	push ix		;3ea5   ; IX pasa a HL
	pop hl			;3ea7   ; y ya esta en HL
	ld (iy+004h),l		;3ea8   ; guarda por donde va su camino
	ld (iy+005h),h		;3eab   ; guarda por donde va, byte alto
lee_su_rumbo:		; Lee su rumbo
	ld d,a			;3eae
	ld a,(ix+000h)		;3eaf
	cp 0ffh		;3eb2   ; es 0xFF?
	jr nz,avanza_el_rival		;3eb4   ; no: avanza el rival
	set 7,(iy+007h)		;3eb6   ; pone la marca: ha llegado
	jp otro_rival		;3eba   ; otro rival
avanza_el_rival:		; Avanza el rival
	ld a,d			;3ebd
	ld (iy+00bh),a		;3ebe   ; guarda su velocidad y su rumbo
	and 00fh		;3ec1   ; A: solo los bits de 0x0F
	ld d,a			;3ec3
	ld a,(iy+00bh)		;3ec4   ; su velocidad y su rumbo
	srl a		;3ec7   ; entre 4: su velocidad y su rumbo
	srl a		;3ec9   ; entre 4: su velocidad y su rumbo
	and 0fch		;3ecb   ; su velocidad y su rumbo: solo los bits de 0xFC
	ld b,a			;3ecd   ; su velocidad y su rumbo, a B
	ld c,000h		;3ece
	ld a,b			;3ed0   ; su velocidad y su rumbo, a A
	and 030h		;3ed1   ; su velocidad y su rumbo: solo los bits de 0x30
	or d			;3ed3   ; su velocidad y su rumbo, junto con D
	add a,a			;3ed4   ; su velocidad y su rumbo + su velocidad y su rumbo
	ld hl,01eceh		;3ed5   ; lo mismo, para ellos
	add a,l			;3ed8   ; HL + A, sin tocar otros registros: lo mismo, para ellos
	ld l,a			;3ed9   ; L, ya sumado
	adc a,h			;3eda   ; el acarreo pasa a H
	sub l			;3edb   ; sin contar L dos veces
	ld h,a			;3edc   ; H, ya sumado: HL listo
	push hl			;3edd   ; HL pasa a IX
	pop ix		;3ede   ; y ya esta en IX
	ld l,(ix+000h)		;3ee0   ; cuanto avanza en columnas
	ld h,000h		;3ee3   ; H a cero, para multiplicar solo L
	ld b,h			;3ee5   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;3ee6   ; bit 7 de cuanto avanza en columnas?
	jr z,suma_a_su_columna		;3ee8   ; no: suma a su columna
	ld h,0ffh		;3eea
	ld b,h			;3eec
suma_a_su_columna:		; Suma a su columna
	add hl,hl			;3eed   ; HL x 2, y quedan 2
	add hl,hl			;3eee   ; HL x 2, y quedan 1
	add hl,hl			;3eef   ; HL x 2, y ya esta
	ex de,hl			;3ef0   ; HL pasa a DE, y al reves
	ld l,(iy+008h)		;3ef1   ; la fraccion de su columna
	ld h,(iy+000h)		;3ef4   ; su columna
	ld a,(iy+001h)		;3ef7   ; su columna, byte alto
	add hl,de			;3efa   ; HL + DE
	adc a,b			;3efb   ; su columna, byte alto + H a cero, para multiplicar solo L
	ld (iy+008h),l		;3efc   ; guarda la fraccion de su columna
	ld (iy+000h),h		;3eff   ; guarda su columna
	ld (iy+001h),a		;3f02   ; guarda su columna, byte alto
	ld l,(ix+001h)		;3f05   ; cuanto avanza en lineas
	ld h,000h		;3f08   ; H a cero, para multiplicar solo L
	ld b,h			;3f0a   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;3f0b   ; bit 7 de cuanto avanza en lineas?
	jr z,suma_a_su_linea		;3f0d   ; no: suma a su linea
	ld h,0ffh		;3f0f
	ld b,h			;3f11
suma_a_su_linea:		; Suma a su linea
	add hl,hl			;3f12   ; HL x 2, y quedan 2
	add hl,hl			;3f13   ; HL x 2, y quedan 1
	add hl,hl			;3f14   ; HL x 2, y ya esta
	ex de,hl			;3f15   ; HL pasa a DE, y al reves
	ld l,(iy+009h)		;3f16   ; la fraccion de su linea
	ld h,(iy+002h)		;3f19   ; su linea
	ld a,(iy+003h)		;3f1c   ; su linea, byte alto
	add hl,de			;3f1f   ; HL + DE
	adc a,b			;3f20   ; su linea, byte alto + H a cero, para multiplicar solo L
	jp m,pinta_si_no_se_ha_pintado		;3f21   ; salta: pinta si no se ha pintado
	ld (iy+009h),l		;3f24   ; guarda la fraccion de su linea
	ld (iy+002h),h		;3f27   ; guarda su linea
	ld (iy+003h),a		;3f2a   ; guarda su linea, byte alto
pinta_si_no_se_ha_pintado:		; Pinta si no se ha pintado
	ld a,(026fdh)		;3f2d   ; si en esta vuelta no se avanza
	and a			;3f30   ; es cero? (si en esta vuelta no se avanza)
	jr nz,mira_si_llega_a_la_meta		;3f31   ; no: mira si llega a la meta
	call pedalea_el_rival		;3f33   ; pedalea el rival
	call pinta_al_rival_si_se_ve		;3f36   ; pinta al rival si se ve
mira_si_llega_a_la_meta:		; Mira si llega a la meta
	ld l,(iy+002h)		;3f39   ; su linea
	ld h,(iy+003h)		;3f3c   ; su linea, byte alto
	ld bc,0000eh		;3f3f   ; 14: para restarlo
	and a			;3f42   ; quita el acarreo antes de restar
	sbc hl,bc		;3f43   ; HL - 14: para restarlo
	jr nz,otro_rival		;3f45   ; no: otro rival
	ld hl,01b7ch		;3f47
	ld de,(03fe2h)		;3f4a   ; donde se apunta el tiempo
	ld bc,00008h		;3f4e   ; 8 bytes
	ldir		;3f51   ; copia BC bytes de HL a DE en: donde se apunta el tiempo
	ld hl,01b7ch		;3f53
	ld bc,00008h		;3f56   ; 8 bytes
	ldir		;3f59   ; copia BC bytes de HL a DE en: donde se apunta el tiempo
	ld hl,01b7ch		;3f5b   ; 0x1B7C: a lo que se suma
	ld bc,00008h		;3f5e   ; 8 bytes
	ldir		;3f61   ; copia BC bytes de HL a DE en: donde se apunta el tiempo
otro_rival:		; Otro rival
	ld hl,(03fe2h)		;3f63   ; donde se apunta el tiempo
	ld bc,00008h		;3f66   ; 8: para sumarlo
	add hl,bc			;3f69   ; donde se apunta el tiempo + 8: para sumarlo
	ld (03fe2h),hl		;3f6a   ; guarda donde se apunta el tiempo
	ld bc,0000eh		;3f6d   ; 14: para sumarlo
	add iy,bc		;3f70   ; IY, 14 mas: a lo que sigue
	pop af			;3f72   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;3f73
	jp nz,un_rival		;3f74   ; no: un rival
	ret			;3f77   ; fin de otro_rival

; ----------------------------------------------------------------------
; DATOS suelto_3F78: Suelto 3F78
;   0x3f78..0x3f79  (1 bytes)
DATA_suelto_3F78:
	defb 000h	; 3f78

; ======================================================================
; CODIGO 0x3f79..0x3fe1  (104 bytes)
; ======================================================================


pedalea_el_rival:		; Pedalea el rival
	ld b,(iy+00ah)		;3f79   ; su pedalada
	ld a,(iy+00bh)		;3f7c   ; su velocidad y su rumbo
	and 0f0h		;3f7f   ; su velocidad y su rumbo: solo los bits de 0xF0
	srl a		;3f81   ; su velocidad y su rumbo: entre 2
	srl a		;3f83   ; su velocidad y su rumbo: entre 2
	cp 010h		;3f85   ; su velocidad y su rumbo: 0x10?
	jr c,pedalada_igual		;3f87   ; si: pedalada igual
	cp 028h		;3f89   ; su velocidad y su rumbo: 0x28?
	jr nc,pedalea_deprisa_2		;3f8b   ; no: pedalea deprisa 2
	ld a,b			;3f8d   ; su pedalada, a A
	inc a			;3f8e   ; su pedalada + 1
	jr guarda_su_pedalada		;3f8f   ; guarda su pedalada
pedalea_deprisa_2:		; Pedalea deprisa 2
	ld a,b			;3f91   ; su pedalada, a A
	and 0feh		;3f92   ; su pedalada: solo los bits de 0xFE
	add a,002h		;3f94   ; su pedalada + 2
guarda_su_pedalada:		; Guarda su pedalada
	and 007h		;3f96   ; su pedalada: solo los bits de 7
	ld b,a			;3f98   ; su pedalada, a B
	ld (iy+00ah),a		;3f99   ; guarda su pedalada
pedalada_igual:		; Pedalada igual
	ret			;3f9c   ; va tan despacio que no mueve las piernas
pinta_al_rival_si_se_ve:		; Pinta al rival si se ve
	call esta_a_la_vista		;3f9d   ; con acarreo si no se ve
	ret c			;3fa0   ; sale de pinta_al_rival_si_se_ve si esta_a_la_vista vuelve con C
	ld d,(iy+009h)		;3fa1   ; la fraccion de su linea
	rl d		;3fa4   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;3fa6   ; A: a la izquierda, con el acarreo
	rl d		;3fa8   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;3faa   ; A: a la izquierda, con el acarreo
	rl d		;3fac   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;3fae   ; A: a la izquierda, con el acarreo
	ld d,a			;3fb0
	ex af,af'			;3fb1   ; guarda A en el otro juego: la fraccion de su columna
	ld e,(iy+008h)		;3fb2   ; la fraccion de su columna
	rl e		;3fb5   ; la fraccion de su columna: a la izquierda, con el acarreo
	rl a		;3fb7   ; A: a la izquierda, con el acarreo
	rl e		;3fb9   ; la fraccion de su columna: a la izquierda, con el acarreo
	rl a		;3fbb   ; A: a la izquierda, con el acarreo
	rl e		;3fbd   ; la fraccion de su columna: a la izquierda, con el acarreo
	rl a		;3fbf   ; A: a la izquierda, con el acarreo
	ld e,a			;3fc1
	ld a,(iy+00bh)		;3fc2   ; su velocidad y su rumbo
	and 00fh		;3fc5   ; su velocidad y su rumbo: solo los bits de 0x0F
	add a,a			;3fc7   ; su velocidad y su rumbo + su velocidad y su rumbo
	add a,a			;3fc8   ; su velocidad y su rumbo + su velocidad + su velocidad y su rumbo + su velocidad
	add a,a			;3fc9   ; su velocidad y su rumbo + su + su + su velocidad y su rumbo + su + su
	ld c,a			;3fca   ; su velocidad y su rumbo + su + su velocidad y su, a C
	ld a,(iy+00ah)		;3fcb   ; su pedalada
	add a,c			;3fce   ; su pedalada + su velocidad y su rumbo + su + su
	ld hl,01f4eh		;3fcf   ; si cada ficha esta elegida
	add a,l			;3fd2   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;3fd3   ; L, ya sumado
	adc a,h			;3fd4   ; el acarreo pasa a H
	sub l			;3fd5   ; sin contar L dos veces
	ld h,a			;3fd6   ; H, ya sumado: HL listo
	ld b,(hl)			;3fd7
	push de			;3fd8   ; guarda DE mientras llama a apunta_un_corredor
	call apunta_un_corredor		;3fd9   ; apunta un corredor
	pop de			;3fdc   ; DE otra vez: si hay un corredor encima, pierde velocidad
	call choca_con_otro		;3fdd   ; si hay un corredor encima, pierde velocidad
	ret			;3fe0   ; fin de pinta_al_rival_si_se_ve

; ----------------------------------------------------------------------
; DATOS suelto_3FE1: Suelto 3FE1
;   0x3fe1..0x3fe2  (1 bytes)
DATA_suelto_3FE1:
	defb 000h	; 3fe1

; ----------------------------------------------------------------------
; DATOS tiempo_que_se_apunta: Tiempo que se apunta
;   0x3fe2..0x3fe4  (2 bytes)
DATA_tiempo_que_se_apunta:
	defb 000h,000h	; 3fe2

; ----------------------------------------------------------------------
; DATOS tiempos_de_llegada: El tuyo y los de los doce, en letras y en segundos
;   0x3fe4..0x3fec  (8 bytes)
DATA_tiempos_de_llegada:
	defb 000h,0f0h,001h,007h,020h,0ffh,000h,0ffh	; 3fe4  .... ...

; ----------------------------------------------------------------------
; DATOS listas_de_la_general: Listas de la general
;   0x3fec..0x4000  (20 bytes)
DATA_listas_de_la_general:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fec  ................
	defb 000h,000h,000h,000h	; 3ffc

; ----------------------------------------------------------------------
; DATOS resto_4000: Resto 4000
;   0x4000..0x4064  (100 bytes)
DATA_resto_4000:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4010  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4020  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4030  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4040  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4050  ................
	defb 000h,000h,000h,000h	; 4060

; ----------------------------------------------------------------------
; DATOS rivales_al_empezar: Doce fichas de catorce bytes
;   0x4064..0x411a  (182 bytes)
DATA_rivales_al_empezar:
	defb 06bh,000h,0beh,003h,042h,042h,000h,000h,000h,000h,000h,000h,000h,000h,060h,000h	; 4064  k...BB........`.
	defb 0c1h,003h,038h,042h,008h,000h,080h,080h,000h,000h,000h,000h,059h,000h,0c4h,003h	; 4074  ..8B........Y...
	defb 038h,042h,000h,000h,080h,000h,000h,000h,000h,000h,055h,000h,0d8h,003h,032h,042h	; 4084  8B........U...2B
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,057h,000h,0e1h,003h,032h,042h,005h,000h	; 4094  ........W...2B..
	defb 000h,000h,000h,000h,000h,000h,051h,000h,08ch,003h,0fch,044h,000h,000h,080h,080h	; 40a4  ......Q....D....
	defb 000h,000h,000h,000h,054h,000h,09ch,003h,0f6h,044h,001h,000h,000h,000h,000h,000h	; 40b4  ....T....D......
	defb 000h,000h,069h,000h,0a3h,003h,0eah,044h,000h,000h,080h,000h,000h,000h,000h,000h	; 40c4  ..i....D........
	defb 044h,000h,0b6h,003h,0e6h,044h,007h,000h,000h,000h,000h,000h,000h,000h,059h,000h	; 40d4  D....D........Y.
	defb 0c1h,003h,0d8h,044h,000h,000h,080h,000h,000h,000h,000h,000h,057h,000h,0d6h,003h	; 40e4  ...D........W...
	defb 0d6h,044h,00dh,000h,000h,000h,000h,000h,000h,000h,059h,000h,0dfh,003h,0d6h,044h	; 40f4  .D........Y....D
	defb 004h,000h,000h,000h,000h,000h,000h,000h,057h,000h,0e4h,003h,0d6h,044h,000h,000h	; 4104  ........W....D..
	defb 000h,000h,000h,000h,000h,000h	; 4114

; ----------------------------------------------------------------------
; DATOS rivales: Doce fichas de catorce bytes; detras, el camino de cada uno:
;   vueltas, y rumbo con velocidad
;   0x411a..0x47c4  (1706 bytes)
DATA_rivales:
	defb 000h,0ffh,000h,0e0h,00ch,003h,018h,0ffh,000h,0ffh,000h,0e0h,00bh,003h,068h,0ffh	; 411a  ..............h.
	defb 000h,0ffh,000h,0f0h,007h,007h,0f0h,0ffh,000h,0ffh,000h,0f0h,003h,007h,060h,0ffh	; 412a  ..............`.
	defb 000h,0ffh,000h,0e0h,00bh,003h,0e8h,0ffh,000h,0ffh,000h,0e0h,00ch,003h,018h,0ffh	; 413a  ................
	defb 000h,0ffh,000h,0e0h,009h,003h,0c8h,0ffh,000h,0ffh,000h,0f0h,000h,007h,000h,0ffh	; 414a  ................
	defb 000h,0ffh,000h,0f0h,002h,007h,020h,0ffh,000h,0ffh,000h,0f0h,005h,007h,0d0h,0ffh	; 415a  ...... .........
	defb 000h,0ffh,000h,0f0h,000h,00fh,000h,0ffh,000h,0ffh,000h,0f8h,001h,00fh,0c0h,0ffh	; 416a  ................
	defb 000h,0ffh,000h,0f8h,002h,00fh,020h,0ffh,000h,0ffh,000h,0f8h,002h,00fh,0a0h,0ffh	; 417a  ...... .........
	defb 000h,0ffh,000h,0f8h,002h,00fh,020h,0ffh,000h,0ffh,000h,0f8h,000h,00fh,080h,0ffh	; 418a  ...... .........
	defb 000h,0ffh,000h,0f8h,002h,00fh,0a0h,0ffh,000h,0ffh,000h,0fch,000h,01fh,000h,0ffh	; 419a  ................
	defb 000h,0ffh,000h,0feh,000h,03fh,080h,0ffh,000h,0ffh,000h,0feh,000h,03fh,080h,0ffh	; 41aa  .....?.......?..
	defb 000h,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0fdh,0fbh,0ffh	; 41ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41ca  ................
	defb 0ffh,0feh,0ffh,0ffh,0f7h,0fch,0ffh,0dfh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41da  ................
	defb 0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41ea  ................
	defb 0ffh,0ffh,0efh,0ffh,0bfh,0ffh,0dfh,0bfh,03fh,0ffh,0efh,0dfh,0ffh,0ffh,0ffh,0ffh	; 41fa  ........?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0fdh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh	; 420a  ................
	defb 0ffh,0ffh,0ffh,0fbh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0efh	; 421a  ................
	defb 0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,01fh,0f0h,001h,0f1h,001h,0f2h,009h,0f3h	; 422a  ................
	defb 008h,0f4h,001h,0f3h,001h,0f2h,001h,0f1h,019h,0f0h,001h,0ffh,001h,0feh,001h,0fdh	; 423a  ................
	defb 011h,0fch,001h,0fdh,001h,0feh,001h,0ffh,00ch,0f0h,001h,0ffh,001h,0feh,00ah,0fdh	; 424a  ................
	defb 00fh,0fch,001h,0fdh,001h,0feh,001h,0ffh,016h,0f0h,001h,0f1h,001h,0f2h,001h,0f3h	; 425a  ................
	defb 01fh,0f4h,001h,0f3h,001h,0f2h,003h,0f1h,019h,0f0h,001h,0f1h,008h,0f2h,001h,0f3h	; 426a  ................
	defb 00ah,0f4h,001h,0f3h,001h,0f2h,001h,0f1h,001h,0f0h,004h,0ffh,005h,0f0h,001h,0f1h	; 427a  ................
	defb 005h,0f2h,001h,0f3h,00bh,0f4h,001h,0f3h,004h,0f2h,005h,0f1h,001h,0f2h,004h,0f3h	; 428a  ................
	defb 009h,0f4h,001h,0f3h,001h,0f2h,008h,0f1h,001h,0f2h,003h,0f3h,00bh,0f4h,001h,0f3h	; 429a  ................
	defb 001h,0f2h,007h,0f1h,00ah,0f0h,001h,0ffh,00bh,0feh,004h,0ffh,001h,0feh,005h,0fdh	; 42aa  ................
	defb 001h,0feh,005h,0ffh,001h,0f0h,009h,0f1h,001h,0f2h,001h,0f3h,009h,0f4h,001h,0f3h	; 42ba  ................
	defb 001h,0f2h,001h,0f1h,00dh,0f0h,001h,0ffh,003h,0feh,004h,0fdh,00ah,0fch,001h,0fdh	; 42ca  ................
	defb 001h,0feh,006h,0ffh,005h,0f0h,001h,0ffh,004h,0feh,003h,0fdh,01ah,0fch,001h,0fdh	; 42da  ................
	defb 005h,0feh,001h,0ffh,016h,0f0h,001h,0f1h,001h,0f2h,008h,0f3h,01fh,0f4h,001h,0f3h	; 42ea  ................
	defb 001h,0f2h,001h,0f1h,001h,0f0h,004h,0ffh,00dh,0f0h,001h,0ffh,001h,0feh,006h,0fdh	; 42fa  ................
	defb 001h,0feh,001h,0ffh,007h,0f0h,001h,0f1h,001h,0f2h,007h,0f3h,009h,0f4h,001h,0f3h	; 430a  ................
	defb 001h,0f2h,001h,0f1h,010h,0f0h,001h,0ffh,007h,0feh,003h,0fdh,001h,0feh,001h,0ffh	; 431a  ................
	defb 004h,0f0h,001h,0ffh,001h,0feh,007h,0fdh,006h,0fch,001h,0fdh,001h,0feh,006h,0ffh	; 432a  ................
	defb 001h,0f0h,004h,0f1h,005h,0f0h,001h,0ffh,004h,0feh,007h,0fdh,001h,0feh,001h,0ffh	; 433a  ................
	defb 009h,0f0h,001h,0ffh,001h,0feh,004h,0fdh,010h,0fch,001h,0fdh,001h,0feh,005h,0ffh	; 434a  ................
	defb 007h,0f0h,001h,0f1h,001h,0f2h,007h,0f3h,001h,0f4h,003h,0f5h,001h,0f4h,003h,0f3h	; 435a  ................
	defb 00dh,0f4h,001h,0f3h,001h,0f2h,001h,0f1h,017h,0f0h,001h,0ffh,001h,0feh,001h,0fdh	; 436a  ................
	defb 01dh,0fch,001h,0fdh,004h,0feh,004h,0ffh,011h,0f0h,001h,0f1h,003h,0f2h,007h,0f3h	; 437a  ................
	defb 020h,0f4h,001h,0f3h,007h,0f2h,001h,0f1h,003h,0f0h,004h,0ffh,003h,0f0h,001h,0ffh	; 438a   ...............
	defb 001h,0feh,006h,0fdh,001h,0feh,002h,0ffh,001h,0f0h,00bh,0f1h,001h,0f2h,001h,0f3h	; 439a  ................
	defb 008h,0f4h,001h,0f3h,003h,0f2h,006h,0f1h,001h,0f2h,007h,0f3h,005h,0f2h,001h,0f1h	; 43aa  ................
	defb 00ah,0f0h,001h,0ffh,007h,0feh,001h,0fdh,002h,0fch,001h,0fdh,001h,0feh,001h,0ffh	; 43ba  ................
	defb 005h,0f0h,001h,0ffh,001h,0feh,007h,0fdh,001h,0feh,001h,0ffh,00ah,0f0h,001h,0f1h	; 43ca  ................
	defb 003h,0f2h,001h,0f3h,00ah,0f4h,001h,0f3h,007h,0f2h,001h,0f1h,00bh,0f0h,001h,0ffh	; 43da  ................
	defb 001h,0feh,001h,0fdh,00ah,0fch,004h,0fdh,001h,0feh,005h,0ffh,004h,0f0h,001h,0ffh	; 43ea  ................
	defb 004h,0feh,001h,0fdh,004h,0fch,001h,0fdh,001h,0feh,004h,0ffh,001h,0f0h,004h,0f1h	; 43fa  ................
	defb 001h,0f0h,001h,0ffh,001h,0feh,004h,0fdh,001h,0fch,003h,0fbh,001h,0fch,001h,0fdh	; 440a  ................
	defb 004h,0feh,001h,0ffh,009h,0f0h,001h,0f1h,004h,0f2h,004h,0f3h,001h,0f2h,001h,0f1h	; 441a  ................
	defb 00ah,0f0h,001h,0ffh,009h,0feh,006h,0ffh,001h,0feh,006h,0fdh,00eh,0fch,001h,0fdh	; 442a  ................
	defb 004h,0feh,004h,0ffh,00bh,0f0h,001h,0f1h,008h,0f2h,001h,0f3h,010h,0f4h,001h,0f3h	; 443a  ................
	defb 001h,0f2h,004h,0f1h,00bh,0f0h,001h,0ffh,001h,0feh,006h,0fdh,001h,0feh,005h,0ffh	; 444a  ................
	defb 001h,0f0h,00ah,0f1h,001h,0f2h,001h,0f3h,008h,0f4h,001h,0f3h,001h,0f2h,008h,0f1h	; 445a  ................
	defb 001h,0f2h,002h,0f3h,001h,0f4h,004h,0f5h,001h,0f4h,001h,0f3h,001h,0f2h,001h,0f1h	; 446a  ................
	defb 00eh,0f0h,001h,0ffh,001h,0feh,003h,0fdh,001h,0fch,003h,0fbh,001h,0fch,001h,0fdh	; 447a  ................
	defb 001h,0feh,001h,0ffh,014h,0f0h,001h,0ffh,001h,0feh,001h,0fdh,00dh,0fch,006h,0fdh	; 448a  ................
	defb 003h,0feh,002h,0ffh,001h,0f0h,004h,0f1h,013h,0f0h,001h,0f1h,001h,0f2h,001h,0f3h	; 449a  ................
	defb 01ah,0f4h,001h,0f3h,001h,0f2h,001h,0f1h,00dh,0f0h,001h,0ffh,004h,0feh,001h,0fdh	; 44aa  ................
	defb 00ah,0fch,001h,0fdh,001h,0feh,007h,0ffh,00fh,0f0h,001h,0ffh,001h,0feh,001h,0fdh	; 44ba  ................
	defb 00bh,0fch,001h,0fdh,001h,0feh,009h,0ffh,033h,0f0h,0ffh,0ffh,021h,0f0h,001h,0f1h	; 44ca  ........3...!...
	defb 001h,0f2h,001h,0f3h,00fh,0f4h,001h,0f3h,001h,0f2h,001h,0f1h,01ah,0f0h,001h,0ffh	; 44da  ................
	defb 001h,0feh,001h,0fdh,013h,0fch,001h,0fdh,001h,0feh,001h,0ffh,010h,0f0h,001h,0ffh	; 44ea  ................
	defb 001h,0feh,001h,0fdh,016h,0fch,001h,0fdh,001h,0feh,001h,0ffh,016h,0f0h,001h,0f1h	; 44fa  ................
	defb 001h,0f2h,001h,0f3h,01bh,0f4h,001h,0f3h,008h,0f2h,001h,0f1h,018h,0f0h,001h,0f1h	; 450a  ................
	defb 001h,0f2h,001h,0f3h,003h,0f4h,003h,0f5h,006h,0f4h,001h,0f3h,001h,0f2h,005h,0f1h	; 451a  ................
	defb 00ch,0f0h,001h,0f1h,001h,0f2h,001h,0f3h,009h,0f4h,001h,0e4h,001h,0d4h,001h,0c4h	; 452a  ................
	defb 001h,0b4h,001h,0a3h,005h,0a2h,009h,0a1h,001h,0a2h,001h,0a3h,012h,0a4h,001h,0a3h	; 453a  ................
	defb 001h,0a2h,00fh,0a1h,001h,0a2h,001h,0a3h,00ch,0a4h,001h,0a3h,00bh,0a2h,001h,0a1h	; 454a  ................
	defb 00fh,0a0h,001h,0afh,001h,0aeh,001h,0adh,009h,0ach,001h,0adh,001h,0aeh,001h,0afh	; 455a  ................
	defb 00dh,0a0h,001h,0afh,001h,0aeh,00eh,0adh,001h,0aeh,003h,0afh,00bh,0a0h,001h,0a1h	; 456a  ................
	defb 001h,0a2h,003h,0a3h,010h,0a4h,001h,0a3h,001h,0a2h,00ah,0a1h,008h,0a0h,001h,0b0h	; 457a  ................
	defb 001h,0c0h,001h,0d0h,001h,0dfh,001h,0deh,004h,0ddh,00fh,0dch,001h,0ddh,001h,0deh	; 458a  ................
	defb 005h,0dfh,009h,0d0h,001h,0dfh,001h,0deh,001h,0ddh,022h,0dch,001h,0edh,001h,0feh	; 459a  ..........".....
	defb 001h,0ffh,01eh,0f0h,001h,0f1h,001h,0f2h,001h,0f3h,020h,0f4h,003h,0f3h,006h,0f2h	; 45aa  .......... .....
	defb 001h,0f1h,00eh,0f0h,001h,0ffh,001h,0feh,001h,0fdh,006h,0fch,001h,0fdh,001h,0feh	; 45ba  ................
	defb 001h,0ffh,00ch,0f0h,001h,0f1h,001h,0f2h,004h,0f3h,00ah,0f4h,001h,0f3h,001h,0f2h	; 45ca  ................
	defb 001h,0f1h,011h,0f0h,001h,0ffh,001h,0feh,001h,0fdh,006h,0fch,001h,0fdh,001h,0feh	; 45da  ................
	defb 001h,0ffh,005h,0f0h,001h,0e0h,001h,0d0h,003h,0c0h,001h,0cfh,001h,0ceh,004h,0cdh	; 45ea  ................
	defb 00ch,0cch,001h,0cdh,001h,0ceh,001h,0cfh,012h,0c0h,001h,0cfh,001h,0ceh,001h,0cdh	; 45fa  ................
	defb 007h,0cch,001h,0cdh,001h,0ceh,001h,0cfh,00ch,0c0h,001h,0cfh,001h,0ceh,001h,0cdh	; 460a  ................
	defb 011h,0cch,001h,0ddh,001h,0eeh,001h,0ffh,00fh,0f0h,001h,0f1h,001h,0f2h,001h,0f3h	; 461a  ................
	defb 018h,0f4h,001h,0f3h,001h,0f2h,001h,0f1h,016h,0f0h,001h,0ffh,001h,0feh,001h,0fdh	; 462a  ................
	defb 01dh,0fch,001h,0fdh,001h,0feh,001h,0ffh,01ch,0f0h,001h,0f1h,001h,0f2h,001h,0f3h	; 463a  ................
	defb 024h,0f4h,001h,0f3h,007h,0f2h,001h,0f1h,00ch,0f0h,001h,0ffh,001h,0feh,001h,0fdh	; 464a  $...............
	defb 007h,0fch,001h,0fdh,001h,0feh,004h,0ffh,001h,0f0h,009h,0f1h,001h,0f2h,001h,0f3h	; 465a  ................
	defb 00ch,0f4h,001h,0f3h,001h,0f2h,008h,0f1h,001h,0f2h,001h,0f3h,003h,0f4h,001h,0f3h	; 466a  ................
	defb 001h,0f2h,009h,0f1h,001h,0e0h,001h,0dfh,004h,0cfh,006h,0c0h,001h,0cfh,001h,0ceh	; 467a  ................
	defb 001h,0cdh,003h,0cch,001h,0cdh,001h,0ceh,001h,0cfh,00ah,0c0h,001h,0cfh,001h,0ceh	; 468a  ................
	defb 001h,0cdh,001h,0cch,001h,0bbh,002h,0abh,001h,0ach,006h,0adh,001h,0aeh,001h,0afh	; 469a  ................
	defb 010h,0a0h,001h,0a1h,001h,0a2h,001h,0a3h,00eh,0a4h,001h,0a3h,00dh,0a2h,001h,0a1h	; 46aa  ................
	defb 00ch,0a0h,001h,0b0h,001h,0cfh,001h,0deh,001h,0edh,00ch,0fch,001h,0fdh,001h,0feh	; 46ba  ................
	defb 006h,0ffh,007h,0f0h,001h,0ffh,001h,0feh,004h,0fdh,003h,0fch,001h,0fdh,001h,0feh	; 46ca  ................
	defb 002h,0ffh,001h,0efh,001h,0dfh,001h,0cfh,001h,0b0h,001h,0a0h,001h,090h,001h,080h	; 46da  ................
	defb 001h,070h,001h,060h,001h,05fh,001h,05eh,00bh,05dh,001h,06dh,001h,07dh,001h,08dh	; 46ea  .p.`._.^.].m.}..
	defb 007h,09dh,001h,09eh,002h,09fh,00bh,090h,001h,091h,005h,0a2h,007h,0a3h,001h,0a2h	; 46fa  ................
	defb 004h,0a1h,00dh,0a0h,001h,0afh,001h,0beh,001h,0cdh,001h,0dch,003h,0ebh,001h,0ech	; 470a  ................
	defb 004h,0edh,001h,0eeh,005h,0efh,001h,0e0h,004h,0e1h,001h,0e0h,001h,0efh,001h,0eeh	; 471a  ................
	defb 001h,0edh,016h,0ech,001h,0fdh,001h,0feh,001h,0ffh,017h,0f0h,001h,0f1h,001h,0f2h	; 472a  ................
	defb 001h,0f3h,016h,0f4h,001h,0f3h,001h,0f2h,001h,0f1h,014h,0f0h,001h,0ffh,001h,0feh	; 473a  ................
	defb 001h,0fdh,006h,0fch,001h,0fdh,001h,0feh,001h,0ffh,00bh,0f0h,001h,0f1h,001h,0f2h	; 474a  ................
	defb 001h,0f3h,00eh,0f4h,001h,0f3h,001h,0f2h,009h,0f1h,001h,0f2h,001h,0f3h,003h,0f4h	; 475a  ................
	defb 001h,0f3h,001h,0f2h,001h,0f1h,00eh,0f0h,001h,0ffh,001h,0feh,008h,0fdh,001h,0feh	; 476a  ................
	defb 001h,0ffh,010h,0f0h,001h,0ffh,001h,0feh,004h,0fdh,010h,0fch,001h,0fdh,001h,0feh	; 477a  ................
	defb 001h,0ffh,01bh,0f0h,001h,0f1h,001h,0f2h,001h,0f3h,01ah,0f4h,001h,0e3h,001h,0d2h	; 478a  ................
	defb 001h,0c1h,013h,0b0h,001h,0bfh,001h,0beh,001h,0bdh,013h,0bch,001h,0bdh,001h,0beh	; 479a  ................
	defb 001h,0bfh,01fh,0b0h,001h,0bfh,001h,0beh,004h,0bdh,013h,0bch,001h,0bdh,001h,0beh	; 47aa  ................
	defb 001h,0bfh,001h,0b0h,003h,0b1h,031h,0b0h,0ffh,0ffh	; 47ba  ......1...

; ----------------------------------------------------------------------
; DATOS figuras_de_los_corredores: Con su mascara, 24 filas
;   0x47c4..0x52a5  (2785 bytes)
DATA_figuras_de_los_corredores:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47c4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47d4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,085h,000h,0ffh,000h,0f2h,000h,000h,07ah,0bfh,000h	; 47e4  .............z..
	defb 0e0h,00dh,000h,03dh,01fh,040h,0c0h,01eh,000h,0eah,0afh,000h,0c0h,01ah,000h,0d9h	; 47f4  ...=.@..........
	defb 047h,010h,0e0h,005h,000h,0d2h,02fh,080h,0f2h,000h,000h,0b8h,047h,010h,0e2h,008h	; 4804  G...../.....G...
	defb 000h,089h,00fh,020h,0c0h,015h,076h,000h,01fh,040h,0cah,000h,07fh,000h,0bfh,000h	; 4814  ... ..v..@......
	defb 080h,024h,03fh,080h,0ffh,000h,0dbh,000h,07fh,000h,0ffh,000h,08eh,020h,03fh,080h	; 4824  .$?.......... ?.
	defb 0ffh,000h,0d0h,001h,07fh,000h,0ffh,000h,0e0h,00ch,0ffh,000h,0ffh,000h,0f3h,000h	; 4834  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4844  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4854  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4864  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e2h,000h,0ffh,000h,0fch,000h,080h,01dh,05fh,000h	; 4874  .............._.
	defb 0f8h,003h,000h,04eh,00fh,0a0h,0f0h,007h,000h,0bdh,047h,010h,0f0h,006h,000h,0b4h	; 4884  ...N......G.....
	defb 023h,088h,0f8h,001h,000h,065h,003h,048h,0f8h,002h,000h,0d5h,023h,008h,0f0h,004h	; 4894  #....e.H....#...
	defb 000h,046h,007h,090h,0e0h,00bh,018h,042h,00fh,060h,0e0h,008h,031h,084h,09fh,000h	; 48a4  .F.....B.`..1...
	defb 0c0h,012h,01bh,040h,0ffh,000h,0c5h,010h,01fh,040h,0ffh,000h,0c7h,010h,01fh,040h	; 48b4  ...@.....@.....@
	defb 0ffh,000h,0e0h,008h,03fh,080h,0ffh,000h,0f0h,007h,07fh,000h,0ffh,000h,0f8h,000h	; 48c4  ....?...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48d4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48e4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48f4  ................
	defb 0ffh,000h,0ffh,000h,0feh,000h,02fh,000h,0ffh,000h,0fch,001h,001h,0d0h,0ffh,000h	; 4904  ....../.........
	defb 0f8h,002h,000h,0aeh,07fh,000h,0fch,001h,000h,07fh,03fh,080h,0fch,001h,000h,06eh	; 4914  ..........?....n
	defb 01fh,0c0h,0f8h,002h,010h,041h,01fh,080h,0f0h,005h,000h,08fh,00fh,060h,0f0h,004h	; 4924  .....A.......`..
	defb 000h,024h,00bh,080h,0c0h,00bh,058h,002h,001h,054h,080h,022h,0b0h,006h,08ah,020h	; 4934  .$....X..T."... 
	defb 0d1h,004h,018h,041h,044h,011h,082h,020h,0beh,000h,082h,000h,0c0h,00dh,07fh,000h	; 4944  ...AD.. ........
	defb 001h,06ch,0f2h,000h,0ffh,000h,093h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4954  .l..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4964  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4974  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 4984  ................
	defb 02fh,000h,0ffh,000h,0fch,001h,001h,0d0h,0ffh,000h,0f8h,002h,000h,0a6h,07fh,000h	; 4994  /...............
	defb 0fch,000h,000h,07fh,03fh,080h,0fch,001h,000h,06ah,01fh,0c0h,0f8h,002h,014h,041h	; 49a4  ....?....j.....A
	defb 00fh,0a0h,0f0h,005h,018h,083h,00fh,060h,0e0h,004h,000h,024h,003h,080h,0c0h,01bh	; 49b4  .......`...$....
	defb 051h,004h,001h,05ch,080h,022h,030h,084h,000h,0a2h,011h,044h,000h,049h,044h,011h	; 49c4  Q..\."0....D.ID.
	defb 01bh,040h,000h,05dh,06ch,001h,080h,020h,022h,080h,000h,082h,0c0h,01fh,07fh,000h	; 49d4  .@.]l.. ".......
	defb 001h,07ch,0e0h,000h,0ffh,000h,083h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49e4  .|..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49f4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a04  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,03fh,000h,0ffh,000h,0fch,001h	; 4a14  ..........?.....
	defb 00fh,0c0h,0ffh,000h,0f8h,003h,003h,090h,0ffh,000h,0fch,000h,001h,0a4h,0ffh,000h	; 4a24  ................
	defb 0f0h,001h,000h,07eh,0ffh,000h,0e0h,008h,000h,05fh,07fh,000h,0c0h,002h,000h,0c3h	; 4a34  ...~....._......
	defb 03fh,080h,088h,022h,020h,00fh,03fh,000h,091h,024h,000h,058h,01fh,0c0h,0cbh,000h	; 4a44  ?.." .?..$.X....
	defb 000h,00dh,007h,020h,0c4h,010h,020h,084h,003h,088h,0e0h,006h,061h,008h,003h,040h	; 4a54  ... .. .....a..@
	defb 0f9h,000h,0f0h,002h,089h,024h,0ffh,000h,0fch,000h,0d3h,000h,0ffh,000h,0fch,001h	; 4a64  .....$..........
	defb 043h,008h,0ffh,000h,0feh,000h,007h,0b0h,0ffh,000h,0ffh,000h,04fh,000h,0ffh,000h	; 4a74  C...........O...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a84  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a94  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,0ffh,000h,0feh,000h	; 4aa4  ................
	defb 007h,0e0h,0ffh,000h,0fch,001h,001h,0c8h,0ffh,000h,0feh,000h,000h,052h,0ffh,000h	; 4ab4  .............R..
	defb 0f8h,000h,000h,0bfh,07fh,000h,0f0h,005h,000h,06fh,03fh,080h,0e0h,009h,000h,001h	; 4ac4  .........o?.....
	defb 01fh,0c0h,0c0h,011h,010h,043h,01fh,080h,0c8h,012h,080h,027h,01fh,060h,0cdh,010h	; 4ad4  .....C.....'.`..
	defb 080h,02ch,003h,090h,0e0h,008h,000h,048h,001h,04ch,0f0h,007h,020h,08dh,000h,022h	; 4ae4  .,.....H.L.. .."
	defb 0f8h,000h,040h,019h,044h,012h,0ffh,000h,0e6h,001h,068h,002h,0ffh,000h,0feh,000h	; 4af4  ..@.D.....h.....
	defb 001h,084h,0ffh,000h,0ffh,000h,003h,078h,0ffh,000h,0ffh,000h,087h,000h,0ffh,000h	; 4b04  .......x........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4b14  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,09fh,000h	; 4b24  ................
	defb 0ffh,000h,0ffh,000h,00fh,060h,0ffh,000h,0feh,000h,003h,0b0h,0ffh,000h,0fch,000h	; 4b34  .....`..........
	defb 001h,074h,0ffh,000h,0f8h,002h,000h,08ah,0ffh,000h,0f0h,004h,000h,032h,0ffh,000h	; 4b44  .t...........2..
	defb 0f1h,000h,000h,06fh,07fh,000h,0e0h,008h,000h,0c7h,03fh,080h,0e0h,00ah,000h,01bh	; 4b54  ...o......?.....
	defb 03fh,000h,0f1h,000h,000h,04eh,01fh,0c0h,0f2h,004h,030h,085h,01fh,080h,0f8h,002h	; 4b64  ?....N....0.....
	defb 060h,00ch,00fh,020h,0fch,000h,0f0h,005h,04fh,000h,0ffh,000h,0f8h,002h,007h,090h	; 4b74  `.. ....O.......
	defb 0ffh,000h,0fch,000h,02fh,080h,0ffh,000h,0f8h,002h,047h,010h,0ffh,000h,0fdh,000h	; 4b84  ..../.....G.....
	defb 00fh,020h,0ffh,000h,0feh,000h,01fh,0c0h,0ffh,000h,0ffh,000h,03fh,000h,0ffh,000h	; 4b94  . ..........?...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ba4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h	; 4bb4  ..............?.
	defb 0ffh,000h,0feh,000h,01fh,0c0h,0ffh,000h,0fch,001h,007h,060h,0ffh,000h,0f8h,000h	; 4bc4  ...........`....
	defb 003h,0e8h,0ffh,000h,0f0h,005h,001h,014h,0ffh,000h,0e0h,00ah,001h,0e4h,0ffh,000h	; 4bd4  ................
	defb 0c0h,011h,000h,0beh,0ffh,000h,0c0h,013h,040h,00fh,07fh,000h,0c0h,014h,000h,026h	; 4be4  ........@......&
	defb 07fh,000h,0c2h,010h,000h,08dh,03fh,080h,0e0h,009h,040h,013h,03fh,000h,0f0h,006h	; 4bf4  ......?...@.?...
	defb 0c4h,010h,01fh,040h,0f9h,000h,088h,022h,08fh,020h,0ffh,000h,0c0h,015h,00fh,020h	; 4c04  ...@...". ..... 
	defb 0ffh,000h,0e0h,005h,00fh,020h,0ffh,000h,0f0h,004h,08fh,020h,0ffh,000h,0f8h,002h	; 4c14  ..... ..... ....
	defb 01fh,040h,0ffh,000h,0fch,001h,03fh,080h,0ffh,000h,0feh,000h,07fh,000h,0ffh,000h	; 4c24  .@....?.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4c34  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,000h,0ffh,000h,0ffh,000h,087h,030h	; 4c44  ...............0
	defb 0ffh,000h,0ffh,000h,003h,058h,0ffh,000h,0ffh,000h,083h,038h,0ffh,000h,0ffh,000h	; 4c54  .....X.....8....
	defb 041h,004h,0ffh,000h,0feh,000h,000h,0beh,0ffh,000h,0fch,001h,001h,060h,0ffh,000h	; 4c64  A............`..
	defb 0feh,000h,000h,0ceh,0ffh,000h,0fch,001h,000h,047h,07fh,000h,0feh,000h,080h,01dh	; 4c74  .........G......
	defb 07fh,000h,0fch,001h,000h,030h,0ffh,000h,0feh,000h,000h,0a6h,0ffh,000h,0ffh,000h	; 4c84  .....0..........
	defb 041h,010h,0ffh,000h,0ffh,000h,081h,024h,0ffh,000h,0ffh,000h,0c0h,00ah,0ffh,000h	; 4c94  A......$........
	defb 0ffh,000h,0e1h,008h,0ffh,000h,0ffh,000h,0e0h,002h,0ffh,000h,0ffh,000h,0c0h,012h	; 4ca4  ................
	defb 0ffh,000h,0ffh,000h,0e5h,000h,0ffh,000h,0ffh,000h,0e0h,00ah,0ffh,000h,0ffh,000h	; 4cb4  ................
	defb 0f1h,004h,0ffh,000h,0ffh,000h,0fbh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4cc4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,09fh,000h,0ffh,000h,0ffh,000h,00fh,060h	; 4cd4  ...............`
	defb 0ffh,000h,0feh,000h,007h,0b0h,0ffh,000h,0ffh,000h,007h,070h,0ffh,000h,0feh,000h	; 4ce4  ...........p....
	defb 083h,008h,0ffh,000h,0fch,001h,001h,07ch,0ffh,000h,0f8h,002h,001h,050h,0ffh,000h	; 4cf4  .......|.....P..
	defb 0f8h,002h,000h,0deh,0ffh,000h,0f8h,002h,000h,04eh,0ffh,000h,0f8h,002h,000h,01ah	; 4d04  .........N......
	defb 0ffh,000h,0f8h,002h,001h,0b0h,0ffh,000h,0fch,001h,001h,06ch,0ffh,000h,0feh,000h	; 4d14  ...........l....
	defb 013h,040h,0ffh,000h,0ffh,000h,003h,048h,0ffh,000h,0feh,000h,001h,094h,0ffh,000h	; 4d24  .@.....H........
	defb 0ffh,000h,001h,054h,0ffh,000h,0ffh,000h,081h,024h,0ffh,000h,0ffh,000h,081h,024h	; 4d34  ...T.....$.....$
	defb 0ffh,000h,0ffh,000h,081h,024h,0ffh,000h,0ffh,000h,0c1h,014h,0ffh,000h,0ffh,000h	; 4d44  .....$..........
	defb 0e3h,008h,0ffh,000h,0ffh,000h,0f7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4d54  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,000h,0ffh,000h,0ffh,000h,0c3h,018h	; 4d64  ................
	defb 0ffh,000h,0ffh,000h,081h,02ch,0ffh,000h,0ffh,000h,081h,038h,0ffh,000h,0ffh,000h	; 4d74  .....,.....8....
	defb 000h,042h,0ffh,000h,0ffh,000h,080h,03dh,07fh,000h,0ffh,000h,000h,063h,07fh,000h	; 4d84  .B.....=.....c..
	defb 0ffh,000h,000h,054h,0ffh,000h,0ffh,000h,081h,01ch,0ffh,000h,0ffh,000h,0c1h,014h	; 4d94  ...T............
	defb 0ffh,000h,0ffh,000h,080h,022h,0ffh,000h,0ffh,000h,0c0h,01ah,0ffh,000h,0ffh,000h	; 4da4  ....."..........
	defb 085h,020h,0ffh,000h,0ffh,000h,080h,02ah,0ffh,000h,0ffh,000h,001h,048h,0ffh,000h	; 4db4  . .....*.....H..
	defb 0ffh,000h,087h,020h,0ffh,000h,0ffh,000h,0c3h,008h,0ffh,000h,0ffh,000h,0e3h,008h	; 4dc4  ... ............
	defb 0ffh,000h,0ffh,000h,0f7h,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h	; 4dd4  ................
	defb 0f7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4de4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,000h,0ffh,000h,0ffh,000h,087h,030h	; 4df4  ...............0
	defb 0ffh,000h,0ffh,000h,003h,058h,0ffh,000h,0ffh,000h,003h,038h,0ffh,000h,0feh,000h	; 4e04  .....X.....8....
	defb 001h,084h,0ffh,000h,0fch,001h,003h,078h,0ffh,000h,0fch,001h,001h,08ch,0ffh,000h	; 4e14  .......x........
	defb 0feh,000h,001h,054h,0ffh,000h,0ffh,000h,003h,070h,0ffh,000h,0ffh,000h,007h,050h	; 4e24  ...T.....p.....P
	defb 0ffh,000h,0feh,000h,003h,088h,0ffh,000h,0feh,000h,007h,0b0h,0ffh,000h,0ffh,000h	; 4e34  ................
	defb 043h,008h,0ffh,000h,0feh,000h,003h,0a8h,0ffh,000h,0ffh,000h,001h,024h,0ffh,000h	; 4e44  C............$..
	defb 0ffh,000h,083h,028h,0ffh,000h,0ffh,000h,087h,020h,0ffh,000h,0ffh,000h,08fh,020h	; 4e54  ...(..... ..... 
	defb 0ffh,000h,0ffh,000h,08fh,020h,0ffh,000h,0ffh,000h,08fh,020h,0ffh,000h,0ffh,000h	; 4e64  ..... ..... ....
	defb 0dfh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e74  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e84  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e94  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ea4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4eb4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ec4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ed4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ee4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ef4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4f04  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4f14  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4f24  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h	; 4f34  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f8h,001h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,002h	; 4f44  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f8h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,003h	; 4f54  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e0h,007h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,00eh	; 4f64  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0c0h,00dh,0ffh,000h,0ffh,000h,0ffh,000h,080h,018h	; 4f74  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4f84  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4f94  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4fa4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4fb4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4fc4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4fd4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4fe4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,008h,000h,020h,000h	; 4ff4  .............. .
	defb 0ffh,000h,0f8h,000h,000h,0a2h,000h,08ah,0ffh,000h,0c0h,004h,000h,055h,000h,055h	; 5004  .............U.U
	defb 0feh,000h,000h,02ah,000h,0aah,000h,0aah,0fch,001h,000h,055h,000h,054h,000h,055h	; 5014  ...*.......U.T.U
	defb 0f0h,000h,000h,0aah,000h,02ah,000h,0a2h,0c0h,005h,000h,015h,000h,055h,000h,055h	; 5024  .....*.......U.U
	defb 000h,02ah,000h,0aah,000h,0aah,000h,0aah,000h,055h,000h,055h,000h,055h,000h,055h	; 5034  .*.......U.U.U.U
	defb 000h,022h,000h,0a2h,000h,08ah,000h,0aah,000h,015h,000h,055h,000h,055h,000h,055h	; 5044  .".........U.U.U
	defb 000h,0aah,000h,0aah,000h,0aah,000h,0a2h,000h,055h,000h,055h,000h,055h,000h,055h	; 5054  .........U.U.U.U
	defb 000h,02ah,000h,02ah,000h,0aah,000h,0aah,000h,055h,000h,054h,000h,054h,000h,055h	; 5064  .*.*.....U.T.T.U
	defb 000h,02ah,000h,0aah,000h,0aah,000h,0aah,000h,015h,000h,055h,000h,055h,000h,045h	; 5074  .*.........U.U.E
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5084  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5094  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 50a4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 50b4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 50c4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 50d4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 50e4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 50f4  ................
	defb 013h,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,044h,07fh,000h,0ffh,000h,0ffh,000h	; 5104  .........D......
	defb 000h,0aah,003h,080h,0ffh,000h,0ffh,000h,000h,055h,000h,054h,07fh,000h,0ffh,000h	; 5114  .........U.T....
	defb 000h,0aah,000h,0aah,003h,080h,0ffh,000h,000h,055h,000h,055h,000h,054h,01fh,000h	; 5124  .........U.U.T..
	defb 000h,028h,000h,0aah,000h,02ah,000h,0a0h,000h,055h,000h,055h,000h,055h,000h,055h	; 5134  .(...*...U.U.U.U
	defb 000h,0aah,000h,0aah,000h,0aah,000h,0aah,000h,055h,000h,055h,000h,055h,000h,055h	; 5144  .........U.U.U.U
	defb 000h,0aah,000h,0aah,000h,0a8h,000h,0aah,000h,045h,000h,051h,000h,055h,000h,055h	; 5154  .........E.Q.U.U
	defb 000h,0aah,000h,0aah,000h,0aah,000h,0aah,000h,054h,000h,055h,000h,055h,000h,051h	; 5164  .........T.U.U.Q
	defb 000h,0aah,000h,0aah,000h,08ah,000h,0aah,000h,015h,000h,055h,000h,055h,000h,055h	; 5174  ...........U.U.U
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5184  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5194  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 51a4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 51b4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h	; 51c4  ................
	defb 0ffh,000h,0ffh,000h,0c1h,01ch,0ffh,000h,0ffh,000h,0ffh,000h,080h,02eh,0ffh,000h	; 51d4  ................
	defb 0ffh,000h,0ffh,000h,080h,022h,0ffh,000h,0ffh,000h,0ffh,000h,0c1h,01ch,0ffh,000h	; 51e4  ....."..........
	defb 0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h	; 51f4  ................
	defb 0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h	; 5204  ................
	defb 0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h	; 5214  ................
	defb 0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h	; 5224  ................
	defb 0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h	; 5234  ................
	defb 0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h	; 5244  ................
	defb 0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h	; 5254  ................
	defb 0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h	; 5264  ................
	defb 0ffh,000h,0ffh,000h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h	; 5274  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,004h,004h,004h,004h,004h,004h,004h	; 5284  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5294  ................
	defb 006h	; 52a4

; ----------------------------------------------------------------------
; DATOS adornos: Donde estan sus puntos y sus colores
;   0x52a5..0x52b5  (16 bytes)
DATA_adornos:
	defb 084h,04eh,095h,052h,084h,04fh,084h,052h,084h,050h,084h,052h,084h,051h,094h,052h	; 52a5  .N.R.O.R.P.R.Q.R

; ======================================================================
; CODIGO 0x52b5..0x5337  (130 bytes)
; ======================================================================


pinta_los_adornos_del_camino:		; Pinta los adornos del camino
	ld hl,(02b51h)		;52b5   ; la columna
	ld de,(02b54h)		;52b8   ; la linea: lo que falta para la meta
	push hl			;52bc   ; guarda HL mientras llama a apuntalo_si_se_ve
	push de			;52bd   ; guarda DE mientras llama a apuntalo_si_se_ve
	ld hl,(02b58h)		;52be   ; la columna de antes
	ld de,(02b5ah)		;52c1   ; la linea de antes
	ld (02b51h),hl		;52c5   ; guarda la columna
	ld (02b54h),de		;52c8   ; guarda la linea: lo que falta para la meta
	ld iy,05337h		;52cc   ; setenta y tres
	ld b,049h		;52d0   ; 73 vueltas
mira_un_adorno:		; Mira un adorno
	push bc			;52d2   ; guarda BC mientras llama a apuntalo_si_se_ve
	ld hl,(02b54h)		;52d3   ; la linea: lo que falta para la meta
	ld e,l			;52d6   ; la linea: lo que falta para la meta, byte bajo, a E
	ld d,h			;52d7   ; la linea: lo que falta para la meta, byte alto, a D
	ld c,(iy+002h)		;52d8   ; la linea
	ld b,(iy+003h)		;52db   ; la linea, byte alto
	dec hl			;52de   ; HL, al byte de antes de la linea: lo que falta para la meta
	dec hl			;52df   ; HL, al byte de antes de la linea: lo que falta para la meta
	dec hl			;52e0   ; HL, al byte de antes de la linea: lo que falta para la meta
	dec hl			;52e1   ; HL, al byte de antes de la linea: lo que falta para la meta
	and a			;52e2   ; quita el acarreo antes de restar
	sbc hl,bc		;52e3   ; la linea: lo que falta para la meta - BC
	jr nc,adorno_siguiente		;52e5   ; no: adorno siguiente
	ld bc,0001eh		;52e7   ; 30: para sumarlo
	add hl,bc			;52ea   ; la linea: lo que falta para la meta + 30: para sumarlo
	jr nc,no_hay_mas_adornos		;52eb   ; no: no hay mas adornos
	call apuntalo_si_se_ve		;52ed   ; apuntalo si se ve
adorno_siguiente:		; Adorno siguiente
	ld bc,00005h		;52f0   ; 5: para sumarlo
	add iy,bc		;52f3   ; IY, 5 mas: a lo que sigue
	pop bc			;52f5   ; BC otra vez: la columna
	djnz mira_un_adorno		;52f6   ; repite desde 0x52D2, 73 vueltas: la linea: lo que falta para la meta
	pop de			;52f8   ; DE otra vez: la columna
	pop hl			;52f9   ; HL otra vez: la columna
	ld (02b51h),hl		;52fa   ; guarda la columna
	ld (02b54h),de		;52fd   ; guarda la linea: lo que falta para la meta
	ret			;5301   ; fin de adorno_siguiente
no_hay_mas_adornos:		; No hay mas adornos
	pop bc			;5302   ; saca BC, que se guardo antes de llegar aqui
	pop de			;5303   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;5304   ; saca HL, que se guardo antes de llegar aqui
	ld (02b51h),hl		;5305   ; guarda la columna
	ld (02b54h),de		;5308   ; guarda la linea: lo que falta para la meta
	ret			;530c   ; fin de no_hay_mas_adornos
apuntalo_si_se_ve:		; Apuntalo si se ve
	call esta_a_la_vista		;530d   ; con acarreo si no se ve
	ret c			;5310   ; sale de apuntalo_si_se_ve si esta_a_la_vista vuelve con C
	ld d,000h		;5311
	rl d		;5313   ; D: a la izquierda, con el acarreo
	rl a		;5315   ; A: a la izquierda, con el acarreo
	rl d		;5317   ; D: a la izquierda, con el acarreo
	rl a		;5319   ; A: a la izquierda, con el acarreo
	rl d		;531b   ; D: a la izquierda, con el acarreo
	rl a		;531d   ; A: a la izquierda, con el acarreo
	ld d,a			;531f
	ex af,af'			;5320   ; guarda A en el otro juego
	ld e,000h		;5321
	rl e		;5323   ; E: a la izquierda, con el acarreo
	rl a		;5325   ; A: a la izquierda, con el acarreo
	rl e		;5327   ; E: a la izquierda, con el acarreo
	rl a		;5329   ; A: a la izquierda, con el acarreo
	rl e		;532b   ; E: a la izquierda, con el acarreo
	rl a		;532d   ; A: a la izquierda, con el acarreo
	ld e,a			;532f
	ld b,(iy+004h)		;5330   ; que adorno es
	call apunta_un_adorno		;5333   ; apunta un adorno
	ret			;5336   ; fin de apuntalo_si_se_ve

; ----------------------------------------------------------------------
; DATOS adornos_del_recorrido: Setenta y tres: columna, linea y cual
;   0x5337..0x54a4  (365 bytes)
DATA_adornos_del_recorrido:
	defb 064h,000h,034h,000h,003h,078h,000h,050h,000h,003h,06ch,000h,064h,000h,003h,074h	; 5337  d.4..x.P..l.d..t
	defb 000h,064h,000h,000h,078h,000h,064h,000h,001h,07ch,000h,064h,000h,002h,06ch,000h	; 5347  .d..x.d..|.d..l.
	defb 084h,000h,003h,080h,000h,0b0h,000h,000h,06ch,000h,0bch,000h,000h,070h,000h,0bch	; 5357  ........l....p..
	defb 000h,001h,074h,000h,0bch,000h,002h,060h,000h,0e4h,000h,003h,068h,000h,0e4h,000h	; 5367  ..t....`....h...
	defb 003h,06ch,000h,0e4h,000h,000h,05ch,000h,000h,001h,003h,064h,000h,000h,001h,003h	; 5377  .l....\....d....
	defb 078h,000h,024h,001h,000h,090h,000h,06ch,001h,000h,094h,000h,06ch,001h,001h,098h	; 5387  x.$....l....l...
	defb 000h,06ch,001h,002h,098h,000h,0a4h,001h,000h,084h,000h,0b0h,001h,000h,088h,000h	; 5397  .l..............
	defb 0b0h,001h,001h,08ch,000h,0b0h,001h,002h,064h,000h,0d8h,001h,003h,06ch,000h,0d8h	; 53a7  ........d....l..
	defb 001h,003h,074h,000h,0d8h,001h,003h,078h,000h,0d8h,001h,000h,07ch,000h,0d8h,001h	; 53b7  ..t....x....|...
	defb 001h,080h,000h,0d8h,001h,002h,060h,000h,0f8h,001h,003h,068h,000h,0f8h,001h,003h	; 53c7  ......`....h....
	defb 070h,000h,0f8h,001h,003h,068h,000h,014h,002h,003h,070h,000h,014h,002h,000h,074h	; 53d7  p....h....p....t
	defb 000h,014h,002h,001h,078h,000h,014h,002h,002h,068h,000h,028h,002h,003h,094h,000h	; 53e7  ....x....h.(....
	defb 078h,002h,000h,098h,000h,078h,002h,001h,09ch,000h,078h,002h,002h,07ch,000h,0a0h	; 53f7  x....x....x..|..
	defb 002h,003h,084h,000h,0a0h,002h,003h,088h,000h,0a0h,002h,000h,08ch,000h,0a0h,002h	; 5407  ................
	defb 001h,090h,000h,0a0h,002h,002h,078h,000h,0c4h,002h,003h,080h,000h,0c4h,002h,003h	; 5417  ......x.........
	defb 088h,000h,0c4h,002h,003h,0a0h,000h,0ech,002h,000h,0a4h,000h,0ech,002h,001h,0a8h	; 5427  ................
	defb 000h,0ech,002h,002h,0a0h,000h,024h,003h,000h,0a4h,000h,024h,003h,001h,0a8h,000h	; 5437  ......$....$....
	defb 024h,003h,002h,08ch,000h,030h,003h,000h,090h,000h,030h,003h,001h,094h,000h,030h	; 5447  $....0....0....0
	defb 003h,002h,078h,000h,03ch,003h,000h,07ch,000h,03ch,003h,001h,080h,000h,03ch,003h	; 5457  ..x.<..|.<....<.
	defb 002h,064h,000h,050h,003h,000h,068h,000h,050h,003h,001h,06ch,000h,050h,003h,002h	; 5467  .d.P..h.P..l.P..
	defb 044h,000h,074h,003h,003h,04ch,000h,074h,003h,000h,050h,000h,074h,003h,001h,054h	; 5477  D.t..L.t..P.t..T
	defb 000h,074h,003h,002h,03ch,000h,090h,003h,003h,044h,000h,090h,003h,003h,05ch,000h	; 5487  .t..<....D....\.
	defb 0c4h,003h,000h,060h,000h,0c4h,003h,001h,064h,000h,0c4h,003h,002h	; 5497  ...`....d....

; ----------------------------------------------------------------------
; DATOS bloques_del_decorado: Puntos y colores: 140 bytes cada uno
;   0x54a4..0x7c04  (10080 bytes)
DATA_bloques_del_decorado:
	defb 0aah,0aah,0a8h,0aah,051h,055h,055h,055h,0aah,0a8h,0aah,0a8h,055h,055h,055h,055h	; 54a4  ....QUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,015h,055h,055h,0aah,0aah,0aah,08ah,055h,055h,045h,055h	; 54b4  ....U.UU....UUEU
	defb 0aah,0aah,0aah,0aah,015h,051h,055h,055h,0aah,0aah,0aah,0aah,054h,055h,055h,055h	; 54c4  .....QUU....TUUU
	defb 0aah,0aah,08ah,028h,055h,055h,055h,055h,0aah,0a2h,0aah,0aah,055h,055h,055h,055h	; 54d4  ...(UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,051h,055h,055h,055h,0aah,0aah,0aah,02ah,055h,055h,015h,055h	; 54e4  ....QUUU...*UU.U
	defb 0aah,0aah,0aah,0aah,055h,045h,055h,051h,0aah,0aah,0aah,0aah,055h,055h,051h,055h	; 54f4  ....UEUQ....UUQU
	defb 0aah,0aah,0aah,0aah,045h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,054h,055h,015h	; 5504  ....EUUU....UTU.
	defb 0aah,08ah,0aah,0a8h,055h,055h,055h,055h,0aah,0aah,0a2h,0aah,055h,055h,055h,055h	; 5514  ....UUUU....UUUU
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 5524  ................
	defb 0fdh,0feh,0fdh,0feh,0fdh,0cfh,0fdh,0fch,0efh,09fh,0efh,0fdh,067h,0ddh,07fh,0f9h	; 5534  ............g...
	defb 077h,0ddh,07fh,0f3h,0f6h,0fbh,0ffh,0f2h,0feh,07bh,0f7h,0e6h,0beh,0ffh,0cch,0c4h	; 5544  w........{......
	defb 0bfh,0efh,0ffh,095h,0dfh,0e6h,0ffh,069h,0bdh,0eeh,0feh,0cah,0fdh,0dch,0feh,00ah	; 5554  .......i........
	defb 0feh,0dch,0fch,054h,0deh,0f8h,0f8h,0d4h,0cfh,0f0h,0f1h,0a8h,0dfh,0e0h,0e2h,0a8h	; 5564  ...T............
	defb 0fbh,0c0h,0ebh,050h,0fbh,0c0h,0c5h,050h,0fbh,080h,0ceh,040h,0f7h,0c0h,094h,0a0h	; 5574  ...P...P...@....
	defb 0f7h,080h,09ah,0a0h,07fh,080h,094h,080h,07fh,080h,029h,000h,07fh,080h,011h,040h	; 5584  ..........)....@
	defb 0bfh,0feh,025h,000h,0afh,0feh,04dh,000h,0beh,0fch,019h,001h,0f7h,0f8h,019h,001h	; 5594  ..%...M.........
	defb 0f6h,0f0h,035h,001h,0feh,0f0h,029h,001h,0deh,0e0h,055h,001h,0dfh,0e0h,080h,001h	; 55a4  ..5...)...U.....
	defb 03dh,03dh,03dh,005h,03dh,03dh,007h,006h,03dh,03dh,006h,006h,03dh,007h,006h,047h	; 55b4  ===.==..==..=..G
	defb 0c0h,030h,000h,000h,090h,030h,000h,000h,0a0h,060h,000h,000h,020h,060h,000h,000h	; 55c4  .0...0...`.. `..
	defb 040h,0c0h,000h,000h,040h,0c0h,000h,000h,081h,080h,000h,000h,081h,080h,000h,000h	; 55d4  @...@...........
	defb 003h,000h,000h,000h,003h,000h,000h,000h,006h,000h,000h,000h,006h,000h,000h,000h	; 55e4  ................
	defb 00ch,000h,000h,000h,00ch,000h,000h,000h,018h,000h,000h,000h,018h,000h,000h,000h	; 55f4  ................
	defb 030h,000h,000h,000h,030h,000h,000h,000h,030h,000h,000h,000h,060h,000h,000h,000h	; 5604  0...0...0...`...
	defb 060h,000h,000h,000h,060h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 5614  `...`...........
	defb 0c0h,000h,000h,000h,0c0h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h	; 5624  ................
	defb 080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h	; 5634  ................
	defb 006h,047h,046h,046h,047h,046h,046h,046h,047h,046h,046h,046h,047h,046h,046h,046h	; 5644  .GFFGFFFGFFFGFFF
	defb 0fdh,0feh,0ffh,031h,0fdh,0cfh,0feh,0c7h,0efh,09fh,0fdh,09ch,067h,0ddh,0fbh,033h	; 5654  ...1........g..3
	defb 077h,0dfh,0f6h,06fh,0f6h,0fbh,0ech,0cch,0feh,07fh,0d9h,0a8h,0beh,0ffh,0b3h,020h	; 5664  w..o........... 
	defb 0bfh,0ffh,066h,000h,0dfh,0feh,0cdh,000h,0bdh,0fdh,09bh,000h,0fdh,0fbh,036h,003h	; 5674  ..f...........6.
	defb 0ffh,0f6h,06ch,007h,0dfh,0ech,0d8h,00eh,0cfh,0d9h,0b0h,01ch,0dfh,0b3h,020h,038h	; 5684  ..l........... 8
	defb 0ffh,066h,000h,070h,0feh,0cdh,000h,0e0h,0fdh,099h,001h,0c0h,0fdh,034h,003h,080h	; 5694  .f.p.........4..
	defb 0fbh,06ch,007h,000h,0fah,048h,00eh,000h,0f6h,0a0h,01ch,000h,0f5h,020h,038h,000h	; 56a4  .l...H....... 8.
	defb 0ech,000h,070h,000h,0e8h,000h,0e0h,000h,0d9h,001h,0c0h,000h,0d2h,003h,080h,000h	; 56b4  ..p.............
	defb 0b0h,007h,000h,000h,0a0h,00eh,000h,000h,068h,01ch,000h,000h,048h,018h,000h,000h	; 56c4  ........h...H...
	defb 03dh,03dh,005h,005h,03dh,005h,005h,047h,005h,005h,047h,047h,005h,047h,047h,046h	; 56d4  ==..=..G..GG.GGF
	defb 0fdh,0feh,0fdh,0ffh,0fdh,0cfh,0fdh,0ceh,0efh,09fh,0efh,09fh,067h,0ddh,067h,0dfh	; 56e4  ............g.g.
	defb 077h,0ddh,077h,0dfh,0f6h,0fbh,0f6h,0ffh,0feh,07bh,0feh,07dh,0beh,0ffh,0beh,0fdh	; 56f4  w.w......{.}....
	defb 0bfh,0efh,0bfh,0efh,0dfh,0e7h,0dfh,0e6h,0bdh,0efh,0bdh,0efh,0fdh,0dfh,0fdh,0dfh	; 5704  ................
	defb 0feh,0ddh,0feh,0dfh,0deh,0ffh,0deh,0ffh,0cfh,0f6h,0cfh,0f7h,0dfh,0e6h,0dfh,0f6h	; 5714  ................
	defb 0fbh,0f7h,0fbh,0f6h,0fbh,07fh,0fbh,07ch,0fbh,07fh,0fbh,07eh,0f7h,03fh,0f7h,03fh	; 5724  .......|...~.?.?
	defb 0f7h,0bfh,0f7h,0bfh,07fh,0f7h,07fh,0f7h,07fh,0f7h,07fh,0f7h,07eh,0ffh,07eh,0ffh	; 5734  ............~.~.
	defb 0beh,0fdh,0beh,0ffh,0afh,0fdh,0afh,0ffh,0bfh,06dh,0bfh,0ffh,0f7h,06fh,0f7h,0ffh	; 5744  .........m...o..
	defb 0f6h,077h,0f6h,0ffh,0ffh,077h,0ffh,0fch,0dfh,0fbh,0dfh,0f3h,0dfh,0deh,0dfh,0cch	; 5754  .w...w..........
	defb 03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,005h	; 5764  ===============.
	defb 0fdh,0feh,0fdh,0ffh,0fdh,0cfh,0fdh,0ceh,0efh,09fh,0efh,09fh,067h,0ddh,067h,0dfh	; 5774  ............g.g.
	defb 077h,0ddh,077h,0dfh,0f6h,0fbh,0f6h,0ffh,0feh,07bh,0feh,07dh,0beh,0ffh,0beh,0fdh	; 5784  w.w......{.}....
	defb 0bfh,0efh,0bfh,0efh,0dfh,0e7h,0dfh,0e6h,0bdh,0efh,0bdh,0efh,0fdh,0dfh,0fdh,0dfh	; 5794  ................
	defb 0feh,0ddh,0feh,0dfh,0deh,0ffh,0deh,0ffh,0cfh,0f6h,0cfh,0ffh,0dfh,0e6h,0dfh,0ffh	; 57a4  ................
	defb 0fbh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0c0h,0fbh,0ffh,0fch,03eh,0f7h,0ffh,0e3h,0c2h	; 57b4  ...........>....
	defb 0f7h,0ffh,01ch,012h,07fh,0fch,0e1h,07eh,07fh,0f3h,00bh,0c0h,07fh,0cch,07ch,017h	; 57c4  .......~......|.
	defb 0ffh,031h,0e3h,0d7h,0fch,0c7h,01fh,0c0h,0f3h,01ch,0fch,000h,0cch,073h,0e0h,000h	; 57d4  .1...........s..
	defb 031h,0c7h,000h,000h,0c7h,014h,000h,000h,01ch,0d0h,000h,000h,073h,0c0h,000h,03fh	; 57e4  1...........s..?
	defb 03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,005h,005h,005h,005h,005h,005h,047h	; 57f4  =========......G
	defb 0fdh,0feh,0fdh,0ffh,0fdh,0cfh,0fdh,0ceh,0efh,09fh,0efh,09fh,067h,0ddh,067h,0dfh	; 5804  ............g.g.
	defb 077h,0ddh,077h,0dfh,0f6h,0fbh,0f6h,0ffh,0feh,07bh,0feh,07dh,0beh,0ffh,0beh,0fdh	; 5814  w.w......{.}....
	defb 0bfh,0efh,0bfh,0efh,0dfh,0e7h,0dfh,0e6h,0bdh,0efh,0bdh,0efh,0fdh,0dfh,0fdh,0dfh	; 5824  ................
	defb 0feh,0ddh,0feh,0dfh,0dfh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5834  ................
	defb 000h,000h,000h,000h,0ffh,0fch,0ffh,0feh,097h,0feh,0d0h,0beh,0a9h,052h,0a9h,054h	; 5844  .............R.T
	defb 000h,000h,000h,000h,055h,054h,055h,054h,0aah,0aah,0aah,0aah,055h,054h,055h,054h	; 5854  ....UTUT....UTUT
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5864  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5874  ................
	defb 03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,007h,007h,007h,007h,047h,047h,047h,047h	; 5884  ========....GGGG
	defb 0cfh,000h,003h,0ffh,03ch,000h,01fh,0c0h,0f0h,000h,0fch,000h,0c0h,003h,0e0h,000h	; 5894  ....<...........
	defb 000h,00fh,000h,000h,000h,03ch,000h,000h,000h,0f0h,000h,000h,003h,0c0h,000h,000h	; 58a4  .....<..........
	defb 00fh,000h,000h,000h,03ch,000h,000h,000h,0f0h,000h,000h,000h,0c0h,000h,000h,000h	; 58b4  ....<...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 58c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 58d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 58e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 58f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5904  ................
	defb 005h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5914  .GGGGFFFFFFFFFFF
	defb 0ffh,0c0h,000h,000h,003h,0f8h,000h,000h,000h,03fh,000h,000h,000h,007h,0c0h,000h	; 5924  .........?......
	defb 000h,000h,0f0h,000h,000h,000h,03ch,000h,000h,000h,00fh,000h,000h,000h,003h,0c0h	; 5934  ......<.........
	defb 000h,000h,000h,0f0h,000h,000h,000h,03ch,000h,000h,000h,00fh,000h,000h,000h,003h	; 5944  .......<........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5954  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5964  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5974  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5984  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5994  ................
	defb 047h,047h,047h,047h,046h,046h,046h,047h,046h,046h,046h,046h,046h,046h,046h,046h	; 59a4  GGGGFFFGFFFFFFFF
	defb 0fdh,001h,0cdh,002h,058h,0a2h,0deh,005h,035h,003h,0bdh,00ah,00ah,003h,0fah,00fh	; 59b4  ....X...5.......
	defb 004h,005h,0dch,017h,001h,003h,07ah,00eh,000h,057h,0ach,017h,000h,007h,07ah,02eh	; 59c4  ......z..W....z.
	defb 000h,005h,0f4h,03eh,000h,002h,0f8h,01dh,000h,003h,0f4h,03fh,0c0h,002h,0a8h,01bh	; 59d4  ...>.......?....
	defb 0e0h,001h,0f4h,02dh,070h,001h,078h,05bh,038h,000h,0b0h,03eh,01ch,000h,068h,054h	; 59e4  ...-p.x[8..>..hT
	defb 00eh,000h,010h,03eh,007h,000h,005h,075h,003h,080h,000h,076h,001h,0c0h,000h,02dh	; 59f4  ...>...u...v...-
	defb 000h,0e0h,000h,06ah,000h,070h,000h,03dh,000h,038h,000h,028h,000h,01ch,000h,014h	; 5a04  ...j.p.=.8.(....
	defb 000h,00eh,000h,008h,000h,007h,000h,004h,000h,003h,080h,008h,000h,001h,0c0h,004h	; 5a14  ................
	defb 000h,000h,0e0h,001h,000h,000h,070h,000h,000h,000h,038h,000h,000h,000h,018h,000h	; 5a24  ......p...8.....
	defb 006h,006h,006h,006h,047h,006h,006h,006h,047h,047h,006h,006h,046h,047h,047h,006h	; 5a34  ....G...GG..FGG.
	defb 000h,000h,00ch,000h,000h,000h,00ch,000h,000h,000h,006h,000h,000h,000h,006h,000h	; 5a44  ................
	defb 000h,000h,003h,000h,000h,000h,003h,000h,000h,000h,001h,080h,000h,000h,001h,080h	; 5a54  ................
	defb 000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,060h,000h,000h,000h,060h	; 5a64  ...........`...`
	defb 000h,000h,000h,030h,000h,000h,000h,030h,000h,000h,000h,018h,000h,000h,000h,018h	; 5a74  ...0...0........
	defb 000h,000h,000h,00ch,000h,000h,000h,00ch,000h,000h,000h,00ch,000h,000h,000h,006h	; 5a84  ................
	defb 000h,000h,000h,006h,000h,000h,000h,006h,000h,000h,000h,003h,000h,000h,000h,003h	; 5a94  ................
	defb 000h,000h,000h,003h,000h,000h,000h,003h,000h,000h,000h,001h,000h,000h,000h,001h	; 5aa4  ................
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h	; 5ab4  ................
	defb 046h,046h,047h,047h,046h,046h,046h,047h,046h,046h,046h,047h,046h,046h,046h,047h	; 5ac4  FFGGFFFGFFFGFFFG
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 5ad4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ae4  ................
	defb 0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,000h,000h,000h,000h,000h,000h,000h,000h	; 5af4  ....UUUU........
	defb 0aah,02ah,0aah,02ah,055h,055h,055h,055h,000h,000h,000h,000h,07fh,0ffh,07fh,0ffh	; 5b04  .*.*UUUU........
	defb 055h,055h,055h,045h,06ah,08ah,06ah,0aah,000h,000h,000h,000h,0ffh,07fh,0ffh,07fh	; 5b14  UUUEj.j.........
	defb 055h,055h,045h,055h,0a2h,06ah,0aah,06ah,000h,000h,000h,000h,07fh,0ffh,07fh,0ffh	; 5b24  UUEU.j.j........
	defb 055h,051h,055h,055h,06ah,0aah,06ah,0aah,000h,000h,000h,000h,0ffh,07fh,0ffh,07fh	; 5b34  UQUUj.j.........
	defb 045h,055h,055h,055h,0aah,06ah,0aah,06ah,044h,011h,010h,0c4h,029h,08ah,0cah,095h	; 5b44  EUUU.j.jD...)...
	defb 047h,047h,047h,047h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5b54  GGGG............
	defb 07fh,0feh,0ffh,0feh,0afh,0feh,05fh,0feh,055h,054h,0aah,0aah,000h,000h,000h,000h	; 5b64  ......_.UT......
	defb 051h,054h,0aah,0aah,0aah,0aah,015h,054h,055h,054h,0aah,0aah,000h,000h,000h,000h	; 5b74  QT.....TUT......
	defb 0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b84  ....UUUU........
	defb 0aah,02ah,0aah,02ah,055h,055h,055h,055h,000h,000h,000h,000h,07fh,0ffh,07fh,0ffh	; 5b94  .*.*UUUU........
	defb 055h,055h,055h,045h,06ah,08ah,06ah,0aah,000h,000h,000h,000h,0ffh,07fh,0ffh,07fh	; 5ba4  UUUEj.j.........
	defb 055h,055h,045h,055h,0a2h,06ah,0aah,06ah,000h,000h,000h,000h,07fh,0ffh,07fh,0ffh	; 5bb4  UUEU.j.j........
	defb 055h,051h,055h,055h,06ah,0aah,06ah,0aah,000h,000h,000h,000h,0ffh,07fh,0ffh,07fh	; 5bc4  UQUUj.j.........
	defb 045h,055h,055h,055h,0aah,06ah,0aah,06ah,044h,011h,010h,0c4h,029h,08ah,0cah,095h	; 5bd4  EUUU.j.jD...)...
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5be4  ................
	defb 07fh,0feh,0ffh,0feh,0afh,0feh,05fh,0feh,055h,054h,0aah,0aah,000h,000h,000h,000h	; 5bf4  ......_.UT......
	defb 051h,054h,0aah,0aah,0aah,0aah,015h,054h,055h,054h,0aah,0aah,000h,000h,000h,000h	; 5c04  QT.....TUT......
	defb 0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c14  ....UUUU........
	defb 0aah,02ah,082h,0aah,055h,054h,025h,0feh,000h,001h,0d6h,000h,07fh,0e6h,0e0h,000h	; 5c24  .*..UT%.........
	defb 055h,01bh,000h,0a2h,06ah,04ch,003h,077h,000h,0a0h,005h,0feh,0fdh,0c0h,01fh,0dfh	; 5c34  U...jL.w........
	defb 052h,080h,02eh,0fbh,0abh,000h,0bfh,0ffh,005h,000h,07fh,0ffh,056h,000h,0ffh,0ffh	; 5c44  R...........V...
	defb 062h,001h,004h,000h,048h,003h,000h,011h,00ch,00fh,010h,040h,0d4h,01fh,000h,082h	; 5c54  b...H......@....
	defb 048h,05fh,040h,008h,098h,03fh,0c4h,008h,00ch,07fh,00ch,010h,058h,0ffh,000h,000h	; 5c64  H_@..?......X...
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,001h,001h,007h,001h,00dh,00dh	; 5c74  ................
	defb 07fh,0feh,0ffh,0feh,0afh,0feh,05fh,0feh,055h,054h,0aah,0aah,000h,000h,000h,000h	; 5c84  ......_.UT......
	defb 051h,054h,0aah,0aah,0aah,0aah,015h,054h,055h,054h,0aah,0aah,000h,000h,000h,000h	; 5c94  QT.....TUT......
	defb 0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ca4  ....UUUU........
	defb 055h,040h,0aah,02ah,0ffh,0a4h,015h,055h,000h,06bh,080h,000h,000h,007h,067h,0ffh	; 5cb4  U@.*...U.k....g.
	defb 045h,000h,0d9h,055h,0eeh,0c0h,032h,0aah,0ffh,0a0h,005h,000h,07bh,0f8h,003h,0bfh	; 5cc4  E..U..2.....{...
	defb 0dfh,074h,001h,055h,0ffh,0fdh,000h,0cah,0ffh,0feh,000h,0a0h,0ffh,0ffh,000h,06fh	; 5cd4  .t.U...........o
	defb 000h,020h,080h,045h,008h,000h,0c0h,012h,002h,008h,0f0h,030h,001h,000h,0f8h,02bh	; 5ce4  . .E.......0...+
	defb 010h,002h,0fah,011h,010h,023h,0fch,01ah,088h,030h,0feh,030h,000h,000h,0ffh,019h	; 5cf4  .....#...0.0....
	defb 007h,007h,007h,007h,007h,007h,007h,007h,001h,001h,007h,007h,00dh,00dh,001h,007h	; 5d04  ................
	defb 000h,0d5h,07ah,003h,0c0h,088h,071h,003h,0b8h,0e5h,07ah,003h,0f4h,0fah,071h,003h	; 5d14  ..z...q...z...q.
	defb 0f8h,0fdh,03ah,003h,0ech,0feh,071h,003h,0feh,0feh,06ah,003h,0feh,0ffh,051h,003h	; 5d24  ..:...q...j...Q.
	defb 0bdh,001h,06ah,003h,0deh,003h,021h,003h,0bch,007h,04ah,003h,0fch,00fh,041h,003h	; 5d34  ..j...!...J...A.
	defb 0feh,01fh,042h,003h,0deh,03fh,031h,003h,0ceh,07fh,002h,003h,0deh,07fh,039h,003h	; 5d44  ..B..?1.......9.
	defb 0fch,0b7h,050h,003h,0f8h,0e5h,07ah,003h,0fch,0efh,071h,003h,0f8h,05fh,07ah,003h	; 5d54  ..P...z...q.._z.
	defb 0f2h,0f7h,071h,003h,070h,06eh,05ah,003h,0e8h,0fdh,071h,003h,070h,05eh,06ah,003h	; 5d64  ..q.pnZ...q.p^j.
	defb 0f0h,0b5h,051h,003h,0e8h,02ah,042h,003h,0b0h,070h,011h,003h,0f0h,02ah,04ah,003h	; 5d74  ..Q..*B..p...*J.
	defb 0f2h,014h,041h,003h,0f8h,020h,03ah,003h,0f8h,084h,001h,003h,0dch,088h,078h,003h	; 5d84  ..A.. :.......x.
	defb 03dh,007h,007h,047h,03dh,03eh,007h,047h,03dh,006h,007h,047h,03dh,006h,007h,047h	; 5d94  =..G=>.G=..G=..G
	defb 0fdh,0c1h,0fdh,0ffh,0fdh,0beh,0fdh,0ceh,0efh,080h,0efh,09fh,067h,0ddh,0e7h,0dfh	; 5da4  ............g...
	defb 077h,0e3h,077h,0dfh,0f6h,0ebh,0f6h,0ffh,0ffh,0ebh,0feh,07dh,0bfh,0ebh,0beh,0fdh	; 5db4  w.w........}....
	defb 0bfh,0ebh,0bfh,0efh,0dfh,0ebh,0dfh,0e6h,0bdh,0ebh,0bdh,0efh,0fdh,0ebh,0fdh,0dfh	; 5dc4  ................
	defb 0feh,0ebh,0feh,0dfh,0dfh,0ebh,0feh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0ebh,0ffh,0ffh	; 5dd4  ................
	defb 000h,008h,000h,000h,0ffh,0e8h,0ffh,0feh,097h,0eah,0d0h,0beh,0a9h,04ah,0a9h,054h	; 5de4  .............J.T
	defb 000h,008h,000h,000h,055h,048h,055h,054h,0aah,0a2h,0aah,0aah,055h,054h,055h,054h	; 5df4  ....UHUT....UTUT
	defb 000h,00ch,000h,000h,000h,014h,000h,000h,000h,00ch,000h,000h,000h,014h,000h,000h	; 5e04  ................
	defb 000h,022h,000h,000h,000h,00ch,000h,000h,0ffh,0e3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e14  ."..............
	defb 03dh,005h,03dh,03dh,03dh,005h,03dh,03dh,007h,007h,007h,007h,047h,047h,047h,047h	; 5e24  =.===.==....GGGG
	defb 0fch,0c0h,0b4h,006h,0fch,0c0h,0f0h,006h,0eeh,0e0h,0d4h,006h,064h,0f1h,070h,006h	; 5e34  ............d.p.
	defb 076h,0f1h,0f4h,006h,0f6h,0f9h,0a8h,006h,0ffh,0fah,0e4h,006h,0beh,0fbh,0e8h,006h	; 5e44  v...............
	defb 0ffh,0fah,0d0h,006h,0ffh,0f5h,0c8h,00ch,0ffh,0f2h,090h,00ch,0ffh,0e1h,0a0h,00ch	; 5e54  ................
	defb 0ffh,0d4h,090h,018h,0ffh,02ah,020h,018h,0f8h,045h,040h,018h,002h,0aah,000h,030h	; 5e64  .....* ..E@....0
	defb 0d5h,045h,040h,030h,0ffh,00ah,000h,060h,0f8h,055h,000h,060h,002h,0aah,000h,0c0h	; 5e74  .E@0...`.U.`....
	defb 055h,050h,001h,0c0h,0aah,0a0h,003h,080h,055h,000h,007h,000h,000h,000h,00eh,000h	; 5e84  UP......U.......
	defb 000h,000h,01ch,000h,000h,000h,078h,000h,000h,001h,0e0h,000h,000h,00fh,080h,000h	; 5e94  ......x.........
	defb 000h,07eh,000h,000h,0ffh,0f0h,000h,000h,0ffh,080h,000h,000h,000h,000h,000h,000h	; 5ea4  .~..............
	defb 03dh,007h,007h,047h,005h,007h,007h,047h,007h,007h,047h,047h,047h,047h,047h,046h	; 5eb4  =..G...G..GGGGGF
	defb 000h,000h,000h,000h,0ffh,080h,000h,000h,0ffh,0f0h,000h,000h,000h,07eh,000h,000h	; 5ec4  .............~..
	defb 000h,00fh,080h,000h,000h,001h,0e0h,000h,000h,000h,078h,000h,000h,000h,01ch,000h	; 5ed4  ..........x.....
	defb 080h,000h,00eh,000h,0ffh,000h,007h,000h,0abh,0e0h,003h,080h,001h,07ch,001h,0c0h	; 5ee4  .............|..
	defb 0a0h,02fh,000h,0c0h,055h,005h,0c0h,060h,002h,0a0h,0a0h,060h,078h,014h,050h,030h	; 5ef4  ./..U..`...`x.P0
	defb 06fh,0c1h,028h,030h,055h,07ch,098h,018h,00ah,0aah,04ch,018h,0f0h,054h,0a4h,018h	; 5f04  o.(0U|....L..T..
	defb 05fh,002h,0cch,00ch,0abh,078h,0a6h,00ch,015h,056h,052h,00ch,060h,06bh,026h,006h	; 5f14  _....x...VR.`k&.
	defb 07fh,005h,093h,006h,055h,0f2h,0c1h,006h,00ah,0ach,04bh,006h,0e1h,056h,021h,006h	; 5f24  ....U.....K..V!.
	defb 07eh,00ah,0abh,006h,0abh,064h,041h,006h,055h,058h,08bh,006h,02ah,06eh,000h,006h	; 5f34  ~....dA.UX..*n..
	defb 047h,047h,047h,046h,007h,007h,047h,047h,007h,007h,007h,047h,007h,007h,007h,047h	; 5f44  GGGF..GG...G...G
	defb 080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h	; 5f54  ................
	defb 080h,000h,000h,000h,080h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 5f64  ................
	defb 0c0h,000h,000h,000h,0c0h,000h,000h,000h,060h,000h,000h,000h,060h,000h,000h,000h	; 5f74  ........`...`...
	defb 060h,000h,000h,000h,030h,000h,000h,000h,030h,000h,000h,000h,030h,000h,000h,000h	; 5f84  `...0...0...0...
	defb 018h,000h,000h,000h,018h,000h,000h,000h,00ch,000h,000h,000h,00ch,000h,000h,000h	; 5f94  ................
	defb 006h,000h,000h,000h,006h,000h,000h,000h,003h,000h,000h,000h,003h,000h,000h,000h	; 5fa4  ................
	defb 001h,080h,000h,000h,081h,080h,000h,000h,080h,0c0h,000h,000h,0c0h,0c0h,000h,000h	; 5fb4  ................
	defb 0c0h,060h,000h,000h,060h,060h,000h,000h,060h,030h,000h,000h,0b0h,030h,000h,000h	; 5fc4  .`..``..`0...0..
	defb 047h,046h,046h,046h,047h,046h,046h,046h,047h,046h,046h,046h,007h,047h,046h,046h	; 5fd4  GFFFGFFFGFFF.GFF
	defb 0b0h,018h,000h,000h,098h,01ch,000h,000h,0d8h,00eh,000h,000h,0cch,007h,000h,000h	; 5fe4  ................
	defb 0eah,003h,080h,000h,0e7h,001h,0c0h,000h,0f2h,080h,0e0h,000h,0f1h,0c0h,070h,000h	; 5ff4  ..............p.
	defb 0f8h,0a0h,038h,000h,0f8h,070h,01ch,000h,0fdh,028h,00eh,000h,0fch,01ch,007h,000h	; 6004  ..8..p...(......
	defb 0feh,08ah,003h,080h,0feh,047h,001h,0c0h,0ffh,023h,080h,0e0h,0ffh,011h,040h,070h	; 6014  .....G...#....@p
	defb 080h,080h,0e0h,038h,080h,084h,050h,01ch,0c0h,0c2h,038h,00eh,0c0h,0c9h,014h,007h	; 6024  ...8..P...8.....
	defb 0a0h,0ech,08eh,003h,0e0h,0e6h,045h,000h,0f0h,0f3h,023h,080h,0e0h,0f1h,091h,040h	; 6034  ......E...#....@
	defb 0f4h,0f8h,0c8h,0e0h,0fah,0f8h,044h,050h,0fch,0fdh,012h,03ch,0fch,0fch,099h,00fh	; 6044  ......DP...<....
	defb 0beh,0feh,04ch,083h,0bdh,0feh,026h,010h,0feh,0ffh,053h,028h,0ffh,0ffh,029h,095h	; 6054  ..L...&...S(..).
	defb 007h,047h,047h,046h,007h,007h,047h,047h,03dh,007h,007h,047h,03dh,007h,007h,007h	; 6064  .GGF..GG=..G=...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6074  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6084  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6094  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 60a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 60b4  ................
	defb 0c0h,000h,000h,000h,0f0h,000h,000h,000h,03ch,000h,000h,000h,00fh,000h,000h,000h	; 60c4  ........<.......
	defb 003h,0c0h,000h,000h,000h,0f0h,000h,000h,000h,03ch,000h,000h,000h,00fh,000h,000h	; 60d4  .........<......
	defb 0c0h,003h,0e0h,000h,0f0h,000h,0fch,000h,03ch,000h,01fh,0c0h,04fh,000h,003h,0ffh	; 60e4  ........<...O...
	defb 046h,046h,046h,046h,046h,046h,046h,046h,047h,046h,046h,046h,007h,047h,047h,047h	; 60f4  FFFFFFFFGFFF.GGG
	defb 0ffh,080h,094h,001h,0feh,082h,04ah,001h,0eeh,0c1h,025h,001h,066h,0e4h,050h,001h	; 6104  ......J...%.f.P.
	defb 077h,0f0h,009h,001h,0f6h,0f8h,012h,081h,0ffh,0fch,029h,080h,0bfh,0ffh,000h,080h	; 6114  w.........).....
	defb 0bfh,000h,0fdh,080h,0dfh,080h,0feh,0c0h,0bdh,0c0h,0feh,0c0h,0fdh,0c0h,0feh,040h	; 6124  ...............@
	defb 0feh,080h,0feh,0c0h,0deh,0d0h,0ffh,060h,0cfh,0fch,0ffh,060h,0dfh,0ffh,0ffh,0b0h	; 6134  .......`...`....
	defb 0fbh,0f7h,0cfh,0b0h,0fbh,07fh,0ffh,0d8h,0fbh,07fh,0ffh,0d8h,0f7h,03fh,0efh,0ech	; 6144  .............?..
	defb 0f7h,0bfh,0efh,0ech,07fh,0f7h,07fh,0f6h,07fh,0f7h,07fh,0f6h,07eh,0ffh,07bh,0fbh	; 6154  ............~.{.
	defb 0beh,0fdh,0bbh,0fbh,0afh,0fdh,0afh,0fdh,0bfh,06dh,0bfh,0fdh,0f7h,06fh,0f7h,0feh	; 6164  .........m...o..
	defb 0f6h,077h,0f7h,0feh,0ffh,077h,0ffh,0ffh,0dfh,0fbh,0dfh,0ffh,0dfh,0deh,0dfh,0ffh	; 6174  .w...w..........
	defb 03dh,007h,006h,047h,03dh,03dh,007h,007h,03dh,03dh,03dh,005h,03dh,03dh,03dh,005h	; 6184  =..G==..===.===.
	defb 0fdh,000h,094h,0cah,0fdh,080h,08ah,071h,0efh,080h,0d5h,02ch,067h,0c0h,0c2h,097h	; 6194  .......q...,g...
	defb 077h,0c0h,0e9h,00ah,0f6h,0e0h,0e4h,0b1h,0feh,0d0h,0f2h,02ch,0beh,0f8h,0f1h,017h	; 61a4  w..........,....
	defb 0bfh,0f0h,0f8h,08ah,0dfh,0f8h,0f8h,051h,0bdh,0fch,0fdh,02ch,0fdh,0fch,0feh,097h	; 61b4  .......Q...,....
	defb 0feh,0dah,0ffh,00ah,0deh,0fch,0ffh,0b1h,0cfh,0feh,0ffh,0dch,0dfh,0feh,0ffh,0ebh	; 61c4  ................
	defb 0fbh,0f7h,000h,0f5h,0fbh,07fh,080h,0fah,0fbh,07fh,040h,0fdh,0f7h,03fh,0e0h,0feh	; 61d4  ..........@..?..
	defb 0f7h,0bfh,0e0h,0ffh,07fh,0f7h,0f0h,0ffh,07fh,0f7h,0e0h,0ffh,07eh,0ffh,0f4h,0ffh	; 61e4  ............~...
	defb 0beh,0fdh,0beh,080h,0afh,0fdh,0afh,040h,0bfh,06dh,0bfh,0e0h,0f7h,06fh,0f7h,0f0h	; 61f4  .......@.m...o..
	defb 0f6h,077h,0f6h,0fdh,0ffh,077h,0ffh,0deh,0dfh,0fbh,0dfh,0cfh,0dfh,0deh,0dfh,0ffh	; 6204  .w...w..........
	defb 03dh,03dh,007h,007h,03dh,03dh,007h,007h,03dh,03dh,03dh,007h,03dh,03dh,03dh,03dh	; 6214  ==..==..===.====
	defb 083h,0c0h,000h,03fh,050h,0f0h,000h,000h,0a8h,03ch,000h,000h,015h,00fh,000h,000h	; 6224  ...?P....<......
	defb 08ah,083h,0e0h,000h,031h,010h,0bch,000h,0ach,0a8h,017h,0c0h,017h,015h,003h,07fh	; 6234  ....1...........
	defb 0cah,0cah,0a0h,02ah,071h,071h,054h,000h,02ch,0ach,0aah,000h,017h,017h,015h,055h	; 6244  ...*qqT.,......U
	defb 08ah,08ah,0a2h,02ah,031h,031h,03ch,015h,0ach,0ach,0abh,0c0h,017h,037h,015h,07fh	; 6254  ...*11<......7..
	defb 0cah,0cah,0e2h,0aah,0b1h,071h,01ch,015h,05ch,0ach,0abh,040h,0abh,017h,015h,07fh	; 6264  .....q..\..@....
	defb 011h,08ah,0a2h,051h,0cah,0b1h,03ch,02ah,0f1h,03ch,0abh,0c0h,0fch,0abh,015h,07fh	; 6274  ...Q..<*.<......
	defb 000h,035h,0e2h,0aah,000h,0cah,0bch,015h,000h,0f1h,017h,040h,000h,0fch,0aah,07fh	; 6284  .5.........@....
	defb 000h,0ffh,015h,055h,080h,0ffh,0e2h,06ah,0e0h,0ffh,0fch,015h,0dfh,0ffh,0ffh,0c0h	; 6294  ...U...j........
	defb 007h,007h,007h,047h,007h,007h,007h,007h,007h,007h,007h,007h,03dh,007h,007h,007h	; 62a4  ...G........=...
	defb 060h,034h,003h,027h,060h,069h,003h,03fh,060h,052h,007h,07fh,060h,006h,007h,073h	; 62b4  `4.'`i.?`R..`..s
	defb 060h,00bh,00fh,067h,060h,001h,00fh,0ffh,060h,008h,01fh,07ch,060h,000h,03fh,07fh	; 62c4  `..g`...`..|`.?.
	defb 060h,00fh,0ffh,07fh,030h,007h,0ffh,03fh,030h,007h,0ffh,07bh,030h,007h,0ffh,037h	; 62d4  `...0..?0..{0..7
	defb 018h,003h,0ffh,03bh,018h,003h,0ffh,03bh,018h,001h,0ffh,07fh,00ch,001h,0ffh,07fh	; 62e4  ...;...;........
	defb 00ch,000h,0ffh,0ffh,006h,000h,07fh,0feh,006h,000h,03fh,0feh,003h,000h,01fh,0fch	; 62f4  ..........?.....
	defb 003h,080h,007h,0fdh,001h,0c0h,000h,0f8h,000h,0e0h,000h,002h,000h,070h,000h,000h	; 6304  .............p..
	defb 000h,038h,000h,000h,000h,01eh,000h,000h,000h,007h,080h,000h,000h,001h,0f0h,000h	; 6314  .8..............
	defb 000h,000h,07eh,000h,000h,000h,00fh,0ffh,000h,000h,001h,0ffh,000h,000h,000h,000h	; 6324  ..~.............
	defb 047h,006h,007h,03dh,047h,007h,007h,03dh,047h,047h,007h,005h,046h,047h,047h,047h	; 6334  G..=G..=GG..FGGG
	defb 0c0h,05eh,003h,0bfh,0c0h,08eh,007h,07fh,0c0h,05eh,00fh,077h,0c0h,08eh,01fh,0e6h	; 6344  .^.......^.w....
	defb 0c0h,05ch,01fh,07fh,0c0h,08eh,03fh,07fh,0c0h,056h,07fh,0ffh,0c0h,08ah,07fh,0fdh	; 6354  .\....?..V......
	defb 0c0h,056h,080h,07fh,0c0h,084h,0c0h,0fbh,0c0h,052h,0e0h,0fdh,0c0h,082h,0f0h,07fh	; 6364  .V.......R......
	defb 0c0h,042h,0f8h,07fh,0c0h,08ch,0fch,03bh,0c0h,040h,0fch,073h,0c0h,09ch,0feh,03fh	; 6374  .B.....;.@.s...?
	defb 0c0h,00ah,0edh,03fh,0c0h,05eh,0a7h,01fh,0c0h,08eh,0f7h,03fh,0c0h,05eh,0fah,01fh	; 6384  ...?.^.....?.^..
	defb 0c0h,08eh,0efh,04fh,0c0h,05ah,076h,00eh,0c0h,08eh,0bfh,017h,0c0h,056h,07ah,00eh	; 6394  ...O.Zv......Vz.
	defb 0c0h,08ah,0adh,00fh,0c0h,042h,054h,017h,0c0h,088h,00eh,00dh,0c0h,052h,054h,00fh	; 63a4  .....BT......RT.
	defb 0c0h,082h,028h,04fh,0c0h,05ch,004h,01fh,0c0h,080h,021h,01fh,0c0h,01eh,011h,03bh	; 63b4  ..(O.\....!....;
	defb 047h,007h,007h,03dh,047h,007h,03eh,03dh,047h,007h,006h,03dh,047h,007h,006h,03dh	; 63c4  G..=G.>=G..=G..=
	defb 000h,000h,000h,000h,000h,000h,001h,0feh,000h,000h,00fh,0feh,000h,000h,07eh,000h	; 63d4  ..............~.
	defb 000h,001h,0f0h,000h,000h,007h,080h,000h,000h,01eh,000h,000h,000h,038h,000h,000h	; 63e4  .............8..
	defb 000h,070h,000h,000h,000h,0e0h,000h,07fh,001h,0c0h,003h,0eah,003h,080h,01fh,040h	; 63f4  .p.............@
	defb 003h,000h,07ah,002h,006h,001h,0d0h,055h,006h,002h,082h,0a0h,00ch,005h,014h,00fh	; 6404  ..z....U........
	defb 00ch,00ah,041h,0fbh,018h,00ch,09fh,055h,018h,019h,02ah,0a8h,018h,012h,095h,007h	; 6414  ..A....U..*.....
	defb 030h,019h,0a0h,07dh,030h,032h,08fh,06ah,030h,025h,035h,054h,060h,032h,06bh,003h	; 6424  0..}02.j0%5T`2k.
	defb 060h,064h,0d0h,07fh,060h,041h,0a7h,0d5h,060h,069h,01ah,0a8h,060h,042h,035h,043h	; 6434  `d..`A..`i..`B5C
	defb 060h,06ah,0a8h,03fh,060h,041h,013h,06ah,060h,068h,08dh,055h,060h,000h,03bh,02ah	; 6444  `j.?`A.j`h.U`.;*
	defb 046h,047h,047h,047h,047h,047h,007h,007h,047h,007h,007h,007h,047h,007h,007h,007h	; 6454  FGGGGG..G...G...
	defb 080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h	; 6464  ................
	defb 080h,000h,000h,000h,080h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 6474  ................
	defb 0c0h,000h,000h,000h,0c0h,000h,000h,000h,060h,000h,000h,000h,060h,000h,000h,000h	; 6484  ........`...`...
	defb 060h,000h,000h,000h,030h,000h,000h,000h,030h,000h,000h,000h,030h,000h,000h,000h	; 6494  `...0...0...0...
	defb 018h,000h,000h,000h,018h,000h,000h,000h,00ch,000h,000h,000h,00ch,000h,000h,000h	; 64a4  ................
	defb 006h,000h,000h,000h,006h,000h,000h,000h,003h,000h,000h,000h,003h,000h,000h,000h	; 64b4  ................
	defb 081h,080h,000h,000h,051h,080h,000h,000h,0a0h,0c0h,000h,000h,054h,0c0h,000h,000h	; 64c4  ....Q.......T...
	defb 0aah,060h,000h,000h,055h,060h,000h,000h,0aah,030h,000h,000h,055h,030h,000h,000h	; 64d4  .`..U`...0..U0..
	defb 047h,046h,046h,046h,047h,046h,046h,046h,047h,046h,046h,046h,004h,047h,046h,046h	; 64e4  GFFFGFFFGFFF.GFF
	defb 0aah,0a8h,000h,000h,051h,055h,000h,000h,0aah,0aah,080h,000h,055h,055h,040h,000h	; 64f4  ....QU......UU@.
	defb 0aah,0aah,0a0h,000h,055h,015h,040h,000h,0aah,0aah,0a8h,000h,055h,055h,054h,000h	; 6504  ....U.@.....UUT.
	defb 0aah,0aah,0a8h,000h,015h,051h,054h,000h,0aah,0aah,0aah,000h,054h,055h,054h,000h	; 6514  .....QT.....TUT.
	defb 0aah,0aah,08ah,000h,055h,055h,055h,040h,0aah,0a2h,0aah,060h,055h,055h,055h,010h	; 6524  ....UUU@...`UUU.
	defb 0aah,0aah,0aah,0a0h,051h,055h,055h,054h,0aah,0aah,0aah,0a8h,055h,055h,015h,055h	; 6534  ....QUUT....UU.U
	defb 0aah,0aah,0aah,0aah,055h,045h,055h,015h,0aah,0aah,0aah,0aah,055h,055h,051h,055h	; 6544  ....UEU.....UUQU
	defb 0aah,0aah,0aah,0a2h,045h,055h,055h,054h,0aah,0aah,0aah,0aah,055h,054h,055h,054h	; 6554  ....EUUT....UTUT
	defb 0aah,08ah,0aah,0aah,055h,055h,055h,014h,0aah,0aah,0a2h,0a8h,055h,055h,055h,054h	; 6564  ....UUU.....UUUT
	defb 004h,004h,004h,046h,004h,004h,004h,047h,004h,004h,004h,004h,004h,004h,004h,004h	; 6574  ...F...G........
	defb 0c0h,05eh,0aah,000h,0c0h,08eh,011h,003h,0c0h,05eh,0a7h,01dh,0c0h,08eh,05fh,02fh	; 6584  .^.......^...._/
	defb 0c0h,05ch,0bfh,01fh,0c0h,08eh,07fh,037h,0c0h,056h,07fh,07fh,0c0h,08ah,0ffh,07fh	; 6594  .\.....7.V......
	defb 0c0h,056h,080h,0bdh,0c0h,084h,0c0h,07bh,0c0h,052h,0e0h,03dh,0c0h,082h,0f0h,03fh	; 65a4  .V.....{.R.=...?
	defb 0c0h,042h,0f8h,07fh,0c0h,08ch,0fch,07bh,0c0h,040h,0feh,073h,0c0h,09ch,0feh,07bh	; 65b4  .B.....{.@.s...{
	defb 0c0h,00ah,0edh,03fh,0c0h,05eh,0a7h,01fh,0c0h,08eh,0f7h,03fh,0c0h,05eh,0fah,01fh	; 65c4  ...?.^.....?.^..
	defb 0c0h,08eh,0efh,04fh,0c0h,05ah,076h,00eh,0c0h,08eh,0bfh,017h,0c0h,056h,07ah,00eh	; 65d4  ...O.Zv......Vz.
	defb 0c0h,08ah,0adh,00fh,0c0h,042h,054h,017h,0c0h,088h,00eh,00dh,0c0h,052h,054h,00fh	; 65e4  .....BT......RT.
	defb 0c0h,082h,028h,04fh,0c0h,05ch,004h,01fh,0c0h,080h,021h,01fh,0c0h,01eh,011h,03bh	; 65f4  ..(O.\....!....;
	defb 047h,007h,007h,03dh,047h,007h,03eh,03dh,047h,007h,006h,03dh,047h,007h,006h,03dh	; 6604  G..=G.>=G..=G..=
	defb 0fdh,0c0h,07ah,003h,0feh,0e0h,071h,003h,0eeh,0f0h,07ah,003h,067h,0f8h,071h,003h	; 6614  ..z...q...z.g.q.
	defb 0feh,0f8h,03ah,003h,0feh,0fch,071h,003h,0ffh,0feh,06ah,003h,0bfh,0feh,051h,003h	; 6624  ..:...q...j...Q.
	defb 0feh,001h,06ah,003h,0dfh,003h,021h,003h,0bfh,007h,04ah,003h,0feh,00fh,041h,003h	; 6634  ..j...!...J...A.
	defb 0feh,01fh,042h,003h,0dch,03fh,031h,003h,0ceh,03fh,002h,003h,0fch,07fh,039h,003h	; 6644  ..B..?1..?....9.
	defb 0fch,0b7h,050h,003h,0f8h,0e5h,07ah,003h,0fch,0efh,071h,003h,0f8h,05fh,07ah,003h	; 6654  ..P...z...q.._z.
	defb 0f2h,0f7h,071h,003h,070h,06eh,05ah,003h,0e8h,0fdh,071h,003h,070h,05eh,06ah,003h	; 6664  ..q.pnZ...q.p^j.
	defb 0f0h,0b5h,051h,003h,0e8h,02ah,042h,003h,0b0h,070h,011h,003h,0f0h,02ah,04ah,003h	; 6674  ..Q..*B..p...*J.
	defb 0f2h,014h,041h,003h,0f8h,020h,03ah,003h,0f8h,084h,001h,003h,0dch,088h,078h,003h	; 6684  ..A.. :.......x.
	defb 03dh,007h,007h,047h,03dh,03eh,007h,047h,03dh,006h,007h,047h,03dh,006h,007h,047h	; 6694  =..G=>.G=..G=..G
	defb 02ah,0aah,0a8h,0aah,051h,055h,055h,055h,02ah,0a8h,0aah,0a8h,015h,055h,055h,055h	; 66a4  *...QUUU*....UUU
	defb 02ah,0aah,0aah,0aah,055h,015h,055h,055h,02ah,0aah,0aah,08ah,055h,055h,045h,055h	; 66b4  *...U.UU*...UUEU
	defb 00ah,0aah,0aah,0aah,055h,051h,055h,055h,0aah,0aah,0aah,0aah,054h,055h,055h,055h	; 66c4  ....UQUU....TUUU
	defb 02ah,0aah,08ah,028h,055h,055h,055h,055h,02ah,0a2h,0aah,0aah,015h,055h,055h,055h	; 66d4  *..(UUUU*....UUU
	defb 02ah,0aah,0aah,0aah,011h,055h,055h,055h,02ah,0aah,0aah,02ah,055h,055h,015h,055h	; 66e4  *....UUU*..*UU.U
	defb 00ah,0aah,0aah,0aah,015h,045h,055h,051h,02ah,0aah,0aah,0aah,015h,055h,051h,055h	; 66f4  .....EUQ*....UQU
	defb 0aah,0aah,0aah,0aah,045h,055h,055h,055h,02ah,0aah,0aah,0aah,055h,054h,055h,015h	; 6704  ....EUUU*...UTU.
	defb 02ah,08ah,0aah,0a8h,015h,055h,055h,055h,022h,022h,0a2h,00ah,004h,000h,040h,001h	; 6714  *....UUU""....@.
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 6724  ................
	defb 0aah,0aah,0a8h,0aah,051h,055h,055h,055h,0aah,0a8h,0aah,0a8h,055h,055h,055h,055h	; 6734  ....QUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,015h,055h,055h,0aah,0aah,0aah,08ah,055h,055h,045h,055h	; 6744  ....U.UU....UUEU
	defb 0aah,0aah,0aah,0aah,015h,051h,055h,055h,0aah,0aah,0aah,0aah,054h,055h,055h,055h	; 6754  .....QUU....TUUU
	defb 0aah,0aah,08ah,028h,055h,055h,055h,055h,0aah,0a2h,0aah,0aah,055h,055h,055h,055h	; 6764  ...(UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,051h,055h,055h,055h,0aah,0aah,0aah,02ah,055h,055h,015h,055h	; 6774  ....QUUU...*UU.U
	defb 0aah,0aah,0aah,0aah,055h,045h,055h,051h,0aah,0aah,0aah,0aah,055h,055h,051h,055h	; 6784  ....UEUQ....UUQU
	defb 0aah,0aah,0aah,0aah,045h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,054h,055h,015h	; 6794  ....EUUU....UTU.
	defb 0aah,08ah,0aah,0a8h,055h,055h,055h,055h,022h,022h,0a2h,00ah,004h,000h,040h,001h	; 67a4  ....UUUU""....@.
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 67b4  ................
	defb 02ah,0aah,0a8h,0aah,051h,055h,055h,055h,02ah,0a8h,0aah,0a8h,015h,055h,055h,055h	; 67c4  *...QUUU*....UUU
	defb 02ah,0aah,0aah,0aah,055h,015h,055h,055h,02ah,0aah,0aah,08ah,055h,055h,045h,055h	; 67d4  *...U.UU*...UUEU
	defb 00ah,0aah,0aah,0aah,055h,051h,055h,055h,0aah,0aah,0aah,0aah,054h,055h,055h,055h	; 67e4  ....UQUU....TUUU
	defb 02ah,0aah,08ah,028h,055h,055h,055h,055h,02ah,0a2h,0aah,0aah,015h,055h,055h,055h	; 67f4  *..(UUUU*....UUU
	defb 02ah,0aah,0aah,0aah,011h,055h,055h,055h,02ah,0aah,0aah,02ah,055h,055h,015h,055h	; 6804  *....UUU*..*UU.U
	defb 00ah,0aah,0aah,0aah,015h,045h,055h,051h,02ah,0aah,0aah,0aah,015h,055h,051h,055h	; 6814  .....EUQ*....UQU
	defb 02ah,0aah,0aah,0aah,045h,055h,055h,055h,02ah,0aah,0aah,0aah,055h,054h,055h,015h	; 6824  *...EUUU*...UTU.
	defb 0aah,08ah,0aah,0a8h,055h,055h,055h,055h,02ah,0aah,0aah,0aah,055h,055h,055h,055h	; 6834  ....UUUU*...UUUU
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 6844  ................
	defb 000h,000h,000h,01dh,000h,000h,007h,03eh,000h,000h,01eh,03ch,000h,000h,078h,05eh	; 6854  .......>...<..x^
	defb 000h,001h,0e0h,07dh,000h,007h,080h,07ah,000h,00eh,000h,0bdh,000h,01ch,000h,0eeh	; 6864  ...}...z........
	defb 000h,038h,001h,0dch,000h,070h,00dh,0beh,000h,0e0h,03bh,0ddh,001h,0c0h,053h,07ah	; 6874  .8...p....;...Sz
	defb 003h,080h,0a6h,0edh,007h,001h,057h,0dah,006h,002h,02eh,0bch,00ch,005h,09dh,07ah	; 6884  ......W........z
	defb 00ch,006h,0fah,0fdh,018h,00dh,0f5h,0f8h,018h,00eh,0efh,0eah,030h,01bh,0ffh,054h	; 6894  ............0..T
	defb 030h,01fh,0feh,0aah,060h,03dh,0f5h,055h,060h,03fh,0eah,088h,060h,05bh,055h,054h	; 68a4  0...`=.U`?..`[UT
	defb 0c0h,07eh,0aah,0a2h,0c0h,07dh,045h,054h,0c0h,0fah,0a8h,0aah,0c0h,0d4h,051h,010h	; 68b4  .~...}ET......Q.
	defb 0c0h,0fah,080h,002h,0c0h,0b4h,000h,048h,0c0h,06ah,02ah,080h,0c0h,0b1h,07fh,050h	; 68c4  .......H.j*....P
	defb 046h,047h,047h,006h,047h,047h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h	; 68d4  FGG.GG..G...G...
	defb 0c0h,0e3h,0ffh,0e4h,0c0h,06fh,0bfh,078h,0c0h,057h,0fah,0aah,0c0h,03fh,0c5h,075h	; 68e4  .....o.x.W...?.u
	defb 0c0h,03eh,09bh,0fah,0c0h,05fh,06eh,0adh,0c0h,07dh,0fdh,07ah,0c0h,0b7h,0d6h,0d5h	; 68f4  .>..._n..}.z....
	defb 0c0h,0fdh,0edh,0a0h,0c0h,07fh,0dfh,040h,0c0h,0bfh,08ah,000h,0c0h,07dh,054h,005h	; 6904  .......@.....}T.
	defb 0c0h,0b8h,0a0h,00bh,0c0h,055h,040h,054h,0c0h,02ah,002h,0b8h,0c0h,040h,02fh,06ah	; 6914  .....U@T.*...@/j
	defb 0c0h,010h,05ah,0bdh,0c0h,001h,0b5h,0f8h,0c0h,007h,0efh,0eah,0c0h,01fh,0ffh,054h	; 6924  ..Z............T
	defb 0c0h,03ah,0beh,0aah,0c0h,075h,075h,055h,0c0h,06bh,0eah,088h,0c0h,0ffh,055h,054h	; 6934  .:...uuU.k....UT
	defb 0c0h,0b6h,0aah,0a2h,0c0h,0fdh,045h,054h,0c0h,0fah,0a8h,0aah,0c0h,0d4h,051h,010h	; 6944  ......ET......Q.
	defb 0c0h,0fah,080h,002h,0c0h,0b4h,000h,048h,0c0h,06ah,02ah,080h,0c0h,0b0h,055h,050h	; 6954  .......H.j*...UP
	defb 047h,006h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h	; 6964  G...G...G...G...
	defb 000h,021h,010h,0a8h,015h,014h,085h,054h,002h,0a9h,028h,0a9h,024h,057h,0c5h,076h	; 6974  .!.....T..(.$W.v
	defb 08ah,0abh,04bh,0dah,005h,017h,095h,07fh,0a2h,0aeh,083h,0dbh,045h,057h,057h,0b5h	; 6984  ..K.........EWW.
	defb 08ah,0aeh,08bh,05bh,041h,05dh,096h,0b7h,082h,0beh,08fh,0ebh,045h,05dh,017h,077h	; 6994  ...[A]......E].w
	defb 088h,0bbh,00eh,0d7h,045h,07eh,01bh,067h,08ah,0edh,02eh,0edh,015h,05eh,017h,0dfh	; 69a4  ....E~.g.....^..
	defb 002h,0eeh,02fh,0efh,055h,0dch,046h,0bfh,02bh,0ach,02bh,0feh,056h,0dch,097h,07ah	; 69b4  ../.U.F.+.+.V..z
	defb 0bfh,0b8h,023h,0fch,0f7h,0f8h,017h,0dbh,05ah,0e0h,00bh,067h,0b1h,080h,001h,081h	; 69c4  ..#.....Z..g....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 69e4  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,047h,047h,047h,047h	; 69f4  ............GGGG
	defb 060h,0c2h,0bfh,0a5h,060h,04dh,0fbh,0eah,060h,017h,0e6h,0d0h,060h,03fh,06fh,0a9h	; 6a04  `...`M..`...`?o.
	defb 060h,05fh,0ddh,006h,060h,07dh,0fah,08dh,060h,03ah,0b5h,00eh,060h,02dh,0e8h,014h	; 6a14  `_..`}..`:..`-..
	defb 060h,01fh,054h,03eh,030h,017h,088h,05dh,030h,00dh,040h,0feh,030h,00ah,0a3h,07dh	; 6a24  `.T>0..]0.@.0..}
	defb 018h,005h,00dh,0dah,018h,002h,01fh,0bdh,018h,000h,06fh,0dah,00ch,000h,0bbh,075h	; 6a34  ..........o....u
	defb 00ch,000h,0fch,0eah,006h,000h,079h,0f5h,006h,000h,07bh,0aah,003h,000h,02fh,0c4h	; 6a44  ......y...{.../.
	defb 003h,080h,01bh,0a8h,001h,0c0h,007h,010h,000h,0e0h,000h,0a9h,000h,070h,000h,000h	; 6a54  .............p..
	defb 000h,038h,000h,000h,000h,01eh,000h,000h,000h,007h,080h,000h,000h,001h,0f0h,000h	; 6a64  .8..............
	defb 000h,000h,07eh,000h,000h,000h,00fh,0ffh,000h,000h,001h,0ffh,000h,000h,000h,000h	; 6a74  ..~.............
	defb 047h,006h,006h,006h,047h,006h,006h,006h,047h,047h,006h,006h,046h,047h,047h,047h	; 6a84  G...G...GG..FGGG
	defb 000h,021h,010h,000h,015h,014h,082h,020h,002h,0a9h,025h,050h,024h,057h,0c7h,0eah	; 6a94  .!..... ..%P$W..
	defb 08ah,0abh,04bh,0b4h,005h,017h,085h,062h,0a2h,0aeh,083h,0f5h,045h,057h,017h,0e8h	; 6aa4  ..K....b....EW..
	defb 08ah,0aeh,08fh,0f4h,041h,05ch,01eh,0a2h,082h,0beh,017h,0f4h,045h,05dh,03fh,07ah	; 6ab4  ....A\......E]?z
	defb 088h,0bah,05eh,0d4h,045h,07eh,03bh,078h,08ah,0ech,05eh,0f4h,015h,058h,0bfh,0e8h	; 6ac4  ..^.E~;x..^..X..
	defb 002h,0e8h,0fbh,0f2h,055h,0d4h,0feh,0a8h,02bh,0a9h,05bh,0f0h,056h,0d1h,0f7h,068h	; 6ad4  ....U...+.[.V..h
	defb 0bfh,0a9h,0fbh,0d0h,0f7h,0d2h,0e7h,0a1h,05eh,0a3h,0d7h,010h,0bfh,043h,0a7h,0a1h	; 6ae4  ........^....C..
	defb 000h,029h,0cfh,040h,000h,001h,0edh,0a1h,000h,000h,0dfh,041h,000h,000h,036h,088h	; 6af4  .).@.......A..6.
	defb 000h,000h,00dh,001h,000h,000h,002h,001h,000h,000h,000h,081h,0ffh,000h,000h,034h	; 6b04  ...............4
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,047h,006h,006h,006h	; 6b14  ............G...
	defb 0aah,0aah,0aah,0aah,015h,055h,055h,055h,02ah,02ah,0aah,0a2h,005h,051h,054h,055h	; 6b24  .....UUU**...QTU
	defb 000h,0aah,0aah,0aah,001h,055h,015h,055h,000h,02ah,0aah,0aah,000h,005h,055h,055h	; 6b34  .....U.U.*....UU
	defb 004h,000h,0aah,0a2h,00ah,080h,051h,055h,01fh,050h,00ah,0aah,02bh,0eah,015h,055h	; 6b44  ......QU.P..+..U
	defb 016h,075h,00ah,0aah,03ch,0dah,005h,055h,05ah,0f5h,00ah,08ah,075h,0fah,001h,055h	; 6b54  .u..<..UZ...u..U
	defb 0bbh,0b4h,000h,0a8h,077h,07ah,008h,055h,0f7h,0f4h,014h,02ah,0ebh,0e0h,00ah,015h	; 6b64  ....wz.U...*....
	defb 0e6h,0d4h,014h,00ah,06fh,0e8h,02ah,014h,0ddh,0d0h,03dh,00ah,06fh,0a4h,05eh,005h	; 6b74  ....o.*...=.o.^.
	defb 0ffh,0d0h,03dh,002h,0dbh,0a0h,05ah,005h,0f7h,040h,0bch,002h,0fah,020h,076h,001h	; 6b84  ..=...Z..@... v.
	defb 0b7h,040h,0edh,000h,0eeh,081h,056h,001h,07dh,040h,0ech,000h,0eeh,081h,0dah,000h	; 6b94  .@....V.}@......
	defb 004h,004h,004h,004h,006h,006h,004h,004h,006h,006h,006h,004h,006h,006h,006h,004h	; 6ba4  ................
	defb 000h,0aah,0aah,0aah,040h,015h,055h,055h,0a8h,002h,0aah,0a8h,0f4h,014h,051h,055h	; 6bb4  ....@.UU......QU
	defb 062h,002h,0aah,0aah,0f4h,001h,055h,055h,068h,000h,0aah,08ah,0d2h,001h,055h,055h	; 6bc4  b.....UUh.....UU
	defb 0e8h,000h,0a2h,0aah,0c0h,020h,055h,055h,0a0h,050h,0aah,0aah,000h,0a8h,055h,055h	; 6bd4  ..... UU.P....UU
	defb 0a0h,0d0h,00ah,028h,041h,06ah,015h,055h,080h,0d5h,002h,0aah,041h,07ah,001h,055h	; 6be4  ...(Aj.U....Az.U
	defb 082h,0ddh,000h,0aah,001h,0eeh,080h,055h,083h,0ddh,000h,0a2h,007h,09eh,0a0h,015h	; 6bf4  .......U........
	defb 005h,057h,050h,02ah,003h,08dh,0a0h,015h,005h,03bh,054h,00ah,00bh,0beh,088h,005h	; 6c04  .WP*.....;T.....
	defb 007h,0edh,054h,008h,00bh,07ah,0a0h,005h,016h,0b5h,050h,002h,00fh,06ah,080h,001h	; 6c14  ..T..z....P..j..
	defb 01eh,0d5h,000h,000h,05dh,0eah,080h,001h,01eh,0d4h,000h,000h,02dh,0aah,000h,000h	; 6c24  ....].......-...
	defb 006h,004h,004h,004h,006h,006h,004h,004h,006h,006h,006h,004h,006h,006h,006h,004h	; 6c34  ................
	defb 01eh,0d0h,000h,0a0h,02dh,0a0h,005h,050h,03bh,050h,00ah,0a0h,02fh,0a0h,01fh,040h	; 6c44  ....-..P;P../..@
	defb 01dh,040h,06dh,0a8h,016h,0a0h,0bfh,050h,00dh,001h,0ebh,0a0h,00ah,082h,0d7h,0d4h	; 6c54  .@m....P........
	defb 005h,007h,0beh,0e8h,002h,007h,0f7h,0d0h,001h,00bh,0ffh,0e8h,000h,0dfh,0dch,0f4h	; 6c64  ................
	defb 000h,01fh,0beh,0e8h,000h,02dh,055h,0b4h,000h,03ah,0bbh,0e8h,000h,055h,075h,0d0h	; 6c74  .....-U..:...Uu.
	defb 000h,07bh,0ebh,0e8h,000h,06bh,0deh,0d4h,000h,0d7h,07bh,0a8h,000h,0aeh,0ffh,054h	; 6c84  .{...k....{....T
	defb 001h,04fh,0bah,0a8h,000h,09fh,075h,040h,001h,01dh,0eah,0a0h,000h,0bfh,0d5h,000h	; 6c94  .O....u@........
	defb 000h,036h,0aah,080h,000h,07dh,044h,004h,080h,0fah,0a8h,02ah,080h,0d4h,040h,014h	; 6ca4  .6...}D....*..@.
	defb 080h,0fah,080h,0a8h,080h,0b4h,005h,07ch,080h,06ah,02bh,0fah,080h,0b0h,05fh,0d4h	; 6cb4  .......|.j+..._.
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,047h,006h,006h,006h	; 6cc4  ............G...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ce4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d14  ................
	defb 000h,000h,000h,003h,000h,000h,000h,00fh,000h,000h,000h,03ch,000h,000h,000h,0f0h	; 6d24  ...........<....
	defb 08ah,08ah,00ah,000h,055h,055h,055h,051h,0a8h,0a8h,0a8h,0aah,055h,055h,055h,055h	; 6d34  ....UUUQ....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,08ah,08ah,08ah,08ah,055h,055h,055h,055h	; 6d44  ....UUUU....UUUU
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,047h,004h,004h,004h,004h	; 6d54  FFFFFFFFFFFG....
	defb 000h,000h,018h,002h,000h,000h,038h,001h,000h,000h,070h,00ah,000h,000h,0e0h,015h	; 6d64  ......8...p.....
	defb 000h,001h,0c0h,00ah,000h,003h,080h,015h,000h,007h,000h,02ah,000h,00eh,000h,055h	; 6d74  ...........*...U
	defb 000h,01ch,000h,0aah,000h,038h,000h,045h,000h,070h,002h,0aah,000h,0e0h,005h,055h	; 6d84  .....8.E.p.....U
	defb 001h,0c0h,00ah,0aah,003h,080h,005h,055h,007h,000h,00ah,0aah,00eh,000h,015h,055h	; 6d94  .......U.......U
	defb 01ch,000h,02ah,0aah,038h,000h,005h,045h,070h,000h,02ah,0aah,0e0h,000h,055h,055h	; 6da4  ..*.8..Ep.*...UU
	defb 0c0h,002h,0aah,0aah,000h,005h,055h,055h,000h,02ah,0aah,0aah,000h,055h,055h,055h	; 6db4  ......UU.*...UUU
	defb 002h,0aah,0aah,0aah,015h,045h,045h,045h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6dc4  .....EEE....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6dd4  ....UUUU....UUUU
	defb 046h,047h,047h,004h,047h,047h,004h,004h,047h,004h,004h,004h,004h,004h,004h,004h	; 6de4  FGG.GG..G.......
	defb 080h,0e3h,0feh,000h,080h,06fh,0bch,000h,080h,057h,0fah,002h,080h,03fh,0c5h,005h	; 6df4  .....o...W...?..
	defb 080h,03eh,098h,002h,080h,05fh,064h,005h,000h,07dh,0eah,00ah,000h,0b6h,0d4h,015h	; 6e04  .>..._d..}......
	defb 000h,0fdh,0e8h,00ah,000h,0ffh,054h,005h,000h,06ah,0a0h,02ah,000h,045h,040h,015h	; 6e14  ......T..j.*.E@.
	defb 000h,028h,080h,02ah,000h,014h,000h,055h,000h,000h,000h,02ah,000h,009h,000h,055h	; 6e24  .(.*...U...*...U
	defb 000h,000h,002h,0aah,000h,000h,005h,045h,000h,000h,0aah,0aah,000h,005h,055h,055h	; 6e34  .......E......UU
	defb 000h,002h,0aah,0aah,000h,015h,055h,055h,000h,02ah,0aah,0aah,000h,055h,055h,055h	; 6e44  ......UU.*...UUU
	defb 000h,0aah,0aah,0aah,005h,045h,045h,045h,00ah,0aah,0aah,0aah,015h,055h,055h,055h	; 6e54  .....EEE.....UUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6e64  ....UUUU....UUUU
	defb 047h,006h,006h,004h,046h,006h,006h,004h,046h,004h,004h,004h,004h,004h,004h,004h	; 6e74  G...F...F.......
	defb 027h,0ffh,0c7h,003h,01eh,0fdh,0f3h,001h,055h,05fh,0e9h,005h,0aeh,0a3h,0fch,003h	; 6e84  '.......U_......
	defb 05fh,0d9h,07ch,009h,0b5h,076h,0fah,005h,01eh,0bfh,0beh,009h,08bh,06bh,0edh,001h	; 6e94  _.|..v.......k..
	defb 041h,0b5h,0beh,001h,000h,02fh,0feh,001h,000h,011h,0d5h,001h,028h,002h,0a2h,013h	; 6ea4  A..../......(...
	defb 0bdh,041h,015h,001h,03fh,0e0h,0aah,00bh,01fh,0fch,004h,003h,056h,0ffh,001h,007h	; 6eb4  .A..?.......V...
	defb 0bdh,07bh,0c7h,003h,01fh,0adh,0e3h,007h,057h,0f7h,0f9h,013h,02ah,0ffh,0fdh,001h	; 6ec4  .{......W...*...
	defb 055h,07dh,05dh,001h,0aah,0aeh,0ach,005h,011h,057h,0d6h,001h,02ah,0aah,0feh,001h	; 6ed4  U}]......W..*...
	defb 045h,055h,06ch,003h,02ah,0a2h,0beh,009h,055h,015h,05eh,003h,008h,08ah,02bh,003h	; 6ee4  EUl.*...U.^...+.
	defb 040h,001h,05eh,001h,012h,000h,02ch,003h,001h,054h,054h,011h,00ah,0aah,009h,003h	; 6ef4  @.^...,..TT.....
	defb 006h,006h,006h,03dh,006h,006h,006h,03dh,006h,006h,006h,03dh,006h,006h,006h,03dh	; 6f04  ...=...=...=...=
	defb 080h,0e2h,0bfh,0a5h,080h,0cdh,0fbh,0eah,020h,097h,0e6h,0d0h,000h,03fh,06fh,0a9h	; 6f14  ........ ....?o.
	defb 010h,05fh,0ddh,006h,0a0h,07dh,0fah,08dh,010h,0bah,0b5h,00eh,080h,0adh,0e8h,014h	; 6f24  ._...}..........
	defb 080h,07fh,054h,03eh,048h,037h,088h,05dh,080h,07dh,040h,0feh,080h,07ah,0a3h,07dh	; 6f34  ..T>H7.].}@..z.}
	defb 040h,0b5h,00dh,0dah,082h,072h,01fh,0bdh,0a0h,0ach,06fh,0dah,0c0h,050h,0bbh,075h	; 6f44  @....r....o..P.u
	defb 000h,001h,0fch,0eah,0ffh,0fch,0f9h,0f5h,097h,0feh,0fbh,0aah,0a9h,052h,0afh,0c4h	; 6f54  .............R..
	defb 000h,000h,0dbh,0a8h,055h,054h,0ffh,010h,0aah,0aah,0dbh,0a9h,055h,054h,076h,040h	; 6f64  ....UT......UTv@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f84  ................
	defb 03dh,006h,006h,006h,03dh,006h,006h,006h,007h,007h,006h,006h,047h,047h,047h,047h	; 6f94  =...=.......GGGG
	defb 080h,0a3h,0ffh,0e4h,080h,06fh,0bfh,078h,020h,057h,0fah,0aah,000h,0bfh,0c5h,075h	; 6fa4  .....o.x W.....u
	defb 010h,03eh,09bh,0fah,0a0h,05fh,06eh,0adh,090h,07dh,0fdh,07ah,080h,0b7h,0d6h,0d5h	; 6fb4  .>..._n..}.z....
	defb 0c0h,07dh,0adh,0fah,080h,07fh,0ffh,0d0h,0c0h,0abh,0deh,0aah,0c8h,045h,075h,014h	; 6fc4  .}...........Eu.
	defb 080h,0a8h,0aah,0a1h,090h,055h,040h,004h,080h,002h,000h,098h,080h,040h,007h,06ah	; 6fd4  .....U@......@.j
	defb 0c0h,018h,05ah,0bdh,0c0h,035h,0b5h,0f8h,0c8h,05fh,0efh,0eah,080h,07fh,0ffh,054h	; 6fe4  ..Z..5..._.....T
	defb 080h,0bah,0beh,0aah,0a0h,035h,075h,055h,080h,06bh,0eah,088h,080h,07fh,055h,054h	; 6ff4  .....5uU.k....UT
	defb 080h,036h,0aah,0a2h,090h,07dh,045h,054h,0c0h,07ah,0a8h,0aah,0c0h,0d4h,051h,010h	; 7004  .6...}ET.z....Q.
	defb 080h,07ah,080h,002h,080h,0b4h,000h,048h,020h,06ah,02ah,080h,000h,0b0h,055h,050h	; 7014  .z.....H j*...UP
	defb 03dh,006h,006h,006h,03dh,006h,006h,006h,03dh,006h,006h,006h,03dh,006h,006h,006h	; 7024  =...=...=...=...
	defb 027h,0ffh,0c7h,003h,01eh,0fdh,0f6h,003h,055h,05fh,0eah,003h,0aeh,0a3h,0fch,003h	; 7034  '.......U_......
	defb 05fh,0d9h,07ch,003h,0b5h,076h,0fah,003h,05eh,0bfh,0beh,003h,0abh,06bh,0edh,003h	; 7044  _.|..v..^....k..
	defb 05fh,0b5h,0bfh,003h,00bh,0ffh,0feh,003h,055h,07bh,0d5h,003h,028h,0aeh,0a2h,003h	; 7054  _.......U{..(...
	defb 085h,055h,015h,003h,020h,002h,0aah,003h,019h,000h,040h,003h,056h,0e0h,002h,003h	; 7064  .U.. .....@.V...
	defb 0bdh,05ah,018h,003h,01fh,0adh,0ach,003h,057h,0f7h,0fah,003h,02ah,0ffh,0feh,003h	; 7074  .Z......W...*...
	defb 055h,07dh,05dh,003h,0aah,0aeh,0afh,003h,011h,057h,0d6h,003h,02ah,0aah,0ffh,003h	; 7084  U}]......W..*...
	defb 045h,055h,06dh,003h,02ah,0a2h,0bfh,003h,055h,015h,05fh,003h,008h,08ah,02bh,003h	; 7094  EUm.*...U._...+.
	defb 040h,001h,05fh,003h,012h,000h,02dh,003h,001h,054h,056h,003h,00ah,0aah,00dh,003h	; 70a4  @._...-..TV.....
	defb 006h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h,047h	; 70b4  ...G...G...G...G
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,054h,0aah,0aah,0aah,0aah,015h,055h,051h,055h	; 70c4  ....UUUT.....UQU
	defb 0a8h,0aah,02ah,0aah,055h,055h,055h,054h,0aah,0aah,0aah,0a2h,055h,055h,055h,054h	; 70d4  ..*.UUUT....UUUT
	defb 0aah,08ah,0aah,0a8h,055h,055h,055h,054h,08ah,0aah,0a2h,0a8h,055h,055h,055h,050h	; 70e4  ....UUUT....UUUP
	defb 0aah,0a8h,0aah,0aah,054h,055h,055h,054h,0aah,0aah,0aah,088h,055h,055h,055h,054h	; 70f4  ....TUUT....UUUT
	defb 0aah,0aah,0aah,0a8h,055h,055h,045h,054h,0aah,0aah,0aah,0aah,014h,051h,055h,054h	; 7104  ....UUET.....QUT
	defb 0aah,0aah,0aah,02ah,055h,055h,055h,055h,0aah,0aah,08ah,0aah,055h,055h,055h,050h	; 7114  ...*UUUU....UUUP
	defb 0aah,0a2h,0aah,0aah,051h,055h,055h,054h,0aah,0aah,0a8h,0aah,055h,055h,055h,054h	; 7124  ....QUUT....UUUT
	defb 0aah,0aah,0aah,0a8h,015h,055h,015h,054h,0aah,0aah,0aah,08ah,055h,015h,055h,054h	; 7134  .....U.T....U.UT
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 7144  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7154  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7164  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7174  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7184  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7194  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71c4  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 71d4  FFFFFFFFFFFFFFFF
	defb 0fdh,0feh,0fdh,0ffh,0fdh,0cfh,0fdh,0ceh,0efh,09fh,0efh,09fh,067h,0ddh,067h,0dfh	; 71e4  ............g.g.
	defb 077h,0ddh,077h,0dfh,0f6h,0fbh,0f6h,0ffh,0feh,07bh,0feh,07dh,0beh,0ffh,0beh,0fdh	; 71f4  w.w......{.}....
	defb 0bfh,0efh,0bfh,0efh,0dfh,0e7h,0dfh,0e6h,0bdh,0efh,0bdh,0efh,0fdh,0dfh,0fdh,0dfh	; 7204  ................
	defb 0feh,0ddh,0feh,0dfh,0deh,0ffh,0deh,0ffh,0cfh,0f6h,0cfh,0f7h,0dfh,0e6h,0dfh,0f6h	; 7214  ................
	defb 0fbh,0f7h,0fbh,0f6h,0fbh,07fh,0fbh,07ch,0fbh,07fh,0fbh,07eh,0f7h,03fh,0f7h,03fh	; 7224  .......|...~.?.?
	defb 0f7h,0bfh,0f7h,0bfh,07fh,0f7h,07fh,0f7h,07fh,0f7h,07fh,0f7h,07eh,0ffh,07eh,0ffh	; 7234  ............~.~.
	defb 0beh,0fdh,0beh,0fdh,0afh,0fdh,0afh,0fdh,0bfh,06dh,0bfh,06dh,0f7h,06fh,0f7h,06fh	; 7244  .........m.m.o.o
	defb 0f6h,077h,0f6h,077h,0ffh,077h,0ffh,077h,0dfh,0fbh,0dfh,0fbh,0dfh,0deh,0dfh,0dfh	; 7254  .w.w.w.w........
	defb 03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh	; 7264  ================
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7274  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,0f0h,00fh,0f0h,00fh,0f0h,00fh,0f0h	; 7284  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,00ch,0ffh	; 7294  ................
	defb 000h,007h,01ch,0c0h,000h,007h,0bch,0c0h,000h,006h,0ech,0f8h,000h,006h,04ch,0c0h	; 72a4  ..............L.
	defb 000h,006h,00ch,0c0h,000h,006h,00ch,0c0h,000h,006h,00ch,0ffh,000h,000h,000h,000h	; 72b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,0f0h,00fh,0f0h,00fh,0f0h,00fh,0f0h	; 72c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72e4  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 72f4  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7304  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,0f0h,00fh,0f0h,00fh,0f0h,00fh,0f0h	; 7314  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0c7h,0e0h,000h	; 7324  ............?...
	defb 006h,00ch,030h,000h,006h,00ch,030h,000h,006h,00ch,030h,000h,006h,00fh,0f0h,000h	; 7334  ..0...0...0.....
	defb 006h,00ch,030h,000h,006h,00ch,030h,000h,006h,00ch,030h,000h,000h,000h,000h,000h	; 7344  ..0...0...0.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,0f0h,00fh,0f0h,00fh,0f0h,00fh,0f0h	; 7354  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7364  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7374  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 7384  FFFFFFFFFFFFFFFF
	defb 027h,0ffh,0c3h,0feh,01eh,0fdh,0f1h,0feh,055h,05fh,0e8h,0fdh,0aeh,0a3h,0fch,0fdh	; 7394  '.......U_......
	defb 05fh,0d9h,07ch,0fbh,0b5h,076h,0fah,0fah,05eh,0bfh,0beh,076h,0abh,06bh,0edh,074h	; 73a4  _.|..v..^..v.k.t
	defb 05fh,0b5h,0beh,075h,00bh,0ffh,0feh,069h,001h,07bh,055h,06ah,080h,02eh,022h,04ah	; 73b4  _..u...i.{Uj.."J
	defb 0e0h,000h,010h,054h,03ch,000h,001h,054h,019h,080h,040h,0a8h,056h,0e0h,000h,0a8h	; 73c4  ...T<..T..@.V...
	defb 0bdh,05ah,000h,050h,01fh,0adh,06ch,050h,057h,0f6h,0dbh,040h,02ah,0ffh,0feh,0a0h	; 73d4  .Z.P..lPW..@*...
	defb 055h,07dh,0feh,0a0h,0aah,0aeh,0feh,080h,011h,057h,0fdh,000h,02ah,0aah,0bdh,040h	; 73e4  U}.......W..*..@
	defb 045h,055h,051h,000h,02ah,0a2h,0a5h,000h,055h,015h,051h,001h,008h,08ah,021h,001h	; 73f4  EUQ.*...U.Q...!.
	defb 040h,001h,001h,001h,012h,000h,005h,001h,001h,054h,001h,001h,00ah,0aah,008h,001h	; 7404  @........T......
	defb 006h,006h,006h,007h,006h,006h,006h,007h,006h,006h,006h,006h,006h,006h,006h,047h	; 7414  ...............G
	defb 000h,07fh,0c7h,001h,040h,03dh,0f6h,001h,0a0h,05fh,0eah,001h,040h,0a3h,0fch,001h	; 7424  ....@=..._..@...
	defb 0a0h,019h,07ch,001h,050h,026h,0fah,001h,0a8h,057h,0beh,000h,050h,02bh,06dh,000h	; 7434  ..|.P&...W..P+m.
	defb 0a0h,017h,0bfh,000h,054h,02ah,0ffh,000h,0a8h,005h,056h,000h,054h,002h,0a2h,000h	; 7444  ....T*....V.T...
	defb 0aah,001h,014h,000h,054h,000h,028h,000h,0aah,000h,000h,000h,055h,000h,090h,000h	; 7454  ....T.(.....U...
	defb 0a2h,0a0h,000h,000h,055h,055h,000h,000h,0aah,0aah,0a0h,000h,055h,055h,040h,000h	; 7464  ....UU......UU@.
	defb 0aah,0aah,0aah,000h,055h,055h,055h,010h,0aah,0aah,02ah,0aah,055h,055h,055h,055h	; 7474  ....UUU...*.UUUU
	defb 0a2h,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0a2h,0aah,0aah,055h,055h,055h,051h	; 7484  ....UUUU....UUUQ
	defb 0aah,0aah,0a2h,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7494  ....UUUU....UUUU
	defb 004h,006h,006h,047h,004h,006h,006h,046h,004h,004h,004h,004h,004h,004h,004h,004h	; 74a4  ...G...F........
	defb 0aah,0aah,0aah,0a8h,051h,055h,055h,050h,0aah,0a8h,0a8h,0a0h,055h,055h,055h,050h	; 74b4  ....QUUP....UUUP
	defb 0aah,0aah,0aah,0a0h,055h,015h,015h,040h,0aah,0aah,0aah,0a0h,055h,055h,055h,040h	; 74c4  ....U..@....UUU@
	defb 0aah,0aah,0aah,008h,015h,051h,051h,034h,0aah,0aah,0a0h,058h,054h,055h,050h,0bch	; 74d4  .....QQ4...XTUP.
	defb 0aah,0aah,080h,05eh,055h,055h,040h,074h,0aah,0a2h,080h,0aah,055h,055h,000h,076h	; 74e4  ...^UU@t....UU.v
	defb 0aah,0aah,000h,0bch,051h,051h,028h,05eh,0aah,0a0h,054h,035h,055h,050h,03ch,05eh	; 74f4  ....QQ(^..T5UP<^
	defb 0aah,080h,06ah,03dh,055h,040h,0beh,05ah,0aah,080h,07ch,02ch,055h,000h,0eeh,019h	; 7504  ..j=U@.Z..|,U...
	defb 0aah,005h,075h,007h,050h,02ah,0eeh,00fh,0a0h,055h,077h,01fh,050h,02ah,0dfh,03fh	; 7514  ..u.P*...Uw.P*.?
	defb 080h,005h,07ah,03fh,040h,002h,0afh,07fh,080h,040h,056h,07fh,000h,0aah,00ah,07fh	; 7524  ..z?@....@V.....
	defb 004h,004h,004h,004h,004h,004h,004h,006h,004h,004h,006h,006h,004h,006h,006h,007h	; 7534  ................
	defb 0feh,0fdh,0ffh,0feh,0cfh,0fdh,0ffh,0fdh,09fh,0efh,0ffh,0fah,0ddh,06fh,0ffh,0f4h	; 7544  .............o..
	defb 0ddh,07ch,0ffh,0e9h,0fbh,0fdh,0ffh,0d2h,07bh,0ffh,0ffh,024h,0ffh,0bfh,0fch,0cah	; 7554  .|......{..$....
	defb 0ffh,0ffh,0f3h,012h,0ffh,0ffh,0cch,068h,0ffh,0ffh,031h,0d8h,0ffh,0fch,0c7h,030h	; 7564  .......h..1....0
	defb 0ffh,0f3h,01ch,0e0h,0ffh,0cch,073h,080h,0ffh,031h,0ceh,000h,0f0h,0c7h,018h,000h	; 7574  ......s..1......
	defb 0efh,01ch,040h,000h,0e8h,073h,000h,000h,0e9h,0ceh,000h,003h,0efh,038h,000h,00fh	; 7584  ..@..s.......8..
	defb 0f0h,0e0h,000h,03ch,0ffh,080h,000h,0f0h,0f8h,000h,003h,0c0h,000h,000h,00fh,000h	; 7594  ...<............
	defb 000h,000h,03ch,000h,000h,000h,0f0h,000h,000h,007h,0c0h,000h,000h,03fh,000h,000h	; 75a4  ..<..........?..
	defb 003h,0f8h,000h,000h,0ffh,0c0h,000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h	; 75b4  ................
	defb 03dh,03dh,005h,005h,005h,005h,005h,005h,005h,005h,047h,047h,047h,047h,047h,046h	; 75c4  ==........GGGGGF
	defb 096h,000h,070h,000h,02ch,000h,0e0h,000h,058h,001h,0c0h,000h,0b0h,003h,080h,000h	; 75d4  ..p.,...X.......
	defb 060h,007h,000h,000h,0c0h,00eh,000h,000h,080h,01ch,000h,000h,000h,038h,000h,000h	; 75e4  `............8..
	defb 000h,070h,000h,000h,000h,0e0h,000h,000h,001h,0c0h,000h,000h,003h,080h,000h,000h	; 75f4  .p..............
	defb 007h,000h,000h,000h,00eh,000h,000h,000h,01ch,000h,000h,000h,038h,000h,000h,000h	; 7604  ............8...
	defb 070h,000h,000h,000h,0e0h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 7614  p...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7624  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7634  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7644  ................
	defb 005h,047h,047h,046h,047h,047h,046h,046h,047h,046h,046h,046h,046h,046h,046h,046h	; 7654  .GGFGGFFGFFFFFFF
	defb 0ffh,0c0h,028h,003h,0feh,0e0h,014h,003h,0eeh,0f0h,00ah,003h,067h,0f0h,010h,003h	; 7664  ..(.........g...
	defb 076h,0f8h,028h,003h,0f6h,0fch,02ch,003h,0feh,0feh,02ch,003h,0bch,0ffh,02ch,006h	; 7674  v.(...,...,...,.
	defb 0bch,0ffh,02ch,006h,0d8h,0ffh,0ach,006h,0bch,0ffh,048h,006h,0fch,0ffh,048h,00ch	; 7684  ..,.......H...H.
	defb 0fch,0feh,090h,00ch,0dch,0feh,090h,00ch,0ceh,0fdh,020h,018h,0dch,0fdh,030h,018h	; 7694  .......... ...0.
	defb 0feh,0fah,060h,030h,0fah,0fah,060h,030h,0fah,0f4h,040h,060h,0f6h,0f4h,080h,060h	; 76a4  ..`0..`0..@`...`
	defb 0f7h,0e8h,080h,0c0h,07fh,0d4h,000h,0c0h,07fh,0a3h,001h,080h,07fh,04ah,001h,080h	; 76b4  .............J..
	defb 0feh,096h,003h,000h,0fdh,02ch,003h,000h,0fah,058h,006h,000h,0f4h,0b0h,006h,000h	; 76c4  .....,...X......
	defb 0e9h,020h,00ch,000h,0d2h,080h,00ch,000h,0a4h,080h,018h,000h,04ah,000h,038h,000h	; 76d4  . ..........J.8.
	defb 03dh,007h,007h,047h,03dh,007h,007h,047h,03dh,007h,007h,047h,005h,007h,047h,046h	; 76e4  =..G=..G=..G..GF
	defb 07fh,0feh,0ffh,09ch,0afh,0feh,05fh,01ah,055h,054h,0aah,09ch,000h,000h,000h,018h	; 76f4  ......_.UT......
	defb 051h,054h,0aah,02ch,0aah,0aah,010h,03ah,055h,054h,0a8h,074h,000h,000h,000h,078h	; 7704  QT.,...:UT.t...x
	defb 0ffh,0ffh,0a0h,0d0h,055h,055h,041h,0e8h,000h,000h,001h,0d4h,000h,000h,003h,060h	; 7714  ....UUA........`
	defb 0aah,02ah,087h,0d0h,055h,055h,00dh,0a0h,000h,000h,00fh,040h,07fh,0fah,01ah,082h	; 7724  .*..UU.....@....
	defb 055h,055h,01dh,044h,06ah,08ah,036h,000h,000h,000h,03ch,003h,0ffh,068h,03ah,00eh	; 7734  UU.Dj.6...<..h:.
	defb 055h,054h,054h,03ah,0a2h,068h,068h,0dch,000h,000h,0d3h,075h,07fh,0a1h,0a5h,0eah	; 7744  UTT:.hh....u....
	defb 055h,043h,04fh,054h,06ah,086h,09ah,020h,000h,00ch,034h,000h,0ffh,09ah,060h,00ch	; 7754  UCOTj.. ..4...`.
	defb 045h,014h,0c0h,0d6h,0aah,029h,005h,07dh,044h,050h,01bh,0ffh,029h,000h,0bfh,0ffh	; 7764  E....).}DP..)...
	defb 007h,007h,007h,006h,007h,007h,006h,006h,007h,007h,006h,006h,007h,006h,006h,006h	; 7774  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7784  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7794  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77c4  ................
	defb 000h,000h,000h,001h,000h,000h,000h,003h,000h,000h,000h,006h,000h,000h,000h,00ch	; 77d4  ................
	defb 000h,000h,000h,018h,000h,000h,000h,030h,000h,000h,000h,060h,000h,000h,000h,0c0h	; 77e4  .......0...`....
	defb 000h,000h,001h,080h,000h,000h,003h,000h,000h,000h,006h,000h,000h,000h,00ch,000h	; 77f4  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,047h,046h,046h,047h,047h	; 7804  FFFFFFFFFFFGFFGG
	defb 0c0h,0c5h,0ffh,0e4h,0e8h,09fh,0bfh,078h,0e0h,037h,0fah,0aah,0c0h,05fh,0c5h,075h	; 7814  .......x.7..._.u
	defb 0d0h,07eh,09bh,0fah,0e0h,05fh,06eh,0a8h,0d0h,07dh,0fdh,040h,0c4h,0b7h,0d6h,001h	; 7824  .~..._n..}.@....
	defb 0c0h,07dh,0ach,002h,0e8h,07fh,0f0h,004h,0e0h,02bh,080h,01eh,0e0h,045h,040h,06ch	; 7834  .}.......+...E@l
	defb 0e4h,028h,000h,0b9h,0f0h,010h,001h,0fch,0f0h,004h,003h,058h,0f8h,080h,006h,0bah	; 7844  .(.........X....
	defb 0fah,0c0h,00fh,0edh,0fch,0f8h,015h,0f8h,0feh,0ffh,02fh,0eah,0fch,0ffh,07bh,054h	; 7854  ........../...{T
	defb 0feh,0feh,0beh,0aah,0ffh,0feh,055h,055h,0feh,0feh,0aah,088h,0fdh,0feh,055h,054h	; 7864  ......UU......UT
	defb 0feh,0feh,00ah,0a2h,0fch,0feh,025h,054h,0fah,0feh,048h,0aah,0fch,0ffh,021h,010h	; 7874  ......%T..H...!.
	defb 0f8h,0ffh,080h,002h,0f2h,0ffh,000h,048h,0f0h,0fch,02ah,080h,0e4h,0f0h,055h,050h	; 7884  .......H..*...UP
	defb 03dh,006h,006h,006h,03dh,006h,006h,006h,03dh,007h,006h,006h,03dh,007h,006h,006h	; 7894  =...=...=...=...
	defb 027h,0ffh,0a3h,003h,01eh,0fdh,0f9h,017h,055h,05fh,0ech,007h,0aeh,0a3h,0fah,003h	; 78a4  '.......U_......
	defb 05fh,0d9h,07eh,00bh,015h,076h,0fah,007h,002h,0bfh,0beh,00bh,080h,06bh,0edh,023h	; 78b4  _.~..v.......k.#
	defb 040h,035h,0beh,003h,020h,00fh,0feh,017h,078h,001h,0d4h,007h,036h,002h,0a2h,007h	; 78c4  @5.. ...x...6...
	defb 09dh,000h,014h,027h,03fh,080h,008h,00fh,01ah,0c0h,020h,00fh,05dh,060h,001h,01fh	; 78d4  ...'?..... .]`..
	defb 0b7h,0f0h,003h,05fh,01fh,0a8h,01fh,03fh,057h,0f4h,0ffh,07fh,02ah,0deh,07fh,03fh	; 78e4  ..._...?W...*..?
	defb 055h,07dh,07fh,07fh,0aah,0aah,07fh,0ffh,011h,055h,07fh,07fh,02ah,0aah,07fh,0bfh	; 78f4  U}.......U..*...
	defb 045h,050h,07fh,07fh,02ah,0a4h,07fh,03fh,055h,012h,07fh,05fh,008h,084h,0ffh,03fh	; 7904  EP..*..?U.._...?
	defb 040h,001h,0ffh,01fh,012h,000h,0ffh,04fh,001h,054h,03fh,00fh,00ah,0aah,00fh,027h	; 7914  @......O.T?....'
	defb 006h,006h,006h,03dh,006h,006h,006h,03dh,006h,006h,007h,03dh,006h,006h,007h,03dh	; 7924  ...=...=...=...=
	defb 0aah,002h,020h,0aah,050h,05ch,0ceh,015h,0a2h,0ffh,0fdh,082h,04dh,0bfh,07fh,075h	; 7934  .. .P\......M..u
	defb 097h,0f7h,0ffh,0e8h,01fh,0ffh,0f7h,0fdh,0aeh,0ffh,0ffh,078h,03fh,0feh,0ffh,0ech	; 7944  ...........x?...
	defb 05fh,0dfh,0efh,0fah,03fh,0fbh,0ffh,0fch,037h,0ffh,0feh,0eeh,03fh,0bfh,0ffh,0fdh	; 7954  _...?...7...?...
	defb 0bfh,0fbh,0bbh,0fch,01eh,0ffh,0ffh,0bch,03fh,0efh,0ffh,0f6h,05fh,0ffh,0edh,0fch	; 7964  ........?..._...
	defb 03bh,0feh,0ffh,0dah,05fh,0ffh,0ffh,0fch,02fh,07fh,0deh,0eah,017h,0fbh,0efh,0d4h	; 7974  ;..._.../.......
	defb 02ah,0ffh,0feh,0a8h,005h,057h,075h,044h,0a2h,0aah,0aah,028h,004h,055h,051h,051h	; 7984  *....WuD...(.UQQ
	defb 08ah,008h,088h,0a0h,004h,045h,015h,011h,0a0h,082h,0aah,082h,041h,054h,051h,001h	; 7994  .....E......ATQ.
	defb 0a0h,08ah,0a8h,002h,050h,011h,010h,005h,0a8h,000h,000h,02ah,055h,000h,000h,055h	; 79a4  ....P......*U..U
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 79b4  ................
	defb 0aah,0aah,0a8h,0aah,051h,055h,055h,055h,0aah,0a8h,0aah,0a8h,055h,055h,055h,055h	; 79c4  ....QUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,015h,055h,055h,0aah,0a0h,00ah,08ah,055h,000h,001h,055h	; 79d4  ....U.UU....U..U
	defb 0aah,01dh,0a8h,0aah,014h,037h,0f4h,055h,0aah,05dh,07ah,02ah,054h,038h,0ddh,015h	; 79e4  .....7.U.]z*T8..
	defb 0a8h,07dh,0f6h,028h,054h,057h,0bdh,015h,0a8h,0bah,0fah,00ah,054h,01fh,06ch,015h	; 79f4  .}.(TW......T.l.
	defb 0a8h,0b6h,0bah,00ah,050h,05ch,054h,005h,0aah,0a8h,0a9h,00ah,054h,05dh,050h,015h	; 7a04  ....P\T.....T]P.
	defb 0aah,02ah,0a9h,00ah,055h,055h,052h,011h,0a8h,02ah,084h,02ah,040h,015h,010h,015h	; 7a14  .*..UUR..*.*@...
	defb 01ah,000h,000h,02ah,035h,000h,000h,055h,05ah,008h,020h,0aah,074h,004h,055h,015h	; 7a24  ...*5..UZ. .t.U.
	defb 022h,00ah,0aah,0a8h,054h,015h,055h,055h,028h,02ah,0a2h,0aah,000h,055h,055h,055h	; 7a34  "...T.UU(*...UUU
	defb 004h,004h,004h,004h,004h,007h,007h,004h,004h,007h,007h,004h,007h,004h,004h,004h	; 7a44  ................
	defb 0c0h,0e3h,0fbh,004h,0c0h,04fh,0ach,058h,0c0h,016h,0d0h,0aah,0c0h,039h,003h,075h	; 7a54  .....O.X.....9.u
	defb 0c0h,034h,007h,0fah,0c0h,010h,01eh,0ach,0c0h,00ch,03dh,07ah,0c0h,002h,056h,0d4h	; 7a64  .4........=z..V.
	defb 0c0h,000h,0adh,060h,0c0h,000h,0ffh,080h,0c0h,001h,0dah,042h,0c0h,001h,074h,084h	; 7a74  ...`.......B..t.
	defb 0c0h,000h,0a8h,001h,0c0h,001h,050h,004h,0c0h,000h,080h,018h,0c0h,000h,000h,06ah	; 7a84  ......P........j
	defb 0c0h,000h,022h,0bdh,0c0h,000h,015h,0f8h,0c0h,000h,07fh,0eah,0c0h,001h,0ffh,0d4h	; 7a94  ..".............
	defb 0c0h,003h,0feh,0aah,0c0h,007h,075h,055h,0c0h,00fh,0eeh,088h,0c0h,00fh,0d5h,054h	; 7aa4  ......uU.......T
	defb 0c0h,01eh,0aah,0a2h,0c0h,01fh,045h,054h,0c0h,03ah,0a8h,0aah,0c0h,034h,051h,010h	; 7ab4  ......ET.:...4Q.
	defb 0c0h,07ah,080h,002h,0c0h,0b4h,000h,048h,0c0h,06ah,02ah,080h,0c0h,0b0h,055h,050h	; 7ac4  .z.....H.j*...UP
	defb 047h,006h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h	; 7ad4  G...G...G...G...
	defb 020h,0dfh,0c7h,003h,01ah,035h,0f2h,003h,055h,00bh,068h,003h,0aeh,0c0h,09ch,003h	; 7ae4   ....5..U.h.....
	defb 05fh,0e0h,02ch,003h,035h,078h,008h,003h,05eh,0bch,030h,003h,02bh,06ah,040h,003h	; 7af4  _.,.5x..^.0.+j@.
	defb 006h,0b5h,000h,003h,001h,0ffh,000h,003h,042h,05bh,080h,003h,021h,02eh,080h,003h	; 7b04  ........B[..!...
	defb 080h,015h,000h,003h,020h,00ah,080h,003h,018h,001h,000h,003h,056h,000h,000h,003h	; 7b14  .... .......V...
	defb 0bdh,044h,000h,003h,01fh,0a8h,000h,003h,057h,0feh,000h,003h,02bh,0ffh,080h,003h	; 7b24  .D......W...+...
	defb 055h,07fh,0c0h,003h,0aah,0aeh,0e0h,003h,011h,077h,0f0h,003h,02ah,0abh,0f0h,003h	; 7b34  U........w..*...
	defb 045h,055h,078h,003h,02ah,0a2h,0f8h,003h,055h,015h,05ch,003h,008h,08ah,02ch,003h	; 7b44  EUx.*...U.\...,.
	defb 040h,001h,05eh,003h,012h,000h,02dh,003h,001h,054h,056h,003h,00ah,0aah,00dh,003h	; 7b54  @.^...-..TV.....
	defb 006h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h,047h,006h,006h,006h,047h	; 7b64  ...G...G...G...G
	defb 086h,007h,02bh,0ddh,044h,000h,0d4h,0a8h,080h,000h,0a9h,042h,000h,040h,056h,0a8h	; 7b74  ..+.D......B.@V.
	defb 020h,000h,07fh,0f5h,080h,000h,0ffh,0aah,000h,001h,0bdh,004h,0a0h,00bh,09ah,000h	; 7b84   ...............
	defb 024h,016h,067h,06ah,084h,00eh,0fbh,09ch,000h,057h,07dh,021h,096h,035h,02ah,003h	; 7b94  $.gj.....W}!.5*.
	defb 00ah,02ah,0d4h,040h,080h,075h,0e0h,0a8h,041h,0ebh,0d2h,002h,080h,0feh,0a8h,0a0h	; 7ba4  .*.@.u..A.......
	defb 049h,07fh,058h,080h,0a0h,0fah,084h,000h,040h,07dh,023h,008h,080h,018h,008h,040h	; 7bb4  I.X.....@}#....@
	defb 048h,036h,05ch,000h,087h,0eah,0a0h,004h,023h,0fdh,0c3h,024h,05fh,0c6h,088h,002h	; 7bc4  H6\.....#..$_...
	defb 03eh,0e9h,054h,042h,03dh,0fah,088h,080h,03eh,0bfh,060h,008h,0f7h,057h,08ah,058h	; 7bd4  >.TB=...>.`..W.X
	defb 0eeh,089h,090h,021h,0b7h,05ah,028h,082h,07ah,0edh,001h,00ah,0cfh,080h,0b0h,000h	; 7be4  ...!.Z(.z.......
	defb 038h,038h,030h,020h,038h,038h,030h,020h,038h,030h,020h,020h,030h,020h,020h,020h	; 7bf4  880 880 80  0   

; ======================================================================
; CODIGO 0x7c04..0x801f  (1051 bytes)
; ======================================================================


calla_las_tres_voces:		; Calla las tres voces
	di			;7c04   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;7c05   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,08720h		;7c06
	call prepara_la_voz		;7c09   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,08743h		;7c0c   ; partitura de la voz 2
	inc a			;7c0f
	call prepara_la_voz		;7c10   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,087dah		;7c13   ; partitura de la voz 3
	inc a			;7c16
	call prepara_la_voz		;7c17   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;7c1a   ; fin de calla_las_tres_voces
calla_las_tres_voces_2:		; Calla las tres voces 2
	di			;7c1b   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;7c1c   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;7c1d
	call prepara_la_voz		;7c20   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;7c23
	call prepara_la_voz		;7c24   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;7c27
	call prepara_la_voz		;7c28   ; borra la ficha de la voz A y le apunta la partitura DE
	call toca_la_musica		;7c2b   ; las tres voces, la envolvente del ruido y al PSG
	ei			;7c2e   ; vuelven las interrupciones, y con ellas la musica
	ret			;7c2f   ; fin de calla_las_tres_voces_2
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;7c30   ; guarda A y banderas mientras llama a multiplica
	push de			;7c31   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;7c32
	call multiplica		;7c35   ; HL = A por DE
	ld de,08108h		;7c38   ; las fichas de las voces
	add hl,de			;7c3b   ; HL + las fichas de las voces
	push hl			;7c3c   ; guarda HL: el bucle lo gasta
	xor a			;7c3d   ; A a cero, y sin acarreo
	ld b,02eh		;7c3e   ; 46 vueltas
borra_su_ficha:		; Borra su ficha
	ld (hl),a			;7c40   ; lo guarda donde apunta HL
	inc hl			;7c41   ; HL al byte siguiente, para la proxima
	djnz borra_su_ficha		;7c42   ; repite desde 0x7C40, 46 vueltas
	pop hl			;7c44   ; HL otra vez, como en 0x7C3C
	pop de			;7c45   ; DE otra vez, como en 0x7C31
	ld (hl),e			;7c46
	inc hl			;7c47   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;7c48
	inc hl			;7c49   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;7c4a
	inc hl			;7c4b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;7c4c
	pop af			;7c4d   ; A y banderas otra vez, como en 0x7C30
	ret			;7c4e   ; fin de borra_su_ficha
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;7c4f   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld b,003h		;7c50
	xor a			;7c52   ; A a cero, y sin acarreo
	ld ix,08108h		;7c53   ; las fichas de las voces
	ld de,080fdh		;7c57   ; la copia de los registros del PSG
	ld hl,08105h		;7c5a   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;7c5d   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;7c5e   ; guarda HL: se saca mas adelante, en otra parte
	push de			;7c5f   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;7c60   ; guarda BC: se saca mas adelante, en otra parte
	ld (080fbh),a		;7c61   ; guarda que voz es
	ld a,(ix+004h)		;7c64   ; lo que queda de la nota
	or (ix+005h)		;7c67   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;7c6a   ; no: un cuadro menos de esta nota
	xor a			;7c6d   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;7c6e   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;7c71   ; por donde va la partitura
	ld b,(ix+003h)		;7c74   ; por donde va, byte alto
	ld a,b			;7c77   ; BC es cero? (por donde va, byte alto)
	or c			;7c78   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;7c79   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Hasta dar con una nota
	ld a,(bc)			;7c7c
	cp 080h		;7c7d   ; 0x80?
	jp c,es_una_nota		;7c7f   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;7c82   ; A - 0x80
	ld hl,080dfh		;7c84   ; la rutina de cada orden, de 0x80 a 0x8E
	call palabra_de_una_tabla		;7c87   ; HL, y A el numero
	jp (hl)			;7c8a   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;7c8b   ; guarda A y banderas mientras llama a transporte_de_esta_voz
	call transporte_de_esta_voz		;7c8c   ; HL, donde se guarda
	pop af			;7c8f   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;7c90
	ld hl,0801fh		;7c91   ; el periodo del PSG para cada nota, 96
	call palabra_de_una_tabla		;7c94   ; HL, y A el numero
	ld (ix+00ah),l		;7c97   ; guarda el periodo
	ld (ix+00bh),h		;7c9a   ; guarda el periodo, byte alto
	inc bc			;7c9d   ; BC, uno mas
empieza_la_nota:		; Empieza la nota
	ld a,(ix+008h)		;7c9e   ; si hay tono o ruido
	call mezcla_del_canal		;7ca1   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;7ca4   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;7ca7   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;7cab   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;7cae   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;7cb2   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Deja la partitura
	ld (ix+002h),c		;7cb6   ; guarda por donde va la partitura
	ld (ix+003h),b		;7cb9   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;7cbc   ; la duracion de las notas
	ld h,(ix+007h)		;7cbf   ; la duracion, byte alto
	ld (ix+004h),l		;7cc2   ; guarda lo que queda de la nota
	ld (ix+005h),h		;7cc5   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;7cc8   ; lo que queda de la nota
	ld h,(ix+005h)		;7ccb   ; lo que queda, byte alto
	dec hl			;7cce   ; HL, al byte de antes
	ld (ix+004h),l		;7ccf   ; guarda lo que queda de la nota
	ld (ix+005h),h		;7cd2   ; guarda lo que queda, byte alto
	push ix		;7cd5   ; IX pasa a IY
	pop iy		;7cd7   ; y ya esta en IY
	ld d,002h		;7cd9
	ld c,000h		;7cdb
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;7cdd   ; espera del volumen
	or a			;7ce0   ; espera del volumen: es cero?
	jr z,cuenta_de_volumen		;7ce1   ; si: cuenta de volumen
	dec a			;7ce3   ; espera del volumen - 1
	ld (iy+00ch),a		;7ce4   ; guarda espera del volumen
	inc c			;7ce7
	jr fin_del_volumen		;7ce8   ; fin del volumen
cuenta_de_volumen:		; Cuenta de volumen
	ld a,(iy+00eh)		;7cea
	or a			;7ced   ; A es cero?
	jr z,otra_parte_del_volumen		;7cee   ; si: otra parte del volumen
	dec a			;7cf0
	ld (iy+00eh),a		;7cf1
	ld a,(ix+02ah)		;7cf4
	add a,(iy+01bh)		;7cf7
	ld (ix+02ah),a		;7cfa
	ld a,(iy+020h)		;7cfd
	ld (iy+00ch),a		;7d00
	inc c			;7d03
	jr fin_del_volumen		;7d04   ; fin del volumen
otra_parte_del_volumen:		; Otra parte del volumen
	inc iy		;7d06   ; IY al byte siguiente
	dec d			;7d08
	jr nz,paso_de_volumen		;7d09   ; no: una de las dos partes de la envolvente de volumen
fin_del_volumen:		; Fin del volumen
	ld a,c			;7d0b
	or a			;7d0c   ; A es cero?
	jr nz,empieza_el_tono		;7d0d   ; no: empieza el tono
	bit 0,(ix+02dh)		;7d0f
	call nz,arranca_el_volumen		;7d13   ; carga las dos partes de la envolvente de volumen
empieza_el_tono:		; Empieza el tono
	push ix		;7d16   ; IX pasa a IY
	pop iy		;7d18   ; y ya esta en IY
	ld d,003h		;7d1a
	ld c,000h		;7d1c
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;7d1e   ; espera del tono
	or a			;7d21   ; espera del tono: es cero?
	jr z,cuenta_de_tono		;7d22   ; si: cuenta de tono
	dec a			;7d24   ; espera del tono - 1
	ld (iy+010h),a		;7d25   ; guarda espera del tono
	inc c			;7d28
	jr fin_del_tono		;7d29   ; fin del tono
cuenta_de_tono:		; Cuenta de tono
	ld a,(iy+013h)		;7d2b
	or a			;7d2e   ; A es cero?
	jr z,otra_parte_del_tono		;7d2f   ; si: otra parte del tono
	dec a			;7d31
	ld (iy+013h),a		;7d32
	ld a,(iy+01dh)		;7d35
	or a			;7d38   ; sin acarreo
	jp p,el_tono_sube		;7d39   ; salta: el tono sube
	ld a,(iy+01dh)		;7d3c
	cpl			;7d3f
	inc a			;7d40
	ld e,a			;7d41
	ld a,(ix+02bh)		;7d42
	sub e			;7d45
	ld (ix+02bh),a		;7d46
	ld a,(ix+02ch)		;7d49
	sbc a,000h		;7d4c   ; A - 0, con el acarreo
	and 00fh		;7d4e   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;7d50
	jr guarda_la_espera_del_tono		;7d53   ; guarda la espera del tono
el_tono_sube:		; El tono sube
	ld a,(ix+02bh)		;7d55
	add a,(iy+01dh)		;7d58
	ld (ix+02bh),a		;7d5b
	ld a,(ix+02ch)		;7d5e
	adc a,000h		;7d61   ; A + 0, con el acarreo
	and 00fh		;7d63   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;7d65
guarda_la_espera_del_tono:		; Guarda la espera del tono
	ld a,(iy+022h)		;7d68
	ld (iy+010h),a		;7d6b
	inc c			;7d6e
	jr fin_del_tono		;7d6f   ; fin del tono
otra_parte_del_tono:		; Otra parte del tono
	inc iy		;7d71   ; IY al byte siguiente
	dec d			;7d73
	jr nz,paso_de_tono		;7d74   ; no: una de las tres partes de la envolvente de tono
fin_del_tono:		; Fin del tono
	ld a,c			;7d76
	or a			;7d77   ; A es cero?
	jr nz,saca_la_voz		;7d78   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;7d7a
	call nz,arranca_el_tono		;7d7e   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;7d81   ; saca BC, que se guardo antes de llegar aqui
	pop de			;7d82   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;7d83   ; saca HL, que se guardo antes de llegar aqui
	ld a,(ix+009h)		;7d84   ; el volumen
	add a,(ix+02ah)		;7d87   ; lo que suma la envolvente al volumen
	and 00fh		;7d8a   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;7d8c   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;7d8d   ; el periodo
	add a,(ix+02bh)		;7d90   ; lo que suma la envolvente al periodo
	ld (de),a			;7d93   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;7d94   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;7d95   ; el periodo, byte alto
	adc a,(ix+02ch)		;7d98   ; lo que suma al periodo, byte alto
	ld (de),a			;7d9b   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;7d9c   ; DE al byte siguiente, para la proxima
	push de			;7d9d   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;7d9e   ; 46: para sumarlo
	add ix,de		;7da1   ; IX, 46 mas: a lo que sigue
	pop de			;7da3   ; DE otra vez, como en 0x7D9D
	pop af			;7da4   ; saca A y banderas, que se guardo antes de llegar aqui
	inc a			;7da5
	inc hl			;7da6   ; HL al byte siguiente, para la proxima
	dec b			;7da7
	jp nz,una_voz		;7da8   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,08192h		;7dab   ; las cuentas del ruido
	ld d,002h		;7daf
	ld c,000h		;7db1
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;7db3   ; espera del ruido
	or a			;7db6   ; espera del ruido: es cero?
	jr z,cuenta_del_ruido		;7db7   ; si: cuenta del ruido
	dec a			;7db9   ; espera del ruido - 1
	ld (iy+000h),a		;7dba   ; guarda espera del ruido
	inc c			;7dbd
	jr fin_del_ruido		;7dbe   ; fin del ruido
cuenta_del_ruido:		; Cuenta del ruido
	ld a,(iy+002h)		;7dc0
	or a			;7dc3   ; A es cero?
	jr z,otra_parte_del_ruido		;7dc4   ; si: otra parte del ruido
	dec a			;7dc6
	ld (iy+002h),a		;7dc7
	ld a,(0819eh)		;7dca   ; lo que suma su envolvente
	add a,(iy+006h)		;7dcd
	ld (0819eh),a		;7dd0   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;7dd3
	ld (iy+000h),a		;7dd6
	inc c			;7dd9
	jr fin_del_ruido		;7dda   ; fin del ruido
otra_parte_del_ruido:		; Otra parte del ruido
	inc iy		;7ddc   ; IY al byte siguiente
	dec d			;7dde
	jr nz,envolvente_del_ruido		;7ddf   ; no: mueve el periodo del ruido
fin_del_ruido:		; Fin del ruido
	ld a,c			;7de1
	or a			;7de2   ; A es cero?
	jr nz,saca_el_ruido		;7de3   ; no: saca el ruido
	ld a,(0819ch)		;7de5   ; que envolventes se repiten
	bit 2,a		;7de8   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;7dea   ; carga las dos partes de la envolvente del ruido
saca_el_ruido:		; Saca el ruido
	ld a,(0819dh)		;7ded   ; el ruido de base
	ld e,a			;7df0   ; el ruido de base, a E
	ld a,(0819eh)		;7df1   ; lo que suma su envolvente
	add a,e			;7df4   ; lo que suma su envolvente + el ruido de base
	ld (08103h),a		;7df5   ; guarda el periodo del ruido
	call calla_el_psg		;7df8   ; nadie la llama
	pop af			;7dfb   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;7dfc   ; fin de saca_el_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;7dfd   ; guarda IX: hace falta para otra cosa
	ld d,002h		;7dff
una_parte_del_volumen:		; Una parte del volumen
	ld a,(ix+020h)		;7e01
	ld (ix+00ch),a		;7e04
	ld a,(ix+016h)		;7e07
	ld (ix+00eh),a		;7e0a
	inc ix		;7e0d   ; IX al byte siguiente
	dec d			;7e0f
	jr nz,una_parte_del_volumen		;7e10   ; no: una parte del volumen
	pop ix		;7e12   ; IX otra vez, como en 0x7DFD
	ret			;7e14   ; fin de una_parte_del_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;7e15
	push ix		;7e17   ; guarda IX: hace falta para otra cosa
una_parte_del_tono:		; Una parte del tono
	ld a,(ix+022h)		;7e19
	ld (ix+010h),a		;7e1c
	ld a,(ix+018h)		;7e1f
	ld (ix+013h),a		;7e22
	inc ix		;7e25   ; IX al byte siguiente
	dec d			;7e27
	jr nz,una_parte_del_tono		;7e28   ; no: una parte del tono
	pop ix		;7e2a   ; IX otra vez, como en 0x7E17
	ret			;7e2c   ; fin de una_parte_del_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;7e2d
	push iy		;7e2f   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,08192h		;7e31   ; las cuentas del ruido
una_parte_del_ruido:		; Una parte del ruido
	ld a,(iy+008h)		;7e35
	ld (iy+000h),a		;7e38
	ld a,(iy+004h)		;7e3b
	ld (iy+002h),a		;7e3e
	inc iy		;7e41   ; IY al byte siguiente
	dec d			;7e43
	jr nz,una_parte_del_ruido		;7e44   ; no: una parte del ruido
	pop iy		;7e46   ; IY otra vez, como en 0x7E2F
	ret			;7e48   ; fin de una_parte_del_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;7e49   ; BC, uno mas
	ld a,(bc)			;7e4a
	ld (ix+009h),a		;7e4b   ; guarda el volumen
	inc bc			;7e4e   ; BC, uno mas
	jp lee_la_partitura		;7e4f   ; hasta dar con una nota
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;7e52   ; BC, uno mas
	ld a,(bc)			;7e53
	ld de,(080fch)		;7e54   ; el tempo
	ld d,000h		;7e58
	call multiplica		;7e5a   ; HL = A por DE
	ld (ix+006h),l		;7e5d   ; guarda la duracion de las notas
	ld (ix+007h),h		;7e60   ; guarda la duracion, byte alto
	inc bc			;7e63   ; BC, uno mas
	jp lee_la_partitura		;7e64   ; hasta dar con una nota
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;7e67   ; BC, uno mas
	ld a,(bc)			;7e68
	and 009h		;7e69   ; A: solo los bits de 9
	ld (ix+008h),a		;7e6b   ; guarda si hay tono o ruido
	inc bc			;7e6e   ; BC, uno mas
	jp lee_la_partitura		;7e6f   ; hasta dar con una nota
orden_fin:		; Calla la voz
	push ix		;7e72   ; IX pasa a HL
	pop hl			;7e74   ; y ya esta en HL
	xor a			;7e75   ; A a cero, y sin acarreo
	ld b,02eh		;7e76   ; 46 vueltas
borra_la_voz:		; Borra la voz
	ld (hl),a			;7e78   ; lo guarda donde apunta HL
	inc hl			;7e79   ; HL al byte siguiente, para la proxima
	djnz borra_la_voz		;7e7a   ; repite desde 0x7E78, 46 vueltas: que voz es
	ld a,(080fbh)		;7e7c   ; que voz es
	ld hl,0819fh		;7e7f   ; que voz lleva el ruido
	xor (hl)			;7e82   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;7e83   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,08192h		;7e86   ; las cuentas del ruido
	ld de,08193h		;7e89
	ld bc,0000ah		;7e8c   ; 10 bytes
	ld (hl),a			;7e8f   ; lo guarda en las cuentas del ruido
	ldir		;7e90   ; copia las cuentas del ruido
	inc de			;7e92   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e93   ; lo guarda donde apunta DE
	jp saca_la_voz		;7e94   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;7e97   ; BC, uno mas
	ld a,(bc)			;7e98
	push bc			;7e99   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;7e9a
	call multiplica		;7e9d   ; HL = A por DE
	ld bc,00bb8h		;7ea0
	push hl			;7ea3   ; HL pasa a DE
	pop de			;7ea4   ; y ya esta en DE
	call divide		;7ea5   ; la cuenta del tempo
	ld a,c			;7ea8
	ld (080fch),a		;7ea9   ; guarda el tempo
	pop bc			;7eac   ; BC otra vez, como en 0x7E99
	inc bc			;7ead   ; BC, uno mas
	jp lee_la_partitura		;7eae   ; hasta dar con una nota
orden_ruido:		; Fija el periodo del ruido
	inc bc			;7eb1   ; BC, uno mas
	ld a,(bc)			;7eb2
	push af			;7eb3   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;7eb4   ; A: solo los bits de 0x1F
	ld (0819dh),a		;7eb6   ; guarda el ruido de base
	call arranca_el_ruido		;7eb9   ; carga las dos partes de la envolvente del ruido
	pop af			;7ebc   ; A y banderas otra vez: salta: hasta dar con una nota
	inc bc			;7ebd   ; BC, uno mas
	or a			;7ebe   ; sin acarreo
	jp m,lee_la_partitura		;7ebf   ; salta: hasta dar con una nota
	jp empieza_la_nota		;7ec2   ; empieza la nota
orden_silencio:		; Espera sin tocar
	inc bc			;7ec5   ; BC, uno mas
	jp deja_la_partitura		;7ec6   ; deja la partitura
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;7ec9   ; el principio de la partitura
	ld b,(ix+001h)		;7ecc   ; el principio, byte alto
	ld (ix+002h),c		;7ecf   ; guarda por donde va la partitura
	ld (ix+003h),b		;7ed2   ; guarda por donde va, byte alto
	jp lee_la_partitura		;7ed5   ; hasta dar con una nota
orden_ligadura:		; Suma varias duraciones
	inc bc			;7ed8   ; BC, uno mas
	ld a,(bc)			;7ed9
	ld e,a			;7eda
	or (ix+02dh)		;7edb   ; que envolventes dan vueltas
	ld (ix+02dh),a		;7ede   ; guarda que envolventes dan vueltas
	ld a,(0819ch)		;7ee1   ; que envolventes se repiten
	or e			;7ee4   ; que envolventes se repiten, junto con E
	ld (0819ch),a		;7ee5   ; guarda que envolventes se repiten
	inc bc			;7ee8   ; BC, uno mas
	jp lee_la_partitura		;7ee9   ; hasta dar con una nota
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;7eec   ; BC, uno mas
	res 0,(ix+02dh)		;7eed   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;7ef1   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;7ef5
	ld de,0000fh		;7ef6
	call multiplica		;7ef9   ; HL = A por DE
	ld de,081a9h		;7efc   ; siete de 15 bytes
	add hl,de			;7eff   ; HL + siete de 15 bytes
	push ix		;7f00   ; guarda IX: hace falta para otra cosa
	ld d,00fh		;7f02
un_byte_del_instrumento:		; Un byte del instrumento
	ld a,(hl)			;7f04   ; lee el byte que toca
	ld (ix+016h),a		;7f05
	inc hl			;7f08   ; HL al byte siguiente, para la proxima
	inc ix		;7f09   ; IX al byte siguiente
	dec d			;7f0b
	jp nz,un_byte_del_instrumento		;7f0c   ; no: un byte del instrumento
	pop ix		;7f0f   ; IX otra vez, como en 0x7F00
	inc bc			;7f11   ; BC, uno mas
	ld (ix+00ch),000h		;7f12
	ld (ix+00dh),000h		;7f16
	ld (ix+010h),000h		;7f1a
	ld (ix+011h),000h		;7f1e
	ld (ix+012h),000h		;7f22
	ld (ix+02ah),000h		;7f26
	ld (ix+02bh),000h		;7f2a
	ld (ix+02ch),000h		;7f2e
	jp lee_la_partitura		;7f32   ; hasta dar con una nota
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;7f35   ; BC, uno mas
	ld a,(0819ch)		;7f36   ; que envolventes se repiten
	res 2,a		;7f39   ; quita el bit 2 de que envolventes se repiten
	ld (0819ch),a		;7f3b   ; guarda que envolventes se repiten
	ld a,(bc)			;7f3e
	ld de,00006h		;7f3f
	call multiplica		;7f42   ; HL = A por DE
	ld de,08212h		;7f45   ; dos de seis
	add hl,de			;7f48   ; HL + dos de seis
	ld iy,08192h		;7f49   ; las cuentas del ruido
	ld (iy+000h),000h		;7f4d   ; espera del ruido, a cero
	ld (iy+001h),000h		;7f51   ; espera del ruido, parte 2, a cero
	ld d,006h		;7f55
un_byte_del_ruido:		; Un byte del ruido
	ld a,(hl)			;7f57   ; lee el byte que toca
	ld (iy+004h),a		;7f58
	inc hl			;7f5b   ; HL al byte siguiente, para la proxima
	inc iy		;7f5c   ; IY al byte siguiente
	dec d			;7f5e
	jr nz,un_byte_del_ruido		;7f5f   ; no: un byte del ruido
	xor a			;7f61   ; A a cero, para lo que suma su envolvente
	ld (0819eh),a		;7f62   ; guarda lo que suma su envolvente
	inc bc			;7f65   ; BC, uno mas
	ld a,(080fbh)		;7f66   ; que voz es
	ld (0819fh),a		;7f69   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;7f6c   ; hasta dar con una nota
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;7f6f   ; guarda DE: se saca mas adelante, en otra parte
	cpl			;7f70
	ld e,a			;7f71
	ld d,009h		;7f72
	ld a,(080fbh)		;7f74   ; que voz es
corre_los_bits_de_la_voz:		; Corre los bits de la voz
	dec a			;7f77
	jp m,junta_la_mezcla		;7f78   ; salta: junta la mezcla
	scf			;7f7b   ; acarreo: corre_los_bits_de_la_voz dice que no
	rl e		;7f7c   ; E: a la izquierda, con el acarreo
	sla d		;7f7e   ; D: x 2
	jr corre_los_bits_de_la_voz		;7f80   ; corre los bits de la voz
junta_la_mezcla:		; Junta la mezcla
	ld a,(08104h)		;7f82   ; la mezcla de los canales
	or d			;7f85   ; la mezcla de los canales, junto con D
	and e			;7f86   ; la mezcla de los canales, solo lo comun con E
	ld (08104h),a		;7f87   ; guarda la mezcla de los canales
	pop de			;7f8a   ; saca DE, que se guardo antes de llegar aqui
	ret			;7f8b   ; fin de junta_la_mezcla
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(080fbh)		;7f8c   ; que voz es
	inc bc			;7f8f   ; BC, uno mas
	add a,a			;7f90   ; x 2: que voz es
	ld l,a			;7f91   ; que voz es + que voz es, a L
	ld h,000h		;7f92
	ld a,(bc)			;7f94
	inc bc			;7f95   ; BC, uno mas
	ld de,081a0h		;7f96   ; donde vuelve cada frase
	add hl,de			;7f99   ; HL + donde vuelve cada frase
	ld (hl),c			;7f9a   ; guarda C en donde vuelve cada frase
	inc hl			;7f9b   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;7f9c   ; guarda B en donde vuelve cada frase
	ld hl,0821eh		;7f9d   ; la lista, y las frases
	call palabra_de_una_tabla		;7fa0   ; HL, y A el numero
	ld b,h			;7fa3
	ld c,l			;7fa4
	jp lee_la_partitura		;7fa5   ; hasta dar con una nota
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(080fbh)		;7fa8   ; que voz es
	add a,a			;7fab   ; x 2: que voz es
	ld l,a			;7fac   ; que voz es + que voz es, a L
	ld h,000h		;7fad
	ld de,081a0h		;7faf   ; donde vuelve cada frase
	add hl,de			;7fb2   ; HL + donde vuelve cada frase
	ld c,(hl)			;7fb3   ; C, byte bajo de la direccion leida
	inc hl			;7fb4   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;7fb5   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;7fb6   ; hasta dar con una nota
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;7fb9   ; BC, uno mas
	call transporte_de_esta_voz		;7fba   ; HL, donde se guarda
	ld a,(bc)			;7fbd
	inc bc			;7fbe   ; BC, uno mas
	ld (hl),a			;7fbf   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;7fc0   ; hasta dar con una nota
transporte_de_esta_voz:		; HL, donde se guarda
	ld a,(080fbh)		;7fc3   ; que voz es
	ld l,a			;7fc6   ; que voz es, a L
	ld h,000h		;7fc7
	ld de,081a6h		;7fc9   ; el transporte de cada voz
	add hl,de			;7fcc   ; HL + el transporte de cada voz
	ret			;7fcd   ; fin de transporte_de_esta_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;7fce
	and a			;7fd1   ; mira si A es cero
	ret z			;7fd2   ; sale de multiplica si es cero
	push bc			;7fd3   ; guarda BC: el bucle lo gasta
	ld b,008h		;7fd4   ; 8 vueltas
un_bit_del_producto:		; Un bit del producto
	srl a		;7fd6   ; A: entre 2
	jr nc,dobla_de		;7fd8   ; no: dobla de
	add hl,de			;7fda   ; HL + DE
dobla_de:		; Dobla de
	sla e		;7fdb   ; E: x 2
	rl d		;7fdd   ; D: a la izquierda, con el acarreo
	djnz un_bit_del_producto		;7fdf   ; repite desde 0x7FD6, 8 vueltas
	pop bc			;7fe1   ; BC otra vez, como en 0x7FD3
	ret			;7fe2   ; fin de dobla_de
divide:		; La cuenta del tempo
	push af			;7fe3   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;7fe4
	ld a,b			;7fe7
	ld b,010h		;7fe8   ; 16 vueltas
un_bit_de_la_division:		; Un bit de la division
	rl c		;7fea   ; C: a la izquierda, con el acarreo
	rla			;7fec   ; A: a la izquierda, con el acarreo
	adc hl,hl		;7fed   ; HL + HL
	sbc hl,de		;7fef   ; HL - DE
	jr nc,no_cabe		;7ff1   ; no: no cabe
	add hl,de			;7ff3   ; HL + DE
no_cabe:		; No cabe
	ccf			;7ff4   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz un_bit_de_la_division		;7ff5   ; repite desde 0x7FEA, 16 vueltas
	rl c		;7ff7   ; C: a la izquierda, con el acarreo
	rla			;7ff9   ; A: a la izquierda, con el acarreo
	ld b,a			;7ffa
	pop af			;7ffb   ; A y banderas otra vez, como en 0x7FE3
	ret			;7ffc   ; fin de no_cabe
palabra_de_una_tabla:		; HL, y A el numero
	push af			;7ffd   ; guarda A y banderas: hace falta para otra cosa (dos bytes por palabra)
	add a,a			;7ffe   ; dos bytes por palabra
	add a,l			;7fff
	ld l,a			;8000
	jr nc,lee_la_palabra		;8001   ; no: lee la palabra
	inc h			;8003
lee_la_palabra:		; Lee la palabra
	ld a,(hl)			;8004   ; lee el byte que toca
	inc hl			;8005   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;8006
	ld l,a			;8007
	pop af			;8008   ; A y banderas otra vez, como en 0x7FFD
	ret			;8009   ; fin de lee_la_palabra
calla_el_psg:		; Nadie la llama
	ld c,0fdh		;800a
	ld hl,080fdh		;800c   ; la copia de los registros del PSG
	xor a			;800f   ; A a cero, y sin acarreo
	ld d,00bh		;8010
un_registro_a_cero:		; Un registro a cero
	push af			;8012   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	out (0a0h),a		;8013   ; elige el registro del PSG
	ld a,(hl)			;8015   ; lee la copia de los registros del PSG
	out (0a1h),a		;8016   ; su valor
	pop af			;8018   ; A y banderas otra vez, como en 0x8012
	inc a			;8019
	inc hl			;801a   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;801b
	jr nz,un_registro_a_cero		;801c   ; no: un registro a cero
	ret			;801e   ; fin de un_registro_a_cero

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x801f..0x80df  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; 801f  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; 802f  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; 803f  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; 804f  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; 805f  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; 806f  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; 807f  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; 808f  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; 809f  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; 80af  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; 80bf  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; 80cf  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x80df..0x80fb  (28 bytes)
DATA_ordenes_de_la_musica:
	defb 049h,07eh,067h,07eh,0c9h,07eh,052h,07eh,0c5h,07eh,097h,07eh,0ech,07eh,0b1h,07eh	; 80df  I~g~.~R~.~.~.~.~
	defb 035h,07fh,0d8h,07eh,072h,07eh,08ch,07fh,0a8h,07fh,0b9h,07fh	; 80ef  5..~r~......

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x80fb..0x81a9  (174 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 80fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 810b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 811b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 812b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 813b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 814b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 815b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 816b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 817b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 818b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 819b  ..............

; ----------------------------------------------------------------------
; DATOS instrumentos: Siete de 15 bytes
;   0x81a9..0x8212  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 81a9  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h,003h,00ah	; 81b9  ................
	defb 000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h	; 81c9  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 81d9  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 81e9  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h,000h,0feh	; 81f9  ................
	defb 001h,000h,000h,000h,002h,001h,000h,000h,000h	; 8209  .........

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos de seis
;   0x8212..0x821e  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,000h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 8212  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: La lista, y las frases
;   0x821e..0x8743  (1317 bytes)
DATA_frases_de_la_musica:
	defb 046h,082h,078h,082h,0a3h,082h,0aah,082h,0c5h,082h,0e0h,082h,01ah,083h,065h,083h	; 821e  F.x...........e.
	defb 074h,083h,020h,084h,06ch,084h,007h,085h,057h,085h,06eh,086h,046h,082h,046h,082h	; 822e  t. .l...W.n.F.F.
	defb 046h,082h,046h,082h,046h,082h,046h,082h,086h,003h,081h,001h,083h,01eh,018h,083h	; 823e  F.F.F.F.........
	defb 00ah,018h,083h,01eh,017h,083h,00ah,017h,083h,01eh,015h,083h,00ah,015h,083h,01eh	; 824e  ................
	defb 013h,083h,00ah,013h,083h,00ah,011h,011h,011h,011h,010h,010h,010h,010h,011h,011h	; 825e  ................
	defb 011h,083h,014h,013h,083h,00ah,013h,013h,013h,08ch,086h,000h,081h,001h,083h,014h	; 826e  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,086h,000h,081h,008h,00ch,081h,001h	; 827e  ................
	defb 00ch,081h,008h,00ch,081h,001h,00ch,081h,008h,083h,00ah,00ch,083h,014h,084h,083h	; 828e  ................
	defb 00ah,00ch,00ch,00ch,08ch,083h,050h,084h,084h,084h,084h,08ch,083h,00ah,086h,000h	; 829e  ......P.........
	defb 081h,001h,00ch,084h,086h,000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h	; 82ae  ................
	defb 086h,000h,081h,008h,00ch,084h,08ch,083h,00ah,086h,000h,081h,001h,00ch,084h,086h	; 82be  ................
	defb 000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h,086h,000h,081h,008h,00ch	; 82ce  ................
	defb 00ch,08ch,086h,003h,081h,001h,083h,00ah,084h,083h,00ah,040h,03eh,083h,014h,040h	; 82de  ...........@>..@
	defb 083h,00ah,040h,03eh,083h,014h,040h,083h,00ah,040h,03eh,083h,014h,040h,083h,00ah	; 82ee  ..@>..@..@>..@..
	defb 040h,03eh,040h,083h,014h,03ch,03ch,037h,037h,083h,00ah,035h,037h,039h,083h,014h	; 82fe  @>@..<<77..579..
	defb 037h,083h,00ah,037h,083h,005h,037h,037h,083h,00ah,037h,08ch,083h,00ah,018h,083h	; 830e  7..7..77..7.....
	defb 005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h,024h,024h,083h,00ah,018h	; 831e  .$$....$...$$...
	defb 024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,013h,013h,083h	; 832e  $...$$...$......
	defb 00ah,015h,017h,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h	; 833e  ......$$....$...
	defb 024h,024h,083h,00ah,018h,024h,083h,005h,018h,024h,024h,024h,018h,024h,024h,018h	; 834e  $$...$...$$$.$$.
	defb 083h,00ah,018h,013h,015h,017h,08ch,086h,004h,081h,001h,083h,096h,03ch,083h,005h	; 835e  .............<..
	defb 037h,03ch,083h,0a0h,040h,08ch,083h,014h,084h,037h,035h,034h,083h,00ah,032h,083h	; 836e  7<..@....754..2.
	defb 014h,034h,083h,046h,034h,083h,014h,034h,083h,00ah,032h,034h,032h,083h,06eh,030h	; 837e  .4.F4..4..242.n0
	defb 083h,014h,040h,040h,041h,083h,00ah,043h,083h,014h,03ch,083h,03ch,03ch,083h,00ah	; 838e  ..@@A..C..<.<<..
	defb 045h,045h,040h,045h,040h,03eh,083h,06eh,040h,083h,014h,041h,041h,083h,00ah,041h	; 839e  EE@E@>.n@..AA..A
	defb 041h,043h,083h,014h,03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h	; 83ae  AC..>.(>..>..@@.
	defb 00ah,03eh,040h,03eh,083h,032h,03ch,083h,00ah,03bh,03ch,03bh,037h,083h,014h,035h	; 83be  .>@>.2<..;<;7..5
	defb 035h,083h,00ah,035h,033h,035h,083h,028h,037h,083h,00ah,037h,040h,03eh,03ch,083h	; 83ce  5..535.(7..7@><.
	defb 050h,03ch,083h,06eh,03ah,083h,014h,041h,041h,083h,00ah,041h,041h,043h,083h,014h	; 83de  P<.n:..AA..AAC..
	defb 03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h,00ah,03eh,040h,03eh	; 83ee  >.(>..>..@@..>@>
	defb 083h,032h,03ch,083h,00ah,045h,040h,03ch,040h,083h,014h,041h,041h,083h,00ah,045h	; 83fe  .2<..E@<@..AA..E
	defb 047h,045h,083h,028h,043h,083h,00ah,043h,043h,045h,047h,083h,050h,03ch,083h,05ah	; 840e  GE.(C..CCEG.P<.Z
	defb 03ah,08ch,083h,00ah,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h	; 841e  :......$$....$..
	defb 005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h	; 842e  .$$...$...$$...$
	defb 018h,083h,005h,013h,013h,083h,00ah,015h,017h,015h,083h,005h,021h,021h,015h,015h	; 843e  ............!!..
	defb 083h,00ah,021h,015h,083h,005h,021h,021h,083h,00ah,015h,021h,083h,005h,015h,015h	; 844e  ..!...!!...!....
	defb 015h,021h,021h,015h,015h,083h,00fh,021h,083h,00ah,015h,021h,015h,08ch,083h,00ah	; 845e  .!!....!...!....
	defb 011h,083h,005h,01dh,01dh,011h,011h,083h,00ah,01dh,011h,083h,005h,01dh,01dh,083h	; 846e  ................
	defb 00ah,011h,01dh,013h,083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h	; 847e  ................
	defb 01fh,01fh,083h,00ah,013h,01fh,010h,083h,005h,01ch,01ch,010h,01ch,083h,00ah,010h	; 848e  ................
	defb 010h,083h,005h,01ch,01ch,083h,00ah,010h,01ch,015h,083h,005h,021h,021h,083h,00ah	; 849e  ............!!..
	defb 015h,021h,015h,083h,005h,021h,021h,013h,01fh,083h,00ah,013h,00eh,083h,005h,01ah	; 84ae  .!...!!.........
	defb 01ah,00eh,00eh,083h,00ah,01ah,00eh,083h,005h,01ah,01ah,083h,00ah,00eh,01ah,013h	; 84be  ................
	defb 083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h,01fh,01fh,083h,00ah	; 84ce  ................
	defb 013h,01fh,018h,083h,005h,024h,024h,018h,024h,083h,00ah,024h,018h,083h,005h,024h	; 84de  .....$$.$..$...$
	defb 024h,083h,00ah,018h,01ch,024h,083h,005h,018h,024h,083h,00ah,024h,018h,024h,083h	; 84ee  $....$...$..$.$.
	defb 005h,018h,018h,024h,018h,083h,00ah,024h,08ch,083h,00ah,086h,000h,081h,001h,00ch	; 84fe  ...$...$........
	defb 084h,081h,008h,00ch,084h,081h,001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch	; 850e  ................
	defb 084h,081h,008h,00ch,083h,005h,084h,00ch,083h,00ah,081h,001h,00ch,081h,008h,00ch	; 851e  ................
	defb 083h,005h,00ch,00ch,083h,00ah,00ch,081h,001h,00ch,084h,081h,008h,00ch,084h,081h	; 852e  ................
	defb 001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch,081h,008h,00ch,00ch,084h,00ch	; 853e  ................
	defb 083h,005h,00ch,00ch,00ch,00ch,00ch,00ch,08ch,083h,014h,011h,011h,011h,011h,013h	; 854e  ................
	defb 013h,013h,083h,00ah,013h,083h,005h,013h,013h,083h,014h,011h,011h,011h,011h,013h	; 855e  ................
	defb 013h,083h,00ah,013h,013h,015h,013h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah	; 856e  ................
	defb 011h,083h,005h,01dh,01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h	; 857e  ................
	defb 00ah,013h,083h,005h,01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h	; 858e  ................
	defb 00ah,013h,01fh,083h,005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h	; 859e  ..........!.!.!.
	defb 083h,005h,021h,021h,083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h	; 85ae  ..!!...!.!...!!.
	defb 021h,021h,021h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 85be  !!!.............
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 85ce  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 85de  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 85ee  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 85fe  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 860e  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 861e  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 862e  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 863e  ................
	defb 005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h,083h,005h,021h,021h	; 864e  ......!.!.!...!!
	defb 083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h,021h,021h,021h,08ch	; 865e  ...!.!...!!.!!!.
	defb 083h,014h,084h,035h,083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h	; 866e  ...5..5..5..44..
	defb 032h,083h,046h,032h,083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h	; 867e  2.F2..5..579.(7.
	defb 00ah,03bh,083h,014h,03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h	; 868e  .;..<.(;..55..55
	defb 037h,083h,014h,03bh,083h,032h,037h,083h,00ah,03ch,03bh,039h,083h,005h,03bh,083h	; 869e  7..;.27..<;9..;.
	defb 00fh,03ch,083h,00ah,03bh,037h,083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,039h	; 86ae  .<..;7..;..<..;9
	defb 083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,037h,083h,01eh,034h,083h,014h,035h	; 86be  ..;..<..;7..4..5
	defb 083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h,032h,083h,046h,032h	; 86ce  ..5..5..44..2.F2
	defb 083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h,00ah,03bh,083h,014h	; 86de  ..5..579.(7..;..
	defb 03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h,039h,03bh,03ch,083h	; 86ee  <.(;..55..559;<.
	defb 032h,03eh,083h,00ah,045h,040h,03eh,083h,005h,040h,083h,00fh,045h,083h,00ah,040h	; 86fe  2>..E@>..@..E..@
	defb 03eh,083h,005h,03ch,083h,00fh,045h,083h,00ah,040h,03eh,083h,005h,040h,083h,02dh	; 870e  >..<..E..@>..@.-
	defb 045h,08ch,085h,064h,080h,006h,08dh,00ch,08bh,000h,08bh,000h,08bh,006h,08bh,009h	; 871e  E..d............
	defb 08bh,009h,08bh,00ah,08bh,00ah,08bh,002h,08bh,009h,08bh,009h,08bh,00ah,08bh,00ah	; 872e  ................
	defb 08bh,00ch,08bh,002h,082h	; 873e

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_2: Partitura de la voz 2
;   0x8743..0x87da  (151 bytes)
DATA_partitura_de_la_voz_2:
	defb 085h,064h,080h,00eh,08dh,000h,08bh,001h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 8743  .d..............
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 8753  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 8763  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 8773  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,00bh,08bh,003h,08bh,003h,08bh,003h	; 8783  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; 8793  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; 87a3  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,001h,08bh,003h,08bh,003h	; 87b3  ................
	defb 08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h	; 87c3  ................
	defb 08bh,003h,08bh,004h,08bh,00bh,082h	; 87d3

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_3: Partitura de la voz 3
;   0x87da..0x87f1  (23 bytes)
DATA_partitura_de_la_voz_3:
	defb 085h,064h,080h,009h,08dh,000h,08bh,002h,08bh,005h,08bh,007h,08bh,008h,08bh,002h	; 87da  .d..............
	defb 08bh,008h,08bh,00dh,08bh,002h,082h	; 87ea

; ----------------------------------------------------------------------
; DATOS mapa_del_recorrido: Que bloque va en cada sitio; con el bit 7, del
;   reves
;   0x87f1..0x9d6d  (5500 bytes)
DATA_mapa_del_recorrido:
	defb 014h,041h,044h,033h,033h,01ah,034h,03fh,041h,000h,000h,000h,000h,000h,000h,000h	; 87f1  .AD33.4?A.......
	defb 000h,000h,000h,000h,000h,000h,014h,032h,031h,033h,033h,01ah,034h,030h,042h,000h	; 8801  .......2133.40B.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,042h,032h,044h	; 8811  .............B2D
	defb 033h,033h,01ah,034h,03fh,022h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8821  33.4?"B.........
	defb 000h,000h,014h,041h,044h,033h,033h,01ah,034h,03fh,041h,000h,000h,000h,000h,000h	; 8831  ...AD33.4?A.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,042h,044h,035h,036h,01ah,034h,03fh	; 8841  .........BD56.4?
	defb 022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,032h	; 8851  "..............2
	defb 044h,033h,033h,01ah,034h,030h,022h,042h,000h,000h,000h,000h,000h,000h,000h,000h	; 8861  D33.40"B........
	defb 000h,000h,000h,000h,014h,041h,044h,033h,033h,01ah,034h,03fh,041h,000h,000h,000h	; 8871  .....AD33.4?A...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,032h,031h,033h,033h,01ah	; 8881  ...........2133.
	defb 034h,030h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8891  40".............
	defb 014h,042h,044h,033h,033h,01ah,034h,03fh,042h,000h,000h,000h,000h,000h,000h,000h	; 88a1  .BD33.4?B.......
	defb 000h,000h,000h,000h,000h,000h,013h,041h,032h,031h,033h,033h,01ah,034h,03fh,041h	; 88b1  .......A2133.4?A
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,042h,032h,044h	; 88c1  .............B2D
	defb 033h,033h,01ah,034h,03fh,020h,041h,000h,041h,000h,000h,000h,000h,000h,000h,000h	; 88d1  33.4? A.A.......
	defb 000h,000h,013h,041h,032h,044h,033h,033h,019h,006h,02fh,027h,028h,042h,000h,000h	; 88e1  ...A2D33../'(B..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,041h,038h,01ch,033h,033h,033h,033h	; 88f1  .........A8.3333
	defb 008h,009h,029h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,042h	; 8901  ..)A...........B
	defb 041h,01dh,015h,033h,033h,033h,033h,00ah,02ah,022h,042h,000h,000h,000h,000h,000h	; 8911  A..3333.*"B.....
	defb 000h,000h,000h,000h,015h,042h,039h,018h,00dh,00eh,012h,033h,033h,043h,041h,000h	; 8921  .....B9....33CA.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,041h,032h,040h,034h,034h	; 8931  ...........A2@44
	defb 034h,00fh,033h,033h,024h,042h,041h,000h,041h,000h,000h,000h,000h,000h,000h,000h	; 8941  4.33$BA.A.......
	defb 015h,041h,02eh,034h,034h,034h,01fh,033h,033h,043h,041h,000h,042h,000h,000h,041h	; 8951  .A.444.33CA.B..A
	defb 000h,000h,000h,000h,000h,000h,014h,041h,032h,040h,034h,034h,034h,01fh,033h,033h	; 8961  .......A2@444.33
	defb 043h,020h,041h,021h,041h,000h,000h,000h,000h,000h,000h,000h,016h,034h,034h,034h	; 8971  C A!A........444
	defb 034h,01fh,033h,033h,026h,025h,025h,027h,028h,042h,000h,000h,000h,000h,000h,000h	; 8981  4.33&%%'(B......
	defb 000h,000h,016h,034h,034h,034h,034h,016h,013h,033h,033h,033h,033h,008h,009h,029h	; 8991  ...4444..3333..)
	defb 041h,000h,000h,000h,000h,000h,000h,000h,016h,032h,040h,034h,034h,034h,014h,015h	; 89a1  A........2@444..
	defb 033h,033h,033h,033h,00ah,02ah,022h,042h,000h,000h,000h,000h,000h,000h,016h,032h	; 89b1  3333.*"B.......2
	defb 040h,034h,034h,034h,017h,018h,00ch,00ch,012h,033h,033h,043h,022h,041h,000h,000h	; 89c1  @444.....33C"A..
	defb 000h,000h,000h,000h,015h,041h,032h,02eh,034h,034h,034h,034h,034h,034h,034h,00fh	; 89d1  .....A2.4444444.
	defb 033h,033h,024h,041h,000h,000h,000h,000h,000h,000h,016h,032h,040h,004h,005h,010h	; 89e1  33$A.......2@...
	defb 006h,010h,006h,010h,011h,033h,033h,043h,022h,042h,000h,000h,000h,000h,000h,000h	; 89f1  .....33C"B......
	defb 016h,041h,040h,003h,007h,033h,033h,033h,033h,033h,033h,033h,08ah,02dh,041h,000h	; 8a01  .A@..3333333.-A.
	defb 000h,000h,000h,000h,000h,000h,015h,042h,032h,037h,002h,033h,033h,033h,033h,033h	; 8a11  .......B27.33333
	defb 033h,033h,02bh,02ch,042h,000h,000h,000h,000h,000h,000h,000h,016h,041h,044h,033h	; 8a21  33+,B........AD3
	defb 033h,01bh,00dh,00eh,03dh,022h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a31  3...=".A........
	defb 000h,000h,016h,032h,031h,033h,033h,01eh,034h,034h,03fh,041h,042h,000h,042h,041h	; 8a41  ...2133.44?AB.BA
	defb 000h,000h,000h,000h,000h,000h,000h,000h,015h,041h,032h,044h,033h,033h,01ah,034h	; 8a51  .........A2D33.4
	defb 034h,03fh,022h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,016h,042h	; 8a61  4?"B...........B
	defb 031h,033h,033h,01ah,034h,034h,030h,022h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a71  133.440"........
	defb 000h,000h,000h,000h,016h,041h,044h,033h,033h,01ah,034h,034h,03fh,020h,041h,042h	; 8a81  .....AD33.44? AB
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,016h,032h,044h,033h,033h,019h	; 8a91  ...........2D33.
	defb 006h,010h,02fh,027h,028h,042h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8aa1  ../'(BA.........
	defb 016h,041h,038h,01ch,033h,033h,033h,033h,033h,008h,009h,029h,000h,000h,000h,000h	; 8ab1  .A8.33333..)....
	defb 000h,000h,000h,000h,000h,000h,015h,042h,000h,042h,01dh,015h,033h,033h,033h,033h	; 8ac1  .......B.B..3333
	defb 033h,00ah,02ah,042h,000h,000h,000h,000h,000h,000h,000h,000h,017h,041h,039h,018h	; 8ad1  3.*B.........A9.
	defb 00ch,00dh,00eh,012h,033h,033h,043h,022h,041h,000h,000h,000h,000h,000h,000h,000h	; 8ae1  ....33C"A.......
	defb 000h,000h,017h,042h,040h,034h,034h,034h,034h,00fh,033h,033h,043h,041h,000h,042h	; 8af1  ...B@4444.33CA.B
	defb 042h,000h,000h,000h,000h,000h,000h,000h,017h,032h,040h,034h,034h,034h,034h,01fh	; 8b01  B........2@4444.
	defb 033h,033h,024h,020h,042h,000h,042h,000h,000h,000h,000h,000h,000h,000h,017h,041h	; 8b11  33$ B.B........A
	defb 02eh,034h,034h,034h,034h,01fh,033h,033h,026h,027h,028h,041h,000h,000h,000h,000h	; 8b21  .4444.33&'(A....
	defb 000h,000h,000h,000h,017h,032h,040h,034h,034h,034h,034h,016h,013h,033h,033h,008h	; 8b31  .....2@4444..33.
	defb 009h,029h,042h,000h,000h,000h,000h,000h,000h,000h,017h,032h,02eh,000h,000h,034h	; 8b41  .)B........2...4
	defb 034h,034h,014h,015h,033h,033h,00ah,02ah,022h,000h,000h,000h,000h,000h,000h,000h	; 8b51  44..33.*".......
	defb 01bh,034h,034h,034h,017h,018h,012h,033h,033h,043h,041h,000h,000h,000h,000h,000h	; 8b61  .444...33CA.....
	defb 000h,000h,000h,000h,000h,000h,01bh,034h,034h,034h,034h,034h,00fh,033h,033h,024h	; 8b71  .......44444.33$
	defb 022h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ah,034h,034h,034h	; 8b81  "B...........444
	defb 034h,004h,005h,011h,033h,033h,043h,022h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b91  4...33C"........
	defb 000h,000h,017h,034h,034h,034h,034h,034h,034h,034h,003h,007h,033h,033h,08ah,02dh	; 8ba1  ...4444444..33.-
	defb 041h,000h,000h,000h,000h,000h,000h,000h,016h,034h,034h,034h,034h,034h,034h,034h	; 8bb1  A........4444444
	defb 001h,002h,033h,033h,02bh,02ch,041h,000h,000h,000h,000h,000h,000h,000h,016h,034h	; 8bc1  ..33+,A........4
	defb 034h,034h,004h,005h,006h,006h,011h,033h,033h,023h,041h,042h,000h,000h,000h,000h	; 8bd1  44.....33#AB....
	defb 000h,000h,000h,000h,016h,034h,034h,034h,003h,007h,033h,033h,033h,033h,08ah,02dh	; 8be1  .....444..3333.-
	defb 000h,000h,041h,000h,000h,000h,000h,000h,000h,000h,016h,034h,034h,001h,002h,033h	; 8bf1  ..A........44..3
	defb 033h,033h,033h,02bh,02ch,042h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8c01  333+,BA.........
	defb 016h,034h,034h,01fh,033h,033h,023h,020h,041h,042h,041h,000h,000h,000h,000h,000h	; 8c11  .44.33# ABA.....
	defb 000h,000h,000h,000h,000h,000h,015h,034h,034h,034h,01fh,033h,033h,026h,027h,028h	; 8c21  .......444.33&'(
	defb 041h,042h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,015h,034h,034h,034h	; 8c31  AB.A.........444
	defb 016h,013h,033h,033h,008h,009h,029h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8c41  ..33..).........
	defb 000h,000h,015h,034h,034h,034h,034h,014h,015h,033h,033h,00ah,02ah,041h,042h,000h	; 8c51  ...4444..33.*AB.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,013h,042h,041h,034h,034h,034h,034h,017h	; 8c61  .........BA4444.
	defb 018h,012h,033h,033h,043h,022h,041h,000h,000h,000h,000h,000h,000h,000h,013h,041h	; 8c71  ..33C"A........A
	defb 039h,034h,034h,034h,034h,034h,034h,00fh,033h,033h,043h,022h,042h,000h,000h,000h	; 8c81  9444444.33C"B...
	defb 000h,000h,000h,000h,012h,042h,041h,040h,034h,034h,034h,034h,034h,034h,01fh,033h	; 8c91  .....BA@444444.3
	defb 033h,024h,041h,000h,041h,000h,000h,000h,000h,000h,012h,041h,042h,02eh,004h,005h	; 8ca1  3$A.A......AB...
	defb 010h,006h,010h,006h,011h,033h,033h,043h,022h,000h,000h,000h,000h,000h,000h,000h	; 8cb1  .....33C".......
	defb 013h,032h,040h,003h,007h,033h,033h,033h,033h,033h,033h,08ah,02dh,042h,000h,000h	; 8cc1  .2@..333333.-B..
	defb 000h,000h,000h,000h,000h,000h,012h,041h,032h,037h,002h,033h,033h,033h,033h,033h	; 8cd1  .......A27.33333
	defb 033h,02bh,02ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,041h,044h,033h	; 8ce1  3+,..........AD3
	defb 033h,01bh,00dh,00eh,00ch,03dh,022h,041h,000h,000h,042h,000h,000h,000h,000h,000h	; 8cf1  3....="A..B.....
	defb 000h,000h,013h,042h,031h,033h,033h,01eh,034h,034h,034h,03fh,022h,042h,041h,000h	; 8d01  ...B133.444?"BA.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,041h,032h,044h,033h,033h,01ah,034h	; 8d11  .........A2D33.4
	defb 034h,034h,030h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,042h	; 8d21  440A...........B
	defb 032h,044h,033h,033h,01ah,034h,034h,034h,03fh,020h,042h,000h,041h,000h,000h,000h	; 8d31  2D33.444? B.A...
	defb 000h,000h,000h,000h,013h,041h,031h,033h,033h,019h,010h,006h,010h,02fh,027h,028h	; 8d41  .....A133..../'(
	defb 041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,041h,000h,038h,01ch,033h	; 8d51  A..........A.8.3
	defb 033h,033h,033h,033h,033h,008h,009h,029h,042h,000h,041h,000h,000h,000h,000h,000h	; 8d61  33333..)B.A.....
	defb 013h,041h,042h,01dh,015h,033h,033h,033h,033h,033h,033h,00ah,02ah,041h,000h,000h	; 8d71  .AB..333333.*A..
	defb 042h,041h,000h,000h,000h,000h,012h,041h,000h,041h,039h,018h,00dh,00eh,00dh,00eh	; 8d81  BA.....A.A9.....
	defb 012h,033h,033h,043h,020h,041h,000h,000h,000h,000h,000h,000h,012h,041h,042h,032h	; 8d91  .33C A.......AB2
	defb 02eh,034h,034h,034h,034h,034h,00fh,033h,033h,026h,027h,028h,042h,041h,000h,000h	; 8da1  .44444.33&'(BA..
	defb 000h,000h,012h,041h,041h,032h,040h,034h,034h,034h,034h,034h,016h,013h,033h,033h	; 8db1  ...AA2@44444..33
	defb 008h,009h,029h,000h,042h,000h,000h,000h,012h,041h,042h,041h,040h,034h,034h,034h	; 8dc1  ..).B....ABA@444
	defb 034h,034h,034h,014h,015h,033h,033h,00ah,02ah,041h,000h,000h,000h,000h,014h,032h	; 8dd1  444..33.*A.....2
	defb 02eh,034h,034h,034h,034h,034h,034h,017h,018h,012h,033h,033h,043h,022h,041h,041h	; 8de1  .444444...33C"AA
	defb 000h,000h,000h,000h,019h,034h,034h,034h,034h,034h,00fh,033h,033h,024h,042h,041h	; 8df1  .....44444.33$BA
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,019h,034h,034h,034h,004h,005h	; 8e01  ...........444..
	defb 011h,033h,033h,043h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e11  .33CAA..........
	defb 019h,034h,034h,034h,003h,007h,033h,033h,08ah,02dh,000h,042h,041h,000h,000h,000h	; 8e21  .444..33.-.BA...
	defb 000h,000h,000h,000h,000h,000h,019h,034h,034h,001h,002h,033h,033h,02bh,02ch,041h	; 8e31  .......44..33+,A
	defb 000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,019h,034h,034h,01fh	; 8e41  .A...........44.
	defb 033h,033h,023h,020h,041h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e51  33# AB..........
	defb 000h,000h,019h,034h,034h,01fh,033h,033h,026h,025h,027h,028h,042h,041h,000h,041h	; 8e61  ...44.33&%'(BA.A
	defb 000h,000h,000h,000h,000h,000h,000h,000h,019h,034h,034h,016h,013h,033h,033h,033h	; 8e71  .........44..333
	defb 008h,009h,029h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,019h,034h	; 8e81  ..)............4
	defb 034h,034h,014h,015h,033h,033h,033h,00ah,02ah,042h,041h,000h,000h,041h,000h,000h	; 8e91  44..333.*BA..A..
	defb 000h,000h,000h,000h,019h,034h,034h,034h,017h,018h,00bh,012h,033h,033h,043h,020h	; 8ea1  .....444....33C 
	defb 042h,000h,041h,000h,000h,000h,000h,000h,000h,000h,019h,034h,034h,034h,034h,034h	; 8eb1  B.A........44444
	defb 034h,00fh,033h,033h,026h,027h,028h,000h,042h,000h,000h,041h,000h,000h,000h,000h	; 8ec1  4.33&'(.B..A....
	defb 019h,034h,034h,034h,034h,034h,034h,016h,013h,033h,033h,008h,009h,028h,000h,041h	; 8ed1  .444444..33..(.A
	defb 000h,042h,000h,000h,000h,000h,019h,034h,034h,034h,034h,034h,034h,034h,014h,015h	; 8ee1  .B.....4444444..
	defb 033h,033h,00ah,02ah,041h,042h,041h,000h,000h,042h,041h,000h,01bh,034h,034h,034h	; 8ef1  33.*ABA..BA..444
	defb 034h,034h,017h,018h,012h,033h,033h,043h,020h,041h,042h,000h,041h,000h,000h,000h	; 8f01  44...33C AB.A...
	defb 000h,000h,01ch,034h,034h,034h,034h,034h,034h,00fh,033h,033h,026h,025h,025h,027h	; 8f11  ...444444.33&%%'
	defb 028h,042h,000h,041h,000h,041h,000h,000h,01dh,034h,034h,034h,034h,034h,016h,013h	; 8f21  (B.A.A...44444..
	defb 033h,033h,033h,033h,008h,009h,029h,041h,000h,042h,000h,000h,000h,000h,01eh,034h	; 8f31  3333..)A.B.....4
	defb 034h,034h,034h,034h,014h,015h,033h,033h,033h,033h,00ah,02ah,022h,041h,000h,000h	; 8f41  4444..3333.*"A..
	defb 000h,000h,000h,000h,01fh,034h,034h,034h,034h,017h,018h,00bh,00bh,012h,033h,033h	; 8f51  .....4444.....33
	defb 043h,041h,042h,041h,000h,000h,000h,000h,000h,000h,01fh,034h,034h,034h,034h,034h	; 8f61  CABA.......44444
	defb 034h,034h,034h,00fh,033h,033h,043h,022h,041h,000h,000h,000h,000h,000h,000h,000h	; 8f71  444.33C"A.......
	defb 01fh,034h,034h,034h,034h,034h,034h,034h,034h,03ch,033h,033h,024h,042h,041h,000h	; 8f81  .44444444<33$BA.
	defb 042h,000h,000h,000h,000h,000h,01eh,034h,034h,034h,034h,004h,005h,006h,006h,03ah	; 8f91  B......4444....:
	defb 03bh,033h,08ah,02dh,041h,041h,000h,000h,000h,000h,000h,000h,01eh,034h,034h,034h	; 8fa1  ;3.-AA.......444
	defb 034h,003h,007h,033h,033h,033h,033h,03eh,02ch,041h,041h,000h,000h,000h,000h,000h	; 8fb1  4..3333>,AA.....
	defb 000h,000h,01eh,034h,034h,034h,001h,002h,033h,033h,033h,033h,02bh,02ch,041h,041h	; 8fc1  ...444..3333+,AA
	defb 042h,041h,000h,000h,000h,000h,000h,000h,01eh,034h,034h,034h,01fh,033h,033h,023h	; 8fd1  BA.......444.33#
	defb 020h,041h,041h,041h,041h,042h,041h,041h,000h,000h,000h,000h,000h,000h,01eh,034h	; 8fe1   AAAABAA.......4
	defb 034h,034h,01fh,033h,033h,026h,027h,028h,041h,042h,041h,041h,041h,041h,000h,000h	; 8ff1  44.33&'(ABAAAA..
	defb 000h,000h,000h,000h,01eh,034h,034h,034h,016h,013h,033h,033h,008h,009h,029h,041h	; 9001  .....444..33..)A
	defb 041h,042h,041h,041h,000h,000h,000h,000h,000h,000h,01fh,034h,034h,034h,014h,015h	; 9011  ABAA.......444..
	defb 033h,033h,00ah,02ah,042h,041h,041h,042h,041h,000h,000h,000h,000h,000h,000h,000h	; 9021  33.*BAABA.......
	defb 01fh,034h,034h,034h,017h,018h,012h,033h,033h,024h,020h,000h,041h,041h,041h,000h	; 9031  .444...33$ .AAA.
	defb 000h,000h,000h,000h,000h,000h,01fh,034h,034h,034h,034h,034h,00fh,033h,033h,026h	; 9041  .......44444.33&
	defb 027h,028h,042h,041h,041h,000h,000h,000h,000h,000h,000h,000h,01fh,034h,034h,034h	; 9051  '(BAA........444
	defb 034h,034h,016h,013h,033h,033h,008h,009h,029h,000h,041h,000h,000h,000h,000h,000h	; 9061  44..33..).A.....
	defb 000h,000h,020h,034h,034h,034h,034h,034h,014h,015h,033h,033h,00ah,02ah,022h,041h	; 9071  .. 44444..33.*"A
	defb 000h,000h,000h,000h,000h,000h,000h,000h,021h,034h,034h,034h,034h,017h,018h,012h	; 9081  ........!4444...
	defb 033h,033h,043h,042h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,021h,034h	; 9091  33CBA.........!4
	defb 034h,034h,034h,034h,034h,00fh,0b3h,0b3h,024h,022h,041h,000h,000h,000h,000h,000h	; 90a1  44444...$"A.....
	defb 000h,000h,000h,000h,020h,034h,034h,034h,034h,034h,034h,034h,03ch,0b3h,0b3h,043h	; 90b1  .... 4444444<..C
	defb 022h,041h,000h,000h,000h,000h,000h,000h,000h,000h,020h,034h,034h,034h,034h,004h	; 90c1  "A........ 4444.
	defb 005h,03ah,03bh,0b3h,08ah,02dh,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h	; 90d1  .:;..-.A........
	defb 01dh,034h,034h,034h,034h,034h,034h,034h,003h,007h,033h,033h,03eh,02ch,041h,000h	; 90e1  .4444444..33>,A.
	defb 042h,000h,000h,000h,000h,000h,01ch,034h,034h,034h,034h,034h,034h,034h,001h,002h	; 90f1  B......4444444..
	defb 033h,033h,02bh,02ch,041h,000h,000h,000h,000h,000h,000h,000h,01ch,034h,034h,034h	; 9101  33+,A........444
	defb 004h,005h,006h,010h,011h,033h,033h,023h,022h,042h,000h,042h,000h,000h,000h,000h	; 9111  .....33#"B.B....
	defb 000h,000h,01ch,034h,034h,034h,003h,007h,033h,033h,033h,033h,08ah,02dh,042h,041h	; 9121  ...444..3333.-BA
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01bh,034h,034h,034h,001h,002h,033h,033h	; 9131  .........444..33
	defb 033h,033h,02bh,02ch,041h,000h,000h,000h,041h,000h,000h,000h,000h,000h,01bh,034h	; 9141  33+,A...A......4
	defb 034h,034h,01fh,033h,033h,023h,020h,041h,042h,041h,000h,042h,041h,000h,000h,000h	; 9151  44.33# ABA.BA...
	defb 000h,000h,000h,000h,01bh,034h,034h,034h,01fh,033h,033h,026h,027h,028h,000h,041h	; 9161  .....444.33&'(.A
	defb 042h,041h,000h,000h,000h,000h,000h,000h,000h,000h,01bh,034h,034h,034h,016h,013h	; 9171  BA.........444..
	defb 033h,033h,008h,009h,029h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9181  33..)B..........
	defb 01bh,034h,034h,034h,034h,014h,015h,033h,033h,00ah,02ah,022h,041h,000h,000h,000h	; 9191  .4444..33.*"A...
	defb 000h,000h,000h,000h,000h,000h,014h,032h,02eh,000h,000h,000h,000h,000h,034h,034h	; 91a1  .......2......44
	defb 034h,034h,017h,018h,012h,033h,033h,043h,041h,042h,000h,000h,014h,032h,040h,034h	; 91b1  44...33CAB...2@4
	defb 034h,034h,034h,034h,034h,034h,034h,034h,034h,034h,00fh,033h,033h,024h,022h,041h	; 91c1  4444444444.33$"A
	defb 000h,000h,014h,032h,040h,034h,034h,034h,034h,034h,034h,034h,034h,034h,034h,034h	; 91d1  ...2@44444444444
	defb 03ch,033h,033h,043h,041h,000h,000h,000h,014h,041h,02eh,004h,005h,010h,006h,010h	; 91e1  <33CA....A......
	defb 006h,010h,006h,010h,006h,03ah,03bh,033h,08ah,02dh,042h,041h,000h,000h,013h,041h	; 91f1  .....:;3.-BA...A
	defb 032h,040h,003h,007h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,03eh,02ch	; 9201  2@..3333333333>,
	defb 041h,000h,000h,000h,014h,032h,037h,002h,033h,033h,033h,033h,033h,033h,033h,033h	; 9211  A....27.33333333
	defb 033h,033h,02bh,02ch,042h,000h,000h,000h,000h,000h,014h,041h,044h,033h,033h,01bh	; 9221  33+,B......AD33.
	defb 00dh,00eh,00ch,00dh,00eh,03dh,022h,042h,041h,000h,041h,000h,041h,000h,000h,000h	; 9231  .....="BA.A.A...
	defb 014h,032h,031h,033h,033h,01eh,034h,034h,034h,034h,034h,03fh,041h,000h,042h,000h	; 9241  .2133.44444?A.B.
	defb 000h,042h,000h,000h,000h,000h,013h,041h,032h,044h,033h,033h,01ah,034h,034h,034h	; 9251  .B.....A2D33.444
	defb 034h,034h,030h,022h,041h,000h,041h,000h,000h,000h,000h,000h,014h,041h,044h,033h	; 9261  440"A.A......AD3
	defb 033h,01ah,034h,034h,034h,034h,034h,03fh,041h,000h,000h,000h,041h,000h,000h,000h	; 9271  3.44444?A...A...
	defb 000h,000h,014h,032h,031h,033h,033h,01ah,034h,034h,034h,034h,034h,03fh,020h,042h	; 9281  ...2133.44444? B
	defb 041h,000h,000h,000h,000h,000h,000h,000h,014h,041h,044h,033h,033h,019h,010h,006h	; 9291  A........AD33...
	defb 010h,006h,010h,02fh,027h,028h,042h,000h,000h,000h,000h,000h,000h,000h,015h,038h	; 92a1  .../'(B........8
	defb 01ch,033h,033h,033h,033h,033h,033h,033h,033h,008h,009h,029h,000h,041h,000h,000h	; 92b1  .33333333..).A..
	defb 000h,000h,000h,000h,013h,041h,000h,041h,01dh,015h,033h,033h,033h,033h,033h,033h	; 92c1  .....A.A..333333
	defb 033h,033h,00ah,02ah,041h,000h,000h,000h,000h,000h,014h,041h,041h,039h,018h,00dh	; 92d1  33.*A......AA9..
	defb 00eh,00dh,00eh,00dh,00eh,012h,033h,033h,024h,022h,041h,000h,000h,000h,000h,000h	; 92e1  ......33$"A.....
	defb 013h,041h,041h,042h,02eh,034h,034h,034h,034h,034h,034h,034h,00fh,033h,033h,043h	; 92f1  .AAB.4444444.33C
	defb 042h,000h,000h,000h,000h,000h,015h,041h,040h,034h,034h,034h,034h,034h,034h,034h	; 9301  B......A@4444444
	defb 01fh,033h,033h,043h,041h,000h,000h,000h,000h,000h,000h,000h,014h,041h,041h,040h	; 9311  .33CA........AA@
	defb 034h,034h,034h,034h,034h,034h,034h,01fh,033h,033h,024h,022h,041h,000h,000h,000h	; 9321  4444444.33$"A...
	defb 000h,000h,014h,041h,032h,040h,004h,005h,006h,010h,006h,010h,006h,011h,033h,033h	; 9331  ...A2@........33
	defb 043h,022h,042h,000h,000h,000h,000h,000h,014h,041h,032h,02eh,003h,007h,033h,033h	; 9341  C"B......A2...33
	defb 033h,033h,033h,033h,033h,08ah,02dh,041h,000h,000h,000h,000h,000h,000h,014h,042h	; 9351  33333.-A.......B
	defb 041h,037h,002h,033h,033h,033h,033h,033h,033h,033h,02bh,02ch,041h,000h,000h,000h	; 9361  A7.3333333+,A...
	defb 000h,000h,000h,000h,014h,041h,042h,031h,033h,033h,01bh,00dh,00eh,03dh,041h,000h	; 9371  .....AB133...=A.
	defb 042h,041h,000h,042h,041h,000h,000h,000h,000h,000h,014h,041h,032h,044h,033h,033h	; 9381  BA.BA......A2D33
	defb 01eh,034h,034h,03fh,020h,042h,041h,000h,041h,000h,000h,000h,000h,000h,000h,000h	; 9391  .44? BA.A.......
	defb 014h,041h,032h,044h,033h,033h,019h,006h,010h,02fh,027h,028h,000h,041h,000h,000h	; 93a1  .A2D33.../'(.A..
	defb 041h,000h,000h,000h,000h,000h,014h,041h,000h,038h,01ch,033h,033h,033h,033h,033h	; 93b1  A......A.8.33333
	defb 008h,009h,029h,042h,000h,041h,000h,000h,000h,000h,000h,000h,015h,042h,041h,01dh	; 93c1  ..)B.A.......BA.
	defb 015h,033h,033h,033h,033h,033h,00ah,02ah,041h,042h,000h,041h,000h,000h,000h,000h	; 93d1  .33333.*AB.A....
	defb 000h,000h,014h,041h,041h,042h,039h,018h,00ch,00dh,00eh,012h,033h,033h,043h,020h	; 93e1  ...AAB9.....33C 
	defb 041h,000h,000h,000h,000h,000h,000h,000h,014h,041h,041h,041h,040h,034h,034h,034h	; 93f1  A........AAA@444
	defb 034h,00fh,033h,033h,026h,027h,028h,041h,042h,000h,000h,000h,000h,000h,015h,041h	; 9401  4.33&'(AB......A
	defb 032h,02eh,034h,034h,034h,034h,016h,013h,033h,033h,008h,009h,029h,041h,000h,000h	; 9411  2.4444..33..)A..
	defb 000h,000h,000h,000h,015h,041h,032h,040h,034h,034h,034h,034h,034h,014h,015h,033h	; 9421  .....A2@44444..3
	defb 033h,00ah,02ah,041h,042h,000h,000h,000h,000h,000h,016h,032h,02eh,034h,034h,034h	; 9431  3.*AB......2.444
	defb 034h,034h,017h,018h,012h,033h,033h,043h,022h,041h,041h,000h,041h,000h,000h,000h	; 9441  44...33C"AA.A...
	defb 017h,02eh,034h,034h,034h,034h,034h,034h,034h,00fh,033h,033h,043h,041h,000h,041h	; 9451  ..4444444.33CA.A
	defb 042h,000h,041h,000h,000h,000h,01bh,034h,034h,034h,034h,01fh,033h,033h,024h,020h	; 9461  B.A....4444.33$ 
	defb 042h,021h,041h,000h,000h,041h,000h,000h,000h,000h,000h,000h,01ch,034h,034h,034h	; 9471  B!A..A.......444
	defb 01fh,033h,033h,026h,025h,025h,027h,028h,041h,042h,000h,000h,000h,000h,000h,000h	; 9481  .33&%%'(AB......
	defb 000h,000h,01dh,034h,034h,016h,013h,033h,033h,033h,033h,008h,009h,029h,041h,000h	; 9491  ...44..3333..)A.
	defb 041h,041h,000h,000h,000h,000h,000h,000h,01dh,034h,034h,034h,014h,015h,033h,033h	; 94a1  AA.......444..33
	defb 033h,033h,00ah,02ah,042h,000h,000h,041h,000h,000h,000h,000h,000h,000h,01dh,034h	; 94b1  33.*B..A.......4
	defb 034h,034h,017h,018h,00bh,00bh,012h,033h,033h,024h,020h,041h,000h,000h,041h,000h	; 94c1  44.....33$ A..A.
	defb 000h,000h,000h,000h,01dh,034h,034h,034h,034h,034h,034h,034h,00fh,033h,033h,026h	; 94d1  .....4444444.33&
	defb 027h,028h,000h,041h,000h,000h,000h,000h,000h,000h,01dh,034h,034h,034h,034h,034h	; 94e1  '(.A.......44444
	defb 034h,034h,016h,013h,033h,033h,008h,009h,029h,000h,042h,000h,000h,000h,000h,000h	; 94f1  44..33..).B.....
	defb 01fh,034h,034h,034h,034h,034h,034h,014h,015h,033h,033h,00ah,02ah,041h,000h,000h	; 9501  .444444..33.*A..
	defb 000h,000h,000h,000h,000h,000h,020h,034h,034h,034h,034h,034h,017h,018h,012h,033h	; 9511  ...... 44444...3
	defb 033h,043h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,034h,034h,034h	; 9521  3CB......... 444
	defb 034h,034h,034h,034h,00fh,033h,033h,043h,022h,041h,000h,000h,000h,000h,000h,000h	; 9531  4444.33C"A......
	defb 000h,000h,020h,034h,034h,034h,034h,034h,034h,034h,01fh,033h,033h,024h,022h,000h	; 9541  .. 4444444.33$".
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,034h,034h,034h,004h,005h,006h,010h	; 9551  ........ 444....
	defb 011h,033h,033h,043h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,034h	; 9561  .33CA......... 4
	defb 034h,034h,003h,007h,033h,033h,033h,033h,08ah,02dh,042h,000h,000h,000h,000h,000h	; 9571  44..3333.-B.....
	defb 000h,000h,000h,000h,020h,034h,034h,001h,002h,033h,033h,033h,033h,02bh,02ch,042h	; 9581  .... 44..3333+,B
	defb 041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,034h,034h,01fh,033h,033h	; 9591  A......... 44.33
	defb 023h,020h,041h,041h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95a1  # AA.A..........
	defb 020h,034h,034h,01fh,033h,033h,026h,027h,028h,042h,041h,000h,000h,000h,000h,000h	; 95b1   44.33&'(BA.....
	defb 000h,000h,000h,000h,000h,000h,020h,034h,034h,016h,013h,033h,033h,008h,009h,029h	; 95c1  ...... 44..33..)
	defb 042h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,034h,034h,034h	; 95d1  BA.......... 444
	defb 014h,015h,033h,033h,00ah,02ah,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95e1  ..33.*A.........
	defb 000h,000h,01bh,034h,034h,034h,034h,034h,034h,034h,034h,017h,018h,012h,033h,033h	; 95f1  ...44444444...33
	defb 043h,022h,041h,000h,000h,000h,000h,000h,019h,042h,039h,034h,034h,034h,034h,034h	; 9601  C"A......B944444
	defb 034h,034h,034h,034h,034h,00fh,033h,033h,043h,041h,042h,000h,000h,000h,018h,042h	; 9611  44444.33CAB....B
	defb 042h,02eh,034h,034h,034h,034h,034h,034h,034h,034h,034h,034h,03ch,033h,033h,024h	; 9621  B.4444444444<33$
	defb 022h,041h,000h,000h,019h,042h,040h,004h,005h,006h,010h,006h,010h,006h,010h,006h	; 9631  "A...B@.........
	defb 03ah,03bh,033h,08ah,02dh,041h,000h,000h,000h,000h,019h,032h,02eh,003h,007h,033h	; 9641  :;3.-A.....2...3
	defb 033h,033h,033h,033h,033h,033h,033h,033h,03eh,02ch,041h,042h,041h,000h,000h,000h	; 9651  33333333>,ABA...
	defb 018h,041h,042h,037h,002h,033h,033h,033h,033h,033h,033h,033h,033h,033h,02bh,02ch	; 9661  .AB7.333333333+,
	defb 041h,000h,041h,000h,000h,000h,018h,042h,032h,044h,033h,033h,01bh,00dh,00eh,00dh	; 9671  A.A....B2D33....
	defb 00eh,03dh,022h,041h,042h,041h,042h,041h,000h,000h,000h,000h,018h,041h,032h,031h	; 9681  .="ABABA.....A21
	defb 033h,033h,01eh,034h,034h,034h,034h,03fh,041h,042h,041h,000h,041h,000h,000h,000h	; 9691  33.4444?ABA.A...
	defb 000h,000h,019h,032h,044h,033h,033h,01ah,034h,034h,034h,034h,03fh,022h,041h,000h	; 96a1  ...2D33.4444?"A.
	defb 041h,000h,000h,000h,000h,000h,000h,000h,018h,042h,041h,031h,033h,033h,01ah,034h	; 96b1  A........BA133.4
	defb 034h,034h,034h,034h,034h,030h,022h,041h,042h,000h,042h,000h,000h,000h,018h,041h	; 96c1  444440"AB.B....A
	defb 032h,044h,033h,033h,01ah,034h,034h,034h,034h,034h,034h,030h,041h,042h,000h,042h	; 96d1  2D33.4444440AB.B
	defb 041h,000h,000h,000h,019h,042h,044h,033h,033h,01ah,034h,034h,034h,034h,034h,034h	; 96e1  A....BD33.444444
	defb 030h,020h,000h,041h,000h,000h,000h,000h,000h,000h,018h,041h,032h,044h,033h,033h	; 96f1  0 .A.......A2D33
	defb 019h,010h,006h,010h,006h,010h,006h,02fh,027h,028h,042h,000h,000h,000h,000h,000h	; 9701  ......./'(B.....
	defb 019h,041h,038h,01ch,033h,033h,033h,033h,033h,033h,033h,033h,033h,008h,009h,029h	; 9711  .A8.333333333..)
	defb 042h,000h,041h,041h,000h,000h,018h,042h,000h,041h,01dh,015h,033h,033h,033h,033h	; 9721  B.AA...B.A..3333
	defb 033h,033h,033h,033h,033h,00ah,02ah,022h,041h,000h,041h,041h,01ah,041h,039h,018h	; 9731  33333.*"A.AA.A9.
	defb 00ch,00dh,00eh,00ch,00dh,00eh,00ch,012h,033h,033h,043h,041h,042h,041h,000h,041h	; 9741  ........33CABA.A
	defb 041h,041h,019h,041h,042h,02eh,034h,034h,034h,034h,034h,034h,034h,034h,00fh,033h	; 9751  AA.AB.44444444.3
	defb 033h,043h,020h,041h,021h,042h,000h,041h,019h,042h,041h,02eh,034h,034h,034h,034h	; 9761  3C A!B.A.BA.4444
	defb 034h,034h,034h,034h,01fh,033h,033h,026h,025h,025h,025h,027h,028h,042h,019h,041h	; 9771  4444.33&%%%'(B.A
	defb 032h,02eh,034h,034h,034h,034h,034h,034h,034h,034h,016h,013h,033h,033h,033h,033h	; 9781  2.44444444..3333
	defb 033h,008h,009h,029h,01ah,041h,02eh,034h,034h,034h,034h,034h,034h,034h,034h,034h	; 9791  3..).A.444444444
	defb 014h,015h,033h,033h,033h,033h,033h,00ah,02ah,042h,01ah,032h,02eh,034h,034h,034h	; 97a1  ..33333.*B.2.444
	defb 034h,034h,034h,034h,034h,034h,017h,018h,00bh,00bh,00bh,012h,033h,033h,043h,041h	; 97b1  444444......33CA
	defb 022h,034h,034h,034h,034h,034h,034h,034h,034h,00fh,033h,033h,043h,022h,041h,000h	; 97c1  "44444444.33C"A.
	defb 000h,000h,000h,000h,000h,000h,022h,034h,034h,034h,034h,004h,005h,006h,010h,011h	; 97d1  ......"4444.....
	defb 033h,033h,024h,042h,000h,000h,000h,000h,000h,000h,000h,000h,022h,034h,034h,034h	; 97e1  33$B........"444
	defb 034h,003h,007h,033h,033h,033h,033h,08ah,02dh,041h,000h,000h,000h,000h,000h,000h	; 97f1  4..3333.-A......
	defb 000h,000h,023h,034h,034h,001h,002h,033h,033h,033h,033h,02bh,02ch,042h,000h,000h	; 9801  ..#44..3333+,B..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,023h,034h,034h,01fh,033h,033h,023h,020h	; 9811  ........#44.33# 
	defb 041h,041h,000h,041h,000h,042h,000h,000h,000h,000h,000h,000h,000h,000h,023h,034h	; 9821  AA.A.B........#4
	defb 034h,01fh,033h,033h,026h,027h,028h,042h,041h,000h,000h,000h,000h,000h,000h,000h	; 9831  4.33&'(BA.......
	defb 000h,000h,000h,000h,023h,034h,034h,016h,013h,033h,033h,008h,009h,029h,000h,000h	; 9841  ....#44..33..)..
	defb 042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,023h,034h,034h,034h,014h,015h	; 9851  B.........#444..
	defb 033h,033h,00ah,02ah,041h,000h,000h,042h,000h,000h,000h,000h,000h,000h,000h,000h	; 9861  33.*A..B........
	defb 023h,034h,034h,034h,017h,018h,012h,033h,033h,024h,020h,041h,000h,000h,042h,000h	; 9871  #444...33$ A..B.
	defb 000h,000h,000h,000h,000h,000h,023h,034h,034h,034h,034h,034h,00fh,033h,033h,026h	; 9881  ......#44444.33&
	defb 027h,028h,042h,000h,000h,042h,000h,000h,000h,000h,000h,000h,023h,034h,034h,034h	; 9891  '(B..B......#444
	defb 034h,034h,016h,013h,033h,033h,008h,009h,029h,041h,000h,000h,000h,000h,000h,000h	; 98a1  44..33..)A......
	defb 000h,000h,024h,034h,034h,034h,034h,034h,014h,015h,033h,033h,00ah,02ah,022h,042h	; 98b1  ..$44444..33.*"B
	defb 000h,000h,000h,000h,000h,000h,000h,000h,024h,034h,034h,034h,034h,034h,017h,018h	; 98c1  ........$44444..
	defb 012h,033h,033h,043h,022h,041h,000h,000h,000h,000h,000h,000h,000h,000h,024h,034h	; 98d1  .33C"A........$4
	defb 034h,034h,034h,034h,034h,034h,00fh,033h,033h,043h,042h,000h,000h,000h,000h,000h	; 98e1  444444.33CB.....
	defb 000h,000h,000h,000h,022h,034h,034h,034h,034h,034h,034h,034h,034h,034h,03ch,033h	; 98f1  ...."444444444<3
	defb 033h,024h,022h,000h,042h,000h,000h,000h,000h,000h,020h,034h,034h,034h,034h,034h	; 9901  3$".B..... 44444
	defb 034h,004h,005h,006h,010h,03ah,03bh,033h,08ah,02dh,041h,000h,000h,000h,000h,000h	; 9911  4....:;3.-A.....
	defb 01eh,034h,034h,034h,034h,034h,034h,034h,034h,003h,007h,033h,033h,033h,033h,03eh	; 9921  .44444444..3333>
	defb 02ch,042h,000h,000h,042h,000h,01dh,034h,034h,034h,034h,034h,034h,034h,034h,001h	; 9931  ,B..B..44444444.
	defb 002h,033h,033h,033h,033h,02bh,02ch,041h,000h,000h,000h,000h,01ch,034h,034h,034h	; 9941  .3333+,A.....444
	defb 034h,034h,004h,005h,006h,010h,011h,033h,033h,023h,022h,042h,000h,000h,000h,000h	; 9951  44.....33#"B....
	defb 042h,000h,019h,034h,034h,034h,034h,034h,034h,034h,034h,003h,007h,033h,033h,033h	; 9961  B..44444444..333
	defb 033h,08ah,02dh,000h,041h,000h,000h,042h,018h,034h,034h,034h,034h,034h,034h,034h	; 9971  3.-.A..B.4444444
	defb 034h,001h,002h,033h,033h,033h,033h,02bh,02ch,041h,042h,000h,000h,041h,018h,034h	; 9981  4..3333+,AB..A.4
	defb 034h,034h,034h,004h,005h,006h,006h,011h,033h,033h,023h,022h,041h,041h,041h,041h	; 9991  444.....33#"AAAA
	defb 041h,000h,000h,000h,017h,034h,034h,034h,034h,034h,003h,007h,033h,033h,033h,033h	; 99a1  A....44444..3333
	defb 08ah,02dh,041h,041h,041h,042h,041h,041h,000h,000h,016h,034h,034h,034h,034h,034h	; 99b1  .-AAABAA...44444
	defb 001h,002h,033h,033h,033h,033h,02bh,02ch,041h,041h,042h,041h,041h,041h,041h,000h	; 99c1  ..3333+,AABAAAA.
	defb 014h,034h,034h,034h,034h,034h,034h,034h,01fh,033h,033h,023h,022h,042h,041h,000h	; 99d1  .4444444.33#"BA.
	defb 042h,041h,041h,041h,042h,041h,014h,034h,034h,034h,034h,034h,034h,034h,01fh,033h	; 99e1  BAAABA.4444444.3
	defb 033h,043h,041h,000h,042h,000h,041h,000h,041h,041h,000h,000h,014h,034h,034h,034h	; 99f1  3CA.B.A.AA...444
	defb 004h,005h,006h,010h,011h,033h,033h,043h,022h,041h,000h,042h,000h,000h,000h,000h	; 9a01  .....33C"A.B....
	defb 000h,000h,014h,034h,034h,034h,003h,007h,033h,033h,033h,033h,08ah,02dh,042h,000h	; 9a11  ...444..3333.-B.
	defb 041h,000h,000h,000h,000h,000h,000h,000h,014h,034h,034h,001h,002h,033h,033h,033h	; 9a21  A........44..333
	defb 033h,02bh,02ch,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,034h	; 9a31  3+,.A..........4
	defb 034h,01fh,033h,033h,023h,022h,041h,000h,041h,042h,000h,041h,000h,000h,000h,000h	; 9a41  4.33#"A.AB.A....
	defb 000h,000h,000h,000h,013h,034h,034h,034h,01fh,033h,033h,043h,022h,000h,042h,000h	; 9a51  .....444.33C".B.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,034h,034h,034h,034h,01fh	; 9a61  ...........4444.
	defb 033h,033h,024h,041h,000h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a71  33$A..A.........
	defb 00ch,042h,034h,034h,034h,034h,034h,034h,034h,034h,034h,01fh,033h,033h,043h,042h	; 9a81  .B444444444.33CB
	defb 041h,000h,000h,000h,000h,000h,00bh,041h,039h,034h,034h,034h,034h,034h,034h,034h	; 9a91  A......A94444444
	defb 034h,034h,01fh,033h,033h,043h,022h,000h,000h,000h,000h,000h,00ah,042h,032h,040h	; 9aa1  44.33C"......B2@
	defb 034h,034h,034h,034h,034h,034h,034h,034h,034h,03ch,033h,033h,024h,041h,000h,000h	; 9ab1  444444444<33$A..
	defb 000h,000h,00ah,041h,032h,02eh,004h,005h,006h,010h,006h,010h,006h,006h,03ah,03bh	; 9ac1  ...A2.........:;
	defb 033h,08ah,02dh,000h,042h,000h,000h,000h,00bh,032h,040h,003h,007h,033h,033h,033h	; 9ad1  3.-.B....2@..333
	defb 033h,033h,033h,033h,033h,03eh,02ch,042h,000h,000h,000h,000h,000h,000h,00bh,041h	; 9ae1  33333>,B.......A
	defb 037h,002h,033h,033h,033h,033h,033h,033h,033h,033h,02bh,02ch,041h,000h,000h,000h	; 9af1  7.33333333+,A...
	defb 000h,000h,000h,000h,00ah,042h,032h,044h,033h,033h,01bh,00ch,00dh,00eh,03dh,041h	; 9b01  .....B2D33....=A
	defb 000h,041h,042h,000h,041h,000h,000h,000h,000h,000h,00ah,041h,042h,031h,033h,033h	; 9b11  .AB.A......AB133
	defb 01eh,034h,034h,034h,03fh,022h,042h,000h,041h,000h,000h,000h,000h,000h,000h,000h	; 9b21  .444?"B.A.......
	defb 00bh,032h,044h,033h,033h,01ah,034h,034h,034h,030h,041h,000h,000h,000h,041h,000h	; 9b31  .2D33.4440A...A.
	defb 000h,000h,000h,000h,000h,000h,00bh,041h,044h,033h,033h,01ah,034h,034h,034h,03fh	; 9b41  .......AD33.444?
	defb 020h,041h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,032h,031h,033h	; 9b51   AB..........213
	defb 033h,019h,010h,006h,010h,02fh,027h,028h,000h,000h,042h,000h,000h,000h,000h,000h	; 9b61  3..../'(..B.....
	defb 000h,000h,009h,042h,041h,000h,038h,01ch,033h,033h,033h,033h,033h,033h,008h,009h	; 9b71  ...BA.8.333333..
	defb 029h,041h,000h,000h,000h,000h,000h,000h,00ch,041h,01dh,015h,033h,033h,033h,033h	; 9b81  )A.......A..3333
	defb 033h,033h,00ah,02ah,042h,041h,042h,000h,041h,000h,000h,000h,000h,000h,00bh,041h	; 9b91  33.*BAB.A......A
	defb 042h,039h,018h,00ch,00dh,00eh,00ch,012h,033h,033h,043h,041h,000h,000h,041h,000h	; 9ba1  B9......33CA..A.
	defb 000h,041h,000h,000h,00bh,042h,032h,040h,034h,034h,034h,034h,034h,00fh,033h,033h	; 9bb1  .A...B2@44444.33
	defb 024h,020h,042h,041h,021h,042h,000h,000h,000h,000h,00ch,041h,02eh,034h,034h,034h	; 9bc1  $ BA!B.....A.444
	defb 034h,034h,01fh,033h,033h,026h,025h,025h,025h,027h,028h,041h,042h,000h,000h,000h	; 9bd1  44.33&%%%'(AB...
	defb 00ch,032h,040h,034h,034h,034h,034h,034h,016h,013h,033h,033h,033h,033h,033h,008h	; 9be1  .2@44444..33333.
	defb 009h,029h,000h,041h,000h,000h,00ch,032h,02eh,034h,034h,034h,034h,034h,034h,014h	; 9bf1  .).A...2.444444.
	defb 015h,033h,033h,033h,033h,033h,00ah,02ah,022h,042h,000h,000h,010h,034h,034h,034h	; 9c01  .33333.*"B...444
	defb 034h,017h,018h,00bh,00bh,00bh,012h,033h,033h,043h,041h,000h,000h,000h,000h,000h	; 9c11  4......33CA.....
	defb 000h,000h,010h,034h,034h,034h,034h,034h,034h,034h,034h,034h,00fh,033h,033h,043h	; 9c21  ...444444444.33C
	defb 022h,041h,000h,000h,000h,000h,000h,000h,010h,034h,034h,034h,034h,034h,034h,034h	; 9c31  "A.......4444444
	defb 034h,034h,01fh,033h,033h,024h,022h,042h,000h,000h,000h,000h,000h,000h,011h,034h	; 9c41  44.33$"B.......4
	defb 034h,034h,034h,034h,034h,034h,034h,01fh,033h,033h,043h,041h,000h,000h,000h,000h	; 9c51  4444444.33CA....
	defb 000h,000h,000h,000h,011h,032h,02eh,034h,034h,034h,034h,034h,034h,01fh,033h,033h	; 9c61  .....2.444444.33
	defb 043h,042h,000h,000h,000h,000h,000h,000h,000h,000h,011h,042h,040h,034h,034h,004h	; 9c71  CB.........B@44.
	defb 005h,006h,006h,011h,033h,033h,024h,022h,041h,000h,000h,000h,000h,000h,000h,000h	; 9c81  ....33$"A.......
	defb 011h,032h,040h,034h,034h,003h,007h,033h,033h,033h,033h,08ah,02dh,041h,000h,000h	; 9c91  .2@44..3333.-A..
	defb 000h,000h,000h,000h,000h,000h,011h,032h,040h,034h,001h,002h,033h,033h,033h,033h	; 9ca1  .......2@4..3333
	defb 02bh,02ch,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,032h,02eh,034h	; 9cb1  +,A..........2.4
	defb 01fh,033h,033h,023h,022h,041h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cc1  .33#"A.A........
	defb 000h,000h,011h,032h,040h,034h,01fh,033h,033h,043h,041h,000h,042h,000h,042h,042h	; 9cd1  ...2@4.33CA.B.BB
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,032h,040h,034h,01fh,033h,033h,024h	; 9ce1  .........2@4.33$
	defb 042h,041h,000h,000h,042h,042h,000h,000h,000h,000h,000h,000h,000h,000h,011h,042h	; 9cf1  BA..BB.........B
	defb 02eh,034h,01fh,033h,033h,043h,022h,042h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d01  .4.33C"B........
	defb 000h,000h,000h,000h,011h,032h,040h,034h,01fh,033h,033h,043h,041h,000h,000h,000h	; 9d11  .....2@4.33CA...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,032h,02eh,034h,01fh,033h	; 9d21  ...........2.4.3
	defb 033h,043h,022h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d31  3C"A............
	defb 011h,032h,040h,034h,01fh,033h,033h,024h,022h,000h,000h,000h,000h,000h,000h,000h	; 9d41  .2@4.33$".......
	defb 000h,000h,000h,000h,000h,000h,011h,032h,040h,034h,01fh,033h,033h,043h,041h,042h	; 9d51  .......2@4.33CAB
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d61  ............

; ======================================================================
; CODIGO 0x9d6d..0x9d83  (22 bytes)
; ======================================================================


prepara_la_interrupcion:		; Prepara la interrupcion
	xor a			;9d6d   ; A a cero, para si corren los relojes
	ld (01b7ah),a		;9d6e   ; guarda si corren los relojes
	ld a,0c3h		;9d71
	ld hl,01207h		;9d73   ; la rutina: musica, relojes, pedales y, si la vista esta lista, a la pantalla
	ld (00038h),a		;9d76
	ld (00039h),hl		;9d79
	im 1		;9d7c
	call calla_la_musica		;9d7e   ; calla la musica
	ei			;9d81   ; vuelven las interrupciones, y con ellas la musica
	ret			;9d82   ; fin de prepara_la_interrupcion

; ----------------------------------------------------------------------
; DATOS lineas_de_la_pantalla_del_spectrum: Se rellenan al empezar
;   0x9d83..0x9d90  (13 bytes)
DATA_lineas_de_la_pantalla_del_spectrum:
	defb 010h,0f3h,0cbh,011h,017h,047h,0f1h,0c9h,0f5h,087h,085h,06fh,030h	; 9d83  .....G.....o0
