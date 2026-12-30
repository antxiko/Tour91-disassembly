; ==========================================================================
; TOUR 91 - MSX (Topo Soft) - la etapa final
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
; CODIGO 0x1207..0x124c  (69 bytes)
; ======================================================================


interrupcion:		; Musica, relojes, pedales y, si la vista esta lista, a la pantalla
	push af			;1207   ; guarda A y banderas mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	in a,(099h)		;1208   ; al VDP
	and a			;120a   ; es cero? (al VDP)
	jp p,no_era_del_vdp		;120b   ; salta: no era del vdp
	push hl			;120e   ; guarda HL mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	push de			;120f   ; guarda DE mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	push bc			;1210   ; guarda BC mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	exx			;1211   ; cambia al otro juego de registros
	ex af,af'			;1212   ; guarda A en el otro juego
	push af			;1213   ; guarda A y banderas mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	push hl			;1214   ; guarda HL mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	push de			;1215   ; guarda DE mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	push bc			;1216   ; guarda BC mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	push ix		;1217   ; guarda IX mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	push iy		;1219   ; guarda IY mientras llama a toca_si_no_se_ha_quitado y gasta_energia
	call toca_si_no_se_ha_quitado		;121b   ; toca si no se ha quitado
	ld a,(01b49h)		;121e   ; si corren los relojes
	and a			;1221   ; es cero? (si corren los relojes)
	jr z,colores_del_marcador_y_acaba		;1222   ; si: colores del marcador y acaba
	call gasta_energia		;1224   ; segun la velocidad y si va por fuera
	call mira_el_mando		;1227   ; un bit por direccion
	call pedalea		;122a   ; con el fuego
colores_del_marcador_y_acaba:		; Colores del marcador y acaba
	call ensenia_si_toca		;122d   ; si la vista nueva esta lista, a la pantalla
	pop iy		;1230   ; IY otra vez, como en 0x1219
	pop ix		;1232   ; IX otra vez, como en 0x1217
	pop bc			;1234   ; BC otra vez, como en 0x1216
	pop de			;1235   ; DE otra vez, como en 0x1215
	pop hl			;1236   ; HL otra vez, como en 0x1214
	pop af			;1237   ; A y banderas otra vez, como en 0x1213
	ex af,af'			;1238   ; guarda A en el otro juego
	exx			;1239   ; cambia al otro juego de registros: al VDP
	pop bc			;123a   ; BC otra vez: al VDP
	pop de			;123b   ; DE otra vez: al VDP
	pop hl			;123c   ; HL otra vez: al VDP
	in a,(099h)		;123d   ; al VDP
	ld a,(0124ch)		;123f   ; el registro 1
	out (099h),a		;1242   ; al VDP
	ld a,081h		;1244
	out (099h),a		;1246   ; al VDP
no_era_del_vdp:		; No era del vdp
	pop af			;1248   ; A y banderas otra vez: el color del Spectrum que hay en A
	ei			;1249   ; vuelven las interrupciones, y con ellas la musica
	reti		;124a

; ----------------------------------------------------------------------
; DATOS encendida_y_borde: Los registros 1 y 7
;   0x124c..0x124e  (2 bytes)
DATA_encendida_y_borde:
	defb 0e2h,000h	; 124c

; ======================================================================
; CODIGO 0x124e..0x1277  (41 bytes)
; ======================================================================


color_del_borde_del_spectrum:		; Color del borde del spectrum
	call color_del_msx		;124e   ; el color del Spectrum que hay en A, traducido
valor_al_registro_7:		; El color del borde
	out (099h),a		;1251   ; al VDP
	ld a,087h		;1253
	out (099h),a		;1255   ; al VDP
	ret			;1257   ; fin de valor_al_registro_7
ensenia_si_toca:		; Si la vista nueva esta lista, a la pantalla
	ld a,(02db8h)		;1258   ; si la vista esta lista
	ld b,a			;125b   ; si la vista esta lista, a B
	xor a			;125c   ; A a cero, para si la vista esta lista
	ld (02db8h),a		;125d   ; guarda si la vista esta lista
	inc a			;1260
	cp b			;1261   ; A, contra si la vista esta lista
	jr nz,vista_sin_subir		;1262   ; no: vista sin subir
	ld a,(01277h)		;1264   ; si se esta en el podio
	and a			;1267   ; es cero? (si se esta en el podio)
	jr nz,sube_la_vista_del_final		;1268   ; no: sube la vista del final
	call sube_la_vista		;126a   ; puntos, y los colores que hayan cambiado
	jr vista_sin_subir		;126d   ; vista sin subir
sube_la_vista_del_final:		; Sube la vista del final
	call sube_la_vista_del_podio		;126f   ; sube la vista del podio
	xor a			;1272   ; A a cero, para el color del borde
	call valor_al_registro_7		;1273   ; el color del borde
vista_sin_subir:		; Vista sin subir
	ret			;1276   ; aun se esta pintando: se ve la de antes

; ----------------------------------------------------------------------
; DATOS suelto_1277: Suelto 1277
;   0x1277..0x1278  (1 bytes)
DATA_suelto_1277:
	defb 000h	; 1277

; ======================================================================
; CODIGO 0x1278..0x1360  (232 bytes)
; ======================================================================


mira_el_mando:		; Un bit por direccion: derecha, izquierda, abajo, arriba, fuego y pausa
	ld a,(01000h)		;1278   ; si se juega con joystick
	and a			;127b   ; es cero? (si se juega con joystick)
	jr z,mira_el_teclado		;127c   ; si: las cinco teclas elegidas
	jp lee_el_joystick		;127e   ; lee el joystick
mira_el_teclado:		; Las cinco teclas elegidas
	ld ix,01002h		;1281   ; las teclas elegidas
	ld e,000h		;1285
	ld b,005h		;1287   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;1289   ; IX, su fila y su bit
	jr nz,tecla_sin_pulsar		;128c   ; no: tecla sin pulsar
	scf			;128e   ; acarreo: mira_las_cinco dice que no
	rl e		;128f   ; E: a la izquierda, con el acarreo
	jp tecla_siguiente		;1291   ; tecla siguiente
tecla_sin_pulsar:		; Tecla sin pulsar
	and a			;1294   ; mira si A es cero
	rl e		;1295   ; E: a la izquierda, con el acarreo
tecla_siguiente:		; Tecla siguiente
	inc ix		;1297   ; IX al byte siguiente: la tecla de la pausa
	inc ix		;1299   ; IX al byte siguiente: la tecla de la pausa
	djnz mira_las_cinco		;129b   ; repite desde 0x1289, 5 vueltas: IX, su fila y su bit
lee_la_tecla_de_las_granadas:		; Va aparte, y vale con teclado y con joystick
	ld ix,0100ch		;129d   ; la tecla de la pausa
	call mira_una_tecla		;12a1   ; IX, su fila y su bit
	jr nz,guarda_los_mandos		;12a4   ; no: guarda los mandos
	set 5,e		;12a6   ; pone el bit 5 de E
guarda_los_mandos:		; Guarda los mandos
	ld a,e			;12a8
	ret			;12a9   ; fin de guarda_los_mandos
mira_una_tecla:		; IX, su fila y su bit
	ld a,(ix+000h)		;12aa   ; la fila
	out (0aah),a		;12ad   ; que fila del teclado
	in a,(0a9h)		;12af   ; la fila del teclado
	and (ix+001h)		;12b1   ; el bit
	ret			;12b4   ; fin de mira_una_tecla
lee_el_joystick:		; Lee el joystick
	ld a,007h		;12b5
	out (0a0h),a		;12b7   ; elige el registro del PSG
	in a,(0a2h)		;12b9   ; lee del PSG
	or 0c0h		;12bb   ; A, con los bits de 0xC0 puestos
	push af			;12bd   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;12be
	out (0a0h),a		;12c0   ; elige el registro del PSG
	pop af			;12c2   ; A y banderas otra vez: su valor
	out (0a1h),a		;12c3   ; su valor
	ld a,00eh		;12c5
	out (0a0h),a		;12c7   ; elige el registro del PSG
	in a,(0a2h)		;12c9   ; lee del PSG
	ld e,000h		;12cb
	rra			;12cd   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_abajo		;12ce   ; si: joystick abajo
	set 3,e		;12d0   ; pone el bit 3 de E
joystick_abajo:		; Joystick abajo
	rra			;12d2   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_izquierda		;12d3   ; si: joystick izquierda
	set 2,e		;12d5   ; pone el bit 2 de E
joystick_izquierda:		; Joystick izquierda
	rra			;12d7   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_derecha		;12d8   ; si: joystick derecha
	set 1,e		;12da   ; pone el bit 1 de E
joystick_derecha:		; Joystick derecha
	rra			;12dc   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_disparo		;12dd   ; si: joystick disparo
	set 0,e		;12df   ; pone el bit 0 de E
joystick_disparo:		; Joystick disparo
	rra			;12e1   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,junta_la_pausa		;12e2   ; si: junta la pausa
	set 4,e		;12e4   ; pone el bit 4 de E
junta_la_pausa:		; Junta la pausa
	ld a,e			;12e6
	jr lee_la_tecla_de_las_granadas		;12e7   ; va aparte, y vale con teclado y con joystick
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;12e9   ; mira las nueve filas
	jr z,espera_que_suelten		;12ec   ; si: todas
	ret			;12ee   ; fin de espera_que_suelten
espera_que_suelten_2:		; Todas
	call hay_alguna_tecla		;12ef   ; mira las nueve filas
	jr nz,espera_que_suelten_2		;12f2   ; no: todas
	ret			;12f4   ; fin de espera_que_suelten_2
una_fila_del_teclado:		; La fila A, entera
	push bc			;12f5   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;12f6
	di			;12f7   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;12f8   ; que fila del teclado
	and 0f0h		;12fa   ; A: solo los bits de 0xF0
	add a,c			;12fc
	out (0aah),a		;12fd   ; que fila del teclado
	in a,(0a9h)		;12ff   ; la fila del teclado
	ei			;1301   ; vuelven las interrupciones, y con ellas la musica
	pop bc			;1302   ; BC otra vez, como en 0x12F5
	ret			;1303   ; fin de una_fila_del_teclado
hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;1304
mira_una_fila_de_teclas:		; Mira una fila de teclas
	in a,(0aah)		;1306   ; que fila del teclado
	and 0f0h		;1308   ; A: solo los bits de 0xF0
	add a,c			;130a
	out (0aah),a		;130b   ; que fila del teclado
	in a,(0a9h)		;130d   ; la fila del teclado
	cp 0ffh		;130f   ; es 0xFF? (la fila del teclado)
	ret nz			;1311   ; sale de mira_una_fila_de_teclas si no es igual (la fila del teclado)
	inc c			;1312
	ld a,009h		;1313
	cp c			;1315
	ret z			;1316   ; sale de mira_una_fila_de_teclas si es igual
	jr mira_una_fila_de_teclas		;1317   ; mira una fila de teclas
linea_de_debajo:		; HL, en la VRAM con las casillas por columnas
	inc l			;1319
	ld a,l			;131a
	and 03fh		;131b   ; A: solo los bits de 0x3F
	ret nz			;131d   ; sale de linea_de_debajo si no es cero
	ld a,l			;131e
	sub 040h		;131f   ; A - 0x40
	ld l,a			;1321
	ld a,h			;1322
	add a,008h		;1323   ; A + 8
	ld h,a			;1325
	ret			;1326   ; fin de linea_de_debajo
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1327   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1328
	and 0f8h		;1329   ; A: solo los bits de 0xF8
	ld l,a			;132b
	ld h,000h		;132c   ; H a cero, para multiplicar solo L
	add hl,hl			;132e   ; HL x 2, y quedan 2
	add hl,hl			;132f   ; HL x 2, y quedan 1
	add hl,hl			;1330   ; HL x 2, y ya esta
	ld a,b			;1331
	and 03fh		;1332   ; A: solo los bits de 0x3F
	or l			;1334
	ld l,a			;1335
	ld a,b			;1336
	and 0c0h		;1337   ; A: solo los bits de 0xC0
	rrca			;1339   ; A: gira a la derecha
	rrca			;133a   ; A: gira a la derecha
	rrca			;133b   ; A: gira a la derecha
	or h			;133c   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;133d
	pop af			;133e   ; A y banderas otra vez, como en 0x1327
	ret			;133f   ; fin de casilla_a_vram
sitio_en_la_vista:		; De la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ld a,c			;1340
	and 0f8h		;1341   ; A: solo los bits de 0xF8
	rrca			;1343   ; A: gira a la derecha
	rrca			;1344   ; A: gira a la derecha
	rrca			;1345   ; A: gira a la derecha
	ld l,b			;1346
	ld h,000h		;1347   ; H a cero, para multiplicar solo L
	inc l			;1349
	add hl,hl			;134a   ; HL x 2, y quedan 1
	add hl,hl			;134b   ; HL x 2, y ya esta
	push hl			;134c   ; guarda HL, que saldra en BC
	add hl,hl			;134d   ; HL x 2, y quedan 2
	add hl,hl			;134e   ; HL x 2, y quedan 1
	add hl,hl			;134f   ; HL x 2, y ya esta
	pop bc			;1350   ; BC, con lo que habia en HL
	add hl,bc			;1351   ; HL + BC
	ld c,a			;1352
	ld a,(029bfh)		;1353   ; el rincon de la vista
	and 003h		;1356   ; el rincon de la vista: solo los bits de 3
	add a,c			;1358   ; el rincon de la vista + C
	add a,l			;1359
	ld l,a			;135a
	ld a,h			;135b
	adc a,0a9h		;135c   ; A + 0xA9, con el acarreo
	ld h,a			;135e
	ret			;135f   ; fin de sitio_en_la_vista

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1360: Trozo sin usar 1360
;   0x1360..0x1388  (40 bytes)
DATA_trozo_sin_usar_1360:
	defb 079h,0e6h,0f8h,00fh,00fh,00fh,068h,0cbh,03dh,0cbh,03dh,0cbh,03dh,026h,000h,02ch	; 1360  y.....h.=.=.=&.,
	defb 029h,029h,0e5h,029h,029h,029h,0c1h,009h,04fh,03ah,0bfh,029h,0e6h,003h,081h,04fh	; 1370  )).)))..O:.)...O
	defb 006h,000h,009h,001h,0fdh,0a4h,009h,0c9h	; 1380  ........

; ======================================================================
; CODIGO 0x1388..0x140f  (135 bytes)
; ======================================================================


colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;1388   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;1389   ; guarda DE mientras llama a color_del_msx y llena_la_vram
una_casilla_del_dibujo:		; Una casilla del dibujo
	push bc			;138a   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;138b   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;138c   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;138f   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1390
	call llena_la_vram		;1393   ; BC bytes con el valor de A
	ld bc,00040h		;1396   ; 64: para sumarlo
	add hl,bc			;1399   ; HL + 64: para sumarlo
	ex de,hl			;139a   ; HL pasa a DE, y al reves
	inc hl			;139b   ; HL al byte siguiente, para la proxima
	pop bc			;139c   ; BC otra vez, como en 0x138A
	dec c			;139d
	jp nz,una_casilla_del_dibujo		;139e   ; no: una casilla del dibujo
	pop de			;13a1   ; DE otra vez: HL, en la VRAM con las casillas por columnas
	ld bc,00007h		;13a2   ; 7: para sumarlo
	ex de,hl			;13a5   ; HL pasa a DE, y al reves
	add hl,bc			;13a6   ; HL + 7: para sumarlo
	call linea_de_debajo		;13a7   ; HL, en la VRAM con las casillas por columnas
	ex de,hl			;13aa   ; HL pasa a DE: HL, en la VRAM con las casillas por columnas
	pop bc			;13ab   ; BC otra vez, como en 0x1388
	djnz colores_de_un_dibujo		;13ac   ; repite desde 0x1388, B vueltas: el color del Spectrum que hay en A
	ret			;13ae   ; fin de una_casilla_del_dibujo
dibujo_de_un_color:		; B y C, el sitio; D y E, el tamano
	push hl			;13af   ; guarda HL, que saldra en DE
	call casilla_a_vram		;13b0   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;13b3
	ld c,e			;13b4
	add a,a			;13b5   ; de casillas a lineas
	add a,a			;13b6   ; de casillas a lineas
	add a,a			;13b7   ; de casillas a lineas
	ld b,a			;13b8
	pop de			;13b9   ; DE, con lo que habia en HL
una_linea_del_dibujo:		; Una linea del dibujo
	push bc			;13ba   ; guarda BC mientras llama a un_byte_a_vram y linea_de_debajo
	push hl			;13bb   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;13bc   ; 0 vueltas
un_byte_del_dibujo:		; Un byte del dibujo
	push bc			;13be   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;13bf   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;13c0   ; A, en HL
	ld c,040h		;13c3
	add hl,bc			;13c5   ; HL + BC
	inc de			;13c6   ; DE al byte siguiente, para la proxima
	pop bc			;13c7   ; BC otra vez: HL, en la VRAM con las casillas por columnas
	dec c			;13c8
	jp nz,un_byte_del_dibujo		;13c9   ; no: un byte del dibujo
	pop hl			;13cc   ; HL otra vez: HL, en la VRAM con las casillas por columnas
	call linea_de_debajo		;13cd   ; HL, en la VRAM con las casillas por columnas
	pop bc			;13d0   ; BC otra vez, como en 0x13BA
	djnz una_linea_del_dibujo		;13d1   ; repite desde 0x13BA, B vueltas: 0 vueltas
	ret			;13d3   ; fin de un_byte_del_dibujo
dibujo_con_mascara:		; Dibujo con mascara
	push hl			;13d4   ; guarda HL, que saldra en DE
	ld (0140fh),bc		;13d5   ; guarda la columna de la casilla
	ld a,d			;13d9
	ld c,e			;13da
	add a,a			;13db   ; de casillas a lineas
	add a,a			;13dc   ; de casillas a lineas
	add a,a			;13dd   ; de casillas a lineas
	ld b,a			;13de
	pop de			;13df   ; DE, con lo que habia en HL
	ld a,(0140fh)		;13e0   ; la columna de la casilla
una_fila_con_mascara:		; Una fila con mascara
	ld (0140fh),a		;13e3   ; guarda la columna de la casilla
	push af			;13e6   ; guarda A y banderas mientras llama a casilla_a_vram y un_byte_a_vram
	push bc			;13e7   ; guarda BC mientras llama a casilla_a_vram y un_byte_a_vram
	ld b,c			;13e8
una_casilla_con_mascara:		; Una casilla con mascara
	push bc			;13e9   ; guarda BC mientras llama a casilla_a_vram y un_byte_a_vram
	ld bc,(0140fh)		;13ea   ; la columna de la casilla
	call casilla_a_vram		;13ee   ; de la linea B y la columna C, en puntos, a HL
	ld a,c			;13f1
	add a,008h		;13f2   ; A + 8
	ld (0140fh),a		;13f4   ; guarda la columna de la casilla
	ex de,hl			;13f7   ; HL pasa a DE: la columna de la casilla
	inc hl			;13f8   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;13f9   ; lee el byte que toca
	ex de,hl			;13fa   ; HL pasa a DE, y al reves
	call un_byte_a_vram		;13fb   ; A, en HL
	inc de			;13fe   ; DE al byte siguiente, para la proxima
	pop bc			;13ff   ; BC otra vez, como en 0x13E9
	djnz una_casilla_con_mascara		;1400   ; repite desde 0x13E9, B vueltas: la columna de la casilla
	ld a,(01410h)		;1402
	inc a			;1405
	ld (01410h),a		;1406
	pop bc			;1409   ; BC otra vez, como en 0x13E7
	pop af			;140a   ; A y banderas otra vez, como en 0x13E6
	djnz una_fila_con_mascara		;140b   ; repite desde 0x13E3, B vueltas: la columna de la casilla
	ex de,hl			;140d   ; HL pasa a DE, y al reves
	ret			;140e   ; fin de una_casilla_con_mascara

; ----------------------------------------------------------------------
; DATOS sitio_de_la_casilla: Sitio de la casilla
;   0x140f..0x1411  (2 bytes)
DATA_sitio_de_la_casilla:
	defb 000h,000h	; 140f

; ======================================================================
; CODIGO 0x1411..0x143c  (43 bytes)
; ======================================================================


escribe_en_grande:		; Cifras de 8 por 16, hasta un 0xFF
	call casilla_a_vram		;1411   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;1414   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
cifra_siguiente:		; Cifra siguiente
	ld a,(ix+000h)		;1415
	inc ix		;1418   ; IX al byte siguiente
	cp 0ffh		;141a   ; es 0xFF?
	ret z			;141c   ; sale de cifra_siguiente si es igual
	push de			;141d   ; guarda DE, que saldra en HL
	ld l,a			;141e
	ld h,000h		;141f   ; H a cero, para multiplicar solo L
	ld bc,019e1h		;1421
	sub 010h		;1424   ; A - 0x10
	ld l,a			;1426
	add hl,hl			;1427   ; HL x 2, y quedan 3
	add hl,hl			;1428   ; HL x 2, y quedan 2
	add hl,hl			;1429   ; HL x 2, y quedan 1
	add hl,hl			;142a   ; HL x 2, y ya esta
	dec h			;142b   ; H a cero, para multiplicar solo L - 1
	dec h			;142c   ; H a cero, para multiplicar solo L - 1
	add hl,bc			;142d   ; HL + dieciseis bytes cada una
	ld bc,00010h		;142e
	call copia_a_vram_2		;1431   ; BC bytes de HL a DE
	pop hl			;1434   ; HL, con lo que habia en DE
	ld bc,00040h		;1435   ; 64: para sumarlo
	add hl,bc			;1438   ; HL + 64: para sumarlo
	ex de,hl			;1439   ; HL pasa a DE, y al reves
	jr cifra_siguiente		;143a   ; cifra siguiente

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_143C: Trozo sin usar 143C
;   0x143c..0x1444  (8 bytes)
DATA_trozo_sin_usar_143C:
	defb 0cdh,078h,012h,032h,043h,014h,0c9h,000h	; 143c  .x.2C...

; ======================================================================
; CODIGO 0x1444..0x1453  (15 bytes)
; ======================================================================


al_azar:		; Con el registro R
	push hl			;1444   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(01453h)		;1445   ; la semilla del azar
	ld a,r		;1448   ; un numero al azar: el registro R
	rrca			;144a   ; un numero al azar: gira a la derecha
	adc a,l			;144b   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;144c   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;144d   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (01453h),hl		;144e   ; guarda la semilla del azar
	pop hl			;1451   ; HL otra vez, como en 0x1444
	ret			;1452   ; fin de al_azar

; ----------------------------------------------------------------------
; DATOS semilla_del_azar: Y mas letras
;   0x1453..0x1455  (2 bytes)
DATA_semilla_del_azar:
	defb 024h,0a9h	; 1453

; ======================================================================
; CODIGO 0x1455..0x1531  (220 bytes)
; ======================================================================


pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;1455   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;1458
	ld bc,01800h		;145b
	call llena_la_vram		;145e   ; BC bytes con el valor de A
	ld hl,00000h		;1461
	ld a,h			;1464
	ld bc,01800h		;1465
	call llena_la_vram		;1468   ; BC bytes con el valor de A
	ld hl,01b00h		;146b
	call quita_los_sprites		;146e   ; para el VDP en el primero que toque
	ret			;1471   ; fin de pantalla_de_un_color
quita_los_sprites:		; Para el VDP en el primero que toque
	ld a,0d0h		;1472
	call un_byte_a_vram		;1474   ; A, en HL
	ret			;1477   ; fin de quita_los_sprites
al_azar_2:		; Con el registro R
	push hl			;1478   ; guarda HL, que saldra en DE
	ld de,016d1h		;1479
	cp 041h		;147c   ; 0x41?
	jr nc,letra_a_la_vram		;147e   ; no: letra a la vram
	ld de,01991h		;1480   ; ocho bytes cada una
	cp 020h		;1483   ; 0x20?
	jr z,letra_a_la_vram		;1485   ; si: letra a la vram
	ld de,01700h		;1487   ; 5888: para sumarlo
letra_a_la_vram:		; Letra a la vram
	ld l,a			;148a
	ld h,000h		;148b   ; H a cero, para multiplicar solo L
	add hl,hl			;148d   ; HL x 2, y quedan 2
	add hl,hl			;148e   ; HL x 2, y quedan 1
	add hl,hl			;148f   ; HL x 2, y ya esta
	add hl,de			;1490   ; HL + DE
	pop de			;1491   ; DE, con lo que habia en HL
	push de			;1492   ; guarda DE, que saldra en HL
	ld bc,00008h		;1493
	call copia_a_vram_2		;1496   ; BC bytes de HL a DE
	exx			;1499   ; cambia al otro juego de registros
	push bc			;149a   ; guarda BC: hace falta para otra cosa
	exx			;149b   ; vuelve a los de antes
	pop bc			;149c   ; BC otra vez, como en 0x149A
	pop hl			;149d   ; HL, con lo que habia en DE
	ld a,h			;149e
	add a,020h		;149f   ; A + 0x20
	ld h,a			;14a1
	ld a,c			;14a2
	call color_del_msx		;14a3   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;14a6
	call llena_la_vram		;14a9   ; BC bytes con el valor de A
	ret			;14ac   ; fin de letra_a_la_vram
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;14ad   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;14b0   ; lee el byte que toca
	exx			;14b1   ; cambia al otro juego de registros
	ld c,a			;14b2
	exx			;14b3   ; vuelve a los de antes
	inc de			;14b4   ; DE al byte siguiente, que es el que toca
letra_siguiente:		; Letra siguiente
	ld a,(de)			;14b5   ; lee el byte que toca
	res 7,a		;14b6   ; quita el bit 7 de A
	push hl			;14b8   ; guarda HL mientras llama a al_azar_2
	push de			;14b9   ; guarda DE mientras llama a al_azar_2
	call al_azar_2		;14ba   ; con el registro R
	pop de			;14bd   ; DE otra vez, como en 0x14B9
	pop hl			;14be   ; HL otra vez, como en 0x14B8
	ld bc,00040h		;14bf   ; 64: para sumarlo
	ld a,h			;14c2
	or 007h		;14c3   ; A, con los bits de 7 puestos
	add hl,bc			;14c5   ; HL + 64: para sumarlo
	cp h			;14c6   ; A, contra 64: para sumarlo, byte alto
	jr nc,mira_si_acaba_el_texto		;14c7   ; no: mira si acaba el texto
	res 6,l		;14c9   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;14cb   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;14cd   ; A: solo los bits de 0x18
	ld h,a			;14cf
	ld a,008h		;14d0
	add a,l			;14d2
	ld l,a			;14d3
mira_si_acaba_el_texto:		; Mira si acaba el texto
	ld a,(de)			;14d4   ; lee el byte que toca
	inc de			;14d5   ; DE al byte siguiente, para la proxima
	bit 7,a		;14d6   ; bit 7 de A?
	jr z,letra_siguiente		;14d8   ; no: letra siguiente
	ret			;14da   ; fin de mira_si_acaba_el_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;14db
	cp 0ffh		;14de   ; es 0xFF?
	ret z			;14e0   ; sale de escribe_los_textos si es igual
	add a,a			;14e1   ; de casillas a puntos
	add a,a			;14e2   ; de casillas a puntos
	add a,a			;14e3   ; de casillas a puntos
	ld c,a			;14e4
	ld a,(ix+001h)		;14e5
	add a,a			;14e8   ; de casillas a puntos
	add a,a			;14e9   ; de casillas a puntos
	add a,a			;14ea   ; de casillas a puntos
	ld b,a			;14eb
	push ix		;14ec   ; IX pasa a DE
	pop de			;14ee   ; y ya esta en DE
	inc de			;14ef   ; DE al byte siguiente, para la proxima
	inc de			;14f0   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;14f1   ; el color, y letras hasta la que lleva el bit 7
	push de			;14f4   ; DE pasa a IX
	pop ix		;14f5   ; y ya esta en IX
	jr escribe_los_textos		;14f7   ; columna, linea y texto, hasta un 0xFF
escribe_el_mensaje:		; Escribe el mensaje
	ld a,(de)			;14f9   ; lee el byte que toca: de casillas a puntos
	add a,a			;14fa   ; de casillas a puntos
	add a,a			;14fb   ; de casillas a puntos
	add a,a			;14fc   ; de casillas a puntos
	ld c,a			;14fd
	inc de			;14fe   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;14ff   ; lee el byte que toca: de casillas a puntos
	add a,a			;1500   ; de casillas a puntos
	add a,a			;1501   ; de casillas a puntos
	add a,a			;1502   ; de casillas a puntos
	ld b,a			;1503
	inc de			;1504   ; DE al byte siguiente, que es el que toca
	call casilla_a_vram		;1505   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;1508   ; lee el byte que toca
	exx			;1509   ; cambia al otro juego de registros
	ld c,a			;150a
	exx			;150b   ; vuelve a los de antes
	inc de			;150c   ; DE al byte siguiente, que es el que toca
letra_del_mensaje:		; Letra del mensaje
	ld a,(de)			;150d   ; lee el byte que toca
	push hl			;150e   ; guarda HL mientras llama a al_azar_2
	push de			;150f   ; guarda DE mientras llama a al_azar_2
	call al_azar_2		;1510   ; con el registro R
	pop de			;1513   ; DE otra vez, como en 0x150F
	pop hl			;1514   ; HL otra vez, como en 0x150E
	ld bc,00040h		;1515   ; 64: para sumarlo
	ld a,h			;1518
	or 007h		;1519   ; A, con los bits de 7 puestos
	add hl,bc			;151b   ; HL + 64: para sumarlo
	cp h			;151c   ; A, contra 64: para sumarlo, byte alto
	jr nc,mira_si_acaba_el_mensaje		;151d   ; no: mira si acaba el mensaje
	res 6,l		;151f   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;1521   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;1523   ; A: solo los bits de 0x18
	ld h,a			;1525
	ld a,008h		;1526
	add a,l			;1528
	ld l,a			;1529
mira_si_acaba_el_mensaje:		; Mira si acaba el mensaje
	inc de			;152a   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;152b   ; lee el byte que toca
	bit 7,a		;152c   ; bit 7 de A?
	jr z,letra_del_mensaje		;152e   ; no: letra del mensaje
	ret			;1530   ; fin de mira_si_acaba_el_mensaje

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1531: Trozo sin usar 1531
;   0x1531..0x154c  (27 bytes)
DATA_trozo_sin_usar_1531:
	defb 0cdh,027h,013h,0ebh,079h,0e6h,007h,021h,044h,015h,085h,06fh,07ch,0ceh,000h,067h	; 1531  .'..y..!D..o|..g
	defb 07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h	; 1541  ~...@ .....

; ======================================================================
; CODIGO 0x154c..0x1560  (20 bytes)
; ======================================================================


numero_en_cifras:		; A, en centenas, decenas y unidades
	ld e,0ffh		;154c
quita_centenas:		; Quita centenas
	inc e			;154e
	sub 064h		;154f   ; A - 0x64
	jr nc,quita_centenas		;1551   ; no: quita centenas
	add a,064h		;1553   ; A + 0x64
	ld b,0ffh		;1555
quita_decenas:		; Quita decenas
	inc b			;1557
	sub 00ah		;1558   ; A - 0x0A
	jr nc,quita_decenas		;155a   ; no: quita decenas
	add a,00ah		;155c   ; A + 0x0A
	ld c,a			;155e
	ret			;155f   ; fin de quita_decenas

; ----------------------------------------------------------------------
; DATOS velocidad_en_letras: Velocidad en letras
;   0x1560..0x1564  (4 bytes)
DATA_velocidad_en_letras:
	defb 030h,037h,030h,0ffh	; 1560

; ======================================================================
; CODIGO 0x1564..0x159d  (57 bytes)
; ======================================================================


pausa:		; Con el espacio, vuelve a empezar la etapa
	xor a			;1564   ; A a cero, para si corren los relojes
	ld (01b49h),a		;1565   ; guarda si corren los relojes
	call calla_la_musica		;1568   ; calla la musica
	ld l,007h		;156b
	ld h,000h		;156d
	ld e,00ah		;156f
	ld d,014h		;1571
	ld c,006h		;1573
	ld b,003h		;1575
	call pinta_un_recuadro		;1577   ; se abre desde el centro
	ld ix,0159dh		;157a   ; textos de la pausa
	call escribe_los_textos		;157e   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten_2		;1581   ; todas
	call espera_que_suelten		;1584   ; todas
	ld a,008h		;1587
	call una_fila_del_teclado		;1589   ; la fila A, entera
	and 001h		;158c   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;158e   ; si: presentacion, relojes a cero y a correr
	ld a,001h		;1591   ; 1, para si corren los relojes
	ld (01b49h),a		;1593   ; guarda si corren los relojes
	call arranca_la_musica		;1596   ; arranca la musica
	xor a			;1599   ; A a cero, para lo que se hace en cada vuelta
	jp mueve_y_pinta		;159a   ; lo que se hace en cada vuelta

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: Textos de la pausa
;   0x159d..0x15e4  (71 bytes)
DATA_textos_de_la_pausa:
	defb 00dh,004h,047h,050h,041h,055h,053h,041h,0bah,00ch,006h,042h,045h,053h,050h,041h	; 159d  ..GPAUSA...BESPA
	defb 043h,049h,0cfh,007h,007h,002h,050h,041h,052h,041h,020h,052h,045h,049h,04eh,049h	; 15ad  CI....PARA REINI
	defb 043h,049h,041h,04ch,049h,05ah,041h,0d2h,00bh,009h,044h,04fh,054h,052h,041h,020h	; 15bd  CIALIZA...DOTRA 
	defb 054h,045h,043h,04ch,0c1h,009h,00ah,004h,050h,041h,052h,041h,020h,043h,04fh,04eh	; 15cd  TECL....PARA CON
	defb 054h,049h,04eh,055h,041h,0d2h,0ffh	; 15dd

; ======================================================================
; CODIGO 0x15e4..0x1608  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call pon_los_registros		;15e4   ; los ocho del VDP
	call borra_los_puntos		;15e7   ; los 16 KB
	call casillas_por_columnas		;15ea   ; la casilla de debajo es la siguiente
	ld b,0f1h		;15ed
	call llena_los_colores		;15ef   ; todos con el valor de B
	jp enciende_la_pantalla		;15f2   ; enciende la pantalla
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;15f5
	ld hl,01608h		;15f7   ; del 0 al 7
	ld b,008h		;15fa
un_registro:		; Un registro
	outi		;15fc
	ld a,b			;15fe
	or 080h		;15ff   ; A, con los bits de 0x80 puestos
	out (c),a		;1601
	and 07fh		;1603   ; A: solo los bits de 0x7F
	jr nz,un_registro		;1605   ; no: un registro
	ret			;1607   ; fin de un_registro

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 0 al 7
;   0x1608..0x1610  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 1608  ..6.....

; ======================================================================
; CODIGO 0x1610..0x16a3  (147 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;1610
	ld de,04000h		;1613   ; resto 4000
	ld b,000h		;1616   ; 0 vueltas
	jr llena_de_un_valor		;1618   ; llena de un valor
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;161a
	ld de,01800h		;161d   ; ocho bytes cada una
llena_de_un_valor:		; Llena de un valor
	call apunta_para_escribir		;1620   ; HL, la direccion de la VRAM
	ld c,098h		;1623
un_byte_igual:		; Un byte igual
	out (c),b		;1625
	dec de			;1627   ; DE, una vuelta menos
	ld a,d			;1628   ; queda algo en DE?
	or e			;1629   ; cero si los dos bytes de DE lo son
	jr nz,un_byte_igual		;162a   ; no: un byte igual
	ret			;162c   ; fin de un_byte_igual
casillas_por_columnas:		; La casilla de debajo es la siguiente: asi una columna se sube de corrido
	ld hl,01800h		;162d   ; ocho bytes cada una
	call apunta_para_escribir		;1630   ; HL, la direccion de la VRAM
	ld a,098h		;1633
	ld b,003h		;1635   ; 3 vueltas
un_tercio_de_casillas:		; Un tercio de casillas
	xor a			;1637   ; A a cero, y sin acarreo
una_fila_de_casillas:		; Una fila de casillas
	out (c),a		;1638
	add a,008h		;163a   ; A + 8
	jr nc,una_fila_de_casillas		;163c   ; no: una fila de casillas
	inc a			;163e
	cp 008h		;163f   ; 8?
	jr nz,una_fila_de_casillas		;1641   ; no: una fila de casillas
	djnz un_tercio_de_casillas		;1643   ; repite desde 0x1637, 3 vueltas
	ret			;1645   ; fin de una_fila_de_casillas
enciende_la_pantalla:		; Enciende la pantalla
	ld c,099h		;1646
	ld b,0e2h		;1648   ; 226 vueltas
	out (c),b		;164a
	ld b,081h		;164c   ; 129 vueltas
	out (c),b		;164e
	ret			;1650   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;1651   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1652   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;1653   ; HL, la direccion de la VRAM
un_byte_mas:		; Un byte mas
	ex af,af'			;1656   ; guarda A en el otro juego: a la VRAM
	out (098h),a		;1657   ; a la VRAM
	ex af,af'			;1659   ; recupera el A guardado
	dec bc			;165a   ; BC, una vuelta menos
	ld a,b			;165b   ; queda algo en BC?
	or c			;165c   ; cero si los dos bytes de BC lo son
	jr nz,un_byte_mas		;165d   ; no: un byte mas
	ei			;165f   ; vuelven las interrupciones, y con ellas la musica
	ret			;1660   ; fin de un_byte_mas
un_byte_a_vram:		; A, en HL
	di			;1661   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1662   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;1663   ; HL, la direccion de la VRAM
	ex af,af'			;1666   ; recupera el A guardado: a la VRAM
	out (098h),a		;1667   ; a la VRAM
	ei			;1669   ; vuelven las interrupciones, y con ellas la musica
	ret			;166a   ; fin de un_byte_a_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;166b   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;166c   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;166d   ; HL, la direccion de la VRAM
	ex af,af'			;1670   ; recupera el A guardado: 8 vueltas
	ld b,008h		;1671   ; 8 vueltas
otra_vez_el_mismo:		; Otra vez el mismo
	out (098h),a		;1673   ; a la VRAM
	djnz otra_vez_el_mismo		;1675   ; repite desde 0x1673, 8 vueltas: a la VRAM
	ei			;1677   ; vuelven las interrupciones, y con ellas la musica
	ret			;1678   ; fin de otra_vez_el_mismo
un_byte_de_la_vram:		; El de HL
	di			;1679   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;167a   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;167b   ; HL, la direccion de la VRAM
	ex af,af'			;167e   ; recupera el A guardado: a la VRAM
	in a,(098h)		;167f   ; a la VRAM
	ei			;1681   ; vuelven las interrupciones, y con ellas la musica
	ret			;1682   ; fin de un_byte_de_la_vram
copia_a_vram_2:		; BC bytes de HL a DE
	di			;1683   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;1684   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1685   ; HL, la direccion de la VRAM
	ex de,hl			;1688   ; HL pasa a DE: HL, la direccion de la VRAM
copia_otro_byte:		; Copia otro byte
	ld a,(hl)			;1689   ; lee el byte que toca: a la VRAM
	out (098h),a		;168a   ; a la VRAM
	inc hl			;168c   ; HL al byte siguiente, para la proxima
	dec bc			;168d   ; BC, una vuelta menos
	ld a,b			;168e   ; queda algo en BC?
	or c			;168f   ; cero si los dos bytes de BC lo son
	jp nz,copia_otro_byte		;1690   ; no: copia otro byte
	ei			;1693   ; vuelven las interrupciones, y con ellas la musica
	ret			;1694   ; fin de copia_otro_byte
copia_b_bytes:		; Copia b bytes
	di			;1695   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;1696   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1697   ; HL, la direccion de la VRAM
	ex de,hl			;169a   ; HL pasa a DE: HL, la direccion de la VRAM
copia_uno:		; Copia uno
	ld a,(hl)			;169b   ; lee el byte que toca: a la VRAM
	out (098h),a		;169c   ; a la VRAM
	inc hl			;169e   ; HL al byte siguiente, para la proxima
	djnz copia_uno		;169f   ; repite desde 0x169B, B vueltas: a la VRAM
	ei			;16a1   ; vuelven las interrupciones, y con ellas la musica
	ret			;16a2   ; fin de copia_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_16A3: Trozo sin usar 16A3
;   0x16a3..0x16b5  (18 bytes)
DATA_trozo_sin_usar_16A3:
	defb 0f3h,0ebh,0cdh,0e2h,016h,0ebh,0dbh,098h,077h,023h,00bh,078h,0b1h,0c2h,0a9h,016h	; 16a3  ........w#.x....
	defb 0fbh,0c9h	; 16b3

; ======================================================================
; CODIGO 0x16b5..0x16c3  (14 bytes)
; ======================================================================


lee_b_bytes:		; Lee b bytes
	di			;16b5   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;16b6   ; HL pasa a DE, y al reves
	call apunta_para_leer		;16b7   ; HL, la direccion de la VRAM
	ex de,hl			;16ba   ; HL pasa a DE: HL, la direccion de la VRAM
lee_uno:		; Lee uno
	in a,(098h)		;16bb   ; a la VRAM
	ld (hl),a			;16bd   ; lo guarda donde apunta HL: a la VRAM
	inc hl			;16be   ; HL al byte siguiente, para la proxima
	djnz lee_uno		;16bf   ; repite desde 0x16BB, B vueltas: a la VRAM
	ei			;16c1   ; vuelven las interrupciones, y con ellas la musica
	ret			;16c2   ; fin de lee_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_16C3: Trozo sin usar 16C3
;   0x16c3..0x16d4  (17 bytes)
DATA_trozo_sin_usar_16C3:
	defb 0f3h,0ebh,0cdh,0d4h,016h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,0c9h,016h	; 16c3  ......~..#.x....
	defb 0c9h	; 16d3

; ======================================================================
; CODIGO 0x16d4..0x16ed  (25 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	di			;16d4   ; sin interrupciones mientras: al VDP
	ld a,l			;16d5
	out (099h),a		;16d6   ; al VDP
	ld a,h			;16d8
	and 03fh		;16d9   ; solo 14 bits de direccion
	or 040h		;16db   ; bit 6: es para escribir
	out (099h),a		;16dd   ; al VDP
	ex (sp),hl			;16df   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;16e0   ; tiempo muerto: el VDP no va mas deprisa
	ret			;16e1   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;16e2
	out (099h),a		;16e3   ; al VDP
	ld a,h			;16e5
	and 03fh		;16e6   ; solo 14 bits de direccion
	out (099h),a		;16e8   ; al VDP
	ex (sp),hl			;16ea   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;16eb   ; tiempo muerto: el VDP no va mas deprisa
	ret			;16ec   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_16ED: Trozo sin usar 16ED
;   0x16ed..0x16fa  (13 bytes)
DATA_trozo_sin_usar_16ED:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 16ed  {..z.?.@.....

; ======================================================================
; CODIGO 0x16fa..0x1703  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;16fa   ; guarda HL: hace falta para otra cosa (ocho bytes cada)
	ld hl,01800h		;16fb   ; ocho bytes cada una
	add a,l			;16fe   ; A + ocho bytes cada una, byte bajo
	ld l,a			;16ff
	ld a,(hl)			;1700   ; lee el byte que toca
	pop hl			;1701   ; HL otra vez, como en 0x16FA
	ret			;1702   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El byte de color del MSX; los tres primeros los
;   tapa el programa
;   0x1703..0x1800  (253 bytes)
DATA_colores_del_spectrum:
	defb 0d1h,0c1h,071h,091h,0e1h,014h,044h,064h,0d4h,0c4h,074h,094h,0e4h,016h,046h,066h	; 1703  ..q...Dd..t...Ff
	defb 0d6h,0c6h,076h,096h,0e6h,01dh,04dh,06dh,0ddh,0cdh,07dh,09dh,0edh,01ch,04ch,06ch	; 1713  ..v...Mm..}...Ll
	defb 0dch,0cch,07ch,09ch,0ech,017h,047h,067h,0d7h,0c7h,077h,097h,0e7h,019h,049h,069h	; 1723  ..|...Gg..w...Ii
	defb 0d9h,0c9h,079h,099h,0e9h,01eh,04eh,06eh,0deh,0ceh,07eh,09eh,0eeh,011h,041h,061h	; 1733  ..y...Nn..~...Aa
	defb 081h,021h,071h,0a1h,0f1h,014h,044h,064h,084h,024h,074h,0a4h,0f4h,016h,046h,066h	; 1743  .!q...Dd.$t...Ff
	defb 086h,026h,076h,0a6h,0f6h,018h,048h,068h,088h,028h,078h,0a8h,0f8h,012h,042h,062h	; 1753  .&v...Hh.(x...Bb
	defb 082h,022h,072h,0a2h,0f2h,017h,047h,067h,087h,027h,077h,0a7h,0f7h,01ah,04ah,06ah	; 1763  ."r...Gg.'w...Jj
	defb 08ah,02ah,07ah,0aah,0fah,01fh,04fh,06fh,08fh,02fh,07fh,0afh,0ffh,01eh,0ffh,01ch	; 1773  .*z...Oo./......
	defb 0d6h,064h,030h,0fbh,0c6h,064h,006h,0ffh,004h,0d6h,00ah,030h,0fbh,0c6h,00ah,04fh	; 1783  .d0..d.....0...O
	defb 0c9h,030h,037h,030h,0ffh,01ah,087h,087h,087h,04fh,013h,01ah,087h,087h,087h,047h	; 1793  .070.....O.....G
	defb 013h,0cdh,073h,012h,01ah,0d9h,04fh,0d9h,013h,01ah,0e5h,0d5h,0cdh,00ah,014h,0d1h	; 17a3  ..s...O.........
	defb 0e1h,001h,040h,000h,07ch,0f6h,007h,009h,0bch,030h,00bh,0cbh,0b5h,0cbh,0bdh,0e6h	; 17b3  ..@.|....0......
	defb 018h,067h,03eh,008h,085h,06fh,013h,01ah,0cbh,07fh,028h,0ddh,0c9h,0e5h,02ah,0dfh	; 17c3  .g>..o....(...*.
	defb 017h,0edh,05fh,00fh,08dh,0aeh,06fh,022h,0dfh,017h,0e1h,0c9h,000h,0a3h,0cdh,073h	; 17d3  .._...o".......s
	defb 012h,0ebh,079h,0e6h,007h,021h,0f4h,017h,085h,06fh,07ch,0ceh,000h,067h,07eh,0ebh	; 17e3  ..y..!...o|..g~.
	defb 0c9h,080h,040h,020h,010h,008h,004h,002h,001h,000h,07ch,0c6h,0a6h	; 17f3  ..@ ......|..

; ----------------------------------------------------------------------
; DATOS letras_y_simbolos: Ocho bytes cada una
;   0x1800..0x1991  (401 bytes)
DATA_letras_y_simbolos:
	defb 011h,041h,061h,0d1h,0c1h,071h,091h,0e1h,014h,044h,064h,0d4h,0c4h,074h,094h,0e4h	; 1800  .Aa..q...Dd..t..
	defb 016h,046h,066h,0d6h,0c6h,076h,096h,0e6h,01dh,04dh,06dh,0ddh,0cdh,07dh,09dh,0edh	; 1810  .Ff..v...Mm..}..
	defb 01ch,04ch,06ch,0dch,0cch,07ch,09ch,0ech,017h,047h,067h,0d7h,0c7h,077h,097h,0e7h	; 1820  .Ll..|...Gg..w..
	defb 019h,049h,069h,0d9h,0c9h,079h,099h,0e9h,01eh,04eh,06eh,0deh,0ceh,07eh,09eh,0eeh	; 1830  .Ii..y...Nn..~..
	defb 011h,041h,061h,081h,021h,071h,0a1h,0f1h,014h,044h,064h,084h,024h,074h,0a4h,0f4h	; 1840  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,086h,026h,076h,0a6h,0f6h,018h,048h,068h,088h,028h,078h,0a8h,0f8h	; 1850  .Ff.&v...Hh.(x..
	defb 012h,042h,062h,082h,022h,072h,0a2h,0f2h,017h,047h,067h,087h,027h,077h,0a7h,0f7h	; 1860  .Bb."r...Gg.'w..
	defb 01ah,04ah,06ah,08ah,02ah,07ah,0aah,0fah,01fh,04fh,06fh,08fh,02fh,07fh,0afh,0ffh	; 1870  .Jj.*z...Oo./...
	defb 000h,07ch,0c6h,0a6h,0d6h,0cah,0c6h,07ch,000h,018h,038h,018h,018h,018h,018h,07eh	; 1880  .|.....|..8....~
	defb 000h,07ch,0c6h,006h,03ch,060h,0c2h,0feh,000h,07ch,0c6h,006h,03ch,006h,0c6h,07ch	; 1890  .|..<`...|..<..|
	defb 000h,01ch,03ch,06ch,0cch,0feh,00ch,01eh,000h,0feh,0c2h,0c0h,0fch,006h,0c6h,07ch	; 18a0  ..<l...........|
	defb 000h,07ch,0c6h,0c0h,0fch,0c6h,0c6h,07ch,000h,0feh,086h,00ch,018h,030h,030h,030h	; 18b0  .|.....|.....000
	defb 000h,07ch,0c6h,0c6h,07ch,0c6h,0c6h,07ch,000h,07ch,0c6h,0c6h,07eh,006h,0c6h,07ch	; 18c0  .|..|..|.|..~..|
	defb 000h,000h,000h,018h,018h,000h,018h,018h,000h,000h,07ch,0c6h,0c6h,0feh,0c6h,0c6h	; 18d0  ..........|.....
	defb 0c6h,000h,0fch,066h,066h,07ch,066h,066h,0fch,000h,03ch,066h,0c0h,0c0h,0c0h,066h	; 18e0  ...ff|ff..<f...f
	defb 03ch,000h,0f8h,06ch,066h,066h,066h,06ch,0f8h,000h,0feh,062h,068h,078h,068h,062h	; 18f0  <..lfffl...bhxhb
	defb 0feh,000h,0feh,062h,068h,078h,068h,060h,0f0h,000h,03ch,066h,0c0h,0c0h,0ceh,066h	; 1900  ...bhxh`..<f...f
	defb 03ch,000h,0e6h,066h,066h,07eh,066h,066h,0e6h,000h,03ch,018h,018h,018h,018h,018h	; 1910  <..ff~ff..<.....
	defb 03ch,000h,01eh,00ch,00ch,00ch,0cch,0cch,078h,000h,0e6h,066h,06ch,078h,06ch,066h	; 1920  <.......x..flxlf
	defb 0e6h,000h,0f0h,060h,060h,060h,060h,062h,0feh,000h,0c6h,0eeh,0feh,0d6h,0c6h,0c6h	; 1930  ...````b........
	defb 0c6h,000h,0c6h,0e6h,0f6h,0deh,0ceh,0c6h,0c6h,000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h	; 1940  ..........|.....
	defb 07ch,000h,0fch,066h,066h,07ch,060h,060h,0f0h,000h,07ch,0c6h,0c6h,0c6h,0c2h,0cch	; 1950  |..ff|``..|.....
	defb 076h,000h,0fch,066h,066h,07ch,06ch,066h,0f6h,000h,07ch,0c6h,0c0h,07ch,006h,0c6h	; 1960  v..ff|lf..|..|..
	defb 07ch,000h,07eh,05ah,018h,018h,018h,018h,03ch,000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h	; 1970  |.~Z....<.......
	defb 07ch,000h,0c6h,0c6h,0c6h,0c6h,0c6h,06ch,038h,000h,0c6h,0c6h,0c6h,0d6h,0d6h,0feh	; 1980  |......l8.......
	defb 06ch	; 1990

; ----------------------------------------------------------------------
; DATOS mas_letras: Ocho bytes cada una
;   0x1991..0x19e1  (80 bytes)
DATA_mas_letras:
	defb 000h,0c6h,0c6h,06ch,038h,06ch,0c6h,0c6h,000h,066h,066h,066h,03ch,018h,018h,03ch	; 1991  ...l8l...fff<..<
	defb 000h,0feh,086h,00ch,018h,030h,062h,0feh,000h,07ch,0c6h,0bah,0a2h,0bah,0c6h,07ch	; 19a1  .....0b..|.....|
	defb 00eh,01ch,02ah,050h,0e0h,0c0h,000h,080h,001h,002h,004h,009h,010h,023h,040h,0ffh	; 19b1  ..*P.........#@.
	defb 0ffh,000h,000h,0ffh,000h,033h,000h,0ffh,0ffh,000h,000h,0ffh,000h,000h,000h,0ffh	; 19c1  .....3..........
	defb 080h,05ch,02eh,0f7h,00bh,004h,002h,0ffh,000h,000h,000h,018h,018h,07eh,03ch,018h	; 19d1  .\...........~<.

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Dieciseis bytes cada una
;   0x19e1..0x1aa5  (196 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 19e1  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 19f1  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 1a01  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1a11  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 1a21  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1a31  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1a41  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 1a51  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1a61  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1a71  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 1a81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a91  ................
	defb 0ffh,0a1h,01ah,000h	; 1aa1

; ======================================================================
; CODIGO 0x1aa5..0x1b46  (161 bytes)
; ======================================================================


gasta_energia:		; Segun la velocidad y si va por fuera; a cero, frena
	ld a,(01b49h)		;1aa5   ; si corren los relojes
	and a			;1aa8   ; es cero? (si corren los relojes)
	ret z			;1aa9   ; sale de gasta_energia si es cero: si corren los relojes
	ld ix,01b4ah		;1aaa   ; el reloj del mejor
	ld b,090h		;1aae
	ld c,008h		;1ab0
	call un_reloj		;1ab2   ; cincuenta cuadros, un segundo
	ld ix,01b54h		;1ab5   ; tu reloj
	ld b,090h		;1ab9
	ld c,000h		;1abb
	call un_reloj		;1abd   ; cincuenta cuadros, un segundo
	ret			;1ac0   ; fin de gasta_energia
un_reloj:		; Cincuenta cuadros, un segundo; las cifras son letras
	push bc			;1ac1   ; guarda BC mientras llama a escribe_en_grande
	ld a,(ix+000h)		;1ac2   ; los cuadros
	inc a			;1ac5   ; los cuadros + 1
	ld (ix+000h),a		;1ac6   ; guarda los cuadros
	cp 032h		;1ac9   ; los cuadros: 0x32?
	jr nz,centesimas		;1acb   ; no: cincuenta cuadros por segundo
	ld (ix+000h),000h		;1acd   ; los cuadros, a cero
	inc (ix+007h)		;1ad1   ; los segundos en total, uno mas
	jr nz,un_segundo_mas		;1ad4   ; no: un segundo mas
	inc (ix+008h)		;1ad6   ; los segundos en total, byte alto, uno mas
un_segundo_mas:		; Un segundo mas
	ld a,(ix+005h)		;1ad9   ; los segundos
	inc a			;1adc   ; los segundos + 1
	ld (ix+005h),a		;1add   ; guarda los segundos
	cp 03ah		;1ae0   ; los segundos: 0x3A?
	jr c,minutos_y_segundos_escritos		;1ae2   ; si: minutos y segundos escritos
	ld (ix+005h),030h		;1ae4   ; los segundos: 0x30
	ld a,(ix+004h)		;1ae8   ; las decenas de segundo
	inc a			;1aeb   ; las decenas de segundo + 1
	ld (ix+004h),a		;1aec   ; guarda las decenas de segundo
	cp 036h		;1aef   ; las decenas de segundo: 0x36?
	jr c,minutos_y_segundos_escritos		;1af1   ; si: minutos y segundos escritos
	ld (ix+004h),030h		;1af3   ; las decenas de segundo: 0x30
	ld a,(ix+002h)		;1af7   ; los minutos
	inc a			;1afa   ; los minutos + 1
	ld (ix+002h),a		;1afb   ; guarda los minutos
	cp 03ah		;1afe   ; los minutos: 0x3A?
	jr c,minutos_y_segundos_escritos		;1b00   ; si: minutos y segundos escritos
	ld (ix+002h),030h		;1b02   ; los minutos: 0x30
	ld a,(ix+001h)		;1b06   ; las decenas de minuto
	inc a			;1b09   ; las decenas de minuto + 1
	ld (ix+001h),a		;1b0a   ; guarda las decenas de minuto
	cp 036h		;1b0d   ; las decenas de minuto: 0x36?
	jr c,minutos_y_segundos_escritos		;1b0f   ; si: minutos y segundos escritos
	ld (ix+001h),030h		;1b11   ; las decenas de minuto: 0x30
minutos_y_segundos_escritos:		; Minutos y segundos escritos
	inc ix		;1b15   ; IX al byte siguiente
	ld a,c			;1b17
	and a			;1b18   ; mira si A es cero
	call nz,escribe_en_grande		;1b19   ; cifras de 8 por 16, hasta un 0xFF
	xor a			;1b1c   ; A a cero, y sin acarreo
centesimas:		; Cincuenta cuadros por segundo: van de dos en dos
	pop bc			;1b1d   ; BC otra vez, como en 0x1AC1
	bit 1,a		;1b1e   ; bit 1 de los cuadros?
	ret nz			;1b20   ; sale de centesimas si no es cero
	add a,a			;1b21   ; los cuadros + los cuadros
	ld e,0ffh		;1b22
quita_decenas_de_centesima:		; Quita decenas de centesima
	inc e			;1b24
	sub 00ah		;1b25   ; A - 0x0A
	jr nc,quita_decenas_de_centesima		;1b27   ; no: quita decenas de centesima
	add a,00ah		;1b29   ; A + 0x0A
	ld hl,01b48h		;1b2b   ; las centesimas en letras
	add a,0b0h		;1b2e   ; A + 0xB0
	ld (hl),a			;1b30   ; lo guarda en las centesimas en letras
	dec hl			;1b31   ; HL, al byte de antes de las centesimas en letras
	ld a,e			;1b32
	add a,030h		;1b33   ; A + 0x30
	ld (hl),a			;1b35   ; lo guarda en las centesimas en letras
	dec hl			;1b36   ; HL, al byte de antes de las centesimas en letras
	ex de,hl			;1b37   ; HL pasa a DE: las centesimas en letras
	ld a,b			;1b38
	add a,008h		;1b39   ; A + 8
	ld b,a			;1b3b
	ld a,c			;1b3c
	add a,028h		;1b3d   ; A + 0x28
	ld c,a			;1b3f
	cp 028h		;1b40   ; 0x28?
	call nz,escribe_un_texto		;1b42   ; el color, y letras hasta la que lleva el bit 7
	ret			;1b45   ; fin de quita_decenas_de_centesima

; ----------------------------------------------------------------------
; DATOS suelto_1B46: Suelto 1B46
;   0x1b46..0x1b49  (3 bytes)
DATA_suelto_1B46:
	defb 004h,041h,0c2h	; 1b46

; ----------------------------------------------------------------------
; DATOS relojes_en_marcha: Relojes en marcha
;   0x1b49..0x1b4a  (1 bytes)
DATA_relojes_en_marcha:
	defb 000h	; 1b49

; ----------------------------------------------------------------------
; DATOS reloj_del_mejor: Cuadros, minutos y segundos en letras, y los segundos
;   en dos bytes
;   0x1b4a..0x1b54  (10 bytes)
DATA_reloj_del_mejor:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,001h	; 1b4a  .00:00....

; ----------------------------------------------------------------------
; DATOS tu_reloj: Igual
;   0x1b54..0x1b5e  (10 bytes)
DATA_tu_reloj:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,000h	; 1b54  .00:00....

; ======================================================================
; CODIGO 0x1b5e..0x1bd3  (117 bytes)
; ======================================================================


empieza:		; Guarda los registros y prepara la pantalla
	di			;1b5e   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;1b5f   ; guarda IX: se saca mas adelante, en otra parte
	push iy		;1b61   ; guarda IY: se saca mas adelante, en otra parte
	exx			;1b63   ; cambia al otro juego de registros
	push hl			;1b64   ; guarda HL: se saca mas adelante, en otra parte
	push de			;1b65   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;1b66   ; guarda BC: se saca mas adelante, en otra parte
	exx			;1b67   ; vuelve a los de antes: la pila del lector
	ex af,af'			;1b68   ; guarda A en el otro juego: la pila del lector
	push af			;1b69   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld (01bd3h),sp		;1b6a   ; guarda la pila del lector
	ld sp,011ffh		;1b6e
	xor a			;1b71   ; A a cero, para color del borde del spectrum
	call color_del_borde_del_spectrum		;1b72   ; color del borde del spectrum
	call prepara_la_pantalla		;1b75   ; SCREEN 2, con la VRAM limpia
	call prepara_la_interrupcion		;1b78   ; prepara la interrupcion
	call direcciones_de_las_lineas		;1b7b   ; direcciones de las lineas
empieza_la_carrera:		; Presentacion, relojes a cero y a correr
	call calla_la_musica		;1b7e   ; calla la musica
	call presentacion_de_la_etapa		;1b81   ; alterna los favoritos y como va la general
	call preparado		;1b84   ; el letrero de antes de salir
	call arranca_la_musica		;1b87   ; arranca la musica
	ld de,01b4ah		;1b8a   ; el reloj del mejor
	ld hl,01f4bh		;1b8d   ; reloj a cero
	ld bc,00009h		;1b90   ; 9 bytes
	ldir		;1b93   ; copia reloj a cero en: el reloj del mejor
	ld de,01b54h		;1b95   ; tu reloj
	ld hl,01f4bh		;1b98   ; reloj a cero
	ld bc,00009h		;1b9b   ; 9 bytes
	ldir		;1b9e   ; copia reloj a cero en: tu reloj
	call pinta_los_marcadores		;1ba0   ; pinta los marcadores
	call prepara_la_carrera		;1ba3   ; sitio, linea, velocidad y los ocho rivales
	ld a,001h		;1ba6   ; 1, para si corren los relojes
	ld (01b49h),a		;1ba8   ; guarda si corren los relojes
vuelta_de_la_carrera:		; Los mandos; con la sexta tecla, la pausa
	ei			;1bab   ; vuelven las interrupciones, y con ellas la musica
	call mira_el_mando		;1bac   ; un bit por direccion
	bit 5,a		;1baf   ; bit 5 de A?
	jp nz,pausa		;1bb1   ; si: con el espacio, vuelve a empezar la etapa
mueve_y_pinta:		; Lo que se hace en cada vuelta
	push af			;1bb4   ; guarda A y banderas mientras llama a monta_la_vista y mueve_a_los_rivales
	call monta_la_vista		;1bb5   ; el fondo va a la mitad de velocidad que lo de delante
	call mueve_a_los_rivales		;1bb8   ; los ocho, por su camino grabado
	pop af			;1bbb   ; A y banderas otra vez: avanza, cambia de linea y pedalea
	call mueve_al_corredor		;1bbc   ; avanza, cambia de linea y pedalea
	call pinta_y_ensenia		;1bbf   ; las figuras, y espera a que la interrupcion lo suba
	call pinta_el_plano_de_abajo		;1bc2   ; donde va cada uno
	call pinta_la_velocidad		;1bc5   ; pinta la velocidad
	call mira_los_puestos		;1bc8   ; mira los puestos
	call mira_la_meta		;1bcb   ; al llegar para los relojes y espera
	call quita_o_pon_la_musica		;1bce   ; con la V
	jr vuelta_de_la_carrera		;1bd1   ; los mandos

; ----------------------------------------------------------------------
; DATOS pila_del_lector: Pila del lector
;   0x1bd3..0x1bd5  (2 bytes)
DATA_pila_del_lector:
	defb 000h,000h	; 1bd3

; ======================================================================
; CODIGO 0x1bd5..0x1c55  (128 bytes)
; ======================================================================


prepara_la_carrera:		; Sitio, linea, velocidad y los ocho rivales
	call vacia_la_lista_de_figuras		;1bd5   ; vacia la lista de figuras
	xor a			;1bd8   ; A a cero, y sin acarreo
	ld (01f03h),a		;1bd9
	ld (01df8h),a		;1bdc   ; guarda si se ha llegado
	ld (02644h),a		;1bdf   ; guarda lo que se espera en la meta
	ld (01277h),a		;1be2   ; guarda si se esta en el podio
	ld hl,00be2h		;1be5
	ld (029bah),hl		;1be8   ; guarda lo que falta para la meta
	ld (029bch),a		;1beb   ; guarda lo que falta, byte alto
	ld hl,00000h		;1bee
	ld (029bdh),hl		;1bf1   ; guarda la fila de la vista
	ld a,068h		;1bf4   ; 0x68, para la linea por la que vas
	ld (029b7h),a		;1bf6   ; guarda la linea por la que vas
	ld (0431dh),a		;1bf9   ; guarda el lider que se ve
	ld hl,0ffffh		;1bfc
	ld (03d28h),hl		;1bff   ; guarda el tiempo del lider que se ve
	ld (03d26h),hl		;1c02   ; guarda el tiempo tuyo que se ve
	ld hl,04b58h		;1c05   ; lo mismo, y por donde va cada uno
	ld de,04ad8h		;1c08   ; los rivales
	ld bc,00080h		;1c0b   ; 128 bytes
	ldir		;1c0e   ; copia lo mismo, y por donde va cada uno en: los rivales
	ld a,0ffh		;1c10   ; 0xFF, para el ultimo en llegar
	ld (049a6h),a		;1c12   ; guarda el ultimo en llegar
	xor a			;1c15   ; A a cero, para un dato que nadie lee
	ld (03c06h),a		;1c16   ; guarda un dato que nadie lee
	call borra_las_listas		;1c19   ; borra las listas
	ld hl,0967dh		;1c1c
	ld (hl),042h		;1c1f
	inc h			;1c21
	ld (hl),041h		;1c22
	ld hl,09587h		;1c24   ; carteles que cambian
	ld (hl),002h		;1c27   ; 2, en carteles que cambian
	inc h			;1c29   ; carteles que cambian, byte alto + 1
	ld (hl),001h		;1c2a   ; 1, en carteles que cambian
	ld a,028h		;1c2c   ; 0x28, para la velocidad
	ld (01df7h),a		;1c2e   ; guarda la velocidad
	ld a,000h		;1c31   ; 0, para los cuadros desde el ultimo pulso
	ld (047b1h),a		;1c33   ; guarda los cuadros desde el ultimo pulso
	ld (047b0h),a		;1c36   ; guarda el ultimo pulso del fuego
	ret			;1c39   ; fin de prepara_la_carrera
borra_las_listas:		; Borra las listas
	ld hl,04a38h		;1c3a   ; los tiempos de llegada
	ld de,04a39h		;1c3d   ; el tiempo del primero en el parcial
	ld bc,0004fh		;1c40   ; 79 bytes
	ld (hl),000h		;1c43   ; 0, en los tiempos de llegada
	ldir		;1c45   ; copia los tiempos de llegada en: el tiempo del primero en el parcial
	ld hl,01c55h		;1c47   ; la lista del final
	ld de,01c56h		;1c4a   ; el tiempo del primero en el final
	ld bc,00023h		;1c4d   ; 35 bytes
	ld (hl),000h		;1c50   ; 0, en la lista del final
	ldir		;1c52   ; copia la lista del final en: el tiempo del primero en el final
	ret			;1c54   ; fin de borra_las_listas

; ----------------------------------------------------------------------
; DATOS lista_de_puestos: Trece: quien es y por que linea va
;   0x1c55..0x1c7d  (40 bytes)
DATA_lista_de_puestos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c65  ................
	defb 000h,000h,000h,000h,046h,041h,046h,055h	; 1c75  ....FAFU

; ======================================================================
; CODIGO 0x1c7d..0x1dcb  (334 bytes)
; ======================================================================


mueve_al_corredor:		; Avanza, cambia de linea y pedalea
	ld a,(0967dh)		;1c7d
	cp 002h		;1c80   ; 2?
	jr z,segundo_cartel		;1c82   ; si: segundo cartel
	ld hl,(029bah)		;1c84   ; lo que falta para la meta
	ld de,00ba9h		;1c87   ; 2985: para restarlo
	and a			;1c8a   ; quita el acarreo antes de restar
	sbc hl,de		;1c8b   ; lo que falta para la meta - 2985: para restarlo
	jr nc,segundo_cartel		;1c8d   ; no: segundo cartel
	ld hl,0967dh		;1c8f
	ld (hl),002h		;1c92
	inc h			;1c94
	ld (hl),001h		;1c95
	jr cambia_de_linea		;1c97   ; arriba o abajo, mas cuanto mas corre
segundo_cartel:		; Segundo cartel
	ld a,(09587h)		;1c99   ; carteles que cambian
	cp 040h		;1c9c   ; carteles que cambian: 0x40?
	jr z,cambia_de_linea		;1c9e   ; si: arriba o abajo, mas cuanto mas corre
	ld hl,(029bah)		;1ca0   ; lo que falta para la meta
	ld de,00464h		;1ca3   ; 1124: para restarlo
	and a			;1ca6   ; quita el acarreo antes de restar
	sbc hl,de		;1ca7   ; lo que falta para la meta - 1124: para restarlo
	jr nc,cambia_de_linea		;1ca9   ; no: arriba o abajo, mas cuanto mas corre
	ld hl,09587h		;1cab   ; carteles que cambian
	ld (hl),040h		;1cae   ; 0x40, en carteles que cambian
	inc h			;1cb0   ; carteles que cambian, byte alto + 1
	ld (hl),03fh		;1cb1   ; 0x3F, en carteles que cambian
cambia_de_linea:		; Arriba o abajo, mas cuanto mas corre
	ld a,(01df7h)		;1cb3   ; la velocidad
	and a			;1cb6   ; es cero? (la velocidad)
	jr z,avanza		;1cb7   ; si: avanza
	call mira_el_mando		;1cb9   ; un bit por direccion
	and 00ch		;1cbc   ; A: solo los bits de 0x0C
	jr z,avanza		;1cbe   ; si: avanza
	cp 00ch		;1cc0   ; 0x0C?
	jr z,avanza		;1cc2   ; si: avanza
	ld a,(01df7h)		;1cc4   ; la velocidad
	srl a		;1cc7   ; entre 32: la velocidad
	srl a		;1cc9   ; entre 32: la velocidad
	srl a		;1ccb   ; entre 32: la velocidad
	srl a		;1ccd   ; entre 32: la velocidad
	srl a		;1ccf   ; entre 32: la velocidad
	ld c,a			;1cd1   ; la velocidad, a C
	bit 3,e		;1cd2   ; bit 3 de E?
	jr z,baja_de_linea		;1cd4   ; no: baja de linea
	ld a,(029b7h)		;1cd6   ; la linea por la que vas
	sub c			;1cd9   ; la linea por la que vas - la velocidad
	cp 048h		;1cda   ; la linea por la que vas - la velocidad: 0x48?
	jr nc,tope_de_arriba		;1cdc   ; no: tope de arriba
	ld a,048h		;1cde   ; 0x48, para la linea por la que vas
tope_de_arriba:		; Tope de arriba
	ld (029b7h),a		;1ce0   ; guarda la linea por la que vas
	jr avanza		;1ce3   ; avanza
baja_de_linea:		; Baja de linea
	ld a,(029b7h)		;1ce5   ; la linea por la que vas
	add a,c			;1ce8   ; la linea por la que vas + la velocidad
	cp 086h		;1ce9   ; la linea por la que vas + la velocidad: 0x86?
	jr c,guarda_la_linea		;1ceb   ; si: guarda la linea
	ld a,085h		;1ced   ; 0x85, para la linea por la que vas
guarda_la_linea:		; Guarda la linea
	ld (029b7h),a		;1cef   ; guarda la linea por la que vas
avanza:		; Avanza
	ld a,(01df7h)		;1cf2   ; la velocidad
	neg		;1cf5   ; la velocidad, con el signo cambiado
	ld l,a			;1cf7   ; la velocidad, a L
	ld h,000h		;1cf8   ; H a cero, para multiplicar solo L
	ld b,h			;1cfa   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1cfb   ; bit 7 de la velocidad?
	jr z,suma_la_velocidad		;1cfd   ; no: suma la velocidad
	ld h,0ffh		;1cff
	ld b,h			;1d01
suma_la_velocidad:		; Suma la velocidad
	add hl,hl			;1d02   ; HL x 2, y quedan 1
	add hl,hl			;1d03   ; HL x 2, y ya esta
	ex de,hl			;1d04   ; HL pasa a DE, y al reves
	ld hl,(029b9h)		;1d05   ; la fraccion del sitio
	ld a,(029bbh)		;1d08   ; lo que falta, byte alto
	add hl,de			;1d0b   ; la fraccion del sitio + DE
	adc a,b			;1d0c   ; lo que falta, byte alto + H a cero, para multiplicar solo L
	ld (029b9h),hl		;1d0d   ; guarda la fraccion del sitio
	ld (029bbh),a		;1d10   ; guarda lo que falta, byte alto
	ld iy,01dedh		;1d13   ; tu ficha
	call que_dibujo_toca		;1d17   ; el pedaleo, segun la velocidad
	sla e		;1d1a   ; x 2: el pedaleo, segun la velocidad
	ld d,000h		;1d1c   ; D a cero: solo cuenta E
	ld hl,01e9bh		;1d1e   ; las dos mitades de cada dibujo
	add hl,de			;1d21   ; las dos mitades de cada dibujo + DE
	ld b,(hl)			;1d22   ; B, de las dos mitades de cada dibujo
	ld a,(029b7h)		;1d23   ; la linea por la que vas
	ld d,a			;1d26   ; la linea por la que vas, a D
	ld e,070h		;1d27
	push hl			;1d29   ; guarda HL mientras llama a apunta_uno_del_publico
	call apunta_uno_del_publico		;1d2a   ; apunta uno del publico
	pop hl			;1d2d   ; HL otra vez: la linea por la que vas
	inc hl			;1d2e   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;1d2f
	ld a,(029b7h)		;1d30   ; la linea por la que vas
	ld d,a			;1d33   ; la linea por la que vas, a D
	ld e,090h		;1d34
	call apunta_uno_del_publico		;1d36   ; apunta uno del publico
	ei			;1d39   ; vuelven las interrupciones, y con ellas la musica
	ret			;1d3a   ; fin de suma_la_velocidad
que_dibujo_toca:		; El pedaleo, segun la velocidad
	ld a,(iy+00ah)		;1d3b   ; su velocidad
	and a			;1d3e   ; es cero? (su velocidad)
	jr nz,mira_si_cambia_de_marcha		;1d3f   ; no: mira si cambia de marcha
	call lee_el_dibujo		;1d41   ; con Z si no hay
	ret			;1d44   ; fin de que_dibujo_toca
mira_si_cambia_de_marcha:		; Mira si cambia de marcha
	srl a		;1d45   ; A: entre 2
	srl a		;1d47   ; A: entre 2
	srl a		;1d49   ; A: entre 2
	srl a		;1d4b   ; A: entre 2
	ld c,a			;1d4d
	ld a,(iy+00bh)		;1d4e   ; su postura
	cp 009h		;1d51   ; su postura: 9?
	jr nz,mira_si_cambia_de_postura		;1d53   ; no: mira si cambia de postura
	ld c,009h		;1d55
mira_si_cambia_de_postura:		; Mira si cambia de postura
	cp 008h		;1d57   ; su postura: 8?
	jr z,cambio_de_postura		;1d59   ; si: cambio de postura
	cp c			;1d5b   ; su postura, contra C
	jr z,postura_igual		;1d5c   ; si: postura igual
	jr c,cambia_a_menos		;1d5e   ; si: cambia a menos
	cp 007h		;1d60   ; su postura: 7?
	jr nz,postura_igual		;1d62   ; no: postura igual
	ld c,008h		;1d64
	jr empieza_otra_postura		;1d66   ; empieza otra postura
cambia_a_menos:		; Cambia a menos
	cp 006h		;1d68   ; su postura: 6?
	jr nz,postura_igual		;1d6a   ; no: postura igual
	ld c,008h		;1d6c
	jr empieza_otra_postura		;1d6e   ; empieza otra postura
postura_igual:		; Postura igual
	ld a,c			;1d70
	ld (iy+00bh),a		;1d71   ; guarda su postura
pedalada_siguiente:		; Pedalada siguiente
	ld a,(iy+00dh)		;1d74   ; la pedalada
	inc a			;1d77   ; la pedalada + 1
	and 003h		;1d78   ; la pedalada: solo los bits de 3
	ld (iy+00dh),a		;1d7a   ; guarda la pedalada
	jr z,vuelta_siguiente		;1d7d   ; si: vuelta siguiente
	call lee_el_dibujo		;1d7f   ; con Z si no hay
	jr z,pedalada_siguiente		;1d82   ; si: pedalada siguiente
	ret			;1d84   ; fin de pedalada_siguiente
vuelta_siguiente:		; Vuelta siguiente
	ld a,(iy+00ch)		;1d85   ; la vuelta de los pedales
	inc a			;1d88   ; la vuelta de los pedales + 1
	and 003h		;1d89   ; la vuelta de los pedales: solo los bits de 3
	ld (iy+00ch),a		;1d8b   ; guarda la vuelta de los pedales
	call lee_el_dibujo		;1d8e   ; con Z si no hay
	jr z,vuelta_siguiente		;1d91   ; si: vuelta siguiente
	ret			;1d93   ; fin de vuelta_siguiente
empieza_otra_postura:		; Empieza otra postura
	ld a,c			;1d94
	ld (iy+00bh),a		;1d95   ; guarda su postura
	xor a			;1d98   ; A a cero, para la pedalada
	ld (iy+00dh),a		;1d99   ; guarda la pedalada
	ld (iy+00ch),a		;1d9c   ; guarda la vuelta de los pedales
	call lee_el_dibujo		;1d9f   ; con Z si no hay
	ret			;1da2   ; fin de empieza_otra_postura
cambio_de_postura:		; Cambio de postura
	ld a,(iy+00dh)		;1da3   ; la pedalada
	inc a			;1da6   ; la pedalada + 1
	and 003h		;1da7   ; la pedalada: solo los bits de 3
	ld (iy+00dh),a		;1da9   ; guarda la pedalada
	call lee_el_dibujo		;1dac   ; con Z si no hay
	jr nz,acaba_el_cambio_de_postura		;1daf   ; no: acaba el cambio de postura
	ret			;1db1   ; fin de cambio_de_postura
acaba_el_cambio_de_postura:		; Acaba el cambio de postura
	ld a,(iy+00ah)		;1db2   ; su velocidad
	srl a		;1db5   ; entre 16: su velocidad
	srl a		;1db7   ; entre 16: su velocidad
	srl a		;1db9   ; entre 16: su velocidad
	srl a		;1dbb   ; entre 16: su velocidad
	ld (iy+00bh),a		;1dbd   ; guarda su postura
	xor a			;1dc0   ; A a cero, para la pedalada
	ld (iy+00dh),a		;1dc1   ; guarda la pedalada
	ld (iy+00ch),a		;1dc4   ; guarda la vuelta de los pedales
	call lee_el_dibujo		;1dc7   ; con Z si no hay
	ret			;1dca   ; fin de acaba_el_cambio_de_postura

; ----------------------------------------------------------------------
; DATOS suelto_1DCB: Suelto 1DCB
;   0x1dcb..0x1dcc  (1 bytes)
DATA_suelto_1DCB:
	defb 0c9h	; 1dcb

; ======================================================================
; CODIGO 0x1dcc..0x1ded  (33 bytes)
; ======================================================================


lee_el_dibujo:		; Con Z si no hay
	ld a,(iy+00bh)		;1dcc   ; su postura
	ld l,a			;1dcf   ; su postura, a L
	ld h,000h		;1dd0   ; H a cero, para multiplicar solo L
	add hl,hl			;1dd2   ; x 16: su postura
	add hl,hl			;1dd3   ; x 16: su postura
	add hl,hl			;1dd4   ; x 16: su postura
	add hl,hl			;1dd5   ; x 16: su postura
	ld a,(iy+00ch)		;1dd6   ; la vuelta de los pedales
	add a,a			;1dd9   ; x 4: la vuelta de los pedales
	add a,a			;1dda   ; x 4: la vuelta de los pedales
	ld c,a			;1ddb   ; la vuelta de los pedales + la + la vuelta de los, a C
	ld a,(iy+00dh)		;1ddc   ; la pedalada
	add a,c			;1ddf   ; la pedalada + la vuelta de los pedales + la + la
	ld c,a			;1de0   ; la pedalada + la vuelta de los pedales + la, a C
	ld b,000h		;1de1   ; B a cero: solo cuenta C
	add hl,bc			;1de3   ; HL + BC
	ld bc,01dfbh		;1de4
	add hl,bc			;1de7   ; HL + dieciseis por postura
	ld a,(hl)			;1de8   ; lee el byte que toca
	ld e,a			;1de9   ; dieciseis por postura, a E
	cp 0ffh		;1dea   ; es 0xFF?
	ret			;1dec   ; sale con las banderas de esa comparacion de lee_el_dibujo

; ----------------------------------------------------------------------
; DATOS tu_ficha: La velocidad, la postura y la pedalada
;   0x1ded..0x1dfb  (14 bytes)
DATA_tu_ficha:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ded  ..............

; ----------------------------------------------------------------------
; DATOS dibujo_de_cada_pedalada: Dieciseis por postura; 0xFF, ninguno
;   0x1dfb..0x1e9b  (160 bytes)
DATA_dibujo_de_cada_pedalada:
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h	; 1dfb  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h	; 1e0b  ................
	defb 000h,000h,000h,0ffh,001h,001h,001h,0ffh,002h,002h,002h,0ffh,003h,003h,003h,0ffh	; 1e1b  ................
	defb 000h,000h,000h,0ffh,001h,001h,001h,0ffh,002h,002h,002h,0ffh,003h,003h,003h,0ffh	; 1e2b  ................
	defb 000h,000h,0ffh,0ffh,001h,001h,0ffh,0ffh,002h,002h,0ffh,0ffh,003h,003h,0ffh,0ffh	; 1e3b  ................
	defb 000h,000h,0ffh,0ffh,001h,001h,0ffh,0ffh,002h,002h,0ffh,0ffh,003h,003h,0ffh,0ffh	; 1e4b  ................
	defb 000h,0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh	; 1e5b  ................
	defb 004h,0ffh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,006h,0ffh,0ffh,0ffh,007h,0ffh,0ffh,0ffh	; 1e6b  ................
	defb 008h,008h,008h,0ffh,008h,008h,008h,0ffh,008h,008h,008h,0ffh,008h,008h,008h,0ffh	; 1e7b  ................
	defb 009h,009h,009h,0ffh,009h,009h,009h,0ffh,009h,009h,009h,0ffh,009h,009h,009h,0ffh	; 1e8b  ................

; ----------------------------------------------------------------------
; DATOS las_dos_mitades_de_cada_dibujo: Las dos mitades de cada dibujo
;   0x1e9b..0x1eaf  (20 bytes)
DATA_las_dos_mitades_de_cada_dibujo:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,00ah,00bh,00ch,00dh,00eh,00fh,010h,011h	; 1e9b  ................
	defb 008h,009h,012h,013h	; 1eab

; ----------------------------------------------------------------------
; DATOS figuras: Donde esta cada una y cuantas filas tiene
;   0x1eaf..0x1f04  (85 bytes)
DATA_figuras:
	defb 082h,07dh,004h,004h,082h,07eh,004h,004h,082h,07fh,004h,004h,082h,080h,004h,004h	; 1eaf  .}...~..........
	defb 082h,081h,004h,004h,082h,082h,004h,004h,082h,083h,004h,004h,082h,084h,004h,004h	; 1ebf  ................
	defb 082h,085h,005h,004h,0c2h,086h,005h,004h,002h,088h,005h,004h,042h,089h,005h,004h	; 1ecf  ............B...
	defb 082h,08ah,005h,004h,0c2h,08bh,005h,004h,002h,08dh,005h,004h,042h,08eh,005h,004h	; 1edf  ............B...
	defb 082h,08fh,005h,004h,0c2h,090h,005h,004h,002h,092h,005h,004h,042h,093h,005h,004h	; 1eef  ............B...
	defb 000h,000h,000h,000h,000h	; 1eff

; ======================================================================
; CODIGO 0x1f04..0x1f33  (47 bytes)
; ======================================================================


preparado:		; El letrero de antes de salir
	xor a			;1f04   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;1f05   ; borra los puntos y pone el color A
	ld l,028h		;1f08
	ld h,000h		;1f0a
	ld e,005h		;1f0c
	ld d,018h		;1f0e
	ld c,004h		;1f10
	ld b,009h		;1f12   ; 9 vueltas
	call pinta_un_recuadro		;1f14   ; se abre desde el centro
	ld hl,01061h		;1f17   ; tu nombre
	ld de,01f41h		;1f1a
	ld bc,00008h		;1f1d   ; 8 bytes
	ldir		;1f20   ; copia tu nombre
	ld ix,01f33h		;1f22   ; textos de preparado
	call escribe_los_textos		;1f26   ; columna, linea y texto, hasta un 0xFF
	ld b,096h		;1f29   ; 150 vueltas
espera_tres_segundos:		; Espera tres segundos
	halt			;1f2b
	djnz espera_tres_segundos		;1f2c   ; repite desde 0x1F2B, 150 vueltas: borra los puntos y pone el color A
	xor a			;1f2e   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;1f2f   ; borra los puntos y pone el color A
	ret			;1f32   ; fin de espera_tres_segundos

; ----------------------------------------------------------------------
; DATOS textos_de_preparado: Textos de preparado
;   0x1f33..0x1f4b  (24 bytes)
DATA_textos_de_preparado:
	defb 006h,00bh,078h,020h,050h,052h,045h,050h,041h,052h,041h,044h,04fh,020h,045h,04ch	; 1f33  ..x PREPARADO EL
	defb 020h,050h,052h,04fh,054h,041h,0a0h,0ffh	; 1f43   PROTA..

; ----------------------------------------------------------------------
; DATOS reloj_a_cero: Reloj a cero
;   0x1f4b..0x1f57  (12 bytes)
DATA_reloj_a_cero:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,0fdh,04eh,00dh	; 1f4b  .00:00....N.

; ======================================================================
; CODIGO 0x1f57..0x2116  (447 bytes)
; ======================================================================


esta_a_la_vista:		; Con acarreo si no se ve
	ld e,(iy+000h)		;1f57   ; lo que le falta para la meta
	ld d,(iy+001h)		;1f5a   ; lo que le falta, byte alto
esta_a_la_vista_en_de:		; Esta a la vista en de
	ld hl,(029bah)		;1f5d   ; lo que falta para la meta
	push hl			;1f60   ; guarda HL: hace falta para otra cosa
	push de			;1f61   ; guarda DE: hace falta para otra cosa
	ex de,hl			;1f62   ; HL pasa a DE: lo que falta para la meta
	ld b,000h		;1f63   ; B a cero: solo cuenta C
	add hl,bc			;1f65   ; HL + BC
	ex de,hl			;1f66   ; HL pasa a DE, y al reves
	ex de,hl			;1f67   ; HL pasa a DE, y al reves
	and a			;1f68   ; quita el acarreo antes de restar
	sbc hl,de		;1f69   ; HL - lo que falta para la meta
	ld a,l			;1f6b
	pop de			;1f6c   ; DE otra vez, como en 0x1F61
	pop hl			;1f6d   ; HL otra vez, como en 0x1F60
	ret c			;1f6e   ; sale de esta_a_la_vista_en_de si hay acarreo
	ld bc,0001ch		;1f6f   ; 28: para sumarlo
	add hl,bc			;1f72   ; HL + 28: para sumarlo
	and a			;1f73   ; quita el acarreo antes de restar
	sbc hl,de		;1f74   ; 28: para sumarlo - DE
	ret c			;1f76   ; sale de esta_a_la_vista_en_de si hay acarreo
	ex af,af'			;1f77   ; guarda A en el otro juego: la fila de la vista
	ld hl,(029bdh)		;1f78   ; la fila de la vista
	ld e,(iy+002h)		;1f7b
	ld d,(iy+003h)		;1f7e
	push hl			;1f81   ; guarda HL: hace falta para otra cosa
	push de			;1f82   ; guarda DE: hace falta para otra cosa
	ex de,hl			;1f83   ; HL pasa a DE: la fila de la vista
	and a			;1f84   ; quita el acarreo antes de restar
	sbc hl,de		;1f85   ; HL - la fila de la vista
	ld a,l			;1f87
	pop de			;1f88   ; DE otra vez, como en 0x1F82
	pop hl			;1f89   ; HL otra vez, como en 0x1F81
	ret c			;1f8a   ; sale de esta_a_la_vista_en_de si hay acarreo
	ld bc,00010h		;1f8b   ; 16: para sumarlo
	add hl,bc			;1f8e   ; HL + 16: para sumarlo
	and a			;1f8f   ; quita el acarreo antes de restar
	sbc hl,de		;1f90   ; 16: para sumarlo - DE
	ret c			;1f92   ; sale de esta_a_la_vista_en_de si hay acarreo
	and a			;1f93   ; sale sin acarreo, y con Z si A es cero
	ret			;1f94   ; sale con Z si A es cero, y sin acarreo de esta_a_la_vista_en_de
pinta_el_plano_de_abajo:		; Donde va cada uno
	ld hl,02329h		;1f95   ; el plano de abajo
	ld de,02118h		;1f98   ; lineas de 33 bytes
	ld bc,00210h		;1f9b   ; 528 bytes
	ldir		;1f9e   ; copia el plano de abajo en: lineas de 33 bytes
	ld ix,04ad8h		;1fa0   ; los rivales
	ld b,008h		;1fa4   ; 8 vueltas
uno_en_el_plano:		; Uno en el plano
	push bc			;1fa6   ; guarda BC mientras llama a un_punto_en_el_plano
	ld l,(ix+000h)		;1fa7
	ld h,(ix+001h)		;1faa
	ld bc,00400h		;1fad   ; 1024: para restarlo
	and a			;1fb0   ; quita el acarreo antes de restar
	sbc hl,bc		;1fb1   ; HL - 1024: para restarlo
	jr c,otro_en_el_plano		;1fb3   ; si: otro en el plano
	ld a,l			;1fb5
	srl h		;1fb6   ; entre 2: quita el acarreo antes de restar
	rra			;1fb8   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;1fb9   ; entre 2: quita el acarreo antes de restar
	rra			;1fbb   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;1fbc   ; H: entre 2
	rra			;1fbe   ; A: a la derecha: el bit 0 sale al acarreo
	add a,002h		;1fbf   ; A + 2
	ld c,a			;1fc1
	ld a,(ix+002h)		;1fc2
	sub 009h		;1fc5   ; A - 9
	ld b,a			;1fc7
	ld (025c9h),bc		;1fc8
	call un_punto_en_el_plano		;1fcc   ; un punto en el plano
otro_en_el_plano:		; Otro en el plano
	ld bc,00010h		;1fcf   ; 16: para sumarlo
	add ix,bc		;1fd2   ; IX, 16 mas: a lo que sigue
	pop bc			;1fd4   ; BC otra vez: lo que falta para la meta
	djnz uno_en_el_plano		;1fd5   ; repite desde 0x1FA6, 8 vueltas
	ld hl,(029bah)		;1fd7   ; lo que falta para la meta
	ld bc,00400h		;1fda   ; 1024: para restarlo
	and a			;1fdd   ; quita el acarreo antes de restar
	sbc hl,bc		;1fde   ; lo que falta para la meta - 1024: para restarlo
	jr c,sube_el_plano_ya		;1fe0   ; si: sube el plano ya
	ld a,l			;1fe2   ; lo que falta para la meta, byte bajo, a A
	srl h		;1fe3   ; entre 2: lo que falta para la meta
	rra			;1fe5   ; lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1fe6   ; entre 2: quita el acarreo antes de restar
	rra			;1fe8   ; lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1fe9   ; lo que falta para la meta, byte alto: entre 2
	rra			;1feb   ; lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,002h		;1fec   ; lo que falta para la meta, byte bajo + 2
	ld c,a			;1fee   ; lo que falta para la meta, byte bajo, a C
	ld a,(029b7h)		;1fef   ; la linea por la que vas
	sub 046h		;1ff2   ; la linea por la que vas - 0x46
	srl a		;1ff4   ; la linea por la que vas: entre 2
	srl a		;1ff6   ; la linea por la que vas: entre 2
	srl a		;1ff8   ; la linea por la que vas: entre 2
	ld b,a			;1ffa   ; la linea por la que vas, a B
	ld (025cfh),bc		;1ffb   ; guarda tu sitio en el plano
	push bc			;1fff   ; guarda BC mientras llama a un_punto_en_el_plano
	call un_punto_en_el_plano		;2000   ; un punto en el plano
	pop bc			;2003   ; BC otra vez: un punto en el plano
	inc c			;2004
	call un_punto_en_el_plano		;2005   ; un punto en el plano
sube_el_plano_ya:		; Sube el plano ya
	call sube_el_plano		;2008   ; sube el plano
	ret			;200b   ; fin de sube_el_plano_ya
un_punto_en_el_plano:		; Un punto en el plano
	ld hl,02539h		;200c   ; ocho copias del punto, una por columna
	ld (02116h),hl		;200f   ; guarda el punto que se pinta
	ld a,b			;2012
	and a			;2013   ; mira si A es cero
	ld a,b			;2014
	add a,004h		;2015   ; A + 4
	ld b,a			;2017
	push de			;2018   ; guarda DE: hace falta para otra cosa
	ld a,c			;2019
	srl a		;201a   ; A: entre 2
	srl a		;201c   ; A: entre 2
	srl a		;201e   ; A: entre 2
	ld e,a			;2020
	ld d,000h		;2021   ; D a cero: solo cuenta E
	ld hl,02118h		;2023   ; lineas de 33 bytes
	add hl,de			;2026   ; lineas de 33 bytes + DE
	push hl			;2027   ; guarda HL, que saldra en DE
	ld l,b			;2028
	ld h,000h		;2029   ; H a cero, para multiplicar solo L
	push hl			;202b   ; guarda HL, que saldra en DE
	add hl,hl			;202c   ; x 32: lineas de 33 bytes
	add hl,hl			;202d   ; HL x 2, y quedan 3
	add hl,hl			;202e   ; HL x 2, y quedan 2
	add hl,hl			;202f   ; HL x 2, y quedan 1
	add hl,hl			;2030   ; HL x 2, y ya esta
	pop de			;2031   ; DE, con lo que habia en HL
	add hl,de			;2032   ; HL + DE
	pop de			;2033   ; DE, con lo que habia en HL
	add hl,de			;2034   ; HL + DE
	pop de			;2035   ; DE otra vez, como en 0x2018
	ex de,hl			;2036   ; HL pasa a DE, y al reves
	ld a,c			;2037
	and 007h		;2038   ; A: solo los bits de 7
	ld c,a			;203a
	add a,a			;203b   ; dieciseis bytes por cada copia corrida del punto
	add a,a			;203c   ; dieciseis bytes por cada copia corrida del punto
	add a,a			;203d   ; dieciseis bytes por cada copia corrida del punto
	add a,a			;203e   ; dieciseis bytes por cada copia corrida del punto
	ld hl,(02116h)		;203f   ; el punto que se pinta
	add a,l			;2042   ; HL + A, sin tocar otros registros: el punto que se pinta
	ld l,a			;2043   ; L, ya sumado
	adc a,h			;2044   ; el acarreo pasa a H
	sub l			;2045   ; sin contar L dos veces
	ld h,a			;2046   ; H, ya sumado: HL listo
	ex de,hl			;2047   ; HL pasa a DE, y al reves
	ld b,005h		;2048   ; 5 vueltas
una_linea_del_punto:		; Una linea del punto
	ld a,(de)			;204a   ; lee el byte que toca
	or (hl)			;204b
	ld (hl),a			;204c   ; lo guarda donde apunta HL
	inc de			;204d   ; DE al byte siguiente, para la proxima
	inc hl			;204e   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;204f   ; lee el byte que toca
	or (hl)			;2050
	ld (hl),a			;2051   ; lo guarda donde apunta HL
	inc de			;2052   ; DE al byte siguiente, para la proxima
	ld a,020h		;2053   ; 0x20 menos L
	add a,l			;2055   ; HL + A, sin tocar otros registros
	ld l,a			;2056   ; L, ya sumado
	adc a,h			;2057   ; el acarreo pasa a H
	sub l			;2058   ; sin contar L dos veces
	ld h,a			;2059   ; H, ya sumado: HL listo
	djnz una_linea_del_punto		;205a   ; repite desde 0x204A, 5 vueltas
	ret			;205c   ; fin de una_linea_del_punto
sube_el_plano:		; Sube el plano
	ld de,02118h		;205d   ; lineas de 33 bytes
	ld b,020h		;2060   ; 32 vueltas
	ld c,000h		;2062
una_columna_del_plano:		; Una columna del plano
	push bc			;2064   ; guarda BC mientras llama a casilla_a_vram y apunta_para_escribir
	push de			;2065   ; guarda DE mientras llama a casilla_a_vram y apunta_para_escribir
	ld b,0a8h		;2066
	call casilla_a_vram		;2068   ; de la linea B y la columna C, en puntos, a HL
	call apunta_para_escribir		;206b   ; HL, la direccion de la VRAM
	call una_columna_del_plano_2		;206e   ; las lineas, seguidas
	ei			;2071   ; vuelven las interrupciones, y con ellas la musica
	pop de			;2072   ; DE otra vez, como en 0x2065
	inc de			;2073   ; DE al byte siguiente, para la proxima
	pop bc			;2074   ; BC otra vez, como en 0x2064
	ld a,c			;2075
	add a,008h		;2076   ; A + 8
	ld c,a			;2078
	djnz una_columna_del_plano		;2079   ; repite desde 0x2064, 32 vueltas: de la linea B y la columna C
	ret			;207b   ; fin de una_columna_del_plano
una_columna_del_plano_2:		; Las lineas, seguidas
	ld a,(de)			;207c   ; lee el byte que toca: a la VRAM
	out (098h),a		;207d   ; a la VRAM
	ld a,021h		;207f   ; 0x21 menos E
	add a,e			;2081   ; DE + A, sin tocar otros registros
	ld e,a			;2082   ; E, ya sumado
	adc a,d			;2083   ; el acarreo pasa a D
	sub e			;2084   ; sin contar E dos veces
	ld d,a			;2085   ; D, ya sumado: DE listo
	ld a,(de)			;2086   ; lee el byte que toca: a la VRAM
	out (098h),a		;2087   ; a la VRAM
	ld a,021h		;2089   ; 0x21 menos E
	add a,e			;208b   ; DE + A, sin tocar otros registros
	ld e,a			;208c   ; E, ya sumado
	adc a,d			;208d   ; el acarreo pasa a D
	sub e			;208e   ; sin contar E dos veces
	ld d,a			;208f   ; D, ya sumado: DE listo
	ld a,(de)			;2090   ; lee el byte que toca: a la VRAM
	out (098h),a		;2091   ; a la VRAM
	ld a,021h		;2093   ; 0x21 menos E
	add a,e			;2095   ; DE + A, sin tocar otros registros
	ld e,a			;2096   ; E, ya sumado
	adc a,d			;2097   ; el acarreo pasa a D
	sub e			;2098   ; sin contar E dos veces
	ld d,a			;2099   ; D, ya sumado: DE listo
	ld a,(de)			;209a   ; lee el byte que toca: a la VRAM
	out (098h),a		;209b   ; a la VRAM
	ld a,021h		;209d   ; 0x21 menos E
	add a,e			;209f   ; DE + A, sin tocar otros registros
	ld e,a			;20a0   ; E, ya sumado
	adc a,d			;20a1   ; el acarreo pasa a D
	sub e			;20a2   ; sin contar E dos veces
	ld d,a			;20a3   ; D, ya sumado: DE listo
	ld a,(de)			;20a4   ; lee el byte que toca: a la VRAM
	out (098h),a		;20a5   ; a la VRAM
	ld a,021h		;20a7   ; 0x21 menos E
	add a,e			;20a9   ; DE + A, sin tocar otros registros
	ld e,a			;20aa   ; E, ya sumado
	adc a,d			;20ab   ; el acarreo pasa a D
	sub e			;20ac   ; sin contar E dos veces
	ld d,a			;20ad   ; D, ya sumado: DE listo
	ld a,(de)			;20ae   ; lee el byte que toca: a la VRAM
	out (098h),a		;20af   ; a la VRAM
	ld a,021h		;20b1   ; 0x21 menos E
	add a,e			;20b3   ; DE + A, sin tocar otros registros
	ld e,a			;20b4   ; E, ya sumado
	adc a,d			;20b5   ; el acarreo pasa a D
	sub e			;20b6   ; sin contar E dos veces
	ld d,a			;20b7   ; D, ya sumado: DE listo
	ld a,(de)			;20b8   ; lee el byte que toca: a la VRAM
	out (098h),a		;20b9   ; a la VRAM
	ld a,021h		;20bb   ; 0x21 menos E
	add a,e			;20bd   ; DE + A, sin tocar otros registros
	ld e,a			;20be   ; E, ya sumado
	adc a,d			;20bf   ; el acarreo pasa a D
	sub e			;20c0   ; sin contar E dos veces
	ld d,a			;20c1   ; D, ya sumado: DE listo
	ld a,(de)			;20c2   ; lee el byte que toca: a la VRAM
	out (098h),a		;20c3   ; a la VRAM
	ld a,021h		;20c5   ; 0x21 menos E
	add a,e			;20c7   ; DE + A, sin tocar otros registros
	ld e,a			;20c8   ; E, ya sumado
	adc a,d			;20c9   ; el acarreo pasa a D
	sub e			;20ca   ; sin contar E dos veces
	ld d,a			;20cb   ; D, ya sumado: DE listo
	ld a,(de)			;20cc   ; lee el byte que toca: a la VRAM
	out (098h),a		;20cd   ; a la VRAM
	ld a,021h		;20cf   ; 0x21 menos E
	add a,e			;20d1   ; DE + A, sin tocar otros registros
	ld e,a			;20d2   ; E, ya sumado
	adc a,d			;20d3   ; el acarreo pasa a D
	sub e			;20d4   ; sin contar E dos veces
	ld d,a			;20d5   ; D, ya sumado: DE listo
	ld a,(de)			;20d6   ; lee el byte que toca: a la VRAM
	out (098h),a		;20d7   ; a la VRAM
	ld a,021h		;20d9   ; 0x21 menos E
	add a,e			;20db   ; DE + A, sin tocar otros registros
	ld e,a			;20dc   ; E, ya sumado
	adc a,d			;20dd   ; el acarreo pasa a D
	sub e			;20de   ; sin contar E dos veces
	ld d,a			;20df   ; D, ya sumado: DE listo
	ld a,(de)			;20e0   ; lee el byte que toca: a la VRAM
	out (098h),a		;20e1   ; a la VRAM
	ld a,021h		;20e3   ; 0x21 menos E
	add a,e			;20e5   ; DE + A, sin tocar otros registros
	ld e,a			;20e6   ; E, ya sumado
	adc a,d			;20e7   ; el acarreo pasa a D
	sub e			;20e8   ; sin contar E dos veces
	ld d,a			;20e9   ; D, ya sumado: DE listo
	ld a,(de)			;20ea   ; lee el byte que toca: a la VRAM
	out (098h),a		;20eb   ; a la VRAM
	ld a,021h		;20ed   ; 0x21 menos E
	add a,e			;20ef   ; DE + A, sin tocar otros registros
	ld e,a			;20f0   ; E, ya sumado
	adc a,d			;20f1   ; el acarreo pasa a D
	sub e			;20f2   ; sin contar E dos veces
	ld d,a			;20f3   ; D, ya sumado: DE listo
	ld a,(de)			;20f4   ; lee el byte que toca: a la VRAM
	out (098h),a		;20f5   ; a la VRAM
	ld a,021h		;20f7   ; 0x21 menos E
	add a,e			;20f9   ; DE + A, sin tocar otros registros
	ld e,a			;20fa   ; E, ya sumado
	adc a,d			;20fb   ; el acarreo pasa a D
	sub e			;20fc   ; sin contar E dos veces
	ld d,a			;20fd   ; D, ya sumado: DE listo
	ld a,(de)			;20fe   ; lee el byte que toca: a la VRAM
	out (098h),a		;20ff   ; a la VRAM
	ld a,021h		;2101   ; 0x21 menos E
	add a,e			;2103   ; DE + A, sin tocar otros registros
	ld e,a			;2104   ; E, ya sumado
	adc a,d			;2105   ; el acarreo pasa a D
	sub e			;2106   ; sin contar E dos veces
	ld d,a			;2107   ; D, ya sumado: DE listo
	ld a,(de)			;2108   ; lee el byte que toca: a la VRAM
	out (098h),a		;2109   ; a la VRAM
	ld a,021h		;210b   ; 0x21 menos E
	add a,e			;210d   ; DE + A, sin tocar otros registros
	ld e,a			;210e   ; E, ya sumado
	adc a,d			;210f   ; el acarreo pasa a D
	sub e			;2110   ; sin contar E dos veces
	ld d,a			;2111   ; D, ya sumado: DE listo
	ld a,(de)			;2112   ; lee el byte que toca: a la VRAM
	out (098h),a		;2113   ; a la VRAM
	ret			;2115   ; fin de una_columna_del_plano_2

; ----------------------------------------------------------------------
; DATOS punto_que_se_pinta: Punto que se pinta
;   0x2116..0x2118  (2 bytes)
DATA_punto_que_se_pinta:
	defb 000h,000h	; 2116

; ----------------------------------------------------------------------
; DATOS plano_de_abajo: Lineas de 33 bytes
;   0x2118..0x2329  (529 bytes)
DATA_plano_de_abajo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2118  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2128  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2138  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2148  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2158  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2168  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2178  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2188  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2198  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2208  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2218  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2228  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2238  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2248  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2258  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2268  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2278  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2288  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2298  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2308  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2318  ................
	defb 000h	; 2328

; ----------------------------------------------------------------------
; DATOS plano_vacio: El dibujo de la carretera, sin nadie
;   0x2329..0x2539  (528 bytes)
DATA_plano_vacio:
	defb 00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2329  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2339  ................
	defb 000h,01ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2349  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2359  ................
	defb 000h,000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2369  ..*.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2379  ................
	defb 000h,000h,000h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2389  ...P............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2399  ................
	defb 000h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23b9  ................
	defb 000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 2409  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2419  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2429  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2439  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,002h,000h,000h,000h,000h,000h,000h	; 2449  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2459  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,05ch,000h,004h,000h,000h,000h,000h,000h	; 2469  ........\.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2479  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,02eh,000h,009h,0ffh,0ffh,0ffh,0ffh	; 2489  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2499  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,000h,010h,000h,000h,000h	; 24a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,000h,023h,033h,000h	; 24c9  .............#3.
	defb 033h,033h,000h,000h,000h,033h,000h,000h,033h,033h,000h,033h,000h,033h,033h,033h	; 24d9  33...3..33.3.333
	defb 000h,000h,000h,000h,000h,033h,033h,033h,000h,033h,033h,000h,004h,000h,040h,000h	; 24e9  .....333.33...@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,0ffh	; 2509  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2519  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 2529  ................

; ----------------------------------------------------------------------
; DATOS punto_corrido: Ocho copias del punto, una por columna
;   0x2539..0x25d2  (153 bytes)
DATA_punto_corrido:
	defb 040h,000h,030h,000h,07ch,000h,0aah,000h,044h,000h,000h,000h,000h,000h,000h,000h	; 2539  @.0.|...D.......
	defb 020h,000h,018h,000h,03eh,000h,055h,000h,022h,000h,000h,000h,000h,000h,000h,000h	; 2549   ...>.U.".......
	defb 010h,000h,00ch,000h,01fh,000h,02ah,080h,011h,000h,000h,000h,000h,000h,000h,000h	; 2559  ......*.........
	defb 008h,000h,006h,000h,00fh,080h,015h,040h,008h,080h,000h,000h,000h,000h,000h,000h	; 2569  .......@........
	defb 004h,000h,003h,000h,007h,0c0h,00ah,0a0h,004h,040h,000h,000h,000h,000h,000h,000h	; 2579  .........@......
	defb 002h,000h,001h,080h,003h,0e0h,005h,050h,002h,020h,000h,000h,000h,000h,000h,000h	; 2589  .......P. ......
	defb 001h,000h,000h,0c0h,001h,0f0h,002h,0a8h,001h,010h,000h,000h,000h,000h,000h,000h	; 2599  ................
	defb 000h,080h,000h,060h,000h,0f8h,001h,054h,000h,088h,000h,000h,000h,000h,000h,000h	; 25a9  ...`...T........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25c9  .........

; ======================================================================
; CODIGO 0x25d2..0x2644  (114 bytes)
; ======================================================================


mira_la_meta:		; Al llegar para los relojes y espera
	ld a,(02644h)		;25d2   ; lo que se espera en la meta
	and a			;25d5   ; es cero? (lo que se espera en la meta)
	jr nz,espera_en_la_meta		;25d6   ; no: espera en la meta
	ld hl,(029bah)		;25d8   ; lo que falta para la meta
	ld bc,00406h		;25db   ; 1030: para restarlo
	and a			;25de   ; quita el acarreo antes de restar
	sbc hl,bc		;25df   ; lo que falta para la meta - 1030: para restarlo
	ret nc			;25e1   ; sale de mira_la_meta si no hay acarreo
	xor a			;25e2   ; A a cero, para si corren los relojes
	ld (01b49h),a		;25e3   ; guarda si corren los relojes
	ld a,(03c0ah)		;25e6   ; tu puesto
	and a			;25e9   ; es cero? (tu puesto)
	jr z,si_vas_primero		;25ea   ; si: si vas primero
	ld a,(03d1fh)		;25ec   ; tu puesto en la general
	and a			;25ef   ; es cero? (tu puesto en la general)
	jr nz,si_ganas_la_general		;25f0   ; no: si ganas la general
	ld a,009h		;25f2   ; 9, para si se ha llegado
	ld (01df8h),a		;25f4   ; guarda si se ha llegado
	ld a,014h		;25f7
	jr empieza_la_espera		;25f9   ; empieza la espera
si_vas_primero:		; Si vas primero
	ld a,009h		;25fb   ; 9, para si se ha llegado
	ld (01df8h),a		;25fd   ; guarda si se ha llegado
	ld a,019h		;2600
	jr empieza_la_espera		;2602   ; empieza la espera
si_ganas_la_general:		; Si ganas la general
	ld a,00fh		;2604   ; 0x0F, para lo que se espera en la meta
empieza_la_espera:		; Empieza la espera
	ld (02644h),a		;2606   ; guarda lo que se espera en la meta
	ld a,004h		;2609
	ld (0124dh),a		;260b
	ld hl,04ad8h		;260e   ; los rivales
	ld de,04653h		;2611   ; la copia de los rivales
	ld bc,00080h		;2614   ; 128 bytes
	ldir		;2617   ; copia los rivales en: la copia de los rivales
	ld a,(02644h)		;2619   ; lo que se espera en la meta
espera_en_la_meta:		; Espera en la meta
	dec a			;261c
	ld (02644h),a		;261d   ; guarda lo que se espera en la meta
	ret nz			;2620   ; sale de espera_en_la_meta si no es cero: lo que se espera en la meta
	ld a,005h		;2621
	ld (0124dh),a		;2623
	ld b,064h		;2626   ; 100 vueltas
un_cuadro_de_espera:		; Un cuadro de espera
	ei			;2628   ; vuelven las interrupciones, y con ellas la musica
	halt			;2629
	djnz un_cuadro_de_espera		;262a   ; repite desde 0x2628, 100 vueltas: un bit por direccion
espera_que_suelte:		; Espera que suelte
	call mira_el_mando		;262c   ; un bit por direccion
	and 010h		;262f   ; A: solo los bits de 0x10
	jr nz,espera_que_suelte		;2631   ; no: espera que suelte
	call calla_la_musica		;2633   ; calla la musica
	ld de,04ad8h		;2636   ; los rivales
	ld hl,04653h		;2639   ; la copia de los rivales
	ld bc,00080h		;263c   ; 128 bytes
	ldir		;263f   ; copia la copia de los rivales en: los rivales
	jp acaba_la_etapa		;2641   ; clasificacion, general y resultado

; ----------------------------------------------------------------------
; DATOS suelto_2644: Suelto 2644
;   0x2644..0x2645  (1 bytes)
DATA_suelto_2644:
	defb 000h	; 2644

; ======================================================================
; CODIGO 0x2645..0x26c7  (130 bytes)
; ======================================================================


pinta_los_marcadores:		; Pinta los marcadores
	ld a,047h		;2645
	call pantalla_de_un_color		;2647   ; borra los puntos y pone el color A
	ld b,080h		;264a
	ld c,000h		;264c
	call casilla_a_vram		;264e   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;2651
	add a,020h		;2652   ; A + 0x20
	ld h,a			;2654
	ex de,hl			;2655   ; HL pasa a DE, y al reves
	ld hl,027bfh		;2656   ; colores de los marcadores
	ld bc,00620h		;2659
	call colores_de_un_dibujo		;265c   ; los del Spectrum, pasados a los del MSX
	ld hl,02717h		;265f   ; tiempo, velocidad, posicion y lider
	ld b,088h		;2662
	ld c,008h		;2664
	ld d,001h		;2666
	ld e,005h		;2668
	call dibujo_de_un_color		;266a   ; B y C, el sitio
	ld hl,0273fh		;266d
	ld b,088h		;2670
	ld c,070h		;2672
	ld d,001h		;2674
	ld e,005h		;2676
	call dibujo_de_un_color		;2678   ; B y C, el sitio
	ld ix,01f4ch		;267b
	ld b,090h		;267f
	ld c,008h		;2681
	call escribe_en_grande		;2683   ; cifras de 8 por 16, hasta un 0xFF
	ld hl,02767h		;2686
	ld b,088h		;2689
	ld c,038h		;268b
	ld d,001h		;268d
	ld e,006h		;268f
	call dibujo_de_un_color		;2691   ; B y C, el sitio
	ld hl,02797h		;2694
	ld b,088h		;2697
	ld c,0d0h		;2699
	ld d,001h		;269b
	ld e,005h		;269d
	call dibujo_de_un_color		;269f   ; B y C, el sitio
	ld ix,01f4ch		;26a2
	ld b,098h		;26a6
	ld c,0d0h		;26a8
	call escribe_en_grande		;26aa   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,026c7h		;26ad   ; "TOTAL" y los demas
	call escribe_los_textos		;26b1   ; columna, linea y texto, hasta un 0xFF
	ld ix,01f4ch		;26b4
	ld b,098h		;26b8
	ld c,098h		;26ba
	call escribe_en_grande		;26bc   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,026d0h		;26bf
	call escribe_los_textos		;26c3   ; columna, linea y texto, hasta un 0xFF
	ret			;26c6   ; fin de pinta_los_marcadores

; ----------------------------------------------------------------------
; DATOS textos_de_los_marcadores: "TOTAL" y los demas
;   0x26c7..0x2717  (80 bytes)
DATA_textos_de_los_marcadores:
	defb 013h,012h,005h,054h,04fh,054h,041h,0cch,0ffh,000h,015h,044h,05ch,020h,020h,020h	; 26c7  ...TOTA....D\   
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 26d7                  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,000h,016h,044h,05dh	; 26e7             ...D]
	defb 05eh,05fh,05eh,05eh,05fh,05fh,05fh,05eh,05fh,05fh,05eh,05eh,05fh,05eh,05fh,05eh	; 26f7  ^_^^___^__^^_^_^
	defb 05eh,05eh,05fh,05fh,05fh,05fh,05fh,05eh,05eh,05eh,05fh,05eh,05eh,05fh,0e0h,0ffh	; 2707  ^^_____^^^_^^_..

; ----------------------------------------------------------------------
; DATOS letreros_de_los_marcadores: Tiempo, velocidad, posicion y lider
;   0x2717..0x27bf  (168 bytes)
DATA_letreros_de_los_marcadores:
	defb 000h,000h,000h,000h,000h,07eh,0dfh,0b1h,0beh,03ch,018h,0d8h,03bh,0b3h,066h,018h	; 2717  .....~...<..;.f.
	defb 0deh,035h,0b3h,066h,018h,0d8h,031h,0beh,066h,018h,0dfh,0b1h,0b0h,03ch,000h,000h	; 2727  .5.f..1.f....<..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh,0efh,05eh	; 2737  .............=.^
	defb 0bdh,020h,025h,028h,050h,0a5h,0a0h,03dh,02fh,050h,0a5h,060h,021h,021h,050h,0a5h	; 2747  . %(P..=/P.`!!P.
	defb 020h,021h,0efh,05eh,0bdh,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2757   !.^. ..........
	defb 000h,000h,000h,000h,000h,000h,06dh,0ech,038h,0edh,0e3h,09eh,06dh,08ch,06dh,08dh	; 2767  ......m.8...m.m.
	defb 0b6h,0dbh,06dh,0ech,06dh,08dh,0b7h,0dbh,039h,08ch,06dh,08dh,0b6h,0dbh,011h,0efh	; 2777  ..m.m...9.m.....
	defb 038h,0edh,0e6h,0deh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2787  8...............
	defb 000h,000h,000h,000h,000h,060h,067h,0e3h,0f9h,0f8h,060h,066h,033h,001h,08ch,060h	; 2797  .....`g...`f3..`
	defb 066h,033h,0c1h,08ch,060h,066h,033h,001h,0f8h,07eh,067h,0e3h,0f9h,08ch,000h,000h	; 27a7  f3..`f3..~g.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 27b7  ........

; ----------------------------------------------------------------------
; DATOS colores_de_los_marcadores: Colores de los marcadores
;   0x27bf..0x288b  (204 bytes)
DATA_colores_de_los_marcadores:
	defb 047h,047h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 27bf  GG..............
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,047h,047h	; 27cf  ..............GG
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 27df  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 27ef  BBBBBBBBBBBBBBBB
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 27ff  GGGGGGGGGGGGGGGG
	defb 047h,047h,047h,005h,005h,005h,005h,005h,047h,006h,006h,006h,006h,006h,006h,006h	; 280f  GGG.....G.......
	defb 047h,047h,047h,047h,047h,047h,004h,004h,047h,047h,047h,047h,047h,047h,047h,047h	; 281f  GGGGGG..GGGGGGGG
	defb 047h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 282f  GFFFFFFFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 283f  FFFFFFFFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 284f  FFFFFFFFFFFFFFFF
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 285f  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 286f  DDDDDDDDDDDDDDDD
	defb 02eh,042h,026h,000h,01eh,00ah,016h,014h,00eh,006h,006h,003h	; 287f  .B&.........

; ======================================================================
; CODIGO 0x288b..0x28da  (79 bytes)
; ======================================================================


pinta_un_recuadro:		; Se abre desde el centro; L, el color; B y C, el sitio; D y E, el tamano
	ld a,d			;288b
	sub 002h		;288c   ; A - 2
	add a,a			;288e   ; de casillas a puntos
	add a,a			;288f   ; de casillas a puntos
	add a,a			;2890   ; de casillas a puntos
	ld (0299ch),a		;2891   ; guarda el alto en puntos
	srl d		;2894   ; D: entre 2
	dec d			;2896
	ld (02999h),de		;2897   ; guarda el tamanio del recuadro
	ld a,l			;289b
	call color_del_msx		;289c   ; el color del Spectrum que hay en A, traducido
	ld l,a			;289f
	ld (02997h),hl		;28a0   ; guarda el color del recuadro
	sla c		;28a3   ; C: x 2
	sla c		;28a5   ; C: x 2
	sla c		;28a7   ; C: x 2
	sla b		;28a9   ; B: x 2
	sla b		;28ab   ; B: x 2
	sla b		;28ad   ; B: x 2
	ld (0299dh),bc		;28af   ; guarda el sitio del recuadro
	ld c,e			;28b3
	ld b,d			;28b4
	inc b			;28b5
ensancha_el_recuadro:		; Ensancha el recuadro
	push bc			;28b6   ; guarda BC mientras llama a pausa_quitada y pinta_los_dos_bordes
	ld a,(0299eh)		;28b7   ; la fila del recuadro
	ld (028dbh),a		;28ba   ; guarda la columna del recuadro
	ld (028ddh),a		;28bd   ; guarda la columna del recuadro
	ld b,c			;28c0
	call pausa_quitada		;28c1   ; aqui iria una pausa
una_columna_del_recuadro:		; Una columna del recuadro
	push bc			;28c4   ; guarda BC mientras llama a pinta_los_dos_bordes
	call pinta_los_dos_bordes		;28c5   ; pinta los dos bordes
	ld a,(028dbh)		;28c8   ; la columna del recuadro
	add a,008h		;28cb   ; la columna del recuadro + 8
	ld (028dbh),a		;28cd   ; guarda la columna del recuadro
	ld (028ddh),a		;28d0   ; guarda la columna del recuadro
	pop bc			;28d3   ; BC otra vez, como en 0x28C4
	djnz una_columna_del_recuadro		;28d4   ; repite desde 0x28C4, B vueltas: pinta los dos bordes
	pop bc			;28d6   ; BC otra vez, como en 0x28B6
	djnz ensancha_el_recuadro		;28d7   ; repite desde 0x28B6, B vueltas: la fila del recuadro
	ret			;28d9   ; fin de una_columna_del_recuadro

; ----------------------------------------------------------------------
; DATOS cuentas_del_recuadro: Cuentas del recuadro
;   0x28da..0x28de  (4 bytes)
DATA_cuentas_del_recuadro:
	defb 000h,000h,000h,000h	; 28da

; ======================================================================
; CODIGO 0x28de..0x298e  (176 bytes)
; ======================================================================


pinta_los_dos_bordes:		; Pinta los dos bordes
	ld a,(0299dh)		;28de   ; el sitio del recuadro
	ld (028dah),a		;28e1   ; guarda la columna del borde de arriba
	ld c,a			;28e4   ; el sitio del recuadro, a C
	ld a,(0299ch)		;28e5   ; el alto en puntos
	add a,c			;28e8   ; el alto en puntos + el sitio del recuadro
	ld (028dch),a		;28e9   ; guarda la columna del borde de abajo
	ld a,(0299ah)		;28ec   ; lo que queda por abrir
	ld b,a			;28ef   ; lo que queda por abrir, a B
sube_y_baja_el_borde:		; Sube y baja el borde
	push bc			;28f0   ; guarda BC mientras llama a lee_una_casilla y escribe_una_casilla
	ld bc,(028dah)		;28f1   ; la columna del borde de arriba
	push bc			;28f5   ; guarda BC mientras llama a lee_una_casilla
	ld a,c			;28f6   ; la columna del borde de arriba, byte bajo, a A
	add a,008h		;28f7   ; la columna del borde de arriba, byte bajo + 8
	ld c,a			;28f9   ; la columna del borde de arriba, byte bajo, a C
	call lee_una_casilla		;28fa   ; lee una casilla
	pop bc			;28fd   ; BC otra vez: escribe una casilla
	call escribe_una_casilla		;28fe   ; escribe una casilla
	ld bc,(028dch)		;2901   ; la columna del borde de abajo
	push bc			;2905   ; guarda BC mientras llama a lee_una_casilla
	call lee_una_casilla		;2906   ; lee una casilla
	pop bc			;2909   ; BC otra vez: escribe una casilla
	ld a,c			;290a
	add a,008h		;290b   ; A + 8
	ld c,a			;290d
	call escribe_una_casilla		;290e   ; escribe una casilla
	ld a,(028dah)		;2911   ; la columna del borde de arriba
	add a,008h		;2914   ; la columna del borde de arriba + 8
	ld (028dah),a		;2916   ; guarda la columna del borde de arriba
	ld a,(028dch)		;2919   ; la columna del borde de abajo
	sub 008h		;291c   ; la columna del borde de abajo - 8
	ld (028dch),a		;291e   ; guarda la columna del borde de abajo
	pop bc			;2921   ; BC otra vez: la columna del borde de arriba
	djnz sube_y_baja_el_borde		;2922   ; repite desde 0x28F0, B vueltas: la columna del borde de arriba
	ld bc,(028dah)		;2924   ; la columna del borde de arriba
	call casilla_a_vram		;2928   ; de la linea B y la columna C, en puntos, a HL
	push hl			;292b   ; guarda HL mientras llama a copia_a_vram
	ld a,(02998h)		;292c   ; el dibujo del recuadro
	call copia_a_vram		;292f   ; BC bytes de HL a DE
	pop hl			;2932   ; HL otra vez: el color del recuadro
	ld a,h			;2933
	add a,020h		;2934   ; A + 0x20
	ld h,a			;2936
	ld a,(02997h)		;2937   ; el color del recuadro
	call copia_a_vram		;293a   ; BC bytes de HL a DE
	ld bc,(028dch)		;293d   ; la columna del borde de abajo
	ld a,c			;2941   ; la columna del borde de abajo, byte bajo, a A
	add a,008h		;2942   ; la columna del borde de abajo, byte bajo + 8
	ld c,a			;2944   ; la columna del borde de abajo, byte bajo, a C
	call casilla_a_vram		;2945   ; de la linea B y la columna C, en puntos, a HL
	push hl			;2948   ; guarda HL mientras llama a copia_a_vram
	ld a,(02998h)		;2949   ; el dibujo del recuadro
	call copia_a_vram		;294c   ; BC bytes de HL a DE
	pop hl			;294f   ; HL otra vez: el color del recuadro
	ld a,h			;2950
	add a,020h		;2951   ; A + 0x20
	ld h,a			;2953
	ld a,(02997h)		;2954   ; el color del recuadro
	call copia_a_vram		;2957   ; BC bytes de HL a DE
	ret			;295a   ; fin de sube_y_baja_el_borde
lee_una_casilla:		; Lee una casilla
	call casilla_a_vram		;295b   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;295e   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;295f   ; guarda DE, que saldra en HL
	ld hl,029a7h		;2960   ; la casilla guardada
	ld b,008h		;2963
	call lee_b_bytes		;2965   ; lee b bytes
	pop hl			;2968   ; HL, con lo que habia en DE
	ld a,h			;2969
	add a,020h		;296a   ; A + 0x20
	ld h,a			;296c
	call un_byte_de_la_vram		;296d   ; el de HL
	ld (029afh),a		;2970   ; guarda el color guardado
	ret			;2973   ; fin de lee_una_casilla
escribe_una_casilla:		; Escribe una casilla
	call casilla_a_vram		;2974   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;2977   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;2978   ; guarda DE, que saldra en HL
	ld hl,029a7h		;2979   ; la casilla guardada
	ld b,008h		;297c
	call copia_b_bytes		;297e   ; copia b bytes
	pop hl			;2981   ; HL, con lo que habia en DE
	ld a,h			;2982
	add a,020h		;2983   ; A + 0x20
	ld h,a			;2985
	ld a,(029afh)		;2986   ; el color guardado
	call copia_a_vram		;2989   ; BC bytes de HL a DE
	ret			;298c   ; fin de escribe_una_casilla
pausa_quitada:		; Aqui iria una pausa: solo vuelve
	ret			;298d   ; aqui habia una pausa

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_298E: Trozo sin usar 298E
;   0x298e..0x2997  (9 bytes)
DATA_trozo_sin_usar_298E:
	defb 0f5h,0dbh,099h,0a7h,0f2h,08fh,029h,0f1h,0c9h	; 298e  ......)..

; ----------------------------------------------------------------------
; DATOS datos_del_recuadro: Datos del recuadro
;   0x2997..0x29a7  (16 bytes)
DATA_datos_del_recuadro:
	defb 007h,0aah,017h,018h,000h,000h,000h,000h,030h,000h,030h,000h,000h,040h,000h,058h	; 2997  ........0.0..@.X

; ----------------------------------------------------------------------
; DATOS casilla_guardada: Casilla guardada
;   0x29a7..0x29af  (8 bytes)
DATA_casilla_guardada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 29a7  ........

; ----------------------------------------------------------------------
; DATOS color_guardado: Color guardado
;   0x29af..0x29b9  (10 bytes)
DATA_color_guardado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29af  ..........

; ----------------------------------------------------------------------
; DATOS sitio_en_el_recorrido: Columna y linea, con su fraccion
;   0x29b9..0x29ba  (1 bytes)
DATA_sitio_en_el_recorrido:
	defb 000h	; 29b9

; ----------------------------------------------------------------------
; DATOS rincon_del_fondo: Rincon del fondo
;   0x29ba..0x29bd  (3 bytes)
DATA_rincon_del_fondo:
	defb 0b8h,004h,000h	; 29ba

; ----------------------------------------------------------------------
; DATOS fila_de_la_vista: Fila de la vista
;   0x29bd..0x29bf  (2 bytes)
DATA_fila_de_la_vista:
	defb 010h,000h	; 29bd

; ----------------------------------------------------------------------
; DATOS rincon_de_la_vista: Rincon de la vista
;   0x29bf..0x29c7  (8 bytes)
DATA_rincon_de_la_vista:
	defb 000h,000h,000h,000h,000h,000h,080h,000h	; 29bf  ........

; ======================================================================
; CODIGO 0x29c7..0x2a4d  (134 bytes)
; ======================================================================


monta_la_vista:		; El fondo va a la mitad de velocidad que lo de delante
	ld hl,(029bah)		;29c7   ; lo que falta para la meta
	sra h		;29ca   ; lo que falta para la meta, byte alto: entre 2, con signo
	rr l		;29cc   ; lo que falta para la meta, byte bajo: a la derecha, con el acarreo
	ld (029c1h),hl		;29ce   ; guarda el rincon del fondo
	call monta_lo_de_delante		;29d1   ; monta lo de delante
	call monta_el_fondo		;29d4   ; monta el fondo
	ret			;29d7   ; fin de monta_la_vista
monta_lo_de_delante:		; Monta lo de delante
	ld hl,00100h		;29d8
	ld (029c5h),hl		;29db   ; guarda el ancho del mapa
	ld a,0ffh		;29de   ; 0xFF, para hasta donde llega el mapa
	ld (02a61h),a		;29e0   ; guarda hasta donde llega el mapa
	ld hl,0b224h		;29e3   ; los puntos de lo de delante
	ld de,0a641h		;29e6   ; los colores de lo de delante
	ld (02a4dh),hl		;29e9   ; guarda el primer bloque de la vista
	ex de,hl			;29ec   ; HL pasa a DE: los puntos de lo de delante
	ld (02a4fh),hl		;29ed   ; guarda los colores del primer bloque
	ld hl,(029bah)		;29f0   ; lo que falta para la meta
	ld a,l			;29f3   ; lo que falta para la meta, byte bajo, a A
	and 003h		;29f4   ; lo que falta para la meta, byte bajo: solo los bits de 3
	ld l,a			;29f6   ; lo que falta para la meta, byte bajo, a L
	ld a,(029bdh)		;29f7   ; la fila de la vista
	ld h,a			;29fa   ; la fila de la vista, a H
	ld (029bfh),hl		;29fb   ; guarda el rincon de la vista
	push hl			;29fe   ; guarda HL, que saldra en DE
	ex de,hl			;29ff   ; HL pasa a DE: el rincon de la vista
	ld hl,(029bdh)		;2a00   ; la fila de la vista
	res 0,l		;2a03   ; quita el bit 0 de la fila de la vista, byte bajo
	res 1,l		;2a05   ; quita el bit 1 de la fila de la vista, byte bajo
	ld c,l			;2a07   ; la fila de la vista, byte bajo, a C
	ld b,h			;2a08   ; la fila de la vista, byte alto, a B
	add hl,hl			;2a09   ; x 64: la fila de la vista
	add hl,hl			;2a0a   ; x 64: la fila de la vista
	add hl,hl			;2a0b   ; la fila de la vista x 2, y quedan 3
	add hl,hl			;2a0c   ; la fila de la vista x 2, y quedan 2
	add hl,hl			;2a0d   ; la fila de la vista x 2, y quedan 1
	add hl,hl			;2a0e   ; la fila de la vista x 2, y ya esta
	ld bc,09582h		;2a0f   ; 27262 menos, al sumarlo
	add hl,bc			;2a12   ; la fila de la vista + 27262 menos, al sumarlo
	ld (02a5fh),hl		;2a13   ; guarda la fila del mapa
	push hl			;2a16   ; guarda HL: hace falta para otra cosa (lo que falta para la meta)
	exx			;2a17   ; cambia al otro juego de registros: lo que falta para la meta
	ld a,(029bah)		;2a18   ; lo que falta para la meta
	srl a		;2a1b   ; entre 4: lo que falta para la meta
	srl a		;2a1d   ; entre 4: lo que falta para la meta
	ld b,a			;2a1f   ; lo que falta para la meta, a B
	ld a,(029bbh)		;2a20   ; lo que falta, byte alto
	rrca			;2a23   ; los bits bajos, arriba: lo que falta, byte alto
	rrca			;2a24   ; los bits bajos, arriba: lo que falta, byte alto
	and 0c0h		;2a25   ; lo que falta, byte alto: solo los bits de 0xC0
	or b			;2a27   ; lo que falta, byte alto, junto con lo que falta para la meta
	ld b,a			;2a28   ; lo que falta, byte alto, a B
	ld c,b			;2a29   ; lo que falta, byte alto, a C
	pop hl			;2a2a   ; HL otra vez, como en 0x2A16
	pop de			;2a2b   ; DE, con lo que habia en HL
	push hl			;2a2c   ; guarda HL: se saca mas adelante, en otra parte
	exx			;2a2d   ; vuelve a los de antes
	ex de,hl			;2a2e   ; HL pasa a DE, y al reves
	ld a,h			;2a2f
	cpl			;2a30
	and 003h		;2a31   ; A: solo los bits de 3
	inc a			;2a33
	ld c,a			;2a34
	ld a,h			;2a35
	and 003h		;2a36   ; A: solo los bits de 3
	add a,a			;2a38   ; 256 bytes por fila de bloques
	add a,a			;2a39   ; 256 bytes por fila de bloques
	add a,a			;2a3a   ; 256 bytes por fila de bloques
	add a,a			;2a3b   ; 256 bytes por fila de bloques
	add a,a			;2a3c   ; 256 bytes por fila de bloques
	ld b,a			;2a3d
	ld de,(02a4dh)		;2a3e   ; el primer bloque de la vista
	push bc			;2a42   ; guarda BC mientras llama a columna_cortada
	call columna_cortada		;2a43   ; las de los bordes, a trozos
	pop bc			;2a46   ; BC otra vez: las de los bordes, a trozos
	call columna_cortada		;2a47   ; las de los bordes, a trozos
	jp bloques_enteros		;2a4a   ; bloques enteros

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_vista: Cuentas de la vista
;   0x2a4d..0x2a51  (4 bytes)
DATA_cuentas_de_la_vista:
	defb 000h,000h,000h,000h	; 2a4d

; ======================================================================
; CODIGO 0x2a51..0x2a5f  (14 bytes)
; ======================================================================


bloques_enteros:		; Bloques enteros
	exx			;2a51   ; cambia al otro juego de registros: los colores del primer bloque
	pop hl			;2a52   ; saca HL, que se guardo antes de llegar aqui
	exx			;2a53   ; vuelve a los de antes: los colores del primer bloque
	ld de,(02a4fh)		;2a54   ; los colores del primer bloque
	ld c,008h		;2a58
	ld b,002h		;2a5a
	jp pinta_bloques_enteros		;2a5c   ; pinta bloques enteros

; ----------------------------------------------------------------------
; DATOS primer_bloque_de_la_vista: Primer bloque de la vista
;   0x2a5f..0x2a62  (3 bytes)
DATA_primer_bloque_de_la_vista:
	defb 000h,000h,07fh	; 2a5f

; ======================================================================
; CODIGO 0x2a62..0x2b0d  (171 bytes)
; ======================================================================


monta_el_fondo:		; Monta el fondo
	ld hl,00080h		;2a62
	ld (029c5h),hl		;2a65   ; guarda el ancho del mapa
	ld a,07fh		;2a68   ; 0x7F, para hasta donde llega el mapa
	ld (02a61h),a		;2a6a   ; guarda hasta donde llega el mapa
	ld hl,0a924h		;2a6d   ; los puntos de la vista
	ld de,0a521h		;2a70   ; los colores de la vista
	ld a,(029c1h)		;2a73   ; el rincon del fondo
	and 003h		;2a76   ; el rincon del fondo: solo los bits de 3
	ld c,a			;2a78   ; el rincon del fondo, a C
	ld a,(029bfh)		;2a79   ; el rincon de la vista
	sub c			;2a7c   ; el rincon de la vista - el rincon del fondo
	ld (029c3h),a		;2a7d   ; guarda el corrimiento del fondo
	ld c,a			;2a80   ; el rincon de la vista - el rincon del fondo, a C
	ld b,000h		;2a81   ; B a cero: solo cuenta C
	bit 7,c		;2a83   ; bit 7 del rincon de la vista - el rincon del fondo?
	jr z,fila_del_fondo		;2a85   ; no: fila del fondo
	ld b,0ffh		;2a87
fila_del_fondo:		; Fila del fondo
	add hl,bc			;2a89   ; los puntos de la vista + BC
	ld (02a4dh),hl		;2a8a   ; guarda el primer bloque de la vista
	ex de,hl			;2a8d   ; HL pasa a DE: los puntos de la vista
	add hl,bc			;2a8e   ; los colores de la vista + BC
	ld (02a4fh),hl		;2a8f   ; guarda los colores del primer bloque
	ld hl,(029c1h)		;2a92   ; el rincon del fondo
	ld a,l			;2a95   ; el rincon del fondo, byte bajo, a A
	and 003h		;2a96   ; el rincon del fondo, byte bajo: solo los bits de 3
	ld l,a			;2a98   ; el rincon del fondo, byte bajo, a L
	ld a,(029bdh)		;2a99   ; la fila de la vista
	ld h,a			;2a9c   ; la fila de la vista, a H
	push hl			;2a9d   ; guarda HL, que saldra en DE
	ex de,hl			;2a9e   ; HL pasa a DE, y al reves
	ld hl,(029bdh)		;2a9f   ; la fila de la vista
	res 0,l		;2aa2   ; quita el bit 0 de la fila de la vista, byte bajo
	res 1,l		;2aa4   ; quita el bit 1 de la fila de la vista, byte bajo
	ld c,l			;2aa6   ; la fila de la vista, byte bajo, a C
	ld b,h			;2aa7   ; la fila de la vista, byte alto, a B
	add hl,hl			;2aa8   ; x 32: la fila de la vista
	add hl,hl			;2aa9   ; x 32: la fila de la vista
	add hl,hl			;2aaa   ; la fila de la vista x 2, y quedan 2
	add hl,hl			;2aab   ; la fila de la vista x 2, y quedan 1
	add hl,hl			;2aac   ; la fila de la vista x 2, y ya esta
	ld bc,09482h		;2aad
	add hl,bc			;2ab0   ; la fila de la vista + que bloque va en cada sitio
	ld (02a5fh),hl		;2ab1   ; guarda la fila del mapa
	push hl			;2ab4   ; guarda HL: hace falta para otra cosa (el rincon del fondo)
	ld a,(029c1h)		;2ab5   ; el rincon del fondo
	srl a		;2ab8   ; entre 4: el rincon del fondo
	srl a		;2aba   ; entre 4: el rincon del fondo
	exx			;2abc   ; cambia al otro juego de registros: el rincon del fondo, byte alto
	ld b,a			;2abd   ; el rincon del fondo, a B
	ld a,(029c2h)		;2abe   ; el rincon del fondo, byte alto
	rrca			;2ac1   ; los bits bajos, arriba: el rincon del fondo, byte alto
	rrca			;2ac2   ; los bits bajos, arriba: el rincon del fondo, byte alto
	and 0c0h		;2ac3   ; el rincon del fondo, byte alto: solo los bits de 0xC0
	or b			;2ac5   ; el rincon del fondo, byte alto, junto con el rincon del fondo
	ld b,a			;2ac6   ; el rincon del fondo, byte alto, a B
	ld c,b			;2ac7   ; el rincon del fondo, byte alto, a C
	pop hl			;2ac8   ; HL otra vez, como en 0x2AB4
	pop de			;2ac9   ; DE, con lo que habia en HL
	push hl			;2aca   ; guarda HL: se saca mas adelante, en otra parte
	exx			;2acb   ; vuelve a los de antes
	ex de,hl			;2acc   ; HL pasa a DE, y al reves
	ld a,h			;2acd
	cpl			;2ace
	and 003h		;2acf   ; A: solo los bits de 3
	inc a			;2ad1
	ld c,a			;2ad2
	ld a,h			;2ad3
	and 003h		;2ad4   ; A: solo los bits de 3
	add a,a			;2ad6   ; 128 bytes por fila de bloques
	add a,a			;2ad7   ; 128 bytes por fila de bloques
	add a,a			;2ad8   ; 128 bytes por fila de bloques
	add a,a			;2ad9   ; 128 bytes por fila de bloques
	add a,a			;2ada   ; 128 bytes por fila de bloques
	ld b,a			;2adb
	ld de,(02a4dh)		;2adc   ; el primer bloque de la vista
	call nz,columna_cortada		;2ae0   ; las de los bordes, a trozos
	ld iy,02b0dh		;2ae3   ; trozo de programa al que se salta con IY
	exx			;2ae7   ; cambia al otro juego de registros
	push de			;2ae8   ; guarda DE, que saldra en HL
	exx			;2ae9   ; vuelve a los de antes
	pop hl			;2aea   ; HL, con lo que habia en DE
	ld a,h			;2aeb
	and 003h		;2aec   ; A: solo los bits de 3
	ld b,002h		;2aee
	jr z,filas_que_se_ven		;2af0   ; si: filas que se ven
	dec b			;2af2
filas_que_se_ven:		; Filas que se ven
	ld a,l			;2af3
	and 003h		;2af4   ; A: solo los bits de 3
	ld c,007h		;2af6
	jr z,columnas_que_se_ven		;2af8   ; si: columnas que se ven
	inc c			;2afa
columnas_que_se_ven:		; Columnas que se ven
	push bc			;2afb   ; guarda BC: se saca mas adelante, en otra parte
	exx			;2afc   ; cambia al otro juego de registros
	ld c,b			;2afd
	push hl			;2afe   ; guarda HL: se saca mas adelante, en otra parte
	exx			;2aff   ; vuelve a los de antes: HL, sus puntos
	push de			;2b00   ; guarda DE: se saca mas adelante, en otra parte
	ld b,c			;2b01
	push bc			;2b02   ; guarda BC: se saca mas adelante, en otra parte
	call busca_un_bloque		;2b03   ; HL, sus puntos
	ld bc,00024h		;2b06
	ld a,004h		;2b09
	jp (ix)		;2b0b

; ----------------------------------------------------------------------
; DATOS vuelta_de_las_filas: Trozo de programa al que se salta con IY
;   0x2b0d..0x2b36  (41 bytes)
DATA_vuelta_de_las_filas:
	defb 0d9h,00ch,0d9h,0c1h,010h,0efh,0e1h,001h,080h,004h,009h,0ebh,0d9h,0e1h,0c5h,0edh	; 2b0d  ................
	defb 04bh,0c5h,029h,009h,0c1h,0d9h,0c1h,010h,0d5h,0d9h,00eh,000h,07ah,0d9h,0e6h,003h	; 2b1d  K.).........z...
	defb 04fh,006h,000h,0c4h,036h,02bh,0c3h,0a0h,02ch	; 2b2d  O...6+..,

; ======================================================================
; CODIGO 0x2b36..0x2b48  (18 bytes)
; ======================================================================


columna_cortada:		; Las de los bordes, a trozos
	exx			;2b36   ; cambia al otro juego de registros: trozo de programa al que se salta con IY
	ld c,b			;2b37
	exx			;2b38   ; vuelve a los de antes: trozo de programa al que se salta con IY
	ld iy,02b48h		;2b39   ; trozo de programa al que se salta con IY
	push de			;2b3d   ; guarda DE: se saca mas adelante, en otra parte
	ld a,008h		;2b3e
	push af			;2b40   ; guarda A y banderas: se saca mas adelante, en otra parte
	push bc			;2b41   ; guarda BC: se saca mas adelante, en otra parte
	call busca_un_bloque		;2b42   ; HL, sus puntos
	ld a,c			;2b45
	jp (ix)		;2b46

; ----------------------------------------------------------------------
; DATOS vuelta_de_la_columna: Trozo de programa al que se salta con IY
;   0x2b48..0x2b6c  (36 bytes)
DATA_vuelta_de_la_columna:
	defb 0d9h,00ch,0d9h,0c1h,0f1h,03dh,0c2h,040h,02bh,0d1h,079h,087h,087h,04fh,087h,087h	; 2b48  .....=.@+.y..O..
	defb 087h,081h,06fh,026h,000h,029h,029h,029h,019h,0ebh,0d9h,0c5h,0edh,04bh,0c5h,029h	; 2b58  ..o&.))).....K.)
	defb 009h,0c1h,0d9h,0c9h	; 2b68

; ----------------------------------------------------------------------
; DATOS pinta_un_bloque_a_trozos: Trozo de programa al que se salta con IX
;   0x2b6c..0x2be6  (122 bytes)
DATA_pinta_un_bloque_a_trozos:
	defb 0d5h,008h,07dh,080h,06fh,07ch,0ceh,000h,067h,008h,001h,020h,000h,008h,079h,0edh	; 2b6c  ..}.o|..g.. ..y.
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh	; 2b7c  .......O........
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 2b8c  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh	; 2b9c  ...........O....
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh	; 2bac  .......O........
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 2bbc  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,008h	; 2bcc  ...........O....
	defb 03dh,020h,09ah,0d1h,013h,013h,013h,013h,0fdh,0e9h	; 2bdc  = ........

; ----------------------------------------------------------------------
; DATOS pinta_un_bloque_del_reves: Trozo de programa al que se salta con IX
;   0x2be6..0x2c68  (130 bytes)
DATA_pinta_un_bloque_del_reves:
	defb 0c5h,001h,0efh,0ffh,009h,0c1h,013h,013h,013h,0d5h,008h,07dh,0a7h,098h,06fh,07ch	; 2be6  ...........}..o|
	defb 0deh,000h,067h,008h,001h,028h,000h,008h,079h,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh	; 2bf6  ..g..(..y.......
	defb 0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h	; 2c06  .O...........O..
	defb 0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh	; 2c16  .........O......
	defb 0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh	; 2c26  .....O..........
	defb 0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h	; 2c36  .O...........O..
	defb 0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh	; 2c46  .........O......
	defb 0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,008h,03dh,0c2h,0fdh,02bh,0d1h,013h	; 2c56  .....O....=..+..
	defb 0fdh,0e9h	; 2c66

; ======================================================================
; CODIGO 0x2c68..0x2ca0  (56 bytes)
; ======================================================================


busca_un_bloque:		; HL, sus puntos; IX, como se pinta
	push bc			;2c68   ; guarda BC: hace falta para otra cosa
	exx			;2c69   ; cambia al otro juego de registros
	push hl			;2c6a   ; guarda HL: hace falta para otra cosa (hasta donde llega el mapa)
	ld a,c			;2c6b
	exx			;2c6c   ; vuelve a los de antes: hasta donde llega el mapa
	ld b,a			;2c6d
	ld a,(02a61h)		;2c6e   ; hasta donde llega el mapa
	and b			;2c71   ; hasta donde llega el mapa, solo lo comun con B
	pop hl			;2c72   ; HL otra vez, como en 0x2C6A
	add a,l			;2c73   ; HL + A, sin tocar otros registros
	ld l,a			;2c74   ; L, ya sumado
	adc a,h			;2c75   ; el acarreo pasa a H
	sub l			;2c76   ; sin contar L dos veces
	ld h,a			;2c77   ; H, ya sumado: HL listo
	ld b,(hl)			;2c78
	ld a,b			;2c79
	and 07fh		;2c7a   ; A: solo los bits de 0x7F
	bit 7,b		;2c7c   ; bit 7 de B?
	ld ix,02b6ch		;2c7e   ; trozo de programa al que se salta con IX
	jr z,bloque_del_derecho		;2c82   ; si: bloque del derecho
	inc a			;2c84
	ld ix,02be6h		;2c85   ; trozo de programa al que se salta con IX
bloque_del_derecho:		; Bloque del derecho
	ld c,000h		;2c89
	ld l,a			;2c8b
	srl a		;2c8c   ; A: entre 2
	rr c		;2c8e   ; C: a la derecha, con el acarreo
	ld b,a			;2c90
	ld a,l			;2c91
	add a,a			;2c92   ; dieciseis bytes de colores por bloque
	ld l,a			;2c93
	ld h,000h		;2c94   ; H a cero, para multiplicar solo L
	add hl,hl			;2c96   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;2c97   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;2c98   ; x 8: dieciseis bytes de colores por bloque
	add hl,bc			;2c99   ; HL + BC
	ld bc,04bd8h		;2c9a   ; 19416: para sumarlo
	add hl,bc			;2c9d   ; HL + 19416: para sumarlo
	pop bc			;2c9e   ; BC otra vez, como en 0x2C68
	ret			;2c9f   ; fin de bloque_del_derecho

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_2CA0: Trozo sin usar 2CA0
;   0x2ca0..0x2cab  (11 bytes)
DATA_trozo_sin_usar_2CA0:
	defb 0d9h,0e1h,0d9h,0edh,05bh,04fh,02ah,00eh,008h,006h,002h	; 2ca0  ....[O*....

; ======================================================================
; CODIGO 0x2cab..0x2db8  (269 bytes)
; ======================================================================


pinta_bloques_enteros:		; Pinta bloques enteros
	push bc			;2cab   ; guarda BC: se saca mas adelante, en otra parte
	exx			;2cac   ; cambia al otro juego de registros
	ld c,b			;2cad
	push hl			;2cae   ; guarda HL: se saca mas adelante, en otra parte
	exx			;2caf   ; vuelve a los de antes
	push de			;2cb0   ; guarda DE: se saca mas adelante, en otra parte
	ld b,c			;2cb1
un_bloque:		; Un bloque
	push bc			;2cb2   ; guarda BC: se saca mas adelante, en otra parte
	exx			;2cb3   ; cambia al otro juego de registros
	ld a,c			;2cb4
	push hl			;2cb5   ; guarda HL: hace falta para otra cosa (hasta donde llega el mapa)
	exx			;2cb6   ; vuelve a los de antes: hasta donde llega el mapa
	ld b,a			;2cb7
	ld a,(02a61h)		;2cb8   ; hasta donde llega el mapa
	and b			;2cbb   ; hasta donde llega el mapa, solo lo comun con B
	pop hl			;2cbc   ; HL otra vez, como en 0x2CB5
	add a,l			;2cbd   ; HL + A, sin tocar otros registros
	ld l,a			;2cbe   ; L, ya sumado
	adc a,h			;2cbf   ; el acarreo pasa a H
	sub l			;2cc0   ; sin contar L dos veces
	ld h,a			;2cc1   ; H, ya sumado: HL listo
	ld b,(hl)			;2cc2
	ld a,b			;2cc3
	ex af,af'			;2cc4   ; guarda A en el otro juego
	ld a,b			;2cc5
	and 07fh		;2cc6   ; A: solo los bits de 0x7F
	ld c,000h		;2cc8
	ld l,a			;2cca
	srl a		;2ccb   ; A: entre 2
	rr c		;2ccd   ; C: a la derecha, con el acarreo
	ld b,a			;2ccf
	ld a,l			;2cd0
	add a,a			;2cd1   ; dieciseis bytes de colores por bloque
	ld l,a			;2cd2
	ld h,000h		;2cd3   ; H a cero, para multiplicar solo L
	add hl,hl			;2cd5   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;2cd6   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;2cd7   ; x 8: dieciseis bytes de colores por bloque
	add hl,bc			;2cd8   ; HL + BC
	ex af,af'			;2cd9   ; recupera el A guardado
	bit 7,a		;2cda   ; bit 7 de A?
	jr z,un_bloque_del_derecho		;2cdc   ; no: un bloque del derecho
	ld bc,04c67h		;2cde   ; 19559: para sumarlo
	add hl,bc			;2ce1   ; HL + 19559: para sumarlo
	inc de			;2ce2   ; DE al byte siguiente, para la proxima
	inc de			;2ce3   ; DE al byte siguiente, para la proxima
	inc de			;2ce4   ; DE al byte siguiente, para la proxima
	push de			;2ce5   ; guarda DE: hace falta para otra cosa
	ld bc,00028h		;2ce6
	ld a,c			;2ce9
	ldd		;2cea
	ldd		;2cec
	ldd		;2cee
	ldd		;2cf0
	ld c,a			;2cf2
	ex de,hl			;2cf3   ; HL pasa a DE, y al reves
	add hl,bc			;2cf4   ; HL + BC
	ex de,hl			;2cf5   ; HL pasa a DE, y al reves
	ldd		;2cf6
	ldd		;2cf8
	ldd		;2cfa
	ldd		;2cfc
	ld c,a			;2cfe
	ex de,hl			;2cff   ; HL pasa a DE, y al reves
	add hl,bc			;2d00   ; HL + BC
	ex de,hl			;2d01   ; HL pasa a DE, y al reves
	ldd		;2d02
	ldd		;2d04
	ldd		;2d06
	ldd		;2d08
	ld c,a			;2d0a
	ex de,hl			;2d0b   ; HL pasa a DE, y al reves
	add hl,bc			;2d0c   ; HL + BC
	ex de,hl			;2d0d   ; HL pasa a DE, y al reves
	ldd		;2d0e
	ldd		;2d10
	ldd		;2d12
	ldd		;2d14
	ld c,a			;2d16
	ex de,hl			;2d17   ; HL pasa a DE, y al reves
	add hl,bc			;2d18   ; HL + BC
	ex de,hl			;2d19   ; HL pasa a DE, y al reves
	pop de			;2d1a   ; DE otra vez, como en 0x2CE5
	inc de			;2d1b   ; DE al byte siguiente, para la proxima
	jr bloque_siguiente		;2d1c   ; bloque siguiente
un_bloque_del_derecho:		; Un bloque del derecho
	ld bc,04c58h		;2d1e   ; 19544: para sumarlo
	add hl,bc			;2d21   ; HL + 19544: para sumarlo
	push de			;2d22   ; guarda DE: hace falta para otra cosa
	ld bc,00020h		;2d23
	ld a,c			;2d26
	ldi		;2d27   ; copia un byte de 19544: para sumarlo
	ldi		;2d29   ; copia un byte de 19544: para sumarlo
	ldi		;2d2b   ; copia un byte de 19544: para sumarlo
	ldi		;2d2d   ; copia un byte de 19544: para sumarlo
	ld c,a			;2d2f
	ex de,hl			;2d30   ; HL pasa a DE, y al reves
	add hl,bc			;2d31   ; HL + BC
	ex de,hl			;2d32   ; HL pasa a DE, y al reves
	ldi		;2d33   ; copia un byte de 19544: para sumarlo
	ldi		;2d35   ; copia un byte de 19544: para sumarlo
	ldi		;2d37   ; copia un byte de 19544: para sumarlo
	ldi		;2d39   ; copia un byte de 19544: para sumarlo
	ld c,a			;2d3b
	ex de,hl			;2d3c   ; HL pasa a DE, y al reves
	add hl,bc			;2d3d   ; HL + BC
	ex de,hl			;2d3e   ; HL pasa a DE, y al reves
	ldi		;2d3f   ; copia un byte de 19544: para sumarlo
	ldi		;2d41   ; copia un byte de 19544: para sumarlo
	ldi		;2d43   ; copia un byte de 19544: para sumarlo
	ldi		;2d45   ; copia un byte de 19544: para sumarlo
	ld c,a			;2d47
	ex de,hl			;2d48   ; HL pasa a DE, y al reves
	add hl,bc			;2d49   ; HL + BC
	ex de,hl			;2d4a   ; HL pasa a DE, y al reves
	ldi		;2d4b   ; copia un byte de 19544: para sumarlo
	ldi		;2d4d   ; copia un byte de 19544: para sumarlo
	ldi		;2d4f   ; copia un byte de 19544: para sumarlo
	ldi		;2d51   ; copia un byte de 19544: para sumarlo
	ld c,a			;2d53
	ex de,hl			;2d54   ; HL pasa a DE, y al reves
	add hl,bc			;2d55   ; HL + BC
	ex de,hl			;2d56   ; HL pasa a DE, y al reves
	pop de			;2d57   ; DE otra vez, como en 0x2D22
	inc de			;2d58   ; DE al byte siguiente, para la proxima
	inc de			;2d59   ; DE al byte siguiente, para la proxima
	inc de			;2d5a   ; DE al byte siguiente, para la proxima
	inc de			;2d5b   ; DE al byte siguiente, para la proxima
bloque_siguiente:		; Bloque siguiente
	exx			;2d5c   ; cambia al otro juego de registros
	inc c			;2d5d
	exx			;2d5e   ; vuelve a los de antes
	pop bc			;2d5f   ; saca BC, que se guardo antes de llegar aqui
	dec b			;2d60
	jp nz,un_bloque		;2d61   ; no: un bloque
	pop hl			;2d64   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00090h		;2d65   ; 144: para sumarlo
	add hl,bc			;2d68   ; HL + 144: para sumarlo
	ex de,hl			;2d69   ; HL pasa a DE, y al reves
	exx			;2d6a   ; cambia al otro juego de registros: el ancho del mapa
	pop hl			;2d6b   ; saca HL, que se guardo antes de llegar aqui
	push bc			;2d6c   ; guarda BC: hace falta para otra cosa (el ancho del mapa)
	ld bc,(029c5h)		;2d6d   ; el ancho del mapa
	add hl,bc			;2d71   ; HL + el ancho del mapa
	pop bc			;2d72   ; BC otra vez, como en 0x2D6C
	exx			;2d73   ; vuelve a los de antes
	pop bc			;2d74   ; saca BC, que se guardo antes de llegar aqui
	dec b			;2d75
	jp nz,pinta_bloques_enteros		;2d76   ; no: pinta bloques enteros
	ret			;2d79   ; fin de bloque_siguiente
direcciones_de_las_lineas:		; Direcciones de las lineas
	ld hl,0a3cbh		;2d7a   ; se rellenan al empezar
	ld de,04002h		;2d7d
	ld b,018h		;2d80   ; 24 vueltas
una_direccion:		; Una direccion
	ld (hl),e			;2d82
	inc hl			;2d83   ; HL al byte siguiente de se rellenan al empezar
	ld (hl),d			;2d84
	inc hl			;2d85   ; HL al byte siguiente de se rellenan al empezar
	inc d			;2d86
	ld a,d			;2d87
	and 007h		;2d88   ; A: solo los bits de 7
	jr nz,una_direccion		;2d8a   ; no: una direccion
	ld (hl),e			;2d8c
	inc hl			;2d8d   ; HL al byte siguiente de se rellenan al empezar
	ld a,d			;2d8e
	dec a			;2d8f
	and 018h		;2d90   ; A: solo los bits de 0x18
	rrca			;2d92   ; A: gira a la derecha
	rrca			;2d93   ; A: gira a la derecha
	rrca			;2d94   ; A: gira a la derecha
	or 058h		;2d95   ; A, con los bits de 0x58 puestos
	ld (hl),a			;2d97   ; lo guarda en se rellenan al empezar
	inc hl			;2d98   ; HL al byte siguiente de se rellenan al empezar
	ld a,e			;2d99
	add a,020h		;2d9a   ; A + 0x20
	ld e,a			;2d9c
	jr c,tercio_siguiente		;2d9d   ; si: tercio siguiente
	ld a,d			;2d9f
	sub 008h		;2da0   ; A - 8
	ld d,a			;2da2
tercio_siguiente:		; Tercio siguiente
	djnz una_direccion		;2da3   ; repite desde 0x2D82, 24 vueltas
	ret			;2da5   ; fin de tercio_siguiente
pinta_y_ensenia:		; Las figuras, y espera a que la interrupcion lo suba
	call pinta_las_figuras		;2da6   ; ordenadas por la linea
	call pinta_el_asfalto		;2da9   ; una textura de 8 por 8 que se corre con la velocidad
ensenia_la_vista_del_final:		; Ensenia la vista del final
	ld a,001h		;2dac   ; 1, para si la vista esta lista
	ld (02db8h),a		;2dae   ; guarda si la vista esta lista
espera_a_que_se_vea:		; Espera a que se vea
	ld a,(02db8h)		;2db1   ; si la vista esta lista
	and a			;2db4   ; es cero? (si la vista esta lista)
	jr nz,espera_a_que_se_vea		;2db5   ; no: espera a que se vea
	ret			;2db7   ; fin de espera_a_que_se_vea

; ----------------------------------------------------------------------
; DATOS vista_lista: Vista lista
;   0x2db8..0x2db9  (1 bytes)
DATA_vista_lista:
	defb 000h	; 2db8

; ======================================================================
; CODIGO 0x2db9..0x2f76  (445 bytes)
; ======================================================================


sube_la_vista:		; Puntos, y los colores que hayan cambiado
	ld hl,(029bfh)		;2db9   ; el rincon de la vista
	ld a,l			;2dbc   ; el rincon de la vista, byte bajo, a A
	and 003h		;2dbd   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;2dbf   ; el rincon de la vista, byte bajo, a B
	ld a,h			;2dc0   ; el rincon de la vista, byte alto, a A
	and 003h		;2dc1   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;2dc3   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;2dc4   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	ld c,a			;2dc5   ; el rincon de la vista + el + el rincon de la, a C
	add a,a			;2dc6   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;2dc7   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;2dc8   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,c			;2dc9   ; el rincon de la vista + el + + el + el rincon de la vista + el + el rincon
	add a,b			;2dca   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	exx			;2dcb   ; cambia al otro juego de registros: los colores de la vista
	ld hl,0a521h		;2dcc   ; los colores de la vista
	add a,l			;2dcf   ; el rincon de la vista + el + + el + los colores de la vista, byte bajo
	ld l,a			;2dd0   ; el rincon de la vista + el + + los colores de la, a L
	ld a,h			;2dd1
	adc a,000h		;2dd2   ; A + 0, con el acarreo
	ld h,a			;2dd4
	ld bc,001dch		;2dd5
	exx			;2dd8   ; vuelve a los de antes: los puntos de la vista
	ld a,b			;2dd9
	ld hl,0a924h		;2dda   ; los puntos de la vista
	add a,l			;2ddd   ; A + los puntos de la vista, byte bajo
	ld l,a			;2dde
	push hl			;2ddf   ; guarda HL mientras llama a una_columna_de_casillas y toca_si_no_se_ha_quitado
	exx			;2de0   ; cambia al otro juego de registros
	push hl			;2de1   ; guarda HL mientras llama a una_columna_de_casillas y toca_si_no_se_ha_quitado
	ld de,02080h		;2de2
	exx			;2de5   ; vuelve a los de antes: una columna de casillas
	ld b,01ch		;2de6
	ld de,00080h		;2de8
	call una_columna_de_casillas		;2deb   ; una columna de casillas
	call toca_si_no_se_ha_quitado		;2dee   ; toca si no se ha quitado
	exx			;2df1   ; cambia al otro juego de registros
	pop hl			;2df2   ; HL otra vez, como en 0x2DE1
	ld de,00120h		;2df3   ; 288: para sumarlo
	add hl,de			;2df6   ; HL + 288: para sumarlo
	ld de,02880h		;2df7   ; 10368: para sumarlo
	exx			;2dfa   ; vuelve a los de antes
	ld b,01ch		;2dfb
	pop hl			;2dfd   ; HL otra vez, como en 0x2DDF
	ld de,00900h		;2dfe   ; 2304: para sumarlo
	add hl,de			;2e01   ; HL + 2304: para sumarlo
	ld de,00880h		;2e02
	push hl			;2e05   ; guarda HL mientras llama a una_columna_de_casillas y toca_si_no_se_ha_quitado
	call una_columna_de_casillas		;2e06   ; una columna de casillas
	call toca_si_no_se_ha_quitado		;2e09   ; toca si no se ha quitado
	pop hl			;2e0c   ; HL otra vez: sin color, ocho lineas por casilla
	ld de,00900h		;2e0d   ; 2304: para sumarlo
	add hl,de			;2e10   ; HL + 2304: para sumarlo
	call sube_el_asfalto		;2e11   ; sin color, ocho lineas por casilla
	ret			;2e14   ; fin de sube_la_vista
una_columna_de_casillas:		; Una columna de casillas
	push bc			;2e15   ; guarda BC: se saca mas adelante, en otra parte
	push de			;2e16   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;2e17   ; guarda HL: se saca mas adelante, en otra parte
	ex de,hl			;2e18   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;2e19   ; HL, la direccion de la VRAM
	ex de,hl			;2e1c   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00024h		;2e1d   ; 36: para sumarlo
	ld a,008h		;2e20
ocho_lineas:		; Ocho lineas
	ex af,af'			;2e22   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;2e23   ; lee el byte que toca: a la VRAM
	out (098h),a		;2e24   ; a la VRAM
	add hl,bc			;2e26   ; HL + BC
	ld a,(hl)			;2e27   ; lee el byte que toca: a la VRAM
	out (098h),a		;2e28   ; a la VRAM
	add hl,bc			;2e2a   ; HL + BC
	ld a,(hl)			;2e2b   ; lee el byte que toca: a la VRAM
	out (098h),a		;2e2c   ; a la VRAM
	add hl,bc			;2e2e   ; HL + BC
	ld a,(hl)			;2e2f   ; lee el byte que toca: a la VRAM
	out (098h),a		;2e30   ; a la VRAM
	add hl,bc			;2e32   ; HL + BC
	ld a,(hl)			;2e33   ; lee el byte que toca: a la VRAM
	out (098h),a		;2e34   ; a la VRAM
	add hl,bc			;2e36   ; HL + BC
	ld a,(hl)			;2e37   ; lee el byte que toca: a la VRAM
	out (098h),a		;2e38   ; a la VRAM
	add hl,bc			;2e3a   ; HL + BC
	ld a,(hl)			;2e3b   ; lee el byte que toca: a la VRAM
	out (098h),a		;2e3c   ; a la VRAM
	add hl,bc			;2e3e   ; HL + BC
	ld a,(hl)			;2e3f   ; lee el byte que toca: a la VRAM
	out (098h),a		;2e40   ; a la VRAM
	add hl,bc			;2e42   ; HL + BC
	ex af,af'			;2e43   ; recupera el A guardado
	dec a			;2e44
	jp nz,ocho_lineas		;2e45   ; no: ocho lineas
	exx			;2e48   ; cambia al otro juego de registros
	push de			;2e49   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;2e4a   ; guarda HL: se saca mas adelante, en otra parte
	ld a,008h		;2e4b
	jp mira_si_cambia_el_color		;2e4d   ; mira si cambia el color
cambia_el_color:		; Cambia el color
	ex de,hl			;2e50   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;2e51   ; HL, la direccion de la VRAM
	ex de,hl			;2e54   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;2e55   ; guarda A en el otro juego
	ld d,018h		;2e56
	ld bc,00024h		;2e58   ; 36: para sumarlo
una_linea_de_color:		; Una linea de color
	ex af,af'			;2e5b   ; guarda A en el otro juego
	ld e,(hl)			;2e5c
	add hl,bc			;2e5d   ; HL + BC
	ld a,(de)			;2e5e   ; lee el byte que toca
	ex (sp),hl			;2e5f   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;2e60   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;2e61   ; a la VRAM
	nop			;2e63
	nop			;2e64
	nop			;2e65
	out (098h),a		;2e66   ; a la VRAM
	nop			;2e68
	nop			;2e69
	nop			;2e6a
	out (098h),a		;2e6b   ; a la VRAM
	nop			;2e6d
	nop			;2e6e
	nop			;2e6f
	out (098h),a		;2e70   ; a la VRAM
	nop			;2e72
	nop			;2e73
	nop			;2e74
	out (098h),a		;2e75   ; a la VRAM
	nop			;2e77
	nop			;2e78
	nop			;2e79
	out (098h),a		;2e7a   ; a la VRAM
	nop			;2e7c
	nop			;2e7d
	nop			;2e7e
	out (098h),a		;2e7f   ; a la VRAM
	nop			;2e81
	nop			;2e82
	nop			;2e83
	out (098h),a		;2e84   ; a la VRAM
	nop			;2e86
	nop			;2e87
	nop			;2e88
	ex af,af'			;2e89   ; recupera el A guardado
	dec a			;2e8a
	jp nz,una_linea_de_color		;2e8b   ; no: una linea de color
casilla_de_la_derecha:		; Casilla de la derecha
	pop de			;2e8e   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;2e8f   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;2e90   ; 64: para sumarlo
	add hl,bc			;2e93   ; HL + 64: para sumarlo
	ex de,hl			;2e94   ; HL pasa a DE, y al reves
	inc hl			;2e95   ; HL al byte siguiente, para la proxima
	exx			;2e96   ; cambia al otro juego de registros
	pop de			;2e97   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;2e98   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;2e99   ; 64: para sumarlo
	add hl,bc			;2e9c   ; HL + 64: para sumarlo
	ex de,hl			;2e9d   ; HL pasa a DE, y al reves
	inc hl			;2e9e   ; HL al byte siguiente, para la proxima
	pop bc			;2e9f   ; saca BC, que se guardo antes de llegar aqui
	dec b			;2ea0
	jp nz,una_columna_de_casillas		;2ea1   ; no: una columna de casillas
	ret			;2ea4   ; fin de casilla_de_la_derecha
mira_si_cambia_el_color:		; Mira si cambia el color
	ld b,000h		;2ea5
mira_el_color_de_una_linea:		; Mira el color de una linea
	ex af,af'			;2ea7   ; guarda A en el otro juego: al VDP
	push hl			;2ea8   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;2ea9   ; la direccion de la VRAM, byte bajo
	out (099h),a		;2eaa   ; al VDP
	ld a,d			;2eac   ; la direccion de la VRAM, byte alto
	out (099h),a		;2ead   ; al VDP
	ld l,(hl)			;2eaf
	ld h,000h		;2eb0
	in a,(098h)		;2eb2   ; a la VRAM
	cp (hl)			;2eb4
	jp nz,color_distinto		;2eb5   ; no: color distinto
	ex de,hl			;2eb8   ; HL pasa a DE, y al reves
	ld c,008h		;2eb9
	add hl,bc			;2ebb   ; HL + BC
	ex de,hl			;2ebc   ; HL pasa a DE, y al reves
	pop hl			;2ebd   ; HL otra vez, como en 0x2EA8
	ld c,024h		;2ebe
	add hl,bc			;2ec0   ; HL + BC
	ex af,af'			;2ec1   ; recupera el A guardado
	dec a			;2ec2
	jp nz,mira_el_color_de_una_linea		;2ec3   ; no: mira el color de una linea
	jp casilla_de_la_derecha		;2ec6   ; casilla de la derecha
color_distinto:		; Color distinto
	pop hl			;2ec9   ; saca HL, que se guardo antes de llegar aqui
	jp cambia_el_color		;2eca   ; cambia el color
sube_el_asfalto:		; Sin color, ocho lineas por casilla
	ld de,01080h		;2ecd
	ld b,01ch		;2ed0   ; 28 vueltas
una_columna_del_asfalto:		; Una columna del asfalto
	push bc			;2ed2   ; guarda BC: hace falta para otra cosa (al VDP)
	push hl			;2ed3   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;2ed4   ; la direccion de la VRAM, byte bajo
	out (099h),a		;2ed5   ; al VDP
	ld a,d			;2ed7   ; la direccion de la VRAM, byte alto
	and 03fh		;2ed8   ; solo 14 bits de direccion
	or 040h		;2eda   ; bit 6: es para escribir
	out (099h),a		;2edc   ; al VDP
	nop			;2ede
	nop			;2edf
	ld bc,00024h		;2ee0   ; 36: para sumarlo
	ld a,(hl)			;2ee3   ; lee el byte que toca: a la VRAM
	out (098h),a		;2ee4   ; a la VRAM
	add hl,bc			;2ee6   ; HL + 36: para sumarlo
	ld a,(hl)			;2ee7   ; lee el byte que toca: a la VRAM
	out (098h),a		;2ee8   ; a la VRAM
	add hl,bc			;2eea   ; 36: para sumarlo + 36: para sumarlo
	ld a,(hl)			;2eeb   ; lee el byte que toca: a la VRAM
	out (098h),a		;2eec   ; a la VRAM
	add hl,bc			;2eee   ; 36: para sumarlo + 36: para sumarlo
	ld a,(hl)			;2eef   ; lee el byte que toca: a la VRAM
	out (098h),a		;2ef0   ; a la VRAM
	add hl,bc			;2ef2   ; 36: para sumarlo + 36: para sumarlo
	ld a,(hl)			;2ef3   ; lee el byte que toca: a la VRAM
	out (098h),a		;2ef4   ; a la VRAM
	add hl,bc			;2ef6   ; 36: para sumarlo + 36: para sumarlo
	ld a,(hl)			;2ef7   ; lee el byte que toca: a la VRAM
	out (098h),a		;2ef8   ; a la VRAM
	add hl,bc			;2efa   ; 36: para sumarlo + 36: para sumarlo
	ld a,(hl)			;2efb   ; lee el byte que toca: a la VRAM
	out (098h),a		;2efc   ; a la VRAM
	add hl,bc			;2efe   ; 36: para sumarlo + 36: para sumarlo
	ld a,(hl)			;2eff   ; lee el byte que toca: a la VRAM
	out (098h),a		;2f00   ; a la VRAM
	ld a,040h		;2f02   ; 0x40 menos E
	add a,e			;2f04   ; DE + A, sin tocar otros registros
	ld e,a			;2f05   ; E, ya sumado
	adc a,d			;2f06   ; el acarreo pasa a D
	sub e			;2f07   ; sin contar E dos veces
	ld d,a			;2f08   ; D, ya sumado: DE listo
	pop hl			;2f09   ; HL otra vez, como en 0x2ED3
	inc hl			;2f0a   ; HL al byte siguiente, para la proxima
	pop bc			;2f0b   ; BC otra vez, como en 0x2ED2
	djnz una_columna_del_asfalto		;2f0c   ; repite desde 0x2ED2, 28 vueltas: al VDP
	ret			;2f0e   ; fin de una_columna_del_asfalto
apunta_uno_del_publico:		; Apunta uno del publico
	ld hl,02f7ah		;2f0f   ; cuantos del publico hay apuntados
	ld a,(hl)			;2f12   ; lee cuantos del publico hay apuntados
	inc (hl)			;2f13   ; cuantos del publico hay apuntados + 1
	add a,a			;2f14   ; x 4: cuantos del publico hay apuntados
	add a,a			;2f15   ; x 4: cuantos del publico hay apuntados
	ld hl,02f7bh		;2f16   ; si cada ficha esta elegida
	add a,l			;2f19   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;2f1a   ; L, ya sumado
	adc a,h			;2f1b   ; el acarreo pasa a H
	sub l			;2f1c   ; sin contar L dos veces
	ld h,a			;2f1d   ; H, ya sumado: HL listo
	push hl			;2f1e   ; guarda HL: hace falta para otra cosa
	push de			;2f1f   ; guarda DE: hace falta para otra cosa
	ld l,b			;2f20
	sla l		;2f21   ; x 4: H, ya sumado: HL listo
	sla l		;2f23   ; x 4: H, ya sumado: HL listo
	ld h,000h		;2f25
	ld de,01eb1h		;2f27   ; 7857: para sumarlo
	add hl,de			;2f2a   ; HL + 7857: para sumarlo
	ld c,(hl)			;2f2b   ; C, de 7857: para sumarlo
	pop de			;2f2c   ; DE otra vez, como en 0x2F1F
	ld l,c			;2f2d   ; 7857: para sumarlo, a L
	sla l		;2f2e   ; 7857: para sumarlo: x 2
	sla l		;2f30   ; 7857: para sumarlo: x 2
	sla l		;2f32   ; 7857: para sumarlo: x 2
	ld a,d			;2f34
	sub l			;2f35   ; A - 7857: para sumarlo
	ld d,a			;2f36
	pop hl			;2f37   ; HL otra vez, como en 0x2F1E
	ld (hl),b			;2f38
	inc hl			;2f39   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;2f3a
	inc hl			;2f3b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;2f3c
	inc hl			;2f3d   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;2f3e   ; guarda 7857: para sumarlo
	ret			;2f3f   ; fin de apunta_uno_del_publico
pinta_las_figuras:		; Ordenadas por la linea: las de delante, al final
	ld hl,02f7ah		;2f40   ; cuantos del publico hay apuntados
	ld a,(hl)			;2f43   ; lee cuantos del publico hay apuntados
	and a			;2f44   ; mira si A es cero
	ret z			;2f45   ; sale de pinta_las_figuras si es cero
	push af			;2f46   ; guarda A y banderas mientras llama a ordena_las_figuras
	call ordena_las_figuras		;2f47   ; ordena las figuras
	pop af			;2f4a   ; A y banderas otra vez: si cada ficha esta elegida
	ld (hl),000h		;2f4b
	ld hl,02f7bh		;2f4d   ; si cada ficha esta elegida
una_figura:		; Una figura
	push af			;2f50   ; guarda A y banderas mientras llama a busca_la_figura
	ld a,004h		;2f51   ; 4, para el margen de la figura
	ld (02f76h),a		;2f53   ; guarda el margen de la figura
	ld b,(hl)			;2f56
	inc hl			;2f57   ; HL al byte siguiente de si cada ficha esta elegida
	ld e,(hl)			;2f58
	inc hl			;2f59   ; HL al byte siguiente de si cada ficha esta elegida
	ld c,(hl)			;2f5a
	inc hl			;2f5b   ; HL al byte siguiente de si cada ficha esta elegida
	ld a,(hl)			;2f5c   ; lee si cada ficha esta elegida
	ld (02f78h),a		;2f5d   ; guarda el margen de la izquierda
	inc hl			;2f60   ; HL al byte siguiente de si cada ficha esta elegida
	ld a,c			;2f61
	cp 068h		;2f62   ; 0x68?
	jr nc,otra_figura		;2f64   ; no: otra figura
	ld d,a			;2f66
	ld a,e			;2f67
	ld c,b			;2f68
	push hl			;2f69   ; guarda HL mientras llama a busca_la_figura
	call busca_la_figura		;2f6a   ; busca la figura
	pop hl			;2f6d   ; HL otra vez: vacia la lista de figuras
otra_figura:		; Otra figura
	pop af			;2f6e   ; A y banderas otra vez: vacia la lista de figuras
	dec a			;2f6f
	jr nz,una_figura		;2f70   ; no: una figura
	call vacia_la_lista_de_figuras		;2f72   ; vacia la lista de figuras
	ret			;2f75   ; fin de otra_figura

; ----------------------------------------------------------------------
; DATOS margen_de_la_figura: Margen de la figura
;   0x2f76..0x2f7a  (4 bytes)
DATA_margen_de_la_figura:
	defb 004h,000h,005h,000h	; 2f76

; ----------------------------------------------------------------------
; DATOS figuras_apuntadas: Cuantas, y cuatro bytes por cada una
;   0x2f7a..0x2fcb  (81 bytes)
DATA_figuras_apuntadas:
	defb 000h,00ah,0fdh,07eh,00bh,0e6h,0f0h,0cbh,03fh,0cbh,03fh,0feh,010h,038h,013h,0feh	; 2f7a  ...~....?.?..8..
	defb 028h,030h,004h,078h,03ch,018h,005h,078h,0e6h,0feh,0c6h,002h,0e6h,007h,047h,0fdh	; 2f8a  (0.x<..x......G.
	defb 077h,00ah,0c9h,0cdh,08eh,025h,0d8h,0fdh,056h,009h,0cbh,012h,0cbh,017h,0cbh,012h	; 2f9a  w....%..V.......
	defb 0cbh,017h,0cbh,012h,0cbh,017h,057h,008h,0fdh,05eh,008h,0cbh,013h,0cbh,017h,0cbh	; 2faa  ......W..^......
	defb 013h,0cbh,017h,0cbh,013h,0cbh,017h,05fh,0fdh,07eh,00bh,0e6h,00fh,087h,087h,087h	; 2fba  ......._.~......
	defb 04fh	; 2fca

; ======================================================================
; CODIGO 0x2fcb..0x3091  (198 bytes)
; ======================================================================


vacia_la_lista_de_figuras:		; Vacia la lista de figuras
	ld hl,02f7bh		;2fcb   ; si cada ficha esta elegida
	ld de,02f7ch		;2fce
	ld bc,0004fh		;2fd1   ; 79 bytes
	ld (hl),0c8h		;2fd4   ; 0xC8, en si cada ficha esta elegida
	ldir		;2fd6   ; copia si cada ficha esta elegida
	ret			;2fd8   ; fin de vacia_la_lista_de_figuras
ordena_las_figuras:		; Ordena las figuras
	ld a,(02f7ah)		;2fd9   ; cuantos del publico hay apuntados
	cp 004h		;2fdc   ; cuantos del publico hay apuntados: 4?
	ret c			;2fde   ; sale de ordena_las_figuras si es menor (cuantos del publico hay apuntados)
	push hl			;2fdf   ; guarda HL mientras llama a cambia_dos
	ld ix,02f7bh		;2fe0   ; si cada ficha esta elegida
	dec a			;2fe4   ; cuantos del publico hay apuntados - 1
	ld c,a			;2fe5   ; cuantos del publico hay apuntados, a C
	sla c		;2fe6   ; cuantos del publico hay apuntados: x 2
	sla c		;2fe8   ; cuantos del publico hay apuntados: x 2
	ld b,000h		;2fea   ; 0 vueltas
	add ix,bc		;2fec   ; IX + BC
	xor a			;2fee   ; A a cero, para las pasadas de ordenar
	ld (03ccdh),a		;2fef   ; guarda las pasadas de ordenar
	ld a,(02f7ah)		;2ff2   ; cuantos del publico hay apuntados
	ld b,a			;2ff5   ; cuantos del publico hay apuntados, a B
	dec b			;2ff6   ; cuantos del publico hay apuntados - 1
una_pasada:		; Una pasada
	push bc			;2ff7   ; guarda BC mientras llama a cambia_dos
	push ix		;2ff8   ; IX pasa a IY
	pop iy		;2ffa   ; y ya esta en IY
	ld bc,0fffch		;2ffc   ; 4 menos, al sumarlo
	add iy,bc		;2fff   ; IY, 4 menos: a lo que sigue
	ld a,(03ccdh)		;3001   ; las pasadas de ordenar
	inc a			;3004   ; las pasadas de ordenar + 1
	ld c,a			;3005   ; las pasadas de ordenar, a C
	ld a,(02f7ah)		;3006   ; cuantos del publico hay apuntados
	sub c			;3009   ; cuantos del publico hay apuntados - las pasadas de ordenar
	ld b,a			;300a   ; cuantos del publico hay - las pasadas de ordenar, a B
compara_dos:		; Compara dos
	push bc			;300b   ; guarda BC mientras llama a cambia_dos
	ld l,(ix+002h)		;300c   ; su marca, byte alto
	ld h,000h		;300f
	ld e,(iy+002h)		;3011   ; su marca, byte alto
	ld d,000h		;3014
	sbc hl,de		;3016   ; HL - DE
	jr nc,otra_pareja		;3018   ; no: otra pareja
	call cambia_dos		;301a   ; cambia dos
otra_pareja:		; Otra pareja
	ld a,(03cceh)		;301d   ; las parejas miradas
	inc a			;3020   ; las parejas miradas + 1
	ld (03cceh),a		;3021   ; guarda las parejas miradas
	ld bc,0fffch		;3024   ; 4 menos, al sumarlo
	add iy,bc		;3027   ; IY, 4 menos: a lo que sigue
	pop bc			;3029   ; BC otra vez: las pasadas de ordenar
	djnz compara_dos		;302a   ; repite desde 0x300B, B vueltas: su marca, byte alto
	ld a,(03ccdh)		;302c   ; las pasadas de ordenar
	inc a			;302f   ; las pasadas de ordenar + 1
	ld (03ccdh),a		;3030   ; guarda las pasadas de ordenar
	ld bc,0fffch		;3033   ; 4 menos, al sumarlo
	add ix,bc		;3036   ; IX, 4 menos: a lo que sigue
	pop bc			;3038   ; BC otra vez, como en 0x2FF7
	djnz una_pasada		;3039   ; repite desde 0x2FF7, B vueltas
	pop hl			;303b   ; HL otra vez, como en 0x2FDF
	ret			;303c   ; fin de otra_pareja
busca_la_figura:		; Busca la figura
	ld a,b			;303d
	ld b,d			;303e
	ld c,e			;303f
	ld l,a			;3040
	sla l		;3041   ; L: x 2
	sla l		;3043   ; L: x 2
	ld h,000h		;3045
	ld de,01eafh		;3047   ; donde esta cada una y cuantas filas tiene
	add hl,de			;304a   ; HL + donde esta cada una y cuantas filas
	ld e,(hl)			;304b   ; E, byte bajo de la direccion leida
	inc hl			;304c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;304d   ; D, byte alto de la direccion leida
	inc hl			;304e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;304f   ; lee el byte que toca
	ex de,hl			;3050   ; HL pasa a DE, y al reves
	add a,a			;3051   ; donde esta cada una y cuantas filas + donde esta cada una y cuantas filas
	add a,a			;3052   ; donde esta cada una y cuantas + donde + donde esta cada una y cuantas + donde
	add a,a			;3053   ; donde esta cada una y cuantas + donde + donde esta cada una y cuantas + donde
	ld (03091h),a		;3054   ; guarda las filas de la figura
	ex de,hl			;3057   ; HL pasa a DE: las filas de la figura
	call sitio_en_la_vista		;3058   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	and a			;305b   ; quita el acarreo antes de restar
	ld bc,(02f76h)		;305c   ; el margen de la figura
	sbc hl,bc		;3060   ; HL - el margen de la figura
	ex de,hl			;3062   ; HL pasa a DE: el margen de la figura
	ld a,(03091h)		;3063   ; las filas de la figura
	ld b,a			;3066   ; las filas de la figura, a B
linea_de_la_figura:		; Linea de la figura
	ld c,(hl)			;3067
	inc hl			;3068   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;3069   ; lee el byte que toca
	and c			;306a
	or (hl)			;306b
	inc hl			;306c   ; HL al byte siguiente, para la proxima
	ld (de),a			;306d   ; lo guarda donde apunta DE
	inc de			;306e   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;306f
	inc hl			;3070   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;3071   ; lee el byte que toca
	and c			;3072
	or (hl)			;3073
	inc hl			;3074   ; HL al byte siguiente, para la proxima
	ld (de),a			;3075   ; lo guarda donde apunta DE
	inc de			;3076   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;3077
	inc hl			;3078   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;3079   ; lee el byte que toca
	and c			;307a
	or (hl)			;307b
	inc hl			;307c   ; HL al byte siguiente, para la proxima
	ld (de),a			;307d   ; lo guarda donde apunta DE
	inc de			;307e   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;307f
	inc hl			;3080   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;3081   ; lee el byte que toca
	and c			;3082
	or (hl)			;3083
	inc hl			;3084   ; HL al byte siguiente, para la proxima
	ld (de),a			;3085   ; lo guarda donde apunta DE
	inc de			;3086   ; DE al byte siguiente, para la proxima
	ld a,020h		;3087   ; 0x20 menos E
	add a,e			;3089   ; DE + A, sin tocar otros registros
	ld e,a			;308a   ; E, ya sumado
	adc a,d			;308b   ; el acarreo pasa a D
	sub e			;308c   ; sin contar E dos veces
	ld d,a			;308d   ; D, ya sumado: DE listo
	djnz linea_de_la_figura		;308e   ; repite desde 0x3067, B vueltas
	ret			;3090   ; fin de linea_de_la_figura

; ----------------------------------------------------------------------
; DATOS recortes_de_la_figura: Recortes de la figura
;   0x3091..0x30dd  (76 bytes)
DATA_recortes_de_la_figura:
	defb 020h,03eh,004h,0f5h,0ddh,07eh,003h,032h,076h,02fh,0f1h,032h,0dah,030h,0d5h,0c5h	; 3091   >...~.2v/.2.0..
	defb 0cdh,051h,030h,0c1h,0d1h,0cdh,060h,013h,0a7h,0edh,04bh,076h,02fh,0edh,042h,03ah	; 30a1  .Q0...`...Kv/.B:
	defb 0dah,030h,047h,01ah,0a7h,028h,001h,077h,013h,023h,01ah,0a7h,028h,001h,077h,013h	; 30b1  .0G..(.w.#..(.w.
	defb 023h,01ah,0a7h,028h,001h,077h,013h,023h,01ah,0a7h,028h,001h,077h,013h,023h,03eh	; 30c1  #..(.w.#..(.w.#>
	defb 020h,085h,06fh,08ch,095h,067h,010h,0dbh,0c9h,004h,000h,000h	; 30d1   .o..g......

; ======================================================================
; CODIGO 0x30dd..0x31a8  (203 bytes)
; ======================================================================


pinta_el_asfalto:		; Una textura de 8 por 8 que se corre con la velocidad
	ld a,(029bfh)		;30dd   ; el rincon de la vista
	and 003h		;30e0   ; el rincon de la vista: solo los bits de 3
	ld c,a			;30e2   ; el rincon de la vista, a C
	ld de,(029b9h)		;30e3   ; la fraccion del sitio
	sla e		;30e7   ; x 2: la fraccion del sitio
	rl d		;30e9   ; la fraccion del sitio, byte alto: a la izquierda, con el acarreo
	ld a,d			;30eb   ; la fraccion del sitio, byte alto, a A
	sub c			;30ec   ; la fraccion del sitio, byte alto - el rincon de la vista
	and 007h		;30ed   ; la fraccion del sitio - el rincon de la vista: solo los bits de 7
	ld (031a8h),a		;30ef   ; guarda cuanto se ha corrido el asfalto
	ld e,a			;30f2   ; la fraccion del sitio - el rincon de la vista, a E
	ld d,000h		;30f3   ; D a cero: solo cuenta E
	push de			;30f5   ; guarda DE: el bucle lo gasta
	ld hl,07cf2h		;30f6   ; ocho veces, cada una corrida un punto
	add hl,de			;30f9   ; ocho veces, cada una corrida un punto + DE
	ld de,0bb24h		;30fa   ; la vista, por donde el asfalto
	ld b,008h		;30fd   ; 8 vueltas
una_fila_del_asfalto:		; Una fila del asfalto
	ld c,0ffh		;30ff
	push hl			;3101   ; guarda HL: hace falta para otra cosa
	push hl			;3102   ; guarda HL: hace falta para otra cosa
	push hl			;3103   ; guarda HL: hace falta para otra cosa
	ldi		;3104   ; copia un byte
	ldi		;3106   ; copia un byte
	ldi		;3108   ; copia un byte
	ldi		;310a   ; copia un byte
	ldi		;310c   ; copia un byte
	ldi		;310e   ; copia un byte
	ldi		;3110   ; copia un byte
	ldi		;3112   ; copia un byte
	pop hl			;3114   ; HL otra vez, como en 0x3103
	ldi		;3115   ; copia un byte
	ldi		;3117   ; copia un byte
	ldi		;3119   ; copia un byte
	ldi		;311b   ; copia un byte
	ldi		;311d   ; copia un byte
	ldi		;311f   ; copia un byte
	ldi		;3121   ; copia un byte
	ldi		;3123   ; copia un byte
	pop hl			;3125   ; HL otra vez, como en 0x3102
	ldi		;3126   ; copia un byte
	ldi		;3128   ; copia un byte
	ldi		;312a   ; copia un byte
	ldi		;312c   ; copia un byte
	ldi		;312e   ; copia un byte
	ldi		;3130   ; copia un byte
	ldi		;3132   ; copia un byte
	ldi		;3134   ; copia un byte
	pop hl			;3136   ; HL otra vez, como en 0x3101
	ldi		;3137   ; copia un byte
	ldi		;3139   ; copia un byte
	ldi		;313b   ; copia un byte
	ldi		;313d   ; copia un byte
	ldi		;313f   ; copia un byte
	ldi		;3141   ; copia un byte
	ldi		;3143   ; copia un byte
	ldi		;3145   ; copia un byte
	ld a,008h		;3147   ; 8 menos L
	add a,l			;3149   ; HL + A, sin tocar otros registros
	ld l,a			;314a   ; L, ya sumado
	adc a,h			;314b   ; el acarreo pasa a H
	sub l			;314c   ; sin contar L dos veces
	ld h,a			;314d   ; H, ya sumado: HL listo
	ld a,004h		;314e   ; 4 menos E
	add a,e			;3150   ; DE + A, sin tocar otros registros
	ld e,a			;3151   ; E, ya sumado
	adc a,d			;3152   ; el acarreo pasa a D
	sub e			;3153   ; sin contar E dos veces
	ld d,a			;3154   ; D, ya sumado: DE listo
	djnz una_fila_del_asfalto		;3155   ; repite desde 0x30FF, 8 vueltas
	pop de			;3157   ; DE otra vez, como en 0x30F5
	ld hl,07d72h		;3158   ; 0x7D72: a lo que se suma
	add hl,de			;315b   ; 0x7D72: a lo que se suma + DE
	ld de,0a761h		;315c
	ld c,0ffh		;315f
	push hl			;3161   ; guarda HL: hace falta para otra cosa
	push hl			;3162   ; guarda HL: hace falta para otra cosa
	push hl			;3163   ; guarda HL: hace falta para otra cosa
	ldi		;3164   ; copia un byte de 0x7D72: a lo que se suma
	ldi		;3166   ; copia un byte de 0x7D72: a lo que se suma
	ldi		;3168   ; copia un byte de 0x7D72: a lo que se suma
	ldi		;316a   ; copia un byte de 0x7D72: a lo que se suma
	ldi		;316c   ; copia un byte de 0x7D72: a lo que se suma
	ldi		;316e   ; copia un byte de 0x7D72: a lo que se suma
	ldi		;3170   ; copia un byte de 0x7D72: a lo que se suma
	ldi		;3172   ; copia un byte de 0x7D72: a lo que se suma
	pop hl			;3174   ; HL otra vez, como en 0x3163
	ldi		;3175   ; copia un byte
	ldi		;3177   ; copia un byte
	ldi		;3179   ; copia un byte
	ldi		;317b   ; copia un byte
	ldi		;317d   ; copia un byte
	ldi		;317f   ; copia un byte
	ldi		;3181   ; copia un byte
	ldi		;3183   ; copia un byte
	pop hl			;3185   ; HL otra vez, como en 0x3162
	ldi		;3186   ; copia un byte
	ldi		;3188   ; copia un byte
	ldi		;318a   ; copia un byte
	ldi		;318c   ; copia un byte
	ldi		;318e   ; copia un byte
	ldi		;3190   ; copia un byte
	ldi		;3192   ; copia un byte
	ldi		;3194   ; copia un byte
	pop hl			;3196   ; HL otra vez, como en 0x3161
	ldi		;3197   ; copia un byte
	ldi		;3199   ; copia un byte
	ldi		;319b   ; copia un byte
	ldi		;319d   ; copia un byte
	ldi		;319f   ; copia un byte
	ldi		;31a1   ; copia un byte
	ldi		;31a3   ; copia un byte
	ldi		;31a5   ; copia un byte
	ret			;31a7   ; fin de una_fila_del_asfalto

; ----------------------------------------------------------------------
; DATOS suelto_31A8: Suelto 31A8
;   0x31a8..0x31a9  (1 bytes)
DATA_suelto_31A8:
	defb 000h	; 31a8

; ======================================================================
; CODIGO 0x31a9..0x3202  (89 bytes)
; ======================================================================


acaba_la_etapa:		; Clasificacion, general y resultado
	call prepara_la_clasificacion		;31a9   ; prepara la clasificacion
	call lineas_de_la_etapa		;31ac   ; lineas de la etapa
	call suma_a_la_general		;31af   ; suma a la general
	jp pantalla_del_resultado		;31b2   ; entrenando, repetir o dejarlo
lineas_de_la_etapa:		; Lineas de la etapa
	xor a			;31b5   ; A a cero, para el puesto que se escribe
	ld (0341ch),a		;31b6   ; guarda el puesto que se escribe
	ld b,006h		;31b9   ; 6 vueltas
	ld a,(0341fh)		;31bb   ; si has quedado fuera
	and a			;31be   ; es cero? (si has quedado fuera)
	jr z,una_linea_mas_si_no_entras		;31bf   ; si: si vas mas atras del sexto, sales aparte
	inc b			;31c1   ; 6 vueltas + 1
una_linea_mas_si_no_entras:		; Si vas mas atras del sexto, sales aparte
	ld hl,034b5h		;31c2
	ld (03202h),hl		;31c5   ; guarda la linea que se rellena
una_linea_de_la_etapa:		; Una linea de la etapa
	push bc			;31c8   ; guarda BC: el bucle lo gasta
	ld a,(0341ch)		;31c9   ; el puesto que se escribe
	ld l,a			;31cc   ; el puesto que se escribe, a L
	ld h,000h		;31cd   ; H a cero, para multiplicar solo L
	add hl,hl			;31cf   ; x 8: el puesto que se escribe
	add hl,hl			;31d0   ; x 8: el puesto que se escribe
	add hl,hl			;31d1   ; x 8: el puesto que se escribe
	push hl			;31d2   ; guarda HL: el bucle lo gasta
	ld bc,03458h		;31d3
	add hl,bc			;31d6   ; HL + siete de ocho letras
	ld de,(03202h)		;31d7   ; la linea que se rellena
	ld bc,00008h		;31db   ; 8 bytes
	ldir		;31de   ; copia BC bytes de HL a DE en: la linea que se rellena
	inc de			;31e0   ; DE al byte siguiente de la linea que se rellena
	inc de			;31e1   ; DE al byte siguiente de la linea que se rellena
	inc de			;31e2   ; DE al byte siguiente de la linea que se rellena
	pop hl			;31e3   ; HL otra vez, como en 0x31D2
	ld bc,03420h		;31e4
	add hl,bc			;31e7   ; HL + siete de ocho letras
	ld bc,00005h		;31e8   ; 5 bytes
	ldir		;31eb   ; copia BC bytes de HL a DE en: la linea que se rellena
	ld hl,(03202h)		;31ed   ; la linea que se rellena
	ld bc,0001fh		;31f0   ; 31: para sumarlo
	add hl,bc			;31f3   ; la linea que se rellena + 31: para sumarlo
	ld (03202h),hl		;31f4   ; guarda la linea que se rellena
	ld a,(0341ch)		;31f7   ; el puesto que se escribe
	inc a			;31fa   ; el puesto que se escribe + 1
	ld (0341ch),a		;31fb   ; guarda el puesto que se escribe
	pop bc			;31fe   ; BC otra vez, como en 0x31C8
	djnz una_linea_de_la_etapa		;31ff   ; repite desde 0x31C8, B vueltas: el puesto que se escribe
	ret			;3201   ; fin de una_linea_de_la_etapa

; ----------------------------------------------------------------------
; DATOS linea_que_se_rellena: Linea que se rellena
;   0x3202..0x3204  (2 bytes)
DATA_linea_que_se_rellena:
	defb 0b5h,034h	; 3202

; ======================================================================
; CODIGO 0x3204..0x32bc  (184 bytes)
; ======================================================================


prepara_la_clasificacion:		; Prepara la clasificacion
	call tiempos_de_los_que_no_han_llegado		;3204   ; tiempos de los que no han llegado
	xor a			;3207   ; A a cero, para el puesto que se escribe
	ld (0341ch),a		;3208   ; guarda el puesto que se escribe
	ld (0341dh),a		;320b   ; guarda un dato que nadie lee
	xor a			;320e   ; A a cero, para si ya se ha puesto tu nombre
	ld (0341eh),a		;320f   ; guarda si ya se ha puesto tu nombre
	ld a,(03c0ah)		;3212   ; tu puesto
	and a			;3215   ; es cero? (tu puesto)
	jr nz,ganador_que_no_eres_tu		;3216   ; no: ganador que no eres tu
	call nombre_de_un_clasificado_2		;3218   ; nombre de un clasificado 2
	ld hl,01b55h		;321b
	ld de,03420h		;321e   ; siete de ocho letras
	ld bc,00008h		;3221   ; 8 bytes
	ldir		;3224   ; copia BC bytes de HL a DE en: siete de ocho letras
	ld a,001h		;3226   ; 1, para si ya se ha puesto tu nombre
	ld (0341eh),a		;3228   ; guarda si ya se ha puesto tu nombre
	jr los_cinco_siguientes		;322b   ; los cinco siguientes
ganador_que_no_eres_tu:		; Ganador que no eres tu
	call nombre_de_un_clasificado_2		;322d   ; nombre de un clasificado 2
	ld hl,04a38h		;3230   ; los tiempos de llegada
	ld de,03420h		;3233   ; siete de ocho letras
	ld bc,00008h		;3236   ; 8 bytes
	ldir		;3239   ; copia los tiempos de llegada en: siete de ocho letras
los_cinco_siguientes:		; Los cinco siguientes
	ld a,(0341ch)		;323b   ; el puesto que se escribe
	inc a			;323e   ; el puesto que se escribe + 1
	ld (0341ch),a		;323f   ; guarda el puesto que se escribe
	ld b,005h		;3242   ; 5 vueltas
un_clasificado:		; Un clasificado
	push bc			;3244   ; guarda BC mientras llama a nombre_de_un_clasificado_2 y tiempo_de_un_clasificado
	call nombre_de_un_clasificado_2		;3245   ; nombre de un clasificado 2
	call tiempo_de_un_clasificado		;3248   ; el primero, su tiempo
	ld a,(0341ch)		;324b   ; el puesto que se escribe
	inc a			;324e   ; el puesto que se escribe + 1
	ld (0341ch),a		;324f   ; guarda el puesto que se escribe
	pop bc			;3252   ; BC otra vez: si has quedado fuera
	djnz un_clasificado		;3253   ; repite desde 0x3244, 5 vueltas: nombre de un clasificado 2
	xor a			;3255   ; A a cero, para si has quedado fuera
	ld (0341fh),a		;3256   ; guarda si has quedado fuera
	ld a,(0341eh)		;3259   ; si ya se ha puesto tu nombre
	and a			;325c   ; es cero? (si ya se ha puesto tu nombre)
	jr nz,clasificacion_preparada		;325d   ; no: clasificacion preparada
	ld a,(03c0ah)		;325f   ; tu puesto
	push af			;3262   ; guarda A y banderas mientras llama a nombre_de_un_clasificado_2 y tiempo_de_un_clasificado
	ld a,(0341ch)		;3263   ; el puesto que se escribe
	ld (03c0ah),a		;3266   ; guarda tu puesto
	call nombre_de_un_clasificado_2		;3269   ; nombre de un clasificado 2
	call tiempo_de_un_clasificado		;326c   ; el primero, su tiempo
	pop af			;326f   ; A y banderas otra vez: tu puesto
	ld (03c0ah),a		;3270   ; guarda tu puesto
	sub 006h		;3273   ; A - 6
	ld l,a			;3275
	ld h,000h		;3276   ; H a cero, para multiplicar solo L
	push hl			;3278   ; guarda HL, que saldra en BC
	add hl,hl			;3279   ; x 8: tu puesto
	add hl,hl			;327a   ; x 8: tu puesto
	add hl,hl			;327b   ; HL x 2, y ya esta
	pop bc			;327c   ; BC, con lo que habia en HL
	add hl,bc			;327d   ; HL + BC
	ld bc,03581h		;327e
	add hl,bc			;3281   ; HL + del septimo al decimotercero
	ld de,03565h		;3282   ; texto del ultimo
	ld bc,00008h		;3285   ; 8 bytes
	ldir		;3288   ; copia BC bytes de HL a DE en: texto del ultimo
	ld a,001h		;328a   ; 1, para si has quedado fuera
	ld (0341fh),a		;328c   ; guarda si has quedado fuera
clasificacion_preparada:		; Clasificacion preparada
	ret			;328f   ; las siete lineas estan listas
tiempo_de_un_clasificado:		; El primero, su tiempo; los demas, la diferencia
	ld a,(03c0ah)		;3290   ; tu puesto
	ld c,a			;3293   ; tu puesto, a C
	ld a,(0341ch)		;3294   ; el puesto que se escribe
	cp c			;3297   ; el puesto que se escribe, contra tu puesto
	jr z,tu_tiempo		;3298   ; si: tu tiempo
	jr c,busca_su_tiempo		;329a   ; si: busca su tiempo
	dec a			;329c   ; el puesto que se escribe - 1
busca_su_tiempo:		; Busca su tiempo
	ld l,a			;329d   ; el puesto que se escribe, a L
	ld h,000h		;329e   ; H a cero, para multiplicar solo L
	add hl,hl			;32a0   ; HL x 2, y quedan 2
	add hl,hl			;32a1   ; HL x 2, y quedan 1
	add hl,hl			;32a2   ; HL x 2, y ya esta
	ex de,hl			;32a3   ; HL pasa a DE, y al reves
	ld iy,04a38h		;32a4   ; los tiempos de llegada
	add iy,de		;32a8   ; IY + DE
	ld l,(iy+006h)		;32aa
	ld h,(iy+007h)		;32ad
	jr $+43		;32b0   ; pon la diferencia
tu_tiempo:		; Tu tiempo
	ld a,001h		;32b2   ; 1, para si ya se ha puesto tu nombre
	ld (0341eh),a		;32b4   ; guarda si ya se ha puesto tu nombre
	ld hl,(01b5bh)		;32b7
	jr $+33		;32ba   ; pon la diferencia

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_32BC: Trozo sin usar 32BC
;   0x32bc..0x32db  (31 bytes)
DATA_trozo_sin_usar_32BC:
	defb 03ah,01ch,034h,06fh,026h,000h,029h,029h,029h,0ebh,0fdh,021h,018h,034h,0fdh,019h	; 32bc  :.4o&.)))..!.4..
	defb 0fdh,06eh,006h,0fdh,066h,007h,0cdh,044h,014h,0e6h,003h,05fh,016h,000h,019h	; 32cc  .n..f..D..._...

; ======================================================================
; CODIGO 0x32db..0x3326  (75 bytes)
; ======================================================================


pon_la_diferencia:		; Pon la diferencia
	ld de,(03426h)		;32db   ; tiempos y nombres de la clasificacion
	ld (03334h),hl		;32df
	ld (0332ch),hl		;32e2
	and a			;32e5   ; quita el acarreo antes de restar
	sbc hl,de		;32e6   ; HL - tiempos y nombres de la clasificacion
	jr z,mismo_tiempo		;32e8   ; si: mismo tiempo
	ld a,l			;32ea
	call numero_en_cifras		;32eb   ; A, en centenas, decenas y unidades
	ld a,e			;32ee
	and a			;32ef   ; mira si A es cero
	jr nz,decenas_de_la_diferencia		;32f0   ; no: decenas de la diferencia
	ld a,0f0h		;32f2
decenas_de_la_diferencia:		; Decenas de la diferencia
	add a,030h		;32f4   ; A + 0x30
	ld (03330h),a		;32f6
	ld a,b			;32f9
	and a			;32fa   ; mira si A es cero
	jr nz,unidades_de_la_diferencia		;32fb   ; no: unidades de la diferencia
	ld a,0f0h		;32fd
unidades_de_la_diferencia:		; Unidades de la diferencia
	add a,030h		;32ff   ; A + 0x30
	ld (03331h),a		;3301
	ld a,c			;3304
	add a,030h		;3305   ; A + 0x30
	ld (03332h),a		;3307
	ld de,0332eh		;330a
	jr nombre_de_un_clasificado		;330d   ; nombre de un clasificado
mismo_tiempo:		; Mismo tiempo
	ld de,03326h		;330f   ; tiempo en letras
nombre_de_un_clasificado:		; Nombre de un clasificado
	ld a,(0341ch)		;3312   ; el puesto que se escribe
	ld l,a			;3315   ; el puesto que se escribe, a L
	ld h,000h		;3316   ; H a cero, para multiplicar solo L
	add hl,hl			;3318   ; x 8: el puesto que se escribe
	add hl,hl			;3319   ; x 8: el puesto que se escribe
	add hl,hl			;331a   ; x 8: el puesto que se escribe
	ld bc,03420h		;331b
	add hl,bc			;331e   ; HL + siete de ocho letras
	ex de,hl			;331f   ; HL pasa a DE, y al reves
	ld bc,00008h		;3320   ; 8 bytes
	ldir		;3323   ; copia BC bytes de HL a DE
	ret			;3325   ; fin de nombre_de_un_clasificado

; ----------------------------------------------------------------------
; DATOS tiempo_en_letras: Tiempo en letras
;   0x3326..0x3336  (16 bytes)
DATA_tiempo_en_letras:
	defb 020h,04dh,020h,054h,020h,0ffh,000h,000h,020h,041h,020h,033h,030h,0ffh,000h,000h	; 3326   M T ... A 30...

; ======================================================================
; CODIGO 0x3336..0x341c  (230 bytes)
; ======================================================================


nombre_de_un_clasificado_2:		; Nombre de un clasificado 2
	ld a,(0341ch)		;3336   ; el puesto que se escribe
	ld l,a			;3339   ; el puesto que se escribe, a L
	ld h,000h		;333a   ; H a cero, para multiplicar solo L
	add hl,hl			;333c   ; x 8: el puesto que se escribe
	add hl,hl			;333d   ; x 8: el puesto que se escribe
	add hl,hl			;333e   ; x 8: el puesto que se escribe
	ld de,03458h		;333f   ; siete de ocho letras
	add hl,de			;3342   ; HL + siete de ocho letras
	ex de,hl			;3343   ; HL pasa a DE: siete de ocho letras
	ld hl,01061h		;3344   ; tu nombre
	ld a,(03c0ah)		;3347   ; tu puesto
	ld c,a			;334a   ; tu puesto, a C
	ld a,(0341ch)		;334b   ; el puesto que se escribe
	cp c			;334e   ; el puesto que se escribe, contra tu puesto
	jr z,copia_el_nombre		;334f   ; si: copia el nombre
	jr c,nombre_de_un_rival_2		;3351   ; si: nombre de un rival 2
	dec a			;3353   ; el puesto que se escribe - 1
nombre_de_un_rival_2:		; Nombre de un rival 2
	ld l,a			;3354   ; el puesto que se escribe, a L
	ld h,000h		;3355   ; H a cero, para multiplicar solo L
	add hl,hl			;3357   ; HL x 2, y quedan 2
	add hl,hl			;3358   ; HL x 2, y quedan 1
	add hl,hl			;3359   ; HL x 2, y ya esta
	ld bc,01021h		;335a   ; los nombres
	add hl,bc			;335d   ; HL + los nombres
copia_el_nombre:		; Copia el nombre
	ld bc,00008h		;335e   ; 8 bytes
	ldir		;3361   ; copia BC bytes de HL a DE
	ret			;3363   ; fin de copia_el_nombre
tiempos_de_los_que_no_han_llegado:		; Tiempos de los que no han llegado
	ld a,(03c0ah)		;3364   ; tu puesto
	cp 008h		;3367   ; tu puesto: 8?
	jr c,mira_si_has_ganado		;3369   ; si: mira si has ganado
	ret			;336b   ; fin de tiempos_de_los_que_no_han_llegado
mira_si_has_ganado:		; Mira si has ganado
	and a			;336c   ; mira si A es cero
	jr nz,desde_tu_puesto		;336d   ; no: desde tu puesto
	ld hl,01b55h		;336f
	ld de,04a30h		;3372   ; tu tiempo de llegada
	ld bc,00008h		;3375   ; 8 bytes
	ldir		;3378   ; copia BC bytes de HL a DE en: tu tiempo de llegada
desde_tu_puesto:		; Desde tu puesto
	ld c,a			;337a
	ld a,008h		;337b   ; 8 menos C
	sub c			;337d   ; 8 menos C - C
	ld b,a			;337e
	ld l,c			;337f
	ld h,000h		;3380   ; H a cero, para multiplicar solo L
	add hl,hl			;3382   ; HL x 2, y ya esta
	push hl			;3383   ; guarda HL, que saldra en DE
	add hl,hl			;3384   ; HL x 2, y quedan 1
	add hl,hl			;3385   ; HL x 2, y ya esta
	ex de,hl			;3386   ; HL pasa a DE, y al reves
	ld ix,04a38h		;3387   ; los tiempos de llegada
	add ix,de		;338b   ; IX + DE
	ex de,hl			;338d   ; HL pasa a DE: los tiempos de llegada
	add hl,hl			;338e   ; x 2: los tiempos de llegada
	pop de			;338f   ; DE, con lo que habia en HL
	and a			;3390   ; quita el acarreo antes de restar
	sbc hl,de		;3391   ; HL - DE
	ex de,hl			;3393   ; HL pasa a DE, y al reves
	ld iy,04ad8h		;3394   ; los rivales
	add iy,de		;3398   ; IY + DE
	ld c,000h		;339a
uno_que_no_ha_llegado:		; Uno que no ha llegado
	push bc			;339c   ; guarda BC: se saca mas adelante, en otra parte
	ld a,c			;339d
	and a			;339e   ; mira si A es cero
	jr nz,unos_segundos_mas		;339f   ; no: unos segundos mas
	ld l,(iy+000h)		;33a1
	ld h,(iy+001h)		;33a4
	ld de,00400h		;33a7   ; 1024: para restarlo
	and a			;33aa   ; quita el acarreo antes de restar
	sbc hl,de		;33ab   ; HL - 1024: para restarlo
	sra h		;33ad   ; H: entre 2, con signo
	rr l		;33af   ; L: a la derecha, con el acarreo
	sra h		;33b1   ; H: entre 2, con signo
	rr l		;33b3   ; L: a la derecha, con el acarreo
	sra h		;33b5   ; H: entre 2, con signo
	rr l		;33b7   ; L: a la derecha, con el acarreo
	sra h		;33b9   ; H: entre 2, con signo
	rr l		;33bb   ; L: a la derecha, con el acarreo
	ld a,l			;33bd
	bit 7,a		;33be   ; bit 7 de A?
	jr z,suma_segundos		;33c0   ; no: suma segundos
	ld a,000h		;33c2
	jr suma_segundos		;33c4   ; suma segundos
unos_segundos_mas:		; Unos segundos mas
	call al_azar		;33c6   ; con el registro R
	and 003h		;33c9   ; A: solo los bits de 3
	inc a			;33cb
suma_segundos:		; Suma segundos
	ld e,a			;33cc
	ld d,000h		;33cd   ; D a cero: solo cuenta E
	ld l,(ix-002h)		;33cf
	ld h,(ix-001h)		;33d2
	add hl,de			;33d5   ; HL + DE
	ld (ix+006h),l		;33d6
	ld (ix+007h),h		;33d9
	call segundos_a_minutos		;33dc   ; segundos a minutos
	ld (ix+000h),d		;33df
	ld (ix+001h),e		;33e2
	ld (ix+002h),03ah		;33e5
	ld (ix+003h),b		;33e9
	ld (ix+004h),c		;33ec
	ld bc,00008h		;33ef   ; 8: para sumarlo
	add ix,bc		;33f2   ; IX, 8 mas: a lo que sigue
	pop bc			;33f4   ; saca BC, que se guardo antes de llegar aqui
	inc c			;33f5
	djnz uno_que_no_ha_llegado		;33f6   ; repite desde 0x339C, B vueltas
	ret			;33f8   ; fin de suma_segundos
segundos_a_minutos:		; Segundos a minutos
	ld bc,0003ch		;33f9   ; 60: para restarlo
	ld e,0ffh		;33fc
quita_minutos:		; Quita minutos
	inc e			;33fe
	and a			;33ff   ; quita el acarreo antes de restar
	sbc hl,bc		;3400   ; HL - BC
	jr nc,quita_minutos		;3402   ; no: quita minutos
	add hl,bc			;3404   ; HL + BC
	ld a,e			;3405
	ld d,02fh		;3406
minutos_en_letras:		; Minutos en letras
	inc d			;3408
	sub 00ah		;3409   ; A - 0x0A
	jr nc,minutos_en_letras		;340b   ; no: minutos en letras
	add a,03ah		;340d   ; A + 0x3A
	ld e,a			;340f
	ld a,l			;3410
	ld b,02fh		;3411
segundos_en_letras:		; Segundos en letras
	inc b			;3413
	sub 00ah		;3414   ; A - 0x0A
	jr nc,segundos_en_letras		;3416   ; no: segundos en letras
	add a,03ah		;3418   ; A + 0x3A
	ld c,a			;341a
	ret			;341b   ; fin de segundos_en_letras

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_clasificacion: Cuentas de la clasificacion
;   0x341c..0x3420  (4 bytes)
DATA_cuentas_de_la_clasificacion:
	defb 000h,000h,000h,000h	; 341c

; ----------------------------------------------------------------------
; DATOS tiempos_de_la_clasificacion: Siete de ocho letras
;   0x3420..0x3426  (6 bytes)
DATA_tiempos_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h	; 3420

; ----------------------------------------------------------------------
; DATOS tiempos_y_nombres_de_la_clasificacion: Tiempos y nombres de la
;   clasificacion
;   0x3426..0x3458  (50 bytes)
DATA_tiempos_y_nombres_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3426  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3436  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3446  ................
	defb 000h,000h	; 3456

; ----------------------------------------------------------------------
; DATOS nombres_de_la_clasificacion: Siete de ocho letras
;   0x3458..0x3490  (56 bytes)
DATA_nombres_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3458  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3468  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3478  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3488  ........

; ----------------------------------------------------------------------
; DATOS textos_de_la_clasificacion: Textos de la clasificacion
;   0x3490..0x3565  (213 bytes)
DATA_textos_de_la_clasificacion:
	defb 006h,002h,044h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 3490  ..DCLASIFICACION
	defb 020h,053h,055h,042h,049h,044h,041h,0a0h,003h,005h,007h,050h,052h,049h,04dh,045h	; 34a0   SUBIDA....PRIME
	defb 052h,04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h	; 34b0  RO:  XXXXXXXX   
	defb 058h,058h,058h,058h,058h,020h,0a0h,003h,007h,006h,053h,045h,047h,055h,04eh,044h	; 34c0  XXXXX ....SEGUND
	defb 04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h	; 34d0  O:  XXXXXXXX   X
	defb 058h,058h,058h,058h,020h,0a0h,003h,009h,005h,054h,045h,052h,043h,045h,052h,04fh	; 34e0  XXXX ....TERCERO
	defb 03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h	; 34f0  :  XXXXXXXX   XX
	defb 058h,058h,058h,020h,0a0h,003h,00bh,004h,043h,055h,041h,052h,054h,04fh,03ah,020h	; 3500  XXX ....CUARTO: 
	defb 020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h	; 3510    XXXXXXXX   XXX
	defb 058h,058h,020h,0a0h,003h,00dh,003h,051h,055h,049h,04eh,054h,04fh,03ah,020h,020h	; 3520  XX ....QUINTO:  
	defb 020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h,058h	; 3530   XXXXXXXX   XXXX
	defb 058h,020h,0a0h,003h,00fh,002h,053h,045h,058h,054h,04fh,03ah,020h,020h,020h,020h	; 3540  X ....SEXTO:    
	defb 058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h,058h,058h,058h,058h	; 3550  XXXXXXXX   XXXXX
	defb 0a0h,0ffh,003h,012h,043h	; 3560

; ----------------------------------------------------------------------
; DATOS texto_del_ultimo: Texto del ultimo
;   0x3565..0x3581  (28 bytes)
DATA_texto_del_ultimo:
	defb 055h,04ch,054h,049h,04dh,04fh,03ah,020h,020h,020h,058h,058h,058h,058h,058h,058h	; 3565  ULTIMO:   XXXXXX
	defb 058h,058h,020h,020h,020h,058h,058h,058h,058h,058h,0a0h,0ffh	; 3575  XX   XXXXX..

; ----------------------------------------------------------------------
; DATOS texto_de_tu_puesto: Del septimo al decimotercero
;   0x3581..0x35c0  (63 bytes)
DATA_texto_de_tu_puesto:
	defb 053h,045h,050h,054h,049h,04dh,04fh,03ah,020h,04fh,043h,054h,041h,056h,04fh,03ah	; 3581  SEPTIMO: OCTAVO:
	defb 020h,020h,04eh,04fh,056h,045h,04eh,04fh,03ah,020h,020h,044h,045h,043h,049h,04dh	; 3591    NOVENO:  DECIM
	defb 04fh,03ah,020h,020h,055h,04eh,044h,045h,043h,049h,04dh,04fh,03ah,044h,055h,04fh	; 35a1  O:  UNDECIMO:DUO
	defb 044h,045h,043h,049h,04dh,04fh,055h,04ch,054h,049h,04dh,04fh,03ah,020h,020h	; 35b1  DECIMOULTIMO:  

; ======================================================================
; CODIGO 0x35c0..0x361a  (90 bytes)
; ======================================================================


suma_a_la_general:		; Suma a la general
	ld hl,0100fh		;35c0
	ld de,0361ah		;35c3   ; los tiempos de la general
	ld bc,00012h		;35c6   ; 18 bytes
	ldir		;35c9   ; copia BC bytes de HL a DE en: los tiempos de la general
	ld ix,01089h		;35cb   ; los puestos en el llano
	ld b,008h		;35cf   ; 8 vueltas
un_corredor_de_la_general:		; Un corredor de la general
	push bc			;35d1   ; guarda BC: hace falta para otra cosa
	ld a,(ix+000h)		;35d2
	and a			;35d5   ; mira si A es cero
	jr z,otro_corredor_de_la_general		;35d6   ; si: otro corredor de la general
	dec a			;35d8
	ld c,a			;35d9
	ld l,a			;35da
	ld h,000h		;35db   ; H a cero, para multiplicar solo L
	add hl,hl			;35dd   ; x 8: mira si A es cero
	add hl,hl			;35de   ; HL x 2, y quedan 1
	add hl,hl			;35df   ; HL x 2, y ya esta
	ld de,04a3eh		;35e0   ; 19006: para sumarlo
	add hl,de			;35e3   ; HL + 19006: para sumarlo
	ld e,(hl)			;35e4   ; E, byte bajo de la direccion leida
	inc hl			;35e5   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;35e6   ; D, byte alto: los tiempos de la general
	ld l,c			;35e7
	ld h,000h		;35e8   ; H a cero, para multiplicar solo L
	add hl,hl			;35ea   ; x 2: D, byte alto: los tiempos de la general
	ld bc,0361ah		;35eb   ; los tiempos de la general
	add hl,bc			;35ee   ; HL + los tiempos de la general
	ld c,(hl)			;35ef   ; C, byte bajo de la direccion leida
	inc hl			;35f0   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;35f1   ; B, byte alto de la direccion leida
	ex de,hl			;35f2   ; HL pasa a DE, y al reves
	add hl,bc			;35f3   ; HL + BC
	ex de,hl			;35f4   ; HL pasa a DE, y al reves
	ld (hl),d			;35f5   ; guarda D en los tiempos de la general
	dec hl			;35f6   ; HL, al byte de antes de los tiempos de la general
	ld (hl),e			;35f7   ; guarda E en los tiempos de la general
otro_corredor_de_la_general:		; Otro corredor de la general
	inc ix		;35f8   ; IX al byte siguiente
	pop bc			;35fa   ; BC otra vez: tu general de antes
	djnz un_corredor_de_la_general		;35fb   ; repite desde 0x35D1, 8 vueltas
	ld hl,(0362ah)		;35fd   ; tu general de antes
	ld de,(01b5bh)		;3600
	add hl,de			;3604   ; tu general de antes + DE
	ld (0362ah),hl		;3605   ; guarda tu general de antes
	ld ix,0361ah		;3608   ; los tiempos de la general
	call pasa_la_general_a_la_lista		;360c   ; pasa la general a la lista
	ld ix,01c55h		;360f   ; la lista del final
	call ordena_nueve		;3613   ; ordena nueve
	call textos_de_los_nueve		;3616   ; textos de los nueve
	ret			;3619   ; fin de otro_corredor_de_la_general

; ----------------------------------------------------------------------
; DATOS general_de_antes: Los tiempos con los que se entro, por si se repite
;   0x361a..0x362c  (18 bytes)
DATA_general_de_antes:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 361a  ................
	defb 000h,000h	; 362a

; ======================================================================
; CODIGO 0x362c..0x36bf  (147 bytes)
; ======================================================================


pasa_la_general_a_la_lista:		; Pasa la general a la lista
	ld iy,01c55h		;362c   ; la lista del final
	ld b,008h		;3630   ; 8 vueltas
	ld c,000h		;3632   ; 0, para quien es
uno_a_la_lista:		; Uno a la lista
	ld l,(ix+000h)		;3634
	ld h,(ix+001h)		;3637
	ld (iy+001h),l		;363a   ; guarda su marca
	ld (iy+002h),h		;363d   ; guarda su marca, byte alto
	ld (iy+000h),c		;3640   ; guarda quien es
	ld (iy+003h),000h		;3643   ; separador, a cero
	inc c			;3647
	ld de,00004h		;3648   ; 4: para sumarlo
	add iy,de		;364b   ; IY, 4 mas: a lo que sigue
	ld de,00002h		;364d   ; 2: para sumarlo
	add ix,de		;3650   ; IX, 2 mas: a lo que sigue
	djnz uno_a_la_lista		;3652   ; repite desde 0x3634, 8 vueltas: su marca
	ld c,050h		;3654   ; 0x50, para quien es
	ld l,(ix+000h)		;3656
	ld h,(ix+001h)		;3659
	ld (iy+001h),l		;365c   ; guarda su marca
	ld (iy+002h),h		;365f   ; guarda su marca, byte alto
	ld (iy+000h),c		;3662   ; guarda quien es
	ld (iy+003h),048h		;3665   ; separador: 0x48
	ld a,009h		;3669   ; 9, para cuantos hay que ordenar
	ld (03ccfh),a		;366b   ; guarda cuantos hay que ordenar
	ret			;366e   ; fin de uno_a_la_lista
textos_de_los_nueve:		; Textos de los nueve
	ld ix,01c55h		;366f   ; la lista del final
	ld iy,036f8h		;3673   ; nueve
	ld b,009h		;3677   ; 9 vueltas
una_linea_de_la_general:		; Una linea de la general
	push bc			;3679   ; guarda BC mientras llama a segundos_a_minutos
	ld hl,01061h		;367a   ; tu nombre
	ld a,(ix+000h)		;367d   ; quien es
	cp 050h		;3680   ; quien es: 0x50?
	jr z,nombre_y_tiempo		;3682   ; si: nombre y tiempo
	ld l,a			;3684   ; quien es, a L
	ld h,000h		;3685   ; H a cero, para multiplicar solo L
	add hl,hl			;3687   ; x 8: quien es
	add hl,hl			;3688   ; x 8: quien es
	add hl,hl			;3689   ; HL x 2, y ya esta
	ld bc,01021h		;368a   ; los nombres
	add hl,bc			;368d   ; HL + los nombres
nombre_y_tiempo:		; Nombre y tiempo
	ex de,hl			;368e   ; HL pasa a DE, y al reves
	push iy		;368f   ; IY pasa a HL
	pop hl			;3691   ; y ya esta en HL
	ld bc,00006h		;3692   ; 6: para sumarlo
	add hl,bc			;3695   ; HL + 6: para sumarlo
	ex de,hl			;3696   ; HL pasa a DE, y al reves
	ld bc,00008h		;3697   ; 8 bytes
	ldir		;369a   ; copia BC bytes de HL a DE
	ld l,(ix+001h)		;369c   ; su marca
	ld h,(ix+002h)		;369f   ; su marca, byte alto
	call segundos_a_minutos		;36a2   ; segundos a minutos
	ld (iy+014h),d		;36a5
	ld (iy+015h),e		;36a8
	ld (iy+01ah),b		;36ab
	ld (iy+01bh),c		;36ae
	ld bc,00004h		;36b1   ; 4: para sumarlo
	add ix,bc		;36b4   ; IX, 4 mas: a lo que sigue
	ld bc,00020h		;36b6   ; 32: para sumarlo
	add iy,bc		;36b9   ; IY, 32 mas: a lo que sigue
	pop bc			;36bb   ; BC otra vez, como en 0x3679
	djnz una_linea_de_la_general		;36bc   ; repite desde 0x3679, 9 vueltas: tu nombre
	ret			;36be   ; fin de nombre_y_tiempo

; ----------------------------------------------------------------------
; DATOS textos_de_la_general: Textos de la general
;   0x36bf..0x36df  (32 bytes)
DATA_textos_de_la_general:
	defb 002h,001h,045h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 36bf  ..ECLASIFICACION
	defb 020h,047h,045h,04eh,045h,052h,041h,04ch,020h,050h,052h,045h,056h,049h,0c1h,0ffh	; 36cf   GENERAL PREVI..

; ----------------------------------------------------------------------
; DATOS titulo_de_la_general: Titulo de la general
;   0x36df..0x36f8  (25 bytes)
DATA_titulo_de_la_general:
	defb 005h,001h,045h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 36df  ..ECLASIFICACION
	defb 020h,020h,047h,045h,04eh,045h,052h,041h,0cch	; 36ef    GENERA.

; ----------------------------------------------------------------------
; DATOS lineas_de_la_general: Nueve
;   0x36f8..0x3819  (289 bytes)
DATA_lineas_de_la_general:
	defb 002h,003h,04fh,031h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 36f8  ..O1  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3708  CON XXMIN XXSEG.
	defb 002h,005h,00fh,032h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3718  ...2  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3728  CON XXMIN XXSEG.
	defb 002h,007h,00eh,033h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3738  ...3  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3748  CON XXMIN XXSEG.
	defb 002h,009h,00eh,034h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3758  ...4  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3768  CON XXMIN XXSEG.
	defb 002h,00bh,00dh,035h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3778  ...5  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3788  CON XXMIN XXSEG.
	defb 002h,00dh,00dh,036h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3798  ...6  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 37a8  CON XXMIN XXSEG.
	defb 002h,00fh,00ch,037h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 37b8  ...7  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 37c8  CON XXMIN XXSEG.
	defb 002h,011h,00ch,038h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 37d8  ...8  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 37e8  CON XXMIN XXSEG.
	defb 002h,013h,00bh,039h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 37f8  ...9  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3808  CON XXMIN XXSEG.
	defb 0ffh	; 3818

; ======================================================================
; CODIGO 0x3819..0x3862  (73 bytes)
; ======================================================================


pantalla_del_resultado:		; Entrenando, repetir o dejarlo; en el Tour, seguir
	ld a,(01001h)		;3819   ; que se corre
	and a			;381c   ; es cero? (que se corre)
	jp z,ensenia_la_etapa		;381d   ; si: ensenia la etapa
	ld e,018h		;3820
	ld d,020h		;3822
	ld c,000h		;3824
	ld b,000h		;3826
	ld l,000h		;3828
	ld h,000h		;382a
	call pinta_un_recuadro		;382c   ; se abre desde el centro
	ld ix,03937h		;382f   ; textos de repetir
	call escribe_los_textos		;3833   ; columna, linea y texto, hasta un 0xFF
	ld e,00bh		;3836
	ld d,018h		;3838
	ld c,004h		;383a
	ld b,004h		;383c
	ld l,010h		;383e
	ld h,000h		;3840
	call pinta_un_recuadro		;3842   ; se abre desde el centro
	ld ix,03862h		;3845   ; texto del entrenamiento
	call escribe_los_textos		;3849   ; columna, linea y texto, hasta un 0xFF
repetir_o_dejarlo:		; Repetir o dejarlo
	ld a,005h		;384c
	call una_fila_del_teclado		;384e   ; la fila A, entera
	and 001h		;3851   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;3853   ; si: presentacion, relojes a cero y a correr
	ld a,004h		;3856
	call una_fila_del_teclado		;3858   ; la fila A, entera
	and 008h		;385b   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;385d   ; si: repone los carteles y los registros, y vuelve al lector
	jr repetir_o_dejarlo		;3860   ; repetir o dejarlo

; ----------------------------------------------------------------------
; DATOS texto_del_entrenamiento: Texto del entrenamiento
;   0x3862..0x387b  (25 bytes)
DATA_texto_del_entrenamiento:
	defb 00eh,008h,057h,04dh,04fh,044h,04fh,0bah,00ah,00ah,044h,045h,04eh,054h,052h,045h	; 3862  ..WMODO...DENTRE
	defb 04eh,041h,04dh,049h,045h,04eh,054h,0cfh,0ffh	; 3872  NAMIENT..

; ======================================================================
; CODIGO 0x387b..0x38eb  (112 bytes)
; ======================================================================


ensenia_la_etapa:		; Ensenia la etapa
	ld hl,002eeh		;387b
	ld (038ebh),hl		;387e   ; guarda lo que se espera
	call textos_de_la_etapa		;3881   ; textos de la etapa
espera_en_la_etapa:		; Espera en la etapa
	halt			;3884
	ld hl,(038ebh)		;3885   ; lo que se espera
	dec hl			;3888   ; HL, al byte de antes de lo que se espera
	ld (038ebh),hl		;3889   ; guarda lo que se espera
	ld a,h			;388c   ; queda algo en HL?
	or l			;388d   ; cero si los dos bytes de HL lo son
	jr z,ensenia_la_general		;388e   ; si: ensenia la general
	ld a,005h		;3890
	call una_fila_del_teclado		;3892   ; la fila A, entera
	and 001h		;3895   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;3897   ; si: presentacion, relojes a cero y a correr
	ld a,(0341fh)		;389a   ; si has quedado fuera
	and a			;389d   ; es cero? (si has quedado fuera)
	jr nz,mira_si_se_pulsa_algo		;389e   ; no: mira si se pulsa algo
	ld a,004h		;38a0
	call una_fila_del_teclado		;38a2   ; la fila A, entera
	and 008h		;38a5   ; A: solo los bits de 8
	jp z,fin_del_tour		;38a7   ; si: el podio, con los tres primeros
mira_si_se_pulsa_algo:		; Mira si se pulsa algo
	call hay_alguna_tecla		;38aa   ; mira las nueve filas
	jr z,espera_en_la_etapa		;38ad   ; si: espera en la etapa
	call espera_que_suelten		;38af   ; todas
ensenia_la_general:		; Ensenia la general
	ld hl,002eeh		;38b2
	ld (038ebh),hl		;38b5   ; guarda lo que se espera
	call textos_de_la_general		;38b8   ; textos de la general
espera_en_la_general:		; Espera en la general
	halt			;38bb
	ld hl,(038ebh)		;38bc   ; lo que se espera
	dec hl			;38bf   ; HL, al byte de antes de lo que se espera
	ld (038ebh),hl		;38c0   ; guarda lo que se espera
	ld a,h			;38c3   ; queda algo en HL?
	or l			;38c4   ; cero si los dos bytes de HL lo son
	jr z,ensenia_la_etapa		;38c5   ; si: ensenia la etapa
	ld a,005h		;38c7
	call una_fila_del_teclado		;38c9   ; la fila A, entera
	and 001h		;38cc   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;38ce   ; si: presentacion, relojes a cero y a correr
	ld a,(0341fh)		;38d1   ; si has quedado fuera
	and a			;38d4   ; es cero? (si has quedado fuera)
	jr nz,mira_si_se_pulsa_algo_2		;38d5   ; no: mira si se pulsa algo 2
	ld a,004h		;38d7
	call una_fila_del_teclado		;38d9   ; la fila A, entera
	and 008h		;38dc   ; A: solo los bits de 8
	jp z,fin_del_tour		;38de   ; si: el podio, con los tres primeros
mira_si_se_pulsa_algo_2:		; Mira si se pulsa algo 2
	call hay_alguna_tecla		;38e1   ; mira las nueve filas
	jr z,espera_en_la_general		;38e4   ; si: espera en la general
	call espera_que_suelten		;38e6   ; todas
	jr ensenia_la_etapa		;38e9   ; ensenia la etapa

; ----------------------------------------------------------------------
; DATOS espera_de_la_pantalla: Espera de la pantalla
;   0x38eb..0x38ed  (2 bytes)
DATA_espera_de_la_pantalla:
	defb 000h,000h	; 38eb

; ======================================================================
; CODIGO 0x38ed..0x3937  (74 bytes)
; ======================================================================


textos_de_la_etapa:		; Textos de la etapa
	ld e,018h		;38ed
	ld d,020h		;38ef
	ld c,000h		;38f1
	ld b,000h		;38f3
	ld l,004h		;38f5
	ld h,000h		;38f7
	call pinta_un_recuadro		;38f9   ; se abre desde el centro
	ld ix,03490h		;38fc   ; textos de la clasificacion
	call escribe_los_textos		;3900   ; columna, linea y texto, hasta un 0xFF
	ld a,(0341fh)		;3903   ; si has quedado fuera
	and a			;3906   ; es cero? (si has quedado fuera)
	jr z,no_has_entrado		;3907   ; si: no has entrado
	ld ix,03562h		;3909
	call escribe_los_textos		;390d   ; columna, linea y texto, hasta un 0xFF
	ld ix,0399bh		;3910
	call escribe_los_textos		;3914   ; columna, linea y texto, hasta un 0xFF
	ret			;3917   ; fin de textos_de_la_etapa
no_has_entrado:		; No has entrado
	ld ix,03969h		;3918
	call escribe_los_textos		;391c   ; columna, linea y texto, hasta un 0xFF
	ret			;391f   ; fin de no_has_entrado
textos_de_la_general:		; Textos de la general
	ld e,015h		;3920
	ld d,020h		;3922
	ld c,000h		;3924
	ld b,000h		;3926
	ld l,008h		;3928
	ld h,000h		;392a
	call pinta_un_recuadro		;392c   ; se abre desde el centro
	ld ix,036dfh		;392f   ; titulo de la general
	call escribe_los_textos		;3933   ; columna, linea y texto, hasta un 0xFF
	ret			;3936   ; fin de textos_de_la_general

; ----------------------------------------------------------------------
; DATOS textos_de_repetir: Textos de repetir
;   0x3937..0x39bb  (132 bytes)
DATA_textos_de_repetir:
	defb 00dh,015h,005h,050h,055h,04ch,053h,041h,0bah,007h,016h,044h,020h,053h,020h,052h	; 3937  ...PULSA...D S R
	defb 045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,007h,017h,042h	; 3947  EPITE LA FAS...B
	defb 020h,04eh,020h,020h,020h,050h,041h,053h,041h,020h,041h,04ch,020h,04dh,045h,04eh	; 3957   N   PASA AL MEN
	defb 0d5h,0ffh,00dh,015h,005h,050h,055h,04ch,053h,041h,0bah,007h,016h,044h,020h,053h	; 3967  .....PULSA...D S
	defb 020h,052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,007h	; 3977   REPITE LA FAS..
	defb 017h,042h,020h,04eh,020h,020h,050h,041h,053h,041h,020h,041h,04ch,020h,046h,049h	; 3987  .B N  PASA AL FI
	defb 04eh,041h,0cch,0ffh,00dh,016h,005h,050h,055h,04ch,053h,041h,0bah,007h,017h,047h	; 3997  NA.....PULSA...G
	defb 053h,020h,050h,041h,052h,041h,020h,043h,04ch,041h,053h,049h,046h,049h,043h,041h	; 39a7  S PARA CLASIFICA
	defb 052h,054h,0c5h,0ffh	; 39b7

; ======================================================================
; CODIGO 0x39bb..0x3a4a  (143 bytes)
; ======================================================================


presentacion_de_la_etapa:		; Alterna los favoritos y como va la general
	ld a,007h		;39bb
	call pantalla_de_un_color		;39bd   ; borra los puntos y pone el color A
	call prepara_la_general_previa		;39c0   ; prepara la general previa
	call nombres_de_los_favoritos		;39c3   ; los tres primeros
	ld ix,03acbh		;39c6   ; textos de la presentacion
	call escribe_los_textos		;39ca   ; columna, linea y texto, hasta un 0xFF
anima_la_presentacion:		; Anima la presentacion
	ld hl,002eeh		;39cd
	ld (038ebh),hl		;39d0   ; guarda lo que se espera
	call recuadros_de_la_presentacion		;39d3   ; recuadros de la presentacion
espera_en_la_presentacion:		; Espera en la presentacion
	halt			;39d6
	ld hl,(038ebh)		;39d7   ; lo que se espera
	dec hl			;39da   ; HL, al byte de antes de lo que se espera
	ld (038ebh),hl		;39db   ; guarda lo que se espera
	ld a,h			;39de   ; queda algo en HL?
	or l			;39df   ; cero si los dos bytes de HL lo son
	jr z,anima_la_presentacion_2		;39e0   ; si: anima la presentacion 2
	ld a,l			;39e2   ; lo que se espera, byte bajo, a A
	and 003h		;39e3   ; lo que se espera, byte bajo: solo los bits de 3
	jr nz,mira_si_se_pulsa_algo_3		;39e5   ; no: mira si se pulsa algo 3
	call los_dos_ciclistas		;39e7   ; los dos ciclistas
mira_si_se_pulsa_algo_3:		; Mira si se pulsa algo 3
	call hay_alguna_tecla		;39ea   ; mira las nueve filas
	jr z,espera_en_la_presentacion		;39ed   ; si: espera en la presentacion
	call espera_que_suelten		;39ef   ; todas
	ret			;39f2   ; fin de mira_si_se_pulsa_algo_3
anima_la_presentacion_2:		; Anima la presentacion 2
	ld hl,001f4h		;39f3
	ld (038ebh),hl		;39f6   ; guarda lo que se espera
	call textos_de_la_general_previa		;39f9   ; textos de la general previa
espera_en_la_presentacion_2:		; Espera en la presentacion 2
	halt			;39fc
	ld hl,(038ebh)		;39fd   ; lo que se espera
	dec hl			;3a00   ; HL, al byte de antes de lo que se espera
	ld (038ebh),hl		;3a01   ; guarda lo que se espera
	ld a,h			;3a04   ; queda algo en HL?
	or l			;3a05   ; cero si los dos bytes de HL lo son
	jr z,anima_la_presentacion		;3a06   ; si: anima la presentacion
	call hay_alguna_tecla		;3a08   ; mira las nueve filas
	jr z,espera_en_la_presentacion_2		;3a0b   ; si: espera en la presentacion 2
	call espera_que_suelten		;3a0d   ; todas
	ret			;3a10   ; fin de espera_en_la_presentacion_2
recuadros_de_la_presentacion:		; Recuadros de la presentacion
	ld e,015h		;3a11
	ld d,01eh		;3a13
	ld c,001h		;3a15
	ld b,000h		;3a17
	ld l,04fh		;3a19
	ld h,000h		;3a1b
	call pinta_un_recuadro		;3a1d   ; se abre desde el centro
	ld ix,03ae9h		;3a20
	call escribe_los_textos		;3a24   ; columna, linea y texto, hasta un 0xFF
	ld e,007h		;3a27
	ld d,00ah		;3a29
	ld c,011h		;3a2b
	ld b,004h		;3a2d
	ld l,047h		;3a2f
	ld h,000h		;3a31
	call pinta_un_recuadro		;3a33   ; se abre desde el centro
	ld e,006h		;3a36
	ld d,00ah		;3a38
	ld c,004h		;3a3a
	ld b,00dh		;3a3c
	ld l,047h		;3a3e
	ld h,000h		;3a40
	call pinta_un_recuadro		;3a42   ; se abre desde el centro
	xor a			;3a45   ; A a cero, para el paso de los ciclistas
	ld (03a4ah),a		;3a46   ; guarda el paso de los ciclistas
	ret			;3a49   ; fin de recuadros_de_la_presentacion

; ----------------------------------------------------------------------
; DATOS paso_de_los_ciclistas: Paso de los ciclistas
;   0x3a4a..0x3a4b  (1 bytes)
DATA_paso_de_los_ciclistas:
	defb 000h	; 3a4a

; ======================================================================
; CODIGO 0x3a4b..0x3acb  (128 bytes)
; ======================================================================


los_dos_ciclistas:		; Los dos ciclistas
	ld ix,01ed7h		;3a4b
	ld b,028h		;3a4f
	ld c,098h		;3a51
	ld a,(03a4ah)		;3a53   ; el paso de los ciclistas
	and 003h		;3a56   ; el paso de los ciclistas: solo los bits de 3
	call un_ciclista_de_la_presentacion		;3a58   ; un ciclista de la presentacion
	ld b,070h		;3a5b
	ld c,030h		;3a5d
	ld ix,01eafh		;3a5f   ; donde esta cada una y cuantas filas tiene
	ld a,(03a4ah)		;3a63   ; el paso de los ciclistas
	add a,002h		;3a66   ; el paso de los ciclistas + 2
	and 007h		;3a68   ; el paso de los ciclistas: solo los bits de 7
	srl a		;3a6a   ; el paso de los ciclistas: entre 2
	call un_ciclista_de_la_presentacion		;3a6c   ; un ciclista de la presentacion
	ld a,(03a4ah)		;3a6f   ; el paso de los ciclistas
	inc a			;3a72   ; el paso de los ciclistas + 1
	and 007h		;3a73   ; el paso de los ciclistas: solo los bits de 7
	ld (03a4ah),a		;3a75   ; guarda el paso de los ciclistas
	ret			;3a78   ; fin de los_dos_ciclistas
un_ciclista_de_la_presentacion:		; Un ciclista de la presentacion
	push bc			;3a79   ; guarda BC: hace falta para otra cosa (ocho bytes por pedalada: dos mitades)
	add a,a			;3a7a   ; ocho bytes por pedalada: dos mitades
	add a,a			;3a7b   ; ocho bytes por pedalada: dos mitades
	add a,a			;3a7c   ; ocho bytes por pedalada: dos mitades
	ld c,a			;3a7d
	ld b,000h		;3a7e
	add ix,bc		;3a80   ; IX + BC
	ld l,(ix+000h)		;3a82
	ld h,(ix+001h)		;3a85
	ld d,(ix+002h)		;3a88
	pop bc			;3a8b   ; BC otra vez: dibujo con mascara
	push bc			;3a8c   ; guarda BC mientras llama a dibujo_con_mascara
	ld e,004h		;3a8d
	push de			;3a8f   ; guarda DE mientras llama a dibujo_con_mascara
	call dibujo_con_mascara		;3a90   ; dibujo con mascara
	pop de			;3a93   ; DE otra vez, como en 0x3A8F
	pop bc			;3a94   ; BC otra vez: dibujo con mascara
	ld a,c			;3a95
	add a,020h		;3a96   ; A + 0x20
	ld c,a			;3a98
	call dibujo_con_mascara		;3a99   ; dibujo con mascara
	ret			;3a9c   ; fin de un_ciclista_de_la_presentacion
nombres_de_los_favoritos:		; Los tres primeros
	ld a,(01089h)		;3a9d   ; los puestos en el llano
	ld de,03b0dh		;3aa0   ; favoritos en letras
	call un_favorito		;3aa3   ; un favorito
	ld a,(0108ah)		;3aa6
	ld de,03b18h		;3aa9
	call un_favorito		;3aac   ; un favorito
	ld a,(0108bh)		;3aaf
	ld de,03b23h		;3ab2
un_favorito:		; Un favorito
	dec a			;3ab5
	add a,a			;3ab6   ; ocho letras por nombre
	add a,a			;3ab7   ; ocho letras por nombre
	add a,a			;3ab8   ; ocho letras por nombre
	ld hl,01021h		;3ab9   ; los nombres
	add a,l			;3abc   ; HL + A, sin tocar otros registros: los nombres
	ld l,a			;3abd   ; L, ya sumado
	adc a,h			;3abe   ; el acarreo pasa a H
	sub l			;3abf   ; sin contar L dos veces
	ld h,a			;3ac0   ; H, ya sumado: HL listo
	ld bc,00007h		;3ac1   ; 7 bytes
	ldir		;3ac4   ; copia BC bytes de HL a DE
	ld a,(hl)			;3ac6   ; lee el byte que toca
	add a,080h		;3ac7   ; A + 0x80
	ld (de),a			;3ac9   ; lo guarda donde apunta DE
	ret			;3aca   ; fin de un_favorito

; ----------------------------------------------------------------------
; DATOS textos_de_la_presentacion: Textos de la presentacion
;   0x3acb..0x3b0d  (66 bytes)
DATA_textos_de_la_presentacion:
	defb 003h,017h,047h,043h,055h,041h,04ch,051h,055h,049h,045h,052h,020h,054h,045h,043h	; 3acb  ..GCUALQUIER TEC
	defb 04ch,041h,020h,050h,041h,052h,041h,020h,04ah,055h,047h,041h,0d2h,0ffh,007h,002h	; 3adb  LA PARA JUGA....
	defb 047h,020h,020h,020h,045h,054h,041h,050h,041h,020h,046h,049h,04eh,041h,04ch,020h	; 3aeb  G   ETAPA FINAL 
	defb 020h,0a0h,005h,004h,00fh,046h,041h,056h,04fh,052h,049h,054h,04fh,053h,0bah,007h	; 3afb   ....FAVORITOS..
	defb 006h,017h	; 3b0b

; ----------------------------------------------------------------------
; DATOS favoritos_en_letras: Favoritos en letras
;   0x3b0d..0x3b58  (75 bytes)
DATA_favoritos_en_letras:
	defb 030h,031h,032h,033h,034h,035h,036h,0b7h,007h,008h,017h,030h,031h,032h,033h,034h	; 3b0d  0123456....01234
	defb 035h,036h,0b7h,007h,00ah,017h,030h,031h,032h,033h,034h,035h,036h,0b7h,00fh,00eh	; 3b1d  56....0123456...
	defb 00eh,048h,041h,053h,020h,044h,045h,020h,045h,04eh,054h,052h,041h,0d2h,00fh,010h	; 3b2d  .HAS DE ENTRA...
	defb 00eh,045h,04eh,054h,052h,045h,020h,04ch,04fh,053h,020h,053h,045h,049h,0d3h,00fh	; 3b3d  .ENTRE LOS SEI..
	defb 012h,00eh,050h,052h,049h,04dh,045h,052h,04fh,0d3h,0ffh	; 3b4d  ..PRIMERO..

; ======================================================================
; CODIGO 0x3b58..0x3bda  (130 bytes)
; ======================================================================


textos_de_la_general_previa:		; Textos de la general previa
	ld e,015h		;3b58
	ld d,01eh		;3b5a
	ld c,001h		;3b5c
	ld b,000h		;3b5e
	ld l,008h		;3b60
	ld h,000h		;3b62
	call pinta_un_recuadro		;3b64   ; se abre desde el centro
	ld ix,036bfh		;3b67   ; la lista del parcial
	call escribe_los_textos		;3b6b   ; columna, linea y texto, hasta un 0xFF
	ld ix,036f8h		;3b6e   ; nueve
	call escribe_los_textos		;3b72   ; columna, linea y texto, hasta un 0xFF
	ret			;3b75   ; fin de textos_de_la_general_previa
prepara_la_general_previa:		; Prepara la general previa
	ld ix,0100fh		;3b76
	call pasa_la_general_a_la_lista		;3b7a   ; pasa la general a la lista
	ld ix,01c55h		;3b7d   ; la lista del final
	call ordena_nueve		;3b81   ; ordena nueve
	call textos_de_los_nueve		;3b84   ; textos de los nueve
	ret			;3b87   ; fin de prepara_la_general_previa
nombre_de_un_rival:		; Nombre de un rival
	ld l,a			;3b88
	ld h,000h		;3b89   ; H a cero, para multiplicar solo L
	ld bc,01089h		;3b8b   ; los puestos en el llano
	add hl,bc			;3b8e   ; HL + los puestos en el llano
	ld l,(hl)			;3b8f   ; L, de los puestos en el llano
	ld h,000h		;3b90   ; H a cero, para multiplicar solo L
	dec hl			;3b92   ; HL, al byte de antes
	add hl,hl			;3b93   ; x 8: los puestos en el llano
	add hl,hl			;3b94   ; x 8: los puestos en el llano
	add hl,hl			;3b95   ; HL x 2, y ya esta
	ld bc,01021h		;3b96   ; los nombres
	add hl,bc			;3b99   ; HL + los nombres
	ret			;3b9a   ; fin de nombre_de_un_rival
sale_de_la_etapa:		; Repone los carteles y los registros, y vuelve al lector
	ld de,09482h		;3b9b   ; que bloque va en cada sitio
	ld hl,04653h		;3b9e   ; la copia de los rivales
	ld bc,00008h		;3ba1   ; 8 bytes
	ldir		;3ba4   ; copia la copia de los rivales en: que bloque va en cada sitio
	ld de,09502h		;3ba6
	ld bc,00008h		;3ba9   ; 8 bytes
	ldir		;3bac   ; copia la copia de los rivales
	ld de,09582h		;3bae
	ld bc,00008h		;3bb1   ; 8 bytes
	ldir		;3bb4   ; copia la copia de los rivales
	ld de,09682h		;3bb6
	ld bc,00008h		;3bb9   ; 8 bytes
	ldir		;3bbc   ; copia la copia de los rivales
	call calla_la_musica		;3bbe   ; calla la musica
	ld a,000h		;3bc1
	call color_del_borde_del_spectrum		;3bc3   ; color del borde del spectrum
	xor a			;3bc6   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;3bc7   ; borra los puntos y pone el color A
	di			;3bca   ; sin interrupciones mientras: la pila del lector
	ld sp,(01bd3h)		;3bcb   ; la pila del lector
	pop af			;3bcf   ; saca A y banderas, que se guardo antes de llegar aqui
	ex af,af'			;3bd0   ; guarda A en el otro juego
	pop bc			;3bd1   ; saca BC, que se guardo antes de llegar aqui
	pop de			;3bd2   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;3bd3   ; saca HL, que se guardo antes de llegar aqui
	exx			;3bd4   ; cambia al otro juego de registros
	pop iy		;3bd5   ; saca IY, que se guardo antes de llegar aqui
	pop ix		;3bd7   ; saca IX, que se guardo antes de llegar aqui
	ret			;3bd9   ; fin de sale_de_la_etapa

; ----------------------------------------------------------------------
; DATOS suelto_3BDA: Suelto 3BDA
;   0x3bda..0x3bdd  (3 bytes)
DATA_suelto_3BDA:
	defb 0c3h,006h,012h	; 3bda

; ======================================================================
; CODIGO 0x3bdd..0x3c06  (41 bytes)
; ======================================================================


mira_los_puestos:		; Mira los puestos
	ld a,(03c0ah)		;3bdd   ; tu puesto
	ld (03c09h),a		;3be0   ; guarda tu puesto de antes
	ld a,(03d1fh)		;3be3   ; tu puesto en la general
	ld (03d20h),a		;3be6   ; guarda tu puesto de antes en la general
	ld a,(02644h)		;3be9   ; lo que se espera en la meta
	and a			;3bec   ; es cero? (lo que se espera en la meta)
	jr nz,locutor_y_marcadores		;3bed   ; no: locutor y marcadores
	call lista_de_los_nueve		;3bef   ; lista de los nueve
	ld ix,01c55h		;3bf2   ; la lista del final
	call ordena_nueve		;3bf6   ; ordena nueve
	call ordena_la_general		;3bf9   ; con lo que lleva cada uno de las otras etapas
locutor_y_marcadores:		; Locutor y marcadores
	call busca_tu_puesto		;3bfc   ; busca tu puesto
	call locutor		;3bff   ; el mensaje de abajo
	call pinta_el_marcador		;3c02   ; tu puesto, el lider y las dos diferencias
	ret			;3c05   ; fin de locutor_y_marcadores

; ----------------------------------------------------------------------
; DATOS suelto_3C06: Suelto 3C06
;   0x3c06..0x3c07  (1 bytes)
DATA_suelto_3C06:
	defb 000h	; 3c06

; ----------------------------------------------------------------------
; DATOS puesto_en_letras: Puesto en letras
;   0x3c07..0x3c0a  (3 bytes)
DATA_puesto_en_letras:
	defb 030h,0ffh,0ffh	; 3c07

; ----------------------------------------------------------------------
; DATOS por_donde_te_has_salido: Por donde te has salido
;   0x3c0a..0x3c0b  (1 bytes)
DATA_por_donde_te_has_salido:
	defb 014h	; 3c0a

; ======================================================================
; CODIGO 0x3c0b..0x3c53  (72 bytes)
; ======================================================================


lista_de_los_nueve:		; Lista de los nueve
	ld ix,04ad8h		;3c0b   ; los rivales
	ld iy,01c55h		;3c0f   ; la lista del final
	ld b,008h		;3c13   ; 8 vueltas
	ld c,000h		;3c15
uno_a_la_lista_2:		; Uno a la lista 2
	ld l,(ix+000h)		;3c17
	ld h,(ix+001h)		;3c1a
	ld (iy+001h),l		;3c1d
	ld (iy+002h),h		;3c20
	ld (iy+000h),c		;3c23
	ld (iy+003h),000h		;3c26
	inc c			;3c2a
	ld de,00004h		;3c2b   ; 4: para sumarlo
	add iy,de		;3c2e   ; IY, 4 mas: a lo que sigue
	ld de,00010h		;3c30   ; 16: para sumarlo
	add ix,de		;3c33   ; IX, 16 mas: a lo que sigue
	djnz uno_a_la_lista_2		;3c35   ; repite desde 0x3C17, 8 vueltas
	ld c,050h		;3c37
	ld hl,(029bah)		;3c39   ; lo que falta para la meta
	ld de,0000bh		;3c3c   ; 11: para sumarlo
	add hl,de			;3c3f   ; lo que falta para la meta + 11: para sumarlo
	ld (iy+001h),l		;3c40
	ld (iy+002h),h		;3c43
	ld (iy+000h),c		;3c46
	ld (iy+003h),048h		;3c49
	ld a,009h		;3c4d   ; 9, para cuantos hay que ordenar
	ld (03ccfh),a		;3c4f   ; guarda cuantos hay que ordenar
	ret			;3c52   ; fin de uno_a_la_lista_2

; ----------------------------------------------------------------------
; DATOS lista_del_tramo: Lista del tramo
;   0x3c53..0x3c59  (6 bytes)
DATA_lista_del_tramo:
	defb 055h,01ch,0ddh,02ah,053h,03ch	; 3c53

; ======================================================================
; CODIGO 0x3c59..0x3ccd  (116 bytes)
; ======================================================================


ordena_nueve:		; Ordena nueve
	ld a,009h		;3c59   ; 9, para cuantos hay que ordenar
	ld (03ccfh),a		;3c5b   ; guarda cuantos hay que ordenar
	ld a,(03ccfh)		;3c5e   ; cuantos hay que ordenar
	dec a			;3c61   ; cuantos hay que ordenar - 1
	ld c,a			;3c62   ; cuantos hay que ordenar, a C
	sla c		;3c63   ; cuantos hay que ordenar: x 2
	sla c		;3c65   ; cuantos hay que ordenar: x 2
	ld b,000h		;3c67   ; 0 vueltas
	add ix,bc		;3c69   ; IX + BC
	xor a			;3c6b   ; A a cero, para las pasadas de ordenar
	ld (03ccdh),a		;3c6c   ; guarda las pasadas de ordenar
	ld a,(03ccfh)		;3c6f   ; cuantos hay que ordenar
	ld b,a			;3c72   ; cuantos hay que ordenar, a B
	dec b			;3c73   ; cuantos hay que ordenar - 1
una_pasada_2:		; Una pasada 2
	push bc			;3c74   ; guarda BC mientras llama a cambia_dos
	push ix		;3c75   ; IX pasa a IY
	pop iy		;3c77   ; y ya esta en IY
	ld bc,0fffch		;3c79   ; 4 menos, al sumarlo
	add iy,bc		;3c7c   ; IY, 4 menos: a lo que sigue
	ld a,(03ccdh)		;3c7e   ; las pasadas de ordenar
	inc a			;3c81   ; las pasadas de ordenar + 1
	ld c,a			;3c82   ; las pasadas de ordenar, a C
	ld a,(03ccfh)		;3c83   ; cuantos hay que ordenar
	sub c			;3c86   ; cuantos hay que ordenar - las pasadas de ordenar
	ld b,a			;3c87   ; cuantos hay que ordenar - las pasadas de ordenar, a B
compara_dos_2:		; Compara dos 2
	push bc			;3c88   ; guarda BC mientras llama a cambia_dos
	ld l,(ix+001h)		;3c89
	ld h,(ix+002h)		;3c8c
	ld e,(iy+001h)		;3c8f
	ld d,(iy+002h)		;3c92
	sbc hl,de		;3c95   ; HL - DE
	jr nc,otra_pareja_2		;3c97   ; no: otra pareja 2
	call cambia_dos		;3c99   ; cambia dos
otra_pareja_2:		; Otra pareja 2
	ld a,(03cceh)		;3c9c   ; las parejas miradas
	inc a			;3c9f   ; las parejas miradas + 1
	ld (03cceh),a		;3ca0   ; guarda las parejas miradas
	ld bc,0fffch		;3ca3   ; 4 menos, al sumarlo
	add iy,bc		;3ca6   ; IY, 4 menos: a lo que sigue
	pop bc			;3ca8   ; BC otra vez: las pasadas de ordenar
	djnz compara_dos_2		;3ca9   ; repite desde 0x3C88, B vueltas
	ld a,(03ccdh)		;3cab   ; las pasadas de ordenar
	inc a			;3cae   ; las pasadas de ordenar + 1
	ld (03ccdh),a		;3caf   ; guarda las pasadas de ordenar
	ld bc,0fffch		;3cb2   ; 4 menos, al sumarlo
	add ix,bc		;3cb5   ; IX, 4 menos: a lo que sigue
	pop bc			;3cb7   ; BC otra vez, como en 0x3C74
	djnz una_pasada_2		;3cb8   ; repite desde 0x3C74, B vueltas
	ret			;3cba   ; fin de otra_pareja_2
cambia_dos:		; Cambia dos
	push ix		;3cbb   ; IX pasa a HL
	pop hl			;3cbd   ; y ya esta en HL
	push iy		;3cbe   ; IY pasa a DE
	pop de			;3cc0   ; y ya esta en DE
	ld b,004h		;3cc1   ; 4 vueltas
cambia_un_byte:		; Cambia un byte
	ld c,(hl)			;3cc3
	ld a,(de)			;3cc4   ; lee el byte que toca
	ld (hl),a			;3cc5   ; lo guarda donde apunta HL
	ld a,c			;3cc6
	ld (de),a			;3cc7   ; lo guarda donde apunta DE
	inc hl			;3cc8   ; HL al byte siguiente, para la proxima
	inc de			;3cc9   ; DE al byte siguiente, para la proxima
	djnz cambia_un_byte		;3cca   ; repite desde 0x3CC3, 4 vueltas
	ret			;3ccc   ; fin de cambia_un_byte

; ----------------------------------------------------------------------
; DATOS cuentas_de_ordenar: Cuentas de ordenar
;   0x3ccd..0x3cd9  (12 bytes)
DATA_cuentas_de_ordenar:
	defb 000h,000h,000h,00eh,050h,0cdh,0e5h,03ch,032h,00ah,03ch,0c9h	; 3ccd  ....P..<2.<.

; ======================================================================
; CODIGO 0x3cd9..0x3ce5  (12 bytes)
; ======================================================================


busca_tu_puesto:		; Busca tu puesto
	ld c,050h		;3cd9
	ld hl,01c55h		;3cdb   ; la lista del final
	call busca_un_corredor		;3cde   ; C, cual
	ld (03c0ah),a		;3ce1   ; guarda tu puesto
	ret			;3ce4   ; fin de busca_tu_puesto

; ----------------------------------------------------------------------
; DATOS suelto_3CE5: Suelto 3CE5
;   0x3ce5..0x3ce8  (3 bytes)
DATA_suelto_3CE5:
	defb 02ah,053h,03ch	; 3ce5

; ======================================================================
; CODIGO 0x3ce8..0x3d1f  (55 bytes)
; ======================================================================


busca_un_corredor:		; C, cual; A, su puesto
	ld b,009h		;3ce8   ; 9 vueltas
	ld de,00004h		;3cea   ; 4: para sumarlo
mira_uno:		; Mira uno
	ld a,(hl)			;3ced   ; lee el byte que toca
	cp c			;3cee
	jr z,puesto_encontrado		;3cef   ; si: puesto encontrado
	add hl,de			;3cf1   ; HL + DE
	djnz mira_uno		;3cf2   ; repite desde 0x3CED, 9 vueltas
puesto_encontrado:		; Puesto encontrado
	ld a,009h		;3cf4   ; 9 menos B
	sub b			;3cf6   ; 9 menos B - B
	ret			;3cf7   ; fin de puesto_encontrado
ordena_la_general:		; Con lo que lleva cada uno de las otras etapas
	ld ix,04a88h		;3cf8   ; la general, en vivo
	call ordena_nueve		;3cfc   ; ordena nueve
	ld c,050h		;3cff
	ld hl,04a88h		;3d01   ; la general, en vivo
	call busca_un_corredor		;3d04   ; C, cual
	ld (03d1fh),a		;3d07   ; guarda tu puesto en la general
	inc hl			;3d0a   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;3d0b   ; E, byte bajo: tu tiempo total
	inc hl			;3d0c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;3d0d   ; D, byte alto: tu tiempo total
	ld (03d22h),de		;3d0e   ; guarda tu tiempo total
	ld a,(04a88h)		;3d12   ; la general, en vivo
	ld (03d21h),a		;3d15   ; guarda quien es el lider
	ld hl,(04a89h)		;3d18
	ld (03d24h),hl		;3d1b   ; guarda el tiempo del lider
	ret			;3d1e   ; fin de ordena_la_general

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_3D1F: Trozo sin usar 3D1F
;   0x3d1f..0x3d2a  (11 bytes)
DATA_trozo_sin_usar_3D1F:
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 3d1f  ...........

; ======================================================================
; CODIGO 0x3d2a..0x3d7c  (82 bytes)
; ======================================================================


locutor:		; El mensaje de abajo: manda el mas importante
	call elige_el_mensaje		;3d2a   ; elige el mensaje
	and a			;3d2d   ; es cero? (elige el mensaje)
	jr z,cuenta_del_mensaje		;3d2e   ; si: cuenta del mensaje
	ld b,a			;3d30
	ld a,(03d7eh)		;3d31   ; lo que manda el mensaje
	cp c			;3d34   ; lo que manda el mensaje, contra C
	jr c,cuenta_del_mensaje		;3d35   ; si: cuenta del mensaje
	jr z,cuenta_del_mensaje		;3d37   ; si: cuenta del mensaje
	call no_repite_el_mensaje		;3d39   ; no repite el mensaje
	and a			;3d3c   ; es cero? (no repite el mensaje)
	jr z,cuenta_del_mensaje		;3d3d   ; si: cuenta del mensaje
	ld a,c			;3d3f
	ld (03d7eh),a		;3d40   ; guarda lo que manda el mensaje
	ld a,b			;3d43
	ld (03d7ch),a		;3d44   ; guarda lo que le queda al mensaje
	ld (03d7fh),hl		;3d47   ; guarda el mensaje
	xor a			;3d4a   ; A a cero, para si el mensaje ya esta puesto
	ld (03d7dh),a		;3d4b   ; guarda si el mensaje ya esta puesto
cuenta_del_mensaje:		; Cuenta del mensaje
	ld a,(03d7ch)		;3d4e   ; lo que le queda al mensaje
	sub 001h		;3d51   ; lo que le queda al mensaje - 1
	jr nc,ensenia_el_mensaje		;3d53   ; no: ensenia el mensaje
	ld hl,03f78h		;3d55   ; fila, columna, color y texto
	ld (03d7fh),hl		;3d58   ; guarda el mensaje
	ld a,00ah		;3d5b   ; 0x0A, para lo que manda el mensaje
	ld (03d7eh),a		;3d5d   ; guarda lo que manda el mensaje
	xor a			;3d60   ; A a cero, para si el mensaje ya esta puesto
	ld (03d7dh),a		;3d61   ; guarda si el mensaje ya esta puesto
	ld a,0ffh		;3d64   ; 0xFF, para lo que le queda al mensaje
ensenia_el_mensaje:		; Ensenia el mensaje
	ld (03d7ch),a		;3d66   ; guarda lo que le queda al mensaje
	ld a,(03d7dh)		;3d69   ; si el mensaje ya esta puesto
	and a			;3d6c   ; es cero? (si el mensaje ya esta puesto)
	jr nz,mensaje_ya_puesto		;3d6d   ; no: mensaje ya puesto
	ld de,(03d7fh)		;3d6f   ; el mensaje
	call escribe_el_mensaje		;3d73   ; escribe el mensaje
	ld a,001h		;3d76   ; 1, para si el mensaje ya esta puesto
	ld (03d7dh),a		;3d78   ; guarda si el mensaje ya esta puesto
mensaje_ya_puesto:		; Mensaje ya puesto
	ret			;3d7b   ; sigue el que estaba

; ----------------------------------------------------------------------
; DATOS mensaje_del_locutor: Cuanto le queda, si esta puesto, lo que manda y
;   cual es
;   0x3d7c..0x3d81  (5 bytes)
DATA_mensaje_del_locutor:
	defb 000h,000h,00ah,078h,03fh	; 3d7c

; ======================================================================
; CODIGO 0x3d81..0x3d91  (16 bytes)
; ======================================================================


no_repite_el_mensaje:		; No repite el mensaje
	ex de,hl			;3d81   ; HL pasa a DE, y al reves
	ld hl,(03d91h)		;3d82   ; el mensaje de antes
	and a			;3d85   ; quita el acarreo antes de restar
	sbc hl,de		;3d86   ; el mensaje de antes - DE
	jr z,mensaje_repetido		;3d88   ; si: mensaje repetido
	ex de,hl			;3d8a   ; HL pasa a DE: el mensaje de antes
	ld (03d91h),hl		;3d8b   ; guarda el mensaje de antes
	ret			;3d8e   ; fin de no_repite_el_mensaje
mensaje_repetido:		; Mensaje repetido
	xor a			;3d8f   ; A a cero y Z
	ret			;3d90   ; sale con A a cero y Z de mensaje_repetido

; ----------------------------------------------------------------------
; DATOS mensaje_de_antes: Mensaje de antes
;   0x3d91..0x3d93  (2 bytes)
DATA_mensaje_de_antes:
	defb 000h,000h	; 3d91

; ======================================================================
; CODIGO 0x3d93..0x3ddc  (73 bytes)
; ======================================================================


busca_un_favorito_cerca:		; Busca un favorito cerca
	xor a			;3d93   ; A a cero, para si hay un favorito cerca
	ld (03ddch),a		;3d94   ; guarda si hay un favorito cerca
	sla c		;3d97   ; C: x 2
	sla c		;3d99   ; C: x 2
	ld b,000h		;3d9b   ; 0 vueltas
	ld ix,(03c53h)		;3d9d   ; la lista del tramo
	add ix,bc		;3da1   ; IX + BC
	ld b,e			;3da3
mira_un_puesto:		; Mira un puesto
	ld a,(ix+000h)		;3da4   ; quien es
	cp 050h		;3da7   ; quien es: 0x50?
	jr z,otro_puesto		;3da9   ; si: otro puesto
	ld e,a			;3dab   ; quien es, a E
	ld d,000h		;3dac   ; D a cero: solo cuenta E
	ld hl,01089h		;3dae   ; los puestos en el llano
	add hl,de			;3db1   ; los puestos en el llano + DE
	ld a,(hl)			;3db2   ; lee los puestos en el llano
	and a			;3db3   ; mira si A es cero
	jr nz,favorito_encontrado		;3db4   ; no: favorito encontrado
otro_puesto:		; Otro puesto
	ld de,00004h		;3db6   ; 4: para sumarlo
	add ix,de		;3db9   ; IX, 4 mas: a lo que sigue
	djnz mira_un_puesto		;3dbb   ; repite desde 0x3DA4, 256 vueltas: quien es
	and a			;3dbd   ; sale sin acarreo, y con Z si A es cero
	ret			;3dbe   ; sale con Z si A es cero, y sin acarreo de otro_puesto
favorito_encontrado:		; Favorito encontrado
	ld (03dddh),a		;3dbf   ; guarda quien es
	dec a			;3dc2
	ld l,a			;3dc3
	ld h,000h		;3dc4   ; H a cero, para multiplicar solo L
	add hl,hl			;3dc6   ; x 8: quien es
	add hl,hl			;3dc7   ; x 8: quien es
	add hl,hl			;3dc8   ; x 8: quien es
	ld bc,01021h		;3dc9   ; los nombres
	add hl,bc			;3dcc   ; HL + los nombres
	ld de,03ddeh		;3dcd   ; su nombre
	ld bc,00008h		;3dd0   ; 8 bytes
	ldir		;3dd3   ; copia BC bytes de HL a DE en: su nombre
	ld a,001h		;3dd5   ; 1, para si hay un favorito cerca
	ld (03ddch),a		;3dd7   ; guarda si hay un favorito cerca
	and a			;3dda   ; sale sin acarreo, y con Z si A es cero
	ret			;3ddb   ; sale con Z si A es cero, y sin acarreo de favorito_encontrado

; ----------------------------------------------------------------------
; DATOS conocido_que_esta_cerca: Conocido que esta cerca
;   0x3ddc..0x3de7  (11 bytes)
DATA_conocido_que_esta_cerca:
	defb 000h,000h,030h,031h,032h,033h,034h,035h,036h,037h,0ffh	; 3ddc  ..01234567.

; ======================================================================
; CODIGO 0x3de7..0x3f4b  (356 bytes)
; ======================================================================


elige_el_mensaje:		; Elige el mensaje
	ld a,(02644h)		;3de7   ; lo que se espera en la meta
	and a			;3dea   ; es cero? (lo que se espera en la meta)
	jp nz,mensajes_de_la_meta		;3deb   ; no: mensajes de la meta
	ld a,(03c0ah)		;3dee   ; tu puesto
	ld c,a			;3df1   ; tu puesto, a C
	ld a,(03c09h)		;3df2   ; tu puesto de antes
	ld b,a			;3df5   ; tu puesto de antes, a B
	sub c			;3df6   ; tu puesto de antes - tu puesto
	jr nz,has_cambiado_de_puesto		;3df7   ; no: has cambiado de puesto
	ld c,a			;3df9   ; tu puesto de antes - tu puesto, a C
	push bc			;3dfa   ; guarda BC mientras llama a uno_llega_a_la_meta
	call uno_llega_a_la_meta		;3dfb   ; uno llega a la meta
	pop bc			;3dfe   ; BC otra vez, como en 0x3DFA
	and a			;3dff   ; es cero? (uno llega a la meta)
	jr z,mensaje_al_azar		;3e00   ; si: mensaje al azar
	jr mensaje_elegido		;3e02   ; mensaje elegido
mensaje_al_azar:		; Mensaje al azar
	call al_azar		;3e04   ; con el registro R
	and 007h		;3e07   ; A: solo los bits de 7
	cp 002h		;3e09   ; 2?
	jr c,sin_mensaje		;3e0b   ; si: sin mensaje
	cp 003h		;3e0d   ; 3?
	jr c,dice_como_vas		;3e0f   ; si: dice como vas
	cp 004h		;3e11   ; 4?
	jr c,dice_tu_puesto		;3e13   ; si: dice tu puesto
	cp 005h		;3e15   ; 5?
	jp c,dice_como_va_la_general		;3e17   ; si: dice como va la general
	ld a,(049a6h)		;3e1a   ; el ultimo en llegar
	cp 0ffh		;3e1d   ; es 0xFF? (el ultimo en llegar)
	jp nz,dice_la_diferencia_con_el_primero		;3e1f   ; no: dice la diferencia con el primero
dice_tu_puesto:		; Dice tu puesto
	ld bc,041d8h		;3e22
	call texto_de_tu_puesto		;3e25   ; texto de tu puesto
	ld hl,03f4bh		;3e28   ; puesto elegido
	ld de,040a3h		;3e2b
	ld bc,00008h		;3e2e   ; 8 bytes
	ldir		;3e31   ; copia puesto elegido
	ld hl,04098h		;3e33
	ld a,014h		;3e36
	ld c,009h		;3e38
	ret			;3e3a   ; fin de dice_tu_puesto
dice_como_vas:		; Dice como vas
	call mensaje_de_la_velocidad		;3e3b   ; mensaje de la velocidad
	ret			;3e3e   ; fin de dice_como_vas
sin_mensaje:		; Sin mensaje
	xor a			;3e3f   ; A a cero y Z
mensaje_elegido:		; Mensaje elegido
	ret			;3e40   ; HL, el mensaje; A, lo que dura; C, lo que manda
has_cambiado_de_puesto:		; Has cambiado de puesto
	jr c,mensaje_de_cambio		;3e41   ; si: mensaje de cambio
	ld e,a			;3e43   ; tu puesto de antes - tu puesto, a E
	inc c			;3e44   ; tu puesto + 1
	call busca_un_favorito_cerca		;3e45   ; busca un favorito cerca
	ld a,(03ddch)		;3e48   ; si hay un favorito cerca
	and a			;3e4b   ; es cero? (si hay un favorito cerca)
	jr z,adelantas_a_uno		;3e4c   ; si: adelantas a uno
	ld hl,03ddeh		;3e4e   ; su nombre
	ld de,0406bh		;3e51
	ld bc,00008h		;3e54   ; 8 bytes
	ldir		;3e57   ; copia su nombre
	ld hl,04058h		;3e59
	ld a,014h		;3e5c
	ld c,001h		;3e5e
	ret			;3e60   ; fin de has_cambiado_de_puesto
adelantas_a_uno:		; Adelantas a uno
	ld a,(03d7ch)		;3e61   ; lo que le queda al mensaje
	and a			;3e64   ; es cero? (lo que le queda al mensaje)
	jr nz,te_adelantan		;3e65   ; no: te adelantan
	xor a			;3e67   ; A a cero y Z
	ret			;3e68   ; sale con A a cero y Z de adelantas_a_uno
te_adelantan:		; Te adelantan
	ld hl,04018h		;3e69
	ld a,00fh		;3e6c
	ld c,003h		;3e6e
	ret			;3e70   ; fin de te_adelantan
mensaje_de_cambio:		; Mensaje de cambio
	neg		;3e71   ; tu puesto de antes - tu puesto, con el signo cambiado
	ld e,a			;3e73   ; tu puesto de antes - tu puesto, a E
	ld c,b			;3e74   ; tu puesto de antes, a C
	call busca_un_favorito_cerca		;3e75   ; busca un favorito cerca
	ld a,(03ddch)		;3e78   ; si hay un favorito cerca
	and a			;3e7b   ; es cero? (si hay un favorito cerca)
	jr z,sin_conocidos		;3e7c   ; si: sin conocidos
	ld hl,03ddeh		;3e7e   ; su nombre
	ld de,0408bh		;3e81
	ld bc,00008h		;3e84   ; 8 bytes
	ldir		;3e87   ; copia su nombre
	ld hl,04078h		;3e89
	ld a,014h		;3e8c
	ld c,002h		;3e8e
	ret			;3e90   ; fin de mensaje_de_cambio
sin_conocidos:		; Sin conocidos
	ld a,(03d7ch)		;3e91   ; lo que le queda al mensaje
	and a			;3e94   ; es cero? (lo que le queda al mensaje)
	jr nz,sin_mensaje_2		;3e95   ; no: sin mensaje 2
	xor a			;3e97   ; A a cero y Z
	ret			;3e98   ; sale con A a cero y Z de sin_conocidos
sin_mensaje_2:		; Sin mensaje 2
	ld hl,04038h		;3e99
	ld a,00fh		;3e9c
	ld c,004h		;3e9e
	ret			;3ea0   ; fin de sin_mensaje_2
dice_la_diferencia_con_el_primero:		; Dice la diferencia con el primero
	ld hl,(01b51h)		;3ea1   ; tus segundos
	ld de,(049a7h)		;3ea4   ; su tiempo
	and a			;3ea8   ; quita el acarreo antes de restar
	sbc hl,de		;3ea9   ; tus segundos - su tiempo
	call segundos_a_minutos		;3eab   ; segundos a minutos
	ld hl,040f0h		;3eae
	ld (hl),d			;3eb1
	inc hl			;3eb2   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;3eb3
	inc hl			;3eb4   ; HL al byte siguiente, para la proxima
	inc hl			;3eb5   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;3eb6
	inc hl			;3eb7   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;3eb8
	ld hl,040d8h		;3eb9
	ld a,019h		;3ebc
	ld c,009h		;3ebe
	ret			;3ec0   ; fin de dice_la_diferencia_con_el_primero
mensajes_de_la_meta:		; Mensajes de la meta
	ld a,(03d1fh)		;3ec1   ; tu puesto en la general
	and a			;3ec4   ; es cero? (tu puesto en la general)
	jr z,mensaje_de_la_general		;3ec5   ; si: mensaje de la general
	ld a,(03c0ah)		;3ec7   ; tu puesto
	and a			;3eca   ; es cero? (tu puesto)
	jr z,has_ganado		;3ecb   ; si: has ganado
	ld bc,041d8h		;3ecd
	call texto_de_tu_puesto		;3ed0   ; texto de tu puesto
	ld hl,03f4bh		;3ed3   ; puesto elegido
	ld de,0410dh		;3ed6
	ld bc,00007h		;3ed9   ; 7 bytes
	ldir		;3edc   ; copia puesto elegido
	ld hl,040f8h		;3ede
	ld a,019h		;3ee1
	ld c,001h		;3ee3
	ret			;3ee5   ; fin de mensajes_de_la_meta
has_ganado:		; Has ganado
	ld hl,04118h		;3ee6
	ld a,019h		;3ee9
	ld c,001h		;3eeb
	ret			;3eed   ; fin de has_ganado
mensaje_de_la_general:		; Mensaje de la general
	ld hl,04138h		;3eee
	ld a,019h		;3ef1
	ld c,001h		;3ef3
	ret			;3ef5   ; fin de mensaje_de_la_general
dice_como_va_la_general:		; Dice como va la general
	ld a,(03d1fh)		;3ef6   ; tu puesto en la general
	and a			;3ef9   ; es cero? (tu puesto en la general)
	jr nz,si_vas_el_ultimo		;3efa   ; no: si vas el ultimo
	call al_azar		;3efc   ; con el registro R
	and 001h		;3eff   ; A: solo los bits de 1
	jr z,segundo_de_la_general		;3f01   ; si: segundo de la general
	ld hl,04178h		;3f03
	ld a,019h		;3f06
	ld c,009h		;3f08
	ret			;3f0a   ; fin de dice_como_va_la_general
segundo_de_la_general:		; Segundo de la general
	ld hl,04198h		;3f0b
	ld a,019h		;3f0e
	ld c,009h		;3f10
	ret			;3f12   ; fin de segundo_de_la_general
si_vas_el_ultimo:		; Si vas el ultimo
	cp 008h		;3f13   ; 8?
	jr nz,si_vas_por_medio		;3f15   ; no: si vas por medio
	ld hl,041b8h		;3f17
	ld a,019h		;3f1a
	ld c,009h		;3f1c
	ret			;3f1e   ; fin de si_vas_el_ultimo
si_vas_por_medio:		; Si vas por medio
	ld bc,041d8h		;3f1f
	call texto_de_tu_puesto		;3f22   ; texto de tu puesto
	ld hl,03f4bh		;3f25   ; puesto elegido
	ld de,04166h		;3f28
	ld bc,00007h		;3f2b   ; 7 bytes
	ldir		;3f2e   ; copia puesto elegido
	ld hl,04158h		;3f30
	ld a,019h		;3f33
	ld c,009h		;3f35
	ret			;3f37   ; fin de si_vas_por_medio
texto_de_tu_puesto:		; Texto de tu puesto
	ld a,(03c0ah)		;3f38   ; tu puesto
texto_de_un_puesto:		; Texto de un puesto
	ld l,a			;3f3b
	ld h,000h		;3f3c   ; H a cero, para multiplicar solo L
	add hl,hl			;3f3e   ; HL x 2, y quedan 2
	add hl,hl			;3f3f   ; HL x 2, y quedan 1
	add hl,hl			;3f40   ; HL x 2, y ya esta
	add hl,bc			;3f41   ; HL + BC
	ld de,03f4bh		;3f42   ; puesto elegido
	ld bc,00008h		;3f45   ; 8 bytes
	ldir		;3f48   ; copia BC bytes de HL a DE en: puesto elegido
	ret			;3f4a   ; fin de texto_de_un_puesto

; ----------------------------------------------------------------------
; DATOS puesto_elegido: Puesto elegido
;   0x3f4b..0x3f53  (8 bytes)
DATA_puesto_elegido:
	defb 050h,052h,049h,04dh,045h,052h,04fh,020h	; 3f4b  PRIMERO 

; ======================================================================
; CODIGO 0x3f53..0x3f78  (37 bytes)
; ======================================================================


mensaje_de_la_velocidad:		; Mensaje de la velocidad
	ld a,(01df7h)		;3f53   ; la velocidad
	ld hl,03f98h		;3f56
	and a			;3f59   ; es cero? (la velocidad)
	jr z,mensaje_de_poca_prisa		;3f5a   ; si: mensaje de poca prisa
	ld hl,03ff8h		;3f5c
	cp 068h		;3f5f   ; 0x68?
	jr nc,mensaje_de_poca_prisa		;3f61   ; no: mensaje de poca prisa
	ld hl,03fd8h		;3f63
	cp 058h		;3f66   ; 0x58?
	jr nc,mensaje_de_poca_prisa		;3f68   ; no: mensaje de poca prisa
	ld hl,03fb8h		;3f6a
	cp 040h		;3f6d   ; 0x40?
	jr nc,velocidad_normal		;3f6f   ; no: velocidad normal
mensaje_de_poca_prisa:		; Mensaje de poca prisa
	ld a,014h		;3f71
	ld c,009h		;3f73
	ret			;3f75   ; fin de mensaje_de_poca_prisa
velocidad_normal:		; Velocidad normal
	xor a			;3f76   ; A a cero y Z
	ret			;3f77   ; sale con A a cero y Z de velocidad_normal

; ----------------------------------------------------------------------
; DATOS mensajes_del_locutor: Fila, columna, color y texto
;   0x3f78..0x4000  (136 bytes)
DATA_mensajes_del_locutor:
	defb 002h,017h,047h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 3f78  ..G             
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0ffh	; 3f88                 .
	defb 002h,017h,047h,020h,020h,020h,020h,020h,020h,041h,052h,052h,041h,04eh,043h,041h	; 3f98  ..G      ARRANCA
	defb 020h,04dh,055h,043h,048h,041h,043h,048h,04fh,020h,020h,020h,020h,020h,020h,0ffh	; 3fa8   MUCHACHO      .
	defb 002h,017h,047h,020h,020h,020h,020h,020h,020h,020h,020h,056h,041h,053h,020h,04dh	; 3fb8  ..G        VAS M
	defb 055h,059h,020h,04ch,045h,04eh,054h,04fh,020h,020h,020h,020h,020h,020h,020h,0ffh	; 3fc8  UY LENTO       .
	defb 002h,017h,047h,020h,020h,020h,020h,020h,055h,04eh,041h,020h,042h,055h,045h,04eh	; 3fd8  ..G     UNA BUEN
	defb 041h,020h,056h,045h,04ch,04fh,043h,049h,044h,041h,044h,020h,020h,020h,020h,0ffh	; 3fe8  A VELOCIDAD    .
	defb 002h,017h,047h,020h,020h,020h,055h,04eh	; 3ff8  ..G   UN

; ----------------------------------------------------------------------
; DATOS resto_4000: Resto 4000
;   0x4000..0x41d8  (472 bytes)
DATA_resto_4000:
	defb 041h,020h,056h,045h,04ch,04fh,043h,049h,044h,041h,044h,020h,04dh,041h,047h,04eh	; 4000  A VELOCIDAD MAGN
	defb 049h,046h,049h,043h,041h,020h,020h,0ffh,002h,017h,047h,020h,020h,020h,020h,020h	; 4010  IFICA  ...G     
	defb 020h,041h,056h,041h,04eh,05ah,041h,053h,020h,020h,050h,055h,045h,053h,054h,04fh	; 4020   AVANZAS  PUESTO
	defb 053h,020h,020h,020h,020h,020h,020h,0ffh,002h,017h,047h,020h,020h,020h,020h,020h	; 4030  S      ...G     
	defb 020h,050h,049h,045h,052h,044h,045h,053h,020h,020h,050h,055h,045h,053h,054h,04fh	; 4040   PIERDES  PUESTO
	defb 053h,020h,020h,020h,020h,020h,020h,0ffh,002h,017h,047h,020h,020h,020h,020h,041h	; 4050  S      ...G    A
	defb 044h,045h,04ch,041h,04eh,054h,041h,053h,020h,041h,020h,030h,031h,032h,033h,034h	; 4060  DELANTAS A 01234
	defb 035h,036h,037h,020h,020h,020h,020h,0ffh,002h,017h,047h,020h,020h,020h,020h,054h	; 4070  567    ...G    T
	defb 045h,020h,041h,044h,045h,04ch,041h,04eh,054h,041h,020h,030h,031h,032h,033h,034h	; 4080  E ADELANTA 01234
	defb 035h,036h,037h,020h,020h,020h,020h,0ffh,002h,017h,047h,020h,056h,041h,053h,020h	; 4090  567    ...G VAS 
	defb 045h,04ch,020h,030h,031h,032h,033h,034h,035h,036h,020h,044h,045h,020h,04ch,041h	; 40a0  EL 0123456 DE LA
	defb 020h,045h,054h,041h,050h,041h,020h,0ffh,002h,017h,047h,020h,048h,041h,020h,04ch	; 40b0   ETAPA ...G HA L
	defb 04ch,045h,047h,041h,044h,04fh,020h,030h,031h,032h,033h,034h,035h,036h,037h,020h	; 40c0  LEGADO 01234567 
	defb 030h,031h,032h,033h,034h,035h,036h,0ffh,002h,017h,047h,020h,020h,045h,04ch,020h	; 40d0  0123456...G  EL 
	defb 050h,052h,049h,04dh,045h,052h,04fh,020h,054h,045h,020h,053h,041h,043h,041h,020h	; 40e0  PRIMERO TE SACA 
	defb 058h,058h,03ah,058h,058h,020h,020h,0ffh,002h,017h,047h,020h,020h,020h,048h,041h	; 40f0  XX:XX  ...G   HA
	defb 053h,020h,04ch,04ch,045h,047h,041h,044h,04fh,020h,045h,04ch,020h,030h,031h,032h	; 4100  S LLEGADO EL 012
	defb 033h,034h,035h,036h,020h,020h,020h,0ffh,002h,017h,047h,020h,020h,020h,020h,020h	; 4110  3456   ...G     
	defb 020h,047h,041h,04eh,041h,053h,054h,045h,020h,045h,04ch,020h,053h,050h,052h,049h	; 4120   GANASTE EL SPRI
	defb 04eh,054h,020h,020h,020h,020h,020h,0ffh,002h,017h,047h,020h,020h,045h,052h,045h	; 4130  NT     ...G  ERE
	defb 053h,020h,045h,04ch,020h,047h,041h,04eh,041h,044h,04fh,052h,020h,044h,045h,04ch	; 4140  S EL GANADOR DEL
	defb 020h,054h,04fh,055h,052h,020h,020h,0ffh,002h,017h,047h,041h,048h,04fh,052h,041h	; 4150   TOUR  ...GAHORA
	defb 020h,045h,052h,045h,053h,020h,030h,031h,032h,033h,034h,035h,036h,020h,044h,045h	; 4160   ERES 0123456 DE
	defb 04ch,020h,054h,04fh,055h,052h,020h,0ffh,002h,017h,047h,020h,020h,020h,020h,050h	; 4170  L TOUR ...G    P
	defb 055h,045h,044h,045h,053h,020h,047h,041h,04eh,041h,052h,020h,045h,04ch,020h,054h	; 4180  UEDES GANAR EL T
	defb 04fh,055h,052h,020h,020h,020h,020h,0ffh,002h,017h,047h,020h,020h,045h,052h,045h	; 4190  OUR    ...G  ERE
	defb 053h,020h,045h,04ch,020h,04dh,041h,049h,04ch,04ch,04fh,054h,020h,041h,04dh,041h	; 41a0  S EL MAILLOT AMA
	defb 052h,049h,04ch,04ch,04fh,020h,020h,0ffh,002h,017h,047h,020h,020h,020h,020h,020h	; 41b0  RILLO  ...G     
	defb 04ch,04ch,045h,047h,041h,052h,041h,053h,020h,045h,04ch,020h,055h,04ch,054h,049h	; 41c0  LLEGARAS EL ULTI
	defb 04dh,04fh,020h,020h,020h,020h,020h,0ffh	; 41d0  MO     .

; ----------------------------------------------------------------------
; DATOS puestos_en_letras_o: Primero, segundo...
;   0x41d8..0x4220  (72 bytes)
DATA_puestos_en_letras_o:
	defb 050h,052h,049h,04dh,045h,052h,04fh,020h,053h,045h,047h,055h,04eh,044h,04fh,020h	; 41d8  PRIMERO SEGUNDO 
	defb 054h,045h,052h,043h,045h,052h,04fh,020h,043h,055h,041h,052h,054h,04fh,020h,020h	; 41e8  TERCERO CUARTO  
	defb 051h,055h,049h,04eh,054h,04fh,020h,020h,053h,045h,058h,054h,04fh,020h,020h,020h	; 41f8  QUINTO  SEXTO   
	defb 053h,045h,050h,054h,049h,04dh,04fh,020h,04fh,043h,054h,041h,056h,04fh,020h,020h	; 4208  SEPTIMO OCTAVO  
	defb 055h,04ch,054h,049h,04dh,04fh,020h,020h	; 4218  ULTIMO  

; ======================================================================
; CODIGO 0x4220..0x4306  (230 bytes)
; ======================================================================


uno_llega_a_la_meta:		; Uno llega a la meta
	ld a,(049a4h)		;4220   ; quien ha llegado
	cp 0ffh		;4223   ; es 0xFF? (quien ha llegado)
	jr z,nadie_llega		;4225   ; si: nadie llega
	call nombre_de_un_rival		;4227   ; nombre de un rival
	ld de,040c7h		;422a
	ld bc,00008h		;422d   ; 8 bytes
	ldir		;4230   ; copia BC bytes de HL a DE
	ld a,(049a4h)		;4232   ; quien ha llegado
	ld c,a			;4235   ; quien ha llegado, a C
	ld hl,01c55h		;4236   ; la lista del final
	call busca_un_corredor		;4239   ; C, cual
	ld bc,041d8h		;423c
	call texto_de_un_puesto		;423f   ; texto de un puesto
	ld hl,03f4bh		;4242   ; puesto elegido
	ld de,040d0h		;4245
	ld bc,00007h		;4248   ; 7 bytes
	ldir		;424b   ; copia puesto elegido
	ld hl,040b8h		;424d
	ld a,014h		;4250
	ld c,005h		;4252
	ret			;4254   ; fin de uno_llega_a_la_meta
nadie_llega:		; Nadie llega
	xor a			;4255   ; A a cero y Z
	ret			;4256   ; sale con A a cero y Z de nadie_llega
pinta_el_marcador:		; Tu puesto, el lider y las dos diferencias
	ld a,(03c0ah)		;4257   ; tu puesto
	inc a			;425a   ; tu puesto + 1
	call numero_en_cifras		;425b   ; A, en centenas, decenas y unidades
	push bc			;425e   ; guarda BC mientras llama a escribe_en_grande
	ld a,b			;425f
	and a			;4260   ; mira si A es cero
	jr nz,dos_cifras		;4261   ; no: dos cifras
	ld a,00bh		;4263
dos_cifras:		; Dos cifras
	add a,030h		;4265   ; A + 0x30
	ld ix,03c07h		;4267   ; puesto en letras
	ld (ix+000h),a		;426b
	ld b,090h		;426e
	ld c,078h		;4270
	call escribe_en_grande		;4272   ; cifras de 8 por 16, hasta un 0xFF
	pop bc			;4275   ; BC otra vez: puesto en letras
	ld a,c			;4276
	add a,030h		;4277   ; A + 0x30
	ld ix,03c07h		;4279   ; puesto en letras
	ld (ix+000h),a		;427d
	ld b,090h		;4280
	ld c,080h		;4282
	call escribe_en_grande		;4284   ; cifras de 8 por 16, hasta un 0xFF
	ld a,(0431dh)		;4287   ; el lider que se ve
	ld c,a			;428a   ; el lider que se ve, a C
	ld a,(03d21h)		;428b   ; quien es el lider
	cp c			;428e   ; quien es el lider, contra el lider que se ve
	jr z,tiempo_del_lider		;428f   ; si: tiempo del lider
	ld (0431dh),a		;4291   ; guarda el lider que se ve
	ld hl,01061h		;4294   ; tu nombre
	cp 050h		;4297   ; quien es el lider: 0x50?
	jr z,nombre_del_mejor		;4299   ; si: nombre del mejor
	call nombre_de_un_rival		;429b   ; nombre de un rival
nombre_del_mejor:		; Nombre del mejor
	ld de,04315h		;429e
	ld bc,00006h		;42a1   ; 6 bytes
	ldir		;42a4   ; copia BC bytes de HL a DE
	ld a,(hl)			;42a6   ; lee el byte que toca
	add a,080h		;42a7   ; A + 0x80
	ld (de),a			;42a9   ; lo guarda donde apunta DE
	ld ix,04312h		;42aa
	call escribe_los_textos		;42ae   ; columna, linea y texto, hasta un 0xFF
tiempo_del_lider:		; Tiempo del lider
	ld hl,(03d28h)		;42b1   ; el tiempo del lider que se ve
	ld de,(03d24h)		;42b4   ; el tiempo del lider
	and a			;42b8   ; quita el acarreo antes de restar
	sbc hl,de		;42b9   ; el tiempo del lider que se ve - el tiempo del lider
	jr z,tu_tiempo_total		;42bb   ; si: tu tiempo total
	ex de,hl			;42bd   ; HL pasa a DE: el tiempo del lider que se ve
	ld (03d28h),hl		;42be   ; guarda el tiempo del lider que se ve
	call segundos_a_minutos		;42c1   ; segundos a minutos
	ld ix,04306h		;42c4   ; lider y tiempos en letras
	ld (ix+000h),d		;42c8
	ld (ix+001h),e		;42cb
	ld (ix+003h),b		;42ce
	ld (ix+004h),c		;42d1
	ld b,098h		;42d4
	ld c,0d0h		;42d6
	call escribe_en_grande		;42d8   ; cifras de 8 por 16, hasta un 0xFF
tu_tiempo_total:		; Tu tiempo total
	ld hl,(03d26h)		;42db   ; el tiempo tuyo que se ve
	ld de,(03d22h)		;42de   ; tu tiempo total
	and a			;42e2   ; quita el acarreo antes de restar
	sbc hl,de		;42e3   ; el tiempo tuyo que se ve - tu tiempo total
	jr z,marcador_pintado		;42e5   ; si: marcador pintado
	ex de,hl			;42e7   ; HL pasa a DE: el tiempo tuyo que se ve
	ld (03d26h),hl		;42e8   ; guarda el tiempo tuyo que se ve
	call segundos_a_minutos		;42eb   ; segundos a minutos
	ld ix,04306h		;42ee   ; lider y tiempos en letras
	ld (ix+000h),d		;42f2
	ld (ix+001h),e		;42f5
	ld (ix+003h),b		;42f8
	ld (ix+004h),c		;42fb
	ld b,098h		;42fe
	ld c,098h		;4300
	call escribe_en_grande		;4302   ; cifras de 8 por 16, hasta un 0xFF
marcador_pintado:		; Marcador pintado
	ret			;4305   ; nada ha cambiado: no se repinta

; ----------------------------------------------------------------------
; DATOS lider_y_tiempos_en_letras: Lider y tiempos en letras
;   0x4306..0x431e  (24 bytes)
DATA_lider_y_tiempos_en_letras:
	defb 030h,030h,03ah,030h,030h,0ffh,030h,030h,03ah,030h,030h,0ffh,019h,012h,007h,030h	; 4306  00:00.00:00....0
	defb 031h,032h,033h,034h,035h,0b6h,0ffh,032h	; 4316  12345..2

; ======================================================================
; CODIGO 0x431e..0x4387  (105 bytes)
; ======================================================================


choca_con_otro:		; Te aparta de su linea y te frena
	push de			;431e   ; guarda DE: se saca mas adelante, en otra parte
	ld a,(04387h)		;431f   ; si se ha chocado en esta vuelta
	and a			;4322   ; es cero? (si se ha chocado en esta vuelta)
	jr nz,sin_choque		;4323   ; no: sin choque
	ld a,e			;4325
	cp 059h		;4326   ; 0x59?
	jr c,sin_choque		;4328   ; si: sin choque
	cp 0a4h		;432a   ; 0xA4?
	jr nc,sin_choque		;432c   ; no: sin choque
	ld a,(029b7h)		;432e   ; la linea por la que vas
	ld c,a			;4331   ; la linea por la que vas, a C
	sub d			;4332   ; la linea por la que vas - D
	jr c,choca_por_abajo		;4333   ; si: choca por abajo
	cp 004h		;4335   ; 4?
	jr nc,sin_choque		;4337   ; no: sin choque
	ld b,a			;4339
	ld a,004h		;433a   ; 4 menos B
	sub b			;433c   ; 4 menos B - B
	ld b,a			;433d
	call aparta_hacia_abajo		;433e   ; aparta hacia abajo
	call frena_por_el_choque		;4341   ; pierde un octavo de lo que lleva
	jr sin_choque		;4344   ; sin choque
choca_por_abajo:		; Choca por abajo
	ld a,d			;4346
	sub c			;4347   ; A - la linea por la que vas
	cp 004h		;4348   ; 4?
	jr nc,sin_choque		;434a   ; no: sin choque
	ld b,a			;434c
	ld a,004h		;434d   ; 4 menos B
	sub b			;434f   ; 4 menos B - B
	ld b,a			;4350
	call aparta_hacia_arriba		;4351   ; aparta hacia arriba
	call frena_por_el_choque		;4354   ; pierde un octavo de lo que lleva
sin_choque:		; Sin choque
	pop de			;4357   ; saca DE, que se guardo antes de llegar aqui
	ret			;4358   ; fin de sin_choque
aparta_hacia_arriba:		; Aparta hacia arriba
	ld a,(029b7h)		;4359   ; la linea por la que vas
	sub b			;435c   ; la linea por la que vas - B
	cp 044h		;435d   ; 0x44?
	jr nc,guarda_la_linea_2		;435f   ; no: guarda la linea 2
	ld a,044h		;4361   ; 0x44, para la linea por la que vas
guarda_la_linea_2:		; Guarda la linea 2
	ld (029b7h),a		;4363   ; guarda la linea por la que vas
	ret			;4366   ; fin de guarda_la_linea_2
aparta_hacia_abajo:		; Aparta hacia abajo
	ld a,(029b7h)		;4367   ; la linea por la que vas
	add a,b			;436a   ; la linea por la que vas + B
	cp 088h		;436b   ; 0x88?
	jr c,guarda_la_linea_3		;436d   ; si: guarda la linea 3
	ld a,087h		;436f   ; 0x87, para la linea por la que vas
guarda_la_linea_3:		; Guarda la linea 3
	ld (029b7h),a		;4371   ; guarda la linea por la que vas
	ret			;4374   ; fin de guarda_la_linea_3
frena_por_el_choque:		; Pierde un octavo de lo que lleva
	ld a,(01df7h)		;4375   ; la velocidad
	ld c,a			;4378   ; la velocidad, a C
	srl c		;4379   ; entre 8: la velocidad
	srl c		;437b   ; entre 8: la velocidad
	srl c		;437d   ; entre 8: la velocidad
	inc c			;437f   ; la velocidad + 1
	sub c			;4380   ; la velocidad - la velocidad
	jr c,choque_acabado		;4381   ; si: choque acabado
	ld (01df7h),a		;4383   ; guarda la velocidad
choque_acabado:		; Choque acabado
	ret			;4386   ; sin choque, o ya frenado

; ----------------------------------------------------------------------
; DATOS suelto_4387: Suelto 4387
;   0x4387..0x4388  (1 bytes)
DATA_suelto_4387:
	defb 000h	; 4387

; ======================================================================
; CODIGO 0x4388..0x45aa  (546 bytes)
; ======================================================================


fin_del_tour:		; El podio, con los tres primeros: hay cuatro finales, segun tu puesto
	ld hl,0361ah		;4388   ; los tiempos de la general
	ld de,0100fh		;438b
	ld bc,00012h		;438e   ; 18 bytes
	ldir		;4391   ; copia los tiempos de la general
	ld hl,09482h		;4393   ; que bloque va en cada sitio
	ld de,04653h		;4396   ; la copia de los rivales
	ld bc,00008h		;4399   ; 8 bytes
	ldir		;439c   ; copia que bloque va en cada sitio en: la copia de los rivales
	ld hl,09502h		;439e
	ld bc,00008h		;43a1   ; 8 bytes
	ldir		;43a4   ; copia BC bytes de HL a DE en: la copia de los rivales
	ld hl,09582h		;43a6
	ld bc,00008h		;43a9   ; 8 bytes
	ldir		;43ac   ; copia BC bytes de HL a DE en: la copia de los rivales
	ld hl,09682h		;43ae
	ld bc,00008h		;43b1   ; 8 bytes
	ldir		;43b4   ; copia BC bytes de HL a DE en: la copia de los rivales
	ld hl,00000h		;43b6
	ld (029bah),hl		;43b9   ; guarda lo que falta para la meta
	ld (029bdh),hl		;43bc   ; guarda la fila de la vista
	xor a			;43bf   ; A a cero, y sin acarreo
	ld (029b9h),hl		;43c0   ; guarda la fraccion del sitio
	ld (029bch),hl		;43c3   ; guarda lo que falta, byte alto
	ld de,09482h		;43c6   ; que bloque va en cada sitio
	ld hl,046d3h		;43c9   ; carteles sin poner
	ld bc,00008h		;43cc   ; 8 bytes
	ldir		;43cf   ; copia carteles sin poner en: que bloque va en cada sitio
	ld de,09502h		;43d1
	ld bc,00008h		;43d4   ; 8 bytes
	ldir		;43d7   ; copia carteles sin poner
	ld de,09582h		;43d9
	ld bc,00008h		;43dc   ; 8 bytes
	ldir		;43df   ; copia carteles sin poner
	ld de,09682h		;43e1
	ld bc,00008h		;43e4   ; 8 bytes
	ldir		;43e7   ; copia carteles sin poner
	call textos_del_podio		;43e9   ; textos del podio
	ld a,048h		;43ec
	call pantalla_de_un_color		;43ee   ; borra los puntos y pone el color A
	ld l,047h		;43f1
	ld h,000h		;43f3
	ld e,011h		;43f5
	ld d,020h		;43f7
	ld c,000h		;43f9
	ld b,000h		;43fb
	call pinta_un_recuadro		;43fd   ; se abre desde el centro
	ld ix,04633h		;4400
	call escribe_los_textos		;4404   ; columna, linea y texto, hasta un 0xFF
	ei			;4407   ; vuelven las interrupciones, y con ellas la musica
	call arranca_la_musica		;4408   ; arranca la musica
	ld a,001h		;440b   ; 1, para si se esta en el podio
	ld (01277h),a		;440d   ; guarda si se esta en el podio
	ld a,(03d1fh)		;4410   ; tu puesto en la general
	and a			;4413   ; es cero? (tu puesto en la general)
	jp z,final_del_primero		;4414   ; si: final del primero
	cp 001h		;4417   ; 1?
	jp z,final_del_segundo		;4419   ; si: final del segundo
	cp 002h		;441c   ; 2?
	jp z,final_del_tercero		;441e   ; si: final del tercero
	ld a,044h		;4421
	ld (09686h),a		;4423
	ld a,043h		;4426
	ld (09685h),a		;4428
	ld hl,0a924h		;442b   ; los puntos de la vista
	ld de,0a925h		;442e
	ld bc,0131fh		;4431   ; 4895 bytes
	ld (hl),000h		;4434   ; 0, en los puntos de la vista
	ldir		;4436   ; copia los puntos de la vista
	ld hl,0a521h		;4438   ; los colores de la vista
	ld de,0a522h		;443b
	ld bc,00263h		;443e   ; 611 bytes
	ld (hl),047h		;4441   ; 0x47, en los colores de la vista
	ldir		;4443   ; copia los colores de la vista
	call monta_la_vista		;4445   ; el fondo va a la mitad de velocidad que lo de delante
	call sube_la_vista		;4448   ; puntos, y los colores que hayan cambiado
	ld ix,045aah		;444b   ; textos del podio
	call escribe_los_textos		;444f   ; columna, linea y texto, hasta un 0xFF
	ld ix,0461bh		;4452
	call escribe_los_textos		;4456   ; columna, linea y texto, hasta un 0xFF
cambia_el_dibujo_cuarto:		; Cambia el dibujo cuarto
	ld hl,00003h		;4459
	ld (038ebh),hl		;445c   ; guarda lo que se espera
	ld a,(09685h)		;445f
	ld c,045h		;4462
	cp 043h		;4464   ; 0x43?
	jr z,pon_el_dibujo_cuarto		;4466   ; si: pon el dibujo cuarto
	ld c,043h		;4468
pon_el_dibujo_cuarto:		; Pon el dibujo cuarto
	ld a,c			;446a
	ld (09685h),a		;446b
vuelta_del_final_cuarto:		; Hasta que pulsas la M
	call monta_la_vista		;446e   ; el fondo va a la mitad de velocidad que lo de delante
	call ensenia_la_vista_del_final		;4471   ; ensenia la vista del final
	halt			;4474
	ld a,004h		;4475
	call una_fila_del_teclado		;4477   ; la fila A, entera
	and 004h		;447a   ; A: solo los bits de 4
	jp z,sale_de_la_etapa		;447c   ; si: repone los carteles y los registros, y vuelve al lector
	ld hl,(038ebh)		;447f   ; lo que se espera
	dec hl			;4482   ; HL, al byte de antes de lo que se espera
	ld (038ebh),hl		;4483   ; guarda lo que se espera
	ld a,h			;4486   ; queda algo en HL?
	or l			;4487   ; cero si los dos bytes de HL lo son
	jr z,cambia_el_dibujo_cuarto		;4488   ; si: cambia el dibujo cuarto
	jr vuelta_del_final_cuarto		;448a   ; hasta que pulsas la M
final_del_tercero:		; Final del tercero
	ld ix,045aah		;448c   ; textos del podio
	call escribe_los_textos		;4490   ; columna, linea y texto, hasta un 0xFF
parpadeo_del_tercero:		; Parpadeo del tercero
	ld hl,00001h		;4493
	ld (038ebh),hl		;4496   ; guarda lo que se espera
	ld hl,00ab0h		;4499
	call invierte_un_bloque		;449c   ; parpadea
vuelta_del_final_tercero:		; Hasta que pulsas la M
	call monta_la_vista		;449f   ; el fondo va a la mitad de velocidad que lo de delante
	call ensenia_la_vista_del_final		;44a2   ; ensenia la vista del final
	halt			;44a5
	ld a,004h		;44a6
	call una_fila_del_teclado		;44a8   ; la fila A, entera
	and 004h		;44ab   ; A: solo los bits de 4
	jp z,sale_de_la_etapa		;44ad   ; si: repone los carteles y los registros, y vuelve al lector
	ld hl,(038ebh)		;44b0   ; lo que se espera
	dec hl			;44b3   ; HL, al byte de antes de lo que se espera
	ld (038ebh),hl		;44b4   ; guarda lo que se espera
	ld a,h			;44b7   ; queda algo en HL?
	or l			;44b8   ; cero si los dos bytes de HL lo son
	jr z,parpadeo_del_tercero		;44b9   ; si: parpadeo del tercero
	jr vuelta_del_final_tercero		;44bb   ; hasta que pulsas la M
final_del_segundo:		; Final del segundo
	ld ix,045aah		;44bd   ; textos del podio
	call escribe_los_textos		;44c1   ; columna, linea y texto, hasta un 0xFF
parpadeo_del_segundo:		; Parpadeo del segundo
	ld hl,00001h		;44c4
	ld (038ebh),hl		;44c7   ; guarda lo que se espera
	ld hl,00990h		;44ca
	call invierte_un_bloque		;44cd   ; parpadea
vuelta_del_final_segundo:		; Hasta que pulsas la M
	call monta_la_vista		;44d0   ; el fondo va a la mitad de velocidad que lo de delante
	call ensenia_la_vista_del_final		;44d3   ; ensenia la vista del final
	halt			;44d6
	ld a,004h		;44d7
	call una_fila_del_teclado		;44d9   ; la fila A, entera
	and 004h		;44dc   ; A: solo los bits de 4
	jp z,sale_de_la_etapa		;44de   ; si: repone los carteles y los registros, y vuelve al lector
	ld hl,(038ebh)		;44e1   ; lo que se espera
	dec hl			;44e4   ; HL, al byte de antes de lo que se espera
	ld (038ebh),hl		;44e5   ; guarda lo que se espera
	ld a,h			;44e8   ; queda algo en HL?
	or l			;44e9   ; cero si los dos bytes de HL lo son
	jr z,parpadeo_del_segundo		;44ea   ; si: parpadeo del segundo
	jr vuelta_del_final_segundo		;44ec   ; hasta que pulsas la M
final_del_primero:		; Final del primero
	ld ix,045aah		;44ee   ; textos del podio
	call escribe_los_textos		;44f2   ; columna, linea y texto, hasta un 0xFF
	ld a,00ch		;44f5
	ld (09503h),a		;44f7
cambia_el_dibujo_primero:		; Cambia el dibujo primero
	ld hl,00006h		;44fa
	ld (038ebh),hl		;44fd   ; guarda lo que se espera
	ld a,(09503h)		;4500
	ld c,046h		;4503
	cp 00ch		;4505   ; 0x0C?
	jr z,pon_el_dibujo_primero		;4507   ; si: pon el dibujo primero
	ld c,00ch		;4509
pon_el_dibujo_primero:		; Pon el dibujo primero
	ld a,c			;450b
	ld (09503h),a		;450c
vuelta_del_final_primero:		; Hasta que pulsas la M
	call monta_la_vista		;450f   ; el fondo va a la mitad de velocidad que lo de delante
	call ensenia_la_vista_del_final		;4512   ; ensenia la vista del final
	halt			;4515
	ld a,004h		;4516
	call una_fila_del_teclado		;4518   ; la fila A, entera
	and 004h		;451b   ; A: solo los bits de 4
	jp z,sale_de_la_etapa		;451d   ; si: repone los carteles y los registros, y vuelve al lector
	ld hl,(038ebh)		;4520   ; lo que se espera
	dec hl			;4523   ; HL, al byte de antes de lo que se espera
	ld (038ebh),hl		;4524   ; guarda lo que se espera
	ld a,h			;4527   ; queda algo en HL?
	or l			;4528   ; cero si los dos bytes de HL lo son
	jr z,cambia_el_dibujo_primero		;4529   ; si: cambia el dibujo primero
	ld a,l			;452b   ; lo que se espera, byte bajo, a A
	and 001h		;452c   ; lo que se espera, byte bajo: solo los bits de 1
	jr z,otra_vuelta_del_primero		;452e   ; si: otra vuelta del primero
	ld hl,00a18h		;4530
	call invierte_un_bloque		;4533   ; parpadea
otra_vuelta_del_primero:		; Otra vuelta del primero
	jr vuelta_del_final_primero		;4536   ; hasta que pulsas la M
invierte_un_bloque:		; Parpadea: lo negro, blanco
	ld de,04c18h		;4538   ; puntos y colores
	add hl,de			;453b   ; HL + puntos y colores
	ld b,040h		;453c   ; 64 vueltas
invierte_un_byte:		; Invierte un byte
	ld a,(hl)			;453e   ; lee el byte que toca
	cpl			;453f
	ld (hl),a			;4540   ; lo guarda donde apunta HL
	inc hl			;4541   ; HL al byte siguiente, para la proxima
	djnz invierte_un_byte		;4542   ; repite desde 0x453E, 64 vueltas
	ret			;4544   ; fin de invierte_un_byte
textos_del_podio:		; Textos del podio
	ld hl,036feh		;4545
	ld de,045d1h		;4548
	ld bc,00008h		;454b   ; 8 bytes
	ldir		;454e   ; copia BC bytes de HL a DE
	ld hl,(0370ch)		;4550
	ld (045dah),hl		;4553
	ld hl,(03712h)		;4556
	ld (045ddh),hl		;4559
	ld hl,0371eh		;455c
	ld de,045eeh		;455f
	ld bc,00008h		;4562   ; 8 bytes
	ldir		;4565   ; copia BC bytes de HL a DE
	ld hl,(0372ch)		;4567
	ld (045f7h),hl		;456a
	ld hl,(03732h)		;456d
	ld (045fah),hl		;4570
	ld hl,0373eh		;4573
	ld de,0460bh		;4576
	ld bc,00008h		;4579   ; 8 bytes
	ldir		;457c   ; copia BC bytes de HL a DE
	ld hl,(0374ch)		;457e
	ld (04614h),hl		;4581
	ld hl,(03752h)		;4584
	ld (04617h),hl		;4587
	ld a,(03d1fh)		;458a   ; tu puesto en la general
	ld bc,041d8h		;458d
	call texto_de_un_puesto		;4590   ; texto de un puesto
	ld hl,03f4bh		;4593   ; puesto elegido
	ld de,0461eh		;4596
	ld bc,00007h		;4599   ; 7 bytes
	ldir		;459c   ; copia puesto elegido
	ld hl,01061h		;459e   ; tu nombre
	ld de,04629h		;45a1
	ld bc,00007h		;45a4   ; 7 bytes
	ldir		;45a7   ; copia tu nombre
	ret			;45a9   ; fin de textos_del_podio

; ----------------------------------------------------------------------
; DATOS textos_del_podio: Textos del podio
;   0x45aa..0x4653  (169 bytes)
DATA_textos_del_podio:
	defb 012h,000h,079h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,0ceh	; 45aa  ..yCLASIFICACIO.
	defb 016h,001h,079h,046h,049h,04eh,041h,0cch,011h,004h,04fh,056h,045h,04eh,043h,045h	; 45ba  ..yFINA...OVENCE
	defb 044h,04fh,052h,0bah,012h,005h,047h,030h,031h,032h,033h,034h,035h,036h,037h,020h	; 45ca  DOR...G01234567 
	defb 058h,058h,03ah,058h,058h,0a0h,011h,007h,00fh,053h,045h,047h,055h,04eh,044h,04fh	; 45da  XX:XX....SEGUNDO
	defb 0bah,012h,008h,046h,030h,031h,032h,033h,034h,035h,036h,037h,020h,058h,058h,03ah	; 45ea  ...F01234567 XX:
	defb 058h,058h,0a0h,011h,00ah,00fh,054h,045h,052h,043h,045h,052h,04fh,0bah,012h,00bh	; 45fa  XX....TERCERO...
	defb 046h,030h,031h,032h,033h,034h,035h,036h,037h,020h,058h,058h,03ah,058h,058h,0a0h	; 460a  F01234567 XX:XX.
	defb 0ffh,015h,00eh,00fh,030h,031h,032h,033h,034h,035h,036h,0bah,016h,00fh,046h,030h	; 461a  ....0123456...F0
	defb 031h,032h,033h,034h,035h,036h,037h,0a0h,0ffh,002h,014h,04fh,050h,055h,04ch,053h	; 462a  1234567....OPULS
	defb 041h,020h,04dh,020h,020h,050h,041h,052h,041h,020h,056h,04fh,04ch,056h,045h,052h	; 463a  A M  PARA VOLVER
	defb 020h,041h,04ch,020h,04dh,045h,04eh,0d5h,0ffh	; 464a   AL MEN..

; ----------------------------------------------------------------------
; DATOS lo_de_los_rivales_guardado: Se guarda aqui mientras se ensenia el
;   podio
;   0x4653..0x46d3  (128 bytes)
DATA_lo_de_los_rivales_guardado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4653  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4663  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4673  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4683  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4693  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46c3  ................

; ----------------------------------------------------------------------
; DATOS carteles_sin_poner: Carteles sin poner
;   0x46d3..0x46f3  (32 bytes)
DATA_carteles_sin_poner:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,00dh,000h,000h,000h,000h,000h	; 46d3  ................
	defb 00eh,00fh,010h,000h,000h,000h,000h,000h,011h,012h,013h,000h,000h,000h,000h,000h	; 46e3  ................

; ======================================================================
; CODIGO 0x46f3..0x47b0  (189 bytes)
; ======================================================================


sube_la_vista_del_podio:		; Sube la vista del podio
	ld hl,(029bfh)		;46f3   ; el rincon de la vista
	ld a,l			;46f6   ; el rincon de la vista, byte bajo, a A
	and 003h		;46f7   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;46f9   ; el rincon de la vista, byte bajo, a B
	ld a,h			;46fa   ; el rincon de la vista, byte alto, a A
	and 003h		;46fb   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;46fd   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;46fe   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	ld c,a			;46ff   ; el rincon de la vista + el + el rincon de la, a C
	add a,a			;4700   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;4701   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;4702   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,c			;4703   ; el rincon de la vista + el + + el + el rincon de la vista + el + el rincon
	add a,b			;4704   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	exx			;4705   ; cambia al otro juego de registros: los colores de la vista
	ld hl,0a521h		;4706   ; los colores de la vista
	add a,l			;4709   ; el rincon de la vista + el + + el + los colores de la vista, byte bajo
	ld l,a			;470a   ; el rincon de la vista + el + + los colores de la, a L
	ld a,h			;470b
	adc a,000h		;470c   ; A + 0, con el acarreo
	ld h,a			;470e
	ld bc,000b4h		;470f
	exx			;4712   ; vuelve a los de antes: los puntos de la vista
	ld a,b			;4713
	ld hl,0a924h		;4714   ; los puntos de la vista
	add a,l			;4717   ; A + los puntos de la vista, byte bajo
	ld l,a			;4718
	push hl			;4719   ; guarda HL mientras llama a una_columna_de_casillas y toca_si_no_se_ha_quitado
	exx			;471a   ; cambia al otro juego de registros
	push hl			;471b   ; guarda HL mientras llama a una_columna_de_casillas y toca_si_no_se_ha_quitado
	ld de,02080h		;471c
	exx			;471f   ; vuelve a los de antes: una columna de casillas
	ld b,00fh		;4720
	ld de,00080h		;4722
	call una_columna_de_casillas		;4725   ; una columna de casillas
	call toca_si_no_se_ha_quitado		;4728   ; toca si no se ha quitado
	exx			;472b   ; cambia al otro juego de registros
	pop hl			;472c   ; HL otra vez, como en 0x471B
	ld de,00120h		;472d   ; 288: para sumarlo
	add hl,de			;4730   ; HL + 288: para sumarlo
	ld de,02880h		;4731   ; 10368: para sumarlo
	exx			;4734   ; vuelve a los de antes
	ld b,00fh		;4735
	pop hl			;4737   ; HL otra vez: una columna de casillas
	ld de,00900h		;4738   ; 2304: para sumarlo
	add hl,de			;473b   ; HL + 2304: para sumarlo
	ld de,00880h		;473c
	call una_columna_de_casillas		;473f   ; una columna de casillas
	call toca_si_no_se_ha_quitado		;4742   ; toca si no se ha quitado
	ret			;4745   ; fin de sube_la_vista_del_podio
pedalea:		; Con el fuego: apretarlo o soltarlo a tiempo suma uno
	and 010h		;4746   ; A: solo los bits de 0x10
	ld (047b3h),a		;4748   ; guarda el fuego
	ld c,a			;474b
	ld a,(047b0h)		;474c   ; el ultimo pulso del fuego
	cp c			;474f   ; el ultimo pulso del fuego, contra C
	jr z,sin_pedalear		;4750   ; si: cuenta los cuadros con el mismo pedal
	ld a,c			;4752
	ld (047b0h),a		;4753   ; guarda el ultimo pulso del fuego
	ld a,(01df7h)		;4756   ; la velocidad
	srl a		;4759   ; entre 16: la velocidad
	srl a		;475b   ; entre 16: la velocidad
	srl a		;475d   ; entre 16: la velocidad
	srl a		;475f   ; entre 16: la velocidad
	ld l,a			;4761   ; la velocidad, a L
	ld h,000h		;4762
	ld bc,047b4h		;4764
	add hl,bc			;4767   ; HL + hay que cambiar de pedal antes de estos
	ld c,(hl)			;4768   ; C, de hay que cambiar de pedal antes de estos
	ld a,(047b1h)		;4769   ; los cuadros desde el ultimo pulso
	cp c			;476c   ; los cuadros desde el ultimo pulso, contra hay que cambiar de pedal antes de estos
	jr nc,pedalada_dada		;476d   ; no: pedalada dada
	ld a,(01df7h)		;476f   ; la velocidad
	cp 07ch		;4772   ; la velocidad: 0x7C?
	jr nc,pedalada_dada		;4774   ; no: pedalada dada
	inc a			;4776   ; la velocidad + 1
	ld (01df7h),a		;4777   ; guarda la velocidad
pedalada_dada:		; Pedalada dada
	xor a			;477a   ; A a cero, para los cuadros desde el ultimo pulso
	ld (047b1h),a		;477b   ; guarda los cuadros desde el ultimo pulso
	ret			;477e   ; fin de pedalada_dada
sin_pedalear:		; Cuenta los cuadros con el mismo pedal; si son muchos, se pierde uno
	ld a,(01df7h)		;477f   ; la velocidad
	srl a		;4782   ; entre 16: la velocidad
	srl a		;4784   ; entre 16: la velocidad
	srl a		;4786   ; entre 16: la velocidad
	srl a		;4788   ; entre 16: la velocidad
	ld e,a			;478a   ; la velocidad, a E
	ld d,000h		;478b   ; D a cero: solo cuenta E
	ld hl,047beh		;478d   ; 0x47BE: a lo que se suma
	add hl,de			;4790   ; 0x47BE: a lo que se suma + DE
	ld c,(hl)			;4791   ; C, de 0x47BE: a lo que se suma
	ld a,(047b1h)		;4792   ; los cuadros desde el ultimo pulso
	cp c			;4795   ; los cuadros desde el ultimo pulso, contra 0x47BE: a lo que se suma
	jr nc,pierde_velocidad		;4796   ; no: pierde velocidad
	inc a			;4798   ; los cuadros desde el ultimo pulso + 1
	ld (047b1h),a		;4799   ; guarda los cuadros desde el ultimo pulso
	ret			;479c   ; fin de sin_pedalear
pierde_velocidad:		; Pierde velocidad
	ld hl,047c8h		;479d   ; cuadros tras frenar
	add hl,de			;47a0   ; cuadros tras frenar + DE
	ld a,(hl)			;47a1   ; lee cuadros tras frenar
	ld (047b1h),a		;47a2   ; guarda los cuadros desde el ultimo pulso
	ld a,(01df7h)		;47a5   ; la velocidad
	cp 001h		;47a8   ; la velocidad: 1?
	ret c			;47aa   ; sale de pierde_velocidad si es menor (la velocidad)
	dec a			;47ab   ; la velocidad - 1
	ld (01df7h),a		;47ac   ; guarda la velocidad
	ret			;47af   ; fin de pierde_velocidad

; ----------------------------------------------------------------------
; DATOS pedales: El ultimo, y los cuadros desde entonces
;   0x47b0..0x47b4  (4 bytes)
DATA_pedales:
	defb 000h,000h,014h,000h	; 47b0

; ----------------------------------------------------------------------
; DATOS cuadros_por_pedalada: Hay que cambiar de pedal antes de estos: nueve
;   parado, tres a tope
;   0x47b4..0x47c8  (20 bytes)
DATA_cuadros_por_pedalada:
	defb 009h,008h,007h,006h,005h,004h,003h,003h,003h,003h,011h,010h,00fh,00eh,00dh,00bh	; 47b4  ................
	defb 009h,007h,005h,005h	; 47c4

; ----------------------------------------------------------------------
; DATOS cuadros_tras_frenar: Cuadros tras frenar
;   0x47c8..0x47d2  (10 bytes)
DATA_cuadros_tras_frenar:
	defb 009h,008h,008h,008h,008h,007h,005h,003h,003h,003h	; 47c8  ..........

; ======================================================================
; CODIGO 0x47d2..0x49a4  (466 bytes)
; ======================================================================


pinta_la_velocidad:		; Pinta la velocidad
	ld a,(01df7h)		;47d2   ; la velocidad
	srl a		;47d5   ; entre 2: la velocidad
	call numero_en_cifras		;47d7   ; A, en centenas, decenas y unidades
	ld ix,01560h		;47da   ; velocidad en letras
	ld a,030h		;47de
	add a,e			;47e0
	ld (ix+000h),a		;47e1
	ld a,030h		;47e4
	add a,b			;47e6
	ld (ix+001h),a		;47e7
	ld a,030h		;47ea
	add a,c			;47ec
	ld (ix+002h),a		;47ed
	inc ix		;47f0   ; IX al byte siguiente
	ld c,048h		;47f2
	ld b,090h		;47f4
	call escribe_en_grande		;47f6   ; cifras de 8 por 16, hasta un 0xFF
	ret			;47f9   ; fin de pinta_la_velocidad
mueve_a_los_rivales:		; Los ocho, por su camino grabado
	ld a,0ffh		;47fa   ; 0xFF, para quien ha llegado
	ld (049a4h),a		;47fc   ; guarda quien ha llegado
	ld (049a5h),a		;47ff   ; guarda quien ha llegado antes
	ld hl,04a88h		;4802   ; la general, en vivo
	ld de,04ab0h		;4805   ; la general de la vuelta de antes
	ld bc,00028h		;4808   ; 40 bytes
	ldir		;480b   ; copia la general, en vivo en: la general de la vuelta de antes
	xor a			;480d   ; A a cero, para el rival que toca
	ld (04a29h),a		;480e   ; guarda el rival que toca
	ld hl,04a38h		;4811   ; los tiempos de llegada
	ld (04a2ah),hl		;4814   ; guarda donde se apunta su tiempo
	ld hl,04a88h		;4817   ; la general, en vivo
	ld (04a2ch),hl		;481a   ; guarda donde se apunta su total
	ld hl,0100fh		;481d
	ld (04a2eh),hl		;4820   ; guarda lo que llevaba de antes
	ld iy,04ad8h		;4823   ; los rivales
	ld a,008h		;4827
un_rival:		; Un rival
	push af			;4829   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld a,(04a29h)		;482a   ; el rival que toca
	ld c,a			;482d   ; el rival que toca, a C
	ld hl,04ab0h		;482e   ; la general de la vuelta de antes
	call busca_un_corredor		;4831   ; C, cual
	inc hl			;4834   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;4835   ; E, byte bajo: donde se apunta su total
	inc hl			;4836   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;4837   ; D, byte alto: donde se apunta su total
	ld hl,(04a2ch)		;4838   ; donde se apunta su total
	ld (hl),c			;483b   ; guarda C en donde se apunta su total
	inc hl			;483c   ; HL al byte siguiente de donde se apunta su total
	ld (hl),e			;483d   ; guarda E en donde se apunta su total
	inc hl			;483e   ; HL al byte siguiente de donde se apunta su total
	ld (hl),d			;483f   ; guarda D en donde se apunta su total
	bit 7,(iy+007h)		;4840   ; ha llegado?
	jp nz,ya_habia_llegado		;4844   ; si: ya habia llegado
	ld l,(iy+004h)		;4847   ; por donde va su recorrido
	ld h,(iy+005h)		;484a   ; por donde va, byte alto
	push hl			;484d   ; HL pasa a IX
	pop ix		;484e   ; y ya esta en IX
	inc (iy+006h)		;4850   ; las vueltas que lleva en este tramo, uno mas
	ld a,(iy+006h)		;4853   ; las vueltas que lleva en este tramo
	cp (ix+000h)		;4856
	ld a,(ix+001h)		;4859
	jr c,lee_su_velocidad		;485c   ; si: lee su velocidad
	inc ix		;485e   ; IX al byte siguiente: las vueltas que lleva en este tramo, a cero
	inc ix		;4860   ; IX al byte siguiente: las vueltas que lleva en este tramo, a cero
	ld (iy+006h),000h		;4862   ; las vueltas que lleva en este tramo, a cero
	ld a,(ix+001h)		;4866
	push ix		;4869   ; IX pasa a HL
	pop hl			;486b   ; y ya esta en HL
	ld (iy+004h),l		;486c   ; guarda por donde va su recorrido
	ld (iy+005h),h		;486f   ; guarda por donde va, byte alto
lee_su_velocidad:		; Lee su velocidad
	ld d,a			;4872
	cp 0ffh		;4873   ; es 0xFF?
	jr nz,avanza_el_rival		;4875   ; no: avanza el rival
	ld a,(ix+000h)		;4877
	cp 0ffh		;487a   ; es 0xFF?
	jr nz,avanza_el_rival		;487c   ; no: avanza el rival
	set 7,(iy+007h)		;487e   ; pone la marca: ha llegado
	jp ya_habia_llegado		;4882   ; ya habia llegado
avanza_el_rival:		; Avanza el rival
	ld a,d			;4885
	and 01fh		;4886   ; A: solo los bits de 0x1F
	sla a		;4888   ; A: x 2
	add a,044h		;488a   ; A + 0x44
	ld c,000h		;488c
	srl a		;488e   ; A: entre 2
	rr c		;4890   ; C: a la derecha, con el acarreo
	srl a		;4892   ; A: entre 2
	rr c		;4894   ; C: a la derecha, con el acarreo
	srl a		;4896   ; A: entre 2
	rr c		;4898   ; C: a la derecha, con el acarreo
	ld (iy+002h),a		;489a   ; guarda su linea
	ld (iy+009h),c		;489d   ; guarda la fraccion de su linea
	ld a,d			;48a0
	and 0e0h		;48a1   ; A: solo los bits de 0xE0
	srl a		;48a3   ; A: entre 2
	srl a		;48a5   ; A: entre 2
	or 040h		;48a7   ; A, con los bits de 0x40 puestos
	ld (iy+00ah),a		;48a9   ; guarda su velocidad
	neg		;48ac   ; A, con el signo cambiado
	ld l,a			;48ae
	ld h,000h		;48af   ; H a cero, para multiplicar solo L
	ld b,h			;48b1   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;48b2   ; bit 7 de L?
	jr z,suma_su_velocidad		;48b4   ; no: suma su velocidad
	ld h,0ffh		;48b6
	ld b,h			;48b8
suma_su_velocidad:		; Suma su velocidad
	add hl,hl			;48b9   ; HL x 2, y quedan 1
	add hl,hl			;48ba   ; HL x 2, y ya esta
	ex de,hl			;48bb   ; HL pasa a DE, y al reves
	ld l,(iy+008h)		;48bc   ; la fraccion de su sitio
	ld h,(iy+000h)		;48bf   ; lo que le falta para la meta
	ld a,(iy+001h)		;48c2   ; lo que le falta, byte alto
	add hl,de			;48c5   ; HL + DE
	adc a,b			;48c6   ; lo que le falta, byte alto + H a cero, para multiplicar solo L
	ld (iy+008h),l		;48c7   ; guarda la fraccion de su sitio
	ld (iy+000h),h		;48ca   ; guarda lo que le falta para la meta
	ld (iy+001h),a		;48cd   ; guarda lo que le falta, byte alto
	push ix		;48d0   ; guarda IX: se saca mas adelante, en otra parte
	ld l,h			;48d2
	ld h,a			;48d3   ; lo que le falta, byte alto + H a cero, a H
	bit 6,(iy+007h)		;48d4   ; va por el segundo tramo?
	ld de,00800h		;48d8
	ld c,040h		;48db
	jr z,mira_si_llega_a_la_meta		;48dd   ; si: mira si llega a la meta
	bit 5,(iy+007h)		;48df   ; ha pasado por el parcial?
	jr nz,dibuja_al_rival		;48e3   ; si: dibuja al rival
	ld de,00410h		;48e5   ; 1040: para restarlo
	ld c,060h		;48e8
mira_si_llega_a_la_meta:		; Mira si llega a la meta
	and a			;48ea   ; quita el acarreo antes de restar
	sbc hl,de		;48eb   ; HL - DE
	jr nc,no_ha_llegado		;48ed   ; no: no ha llegado
	ld a,(iy+007h)		;48ef   ; por donde ha pasado
	or c			;48f2   ; por donde ha pasado, junto con C
	ld (iy+007h),a		;48f3   ; guarda por donde ha pasado
	bit 5,(iy+007h)		;48f6   ; ha pasado por el parcial?
	jr z,no_ha_llegado		;48fa   ; no: no ha llegado
	ld a,(04a29h)		;48fc   ; el rival que toca
	ld (049a4h),a		;48ff   ; guarda quien ha llegado
	ld (049a6h),a		;4902   ; guarda el ultimo en llegar
	ld hl,(01b51h)		;4905   ; tus segundos
	ld (049a7h),hl		;4908   ; guarda su tiempo
	ld hl,01b4bh		;490b
	ld de,(04a2ah)		;490e   ; donde se apunta su tiempo
	ld bc,00008h		;4912   ; 8 bytes
	ldir		;4915   ; copia BC bytes de HL a DE en: donde se apunta su tiempo
	ld hl,01b4bh		;4917
	ld bc,00008h		;491a   ; 8 bytes
	ldir		;491d   ; copia BC bytes de HL a DE en: donde se apunta su tiempo
	ld hl,01b4bh		;491f
	ld bc,00008h		;4922   ; 8 bytes
	ldir		;4925   ; copia BC bytes de HL a DE en: donde se apunta su tiempo
	call apunta_su_tiempo_total		;4927   ; apunta su tiempo total
	jr dibuja_al_rival		;492a   ; dibuja al rival
no_ha_llegado:		; No ha llegado
	call apunta_su_tiempo_total		;492c   ; apunta su tiempo total
dibuja_al_rival:		; Dibuja al rival
	pop ix		;492f   ; saca IX, que se guardo antes de llegar aqui
	call apunta_sus_dos_figuras		;4931   ; la de delante y la de detras
	jr otro_rival		;4934   ; otro rival
ya_habia_llegado:		; Ya habia llegado
	bit 5,(iy+007h)		;4936   ; ha pasado por el parcial?
	jr nz,otro_rival		;493a   ; si: otro rival
	ld a,(iy+00fh)		;493c   ; la ventaja con que sale
	bit 7,a		;493f   ; bit 7 de la ventaja con que sale?
	jr z,otro_rival		;4941   ; no: otro rival
	ld hl,(01b51h)		;4943   ; tus segundos
	neg		;4946   ; la ventaja con que sale, con el signo cambiado
	ld e,a			;4948   ; la ventaja con que sale, a E
	ld d,000h		;4949
	and a			;494b   ; quita el acarreo antes de restar
	sbc hl,de		;494c   ; tus segundos - DE
	jr c,otro_rival		;494e   ; si: otro rival
	res 7,(iy+007h)		;4950   ; quita la marca: ha llegado
	ld a,(iy+00eh)		;4954   ; quien es
	ld (049a5h),a		;4957   ; guarda quien ha llegado antes
otro_rival:		; Otro rival
	ld a,(04a29h)		;495a   ; el rival que toca
	inc a			;495d   ; el rival que toca + 1
	ld (04a29h),a		;495e   ; guarda el rival que toca
	ld hl,(04a2ah)		;4961   ; donde se apunta su tiempo
	ld bc,00008h		;4964   ; 8: para sumarlo
	add hl,bc			;4967   ; donde se apunta su tiempo + 8: para sumarlo
	ld (04a2ah),hl		;4968   ; guarda donde se apunta su tiempo
	ld hl,(04a2ch)		;496b   ; donde se apunta su total
	ld bc,00004h		;496e   ; 4: para sumarlo
	add hl,bc			;4971   ; donde se apunta su total + 4: para sumarlo
	ld (04a2ch),hl		;4972   ; guarda donde se apunta su total
	ld hl,(04a2eh)		;4975   ; lo que llevaba de antes
	inc hl			;4978   ; HL al byte siguiente de lo que llevaba de antes
	inc hl			;4979   ; HL al byte siguiente de lo que llevaba de antes
	ld (04a2eh),hl		;497a   ; guarda lo que llevaba de antes
	ld bc,00010h		;497d   ; 16: para sumarlo
	add iy,bc		;4980   ; IY, 16 mas: a lo que sigue
	pop af			;4982   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;4983
	jp nz,un_rival		;4984   ; no: un rival
	ld a,050h		;4987
	call apunta_un_tiempo_total		;4989   ; apunta un tiempo total
	ret			;498c   ; fin de otro_rival
apunta_su_tiempo_total:		; Apunta su tiempo total
	ld a,(04a29h)		;498d   ; el rival que toca
apunta_un_tiempo_total:		; Apunta un tiempo total
	ld hl,(04a2eh)		;4990   ; lo que llevaba de antes
	ld e,(hl)			;4993   ; E, byte bajo de lo que llevaba de antes
	inc hl			;4994   ; HL al byte siguiente de lo que llevaba de antes
	ld d,(hl)			;4995   ; D, byte alto de lo que llevaba de antes
	ld hl,(01b51h)		;4996   ; tus segundos
	add hl,de			;4999   ; tus segundos + DE
	ex de,hl			;499a   ; HL pasa a DE: tus segundos
	ld hl,(04a2ch)		;499b   ; donde se apunta su total
	ld (hl),a			;499e   ; lo guarda en donde se apunta su total
	inc hl			;499f   ; HL al byte siguiente de donde se apunta su total
	ld (hl),e			;49a0   ; guarda tus segundos, byte bajo en donde se apunta su total
	inc hl			;49a1   ; HL al byte siguiente de donde se apunta su total
	ld (hl),d			;49a2   ; guarda tus segundos, byte alto en donde se apunta su total
	ret			;49a3   ; fin de apunta_un_tiempo_total

; ----------------------------------------------------------------------
; DATOS avisos_ya_dados: Avisos ya dados
;   0x49a4..0x49a9  (5 bytes)
DATA_avisos_ya_dados:
	defb 0ffh,0ffh,0ffh,000h,000h	; 49a4

; ======================================================================
; CODIGO 0x49a9..0x4a29  (128 bytes)
; ======================================================================


apunta_sus_dos_figuras:		; La de delante y la de detras
	xor a			;49a9   ; A a cero, para si se ha chocado en esta vuelta
	ld (04387h),a		;49aa   ; guarda si se ha chocado en esta vuelta
	call que_dibujo_toca		;49ad   ; el pedaleo, segun la velocidad
	sla e		;49b0   ; x 2: el pedaleo, segun la velocidad
	ld d,000h		;49b2   ; D a cero: solo cuenta E
	ld hl,01e9bh		;49b4   ; las dos mitades de cada dibujo
	add hl,de			;49b7   ; las dos mitades de cada dibujo + DE
	push hl			;49b8   ; guarda HL mientras llama a esta_a_la_vista y choca_con_otro
	ld c,004h		;49b9
	call esta_a_la_vista		;49bb   ; con acarreo si no se ve
	jr c,la_otra_mitad		;49be   ; si: la otra mitad
	ld d,(iy+009h)		;49c0   ; la fraccion de su linea
	rl d		;49c3   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;49c5   ; A: a la izquierda, con el acarreo
	rl d		;49c7   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;49c9   ; A: a la izquierda, con el acarreo
	rl d		;49cb   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;49cd   ; A: a la izquierda, con el acarreo
	ld d,a			;49cf
	ex af,af'			;49d0   ; guarda A en el otro juego: la fraccion de su sitio
	ld e,(iy+008h)		;49d1   ; la fraccion de su sitio
	rl e		;49d4   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;49d6   ; A: a la izquierda, con el acarreo
	rl e		;49d8   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;49da   ; A: a la izquierda, con el acarreo
	rl e		;49dc   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;49de   ; A: a la izquierda, con el acarreo
	ld e,a			;49e0
	call choca_con_otro		;49e1   ; te aparta de su linea y te frena
	pop hl			;49e4   ; HL otra vez: apunta uno del publico
	ld b,(hl)			;49e5
	push hl			;49e6   ; guarda HL mientras llama a apunta_uno_del_publico y esta_a_la_vista_en_de
	call apunta_uno_del_publico		;49e7   ; apunta uno del publico
la_otra_mitad:		; La otra mitad
	ld l,(iy+000h)		;49ea   ; lo que le falta para la meta
	ld h,(iy+001h)		;49ed   ; lo que le falta, byte alto
	ld bc,00004h		;49f0   ; 4: para sumarlo
	add hl,bc			;49f3   ; HL + 4: para sumarlo
	ex de,hl			;49f4   ; HL pasa a DE, y al reves
	ld c,004h		;49f5
	call esta_a_la_vista_en_de		;49f7   ; esta a la vista en de
	jr c,no_se_ve		;49fa   ; si: no se ve
	ld d,(iy+009h)		;49fc   ; la fraccion de su linea
	rl d		;49ff   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;4a01   ; A: a la izquierda, con el acarreo
	rl d		;4a03   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;4a05   ; A: a la izquierda, con el acarreo
	rl d		;4a07   ; la fraccion de su linea: a la izquierda, con el acarreo
	rl a		;4a09   ; A: a la izquierda, con el acarreo
	ld d,a			;4a0b
	ex af,af'			;4a0c   ; guarda A en el otro juego: la fraccion de su sitio
	ld e,(iy+008h)		;4a0d   ; la fraccion de su sitio
	rl e		;4a10   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;4a12   ; A: a la izquierda, con el acarreo
	rl e		;4a14   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;4a16   ; A: a la izquierda, con el acarreo
	rl e		;4a18   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;4a1a   ; A: a la izquierda, con el acarreo
	ld e,a			;4a1c
	call choca_con_otro		;4a1d   ; te aparta de su linea y te frena
	pop hl			;4a20   ; HL otra vez: apunta uno del publico
	inc hl			;4a21   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;4a22
	push hl			;4a23   ; guarda HL mientras llama a apunta_uno_del_publico
	call apunta_uno_del_publico		;4a24   ; apunta uno del publico
no_se_ve:		; No se ve
	pop hl			;4a27   ; HL otra vez, como en 0x4A23
	ret			;4a28   ; fin de no_se_ve

; ----------------------------------------------------------------------
; DATOS suelto_1EB1: Suelto 1EB1
;   0x4a29..0x4a2a  (1 bytes)
DATA_suelto_1EB1:
	defb 000h	; 4a29

; ----------------------------------------------------------------------
; DATOS tiempo_que_se_apunta: Tiempo que se apunta
;   0x4a2a..0x4a30  (6 bytes)
DATA_tiempo_que_se_apunta:
	defb 000h,000h,000h,000h,000h,000h	; 4a2a

; ----------------------------------------------------------------------
; DATOS tiempos_de_llegada: El tuyo y los de los doce, en letras y en segundos
;   0x4a30..0x4a38  (8 bytes)
DATA_tiempos_de_llegada:
	defb 000h,000h,018h,000h,006h,006h,006h,006h	; 4a30  ........

; ----------------------------------------------------------------------
; DATOS listas_de_la_general: Listas de la general
;   0x4a38..0x4ab0  (120 bytes)
DATA_listas_de_la_general:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a48  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a58  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a68  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a78  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a88  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4a98  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4aa8  ........

; ----------------------------------------------------------------------
; DATOS rivales_de_la_pista: Tres fichas de 16 bytes
;   0x4ab0..0x4ad8  (40 bytes)
DATA_rivales_de_la_pista:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ab0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ac0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4ad0  ........

; ----------------------------------------------------------------------
; DATOS rivales: Ocho fichas de dieciseis bytes
;   0x4ad8..0x4b58  (128 bytes)
DATA_rivales:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ad8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ae8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4af8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b08  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b48  ................

; ----------------------------------------------------------------------
; DATOS rivales_al_empezar: Lo mismo, y por donde va cada uno: vueltas, y
;   velocidad con linea
;   0x4b58..0x4c18  (192 bytes)
DATA_rivales_al_empezar:
	defb 0ech,00bh,000h,000h,0c4h,078h,001h,000h,000h,000h,000h,005h,002h,001h,001h,000h	; 4b58  .....x..........
	defb 0ech,00bh,000h,000h,0d6h,07bh,001h,000h,000h,000h,000h,005h,002h,001h,002h,000h	; 4b68  .....{..........
	defb 0ech,00bh,000h,000h,0a8h,079h,001h,000h,000h,000h,000h,005h,002h,001h,003h,000h	; 4b78  .....y..........
	defb 0ech,00bh,000h,000h,08ah,076h,001h,000h,000h,000h,000h,005h,002h,001h,004h,000h	; 4b88  .....v..........
	defb 0ech,00bh,000h,000h,0f8h,07ah,001h,000h,000h,000h,000h,005h,002h,001h,005h,000h	; 4b98  .....z..........
	defb 0ech,00bh,000h,000h,098h,077h,001h,000h,000h,000h,000h,005h,002h,001h,006h,000h	; 4ba8  .....w..........
	defb 0ech,00bh,000h,000h,028h,075h,001h,000h,000h,000h,000h,005h,002h,001h,007h,000h	; 4bb8  ....(u..........
	defb 0ech,00bh,000h,000h,0c8h,073h,001h,000h,000h,000h,000h,005h,002h,001h,008h,000h	; 4bc8  .....s..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bd8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4be8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bf8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c08  ................

; ----------------------------------------------------------------------
; DATOS bloques_del_decorado: Puntos y colores: 144 bytes cada uno
;   0x4c18..0x7cf2  (12506 bytes)
DATA_bloques_del_decorado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c48  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4c58  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c68  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c78  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c88  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c98  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ca8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 4cc8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cd8  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4ce8  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cf8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d08  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d28  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d38  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 4d58  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d68  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4d78  FFFFFFFFFFFFFFFF
	defb 00eh,070h,029h,0a0h,00bh,04ah,03dh,0c2h,00fh,079h,039h,0a4h,00eh,07bh,035h,0c2h	; 4d88  .p)..J=..y9..{5.
	defb 00eh,039h,039h,0e6h,00eh,03dh,038h,0c2h,012h,01dh,019h,0e6h,01ch,019h,068h,0c4h	; 4d98  .99..=8.......h.
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0bfh,0ffh,0ffh,0ffh	; 4da8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 4db8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 4dc8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 4dd8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 4de8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 4df8  ................
	defb 007h,007h,007h,007h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4e08  ....GGGGGGGGGGGG
	defb 039h,0c0h,039h,0a0h,049h,0c0h,03dh,0d1h,07bh,041h,039h,0a2h,07bh,0c2h,03ch,0d3h	; 4e18  9.9.I.=.{A9.{.<.
	defb 071h,083h,038h,0e2h,0f1h,0c2h,038h,0d3h,083h,083h,038h,0e2h,061h,042h,070h,053h	; 4e28  q.8...8...8.aBpS
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,0ffh,0ffh,0ffh,0fah	; 4e38  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 4e48  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 4e58  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 4e68  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 4e78  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 4e88  ................
	defb 007h,007h,007h,007h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4e98  ....GGGGGGGGGGGG
	defb 00eh,070h,029h,0a0h,00bh,04ah,03dh,0c2h,00fh,079h,039h,0a4h,00eh,07bh,035h,0c2h	; 4ea8  .p)..J=..y9..{5.
	defb 00eh,039h,039h,0e6h,00eh,03dh,038h,0c2h,012h,01dh,019h,0e6h,01ch,019h,068h,0c4h	; 4eb8  .99..=8.......h.
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,095h,055h,055h,055h	; 4ec8  .............UUU
	defb 0aah,0aah,082h,0aah,095h,055h,039h,055h,0aah,0aah,07ah,0aah,095h,050h,070h,000h	; 4ed8  .....U9U..z..Pp.
	defb 0aah,0abh,0ffh,0ffh,095h,053h,0f0h,011h,0aah,0a8h,0efh,0e6h,095h,055h,0deh,0f7h	; 4ee8  .....S.......U..
	defb 0aah,0a9h,0dch,077h,095h,055h,0dch,077h,0aah,0a9h,0deh,0f7h,095h,055h,0efh,0eeh	; 4ef8  ...w.U.w.....U..
	defb 0aah,081h,0f0h,01eh,095h,05eh,0feh,0fdh,0aah,080h,07eh,0f8h,095h,055h,01eh,0e5h	; 4f08  .....^....~..U..
	defb 0aah,0aah,0a0h,00ah,095h,055h,055h,055h,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 4f18  .....UUU........
	defb 007h,007h,007h,007h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4f28  ....FFFFFFFFFFFF
	defb 039h,0c0h,039h,0a0h,049h,0c0h,03dh,0d1h,07bh,041h,039h,0a2h,07bh,0c2h,03ch,0d3h	; 4f38  9.9.I.=.{A9.{.<.
	defb 071h,083h,038h,0e2h,0f1h,0c2h,038h,0d3h,083h,083h,038h,0e2h,061h,042h,070h,053h	; 4f48  q.8...8...8.aBpS
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,055h,055h,055h,052h	; 4f58  ............UUUR
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,052h,0aah,0aah,0aah,0aah,055h,055h,055h,052h	; 4f68  ....UUUR....UUUR
	defb 02ah,0aah,0aah,0aah,005h,001h,055h,052h,0fah,0feh,0aah,0aah,0bdh,0efh,055h,052h	; 4f78  *.....UR......UR
	defb 01dh,0c7h,00ah,0aah,01dh,0c6h,021h,052h,0bdh,0edh,024h,0aah,0f8h,0feh,0a9h,052h	; 4f88  ......!R..$....R
	defb 000h,000h,070h,0aah,0ffh,0ffh,0feh,052h,000h,020h,070h,0aah,055h,054h,0a9h,052h	; 4f98  ..p....R. p.UT.R
	defb 0aah,0a9h,024h,0aah,055h,054h,0a9h,052h,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 4fa8  ..$.UT.R........
	defb 007h,007h,007h,007h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4fb8  ....FFFFFFFFFFFF
	defb 0ffh,080h,00fh,0ffh,080h,01dh,080h,000h,0aah,047h,0e2h,0aah,094h,08fh,0a5h,040h	; 4fc8  .........G.....@
	defb 0a0h,004h,040h,03ch,095h,0d8h,0e7h,014h,0a0h,018h,059h,08ch,094h,041h,03ch,064h	; 4fd8  ..@<......Y..A<d
	defb 0aah,00fh,0eeh,012h,095h,019h,0fbh,009h,0aah,093h,0fdh,008h,095h,026h,0feh,011h	; 4fe8  .............&..
	defb 0aah,026h,07eh,042h,095h,02ch,095h,011h,0aah,02ch,041h,012h,095h,02ch,01ah,019h	; 4ff8  .&~B.,...,A..,..
	defb 0aah,028h,022h,018h,095h,029h,014h,02ch,0aah,058h,088h,00eh,094h,051h,044h,00bh	; 5008  .("..).,.X...QD.
	defb 0aah,032h,0a6h,005h,094h,0b1h,044h,0f2h,0a8h,0a2h,0a5h,0c1h,094h,0a5h,04bh,0feh	; 5018  .2....D.......K.
	defb 0a8h,04ah,08bh,0f8h,095h,045h,049h,0ffh,0a8h,0cah,080h,07fh,093h,095h,044h,00ah	; 5028  .J...EI.......D.
	defb 0a7h,08ah,0a0h,000h,08fh,045h,051h,001h,09ch,000h,000h,02ch,0c0h,07fh,0feh,000h	; 5038  .....EQ....,....
	defb 045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 5048  EEEEEEEEEEEEEEEE
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,001h,0aah,0aah,0aah,0a9h,010h,019h,04ch,005h	; 5058  ..............L.
	defb 0f3h,089h,0c8h,0f9h,0d0h,019h,04ch,015h,0b3h,089h,0c8h,0f9h,0d3h,040h,00ch,005h	; 5068  ......L......@..
	defb 0aah,000h,0fah,0a9h,054h,01ch,055h,055h,0a8h,06eh,02ah,0a9h,050h,0feh,015h,055h	; 5078  ....T.UU.n*.P..U
	defb 0a3h,067h,00ah,0a9h,047h,0c7h,095h,055h,08bh,083h,08ah,0a9h,017h,029h,0c5h,055h	; 5088  .g..G..U.....).U
	defb 02eh,001h,0c2h,0a9h,04ch,044h,0e5h,055h,098h,080h,0e2h,0a9h,031h,012h,071h,055h	; 5098  ....LD.U....1.qU
	defb 0a2h,028h,0b0h,0a9h,0c4h,054h,058h,055h,070h,02ah,02ch,029h,07ch,001h,006h,015h	; 50a8  .(...TXUp*,)|...
	defb 042h,080h,013h,001h,0bfh,0f4h,019h,081h,0ffh,0dah,09ch,071h,0a0h,035h,00bh,0c1h	; 50b8  B..........q.5..
	defb 001h,0c0h,008h,001h,0a4h,000h,040h,015h,000h,000h,000h,001h,001h,0ffh,0ffh,0ffh	; 50c8  ......@.........
	defb 045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 50d8  EEEEEEEEEEEEEEEE
	defb 0f8h,03fh,0ffh,07fh,0f7h,0dfh,0feh,0bfh,0eah,02fh,0fch,0dfh,0f5h,0cfh,0fah,0afh	; 50e8  .?......./......
	defb 0e8h,0afh,0fbh,06fh,0e3h,0dfh,0fah,0afh,0f6h,05dh,0fbh,0e7h,0ebh,082h,0f3h,0e3h	; 50f8  ...o.....]......
	defb 014h,056h,009h,0c8h,0aah,0a2h,0dah,015h,055h,014h,035h,02ch,020h,0a8h,0b2h,04dh	; 5108  .V......U.5, ..M
	defb 044h,044h,0bdh,03dh,092h,0a8h,01ah,0d1h,054h,041h,0a0h,0edh,0f0h,08ah,0cfh,059h	; 5118  DD.=....TA.....Y
	defb 009h,001h,055h,094h,0d2h,0edh,0afh,06dh,015h,051h,090h,0aeh,022h,0a3h,00fh,086h	; 5128  ..U....m.Q.."...
	defb 003h,0e3h,0d4h,09eh,025h,0e1h,0e7h,07dh,001h,0dah,0f0h,079h,0eeh,035h,03ah,0a6h	; 5138  ....%..}...y.5:.
	defb 01bh,0fch,02dh,0c0h,059h,0eeh,05dh,0cah,033h,0e6h,05fh,0aah,04bh,0eeh,04dh,0aah	; 5148  ..-.Y.].3._.K.M.
	defb 057h,0e5h,05fh,022h,039h,099h,044h,02ah,036h,03ch,01ah,0c0h,0cdh,0c9h,0dch,0efh	; 5158  W._"9.D*6<......
	defb 005h,005h,005h,005h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5168  ................
	defb 0ffh,0f6h,0ffh,0ffh,0f8h,02ch,0ffh,0ffh,0f0h,00ah,0e0h,0ffh,0f2h,096h,0d7h,07fh	; 5178  .....,..........
	defb 0f5h,056h,0aah,0bfh,0f7h,0d3h,035h,07fh,0f2h,0cfh,01fh,07fh,0ebh,09eh,0afh,03fh	; 5188  .V....5........?
	defb 018h,03ch,00eh,0c0h,0b5h,073h,071h,0afh,026h,0f0h,0dfh,0e0h,06eh,0aah,0cfh,072h	; 5198  .<...sq.&...n..r
	defb 04ch,0e9h,090h,032h,072h,0cah,04ah,072h,034h,0e8h,0a0h,02ah,056h,009h,0ceh,08ah	; 51a8  L..2r.Jr4..*V...
	defb 000h,061h,092h,040h,0ddh,06eh,06dh,08fh,022h,090h,05ah,080h,008h,0a2h,04fh,080h	; 51b8  .a.@.nm.".Z...O.
	defb 095h,053h,068h,080h,01fh,021h,057h,040h,06eh,0d0h,028h,0a0h,0b1h,0efh,055h,057h	; 51c8  .Sh..!W@n.(...UW
	defb 0dbh,0b0h,02ah,0a8h,0cfh,034h,095h,051h,0b2h,0d5h,04ah,089h,075h,064h,095h,025h	; 51d8  ..*..4.Q..J.ud.%
	defb 095h,055h,00ah,0a9h,0aah,015h,084h,02eh,001h,080h,01ah,0c0h,0dbh,0dfh,0dch,0efh	; 51e8  .U..............
	defb 005h,005h,005h,005h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 51f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5208  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5218  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5228  ................
	defb 000h,000h,000h,000h,000h,000h,05eh,000h,000h,000h,0fdh,000h,000h,000h,002h,000h	; 5238  ......^.........
	defb 000h,000h,0ddh,000h,000h,001h,0b0h,080h,000h,000h,004h,000h,000h,000h,088h,080h	; 5248  ................
	defb 000h,000h,022h,000h,000h,000h,0ddh,000h,000h,000h,0fch,000h,000h,000h,059h,000h	; 5258  .."...........Y.
	defb 000h,000h,033h,040h,000h,001h,046h,0d0h,000h,002h,06eh,0a8h,000h,005h,03dh,0f0h	; 5268  ..3@..F...n...=.
	defb 000h,00eh,09bh,0ach,000h,00dh,047h,0b6h,000h,01eh,0afh,0deh,000h,01fh,06fh,0ddh	; 5278  ......G.......o.
	defb 046h,046h,046h,046h,046h,046h,045h,046h,046h,047h,047h,047h,046h,045h,045h,005h	; 5288  FFFFFFEFFGGGFEE.
	defb 000h,000h,000h,015h,000h,000h,000h,03ah,000h,000h,000h,055h,000h,000h,000h,0e8h	; 5298  .......:...U....
	defb 000h,000h,000h,051h,000h,002h,0f0h,0e0h,000h,007h,0e8h,055h,000h,000h,010h,008h	; 52a8  ...Q.......U....
	defb 000h,005h,048h,007h,000h,00ah,084h,003h,000h,000h,060h,003h,000h,001h,034h,003h	; 52b8  ..H.......`...4.
	defb 000h,005h,0f0h,003h,000h,006h,0e8h,005h,000h,007h,0e0h,01fh,000h,002h,0c8h,0beh	; 52c8  ................
	defb 000h,001h,09bh,0bch,000h,00ah,036h,0b8h,000h,013h,077h,050h,000h,029h,0efh,040h	; 52d8  ......6...wP.).@
	defb 000h,074h,0ddh,080h,000h,06ah,03dh,000h,000h,0f5h,07eh,000h,000h,0fbh,0feh,000h	; 52e8  .t...j=...~.....
	defb 000h,06fh,0fch,000h,001h,092h,0adh,000h,003h,0ddh,0fdh,000h,003h,00ah,0d0h,000h	; 52f8  .o..............
	defb 002h,081h,022h,000h,007h,010h,000h,000h,007h,000h,000h,000h,00ch,000h,000h,000h	; 5308  ..".............
	defb 046h,046h,046h,042h,046h,047h,047h,007h,046h,046h,006h,007h,047h,046h,006h,046h	; 5318  FFFBFGG.FF..GF.F
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5328  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5338  ................
	defb 000h,000h,000h,000h,080h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 5348  ................
	defb 0c0h,000h,000h,000h,080h,07ah,000h,000h,000h,0bfh,000h,000h,000h,040h,000h,000h	; 5358  .....z.......@..
	defb 000h,0bfh,000h,000h,001h,00fh,080h,000h,000h,030h,000h,000h,001h,064h,000h,000h	; 5368  .........0...d..
	defb 000h,07dh,000h,000h,000h,0bbh,000h,000h,000h,039h,000h,000h,000h,096h,000h,000h	; 5378  .}.......9......
	defb 002h,0cch,000h,000h,00bh,060h,080h,000h,015h,072h,040h,000h,02fh,0bch,0a0h,000h	; 5388  .....`...r@./...
	defb 015h,0d9h,070h,000h,06dh,0e2h,0b0h,000h,07bh,0f5h,078h,000h,0dbh,0feh,0f8h,000h	; 5398  ..p.m...{.x.....
	defb 046h,046h,046h,046h,007h,045h,046h,046h,047h,047h,047h,046h,045h,045h,005h,046h	; 53a8  FFFF.EFFGGGFEE.F
	defb 000h,01dh,0efh,0cfh,000h,03ah,045h,087h,000h,07bh,0afh,0a1h,000h,061h,052h,007h	; 53b8  .....:E..{...aR.
	defb 000h,050h,024h,007h,000h,0e2h,000h,04fh,000h,0e0h,000h,046h,001h,0c0h,000h,002h	; 53c8  .P$....O...F....
	defb 000h,006h,08dh,010h,002h,00bh,0b6h,0a4h,005h,02eh,0dfh,042h,006h,0f7h,07fh,080h	; 53d8  ...........B....
	defb 002h,07eh,0cbh,045h,002h,0b7h,0edh,0a0h,000h,0dbh,07bh,001h,000h,07fh,0fdh,0a2h	; 53e8  .~.E......{.....
	defb 000h,05eh,0d7h,040h,000h,034h,07ah,082h,000h,07ah,0f7h,040h,000h,017h,0bah,08ah	; 53f8  .^.@.4z..z.@....
	defb 000h,01dh,06dh,000h,000h,02fh,0f8h,008h,000h,005h,0b2h,0a0h,000h,000h,000h,000h	; 5408  ..m../..........
	defb 000h,000h,0ffh,000h,000h,004h,00ah,020h,000h,00ah,09fh,050h,000h,004h,08fh,000h	; 5418  ....... ...P....
	defb 000h,008h,097h,050h,000h,004h,08fh,020h,000h,008h,097h,050h,000h,004h,08fh,020h	; 5428  ...P... ...P... 
	defb 045h,045h,045h,005h,047h,044h,044h,004h,046h,044h,044h,004h,046h,041h,046h,001h	; 5438  EEE.GDD.FDD.FAF.
	defb 000h,0a6h,0cdh,000h,00bh,0dbh,0b6h,0a0h,02eh,0aeh,0dfh,048h,057h,0f7h,07fh,080h	; 5448  ...........HW...
	defb 07eh,0feh,0cbh,044h,037h,0b7h,0edh,0a0h,05bh,0dbh,07bh,001h,0ffh,0ffh,0fdh,0a2h	; 5458  ~..D7...[.{.....
	defb 05eh,0deh,0d7h,040h,0b5h,074h,07ah,091h,07ah,0fah,0f7h,041h,0f7h,077h,0bah,080h	; 5468  ^..@.tz.z..A.w..
	defb 07dh,0ddh,06dh,000h,0bfh,0efh,0f8h,00ah,055h,0f5h,0b0h,000h,03ah,000h,000h,000h	; 5478  }.m.....U...:...
	defb 07eh,0ffh,0ffh,044h,02ah,02ah,050h,010h,01eh,0ffh,0f9h,008h,014h,0ffh,0f1h,010h	; 5488  ~..D**P.........
	defb 002h,0ffh,0e9h,040h,000h,0ffh,0f1h,000h,000h,0ffh,0e9h,000h,000h,0ffh,0f1h,000h	; 5498  ...@............
	defb 000h,0ffh,0e9h,010h,000h,0ffh,0d1h,020h,000h,0ffh,0e9h,010h,000h,0ffh,0c1h,020h	; 54a8  ....... ....... 
	defb 000h,0ffh,0e9h,050h,000h,0ffh,0d1h,020h,000h,0ffh,0a3h,040h,000h,07fh,0feh,020h	; 54b8  ...P... ...@... 
	defb 044h,044h,004h,004h,044h,044h,004h,004h,044h,046h,006h,004h,046h,046h,006h,001h	; 54c8  DD..DD..DF..FF..
	defb 0f3h,0ffh,0b8h,000h,0e1h,0aah,05ch,000h,085h,0fdh,0deh,000h,0e0h,05ah,086h,000h	; 54d8  ......\......Z..
	defb 0e0h,024h,00ah,000h,0f2h,000h,047h,000h,062h,000h,007h,000h,040h,000h,003h,080h	; 54e8  .$....G.b...@...
	defb 006h,08dh,010h,000h,00bh,0b6h,0a4h,040h,02eh,0dfh,042h,0a0h,0f7h,07fh,080h,060h	; 54f8  .......@..B....`
	defb 07eh,0cbh,044h,040h,0b7h,0edh,0a0h,040h,0dbh,07bh,001h,000h,07fh,0fdh,0a2h,000h	; 5508  ~.D@...@.{......
	defb 05eh,0d7h,040h,000h,034h,07ah,082h,000h,07ah,0f7h,040h,000h,017h,0bah,08ah,000h	; 5518  ^.@.4z..z.@.....
	defb 01dh,06dh,000h,000h,02fh,0f8h,008h,000h,005h,0b2h,0a0h,000h,000h,000h,000h,000h	; 5528  .m../...........
	defb 000h,0ffh,000h,000h,004h,050h,020h,000h,00ah,0f9h,050h,000h,000h,0f1h,020h,000h	; 5538  .....P ...P... .
	defb 00ah,0e9h,010h,000h,004h,0f1h,020h,000h,00ah,0e9h,010h,000h,004h,0f1h,020h,000h	; 5548  ...... ....... .
	defb 045h,045h,005h,005h,044h,044h,004h,007h,044h,044h,004h,046h,041h,046h,001h,046h	; 5558  EE..DD..DD.FAF.F
	defb 000h,00ah,097h,010h,000h,004h,08bh,020h,000h,008h,097h,010h,000h,004h,083h,020h	; 5568  ....... ....... 
	defb 000h,00ah,097h,050h,000h,004h,08bh,020h,000h,002h,0c5h,040h,000h,004h,07eh,020h	; 5578  ...P... ...@..~ 
	defb 000h,002h,000h,040h,000h,004h,02ch,020h,000h,002h,018h,040h,000h,004h,018h,020h	; 5588  ...@.., ...@... 
	defb 000h,000h,000h,0c0h,000h,00eh,04ah,038h,000h,03eh,097h,07ch,000h,000h,000h,000h	; 5598  ......J8.>.|....
	defb 0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,07fh,0ffh,0ffh,0feh,040h,000h,000h,002h	; 55a8  ............@...
	defb 057h,0ffh,0ffh,0fah,04fh,0e0h,00fh,0fah,057h,0c0h,007h,0fah,04fh,0cfh,0c7h,0fah	; 55b8  W...O...W...O...
	defb 05fh,0ffh,087h,0fah,04fh,0feh,00fh,0fah,05fh,0f0h,01fh,0fah,04fh,0e0h,0ffh,0fah	; 55c8  _...O..._...O...
	defb 05fh,0c3h,0ffh,0fah,04fh,0c0h,007h,0fah,05fh,0c0h,007h,0fah,04fh,0ffh,0ffh,0fah	; 55d8  _...O..._...O...
	defb 046h,041h,046h,001h,046h,041h,046h,001h,047h,057h,057h,047h,047h,057h,057h,047h	; 55e8  FAF.FAF.GWWGGWWG
	defb 000h,000h,000h,040h,000h,01fh,0d0h,020h,000h,000h,000h,040h,000h,007h,040h,020h	; 55f8  ...@... ...@..@ 
	defb 000h,000h,000h,000h,000h,03fh,054h,0f0h,000h,0fah,08ah,07ch,000h,000h,000h,000h	; 5608  .....?T....|....
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,001h	; 5618  ................
	defb 095h,07fh,0ffh,0fdh,0abh,0ffh,0ffh,0fdh,097h,0ffh,0ffh,0fdh,0afh,0ffh,0ffh,0fdh	; 5628  ................
	defb 09fh,0feh,03fh,0fdh,0afh,0fch,03fh,0fdh,09fh,0f8h,03fh,0fdh,0afh,0f8h,03fh,0fdh	; 5638  ..?...?...?...?.
	defb 09fh,0f8h,03fh,0fdh,0afh,0feh,03fh,0fdh,09fh,0feh,03fh,0fdh,0bfh,0feh,03fh,0fdh	; 5648  ..?...?...?...?.
	defb 09fh,0feh,03fh,0fdh,0bfh,0f8h,00fh,0fdh,09fh,0f8h,00fh,0fdh,0bfh,0f8h,00fh,0fdh	; 5658  ..?.............
	defb 09fh,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh,0fdh	; 5668  ................
	defb 046h,046h,006h,001h,047h,047h,047h,047h,047h,057h,057h,047h,047h,057h,057h,047h	; 5678  FF..GGGGGWWGGWWG
	defb 008h,0e9h,050h,000h,004h,0d1h,020h,000h,008h,0e9h,010h,000h,004h,0c1h,020h,000h	; 5688  ..P... ....... .
	defb 00ah,0e9h,050h,000h,004h,0d1h,020h,000h,002h,0a3h,040h,000h,004h,07eh,020h,000h	; 5698  ..P... ...@..~ .
	defb 002h,000h,040h,000h,004h,034h,020h,000h,002h,018h,040h,000h,004h,018h,020h,000h	; 56a8  ..@..4 ...@... .
	defb 003h,000h,000h,000h,01ch,052h,070h,000h,03eh,0e9h,07ch,000h,000h,000h,000h,000h	; 56b8  .....Rp.>.|.....
	defb 07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h,07fh,0ffh,0ffh,0feh,040h,000h,000h,002h	; 56c8  ............@...
	defb 04bh,0ffh,0ffh,0fah,057h,0e0h,00fh,0fah,04fh,0c0h,007h,0fah,057h,0cfh,0e7h,0fah	; 56d8  K...W...O...W...
	defb 04fh,0ffh,0e7h,0fah,057h,0fch,007h,0fah,04fh,0fch,007h,0fah,05fh,0ffh,0e7h,0fah	; 56e8  O...W...O..._...
	defb 04fh,0cfh,0e7h,0fah,05fh,0c0h,007h,0fah,05fh,0e0h,00fh,0fah,05fh,0ffh,0ffh,0fah	; 56f8  O..._..._..._...
	defb 041h,046h,001h,046h,041h,046h,001h,046h,047h,057h,057h,047h,047h,057h,057h,047h	; 5708  AF.FAF.FGWWGGWWG
	defb 0c0h,009h,0c0h,009h,078h,055h,078h,055h,0ffh,0a9h,0ffh,0a9h,07fh,0d1h,07fh,0d1h	; 5718  ....xUxU........
	defb 07fh,0e1h,07fh,0e1h,03fh,0c9h,03fh,0c9h,07fh,0a1h,07fh,0a1h,0bbh,0d5h,0bbh,0d5h	; 5728  ....?.?.........
	defb 07fh,0e1h,07fh,0e1h,07fh,0d1h,07fh,0d1h,0ffh,0e9h,0ffh,0e9h,07eh,0d1h,07eh,0d1h	; 5738  ............~.~.
	defb 07fh,0a1h,07fh,0a1h,0ffh,0c1h,0ffh,0c1h,07fh,089h,07fh,089h,03fh,055h,03fh,055h	; 5748  ............?U?U
	defb 07fh,0e9h,07fh,0e9h,0bfh,0d1h,0bfh,0d1h,07fh,0a9h,077h,0a9h,0ffh,0c1h,0ffh,0c1h	; 5758  ..........w.....
	defb 07fh,0e1h,07fh,0e1h,07fh,0d5h,07fh,0d5h,0fdh,0e1h,0fdh,0e1h,07fh,0a9h,07fh,0a9h	; 5768  ................
	defb 03fh,0c1h,03fh,0c1h,07fh,089h,07fh,089h,0ffh,055h,0ffh,055h,066h,0a9h,06eh,0a9h	; 5778  ?.?......U.Uf.n.
	defb 0ffh,011h,0ffh,011h,07ah,0a9h,07ah,0a9h,05ch,051h,054h,051h,000h,000h,000h,000h	; 5788  ....z.z.\QTQ....
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5798  GGGGGGGGGGGGGGGG
	defb 07fh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh	; 57a8  ................
	defb 0fch,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh	; 57b8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,0efh	; 57c8  ................
	defb 0feh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,07fh,0ffh,0ffh,0feh,03fh,0f7h	; 57d8  ..............?.
	defb 0ffh,0bfh,07fh,0ffh,07fh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 57e8  ................
	defb 0fdh,0ffh,0ffh,0ffh,0fch,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh	; 57f8  ................
	defb 0ffh,0fbh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh	; 5808  ................
	defb 0ffh,0ffh,0ffh,0efh,0feh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 5818  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5828  ................
	defb 00eh,070h,029h,0a0h,00bh,04ah,03dh,0c2h,00fh,079h,039h,0a4h,00eh,07bh,035h,0c2h	; 5838  .p)..J=..y9..{5.
	defb 00eh,039h,039h,0e6h,00eh,03dh,038h,0c2h,012h,01dh,019h,0e6h,01ch,019h,068h,0c4h	; 5848  .99..=8.......h.
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0aah,0aah,0a8h,0c0h	; 5858  ................
	defb 080h,000h,001h,000h,0aah,0aah,0a2h,000h,080h,000h,004h,000h,0aah,000h,000h,000h	; 5868  ................
	defb 080h,03fh,0ffh,0ffh,0aah,03fh,032h,041h,080h,03fh,012h,04ch,0aah,03fh,012h,04ch	; 5878  .?...?2A.?.L.?.L
	defb 080h,03fh,022h,041h,0aah,03fh,022h,04fh,080h,03fh,032h,04fh,0aah,03fh,032h,04fh	; 5888  .?"A.?"O.?2O.?2O
	defb 080h,03fh,0ffh,0ffh,0aah,000h,000h,000h,080h,000h,004h,000h,0aah,0aah,0a2h,000h	; 5898  .?..............
	defb 080h,000h,001h,000h,0aah,0aah,0a8h,0c0h,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 58a8  ................
	defb 007h,007h,007h,007h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 58b8  ....EEEEEEEEEEEE
	defb 039h,0c0h,039h,0a0h,049h,0c0h,03dh,0d1h,07bh,041h,039h,0a2h,07bh,0c2h,03ch,0d3h	; 58c8  9.9.I.=.{A9.{.<.
	defb 071h,083h,038h,0e2h,0f1h,0c2h,038h,0d3h,083h,083h,038h,0e2h,061h,042h,070h,053h	; 58d8  q.8...8...8.aBpS
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,006h,02ah,0aah,0aah	; 58e8  .............*..
	defb 001h,000h,000h,002h,000h,08ah,0aah,0aah,000h,040h,000h,002h,000h,000h,000h,0aah	; 58f8  .........@......
	defb 0ffh,0ffh,0f8h,002h,0c3h,033h,0f8h,0aah,099h,013h,0f8h,002h,099h,013h,0f8h,0aah	; 5908  .....3..........
	defb 099h,023h,0f8h,002h,099h,023h,0f8h,0aah,099h,033h,0f8h,002h,0c3h,033h,0f8h,0aah	; 5918  .#...#...3...3..
	defb 0ffh,0ffh,0f8h,002h,000h,000h,000h,0aah,000h,040h,000h,002h,000h,08ah,0aah,0aah	; 5928  .........@......
	defb 001h,000h,000h,002h,006h,02ah,0aah,0aah,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 5938  .....*..........
	defb 007h,007h,007h,007h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 5948  ....EEEEEEEEEEEE
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0ffh,07fh,0ffh,0fdh,0ffh,0ffh	; 5958  ................
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0f7h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5968  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0aah,062h,0aah,0aah	; 5978  .............b..
	defb 095h,095h,055h,055h,0abh,002h,0aah,0aah,096h,055h,055h,055h,0ach,000h,00ah,0aah	; 5988  ..UU.....UUU....
	defb 088h,093h,0c4h,004h,098h,094h,091h,0f1h,099h,029h,026h,00ah,098h,0c7h,088h,0a2h	; 5998  .........)&.....
	defb 098h,000h,011h,055h,0ach,07ch,0a2h,0a4h,097h,08fh,020h,008h,0a8h,020h,04ch,0e9h	; 59a8  ...U.|.... .. L.
	defb 095h,055h,057h,03ah,0aah,0aah,052h,055h,095h,055h,066h,055h,0aah,0aah,0bbh,08bh	; 59b8  .UW:..RU.UfU....
	defb 095h,055h,040h,050h,0aah,0aah,0aah,0aah,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 59c8  .U@P............
	defb 007h,007h,007h,007h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; 59d8  ....WWWWWWWWWWWW
	defb 0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh	; 59e8  ................
	defb 0ffh,0ffh,0cfh,0efh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 59f8  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,0aah,0aah,0aah,0aah	; 5a08  ................
	defb 055h,055h,041h,052h,0aah,0aah,09eh,02ah,055h,055h,07bh,092h,0aah,0aah,0f6h,0cah	; 5a18  UUAR...*UU{.....
	defb 055h,054h,0ech,0e2h,00ah,0a9h,0ebh,06ah,085h,054h,037h,062h,062h,0a9h,0c3h,00ah	; 5a28  UT.....j.T7bb...
	defb 095h,053h,0e2h,062h,022h,00eh,078h,0f2h,014h,0ffh,0ffh,062h,0c9h,01fh,0fch,00ah	; 5a38  .S.b".x....b....
	defb 094h,047h,0c0h,052h,02ah,090h,032h,0aah,015h,058h,0c5h,052h,0aah,0afh,02ah,0aah	; 5a48  .G.R*.2..X.R..*.
	defb 015h,050h,055h,052h,0aah,0aah,0a8h,0aah,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 5a58  .PUR............
	defb 007h,007h,007h,007h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h,057h	; 5a68  ....WWWWWWWWWWWW
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0ffh,07fh,07fh,0fdh,0ffh,0ffh	; 5a78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0f7h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5a88  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0bfh,0ffh,0ffh,0ffh	; 5a98  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5aa8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5ab8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5ac8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5ad8  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5ae8  ................
	defb 007h,007h,007h,007h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5af8  ....GGGGGGGGGGGG
	defb 0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh	; 5b08  ................
	defb 0ffh,0ffh,0cfh,0efh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b18  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,0ffh,0ffh,0ffh,0fah	; 5b28  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 5b38  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 5b48  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 5b58  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 5b68  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 5b78  ................
	defb 007h,007h,007h,007h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5b88  ....GGGGGGGGGGGG
	defb 07fh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh	; 5b98  ................
	defb 0fch,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h	; 5ba8  ................
	defb 0beh,0ffh,0d7h,0feh,0feh,08dh,0d7h,0feh,0feh,0bfh,0d7h,0feh,0feh,0afh,0d7h,0feh	; 5bb8  ................
	defb 0feh,0f7h,0d7h,0feh,0feh,0ffh,0d7h,0feh,0feh,0ffh,0d7h,0feh,0feh,0dfh,0d7h,0feh	; 5bc8  ................
	defb 0feh,0ffh,0d7h,0feh,07eh,0ffh,0d7h,0feh,0feh,0ffh,0d7h,0feh,0feh,0ffh,0d7h,0feh	; 5bd8  ....~...........
	defb 0feh,0ffh,0d7h,0feh,0feh,0ffh,0d7h,0feh,0feh,0ffh,0d7h,0feh,0feh,0ffh,0d7h,0feh	; 5be8  ................
	defb 0feh,000h,000h,000h,0bdh,0ffh,0ffh,0feh,0feh,000h,000h,000h,0ffh,0f6h,0d5h,042h	; 5bf8  ...............B
	defb 0ffh,0ffh,0feh,0adh,0feh,0ffh,0efh,0f7h,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 5c08  ................
	defb 007h,007h,007h,007h,007h,07dh,045h,045h,007h,045h,045h,045h,007h,007h,007h,007h	; 5c18  .....}EE.EEE....
	defb 000h,000h,0bfh,0ffh,02dh,0a6h,07fh,0ffh,05fh,0dbh,05fh,07fh,03dh,07dh,07fh,0ffh	; 5c28  ....-..._._.=}..
	defb 05eh,0b8h,03fh,0ffh,03bh,0ddh,077h,0feh,07fh,0f6h,05fh,0ffh,026h,0edh,02fh,0ffh	; 5c38  ^.?.;.w..._.&./.
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0bfh,0ffh,0ffh,0ffh	; 5c48  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5c58  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5c68  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5c78  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 5c88  ................
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5c98  ................
	defb 006h,006h,007h,007h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5ca8  ....GGGGGGGGGGGG
	defb 036h,0aah,0beh,0ffh,05bh,0f5h,05fh,0ffh,07fh,0beh,07fh,0ffh,03dh,0ddh,03fh,0ffh	; 5cb8  6...[._.....=.?.
	defb 05ch,0feh,077h,0ffh,037h,0fbh,07fh,0f7h,07fh,0eeh,07fh,0ffh,02ah,098h,0bfh,0ffh	; 5cc8  \.w.7.......*...
	defb 000h,001h,0ffh,0ffh,05ch,0aah,0ffh,0ffh,03eh,05fh,0ffh,0cfh,05ah,0afh,0ffh,0efh	; 5cd8  ....\...>_..Z...
	defb 03eh,07fh,0efh,0ffh,06ah,0ffh,0ffh,0fdh,052h,07fh,0ffh,0ffh,03ch,000h,0ffh,0f7h	; 5ce8  >...j...R...<...
	defb 001h,0b2h,07fh,0ffh,02bh,049h,07eh,0ffh,05fh,0fdh,07fh,0ffh,03fh,0f9h,07fh,0ffh	; 5cf8  ....+I~._...?...
	defb 07dh,0e9h,07fh,0ffh,03ch,0c1h,077h,0ffh,05fh,082h,07fh,0f7h,036h,0d0h,0ffh,0ffh	; 5d08  }...<.w._...6...
	defb 000h,00bh,07fh,0ffh,038h,055h,0ffh,0ffh,055h,03fh,0ffh,0ffh,07eh,05fh,0ffh,0cfh	; 5d18  ....8U..U?..~_..
	defb 03dh,03bh,0ffh,0efh,03eh,07dh,0efh,0ffh,05dh,03fh,0ffh,0fdh,03ah,07fh,0ffh,0ffh	; 5d28  =;..>}..]?..:...
	defb 006h,006h,007h,007h,006h,007h,007h,007h,006h,006h,007h,007h,006h,007h,007h,007h	; 5d38  ................
	defb 07fh,07dh,055h,06ch,0ffh,0fah,0afh,0dah,0ffh,0feh,07dh,0feh,0fdh,0fch,0bbh,0bch	; 5d48  .}Ul......}.....
	defb 0feh,0eeh,07fh,03ah,0ffh,0feh,0dfh,0ech,0ffh,0feh,077h,0feh,0ffh,0fdh,019h,054h	; 5d58  ...:......w....T
	defb 0bfh,0ffh,080h,000h,0ffh,0ffh,055h,03ah,0ffh,0ffh,0fah,07ch,0ffh,0ffh,0f5h,05ah	; 5d68  ......U:...|...Z
	defb 0feh,0f7h,0feh,07ch,0ffh,0ffh,0ffh,056h,0ffh,0ffh,0feh,04ah,0ffh,0ffh,000h,03ch	; 5d78  ...|...V...J...<
	defb 0ffh,0feh,04dh,080h,07fh,07eh,092h,0d4h,0ffh,0feh,0bfh,0fah,0ffh,0feh,09fh,0fch	; 5d88  ..M..~..........
	defb 0fdh,0feh,097h,0beh,0fch,0eeh,083h,03ch,0ffh,0feh,041h,0fah,0ffh,0ffh,00bh,06ch	; 5d98  .......<..A....l
	defb 0ffh,0feh,0d0h,000h,0bfh,0ffh,0aah,01ch,0ffh,0ffh,0fch,0aah,0ffh,0ffh,0fah,07eh	; 5da8  ...............~
	defb 0ffh,0ffh,0dch,0bch,0feh,0f7h,0beh,07ch,0ffh,0ffh,0fch,0bah,0ffh,0ffh,0feh,05ch	; 5db8  .......|.......\
	defb 007h,007h,006h,006h,007h,007h,007h,006h,007h,007h,006h,006h,007h,007h,007h,006h	; 5dc8  ................
	defb 0ffh,0fdh,000h,000h,0f7h,0feh,065h,0b4h,0ffh,0fah,0dbh,0fah,0ffh,0feh,0beh,0bch	; 5dd8  ......e.........
	defb 0ffh,0fch,01dh,07ah,0ffh,0eeh,0bbh,0dch,0ffh,0fah,06fh,0feh,0ffh,0f4h,0b7h,064h	; 5de8  ...z......o....d
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,0ffh,0ffh,0ffh,0fah	; 5df8  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 5e08  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 5e18  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 5e28  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 5e38  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 5e48  ................
	defb 007h,007h,006h,006h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5e58  ....GGGGGGGGGGGG
	defb 000h,000h,000h,000h,0cch,001h,0ffh,0e6h,0dch,003h,0ffh,0f6h,0d8h,003h,080h,036h	; 5e68  ...............6
	defb 0d8h,003h,080h,036h,0dfh,0ffh,080h,076h,0cfh,0ffh,000h,066h,0c0h,000h,000h,006h	; 5e78  ...6...v...f....
	defb 0dfh,0ffh,0ffh,0e6h,0dfh,0ffh,0ffh,0f6h,0c0h,000h,000h,036h,0c0h,000h,000h,036h	; 5e88  ...........6...6
	defb 0c0h,000h,000h,036h,0dfh,0ffh,0ffh,0f6h,0dfh,0ffh,0ffh,0e6h,0c0h,000h,000h,006h	; 5e98  ...6............
	defb 0c7h,0fch,07fh,0c6h,0cfh,0feh,0ffh,0e6h,0dch,003h,080h,076h,0d8h,003h,080h,036h	; 5ea8  ...........v...6
	defb 0d8h,003h,080h,036h,0dfh,0ffh,0ffh,0f6h,0dfh,0ffh,0ffh,0f6h,0c0h,000h,000h,006h	; 5eb8  ...6............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 5ec8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ed8  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5ee8  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,018h,00fh,0fch,018h,018h,00fh,0fch,018h,018h,000h,000h,018h	; 5ef8  ................
	defb 018h,00ch,00ch,018h,018h,00fh,03ch,018h,018h,003h,0f0h,018h,018h,003h,0f0h,018h	; 5f08  ......<.........
	defb 018h,00fh,03ch,018h,018h,00ch,00ch,018h,018h,000h,000h,018h,018h,007h,0fch,018h	; 5f18  ..<.............
	defb 018h,00fh,0fch,018h,018h,00ch,0c0h,018h,018h,00fh,0fch,018h,018h,007h,0fch,018h	; 5f28  ................
	defb 018h,000h,000h,018h,018h,00ch,000h,018h,018h,00ch,000h,018h,018h,00fh,0fch,018h	; 5f38  ................
	defb 018h,00fh,0fch,018h,018h,00ch,000h,018h,018h,00ch,000h,018h,018h,000h,000h,018h	; 5f48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 5f58  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5f68  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5f78  FFFFFFFFFFFFFFFF
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0c0h,000h,00eh,0ffh,03fh,0ffh,0f2h,0fch,000h,000h,00ch	; 5f88  .........?......
	defb 0fbh,0ffh,0ffh,0f6h,0fch,000h,000h,00ch,0feh,020h,006h,006h,0feh,030h,006h,004h	; 5f98  ......... ...0..
	defb 0feh,020h,086h,006h,0fch,030h,046h,044h,0fch,020h,006h,026h,0fch,030h,006h,004h	; 5fa8  . ...0FD. .&.0..
	defb 0fch,060h,006h,006h,0f8h,040h,006h,044h,0fah,060h,006h,026h,0f9h,040h,006h,044h	; 5fb8  .`...@.D.`.&.@.D
	defb 0f8h,060h,096h,006h,0f0h,080h,056h,044h,0f1h,020h,016h,006h,0e8h,082h,036h,004h	; 5fc8  .`....VD. ....6.
	defb 0e5h,0a0h,006h,00eh,0dah,0bfh,0feh,0fah,0bdh,000h,000h,004h,0bfh,07fh,0feh,0feh	; 5fd8  ................
	defb 05dh,07fh,002h,07ch,01eh,089h,016h,092h,05eh,07fh,0feh,07ch,01dh,07fh,0feh,0feh	; 5fe8  ]..|....^..|....
	defb 05fh,07fh,0feh,07ch,01dh,07fh,0feh,0feh,05fh,07fh,0feh,07ch,01dh,07fh,0feh,0feh	; 5ff8  _..|...._..|....
	defb 005h,005h,005h,005h,005h,006h,006h,006h,005h,006h,006h,006h,006h,006h,006h,006h	; 6008  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6018  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6028  ................
	defb 0fch,000h,000h,001h,0fdh,0ffh,0ffh,0fdh,0fdh,000h,000h,005h,0fdh,000h,000h,005h	; 6038  ................
	defb 0fdh,02ah,095h,055h,0fdh,02ah,0bch,055h,0fdh,000h,05ah,055h,0fdh,076h,025h,055h	; 6048  .*.U.*.U..ZU.v%U
	defb 0fdh,057h,093h,055h,0fdh,024h,0beh,055h,0fdh,056h,08ch,015h,0fdh,077h,0bdh,015h	; 6058  .W.U.$.U.V...w..
	defb 0fdh,000h,0c3h,0d5h,0fdh,019h,0dch,0e5h,0fdh,00ch,0bfh,0f5h,0fdh,000h,000h,005h	; 6068  ................
	defb 0fdh,0ffh,0ffh,0fdh,0fch,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6078  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6088  ................
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 6098  GGGGGGGGGGGGGGGG
	defb 05fh,07fh,0feh,07ch,01dh,07fh,0feh,0feh,05fh,02ah,0aah,054h,01dh,07fh,0feh,0feh	; 60a8  _..|...._*.T....
	defb 05eh,080h,000h,000h,01eh,07fh,0feh,0feh,05dh,07fh,0feh,0aah,01fh,07fh,0fch,0fch	; 60b8  ^.......].......
	defb 05dh,078h,001h,0f8h,01fh,067h,0feh,002h,05dh,05ch,001h,080h,00fh,030h,000h,05fh	; 60c8  ]x...g..]\...0._
	defb 055h,060h,0b4h,00ah,00ah,0c4h,001h,005h,0d1h,080h,000h,040h,0e7h,010h,000h,000h	; 60d8  U`.........@....
	defb 0a0h,000h,000h,012h,0c7h,040h,000h,001h,010h,000h,000h,008h,0e6h,080h,068h,000h	; 60e8  .....@........h.
	defb 000h,000h,0d4h,004h,0aah,081h,0eah,004h,095h,001h,052h,001h,0aah,081h,0a2h,004h	; 60f8  ..........R.....
	defb 095h,001h,052h,002h,0aah,080h,084h,005h,095h,040h,078h,00ah,0aah,080h,000h,005h	; 6108  ..R......@x.....
	defb 095h,040h,000h,00ah,0aah,0a0h,000h,015h,080h,000h,000h,000h,0ffh,0fch,04ch,0ffh	; 6118  .@............L.
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 6128  ................
	defb 0bfh,07fh,0fdh,0ffh,0bfh,07fh,0f5h,0ffh,0a9h,05eh,0e5h,0ceh,0ffh,0ffh,0ffh,0ffh	; 6138  .........^......
	defb 081h,000h,004h,000h,0abh,055h,05dh,055h,09fh,00bh,0fch,0afh,07fh,05eh,0fdh,07fh	; 6148  .....U]U.....^..
	defb 000h,000h,000h,000h,099h,013h,028h,08ah,000h,000h,000h,000h,0fbh,0bfh,0efh,055h	; 6158  ......(........U
	defb 0a8h,02fh,0ffh,0fbh,055h,055h,052h,0a5h,001h,000h,000h,000h,001h,000h,000h,000h	; 6168  ./..UUR.........
	defb 0a9h,00ah,0aah,0aah,055h,015h,055h,055h,029h,008h,0a0h,0a8h,081h,002h,002h,002h	; 6178  ....U.UU).......
	defb 000h,010h,010h,020h,001h,000h,000h,000h,0fdh,07fh,0ffh,0ffh,000h,000h,000h,000h	; 6188  ... ............
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6198  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 61a8  ....UUUU........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 61b8  ................
	defb 0f7h,0ffh,0dfh,0ffh,0f7h,0ffh,05fh,0ffh,0f5h,0eeh,05fh,0bfh,0ffh,0ffh,0ffh,0ffh	; 61c8  ......_..._.....
	defb 010h,000h,040h,001h,075h,0ddh,0d1h,055h,0f3h,0bfh,0cah,0ffh,0f6h,0ffh,0d7h,0fdh	; 61d8  ..@.u..U........
	defb 000h,000h,000h,000h,097h,070h,084h,022h,000h,007h,0ffh,094h,039h,05ch,000h,0e2h	; 61e8  .....p."....9\..
	defb 082h,0b0h,06ch,030h,055h,062h,001h,005h,010h,048h,000h,040h,010h,010h,000h,02bh	; 61f8  ..l0Ub...H.@...+
	defb 091h,000h,000h,007h,052h,040h,000h,008h,090h,000h,000h,003h,010h,000h,068h,005h	; 6208  ....R@........h.
	defb 080h,080h,0d4h,000h,010h,001h,0eah,002h,0d4h,081h,052h,002h,000h,001h,0a2h,002h	; 6218  ..........R.....
	defb 0aah,081h,052h,00ah,055h,040h,084h,002h,0aah,080h,078h,00ah,055h,040h,000h,002h	; 6228  ..R.U@....x.U@..
	defb 0aah,0a0h,000h,012h,055h,050h,000h,022h,000h,000h,000h,002h,0ffh,0fch,0d4h,0feh	; 6238  ....UP."........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 6248  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,003h,003h,0ffh,0e6h,073h,03fh	; 6258  ..............s?
	defb 0c3h,0e6h,013h,00fh,081h,0e6h,073h,03fh,024h,0e6h,000h,003h,05ah,0ffh,0ffh,0ffh	; 6268  ......s?$...Z...
	defb 018h,0ffh,0ffh,0ffh,042h,0fch,000h,0ffh,0bdh,0e0h,000h,03fh,0c3h,080h,000h,00fh	; 6278  ....B......?....
	defb 0ffh,000h,000h,007h,0ffh,000h,000h,007h,0feh,043h,0ffh,087h,0feh,0a4h,000h,07fh	; 6288  .........C......
	defb 0fdh,051h,055h,01fh,0fch,0aah,0aah,0afh,0fdh,055h,055h,057h,0fch,0abh,0fbh,0b7h	; 6298  .QU......UUW....
	defb 0fdh,0dch,007h,0fbh,0fdh,0f9h,0f3h,0fbh,0fdh,0fbh,0fbh,0fbh,0fdh,0f9h,0f3h,0fbh	; 62a8  ................
	defb 0feh,0fch,007h,0f7h,0feh,0ffh,0ffh,0f7h,0ffh,07fh,0ffh,0efh,0ffh,09fh,0ffh,09fh	; 62b8  ................
	defb 0ffh,0e7h,0feh,07fh,0ffh,0f8h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62c8  ................
	defb 067h,057h,057h,057h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h	; 62d8  gWWWgggggggggggg
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62f8  ................
	defb 0c7h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,000h,00ch,040h,03fh	; 6308  ..............@?
	defb 000h,00ch,040h,03fh,000h,00ch,0c0h,03fh,0c6h,038h,086h,03fh,0c6h,038h,080h,03fh	; 6318  ..@?...?.8.?.8.?
	defb 0c7h,039h,080h,03fh,0c7h,011h,000h,03fh,0c7h,011h,00fh,0ffh,0c1h,083h,000h,03fh	; 6328  .9.?...?.......?
	defb 0c0h,083h,080h,03fh,0c0h,083h,0c0h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6338  ...?...?........
	defb 0ffh,0ffh,007h,007h,0ffh,0feh,072h,073h,0ffh,0feh,07eh,073h,0ffh,0feh,007h,003h	; 6348  ......rs..~s....
	defb 0ffh,0feh,073h,0f3h,0ffh,0feh,072h,073h,0ffh,0ffh,007h,007h,0ffh,0ffh,0ffh,0ffh	; 6358  ..s...rs........
	defb 047h,047h,047h,047h,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,047h,057h,057h,057h	; 6368  GGGGOOOOOOOOGWWW
	defb 07fh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh	; 6378  ................
	defb 0fch,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h	; 6388  ................
	defb 0beh,000h,000h,000h,0feh,000h,000h,000h,0feh,000h,000h,000h,0feh,000h,000h,000h	; 6398  ................
	defb 0feh,000h,000h,000h,0feh,000h,000h,000h,0feh,000h,06ch,000h,0feh,028h,0feh,000h	; 63a8  ..........l..(..
	defb 0feh,004h,0aah,000h,07eh,059h,054h,008h,0feh,0a8h,07ch,014h,0feh,0f8h,0bah,03eh	; 63b8  ....~YT...|....>
	defb 0feh,075h,0c7h,02ah,0feh,08bh,07fh,05ch,0feh,0a6h,001h,0a2h,0feh,057h,057h,0beh	; 63c8  .u.*...\.....WW.
	defb 0feh,000h,000h,000h,0bdh,0ffh,0ffh,0feh,0feh,000h,000h,000h,0ffh,0f6h,0d5h,042h	; 63d8  ...............B
	defb 0ffh,0ffh,0feh,0adh,0feh,0ffh,0efh,0f7h,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 63e8  ................
	defb 007h,007h,007h,007h,007h,006h,006h,046h,007h,006h,006h,006h,007h,007h,007h,007h	; 63f8  .......F........
	defb 0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0f6h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0feh	; 6408  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0feh	; 6418  ................
	defb 0c0h,000h,000h,01eh,0dfh,0ffh,0ffh,0dah,0d0h,000h,000h,05ah,0d0h,000h,000h,05eh	; 6428  ...........Z...^
	defb 0d1h,055h,055h,05ah,0d1h,055h,055h,05ah,0d1h,055h,055h,05eh,0d1h,055h,055h,05eh	; 6438  .UUZ.UUZ.UU^.UU^
	defb 0d1h,055h,055h,05ah,0d1h,055h,055h,05eh,0d1h,055h,055h,05eh,0d1h,055h,055h,05eh	; 6448  .UUZ.UU^.UU^.UU^
	defb 0d1h,055h,055h,05ah,0d1h,055h,055h,05ah,0d1h,055h,055h,05ah,0d0h,000h,000h,05eh	; 6458  .UUZ.UUZ.UUZ...^
	defb 0dfh,0ffh,0ffh,0deh,0c0h,000h,000h,01ah,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh	; 6468  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh	; 6478  ................
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 6488  GGGGGGGGGGGGGGGG
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6498  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,01fh,0ffh	; 64a8  ................
	defb 0ffh,0e0h,01fh,0ffh,0ffh,0e0h,01fh,0ffh,0ffh,0e0h,01fh,0ffh,0ffh,0e0h,01fh,0ffh	; 64b8  ................
	defb 0ffh,0e0h,01fh,0ffh,0f8h,000h,000h,07fh,0f8h,000h,000h,07fh,0f8h,000h,000h,07fh	; 64c8  ................
	defb 0f8h,000h,000h,07fh,0f8h,000h,000h,07fh,0f8h,000h,000h,07fh,0f8h,000h,000h,07fh	; 64d8  ................
	defb 0f8h,000h,000h,07fh,0ffh,0e0h,01fh,0ffh,0ffh,0e0h,01fh,0ffh,0ffh,0e0h,01fh,0ffh	; 64e8  ................
	defb 0ffh,0e0h,01fh,0ffh,0ffh,0e0h,01fh,0ffh,0ffh,0e0h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 64f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6508  ................
	defb 047h,057h,057h,047h,057h,057h,057h,057h,057h,057h,057h,057h,047h,057h,057h,047h	; 6518  GWWGWWWWWWWWGWWG
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6528  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6538  ................
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,066h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,066h,0ffh	; 6548  ......f.......f.
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,066h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,066h,0ffh	; 6558  ......f.......f.
	defb 0ffh,000h,000h,0ffh,0ffh,024h,066h,0ffh,0ffh,000h,000h,0ffh,0ffh,024h,066h,0ffh	; 6568  .....$f......$f.
	defb 0e7h,000h,000h,0ffh,0e7h,024h,066h,007h,0e7h,000h,000h,007h,0e7h,024h,066h,007h	; 6578  .....$f......$f.
	defb 000h,000h,000h,000h,0aah,024h,066h,000h,000h,000h,000h,02ah,0aah,024h,066h,02ah	; 6588  .....$f....*.$f*
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,000h,000h,000h,000h	; 6598  ........UUUU....
	defb 005h,005h,005h,005h,005h,005h,007h,005h,005h,007h,007h,005h,007h,007h,007h,007h	; 65a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 65b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 65c8  ................
	defb 0ffh,0ffh,000h,07fh,0f7h,0ffh,055h,07fh,0f7h,0ffh,000h,07fh,0f7h,0ffh,055h,07fh	; 65d8  ......U.......U.
	defb 0c3h,0ffh,055h,07fh,081h,0ffh,000h,07fh,081h,0ffh,055h,07fh,0c3h,0ffh,055h,07fh	; 65e8  ..U.......U...U.
	defb 0e7h,0ffh,000h,07fh,0e7h,0ffh,055h,07fh,0e7h,0ffh,055h,07fh,0e7h,0ffh,000h,07fh	; 65f8  ......U...U.....
	defb 0e7h,0ffh,055h,07fh,0e7h,0ffh,055h,007h,0e7h,000h,000h,007h,0e7h,000h,055h,007h	; 6608  ..U...U.......U.
	defb 000h,000h,055h,000h,000h,024h,000h,000h,063h,000h,055h,02ah,000h,024h,055h,02ah	; 6618  ..U..$..c.U*.$U*
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,000h,000h,000h,000h	; 6628  ................
	defb 005h,005h,005h,005h,005h,005h,007h,005h,005h,005h,007h,005h,007h,007h,007h,007h	; 6638  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0ffh,07fh,0ffh,0fdh,0ffh,0ffh	; 6648  ................
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0f7h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6658  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0aah,0aah,0aah,0aah	; 6668  ................
	defb 095h,055h,055h,055h,0aah,0aah,0aah,0aah,095h,040h,000h,000h,0aah,09fh,0ffh,0feh	; 6678  .UUU.....@......
	defb 095h,05fh,0ffh,0f8h,0aah,09fh,0ffh,0e0h,095h,05fh,0ffh,080h,0aah,09fh,088h,000h	; 6688  ._......._......
	defb 095h,05fh,0aah,08bh,0aah,09fh,0a2h,088h,095h,05fh,0beh,088h,0aah,09eh,022h,088h	; 6698  ._......._....".
	defb 095h,058h,022h,0f8h,0aah,080h,000h,000h,095h,040h,000h,000h,0aah,0aah,0aah,0aah	; 66a8  .X"......@......
	defb 095h,055h,055h,055h,0aah,0aah,0aah,0aah,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 66b8  .UUU............
	defb 007h,007h,007h,007h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 66c8  ....FFFFFFFFFFFF
	defb 0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh	; 66d8  ................
	defb 0ffh,0ffh,0cfh,0efh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 66e8  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,0aah,0aah,0aah,0aah	; 66f8  ................
	defb 055h,055h,055h,052h,0aah,0aah,0aah,0aah,000h,000h,001h,052h,07fh,0ffh,0fah,0aah	; 6708  UUUR.......R....
	defb 01fh,0ffh,0f9h,052h,007h,0ffh,0fah,0aah,001h,0ffh,0f9h,052h,000h,047h,0fah,0aah	; 6718  ...R.......R.G..
	defb 0e7h,097h,0f9h,052h,084h,017h,0fah,0aah,087h,091h,0f9h,052h,080h,090h,07ah,0aah	; 6728  ...R.......R..z.
	defb 087h,090h,019h,052h,000h,000h,002h,0aah,000h,000h,001h,052h,0aah,0aah,0aah,0aah	; 6738  ...R.......R....
	defb 055h,055h,055h,052h,0aah,0aah,0aah,0aah,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 6748  UUUR............
	defb 007h,007h,007h,007h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 6758  ....FFFFFFFFFFFF
	defb 0beh,082h,0a1h,073h,0a2h,02dh,02ah,071h,09dh,055h,0beh,0aeh,022h,0bch,05dh,05fh	; 6768  ...s.-*q.U..".]_
	defb 055h,07ah,0e3h,095h,022h,085h,0bfh,0aeh,044h,04bh,000h,0d1h,02ah,0bbh,0abh,0dfh	; 6778  Uz.."...DK..*...
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0bfh,0aah,0aah,0aah	; 6788  ................
	defb 0bfh,0ffh,055h,055h,0bfh,0ffh,0fah,0aah,0bfh,0ffh,0ffh,0d5h,0bfh,0ffh,0ffh,0ffh	; 6798  ..UU............
	defb 0b8h,09bh,019h,0a1h,0b3h,09ah,068h,026h,0b3h,09ah,069h,0a6h,0b3h,082h,009h,0a1h	; 67a8  ......h&..i.....
	defb 0b3h,09ah,069h,0a7h,0b3h,09ah,069h,0a7h,0b3h,09ah,069h,0a7h,0b8h,09ah,069h,0a7h	; 67b8  ..i...i...i...i.
	defb 0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0f5h,0bfh,0ffh,0fah,0aah	; 67c8  ................
	defb 0bfh,0fdh,055h,055h,0bfh,0aah,0aah,0aah,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 67d8  ..UU............
	defb 007h,007h,007h,007h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 67e8  ....FFFFFFFFFFFF
	defb 0e5h,0cfh,06dh,0dah,0cch,01eh,096h,03dh,01ah,0b9h,0dbh,076h,053h,07ah,099h,0e6h	; 67f8  ..m....=...vSz..
	defb 037h,051h,0d6h,05ah,026h,074h,02eh,0adh,039h,063h,0f2h,0abh,09ah,075h,0d5h,042h	; 6808  7Q.Z&t..9c...u.B
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,000h,000h,001h,0fah	; 6818  ................
	defb 000h,000h,07fh,0fah,000h,01fh,0ffh,0fah,007h,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah	; 6828  ................
	defb 098h,0cdh,08ch,0dah,093h,045h,034h,05ah,093h,0c5h,034h,05ah,093h,0c9h,034h,09ah	; 6838  .....E4Z..4Z..4.
	defb 093h,0c9h,034h,09ah,092h,04dh,034h,0dah,093h,04dh,034h,0dah,098h,0cdh,08ch,0dah	; 6848  ..4..M4..M4.....
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,007h,0ffh,0ffh,0fah,000h,01fh,0ffh,0fah	; 6858  ................
	defb 000h,000h,07fh,0fah,000h,000h,001h,0fah,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 6868  ................
	defb 007h,007h,007h,007h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 6878  ....FFFFFFFFFFFF
	defb 0e5h,0cfh,06dh,0dah,0cch,01eh,096h,03dh,01ah,0b9h,0dbh,076h,053h,07ah,099h,0e6h	; 6888  ..m....=...vSz..
	defb 037h,051h,0d6h,05ah,026h,074h,02eh,0adh,039h,063h,0f2h,0abh,09ah,075h,0d5h,042h	; 6898  7Q.Z&t..9c...u.B
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,002h,0aah,0aah,0aah,0aah	; 68a8  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 68b8  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 68c8  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 68d8  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 68e8  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,000h,000h,000h,002h,0ffh,0ffh,0ffh,0feh	; 68f8  ................
	defb 007h,007h,007h,007h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 6908  ....GGGGGGGGGGGG
	defb 0beh,082h,0a1h,073h,0a2h,02dh,02ah,071h,09dh,055h,0beh,0aeh,022h,0bch,05dh,05fh	; 6918  ...s.-*q.U..".]_
	defb 055h,07ah,0e3h,095h,022h,085h,0bfh,0aeh,044h,04bh,000h,0d1h,02ah,0bbh,0abh,0dfh	; 6928  Uz.."...DK..*...
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,0aah,0aah,0aah,0aah	; 6938  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 6948  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 6958  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 6968  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 6978  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 6988  ................
	defb 007h,007h,007h,007h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 6998  ....GGGGGGGGGGGG
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 69a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 69b8  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,024h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,024h,0ffh,0ffh	; 69c8  .....$.......$..
	defb 0ffh,000h,0ffh,0ffh,0ffh,024h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,024h,0ffh,0ffh	; 69d8  .....$.......$..
	defb 0ffh,000h,000h,0ffh,0ffh,024h,024h,0ffh,0ffh,000h,000h,0ffh,0ffh,024h,024h,0fdh	; 69e8  .....$$......$$.
	defb 0ffh,000h,000h,0fdh,0e0h,024h,024h,0fdh,0e0h,000h,000h,0edh,0e0h,024h,024h,0edh	; 69f8  .....$$......$$.
	defb 000h,000h,000h,000h,024h,024h,000h,000h,000h,000h,036h,066h,000h,000h,000h,000h	; 6a08  ....$$....6f....
	defb 03ah,000h,000h,000h,049h,07fh,0ffh,0abh,0b6h,0aah,0a2h,055h,06ah,014h,001h,022h	; 6a18  :...I......Uj.."
	defb 005h,005h,005h,005h,005h,007h,005h,005h,005h,007h,007h,005h,007h,007h,007h,007h	; 6a28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6a38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6a48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6a58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6a68  ................
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,066h,0ffh,0ffh,0efh,000h,0ffh,0ffh,0efh,066h,0ffh	; 6a78  ......f.......f.
	defb 0ffh,0efh,000h,0ffh,0efh,0efh,066h,0f7h,000h,0ebh,000h,0f7h,000h,0ebh,066h,000h	; 6a88  ......f.......f.
	defb 090h,000h,000h,092h,090h,003h,066h,000h,001h,042h,000h,000h,004h,010h,063h,0a2h	; 6a98  ......f..B....c.
	defb 001h,043h,004h,050h,0dah,0abh,079h,017h,053h,0e1h,052h,0aah,0a1h,067h,003h,0e4h	; 6aa8  .C.P..y.S.R..g..
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,007h,005h,007h,007h,007h,007h	; 6ab8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ac8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,0ffh,0ffh	; 6ad8  ................
	defb 0fdh,07fh,000h,0ffh,0fdh,061h,0ffh,000h,0fdh,060h,03ch,0ffh,0fdh,064h,018h,038h	; 6ae8  .....a...`<..d.8
	defb 0fdh,067h,018h,018h,0fdh,063h,099h,099h,0feh,0a1h,091h,099h,0feh,0b0h,010h,013h	; 6af8  .g...c..........
	defb 0beh,0b2h,030h,010h,0beh,0b3h,038h,010h,0bfh,059h,019h,092h,00bh,059h,0c9h,091h	; 6b08  ..0...8..Y...Y..
	defb 00bh,059h,0c8h,089h,000h,04fh,0fdh,0c9h,000h,040h,07fh,0f9h,000h,020h,000h,00fh	; 6b18  .Y...O...@... ..
	defb 024h,020h,000h,000h,024h,024h,000h,000h,000h,020h,036h,066h,000h,020h,000h,000h	; 6b28  $ ..$$... 6f. ..
	defb 03ah,010h,000h,000h,049h,057h,0ffh,0abh,0b6h,0aah,0a2h,055h,06ah,014h,001h,022h	; 6b38  :...IW.....Uj.."
	defb 005h,005h,005h,005h,005h,047h,047h,047h,005h,047h,047h,047h,007h,007h,007h,007h	; 6b48  .....GGG.GGG....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6b58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,000h,05fh	; 6b68  ..............._
	defb 0ffh,000h,0ffh,05fh,000h,0ffh,0c3h,05fh,0ffh,0fch,081h,05fh,03ch,0f8h,091h,05fh	; 6b78  ..._..._..._<.._
	defb 01ch,0fch,099h,05fh,08ch,0fch,099h,05fh,0cch,0fch,092h,0bfh,0cch,0f8h,092h,0bfh	; 6b88  ..._..._........
	defb 00ch,0f9h,032h,0bfh,019h,0f9h,032h,0b7h,079h,099h,022h,0b7h,039h,099h,006h,0b7h	; 6b98  ..2...2.y.".9...
	defb 099h,081h,08dh,063h,0c9h,0c3h,0f9h,063h,0cfh,0ffh,001h,063h,0ffh,080h,001h,000h	; 6ba8  ...c...c...c....
	defb 000h,078h,002h,000h,0ffh,0fbh,062h,000h,0fch,01ah,000h,000h,0f8h,00ch,063h,0a0h	; 6bb8  .x....b.......c.
	defb 001h,043h,004h,050h,0dah,0abh,079h,017h,053h,0e1h,052h,0aah,0a1h,067h,003h,0e4h	; 6bc8  .C.P..y.S.R..g..
	defb 005h,005h,005h,005h,047h,047h,047h,005h,047h,047h,047h,005h,005h,005h,007h,007h	; 6bd8  ....GGG.GGG.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6be8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6bf8  ................
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0ffh,080h,000h	; 6c08  ................
	defb 07fh,0feh,078h,0e4h,07fh,0f8h,045h,014h,07fh,0f0h,045h,014h,07fh,0f0h,079h,0f4h	; 6c18  ..x...E...E...y.
	defb 07fh,0f0h,045h,014h,07fh,0f8h,045h,014h,07fh,0feh,079h,017h,07fh,0ffh,080h,000h	; 6c28  ..E...E...y.....
	defb 07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 6c38  ................
	defb 07fh,0ffh,0ffh,0ffh,02ah,0aah,0aah,0aah,07fh,0ffh,0ffh,0ffh,055h,055h,055h,055h	; 6c48  ....*.......UUUU
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,000h,000h,000h,000h	; 6c58  ........UUUU....
	defb 005h,005h,005h,005h,046h,046h,046h,046h,046h,046h,046h,046h,006h,006h,006h,006h	; 6c68  ....FFFFFFFF....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6c78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6c88  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,0ffh,0feh,07bh,0eah,000h,00fh,0ffh,0d2h	; 6c98  ..........{.....
	defb 079h,0c3h,0ffh,0eah,042h,020h,0ffh,052h,042h,020h,07eh,0b2h,072h,020h,07dh,042h	; 6ca8  y...B .RB ~.r }B
	defb 042h,022h,0e8h,082h,042h,021h,055h,002h,079h,0cah,0a8h,002h,000h,000h,000h,002h	; 6cb8  B"..B!U.y.......
	defb 0fah,0abh,0ffh,0feh,000h,000h,000h,000h,0ffh,0aah,0a8h,002h,000h,000h,000h,000h	; 6cc8  ................
	defb 0ffh,0ffh,0ffh,0feh,0aah,080h,000h,002h,0ffh,0eah,080h,002h,055h,055h,054h,002h	; 6cd8  ............UUT.
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,000h,000h,000h,000h	; 6ce8  ........UUUU....
	defb 005h,005h,005h,005h,046h,046h,046h,046h,046h,046h,046h,046h,006h,006h,006h,006h	; 6cf8  ....FFFFFFFF....
	defb 0ffh,0f8h,003h,0feh,0ffh,0fah,0ach,0feh,0ffh,0f9h,04fh,03eh,0ffh,0c0h,000h,00eh	; 6d08  ..........O>....
	defb 0ffh,03fh,0ffh,0f2h,0fch,000h,000h,00ch,0fbh,0ffh,0ffh,0f6h,0fch,000h,000h,00ch	; 6d18  .?..............
	defb 0feh,020h,086h,006h,0fch,030h,046h,044h,0fch,020h,006h,026h,0fch,030h,006h,004h	; 6d28  . ...0FD. .&.0..
	defb 0fch,060h,006h,006h,0f8h,040h,006h,044h,0fah,060h,006h,026h,0f9h,040h,006h,044h	; 6d38  .`...@.D.`.&.@.D
	defb 0f8h,060h,096h,006h,0f0h,080h,056h,044h,0f1h,020h,016h,006h,0e8h,082h,036h,004h	; 6d48  .`....VD. ....6.
	defb 0e5h,0a0h,006h,00eh,0dah,0bfh,0feh,0fah,0bdh,000h,000h,004h,0bfh,07fh,0feh,0feh	; 6d58  ................
	defb 05dh,07fh,002h,07ch,01eh,089h,016h,092h,05eh,07fh,0feh,07ch,01dh,07fh,0feh,0feh	; 6d68  ]..|....^..|....
	defb 05fh,000h,000h,07ch,01dh,036h,0b6h,0feh,05fh,026h,0f6h,07ch,01dh,000h,000h,0feh	; 6d78  _..|.6.._&.|....
	defb 005h,005h,005h,005h,005h,006h,006h,006h,005h,006h,006h,006h,006h,006h,006h,006h	; 6d88  ................
	defb 0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0f6h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0feh	; 6d98  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0feh	; 6da8  ................
	defb 0c0h,000h,000h,01eh,0dfh,0ffh,0ffh,0dah,0d0h,000h,000h,05ah,0d2h,010h,041h,05eh	; 6db8  ...........Z..A^
	defb 0d2h,012h,041h,05ah,0d2h,015h,041h,05ah,0d2h,017h,041h,05eh,0d2h,012h,041h,05eh	; 6dc8  ..AZ..AZ..A^..A^
	defb 0d2h,017h,041h,05ah,0d4h,015h,041h,05eh,0d6h,017h,042h,05eh,0d6h,050h,053h,05eh	; 6dd8  ..AZ..A^..B^.PS^
	defb 0d0h,097h,04bh,05ah,0d2h,050h,054h,05ah,0d2h,017h,041h,05ah,0d0h,000h,000h,05eh	; 6de8  ..KZ.PTZ..AZ...^
	defb 0dfh,0ffh,0ffh,0deh,0c0h,000h,000h,01ah,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh	; 6df8  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh	; 6e08  ................
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 6e18  GGGGGGGGGGGGGGGG
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h	; 6e48  ................
	defb 080h,000h,000h,000h,08fh,0cfh,0cch,00ch,08ch,0cch,0cch,00ch,08ch,0cch,0cch,00ch	; 6e58  ................
	defb 08fh,0cch,0cch,00ch,08ch,00ch,0cch,00ch,08ch,00fh,0cfh,0cch,080h,000h,000h,000h	; 6e68  ................
	defb 080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e98  ................
	defb 047h,047h,047h,047h,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,047h,047h,047h,047h	; 6ea8  GGGGOOOOOOOOGGGG
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6eb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ec8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,007h,0ffh	; 6ed8  ................
	defb 000h,000h,007h,0ffh,0fch,0cfh,0c7h,0ffh,0c0h,0cch,0c7h,0ffh,0c0h,0cch,0c7h,0ffh	; 6ee8  ................
	defb 0c0h,0cfh,0c7h,0ffh,0c0h,0cch,0c7h,0ffh,0fch,0cch,0c7h,0ffh,000h,000h,007h,0ffh	; 6ef8  ................
	defb 000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f28  ................
	defb 047h,047h,047h,047h,04fh,04fh,04fh,047h,04fh,04fh,04fh,047h,047h,047h,047h,047h	; 6f38  GGGGOOOGOOOGGGGG
	defb 0cch,000h,000h,063h,0cch,000h,000h,063h,0cch,000h,000h,063h,0cch,003h,000h,063h	; 6f48  ...c...c...c...c
	defb 0cch,003h,000h,063h,0cch,003h,000h,063h,0cch,003h,000h,063h,0cch,003h,000h,063h	; 6f58  ...c...c...c...c
	defb 0cch,003h,000h,063h,0cch,003h,000h,063h,0cch,003h,000h,063h,0cfh,0ffh,0ffh,0e3h	; 6f68  ...c...c...c....
	defb 0cfh,0ffh,0ffh,0e3h,0c0h,000h,000h,003h,0c0h,000h,000h,003h,0cfh,0ffh,0ffh,0e3h	; 6f78  ................
	defb 0cfh,0ffh,0ffh,0e3h,0c3h,0c0h,000h,003h,0c0h,0f0h,000h,003h,0c0h,03ch,000h,003h	; 6f88  .............<..
	defb 0c0h,00fh,000h,003h,0c0h,003h,0c0h,003h,0c0h,000h,0f0h,003h,0c0h,003h,0c0h,003h	; 6f98  ................
	defb 0c0h,00fh,000h,003h,0c0h,03ch,000h,003h,0c0h,0f0h,000h,003h,0c3h,0c0h,000h,003h	; 6fa8  .....<..........
	defb 0cfh,0ffh,0ffh,0e3h,0cfh,0ffh,0ffh,0e3h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 6fb8  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 6fc8  FFFFFFFFFFFFFFFF
	defb 0c0h,000h,000h,003h,0c7h,0ffh,0ffh,0e3h,0cfh,0ffh,0ffh,0e3h,0cch,003h,000h,003h	; 6fd8  ................
	defb 0cch,003h,000h,003h,0cch,003h,000h,003h,0cch,003h,000h,003h,0cch,003h,000h,003h	; 6fe8  ................
	defb 0cch,003h,000h,003h,0cch,003h,000h,003h,0cch,003h,000h,003h,0cch,003h,000h,003h	; 6ff8  ................
	defb 0cch,003h,000h,003h,0cfh,0ffh,0ffh,0e3h,0c7h,0ffh,0ffh,0e3h,0c0h,000h,000h,003h	; 7008  ................
	defb 0c0h,000h,000h,003h,0cch,000h,000h,003h,0cch,000h,000h,003h,0cch,000h,000h,003h	; 7018  ................
	defb 0cch,000h,000h,003h,0cch,000h,000h,003h,0cfh,0ffh,0ffh,0e3h,0cfh,0ffh,0ffh,0e3h	; 7028  ................
	defb 0cch,000h,000h,003h,0cch,000h,000h,003h,0cch,000h,000h,003h,0cch,000h,000h,003h	; 7038  ................
	defb 0cch,000h,000h,003h,0cch,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 7048  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 7058  FFFFFFFFFFFFFFFF
	defb 0c0h,000h,000h,003h,0c0h,000h,006h,003h,0c0h,000h,006h,003h,0c0h,000h,006h,003h	; 7068  ................
	defb 0c0h,07fh,0feh,003h,0c0h,07fh,0feh,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 7078  ................
	defb 0c0h,000h,000h,003h,0c0h,07fh,0feh,003h,0c0h,07fh,0feh,003h,0c0h,061h,080h,003h	; 7088  .............a..
	defb 0c0h,07fh,0feh,003h,0c0h,07fh,0feh,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 7098  ................
	defb 0c0h,000h,000h,003h,0c0h,061h,0feh,003h,0c0h,061h,0feh,003h,0c0h,061h,086h,003h	; 70a8  .....a...a...a..
	defb 0c0h,07fh,086h,003h,0c0h,07fh,086h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 70b8  ................
	defb 0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 70c8  ................
	defb 0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 70d8  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 70e8  FFFFFFFFFFFFFFFF
	defb 0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 70f8  ................
	defb 0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 7108  ................
	defb 0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,07fh,0feh,003h,0c0h,07fh,0feh,003h	; 7118  ................
	defb 0c0h,061h,080h,003h,0c0h,07fh,0feh,003h,0c0h,07fh,0feh,003h,0c0h,000h,000h,003h	; 7128  .a..............
	defb 0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,03fh,0fch,003h,0c0h,07fh,0feh,003h	; 7138  .........?......
	defb 0c0h,060h,006h,003h,0c0h,07fh,0feh,003h,0c0h,07fh,0feh,003h,0c0h,000h,000h,003h	; 7148  .`..............
	defb 0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,07fh,0feh,003h	; 7158  ................
	defb 0c0h,07fh,0feh,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h,0c0h,000h,000h,003h	; 7168  ................
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 7178  FFFFFFFFFFFFFFFF
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ch,000h,000h	; 7188  .............|..
	defb 000h,0feh,000h,000h,001h,0dch,000h,000h,001h,030h,080h,000h,004h,0c0h,03eh,000h	; 7198  .........0....>.
	defb 00fh,004h,07dh,0e0h,006h,01ah,03dh,0f8h,000h,07fh,07eh,036h,000h,01eh,0bfh,0cdh	; 71a8  ..}...=...~6....
	defb 000h,000h,07fh,0feh,000h,002h,0bdh,0ffh,000h,005h,07ch,01fh,000h,002h,079h,007h	; 71b8  ..........|...y.
	defb 000h,005h,000h,030h,000h,00eh,068h,003h,000h,00fh,070h,005h,000h,01eh,068h,00ah	; 71c8  ...0..h...p...h.
	defb 000h,02ch,070h,004h,000h,078h,078h,00ah,000h,0f0h,030h,004h,003h,0c0h,0f8h,000h	; 71d8  .,p..xx...0.....
	defb 00dh,081h,0f0h,008h,00fh,081h,0e0h,014h,003h,003h,0c0h,008h,000h,007h,080h,014h	; 71e8  ................
	defb 000h,01eh,000h,00ah,000h,07ch,000h,000h,000h,0fch,000h,000h,000h,078h,000h,000h	; 71f8  .....|.......x..
	defb 044h,044h,045h,046h,044h,047h,045h,045h,007h,007h,047h,044h,007h,047h,047h,007h	; 7208  DDEFDGEE..GD.GG.
	defb 000h,000h,000h,000h,000h,000h,018h,000h,000h,000h,034h,000h,000h,000h,000h,000h	; 7218  ..........4.....
	defb 000h,000h,0e9h,000h,000h,000h,000h,000h,000h,000h,07eh,000h,000h,000h,081h,000h	; 7228  ..........~.....
	defb 000h,001h,03ch,080h,000h,001h,076h,080h,000h,001h,07ah,080h,000h,001h,076h,080h	; 7238  ..<...v...z...v.
	defb 080h,001h,06ah,080h,0c0h,001h,052h,080h,0b0h,001h,066h,000h,048h,001h,03ch,080h	; 7248  ..j...R...f.H.<.
	defb 084h,000h,081h,000h,0a0h,000h,06ah,000h,0f4h,000h,000h,000h,0f0h,000h,072h,000h	; 7258  ......j.......r.
	defb 0f4h,000h,06ah,000h,078h,000h,000h,000h,0d0h,000h,010h,000h,0f8h,000h,018h,000h	; 7268  ..j.x...........
	defb 051h,080h,000h,000h,083h,060h,000h,000h,0fah,0b8h,000h,000h,0f8h,046h,000h,000h	; 7278  Q....`.......F..
	defb 077h,00fh,0c0h,000h,07eh,0f6h,0f0h,000h,03fh,069h,078h,000h,000h,000h,000h,000h	; 7288  w...~...?ix.....
	defb 046h,046h,046h,046h,045h,046h,042h,006h,044h,046h,006h,046h,047h,047h,047h,046h	; 7298  FFFFEFB.DF.FGGGF
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,000h,000h,000h,0fah,000h,000h	; 72a8  .........<......
	defb 001h,0dch,000h,000h,001h,030h,080h,000h,004h,0c0h,038h,000h,007h,000h,07eh,080h	; 72b8  .....0....8...~.
	defb 000h,01ah,03dh,0e0h,000h,07fh,07eh,0f8h,000h,01eh,0bfh,036h,000h,000h,07fh,0cdh	; 72c8  ..=...~....6....
	defb 000h,002h,0beh,0feh,000h,005h,07ch,07fh,000h,00ah,07dh,01fh,01ch,00ch,000h,067h	; 72d8  ......|...}....g
	defb 03ah,01fh,034h,010h,03bh,09eh,028h,003h,033h,0ech,074h,005h,000h,0f8h,068h,00ah	; 72e8  :.4.;.(.3.t...h.
	defb 000h,070h,070h,004h,000h,000h,038h,00ah,000h,000h,0f8h,004h,000h,001h,0f0h,000h	; 72f8  .pp...8.........
	defb 000h,001h,0e0h,008h,000h,003h,0c0h,014h,000h,007h,080h,008h,000h,00eh,000h,014h	; 7308  ................
	defb 000h,03ch,000h,00ah,000h,07ch,000h,000h,000h,07ch,000h,000h,000h,038h,000h,000h	; 7318  .<...|...|...8..
	defb 044h,044h,045h,045h,007h,047h,045h,045h,007h,007h,047h,044h,046h,047h,047h,007h	; 7328  DDEE.GEE..GDFGG.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7338  ................
	defb 000h,000h,000h,000h,000h,002h,0f0h,000h,000h,007h,0e8h,000h,000h,000h,010h,015h	; 7348  ................
	defb 000h,005h,048h,03ah,000h,00ah,084h,055h,000h,000h,060h,0e8h,000h,001h,034h,051h	; 7358  ..H:...U..`...4Q
	defb 000h,005h,0f0h,0e0h,000h,006h,0e8h,055h,000h,007h,0a0h,008h,000h,002h,048h,000h	; 7368  .......U......H.
	defb 000h,001h,09bh,088h,000h,00ah,036h,0cch,000h,013h,077h,058h,000h,029h,0efh,09ch	; 7378  ......6...wX.)..
	defb 000h,074h,0ddh,0bch,000h,06ah,03dh,078h,000h,0f5h,07eh,078h,000h,0fbh,0feh,030h	; 7388  .t...j=x..~x...0
	defb 000h,06fh,0fch,000h,001h,092h,0adh,000h,003h,0ddh,0fdh,000h,003h,00ah,0d0h,000h	; 7398  .o..............
	defb 002h,081h,022h,000h,007h,010h,000h,000h,007h,000h,000h,000h,00ch,000h,000h,000h	; 73a8  ..".............
	defb 046h,046h,046h,042h,046h,047h,047h,042h,046h,046h,006h,007h,047h,046h,006h,046h	; 73b8  FFFBFGGBFF..GF.F
	defb 018h,016h,001h,036h,020h,056h,00bh,076h,00bh,096h,001h,094h,001h,093h,001h,091h	; 73c8  ...6 V.v........
	defb 001h,090h,001h,08eh,001h,08dh,001h,08bh,001h,08ah,001h,088h,001h,087h,049h,085h	; 73d8  ..............I.
	defb 02eh,0a5h,001h,0a7h,001h,0a8h,001h,0aah,001h,0abh,001h,0adh,027h,0aeh,006h,0ceh	; 73e8  ............'...
	defb 001h,0d0h,001h,0d1h,001h,0d3h,001h,0d4h,001h,0d6h,001h,0d7h,001h,0d9h,001h,0dah	; 73f8  ................
	defb 05ah,0dch,040h,0bch,001h,0bah,001h,0d9h,001h,0f7h,001h,0f6h,001h,0f4h,001h,0f3h	; 7408  Z.@.............
	defb 001h,0f1h,001h,0f0h,001h,0eeh,001h,0edh,001h,0ebh,001h,0eah,056h,0e8h,001h,0e7h	; 7418  ............V...
	defb 01ch,0e5h,001h,0e7h,001h,0e8h,001h,0eah,001h,0ebh,001h,0edh,001h,0eeh,001h,0f0h	; 7428  ................
	defb 001h,0f1h,006h,0f3h,001h,0d3h,029h,0b3h,001h,0b4h,001h,0b6h,001h,0b7h,069h,0b9h	; 7438  ......).......i.
	defb 001h,0b7h,001h,0d6h,001h,0f4h,001h,0f3h,001h,0f1h,001h,0f0h,001h,0eeh,01dh,0edh	; 7448  ................
	defb 001h,0eeh,001h,0f0h,001h,0f1h,001h,0f3h,001h,0f4h,001h,0f6h,010h,0f7h,001h,0f9h	; 7458  ................
	defb 001h,0fah,009h,0fch,001h,0fdh,01eh,0ffh,001h,0ddh,004h,0bch,001h,0bah,001h,0b9h	; 7468  ................
	defb 001h,0b7h,001h,0b6h,001h,0b4h,001h,0b3h,001h,0b1h,001h,0b0h,001h,0aeh,001h,0adh	; 7478  ................
	defb 001h,0abh,001h,0aah,001h,0a8h,001h,0a7h,016h,0a5h,06ch,0a4h,001h,0a5h,001h,0a7h	; 7488  ..........l.....
	defb 001h,0a8h,001h,0aah,001h,0abh,001h,0adh,001h,0aeh,001h,0b0h,001h,0b1h,001h,0b3h	; 7498  ................
	defb 001h,0b4h,001h,0b6h,001h,0b7h,02ch,0b9h,001h,0d9h,001h,0f7h,001h,0f6h,001h,0f4h	; 74a8  ......,.........
	defb 001h,0f3h,001h,0f1h,001h,0f0h,001h,0eeh,001h,0edh,001h,0ebh,001h,0eah,022h,0e8h	; 74b8  ..............".
	defb 001h,0eah,001h,0ebh,001h,0edh,001h,0eeh,001h,0f0h,001h,0f1h,001h,0f3h,001h,0f4h	; 74c8  ................
	defb 001h,0f6h,001h,0f7h,001h,0f9h,001h,0fah,02fh,0fch,001h,0fah,001h,0f9h,001h,0f7h	; 74d8  ......../.......
	defb 001h,0f6h,001h,0f4h,001h,0f3h,001h,0f1h,001h,0f0h,001h,0eeh,001h,0edh,001h,0ebh	; 74e8  ................
	defb 001h,0eah,001h,0e8h,001h,0e7h,001h,0e5h,012h,0e4h,001h,0e5h,001h,0e7h,001h,0e8h	; 74f8  ................
	defb 001h,0eah,001h,0ebh,001h,0edh,001h,0eeh,001h,0f0h,001h,0f1h,001h,0f3h,001h,0f4h	; 7508  ................
	defb 01bh,0f6h,001h,0d6h,001h,0b6h,001h,096h,001h,076h,001h,056h,031h,036h,0ffh,0ffh	; 7518  .........v.V16..
	defb 008h,00ah,001h,02ah,001h,04ah,001h,06ah,001h,08ah,01eh,0aah,001h,0abh,001h,0adh	; 7528  ...*.J.j........
	defb 001h,0aeh,001h,0b0h,001h,0b1h,001h,0b3h,001h,0b4h,001h,0b6h,001h,0b7h,010h,0b9h	; 7538  ................
	defb 010h,0bah,008h,09ah,001h,099h,001h,097h,001h,096h,001h,094h,001h,093h,001h,091h	; 7548  ................
	defb 001h,090h,001h,08eh,001h,08dh,001h,08bh,001h,08ah,001h,088h,005h,087h,064h,085h	; 7558  ..............d.
	defb 001h,087h,001h,088h,001h,08ah,001h,08bh,001h,08dh,001h,08bh,001h,08ah,001h,088h	; 7568  ................
	defb 01ah,087h,009h,0a7h,001h,0a8h,001h,0aah,001h,0abh,001h,0adh,001h,0aeh,001h,0b0h	; 7578  ................
	defb 001h,0b1h,001h,0b3h,001h,0b4h,002h,0b6h,001h,0b4h,001h,0b3h,001h,0b1h,001h,0b0h	; 7588  ................
	defb 001h,0aeh,001h,0adh,001h,0abh,001h,0aah,001h,0a8h,001h,0a7h,019h,0a5h,001h,0c5h	; 7598  ................
	defb 022h,0e5h,001h,0e7h,001h,0e8h,001h,0eah,001h,0ebh,001h,0edh,001h,0eeh,001h,0f0h	; 75a8  "...............
	defb 033h,0f1h,04ah,0d1h,001h,0d0h,001h,0ceh,001h,0cdh,001h,0cbh,001h,0cah,001h,0c8h	; 75b8  3.J.............
	defb 001h,0c7h,029h,0c5h,001h,0c7h,001h,0c8h,001h,0cah,001h,0cbh,001h,0cdh,001h,0ceh	; 75c8  ..).............
	defb 001h,0d0h,001h,0d1h,001h,0d3h,001h,0d4h,009h,0d6h,001h,0d7h,014h,0d9h,001h,0d7h	; 75d8  ................
	defb 001h,0d6h,001h,0d4h,001h,0d3h,001h,0d1h,001h,0d0h,001h,0ceh,001h,0cdh,001h,0cbh	; 75e8  ................
	defb 001h,0cah,0ach,0c8h,001h,0c7h,001h,0c5h,042h,0c4h,001h,0c5h,001h,0c7h,001h,0c8h	; 75f8  ........B.......
	defb 001h,0cah,001h,0cbh,001h,0cdh,001h,0ceh,001h,0d0h,014h,0d1h,001h,0d3h,001h,0d4h	; 7608  ................
	defb 001h,0d6h,001h,0d7h,001h,0d9h,001h,0dah,055h,0dch,01ah,0fch,001h,0fah,001h,0f9h	; 7618  ........U.......
	defb 001h,0f7h,001h,0f6h,001h,0f4h,001h,0f3h,001h,0f1h,001h,0f0h,001h,0eeh,001h,0edh	; 7628  ................
	defb 001h,0ebh,001h,0eah,001h,0e8h,057h,0e7h,001h,0e8h,001h,0eah,001h,0ebh,001h,0edh	; 7638  ......W.........
	defb 001h,0eeh,001h,0f0h,001h,0f1h,001h,0f3h,001h,0f4h,001h,0f6h,001h,0f7h,001h,0f9h	; 7648  ................
	defb 038h,0fah,001h,0fch,005h,0fdh,001h,0fch,001h,0fah,001h,0f9h,001h,0f7h,001h,0f6h	; 7658  8...............
	defb 001h,0f4h,001h,0f3h,001h,0f1h,001h,0f0h,001h,0eeh,001h,0edh,001h,0ebh,001h,0eah	; 7668  ................
	defb 001h,0e8h,018h,0e7h,001h,0c7h,004h,0a7h,004h,087h,009h,067h,005h,047h,031h,027h	; 7678  ...........g.G1'
	defb 0ffh,0ffh,000h,000h,004h,03eh,001h,05eh,001h,07eh,001h,09eh,001h,0beh,001h,0deh	; 7688  .....>.^.~......
	defb 024h,0feh,001h,0fch,001h,0fbh,001h,0f9h,001h,0f8h,001h,0f6h,001h,0f5h,001h,0f3h	; 7698  $...............
	defb 001h,0f2h,001h,0f0h,001h,0efh,001h,0edh,001h,0ech,001h,0eah,001h,0e9h,028h,0e7h	; 76a8  ..............(.
	defb 030h,0e6h,01fh,0c6h,001h,0c7h,001h,0c9h,001h,0cah,001h,0cch,001h,0cdh,001h,0cfh	; 76b8  0...............
	defb 001h,0d0h,001h,0d2h,001h,0d3h,001h,0d5h,001h,0d6h,001h,0d8h,001h,0d9h,001h,0dbh	; 76c8  ................
	defb 001h,0dch,001h,0deh,005h,0dfh,035h,0ffh,001h,0feh,001h,0fch,001h,0fbh,001h,0f9h	; 76d8  ......5.........
	defb 001h,0f8h,001h,0f6h,001h,0f5h,019h,0f3h,06dh,0d3h,001h,0d2h,001h,0d0h,001h,0cfh	; 76e8  ........m.......
	defb 001h,0cdh,001h,0cch,001h,0cah,065h,0c9h,03bh,0e9h,001h,0e7h,00ch,0e6h,001h,0e7h	; 76f8  ......e.;.......
	defb 001h,0e9h,001h,0eah,001h,0ech,001h,0edh,001h,0efh,001h,0f0h,001h,0f2h,001h,0f3h	; 7708  ................
	defb 001h,0f5h,001h,0f6h,001h,0f8h,001h,0f9h,001h,0fbh,001h,0fch,001h,0feh,060h,0ffh	; 7718  ..............`.
	defb 001h,0feh,001h,0fch,001h,0fbh,001h,0f9h,001h,0f8h,001h,0f6h,001h,0f5h,001h,0f3h	; 7728  ................
	defb 001h,0f2h,001h,0f0h,001h,0efh,001h,0edh,001h,0ech,001h,0eah,001h,0e9h,092h,0e7h	; 7738  ................
	defb 001h,0e9h,001h,0eah,001h,0ech,001h,0edh,001h,0efh,001h,0f0h,001h,0f2h,001h,0f3h	; 7748  ................
	defb 001h,0f5h,001h,0f6h,001h,0f8h,001h,0f9h,001h,0fbh,001h,0fch,001h,0feh,033h,0ffh	; 7758  ..............3.
	defb 053h,0dfh,001h,0deh,001h,0dch,001h,0dbh,001h,0d9h,001h,0d8h,001h,0d6h,001h,0d5h	; 7768  S...............
	defb 001h,0d3h,001h,0d2h,001h,0d0h,001h,0cfh,001h,0cdh,001h,0cch,001h,0cah,001h,0c9h	; 7778  ................
	defb 001h,0c7h,05dh,0c6h,001h,0a6h,001h,086h,001h,066h,001h,046h,031h,026h,0ffh,0ffh	; 7788  ..]......f.F1&..
	defb 005h,002h,009h,022h,005h,042h,009h,062h,00ch,082h,005h,0a2h,001h,0a3h,001h,0a5h	; 7798  ...".B.b........
	defb 001h,0a6h,007h,0a8h,001h,0a9h,001h,0abh,001h,0ach,001h,0aeh,001h,0afh,001h,0b1h	; 77a8  ................
	defb 001h,0b2h,001h,0b4h,001h,0b5h,001h,0b7h,004h,0b8h,001h,0b7h,001h,0b5h,001h,0b4h	; 77b8  ................
	defb 001h,0b2h,001h,0b1h,001h,0afh,001h,0aeh,001h,0ach,001h,0abh,001h,0a9h,011h,0a8h	; 77c8  ................
	defb 004h,0c8h,001h,0c9h,001h,0cbh,001h,0cch,001h,0ceh,001h,0cfh,001h,0d1h,001h,0d2h	; 77d8  ................
	defb 001h,0d4h,001h,0d5h,001h,0d7h,001h,0d8h,001h,0dah,001h,0dbh,001h,0ddh,00bh,0deh	; 77e8  ................
	defb 020h,0ddh,001h,0dbh,001h,0dah,004h,0d8h,001h,0d7h,001h,0d5h,001h,0d4h,001h,0d2h	; 77f8   ...............
	defb 001h,0d1h,001h,0cfh,001h,0ceh,001h,0cch,001h,0cbh,001h,0c9h,001h,0c8h,00fh,0c6h	; 7808  ................
	defb 001h,0c8h,001h,0c9h,001h,0cbh,001h,0cch,001h,0ceh,001h,0cfh,001h,0d1h,00bh,0d2h	; 7818  ................
	defb 047h,0d4h,001h,0d2h,001h,0d1h,001h,0cfh,001h,0ceh,001h,0cch,001h,0cbh,001h,0c9h	; 7828  G...............
	defb 001h,0c8h,001h,0c6h,061h,0c5h,004h,0e5h,001h,0e6h,001h,0e8h,001h,0e9h,001h,0ebh	; 7838  ....a...........
	defb 001h,0ech,001h,0eeh,001h,0efh,001h,0f1h,001h,0f2h,001h,0f4h,001h,0f5h,001h,0f7h	; 7848  ................
	defb 001h,0f8h,001h,0fah,001h,0fbh,001h,0fdh,098h,0feh,001h,0fdh,001h,0fbh,001h,0fah	; 7858  ................
	defb 001h,0f8h,001h,0f7h,001h,0f5h,001h,0f4h,001h,0f2h,001h,0f1h,001h,0efh,001h,0eeh	; 7868  ................
	defb 001h,0ech,001h,0ebh,001h,0e9h,001h,0e8h,0b8h,0e6h,001h,0e8h,001h,0e9h,001h,0ebh	; 7878  ................
	defb 001h,0ech,001h,0eeh,001h,0efh,001h,0f1h,001h,0f2h,001h,0f4h,001h,0f5h,001h,0f7h	; 7888  ................
	defb 001h,0f8h,001h,0fah,0cfh,0fbh,001h,0fah,001h,0f8h,001h,0f7h,04eh,0f5h,001h,0f4h	; 7898  ............N...
	defb 001h,0f2h,001h,0f1h,001h,0efh,001h,0eeh,001h,0ech,00ch,0ebh,02ch,0e9h,001h,0c9h	; 78a8  ............,...
	defb 001h,0a9h,001h,089h,001h,069h,001h,049h,034h,029h,0ffh,0ffh,001h,012h,001h,032h	; 78b8  .....i.I4).....2
	defb 001h,052h,001h,072h,001h,092h,001h,0b2h,001h,0d2h,027h,0f2h,001h,0f0h,001h,0efh	; 78c8  .R.r......'.....
	defb 001h,0edh,001h,0ech,001h,0eah,001h,0e9h,001h,0e7h,001h,0e6h,001h,0e4h,001h,0e3h	; 78d8  ................
	defb 0ffh,0e2h,015h,0e2h,001h,0c2h,001h,0a2h,001h,082h,001h,062h,001h,042h,001h,022h	; 78e8  ...........b.B."
	defb 008h,002h,001h,022h,001h,042h,001h,062h,001h,082h,001h,0a2h,001h,0c2h,033h,0e2h	; 78f8  ...".B.b......3.
	defb 001h,0e3h,001h,0e5h,001h,0e6h,001h,0e8h,001h,0e9h,001h,0ebh,001h,0ech,001h,0eeh	; 7908  ................
	defb 001h,0efh,001h,0f1h,001h,0f2h,001h,0f4h,001h,0f5h,03ah,0f7h,001h,0f5h,001h,0f4h	; 7918  ..........:.....
	defb 001h,0f2h,001h,0f1h,001h,0efh,001h,0eeh,001h,0ech,007h,0ebh,005h,0e9h,07bh,0e8h	; 7928  ..............{.
	defb 001h,0e9h,001h,0ebh,001h,0ech,001h,0eeh,001h,0efh,001h,0f1h,001h,0f2h,001h,0f4h	; 7938  ................
	defb 001h,0f5h,001h,0f7h,0ffh,0f8h,014h,0f8h,001h,0f7h,001h,0f5h,001h,0f4h,001h,0f2h	; 7948  ................
	defb 001h,0f1h,001h,0efh,001h,0eeh,001h,0ech,001h,0ebh,001h,0e9h,001h,0e8h,067h,0e6h	; 7958  ..............g.
	defb 008h,0e5h,001h,0e6h,001h,0e8h,001h,0e9h,001h,0ebh,001h,0ech,001h,0eeh,001h,0efh	; 7968  ................
	defb 001h,0f1h,001h,0f2h,001h,0f4h,001h,0f5h,001h,0f7h,00dh,0f8h,001h,0fah,001h,0fbh	; 7978  ................
	defb 001h,0fdh,001h,0feh,00bh,0ffh,001h,0feh,001h,0fch,001h,0fbh,001h,0f9h,001h,0f8h	; 7988  ................
	defb 012h,0f6h,001h,0d6h,001h,0b6h,001h,096h,001h,076h,001h,056h,031h,036h,0ffh,0ffh	; 7998  .........v.V16..
	defb 001h,038h,001h,058h,001h,078h,001h,098h,001h,0b8h,001h,0d8h,00dh,0f8h,003h,0f7h	; 79a8  .8.X.x..........
	defb 005h,0d7h,001h,0d5h,015h,0d4h,001h,0d2h,001h,0d1h,001h,0cfh,001h,0ceh,001h,0cch	; 79b8  ................
	defb 001h,0cbh,001h,0c9h,001h,0a8h,001h,086h,001h,085h,001h,083h,006h,082h,001h,083h	; 79c8  ................
	defb 001h,085h,001h,086h,001h,0a8h,001h,0c9h,001h,0ebh,001h,0ech,001h,0eeh,001h,0efh	; 79d8  ................
	defb 001h,0f1h,009h,0f2h,001h,0f4h,042h,0f5h,001h,0d5h,014h,0b5h,010h,0d5h,001h,0d4h	; 79e8  ......B.........
	defb 001h,0d2h,001h,0d1h,001h,0cfh,001h,0ceh,001h,0cch,001h,0cbh,001h,0a9h,001h,089h	; 79f8  ................
	defb 001h,069h,001h,049h,001h,029h,003h,009h,001h,029h,001h,049h,001h,069h,001h,089h	; 7a08  .i.I.)...).I.i..
	defb 001h,0a9h,001h,0c9h,04eh,0e9h,04bh,0e8h,001h,0c8h,005h,0a8h,001h,0c8h,005h,0e8h	; 7a18  ....N.K.........
	defb 065h,0c8h,001h,0c9h,001h,0cbh,001h,0cch,001h,0ceh,001h,0cfh,001h,0d1h,001h,0d2h	; 7a28  e...............
	defb 001h,0d4h,001h,0d5h,029h,0d7h,080h,0f7h,001h,0f5h,001h,0f4h,001h,0f2h,001h,0f1h	; 7a38  ....)...........
	defb 001h,0efh,001h,0eeh,001h,0ech,001h,0ebh,001h,0e9h,001h,0e8h,00ch,0e6h,001h,0e5h	; 7a48  ................
	defb 001h,0e3h,017h,0e2h,001h,0e3h,001h,0e5h,001h,0e6h,001h,0e8h,001h,0e9h,001h,0ebh	; 7a58  ................
	defb 001h,0ech,001h,0eeh,001h,0efh,001h,0f1h,001h,0f2h,001h,0f4h,001h,0f5h,045h,0f7h	; 7a68  ..............E.
	defb 001h,0f8h,001h,0fah,001h,0fbh,001h,0fdh,001h,0feh,045h,0ffh,001h,0dfh,001h,0bfh	; 7a78  ..........E.....
	defb 001h,09fh,001h,07fh,001h,05fh,005h,03fh,001h,05fh,001h,07fh,001h,09fh,001h,0bfh	; 7a88  ....._.?._......
	defb 001h,0dfh,005h,0ffh,001h,0feh,001h,0fch,001h,0fbh,001h,0f9h,001h,0f8h,001h,0f6h	; 7a98  ................
	defb 001h,0f5h,001h,0f3h,001h,0f2h,001h,0f0h,001h,0efh,001h,0edh,001h,0ech,001h,0eah	; 7aa8  ................
	defb 001h,0e9h,06fh,0e7h,001h,0c7h,007h,0a7h,001h,0c7h,008h,0e7h,001h,0e9h,001h,0eah	; 7ab8  ..o.............
	defb 001h,0ech,001h,0edh,001h,0efh,001h,0f0h,001h,0f2h,001h,0f3h,001h,0f5h,001h,0f6h	; 7ac8  ................
	defb 001h,0f8h,001h,0f9h,001h,0fbh,001h,0fch,001h,0feh,035h,0ffh,001h,0feh,001h,0fch	; 7ad8  ..........5.....
	defb 016h,0fbh,001h,0dbh,001h,0bbh,001h,09bh,001h,07bh,001h,05bh,031h,03bh,0ffh,0ffh	; 7ae8  .........{.[1;..
	defb 001h,03bh,003h,05bh,004h,07bh,026h,09bh,001h,09ch,001h,09eh,044h,09fh,001h,09eh	; 7af8  .;.[.{&.....D...
	defb 001h,09ch,001h,09bh,001h,099h,001h,098h,001h,096h,001h,095h,001h,093h,001h,0b3h	; 7b08  ................
	defb 004h,0d3h,001h,0d2h,001h,0d0h,006h,0cfh,001h,0d0h,001h,0d2h,00ch,0d3h,012h,0f3h	; 7b18  ................
	defb 001h,0f5h,001h,0f6h,015h,0f8h,001h,0f9h,001h,0fbh,001h,0fch,001h,0feh,058h,0ffh	; 7b28  ..............X.
	defb 001h,0feh,001h,0fch,001h,0fbh,001h,0f9h,001h,0f8h,061h,0f6h,001h,0f5h,001h,0f3h	; 7b38  ..........a.....
	defb 001h,0f2h,001h,0f0h,001h,0efh,001h,0edh,001h,0ech,001h,0eah,001h,0e9h,001h,0e7h	; 7b48  ................
	defb 081h,0e6h,001h,0c6h,008h,0a6h,001h,0c6h,025h,0e6h,001h,0e7h,001h,0e9h,001h,0eah	; 7b58  ........%.......
	defb 001h,0ech,001h,0edh,001h,0efh,001h,0f0h,001h,0f2h,001h,0f3h,001h,0f5h,001h,0f6h	; 7b68  ................
	defb 001h,0f8h,001h,0f9h,001h,0fbh,001h,0fch,001h,0feh,04ch,0ffh,001h,0feh,001h,0fch	; 7b78  ..........L.....
	defb 001h,0fbh,001h,0f9h,001h,0f8h,001h,0f6h,02fh,0f5h,001h,0f3h,001h,0f2h,001h,0f0h	; 7b88  ......../.......
	defb 001h,0efh,001h,0edh,001h,0ech,001h,0eah,001h,0e9h,001h,0e7h,09ah,0e6h,001h,0e4h	; 7b98  ................
	defb 001h,0e3h,080h,0e2h,001h,0c2h,001h,0a2h,001h,082h,001h,062h,001h,042h,001h,022h	; 7ba8  ...........b.B."
	defb 005h,002h,001h,022h,001h,042h,001h,062h,001h,082h,001h,0a2h,001h,0c2h,050h,0e2h	; 7bb8  ...".B.b......P.
	defb 001h,0c2h,001h,0a2h,001h,082h,001h,062h,001h,042h,031h,022h,0ffh,0ffh,003h,006h	; 7bc8  .......b.B1"....
	defb 001h,026h,001h,046h,001h,066h,003h,086h,020h,0a6h,001h,0a4h,001h,0a3h,01fh,0a2h	; 7bd8  .&.F.f.. .......
	defb 014h,0c2h,010h,0e2h,001h,0e3h,001h,0e5h,001h,0e6h,001h,0e8h,001h,0e9h,001h,0ebh	; 7be8  ................
	defb 001h,0ech,001h,0eeh,001h,0efh,001h,0f1h,02eh,0f2h,001h,0f1h,001h,0efh,001h,0eeh	; 7bf8  ................
	defb 001h,0ech,001h,0ebh,001h,0e9h,001h,0e8h,001h,0e6h,009h,0e5h,001h,0e3h,0ffh,0e2h	; 7c08  ................
	defb 01ch,0e2h,001h,0e3h,001h,0e5h,00bh,0e6h,001h,0e8h,001h,0e9h,001h,0ebh,001h,0ech	; 7c18  ................
	defb 001h,0eeh,001h,0efh,001h,0f1h,001h,0f2h,001h,0f4h,001h,0f5h,001h,0f7h,027h,0f8h	; 7c28  ..............'.
	defb 001h,0f7h,001h,0f5h,056h,0f4h,001h,0f2h,001h,0f1h,001h,0efh,001h,0eeh,001h,0ech	; 7c38  ....V...........
	defb 001h,0ebh,001h,0e9h,004h,0e8h,001h,0e6h,043h,0e5h,007h,0c5h,011h,0e5h,001h,0e6h	; 7c48  ........C.......
	defb 001h,0e8h,001h,0e9h,001h,0ebh,001h,0ech,001h,0eeh,001h,0efh,001h,0f1h,001h,0f2h	; 7c58  ................
	defb 001h,0f4h,001h,0f5h,001h,0f7h,001h,0f8h,001h,0fah,001h,0fbh,001h,0fdh,001h,0feh	; 7c68  ................
	defb 048h,0ffh,001h,0feh,001h,0fch,001h,0fbh,001h,0f9h,001h,0f8h,001h,0f6h,001h,0f5h	; 7c78  H...............
	defb 001h,0f3h,001h,0f2h,001h,0f0h,001h,0efh,001h,0edh,001h,0ech,001h,0eah,001h,0e9h	; 7c88  ................
	defb 013h,0e7h,07dh,0e6h,001h,0e7h,001h,0e9h,001h,0eah,001h,0ech,001h,0edh,001h,0efh	; 7c98  ..}.............
	defb 001h,0f0h,001h,0f2h,001h,0f3h,001h,0f5h,001h,0f6h,01bh,0f8h,001h,0f9h,001h,0fbh	; 7ca8  ................
	defb 001h,0fch,001h,0feh,01ah,0ffh,001h,0feh,001h,0fch,001h,0fbh,001h,0f9h,001h,0f8h	; 7cb8  ................
	defb 001h,0f6h,001h,0f5h,001h,0f3h,001h,0f2h,001h,0f0h,001h,0efh,001h,0edh,001h,0ech	; 7cc8  ................
	defb 001h,0eah,001h,0e9h,001h,0e7h,024h,0e6h,001h,0e7h,00ah,0e9h,001h,0c9h,001h,0a9h	; 7cd8  ......$.........
	defb 001h,089h,001h,069h,001h,049h,031h,029h,0ffh,0ffh	; 7ce8  ...i.I1)..

; ----------------------------------------------------------------------
; DATOS textura_del_asfalto: Ocho veces, cada una corrida un punto
;   0x7cf2..0x9482  (6032 bytes)
DATA_textura_del_asfalto:
	defb 01ch,000h,032h,016h,000h,038h,068h,058h,01ch,000h,032h,016h,000h,038h,068h,058h	; 7cf2  ..2..8hX..2..8hX
	defb 06eh,01ch,041h,041h,038h,076h,082h,084h,06eh,01ch,041h,041h,038h,076h,082h,084h	; 7d02  n.AA8v..n.AA8v..
	defb 0ffh,036h,000h,000h,06ch,0ffh,000h,002h,0ffh,036h,000h,000h,06ch,0ffh,000h,002h	; 7d12  .6..l....6..l...
	defb 07fh,05fh,000h,080h,0fah,0feh,001h,000h,07fh,05fh,000h,080h,0fah,0feh,001h,000h	; 7d22  ._......._......
	defb 0bfh,02fh,080h,000h,0f4h,0fdh,001h,001h,0bfh,02fh,080h,000h,0f4h,0fdh,001h,001h	; 7d32  ./......./......
	defb 07fh,05bh,001h,080h,0dah,0feh,000h,0a0h,07fh,05bh,001h,080h,0dah,0feh,000h,0a0h	; 7d42  .[.......[......
	defb 0beh,006h,004h,020h,060h,07dh,001h,008h,0beh,006h,004h,020h,060h,07dh,001h,008h	; 7d52  ... `}..... `}..
	defb 05ch,002h,048h,00ah,040h,03ah,06ah,002h,05ch,002h,048h,00ah,040h,03ah,06ah,002h	; 7d62  \.H.@:j.\.H.@:j.
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 7d72  ................
	defb 0ffh,000h,0ffh,000h,0feh,000h,00fh,000h,0ffh,000h,0f8h,000h,038h,001h,001h,0b0h	; 7d82  ............8...
	defb 0ffh,000h,0f0h,007h,010h,086h,000h,0d6h,0ffh,000h,0e0h,00fh,000h,0ceh,000h,02fh	; 7d92  .............../
	defb 0ffh,000h,0e0h,00fh,000h,09fh,000h,0ffh,0ffh,000h,0c0h,016h,000h,05fh,000h,0bfh	; 7da2  ............._..
	defb 0ffh,000h,0c0h,019h,000h,09fh,000h,0ceh,0ffh,000h,0e0h,003h,000h,0efh,000h,021h	; 7db2  ...............!
	defb 0ffh,000h,0f8h,000h,000h,06eh,0e0h,004h,0ffh,000h,0f0h,004h,000h,006h,0c0h,00ah	; 7dc2  .....n..........
	defb 0ffh,000h,0e0h,00eh,000h,0e8h,080h,015h,0ffh,000h,0c0h,018h,000h,00eh,000h,049h	; 7dd2  ...............I
	defb 0ffh,000h,0c0h,010h,000h,036h,000h,003h,0ffh,000h,0c0h,006h,000h,0fdh,000h,0f9h	; 7de2  .....6..........
	defb 0ffh,000h,0e0h,00fh,000h,0c0h,000h,006h,0fch,001h,000h,0eeh,00ch,000h,000h,0a7h	; 7df2  ................
	defb 0f1h,006h,0f0h,000h,007h,090h,000h,04fh,0e7h,008h,0feh,000h,007h,0a8h,080h,02eh	; 7e02  .......O........
	defb 0cfh,010h,0fch,001h,061h,014h,0c0h,00fh,0dfh,020h,0fch,001h,070h,00ah,0e0h,006h	; 7e12  ....a.... ..p...
	defb 093h,028h,0f8h,002h,090h,029h,070h,007h,0bfh,040h,0f8h,002h,0fah,004h,030h,086h	; 7e22  .(...)p..@....0.
	defb 0a7h,050h,0f1h,004h,0cbh,014h,010h,047h,0a7h,050h,0e3h,008h,0cbh,014h,080h,025h	; 7e32  .P.....G.P.....%
	defb 0bfh,040h,0c7h,010h,0fbh,004h,0e0h,002h,0b3h,048h,0efh,000h,09bh,024h,0f0h,006h	; 7e42  .@.......H...$..
	defb 09fh,020h,0ffh,000h,0f3h,008h,0f0h,007h,0dfh,020h,0ffh,000h,0f7h,008h,0f0h,004h	; 7e52  . ....... ......
	defb 0cfh,010h,0ffh,000h,0e7h,010h,0c0h,020h,0e7h,008h,0ffh,000h,0cfh,020h,080h,041h	; 7e62  ....... ..... .A
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0e3h,01ch,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 7e72  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7e82  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 7e92  ................
	defb 00fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,007h,0b0h,0ffh,000h,0ffh,000h,0ffh,000h	; 7ea2  ................
	defb 003h,078h,0ffh,000h,0ffh,000h,0ffh,000h,001h,0fch,0ffh,000h,0ffh,000h,0ffh,000h	; 7eb2  .x..............
	defb 000h,07ch,03fh,000h,0ffh,000h,0ffh,000h,000h,0fdh,01fh,040h,0ffh,000h,0ffh,000h	; 7ec2  .|?........@....
	defb 000h,0fah,03fh,080h,0ffh,000h,0ffh,000h,000h,0f5h,07fh,000h,0ffh,000h,0ffh,000h	; 7ed2  ..?.............
	defb 000h,0f0h,07fh,000h,0ffh,000h,0ffh,000h,000h,0efh,07fh,000h,0ffh,000h,0ffh,000h	; 7ee2  ................
	defb 000h,045h,07fh,000h,0ffh,000h,0ffh,000h,020h,088h,000h,0bfh,01fh,0c0h,0ffh,000h	; 7ef2  .E...... .......
	defb 060h,00ah,03fh,080h,0c7h,030h,0ffh,000h,0c3h,014h,012h,04dh,0f3h,008h,0ffh,000h	; 7f02  `.?..0.....M....
	defb 007h,028h,012h,040h,0f9h,004h,0ffh,000h,007h,0a8h,08fh,020h,0fdh,002h,0ffh,000h	; 7f12  .(.@....... ....
	defb 00fh,090h,08fh,020h,0fch,002h,0ffh,000h,00fh,090h,0c7h,010h,0feh,001h,0ffh,000h	; 7f22  ... ............
	defb 00fh,010h,0c7h,010h,0feh,001h,0ffh,000h,00fh,030h,0e3h,008h,0feh,001h,0ffh,000h	; 7f32  .........0......
	defb 00fh,0d0h,0f1h,004h,0feh,001h,0ffh,000h,08fh,070h,0fbh,000h,0feh,001h,0ffh,000h	; 7f42  .........p......
	defb 047h,028h,0ffh,000h,0fch,002h,0ffh,000h,017h,048h,0ffh,000h,0fdh,002h,0ffh,000h	; 7f52  G(.......H......
	defb 033h,084h,0f3h,000h,079h,004h,0ffh,000h,0f9h,002h,0f3h,00ch,073h,088h,0ffh,000h	; 7f62  3...y.......s...
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 7f72  .....0..........
	defb 0ffh,000h,0f8h,000h,03ch,000h,007h,000h,0ffh,000h,0f0h,007h,010h,082h,000h,0e8h	; 7f82  ....<...........
	defb 0ffh,000h,0e0h,00fh,000h,0ceh,000h,017h,0ffh,000h,0e0h,00bh,000h,01fh,000h,0ffh	; 7f92  ................
	defb 0ffh,000h,0e0h,004h,000h,05fh,000h,00eh,0ffh,000h,0c0h,019h,000h,09fh,000h,081h	; 7fa2  ....._..........
	defb 0ffh,000h,0e0h,003h,000h,0efh,000h,000h,0ffh,000h,0fch,000h,000h,06eh,000h,069h	; 7fb2  .............n.i
	defb 0ffh,000h,0f0h,000h,000h,000h,0f0h,003h,0ffh,000h,0e0h,00eh,000h,0eeh,0e0h,007h	; 7fc2  ................
	defb 0ffh,000h,0c0h,018h,000h,006h,0c0h,007h,0ffh,000h,0c0h,010h,000h,07eh,000h,00fh	; 7fd2  .............~..
	defb 0ffh,000h,0e0h,00fh,000h,0fdh,000h,0d3h,0ffh,000h,0e0h,00fh,000h,000h,000h,03dh	; 7fe2  ...............=
	defb 0fch,001h,000h,0ech,00ch,060h,000h,0bch,0f1h,006h,0f1h,000h,004h,051h,001h,078h	; 7ff2  .....`.......Q.x
	defb 0e7h,008h,0fah,004h,002h,0a8h,000h,07eh,0cfh,010h,0fch,001h,060h,014h,000h,0bbh	; 8002  .......~....`...
	defb 0dfh,020h,0fch,001h,010h,02ah,000h,04dh,09fh,020h,0f8h,002h,0f0h,009h,000h,023h	; 8012  . ...*.M. .....#
	defb 0bfh,040h,0f8h,002h,0cah,014h,00ch,0a0h,0bfh,040h,0f1h,004h,0cbh,014h,00fh,040h	; 8022  .@.......@.....@
	defb 0bfh,040h,0e3h,008h,0fbh,004h,00eh,0a0h,0bfh,040h,0c7h,010h,0f8h,007h,000h,053h	; 8032  .@.......@.....S
	defb 0b3h,048h,0efh,000h,0f0h,00ch,001h,064h,0b3h,048h,0ffh,000h,0f8h,006h,002h,008h	; 8042  .H.....d.H......
	defb 099h,024h,0ffh,000h,0f3h,008h,002h,0a9h,0dfh,020h,0ffh,000h,0f7h,008h,0f0h,004h	; 8052  .$....... ......
	defb 0ceh,011h,07fh,000h,0e7h,010h,0f8h,003h,0e7h,008h,0ffh,000h,0cfh,020h,0ffh,000h	; 8062  ............. ..
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0ffh,000h,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 8072  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8082  ................
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 8092  ?...............
	defb 007h,070h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h	; 80a2  .p..............
	defb 001h,0fch,0ffh,000h,0ffh,000h,0ffh,000h,001h,07ch,0ffh,000h,0ffh,000h,0ffh,000h	; 80b2  .........|......
	defb 000h,0fch,03fh,000h,0ffh,000h,0ffh,000h,000h,0fah,03fh,080h,0ffh,000h,0ffh,000h	; 80c2  ..?.......?.....
	defb 000h,0f5h,07fh,000h,0ffh,000h,0ffh,000h,000h,0e0h,0ffh,000h,0ffh,000h,0ffh,000h	; 80d2  ................
	defb 000h,09fh,07fh,000h,0ffh,000h,0ffh,000h,000h,005h,07fh,000h,0ffh,000h,0ffh,000h	; 80e2  ................
	defb 0e0h,008h,000h,0bfh,01fh,0c0h,0ffh,000h,0e0h,008h,03fh,080h,0c7h,030h,0ffh,000h	; 80f2  ..........?..0..
	defb 0c1h,012h,00fh,050h,0f3h,008h,0ffh,000h,003h,024h,00fh,040h,0f9h,004h,0ffh,000h	; 8102  ...P.....$.@....
	defb 006h,089h,00fh,020h,0fdh,002h,0ffh,000h,004h,062h,08fh,020h,0fch,002h,0ffh,000h	; 8112  ... .....b. ....
	defb 003h,0f8h,0c7h,010h,0feh,001h,0ffh,000h,001h,074h,0c7h,010h,0feh,001h,0ffh,000h	; 8122  .........t......
	defb 001h,024h,0e3h,008h,0feh,001h,0ffh,000h,001h,044h,0f1h,004h,0feh,001h,0ffh,000h	; 8132  .$.......D......
	defb 003h,088h,0fbh,000h,0e6h,009h,0ffh,000h,087h,070h,0ffh,000h,0feh,001h,0ffh,000h	; 8142  .........p......
	defb 007h,0e8h,0ffh,000h,0dch,002h,0ffh,000h,017h,008h,0feh,000h,05dh,022h,0ffh,000h	; 8152  ............]"..
	defb 033h,084h,0feh,001h,079h,084h,0ffh,000h,0f9h,002h,0ffh,000h,0f3h,008h,0ffh,000h	; 8162  3...y...........
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 8172  .....0..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,03fh,000h,00fh,000h	; 8182  ............?...
	defb 0ffh,000h,0f0h,007h,018h,080h,001h,0f0h,0ffh,000h,0e0h,00dh,000h,007h,000h,00eh	; 8192  ................
	defb 0ffh,000h,0e0h,002h,000h,05fh,000h,0ffh,0ffh,000h,0c0h,01dh,000h,09fh,000h,003h	; 81a2  ....._..........
	defb 0ffh,000h,0c0h,01bh,000h,0ceh,000h,000h,0ffh,000h,0e0h,003h,000h,0e0h,000h,000h	; 81b2  ................
	defb 0ffh,000h,0fch,000h,000h,06eh,000h,0d3h,0ffh,000h,0f0h,000h,000h,006h,0c0h,00fh	; 81c2  .....n..........
	defb 0ffh,000h,0e0h,00eh,000h,09eh,000h,037h,0ffh,000h,0c0h,010h,000h,07ch,000h,0f7h	; 81d2  .......7.....|..
	defb 0ffh,000h,0e0h,00fh,000h,0f1h,000h,0bbh,0ffh,000h,0e0h,00fh,000h,083h,000h,0c0h	; 81e2  ................
	defb 0ffh,000h,0f0h,006h,018h,043h,000h,065h,0fch,001h,000h,0f9h,00ch,061h,000h,0b2h	; 81f2  .....C.e.....a..
	defb 0f1h,006h,0feh,000h,006h,090h,000h,0f5h,0e7h,008h,0a6h,058h,003h,0a8h,000h,06ah	; 8202  ...........X...j
	defb 0cfh,010h,0a4h,001h,061h,014h,080h,01dh,0dfh,020h,0fch,001h,070h,00ah,0c0h,01eh	; 8212  ....a.... ..p...
	defb 09fh,020h,0f8h,002h,0f0h,009h,070h,00eh,0bfh,040h,0f8h,002h,0fah,004h,030h,086h	; 8222  . ....p..@....0.
	defb 0bfh,040h,0f1h,004h,0fbh,004h,000h,054h,0bfh,040h,0e3h,008h,0fbh,004h,080h,021h	; 8232  .@.....T.@.....!
	defb 0bfh,040h,0c7h,010h,0fbh,004h,0c0h,012h,0bfh,040h,0efh,000h,0fbh,004h,0e2h,00ch	; 8242  .@.......@......
	defb 09fh,020h,0ffh,000h,0f3h,008h,0e4h,009h,0dfh,020h,0ffh,000h,0f7h,008h,0e2h,00ch	; 8252  . ....... ......
	defb 0cfh,010h,09bh,000h,0e7h,010h,0c0h,037h,0e7h,008h,09bh,064h,0cfh,020h,083h,048h	; 8262  .......7...d. .H
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0ffh,000h,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 8272  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8282  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8292  ........?.......
	defb 00fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,007h,070h,0ffh,000h,0ffh,000h,0ffh,000h	; 82a2  .........p......
	defb 003h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,001h,07ch,0ffh,000h,0ffh,000h,0ffh,000h	; 82b2  .........|......
	defb 001h,0fch,0ffh,000h,0ffh,000h,0ffh,000h,000h,0fch,03fh,000h,0ffh,000h,0ffh,000h	; 82c2  ..........?.....
	defb 000h,0fdh,03fh,080h,0ffh,000h,0ffh,000h,000h,0fah,07fh,000h,0ffh,000h,0ffh,000h	; 82d2  ..?.............
	defb 000h,080h,07fh,000h,0ffh,000h,0ffh,000h,000h,07fh,07fh,000h,0ffh,000h,0ffh,000h	; 82e2  ................
	defb 000h,005h,07fh,000h,0ffh,000h,0ffh,000h,020h,088h,000h,0bfh,01fh,0c0h,0ffh,000h	; 82f2  ........ .......
	defb 060h,00ah,03fh,080h,0c7h,030h,0ffh,000h,043h,014h,01fh,040h,0f3h,008h,0ffh,000h	; 8302  `.?..0..C..@....
	defb 007h,028h,01fh,040h,0f9h,004h,0ffh,000h,007h,028h,08fh,020h,0fdh,002h,0ffh,000h	; 8312  .(.@.....(. ....
	defb 00ch,092h,08fh,020h,0e4h,00ah,0ffh,000h,00fh,050h,0c7h,010h,0feh,001h,0ffh,000h	; 8322  ... .....P......
	defb 029h,094h,0c7h,010h,0f2h,005h,0ffh,000h,049h,014h,0e3h,008h,0f2h,005h,0ffh,000h	; 8332  ).......I.......
	defb 00fh,0d0h,0f1h,004h,0feh,001h,0ffh,000h,08ch,062h,0fbh,000h,0e6h,009h,0ffh,000h	; 8342  .........b......
	defb 047h,028h,0ffh,000h,0fch,002h,0ffh,000h,097h,048h,0ffh,000h,0fdh,002h,0ffh,000h	; 8352  G(.......H......
	defb 033h,084h,0ffh,000h,0f9h,004h,0ffh,000h,0f9h,002h,0ffh,000h,0f3h,008h,0ffh,000h	; 8362  3...............
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 8372  .....0..........
	defb 0ffh,000h,0f8h,000h,03ch,000h,007h,000h,0ffh,000h,0f0h,007h,010h,082h,000h,0e8h	; 8382  ....<...........
	defb 0ffh,000h,0e0h,00fh,000h,0ceh,000h,017h,0ffh,000h,0e0h,00bh,000h,01fh,000h,0ffh	; 8392  ................
	defb 0ffh,000h,0e0h,004h,000h,05fh,000h,00eh,0ffh,000h,0c0h,019h,000h,09fh,000h,081h	; 83a2  ....._..........
	defb 0ffh,000h,0e0h,003h,000h,0efh,000h,000h,0ffh,000h,0fch,000h,000h,06eh,000h,069h	; 83b2  .............n.i
	defb 0ffh,000h,0f0h,000h,000h,000h,0f0h,007h,0ffh,000h,0e0h,00eh,000h,0eeh,0e0h,00fh	; 83c2  ................
	defb 0ffh,000h,0c0h,018h,000h,006h,080h,01fh,0ffh,000h,0c0h,010h,000h,07eh,000h,027h	; 83d2  .............~.'
	defb 0ffh,000h,0e0h,00fh,000h,0fch,000h,0fah,0ffh,000h,0e0h,00fh,000h,001h,000h,0f8h	; 83e2  ................
	defb 0fch,001h,000h,0ech,00ch,061h,000h,0e2h,0f1h,006h,0f1h,000h,004h,051h,000h,0f0h	; 83f2  .....a.......Q..
	defb 0e7h,008h,03eh,0c0h,002h,0a8h,000h,0d5h,0cch,012h,09ch,001h,060h,014h,000h,0f2h	; 8402  ..>.........`...
	defb 0d9h,024h,0fch,001h,070h,00ah,000h,0d5h,09fh,020h,0f8h,002h,0f0h,008h,008h,0e2h	; 8412  .$..p.... ......
	defb 0b3h,048h,0f8h,002h,0fah,004h,00ch,040h,0bfh,040h,0f1h,004h,0fbh,004h,00fh,020h	; 8422  .H.....@.@..... 
	defb 0bfh,040h,0e3h,008h,0fbh,004h,00eh,060h,0bfh,040h,0c7h,010h,0f8h,005h,000h,063h	; 8432  .@.....`.@.....c
	defb 0bfh,040h,0efh,000h,0b0h,008h,000h,064h,0bfh,040h,0ffh,000h,0d8h,026h,002h,008h	; 8442  .@.....d.@...&..
	defb 09fh,020h,0ffh,000h,0b3h,008h,000h,0afh,0dfh,020h,0ffh,000h,037h,048h,0f1h,000h	; 8452  . ....... ..7H..
	defb 0cfh,010h,0f9h,000h,067h,090h,0f8h,007h,0e7h,008h,0f9h,006h,0cfh,020h,0ffh,000h	; 8462  ....g........ ..
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0ffh,000h,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 8472  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8482  ................
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 8492  ?...............
	defb 007h,070h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h	; 84a2  .p..............
	defb 001h,0fch,0ffh,000h,0ffh,000h,0ffh,000h,001h,07ch,0ffh,000h,0ffh,000h,0ffh,000h	; 84b2  .........|......
	defb 000h,0fch,03fh,000h,0ffh,000h,0ffh,000h,000h,0fah,03fh,080h,0ffh,000h,0ffh,000h	; 84c2  ..?.......?.....
	defb 000h,0f5h,07fh,000h,0ffh,000h,0ffh,000h,000h,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 84d2  ................
	defb 000h,03fh,07fh,000h,0ffh,000h,0ffh,000h,000h,005h,07fh,000h,0ffh,000h,0ffh,000h	; 84e2  .?..............
	defb 0e0h,008h,000h,0bfh,01fh,0c0h,0ffh,000h,0e0h,008h,03fh,080h,0c7h,030h,0ffh,000h	; 84f2  ..........?..0..
	defb 041h,012h,01eh,041h,073h,088h,0ffh,000h,003h,094h,01eh,040h,069h,014h,0ffh,000h	; 8502  A..As......@i...
	defb 007h,048h,08fh,020h,0e5h,00ah,0ffh,000h,007h,0a8h,08fh,020h,0f4h,002h,0ffh,000h	; 8512  .H. ....... ....
	defb 003h,058h,0c7h,010h,0feh,001h,0ffh,000h,001h,034h,0c7h,010h,0feh,001h,0ffh,000h	; 8522  .X.......4......
	defb 001h,054h,0e3h,008h,0feh,001h,0ffh,000h,003h,098h,0f1h,004h,0feh,001h,0ffh,000h	; 8532  .T..............
	defb 007h,050h,0fbh,000h,0feh,001h,0ffh,000h,084h,032h,0ffh,000h,0feh,001h,0ffh,000h	; 8542  .P.......2......
	defb 084h,02ah,0ffh,000h,0fch,002h,0ffh,000h,017h,048h,0ffh,000h,0fdh,002h,0ffh,000h	; 8552  .*.......H......
	defb 033h,084h,03fh,080h,0f9h,004h,0ffh,000h,0f9h,002h,0cfh,020h,0f3h,008h,0ffh,000h	; 8562  3.?........ ....
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 8572  .....0..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8582  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8592  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 85a2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,000h,0f0h,000h,00fh,000h	; 85b2  ................
	defb 0ffh,000h,0c0h,01eh,040h,00dh,003h,0f0h,0ffh,000h,080h,03fh,000h,03ch,000h,0ech	; 85c2  ....@......?.<..
	defb 0ffh,000h,080h,03eh,000h,07fh,000h,01fh,0ffh,000h,000h,059h,000h,07fh,000h,0ffh	; 85d2  ...>.......Y....
	defb 0ffh,000h,000h,062h,000h,07ch,000h,0ffh,0ffh,000h,080h,007h,000h,07eh,000h,01ch	; 85e2  ...b.|.......~..
	defb 0ffh,000h,0f0h,001h,000h,0bch,000h,0c3h,0ffh,000h,0fdh,000h,003h,038h,0c0h,007h	; 85f2  .............8..
	defb 0ffh,000h,0f8h,002h,003h,000h,000h,027h,0ffh,000h,0f0h,004h,000h,038h,000h,057h	; 8602  .......'.....8.W
	defb 0ffh,000h,0e0h,00eh,000h,09ah,000h,0afh,0ffh,000h,0c0h,018h,000h,075h,000h,04fh	; 8612  .............u.O
	defb 0ffh,000h,0c0h,010h,000h,0e0h,000h,00fh,0ffh,000h,0c0h,00fh,000h,097h,000h,0e0h	; 8622  ................
	defb 0ffh,000h,0e0h,00fh,000h,000h,000h,00fh,0fch,001h,000h,0eeh,00ch,060h,000h,0afh	; 8632  .............`..
	defb 0f1h,006h,0f0h,000h,006h,090h,000h,04eh,0e7h,008h,0feh,000h,003h,0a8h,000h,02fh	; 8642  .......N......./
	defb 0cfh,010h,0fch,001h,061h,014h,080h,00eh,0dfh,020h,0fch,001h,070h,00ah,0c0h,006h	; 8652  ....a.... ..p...
	defb 093h,028h,0f8h,002h,090h,029h,060h,007h,0bfh,040h,0f8h,002h,0fah,004h,030h,086h	; 8662  .(...)`..@....0.
	defb 0a7h,050h,0f1h,004h,0cbh,014h,010h,047h,0a7h,050h,0e3h,008h,0cbh,014h,080h,025h	; 8672  .P.....G.P.....%
	defb 0bfh,040h,0c7h,010h,0fbh,004h,0e0h,002h,0b3h,048h,0efh,000h,09bh,024h,0f0h,006h	; 8682  .@.......H...$..
	defb 09fh,020h,0ffh,000h,0f3h,008h,0f0h,007h,0dfh,020h,0ffh,000h,0f7h,008h,0f0h,004h	; 8692  . ....... ......
	defb 0cfh,010h,0ffh,000h,0e7h,010h,0c0h,020h,0e7h,008h,0ffh,000h,0cfh,020h,080h,041h	; 86a2  ....... ..... .A
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0e3h,01ch,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 86b2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 86c2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 86d2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 86e2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 86f2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8702  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 8712  ........?.......
	defb 01fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h	; 8722  .@..............
	defb 00fh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h	; 8732  ................
	defb 008h,0e0h,03fh,000h,0ffh,000h,0ffh,000h,000h,0e2h,01fh,080h,0ffh,000h,0ffh,000h	; 8742  ..?.............
	defb 000h,0c5h,01fh,040h,0ffh,000h,0ffh,000h,000h,08ah,01fh,080h,0ffh,000h,0ffh,000h	; 8752  ...@............
	defb 000h,080h,03fh,000h,0ffh,000h,0ffh,000h,000h,0bfh,07fh,000h,0ffh,000h,0ffh,000h	; 8762  ..?.............
	defb 000h,005h,07fh,000h,0ffh,000h,0ffh,000h,060h,008h,000h,0bfh,01fh,0c0h,0ffh,000h	; 8772  ........`.......
	defb 0e0h,008h,03fh,080h,0c7h,030h,0ffh,000h,041h,012h,012h,04dh,0f3h,008h,0ffh,000h	; 8782  ..?..0..A..M....
	defb 003h,0a4h,012h,040h,0f9h,004h,0ffh,000h,007h,0a8h,08fh,020h,0fdh,002h,0ffh,000h	; 8792  ...@....... ....
	defb 007h,088h,08fh,020h,0fch,002h,0ffh,000h,00fh,090h,0c7h,010h,0feh,001h,0ffh,000h	; 87a2  ... ............
	defb 00fh,010h,0c7h,010h,0feh,001h,0ffh,000h,00fh,030h,0e3h,008h,0feh,001h,0ffh,000h	; 87b2  .........0......
	defb 00fh,0d0h,0f1h,004h,0feh,001h,0ffh,000h,08fh,070h,0fbh,000h,0feh,001h,0ffh,000h	; 87c2  .........p......
	defb 047h,028h,0ffh,000h,0fch,002h,0ffh,000h,017h,048h,0ffh,000h,0fdh,002h,0ffh,000h	; 87d2  G(.......H......
	defb 033h,084h,0f3h,000h,079h,004h,0ffh,000h,0f9h,002h,0f3h,00ch,073h,088h,0ffh,000h	; 87e2  3...y.......s...
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 87f2  .....0..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8802  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8812  ................
	defb 0ffh,000h,007h,000h,0ffh,000h,0ffh,000h,0feh,000h,003h,0f8h,003h,000h,0ffh,000h	; 8822  ................
	defb 0fch,001h,000h,0b0h,000h,0cch,07fh,000h,0fch,000h,000h,041h,000h,0f1h,01fh,080h	; 8832  ...........A....
	defb 0f8h,003h,000h,09bh,000h,0ffh,007h,0e0h,0fch,000h,000h,073h,000h,0cfh,003h,0e8h	; 8842  ...........s....
	defb 0ffh,000h,000h,07bh,000h,0e1h,001h,0dch,0ffh,000h,080h,00dh,000h,0e0h,000h,03eh	; 8852  ...{...........>
	defb 0ffh,000h,0f0h,001h,000h,08dh,000h,01eh,0ffh,000h,0fch,000h,00fh,060h,000h,03eh	; 8862  .............`.>
	defb 0ffh,000h,0feh,000h,007h,0f0h,000h,03eh,0ffh,000h,0feh,000h,007h,070h,000h,03eh	; 8872  .......>.....p.>
	defb 0ffh,000h,0f0h,000h,00eh,0e0h,001h,0bch,0ffh,000h,0e0h,00eh,01eh,0c0h,001h,07ch	; 8882  ...............|
	defb 0ffh,000h,0c0h,019h,01eh,080h,001h,07ch,0ffh,000h,0c0h,013h,000h,040h,000h,004h	; 8892  .......|.....@..
	defb 0ffh,000h,0e0h,00eh,000h,01fh,000h,07bh,0ffh,000h,0e0h,00eh,000h,060h,000h,078h	; 88a2  .......{.....`.x
	defb 0fch,001h,000h,0edh,00ch,041h,003h,070h,0f1h,006h,0f0h,000h,006h,090h,001h,07ch	; 88b2  .....A.p.......|
	defb 0e7h,008h,0fah,004h,002h,0a8h,000h,07eh,0cfh,010h,0fch,001h,060h,014h,000h,0bbh	; 88c2  .......~....`...
	defb 0dfh,020h,0fch,001h,010h,02ah,000h,04dh,09fh,020h,0f8h,002h,0f0h,009h,000h,023h	; 88d2  . ...*.M. .....#
	defb 0bfh,040h,0f8h,002h,0cah,014h,00ch,0a0h,0bfh,040h,0f1h,004h,0cbh,014h,00fh,040h	; 88e2  .@.......@.....@
	defb 0bfh,040h,0e3h,008h,0fbh,004h,00eh,0a0h,0bfh,040h,0c7h,010h,0f8h,007h,000h,053h	; 88f2  .@.......@.....S
	defb 0b3h,048h,0efh,000h,0f0h,00ch,001h,064h,0b3h,048h,0ffh,000h,0f8h,006h,002h,008h	; 8902  .H.....d.H......
	defb 099h,024h,0ffh,000h,0f3h,008h,002h,0a9h,0dfh,020h,0ffh,000h,0f7h,008h,0f0h,004h	; 8912  .$....... ......
	defb 0ceh,011h,07fh,000h,0e7h,010h,0f8h,003h,0e7h,008h,0ffh,000h,0cfh,020h,0ffh,000h	; 8922  ............. ..
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0ffh,000h,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 8932  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8942  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8952  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8962  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8972  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8982  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8992  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 89a2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 89b2  ................
	defb 0e0h,000h,03fh,000h,0ffh,000h,0ffh,000h,0c0h,01ah,03fh,080h,0ffh,000h,0ffh,000h	; 89c2  ..?.......?.....
	defb 0e0h,005h,07fh,000h,0ffh,000h,0ffh,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 89d2  ................
	defb 000h,0ffh,07fh,000h,0ffh,000h,0ffh,000h,000h,005h,07fh,000h,0ffh,000h,0ffh,000h	; 89e2  ................
	defb 0e0h,008h,000h,0bfh,01fh,0c0h,0ffh,000h,0e0h,008h,03fh,080h,0c7h,030h,0ffh,000h	; 89f2  ..........?..0..
	defb 0c1h,012h,00fh,050h,0f3h,008h,0ffh,000h,003h,024h,00fh,040h,0f9h,004h,0ffh,000h	; 8a02  ...P.....$.@....
	defb 006h,089h,00fh,020h,0fdh,002h,0ffh,000h,004h,062h,08fh,020h,0fch,002h,0ffh,000h	; 8a12  ... .....b. ....
	defb 003h,0f8h,0c7h,010h,0feh,001h,0ffh,000h,001h,074h,0c7h,010h,0feh,001h,0ffh,000h	; 8a22  .........t......
	defb 001h,024h,0e3h,008h,0feh,001h,0ffh,000h,001h,044h,0f1h,004h,0feh,001h,0ffh,000h	; 8a32  .$.......D......
	defb 003h,088h,0fbh,000h,0e6h,009h,0ffh,000h,087h,070h,0ffh,000h,0feh,001h,0ffh,000h	; 8a42  .........p......
	defb 007h,0e8h,0ffh,000h,0dch,002h,0ffh,000h,017h,008h,0feh,000h,05dh,022h,0ffh,000h	; 8a52  ............]"..
	defb 033h,084h,0feh,001h,079h,084h,0ffh,000h,0f9h,002h,0ffh,000h,0f3h,008h,0ffh,000h	; 8a62  3...y...........
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 8a72  .....0..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8a82  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8a92  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8aa2  ................
	defb 0ffh,000h,007h,000h,0ffh,000h,0ffh,000h,0feh,000h,003h,0f0h,000h,000h,0ffh,000h	; 8ab2  ................
	defb 0fch,000h,000h,060h,000h,0ffh,03fh,000h,0f8h,003h,000h,089h,000h,0f7h,00fh,0c0h	; 8ac2  ...`..?.........
	defb 0f8h,003h,000h,051h,000h,0f0h,003h,0f0h,0fch,000h,000h,07dh,000h,0f8h,001h,034h	; 8ad2  ...Q.......}...4
	defb 0ffh,000h,000h,07dh,000h,0f8h,000h,00eh,0ffh,000h,080h,00eh,000h,0f0h,000h,007h	; 8ae2  ...}............
	defb 0ffh,000h,0f0h,000h,000h,005h,000h,08fh,0ffh,000h,0ffh,000h,007h,070h,080h,01fh	; 8af2  .............p..
	defb 0ffh,000h,0ffh,000h,087h,030h,080h,03fh,0ffh,000h,0f0h,000h,007h,070h,000h,07fh	; 8b02  .....0.?.....p..
	defb 0ffh,000h,0e0h,00eh,00eh,0e0h,000h,07eh,0ffh,000h,0c0h,018h,01ch,0c1h,001h,098h	; 8b12  .......~........
	defb 0ffh,000h,0c0h,017h,000h,083h,000h,0e0h,0ffh,000h,0e0h,00fh,000h,03bh,000h,0dfh	; 8b22  .............;..
	defb 0ffh,000h,0e0h,00eh,000h,043h,000h,060h,0fch,001h,000h,0f1h,00ch,061h,000h,0b2h	; 8b32  .....C.`.....a..
	defb 0f1h,006h,0feh,000h,006h,090h,000h,0f4h,0e7h,008h,0a6h,058h,003h,0a8h,000h,06ah	; 8b42  ...........X...j
	defb 0cfh,010h,0a4h,001h,061h,014h,080h,01dh,0dfh,020h,0fch,001h,070h,00ah,0c0h,01eh	; 8b52  ....a.... ..p...
	defb 09fh,020h,0f8h,002h,0f0h,009h,070h,00eh,0bfh,040h,0f8h,002h,0fah,004h,030h,086h	; 8b62  . ....p..@....0.
	defb 0bfh,040h,0f1h,004h,0fbh,004h,000h,054h,0bfh,040h,0e3h,008h,0fbh,004h,080h,021h	; 8b72  .@.....T.@.....!
	defb 0bfh,040h,0c7h,010h,0fbh,004h,0c0h,012h,0bfh,040h,0efh,000h,0fbh,004h,0e2h,00ch	; 8b82  .@.......@......
	defb 09fh,020h,0ffh,000h,0f3h,008h,0e4h,009h,0dfh,020h,0ffh,000h,0f7h,008h,0e2h,00ch	; 8b92  . ....... ......
	defb 0cfh,010h,09bh,000h,0e7h,010h,0c0h,037h,0e7h,008h,09bh,064h,0cfh,020h,083h,048h	; 8ba2  .......7...d. .H
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0ffh,000h,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 8bb2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8bc2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8bd2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8be2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8bf2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8c02  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8c12  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8c22  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8c32  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,070h,000h,03fh,000h,0ffh,000h,0ffh,000h	; 8c42  ........p.?.....
	defb 0e0h,00ah,03fh,080h,0ffh,000h,0ffh,000h,0f0h,000h,07fh,000h,0ffh,000h,0ffh,000h	; 8c52  ..?.............
	defb 000h,002h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,07fh,000h,0ffh,000h,0ffh,000h	; 8c62  ................
	defb 000h,005h,07fh,000h,0ffh,000h,0ffh,000h,0e0h,008h,000h,0bfh,01fh,0c0h,0ffh,000h	; 8c72  ................
	defb 0e0h,008h,03fh,080h,0c7h,030h,0ffh,000h,041h,012h,01fh,040h,0f3h,008h,0ffh,000h	; 8c82  ..?..0..A..@....
	defb 003h,024h,01fh,040h,0f9h,004h,0ffh,000h,007h,028h,08fh,020h,0fdh,002h,0ffh,000h	; 8c92  .$.@.....(. ....
	defb 004h,08ah,08fh,020h,0e4h,00ah,0ffh,000h,00fh,050h,0c7h,010h,0feh,001h,0ffh,000h	; 8ca2  ... .....P......
	defb 029h,094h,0c7h,010h,0f2h,005h,0ffh,000h,049h,014h,0e3h,008h,0f2h,005h,0ffh,000h	; 8cb2  ).......I.......
	defb 00fh,0d0h,0f1h,004h,0feh,001h,0ffh,000h,08ch,062h,0fbh,000h,0e6h,009h,0ffh,000h	; 8cc2  .........b......
	defb 047h,028h,0ffh,000h,0fch,002h,0ffh,000h,097h,048h,0ffh,000h,0fdh,002h,0ffh,000h	; 8cd2  G(.......H......
	defb 033h,084h,0ffh,000h,0f9h,004h,0ffh,000h,0f9h,002h,0ffh,000h,0f3h,008h,0ffh,000h	; 8ce2  3...............
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 8cf2  .....0..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8d02  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8d12  ................
	defb 0ffh,000h,007h,000h,0ffh,000h,0ffh,000h,0feh,000h,003h,0f8h,003h,000h,0ffh,000h	; 8d22  ................
	defb 0fch,001h,000h,0b0h,000h,0cch,07fh,000h,0fch,000h,000h,041h,000h,0f1h,01fh,080h	; 8d32  ...........A....
	defb 0f8h,003h,000h,09bh,000h,0ffh,007h,0e0h,0fch,000h,000h,073h,000h,0cfh,003h,0e8h	; 8d42  ...........s....
	defb 0ffh,000h,000h,07bh,000h,0e1h,001h,0dch,0ffh,000h,080h,00dh,000h,0e0h,000h,03eh	; 8d52  ...{...........>
	defb 0ffh,000h,0f0h,001h,000h,08dh,000h,01eh,0ffh,000h,0fch,000h,00fh,060h,000h,03eh	; 8d62  .............`.>
	defb 0ffh,000h,0feh,000h,007h,0f0h,000h,03eh,0ffh,000h,0feh,000h,007h,070h,000h,07eh	; 8d72  .......>.....p.~
	defb 0ffh,000h,0f0h,000h,00fh,0e0h,001h,07ch,0ffh,000h,0e0h,00eh,01eh,0c0h,001h,0fch	; 8d82  .......|........
	defb 0ffh,000h,0c0h,019h,01eh,080h,001h,0f8h,0ffh,000h,0c0h,013h,000h,040h,000h,008h	; 8d92  .............@..
	defb 0ffh,000h,0e0h,00eh,000h,01dh,000h,0f7h,0ffh,000h,0e0h,00eh,00ch,061h,000h,0e0h	; 8da2  .............a..
	defb 0fch,001h,000h,0edh,00ch,041h,000h,0e2h,0f1h,006h,0f0h,000h,006h,090h,000h,0f0h	; 8db2  .....A..........
	defb 0e7h,008h,03eh,0c0h,002h,0a8h,000h,0d5h,0cch,012h,09ch,001h,060h,014h,000h,0f2h	; 8dc2  ..>.........`...
	defb 0d9h,024h,0fch,001h,070h,00ah,000h,0d5h,09fh,020h,0f8h,002h,0f0h,008h,008h,0e2h	; 8dd2  .$..p.... ......
	defb 0b3h,048h,0f8h,002h,0fah,004h,00ch,040h,0bfh,040h,0f1h,004h,0fbh,004h,00fh,020h	; 8de2  .H.....@.@..... 
	defb 0bfh,040h,0e3h,008h,0fbh,004h,00eh,060h,0bfh,040h,0c7h,010h,0f8h,005h,000h,063h	; 8df2  .@.....`.@.....c
	defb 0bfh,040h,0efh,000h,0b0h,008h,000h,064h,0bfh,040h,0ffh,000h,0d8h,026h,002h,008h	; 8e02  .@.....d.@...&..
	defb 09fh,020h,0ffh,000h,0b3h,008h,000h,0afh,0dfh,020h,0ffh,000h,037h,048h,0f1h,000h	; 8e12  . ....... ..7H..
	defb 0cfh,010h,0f9h,000h,067h,090h,0f8h,007h,0e7h,008h,0f9h,006h,0cfh,020h,0ffh,000h	; 8e22  ....g........ ..
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0ffh,000h,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 8e32  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8e42  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8e52  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8e62  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8e72  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8e82  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8e92  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8ea2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8eb2  ................
	defb 0e0h,000h,03fh,000h,0ffh,000h,0ffh,000h,0c0h,01ah,03fh,080h,0ffh,000h,0ffh,000h	; 8ec2  ..?.......?.....
	defb 0e0h,005h,07fh,000h,0ffh,000h,0ffh,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8ed2  ................
	defb 000h,0ffh,07fh,000h,0ffh,000h,0ffh,000h,000h,005h,07fh,000h,0ffh,000h,0ffh,000h	; 8ee2  ................
	defb 0e0h,008h,000h,0bfh,01fh,0c0h,0ffh,000h,0e0h,008h,03fh,080h,0c7h,030h,0ffh,000h	; 8ef2  ..........?..0..
	defb 041h,012h,01eh,041h,073h,088h,0ffh,000h,003h,094h,01eh,040h,069h,014h,0ffh,000h	; 8f02  A..As......@i...
	defb 007h,048h,08fh,020h,0e5h,00ah,0ffh,000h,007h,0a8h,08fh,020h,0f4h,002h,0ffh,000h	; 8f12  .H. ....... ....
	defb 003h,058h,0c7h,010h,0feh,001h,0ffh,000h,001h,034h,0c7h,010h,0feh,001h,0ffh,000h	; 8f22  .X.......4......
	defb 001h,054h,0e3h,008h,0feh,001h,0ffh,000h,003h,098h,0f1h,004h,0feh,001h,0ffh,000h	; 8f32  .T..............
	defb 007h,050h,0fbh,000h,0feh,001h,0ffh,000h,084h,032h,0ffh,000h,0feh,001h,0ffh,000h	; 8f42  .P.......2......
	defb 084h,02ah,0ffh,000h,0fch,002h,0ffh,000h,017h,048h,0ffh,000h,0fdh,002h,0ffh,000h	; 8f52  .*.......H......
	defb 033h,084h,03fh,080h,0f9h,004h,0ffh,000h,0f9h,002h,0cfh,020h,0f3h,008h,0ffh,000h	; 8f62  3.?........ ....
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 8f72  .....0..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8f82  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8f92  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8fa2  ................
	defb 0ffh,000h,007h,000h,080h,000h,07fh,000h,0feh,000h,002h,0f0h,000h,06fh,01fh,080h	; 8fb2  .............o..
	defb 0fch,001h,000h,0f9h,000h,0e7h,007h,060h,0fch,001h,000h,0f3h,000h,0f8h,003h,0f8h	; 8fc2  .......`........
	defb 0f8h,002h,000h,0cbh,000h,0ffh,001h,0fch,0f8h,003h,000h,013h,000h,0e7h,000h,0fah	; 8fd2  ................
	defb 0fch,000h,000h,03dh,000h,0f0h,000h,0e7h,0ffh,000h,080h,00dh,000h,0c0h,000h,01fh	; 8fe2  ...=............
	defb 0ffh,000h,0f0h,000h,000h,0b5h,000h,08fh,0ffh,000h,0fdh,000h,003h,078h,0c0h,01fh	; 8ff2  .............x..
	defb 0ffh,000h,0f8h,002h,003h,038h,080h,01fh,0ffh,000h,0f0h,004h,007h,070h,000h,05eh	; 9002  .....8.......p.^
	defb 0ffh,000h,0e0h,00eh,00eh,0e0h,000h,09eh,0ffh,000h,0c0h,018h,01ch,0c1h,000h,05eh	; 9012  ...............^
	defb 0ffh,000h,0c0h,017h,000h,080h,000h,01eh,0ffh,000h,0c0h,00fh,000h,03fh,000h,0dch	; 9022  .............?..
	defb 0ffh,000h,0e0h,00eh,000h,040h,000h,002h,0fch,001h,000h,0f1h,00ch,060h,000h,09eh	; 9032  .....@.......`..
	defb 0f1h,006h,0feh,000h,007h,090h,000h,05eh,0e7h,008h,0feh,000h,007h,0a8h,080h,02fh	; 9042  .......^......./
	defb 0cfh,010h,0fch,001h,061h,014h,0c0h,00eh,0dfh,020h,0fch,001h,070h,00ah,0e0h,006h	; 9052  ....a.... ..p...
	defb 093h,028h,0f8h,002h,090h,029h,070h,007h,0bfh,040h,0f8h,002h,0fah,004h,030h,086h	; 9062  .(...)p..@....0.
	defb 0a7h,050h,0f1h,004h,0cbh,014h,010h,047h,0a7h,050h,0e3h,008h,0cbh,014h,080h,025h	; 9072  .P.....G.P.....%
	defb 0bfh,040h,0c7h,010h,0fbh,004h,0e0h,002h,0b3h,048h,0efh,000h,09bh,024h,0f0h,006h	; 9082  .@.......H...$..
	defb 09fh,020h,0ffh,000h,0f3h,008h,0f0h,007h,0dfh,020h,0ffh,000h,0f7h,008h,0f0h,004h	; 9092  . ....... ......
	defb 0cfh,010h,0ffh,000h,0e7h,010h,0c0h,020h,0e7h,008h,0ffh,000h,0cfh,020h,080h,041h	; 90a2  ....... ..... .A
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0e3h,01ch,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 90b2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 90c2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 90d2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 90e2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 90f2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9102  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9112  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9122  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9132  ................
	defb 070h,000h,03fh,000h,0ffh,000h,0ffh,000h,0e0h,00ah,01fh,080h,0ffh,000h,0ffh,000h	; 9142  p.?.............
	defb 0c0h,015h,01fh,040h,0ffh,000h,0ffh,000h,0c0h,00ah,01fh,080h,0ffh,000h,0ffh,000h	; 9152  ...@............
	defb 000h,000h,03fh,000h,0ffh,000h,0ffh,000h,000h,0ffh,07fh,000h,0ffh,000h,0ffh,000h	; 9162  ..?.............
	defb 000h,005h,07fh,000h,0ffh,000h,0ffh,000h,0e0h,008h,000h,0bfh,01fh,0c0h,0ffh,000h	; 9172  ................
	defb 0e0h,008h,03fh,080h,0c7h,030h,0ffh,000h,041h,012h,012h,04dh,0f3h,008h,0ffh,000h	; 9182  ..?..0..A..M....
	defb 003h,0a4h,012h,040h,0f9h,004h,0ffh,000h,007h,0a8h,08fh,020h,0fdh,002h,0ffh,000h	; 9192  ...@....... ....
	defb 007h,088h,08fh,020h,0fch,002h,0ffh,000h,00fh,090h,0c7h,010h,0feh,001h,0ffh,000h	; 91a2  ... ............
	defb 00fh,010h,0c7h,010h,0feh,001h,0ffh,000h,00fh,030h,0e3h,008h,0feh,001h,0ffh,000h	; 91b2  .........0......
	defb 00fh,0d0h,0f1h,004h,0feh,001h,0ffh,000h,08fh,070h,0fbh,000h,0feh,001h,0ffh,000h	; 91c2  .........p......
	defb 047h,028h,0ffh,000h,0fch,002h,0ffh,000h,017h,048h,0ffh,000h,0fdh,002h,0ffh,000h	; 91d2  G(.......H......
	defb 033h,084h,0f3h,000h,079h,004h,0ffh,000h,0f9h,002h,0f3h,00ch,073h,088h,0ffh,000h	; 91e2  3...y.......s...
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 91f2  .....0..........
	defb 0ffh,000h,0ffh,000h,0f0h,000h,07eh,000h,0ffh,000h,0e7h,000h,0e0h,00fh,03ch,081h	; 9202  ......~.......<.
	defb 0ffh,000h,0c3h,018h,0e0h,000h,018h,043h,0ffh,000h,081h,03ch,0c0h,01fh,01ch,081h	; 9212  .......C...<....
	defb 0ffh,000h,081h,030h,0c0h,000h,01eh,040h,0ffh,000h,0c0h,00eh,0c0h,004h,003h,080h	; 9222  ...0...@........
	defb 0ffh,000h,0f0h,007h,040h,00fh,000h,0bch,0ffh,000h,0f8h,003h,000h,089h,000h,05eh	; 9232  ....@..........^
	defb 0ffh,000h,0fch,001h,000h,0a7h,000h,05dh,0ffh,000h,0feh,000h,000h,0e8h,000h,0bdh	; 9242  .......]........
	defb 0ffh,000h,0ffh,000h,000h,077h,000h,07dh,0ffh,000h,0ffh,000h,080h,001h,000h,0f2h	; 9252  .....w.}........
	defb 0ffh,000h,0ffh,000h,0feh,000h,000h,03fh,0ffh,000h,0ffh,000h,0ffh,000h,0c0h,01fh	; 9262  .......?........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e0h,006h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,001h	; 9272  ................
	defb 0ffh,000h,0f0h,000h,01fh,000h,0f0h,003h,0ffh,000h,0e0h,00eh,01fh,0c0h,0e0h,007h	; 9282  ................
	defb 0ffh,000h,0c0h,018h,01fh,040h,0c0h,007h,0ffh,000h,0c7h,010h,000h,040h,000h,009h	; 9292  .....@.......@..
	defb 0ffh,000h,0c0h,018h,000h,01fh,000h,0deh,0ffh,000h,0e0h,00eh,000h,060h,000h,03fh	; 92a2  .............`.?
	defb 0fch,001h,000h,0f1h,00ch,040h,000h,0bch,0f1h,006h,0feh,000h,004h,091h,001h,078h	; 92b2  .....@.........x
	defb 0e7h,008h,0feh,000h,002h,0a8h,000h,07eh,0cfh,010h,0fch,001h,060h,014h,000h,0bbh	; 92c2  .......~....`...
	defb 0dfh,020h,0fch,001h,010h,02ah,000h,04dh,09fh,020h,0f8h,002h,0f0h,009h,000h,023h	; 92d2  . ...*.M. .....#
	defb 0bfh,040h,0f8h,002h,0cah,014h,00ch,0a0h,0bfh,040h,0f1h,004h,0cbh,014h,00fh,040h	; 92e2  .@.......@.....@
	defb 0bfh,040h,0e3h,008h,0fbh,004h,00eh,0a0h,0bfh,040h,0c7h,010h,0f8h,007h,000h,053h	; 92f2  .@.......@.....S
	defb 0b3h,048h,0efh,000h,0f0h,00ch,001h,064h,0b3h,048h,0ffh,000h,0f8h,006h,002h,008h	; 9302  .H.....d.H......
	defb 099h,024h,0ffh,000h,0f3h,008h,002h,0a9h,0dfh,020h,0ffh,000h,0f7h,008h,0f0h,004h	; 9312  .$....... ......
	defb 0ceh,011h,07fh,000h,0e7h,010h,0f8h,003h,0e7h,008h,0ffh,000h,0cfh,020h,0ffh,000h	; 9322  ............. ..
	defb 0f1h,006h,0ffh,000h,01fh,0c0h,0ffh,000h,0fch,001h,000h,0ffh,07fh,000h,0ffh,000h	; 9332  ................
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 9342  ?...............
	defb 01fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h	; 9352  ................
	defb 00fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,007h,070h,0ffh,000h,0ffh,000h,0ffh,000h	; 9362  .`.......p......
	defb 007h,070h,0ffh,000h,0ffh,000h,0ffh,000h,007h,0b0h,0ffh,000h,0ffh,000h,0ffh,000h	; 9372  .p..............
	defb 007h,0b0h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h	; 9382  ................
	defb 01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 9392  ........?.......
	defb 01fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0a0h,0ffh,000h,0ffh,000h,0ffh,000h	; 93a2  .@..............
	defb 007h,070h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h	; 93b2  .p..............
	defb 000h,0f8h,03fh,000h,0ffh,000h,0ffh,000h,000h,0fah,03fh,080h,0ffh,000h,0ffh,000h	; 93c2  ..?.......?.....
	defb 000h,0f5h,07fh,000h,0ffh,000h,0ffh,000h,000h,0e0h,0ffh,000h,0ffh,000h,0ffh,000h	; 93d2  ................
	defb 000h,09fh,07fh,000h,0ffh,000h,0ffh,000h,000h,005h,07fh,000h,0ffh,000h,0ffh,000h	; 93e2  ................
	defb 0e0h,008h,000h,0bfh,01fh,0c0h,0ffh,000h,0e0h,008h,03fh,080h,0c7h,030h,0ffh,000h	; 93f2  ..........?..0..
	defb 0c1h,012h,00fh,050h,0f3h,008h,0ffh,000h,003h,024h,00fh,040h,0f9h,004h,0ffh,000h	; 9402  ...P.....$.@....
	defb 006h,089h,00fh,020h,0fdh,002h,0ffh,000h,004h,062h,08fh,020h,0fch,002h,0ffh,000h	; 9412  ... .....b. ....
	defb 003h,0f8h,0c7h,010h,0feh,001h,0ffh,000h,001h,074h,0c7h,010h,0feh,001h,0ffh,000h	; 9422  .........t......
	defb 001h,024h,0e3h,008h,0feh,001h,0ffh,000h,001h,044h,0f1h,004h,0feh,001h,0ffh,000h	; 9432  .$.......D......
	defb 003h,088h,0fbh,000h,0e6h,009h,0ffh,000h,087h,070h,0ffh,000h,0feh,001h,0ffh,000h	; 9442  .........p......
	defb 007h,0e8h,0ffh,000h,0dch,002h,0ffh,000h,017h,008h,0feh,000h,05dh,022h,0ffh,000h	; 9452  ............]"..
	defb 033h,084h,0feh,001h,079h,084h,0ffh,000h,0f9h,002h,0ffh,000h,0f3h,008h,0ffh,000h	; 9462  3...y...........
	defb 0fch,001h,07fh,080h,0c7h,030h,0ffh,000h,0ffh,000h,000h,07fh,01fh,0c0h,0ffh,000h	; 9472  .....0..........

; ----------------------------------------------------------------------
; DATOS mapa_del_recorrido: Que bloque va en cada sitio; con el bit 7, del
;   reves
;   0x9482..0x9587  (261 bytes)
DATA_mapa_del_recorrido:
	defb 039h,03ah,037h,038h,03bh,02ch,02bh,009h,00ah,039h,03ah,02dh,02eh,035h,036h,037h	; 9482  9:78;,+..9:-.567
	defb 038h,035h,036h,035h,036h,01eh,02ah,015h,015h,01ch,01fh,03bh,02ch,02bh,023h,014h	; 9492  85656.*....;,+#.
	defb 014h,014h,02eh,02dh,039h,03ah,009h,00ah,009h,00ah,009h,00ah,01eh,01fh,023h,014h	; 94a2  ...-9:........#.
	defb 014h,02dh,02eh,035h,036h,037h,038h,035h,036h,01eh,02ah,015h,01ch,02ah,015h,01ch	; 94b2  .-.567856.*..*..
	defb 01fh,023h,024h,029h,02bh,01eh,01fh,037h,038h,035h,036h,037h,038h,03bh,02ch,02bh	; 94c2  .#$)+..785678;,+
	defb 009h,00ah,009h,00ah,009h,00ah,009h,00ah,009h,00ah,039h,03ah,02dh,02eh,03bh,03dh	; 94d2  ..........9:-.;=
	defb 03eh,03ch,035h,036h,037h,038h,02eh,02dh,023h,024h,028h,02bh,035h,036h,02eh,02dh	; 94e2  ><5678.-#$(+56.-
	defb 039h,03ah,01eh,02ah,01ch,02ah,01ch,01fh,009h,00ah,009h,00ah,009h,00ah,009h,00ah	; 94f2  9:.*.*..........
	defb 02fh,030h,031h,032h,025h,026h,027h,016h,017h,02fh,030h,018h,019h,031h,032h,034h	; 9502  /012%&'../0..124
	defb 033h,031h,032h,034h,033h,01dh,01bh,018h,019h,01ah,020h,025h,026h,027h,025h,026h	; 9512  31243..... %&'%&
	defb 026h,027h,01ah,01bh,018h,019h,016h,017h,005h,006h,007h,008h,01dh,020h,025h,026h	; 9522  &'........... %&
	defb 027h,018h,019h,034h,033h,031h,032h,034h,033h,01dh,01bh,02fh,030h,018h,019h,01ah	; 9532  '..431243../0...
	defb 020h,025h,026h,026h,027h,01dh,020h,034h,033h,031h,032h,034h,033h,025h,026h,027h	; 9542   %&&'. 431243%&'
	defb 003h,004h,007h,008h,005h,006h,016h,017h,003h,004h,018h,019h,01ah,01bh,025h,026h	; 9552  ..............%&
	defb 026h,027h,031h,032h,034h,033h,02fh,030h,025h,026h,026h,027h,034h,033h,01ah,01bh	; 9562  &'1243/0%&&'43..
	defb 007h,008h,01dh,01bh,018h,019h,01ah,020h,016h,017h,003h,004h,005h,006h,003h,004h	; 9572  ....... ........
	defb 000h,021h,022h,002h,002h	; 9582

; ----------------------------------------------------------------------
; DATOS carteles_que_cambian: Carteles que cambian
;   0x9587..0x9782  (507 bytes)
DATA_carteles_que_cambian:
	defb 040h,002h,002h,002h,021h,002h,002h,002h,022h,002h,002h,002h,002h,002h,002h,002h	; 9587  @...!...".......
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,022h,002h	; 9597  ..............".
	defb 002h,002h,002h,002h,002h,002h,000h,002h,002h,002h,002h,002h,002h,022h,021h,000h	; 95a7  ............."!.
	defb 000h,000h,002h,002h,002h,002h,002h,022h,002h,002h,002h,002h,021h,000h,002h,000h	; 95b7  ......."....!...
	defb 021h,022h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 95c7  !"..............
	defb 002h,022h,000h,000h,000h,002h,002h,002h,002h,022h,002h,002h,002h,000h,021h,002h	; 95d7  ."......."....!.
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,000h,021h	; 95e7  ...............!
	defb 002h,022h,002h,002h,002h,002h,002h,002h,002h,002h,002h,021h,000h,000h,002h,002h	; 95f7  .".........!....
	defb 002h,002h,002h,002h,022h,002h,002h,002h,002h,002h,002h,002h,000h,002h,002h,002h	; 9607  ...."...........
	defb 002h,002h,002h,002h,002h,022h,002h,002h,002h,000h,000h,002h,002h,002h,002h,002h	; 9617  ....."..........
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,000h,000h,000h,000h,002h,000h	; 9627  ................
	defb 021h,002h,022h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 9637  !.".............
	defb 002h,002h,002h,002h,002h,002h,002h,000h,000h,002h,002h,002h,022h,002h,002h,002h	; 9647  ............"...
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,000h,000h,000h,002h,002h,002h,002h	; 9657  ................
	defb 002h,002h,002h,002h,022h,021h,000h,000h,000h,021h,002h,002h,002h,002h,002h,002h	; 9667  ...."!...!......
	defb 002h,002h,002h,002h,002h,002h,042h,000h,002h,002h,000h,001h,000h,001h,000h,001h	; 9677  ......B.........
	defb 03fh,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h	; 9687  ?...............
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h	; 9697  ................
	defb 000h,001h,000h,001h,000h,001h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; 96a7  ................
	defb 000h,000h,001h,001h,000h,001h,001h,000h,001h,001h,000h,001h,001h,000h,000h,000h	; 96b7  ................
	defb 001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h	; 96c7  ................
	defb 001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,001h	; 96d7  ................
	defb 000h,001h,001h,000h,001h,001h,000h,001h,001h,000h,001h,001h,000h,001h,000h,001h	; 96e7  ................
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,001h,001h,001h,001h,001h,000h	; 96f7  ................
	defb 000h,000h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,001h,000h	; 9707  ................
	defb 001h,001h,000h,001h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h	; 9717  ................
	defb 001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,001h,001h,001h,001h,000h	; 9727  ................
	defb 001h,000h,001h,001h,001h,001h,001h,001h,000h,001h,000h,001h,000h,001h,000h,001h	; 9737  ................
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,001h,001h,000h,001h	; 9747  ................
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h	; 9757  ................
	defb 000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,001h,000h,001h,000h,001h,000h	; 9767  ................
	defb 001h,000h,001h,000h,001h,000h,041h,000h,001h,001h,000h	; 9777  ......A....

; ======================================================================
; CODIGO 0x9782..0x97c6  (68 bytes)
; ======================================================================


arranca_la_musica:		; Arranca la musica
	xor a			;9782   ; A a cero, para si se ha quitado la musica
	ld (097c6h),a		;9783   ; guarda si se ha quitado la musica
	ld (097c7h),a		;9786   ; guarda si se ha callado la musica
	di			;9789   ; sin interrupciones mientras: pon las tres voces
	call pon_las_tres_voces		;978a   ; pon las tres voces
	ei			;978d   ; vuelven las interrupciones, y con ellas la musica
	ret			;978e   ; fin de arranca_la_musica
toca_si_no_se_ha_quitado:		; Toca si no se ha quitado
	ld a,(097c7h)		;978f   ; si se ha callado la musica
	and a			;9792   ; es cero? (si se ha callado la musica)
	ret nz			;9793   ; sale de toca_si_no_se_ha_quitado si no es cero: si se ha callado la musica
	di			;9794   ; sin interrupciones mientras: las tres voces
	call toca_la_musica		;9795   ; las tres voces, la envolvente del ruido y al PSG
	ret			;9798   ; fin de toca_si_no_se_ha_quitado
calla_la_musica:		; Calla la musica
	ld a,001h		;9799   ; 1, para si se ha quitado la musica
	ld (097c6h),a		;979b   ; guarda si se ha quitado la musica
	ld (097c7h),a		;979e   ; guarda si se ha callado la musica
	di			;97a1   ; sin interrupciones mientras: calla las tres voces
	call calla_las_tres_voces		;97a2   ; calla las tres voces
	ei			;97a5   ; vuelven las interrupciones, y con ellas la musica
	ret			;97a6   ; fin de calla_la_musica
quita_o_pon_la_musica:		; Con la V
	ld a,005h		;97a7
	call una_fila_del_teclado		;97a9   ; la fila A, entera
	and 008h		;97ac   ; A: solo los bits de 8
	ret nz			;97ae   ; sale de quita_o_pon_la_musica si no es cero: la fila A, entera
espera_que_suelte_la_v:		; Espera que suelte la v
	ld a,005h		;97af
	call una_fila_del_teclado		;97b1   ; la fila A, entera
	and 008h		;97b4   ; A: solo los bits de 8
	jr z,espera_que_suelte_la_v		;97b6   ; si: espera que suelte la v
	ld hl,097c6h		;97b8   ; si se ha quitado la musica
	ld a,001h		;97bb   ; 1, para guardarlo en si se ha quitado la musica
	xor (hl)			;97bd   ; 1, comparado, bit a bit, con si se ha quitado la musica
	ld (hl),a			;97be   ; lo guarda en si se ha quitado la musica
	ld (097c7h),a		;97bf   ; guarda si se ha callado la musica
	jr nz,calla_la_musica		;97c2   ; no: calla la musica
	jr arranca_la_musica		;97c4   ; arranca la musica

; ----------------------------------------------------------------------
; DATOS musica_quitada: Musica quitada
;   0x97c6..0x97c8  (2 bytes)
DATA_musica_quitada:
	defb 000h,000h	; 97c6

; ======================================================================
; CODIGO 0x97c8..0x9be3  (1051 bytes)
; ======================================================================


pon_las_tres_voces:		; Pon las tres voces
	di			;97c8   ; sin interrupciones mientras: partitura de la voz 1
	xor a			;97c9   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,0a2e4h		;97ca   ; partitura de la voz 1
	call prepara_la_voz		;97cd   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,0a307h		;97d0   ; partitura de la voz 2
	inc a			;97d3
	call prepara_la_voz		;97d4   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,0a39eh		;97d7   ; partitura de la voz 3
	inc a			;97da
	call prepara_la_voz		;97db   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;97de   ; fin de pon_las_tres_voces
calla_las_tres_voces:		; Calla las tres voces
	di			;97df   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;97e0   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;97e1
	call prepara_la_voz		;97e4   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;97e7
	call prepara_la_voz		;97e8   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;97eb
	call prepara_la_voz		;97ec   ; borra la ficha de la voz A y le apunta la partitura DE
	call toca_la_musica		;97ef   ; las tres voces, la envolvente del ruido y al PSG
	ei			;97f2   ; vuelven las interrupciones, y con ellas la musica
	ret			;97f3   ; fin de calla_las_tres_voces
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;97f4   ; guarda A y banderas mientras llama a multiplica
	push de			;97f5   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;97f6
	call multiplica		;97f9   ; HL = A por DE
	ld de,09ccch		;97fc   ; las fichas de las voces
	add hl,de			;97ff   ; HL + las fichas de las voces
	push hl			;9800   ; guarda HL: el bucle lo gasta
	xor a			;9801   ; A a cero, y sin acarreo
	ld b,02eh		;9802   ; 46 vueltas
borra_su_ficha:		; Borra su ficha
	ld (hl),a			;9804   ; lo guarda donde apunta HL
	inc hl			;9805   ; HL al byte siguiente, para la proxima
	djnz borra_su_ficha		;9806   ; repite desde 0x9804, 46 vueltas
	pop hl			;9808   ; HL otra vez, como en 0x9800
	pop de			;9809   ; DE otra vez, como en 0x97F5
	ld (hl),e			;980a
	inc hl			;980b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;980c
	inc hl			;980d   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;980e
	inc hl			;980f   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9810
	pop af			;9811   ; A y banderas otra vez, como en 0x97F4
	ret			;9812   ; fin de borra_su_ficha
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;9813   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld b,003h		;9814
	xor a			;9816   ; A a cero, y sin acarreo
	ld ix,09ccch		;9817   ; las fichas de las voces
	ld de,09cc1h		;981b   ; la copia de los registros del PSG
	ld hl,09cc9h		;981e   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;9821   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;9822   ; guarda HL: se saca mas adelante, en otra parte
	push de			;9823   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;9824   ; guarda BC: se saca mas adelante, en otra parte
	ld (09cbfh),a		;9825   ; guarda que voz es
	ld a,(ix+004h)		;9828   ; lo que queda de la nota
	or (ix+005h)		;982b   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;982e   ; no: un cuadro menos de esta nota
	xor a			;9831   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;9832   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;9835   ; por donde va la partitura
	ld b,(ix+003h)		;9838   ; por donde va, byte alto
	ld a,b			;983b   ; BC es cero? (por donde va, byte alto)
	or c			;983c   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;983d   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Hasta dar con una nota
	ld a,(bc)			;9840
	cp 080h		;9841   ; 0x80?
	jp c,es_una_nota		;9843   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;9846   ; A - 0x80
	ld hl,09ca3h		;9848   ; la rutina de cada orden, de 0x80 a 0x8E
	call palabra_de_una_tabla		;984b   ; HL, y A el numero
	jp (hl)			;984e   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;984f   ; guarda A y banderas mientras llama a transporte_de_esta_voz
	call transporte_de_esta_voz		;9850   ; HL, donde se guarda
	pop af			;9853   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;9854
	ld hl,09be3h		;9855   ; el periodo del PSG para cada nota, 96
	call palabra_de_una_tabla		;9858   ; HL, y A el numero
	ld (ix+00ah),l		;985b   ; guarda el periodo
	ld (ix+00bh),h		;985e   ; guarda el periodo, byte alto
	inc bc			;9861   ; BC, uno mas
empieza_la_nota:		; Empieza la nota
	ld a,(ix+008h)		;9862   ; si hay tono o ruido
	call mezcla_del_canal		;9865   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;9868   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;986b   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;986f   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;9872   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;9876   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Deja la partitura
	ld (ix+002h),c		;987a   ; guarda por donde va la partitura
	ld (ix+003h),b		;987d   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;9880   ; la duracion de las notas
	ld h,(ix+007h)		;9883   ; la duracion, byte alto
	ld (ix+004h),l		;9886   ; guarda lo que queda de la nota
	ld (ix+005h),h		;9889   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;988c   ; lo que queda de la nota
	ld h,(ix+005h)		;988f   ; lo que queda, byte alto
	dec hl			;9892   ; HL, al byte de antes
	ld (ix+004h),l		;9893   ; guarda lo que queda de la nota
	ld (ix+005h),h		;9896   ; guarda lo que queda, byte alto
	push ix		;9899   ; IX pasa a IY
	pop iy		;989b   ; y ya esta en IY
	ld d,002h		;989d
	ld c,000h		;989f
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;98a1   ; espera del volumen
	or a			;98a4   ; espera del volumen: es cero?
	jr z,cuenta_de_volumen		;98a5   ; si: cuenta de volumen
	dec a			;98a7   ; espera del volumen - 1
	ld (iy+00ch),a		;98a8   ; guarda espera del volumen
	inc c			;98ab
	jr fin_del_volumen		;98ac   ; fin del volumen
cuenta_de_volumen:		; Cuenta de volumen
	ld a,(iy+00eh)		;98ae
	or a			;98b1   ; A es cero?
	jr z,otra_parte_del_volumen		;98b2   ; si: otra parte del volumen
	dec a			;98b4
	ld (iy+00eh),a		;98b5
	ld a,(ix+02ah)		;98b8
	add a,(iy+01bh)		;98bb
	ld (ix+02ah),a		;98be
	ld a,(iy+020h)		;98c1
	ld (iy+00ch),a		;98c4
	inc c			;98c7
	jr fin_del_volumen		;98c8   ; fin del volumen
otra_parte_del_volumen:		; Otra parte del volumen
	inc iy		;98ca   ; IY al byte siguiente
	dec d			;98cc
	jr nz,paso_de_volumen		;98cd   ; no: una de las dos partes de la envolvente de volumen
fin_del_volumen:		; Fin del volumen
	ld a,c			;98cf
	or a			;98d0   ; A es cero?
	jr nz,empieza_el_tono		;98d1   ; no: empieza el tono
	bit 0,(ix+02dh)		;98d3
	call nz,arranca_el_volumen		;98d7   ; carga las dos partes de la envolvente de volumen
empieza_el_tono:		; Empieza el tono
	push ix		;98da   ; IX pasa a IY
	pop iy		;98dc   ; y ya esta en IY
	ld d,003h		;98de
	ld c,000h		;98e0
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;98e2   ; espera del tono
	or a			;98e5   ; espera del tono: es cero?
	jr z,cuenta_de_tono		;98e6   ; si: cuenta de tono
	dec a			;98e8   ; espera del tono - 1
	ld (iy+010h),a		;98e9   ; guarda espera del tono
	inc c			;98ec
	jr fin_del_tono		;98ed   ; fin del tono
cuenta_de_tono:		; Cuenta de tono
	ld a,(iy+013h)		;98ef
	or a			;98f2   ; A es cero?
	jr z,otra_parte_del_tono		;98f3   ; si: otra parte del tono
	dec a			;98f5
	ld (iy+013h),a		;98f6
	ld a,(iy+01dh)		;98f9
	or a			;98fc   ; sin acarreo
	jp p,el_tono_sube		;98fd   ; salta: el tono sube
	ld a,(iy+01dh)		;9900
	cpl			;9903
	inc a			;9904
	ld e,a			;9905
	ld a,(ix+02bh)		;9906
	sub e			;9909
	ld (ix+02bh),a		;990a
	ld a,(ix+02ch)		;990d
	sbc a,000h		;9910   ; A - 0, con el acarreo
	and 00fh		;9912   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;9914
	jr guarda_la_espera_del_tono		;9917   ; guarda la espera del tono
el_tono_sube:		; El tono sube
	ld a,(ix+02bh)		;9919
	add a,(iy+01dh)		;991c
	ld (ix+02bh),a		;991f
	ld a,(ix+02ch)		;9922
	adc a,000h		;9925   ; A + 0, con el acarreo
	and 00fh		;9927   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;9929
guarda_la_espera_del_tono:		; Guarda la espera del tono
	ld a,(iy+022h)		;992c
	ld (iy+010h),a		;992f
	inc c			;9932
	jr fin_del_tono		;9933   ; fin del tono
otra_parte_del_tono:		; Otra parte del tono
	inc iy		;9935   ; IY al byte siguiente
	dec d			;9937
	jr nz,paso_de_tono		;9938   ; no: una de las tres partes de la envolvente de tono
fin_del_tono:		; Fin del tono
	ld a,c			;993a
	or a			;993b   ; A es cero?
	jr nz,saca_la_voz		;993c   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;993e
	call nz,arranca_el_tono		;9942   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;9945   ; saca BC, que se guardo antes de llegar aqui
	pop de			;9946   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;9947   ; saca HL, que se guardo antes de llegar aqui
	ld a,(ix+009h)		;9948   ; el volumen
	add a,(ix+02ah)		;994b   ; lo que suma la envolvente al volumen
	and 00fh		;994e   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;9950   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;9951   ; el periodo
	add a,(ix+02bh)		;9954   ; lo que suma la envolvente al periodo
	ld (de),a			;9957   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;9958   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;9959   ; el periodo, byte alto
	adc a,(ix+02ch)		;995c   ; lo que suma al periodo, byte alto
	ld (de),a			;995f   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;9960   ; DE al byte siguiente, para la proxima
	push de			;9961   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;9962   ; 46: para sumarlo
	add ix,de		;9965   ; IX, 46 mas: a lo que sigue
	pop de			;9967   ; DE otra vez, como en 0x9961
	pop af			;9968   ; saca A y banderas, que se guardo antes de llegar aqui
	inc a			;9969
	inc hl			;996a   ; HL al byte siguiente, para la proxima
	dec b			;996b
	jp nz,una_voz		;996c   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,09d56h		;996f   ; las cuentas del ruido
	ld d,002h		;9973
	ld c,000h		;9975
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;9977   ; espera del ruido
	or a			;997a   ; espera del ruido: es cero?
	jr z,cuenta_del_ruido		;997b   ; si: cuenta del ruido
	dec a			;997d   ; espera del ruido - 1
	ld (iy+000h),a		;997e   ; guarda espera del ruido
	inc c			;9981
	jr fin_del_ruido		;9982   ; fin del ruido
cuenta_del_ruido:		; Cuenta del ruido
	ld a,(iy+002h)		;9984
	or a			;9987   ; A es cero?
	jr z,otra_parte_del_ruido		;9988   ; si: otra parte del ruido
	dec a			;998a
	ld (iy+002h),a		;998b
	ld a,(09d62h)		;998e   ; lo que suma su envolvente
	add a,(iy+006h)		;9991
	ld (09d62h),a		;9994   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;9997
	ld (iy+000h),a		;999a
	inc c			;999d
	jr fin_del_ruido		;999e   ; fin del ruido
otra_parte_del_ruido:		; Otra parte del ruido
	inc iy		;99a0   ; IY al byte siguiente
	dec d			;99a2
	jr nz,envolvente_del_ruido		;99a3   ; no: mueve el periodo del ruido
fin_del_ruido:		; Fin del ruido
	ld a,c			;99a5
	or a			;99a6   ; A es cero?
	jr nz,saca_el_ruido		;99a7   ; no: saca el ruido
	ld a,(09d60h)		;99a9   ; que envolventes se repiten
	bit 2,a		;99ac   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;99ae   ; carga las dos partes de la envolvente del ruido
saca_el_ruido:		; Saca el ruido
	ld a,(09d61h)		;99b1   ; el ruido de base
	ld e,a			;99b4   ; el ruido de base, a E
	ld a,(09d62h)		;99b5   ; lo que suma su envolvente
	add a,e			;99b8   ; lo que suma su envolvente + el ruido de base
	ld (09cc7h),a		;99b9   ; guarda el periodo del ruido
	call calla_el_psg		;99bc   ; nadie la llama
	pop af			;99bf   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;99c0   ; fin de saca_el_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;99c1   ; guarda IX: hace falta para otra cosa
	ld d,002h		;99c3
una_parte_del_volumen:		; Una parte del volumen
	ld a,(ix+020h)		;99c5
	ld (ix+00ch),a		;99c8
	ld a,(ix+016h)		;99cb
	ld (ix+00eh),a		;99ce
	inc ix		;99d1   ; IX al byte siguiente
	dec d			;99d3
	jr nz,una_parte_del_volumen		;99d4   ; no: una parte del volumen
	pop ix		;99d6   ; IX otra vez, como en 0x99C1
	ret			;99d8   ; fin de una_parte_del_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;99d9
	push ix		;99db   ; guarda IX: hace falta para otra cosa
una_parte_del_tono:		; Una parte del tono
	ld a,(ix+022h)		;99dd
	ld (ix+010h),a		;99e0
	ld a,(ix+018h)		;99e3
	ld (ix+013h),a		;99e6
	inc ix		;99e9   ; IX al byte siguiente
	dec d			;99eb
	jr nz,una_parte_del_tono		;99ec   ; no: una parte del tono
	pop ix		;99ee   ; IX otra vez, como en 0x99DB
	ret			;99f0   ; fin de una_parte_del_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;99f1
	push iy		;99f3   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,09d56h		;99f5   ; las cuentas del ruido
una_parte_del_ruido:		; Una parte del ruido
	ld a,(iy+008h)		;99f9
	ld (iy+000h),a		;99fc
	ld a,(iy+004h)		;99ff
	ld (iy+002h),a		;9a02
	inc iy		;9a05   ; IY al byte siguiente
	dec d			;9a07
	jr nz,una_parte_del_ruido		;9a08   ; no: una parte del ruido
	pop iy		;9a0a   ; IY otra vez, como en 0x99F3
	ret			;9a0c   ; fin de una_parte_del_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;9a0d   ; BC, uno mas
	ld a,(bc)			;9a0e
	ld (ix+009h),a		;9a0f   ; guarda el volumen
	inc bc			;9a12   ; BC, uno mas
	jp lee_la_partitura		;9a13   ; hasta dar con una nota
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;9a16   ; BC, uno mas
	ld a,(bc)			;9a17
	ld de,(09cc0h)		;9a18   ; el tempo
	ld d,000h		;9a1c
	call multiplica		;9a1e   ; HL = A por DE
	ld (ix+006h),l		;9a21   ; guarda la duracion de las notas
	ld (ix+007h),h		;9a24   ; guarda la duracion, byte alto
	inc bc			;9a27   ; BC, uno mas
	jp lee_la_partitura		;9a28   ; hasta dar con una nota
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;9a2b   ; BC, uno mas
	ld a,(bc)			;9a2c
	and 009h		;9a2d   ; A: solo los bits de 9
	ld (ix+008h),a		;9a2f   ; guarda si hay tono o ruido
	inc bc			;9a32   ; BC, uno mas
	jp lee_la_partitura		;9a33   ; hasta dar con una nota
orden_fin:		; Calla la voz
	push ix		;9a36   ; IX pasa a HL
	pop hl			;9a38   ; y ya esta en HL
	xor a			;9a39   ; A a cero, y sin acarreo
	ld b,02eh		;9a3a   ; 46 vueltas
borra_la_voz:		; Borra la voz
	ld (hl),a			;9a3c   ; lo guarda donde apunta HL
	inc hl			;9a3d   ; HL al byte siguiente, para la proxima
	djnz borra_la_voz		;9a3e   ; repite desde 0x9A3C, 46 vueltas: que voz es
	ld a,(09cbfh)		;9a40   ; que voz es
	ld hl,09d63h		;9a43   ; que voz lleva el ruido
	xor (hl)			;9a46   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;9a47   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,09d56h		;9a4a   ; las cuentas del ruido
	ld de,09d57h		;9a4d
	ld bc,0000ah		;9a50   ; 10 bytes
	ld (hl),a			;9a53   ; lo guarda en las cuentas del ruido
	ldir		;9a54   ; copia las cuentas del ruido
	inc de			;9a56   ; DE al byte siguiente, que es el que toca
	ld (de),a			;9a57   ; lo guarda donde apunta DE
	jp saca_la_voz		;9a58   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;9a5b   ; BC, uno mas
	ld a,(bc)			;9a5c
	push bc			;9a5d   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;9a5e
	call multiplica		;9a61   ; HL = A por DE
	ld bc,00bb8h		;9a64
	push hl			;9a67   ; HL pasa a DE
	pop de			;9a68   ; y ya esta en DE
	call divide		;9a69   ; la cuenta del tempo
	ld a,c			;9a6c
	ld (09cc0h),a		;9a6d   ; guarda el tempo
	pop bc			;9a70   ; BC otra vez, como en 0x9A5D
	inc bc			;9a71   ; BC, uno mas
	jp lee_la_partitura		;9a72   ; hasta dar con una nota
orden_ruido:		; Fija el periodo del ruido
	inc bc			;9a75   ; BC, uno mas
	ld a,(bc)			;9a76
	push af			;9a77   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;9a78   ; A: solo los bits de 0x1F
	ld (09d61h),a		;9a7a   ; guarda el ruido de base
	call arranca_el_ruido		;9a7d   ; carga las dos partes de la envolvente del ruido
	pop af			;9a80   ; A y banderas otra vez: salta: hasta dar con una nota
	inc bc			;9a81   ; BC, uno mas
	or a			;9a82   ; sin acarreo
	jp m,lee_la_partitura		;9a83   ; salta: hasta dar con una nota
	jp empieza_la_nota		;9a86   ; empieza la nota
orden_silencio:		; Espera sin tocar
	inc bc			;9a89   ; BC, uno mas
	jp deja_la_partitura		;9a8a   ; deja la partitura
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;9a8d   ; el principio de la partitura
	ld b,(ix+001h)		;9a90   ; el principio, byte alto
	ld (ix+002h),c		;9a93   ; guarda por donde va la partitura
	ld (ix+003h),b		;9a96   ; guarda por donde va, byte alto
	jp lee_la_partitura		;9a99   ; hasta dar con una nota
orden_ligadura:		; Suma varias duraciones
	inc bc			;9a9c   ; BC, uno mas
	ld a,(bc)			;9a9d
	ld e,a			;9a9e
	or (ix+02dh)		;9a9f   ; que envolventes dan vueltas
	ld (ix+02dh),a		;9aa2   ; guarda que envolventes dan vueltas
	ld a,(09d60h)		;9aa5   ; que envolventes se repiten
	or e			;9aa8   ; que envolventes se repiten, junto con E
	ld (09d60h),a		;9aa9   ; guarda que envolventes se repiten
	inc bc			;9aac   ; BC, uno mas
	jp lee_la_partitura		;9aad   ; hasta dar con una nota
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;9ab0   ; BC, uno mas
	res 0,(ix+02dh)		;9ab1   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;9ab5   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;9ab9
	ld de,0000fh		;9aba
	call multiplica		;9abd   ; HL = A por DE
	ld de,09d6dh		;9ac0   ; siete de 15 bytes
	add hl,de			;9ac3   ; HL + siete de 15 bytes
	push ix		;9ac4   ; guarda IX: hace falta para otra cosa
	ld d,00fh		;9ac6
un_byte_del_instrumento:		; Un byte del instrumento
	ld a,(hl)			;9ac8   ; lee el byte que toca
	ld (ix+016h),a		;9ac9
	inc hl			;9acc   ; HL al byte siguiente, para la proxima
	inc ix		;9acd   ; IX al byte siguiente
	dec d			;9acf
	jp nz,un_byte_del_instrumento		;9ad0   ; no: un byte del instrumento
	pop ix		;9ad3   ; IX otra vez, como en 0x9AC4
	inc bc			;9ad5   ; BC, uno mas
	ld (ix+00ch),000h		;9ad6
	ld (ix+00dh),000h		;9ada
	ld (ix+010h),000h		;9ade
	ld (ix+011h),000h		;9ae2
	ld (ix+012h),000h		;9ae6
	ld (ix+02ah),000h		;9aea
	ld (ix+02bh),000h		;9aee
	ld (ix+02ch),000h		;9af2
	jp lee_la_partitura		;9af6   ; hasta dar con una nota
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;9af9   ; BC, uno mas
	ld a,(09d60h)		;9afa   ; que envolventes se repiten
	res 2,a		;9afd   ; quita el bit 2 de que envolventes se repiten
	ld (09d60h),a		;9aff   ; guarda que envolventes se repiten
	ld a,(bc)			;9b02
	ld de,00006h		;9b03
	call multiplica		;9b06   ; HL = A por DE
	ld de,09dd6h		;9b09   ; dos de seis
	add hl,de			;9b0c   ; HL + dos de seis
	ld iy,09d56h		;9b0d   ; las cuentas del ruido
	ld (iy+000h),000h		;9b11   ; espera del ruido, a cero
	ld (iy+001h),000h		;9b15   ; espera del ruido, parte 2, a cero
	ld d,006h		;9b19
un_byte_del_ruido:		; Un byte del ruido
	ld a,(hl)			;9b1b   ; lee el byte que toca
	ld (iy+004h),a		;9b1c
	inc hl			;9b1f   ; HL al byte siguiente, para la proxima
	inc iy		;9b20   ; IY al byte siguiente
	dec d			;9b22
	jr nz,un_byte_del_ruido		;9b23   ; no: un byte del ruido
	xor a			;9b25   ; A a cero, para lo que suma su envolvente
	ld (09d62h),a		;9b26   ; guarda lo que suma su envolvente
	inc bc			;9b29   ; BC, uno mas
	ld a,(09cbfh)		;9b2a   ; que voz es
	ld (09d63h),a		;9b2d   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;9b30   ; hasta dar con una nota
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;9b33   ; guarda DE: se saca mas adelante, en otra parte
	cpl			;9b34
	ld e,a			;9b35
	ld d,009h		;9b36
	ld a,(09cbfh)		;9b38   ; que voz es
corre_los_bits_de_la_voz:		; Corre los bits de la voz
	dec a			;9b3b
	jp m,junta_la_mezcla		;9b3c   ; salta: junta la mezcla
	scf			;9b3f   ; acarreo: corre_los_bits_de_la_voz dice que no
	rl e		;9b40   ; E: a la izquierda, con el acarreo
	sla d		;9b42   ; D: x 2
	jr corre_los_bits_de_la_voz		;9b44   ; corre los bits de la voz
junta_la_mezcla:		; Junta la mezcla
	ld a,(09cc8h)		;9b46   ; la mezcla de los canales
	or d			;9b49   ; la mezcla de los canales, junto con D
	and e			;9b4a   ; la mezcla de los canales, solo lo comun con E
	ld (09cc8h),a		;9b4b   ; guarda la mezcla de los canales
	pop de			;9b4e   ; saca DE, que se guardo antes de llegar aqui
	ret			;9b4f   ; fin de junta_la_mezcla
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(09cbfh)		;9b50   ; que voz es
	inc bc			;9b53   ; BC, uno mas
	add a,a			;9b54   ; x 2: que voz es
	ld l,a			;9b55   ; que voz es + que voz es, a L
	ld h,000h		;9b56
	ld a,(bc)			;9b58
	inc bc			;9b59   ; BC, uno mas
	ld de,09d64h		;9b5a   ; donde vuelve cada frase
	add hl,de			;9b5d   ; HL + donde vuelve cada frase
	ld (hl),c			;9b5e   ; guarda C en donde vuelve cada frase
	inc hl			;9b5f   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9b60   ; guarda B en donde vuelve cada frase
	ld hl,09de2h		;9b61   ; la lista, y las frases
	call palabra_de_una_tabla		;9b64   ; HL, y A el numero
	ld b,h			;9b67
	ld c,l			;9b68
	jp lee_la_partitura		;9b69   ; hasta dar con una nota
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(09cbfh)		;9b6c   ; que voz es
	add a,a			;9b6f   ; x 2: que voz es
	ld l,a			;9b70   ; que voz es + que voz es, a L
	ld h,000h		;9b71
	ld de,09d64h		;9b73   ; donde vuelve cada frase
	add hl,de			;9b76   ; HL + donde vuelve cada frase
	ld c,(hl)			;9b77   ; C, byte bajo de la direccion leida
	inc hl			;9b78   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;9b79   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;9b7a   ; hasta dar con una nota
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;9b7d   ; BC, uno mas
	call transporte_de_esta_voz		;9b7e   ; HL, donde se guarda
	ld a,(bc)			;9b81
	inc bc			;9b82   ; BC, uno mas
	ld (hl),a			;9b83   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;9b84   ; hasta dar con una nota
transporte_de_esta_voz:		; HL, donde se guarda
	ld a,(09cbfh)		;9b87   ; que voz es
	ld l,a			;9b8a   ; que voz es, a L
	ld h,000h		;9b8b
	ld de,09d6ah		;9b8d   ; el transporte de cada voz
	add hl,de			;9b90   ; HL + el transporte de cada voz
	ret			;9b91   ; fin de transporte_de_esta_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;9b92
	and a			;9b95   ; mira si A es cero
	ret z			;9b96   ; sale de multiplica si es cero
	push bc			;9b97   ; guarda BC: el bucle lo gasta
	ld b,008h		;9b98   ; 8 vueltas
un_bit_del_producto:		; Un bit del producto
	srl a		;9b9a   ; A: entre 2
	jr nc,dobla_de		;9b9c   ; no: dobla de
	add hl,de			;9b9e   ; HL + DE
dobla_de:		; Dobla de
	sla e		;9b9f   ; E: x 2
	rl d		;9ba1   ; D: a la izquierda, con el acarreo
	djnz un_bit_del_producto		;9ba3   ; repite desde 0x9B9A, 8 vueltas
	pop bc			;9ba5   ; BC otra vez, como en 0x9B97
	ret			;9ba6   ; fin de dobla_de
divide:		; La cuenta del tempo
	push af			;9ba7   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;9ba8
	ld a,b			;9bab
	ld b,010h		;9bac   ; 16 vueltas
un_bit_de_la_division:		; Un bit de la division
	rl c		;9bae   ; C: a la izquierda, con el acarreo
	rla			;9bb0   ; A: a la izquierda, con el acarreo
	adc hl,hl		;9bb1   ; HL + HL
	sbc hl,de		;9bb3   ; HL - DE
	jr nc,no_cabe		;9bb5   ; no: no cabe
	add hl,de			;9bb7   ; HL + DE
no_cabe:		; No cabe
	ccf			;9bb8   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz un_bit_de_la_division		;9bb9   ; repite desde 0x9BAE, 16 vueltas
	rl c		;9bbb   ; C: a la izquierda, con el acarreo
	rla			;9bbd   ; A: a la izquierda, con el acarreo
	ld b,a			;9bbe
	pop af			;9bbf   ; A y banderas otra vez, como en 0x9BA7
	ret			;9bc0   ; fin de no_cabe
palabra_de_una_tabla:		; HL, y A el numero
	push af			;9bc1   ; guarda A y banderas: hace falta para otra cosa (dos bytes por palabra)
	add a,a			;9bc2   ; dos bytes por palabra
	add a,l			;9bc3
	ld l,a			;9bc4
	jr nc,lee_la_palabra		;9bc5   ; no: lee la palabra
	inc h			;9bc7
lee_la_palabra:		; Lee la palabra
	ld a,(hl)			;9bc8   ; lee el byte que toca
	inc hl			;9bc9   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;9bca
	ld l,a			;9bcb
	pop af			;9bcc   ; A y banderas otra vez, como en 0x9BC1
	ret			;9bcd   ; fin de lee_la_palabra
calla_el_psg:		; Nadie la llama
	ld c,0fdh		;9bce
	ld hl,09cc1h		;9bd0   ; la copia de los registros del PSG
	xor a			;9bd3   ; A a cero, y sin acarreo
	ld d,00bh		;9bd4
un_registro_a_cero:		; Un registro a cero
	push af			;9bd6   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	out (0a0h),a		;9bd7   ; elige el registro del PSG
	ld a,(hl)			;9bd9   ; lee la copia de los registros del PSG
	out (0a1h),a		;9bda   ; su valor
	pop af			;9bdc   ; A y banderas otra vez, como en 0x9BD6
	inc a			;9bdd
	inc hl			;9bde   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;9bdf
	jr nz,un_registro_a_cero		;9be0   ; no: un registro a cero
	ret			;9be2   ; fin de un_registro_a_cero

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x9be3..0x9ca3  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; 9be3  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; 9bf3  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; 9c03  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; 9c13  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; 9c23  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; 9c33  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; 9c43  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; 9c53  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; 9c63  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; 9c73  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; 9c83  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; 9c93  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x9ca3..0x9cbf  (28 bytes)
DATA_ordenes_de_la_musica:
	defb 00dh,09ah,02bh,09ah,08dh,09ah,016h,09ah,089h,09ah,05bh,09ah,0b0h,09ah,075h,09ah	; 9ca3  ..+.......[...u.
	defb 0f9h,09ah,09ch,09ah,036h,09ah,050h,09bh,06ch,09bh,07dh,09bh	; 9cb3  ....6.P.l.}.

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x9cbf..0x9d6d  (174 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ccf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d5f  ..............

; ----------------------------------------------------------------------
; DATOS instrumentos: Siete de 15 bytes
;   0x9d6d..0x9dd6  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 9d6d  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h,003h,00ah	; 9d7d  ................
	defb 000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h	; 9d8d  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 9d9d  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 9dad  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h,000h,0feh	; 9dbd  ................
	defb 001h,000h,000h,000h,002h,001h,000h,000h,000h	; 9dcd  .........

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos de seis
;   0x9dd6..0x9de2  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,000h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 9dd6  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: La lista, y las frases
;   0x9de2..0xa2e4  (1282 bytes)
DATA_frases_de_la_musica:
	defb 00ah,09eh,03ch,09eh,067h,09eh,06eh,09eh,089h,09eh,0a4h,09eh,0deh,09eh,029h,09fh	; 9de2  ..<.g.n.......).
	defb 038h,09fh,0e4h,09fh,030h,0a0h,0cbh,0a0h,01bh,0a1h,032h,0a2h,00ah,09eh,00ah,09eh	; 9df2  8...0.....2.....
	defb 00ah,09eh,00ah,09eh,00ah,09eh,00ah,09eh,086h,003h,081h,001h,083h,01eh,018h,083h	; 9e02  ................
	defb 00ah,018h,083h,01eh,017h,083h,00ah,017h,083h,01eh,015h,083h,00ah,015h,083h,01eh	; 9e12  ................
	defb 013h,083h,00ah,013h,083h,00ah,011h,011h,011h,011h,010h,010h,010h,010h,011h,011h	; 9e22  ................
	defb 011h,083h,014h,013h,083h,00ah,013h,013h,013h,08ch,086h,000h,081h,001h,083h,014h	; 9e32  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,086h,000h,081h,008h,00ch,081h,001h	; 9e42  ................
	defb 00ch,081h,008h,00ch,081h,001h,00ch,081h,008h,083h,00ah,00ch,083h,014h,084h,083h	; 9e52  ................
	defb 00ah,00ch,00ch,00ch,08ch,083h,050h,084h,084h,084h,084h,08ch,083h,00ah,086h,000h	; 9e62  ......P.........
	defb 081h,001h,00ch,084h,086h,000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h	; 9e72  ................
	defb 086h,000h,081h,008h,00ch,084h,08ch,083h,00ah,086h,000h,081h,001h,00ch,084h,086h	; 9e82  ................
	defb 000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h,086h,000h,081h,008h,00ch	; 9e92  ................
	defb 00ch,08ch,086h,003h,081h,001h,083h,00ah,084h,083h,00ah,040h,03eh,083h,014h,040h	; 9ea2  ...........@>..@
	defb 083h,00ah,040h,03eh,083h,014h,040h,083h,00ah,040h,03eh,083h,014h,040h,083h,00ah	; 9eb2  ..@>..@..@>..@..
	defb 040h,03eh,040h,083h,014h,03ch,03ch,037h,037h,083h,00ah,035h,037h,039h,083h,014h	; 9ec2  @>@..<<77..579..
	defb 037h,083h,00ah,037h,083h,005h,037h,037h,083h,00ah,037h,08ch,083h,00ah,018h,083h	; 9ed2  7..7..77..7.....
	defb 005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h,024h,024h,083h,00ah,018h	; 9ee2  .$$....$...$$...
	defb 024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,013h,013h,083h	; 9ef2  $...$$...$......
	defb 00ah,015h,017h,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h	; 9f02  ......$$....$...
	defb 024h,024h,083h,00ah,018h,024h,083h,005h,018h,024h,024h,024h,018h,024h,024h,018h	; 9f12  $$...$...$$$.$$.
	defb 083h,00ah,018h,013h,015h,017h,08ch,086h,004h,081h,001h,083h,096h,03ch,083h,005h	; 9f22  .............<..
	defb 037h,03ch,083h,0a0h,040h,08ch,083h,014h,084h,037h,035h,034h,083h,00ah,032h,083h	; 9f32  7<..@....754..2.
	defb 014h,034h,083h,046h,034h,083h,014h,034h,083h,00ah,032h,034h,032h,083h,06eh,030h	; 9f42  .4.F4..4..242.n0
	defb 083h,014h,040h,040h,041h,083h,00ah,043h,083h,014h,03ch,083h,03ch,03ch,083h,00ah	; 9f52  ..@@A..C..<.<<..
	defb 045h,045h,040h,045h,040h,03eh,083h,06eh,040h,083h,014h,041h,041h,083h,00ah,041h	; 9f62  EE@E@>.n@..AA..A
	defb 041h,043h,083h,014h,03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h	; 9f72  AC..>.(>..>..@@.
	defb 00ah,03eh,040h,03eh,083h,032h,03ch,083h,00ah,03bh,03ch,03bh,037h,083h,014h,035h	; 9f82  .>@>.2<..;<;7..5
	defb 035h,083h,00ah,035h,033h,035h,083h,028h,037h,083h,00ah,037h,040h,03eh,03ch,083h	; 9f92  5..535.(7..7@><.
	defb 050h,03ch,083h,06eh,03ah,083h,014h,041h,041h,083h,00ah,041h,041h,043h,083h,014h	; 9fa2  P<.n:..AA..AAC..
	defb 03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h,00ah,03eh,040h,03eh	; 9fb2  >.(>..>..@@..>@>
	defb 083h,032h,03ch,083h,00ah,045h,040h,03ch,040h,083h,014h,041h,041h,083h,00ah,045h	; 9fc2  .2<..E@<@..AA..E
	defb 047h,045h,083h,028h,043h,083h,00ah,043h,043h,045h,047h,083h,050h,03ch,083h,05ah	; 9fd2  GE.(C..CCEG.P<.Z
	defb 03ah,08ch,083h,00ah,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h	; 9fe2  :......$$....$..
	defb 005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h	; 9ff2  .$$...$...$$...$
	defb 018h,083h,005h,013h,013h,083h,00ah,015h,017h,015h,083h,005h,021h,021h,015h,015h	; a002  ............!!..
	defb 083h,00ah,021h,015h,083h,005h,021h,021h,083h,00ah,015h,021h,083h,005h,015h,015h	; a012  ..!...!!...!....
	defb 015h,021h,021h,015h,015h,083h,00fh,021h,083h,00ah,015h,021h,015h,08ch,083h,00ah	; a022  .!!....!...!....
	defb 011h,083h,005h,01dh,01dh,011h,011h,083h,00ah,01dh,011h,083h,005h,01dh,01dh,083h	; a032  ................
	defb 00ah,011h,01dh,013h,083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h	; a042  ................
	defb 01fh,01fh,083h,00ah,013h,01fh,010h,083h,005h,01ch,01ch,010h,01ch,083h,00ah,010h	; a052  ................
	defb 010h,083h,005h,01ch,01ch,083h,00ah,010h,01ch,015h,083h,005h,021h,021h,083h,00ah	; a062  ............!!..
	defb 015h,021h,015h,083h,005h,021h,021h,013h,01fh,083h,00ah,013h,00eh,083h,005h,01ah	; a072  .!...!!.........
	defb 01ah,00eh,00eh,083h,00ah,01ah,00eh,083h,005h,01ah,01ah,083h,00ah,00eh,01ah,013h	; a082  ................
	defb 083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h,01fh,01fh,083h,00ah	; a092  ................
	defb 013h,01fh,018h,083h,005h,024h,024h,018h,024h,083h,00ah,024h,018h,083h,005h,024h	; a0a2  .....$$.$..$...$
	defb 024h,083h,00ah,018h,01ch,024h,083h,005h,018h,024h,083h,00ah,024h,018h,024h,083h	; a0b2  $....$...$..$.$.
	defb 005h,018h,018h,024h,018h,083h,00ah,024h,08ch,083h,00ah,086h,000h,081h,001h,00ch	; a0c2  ...$...$........
	defb 084h,081h,008h,00ch,084h,081h,001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch	; a0d2  ................
	defb 084h,081h,008h,00ch,083h,005h,084h,00ch,083h,00ah,081h,001h,00ch,081h,008h,00ch	; a0e2  ................
	defb 083h,005h,00ch,00ch,083h,00ah,00ch,081h,001h,00ch,084h,081h,008h,00ch,084h,081h	; a0f2  ................
	defb 001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch,081h,008h,00ch,00ch,084h,00ch	; a102  ................
	defb 083h,005h,00ch,00ch,00ch,00ch,00ch,00ch,08ch,083h,014h,011h,011h,011h,011h,013h	; a112  ................
	defb 013h,013h,083h,00ah,013h,083h,005h,013h,013h,083h,014h,011h,011h,011h,011h,013h	; a122  ................
	defb 013h,083h,00ah,013h,013h,015h,013h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah	; a132  ................
	defb 011h,083h,005h,01dh,01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h	; a142  ................
	defb 00ah,013h,083h,005h,01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h	; a152  ................
	defb 00ah,013h,01fh,083h,005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h	; a162  ..........!.!.!.
	defb 083h,005h,021h,021h,083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h	; a172  ..!!...!.!...!!.
	defb 021h,021h,021h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; a182  !!!.............
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; a192  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; a1a2  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; a1b2  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; a1c2  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; a1d2  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; a1e2  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; a1f2  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; a202  ................
	defb 005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h,083h,005h,021h,021h	; a212  ......!.!.!...!!
	defb 083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h,021h,021h,021h,08ch	; a222  ...!.!...!!.!!!.
	defb 083h,014h,084h,035h,083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h	; a232  ...5..5..5..44..
	defb 032h,083h,046h,032h,083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h	; a242  2.F2..5..579.(7.
	defb 00ah,03bh,083h,014h,03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h	; a252  .;..<.(;..55..55
	defb 037h,083h,014h,03bh,083h,032h,037h,083h,00ah,03ch,03bh,039h,083h,005h,03bh,083h	; a262  7..;.27..<;9..;.
	defb 00fh,03ch,083h,00ah,03bh,037h,083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,039h	; a272  .<..;7..;..<..;9
	defb 083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,037h,083h,01eh,034h,083h,014h,035h	; a282  ..;..<..;7..4..5
	defb 083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h,032h,083h,046h,032h	; a292  ..5..5..44..2.F2
	defb 083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h,00ah,03bh,083h,014h	; a2a2  ..5..579.(7..;..
	defb 03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h,039h,03bh,03ch,083h	; a2b2  <.(;..55..559;<.
	defb 032h,03eh,083h,00ah,045h,040h,03eh,083h,005h,040h,083h,00fh,045h,083h,00ah,040h	; a2c2  2>..E@>..@..E..@
	defb 03eh,083h,005h,03ch,083h,00fh,045h,083h,00ah,040h,03eh,083h,005h,040h,083h,02dh	; a2d2  >..<..E..@>..@.-
	defb 045h,08ch	; a2e2

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_1: Partitura de la voz 1
;   0xa2e4..0xa307  (35 bytes)
DATA_partitura_de_la_voz_1:
	defb 085h,064h,080h,006h,08dh,00ch,08bh,000h,08bh,000h,08bh,006h,08bh,009h,08bh,009h	; a2e4  .d..............
	defb 08bh,00ah,08bh,00ah,08bh,002h,08bh,009h,08bh,009h,08bh,00ah,08bh,00ah,08bh,00ch	; a2f4  ................
	defb 08bh,002h,082h	; a304

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_2: Partitura de la voz 2
;   0xa307..0xa39e  (151 bytes)
DATA_partitura_de_la_voz_2:
	defb 085h,064h,080h,00eh,08dh,000h,08bh,001h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; a307  .d..............
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; a317  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; a327  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; a337  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,00bh,08bh,003h,08bh,003h,08bh,003h	; a347  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; a357  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; a367  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,001h,08bh,003h,08bh,003h	; a377  ................
	defb 08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h	; a387  ................
	defb 08bh,003h,08bh,004h,08bh,00bh,082h	; a397

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_3: Partitura de la voz 3
;   0xa39e..0xa3b5  (23 bytes)
DATA_partitura_de_la_voz_3:
	defb 085h,064h,080h,009h,08dh,000h,08bh,002h,08bh,005h,08bh,007h,08bh,008h,08bh,002h	; a39e  .d..............
	defb 08bh,008h,08bh,00dh,08bh,002h,082h	; a3ae

; ======================================================================
; CODIGO 0xa3b5..0xa3cb  (22 bytes)
; ======================================================================


prepara_la_interrupcion:		; Prepara la interrupcion
	xor a			;a3b5   ; A a cero, para si corren los relojes
	ld (01b49h),a		;a3b6   ; guarda si corren los relojes
	ld a,0c3h		;a3b9
	ld hl,01207h		;a3bb   ; la rutina: musica, relojes, pedales y, si la vista esta lista, a la pantalla
	ld (00038h),a		;a3be
	ld (00039h),hl		;a3c1
	im 1		;a3c4
	call calla_la_musica		;a3c6   ; calla la musica
	ei			;a3c9   ; vuelven las interrupciones, y con ellas la musica
	ret			;a3ca   ; fin de prepara_la_interrupcion

; ----------------------------------------------------------------------
; DATOS lineas_de_la_pantalla_del_spectrum: Se rellenan al empezar
;   0xa3cb..0xa3d0  (5 bytes)
DATA_lineas_de_la_pantalla_del_spectrum:
	defb 001h,001h,001h,001h,001h	; a3cb
