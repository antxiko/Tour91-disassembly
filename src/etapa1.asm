; ==========================================================================
; TOUR 91 - MSX (Topo Soft) - la contrarreloj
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
	push af			;1207   ; guarda A y banderas mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	in a,(099h)		;1208   ; al VDP
	and a			;120a   ; es cero? (al VDP)
	jp p,no_era_del_vdp		;120b   ; salta: no era del vdp
	push hl			;120e   ; guarda HL mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	push de			;120f   ; guarda DE mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	push bc			;1210   ; guarda BC mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	exx			;1211   ; cambia al otro juego de registros
	ex af,af'			;1212   ; guarda A en el otro juego
	push af			;1213   ; guarda A y banderas mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	push hl			;1214   ; guarda HL mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	push de			;1215   ; guarda DE mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	push bc			;1216   ; guarda BC mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	push ix		;1217   ; guarda IX mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	push iy		;1219   ; guarda IY mientras llama a toca_si_no_se_ha_quitado y los_dos_relojes
	call toca_si_no_se_ha_quitado		;121b   ; toca si no se ha quitado
	ld a,(01852h)		;121e   ; si corren los relojes
	and a			;1221   ; es cero? (si corren los relojes)
	jr z,acaba_la_interrupcion		;1222   ; si: acaba la interrupcion
	call los_dos_relojes		;1224   ; el tuyo y el del mejor
	call mira_el_mando		;1227   ; un bit por direccion
	call pedalea		;122a   ; izquierda y derecha, por turnos
	call ensenia_si_toca		;122d   ; si la vista nueva esta lista, a la pantalla
acaba_la_interrupcion:		; Acaba la interrupcion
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
; CODIGO 0x124e..0x1361  (275 bytes)
; ======================================================================


color_del_borde_del_spectrum:		; Color del borde del spectrum
	call color_del_msx		;124e   ; el color del Spectrum que hay en A, traducido
valor_al_registro_7:		; El color del borde
	out (099h),a		;1251   ; al VDP
	ld a,087h		;1253
	out (099h),a		;1255   ; al VDP
	ret			;1257   ; fin de valor_al_registro_7
ensenia_si_toca:		; Si la vista nueva esta lista, a la pantalla
	ld a,(0289dh)		;1258   ; si la vista esta lista
	ld b,a			;125b   ; si la vista esta lista, a B
	xor a			;125c   ; A a cero, para si la vista esta lista
	ld (0289dh),a		;125d   ; guarda si la vista esta lista
	inc a			;1260
	cp b			;1261   ; A, contra si la vista esta lista
	jr nz,vista_sin_acabar		;1262   ; no: vista sin acabar
	call sube_la_vista		;1264   ; puntos, y los colores que hayan cambiado
vista_sin_acabar:		; Vista sin acabar
	ret			;1267   ; aun se esta pintando: se ve la de antes
linea_de_debajo:		; HL, en la VRAM con las casillas por columnas
	inc l			;1268
	ld a,l			;1269
	and 03fh		;126a   ; A: solo los bits de 0x3F
	ret nz			;126c   ; sale de linea_de_debajo si no es cero
	ld a,l			;126d
	sub 040h		;126e   ; A - 0x40
	ld l,a			;1270
	ld a,h			;1271
	add a,008h		;1272   ; A + 8
	ld h,a			;1274
	ret			;1275   ; fin de linea_de_debajo
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1276   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1277
	and 0f8h		;1278   ; A: solo los bits de 0xF8
	ld l,a			;127a
	ld h,000h		;127b   ; H a cero, para multiplicar solo L
	add hl,hl			;127d   ; HL x 2, y quedan 2
	add hl,hl			;127e   ; HL x 2, y quedan 1
	add hl,hl			;127f   ; HL x 2, y ya esta
	ld a,b			;1280
	and 03fh		;1281   ; A: solo los bits de 0x3F
	or l			;1283
	ld l,a			;1284
	ld a,b			;1285
	and 0c0h		;1286   ; A: solo los bits de 0xC0
	rrca			;1288   ; A: gira a la derecha
	rrca			;1289   ; A: gira a la derecha
	rrca			;128a   ; A: gira a la derecha
	or h			;128b   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;128c
	pop af			;128d   ; A y banderas otra vez, como en 0x1276
	ret			;128e   ; fin de casilla_a_vram
sitio_en_la_vista:		; De la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ld a,c			;128f
	and 0f8h		;1290   ; A: solo los bits de 0xF8
	rrca			;1292   ; A: gira a la derecha
	rrca			;1293   ; A: gira a la derecha
	rrca			;1294   ; A: gira a la derecha
	ld l,b			;1295
	ld h,000h		;1296   ; H a cero, para multiplicar solo L
	inc l			;1298
	add hl,hl			;1299   ; HL x 2, y quedan 1
	add hl,hl			;129a   ; HL x 2, y ya esta
	push hl			;129b   ; guarda HL, que saldra en BC
	add hl,hl			;129c   ; HL x 2, y quedan 2
	add hl,hl			;129d   ; HL x 2, y quedan 1
	add hl,hl			;129e   ; HL x 2, y ya esta
	pop bc			;129f   ; BC, con lo que habia en HL
	add hl,bc			;12a0   ; HL + BC
	ld c,a			;12a1
	ld a,(024a9h)		;12a2   ; el rincon de la vista
	and 003h		;12a5   ; el rincon de la vista: solo los bits de 3
	add a,c			;12a7   ; el rincon de la vista + C
	add a,l			;12a8
	ld l,a			;12a9
	ld a,h			;12aa
	adc a,0aah		;12ab   ; A + 0xAA, con el acarreo
	ld h,a			;12ad
	ret			;12ae   ; fin de sitio_en_la_vista
sitio_en_los_colores:		; De la linea B y la columna C a su color en la copia
	ld a,c			;12af
	and 0f8h		;12b0   ; A: solo los bits de 0xF8
	rrca			;12b2   ; A: gira a la derecha
	rrca			;12b3   ; A: gira a la derecha
	rrca			;12b4   ; A: gira a la derecha
	ld l,b			;12b5
	srl l		;12b6   ; L: entre 2
	srl l		;12b8   ; L: entre 2
	srl l		;12ba   ; L: entre 2
	ld h,000h		;12bc   ; H a cero, para multiplicar solo L
	inc l			;12be
	add hl,hl			;12bf   ; HL x 2, y quedan 1
	add hl,hl			;12c0   ; HL x 2, y ya esta
	push hl			;12c1   ; guarda HL, que saldra en BC
	add hl,hl			;12c2   ; HL x 2, y quedan 2
	add hl,hl			;12c3   ; HL x 2, y quedan 1
	add hl,hl			;12c4   ; HL x 2, y ya esta
	pop bc			;12c5   ; BC, con lo que habia en HL
	add hl,bc			;12c6   ; HL + BC
	ld c,a			;12c7
	ld a,(024a9h)		;12c8   ; el rincon de la vista
	and 003h		;12cb   ; el rincon de la vista: solo los bits de 3
	add a,c			;12cd   ; el rincon de la vista + C
	ld c,a			;12ce
	ld b,000h		;12cf   ; 0 vueltas
	add hl,bc			;12d1   ; HL + BC
	ld bc,0a6b5h		;12d2   ; los colores de la vista
	add hl,bc			;12d5   ; HL + los colores de la vista
	ret			;12d6   ; fin de sitio_en_los_colores
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;12d7   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;12d8   ; guarda DE mientras llama a color_del_msx y llena_la_vram
una_casilla_del_dibujo:		; Una casilla del dibujo
	push bc			;12d9   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;12da   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;12db   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;12de   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;12df
	call llena_la_vram		;12e2   ; BC bytes con el valor de A
	ld bc,00040h		;12e5   ; 64: para sumarlo
	add hl,bc			;12e8   ; HL + 64: para sumarlo
	ex de,hl			;12e9   ; HL pasa a DE, y al reves
	inc hl			;12ea   ; HL al byte siguiente, para la proxima
	pop bc			;12eb   ; BC otra vez, como en 0x12D9
	dec c			;12ec
	jp nz,una_casilla_del_dibujo		;12ed   ; no: una casilla del dibujo
	pop de			;12f0   ; DE otra vez: HL, en la VRAM con las casillas por columnas
	ld bc,00007h		;12f1   ; 7: para sumarlo
	ex de,hl			;12f4   ; HL pasa a DE, y al reves
	add hl,bc			;12f5   ; HL + 7: para sumarlo
	call linea_de_debajo		;12f6   ; HL, en la VRAM con las casillas por columnas
	ex de,hl			;12f9   ; HL pasa a DE: HL, en la VRAM con las casillas por columnas
	pop bc			;12fa   ; BC otra vez, como en 0x12D7
	djnz colores_de_un_dibujo		;12fb   ; repite desde 0x12D7, 256 vueltas: el color del Spectrum que hay en A
	ret			;12fd   ; fin de una_casilla_del_dibujo
dibujo_de_un_color:		; B y C, el sitio; D y E, el tamano
	push hl			;12fe   ; guarda HL, que saldra en DE
	call casilla_a_vram		;12ff   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;1302
	ld c,e			;1303
	add a,a			;1304   ; de casillas a lineas
	add a,a			;1305   ; de casillas a lineas
	add a,a			;1306   ; de casillas a lineas
	ld b,a			;1307
	pop de			;1308   ; DE, con lo que habia en HL
una_linea_del_dibujo:		; Una linea del dibujo
	push bc			;1309   ; guarda BC mientras llama a un_byte_a_vram y linea_de_debajo
	push hl			;130a   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;130b   ; 0 vueltas
un_byte_del_dibujo:		; Un byte del dibujo
	push bc			;130d   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;130e   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;130f   ; A, en HL
	ld c,040h		;1312
	add hl,bc			;1314   ; HL + BC
	inc de			;1315   ; DE al byte siguiente, para la proxima
	pop bc			;1316   ; BC otra vez: HL, en la VRAM con las casillas por columnas
	dec c			;1317
	jp nz,un_byte_del_dibujo		;1318   ; no: un byte del dibujo
	pop hl			;131b   ; HL otra vez: HL, en la VRAM con las casillas por columnas
	call linea_de_debajo		;131c   ; HL, en la VRAM con las casillas por columnas
	pop bc			;131f   ; BC otra vez, como en 0x1309
	djnz una_linea_del_dibujo		;1320   ; repite desde 0x1309, B vueltas: 0 vueltas
	ret			;1322   ; fin de un_byte_del_dibujo
dibujo_con_mascara:		; Dibujo con mascara
	push hl			;1323   ; guarda HL, que saldra en DE
	ld (01361h),bc		;1324   ; guarda la columna de la casilla
	ld a,d			;1328
	ld c,e			;1329
	add a,a			;132a   ; de casillas a lineas
	add a,a			;132b   ; de casillas a lineas
	add a,a			;132c   ; de casillas a lineas
	ld b,a			;132d
	pop de			;132e   ; DE, con lo que habia en HL
	ld a,(01361h)		;132f   ; la columna de la casilla
una_fila_con_mascara:		; Una fila con mascara
	ld (01361h),a		;1332   ; guarda la columna de la casilla
	push af			;1335   ; guarda A y banderas mientras llama a casilla_a_vram y un_byte_a_vram
	push bc			;1336   ; guarda BC mientras llama a casilla_a_vram y un_byte_a_vram
	ld b,c			;1337
una_casilla_con_mascara:		; Una casilla con mascara
	push bc			;1338   ; guarda BC mientras llama a casilla_a_vram y un_byte_a_vram
	ld bc,(01361h)		;1339   ; la columna de la casilla
	call casilla_a_vram		;133d   ; de la linea B y la columna C, en puntos, a HL
	ld a,c			;1340
	add a,008h		;1341   ; A + 8
	ld (01361h),a		;1343   ; guarda la columna de la casilla
	ex de,hl			;1346   ; HL pasa a DE: la columna de la casilla
	ld a,0ffh		;1347
	and (hl)			;1349
	inc hl			;134a   ; HL al byte siguiente, que es el que toca
	or (hl)			;134b
	ex de,hl			;134c   ; HL pasa a DE, y al reves
	call un_byte_a_vram		;134d   ; A, en HL
	inc de			;1350   ; DE al byte siguiente, para la proxima
	pop bc			;1351   ; BC otra vez: la fila de la casilla
	djnz una_casilla_con_mascara		;1352   ; repite desde 0x1338, B vueltas: la columna de la casilla
	ld a,(01362h)		;1354   ; la fila de la casilla
	inc a			;1357   ; la fila de la casilla + 1
	ld (01362h),a		;1358   ; guarda la fila de la casilla
	pop bc			;135b   ; BC otra vez, como en 0x1336
	pop af			;135c   ; A y banderas otra vez, como en 0x1335
	djnz una_fila_con_mascara		;135d   ; repite desde 0x1332, B vueltas: la columna de la casilla
	ex de,hl			;135f   ; HL pasa a DE, y al reves
	ret			;1360   ; fin de una_casilla_con_mascara

; ----------------------------------------------------------------------
; DATOS sitio_de_la_casilla: Sitio de la casilla
;   0x1361..0x1363  (2 bytes)
DATA_sitio_de_la_casilla:
	defb 000h,000h	; 1361

; ======================================================================
; CODIGO 0x1363..0x138e  (43 bytes)
; ======================================================================


escribe_en_grande:		; Cifras de 8 por 16, hasta un 0xFF
	call casilla_a_vram		;1363   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;1366   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
cifra_siguiente:		; Cifra siguiente
	ld a,(ix+000h)		;1367
	inc ix		;136a   ; IX al byte siguiente
	cp 0ffh		;136c   ; es 0xFF?
	ret z			;136e   ; sale de cifra_siguiente si es igual
	push de			;136f   ; guarda DE, que saldra en HL
	ld l,a			;1370
	ld h,000h		;1371   ; H a cero, para multiplicar solo L
	ld bc,019d0h		;1373
	sub 010h		;1376   ; A - 0x10
	ld l,a			;1378
	add hl,hl			;1379   ; HL x 2, y quedan 3
	add hl,hl			;137a   ; HL x 2, y quedan 2
	add hl,hl			;137b   ; HL x 2, y quedan 1
	add hl,hl			;137c   ; HL x 2, y ya esta
	dec h			;137d   ; H a cero, para multiplicar solo L - 1
	dec h			;137e   ; H a cero, para multiplicar solo L - 1
	add hl,bc			;137f   ; HL + dieciseis bytes cada una
	ld bc,00010h		;1380
	call copia_a_vram_2		;1383   ; BC bytes de HL a DE
	pop hl			;1386   ; HL, con lo que habia en DE
	ld bc,00040h		;1387   ; 64: para sumarlo
	add hl,bc			;138a   ; HL + 64: para sumarlo
	ex de,hl			;138b   ; HL pasa a DE, y al reves
	jr cifra_siguiente		;138c   ; cifra siguiente

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_138E: Trozo sin usar 138E
;   0x138e..0x1396  (8 bytes)
DATA_trozo_sin_usar_138E:
	defb 0cdh,096h,013h,032h,095h,013h,0c9h,000h	; 138e  ...2....

; ======================================================================
; CODIGO 0x1396..0x14db  (325 bytes)
; ======================================================================


mira_el_mando:		; Un bit por direccion: derecha, izquierda, abajo, arriba, fuego y pausa
	ld a,(01000h)		;1396   ; si se juega con joystick
	and a			;1399   ; es cero? (si se juega con joystick)
	jr z,mira_el_teclado		;139a   ; si: las cinco teclas elegidas
	jp lee_el_joystick		;139c   ; lee el joystick
mira_el_teclado:		; Las cinco teclas elegidas
	ld ix,01002h		;139f   ; las teclas elegidas
	ld e,000h		;13a3
	ld b,005h		;13a5   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;13a7   ; IX, su fila y su bit
	jr nz,tecla_sin_pulsar		;13aa   ; no: tecla sin pulsar
	scf			;13ac   ; acarreo: mira_las_cinco dice que no
	rl e		;13ad   ; E: a la izquierda, con el acarreo
	jp tecla_siguiente		;13af   ; tecla siguiente
tecla_sin_pulsar:		; Tecla sin pulsar
	and a			;13b2   ; mira si A es cero
	rl e		;13b3   ; E: a la izquierda, con el acarreo
tecla_siguiente:		; Tecla siguiente
	inc ix		;13b5   ; IX al byte siguiente: la tecla de la pausa
	inc ix		;13b7   ; IX al byte siguiente: la tecla de la pausa
	djnz mira_las_cinco		;13b9   ; repite desde 0x13A7, 5 vueltas: IX, su fila y su bit
lee_la_tecla_de_las_granadas:		; Va aparte, y vale con teclado y con joystick
	ld ix,0100ch		;13bb   ; la tecla de la pausa
	call mira_una_tecla		;13bf   ; IX, su fila y su bit
	jr nz,guarda_los_mandos		;13c2   ; no: guarda los mandos
	set 5,e		;13c4   ; pone el bit 5 de E
guarda_los_mandos:		; Guarda los mandos
	ld a,e			;13c6
	ret			;13c7   ; fin de guarda_los_mandos
mira_una_tecla:		; IX, su fila y su bit
	ld a,(ix+000h)		;13c8   ; la fila
	out (0aah),a		;13cb   ; que fila del teclado
	in a,(0a9h)		;13cd   ; la fila del teclado
	and (ix+001h)		;13cf   ; el bit
	ret			;13d2   ; fin de mira_una_tecla
lee_el_joystick:		; Lee el joystick
	ld a,007h		;13d3
	out (0a0h),a		;13d5   ; elige el registro del PSG
	in a,(0a2h)		;13d7   ; lee del PSG
	or 0c0h		;13d9   ; A, con los bits de 0xC0 puestos
	push af			;13db   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;13dc
	out (0a0h),a		;13de   ; elige el registro del PSG
	pop af			;13e0   ; A y banderas otra vez: su valor
	out (0a1h),a		;13e1   ; su valor
	ld a,00eh		;13e3
	out (0a0h),a		;13e5   ; elige el registro del PSG
	in a,(0a2h)		;13e7   ; lee del PSG
	ld e,000h		;13e9
	rra			;13eb   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_abajo		;13ec   ; si: joystick abajo
	set 3,e		;13ee   ; pone el bit 3 de E
joystick_abajo:		; Joystick abajo
	rra			;13f0   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_izquierda		;13f1   ; si: joystick izquierda
	set 2,e		;13f3   ; pone el bit 2 de E
joystick_izquierda:		; Joystick izquierda
	rra			;13f5   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_derecha		;13f6   ; si: joystick derecha
	set 1,e		;13f8   ; pone el bit 1 de E
joystick_derecha:		; Joystick derecha
	rra			;13fa   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_disparo		;13fb   ; si: joystick disparo
	set 0,e		;13fd   ; pone el bit 0 de E
joystick_disparo:		; Joystick disparo
	rra			;13ff   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,junta_la_pausa		;1400   ; si: junta la pausa
	set 4,e		;1402   ; pone el bit 4 de E
junta_la_pausa:		; Junta la pausa
	ld a,e			;1404
	jr lee_la_tecla_de_las_granadas		;1405   ; va aparte, y vale con teclado y con joystick
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;1407   ; mira las nueve filas
	jr z,espera_que_suelten		;140a   ; si: todas
	ret			;140c   ; fin de espera_que_suelten
espera_que_suelten_2:		; Todas
	call hay_alguna_tecla		;140d   ; mira las nueve filas
	jr nz,espera_que_suelten_2		;1410   ; no: todas
	ret			;1412   ; fin de espera_que_suelten_2
una_fila_del_teclado:		; La fila A, entera
	push bc			;1413   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;1414
	di			;1415   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;1416   ; que fila del teclado
	and 0f0h		;1418   ; A: solo los bits de 0xF0
	add a,c			;141a
	out (0aah),a		;141b   ; que fila del teclado
	in a,(0a9h)		;141d   ; la fila del teclado
	ei			;141f   ; vuelven las interrupciones, y con ellas la musica
	pop bc			;1420   ; BC otra vez, como en 0x1413
	ret			;1421   ; fin de una_fila_del_teclado
hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;1422
mira_una_fila_de_teclas:		; Mira una fila de teclas
	in a,(0aah)		;1424   ; que fila del teclado
	and 0f0h		;1426   ; A: solo los bits de 0xF0
	add a,c			;1428
	out (0aah),a		;1429   ; que fila del teclado
	in a,(0a9h)		;142b   ; la fila del teclado
	cp 0ffh		;142d   ; es 0xFF? (la fila del teclado)
	ret nz			;142f   ; sale de mira_una_fila_de_teclas si no es igual (la fila del teclado)
	inc c			;1430
	ld a,009h		;1431
	cp c			;1433
	ret z			;1434   ; sale de mira_una_fila_de_teclas si es igual
	jr mira_una_fila_de_teclas		;1435   ; mira una fila de teclas
pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;1437   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;143a
	ld bc,01800h		;143d
	call llena_la_vram		;1440   ; BC bytes con el valor de A
	ld hl,00000h		;1443
	ld a,h			;1446
	ld bc,01800h		;1447
	call llena_la_vram		;144a   ; BC bytes con el valor de A
	ld hl,01b00h		;144d
	call quita_los_sprites		;1450   ; para el VDP en el primero que toque
	ret			;1453   ; fin de pantalla_de_un_color
quita_los_sprites:		; Para el VDP en el primero que toque
	ld a,0d0h		;1454
	call un_byte_a_vram		;1456   ; A, en HL
	ret			;1459   ; fin de quita_los_sprites
al_azar:		; Con el registro R
	push hl			;145a   ; guarda HL, que saldra en DE
	ld de,016b8h		;145b
	cp 041h		;145e   ; 0x41?
	jr nc,letra_a_la_vram		;1460   ; no: letra a la vram
	ld de,01980h		;1462   ; ocho bytes cada una
	cp 020h		;1465   ; 0x20?
	jr z,letra_a_la_vram		;1467   ; si: letra a la vram
	ld de,016e7h		;1469   ; 5863: para sumarlo
letra_a_la_vram:		; Letra a la vram
	ld l,a			;146c
	ld h,000h		;146d   ; H a cero, para multiplicar solo L
	add hl,hl			;146f   ; HL x 2, y quedan 2
	add hl,hl			;1470   ; HL x 2, y quedan 1
	add hl,hl			;1471   ; HL x 2, y ya esta
	add hl,de			;1472   ; HL + DE
	pop de			;1473   ; DE, con lo que habia en HL
	push de			;1474   ; guarda DE, que saldra en HL
	ld bc,00008h		;1475
	call copia_a_vram_2		;1478   ; BC bytes de HL a DE
	exx			;147b   ; cambia al otro juego de registros
	push bc			;147c   ; guarda BC: hace falta para otra cosa
	exx			;147d   ; vuelve a los de antes
	pop bc			;147e   ; BC otra vez, como en 0x147C
	pop hl			;147f   ; HL, con lo que habia en DE
	ld a,h			;1480
	add a,020h		;1481   ; A + 0x20
	ld h,a			;1483
	ld a,c			;1484
	call color_del_msx		;1485   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1488
	call llena_la_vram		;148b   ; BC bytes con el valor de A
	ret			;148e   ; fin de letra_a_la_vram
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;148f   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;1492   ; lee el byte que toca
	exx			;1493   ; cambia al otro juego de registros
	ld c,a			;1494
	exx			;1495   ; vuelve a los de antes
	inc de			;1496   ; DE al byte siguiente, que es el que toca
letra_siguiente:		; Letra siguiente
	ld a,(de)			;1497   ; lee el byte que toca
	res 7,a		;1498   ; quita el bit 7 de A
	push hl			;149a   ; guarda HL mientras llama a al_azar
	push de			;149b   ; guarda DE mientras llama a al_azar
	call al_azar		;149c   ; con el registro R
	pop de			;149f   ; DE otra vez, como en 0x149B
	pop hl			;14a0   ; HL otra vez, como en 0x149A
	ld bc,00040h		;14a1   ; 64: para sumarlo
	ld a,h			;14a4
	or 007h		;14a5   ; A, con los bits de 7 puestos
	add hl,bc			;14a7   ; HL + 64: para sumarlo
	cp h			;14a8   ; A, contra 64: para sumarlo, byte alto
	jr nc,mira_si_acaba_el_texto		;14a9   ; no: mira si acaba el texto
	res 6,l		;14ab   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;14ad   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;14af   ; A: solo los bits de 0x18
	ld h,a			;14b1
	ld a,008h		;14b2
	add a,l			;14b4
	ld l,a			;14b5
mira_si_acaba_el_texto:		; Mira si acaba el texto
	ld a,(de)			;14b6   ; lee el byte que toca
	inc de			;14b7   ; DE al byte siguiente, para la proxima
	bit 7,a		;14b8   ; bit 7 de A?
	jr z,letra_siguiente		;14ba   ; no: letra siguiente
	ret			;14bc   ; fin de mira_si_acaba_el_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;14bd
	cp 0ffh		;14c0   ; es 0xFF?
	ret z			;14c2   ; sale de escribe_los_textos si es igual
	add a,a			;14c3   ; de casillas a puntos
	add a,a			;14c4   ; de casillas a puntos
	add a,a			;14c5   ; de casillas a puntos
	ld c,a			;14c6
	ld a,(ix+001h)		;14c7
	add a,a			;14ca   ; de casillas a puntos
	add a,a			;14cb   ; de casillas a puntos
	add a,a			;14cc   ; de casillas a puntos
	ld b,a			;14cd
	push ix		;14ce   ; IX pasa a DE
	pop de			;14d0   ; y ya esta en DE
	inc de			;14d1   ; DE al byte siguiente, para la proxima
	inc de			;14d2   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;14d3   ; el color, y letras hasta la que lleva el bit 7
	push de			;14d6   ; DE pasa a IX
	pop ix		;14d7   ; y ya esta en IX
	jr escribe_los_textos		;14d9   ; columna, linea y texto, hasta un 0xFF

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_14DB: Trozo sin usar 14DB
;   0x14db..0x14f6  (27 bytes)
DATA_trozo_sin_usar_14DB:
	defb 0cdh,076h,012h,0ebh,079h,0e6h,007h,021h,0eeh,014h,085h,06fh,07ch,0ceh,000h,067h	; 14db  .v..y..!...o|..g
	defb 07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h	; 14eb  ~...@ .....

; ======================================================================
; CODIGO 0x14f6..0x152f  (57 bytes)
; ======================================================================


pausa:		; Con el espacio, vuelve a empezar la etapa
	xor a			;14f6   ; A a cero, para si corren los relojes
	ld (01852h),a		;14f7   ; guarda si corren los relojes
	call calla_la_musica		;14fa   ; calla la musica
	ld l,007h		;14fd
	ld h,000h		;14ff
	ld e,00ah		;1501
	ld d,014h		;1503
	ld c,006h		;1505
	ld b,003h		;1507
	call pinta_un_recuadro		;1509   ; se abre desde el centro
	ld ix,0152fh		;150c   ; textos de la pausa
	call escribe_los_textos		;1510   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten_2		;1513   ; todas
	call espera_que_suelten		;1516   ; todas
	ld a,008h		;1519
	call una_fila_del_teclado		;151b   ; la fila A, entera
	and 001h		;151e   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;1520   ; si: presentacion, relojes a cero y a correr
	ld a,001h		;1523   ; 1, para si corren los relojes
	ld (01852h),a		;1525   ; guarda si corren los relojes
	call arranca_la_musica		;1528   ; arranca la musica
	xor a			;152b   ; A a cero, para lo que se hace en cada vuelta
	jp mueve_y_pinta		;152c   ; lo que se hace en cada vuelta

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: Textos de la pausa
;   0x152f..0x1576  (71 bytes)
DATA_textos_de_la_pausa:
	defb 00dh,004h,047h,050h,041h,055h,053h,041h,0bah,00ch,006h,042h,045h,053h,050h,041h	; 152f  ..GPAUSA...BESPA
	defb 043h,049h,0cfh,007h,007h,002h,050h,041h,052h,041h,020h,052h,045h,049h,04eh,049h	; 153f  CI....PARA REINI
	defb 043h,049h,041h,04ch,049h,05ah,041h,0d2h,00bh,009h,044h,04fh,054h,052h,041h,020h	; 154f  CIALIZA...DOTRA 
	defb 054h,045h,043h,04ch,0c1h,009h,00ah,004h,050h,041h,052h,041h,020h,043h,04fh,04eh	; 155f  TECL....PARA CON
	defb 054h,049h,04eh,055h,041h,0d2h,0ffh	; 156f

; ======================================================================
; CODIGO 0x1576..0x159a  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call pon_los_registros		;1576   ; los ocho del VDP
	call borra_los_puntos		;1579   ; los 16 KB
	call casillas_por_columnas		;157c   ; la casilla de debajo es la siguiente
	ld b,0f1h		;157f
	call llena_los_colores		;1581   ; todos con el valor de B
	jp enciende_la_pantalla		;1584   ; enciende la pantalla
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;1587
	ld hl,0159ah		;1589   ; del 0 al 7
	ld b,008h		;158c
un_registro:		; Un registro
	outi		;158e
	ld a,b			;1590
	or 080h		;1591   ; A, con los bits de 0x80 puestos
	out (c),a		;1593
	and 07fh		;1595   ; A: solo los bits de 0x7F
	jr nz,un_registro		;1597   ; no: un registro
	ret			;1599   ; fin de un_registro

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 0 al 7
;   0x159a..0x15a2  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 159a  ..6.....

; ======================================================================
; CODIGO 0x15a2..0x1635  (147 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;15a2
	ld de,04000h		;15a5   ; mas recorrido de los rivales
	ld b,000h		;15a8   ; 0 vueltas
	jr llena_de_un_valor		;15aa   ; llena de un valor
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;15ac
	ld de,01800h		;15af
llena_de_un_valor:		; Llena de un valor
	call apunta_para_escribir		;15b2   ; HL, la direccion de la VRAM
	ld c,098h		;15b5
un_byte_igual:		; Un byte igual
	out (c),b		;15b7
	dec de			;15b9   ; DE, una vuelta menos
	ld a,d			;15ba   ; queda algo en DE?
	or e			;15bb   ; cero si los dos bytes de DE lo son
	jr nz,un_byte_igual		;15bc   ; no: un byte igual
	ret			;15be   ; fin de un_byte_igual
casillas_por_columnas:		; La casilla de debajo es la siguiente: asi una columna se sube de corrido
	ld hl,01800h		;15bf
	call apunta_para_escribir		;15c2   ; HL, la direccion de la VRAM
	ld a,098h		;15c5
	ld b,003h		;15c7   ; 3 vueltas
un_tercio_de_casillas:		; Un tercio de casillas
	xor a			;15c9   ; A a cero, y sin acarreo
una_fila_de_casillas:		; Una fila de casillas
	out (c),a		;15ca
	add a,008h		;15cc   ; A + 8
	jr nc,una_fila_de_casillas		;15ce   ; no: una fila de casillas
	inc a			;15d0
	cp 008h		;15d1   ; 8?
	jr nz,una_fila_de_casillas		;15d3   ; no: una fila de casillas
	djnz un_tercio_de_casillas		;15d5   ; repite desde 0x15C9, 3 vueltas
	ret			;15d7   ; fin de una_fila_de_casillas
enciende_la_pantalla:		; Enciende la pantalla
	ld c,099h		;15d8
	ld b,0e2h		;15da   ; 226 vueltas
	out (c),b		;15dc
	ld b,081h		;15de   ; 129 vueltas
	out (c),b		;15e0
	ret			;15e2   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;15e3   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;15e4   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;15e5   ; HL, la direccion de la VRAM
un_byte_mas:		; Un byte mas
	ex af,af'			;15e8   ; guarda A en el otro juego: a la VRAM
	out (098h),a		;15e9   ; a la VRAM
	ex af,af'			;15eb   ; recupera el A guardado
	dec bc			;15ec   ; BC, una vuelta menos
	ld a,b			;15ed   ; queda algo en BC?
	or c			;15ee   ; cero si los dos bytes de BC lo son
	jr nz,un_byte_mas		;15ef   ; no: un byte mas
	ei			;15f1   ; vuelven las interrupciones, y con ellas la musica
	ret			;15f2   ; fin de un_byte_mas
un_byte_a_vram:		; A, en HL
	di			;15f3   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;15f4   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;15f5   ; HL, la direccion de la VRAM
	ex af,af'			;15f8   ; recupera el A guardado: a la VRAM
	out (098h),a		;15f9   ; a la VRAM
	ei			;15fb   ; vuelven las interrupciones, y con ellas la musica
	ret			;15fc   ; fin de un_byte_a_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;15fd   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;15fe   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;15ff   ; HL, la direccion de la VRAM
	ex af,af'			;1602   ; recupera el A guardado: 8 vueltas
	ld b,008h		;1603   ; 8 vueltas
otra_vez_el_mismo:		; Otra vez el mismo
	out (098h),a		;1605   ; a la VRAM
	djnz otra_vez_el_mismo		;1607   ; repite desde 0x1605, 8 vueltas: a la VRAM
	ei			;1609   ; vuelven las interrupciones, y con ellas la musica
	ret			;160a   ; fin de otra_vez_el_mismo
un_byte_de_la_vram:		; El de HL
	di			;160b   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;160c   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;160d   ; HL, la direccion de la VRAM
	ex af,af'			;1610   ; recupera el A guardado: a la VRAM
	in a,(098h)		;1611   ; a la VRAM
	ei			;1613   ; vuelven las interrupciones, y con ellas la musica
	ret			;1614   ; fin de un_byte_de_la_vram
copia_a_vram_2:		; BC bytes de HL a DE
	di			;1615   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;1616   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1617   ; HL, la direccion de la VRAM
	ex de,hl			;161a   ; HL pasa a DE: HL, la direccion de la VRAM
copia_otro_byte:		; Copia otro byte
	ld a,(hl)			;161b   ; lee el byte que toca: a la VRAM
	out (098h),a		;161c   ; a la VRAM
	inc hl			;161e   ; HL al byte siguiente, para la proxima
	dec bc			;161f   ; BC, una vuelta menos
	ld a,b			;1620   ; queda algo en BC?
	or c			;1621   ; cero si los dos bytes de BC lo son
	jp nz,copia_otro_byte		;1622   ; no: copia otro byte
	ei			;1625   ; vuelven las interrupciones, y con ellas la musica
	ret			;1626   ; fin de copia_otro_byte
copia_b_bytes:		; Copia b bytes
	di			;1627   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;1628   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1629   ; HL, la direccion de la VRAM
	ex de,hl			;162c   ; HL pasa a DE: HL, la direccion de la VRAM
copia_uno:		; Copia uno
	ld a,(hl)			;162d   ; lee el byte que toca: a la VRAM
	out (098h),a		;162e   ; a la VRAM
	inc hl			;1630   ; HL al byte siguiente, para la proxima
	djnz copia_uno		;1631   ; repite desde 0x162D, B vueltas: a la VRAM
	ei			;1633   ; vuelven las interrupciones, y con ellas la musica
	ret			;1634   ; fin de copia_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1635: Trozo sin usar 1635
;   0x1635..0x1647  (18 bytes)
DATA_trozo_sin_usar_1635:
	defb 0f3h,0ebh,0cdh,074h,016h,0ebh,0dbh,098h,077h,023h,00bh,078h,0b1h,0c2h,03bh,016h	; 1635  ...t....w#.x..;.
	defb 0fbh,0c9h	; 1645

; ======================================================================
; CODIGO 0x1647..0x1655  (14 bytes)
; ======================================================================


lee_b_bytes:		; Lee b bytes
	di			;1647   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;1648   ; HL pasa a DE, y al reves
	call apunta_para_leer		;1649   ; HL, la direccion de la VRAM
	ex de,hl			;164c   ; HL pasa a DE: HL, la direccion de la VRAM
lee_uno:		; Lee uno
	in a,(098h)		;164d   ; a la VRAM
	ld (hl),a			;164f   ; lo guarda donde apunta HL: a la VRAM
	inc hl			;1650   ; HL al byte siguiente, para la proxima
	djnz lee_uno		;1651   ; repite desde 0x164D, B vueltas: a la VRAM
	ei			;1653   ; vuelven las interrupciones, y con ellas la musica
	ret			;1654   ; fin de lee_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1655: Trozo sin usar 1655
;   0x1655..0x1666  (17 bytes)
DATA_trozo_sin_usar_1655:
	defb 0f3h,0ebh,0cdh,066h,016h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,05bh,016h	; 1655  ...f..~..#.x..[.
	defb 0c9h	; 1665

; ======================================================================
; CODIGO 0x1666..0x167f  (25 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	di			;1666   ; sin interrupciones mientras: al VDP
	ld a,l			;1667
	out (099h),a		;1668   ; al VDP
	ld a,h			;166a
	and 03fh		;166b   ; solo 14 bits de direccion
	or 040h		;166d   ; bit 6: es para escribir
	out (099h),a		;166f   ; al VDP
	ex (sp),hl			;1671   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1672   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1673   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;1674
	out (099h),a		;1675   ; al VDP
	ld a,h			;1677
	and 03fh		;1678   ; solo 14 bits de direccion
	out (099h),a		;167a   ; al VDP
	ex (sp),hl			;167c   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;167d   ; tiempo muerto: el VDP no va mas deprisa
	ret			;167e   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_167F: Trozo sin usar 167F
;   0x167f..0x168c  (13 bytes)
DATA_trozo_sin_usar_167F:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 167f  {..z.?.@.....

; ======================================================================
; CODIGO 0x168c..0x1695  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;168c   ; guarda HL: hace falta para otra cosa (el byte de color del MSX)
	ld hl,01700h		;168d   ; el byte de color del MSX
	add a,l			;1690   ; A + el byte de color del MSX, byte bajo
	ld l,a			;1691
	ld a,(hl)			;1692   ; lee el byte que toca
	pop hl			;1693   ; HL otra vez, como en 0x168C
	ret			;1694   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS letras_y_simbolos: Ocho bytes cada una
;   0x1695..0x1700  (107 bytes)
DATA_letras_y_simbolos:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1695  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 16a5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 16b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16f5  ...........

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El byte de color del MSX
;   0x1700..0x1784  (132 bytes)
DATA_colores_del_spectrum:
	defb 011h,041h,061h,0d1h,0c1h,071h,091h,0e1h,014h,044h,064h,0d4h,0c4h,074h,094h,0e4h	; 1700  .Aa..q...Dd..t..
	defb 016h,046h,066h,0d6h,0c6h,076h,096h,0e6h,01dh,04dh,06dh,0ddh,0cdh,07dh,09dh,0edh	; 1710  .Ff..v...Mm..}..
	defb 01ch,04ch,06ch,0dch,0cch,07ch,09ch,0ech,017h,047h,067h,0d7h,0c7h,077h,097h,0e7h	; 1720  .Ll..|...Gg..w..
	defb 019h,049h,069h,0d9h,0c9h,079h,099h,0e9h,01eh,04eh,06eh,0deh,0ceh,07eh,09eh,0eeh	; 1730  .Ii..y...Nn..~..
	defb 011h,041h,061h,081h,021h,071h,0a1h,0f1h,014h,044h,064h,084h,024h,074h,0a4h,0f4h	; 1740  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,086h,026h,076h,0a6h,0f6h,018h,048h,068h,088h,028h,078h,0a8h,0f8h	; 1750  .Ff.&v...Hh.(x..
	defb 012h,042h,062h,082h,022h,072h,0a2h,0f2h,017h,047h,067h,087h,027h,077h,0a7h,0f7h	; 1760  .Bb."r...Gg.'w..
	defb 01ah,04ah,06ah,08ah,02ah,07ah,0aah,0fah,01fh,04fh,06fh,08fh,02fh,07fh,0afh,0ffh	; 1770  .Jj.*z...Oo./...
	defb 0ffh,080h,017h,000h	; 1780

; ======================================================================
; CODIGO 0x1784..0x1798  (20 bytes)
; ======================================================================


numero_en_cifras:		; A, en centenas, decenas y unidades
	ld e,0ffh		;1784
quita_centenas:		; Quita centenas
	inc e			;1786
	sub 064h		;1787   ; A - 0x64
	jr nc,quita_centenas		;1789   ; no: quita centenas
	add a,064h		;178b   ; A + 0x64
	ld b,0ffh		;178d
quita_decenas:		; Quita decenas
	inc b			;178f
	sub 00ah		;1790   ; A - 0x0A
	jr nc,quita_decenas		;1792   ; no: quita decenas
	add a,00ah		;1794   ; A + 0x0A
	ld c,a			;1796
	ret			;1797   ; fin de quita_decenas

; ----------------------------------------------------------------------
; DATOS velocidad_en_letras: Velocidad en letras
;   0x1798..0x179c  (4 bytes)
DATA_velocidad_en_letras:
	defb 030h,037h,030h,0ffh	; 1798

; ======================================================================
; CODIGO 0x179c..0x17ab  (15 bytes)
; ======================================================================


al_azar_2:		; Con el registro R
	push hl			;179c   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(017abh)		;179d   ; la semilla del azar
	ld a,r		;17a0   ; un numero al azar: el registro R
	rrca			;17a2   ; un numero al azar: gira a la derecha
	adc a,l			;17a3   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;17a4   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;17a5   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (017abh),hl		;17a6   ; guarda la semilla del azar
	pop hl			;17a9   ; HL otra vez, como en 0x179C
	ret			;17aa   ; fin de al_azar_2

; ----------------------------------------------------------------------
; DATOS semilla_del_azar: Semilla del azar
;   0x17ab..0x17ad  (2 bytes)
DATA_semilla_del_azar:
	defb 024h,0aah	; 17ab

; ======================================================================
; CODIGO 0x17ad..0x184f  (162 bytes)
; ======================================================================


los_dos_relojes:		; El tuyo y el del mejor
	ld a,(01852h)		;17ad   ; si corren los relojes
	and a			;17b0   ; es cero? (si corren los relojes)
	ret z			;17b1   ; sale de los_dos_relojes si es cero: si corren los relojes
	ld ix,01853h		;17b2   ; el reloj del mejor
	ld b,088h		;17b6
	ld c,010h		;17b8
	call un_reloj		;17ba   ; cincuenta cuadros, un segundo
	ld ix,0185dh		;17bd   ; tu reloj
	ld b,088h		;17c1
	ld c,000h		;17c3
	call un_reloj		;17c5   ; cincuenta cuadros, un segundo
	ret			;17c8   ; fin de los_dos_relojes
un_reloj:		; Cincuenta cuadros, un segundo; las cifras son letras
	push bc			;17c9   ; guarda BC mientras llama a escribe_en_grande
	ld a,(ix+000h)		;17ca   ; los cuadros
	inc a			;17cd   ; los cuadros + 1
	ld (ix+000h),a		;17ce   ; guarda los cuadros
	cp 032h		;17d1   ; los cuadros: 0x32?
	jr nz,centesimas		;17d3   ; no: cincuenta cuadros por segundo
	ld (ix+000h),000h		;17d5   ; los cuadros, a cero
	inc (ix+007h)		;17d9   ; los segundos en total, uno mas
	jr nz,un_segundo_mas		;17dc   ; no: un segundo mas
	inc (ix+008h)		;17de   ; los segundos en total, byte alto, uno mas
un_segundo_mas:		; Un segundo mas
	ld a,(ix+005h)		;17e1   ; los segundos
	inc a			;17e4   ; los segundos + 1
	ld (ix+005h),a		;17e5   ; guarda los segundos
	cp 03ah		;17e8   ; los segundos: 0x3A?
	jr c,minutos_y_segundos_escritos		;17ea   ; si: minutos y segundos escritos
	ld (ix+005h),030h		;17ec   ; los segundos: 0x30
	ld a,(ix+004h)		;17f0   ; las decenas de segundo
	inc a			;17f3   ; las decenas de segundo + 1
	ld (ix+004h),a		;17f4   ; guarda las decenas de segundo
	cp 036h		;17f7   ; las decenas de segundo: 0x36?
	jr c,minutos_y_segundos_escritos		;17f9   ; si: minutos y segundos escritos
	ld (ix+004h),030h		;17fb   ; las decenas de segundo: 0x30
	ld a,(ix+002h)		;17ff   ; los minutos
	inc a			;1802   ; los minutos + 1
	ld (ix+002h),a		;1803   ; guarda los minutos
	cp 03ah		;1806   ; los minutos: 0x3A?
	jr c,minutos_y_segundos_escritos		;1808   ; si: minutos y segundos escritos
	ld (ix+002h),030h		;180a   ; los minutos: 0x30
	ld a,(ix+001h)		;180e   ; las decenas de minuto
	inc a			;1811   ; las decenas de minuto + 1
	ld (ix+001h),a		;1812   ; guarda las decenas de minuto
	cp 036h		;1815   ; las decenas de minuto: 0x36?
	jr c,minutos_y_segundos_escritos		;1817   ; si: minutos y segundos escritos
	ld (ix+001h),030h		;1819   ; las decenas de minuto: 0x30
minutos_y_segundos_escritos:		; Minutos y segundos escritos
	inc ix		;181d   ; IX al byte siguiente
	ld a,c			;181f
	and a			;1820   ; mira si A es cero
	call nz,escribe_en_grande		;1821   ; cifras de 8 por 16, hasta un 0xFF
	di			;1824   ; sin interrupciones: va a usar la pila o el VDP
	xor a			;1825   ; A a cero, y sin acarreo
centesimas:		; Cincuenta cuadros por segundo: van de dos en dos
	pop bc			;1826   ; BC otra vez, como en 0x17C9
	bit 1,a		;1827   ; bit 1 de los cuadros?
	ret nz			;1829   ; sale de centesimas si no es cero
	add a,a			;182a   ; los cuadros + los cuadros
	ld e,0ffh		;182b
quita_decenas_de_centesima:		; Quita decenas de centesima
	inc e			;182d
	sub 00ah		;182e   ; A - 0x0A
	jr nc,quita_decenas_de_centesima		;1830   ; no: quita decenas de centesima
	add a,00ah		;1832   ; A + 0x0A
	ld hl,01851h		;1834   ; las centesimas en letras
	add a,0b0h		;1837   ; A + 0xB0
	ld (hl),a			;1839   ; lo guarda en las centesimas en letras
	dec hl			;183a   ; HL, al byte de antes de las centesimas en letras
	ld a,e			;183b
	add a,030h		;183c   ; A + 0x30
	ld (hl),a			;183e   ; lo guarda en las centesimas en letras
	dec hl			;183f   ; HL, al byte de antes de las centesimas en letras
	ex de,hl			;1840   ; HL pasa a DE: las centesimas en letras
	ld a,b			;1841
	add a,008h		;1842   ; A + 8
	ld b,a			;1844
	ld a,c			;1845
	add a,028h		;1846   ; A + 0x28
	ld c,a			;1848
	cp 028h		;1849   ; 0x28?
	call nz,escribe_un_texto		;184b   ; el color, y letras hasta la que lleva el bit 7
	ret			;184e   ; fin de quita_decenas_de_centesima

; ----------------------------------------------------------------------
; DATOS centesimas_en_letras: Centesimas en letras
;   0x184f..0x1852  (3 bytes)
DATA_centesimas_en_letras:
	defb 004h,041h,0c2h	; 184f

; ----------------------------------------------------------------------
; DATOS relojes_en_marcha: Relojes en marcha
;   0x1852..0x1853  (1 bytes)
DATA_relojes_en_marcha:
	defb 000h	; 1852

; ----------------------------------------------------------------------
; DATOS reloj_del_mejor: Cuadros, minutos y segundos en letras, y los segundos
;   en dos bytes
;   0x1853..0x185d  (10 bytes)
DATA_reloj_del_mejor:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,001h	; 1853  .00:00....

; ----------------------------------------------------------------------
; DATOS tu_reloj: Igual; y detras, las letras de la A a la Z
;   0x185d..0x1980  (291 bytes)
DATA_tu_reloj:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,000h,000h,07ch,0c6h,0a6h,0d6h,0cah	; 185d  .00:00.....|....
	defb 0c6h,07ch,000h,018h,038h,018h,018h,018h,018h,07eh,000h,07ch,0c6h,006h,03ch,060h	; 186d  .|..8....~.|..<`
	defb 0c2h,0feh,000h,07ch,0c6h,006h,03ch,006h,0c6h,07ch,000h,01ch,03ch,06ch,0cch,0feh	; 187d  ...|..<..|..<l..
	defb 00ch,01eh,000h,0feh,0c2h,0c0h,0fch,006h,0c6h,07ch,000h,07ch,0c6h,0c0h,0fch,0c6h	; 188d  .........|.|....
	defb 0c6h,07ch,000h,0feh,086h,00ch,018h,030h,030h,030h,000h,07ch,0c6h,0c6h,07ch,0c6h	; 189d  .|.....000.|..|.
	defb 0c6h,07ch,000h,07ch,0c6h,0c6h,07eh,006h,0c6h,07ch,000h,000h,000h,018h,018h,000h	; 18ad  .|.|..~..|......
	defb 018h,018h,000h,000h,07ch,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,000h,0fch,066h,066h,07ch	; 18bd  ....|........ff|
	defb 066h,066h,0fch,000h,03ch,066h,0c0h,0c0h,0c0h,066h,03ch,000h,0f8h,06ch,066h,066h	; 18cd  ff..<f...f<..lff
	defb 066h,06ch,0f8h,000h,0feh,062h,068h,078h,068h,062h,0feh,000h,0feh,062h,068h,078h	; 18dd  fl...bhxhb...bhx
	defb 068h,060h,0f0h,000h,03ch,066h,0c0h,0c0h,0ceh,066h,03ch,000h,0e6h,066h,066h,07eh	; 18ed  h`..<f...f<..ff~
	defb 066h,066h,0e6h,000h,03ch,018h,018h,018h,018h,018h,03ch,000h,01eh,00ch,00ch,00ch	; 18fd  ff..<.....<.....
	defb 0cch,0cch,078h,000h,0e6h,066h,06ch,078h,06ch,066h,0e6h,000h,0f0h,060h,060h,060h	; 190d  ..x..flxlf...```
	defb 060h,062h,0feh,000h,0c6h,0eeh,0feh,0d6h,0c6h,0c6h,0c6h,000h,0c6h,0e6h,0f6h,0deh	; 191d  `b..............
	defb 0ceh,0c6h,0c6h,000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0fch,066h,066h,07ch	; 192d  ....|.....|..ff|
	defb 060h,060h,0f0h,000h,07ch,0c6h,0c6h,0c6h,0c2h,0cch,076h,000h,0fch,066h,066h,07ch	; 193d  ``..|.....v..ff|
	defb 06ch,066h,0f6h,000h,07ch,0c6h,0c0h,07ch,006h,0c6h,07ch,000h,07eh,05ah,018h,018h	; 194d  lf..|..|..|.~Z..
	defb 018h,018h,03ch,000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0c6h,0c6h,0c6h,0c6h	; 195d  ..<.......|.....
	defb 0c6h,06ch,038h,000h,0c6h,0c6h,0c6h,0d6h,0d6h,0feh,06ch,000h,0c6h,0c6h,06ch,038h	; 196d  .l8.......l...l8
	defb 06ch,0c6h,0c6h	; 197d

; ----------------------------------------------------------------------
; DATOS mas_letras: Ocho bytes cada una
;   0x1980..0x19d0  (80 bytes)
DATA_mas_letras:
	defb 000h,066h,066h,066h,03ch,018h,018h,03ch,000h,0feh,086h,00ch,018h,030h,062h,0feh	; 1980  .fff<..<.....0b.
	defb 000h,07ch,0c6h,0bah,0a2h,0bah,0c6h,07ch,0aah,052h,0aah,052h,0aah,002h,002h,002h	; 1990  .|.....|.R.R....
	defb 070h,020h,020h,020h,020h,07fh,000h,000h,000h,000h,070h,020h,020h,0ffh,000h,000h	; 19a0  p    .....p  ...
	defb 070h,020h,020h,020h,020h,0f8h,000h,000h,000h,003h,00dh,031h,0cdh,0ffh,000h,000h	; 19b0  p    ......1....
	defb 000h,000h,000h,018h,018h,07eh,03ch,018h,070h,020h,020h,020h,020h,0ffh,000h,000h	; 19c0  .....~<.p    ...

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Dieciseis bytes cada una
;   0x19d0..0x1a90  (192 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 19d0  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 19e0  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 19f0  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1a00  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 1a10  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1a20  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1a30  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 1a40  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1a50  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1a60  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 1a70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a80  ................

; ======================================================================
; CODIGO 0x1a90..0x1b09  (121 bytes)
; ======================================================================


empieza:		; Guarda los registros y prepara la pantalla
	di			;1a90   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;1a91   ; guarda IX: se saca mas adelante, en otra parte
	push iy		;1a93   ; guarda IY: se saca mas adelante, en otra parte
	exx			;1a95   ; cambia al otro juego de registros
	push hl			;1a96   ; guarda HL: se saca mas adelante, en otra parte
	push de			;1a97   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;1a98   ; guarda BC: se saca mas adelante, en otra parte
	exx			;1a99   ; vuelve a los de antes: la pila del lector
	ex af,af'			;1a9a   ; guarda A en el otro juego: la pila del lector
	push af			;1a9b   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld (01b09h),sp		;1a9c   ; guarda la pila del lector
	ld sp,011ffh		;1aa0
	call prepara_la_pantalla		;1aa3   ; SCREEN 2, con la VRAM limpia
	call prepara_la_interrupcion		;1aa6   ; prepara la interrupcion
	ld a,011h		;1aa9
	call valor_al_registro_7		;1aab   ; el color del borde
	call direcciones_de_las_lineas		;1aae   ; direcciones de las lineas
empieza_la_carrera:		; Presentacion, relojes a cero y a correr
	call calla_la_musica		;1ab1   ; calla la musica
	call presentacion_de_la_etapa		;1ab4   ; los favoritos y lo que hay que hacer
	call preparado		;1ab7   ; el letrero de antes de salir
	call arranca_la_musica		;1aba   ; arranca la musica
	ld de,01853h		;1abd   ; el reloj del mejor
	ld hl,01ef9h		;1ac0   ; reloj a cero
	ld bc,00009h		;1ac3   ; 9 bytes
	ldir		;1ac6   ; copia reloj a cero en: el reloj del mejor
	ld de,0185dh		;1ac8   ; tu reloj
	ld hl,01ef9h		;1acb   ; reloj a cero
	ld bc,00009h		;1ace   ; 9 bytes
	ldir		;1ad1   ; copia reloj a cero en: tu reloj
	call pinta_los_marcadores		;1ad3   ; pinta los marcadores
	call prepara_la_carrera		;1ad6   ; sitio, velocidad y rivales
	ld a,001h		;1ad9   ; 1, para si corren los relojes
	ld (01852h),a		;1adb   ; guarda si corren los relojes
vuelta_de_la_carrera:		; Los mandos; con la sexta tecla, la pausa
	ei			;1ade   ; vuelven las interrupciones, y con ellas la musica
	call mira_el_mando		;1adf   ; un bit por direccion
	bit 5,a		;1ae2   ; bit 5 de A?
	jp nz,pausa		;1ae4   ; si: con el espacio, vuelve a empezar la etapa
mueve_y_pinta:		; Lo que se hace en cada vuelta
	push af			;1ae7   ; guarda A y banderas mientras llama a monta_la_vista y mueve_al_publico
	call monta_la_vista		;1ae8   ; el fondo va a la mitad de velocidad que lo de delante
	call mueve_al_publico		;1aeb   ; doscientos uno, repartidos por el recorrido
	call mueve_a_los_tres_de_la_pista		;1aee   ; mueve a los tres de la pista
	pop af			;1af1   ; A y banderas otra vez: avanza segun la velocidad y pedalea
	call mueve_al_corredor		;1af2   ; avanza segun la velocidad y pedalea
	call pinta_y_ensenia		;1af5   ; las figuras, y espera a que la interrupcion lo suba
	call pinta_el_plano_de_abajo		;1af8   ; donde va cada uno en el recorrido
	call pinta_la_velocidad		;1afb   ; la mitad de la cuenta
	call mira_los_puestos		;1afe   ; mira los puestos
	call mira_la_meta		;1b01   ; al llegar para los relojes y espera
	call quita_o_pon_la_musica		;1b04   ; con la V
	jr vuelta_de_la_carrera		;1b07   ; los mandos

; ----------------------------------------------------------------------
; DATOS pila_del_lector: Pila del lector
;   0x1b09..0x1b0b  (2 bytes)
DATA_pila_del_lector:
	defb 000h,000h	; 1b09

; ======================================================================
; CODIGO 0x1b0b..0x1bfe  (243 bytes)
; ======================================================================


prepara_la_carrera:		; Sitio, velocidad y rivales
	xor a			;1b0b   ; A a cero, para un dato que nadie lee
	ld (01eb1h),a		;1b0c   ; guarda un dato que nadie lee
	ld hl,007c0h		;1b0f   ; los tiempos de llegada
	ld (024a4h),hl		;1b12   ; guarda lo que falta para la meta
	ld hl,00000h		;1b15
	ld (024a7h),hl		;1b18   ; guarda la fila de la vista
	ld hl,03efch		;1b1b   ; lo mismo, y por donde va cada uno
	ld de,03ecch		;1b1e   ; el primer rival de la pista
	ld bc,00030h		;1b21   ; 48 bytes
	ldir		;1b24   ; copia lo mismo, y por donde va cada uno en: el primer rival de la pista
	xor a			;1b26   ; A a cero, para en que tramo se esta
	ld (03459h),a		;1b27   ; guarda en que tramo se esta
	ld (03bdah),a		;1b2a   ; guarda si se ha dicho lo del primero
	ld (03bdbh),a		;1b2d   ; guarda si se ha dicho lo del que sigue
	call tiempos_de_los_rivales		;1b30   ; se echan a suertes antes de salir
	call quita_las_marcas_del_publico		;1b33   ; quita las marcas del publico
	ld hl,09484h		;1b36   ; carteles que cambian
	ld (hl),014h		;1b39   ; 0x14, en carteles que cambian
	inc hl			;1b3b   ; HL al byte siguiente de carteles que cambian
	ld (hl),015h		;1b3c   ; 0x15, en carteles que cambian
	ld a,028h		;1b3e   ; 0x28, para la velocidad
	ld (01dc7h),a		;1b40   ; guarda la velocidad
	ld a,000h		;1b43   ; 0, para los cuadros desde el ultimo pedal
	ld (03cd9h),a		;1b45   ; guarda los cuadros desde el ultimo pedal
	ld (03cd8h),a		;1b48   ; guarda el ultimo pedal
	ret			;1b4b   ; fin de prepara_la_carrera
tiempos_de_los_rivales:		; Se echan a suertes antes de salir: un puesto detras de otro
	ld hl,01bfeh		;1b4c   ; la lista del parcial
	ld de,01bffh		;1b4f   ; el tiempo del primero en el parcial
	ld bc,00023h		;1b52   ; 35 bytes
	ld (hl),000h		;1b55   ; 0, en la lista del parcial
	ldir		;1b57   ; copia la lista del parcial en: el tiempo del primero en el parcial
	ld hl,01c22h		;1b59   ; la lista del final
	ld de,01c23h		;1b5c   ; el tiempo del primero en el final
	ld bc,00023h		;1b5f   ; 35 bytes
	ld (hl),000h		;1b62   ; 0, en la lista del final
	ldir		;1b64   ; copia la lista del final en: el tiempo del primero en el final
	ld ix,01bfeh		;1b66   ; la lista del parcial
	ld iy,01c22h		;1b6a   ; la lista del final
	ld de,00004h		;1b6e
	ld b,009h		;1b71   ; 9 vueltas
	ld a,000h		;1b73   ; 0, para quien es
un_puesto:		; Un puesto
	ld (ix+000h),a		;1b75   ; guarda quien es
	ld (iy+000h),a		;1b78   ; guarda quien es
	ld (ix+001h),0ffh		;1b7b   ; su marca: 0xFF
	ld (ix+002h),01fh		;1b7f   ; su marca, byte alto: 0x1F
	ld (iy+001h),0ffh		;1b83   ; su marca: 0xFF
	ld (iy+002h),01fh		;1b87   ; su marca, byte alto: 0x1F
	add ix,de		;1b8b   ; IX + DE
	add iy,de		;1b8d   ; IY + DE
	inc a			;1b8f
	djnz un_puesto		;1b90   ; repite desde 0x1B75, 9 vueltas: quien es
	ld a,050h		;1b92
	ld (ix-004h),a		;1b94
	ld (iy-004h),a		;1b97
	ld ix,01c06h		;1b9a
	ld iy,01c2ah		;1b9e
	ld hl,0009eh		;1ba2
	ld b,006h		;1ba5   ; 6 vueltas
un_tiempo_al_azar:		; Un tiempo al azar
	push bc			;1ba7   ; guarda BC mientras llama a al_azar_2
	call al_azar_2		;1ba8   ; con el registro R
	and 00fh		;1bab   ; A: solo los bits de 0x0F
	ld e,a			;1bad
	ld d,000h		;1bae   ; D a cero: solo cuenta E
	add hl,de			;1bb0   ; HL + DE
	push hl			;1bb1   ; guarda HL mientras llama a al_azar_2
	ld a,(ix+000h)		;1bb2   ; quien es
	cp 004h		;1bb5   ; quien es: 4?
	jr nz,guarda_parcial_y_final		;1bb7   ; no: guarda parcial y final
	ld hl,03fffh		;1bb9
guarda_parcial_y_final:		; Guarda parcial y final
	ld (ix+001h),l		;1bbc   ; guarda su marca
	ld (ix+002h),h		;1bbf   ; guarda su marca, byte alto
	sra h		;1bc2   ; H: entre 2, con signo
	rr l		;1bc4   ; L: a la derecha, con el acarreo
	call al_azar_2		;1bc6   ; con el registro R
	and 007h		;1bc9   ; A: solo los bits de 7
	add a,002h		;1bcb   ; A + 2
	ld e,a			;1bcd
	ld d,000h		;1bce   ; D a cero: solo cuenta E
	add hl,de			;1bd0   ; HL + DE
	ld (iy+001h),l		;1bd1   ; guarda su marca
	ld (iy+002h),h		;1bd4   ; guarda su marca, byte alto
	pop hl			;1bd7   ; HL otra vez, como en 0x1BB1
	ld bc,00004h		;1bd8   ; 4: para sumarlo
	add ix,bc		;1bdb   ; IX, 4 mas: a lo que sigue
	add iy,bc		;1bdd   ; IY, 4 mas: a lo que sigue
	pop bc			;1bdf   ; BC otra vez: el tiempo del primero en el final
	djnz un_tiempo_al_azar		;1be0   ; repite desde 0x1BA7, 6 vueltas: con el registro R
	ld hl,0004eh		;1be2
	ld (01c23h),hl		;1be5   ; guarda el tiempo del primero en el final
	ld ix,01c22h		;1be8   ; la lista del final
	call ordena_nueve		;1bec   ; ordena nueve
	ld ix,01bfeh		;1bef   ; la lista del parcial
	call ordena_nueve		;1bf3   ; ordena nueve
	ld ix,01bfeh		;1bf6   ; la lista del parcial
	call ensenia_el_mejor_tiempo		;1bfa   ; ensenia el mejor tiempo
	ret			;1bfd   ; fin de guarda_parcial_y_final

; ----------------------------------------------------------------------
; DATOS lista_del_parcial: Nueve: quien es, su tiempo y un cero
;   0x1bfe..0x1c22  (36 bytes)
DATA_lista_del_parcial:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bfe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c0e  ................
	defb 000h,000h,000h,000h	; 1c1e

; ----------------------------------------------------------------------
; DATOS lista_del_final: Nueve: quien es, su tiempo y un cero
;   0x1c22..0x1c4a  (40 bytes)
DATA_lista_del_final:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c32  ................
	defb 000h,000h,000h,000h,046h,041h,046h,055h	; 1c42  ....FAFU

; ======================================================================
; CODIGO 0x1c4a..0x1c92  (72 bytes)
; ======================================================================


ensenia_el_mejor_tiempo:		; Ensenia el mejor tiempo
	ld l,(ix+001h)		;1c4a   ; su marca
	ld h,(ix+002h)		;1c4d   ; su marca, byte alto
	ld (01c98h),hl		;1c50   ; guarda el mejor tiempo
	call segundos_a_minutos		;1c53   ; segundos a minutos
	push ix		;1c56   ; guarda IX: hace falta para otra cosa (el mejor tiempo en letras)
	ld ix,01c92h		;1c58   ; el mejor tiempo en letras
	ld (ix+000h),d		;1c5c   ; guarda quien es
	ld (ix+001h),e		;1c5f   ; guarda su marca
	ld (ix+003h),b		;1c62   ; guarda separador
	ld (ix+004h),c		;1c65
	pop ix		;1c68   ; IX otra vez: tu nombre
	ld hl,01061h		;1c6a   ; tu nombre
	ld a,(ix+000h)		;1c6d   ; quien es
	cp 050h		;1c70   ; quien es: 0x50?
	jr z,nombre_del_mejor		;1c72   ; si: nombre del mejor
	call nombre_de_un_rival		;1c74   ; el que elegiste, por su puesto
nombre_del_mejor:		; Nombre del mejor
	ld de,01c9dh		;1c77
	ld bc,00008h		;1c7a   ; 8 bytes
	ldir		;1c7d   ; copia BC bytes de HL a DE
	ld ix,01c92h		;1c7f   ; el mejor tiempo en letras
	ld c,0c0h		;1c83
	ld b,088h		;1c85
	call escribe_en_grande		;1c87   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,01c9ah		;1c8a   ; nombre del mejor en letras
	call escribe_los_textos		;1c8e   ; columna, linea y texto, hasta un 0xFF
	ret			;1c91   ; fin de nombre_del_mejor

; ----------------------------------------------------------------------
; DATOS mejor_tiempo_en_letras: Mejor tiempo en letras
;   0x1c92..0x1c9a  (8 bytes)
DATA_mejor_tiempo_en_letras:
	defb 030h,030h,03ah,030h,0b0h,0ffh,000h,000h	; 1c92  00:0....

; ----------------------------------------------------------------------
; DATOS nombre_del_mejor_en_letras: Nombre del mejor en letras
;   0x1c9a..0x1ca7  (13 bytes)
DATA_nombre_del_mejor_en_letras:
	defb 017h,013h,007h,030h,031h,032h,033h,034h,035h,036h,037h,0a0h,0ffh	; 1c9a  ...01234567..

; ======================================================================
; CODIGO 0x1ca7..0x1dbd  (278 bytes)
; ======================================================================


quita_las_marcas_del_publico:		; Quita las marcas del publico
	ld iy,09490h		;1ca7   ; doscientos uno
	ld de,00006h		;1cab   ; 6: para sumarlo
	ld b,0c9h		;1cae   ; 201 vueltas
una_marca_menos:		; Una marca menos
	res 7,(iy+005h)		;1cb0
	add iy,de		;1cb4   ; IY, 6 mas: a lo que sigue
	djnz una_marca_menos		;1cb6   ; repite desde 0x1CB0, 201 vueltas
	ret			;1cb8   ; fin de una_marca_menos
mueve_al_corredor:		; Avanza segun la velocidad y pedalea
	ld a,(09484h)		;1cb9   ; carteles que cambian
	cp 005h		;1cbc   ; carteles que cambian: 5?
	jr z,avanza		;1cbe   ; si: avanza
	ld hl,(024a4h)		;1cc0   ; lo que falta para la meta
	ld de,007a9h		;1cc3   ; 1961: para restarlo
	and a			;1cc6   ; quita el acarreo antes de restar
	sbc hl,de		;1cc7   ; lo que falta para la meta - 1961: para restarlo
	jr nc,avanza		;1cc9   ; no: avanza
	ld hl,09484h		;1ccb   ; carteles que cambian
	ld (hl),005h		;1cce   ; 5, en carteles que cambian
	inc hl			;1cd0   ; HL al byte siguiente de carteles que cambian
	ld (hl),006h		;1cd1   ; 6, en carteles que cambian
avanza:		; Avanza
	ld a,(01dc7h)		;1cd3   ; la velocidad
	neg		;1cd6   ; la velocidad, con el signo cambiado
	ld l,a			;1cd8   ; la velocidad, a L
	ld h,000h		;1cd9   ; H a cero, para multiplicar solo L
	ld b,h			;1cdb   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1cdc   ; bit 7 de la velocidad?
	jr z,suma_la_velocidad		;1cde   ; no: suma la velocidad
	ld h,0ffh		;1ce0
	ld b,h			;1ce2
suma_la_velocidad:		; Suma la velocidad
	add hl,hl			;1ce3   ; HL x 2, y quedan 1
	add hl,hl			;1ce4   ; HL x 2, y ya esta
	ex de,hl			;1ce5   ; HL pasa a DE, y al reves
	ld hl,(024a3h)		;1ce6   ; la fraccion del sitio
	ld a,(024a5h)		;1ce9   ; lo que falta, byte alto
	add hl,de			;1cec   ; la fraccion del sitio + DE
	adc a,b			;1ced   ; lo que falta, byte alto + H a cero, para multiplicar solo L
	ld (024a3h),hl		;1cee   ; guarda la fraccion del sitio
	ld (024a5h),a		;1cf1   ; guarda lo que falta, byte alto
	ld iy,01dbdh		;1cf4   ; tu ficha
	call que_dibujo_toca		;1cf8   ; el pedaleo, segun la velocidad
	sla e		;1cfb   ; x 2: el pedaleo, segun la velocidad
	ld d,000h		;1cfd   ; D a cero: solo cuenta E
	ld hl,01e5bh		;1cff   ; las dos mitades de cada dibujo
	add hl,de			;1d02   ; las dos mitades de cada dibujo + DE
	ld a,(hl)			;1d03   ; lee las dos mitades de cada dibujo
	ld b,a			;1d04   ; las dos mitades de cada dibujo, a B
	ld d,080h		;1d05
	ld e,070h		;1d07
	push hl			;1d09   ; guarda HL mientras llama a apunta_un_corredor
	call apunta_un_corredor		;1d0a   ; apunta un corredor
	pop hl			;1d0d   ; HL otra vez, como en 0x1D09
	inc hl			;1d0e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;1d0f   ; lee el byte que toca
	ld b,a			;1d10
	ld d,080h		;1d11
	ld e,090h		;1d13
	call apunta_un_corredor		;1d15   ; apunta un corredor
	ei			;1d18   ; vuelven las interrupciones, y con ellas la musica
	ret			;1d19   ; fin de suma_la_velocidad
que_dibujo_toca:		; El pedaleo, segun la velocidad
	ld a,(iy+00ah)		;1d1a   ; su velocidad
	and a			;1d1d   ; es cero? (su velocidad)
	jr nz,mira_si_cambia_de_marcha		;1d1e   ; no: mira si cambia de marcha
	call lee_el_dibujo		;1d20   ; con Z si no hay
	ret			;1d23   ; fin de que_dibujo_toca
mira_si_cambia_de_marcha:		; Mira si cambia de marcha
	srl a		;1d24   ; A: entre 2
	srl a		;1d26   ; A: entre 2
	srl a		;1d28   ; A: entre 2
	srl a		;1d2a   ; A: entre 2
	ld c,a			;1d2c
	ld a,(iy+00bh)		;1d2d   ; su postura
	cp 008h		;1d30   ; su postura: 8?
	jr z,cambio_de_postura		;1d32   ; si: cambio de postura
	cp c			;1d34   ; su postura, contra C
	jr z,postura_igual		;1d35   ; si: postura igual
	jr c,cambia_a_menos		;1d37   ; si: cambia a menos
	cp 005h		;1d39   ; su postura: 5?
	jr nz,postura_igual		;1d3b   ; no: postura igual
	ld c,008h		;1d3d
	jr empieza_otra_postura		;1d3f   ; empieza otra postura
cambia_a_menos:		; Cambia a menos
	cp 004h		;1d41   ; su postura: 4?
	jr nz,postura_igual		;1d43   ; no: postura igual
	ld c,008h		;1d45
	jr empieza_otra_postura		;1d47   ; empieza otra postura
postura_igual:		; Postura igual
	ld a,c			;1d49
	ld (iy+00bh),a		;1d4a   ; guarda su postura
pedalada_siguiente:		; Pedalada siguiente
	ld a,(iy+00dh)		;1d4d   ; la pedalada
	inc a			;1d50   ; la pedalada + 1
	and 003h		;1d51   ; la pedalada: solo los bits de 3
	ld (iy+00dh),a		;1d53   ; guarda la pedalada
	jr z,vuelta_siguiente		;1d56   ; si: vuelta siguiente
	call lee_el_dibujo		;1d58   ; con Z si no hay
	jr z,pedalada_siguiente		;1d5b   ; si: pedalada siguiente
	ret			;1d5d   ; fin de pedalada_siguiente
vuelta_siguiente:		; Vuelta siguiente
	ld a,(iy+00ch)		;1d5e   ; la vuelta de los pedales
	inc a			;1d61   ; la vuelta de los pedales + 1
	and 003h		;1d62   ; la vuelta de los pedales: solo los bits de 3
	ld (iy+00ch),a		;1d64   ; guarda la vuelta de los pedales
	call lee_el_dibujo		;1d67   ; con Z si no hay
	jr z,vuelta_siguiente		;1d6a   ; si: vuelta siguiente
	ret			;1d6c   ; fin de vuelta_siguiente
empieza_otra_postura:		; Empieza otra postura
	ld a,c			;1d6d
	ld (iy+00bh),a		;1d6e   ; guarda su postura
	xor a			;1d71   ; A a cero, para la pedalada
	ld (iy+00dh),a		;1d72   ; guarda la pedalada
	ld (iy+00ch),a		;1d75   ; guarda la vuelta de los pedales
	call lee_el_dibujo		;1d78   ; con Z si no hay
	ret			;1d7b   ; fin de empieza_otra_postura
cambio_de_postura:		; Cambio de postura
	ld a,(iy+00dh)		;1d7c   ; la pedalada
	inc a			;1d7f   ; la pedalada + 1
	and 003h		;1d80   ; la pedalada: solo los bits de 3
	ld (iy+00dh),a		;1d82   ; guarda la pedalada
	call lee_el_dibujo		;1d85   ; con Z si no hay
	jr z,cambio_de_postura		;1d88   ; si: cambio de postura
	ld a,(iy+00ah)		;1d8a   ; su velocidad
	srl a		;1d8d   ; entre 16: su velocidad
	srl a		;1d8f   ; entre 16: su velocidad
	srl a		;1d91   ; entre 16: su velocidad
	srl a		;1d93   ; entre 16: su velocidad
	ld (iy+00bh),a		;1d95   ; guarda su postura
	call lee_el_dibujo		;1d98   ; con Z si no hay
	ret			;1d9b   ; fin de cambio_de_postura
lee_el_dibujo:		; Con Z si no hay
	ld a,(iy+00bh)		;1d9c   ; su postura
	ld l,a			;1d9f   ; su postura, a L
	ld h,000h		;1da0   ; H a cero, para multiplicar solo L
	add hl,hl			;1da2   ; x 16: su postura
	add hl,hl			;1da3   ; x 16: su postura
	add hl,hl			;1da4   ; x 16: su postura
	add hl,hl			;1da5   ; x 16: su postura
	ld a,(iy+00ch)		;1da6   ; la vuelta de los pedales
	add a,a			;1da9   ; x 4: la vuelta de los pedales
	add a,a			;1daa   ; x 4: la vuelta de los pedales
	ld c,a			;1dab   ; la vuelta de los pedales + la + la vuelta de los, a C
	ld a,(iy+00dh)		;1dac   ; la pedalada
	add a,c			;1daf   ; la pedalada + la vuelta de los pedales + la + la
	ld c,a			;1db0   ; la pedalada + la vuelta de los pedales + la, a C
	ld b,000h		;1db1   ; B a cero: solo cuenta C
	add hl,bc			;1db3   ; HL + BC
	ld bc,01dcbh		;1db4
	add hl,bc			;1db7   ; HL + dieciseis por postura
	ld a,(hl)			;1db8   ; lee el byte que toca
	ld e,a			;1db9   ; dieciseis por postura, a E
	cp 0ffh		;1dba   ; es 0xFF?
	ret			;1dbc   ; sale con las banderas de esa comparacion de lee_el_dibujo

; ----------------------------------------------------------------------
; DATOS tu_ficha: La velocidad, la postura y la pedalada
;   0x1dbd..0x1dcb  (14 bytes)
DATA_tu_ficha:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dbd  ..............

; ----------------------------------------------------------------------
; DATOS dibujo_de_cada_pedalada: Dieciseis por postura; 0xFF, ninguno
;   0x1dcb..0x1e5b  (144 bytes)
DATA_dibujo_de_cada_pedalada:
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h	; 1dcb  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h	; 1ddb  ................
	defb 000h,000h,000h,0ffh,001h,001h,001h,0ffh,002h,002h,002h,0ffh,003h,003h,003h,0ffh	; 1deb  ................
	defb 000h,000h,000h,0ffh,001h,001h,001h,0ffh,002h,002h,002h,0ffh,003h,003h,003h,0ffh	; 1dfb  ................
	defb 000h,000h,0ffh,0ffh,001h,001h,0ffh,0ffh,002h,002h,0ffh,0ffh,003h,003h,0ffh,0ffh	; 1e0b  ................
	defb 004h,004h,0ffh,0ffh,005h,005h,0ffh,0ffh,006h,006h,0ffh,0ffh,007h,007h,0ffh,0ffh	; 1e1b  ................
	defb 004h,0ffh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,006h,0ffh,0ffh,0ffh,007h,0ffh,0ffh,0ffh	; 1e2b  ................
	defb 004h,0ffh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,006h,0ffh,0ffh,0ffh,007h,0ffh,0ffh,0ffh	; 1e3b  ................
	defb 008h,008h,008h,0ffh,008h,008h,008h,0ffh,008h,008h,008h,0ffh,008h,008h,008h,0ffh	; 1e4b  ................

; ----------------------------------------------------------------------
; DATOS las_dos_mitades_de_cada_dibujo: Las dos mitades de cada dibujo
;   0x1e5b..0x1e6d  (18 bytes)
DATA_las_dos_mitades_de_cada_dibujo:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 1e5b  ................
	defb 008h,009h	; 1e6b

; ----------------------------------------------------------------------
; DATOS figuras: Donde esta cada una y cuantas filas tiene
;   0x1e6d..0x1eb1  (68 bytes)
DATA_figuras:
	defb 018h,05fh,005h,004h,058h,060h,005h,004h,098h,061h,005h,004h,0d8h,062h,005h,004h	; 1e6d  ._..X`...a...b..
	defb 018h,064h,005h,004h,058h,065h,005h,004h,098h,066h,005h,004h,0d8h,067h,005h,004h	; 1e7d  .d..Xe...f...g..
	defb 018h,069h,006h,004h,098h,06ah,006h,004h,018h,06ch,006h,004h,098h,06dh,006h,004h	; 1e8d  .i...j...l...m..
	defb 018h,06fh,006h,004h,098h,070h,006h,004h,018h,072h,006h,004h,098h,073h,006h,004h	; 1e9d  .o...p...r...s..
	defb 000h,000h,000h,000h	; 1ead

; ----------------------------------------------------------------------
; DATOS suelto_1EB1: Suelto 1EB1
;   0x1eb1..0x1eb2  (1 bytes)
DATA_suelto_1EB1:
	defb 000h	; 1eb1

; ======================================================================
; CODIGO 0x1eb2..0x1ee1  (47 bytes)
; ======================================================================


preparado:		; El letrero de antes de salir
	xor a			;1eb2   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;1eb3   ; borra los puntos y pone el color A
	ld l,028h		;1eb6
	ld h,000h		;1eb8
	ld e,005h		;1eba
	ld d,018h		;1ebc
	ld c,004h		;1ebe
	ld b,009h		;1ec0   ; 9 vueltas
	call pinta_un_recuadro		;1ec2   ; se abre desde el centro
	ld hl,01061h		;1ec5   ; tu nombre
	ld de,01eefh		;1ec8
	ld bc,00008h		;1ecb   ; 8 bytes
	ldir		;1ece   ; copia tu nombre
	ld ix,01ee1h		;1ed0   ; textos de preparado
	call escribe_los_textos		;1ed4   ; columna, linea y texto, hasta un 0xFF
	ld b,096h		;1ed7   ; 150 vueltas
espera_tres_segundos:		; Espera tres segundos
	halt			;1ed9
	djnz espera_tres_segundos		;1eda   ; repite desde 0x1ED9, 150 vueltas: borra los puntos y pone el color A
	xor a			;1edc   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;1edd   ; borra los puntos y pone el color A
	ret			;1ee0   ; fin de espera_tres_segundos

; ----------------------------------------------------------------------
; DATOS textos_de_preparado: Textos de preparado
;   0x1ee1..0x1ef9  (24 bytes)
DATA_textos_de_preparado:
	defb 006h,00bh,078h,020h,050h,052h,045h,050h,041h,052h,041h,044h,04fh,020h,045h,04ch	; 1ee1  ..x PREPARADO EL
	defb 020h,050h,052h,04fh,054h,041h,0a0h,0ffh	; 1ef1   PROTA..

; ----------------------------------------------------------------------
; DATOS reloj_a_cero: Reloj a cero
;   0x1ef9..0x1f05  (12 bytes)
DATA_reloj_a_cero:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,0fdh,04eh,00dh	; 1ef9  .00:00....N.

; ======================================================================
; CODIGO 0x1f05..0x204d  (328 bytes)
; ======================================================================


esta_a_la_vista:		; Con acarreo si no se ve
	ld e,(iy+000h)		;1f05   ; lo que le falta para la meta
	ld d,(iy+001h)		;1f08   ; lo que le falta, byte alto
esta_a_la_vista_en_de:		; Esta a la vista en de
	ld hl,(024a4h)		;1f0b   ; lo que falta para la meta
	push hl			;1f0e   ; guarda HL: hace falta para otra cosa
	push de			;1f0f   ; guarda DE: hace falta para otra cosa
	ex de,hl			;1f10   ; HL pasa a DE: lo que falta para la meta
	ld b,000h		;1f11   ; B a cero: solo cuenta C
	add hl,bc			;1f13   ; HL + BC
	ex de,hl			;1f14   ; HL pasa a DE, y al reves
	ex de,hl			;1f15   ; HL pasa a DE, y al reves
	and a			;1f16   ; quita el acarreo antes de restar
	sbc hl,de		;1f17   ; HL - lo que falta para la meta
	ld a,l			;1f19
	pop de			;1f1a   ; DE otra vez, como en 0x1F0F
	pop hl			;1f1b   ; HL otra vez, como en 0x1F0E
	ret c			;1f1c   ; sale de esta_a_la_vista_en_de si hay acarreo
	ld bc,0001ch		;1f1d   ; 28: para sumarlo
	add hl,bc			;1f20   ; HL + 28: para sumarlo
	and a			;1f21   ; quita el acarreo antes de restar
	sbc hl,de		;1f22   ; 28: para sumarlo - DE
	ret c			;1f24   ; sale de esta_a_la_vista_en_de si hay acarreo
	ex af,af'			;1f25   ; guarda A en el otro juego: la fila de la vista
	ld hl,(024a7h)		;1f26   ; la fila de la vista
	ld e,(iy+002h)		;1f29
	ld d,(iy+003h)		;1f2c
	push hl			;1f2f   ; guarda HL: hace falta para otra cosa
	push de			;1f30   ; guarda DE: hace falta para otra cosa
	ex de,hl			;1f31   ; HL pasa a DE: la fila de la vista
	and a			;1f32   ; quita el acarreo antes de restar
	sbc hl,de		;1f33   ; HL - la fila de la vista
	ld a,l			;1f35
	pop de			;1f36   ; DE otra vez, como en 0x1F30
	pop hl			;1f37   ; HL otra vez, como en 0x1F2F
	ret c			;1f38   ; sale de esta_a_la_vista_en_de si hay acarreo
	ld bc,00010h		;1f39   ; 16: para sumarlo
	add hl,bc			;1f3c   ; HL + 16: para sumarlo
	and a			;1f3d   ; quita el acarreo antes de restar
	sbc hl,de		;1f3e   ; 16: para sumarlo - DE
	ret c			;1f40   ; sale de esta_a_la_vista_en_de si hay acarreo
	and a			;1f41   ; sale sin acarreo, y con Z si A es cero
	ret			;1f42   ; sale con Z si A es cero, y sin acarreo de esta_a_la_vista_en_de
pinta_el_plano_de_abajo:		; Donde va cada uno en el recorrido
	ld hl,0204fh		;1f43   ; el plano de abajo
	ld de,02050h		;1f46
	ld bc,000c5h		;1f49   ; 197 bytes
	ld (hl),000h		;1f4c   ; 0, en el plano de abajo
	ldir		;1f4e   ; copia el plano de abajo
	ld hl,(03ecch)		;1f50   ; el primer rival de la pista
	ld a,l			;1f53   ; el primer rival de la pista, byte bajo, a A
	srl h		;1f54   ; entre 2: el primer rival de la pista
	rra			;1f56   ; el primer rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1f57   ; entre 2: el primer rival de la pista
	rra			;1f59   ; el primer rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1f5a   ; entre 2: el primer rival de la pista
	rra			;1f5c   ; el primer rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,002h		;1f5d   ; el primer rival de la pista, byte bajo + 2
	ld c,a			;1f5f   ; el primer rival de la pista, byte bajo, a C
	ld b,000h		;1f60
	ld (021a6h),bc		;1f62   ; guarda el sitio del primer rival en el plano
	call un_punto_en_el_plano		;1f66   ; un punto en el plano
	ld hl,(03edch)		;1f69   ; el segundo rival de la pista
	ld a,l			;1f6c   ; el segundo rival de la pista, byte bajo, a A
	srl h		;1f6d   ; entre 2: el segundo rival de la pista
	rra			;1f6f   ; el segundo rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1f70   ; entre 2: el segundo rival de la pista
	rra			;1f72   ; el segundo rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1f73   ; entre 2: el segundo rival de la pista
	rra			;1f75   ; el segundo rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,002h		;1f76   ; el segundo rival de la pista, byte bajo + 2
	ld c,a			;1f78   ; el segundo rival de la pista, byte bajo, a C
	ld b,000h		;1f79
	ld (021a8h),bc		;1f7b   ; guarda el sitio del segundo rival en el plano
	call un_punto_en_el_plano		;1f7f   ; un punto en el plano
	ld hl,(03eech)		;1f82   ; el tercer rival de la pista
	ld a,l			;1f85   ; el tercer rival de la pista, byte bajo, a A
	srl h		;1f86   ; entre 2: el tercer rival de la pista
	rra			;1f88   ; el tercer rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1f89   ; entre 2: el tercer rival de la pista
	rra			;1f8b   ; el tercer rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1f8c   ; entre 2: el tercer rival de la pista
	rra			;1f8e   ; el tercer rival de la pista, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,002h		;1f8f   ; el tercer rival de la pista, byte bajo + 2
	ld c,a			;1f91   ; el tercer rival de la pista, byte bajo, a C
	ld b,000h		;1f92
	ld (021aah),bc		;1f94   ; guarda el sitio del tercer rival en el plano
	call un_punto_en_el_plano		;1f98   ; un punto en el plano
	ld hl,(024a4h)		;1f9b   ; lo que falta para la meta
	ld a,l			;1f9e   ; lo que falta para la meta, byte bajo, a A
	srl h		;1f9f   ; entre 2: lo que falta para la meta
	rra			;1fa1   ; lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1fa2   ; entre 2: lo que falta para la meta
	rra			;1fa4   ; lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;1fa5   ; entre 2: lo que falta para la meta
	rra			;1fa7   ; lo que falta para la meta, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,002h		;1fa8   ; lo que falta para la meta, byte bajo + 2
	ld c,a			;1faa   ; lo que falta para la meta, byte bajo, a C
	ld b,000h		;1fab
	ld (021ach),bc		;1fad   ; guarda tu sitio en el plano
	push bc			;1fb1   ; guarda BC mientras llama a un_punto_en_el_plano
	call un_punto_en_el_plano		;1fb2   ; un punto en el plano
	pop bc			;1fb5   ; BC otra vez: un punto en el plano
	inc c			;1fb6
	call un_punto_en_el_plano		;1fb7   ; un punto en el plano
	call sube_el_plano		;1fba   ; sube el plano
	ret			;1fbd   ; fin de pinta_el_plano_de_abajo
un_punto_en_el_plano:		; Un punto en el plano
	ld hl,02116h		;1fbe   ; ocho copias del punto, una por columna
	ld (0204dh),hl		;1fc1   ; guarda el punto que se pinta
	ld a,b			;1fc4
	and a			;1fc5   ; mira si A es cero
	ld a,b			;1fc6
	add a,000h		;1fc7   ; A + 0
	ld b,a			;1fc9
	push bc			;1fca   ; guarda BC: hace falta para otra cosa
	ld a,c			;1fcb
	srl a		;1fcc   ; A: entre 2
	srl a		;1fce   ; A: entre 2
	srl a		;1fd0   ; A: entre 2
	ld c,a			;1fd2
	ld hl,0204fh		;1fd3   ; el plano de abajo
	ld a,b			;1fd6
	add a,a			;1fd7   ; 33 bytes por linea: treinta y dos y uno
	add a,a			;1fd8   ; 33 bytes por linea: treinta y dos y uno
	add a,a			;1fd9   ; 33 bytes por linea: treinta y dos y uno
	add a,a			;1fda   ; 33 bytes por linea: treinta y dos y uno
	add a,a			;1fdb   ; 33 bytes por linea: treinta y dos y uno
	add a,b			;1fdc
	ld b,a			;1fdd
	add hl,bc			;1fde   ; el plano de abajo + BC
	pop bc			;1fdf   ; BC otra vez, como en 0x1FCA
	ex de,hl			;1fe0   ; HL pasa a DE: el plano de abajo
	ld a,c			;1fe1
	and 007h		;1fe2   ; A: solo los bits de 7
	ld c,a			;1fe4
	add a,a			;1fe5   ; dieciseis bytes por cada copia corrida del punto
	add a,a			;1fe6   ; dieciseis bytes por cada copia corrida del punto
	add a,a			;1fe7   ; dieciseis bytes por cada copia corrida del punto
	add a,a			;1fe8   ; dieciseis bytes por cada copia corrida del punto
	ld hl,(0204dh)		;1fe9   ; el punto que se pinta
	add a,l			;1fec   ; HL + A, sin tocar otros registros: el punto que se pinta
	ld l,a			;1fed   ; L, ya sumado
	adc a,h			;1fee   ; el acarreo pasa a H
	sub l			;1fef   ; sin contar L dos veces
	ld h,a			;1ff0   ; H, ya sumado: HL listo
	ex de,hl			;1ff1   ; HL pasa a DE, y al reves
	ld b,005h		;1ff2   ; 5 vueltas
una_linea_del_punto:		; Una linea del punto
	ld a,(de)			;1ff4   ; lee el byte que toca
	or (hl)			;1ff5
	ld (hl),a			;1ff6   ; lo guarda donde apunta HL
	inc de			;1ff7   ; DE al byte siguiente, para la proxima
	inc hl			;1ff8   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;1ff9   ; lee el byte que toca
	or (hl)			;1ffa
	ld (hl),a			;1ffb   ; lo guarda donde apunta HL
	inc de			;1ffc   ; DE al byte siguiente, para la proxima
	ld a,020h		;1ffd   ; 0x20 menos L
	add a,l			;1fff   ; HL + A, sin tocar otros registros
	ld l,a			;2000   ; L, ya sumado
	adc a,h			;2001   ; el acarreo pasa a H
	sub l			;2002   ; sin contar L dos veces
	ld h,a			;2003   ; H, ya sumado: HL listo
	djnz una_linea_del_punto		;2004   ; repite desde 0x1FF4, 5 vueltas
	ret			;2006   ; fin de una_linea_del_punto
sube_el_plano:		; Sube el plano
	ld de,0204fh		;2007   ; el plano de abajo
	ld b,020h		;200a   ; 32 vueltas
	ld c,000h		;200c
una_columna_del_plano:		; Una columna del plano
	push bc			;200e   ; guarda BC mientras llama a casilla_a_vram y apunta_para_escribir
	push de			;200f   ; guarda DE mientras llama a casilla_a_vram y apunta_para_escribir
	ld b,0a3h		;2010
	call casilla_a_vram		;2012   ; de la linea B y la columna C, en puntos, a HL
	call apunta_para_escribir		;2015   ; HL, la direccion de la VRAM
	ld a,(de)			;2018   ; lee el byte que toca: a la VRAM
	out (098h),a		;2019   ; a la VRAM
	ld a,021h		;201b   ; 0x21 menos E
	add a,e			;201d   ; DE + A, sin tocar otros registros
	ld e,a			;201e   ; E, ya sumado
	adc a,d			;201f   ; el acarreo pasa a D
	sub e			;2020   ; sin contar E dos veces
	ld d,a			;2021   ; D, ya sumado: DE listo
	ld a,(de)			;2022   ; lee el byte que toca: a la VRAM
	out (098h),a		;2023   ; a la VRAM
	ld a,021h		;2025   ; 0x21 menos E
	add a,e			;2027   ; DE + A, sin tocar otros registros
	ld e,a			;2028   ; E, ya sumado
	adc a,d			;2029   ; el acarreo pasa a D
	sub e			;202a   ; sin contar E dos veces
	ld d,a			;202b   ; D, ya sumado: DE listo
	ld a,(de)			;202c   ; lee el byte que toca: a la VRAM
	out (098h),a		;202d   ; a la VRAM
	ld a,021h		;202f   ; 0x21 menos E
	add a,e			;2031   ; DE + A, sin tocar otros registros
	ld e,a			;2032   ; E, ya sumado
	adc a,d			;2033   ; el acarreo pasa a D
	sub e			;2034   ; sin contar E dos veces
	ld d,a			;2035   ; D, ya sumado: DE listo
	ld a,(de)			;2036   ; lee el byte que toca: a la VRAM
	out (098h),a		;2037   ; a la VRAM
	ld a,021h		;2039   ; 0x21 menos E
	add a,e			;203b   ; DE + A, sin tocar otros registros
	ld e,a			;203c   ; E, ya sumado
	adc a,d			;203d   ; el acarreo pasa a D
	sub e			;203e   ; sin contar E dos veces
	ld d,a			;203f   ; D, ya sumado: DE listo
	ld a,(de)			;2040   ; lee el byte que toca: a la VRAM
	out (098h),a		;2041   ; a la VRAM
	pop de			;2043   ; DE otra vez, como en 0x200F
	inc de			;2044   ; DE al byte siguiente, para la proxima
	pop bc			;2045   ; BC otra vez, como en 0x200E
	ld a,c			;2046
	add a,008h		;2047   ; A + 8
	ld c,a			;2049
	djnz una_columna_del_plano		;204a   ; repite desde 0x200E, 32 vueltas: de la linea B y la columna C
	ret			;204c   ; fin de una_columna_del_plano

; ----------------------------------------------------------------------
; DATOS punto_que_se_pinta: Punto que se pinta
;   0x204d..0x204f  (2 bytes)
DATA_punto_que_se_pinta:
	defb 000h,000h	; 204d

; ----------------------------------------------------------------------
; DATOS plano_de_abajo: Cinco lineas de 33 bytes
;   0x204f..0x2116  (199 bytes)
DATA_plano_de_abajo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 204f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 205f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 206f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 207f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 208f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 209f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h	; 210f

; ----------------------------------------------------------------------
; DATOS punto_corrido: Ocho copias del punto, una por columna
;   0x2116..0x21a6  (144 bytes)
DATA_punto_corrido:
	defb 040h,000h,030h,000h,07ch,000h,0aah,000h,044h,000h,000h,000h,000h,000h,000h,000h	; 2116  @.0.|...D.......
	defb 020h,000h,018h,000h,03eh,000h,055h,000h,022h,000h,000h,000h,000h,000h,000h,000h	; 2126   ...>.U.".......
	defb 010h,000h,00ch,000h,01fh,000h,02ah,080h,011h,000h,000h,000h,000h,000h,000h,000h	; 2136  ......*.........
	defb 008h,000h,006h,000h,00fh,080h,015h,040h,008h,080h,000h,000h,000h,000h,000h,000h	; 2146  .......@........
	defb 004h,000h,003h,000h,007h,0c0h,00ah,0a0h,004h,040h,000h,000h,000h,000h,000h,000h	; 2156  .........@......
	defb 002h,000h,001h,080h,003h,0e0h,005h,050h,002h,020h,000h,000h,000h,000h,000h,000h	; 2166  .......P. ......
	defb 001h,000h,000h,0c0h,001h,0f0h,002h,0a8h,001h,010h,000h,000h,000h,000h,000h,000h	; 2176  ................
	defb 000h,080h,000h,060h,000h,0f8h,001h,054h,000h,088h,000h,000h,000h,000h,000h,000h	; 2186  ...`...T........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2196  ................

; ----------------------------------------------------------------------
; DATOS sitios_de_los_puntos: Sitios de los puntos
;   0x21a6..0x21af  (9 bytes)
DATA_sitios_de_los_puntos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21a6  .........

; ======================================================================
; CODIGO 0x21af..0x21e1  (50 bytes)
; ======================================================================


mira_la_meta:		; Al llegar para los relojes y espera
	ld a,(021e1h)		;21af   ; lo que se espera en la meta
	and a			;21b2   ; es cero? (lo que se espera en la meta)
	jr nz,espera_en_la_meta		;21b3   ; no: espera en la meta
	ld hl,(024a4h)		;21b5   ; lo que falta para la meta
	ld bc,00006h		;21b8   ; 6: para restarlo
	and a			;21bb   ; quita el acarreo antes de restar
	sbc hl,bc		;21bc   ; lo que falta para la meta - 6: para restarlo
	ret nc			;21be   ; sale de mira_la_meta si no hay acarreo
	xor a			;21bf   ; A a cero, para si corren los relojes
	ld (01852h),a		;21c0   ; guarda si corren los relojes
	ld a,004h		;21c3   ; 4, para el color del borde
	ld (0124dh),a		;21c5   ; guarda el color del borde
	ld a,001h		;21c8   ; 1, para lo que se espera en la meta
espera_en_la_meta:		; Espera en la meta
	dec a			;21ca
	ld (021e1h),a		;21cb   ; guarda lo que se espera en la meta
	ret nz			;21ce   ; sale de espera_en_la_meta si no es cero: lo que se espera en la meta
	ld a,005h		;21cf   ; 5, para el color del borde
	ld (0124dh),a		;21d1   ; guarda el color del borde
espera_que_suelte:		; Espera que suelte
	call mira_el_mando		;21d4   ; un bit por direccion
	and 003h		;21d7   ; A: solo los bits de 3
	jr nz,espera_que_suelte		;21d9   ; no: espera que suelte
	call calla_la_musica		;21db   ; calla la musica
	jp clasificacion		;21de   ; clasificacion

; ----------------------------------------------------------------------
; DATOS espera_en_la_meta_queda: Espera en la meta queda
;   0x21e1..0x21e2  (1 bytes)
DATA_espera_en_la_meta_queda:
	defb 000h	; 21e1

; ======================================================================
; CODIGO 0x21e2..0x224e  (108 bytes)
; ======================================================================


pinta_los_marcadores:		; Pinta los marcadores
	ld a,047h		;21e2
	call pantalla_de_un_color		;21e4   ; borra los puntos y pone el color A
	ld b,080h		;21e7
	ld c,000h		;21e9
	call casilla_a_vram		;21eb   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;21ee
	add a,020h		;21ef   ; A + 0x20
	ld h,a			;21f1
	ex de,hl			;21f2   ; HL pasa a DE, y al reves
	ld hl,02302h		;21f3   ; colores de los marcadores
	ld bc,00120h		;21f6
	call colores_de_un_dibujo		;21f9   ; los del Spectrum, pasados a los del MSX
	ld b,0a0h		;21fc
	ld c,000h		;21fe
	call casilla_a_vram		;2200   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;2203
	add a,020h		;2204   ; A + 0x20
	ld h,a			;2206
	ex de,hl			;2207   ; HL pasa a DE, y al reves
	ld hl,02322h		;2208
	ld bc,00120h		;220b
	call colores_de_un_dibujo		;220e   ; los del Spectrum, pasados a los del MSX
	ld hl,02272h		;2211   ; letrero de tiempo
	ld b,080h		;2214
	ld c,010h		;2216
	ld d,001h		;2218
	ld e,005h		;221a
	call dibujo_de_un_color		;221c   ; B y C, el sitio
	ld hl,0229ah		;221f   ; letrero de mejor tiempo
	ld b,080h		;2222
	ld c,0b8h		;2224
	ld d,001h		;2226
	ld e,007h		;2228
	call dibujo_de_un_color		;222a   ; B y C, el sitio
	ld ix,01efah		;222d
	ld b,088h		;2231
	ld c,010h		;2233
	call escribe_en_grande		;2235   ; cifras de 8 por 16, hasta un 0xFF
	ld hl,022d2h		;2238   ; letrero de velocidad
	ld b,080h		;223b
	ld c,060h		;223d
	ld d,001h		;223f
	ld e,006h		;2241
	call dibujo_de_un_color		;2243   ; B y C, el sitio
	ld ix,0224eh		;2246   ; textos de los marcadores
	call escribe_los_textos		;224a   ; columna, linea y texto, hasta un 0xFF
	ret			;224d   ; fin de pinta_los_marcadores

; ----------------------------------------------------------------------
; DATOS textos_de_los_marcadores: Textos de los marcadores
;   0x224e..0x2272  (36 bytes)
DATA_textos_de_los_marcadores:
	defb 000h,015h,044h,05ch,05dh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh	; 224e  ..D\]^^^^^^^^^^^
	defb 05eh,05eh,05eh,062h,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh	; 225e  ^^^b^^^^^^^^^^^^
	defb 05eh,05fh,0e0h,0ffh	; 226e

; ----------------------------------------------------------------------
; DATOS letrero_de_tiempo: Letrero de tiempo
;   0x2272..0x229a  (40 bytes)
DATA_letrero_de_tiempo:
	defb 000h,000h,000h,000h,000h,07eh,0dfh,0b1h,0beh,03ch,018h,0d8h,03bh,0b3h,066h,018h	; 2272  .....~...<..;.f.
	defb 0deh,035h,0b3h,066h,018h,0d8h,031h,0beh,066h,018h,0dfh,0b1h,0b0h,03ch,000h,000h	; 2282  .5.f..1.f....<..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2292  ........

; ----------------------------------------------------------------------
; DATOS letrero_de_mejor_tiempo: Letrero de mejor tiempo
;   0x229a..0x22d2  (56 bytes)
DATA_letrero_de_mejor_tiempo:
	defb 000h,000h,000h,000h,000h,000h,000h,0dbh,0c6h,0f7h,08fh,06fh,06dh,0efh,0fbh,006h	; 229a  ...........om...
	defb 0b6h,086h,06ch,07dh,0abh,0dbh,086h,0b7h,006h,06eh,06dh,0ebh,0dbh,016h,0b6h,086h	; 22aa  ..l}.....nm.....
	defb 06ch,06dh,08bh,0dbh,0deh,0f6h,086h,06fh,06dh,08fh,000h,000h,000h,000h,000h,000h	; 22ba  lm.....om.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 22ca  ........

; ----------------------------------------------------------------------
; DATOS letrero_de_velocidad: Letrero de velocidad
;   0x22d2..0x2302  (48 bytes)
DATA_letrero_de_velocidad:
	defb 000h,000h,000h,000h,000h,000h,06dh,0ech,038h,0edh,0e3h,09eh,06dh,08ch,06dh,08dh	; 22d2  ......m.8...m.m.
	defb 0b6h,0dbh,06dh,0ech,06dh,08dh,0b7h,0dbh,039h,08ch,06dh,08dh,0b6h,0dbh,011h,0efh	; 22e2  ..m.m...9.m.....
	defb 038h,0edh,0e6h,0deh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22f2  8...............

; ----------------------------------------------------------------------
; DATOS colores_de_los_marcadores: Colores de los marcadores
;   0x2302..0x2377  (117 bytes)
DATA_colores_de_los_marcadores:
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 2302  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 2312  BBBBBBBBBBBBBBBB
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 2322  FFFFFFFFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 2332  FFFFFFFFFFFFFFFF
	defb 03eh,0c9h,032h,038h,000h,0cdh,076h,015h,021h,000h,040h,011h,040h,000h,0cdh,09ch	; 2342  >.28..v.!.@.@...
	defb 017h,006h,040h,077h,023h,010h,0fch,01bh,07ah,0b3h,020h,0f2h,021h,000h,040h,011h	; 2352  ..@w#...z. .!.@.
	defb 000h,000h,001h,000h,010h,0cdh,015h,016h,0c9h,02eh,042h,026h,000h,01eh,00ah,016h	; 2362  ..........B&....
	defb 014h,00eh,006h,006h,003h	; 2372

; ======================================================================
; CODIGO 0x2377..0x23c6  (79 bytes)
; ======================================================================


pinta_un_recuadro:		; Se abre desde el centro; L, el color; B y C, el sitio; D y E, el tamano
	ld a,d			;2377
	sub 002h		;2378   ; A - 2
	add a,a			;237a   ; de casillas a puntos
	add a,a			;237b   ; de casillas a puntos
	add a,a			;237c   ; de casillas a puntos
	ld (02488h),a		;237d   ; guarda el alto en puntos
	srl d		;2380   ; D: entre 2
	dec d			;2382
	ld (02485h),de		;2383   ; guarda el tamanio del recuadro
	ld a,l			;2387
	call color_del_msx		;2388   ; el color del Spectrum que hay en A, traducido
	ld l,a			;238b
	ld (02483h),hl		;238c   ; guarda el color del recuadro
	sla c		;238f   ; C: x 2
	sla c		;2391   ; C: x 2
	sla c		;2393   ; C: x 2
	sla b		;2395   ; B: x 2
	sla b		;2397   ; B: x 2
	sla b		;2399   ; B: x 2
	ld (02489h),bc		;239b   ; guarda el sitio del recuadro
	ld c,e			;239f
	ld b,d			;23a0
	inc b			;23a1
ensancha_el_recuadro:		; Ensancha el recuadro
	push bc			;23a2   ; guarda BC mientras llama a pausa_quitada y pinta_los_dos_bordes
	ld a,(0248ah)		;23a3   ; la fila del recuadro
	ld (023c7h),a		;23a6   ; guarda la columna del recuadro
	ld (023c9h),a		;23a9   ; guarda la columna del recuadro
	ld b,c			;23ac
	call pausa_quitada		;23ad   ; aqui iria una pausa
una_columna_del_recuadro:		; Una columna del recuadro
	push bc			;23b0   ; guarda BC mientras llama a pinta_los_dos_bordes
	call pinta_los_dos_bordes		;23b1   ; pinta los dos bordes
	ld a,(023c7h)		;23b4   ; la columna del recuadro
	add a,008h		;23b7   ; la columna del recuadro + 8
	ld (023c7h),a		;23b9   ; guarda la columna del recuadro
	ld (023c9h),a		;23bc   ; guarda la columna del recuadro
	pop bc			;23bf   ; BC otra vez, como en 0x23B0
	djnz una_columna_del_recuadro		;23c0   ; repite desde 0x23B0, B vueltas: pinta los dos bordes
	pop bc			;23c2   ; BC otra vez, como en 0x23A2
	djnz ensancha_el_recuadro		;23c3   ; repite desde 0x23A2, B vueltas: la fila del recuadro
	ret			;23c5   ; fin de una_columna_del_recuadro

; ----------------------------------------------------------------------
; DATOS cuentas_del_recuadro: Cuentas del recuadro
;   0x23c6..0x23ca  (4 bytes)
DATA_cuentas_del_recuadro:
	defb 000h,000h,000h,000h	; 23c6

; ======================================================================
; CODIGO 0x23ca..0x247a  (176 bytes)
; ======================================================================


pinta_los_dos_bordes:		; Pinta los dos bordes
	ld a,(02489h)		;23ca   ; el sitio del recuadro
	ld (023c6h),a		;23cd   ; guarda la columna del borde de arriba
	ld c,a			;23d0   ; el sitio del recuadro, a C
	ld a,(02488h)		;23d1   ; el alto en puntos
	add a,c			;23d4   ; el alto en puntos + el sitio del recuadro
	ld (023c8h),a		;23d5   ; guarda la columna del borde de abajo
	ld a,(02486h)		;23d8   ; lo que queda por abrir
	ld b,a			;23db   ; lo que queda por abrir, a B
sube_y_baja_el_borde:		; Sube y baja el borde
	push bc			;23dc   ; guarda BC mientras llama a lee_una_casilla y escribe_una_casilla
	ld bc,(023c6h)		;23dd   ; la columna del borde de arriba
	push bc			;23e1   ; guarda BC mientras llama a lee_una_casilla
	ld a,c			;23e2   ; la columna del borde de arriba, byte bajo, a A
	add a,008h		;23e3   ; la columna del borde de arriba, byte bajo + 8
	ld c,a			;23e5   ; la columna del borde de arriba, byte bajo, a C
	call lee_una_casilla		;23e6   ; lee una casilla
	pop bc			;23e9   ; BC otra vez: escribe una casilla
	call escribe_una_casilla		;23ea   ; escribe una casilla
	ld bc,(023c8h)		;23ed   ; la columna del borde de abajo
	push bc			;23f1   ; guarda BC mientras llama a lee_una_casilla
	call lee_una_casilla		;23f2   ; lee una casilla
	pop bc			;23f5   ; BC otra vez: escribe una casilla
	ld a,c			;23f6
	add a,008h		;23f7   ; A + 8
	ld c,a			;23f9
	call escribe_una_casilla		;23fa   ; escribe una casilla
	ld a,(023c6h)		;23fd   ; la columna del borde de arriba
	add a,008h		;2400   ; la columna del borde de arriba + 8
	ld (023c6h),a		;2402   ; guarda la columna del borde de arriba
	ld a,(023c8h)		;2405   ; la columna del borde de abajo
	sub 008h		;2408   ; la columna del borde de abajo - 8
	ld (023c8h),a		;240a   ; guarda la columna del borde de abajo
	pop bc			;240d   ; BC otra vez: la columna del borde de arriba
	djnz sube_y_baja_el_borde		;240e   ; repite desde 0x23DC, B vueltas: la columna del borde de arriba
	ld bc,(023c6h)		;2410   ; la columna del borde de arriba
	call casilla_a_vram		;2414   ; de la linea B y la columna C, en puntos, a HL
	push hl			;2417   ; guarda HL mientras llama a copia_a_vram
	ld a,(02484h)		;2418   ; el dibujo del recuadro
	call copia_a_vram		;241b   ; BC bytes de HL a DE
	pop hl			;241e   ; HL otra vez: el color del recuadro
	ld a,h			;241f
	add a,020h		;2420   ; A + 0x20
	ld h,a			;2422
	ld a,(02483h)		;2423   ; el color del recuadro
	call copia_a_vram		;2426   ; BC bytes de HL a DE
	ld bc,(023c8h)		;2429   ; la columna del borde de abajo
	ld a,c			;242d   ; la columna del borde de abajo, byte bajo, a A
	add a,008h		;242e   ; la columna del borde de abajo, byte bajo + 8
	ld c,a			;2430   ; la columna del borde de abajo, byte bajo, a C
	call casilla_a_vram		;2431   ; de la linea B y la columna C, en puntos, a HL
	push hl			;2434   ; guarda HL mientras llama a copia_a_vram
	ld a,(02484h)		;2435   ; el dibujo del recuadro
	call copia_a_vram		;2438   ; BC bytes de HL a DE
	pop hl			;243b   ; HL otra vez: el color del recuadro
	ld a,h			;243c
	add a,020h		;243d   ; A + 0x20
	ld h,a			;243f
	ld a,(02483h)		;2440   ; el color del recuadro
	call copia_a_vram		;2443   ; BC bytes de HL a DE
	ret			;2446   ; fin de sube_y_baja_el_borde
lee_una_casilla:		; Lee una casilla
	call casilla_a_vram		;2447   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;244a   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;244b   ; guarda DE, que saldra en HL
	ld hl,02493h		;244c   ; la casilla guardada
	ld b,008h		;244f
	call lee_b_bytes		;2451   ; lee b bytes
	pop hl			;2454   ; HL, con lo que habia en DE
	ld a,h			;2455
	add a,020h		;2456   ; A + 0x20
	ld h,a			;2458
	call un_byte_de_la_vram		;2459   ; el de HL
	ld (0249bh),a		;245c   ; guarda el color guardado
	ret			;245f   ; fin de lee_una_casilla
escribe_una_casilla:		; Escribe una casilla
	call casilla_a_vram		;2460   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;2463   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;2464   ; guarda DE, que saldra en HL
	ld hl,02493h		;2465   ; la casilla guardada
	ld b,008h		;2468
	call copia_b_bytes		;246a   ; copia b bytes
	pop hl			;246d   ; HL, con lo que habia en DE
	ld a,h			;246e
	add a,020h		;246f   ; A + 0x20
	ld h,a			;2471
	ld a,(0249bh)		;2472   ; el color guardado
	call copia_a_vram		;2475   ; BC bytes de HL a DE
	ret			;2478   ; fin de escribe_una_casilla
pausa_quitada:		; Aqui iria una pausa: solo vuelve
	ret			;2479   ; aqui habia una pausa

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_247A: Trozo sin usar 247A
;   0x247a..0x2483  (9 bytes)
DATA_trozo_sin_usar_247A:
	defb 0f5h,0dbh,099h,0a7h,0f2h,07bh,024h,0f1h,0c9h	; 247a  .....{$..

; ----------------------------------------------------------------------
; DATOS datos_del_recuadro: Datos del recuadro
;   0x2483..0x2493  (16 bytes)
DATA_datos_del_recuadro:
	defb 007h,0aah,017h,018h,000h,000h,000h,000h,030h,000h,030h,000h,000h,040h,000h,058h	; 2483  ........0.0..@.X

; ----------------------------------------------------------------------
; DATOS casilla_guardada: Casilla guardada
;   0x2493..0x249b  (8 bytes)
DATA_casilla_guardada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2493  ........

; ----------------------------------------------------------------------
; DATOS color_guardado: Color guardado
;   0x249b..0x24a3  (8 bytes)
DATA_color_guardado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 249b  ........

; ----------------------------------------------------------------------
; DATOS sitio_en_el_recorrido: Con su fraccion; va de 0x7C0 a 0
;   0x24a3..0x24a7  (4 bytes)
DATA_sitio_en_el_recorrido:
	defb 000h,0b8h,004h,000h	; 24a3

; ----------------------------------------------------------------------
; DATOS fila_de_la_vista: Fila de la vista
;   0x24a7..0x24a9  (2 bytes)
DATA_fila_de_la_vista:
	defb 010h,000h	; 24a7

; ----------------------------------------------------------------------
; DATOS rincon_de_la_vista: Rincon de la vista
;   0x24a9..0x24ab  (2 bytes)
DATA_rincon_de_la_vista:
	defb 000h,000h	; 24a9

; ----------------------------------------------------------------------
; DATOS rincon_del_fondo: Rincon del fondo
;   0x24ab..0x24b1  (6 bytes)
DATA_rincon_del_fondo:
	defb 000h,000h,000h,000h,080h,000h	; 24ab

; ======================================================================
; CODIGO 0x24b1..0x2532  (129 bytes)
; ======================================================================


monta_la_vista:		; El fondo va a la mitad de velocidad que lo de delante
	ld hl,(024a4h)		;24b1   ; lo que falta para la meta
	sra h		;24b4   ; lo que falta para la meta, byte alto: entre 2, con signo
	rr l		;24b6   ; lo que falta para la meta, byte bajo: a la derecha, con el acarreo
	ld (024abh),hl		;24b8   ; guarda el rincon del fondo
	call monta_lo_de_delante		;24bb   ; monta lo de delante
	call monta_el_fondo		;24be   ; monta el fondo
	ret			;24c1   ; fin de monta_la_vista
monta_lo_de_delante:		; Monta lo de delante
	ld hl,00100h		;24c2
	ld (024afh),hl		;24c5   ; guarda el ancho del mapa
	ld a,0ffh		;24c8   ; 0xFF, para hasta donde llega el mapa
	ld (02546h),a		;24ca   ; guarda hasta donde llega el mapa
	ld hl,0b7a4h		;24cd   ; los puntos de lo de delante
	ld de,0a889h		;24d0   ; los colores de lo de delante
	ld (02532h),hl		;24d3   ; guarda el primer bloque de la vista
	ex de,hl			;24d6   ; HL pasa a DE: los puntos de lo de delante
	ld (02534h),hl		;24d7   ; guarda los colores del primer bloque
	ld hl,(024a4h)		;24da   ; lo que falta para la meta
	ld a,l			;24dd   ; lo que falta para la meta, byte bajo, a A
	and 003h		;24de   ; lo que falta para la meta, byte bajo: solo los bits de 3
	ld l,a			;24e0   ; lo que falta para la meta, byte bajo, a L
	ld a,(024a7h)		;24e1   ; la fila de la vista
	ld h,a			;24e4   ; la fila de la vista, a H
	ld (024a9h),hl		;24e5   ; guarda el rincon de la vista
	push hl			;24e8   ; guarda HL, que saldra en DE
	ex de,hl			;24e9   ; HL pasa a DE: el rincon de la vista
	ld hl,(024a7h)		;24ea   ; la fila de la vista
	res 0,l		;24ed   ; quita el bit 0 de la fila de la vista, byte bajo
	res 1,l		;24ef   ; quita el bit 1 de la fila de la vista, byte bajo
	ld c,l			;24f1   ; la fila de la vista, byte bajo, a C
	ld b,h			;24f2   ; la fila de la vista, byte alto, a B
	add hl,hl			;24f3   ; x 64: la fila de la vista
	add hl,hl			;24f4   ; x 64: la fila de la vista
	add hl,hl			;24f5   ; la fila de la vista x 2, y quedan 3
	add hl,hl			;24f6   ; la fila de la vista x 2, y quedan 2
	add hl,hl			;24f7   ; la fila de la vista x 2, y quedan 1
	add hl,hl			;24f8   ; la fila de la vista x 2, y ya esta
	ld bc,09390h		;24f9
	add hl,bc			;24fc   ; la fila de la vista + que bloque va en cada sitio
	ld (02544h),hl		;24fd   ; guarda la fila del mapa
	push hl			;2500   ; guarda HL: hace falta para otra cosa (lo que falta para la meta)
	exx			;2501   ; cambia al otro juego de registros: lo que falta para la meta
	ld a,(024a4h)		;2502   ; lo que falta para la meta
	srl a		;2505   ; entre 4: lo que falta para la meta
	srl a		;2507   ; entre 4: lo que falta para la meta
	ld b,a			;2509   ; lo que falta para la meta, a B
	ld a,(024a5h)		;250a   ; lo que falta, byte alto
	rrca			;250d   ; los bits bajos, arriba: lo que falta, byte alto
	rrca			;250e   ; los bits bajos, arriba: lo que falta, byte alto
	and 0c0h		;250f   ; lo que falta, byte alto: solo los bits de 0xC0
	or b			;2511   ; lo que falta, byte alto, junto con lo que falta para la meta
	ld b,a			;2512   ; lo que falta, byte alto, a B
	ld c,b			;2513   ; lo que falta, byte alto, a C
	pop hl			;2514   ; HL otra vez, como en 0x2500
	pop de			;2515   ; DE, con lo que habia en HL
	push hl			;2516   ; guarda HL: se saca mas adelante, en otra parte
	exx			;2517   ; vuelve a los de antes
	ex de,hl			;2518   ; HL pasa a DE, y al reves
	ld a,h			;2519
	cpl			;251a
	and 003h		;251b   ; A: solo los bits de 3
	inc a			;251d
	ld c,a			;251e
	ld a,h			;251f
	and 003h		;2520   ; A: solo los bits de 3
	add a,a			;2522   ; 256 bytes por fila de bloques
	add a,a			;2523   ; 256 bytes por fila de bloques
	add a,a			;2524   ; 256 bytes por fila de bloques
	add a,a			;2525   ; 256 bytes por fila de bloques
	add a,a			;2526   ; 256 bytes por fila de bloques
	ld b,a			;2527
	ld de,(02532h)		;2528   ; el primer bloque de la vista
	call columna_cortada		;252c   ; las de los bordes, a trozos
	jp bloques_enteros		;252f   ; bloques enteros

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_vista: Cuentas de la vista
;   0x2532..0x2536  (4 bytes)
DATA_cuentas_de_la_vista:
	defb 000h,000h,000h,000h	; 2532

; ======================================================================
; CODIGO 0x2536..0x2544  (14 bytes)
; ======================================================================


bloques_enteros:		; Bloques enteros
	exx			;2536   ; cambia al otro juego de registros: los colores del primer bloque
	pop hl			;2537   ; saca HL, que se guardo antes de llegar aqui
	exx			;2538   ; vuelve a los de antes: los colores del primer bloque
	ld de,(02534h)		;2539   ; los colores del primer bloque
	ld c,008h		;253d
	ld b,001h		;253f
	jp pinta_bloques_enteros		;2541   ; pinta bloques enteros

; ----------------------------------------------------------------------
; DATOS suelto_2544: Suelto 2544
;   0x2544..0x2547  (3 bytes)
DATA_suelto_2544:
	defb 000h,000h,07fh	; 2544

; ======================================================================
; CODIGO 0x2547..0x25f2  (171 bytes)
; ======================================================================


monta_el_fondo:		; Monta el fondo
	ld hl,00080h		;2547
	ld (024afh),hl		;254a   ; guarda el ancho del mapa
	ld a,07fh		;254d   ; 0x7F, para hasta donde llega el mapa
	ld (02546h),a		;254f   ; guarda hasta donde llega el mapa
	ld hl,0aa24h		;2552   ; los puntos de la vista
	ld de,0a6d9h		;2555   ; los colores de la vista
	ld a,(024abh)		;2558   ; el rincon del fondo
	and 003h		;255b   ; el rincon del fondo: solo los bits de 3
	ld c,a			;255d   ; el rincon del fondo, a C
	ld a,(024a9h)		;255e   ; el rincon de la vista
	sub c			;2561   ; el rincon de la vista - el rincon del fondo
	ld (024adh),a		;2562   ; guarda el corrimiento del fondo
	ld c,a			;2565   ; el rincon de la vista - el rincon del fondo, a C
	ld b,000h		;2566   ; B a cero: solo cuenta C
	bit 7,c		;2568   ; bit 7 del rincon de la vista - el rincon del fondo?
	jr z,fila_del_fondo		;256a   ; no: fila del fondo
	ld b,0ffh		;256c
fila_del_fondo:		; Fila del fondo
	add hl,bc			;256e   ; los puntos de la vista + BC
	ld (02532h),hl		;256f   ; guarda el primer bloque de la vista
	ex de,hl			;2572   ; HL pasa a DE: los puntos de la vista
	add hl,bc			;2573   ; los colores de la vista + BC
	ld (02534h),hl		;2574   ; guarda los colores del primer bloque
	ld hl,(024abh)		;2577   ; el rincon del fondo
	ld a,l			;257a   ; el rincon del fondo, byte bajo, a A
	and 003h		;257b   ; el rincon del fondo, byte bajo: solo los bits de 3
	ld l,a			;257d   ; el rincon del fondo, byte bajo, a L
	ld a,(024a7h)		;257e   ; la fila de la vista
	ld h,a			;2581   ; la fila de la vista, a H
	push hl			;2582   ; guarda HL, que saldra en DE
	ex de,hl			;2583   ; HL pasa a DE, y al reves
	ld hl,(024a7h)		;2584   ; la fila de la vista
	res 0,l		;2587   ; quita el bit 0 de la fila de la vista, byte bajo
	res 1,l		;2589   ; quita el bit 1 de la fila de la vista, byte bajo
	ld c,l			;258b   ; la fila de la vista, byte bajo, a C
	ld b,h			;258c   ; la fila de la vista, byte alto, a B
	add hl,hl			;258d   ; x 32: la fila de la vista
	add hl,hl			;258e   ; x 32: la fila de la vista
	add hl,hl			;258f   ; la fila de la vista x 2, y quedan 2
	add hl,hl			;2590   ; la fila de la vista x 2, y quedan 1
	add hl,hl			;2591   ; la fila de la vista x 2, y ya esta
	ld bc,09210h		;2592
	add hl,bc			;2595   ; la fila de la vista + los edificios
	ld (02544h),hl		;2596   ; guarda la fila del mapa
	push hl			;2599   ; guarda HL: hace falta para otra cosa (el rincon del fondo)
	ld a,(024abh)		;259a   ; el rincon del fondo
	srl a		;259d   ; entre 4: el rincon del fondo
	srl a		;259f   ; entre 4: el rincon del fondo
	exx			;25a1   ; cambia al otro juego de registros: el rincon del fondo, byte alto
	ld b,a			;25a2   ; el rincon del fondo, a B
	ld a,(024ach)		;25a3   ; el rincon del fondo, byte alto
	rrca			;25a6   ; los bits bajos, arriba: el rincon del fondo, byte alto
	rrca			;25a7   ; los bits bajos, arriba: el rincon del fondo, byte alto
	and 0c0h		;25a8   ; el rincon del fondo, byte alto: solo los bits de 0xC0
	or b			;25aa   ; el rincon del fondo, byte alto, junto con el rincon del fondo
	ld b,a			;25ab   ; el rincon del fondo, byte alto, a B
	ld c,b			;25ac   ; el rincon del fondo, byte alto, a C
	pop hl			;25ad   ; HL otra vez, como en 0x2599
	pop de			;25ae   ; DE, con lo que habia en HL
	push hl			;25af   ; guarda HL: se saca mas adelante, en otra parte
	exx			;25b0   ; vuelve a los de antes
	ex de,hl			;25b1   ; HL pasa a DE, y al reves
	ld a,h			;25b2
	cpl			;25b3
	and 003h		;25b4   ; A: solo los bits de 3
	inc a			;25b6
	ld c,a			;25b7
	ld a,h			;25b8
	and 003h		;25b9   ; A: solo los bits de 3
	add a,a			;25bb   ; 128 bytes por fila de bloques
	add a,a			;25bc   ; 128 bytes por fila de bloques
	add a,a			;25bd   ; 128 bytes por fila de bloques
	add a,a			;25be   ; 128 bytes por fila de bloques
	add a,a			;25bf   ; 128 bytes por fila de bloques
	ld b,a			;25c0
	ld de,(02532h)		;25c1   ; el primer bloque de la vista
	call nz,columna_cortada		;25c5   ; las de los bordes, a trozos
	ld iy,025f2h		;25c8   ; trozo de programa al que se salta con IY
	exx			;25cc   ; cambia al otro juego de registros
	push de			;25cd   ; guarda DE, que saldra en HL
	exx			;25ce   ; vuelve a los de antes
	pop hl			;25cf   ; HL, con lo que habia en DE
	ld a,h			;25d0
	and 003h		;25d1   ; A: solo los bits de 3
	ld b,003h		;25d3
	jr z,filas_que_se_ven		;25d5   ; si: filas que se ven
	dec b			;25d7
filas_que_se_ven:		; Filas que se ven
	ld a,l			;25d8
	and 003h		;25d9   ; A: solo los bits de 3
	ld c,007h		;25db
	jr z,columnas_que_se_ven		;25dd   ; si: columnas que se ven
	inc c			;25df
columnas_que_se_ven:		; Columnas que se ven
	push bc			;25e0   ; guarda BC: se saca mas adelante, en otra parte
	exx			;25e1   ; cambia al otro juego de registros
	ld c,b			;25e2
	push hl			;25e3   ; guarda HL: se saca mas adelante, en otra parte
	exx			;25e4   ; vuelve a los de antes: HL, sus puntos
	push de			;25e5   ; guarda DE: se saca mas adelante, en otra parte
	ld b,c			;25e6
	push bc			;25e7   ; guarda BC: se saca mas adelante, en otra parte
	call busca_un_bloque		;25e8   ; HL, sus puntos
	ld bc,00024h		;25eb
	ld a,004h		;25ee
	jp (ix)		;25f0

; ----------------------------------------------------------------------
; DATOS vuelta_de_las_filas: Trozo de programa al que se salta con IY
;   0x25f2..0x261b  (41 bytes)
DATA_vuelta_de_las_filas:
	defb 0d9h,00ch,0d9h,0c1h,010h,0efh,0e1h,001h,080h,004h,009h,0ebh,0d9h,0e1h,0c5h,0edh	; 25f2  ................
	defb 04bh,0afh,024h,009h,0c1h,0d9h,0c1h,010h,0d5h,0d9h,00eh,000h,07ah,0d9h,0e6h,003h	; 2602  K.$.........z...
	defb 04fh,006h,000h,0c4h,01bh,026h,0c3h,085h,027h	; 2612  O....&..'

; ======================================================================
; CODIGO 0x261b..0x262d  (18 bytes)
; ======================================================================


columna_cortada:		; Las de los bordes, a trozos
	exx			;261b   ; cambia al otro juego de registros: trozo de programa al que se salta con IY
	ld c,b			;261c
	exx			;261d   ; vuelve a los de antes: trozo de programa al que se salta con IY
	ld iy,0262dh		;261e   ; trozo de programa al que se salta con IY
	push de			;2622   ; guarda DE: se saca mas adelante, en otra parte
	ld a,008h		;2623
	push af			;2625   ; guarda A y banderas: se saca mas adelante, en otra parte
	push bc			;2626   ; guarda BC: se saca mas adelante, en otra parte
	call busca_un_bloque		;2627   ; HL, sus puntos
	ld a,c			;262a
	jp (ix)		;262b

; ----------------------------------------------------------------------
; DATOS vuelta_de_la_columna: Trozo de programa al que se salta con IY
;   0x262d..0x2651  (36 bytes)
DATA_vuelta_de_la_columna:
	defb 0d9h,00ch,0d9h,0c1h,0f1h,03dh,0c2h,025h,026h,0d1h,079h,087h,087h,04fh,087h,087h	; 262d  .....=.%&.y..O..
	defb 087h,081h,06fh,026h,000h,029h,029h,029h,019h,0ebh,0d9h,0c5h,0edh,04bh,0afh,024h	; 263d  ..o&.))).....K.$
	defb 009h,0c1h,0d9h,0c9h	; 264d

; ----------------------------------------------------------------------
; DATOS pinta_un_bloque_a_trozos: Trozo de programa al que se salta con IX
;   0x2651..0x26cb  (122 bytes)
DATA_pinta_un_bloque_a_trozos:
	defb 0d5h,008h,07dh,080h,06fh,07ch,0ceh,000h,067h,008h,001h,020h,000h,008h,079h,0edh	; 2651  ..}.o|..g.. ..y.
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh	; 2661  .......O........
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 2671  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh	; 2681  ...........O....
	defb 0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh	; 2691  .......O........
	defb 0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh	; 26a1  ...O...........O
	defb 0ebh,009h,0ebh,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,04fh,0ebh,009h,0ebh,008h	; 26b1  ...........O....
	defb 03dh,020h,09ah,0d1h,013h,013h,013h,013h,0fdh,0e9h	; 26c1  = ........

; ----------------------------------------------------------------------
; DATOS pinta_un_bloque_del_reves: Trozo de programa al que se salta con IX
;   0x26cb..0x274d  (130 bytes)
DATA_pinta_un_bloque_del_reves:
	defb 0c5h,001h,0efh,0ffh,009h,0c1h,013h,013h,013h,0d5h,008h,07dh,0a7h,098h,06fh,07ch	; 26cb  ...........}..o|
	defb 0deh,000h,067h,008h,001h,028h,000h,008h,079h,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh	; 26db  ..g..(..y.......
	defb 0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h	; 26eb  .O...........O..
	defb 0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh	; 26fb  .........O......
	defb 0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh	; 270b  .....O..........
	defb 0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h	; 271b  .O...........O..
	defb 0ebh,0edh,0a8h,0edh,0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,0edh,0a8h,0edh	; 272b  .........O......
	defb 0a8h,0edh,0a8h,0edh,0a8h,04fh,0ebh,009h,0ebh,008h,03dh,0c2h,0e2h,026h,0d1h,013h	; 273b  .....O....=..&..
	defb 0fdh,0e9h	; 274b

; ======================================================================
; CODIGO 0x274d..0x2785  (56 bytes)
; ======================================================================


busca_un_bloque:		; HL, sus puntos; IX, como se pinta
	push bc			;274d   ; guarda BC: hace falta para otra cosa
	exx			;274e   ; cambia al otro juego de registros
	push hl			;274f   ; guarda HL: hace falta para otra cosa (hasta donde llega el mapa)
	ld a,c			;2750
	exx			;2751   ; vuelve a los de antes: hasta donde llega el mapa
	ld b,a			;2752
	ld a,(02546h)		;2753   ; hasta donde llega el mapa
	and b			;2756   ; hasta donde llega el mapa, solo lo comun con B
	pop hl			;2757   ; HL otra vez, como en 0x274F
	add a,l			;2758   ; HL + A, sin tocar otros registros
	ld l,a			;2759   ; L, ya sumado
	adc a,h			;275a   ; el acarreo pasa a H
	sub l			;275b   ; sin contar L dos veces
	ld h,a			;275c   ; H, ya sumado: HL listo
	ld b,(hl)			;275d
	ld a,b			;275e
	and 07fh		;275f   ; A: solo los bits de 0x7F
	bit 7,b		;2761   ; bit 7 de B?
	ld ix,02651h		;2763   ; trozo de programa al que se salta con IX
	jr z,bloque_del_derecho		;2767   ; si: bloque del derecho
	inc a			;2769
	ld ix,026cbh		;276a   ; trozo de programa al que se salta con IX
bloque_del_derecho:		; Bloque del derecho
	ld c,000h		;276e
	ld l,a			;2770
	srl a		;2771   ; A: entre 2
	rr c		;2773   ; C: a la derecha, con el acarreo
	ld b,a			;2775
	ld a,l			;2776
	add a,a			;2777   ; dieciseis bytes de colores por bloque
	ld l,a			;2778
	ld h,000h		;2779   ; H a cero, para multiplicar solo L
	add hl,hl			;277b   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;277c   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;277d   ; x 8: dieciseis bytes de colores por bloque
	add hl,bc			;277e   ; HL + BC
	ld bc,04028h		;277f   ; 16424: para sumarlo
	add hl,bc			;2782   ; HL + 16424: para sumarlo
	pop bc			;2783   ; BC otra vez, como en 0x274D
	ret			;2784   ; fin de bloque_del_derecho

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_2785: Trozo sin usar 2785
;   0x2785..0x2790  (11 bytes)
DATA_trozo_sin_usar_2785:
	defb 0d9h,0e1h,0d9h,0edh,05bh,034h,025h,00eh,008h,006h,003h	; 2785  ....[4%....

; ======================================================================
; CODIGO 0x2790..0x289d  (269 bytes)
; ======================================================================


pinta_bloques_enteros:		; Pinta bloques enteros
	push bc			;2790   ; guarda BC: se saca mas adelante, en otra parte
	exx			;2791   ; cambia al otro juego de registros
	ld c,b			;2792
	push hl			;2793   ; guarda HL: se saca mas adelante, en otra parte
	exx			;2794   ; vuelve a los de antes
	push de			;2795   ; guarda DE: se saca mas adelante, en otra parte
	ld b,c			;2796
un_bloque:		; Un bloque
	push bc			;2797   ; guarda BC: se saca mas adelante, en otra parte
	exx			;2798   ; cambia al otro juego de registros
	ld a,c			;2799
	push hl			;279a   ; guarda HL: hace falta para otra cosa (hasta donde llega el mapa)
	exx			;279b   ; vuelve a los de antes: hasta donde llega el mapa
	ld b,a			;279c
	ld a,(02546h)		;279d   ; hasta donde llega el mapa
	and b			;27a0   ; hasta donde llega el mapa, solo lo comun con B
	pop hl			;27a1   ; HL otra vez, como en 0x279A
	add a,l			;27a2   ; HL + A, sin tocar otros registros
	ld l,a			;27a3   ; L, ya sumado
	adc a,h			;27a4   ; el acarreo pasa a H
	sub l			;27a5   ; sin contar L dos veces
	ld h,a			;27a6   ; H, ya sumado: HL listo
	ld b,(hl)			;27a7
	ld a,b			;27a8
	ex af,af'			;27a9   ; guarda A en el otro juego
	ld a,b			;27aa
	and 07fh		;27ab   ; A: solo los bits de 0x7F
	ld c,000h		;27ad
	ld l,a			;27af
	srl a		;27b0   ; A: entre 2
	rr c		;27b2   ; C: a la derecha, con el acarreo
	ld b,a			;27b4
	ld a,l			;27b5
	add a,a			;27b6   ; dieciseis bytes de colores por bloque
	ld l,a			;27b7
	ld h,000h		;27b8   ; H a cero, para multiplicar solo L
	add hl,hl			;27ba   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;27bb   ; x 8: dieciseis bytes de colores por bloque
	add hl,hl			;27bc   ; x 8: dieciseis bytes de colores por bloque
	add hl,bc			;27bd   ; HL + BC
	ex af,af'			;27be   ; recupera el A guardado
	bit 7,a		;27bf   ; bit 7 de A?
	jr z,un_bloque_del_derecho		;27c1   ; no: un bloque del derecho
	ld bc,040b7h		;27c3   ; 16567: para sumarlo
	add hl,bc			;27c6   ; HL + 16567: para sumarlo
	inc de			;27c7   ; DE al byte siguiente, para la proxima
	inc de			;27c8   ; DE al byte siguiente, para la proxima
	inc de			;27c9   ; DE al byte siguiente, para la proxima
	push de			;27ca   ; guarda DE: hace falta para otra cosa
	ld bc,00028h		;27cb
	ld a,c			;27ce
	ldd		;27cf
	ldd		;27d1
	ldd		;27d3
	ldd		;27d5
	ld c,a			;27d7
	ex de,hl			;27d8   ; HL pasa a DE, y al reves
	add hl,bc			;27d9   ; HL + BC
	ex de,hl			;27da   ; HL pasa a DE, y al reves
	ldd		;27db
	ldd		;27dd
	ldd		;27df
	ldd		;27e1
	ld c,a			;27e3
	ex de,hl			;27e4   ; HL pasa a DE, y al reves
	add hl,bc			;27e5   ; HL + BC
	ex de,hl			;27e6   ; HL pasa a DE, y al reves
	ldd		;27e7
	ldd		;27e9
	ldd		;27eb
	ldd		;27ed
	ld c,a			;27ef
	ex de,hl			;27f0   ; HL pasa a DE, y al reves
	add hl,bc			;27f1   ; HL + BC
	ex de,hl			;27f2   ; HL pasa a DE, y al reves
	ldd		;27f3
	ldd		;27f5
	ldd		;27f7
	ldd		;27f9
	ld c,a			;27fb
	ex de,hl			;27fc   ; HL pasa a DE, y al reves
	add hl,bc			;27fd   ; HL + BC
	ex de,hl			;27fe   ; HL pasa a DE, y al reves
	pop de			;27ff   ; DE otra vez, como en 0x27CA
	inc de			;2800   ; DE al byte siguiente, para la proxima
	jr bloque_siguiente		;2801   ; bloque siguiente
un_bloque_del_derecho:		; Un bloque del derecho
	ld bc,040a8h		;2803   ; 16552: para sumarlo
	add hl,bc			;2806   ; HL + 16552: para sumarlo
	push de			;2807   ; guarda DE: hace falta para otra cosa
	ld bc,00020h		;2808
	ld a,c			;280b
	ldi		;280c   ; copia un byte de 16552: para sumarlo
	ldi		;280e   ; copia un byte de 16552: para sumarlo
	ldi		;2810   ; copia un byte de 16552: para sumarlo
	ldi		;2812   ; copia un byte de 16552: para sumarlo
	ld c,a			;2814
	ex de,hl			;2815   ; HL pasa a DE, y al reves
	add hl,bc			;2816   ; HL + BC
	ex de,hl			;2817   ; HL pasa a DE, y al reves
	ldi		;2818   ; copia un byte de 16552: para sumarlo
	ldi		;281a   ; copia un byte de 16552: para sumarlo
	ldi		;281c   ; copia un byte de 16552: para sumarlo
	ldi		;281e   ; copia un byte de 16552: para sumarlo
	ld c,a			;2820
	ex de,hl			;2821   ; HL pasa a DE, y al reves
	add hl,bc			;2822   ; HL + BC
	ex de,hl			;2823   ; HL pasa a DE, y al reves
	ldi		;2824   ; copia un byte de 16552: para sumarlo
	ldi		;2826   ; copia un byte de 16552: para sumarlo
	ldi		;2828   ; copia un byte de 16552: para sumarlo
	ldi		;282a   ; copia un byte de 16552: para sumarlo
	ld c,a			;282c
	ex de,hl			;282d   ; HL pasa a DE, y al reves
	add hl,bc			;282e   ; HL + BC
	ex de,hl			;282f   ; HL pasa a DE, y al reves
	ldi		;2830   ; copia un byte de 16552: para sumarlo
	ldi		;2832   ; copia un byte de 16552: para sumarlo
	ldi		;2834   ; copia un byte de 16552: para sumarlo
	ldi		;2836   ; copia un byte de 16552: para sumarlo
	ld c,a			;2838
	ex de,hl			;2839   ; HL pasa a DE, y al reves
	add hl,bc			;283a   ; HL + BC
	ex de,hl			;283b   ; HL pasa a DE, y al reves
	pop de			;283c   ; DE otra vez, como en 0x2807
	inc de			;283d   ; DE al byte siguiente, para la proxima
	inc de			;283e   ; DE al byte siguiente, para la proxima
	inc de			;283f   ; DE al byte siguiente, para la proxima
	inc de			;2840   ; DE al byte siguiente, para la proxima
bloque_siguiente:		; Bloque siguiente
	exx			;2841   ; cambia al otro juego de registros
	inc c			;2842
	exx			;2843   ; vuelve a los de antes
	pop bc			;2844   ; saca BC, que se guardo antes de llegar aqui
	dec b			;2845
	jp nz,un_bloque		;2846   ; no: un bloque
	pop hl			;2849   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00090h		;284a   ; 144: para sumarlo
	add hl,bc			;284d   ; HL + 144: para sumarlo
	ex de,hl			;284e   ; HL pasa a DE, y al reves
	exx			;284f   ; cambia al otro juego de registros: el ancho del mapa
	pop hl			;2850   ; saca HL, que se guardo antes de llegar aqui
	push bc			;2851   ; guarda BC: hace falta para otra cosa (el ancho del mapa)
	ld bc,(024afh)		;2852   ; el ancho del mapa
	add hl,bc			;2856   ; HL + el ancho del mapa
	pop bc			;2857   ; BC otra vez, como en 0x2851
	exx			;2858   ; vuelve a los de antes
	pop bc			;2859   ; saca BC, que se guardo antes de llegar aqui
	dec b			;285a
	jp nz,pinta_bloques_enteros		;285b   ; no: pinta bloques enteros
	ret			;285e   ; fin de bloque_siguiente
direcciones_de_las_lineas:		; Direcciones de las lineas
	ld hl,0a595h		;285f   ; se rellenan al empezar
	ld de,04002h		;2862   ; puntos y colores
	ld b,018h		;2865   ; 24 vueltas
una_direccion:		; Una direccion
	ld (hl),e			;2867
	inc hl			;2868   ; HL al byte siguiente de se rellenan al empezar
	ld (hl),d			;2869
	inc hl			;286a   ; HL al byte siguiente de se rellenan al empezar
	inc d			;286b
	ld a,d			;286c
	and 007h		;286d   ; A: solo los bits de 7
	jr nz,una_direccion		;286f   ; no: una direccion
	ld (hl),e			;2871
	inc hl			;2872   ; HL al byte siguiente de se rellenan al empezar
	ld a,d			;2873
	dec a			;2874
	and 018h		;2875   ; A: solo los bits de 0x18
	rrca			;2877   ; A: gira a la derecha
	rrca			;2878   ; A: gira a la derecha
	rrca			;2879   ; A: gira a la derecha
	or 058h		;287a   ; A, con los bits de 0x58 puestos
	ld (hl),a			;287c   ; lo guarda en se rellenan al empezar
	inc hl			;287d   ; HL al byte siguiente de se rellenan al empezar
	ld a,e			;287e
	add a,020h		;287f   ; A + 0x20
	ld e,a			;2881
	jr c,tercio_siguiente		;2882   ; si: tercio siguiente
	ld a,d			;2884
	sub 008h		;2885   ; A - 8
	ld d,a			;2887
tercio_siguiente:		; Tercio siguiente
	djnz una_direccion		;2888   ; repite desde 0x2867, 24 vueltas
	ret			;288a   ; fin de tercio_siguiente
pinta_y_ensenia:		; Las figuras, y espera a que la interrupcion lo suba
	call pinta_al_publico		;288b   ; pinta al publico
	call pinta_las_figuras		;288e   ; las que se han ido apuntando
	ld a,001h		;2891   ; 1, para si la vista esta lista
	ld (0289dh),a		;2893   ; guarda si la vista esta lista
espera_a_que_se_vea:		; Espera a que se vea
	ld a,(0289dh)		;2896   ; si la vista esta lista
	and a			;2899   ; es cero? (si la vista esta lista)
	jr nz,espera_a_que_se_vea		;289a   ; no: espera a que se vea
	ret			;289c   ; fin de espera_a_que_se_vea

; ----------------------------------------------------------------------
; DATOS vista_lista: Vista lista
;   0x289d..0x289e  (1 bytes)
DATA_vista_lista:
	defb 000h	; 289d

; ======================================================================
; CODIGO 0x289e..0x2a0a  (364 bytes)
; ======================================================================


sube_la_vista:		; Puntos, y los colores que hayan cambiado
	ld hl,(024a9h)		;289e   ; el rincon de la vista
	ld a,l			;28a1   ; el rincon de la vista, byte bajo, a A
	and 003h		;28a2   ; el rincon de la vista, byte bajo: solo los bits de 3
	ld b,a			;28a4   ; el rincon de la vista, byte bajo, a B
	ld a,h			;28a5   ; el rincon de la vista, byte alto, a A
	and 003h		;28a6   ; el rincon de la vista, byte alto: solo los bits de 3
	add a,a			;28a8   ; el rincon de la vista, byte alto + el rincon de la vista, byte alto
	add a,a			;28a9   ; el rincon de la vista + el rincon de la + el rincon de la vista + el rincon de la
	ld c,a			;28aa   ; el rincon de la vista + el + el rincon de la, a C
	add a,a			;28ab   ; el rincon de la vista + el + el rincon + el rincon de la vista + el + el rincon
	add a,a			;28ac   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,a			;28ad   ; el rincon de la vista + el + + el + el rincon de la vista + el + + el
	add a,c			;28ae   ; el rincon de la vista + el + + el + el rincon de la vista + el + el rincon
	add a,b			;28af   ; el rincon de la vista + el + + el + el rincon de la vista, byte bajo
	exx			;28b0   ; cambia al otro juego de registros: los colores de la vista
	ld hl,0a6d9h		;28b1   ; los colores de la vista
	add a,l			;28b4   ; el rincon de la vista + el + + el + los colores de la vista, byte bajo
	ld l,a			;28b5   ; el rincon de la vista + el + + los colores de la, a L
	ld a,h			;28b6
	adc a,000h		;28b7   ; A + 0, con el acarreo
	ld h,a			;28b9
	ld bc,001c0h		;28ba
	exx			;28bd   ; vuelve a los de antes: los puntos de la vista
	ld a,b			;28be
	ld hl,0aa24h		;28bf   ; los puntos de la vista
	add a,l			;28c2   ; A + los puntos de la vista, byte bajo
	ld l,a			;28c3
	exx			;28c4   ; cambia al otro juego de registros
	exx			;28c5   ; vuelve a los de antes
	push hl			;28c6   ; guarda HL mientras llama a una_columna_de_casillas y toca_si_no_se_ha_quitado
	exx			;28c7   ; cambia al otro juego de registros
	push hl			;28c8   ; guarda HL mientras llama a una_columna_de_casillas y toca_si_no_se_ha_quitado
	ld de,02080h		;28c9
	exx			;28cc   ; vuelve a los de antes: una columna de casillas
	ld b,01ch		;28cd
	ld de,00080h		;28cf
	call una_columna_de_casillas		;28d2   ; una columna de casillas
	call toca_si_no_se_ha_quitado		;28d5   ; toca si no se ha quitado
	exx			;28d8   ; cambia al otro juego de registros
	pop hl			;28d9   ; HL otra vez, como en 0x28C8
	ld de,00120h		;28da   ; 288: para sumarlo
	add hl,de			;28dd   ; HL + 288: para sumarlo
	ld de,02880h		;28de   ; 10368: para sumarlo
	exx			;28e1   ; vuelve a los de antes
	ld b,01ch		;28e2
	pop hl			;28e4   ; HL otra vez: una columna de casillas
	ld de,00900h		;28e5   ; 2304: para sumarlo
	add hl,de			;28e8   ; HL + 2304: para sumarlo
	ld de,00880h		;28e9
	call una_columna_de_casillas		;28ec   ; una columna de casillas
	call toca_si_no_se_ha_quitado		;28ef   ; toca si no se ha quitado
	ret			;28f2   ; fin de sube_la_vista
una_columna_de_casillas:		; Una columna de casillas
	push bc			;28f3   ; guarda BC: se saca mas adelante, en otra parte
	push de			;28f4   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;28f5   ; guarda HL: se saca mas adelante, en otra parte
	ex de,hl			;28f6   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;28f7   ; HL, la direccion de la VRAM
	ex de,hl			;28fa   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00024h		;28fb   ; 36: para sumarlo
	ld a,008h		;28fe
ocho_lineas:		; Ocho lineas
	ex af,af'			;2900   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;2901   ; lee el byte que toca: a la VRAM
	out (098h),a		;2902   ; a la VRAM
	add hl,bc			;2904   ; HL + BC
	ld a,(hl)			;2905   ; lee el byte que toca: a la VRAM
	out (098h),a		;2906   ; a la VRAM
	add hl,bc			;2908   ; HL + BC
	ld a,(hl)			;2909   ; lee el byte que toca: a la VRAM
	out (098h),a		;290a   ; a la VRAM
	add hl,bc			;290c   ; HL + BC
	ld a,(hl)			;290d   ; lee el byte que toca: a la VRAM
	out (098h),a		;290e   ; a la VRAM
	add hl,bc			;2910   ; HL + BC
	ld a,(hl)			;2911   ; lee el byte que toca: a la VRAM
	out (098h),a		;2912   ; a la VRAM
	add hl,bc			;2914   ; HL + BC
	ld a,(hl)			;2915   ; lee el byte que toca: a la VRAM
	out (098h),a		;2916   ; a la VRAM
	add hl,bc			;2918   ; HL + BC
	ld a,(hl)			;2919   ; lee el byte que toca: a la VRAM
	out (098h),a		;291a   ; a la VRAM
	add hl,bc			;291c   ; HL + BC
	ld a,(hl)			;291d   ; lee el byte que toca: a la VRAM
	out (098h),a		;291e   ; a la VRAM
	add hl,bc			;2920   ; HL + BC
	ex af,af'			;2921   ; recupera el A guardado
	dec a			;2922
	jp nz,ocho_lineas		;2923   ; no: ocho lineas
	exx			;2926   ; cambia al otro juego de registros
	push de			;2927   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;2928   ; guarda HL: se saca mas adelante, en otra parte
	ld a,008h		;2929
	jp mira_si_cambia_el_color		;292b   ; mira si cambia el color
cambia_el_color:		; Cambia el color
	ex de,hl			;292e   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;292f   ; HL, la direccion de la VRAM
	ex de,hl			;2932   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;2933   ; guarda A en el otro juego
	ld d,017h		;2934
	ld bc,00024h		;2936   ; 36: para sumarlo
una_linea_de_color:		; Una linea de color
	ex af,af'			;2939   ; guarda A en el otro juego
	ld e,(hl)			;293a
	add hl,bc			;293b   ; HL + BC
	ld a,(de)			;293c   ; lee el byte que toca
	ex (sp),hl			;293d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;293e   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;293f   ; a la VRAM
	nop			;2941
	nop			;2942
	nop			;2943
	out (098h),a		;2944   ; a la VRAM
	nop			;2946
	nop			;2947
	nop			;2948
	out (098h),a		;2949   ; a la VRAM
	nop			;294b
	nop			;294c
	nop			;294d
	out (098h),a		;294e   ; a la VRAM
	nop			;2950
	nop			;2951
	nop			;2952
	out (098h),a		;2953   ; a la VRAM
	nop			;2955
	nop			;2956
	nop			;2957
	out (098h),a		;2958   ; a la VRAM
	nop			;295a
	nop			;295b
	nop			;295c
	out (098h),a		;295d   ; a la VRAM
	nop			;295f
	nop			;2960
	nop			;2961
	out (098h),a		;2962   ; a la VRAM
	nop			;2964
	nop			;2965
	nop			;2966
	ex af,af'			;2967   ; recupera el A guardado
	dec a			;2968
	jp nz,una_linea_de_color		;2969   ; no: una linea de color
casilla_de_la_derecha:		; Casilla de la derecha
	pop de			;296c   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;296d   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;296e   ; 64: para sumarlo
	add hl,bc			;2971   ; HL + 64: para sumarlo
	ex de,hl			;2972   ; HL pasa a DE, y al reves
	inc hl			;2973   ; HL al byte siguiente, para la proxima
	exx			;2974   ; cambia al otro juego de registros
	pop de			;2975   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;2976   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;2977   ; 64: para sumarlo
	add hl,bc			;297a   ; HL + 64: para sumarlo
	ex de,hl			;297b   ; HL pasa a DE, y al reves
	inc hl			;297c   ; HL al byte siguiente, para la proxima
	pop bc			;297d   ; saca BC, que se guardo antes de llegar aqui
	dec b			;297e
	jp nz,una_columna_de_casillas		;297f   ; no: una columna de casillas
	ret			;2982   ; fin de casilla_de_la_derecha
mira_si_cambia_el_color:		; Mira si cambia el color
	ld b,000h		;2983
mira_el_color_de_una_linea:		; Mira el color de una linea
	ex af,af'			;2985   ; guarda A en el otro juego: al VDP
	push hl			;2986   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;2987   ; la direccion de la VRAM, byte bajo
	out (099h),a		;2988   ; al VDP
	ld a,d			;298a   ; la direccion de la VRAM, byte alto
	out (099h),a		;298b   ; al VDP
	ld l,(hl)			;298d
	ld h,000h		;298e
	in a,(098h)		;2990   ; a la VRAM
	cp (hl)			;2992
	jp nz,color_distinto		;2993   ; no: color distinto
	ex de,hl			;2996   ; HL pasa a DE, y al reves
	ld c,008h		;2997
	add hl,bc			;2999   ; HL + BC
	ex de,hl			;299a   ; HL pasa a DE, y al reves
	pop hl			;299b   ; HL otra vez, como en 0x2986
	ld c,024h		;299c
	add hl,bc			;299e   ; HL + BC
	ex af,af'			;299f   ; recupera el A guardado
	dec a			;29a0
	jp nz,mira_el_color_de_una_linea		;29a1   ; no: mira el color de una linea
	jp casilla_de_la_derecha		;29a4   ; casilla de la derecha
color_distinto:		; Color distinto
	pop hl			;29a7   ; saca HL, que se guardo antes de llegar aqui
	jp cambia_el_color		;29a8   ; cambia el color
apunta_un_corredor:		; Apunta un corredor
	ld hl,02a0fh		;29ab   ; cuantas figuras hay apuntadas
	ld a,(hl)			;29ae   ; lee cuantas figuras hay apuntadas
	inc (hl)			;29af   ; cuantas figuras hay apuntadas + 1
	add a,a			;29b0   ; x 4: cuantas figuras hay apuntadas
	add a,a			;29b1   ; x 4: cuantas figuras hay apuntadas
	ld hl,02a10h		;29b2   ; si cada ficha esta elegida
	add a,l			;29b5   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;29b6   ; L, ya sumado
	adc a,h			;29b7   ; el acarreo pasa a H
	sub l			;29b8   ; sin contar L dos veces
	ld h,a			;29b9   ; H, ya sumado: HL listo
	push hl			;29ba   ; guarda HL: hace falta para otra cosa
	push de			;29bb   ; guarda DE: hace falta para otra cosa
	ld l,b			;29bc
	sla l		;29bd   ; x 4: H, ya sumado: HL listo
	sla l		;29bf   ; x 4: H, ya sumado: HL listo
	ld h,000h		;29c1
	ld de,01e6fh		;29c3   ; 7791: para sumarlo
	add hl,de			;29c6   ; HL + 7791: para sumarlo
	ld c,(hl)			;29c7   ; C, de 7791: para sumarlo
	pop de			;29c8   ; DE otra vez, como en 0x29BB
	ld l,c			;29c9   ; 7791: para sumarlo, a L
	sla l		;29ca   ; 7791: para sumarlo: x 2
	sla l		;29cc   ; 7791: para sumarlo: x 2
	sla l		;29ce   ; 7791: para sumarlo: x 2
	ld a,d			;29d0
	sub l			;29d1   ; A - 7791: para sumarlo
	ld d,a			;29d2
	pop hl			;29d3   ; HL otra vez, como en 0x29BA
	ld (hl),b			;29d4
	inc hl			;29d5   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;29d6
	inc hl			;29d7   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;29d8
	inc hl			;29d9   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;29da   ; guarda 7791: para sumarlo
	ret			;29db   ; fin de apunta_un_corredor
pinta_las_figuras:		; Las que se han ido apuntando
	ld hl,02a0fh		;29dc   ; cuantas figuras hay apuntadas
	ld a,(hl)			;29df   ; lee cuantas figuras hay apuntadas
	and a			;29e0   ; mira si A es cero
	ret z			;29e1   ; sale de pinta_las_figuras si es cero
	ld (hl),000h		;29e2   ; 0, en cuantas figuras hay apuntadas
	ld hl,02a10h		;29e4   ; si cada ficha esta elegida
una_figura:		; Una figura
	push af			;29e7   ; guarda A y banderas mientras llama a busca_la_figura
	ld a,004h		;29e8   ; 4, para el margen de la figura
	ld (02a0ah),a		;29ea   ; guarda el margen de la figura
	ld b,(hl)			;29ed
	inc hl			;29ee   ; HL al byte siguiente de si cada ficha esta elegida
	ld e,(hl)			;29ef
	inc hl			;29f0   ; HL al byte siguiente de si cada ficha esta elegida
	ld c,(hl)			;29f1
	inc hl			;29f2   ; HL al byte siguiente de si cada ficha esta elegida
	ld a,(hl)			;29f3   ; lee si cada ficha esta elegida
	ld (02a0ch),a		;29f4   ; guarda el margen de la izquierda
	inc hl			;29f7   ; HL al byte siguiente de si cada ficha esta elegida
	ld a,c			;29f8
	cp 068h		;29f9   ; 0x68?
	jr nc,otra_figura		;29fb   ; no: otra figura
	ld d,a			;29fd
	ld a,e			;29fe
	ld c,b			;29ff
	push hl			;2a00   ; guarda HL mientras llama a busca_la_figura
	call busca_la_figura		;2a01   ; busca la figura
	pop hl			;2a04   ; HL otra vez, como en 0x2A00
otra_figura:		; Otra figura
	pop af			;2a05   ; A y banderas otra vez, como en 0x29E7
	dec a			;2a06
	jr nz,una_figura		;2a07   ; no: una figura
	ret			;2a09   ; fin de otra_figura

; ----------------------------------------------------------------------
; DATOS margen_de_la_figura: Margen de la figura
;   0x2a0a..0x2a0f  (5 bytes)
DATA_margen_de_la_figura:
	defb 004h,000h,005h,000h,0c9h	; 2a0a

; ----------------------------------------------------------------------
; DATOS figuras_apuntadas: Cuantas, y cuatro bytes por cada una
;   0x2a0f..0x2a60  (81 bytes)
DATA_figuras_apuntadas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a4f  ................
	defb 000h	; 2a5f

; ======================================================================
; CODIGO 0x2a60..0x2ab7  (87 bytes)
; ======================================================================


busca_la_figura:		; Busca la figura
	ld a,b			;2a60
	ld b,d			;2a61
	ld c,e			;2a62
	ld l,a			;2a63
	sla l		;2a64   ; L: x 2
	sla l		;2a66   ; L: x 2
	ld h,000h		;2a68
	ld de,01e6dh		;2a6a   ; donde esta cada una y cuantas filas tiene
	add hl,de			;2a6d   ; HL + donde esta cada una y cuantas filas
	ld e,(hl)			;2a6e   ; E, byte bajo de la direccion leida
	inc hl			;2a6f   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2a70   ; D, byte alto: el margen de la izquierda
	inc hl			;2a71   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2a72   ; lee el byte que toca
	ex de,hl			;2a73   ; HL pasa a DE, y al reves
	ld a,(02a0ch)		;2a74   ; el margen de la izquierda
pinta_una_figura:		; Pinta una figura
	add a,a			;2a77   ; ocho filas de puntos por casilla
	add a,a			;2a78   ; ocho filas de puntos por casilla
	add a,a			;2a79   ; ocho filas de puntos por casilla
	ld (02ab7h),a		;2a7a   ; guarda las filas de la figura
	ex de,hl			;2a7d   ; HL pasa a DE: las filas de la figura
	call sitio_en_la_vista		;2a7e   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	and a			;2a81   ; quita el acarreo antes de restar
	ld bc,(02a0ah)		;2a82   ; el margen de la figura
	sbc hl,bc		;2a86   ; HL - el margen de la figura
	ex de,hl			;2a88   ; HL pasa a DE: el margen de la figura
	ld a,(02ab7h)		;2a89   ; las filas de la figura
	ld b,a			;2a8c   ; las filas de la figura, a B
linea_de_la_figura:		; Linea de la figura
	ld c,(hl)			;2a8d
	inc hl			;2a8e   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2a8f   ; lee el byte que toca
	and c			;2a90
	or (hl)			;2a91
	inc hl			;2a92   ; HL al byte siguiente, para la proxima
	ld (de),a			;2a93   ; lo guarda donde apunta DE
	inc de			;2a94   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2a95
	inc hl			;2a96   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2a97   ; lee el byte que toca
	and c			;2a98
	or (hl)			;2a99
	inc hl			;2a9a   ; HL al byte siguiente, para la proxima
	ld (de),a			;2a9b   ; lo guarda donde apunta DE
	inc de			;2a9c   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2a9d
	inc hl			;2a9e   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2a9f   ; lee el byte que toca
	and c			;2aa0
	or (hl)			;2aa1
	inc hl			;2aa2   ; HL al byte siguiente, para la proxima
	ld (de),a			;2aa3   ; lo guarda donde apunta DE
	inc de			;2aa4   ; DE al byte siguiente, para la proxima
	ld c,(hl)			;2aa5
	inc hl			;2aa6   ; HL al byte siguiente, que es el que toca
	ld a,(de)			;2aa7   ; lee el byte que toca
	and c			;2aa8
	or (hl)			;2aa9
	inc hl			;2aaa   ; HL al byte siguiente, para la proxima
	ld (de),a			;2aab   ; lo guarda donde apunta DE
	inc de			;2aac   ; DE al byte siguiente, para la proxima
	ld a,020h		;2aad   ; 0x20 menos E
	add a,e			;2aaf   ; DE + A, sin tocar otros registros
	ld e,a			;2ab0   ; E, ya sumado
	adc a,d			;2ab1   ; el acarreo pasa a D
	sub e			;2ab2   ; sin contar E dos veces
	ld d,a			;2ab3   ; D, ya sumado: DE listo
	djnz linea_de_la_figura		;2ab4   ; repite desde 0x2A8D, B vueltas
	ret			;2ab6   ; fin de linea_de_la_figura

; ----------------------------------------------------------------------
; DATOS filas_de_la_figura: Filas de la figura
;   0x2ab7..0x2aba  (3 bytes)
DATA_filas_de_la_figura:
	defb 020h,03eh,004h	; 2ab7

; ======================================================================
; CODIGO 0x2aba..0x2b00  (70 bytes)
; ======================================================================


pinta_una_figura_con_color:		; Pinta una figura con color
	push af			;2aba   ; guarda A y banderas: hace falta para otra cosa (el margen de la figura)
	ld a,(ix+003h)		;2abb
	ld (02a0ah),a		;2abe   ; guarda el margen de la figura
	pop af			;2ac1   ; A y banderas otra vez: las filas de color
	ld (02b00h),a		;2ac2   ; guarda las filas de color
	push de			;2ac5   ; guarda DE mientras llama a pinta_una_figura
	push bc			;2ac6   ; guarda BC mientras llama a pinta_una_figura
	call pinta_una_figura		;2ac7   ; pinta una figura
	pop bc			;2aca   ; BC otra vez: de la linea B y la columna C a su color
	pop de			;2acb   ; DE otra vez: de la linea B y la columna C a su color
	call sitio_en_los_colores		;2acc   ; de la linea B y la columna C a su color en la copia
	and a			;2acf   ; quita el acarreo antes de restar
	ld bc,(02a0ah)		;2ad0   ; el margen de la figura
	sbc hl,bc		;2ad4   ; HL - el margen de la figura
	ld a,(02b00h)		;2ad6   ; las filas de color
	ld b,a			;2ad9   ; las filas de color, a B
color_de_una_fila:		; Color de una fila
	ld a,(de)			;2ada   ; lee el byte que toca
	and a			;2adb   ; mira si A es cero
	jr z,segundo_color		;2adc   ; si: segundo color
	ld (hl),a			;2ade   ; lo guarda donde apunta HL
segundo_color:		; Segundo color
	inc de			;2adf   ; DE al byte siguiente, para la proxima
	inc hl			;2ae0   ; HL al byte siguiente, para la proxima
	ld a,(de)			;2ae1   ; lee el byte que toca
	and a			;2ae2   ; mira si A es cero
	jr z,tercer_color		;2ae3   ; si: tercer color
	ld (hl),a			;2ae5   ; lo guarda donde apunta HL
tercer_color:		; Tercer color
	inc de			;2ae6   ; DE al byte siguiente, para la proxima
	inc hl			;2ae7   ; HL al byte siguiente, para la proxima
	ld a,(de)			;2ae8   ; lee el byte que toca
	and a			;2ae9   ; mira si A es cero
	jr z,cuarto_color		;2aea   ; si: cuarto color
	ld (hl),a			;2aec   ; lo guarda donde apunta HL
cuarto_color:		; Cuarto color
	inc de			;2aed   ; DE al byte siguiente, para la proxima
	inc hl			;2aee   ; HL al byte siguiente, para la proxima
	ld a,(de)			;2aef   ; lee el byte que toca
	and a			;2af0   ; mira si A es cero
	jr z,fila_de_color_siguiente		;2af1   ; si: fila de color siguiente
	ld (hl),a			;2af3   ; lo guarda donde apunta HL
fila_de_color_siguiente:		; Fila de color siguiente
	inc de			;2af4   ; DE al byte siguiente, para la proxima
	inc hl			;2af5   ; HL al byte siguiente, para la proxima
	ld a,020h		;2af6   ; 0x20 menos L
	add a,l			;2af8   ; HL + A, sin tocar otros registros
	ld l,a			;2af9   ; L, ya sumado
	adc a,h			;2afa   ; el acarreo pasa a H
	sub l			;2afb   ; sin contar L dos veces
	ld h,a			;2afc   ; H, ya sumado: HL listo
	djnz color_de_una_fila		;2afd   ; repite desde 0x2ADA, B vueltas
	ret			;2aff   ; fin de fila_de_color_siguiente

; ----------------------------------------------------------------------
; DATOS filas_del_color: Filas del color
;   0x2b00..0x2b03  (3 bytes)
DATA_filas_del_color:
	defb 004h,000h,000h	; 2b00

; ======================================================================
; CODIGO 0x2b03..0x2b54  (81 bytes)
; ======================================================================


apunta_uno_del_publico:		; Apunta uno del publico
	ld hl,02b54h		;2b03   ; cuantos del publico hay apuntados
	ld a,(hl)			;2b06   ; lee cuantos del publico hay apuntados
	inc (hl)			;2b07   ; cuantos del publico hay apuntados + 1
	add a,a			;2b08   ; x 8: cuantos del publico hay apuntados
	add a,a			;2b09   ; x 8: cuantos del publico hay apuntados
	add a,a			;2b0a   ; x 8: cuantos del publico hay apuntados
	ld hl,02b55h		;2b0b
	add a,l			;2b0e   ; HL + A, sin tocar otros registros
	ld l,a			;2b0f   ; L, ya sumado
	adc a,h			;2b10   ; el acarreo pasa a H
	sub l			;2b11   ; sin contar L dos veces
	ld h,a			;2b12   ; H, ya sumado: HL listo
	ld (hl),e			;2b13
	inc hl			;2b14   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;2b15
	inc hl			;2b16   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;2b17
	inc hl			;2b18   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;2b19
	ret			;2b1a   ; fin de apunta_uno_del_publico
pinta_al_publico:		; Pinta al publico
	ld hl,02b54h		;2b1b   ; cuantos del publico hay apuntados
	ld a,(hl)			;2b1e   ; lee cuantos del publico hay apuntados
	and a			;2b1f   ; mira si A es cero
	ret z			;2b20   ; sale de pinta_al_publico si es cero
	ld (hl),000h		;2b21   ; 0, en cuantos del publico hay apuntados
	ld hl,02b55h		;2b23
uno_del_publico:		; Uno del publico
	push af			;2b26   ; guarda A y banderas mientras llama a pinta_una_figura_con_color
	push hl			;2b27   ; guarda HL mientras llama a pinta_una_figura_con_color
	ld c,(hl)			;2b28
	inc hl			;2b29   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2b2a   ; lee el byte que toca
	inc hl			;2b2b   ; HL al byte siguiente, para la proxima
	cp 068h		;2b2c   ; 0x68?
	jr nc,otro_del_publico		;2b2e   ; no: otro del publico
	ld b,a			;2b30
	ld a,c			;2b31
	ld e,(hl)			;2b32   ; E, byte bajo de la direccion leida
	inc hl			;2b33   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2b34   ; D, byte alto de la direccion leida
	push de			;2b35   ; DE pasa a IX
	pop ix		;2b36   ; y ya esta en IX
	ld l,(ix+000h)		;2b38
	ld h,(ix+001h)		;2b3b
	ld a,(ix+002h)		;2b3e
	ld e,(ix+004h)		;2b41
	ld d,(ix+005h)		;2b44
	call pinta_una_figura_con_color		;2b47   ; pinta una figura con color
otro_del_publico:		; Otro del publico
	pop hl			;2b4a   ; HL otra vez, como en 0x2B27
	ld bc,00008h		;2b4b   ; 8: para sumarlo
	add hl,bc			;2b4e   ; HL + 8: para sumarlo
	pop af			;2b4f   ; A y banderas otra vez, como en 0x2B26
	dec a			;2b50
	jr nz,uno_del_publico		;2b51   ; no: uno del publico
	ret			;2b53   ; fin de otro_del_publico

; ----------------------------------------------------------------------
; DATOS publico_apuntado: Cuantos, y cuatro bytes por cada uno
;   0x2b54..0x2c1d  (201 bytes)
DATA_publico_apuntado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ba4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2be4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c14  .........

; ======================================================================
; CODIGO 0x2c1d..0x2c76  (89 bytes)
; ======================================================================


clasificacion:		; Clasificacion
	call prepara_la_clasificacion		;2c1d   ; prepara la clasificacion
	call lineas_de_la_etapa		;2c20   ; lineas de la etapa
	call suma_a_la_general		;2c23   ; suma a la general
	jp pantalla_del_resultado		;2c26   ; entrenando, repetir o dejarlo
lineas_de_la_etapa:		; Lineas de la etapa
	xor a			;2c29   ; A a cero, para el puesto que se escribe
	ld (02e1bh),a		;2c2a   ; guarda el puesto que se escribe
	ld b,006h		;2c2d   ; 6 vueltas
	ld a,(02e1eh)		;2c2f   ; si has quedado fuera
	and a			;2c32   ; es cero? (si has quedado fuera)
	jr z,una_linea_mas_si_no_entras		;2c33   ; si: si vas mas atras del sexto, sales aparte
	inc b			;2c35   ; 6 vueltas + 1
una_linea_mas_si_no_entras:		; Si vas mas atras del sexto, sales aparte
	ld hl,02eb8h		;2c36
	ld (02c76h),hl		;2c39   ; guarda la linea que se rellena
una_linea_de_la_etapa:		; Una linea de la etapa
	push bc			;2c3c   ; guarda BC: el bucle lo gasta
	ld a,(02e1bh)		;2c3d   ; el puesto que se escribe
	ld l,a			;2c40   ; el puesto que se escribe, a L
	ld h,000h		;2c41   ; H a cero, para multiplicar solo L
	add hl,hl			;2c43   ; x 8: el puesto que se escribe
	add hl,hl			;2c44   ; x 8: el puesto que se escribe
	add hl,hl			;2c45   ; x 8: el puesto que se escribe
	push hl			;2c46   ; guarda HL: el bucle lo gasta
	ld bc,02e57h		;2c47
	add hl,bc			;2c4a   ; HL + siete de ocho letras
	ld de,(02c76h)		;2c4b   ; la linea que se rellena
	ld bc,00008h		;2c4f   ; 8 bytes
	ldir		;2c52   ; copia BC bytes de HL a DE en: la linea que se rellena
	inc de			;2c54   ; DE al byte siguiente de la linea que se rellena
	inc de			;2c55   ; DE al byte siguiente de la linea que se rellena
	inc de			;2c56   ; DE al byte siguiente de la linea que se rellena
	pop hl			;2c57   ; HL otra vez, como en 0x2C46
	ld bc,02e1fh		;2c58
	add hl,bc			;2c5b   ; HL + siete de ocho letras
	ld bc,00005h		;2c5c   ; 5 bytes
	ldir		;2c5f   ; copia BC bytes de HL a DE en: la linea que se rellena
	ld hl,(02c76h)		;2c61   ; la linea que se rellena
	ld bc,0001fh		;2c64   ; 31: para sumarlo
	add hl,bc			;2c67   ; la linea que se rellena + 31: para sumarlo
	ld (02c76h),hl		;2c68   ; guarda la linea que se rellena
	ld a,(02e1bh)		;2c6b   ; el puesto que se escribe
	inc a			;2c6e   ; el puesto que se escribe + 1
	ld (02e1bh),a		;2c6f   ; guarda el puesto que se escribe
	pop bc			;2c72   ; BC otra vez, como en 0x2C3C
	djnz una_linea_de_la_etapa		;2c73   ; repite desde 0x2C3C, B vueltas: el puesto que se escribe
	ret			;2c75   ; fin de una_linea_de_la_etapa

; ----------------------------------------------------------------------
; DATOS linea_que_se_rellena: Linea que se rellena
;   0x2c76..0x2c78  (2 bytes)
DATA_linea_que_se_rellena:
	defb 0b8h,02eh	; 2c76

; ======================================================================
; CODIGO 0x2c78..0x2d6b  (243 bytes)
; ======================================================================


prepara_la_clasificacion:		; Prepara la clasificacion
	call tiempos_de_los_que_se_ven		;2c78   ; los tres de la pista, con lo que han hecho de verdad
	xor a			;2c7b   ; A a cero, para el puesto que se escribe
	ld (02e1bh),a		;2c7c   ; guarda el puesto que se escribe
	ld ix,01bfeh		;2c7f   ; la lista del parcial
	ld b,006h		;2c83   ; 6 vueltas
un_clasificado:		; Un clasificado
	push bc			;2c85   ; guarda BC mientras llama a nombre_de_un_clasificado y tiempo_de_un_clasificado
	call nombre_de_un_clasificado		;2c86   ; nombre de un clasificado
	call tiempo_de_un_clasificado		;2c89   ; el primero, su tiempo
	ld a,(02e1bh)		;2c8c   ; el puesto que se escribe
	inc a			;2c8f   ; el puesto que se escribe + 1
	ld (02e1bh),a		;2c90   ; guarda el puesto que se escribe
	ld bc,00004h		;2c93   ; 4: para sumarlo
	add ix,bc		;2c96   ; IX, 4 mas: a lo que sigue
	pop bc			;2c98   ; BC otra vez: si has quedado fuera
	djnz un_clasificado		;2c99   ; repite desde 0x2C85, 6 vueltas: nombre de un clasificado
	xor a			;2c9b   ; A a cero, para si has quedado fuera
	ld (02e1eh),a		;2c9c   ; guarda si has quedado fuera
	ld a,(0345dh)		;2c9f   ; tu puesto
	cp 006h		;2ca2   ; tu puesto: 6?
	jr c,clasificacion_preparada		;2ca4   ; si: clasificacion preparada
	ld c,050h		;2ca6
	ld hl,01bfeh		;2ca8   ; la lista del parcial
	call busca_un_corredor		;2cab   ; C, cual
	push hl			;2cae   ; HL pasa a IX
	pop ix		;2caf   ; y ya esta en IX
	call nombre_de_un_clasificado		;2cb1   ; nombre de un clasificado
	call tiempo_de_un_clasificado		;2cb4   ; el primero, su tiempo
	ld a,(0345dh)		;2cb7   ; tu puesto
	sub 006h		;2cba   ; tu puesto - 6
	ld l,a			;2cbc   ; tu puesto, a L
	ld h,000h		;2cbd   ; H a cero, para multiplicar solo L
	push hl			;2cbf   ; guarda HL, que saldra en BC
	add hl,hl			;2cc0   ; x 8: tu puesto
	add hl,hl			;2cc1   ; x 8: tu puesto
	add hl,hl			;2cc2   ; HL x 2, y ya esta
	pop bc			;2cc3   ; BC, con lo que habia en HL
	add hl,bc			;2cc4   ; HL + BC
	ld bc,02f84h		;2cc5
	add hl,bc			;2cc8   ; HL + del septimo al decimotercero
	ld de,02f68h		;2cc9   ; texto del ultimo
	ld bc,00008h		;2ccc   ; 8 bytes
	ldir		;2ccf   ; copia BC bytes de HL a DE en: texto del ultimo
	ld a,001h		;2cd1   ; 1, para si has quedado fuera
	ld (02e1eh),a		;2cd3   ; guarda si has quedado fuera
clasificacion_preparada:		; Clasificacion preparada
	ret			;2cd6   ; las siete lineas estan listas
tiempo_de_un_clasificado:		; El primero, su tiempo; los demas, la diferencia
	ld a,(02e1bh)		;2cd7   ; el puesto que se escribe
	ld l,a			;2cda   ; el puesto que se escribe, a L
	ld h,000h		;2cdb   ; H a cero, para multiplicar solo L
	add hl,hl			;2cdd   ; x 8: el puesto que se escribe
	add hl,hl			;2cde   ; x 8: el puesto que se escribe
	add hl,hl			;2cdf   ; x 8: el puesto que se escribe
	ld de,02e1fh		;2ce0   ; siete de ocho letras
	add hl,de			;2ce3   ; HL + siete de ocho letras
	push hl			;2ce4   ; guarda HL, que saldra en DE
	ld l,(ix+001h)		;2ce5   ; su marca
	ld h,(ix+002h)		;2ce8   ; su marca, byte alto
	ld a,(02e1bh)		;2ceb   ; el puesto que se escribe
	and a			;2cee   ; es cero? (el puesto que se escribe)
	jr nz,mismo_tiempo		;2cef   ; no: mismo tiempo
	ld iy,02d6bh		;2cf1   ; tiempo en letras
	ld (iy+006h),l		;2cf5
	ld (iy+007h),h		;2cf8
	call segundos_a_minutos		;2cfb   ; segundos a minutos
	ld (iy+000h),d		;2cfe
	ld (iy+001h),e		;2d01
	ld (iy+002h),03ah		;2d04
	ld (iy+003h),b		;2d08
	ld (iy+004h),c		;2d0b
	ld hl,02d6bh		;2d0e   ; tiempo en letras
	pop de			;2d11   ; DE, con lo que habia en HL
	ld bc,00008h		;2d12   ; 8 bytes
	ldir		;2d15   ; copia tiempo en letras
	ret			;2d17   ; fin de tiempo_de_un_clasificado
mismo_tiempo:		; Mismo tiempo
	ld e,l			;2d18   ; su marca, a E
	ld d,h			;2d19   ; su marca, byte alto, a D
	ld bc,(01bffh)		;2d1a   ; el tiempo del primero en el parcial
	and a			;2d1e   ; quita el acarreo antes de restar
	sbc hl,bc		;2d1f   ; HL - el tiempo del primero en el parcial
	jr nz,diferencia		;2d21   ; no: diferencia
	ld iy,02d73h		;2d23
	ld (iy+006h),e		;2d27
	ld (iy+007h),d		;2d2a
	ld hl,02d73h		;2d2d
	pop de			;2d30   ; saca DE, que se guardo antes de llegar aqui
	ld bc,00008h		;2d31   ; 8 bytes
	ldir		;2d34   ; copia BC bytes de HL a DE
	ret			;2d36   ; fin de mismo_tiempo
diferencia:		; Diferencia
	ld iy,02d7bh		;2d37
	ld (iy+006h),e		;2d3b
	ld (iy+007h),d		;2d3e
	ld a,l			;2d41   ; su marca, a A
	call numero_en_cifras		;2d42   ; A, en centenas, decenas y unidades
	ld a,e			;2d45
	and a			;2d46   ; mira si A es cero
	jr nz,decenas_de_la_diferencia		;2d47   ; no: decenas de la diferencia
	ld a,0f0h		;2d49
decenas_de_la_diferencia:		; Decenas de la diferencia
	add a,030h		;2d4b   ; A + 0x30
	ld (02d7dh),a		;2d4d
	ld a,b			;2d50
	and a			;2d51   ; mira si A es cero
	jr nz,unidades_de_la_diferencia		;2d52   ; no: unidades de la diferencia
	ld a,0f0h		;2d54
unidades_de_la_diferencia:		; Unidades de la diferencia
	add a,030h		;2d56   ; A + 0x30
	ld (02d7eh),a		;2d58
	ld a,c			;2d5b
	add a,030h		;2d5c   ; A + 0x30
	ld (02d7fh),a		;2d5e
	ld hl,02d7bh		;2d61
	pop de			;2d64   ; saca DE, que se guardo antes de llegar aqui
	ld bc,00008h		;2d65   ; 8 bytes
	ldir		;2d68   ; copia BC bytes de HL a DE
	ret			;2d6a   ; fin de unidades_de_la_diferencia

; ----------------------------------------------------------------------
; DATOS tiempo_en_letras: Tiempo en letras
;   0x2d6b..0x2d83  (24 bytes)
DATA_tiempo_en_letras:
	defb 030h,030h,03ah,030h,030h,0ffh,000h,000h,020h,04dh,020h,054h,020h,0ffh,000h,000h	; 2d6b  00:00... M T ...
	defb 020h,041h,020h,033h,030h,0ffh,000h,000h	; 2d7b   A 30...

; ======================================================================
; CODIGO 0x2d83..0x2e1b  (152 bytes)
; ======================================================================


nombre_de_un_clasificado:		; Nombre de un clasificado
	ld a,(02e1bh)		;2d83   ; el puesto que se escribe
	ld l,a			;2d86   ; el puesto que se escribe, a L
	ld h,000h		;2d87   ; H a cero, para multiplicar solo L
	add hl,hl			;2d89   ; x 8: el puesto que se escribe
	add hl,hl			;2d8a   ; x 8: el puesto que se escribe
	add hl,hl			;2d8b   ; x 8: el puesto que se escribe
	ld de,02e57h		;2d8c   ; siete de ocho letras
	add hl,de			;2d8f   ; HL + siete de ocho letras
	ex de,hl			;2d90   ; HL pasa a DE: siete de ocho letras
	ld hl,01061h		;2d91   ; tu nombre
	ld a,(ix+000h)		;2d94   ; quien es
	cp 050h		;2d97   ; quien es: 0x50?
	jr z,copia_el_nombre		;2d99   ; si: copia el nombre
	call nombre_de_un_rival		;2d9b   ; el que elegiste, por su puesto
copia_el_nombre:		; Copia el nombre
	ld bc,00008h		;2d9e   ; 8 bytes
	ldir		;2da1   ; copia BC bytes de HL a DE
	ret			;2da3   ; fin de copia_el_nombre
nombre_de_un_rival:		; El que elegiste, por su puesto
	ld l,a			;2da4
	ld h,000h		;2da5   ; H a cero, para multiplicar solo L
	ld bc,01075h		;2da7   ; los puestos en la contrarreloj
	add hl,bc			;2daa   ; HL + los puestos en la contrarreloj
	ld l,(hl)			;2dab   ; L, de los puestos en la contrarreloj
	ld h,000h		;2dac   ; H a cero, para multiplicar solo L
	dec hl			;2dae   ; HL, al byte de antes
	add hl,hl			;2daf   ; x 8: los puestos en la contrarreloj
	add hl,hl			;2db0   ; x 8: los puestos en la contrarreloj
	add hl,hl			;2db1   ; HL x 2, y ya esta
	ld bc,01021h		;2db2   ; los nombres
	add hl,bc			;2db5   ; HL + los nombres
	ret			;2db6   ; fin de nombre_de_un_rival
tiempos_de_los_que_se_ven:		; Los tres de la pista, con lo que han hecho de verdad
	ld a,(03ef3h)		;2db7   ; el estado del tercer rival
	bit 5,a		;2dba   ; bit 5 del estado del tercer rival?
	jr nz,mira_al_tercero		;2dbc   ; si: mira al tercero
	ld c,000h		;2dbe
	ld hl,01bfeh		;2dc0   ; la lista del parcial
	call busca_un_corredor		;2dc3   ; C, cual
	inc hl			;2dc6   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;2dc7   ; lee el byte que toca
	push af			;2dc8   ; guarda A y banderas mientras llama a busca_un_corredor
	ld c,001h		;2dc9
	ld hl,01bfeh		;2dcb   ; la lista del parcial
	call busca_un_corredor		;2dce   ; C, cual
	inc hl			;2dd1   ; HL al byte siguiente, que es el que toca
	pop af			;2dd2   ; A y banderas otra vez, como en 0x2DC8
	inc a			;2dd3
	ld (hl),a			;2dd4   ; lo guarda donde apunta HL
	inc hl			;2dd5   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;2dd6
mira_al_tercero:		; Mira al tercero
	ld a,(03ed3h)		;2dd8   ; el estado del primer rival
	bit 5,a		;2ddb   ; bit 5 del estado del primer rival?
	jr nz,ordena_y_busca_tu_puesto		;2ddd   ; si: ordena y busca tu puesto
	ld c,004h		;2ddf
	ld hl,01bfeh		;2de1   ; la lista del parcial
	call busca_un_corredor		;2de4   ; C, cual
	inc hl			;2de7   ; HL al byte siguiente, que es el que toca
	ld (hl),0abh		;2de8
	inc hl			;2dea   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;2deb
ordena_y_busca_tu_puesto:		; Ordena y busca tu puesto
	ld ix,01bfeh		;2ded   ; la lista del parcial
	call ordena_nueve		;2df1   ; ordena nueve
	call busca_tu_puesto		;2df4   ; busca tu puesto
	ret			;2df7   ; fin de ordena_y_busca_tu_puesto
segundos_a_minutos:		; Segundos a minutos
	ld bc,0003ch		;2df8   ; 60: para restarlo
	ld e,0ffh		;2dfb
quita_minutos:		; Quita minutos
	inc e			;2dfd
	and a			;2dfe   ; quita el acarreo antes de restar
	sbc hl,bc		;2dff   ; HL - BC
	jr nc,quita_minutos		;2e01   ; no: quita minutos
	add hl,bc			;2e03   ; HL + BC
	ld a,e			;2e04
	ld d,02fh		;2e05
minutos_en_letras:		; Minutos en letras
	inc d			;2e07
	sub 00ah		;2e08   ; A - 0x0A
	jr nc,minutos_en_letras		;2e0a   ; no: minutos en letras
	add a,03ah		;2e0c   ; A + 0x3A
	ld e,a			;2e0e
	ld a,l			;2e0f
	ld b,02fh		;2e10
segundos_en_letras:		; Segundos en letras
	inc b			;2e12
	sub 00ah		;2e13   ; A - 0x0A
	jr nc,segundos_en_letras		;2e15   ; no: segundos en letras
	add a,03ah		;2e17   ; A + 0x3A
	ld c,a			;2e19
	ret			;2e1a   ; fin de segundos_en_letras

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_clasificacion: Cuentas de la clasificacion
;   0x2e1b..0x2e1f  (4 bytes)
DATA_cuentas_de_la_clasificacion:
	defb 000h,000h,000h,000h	; 2e1b

; ----------------------------------------------------------------------
; DATOS tiempos_de_la_clasificacion: Siete de ocho letras
;   0x2e1f..0x2e57  (56 bytes)
DATA_tiempos_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2e4f  ........

; ----------------------------------------------------------------------
; DATOS nombres_de_la_clasificacion: Siete de ocho letras
;   0x2e57..0x2e8f  (56 bytes)
DATA_nombres_de_la_clasificacion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2e87  ........

; ----------------------------------------------------------------------
; DATOS textos_de_la_clasificacion: Textos de la clasificacion
;   0x2e8f..0x2f68  (217 bytes)
DATA_textos_de_la_clasificacion:
	defb 004h,002h,044h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 2e8f  ..DCLASIFICACION
	defb 020h,043h,04fh,04eh,054h,052h,041h,052h,045h,04ch,04fh,0cah,003h,005h,007h,050h	; 2e9f   CONTRARELO....P
	defb 052h,049h,04dh,045h,052h,04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h	; 2eaf  RIMERO:  XXXXXXX
	defb 058h,020h,020h,020h,058h,058h,058h,058h,058h,020h,0a0h,003h,007h,006h,053h,045h	; 2ebf  X   XXXXX ....SE
	defb 047h,055h,04eh,044h,04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h	; 2ecf  GUNDO:  XXXXXXXX
	defb 020h,020h,020h,058h,058h,058h,058h,058h,020h,0a0h,003h,009h,005h,054h,045h,052h	; 2edf     XXXXX ....TER
	defb 043h,045h,052h,04fh,03ah,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h	; 2eef  CERO:  XXXXXXXX 
	defb 020h,020h,058h,058h,058h,058h,058h,020h,0a0h,003h,00bh,004h,043h,055h,041h,052h	; 2eff    XXXXX ....CUAR
	defb 054h,04fh,03ah,020h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 2f0f  TO:   XXXXXXXX  
	defb 020h,058h,058h,058h,058h,058h,020h,0a0h,003h,00dh,003h,051h,055h,049h,04eh,054h	; 2f1f   XXXXX ....QUINT
	defb 04fh,03ah,020h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h	; 2f2f  O:   XXXXXXXX   
	defb 058h,058h,058h,058h,058h,020h,0a0h,003h,00fh,002h,053h,045h,058h,054h,04fh,03ah	; 2f3f  XXXXX ....SEXTO:
	defb 020h,020h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h,020h,058h	; 2f4f      XXXXXXXX   X
	defb 058h,058h,058h,058h,0a0h,0ffh,003h,012h,043h	; 2f5f  XXXX....C

; ----------------------------------------------------------------------
; DATOS texto_del_ultimo: Texto del ultimo
;   0x2f68..0x2f84  (28 bytes)
DATA_texto_del_ultimo:
	defb 055h,04ch,054h,049h,04dh,04fh,03ah,020h,020h,020h,058h,058h,058h,058h,058h,058h	; 2f68  ULTIMO:   XXXXXX
	defb 058h,058h,020h,020h,020h,058h,058h,058h,058h,058h,0a0h,0ffh	; 2f78  XX   XXXXX..

; ----------------------------------------------------------------------
; DATOS texto_de_tu_puesto: Del septimo al decimotercero
;   0x2f84..0x2fc3  (63 bytes)
DATA_texto_de_tu_puesto:
	defb 053h,045h,050h,054h,049h,04dh,04fh,03ah,020h,04fh,043h,054h,041h,056h,04fh,03ah	; 2f84  SEPTIMO: OCTAVO:
	defb 020h,020h,04eh,04fh,056h,045h,04eh,04fh,03ah,020h,020h,044h,045h,043h,049h,04dh	; 2f94    NOVENO:  DECIM
	defb 04fh,03ah,020h,020h,055h,04eh,044h,045h,043h,049h,04dh,04fh,03ah,044h,055h,04fh	; 2fa4  O:  UNDECIMO:DUO
	defb 044h,045h,043h,049h,04dh,04fh,055h,04ch,054h,049h,04dh,04fh,03ah,020h,020h	; 2fb4  DECIMOULTIMO:  

; ======================================================================
; CODIGO 0x2fc3..0x300c  (73 bytes)
; ======================================================================


pantalla_del_resultado:		; Entrenando, repetir o dejarlo; en el Tour, seguir
	ld a,(01001h)		;2fc3   ; que se corre
	and a			;2fc6   ; es cero? (que se corre)
	jp z,resultado_en_el_tour		;2fc7   ; si: resultado en el tour
	ld e,018h		;2fca
	ld d,020h		;2fcc
	ld c,000h		;2fce
	ld b,000h		;2fd0
	ld l,000h		;2fd2
	ld h,000h		;2fd4
	call pinta_un_recuadro		;2fd6   ; se abre desde el centro
	ld ix,030e5h		;2fd9   ; textos de repetir
	call escribe_los_textos		;2fdd   ; columna, linea y texto, hasta un 0xFF
	ld e,00bh		;2fe0
	ld d,018h		;2fe2
	ld c,004h		;2fe4
	ld b,004h		;2fe6
	ld l,010h		;2fe8
	ld h,000h		;2fea
	call pinta_un_recuadro		;2fec   ; se abre desde el centro
	ld ix,0300ch		;2fef   ; texto del entrenamiento
	call escribe_los_textos		;2ff3   ; columna, linea y texto, hasta un 0xFF
repetir_o_dejarlo:		; Repetir o dejarlo
	ld a,005h		;2ff6
	call una_fila_del_teclado		;2ff8   ; la fila A, entera
	and 001h		;2ffb   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;2ffd   ; si: presentacion, relojes a cero y a correr
	ld a,004h		;3000
	call una_fila_del_teclado		;3002   ; la fila A, entera
	and 008h		;3005   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;3007   ; si: devuelve los registros y vuelve al lector
	jr repetir_o_dejarlo		;300a   ; repetir o dejarlo

; ----------------------------------------------------------------------
; DATOS texto_del_entrenamiento: Texto del entrenamiento
;   0x300c..0x3025  (25 bytes)
DATA_texto_del_entrenamiento:
	defb 00eh,008h,057h,04dh,04fh,044h,04fh,0bah,00ah,00ah,044h,045h,04eh,054h,052h,045h	; 300c  ..WMODO...DENTRE
	defb 04eh,041h,04dh,049h,045h,04eh,054h,0cfh,0ffh	; 301c  NAMIENT..

; ======================================================================
; CODIGO 0x3025..0x3098  (115 bytes)
; ======================================================================


resultado_en_el_tour:		; Resultado en el tour
	call arranca_la_musica		;3025   ; arranca la musica
ensenia_la_etapa:		; Ensenia la etapa
	ld hl,002eeh		;3028
	ld (03098h),hl		;302b   ; guarda lo que se espera
	call textos_de_la_etapa		;302e   ; textos de la etapa
espera_en_la_etapa:		; Espera en la etapa
	halt			;3031
	ld hl,(03098h)		;3032   ; lo que se espera
	dec hl			;3035   ; HL, al byte de antes de lo que se espera
	ld (03098h),hl		;3036   ; guarda lo que se espera
	ld a,h			;3039   ; queda algo en HL?
	or l			;303a   ; cero si los dos bytes de HL lo son
	jr z,ensenia_la_general		;303b   ; si: ensenia la general
	ld a,005h		;303d
	call una_fila_del_teclado		;303f   ; la fila A, entera
	and 001h		;3042   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;3044   ; si: presentacion, relojes a cero y a correr
	ld a,(02e1eh)		;3047   ; si has quedado fuera
	and a			;304a   ; es cero? (si has quedado fuera)
	jr nz,mira_si_se_pulsa_algo		;304b   ; no: mira si se pulsa algo
	ld a,004h		;304d
	call una_fila_del_teclado		;304f   ; la fila A, entera
	and 008h		;3052   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;3054   ; si: devuelve los registros y vuelve al lector
mira_si_se_pulsa_algo:		; Mira si se pulsa algo
	call hay_alguna_tecla		;3057   ; mira las nueve filas
	jr z,espera_en_la_etapa		;305a   ; si: espera en la etapa
	call espera_que_suelten		;305c   ; todas
ensenia_la_general:		; Ensenia la general
	ld hl,002eeh		;305f
	ld (03098h),hl		;3062   ; guarda lo que se espera
	call textos_de_la_general		;3065   ; textos de la general
espera_en_la_general:		; Espera en la general
	halt			;3068
	ld hl,(03098h)		;3069   ; lo que se espera
	dec hl			;306c   ; HL, al byte de antes de lo que se espera
	ld (03098h),hl		;306d   ; guarda lo que se espera
	ld a,h			;3070   ; queda algo en HL?
	or l			;3071   ; cero si los dos bytes de HL lo son
	jr z,ensenia_la_etapa		;3072   ; si: ensenia la etapa
	ld a,005h		;3074
	call una_fila_del_teclado		;3076   ; la fila A, entera
	and 001h		;3079   ; A: solo los bits de 1
	jp z,empieza_la_carrera		;307b   ; si: presentacion, relojes a cero y a correr
	ld a,(02e1eh)		;307e   ; si has quedado fuera
	and a			;3081   ; es cero? (si has quedado fuera)
	jr nz,mira_si_se_pulsa_algo_2		;3082   ; no: mira si se pulsa algo 2
	ld a,004h		;3084
	call una_fila_del_teclado		;3086   ; la fila A, entera
	and 008h		;3089   ; A: solo los bits de 8
	jp z,sale_de_la_etapa		;308b   ; si: devuelve los registros y vuelve al lector
mira_si_se_pulsa_algo_2:		; Mira si se pulsa algo 2
	call hay_alguna_tecla		;308e   ; mira las nueve filas
	jr z,espera_en_la_general		;3091   ; si: espera en la general
	call espera_que_suelten		;3093   ; todas
	jr ensenia_la_etapa		;3096   ; ensenia la etapa

; ----------------------------------------------------------------------
; DATOS espera_de_la_pantalla: Espera de la pantalla
;   0x3098..0x309a  (2 bytes)
DATA_espera_de_la_pantalla:
	defb 000h,000h	; 3098

; ======================================================================
; CODIGO 0x309a..0x30e5  (75 bytes)
; ======================================================================


textos_de_la_etapa:		; Textos de la etapa
	ld e,018h		;309a
	ld d,020h		;309c
	ld c,000h		;309e
	ld b,000h		;30a0
	ld l,004h		;30a2
	ld h,000h		;30a4
	call pinta_un_recuadro		;30a6   ; se abre desde el centro
	ld ix,02e8fh		;30a9   ; textos de la clasificacion
	call escribe_los_textos		;30ad   ; columna, linea y texto, hasta un 0xFF
	ld a,(02e1eh)		;30b0   ; si has quedado fuera
	and a			;30b3   ; es cero? (si has quedado fuera)
	jr z,no_has_entrado		;30b4   ; si: no has entrado
	ld ix,02f65h		;30b6
	call escribe_los_textos		;30ba   ; columna, linea y texto, hasta un 0xFF
	ld ix,03155h		;30bd
	jp escribe_los_textos		;30c1   ; columna, linea y texto, hasta un 0xFF
no_has_entrado:		; No has entrado
	ld ix,03116h		;30c4
	jp escribe_los_textos		;30c8   ; columna, linea y texto, hasta un 0xFF
textos_de_la_general:		; Textos de la general
	ld e,015h		;30cb
	ld d,020h		;30cd
	ld c,000h		;30cf
	ld b,000h		;30d1
	ld l,008h		;30d3
	ld h,000h		;30d5
	call pinta_un_recuadro		;30d7   ; se abre desde el centro
	ld ix,033ech		;30da   ; titulo de la general
	call escribe_los_textos		;30de   ; columna, linea y texto, hasta un 0xFF
	call textos_de_los_nueve		;30e1   ; textos de los nueve
	ret			;30e4   ; fin de textos_de_la_general

; ----------------------------------------------------------------------
; DATOS textos_de_repetir: Textos de repetir
;   0x30e5..0x3175  (144 bytes)
DATA_textos_de_repetir:
	defb 00dh,015h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,009h,016h,044h,020h,053h,020h	; 30e5  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,009h,017h	; 30f5  REPITE LA FAS...
	defb 042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,04ch,020h,04dh,045h,04eh,0d5h	; 3105  B N PASA AL MEN.
	defb 0ffh,000h,015h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,016h,044h,020h,053h	; 3115  ....PULSA:...D S
	defb 020h,052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,001h	; 3125   REPITE LA FAS..
	defb 017h,042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,020h,04ch,041h,020h,053h	; 3135  .B N PASA A LA S
	defb 049h,047h,055h,049h,045h,04eh,054h,045h,020h,050h,052h,055h,045h,042h,0c1h,0ffh	; 3145  IGUIENTE PRUEB..
	defb 00dh,016h,005h,050h,055h,04ch,053h,041h,0bah,007h,017h,047h,053h,020h,050h,041h	; 3155  ...PULSA...GS PA
	defb 052h,041h,020h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,052h,054h,0c5h,0ffh	; 3165  RA CLASIFICART..

; ======================================================================
; CODIGO 0x3175..0x31de  (105 bytes)
; ======================================================================


presentacion_de_la_etapa:		; Los favoritos y lo que hay que hacer
	ld a,007h		;3175
	call pantalla_de_un_color		;3177   ; borra los puntos y pone el color A
	call nombres_de_los_favoritos		;317a   ; los tres primeros
	ld ix,0325fh		;317d   ; textos de la presentacion
	call escribe_los_textos		;3181   ; columna, linea y texto, hasta un 0xFF
	call recuadros_de_la_presentacion		;3184   ; recuadros de la presentacion
anima_la_presentacion:		; Anima la presentacion
	ld hl,00005h		;3187
	ld (03098h),hl		;318a   ; guarda lo que se espera
	call los_dos_ciclistas		;318d   ; los dos ciclistas
espera_en_la_presentacion:		; Espera en la presentacion
	halt			;3190
	ld hl,(03098h)		;3191   ; lo que se espera
	dec hl			;3194   ; HL, al byte de antes de lo que se espera
	ld (03098h),hl		;3195   ; guarda lo que se espera
	ld a,h			;3198   ; queda algo en HL?
	or l			;3199   ; cero si los dos bytes de HL lo son
	jr z,anima_la_presentacion		;319a   ; si: anima la presentacion
	call hay_alguna_tecla		;319c   ; mira las nueve filas
	jr z,espera_en_la_presentacion		;319f   ; si: espera en la presentacion
	call espera_que_suelten		;31a1   ; todas
	ret			;31a4   ; fin de espera_en_la_presentacion
recuadros_de_la_presentacion:		; Recuadros de la presentacion
	ld e,015h		;31a5
	ld d,01eh		;31a7
	ld c,001h		;31a9
	ld b,000h		;31ab
	ld l,048h		;31ad
	ld h,000h		;31af
	call pinta_un_recuadro		;31b1   ; se abre desde el centro
	ld ix,0327dh		;31b4
	call escribe_los_textos		;31b8   ; columna, linea y texto, hasta un 0xFF
	ld e,007h		;31bb
	ld d,00ah		;31bd
	ld c,011h		;31bf
	ld b,004h		;31c1
	ld l,047h		;31c3
	ld h,0ffh		;31c5
	call pinta_un_recuadro		;31c7   ; se abre desde el centro
	ld e,006h		;31ca
	ld d,00ah		;31cc
	ld c,004h		;31ce
	ld b,00dh		;31d0
	ld l,007h		;31d2
	ld h,0ffh		;31d4
	call pinta_un_recuadro		;31d6   ; se abre desde el centro
	xor a			;31d9   ; A a cero, para el paso de los ciclistas
	ld (031deh),a		;31da   ; guarda el paso de los ciclistas
	ret			;31dd   ; fin de recuadros_de_la_presentacion

; ----------------------------------------------------------------------
; DATOS paso_de_los_ciclistas: Paso de los ciclistas
;   0x31de..0x31df  (1 bytes)
DATA_paso_de_los_ciclistas:
	defb 000h	; 31de

; ======================================================================
; CODIGO 0x31df..0x325f  (128 bytes)
; ======================================================================


los_dos_ciclistas:		; Los dos ciclistas
	ld ix,01e8dh		;31df
	ld b,028h		;31e3
	ld c,090h		;31e5
	ld a,(031deh)		;31e7   ; el paso de los ciclistas
	and 003h		;31ea   ; el paso de los ciclistas: solo los bits de 3
	call un_ciclista_de_la_presentacion		;31ec   ; un ciclista de la presentacion
	ld b,070h		;31ef
	ld c,028h		;31f1
	ld ix,01e6dh		;31f3   ; donde esta cada una y cuantas filas tiene
	ld a,(031deh)		;31f7   ; el paso de los ciclistas
	add a,002h		;31fa   ; el paso de los ciclistas + 2
	and 007h		;31fc   ; el paso de los ciclistas: solo los bits de 7
	srl a		;31fe   ; el paso de los ciclistas: entre 2
	call un_ciclista_de_la_presentacion		;3200   ; un ciclista de la presentacion
	ld a,(031deh)		;3203   ; el paso de los ciclistas
	inc a			;3206   ; el paso de los ciclistas + 1
	and 007h		;3207   ; el paso de los ciclistas: solo los bits de 7
	ld (031deh),a		;3209   ; guarda el paso de los ciclistas
	ret			;320c   ; fin de los_dos_ciclistas
un_ciclista_de_la_presentacion:		; Un ciclista de la presentacion
	push bc			;320d   ; guarda BC: hace falta para otra cosa (ocho bytes por pedalada: dos mitades)
	add a,a			;320e   ; ocho bytes por pedalada: dos mitades
	add a,a			;320f   ; ocho bytes por pedalada: dos mitades
	add a,a			;3210   ; ocho bytes por pedalada: dos mitades
	ld c,a			;3211
	ld b,000h		;3212
	add ix,bc		;3214   ; IX + BC
	ld l,(ix+000h)		;3216
	ld h,(ix+001h)		;3219
	ld d,(ix+002h)		;321c
	pop bc			;321f   ; BC otra vez: dibujo con mascara
	push bc			;3220   ; guarda BC mientras llama a dibujo_con_mascara
	ld e,004h		;3221
	push de			;3223   ; guarda DE mientras llama a dibujo_con_mascara
	call dibujo_con_mascara		;3224   ; dibujo con mascara
	pop de			;3227   ; DE otra vez, como en 0x3223
	pop bc			;3228   ; BC otra vez: dibujo con mascara
	ld a,c			;3229
	add a,020h		;322a   ; A + 0x20
	ld c,a			;322c
	call dibujo_con_mascara		;322d   ; dibujo con mascara
	ret			;3230   ; fin de un_ciclista_de_la_presentacion
nombres_de_los_favoritos:		; Los tres primeros
	ld a,(01069h)		;3231   ; los puestos en el llano
	ld de,032a1h		;3234   ; favoritos en letras
	call un_favorito		;3237   ; un favorito
	ld a,(0106ah)		;323a
	ld de,032ach		;323d
	call un_favorito		;3240   ; un favorito
	ld a,(0106bh)		;3243
	ld de,032b7h		;3246
un_favorito:		; Un favorito
	dec a			;3249
	add a,a			;324a   ; ocho letras por nombre
	add a,a			;324b   ; ocho letras por nombre
	add a,a			;324c   ; ocho letras por nombre
	ld hl,01021h		;324d   ; los nombres
	add a,l			;3250   ; HL + A, sin tocar otros registros: los nombres
	ld l,a			;3251   ; L, ya sumado
	adc a,h			;3252   ; el acarreo pasa a H
	sub l			;3253   ; sin contar L dos veces
	ld h,a			;3254   ; H, ya sumado: HL listo
	ld bc,00007h		;3255   ; 7 bytes
	ldir		;3258   ; copia BC bytes de HL a DE
	ld a,(hl)			;325a   ; lee el byte que toca
	add a,080h		;325b   ; A + 0x80
	ld (de),a			;325d   ; lo guarda donde apunta DE
	ret			;325e   ; fin de un_favorito

; ----------------------------------------------------------------------
; DATOS textos_de_la_presentacion: Textos de la presentacion
;   0x325f..0x32a1  (66 bytes)
DATA_textos_de_la_presentacion:
	defb 003h,017h,047h,043h,055h,041h,04ch,051h,055h,049h,045h,052h,020h,054h,045h,043h	; 325f  ..GCUALQUIER TEC
	defb 04ch,041h,020h,050h,041h,052h,041h,020h,04ah,055h,047h,041h,0d2h,0ffh,007h,002h	; 326f  LA PARA JUGA....
	defb 047h,045h,054h,041h,050h,041h,020h,043h,04fh,04eh,054h,052h,041h,052h,045h,04ch	; 327f  GETAPA CONTRAREL
	defb 04fh,0cah,005h,004h,00fh,046h,041h,056h,04fh,052h,049h,054h,04fh,053h,0bah,007h	; 328f  O....FAVORITOS..
	defb 006h,017h	; 329f

; ----------------------------------------------------------------------
; DATOS favoritos_en_letras: Favoritos en letras
;   0x32a1..0x32ec  (75 bytes)
DATA_favoritos_en_letras:
	defb 030h,031h,032h,033h,034h,035h,036h,0b7h,007h,008h,017h,030h,031h,032h,033h,034h	; 32a1  0123456....01234
	defb 035h,036h,0b7h,007h,00ah,017h,030h,031h,032h,033h,034h,035h,036h,0b7h,00fh,00eh	; 32b1  56....0123456...
	defb 00eh,048h,041h,053h,020h,044h,045h,020h,045h,04eh,054h,052h,041h,0d2h,00fh,010h	; 32c1  .HAS DE ENTRA...
	defb 00eh,045h,04eh,054h,052h,045h,020h,04ch,04fh,053h,020h,053h,045h,049h,0d3h,00fh	; 32d1  .ENTRE LOS SEI..
	defb 012h,00eh,050h,052h,049h,04dh,045h,052h,04fh,0d3h,0ffh	; 32e1  ..PRIMERO..

; ======================================================================
; CODIGO 0x32ec..0x33ec  (256 bytes)
; ======================================================================


suma_a_la_general:		; Suma a la general
	ld ix,01075h		;32ec   ; los puestos en la contrarreloj
	ld b,008h		;32f0   ; 8 vueltas
un_corredor_de_la_general:		; Un corredor de la general
	push bc			;32f2   ; guarda BC mientras llama a busca_un_corredor
	ld a,(ix+000h)		;32f3
	and a			;32f6   ; mira si A es cero
	jr z,otro_corredor_de_la_general		;32f7   ; si: otro corredor de la general
	dec a			;32f9
	ld c,a			;32fa
	ld hl,01bfeh		;32fb   ; la lista del parcial
	call busca_un_corredor		;32fe   ; C, cual
	inc hl			;3301   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;3302   ; E, byte bajo de la direccion leida
	inc hl			;3303   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;3304   ; D, byte alto: los tiempos de la general
	ld l,c			;3305
	ld h,000h		;3306   ; H a cero, para multiplicar solo L
	add hl,hl			;3308   ; x 2: D, byte alto: los tiempos de la general
	ld bc,0100fh		;3309   ; los tiempos de la general
	add hl,bc			;330c   ; HL + los tiempos de la general
	ld (hl),e			;330d   ; guarda E en los tiempos de la general
	inc hl			;330e   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;330f   ; guarda D en los tiempos de la general
otro_corredor_de_la_general:		; Otro corredor de la general
	inc ix		;3310   ; IX al byte siguiente
	pop bc			;3312   ; BC otra vez: la lista del parcial
	djnz un_corredor_de_la_general		;3313   ; repite desde 0x32F2, 8 vueltas
	ld c,050h		;3315
	ld hl,01bfeh		;3317   ; la lista del parcial
	call busca_un_corredor		;331a   ; C, cual
	inc hl			;331d   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;331e   ; E, byte bajo: tu tiempo de la general
	inc hl			;331f   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;3320   ; D, byte alto: tu tiempo de la general
	ld (0101fh),de		;3321   ; guarda tu tiempo de la general
	ld ix,0100fh		;3325   ; los tiempos de la general
	call pasa_la_general_a_la_lista		;3329   ; pasa la general a la lista
	ld ix,01c22h		;332c   ; la lista del final
	call ordena_los_tiempos		;3330   ; por burbuja
	ret			;3333   ; fin de otro_corredor_de_la_general
pasa_la_general_a_la_lista:		; Pasa la general a la lista
	ld iy,01c22h		;3334   ; la lista del final
	ld b,008h		;3338   ; 8 vueltas
	ld c,000h		;333a   ; 0, para quien es
uno_a_la_lista:		; Uno a la lista
	ld l,(ix+000h)		;333c
	ld h,(ix+001h)		;333f
	ld (iy+001h),l		;3342   ; guarda su marca
	ld (iy+002h),h		;3345   ; guarda su marca, byte alto
	ld (iy+000h),c		;3348   ; guarda quien es
	ld (iy+003h),000h		;334b   ; separador, a cero
	inc c			;334f
	ld de,00004h		;3350   ; 4: para sumarlo
	add iy,de		;3353   ; IY, 4 mas: a lo que sigue
	ld de,00002h		;3355   ; 2: para sumarlo
	add ix,de		;3358   ; IX, 2 mas: a lo que sigue
	djnz uno_a_la_lista		;335a   ; repite desde 0x333C, 8 vueltas: su marca
	ld c,050h		;335c   ; 0x50, para quien es
	ld l,(ix+000h)		;335e
	ld h,(ix+001h)		;3361
	ld (iy+001h),l		;3364   ; guarda su marca
	ld (iy+002h),h		;3367   ; guarda su marca, byte alto
	ld (iy+000h),c		;336a   ; guarda quien es
	ld (iy+003h),048h		;336d   ; separador: 0x48
	ld a,009h		;3371   ; 9, para cuantos hay que ordenar
	ld (03534h),a		;3373   ; guarda cuantos hay que ordenar
	ret			;3376   ; fin de uno_a_la_lista
textos_de_los_nueve:		; Textos de los nueve
	ld ix,01c22h		;3377   ; la lista del final
	ld b,009h		;337b   ; 9 vueltas
	ld c,000h		;337d
una_linea_de_la_general:		; Una linea de la general
	push bc			;337f   ; guarda BC mientras llama a segundos_a_minutos y escribe_los_textos
	ld iy,03406h		;3380   ; linea de la general
	ld a,c			;3384
	add a,031h		;3385   ; A + 0x31
	ld (iy+003h),a		;3387
	ld a,c			;338a
	add a,a			;338b   ; cuatro letras mas abajo, dos lineas por corredor
	add a,003h		;338c   ; A + 3
	ld (iy+001h),a		;338e
	ld a,007h		;3391   ; 7 menos C
	srl c		;3393   ; entre 2: cuatro letras mas abajo
	sub c			;3395   ; 7 menos C - C
	add a,008h		;3396   ; A + 8
	ld (iy+002h),a		;3398
	ld hl,01061h		;339b   ; tu nombre
	ld a,(ix+000h)		;339e   ; quien es
	cp 050h		;33a1   ; quien es: 0x50?
	jr z,nombre_y_tiempo		;33a3   ; si: nombre y tiempo
	ld l,a			;33a5   ; quien es, a L
	ld h,000h		;33a6   ; H a cero, para multiplicar solo L
	add hl,hl			;33a8   ; x 8: quien es
	add hl,hl			;33a9   ; x 8: quien es
	add hl,hl			;33aa   ; HL x 2, y ya esta
	ld bc,01021h		;33ab   ; los nombres
	add hl,bc			;33ae   ; HL + los nombres
nombre_y_tiempo:		; Nombre y tiempo
	ex de,hl			;33af   ; HL pasa a DE, y al reves
	push iy		;33b0   ; IY pasa a HL
	pop hl			;33b2   ; y ya esta en HL
	ld bc,00006h		;33b3   ; 6: para sumarlo
	add hl,bc			;33b6   ; HL + 6: para sumarlo
	ex de,hl			;33b7   ; HL pasa a DE, y al reves
	ld bc,00008h		;33b8   ; 8 bytes
	ldir		;33bb   ; copia BC bytes de HL a DE
	ld l,(ix+001h)		;33bd   ; su marca
	ld h,(ix+002h)		;33c0   ; su marca, byte alto
	call segundos_a_minutos		;33c3   ; segundos a minutos
	ld (iy+014h),d		;33c6
	ld (iy+015h),e		;33c9
	ld (iy+01ah),b		;33cc
	ld (iy+01bh),c		;33cf
	ld bc,00004h		;33d2   ; 4: para sumarlo
	add ix,bc		;33d5   ; IX, 4 mas: a lo que sigue
	ld bc,00020h		;33d7   ; 32: para sumarlo
	add iy,bc		;33da   ; IY, 32 mas: a lo que sigue
	push ix		;33dc   ; guarda IX mientras llama a escribe_los_textos
	ld ix,03406h		;33de   ; linea de la general
	call escribe_los_textos		;33e2   ; columna, linea y texto, hasta un 0xFF
	pop ix		;33e5   ; IX otra vez, como en 0x33DC
	pop bc			;33e7   ; BC otra vez, como en 0x337F
	inc c			;33e8
	djnz una_linea_de_la_general		;33e9   ; repite desde 0x337F, 9 vueltas: linea de la general
	ret			;33eb   ; fin de nombre_y_tiempo

; ----------------------------------------------------------------------
; DATOS titulo_de_la_general: Titulo de la general
;   0x33ec..0x3406  (26 bytes)
DATA_titulo_de_la_general:
	defb 005h,001h,045h,043h,04ch,041h,053h,049h,046h,049h,043h,041h,043h,049h,04fh,04eh	; 33ec  ..ECLASIFICACION
	defb 020h,020h,047h,045h,04eh,045h,052h,041h,0cch,0ffh	; 33fc    GENERA..

; ----------------------------------------------------------------------
; DATOS linea_de_la_general: Linea de la general
;   0x3406..0x3427  (33 bytes)
DATA_linea_de_la_general:
	defb 002h,003h,04fh,031h,020h,020h,058h,058h,058h,058h,058h,058h,058h,058h,020h,020h	; 3406  ..O1  XXXXXXXX  
	defb 043h,04fh,04eh,020h,058h,058h,04dh,049h,04eh,020h,058h,058h,053h,045h,047h,0a0h	; 3416  CON XXMIN XXSEG.
	defb 0ffh	; 3426

; ======================================================================
; CODIGO 0x3427..0x3443  (28 bytes)
; ======================================================================


sale_de_la_etapa:		; Devuelve los registros y vuelve al lector
	call calla_la_musica		;3427   ; calla la musica
	ld a,007h		;342a
	call color_del_borde_del_spectrum		;342c   ; color del borde del spectrum
	xor a			;342f   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;3430   ; borra los puntos y pone el color A
	di			;3433   ; sin interrupciones mientras: la pila del lector
	ld sp,(01b09h)		;3434   ; la pila del lector
	pop af			;3438   ; saca A y banderas, que se guardo antes de llegar aqui
	ex af,af'			;3439   ; guarda A en el otro juego
	pop bc			;343a   ; saca BC, que se guardo antes de llegar aqui
	pop de			;343b   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;343c   ; saca HL, que se guardo antes de llegar aqui
	exx			;343d   ; cambia al otro juego de registros
	pop iy		;343e   ; saca IY, que se guardo antes de llegar aqui
	pop ix		;3440   ; saca IX, que se guardo antes de llegar aqui
	ret			;3442   ; fin de sale_de_la_etapa

; ----------------------------------------------------------------------
; DATOS suelto_3443: Suelto 3443
;   0x3443..0x3446  (3 bytes)
DATA_suelto_3443:
	defb 0c3h,006h,012h	; 3443

; ======================================================================
; CODIGO 0x3446..0x3459  (19 bytes)
; ======================================================================


mira_los_puestos:		; Mira los puestos
	ld a,(0345dh)		;3446   ; tu puesto
	ld (0345ch),a		;3449   ; guarda tu puesto de antes
	call en_que_tramo_se_esta		;344c   ; antes del parcial, entre los dos, o al final
	call ordena_la_lista_del_tramo		;344f   ; ordena la lista del tramo
	call busca_tu_puesto		;3452   ; busca tu puesto
	call locutor		;3455   ; el mensaje de abajo
	ret			;3458   ; fin de mira_los_puestos

; ----------------------------------------------------------------------
; DATOS tramo_y_puestos: Tramo y puestos
;   0x3459..0x345e  (5 bytes)
DATA_tramo_y_puestos:
	defb 000h,030h,0ffh,0ffh,014h	; 3459

; ======================================================================
; CODIGO 0x345e..0x34b8  (90 bytes)
; ======================================================================


en_que_tramo_se_esta:		; Antes del parcial, entre los dos, o al final
	ld ix,01c22h		;345e   ; la lista del final
	ld a,(03459h)		;3462   ; en que tramo se esta
	and a			;3465   ; es cero? (en que tramo se esta)
	jr nz,antes_de_la_meta		;3466   ; no: antes de la meta
	ld bc,00400h		;3468   ; 1024: para restarlo
	ld hl,(024a4h)		;346b   ; lo que falta para la meta
	sbc hl,bc		;346e   ; lo que falta para la meta - 1024: para restarlo
	jr nc,apunta_tu_tiempo		;3470   ; no: apunta tu tiempo
	ld a,001h		;3472   ; 1, para en que tramo se esta
	ld (03459h),a		;3474   ; guarda en que tramo se esta
	jr apunta_tu_tiempo		;3477   ; apunta tu tiempo
antes_de_la_meta:		; Antes de la meta
	cp 001h		;3479   ; 1?
	jr nz,en_la_meta		;347b   ; no: en la meta
	ld bc,003c0h		;347d   ; 960: para restarlo
	ld hl,(024a4h)		;3480   ; lo que falta para la meta
	sbc hl,bc		;3483   ; lo que falta para la meta - 960: para restarlo
	jr nc,apunta_tu_tiempo		;3485   ; no: apunta tu tiempo
	ld a,002h		;3487   ; 2, para en que tramo se esta
	ld (03459h),a		;3489   ; guarda en que tramo se esta
	jr apunta_tu_tiempo		;348c   ; apunta tu tiempo
en_la_meta:		; En la meta
	ld ix,01bfeh		;348e   ; la lista del parcial
	ld bc,00030h		;3492   ; 48: para restarlo
	ld hl,(024a4h)		;3495   ; lo que falta para la meta
	sbc hl,bc		;3498   ; lo que falta para la meta - 48: para restarlo
	jr nc,apunta_tu_tiempo		;349a   ; no: apunta tu tiempo
	ld a,003h		;349c   ; 3, para en que tramo se esta
	ld (03459h),a		;349e   ; guarda en que tramo se esta
apunta_tu_tiempo:		; Apunta tu tiempo
	ld (034b8h),ix		;34a1   ; guarda la lista del tramo
	ld a,(03459h)		;34a5   ; en que tramo se esta
	and 001h		;34a8   ; en que tramo se esta: solo los bits de 1
	jr nz,tramo_sin_marcas		;34aa   ; no: tramo sin marcas
	call busca_tu_puesto		;34ac   ; busca tu puesto
	inc hl			;34af   ; HL al byte siguiente, que es el que toca
	ld de,(0185ah)		;34b0   ; los segundos del mejor
	ld (hl),e			;34b4   ; guarda los segundos del mejor, byte bajo
	inc hl			;34b5   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;34b6   ; guarda los segundos del mejor, byte alto
tramo_sin_marcas:		; Tramo sin marcas
	ret			;34b7   ; a mitad de tramo no se apunta nada

; ----------------------------------------------------------------------
; DATOS lista_del_tramo: Lista del tramo
;   0x34b8..0x34ba  (2 bytes)
DATA_lista_del_tramo:
	defb 022h,01ch	; 34b8

; ======================================================================
; CODIGO 0x34ba..0x3532  (120 bytes)
; ======================================================================


ordena_la_lista_del_tramo:		; Ordena la lista del tramo
	ld ix,(034b8h)		;34ba   ; la lista del tramo
ordena_nueve:		; Ordena nueve
	ld a,009h		;34be   ; 9, para cuantos hay que ordenar
	ld (03534h),a		;34c0   ; guarda cuantos hay que ordenar
ordena_los_tiempos:		; Por burbuja: cuatro bytes por corredor
	ld a,(03534h)		;34c3   ; cuantos hay que ordenar
	dec a			;34c6   ; cuantos hay que ordenar - 1
	ld c,a			;34c7   ; cuantos hay que ordenar, a C
	sla c		;34c8   ; cuantos hay que ordenar: x 2
	sla c		;34ca   ; cuantos hay que ordenar: x 2
	ld b,000h		;34cc   ; 0 vueltas
	add ix,bc		;34ce   ; IX + BC
	xor a			;34d0   ; A a cero, para las pasadas de ordenar
	ld (03532h),a		;34d1   ; guarda las pasadas de ordenar
	ld a,(03534h)		;34d4   ; cuantos hay que ordenar
	ld b,a			;34d7   ; cuantos hay que ordenar, a B
	dec b			;34d8   ; cuantos hay que ordenar - 1
una_pasada:		; Una pasada
	push bc			;34d9   ; guarda BC mientras llama a cambia_dos
	push ix		;34da   ; IX pasa a IY
	pop iy		;34dc   ; y ya esta en IY
	ld bc,0fffch		;34de   ; 4 menos, al sumarlo
	add iy,bc		;34e1   ; IY, 4 menos: a lo que sigue
	ld a,(03532h)		;34e3   ; las pasadas de ordenar
	inc a			;34e6   ; las pasadas de ordenar + 1
	ld c,a			;34e7   ; las pasadas de ordenar, a C
	ld a,(03534h)		;34e8   ; cuantos hay que ordenar
	sub c			;34eb   ; cuantos hay que ordenar - las pasadas de ordenar
	ld b,a			;34ec   ; cuantos hay que ordenar - las pasadas de ordenar, a B
compara_dos:		; Compara dos
	push bc			;34ed   ; guarda BC mientras llama a cambia_dos
	ld l,(ix+001h)		;34ee   ; su marca
	ld h,(ix+002h)		;34f1   ; su marca, byte alto
	ld e,(iy+001h)		;34f4   ; su marca
	ld d,(iy+002h)		;34f7   ; su marca, byte alto
	sbc hl,de		;34fa   ; HL - DE
	jr nc,otra_pareja		;34fc   ; no: otra pareja
	call cambia_dos		;34fe   ; cambia dos
otra_pareja:		; Otra pareja
	ld a,(03533h)		;3501   ; las parejas miradas
	inc a			;3504   ; las parejas miradas + 1
	ld (03533h),a		;3505   ; guarda las parejas miradas
	ld bc,0fffch		;3508   ; 4 menos, al sumarlo
	add iy,bc		;350b   ; IY, 4 menos: a lo que sigue
	pop bc			;350d   ; BC otra vez: las pasadas de ordenar
	djnz compara_dos		;350e   ; repite desde 0x34ED, B vueltas: su marca
	ld a,(03532h)		;3510   ; las pasadas de ordenar
	inc a			;3513   ; las pasadas de ordenar + 1
	ld (03532h),a		;3514   ; guarda las pasadas de ordenar
	ld bc,0fffch		;3517   ; 4 menos, al sumarlo
	add ix,bc		;351a   ; IX, 4 menos: a lo que sigue
	pop bc			;351c   ; BC otra vez, como en 0x34D9
	djnz una_pasada		;351d   ; repite desde 0x34D9, B vueltas
	ret			;351f   ; fin de otra_pareja
cambia_dos:		; Cambia dos
	push ix		;3520   ; IX pasa a HL
	pop hl			;3522   ; y ya esta en HL
	push iy		;3523   ; IY pasa a DE
	pop de			;3525   ; y ya esta en DE
	ld b,004h		;3526   ; 4 vueltas
cambia_un_byte:		; Cambia un byte
	ld c,(hl)			;3528
	ld a,(de)			;3529   ; lee el byte que toca
	ld (hl),a			;352a   ; lo guarda donde apunta HL
	ld a,c			;352b
	ld (de),a			;352c   ; lo guarda donde apunta DE
	inc hl			;352d   ; HL al byte siguiente, para la proxima
	inc de			;352e   ; DE al byte siguiente, para la proxima
	djnz cambia_un_byte		;352f   ; repite desde 0x3528, 4 vueltas
	ret			;3531   ; fin de cambia_un_byte

; ----------------------------------------------------------------------
; DATOS cuentas_de_ordenar: Cuentas de ordenar
;   0x3532..0x3535  (3 bytes)
DATA_cuentas_de_ordenar:
	defb 000h,000h,000h	; 3532

; ======================================================================
; CODIGO 0x3535..0x35a3  (110 bytes)
; ======================================================================


busca_tu_puesto:		; Busca tu puesto
	ld c,050h		;3535
	call busca_en_el_tramo		;3537   ; busca en el tramo
	ld (0345dh),a		;353a   ; guarda tu puesto
	ret			;353d   ; fin de busca_tu_puesto
busca_en_el_tramo:		; Busca en el tramo
	ld hl,(034b8h)		;353e   ; la lista del tramo
busca_un_corredor:		; C, cual; A, su puesto
	ld b,009h		;3541   ; 9 vueltas
	ld de,00004h		;3543   ; 4: para sumarlo
mira_uno:		; Mira uno
	ld a,(hl)			;3546   ; lee la lista del tramo
	cp c			;3547
	jr z,puesto_encontrado		;3548   ; si: puesto encontrado
	add hl,de			;354a   ; HL + DE
	djnz mira_uno		;354b   ; repite desde 0x3546, 9 vueltas
puesto_encontrado:		; Puesto encontrado
	ld a,009h		;354d   ; 9 menos B
	sub b			;354f   ; 9 menos B - B
	ret			;3550   ; fin de puesto_encontrado
locutor:		; El mensaje de abajo: manda el mas importante
	call elige_el_mensaje		;3551   ; segun el tramo
	and a			;3554   ; es cero? (segun el tramo)
	jr z,cuenta_del_mensaje		;3555   ; si: cuenta del mensaje
	ld b,a			;3557
	ld a,(035a5h)		;3558   ; lo que manda el mensaje
	cp c			;355b   ; lo que manda el mensaje, contra C
	jr c,cuenta_del_mensaje		;355c   ; si: cuenta del mensaje
	jr z,cuenta_del_mensaje		;355e   ; si: cuenta del mensaje
	call no_repite_el_mensaje		;3560   ; no repite el mensaje
	and a			;3563   ; es cero? (no repite el mensaje)
	jr z,cuenta_del_mensaje		;3564   ; si: cuenta del mensaje
	ld a,c			;3566
	ld (035a5h),a		;3567   ; guarda lo que manda el mensaje
	ld a,b			;356a
	ld (035a3h),a		;356b   ; guarda lo que le queda al mensaje
	ld (035a6h),hl		;356e   ; guarda el mensaje
	xor a			;3571   ; A a cero, para si el mensaje ya esta puesto
	ld (035a4h),a		;3572   ; guarda si el mensaje ya esta puesto
cuenta_del_mensaje:		; Cuenta del mensaje
	ld a,(035a3h)		;3575   ; lo que le queda al mensaje
	sub 001h		;3578   ; lo que le queda al mensaje - 1
	jr nc,ensenia_el_mensaje		;357a   ; no: ensenia el mensaje
	ld hl,035bah		;357c   ; fila, columna, color y texto
	ld (035a6h),hl		;357f   ; guarda el mensaje
	ld a,00ah		;3582   ; 0x0A, para lo que manda el mensaje
	ld (035a5h),a		;3584   ; guarda lo que manda el mensaje
	xor a			;3587   ; A a cero, para si el mensaje ya esta puesto
	ld (035a4h),a		;3588   ; guarda si el mensaje ya esta puesto
	ld a,0ffh		;358b   ; 0xFF, para lo que le queda al mensaje
ensenia_el_mensaje:		; Ensenia el mensaje
	ld (035a3h),a		;358d   ; guarda lo que le queda al mensaje
	ld a,(035a4h)		;3590   ; si el mensaje ya esta puesto
	and a			;3593   ; es cero? (si el mensaje ya esta puesto)
	jr nz,mensaje_ya_puesto		;3594   ; no: mensaje ya puesto
	ld de,(035a6h)		;3596   ; el mensaje
	call escribe_el_mensaje		;359a   ; escribe el mensaje
	ld a,001h		;359d   ; 1, para si el mensaje ya esta puesto
	ld (035a4h),a		;359f   ; guarda si el mensaje ya esta puesto
mensaje_ya_puesto:		; Mensaje ya puesto
	ret			;35a2   ; sigue el que estaba

; ----------------------------------------------------------------------
; DATOS mensaje_del_locutor: Cuanto le queda, si esta puesto, lo que manda y
;   cual es
;   0x35a3..0x35a8  (5 bytes)
DATA_mensaje_del_locutor:
	defb 000h,000h,00ah,0bah,035h	; 35a3

; ======================================================================
; CODIGO 0x35a8..0x35b8  (16 bytes)
; ======================================================================


no_repite_el_mensaje:		; No repite el mensaje
	ex de,hl			;35a8   ; HL pasa a DE, y al reves
	ld hl,(035b8h)		;35a9   ; el mensaje de antes
	and a			;35ac   ; quita el acarreo antes de restar
	sbc hl,de		;35ad   ; el mensaje de antes - DE
	jr z,mensaje_repetido		;35af   ; si: mensaje repetido
	ex de,hl			;35b1   ; HL pasa a DE: el mensaje de antes
	ld (035b8h),hl		;35b2   ; guarda el mensaje de antes
	ret			;35b5   ; fin de no_repite_el_mensaje
mensaje_repetido:		; Mensaje repetido
	xor a			;35b6   ; A a cero y Z
	ret			;35b7   ; sale con A a cero y Z de mensaje_repetido

; ----------------------------------------------------------------------
; DATOS mensaje_de_antes: Mensaje de antes
;   0x35b8..0x35ba  (2 bytes)
DATA_mensaje_de_antes:
	defb 000h,000h	; 35b8

; ----------------------------------------------------------------------
; DATOS mensajes_del_locutor: Fila, columna, color y texto
;   0x35ba..0x385a  (672 bytes)
DATA_mensajes_del_locutor:
	defb 002h,017h,047h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 35ba  ..G             
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0ffh	; 35ca                 .
	defb 002h,017h,047h,020h,056h,041h,053h,020h,050h,04fh,052h,020h,045h,04ch,020h,030h	; 35da  ..G VAS POR EL 0
	defb 031h,032h,033h,034h,035h,036h,020h,050h,041h,052h,043h,049h,041h,04ch,020h,0ffh	; 35ea  123456 PARCIAL .
	defb 002h,017h,047h,045h,04ch,020h,04dh,045h,04ah,04fh,052h,020h,050h,041h,052h,043h	; 35fa  ..GEL MEJOR PARC
	defb 049h,041h,04ch,020h,045h,053h,020h,030h,031h,032h,033h,034h,035h,036h,037h,0ffh	; 360a  IAL ES 01234567.
	defb 002h,017h,047h,020h,020h,020h,020h,020h,020h,041h,052h,052h,041h,04eh,043h,041h	; 361a  ..G      ARRANCA
	defb 020h,04dh,055h,043h,048h,041h,043h,048h,04fh,020h,020h,020h,020h,020h,020h,0ffh	; 362a   MUCHACHO      .
	defb 002h,017h,047h,020h,020h,020h,020h,020h,020h,020h,020h,056h,041h,053h,020h,04dh	; 363a  ..G        VAS M
	defb 055h,059h,020h,04ch,045h,04eh,054h,04fh,020h,020h,020h,020h,020h,020h,020h,0ffh	; 364a  UY LENTO       .
	defb 002h,017h,047h,020h,020h,020h,020h,020h,055h,04eh,041h,020h,042h,055h,045h,04eh	; 365a  ..G     UNA BUEN
	defb 041h,020h,056h,045h,04ch,04fh,043h,049h,044h,041h,044h,020h,020h,020h,020h,0ffh	; 366a  A VELOCIDAD    .
	defb 002h,017h,047h,020h,020h,020h,055h,04eh,041h,020h,056h,045h,04ch,04fh,043h,049h	; 367a  ..G   UNA VELOCI
	defb 044h,041h,044h,020h,04dh,041h,047h,04eh,049h,046h,049h,043h,041h,020h,020h,0ffh	; 368a  DAD MAGNIFICA  .
	defb 002h,017h,047h,020h,050h,041h,053h,041h,053h,054h,045h,020h,045h,04ch,020h,043h	; 369a  ..G PASASTE EL C
	defb 04fh,04eh,054h,052h,04fh,04ch,020h,050h,041h,052h,043h,049h,041h,04ch,020h,0ffh	; 36aa  ONTROL PARCIAL .
	defb 002h,017h,047h,020h,020h,054h,049h,045h,04eh,045h,053h,020h,045h,04ch,020h,030h	; 36ba  ..G  TIENES EL 0
	defb 031h,032h,033h,034h,035h,036h,020h,054h,049h,045h,04dh,050h,04fh,020h,020h,0ffh	; 36ca  123456 TIEMPO  .
	defb 002h,017h,047h,04ch,055h,043h,048h,041h,053h,020h,050h,04fh,052h,020h,045h,04ch	; 36da  ..GLUCHAS POR EL
	defb 020h,030h,031h,032h,033h,034h,035h,036h,020h,050h,055h,045h,053h,054h,04fh,0ffh	; 36ea   0123456 PUESTO.
	defb 002h,017h,047h,020h,020h,020h,050h,055h,045h,044h,045h,053h,020h,053h,045h,052h	; 36fa  ..G   PUEDES SER
	defb 020h,045h,04ch,020h,056h,045h,04eh,043h,045h,044h,04fh,052h,020h,020h,020h,0ffh	; 370a   EL VENCEDOR   .
	defb 002h,017h,047h,020h,020h,020h,020h,020h,04ch,04ch,045h,047h,041h,052h,041h,053h	; 371a  ..G     LLEGARAS
	defb 020h,045h,04ch,020h,055h,04ch,054h,049h,04dh,04fh,020h,020h,020h,020h,020h,0ffh	; 372a   EL ULTIMO     .
	defb 002h,017h,047h,020h,045h,04ch,020h,04dh,045h,04ah,04fh,052h,020h,054h,049h,045h	; 373a  ..G EL MEJOR TIE
	defb 04dh,050h,04fh,020h,045h,053h,020h,030h,031h,032h,033h,034h,035h,036h,037h,0ffh	; 374a  MPO ES 01234567.
	defb 002h,017h,047h,020h,054h,049h,045h,04eh,045h,053h,020h,058h,058h,020h,053h,045h	; 375a  ..G TIENES XX SE
	defb 047h,053h,020h,050h,041h,052h,041h,020h,056h,045h,04eh,043h,045h,052h,020h,0ffh	; 376a  GS PARA VENCER .
	defb 002h,017h,047h,020h,020h,045h,04ch,020h,050h,052h,049h,04dh,045h,052h,04fh,020h	; 377a  ..G  EL PRIMERO 
	defb 054h,045h,020h,053h,041h,043h,041h,020h,058h,058h,03ah,058h,058h,020h,020h,0ffh	; 378a  TE SACA XX:XX  .
	defb 002h,017h,047h,020h,020h,020h,048h,041h,053h,020h,04ch,04ch,045h,047h,041h,044h	; 379a  ..G   HAS LLEGAD
	defb 04fh,020h,045h,04ch,020h,030h,031h,032h,033h,034h,035h,036h,020h,020h,020h,0ffh	; 37aa  O EL 0123456   .
	defb 002h,017h,047h,020h,020h,020h,020h,020h,020h,045h,052h,045h,053h,020h,045h,04ch	; 37ba  ..G      ERES EL
	defb 020h,056h,045h,04eh,043h,045h,044h,04fh,052h,020h,020h,020h,020h,020h,020h,0ffh	; 37ca   VENCEDOR      .
	defb 002h,017h,047h,020h,048h,041h,020h,04ch,04ch,045h,047h,041h,044h,04fh,020h,030h	; 37da  ..G HA LLEGADO 0
	defb 031h,032h,033h,034h,035h,036h,037h,020h,030h,031h,032h,033h,034h,035h,036h,0ffh	; 37ea  1234567 0123456.
	defb 002h,017h,047h,020h,020h,020h,020h,041h,048h,04fh,052h,041h,020h,053h,041h,04ch	; 37fa  ..G    AHORA SAL
	defb 045h,020h,030h,031h,032h,033h,034h,035h,036h,037h,020h,020h,020h,020h,020h,0ffh	; 380a  E 01234567     .
	defb 002h,017h,047h,020h,020h,048h,041h,053h,020h,041h,04ch,043h,041h,04eh,05ah,041h	; 381a  ..G  HAS ALCANZA
	defb 044h,04fh,020h,041h,020h,030h,031h,032h,033h,034h,035h,036h,037h,020h,020h,0ffh	; 382a  DO A 01234567  .
	defb 002h,017h,047h,020h,020h,020h,054h,045h,020h,048h,041h,020h,053h,055h,050h,045h	; 383a  ..G   TE HA SUPE
	defb 052h,041h,044h,04fh,020h,030h,031h,032h,033h,034h,035h,036h,037h,020h,020h,0ffh	; 384a  RADO 01234567  .

; ----------------------------------------------------------------------
; DATOS puestos_en_letras_o: Primero, segundo...
;   0x385a..0x38a2  (72 bytes)
DATA_puestos_en_letras_o:
	defb 050h,052h,049h,04dh,045h,052h,04fh,020h,053h,045h,047h,055h,04eh,044h,04fh,020h	; 385a  PRIMERO SEGUNDO 
	defb 054h,045h,052h,043h,045h,052h,04fh,020h,043h,055h,041h,052h,054h,04fh,020h,020h	; 386a  TERCERO CUARTO  
	defb 051h,055h,049h,04eh,054h,04fh,020h,020h,053h,045h,058h,054h,04fh,020h,020h,020h	; 387a  QUINTO  SEXTO   
	defb 053h,045h,050h,054h,049h,04dh,04fh,020h,04fh,043h,054h,041h,056h,04fh,020h,020h	; 388a  SEPTIMO OCTAVO  
	defb 055h,04ch,054h,049h,04dh,04fh,020h,020h	; 389a  ULTIMO  

; ----------------------------------------------------------------------
; DATOS puestos_en_letras: Primer, segundo...
;   0x38a2..0x38ea  (72 bytes)
DATA_puestos_en_letras:
	defb 050h,052h,049h,04dh,045h,052h,020h,020h,053h,045h,047h,055h,04eh,044h,04fh,020h	; 38a2  PRIMER  SEGUNDO 
	defb 054h,045h,052h,043h,045h,052h,020h,020h,043h,055h,041h,052h,054h,04fh,020h,020h	; 38b2  TERCER  CUARTO  
	defb 051h,055h,049h,04eh,054h,04fh,020h,020h,053h,045h,058h,054h,04fh,020h,020h,020h	; 38c2  QUINTO  SEXTO   
	defb 053h,045h,050h,054h,049h,04dh,04fh,020h,04fh,043h,054h,041h,056h,04fh,020h,020h	; 38d2  SEPTIMO OCTAVO  
	defb 055h,04ch,054h,049h,04dh,04fh,020h,020h	; 38e2  ULTIMO  

; ----------------------------------------------------------------------
; DATOS puesto_elegido: Puesto elegido
;   0x38ea..0x38f2  (8 bytes)
DATA_puesto_elegido:
	defb 050h,052h,049h,04dh,045h,052h,04fh,020h	; 38ea  PRIMERO 

; ======================================================================
; CODIGO 0x38f2..0x3bda  (744 bytes)
; ======================================================================


elige_el_mensaje:		; Segun el tramo
	ld a,(03459h)		;38f2   ; en que tramo se esta
	cp 001h		;38f5   ; en que tramo se esta: 1?
	jp z,mensaje_del_parcial		;38f7   ; si: mensaje del parcial
	cp 002h		;38fa   ; en que tramo se esta: 2?
	jp z,mensajes_despues_del_parcial		;38fc   ; si: mensajes despues del parcial
	cp 003h		;38ff   ; en que tramo se esta: 3?
	jp z,mensaje_de_la_meta		;3901   ; si: mensaje de la meta
	call mensajes_de_los_rivales		;3904   ; adelantas a alguien, o te adelantan
	and a			;3907   ; es cero? (adelantas a alguien, o te adelantan)
	ret nz			;3908   ; sale de elige_el_mensaje si no es cero: adelantas a alguien, o te adelantan
	call nada_que_hacer		;3909   ; un ret
	ld a,(0345dh)		;390c   ; tu puesto
	ld c,a			;390f   ; tu puesto, a C
	ld a,(0345ch)		;3910   ; tu puesto de antes
	ld b,a			;3913   ; tu puesto de antes, a B
	sub c			;3914   ; tu puesto de antes - tu puesto
	jr nz,has_cambiado_de_puesto		;3915   ; no: has cambiado de puesto
	call al_azar_2		;3917   ; con el registro R
	and 007h		;391a   ; A: solo los bits de 7
	jr nz,sin_mensaje		;391c   ; no: sin mensaje
	call al_azar_2		;391e   ; con el registro R
	and 007h		;3921   ; A: solo los bits de 7
	cp 004h		;3923   ; 4?
	jr c,dice_como_vas		;3925   ; si: dice como vas
	cp 007h		;3927   ; 7?
	jr nz,dice_tu_puesto		;3929   ; no: dice tu puesto
	ld e,002h		;392b
	ld c,000h		;392d
	call busca_un_favorito_cerca		;392f   ; busca un favorito cerca
	ld a,(03c25h)		;3932   ; si hay un favorito cerca
	and a			;3935   ; es cero? (si hay un favorito cerca)
	jr z,sin_mensaje		;3936   ; si: sin mensaje
	ld hl,03c27h		;3938   ; su nombre
	ld de,03611h		;393b
	ld bc,00008h		;393e   ; 8 bytes
	ldir		;3941   ; copia su nombre
	ld hl,035fah		;3943
	ld a,01eh		;3946
	ld c,009h		;3948
	ret			;394a   ; fin de elige_el_mensaje
sin_mensaje:		; Sin mensaje
	xor a			;394b   ; A a cero y Z
	ret			;394c   ; sale con A a cero y Z de sin_mensaje
has_cambiado_de_puesto:		; Has cambiado de puesto
	ld hl,00000h		;394d
	ld (035b8h),hl		;3950   ; guarda el mensaje de antes
dice_tu_puesto:		; Dice tu puesto
	ld hl,(024a4h)		;3953   ; lo que falta para la meta
	ld de,00600h		;3956   ; 1536: para restarlo
	and a			;3959   ; quita el acarreo antes de restar
	sbc hl,de		;395a   ; lo que falta para la meta - 1536: para restarlo
	jr nc,sin_mensaje		;395c   ; no: sin mensaje
	ld bc,038a2h		;395e
	call texto_de_tu_puesto		;3961   ; texto de tu puesto
	ld hl,038eah		;3964   ; puesto elegido
	ld de,035e9h		;3967
	ld bc,00007h		;396a   ; 7 bytes
	ldir		;396d   ; copia puesto elegido
	ld hl,035dah		;396f
	ld a,019h		;3972
	ld c,009h		;3974
	ret			;3976   ; fin de dice_tu_puesto
dice_como_vas:		; Dice como vas
	call mensaje_de_la_velocidad		;3977   ; muy lento, bien, muy rapido
	ret			;397a   ; fin de dice_como_vas
mensaje_del_parcial:		; Mensaje del parcial
	ld de,(035b8h)		;397b   ; el mensaje de antes
	ld hl,0369ah		;397f
	and a			;3982   ; quita el acarreo antes de restar
	sbc hl,de		;3983   ; HL - el mensaje de antes
	jr z,puesto_en_el_parcial		;3985   ; si: puesto en el parcial
	ld hl,0369ah		;3987
	ld a,00fh		;398a
	ld c,001h		;398c
	ret			;398e   ; fin de mensaje_del_parcial
puesto_en_el_parcial:		; Puesto en el parcial
	ld de,(035b8h)		;398f   ; el mensaje de antes
	ld hl,036bah		;3993
	and a			;3996   ; quita el acarreo antes de restar
	sbc hl,de		;3997   ; HL - el mensaje de antes
	jr z,dice_como_vas_2		;3999   ; si: dice como vas 2
	ld bc,038a2h		;399b
	call texto_de_tu_puesto		;399e   ; texto de tu puesto
	ld hl,038eah		;39a1   ; puesto elegido
	ld de,036c9h		;39a4
	ld bc,00007h		;39a7   ; 7 bytes
	ldir		;39aa   ; copia puesto elegido
	ld hl,036bah		;39ac
	ld a,028h		;39af
	ld c,001h		;39b1
	ret			;39b3   ; fin de puesto_en_el_parcial
dice_como_vas_2:		; Dice como vas 2
	call mensaje_de_la_velocidad		;39b4   ; muy lento, bien, muy rapido
	ret			;39b7   ; fin de dice_como_vas_2
mensajes_despues_del_parcial:		; Mensajes despues del parcial
	call mensajes_de_los_rivales		;39b8   ; adelantas a alguien, o te adelantan
	and a			;39bb   ; es cero? (adelantas a alguien, o te adelantan)
	ret nz			;39bc   ; sale de mensajes_despues_del_parcial si no es cero: adelantas a alguien, o te adelantan
	call nada_que_hacer		;39bd   ; un ret
	ld a,(0345dh)		;39c0   ; tu puesto
	ld c,a			;39c3   ; tu puesto, a C
	ld a,(0345ch)		;39c4   ; tu puesto de antes
	ld b,a			;39c7   ; tu puesto de antes, a B
	sub c			;39c8   ; tu puesto de antes - tu puesto
	jr nz,has_cambiado_de_puesto_2		;39c9   ; no: has cambiado de puesto 2
	call al_azar_2		;39cb   ; con el registro R
	and 007h		;39ce   ; A: solo los bits de 7
	jr nz,sin_mensaje_2		;39d0   ; no: sin mensaje 2
	call al_azar_2		;39d2   ; con el registro R
	and 007h		;39d5   ; A: solo los bits de 7
	cp 004h		;39d7   ; 4?
	jp c,dice_como_vas_3		;39d9   ; si: dice como vas 3
	cp 007h		;39dc   ; 7?
	jr nz,cerca_de_la_meta		;39de   ; no: cerca de la meta
	ld e,002h		;39e0
	ld c,000h		;39e2
	call busca_un_favorito_cerca		;39e4   ; busca un favorito cerca
	ld a,(03c25h)		;39e7   ; si hay un favorito cerca
	and a			;39ea   ; es cero? (si hay un favorito cerca)
	jr z,sin_mensaje_2		;39eb   ; si: sin mensaje 2
	ld hl,03c27h		;39ed   ; su nombre
	ld de,03751h		;39f0
	ld bc,00008h		;39f3   ; 8 bytes
	ldir		;39f6   ; copia su nombre
	ld hl,0373ah		;39f8
	ld a,01eh		;39fb
	ld c,009h		;39fd
	ret			;39ff   ; fin de mensajes_despues_del_parcial
sin_mensaje_2:		; Sin mensaje 2
	xor a			;3a00   ; A a cero y Z
	ret			;3a01   ; sale con A a cero y Z de sin_mensaje_2
has_cambiado_de_puesto_2:		; Has cambiado de puesto 2
	ld hl,00000h		;3a02
	ld (035b8h),hl		;3a05   ; guarda el mensaje de antes
cerca_de_la_meta:		; Cerca de la meta
	ld hl,(024a4h)		;3a08   ; lo que falta para la meta
	ld de,00230h		;3a0b   ; 560: para restarlo
	and a			;3a0e   ; quita el acarreo antes de restar
	sbc hl,de		;3a0f   ; lo que falta para la meta - 560: para restarlo
	jr nc,sin_mensaje_2		;3a11   ; no: sin mensaje 2
	ld a,(0345dh)		;3a13   ; tu puesto
	and a			;3a16   ; es cero? (tu puesto)
	jr nz,si_vas_el_ultimo		;3a17   ; no: si vas el ultimo
	call al_azar_2		;3a19   ; con el registro R
	and 001h		;3a1c   ; A: solo los bits de 1
	jr z,dice_la_diferencia		;3a1e   ; si: dice la diferencia
	ld hl,036fah		;3a20
	ld a,019h		;3a23
	ld c,009h		;3a25
	ret			;3a27   ; fin de cerca_de_la_meta
dice_la_diferencia:		; Dice la diferencia
	ld hl,(01c03h)		;3a28   ; el tiempo del segundo en el parcial
	ld de,(01bffh)		;3a2b   ; el tiempo del primero en el parcial
	and a			;3a2f   ; quita el acarreo antes de restar
	sbc hl,de		;3a30   ; el tiempo del segundo en el parcial - el tiempo del primero en el parcial
	ld a,h			;3a32   ; el tiempo del segundo en el parcial, byte alto, a A
	and a			;3a33   ; mira si A es cero
	jr z,sin_mensaje_2		;3a34   ; si: sin mensaje 2
	ld a,l			;3a36   ; el tiempo del segundo en el parcial, byte bajo, a A
	cp 064h		;3a37   ; el tiempo del segundo en el parcial, byte bajo: 0x64?
	jr nc,sin_mensaje_2		;3a39   ; no: sin mensaje 2
	call segundos_a_minutos		;3a3b   ; segundos a minutos
	ld hl,03765h		;3a3e
	ld (hl),b			;3a41
	inc hl			;3a42   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;3a43
	ld hl,0375ah		;3a44
	ld a,019h		;3a47
	ld c,009h		;3a49
	ret			;3a4b   ; fin de dice_la_diferencia
si_vas_el_ultimo:		; Si vas el ultimo
	cp 008h		;3a4c   ; 8?
	jr nz,si_vas_por_medio		;3a4e   ; no: si vas por medio
	call al_azar_2		;3a50   ; con el registro R
	and 001h		;3a53   ; A: solo los bits de 1
	jr nz,dice_a_cuanto_vas		;3a55   ; no: dice a cuanto vas
	ld hl,0371ah		;3a57
	ld a,019h		;3a5a
	ld c,009h		;3a5c
	ret			;3a5e   ; fin de si_vas_el_ultimo
si_vas_por_medio:		; Si vas por medio
	call al_azar_2		;3a5f   ; con el registro R
	and 001h		;3a62   ; A: solo los bits de 1
	jr nz,dice_a_cuanto_vas		;3a64   ; no: dice a cuanto vas
	ld bc,038a2h		;3a66
	call texto_de_tu_puesto		;3a69   ; texto de tu puesto
	ld hl,038eah		;3a6c   ; puesto elegido
	ld de,036ebh		;3a6f
	ld bc,00007h		;3a72   ; 7 bytes
	ldir		;3a75   ; copia puesto elegido
	ld hl,036dah		;3a77
	ld a,019h		;3a7a
	ld c,009h		;3a7c
	ret			;3a7e   ; fin de si_vas_por_medio
dice_a_cuanto_vas:		; Dice a cuanto vas
	ld hl,(0185ah)		;3a7f   ; los segundos del mejor
	ld de,(01bffh)		;3a82   ; el tiempo del primero en el parcial
	and a			;3a86   ; quita el acarreo antes de restar
	sbc hl,de		;3a87   ; los segundos del mejor - el tiempo del primero en el parcial
	call segundos_a_minutos		;3a89   ; segundos a minutos
	ld hl,03792h		;3a8c
	ld (hl),d			;3a8f
	inc hl			;3a90   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;3a91
	inc hl			;3a92   ; HL al byte siguiente, para la proxima
	inc hl			;3a93   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;3a94
	inc hl			;3a95   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;3a96
	ld hl,0377ah		;3a97
	ld a,019h		;3a9a
	ld c,009h		;3a9c
	ret			;3a9e   ; fin de dice_a_cuanto_vas
dice_como_vas_3:		; Dice como vas 3
	call mensaje_de_la_velocidad		;3a9f   ; muy lento, bien, muy rapido
	ret			;3aa2   ; fin de dice_como_vas_3
mensaje_de_la_meta:		; Mensaje de la meta
	ld de,(035b8h)		;3aa3   ; el mensaje de antes
	ld hl,0369ah		;3aa7
	and a			;3aaa   ; quita el acarreo antes de restar
	sbc hl,de		;3aab   ; HL - el mensaje de antes
	jr z,mensaje_puesto		;3aad   ; si: mensaje puesto
	ld a,(0345dh)		;3aaf   ; tu puesto
	and a			;3ab2   ; es cero? (tu puesto)
	jr z,has_ganado		;3ab3   ; si: has ganado
	ld bc,0385ah		;3ab5
	call texto_de_tu_puesto		;3ab8   ; texto de tu puesto
	ld hl,038eah		;3abb   ; puesto elegido
	ld de,037afh		;3abe
	ld bc,00007h		;3ac1   ; 7 bytes
	ldir		;3ac4   ; copia puesto elegido
	ld hl,0379ah		;3ac6
	ld a,019h		;3ac9
	ld c,001h		;3acb
	ret			;3acd   ; fin de mensaje_de_la_meta
has_ganado:		; Has ganado
	ld hl,037bah		;3ace
	ld a,019h		;3ad1
	ld c,001h		;3ad3
	ret			;3ad5   ; fin de has_ganado
mensaje_puesto:		; Mensaje puesto
	ret			;3ad6   ; ya se dijo
nada_que_hacer:		; Un ret
	ret			;3ad7   ; una rutina vacia
texto_de_tu_puesto:		; Texto de tu puesto
	ld a,(0345dh)		;3ad8   ; tu puesto
texto_de_un_puesto:		; Texto de un puesto
	ld l,a			;3adb
	ld h,000h		;3adc   ; H a cero, para multiplicar solo L
	add hl,hl			;3ade   ; HL x 2, y quedan 2
	add hl,hl			;3adf   ; HL x 2, y quedan 1
	add hl,hl			;3ae0   ; HL x 2, y ya esta
	add hl,bc			;3ae1   ; HL + BC
	ld de,038eah		;3ae2   ; puesto elegido
	ld bc,00008h		;3ae5   ; 8 bytes
	ldir		;3ae8   ; copia BC bytes de HL a DE en: puesto elegido
	ret			;3aea   ; fin de texto_de_un_puesto
mensaje_de_la_velocidad:		; Muy lento, bien, muy rapido...
	ld a,(01dc7h)		;3aeb   ; la velocidad
	ld hl,0361ah		;3aee
	and a			;3af1   ; es cero? (la velocidad)
	jr z,mensaje_de_poca_prisa		;3af2   ; si: mensaje de poca prisa
	ld hl,0367ah		;3af4
	cp 068h		;3af7   ; 0x68?
	jr nc,mensaje_de_poca_prisa		;3af9   ; no: mensaje de poca prisa
	ld hl,0365ah		;3afb
	cp 058h		;3afe   ; 0x58?
	jr nc,mensaje_de_poca_prisa		;3b00   ; no: mensaje de poca prisa
	ld hl,0363ah		;3b02
	cp 040h		;3b05   ; 0x40?
	jr nc,velocidad_normal		;3b07   ; no: velocidad normal
mensaje_de_poca_prisa:		; Mensaje de poca prisa
	ld a,014h		;3b09
	ld c,009h		;3b0b
	ret			;3b0d   ; fin de mensaje_de_poca_prisa
velocidad_normal:		; Velocidad normal
	xor a			;3b0e   ; A a cero y Z
	ret			;3b0f   ; sale con A a cero y Z de velocidad_normal
mensajes_de_los_rivales:		; Adelantas a alguien, o te adelantan
	ld a,(03bdah)		;3b10   ; si se ha dicho lo del primero
	and a			;3b13   ; es cero? (si se ha dicho lo del primero)
	jr nz,mira_al_que_te_sigue		;3b14   ; no: mira al que te sigue
	ld a,(03ed3h)		;3b16   ; el estado del primer rival
	bit 7,a		;3b19   ; bit 7 del estado del primer rival?
	jr nz,mira_al_que_te_sigue		;3b1b   ; si: mira al que te sigue
	ld hl,(024a4h)		;3b1d   ; lo que falta para la meta
	ld bc,0000ah		;3b20   ; 10: para sumarlo
	add hl,bc			;3b23   ; lo que falta para la meta + 10: para sumarlo
	ld de,(03ecch)		;3b24   ; el primer rival de la pista
	and a			;3b28   ; quita el acarreo antes de restar
	sbc hl,de		;3b29   ; lo que falta para la meta - el primer rival de la pista
	jr nc,mira_al_que_te_sigue		;3b2b   ; no: mira al que te sigue
	ld a,001h		;3b2d   ; 1, para si se ha dicho lo del primero
	ld (03bdah),a		;3b2f   ; guarda si se ha dicho lo del primero
	ld a,004h		;3b32
	call nombre_de_un_rival		;3b34   ; el que elegiste, por su puesto
	ld de,0382fh		;3b37
	ld bc,00008h		;3b3a   ; 8 bytes
	ldir		;3b3d   ; copia BC bytes de HL a DE
	ld hl,0381ah		;3b3f
	ld a,019h		;3b42
	ld c,005h		;3b44
	ret			;3b46   ; fin de mensajes_de_los_rivales
mira_al_que_te_sigue:		; Mira al que te sigue
	ld a,(03bdbh)		;3b47   ; si se ha dicho lo del que sigue
	and a			;3b4a   ; es cero? (si se ha dicho lo del que sigue)
	jr nz,uno_ha_llegado_a_la_meta		;3b4b   ; no: uno ha llegado a la meta
	ld a,(03ef3h)		;3b4d   ; el estado del tercer rival
	bit 7,a		;3b50   ; bit 7 del estado del tercer rival?
	jr nz,uno_ha_llegado_a_la_meta		;3b52   ; si: uno ha llegado a la meta
	ld de,(024a4h)		;3b54   ; lo que falta para la meta
	ld hl,(03eech)		;3b58   ; el tercer rival de la pista
	and a			;3b5b   ; es cero? (el estado del tercer rival)
	ld bc,0000ah		;3b5c   ; 10: para restarlo
	sbc hl,bc		;3b5f   ; el tercer rival de la pista - 10: para restarlo
	and a			;3b61   ; quita el acarreo antes de restar
	sbc hl,de		;3b62   ; el tercer rival de la pista - lo que falta para la meta
	jr nc,uno_ha_llegado_a_la_meta		;3b64   ; no: uno ha llegado a la meta
	ld a,001h		;3b66   ; 1, para si se ha dicho lo del que sigue
	ld (03bdbh),a		;3b68   ; guarda si se ha dicho lo del que sigue
	ld a,001h		;3b6b
	call nombre_de_un_rival		;3b6d   ; el que elegiste, por su puesto
	ld de,0384fh		;3b70
	ld bc,00008h		;3b73   ; 8 bytes
	ldir		;3b76   ; copia BC bytes de HL a DE
	ld hl,0383ah		;3b78
	ld a,019h		;3b7b
	ld c,005h		;3b7d
	ret			;3b7f   ; fin de mira_al_que_te_sigue
uno_ha_llegado_a_la_meta:		; Uno ha llegado a la meta
	ld a,(03e55h)		;3b80   ; quien ha llegado a la meta
	cp 0ffh		;3b83   ; es 0xFF? (quien ha llegado a la meta)
	jr z,uno_pasa_por_el_parcial		;3b85   ; si: uno pasa por el parcial
	call nombre_de_un_rival		;3b87   ; el que elegiste, por su puesto
	ld de,0380ch		;3b8a
	ld bc,00008h		;3b8d   ; 8 bytes
	ldir		;3b90   ; copia BC bytes de HL a DE
	ld hl,037fah		;3b92
	ld a,019h		;3b95
	ld c,005h		;3b97
	ret			;3b99   ; fin de uno_ha_llegado_a_la_meta
uno_pasa_por_el_parcial:		; Uno pasa por el parcial
	ld a,(03e54h)		;3b9a   ; quien ha pasado por el parcial
	cp 0ffh		;3b9d   ; es 0xFF? (quien ha pasado por el parcial)
	jr z,sin_mensaje_de_rivales		;3b9f   ; si: sin mensaje de rivales
	call nombre_de_un_rival		;3ba1   ; el que elegiste, por su puesto
	ld de,037e9h		;3ba4
	ld bc,00008h		;3ba7   ; 8 bytes
	ldir		;3baa   ; copia BC bytes de HL a DE
	ld a,(03e54h)		;3bac   ; quien ha pasado por el parcial
	ld c,a			;3baf   ; quien ha pasado por el parcial, a C
	ld hl,01bfeh		;3bb0   ; la lista del parcial
	call busca_un_corredor		;3bb3   ; C, cual
	ld c,a			;3bb6
	ld a,(0345dh)		;3bb7   ; tu puesto
	cp c			;3bba   ; tu puesto, contra C
	jr nc,puesto_del_que_pasa		;3bbb   ; no: puesto del que pasa
	dec c			;3bbd
puesto_del_que_pasa:		; Puesto del que pasa
	ld a,c			;3bbe
	ld bc,0385ah		;3bbf
	call texto_de_un_puesto		;3bc2   ; texto de un puesto
	ld hl,038eah		;3bc5   ; puesto elegido
	ld de,037f2h		;3bc8
	ld bc,00007h		;3bcb   ; 7 bytes
	ldir		;3bce   ; copia puesto elegido
	ld hl,037dah		;3bd0
	ld a,019h		;3bd3
	ld c,005h		;3bd5
	ret			;3bd7   ; fin de puesto_del_que_pasa
sin_mensaje_de_rivales:		; Sin mensaje de rivales
	xor a			;3bd8   ; A a cero y Z
	ret			;3bd9   ; sale con A a cero y Z de sin_mensaje_de_rivales

; ----------------------------------------------------------------------
; DATOS avisos_ya_dados: Avisos ya dados
;   0x3bda..0x3bdc  (2 bytes)
DATA_avisos_ya_dados:
	defb 000h,000h	; 3bda

; ======================================================================
; CODIGO 0x3bdc..0x3c25  (73 bytes)
; ======================================================================


busca_un_favorito_cerca:		; Busca un favorito cerca
	xor a			;3bdc   ; A a cero, para si hay un favorito cerca
	ld (03c25h),a		;3bdd   ; guarda si hay un favorito cerca
	sla c		;3be0   ; C: x 2
	sla c		;3be2   ; C: x 2
	ld b,000h		;3be4   ; 0 vueltas
	ld ix,(034b8h)		;3be6   ; la lista del tramo
	add ix,bc		;3bea   ; IX + BC
	ld b,e			;3bec
mira_un_puesto:		; Mira un puesto
	ld a,(ix+000h)		;3bed   ; quien es
	cp 050h		;3bf0   ; quien es: 0x50?
	jr z,otro_puesto		;3bf2   ; si: otro puesto
	ld e,a			;3bf4   ; quien es, a E
	ld d,000h		;3bf5   ; D a cero: solo cuenta E
	ld hl,01075h		;3bf7   ; los puestos en la contrarreloj
	add hl,de			;3bfa   ; los puestos en la contrarreloj + DE
	ld a,(hl)			;3bfb   ; lee los puestos en la contrarreloj
	and a			;3bfc   ; mira si A es cero
	jr nz,favorito_encontrado		;3bfd   ; no: favorito encontrado
otro_puesto:		; Otro puesto
	ld de,00004h		;3bff   ; 4: para sumarlo
	add ix,de		;3c02   ; IX, 4 mas: a lo que sigue
	djnz mira_un_puesto		;3c04   ; repite desde 0x3BED, 256 vueltas: quien es
	and a			;3c06   ; sale sin acarreo, y con Z si A es cero
	ret			;3c07   ; sale con Z si A es cero, y sin acarreo de otro_puesto
favorito_encontrado:		; Favorito encontrado
	ld (03c26h),a		;3c08   ; guarda quien es
	dec a			;3c0b
	ld l,a			;3c0c
	ld h,000h		;3c0d   ; H a cero, para multiplicar solo L
	add hl,hl			;3c0f   ; x 8: quien es
	add hl,hl			;3c10   ; x 8: quien es
	add hl,hl			;3c11   ; x 8: quien es
	ld bc,01021h		;3c12   ; los nombres
	add hl,bc			;3c15   ; HL + los nombres
	ld de,03c27h		;3c16   ; su nombre
	ld bc,00008h		;3c19   ; 8 bytes
	ldir		;3c1c   ; copia BC bytes de HL a DE en: su nombre
	ld a,001h		;3c1e   ; 1, para si hay un favorito cerca
	ld (03c25h),a		;3c20   ; guarda si hay un favorito cerca
	and a			;3c23   ; sale sin acarreo, y con Z si A es cero
	ret			;3c24   ; sale con Z si A es cero, y sin acarreo de favorito_encontrado

; ----------------------------------------------------------------------
; DATOS favorito_que_esta_cerca: Favorito que esta cerca
;   0x3c25..0x3c30  (11 bytes)
DATA_favorito_que_esta_cerca:
	defb 000h,000h,030h,031h,032h,033h,034h,035h,036h,037h,0ffh	; 3c25  ..01234567.

; ======================================================================
; CODIGO 0x3c30..0x3cd8  (168 bytes)
; ======================================================================


escribe_el_mensaje:		; Escribe el mensaje
	ld a,(de)			;3c30   ; lee el byte que toca: de casillas a puntos
	add a,a			;3c31   ; de casillas a puntos
	add a,a			;3c32   ; de casillas a puntos
	add a,a			;3c33   ; de casillas a puntos
	ld c,a			;3c34
	inc de			;3c35   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;3c36   ; lee el byte que toca: de casillas a puntos
	add a,a			;3c37   ; de casillas a puntos
	add a,a			;3c38   ; de casillas a puntos
	add a,a			;3c39   ; de casillas a puntos
	ld b,a			;3c3a
	inc de			;3c3b   ; DE al byte siguiente, que es el que toca
	call casilla_a_vram		;3c3c   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;3c3f   ; lee el byte que toca
	exx			;3c40   ; cambia al otro juego de registros
	ld c,a			;3c41
	exx			;3c42   ; vuelve a los de antes
	inc de			;3c43   ; DE al byte siguiente, que es el que toca
letra_del_mensaje:		; Letra del mensaje
	ld a,(de)			;3c44   ; lee el byte que toca
	push hl			;3c45   ; guarda HL mientras llama a al_azar
	push de			;3c46   ; guarda DE mientras llama a al_azar
	call al_azar		;3c47   ; con el registro R
	pop de			;3c4a   ; DE otra vez, como en 0x3C46
	pop hl			;3c4b   ; HL otra vez, como en 0x3C45
	ld bc,00040h		;3c4c   ; 64: para sumarlo
	ld a,h			;3c4f
	or 007h		;3c50   ; A, con los bits de 7 puestos
	add hl,bc			;3c52   ; HL + 64: para sumarlo
	cp h			;3c53   ; A, contra 64: para sumarlo, byte alto
	jr nc,mira_si_acaba_el_mensaje		;3c54   ; no: mira si acaba el mensaje
	res 6,l		;3c56   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;3c58   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;3c5a   ; A: solo los bits de 0x18
	ld h,a			;3c5c
	ld a,008h		;3c5d
	add a,l			;3c5f
	ld l,a			;3c60
mira_si_acaba_el_mensaje:		; Mira si acaba el mensaje
	inc de			;3c61   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;3c62   ; lee el byte que toca
	bit 7,a		;3c63   ; bit 7 de A?
	jr z,letra_del_mensaje		;3c65   ; no: letra del mensaje
	ret			;3c67   ; fin de mira_si_acaba_el_mensaje
pedalea:		; Izquierda y derecha, por turnos: cambiar a tiempo suma uno
	and 003h		;3c68   ; A: solo los bits de 3
	ld (03cdbh),a		;3c6a   ; guarda los pedales
	jr z,sin_pedalear		;3c6d   ; si: cuenta los cuadros con el mismo pedal
	cp 003h		;3c6f   ; 3?
	jr z,sin_pedalear		;3c71   ; si: cuenta los cuadros con el mismo pedal
	ld c,a			;3c73
	ld a,(03cd8h)		;3c74   ; el ultimo pedal
	cp c			;3c77   ; el ultimo pedal, contra C
	jr z,sin_pedalear		;3c78   ; si: cuenta los cuadros con el mismo pedal
	ld a,c			;3c7a
	ld (03cd8h),a		;3c7b   ; guarda el ultimo pedal
	ld a,(01dc7h)		;3c7e   ; la velocidad
	srl a		;3c81   ; entre 16: la velocidad
	srl a		;3c83   ; entre 16: la velocidad
	srl a		;3c85   ; entre 16: la velocidad
	srl a		;3c87   ; entre 16: la velocidad
	ld l,a			;3c89   ; la velocidad, a L
	ld h,000h		;3c8a
	ld bc,03cdch		;3c8c
	add hl,bc			;3c8f   ; HL + hay que cambiar de pedal antes de estos
	ld c,(hl)			;3c90   ; C, de hay que cambiar de pedal antes de estos
	ld a,(03cd9h)		;3c91   ; los cuadros desde el ultimo pedal
	cp c			;3c94   ; los cuadros desde el ultimo pedal, contra hay que cambiar de pedal antes de estos
	jr nc,pedalada_dada		;3c95   ; no: pedalada dada
	ld a,(01dc7h)		;3c97   ; la velocidad
	cp 07fh		;3c9a   ; la velocidad: 0x7F?
	jr nc,pedalada_dada		;3c9c   ; no: pedalada dada
	inc a			;3c9e   ; la velocidad + 1
	ld (01dc7h),a		;3c9f   ; guarda la velocidad
pedalada_dada:		; Pedalada dada
	xor a			;3ca2   ; A a cero, para los cuadros desde el ultimo pedal
	ld (03cd9h),a		;3ca3   ; guarda los cuadros desde el ultimo pedal
	ret			;3ca6   ; fin de pedalada_dada
sin_pedalear:		; Cuenta los cuadros con el mismo pedal; si son muchos, se pierde uno
	ld a,(01dc7h)		;3ca7   ; la velocidad
	srl a		;3caa   ; entre 16: la velocidad
	srl a		;3cac   ; entre 16: la velocidad
	srl a		;3cae   ; entre 16: la velocidad
	srl a		;3cb0   ; entre 16: la velocidad
	ld e,a			;3cb2   ; la velocidad, a E
	ld d,000h		;3cb3   ; D a cero: solo cuenta E
	ld hl,03ce6h		;3cb5   ; con el mismo pedal, a los que se pierde uno
	add hl,de			;3cb8   ; con el mismo pedal + DE
	ld c,(hl)			;3cb9   ; C, de con el mismo pedal, a los que se pierde uno
	ld a,(03cd9h)		;3cba   ; los cuadros desde el ultimo pedal
	cp c			;3cbd   ; los cuadros desde el ultimo pedal, contra con el mismo pedal
	jr nc,pierde_velocidad		;3cbe   ; no: pierde velocidad
	inc a			;3cc0   ; los cuadros desde el ultimo pedal + 1
	ld (03cd9h),a		;3cc1   ; guarda los cuadros desde el ultimo pedal
	ret			;3cc4   ; fin de sin_pedalear
pierde_velocidad:		; Pierde velocidad
	ld hl,03cf0h		;3cc5   ; cuadros tras frenar
	add hl,de			;3cc8   ; cuadros tras frenar + DE
	ld a,(hl)			;3cc9   ; lee cuadros tras frenar
	ld (03cd9h),a		;3cca   ; guarda los cuadros desde el ultimo pedal
	ld a,(01dc7h)		;3ccd   ; la velocidad
	cp 001h		;3cd0   ; la velocidad: 1?
	ret c			;3cd2   ; sale de pierde_velocidad si es menor (la velocidad)
	dec a			;3cd3   ; la velocidad - 1
	ld (01dc7h),a		;3cd4   ; guarda la velocidad
	ret			;3cd7   ; fin de pierde_velocidad

; ----------------------------------------------------------------------
; DATOS pedales: El ultimo, y los cuadros desde entonces
;   0x3cd8..0x3cdc  (4 bytes)
DATA_pedales:
	defb 000h,000h,014h,000h	; 3cd8

; ----------------------------------------------------------------------
; DATOS cuadros_por_pedalada: Hay que cambiar de pedal antes de estos: nueve
;   parado, tres a tope
;   0x3cdc..0x3ce6  (10 bytes)
DATA_cuadros_por_pedalada:
	defb 009h,008h,007h,006h,005h,004h,003h,003h,003h,003h	; 3cdc  ..........

; ----------------------------------------------------------------------
; DATOS cuadros_sin_pedalear: Con el mismo pedal, a los que se pierde uno
;   0x3ce6..0x3cf0  (10 bytes)
DATA_cuadros_sin_pedalear:
	defb 011h,010h,00fh,00eh,00dh,00bh,009h,007h,005h,005h	; 3ce6  ..........

; ----------------------------------------------------------------------
; DATOS cuadros_tras_frenar: Cuadros tras frenar
;   0x3cf0..0x3cfa  (10 bytes)
DATA_cuadros_tras_frenar:
	defb 009h,008h,008h,008h,008h,007h,005h,003h,003h,003h	; 3cf0  ..........

; ======================================================================
; CODIGO 0x3cfa..0x3e54  (346 bytes)
; ======================================================================


pinta_la_velocidad:		; La mitad de la cuenta
	ld a,(01dc7h)		;3cfa   ; la velocidad
	srl a		;3cfd   ; entre 2: la velocidad
	call numero_en_cifras		;3cff   ; A, en centenas, decenas y unidades
	ld ix,01798h		;3d02   ; velocidad en letras
	ld a,030h		;3d06
	add a,e			;3d08
	ld (ix+000h),a		;3d09
	ld a,030h		;3d0c
	add a,b			;3d0e
	ld (ix+001h),a		;3d0f
	ld a,030h		;3d12
	add a,c			;3d14
	ld (ix+002h),a		;3d15
	inc ix		;3d18   ; IX al byte siguiente
	ld c,070h		;3d1a
	ld b,088h		;3d1c
	call escribe_en_grande		;3d1e   ; cifras de 8 por 16, hasta un 0xFF
	ret			;3d21   ; fin de pinta_la_velocidad
mueve_a_los_tres_de_la_pista:		; Mueve a los tres de la pista
	ld a,0ffh		;3d22   ; 0xFF, para quien ha pasado por el parcial
	ld (03e54h),a		;3d24   ; guarda quien ha pasado por el parcial
	ld (03e55h),a		;3d27   ; guarda quien ha llegado a la meta
	ld iy,03ecch		;3d2a   ; el primer rival de la pista
	ld a,003h		;3d2e
uno_de_la_pista:		; Uno de la pista
	push af			;3d30   ; guarda A y banderas: se saca mas adelante, en otra parte
	bit 7,(iy+007h)		;3d31   ; ha llegado?
	jp nz,ya_ha_llegado		;3d35   ; si: ya ha llegado
	ld l,(iy+004h)		;3d38   ; por donde va su recorrido
	ld h,(iy+005h)		;3d3b   ; por donde va, byte alto
	push hl			;3d3e   ; HL pasa a IX
	pop ix		;3d3f   ; y ya esta en IX
	inc (iy+006h)		;3d41   ; las vueltas que lleva en este tramo, uno mas
	ld a,(iy+006h)		;3d44   ; las vueltas que lleva en este tramo
	cp (ix+000h)		;3d47
	ld a,(ix+001h)		;3d4a
	jr c,su_velocidad		;3d4d   ; si: su velocidad
	inc ix		;3d4f   ; IX al byte siguiente: las vueltas que lleva en este tramo, a cero
	inc ix		;3d51   ; IX al byte siguiente: las vueltas que lleva en este tramo, a cero
	ld (iy+006h),000h		;3d53   ; las vueltas que lleva en este tramo, a cero
	ld a,(ix+001h)		;3d57
	push ix		;3d5a   ; IX pasa a HL
	pop hl			;3d5c   ; y ya esta en HL
	ld (iy+004h),l		;3d5d   ; guarda por donde va su recorrido
	ld (iy+005h),h		;3d60   ; guarda por donde va, byte alto
su_velocidad:		; Su velocidad
	ld d,a			;3d63
	cp 0ffh		;3d64   ; es 0xFF?
	jr nz,avanza_el_de_la_pista		;3d66   ; no: avanza el de la pista
	set 7,(iy+007h)		;3d68   ; pone la marca: ha llegado
	jp ya_ha_llegado		;3d6c   ; ya ha llegado
avanza_el_de_la_pista:		; Avanza el de la pista
	ld a,d			;3d6f
	ld (iy+00ah),a		;3d70   ; guarda su velocidad
	neg		;3d73   ; A, con el signo cambiado
	ld l,a			;3d75
	ld h,000h		;3d76   ; H a cero, para multiplicar solo L
	ld b,h			;3d78   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;3d79   ; bit 7 de L?
	jr z,suma_su_velocidad		;3d7b   ; no: suma su velocidad
	ld h,0ffh		;3d7d
	ld b,h			;3d7f
suma_su_velocidad:		; Suma su velocidad
	add hl,hl			;3d80   ; HL x 2, y quedan 1
	add hl,hl			;3d81   ; HL x 2, y ya esta
	ex de,hl			;3d82   ; HL pasa a DE, y al reves
	ld l,(iy+008h)		;3d83   ; la fraccion de su sitio
	ld h,(iy+000h)		;3d86   ; lo que le falta para la meta
	ld a,(iy+001h)		;3d89   ; lo que le falta, byte alto
	add hl,de			;3d8c   ; HL + DE
	adc a,b			;3d8d   ; lo que le falta, byte alto + H a cero, para multiplicar solo L
	ld (iy+008h),l		;3d8e   ; guarda la fraccion de su sitio
	ld (iy+000h),h		;3d91   ; guarda lo que le falta para la meta
	ld (iy+001h),a		;3d94   ; guarda lo que le falta, byte alto
	push ix		;3d97   ; guarda IX: se saca mas adelante, en otra parte
	ld l,h			;3d99
	ld h,a			;3d9a   ; lo que le falta, byte alto + H a cero, a H
	bit 6,(iy+007h)		;3d9b   ; va por el segundo tramo?
	ld ix,01c22h		;3d9f   ; la lista del final
	ld de,00400h		;3da3
	ld c,040h		;3da6
	jr z,mira_si_pasa_por_un_control		;3da8   ; si: mira si pasa por un control
	bit 5,(iy+007h)		;3daa   ; ha pasado por el parcial?
	jr nz,dibuja_al_de_la_pista		;3dae   ; si: dibuja al de la pista
	ld ix,01bfeh		;3db0   ; la lista del parcial
	ld de,00030h		;3db4   ; 48: para restarlo
	ld c,060h		;3db7
mira_si_pasa_por_un_control:		; Mira si pasa por un control
	and a			;3db9   ; quita el acarreo antes de restar
	sbc hl,de		;3dba   ; HL - DE
	jr nc,dibuja_al_de_la_pista		;3dbc   ; no: dibuja al de la pista
	ld a,(iy+007h)		;3dbe   ; por donde ha pasado
	or c			;3dc1   ; por donde ha pasado, junto con C
	ld (iy+007h),a		;3dc2   ; guarda por donde ha pasado
	ld c,(iy+00eh)		;3dc5   ; quien es
	push ix		;3dc8   ; IX pasa a HL
	pop hl			;3dca   ; y ya esta en HL
	call busca_un_corredor		;3dcb   ; C, cual
	push hl			;3dce   ; guarda HL: hace falta para otra cosa (los segundos del mejor)
	ld hl,(0185ah)		;3dcf   ; los segundos del mejor
	ld a,(iy+00fh)		;3dd2   ; la ventaja con que sale
	ld d,0ffh		;3dd5
	ld e,a			;3dd7   ; la ventaja con que sale, a E
	bit 7,a		;3dd8   ; bit 7 de la ventaja con que sale?
	jr nz,apunta_su_tiempo		;3dda   ; si: apunta su tiempo
	ld e,a			;3ddc   ; la ventaja con que sale, a E
	ld d,000h		;3ddd   ; D a cero: solo cuenta E
apunta_su_tiempo:		; Apunta su tiempo
	and a			;3ddf   ; mira si A es cero
	add hl,de			;3de0   ; los segundos del mejor + DE
	ex de,hl			;3de1   ; HL pasa a DE: los segundos del mejor
	pop hl			;3de2   ; HL otra vez, como en 0x3DCE
	inc hl			;3de3   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;3de4   ; guarda los segundos del mejor, byte bajo
	inc hl			;3de5   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;3de6   ; guarda los segundos del mejor, byte alto
	bit 5,(iy+007h)		;3de7   ; ha pasado por el parcial?
	jr z,dibuja_al_de_la_pista		;3deb   ; no: dibuja al de la pista
	ld a,(iy+00eh)		;3ded   ; quien es
	ld (03e54h),a		;3df0   ; guarda quien ha pasado por el parcial
	jr dibuja_al_de_la_pista		;3df3   ; dibuja al de la pista
dibuja_al_de_la_pista:		; Dibuja al de la pista
	pop ix		;3df5   ; saca IX, que se guardo antes de llegar aqui
	call apunta_sus_dos_figuras		;3df7   ; la de delante y la de detras
	jr otro_de_la_pista		;3dfa   ; otro de la pista
ya_ha_llegado:		; Ya ha llegado
	bit 5,(iy+007h)		;3dfc   ; ha pasado por el parcial?
	jr nz,otro_de_la_pista		;3e00   ; si: otro de la pista
	ld a,(iy+00fh)		;3e02   ; la ventaja con que sale
	bit 7,a		;3e05   ; bit 7 de la ventaja con que sale?
	jr z,otro_de_la_pista		;3e07   ; no: otro de la pista
	ld hl,(0185ah)		;3e09   ; los segundos del mejor
	neg		;3e0c   ; la ventaja con que sale, con el signo cambiado
	ld e,a			;3e0e   ; la ventaja con que sale, a E
	ld d,000h		;3e0f
	and a			;3e11   ; quita el acarreo antes de restar
	sbc hl,de		;3e12   ; los segundos del mejor - DE
	jr c,otro_de_la_pista		;3e14   ; si: otro de la pista
	res 7,(iy+007h)		;3e16   ; quita la marca: ha llegado
	ld a,(iy+00eh)		;3e1a   ; quien es
	ld (03e55h),a		;3e1d   ; guarda quien ha llegado a la meta
otro_de_la_pista:		; Otro de la pista
	ld bc,00010h		;3e20   ; 16: para sumarlo
	add iy,bc		;3e23   ; IY, 16 mas: a lo que sigue
	pop af			;3e25   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;3e26
	jp nz,uno_de_la_pista		;3e27   ; no: uno de la pista
	ld a,(03e54h)		;3e2a   ; quien ha pasado por el parcial
	cp 0ffh		;3e2d   ; es 0xFF? (quien ha pasado por el parcial)
	jr z,nadie_ha_pasado		;3e2f   ; si: nadie ha pasado
	cp 004h		;3e31   ; quien ha pasado por el parcial: 4?
	jr nz,reordena_el_parcial		;3e33   ; no: reordena el parcial
	ld a,001h		;3e35   ; 1, para si se ha dicho lo del primero
	ld (03bdah),a		;3e37   ; guarda si se ha dicho lo del primero
reordena_el_parcial:		; Reordena el parcial
	ld ix,01bfeh		;3e3a   ; la lista del parcial
	call ordena_nueve		;3e3e   ; ordena nueve
	ld ix,01bfeh		;3e41   ; la lista del parcial
	ld a,(01bfeh)		;3e45   ; la lista del parcial
	cp 050h		;3e48   ; la lista del parcial: 0x50?
	jr nz,mejor_que_no_eres_tu		;3e4a   ; no: mejor que no eres tu
	ld ix,01c02h		;3e4c
mejor_que_no_eres_tu:		; Mejor que no eres tu
	call ensenia_el_mejor_tiempo		;3e50   ; ensenia el mejor tiempo
nadie_ha_pasado:		; Nadie ha pasado
	ret			;3e53   ; ninguno ha pasado por un control en esta vuelta

; ----------------------------------------------------------------------
; DATOS quien_ha_pasado: Quien ha pasado
;   0x3e54..0x3e56  (2 bytes)
DATA_quien_ha_pasado:
	defb 0ffh,0ffh	; 3e54

; ======================================================================
; CODIGO 0x3e56..0x3ecc  (118 bytes)
; ======================================================================


apunta_sus_dos_figuras:		; La de delante y la de detras
	call que_dibujo_toca		;3e56   ; el pedaleo, segun la velocidad
	sla e		;3e59   ; x 2: el pedaleo, segun la velocidad
	ld d,000h		;3e5b   ; D a cero: solo cuenta E
	ld hl,01e5bh		;3e5d   ; las dos mitades de cada dibujo
	add hl,de			;3e60   ; las dos mitades de cada dibujo + DE
	push hl			;3e61   ; guarda HL mientras llama a esta_a_la_vista
	ld c,004h		;3e62
	call esta_a_la_vista		;3e64   ; con acarreo si no se ve
	jr c,la_otra_mitad		;3e67   ; si: la otra mitad
	ld d,(iy+009h)		;3e69   ; la fraccion de su fila
	rl d		;3e6c   ; la fraccion de su fila: a la izquierda, con el acarreo
	rl a		;3e6e   ; A: a la izquierda, con el acarreo
	rl d		;3e70   ; la fraccion de su fila: a la izquierda, con el acarreo
	rl a		;3e72   ; A: a la izquierda, con el acarreo
	rl d		;3e74   ; la fraccion de su fila: a la izquierda, con el acarreo
	rl a		;3e76   ; A: a la izquierda, con el acarreo
	ld d,a			;3e78
	ex af,af'			;3e79   ; guarda A en el otro juego: la fraccion de su sitio
	ld e,(iy+008h)		;3e7a   ; la fraccion de su sitio
	rl e		;3e7d   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;3e7f   ; A: a la izquierda, con el acarreo
	rl e		;3e81   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;3e83   ; A: a la izquierda, con el acarreo
	rl e		;3e85   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;3e87   ; A: a la izquierda, con el acarreo
	ld e,a			;3e89
	pop hl			;3e8a   ; HL otra vez: apunta un corredor
	ld b,(hl)			;3e8b
	push hl			;3e8c   ; guarda HL mientras llama a apunta_un_corredor y esta_a_la_vista_en_de
	call apunta_un_corredor		;3e8d   ; apunta un corredor
la_otra_mitad:		; La otra mitad
	ld l,(iy+000h)		;3e90   ; lo que le falta para la meta
	ld h,(iy+001h)		;3e93   ; lo que le falta, byte alto
	ld bc,00004h		;3e96   ; 4: para sumarlo
	add hl,bc			;3e99   ; HL + 4: para sumarlo
	ex de,hl			;3e9a   ; HL pasa a DE, y al reves
	ld c,004h		;3e9b
	call esta_a_la_vista_en_de		;3e9d   ; esta a la vista en de
	jr c,no_se_ve		;3ea0   ; si: no se ve
	ld d,(iy+009h)		;3ea2   ; la fraccion de su fila
	rl d		;3ea5   ; la fraccion de su fila: a la izquierda, con el acarreo
	rl a		;3ea7   ; A: a la izquierda, con el acarreo
	rl d		;3ea9   ; la fraccion de su fila: a la izquierda, con el acarreo
	rl a		;3eab   ; A: a la izquierda, con el acarreo
	rl d		;3ead   ; la fraccion de su fila: a la izquierda, con el acarreo
	rl a		;3eaf   ; A: a la izquierda, con el acarreo
	ld d,a			;3eb1
	ex af,af'			;3eb2   ; guarda A en el otro juego: la fraccion de su sitio
	ld e,(iy+008h)		;3eb3   ; la fraccion de su sitio
	rl e		;3eb6   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;3eb8   ; A: a la izquierda, con el acarreo
	rl e		;3eba   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;3ebc   ; A: a la izquierda, con el acarreo
	rl e		;3ebe   ; la fraccion de su sitio: a la izquierda, con el acarreo
	rl a		;3ec0   ; A: a la izquierda, con el acarreo
	ld e,a			;3ec2
	pop hl			;3ec3   ; HL otra vez: apunta un corredor
	inc hl			;3ec4   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;3ec5
	push hl			;3ec6   ; guarda HL mientras llama a apunta_un_corredor
	call apunta_un_corredor		;3ec7   ; apunta un corredor
no_se_ve:		; No se ve
	pop hl			;3eca   ; HL otra vez, como en 0x3EC6
	ret			;3ecb   ; fin de no_se_ve

; ----------------------------------------------------------------------
; DATOS rivales_de_la_pista: Tres fichas de 16 bytes
;   0x3ecc..0x3efc  (48 bytes)
DATA_rivales_de_la_pista:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ecc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3edc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3eec  ................

; ----------------------------------------------------------------------
; DATOS rivales_al_empezar: Lo mismo, y por donde va cada uno: vueltas y
;   velocidad
;   0x3efc..0x4000  (260 bytes)
DATA_rivales_al_empezar:
	defb 0fch,006h,010h,000h,0f2h,03fh,045h,000h,0e0h,000h,050h,005h,002h,001h,004h,01eh	; 3efc  .....?E...P.....
	defb 056h,005h,010h,000h,048h,03fh,056h,000h,0c0h,000h,060h,006h,002h,000h,000h,03ch	; 3f0c  V...H?V...`....<
	defb 0cah,007h,010h,000h,07ah,03fh,001h,080h,000h,000h,000h,000h,003h,002h,001h,0e2h	; 3f1c  ....z?..........
	defb 005h,000h,009h,008h,009h,010h,00eh,018h,00eh,020h,00ah,028h,00dh,030h,011h,038h	; 3f2c  ......... .(.0.8
	defb 010h,040h,018h,048h,01fh,050h,031h,058h,057h,060h,069h,068h,0b0h,060h,071h,068h	; 3f3c  .@.H.P1XW`ih.`qh
	defb 08eh,060h,051h,068h,013h,070h,04ch,068h,019h,060h,009h,058h,023h,060h,036h,068h	; 3f4c  .`Qh.pLh.`.X#`6h
	defb 090h,070h,036h,068h,005h,060h,004h,058h,004h,050h,001h,048h,002h,040h,001h,038h	; 3f5c  .p6h.`.X.P.H.@.8
	defb 003h,030h,004h,028h,001h,020h,002h,018h,001h,010h,002h,008h,0ffh,0ffh,007h,008h	; 3f6c  .0.(. ..........
	defb 00ah,010h,00bh,018h,00bh,020h,00ah,028h,008h,030h,00dh,038h,009h,040h,010h,048h	; 3f7c  ..... .(.0.8.@.H
	defb 006h,050h,00bh,058h,007h,060h,026h,068h,079h,070h,0ffh,068h,04ch,068h,056h,070h	; 3f8c  .P.X.`&hyp.hLhVp
	defb 025h,068h,018h,060h,05ch,058h,023h,060h,036h,058h,005h,060h,00ch,068h,008h,070h	; 3f9c  %h.`\X#`6X.`.h.p
	defb 014h,078h,007h,070h,00bh,068h,006h,060h,03eh,058h,01eh,060h,020h,058h,036h,050h	; 3fac  .x.p.h.`>X.` X6P
	defb 005h,058h,018h,060h,005h,058h,011h,050h,025h,048h,001h,050h,037h,058h,00dh,050h	; 3fbc  .X.`.X.P%H.P7X.P
	defb 007h,048h,004h,040h,001h,038h,002h,030h,001h,028h,002h,020h,001h,018h,002h,010h	; 3fcc  .H.@.8.0.(. ....
	defb 001h,008h,0ffh,0ffh,007h,008h,015h,010h,014h,018h,00dh,020h,013h,028h,01bh,030h	; 3fdc  ........... .(.0
	defb 00ch,038h,012h,040h,021h,048h,0bfh,050h,090h,058h,031h,060h,059h,058h,027h,060h	; 3fec  .8.@!H.P.X1`YX'`
	defb 0feh,058h,015h,060h	; 3ffc

; ----------------------------------------------------------------------
; DATOS mas_recorrido_de_los_rivales: Mas recorrido de los rivales
;   0x4000..0x4002  (2 bytes)
DATA_mas_recorrido_de_los_rivales:
	defb 06bh,058h	; 4000

; ----------------------------------------------------------------------
; DATOS bloques_del_decorado: Puntos y colores: 136 bytes cada uno
;   0x4002..0x7518  (13590 bytes)
DATA_bloques_del_decorado:
	defb 038h,060h,038h,058h,055h,060h,010h,068h,01fh,060h,02fh,058h,03dh,050h,050h,058h	; 4002  8`8XU`.h.`/X=PPX
	defb 01fh,050h,004h,048h,004h,040h,001h,038h,003h,030h,001h,028h,002h,020h,004h,018h	; 4012  .P.H.@.8.0.(. ..
	defb 001h,010h,005h,008h,0ffh,0ffh,000h,02fh,070h,000h,07eh,05fh,06fh,0ffh,040h,03eh	; 4022  ......./p.~_o.@>
	defb 0e0h,000h,048h,086h,0cah,0aah,055h,069h,025h,055h,04dh,017h,0efh,0ffh,055h,073h	; 4032  ..H...Ui%UM...Us
	defb 077h,0ffh,04dh,078h,0f7h,0ffh,056h,0f9h,0f7h,0ffh,04eh,0f8h,0fbh,0ffh,056h,0f8h	; 4042  w.Mx..V...N...V.
	defb 0fbh,0ffh,04eh,0f4h,07bh,0ffh,056h,0f6h,07bh,0ffh,04eh,0f6h,03bh,0ffh,056h,0f7h	; 4052  ..N.{.V.{.N.;.V.
	defb 03bh,0ffh,04ch,0efh,03bh,0ffh,051h,0efh,0b3h,0ffh,049h,09fh,023h,0ffh,053h,0dfh	; 4062  ;.L.;.Q...I.#.S.
	defb 03bh,0ffh,04bh,0dfh,03bh,0ffh,053h,0dfh,07bh,0ffh,047h,09fh,07bh,0ffh,057h,0beh	; 4072  ;.K.;.S.{.G.{.W.
	defb 07bh,0ffh,043h,0beh,07bh,0ffh,054h,0beh,0e7h,0ffh,04bh,07fh,01bh,0ffh,04fh,080h	; 4082  {.C.{.T...K...O.
	defb 07ch,000h,06fh,0bfh,07dh,0ffh,000h,000h,000h,000h,02ah,0a9h,055h,04ah,07fh,0fah	; 4092  |.o.}.....*.UJ..
	defb 0bfh,0d5h,059h,0dbh,0fbh,05fh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 40a2  ..Y.._GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,038h,03bh,030h,000h,036h,076h,0cfh,0ffh,000h,0b6h	; 40b2  GGGGGG8;0.6v....
	defb 0e0h,000h,038h,0ceh,0cah,0aah,035h,0ffh,015h,055h,03dh,0ffh,0efh,0ffh,059h,0f7h	; 40c2  ..8...5..U=...Y.
	defb 0b7h,0ffh,045h,0f3h,03bh,0ffh,056h,0fch,03dh,0ffh,04eh,0fch,05eh,0ffh,057h,07ch	; 40d2  ..E.;.V.=.N.^.W|
	defb 02fh,07fh,04fh,07dh,01fh,07fh,057h,07dh,08fh,0bfh,04fh,07dh,0e7h,0bfh,057h,0bdh	; 40e2  /.O}..W}..O}..W.
	defb 0f3h,0dfh,04fh,0bdh,0fbh,0dfh,057h,07bh,0f7h,03fh,04eh,0dbh,0efh,0bfh,056h,0e7h	; 40f2  ..O...W{.?N...V.
	defb 0efh,07fh,04dh,0f7h,0dfh,07fh,055h,0f7h,0deh,0ffh,04bh,0efh,0deh,0ffh,053h,0efh	; 4102  ..M...U...K...S.
	defb 0bdh,0ffh,04bh,0dfh,04bh,0ffh,054h,0beh,0f7h,0ffh,04bh,07eh,0ebh,0ffh,04fh,080h	; 4112  ..K.K.T...K~..O.
	defb 03ch,000h,06fh,0bfh,09dh,0ffh,000h,000h,000h,000h,02ah,0a9h,055h,04ah,07fh,0fah	; 4122  <.o.......*.UJ..
	defb 0bfh,0d5h,059h,0dbh,0fbh,05fh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4132  ..Y.._GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,000h,03fh,080h,000h,0ffh,0bdh,07fh,0ffh,000h,04fh	; 4142  GGGGGG.?.......O
	defb 000h,001h,0aah,0e7h,02ah,0a9h,055h,0f2h,055h,055h,0fdh,0f5h,07fh,0fdh,0fdh,0fah	; 4152  ....*.U.UU......
	defb 0bfh,0fdh,0fdh,0fah,0dfh,0fdh,0feh,0f9h,0efh,0fdh,0feh,0fbh,0efh,0fdh,0feh,0fbh	; 4162  ................
	defb 0f7h,0fdh,0feh,0f9h,0f7h,0fdh,0feh,0f8h,0f7h,0fdh,0ffh,07ah,0fbh,0fdh,0ffh,07ah	; 4172  ...........z...z
	defb 07bh,0fdh,0ffh,0b3h,03bh,0fdh,0ffh,063h,01bh,0fdh,0ffh,077h,077h,0fdh,0feh,0f6h	; 4182  {...;..c...ww...
	defb 077h,0fdh,0feh,0f6h,0efh,0fdh,0feh,0f6h,0efh,0fdh,0ffh,06eh,0efh,0fdh,0ffh,06eh	; 4192  w..........n...n
	defb 09fh,0fdh,0ffh,00eh,05fh,0fdh,0ffh,02eh,09fh,0fdh,0ffh,04eh,04fh,0fdh,000h,0b1h	; 41a2  ...._......NO...
	defb 030h,001h,0feh,0f9h,0fbh,0ffh,000h,000h,000h,000h,054h,0aah,0a5h,055h,0edh,077h	; 41b2  0.........T..U.w
	defb 0eeh,0bah,0d5h,0dfh,06bh,0efh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 41c2  ....k.GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,040h,000h	; 41d2  GGGGGG........@.
	defb 000h,000h,04ah,0aah,0aah,0aah,055h,055h,055h,055h,04fh,0ffh,0ffh,0ffh,057h,0ffh	; 41e2  ..J...UUUUO...W.
	defb 0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh	; 41f2  ..O...W...O...W.
	defb 0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh	; 4202  ..O...W...O...W.
	defb 0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh	; 4212  ..O...W...O...W.
	defb 0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh	; 4222  ..O...W...O...W.
	defb 0ffh,0ffh,04fh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,040h,000h	; 4232  ..O...W...O...@.
	defb 000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h,02ah,0a9h,055h,04ah,07fh,0fah	; 4242  ..........*.UJ..
	defb 0bfh,0d5h,059h,0dbh,0fbh,05fh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4252  ..Y.._GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,07eh,000h,072h,000h,07dh,0ffh,0bah,0ffh,07eh,000h	; 4262  GGGGGG~.r.}...~.
	defb 012h,001h,07eh,000h,00ah,0a9h,07dh,0ffh,092h,055h,07eh,000h,022h,0fdh,07fh,0d5h	; 4272  ..~...}..U~."...
	defb 052h,0fdh,07fh,0ffh,0eah,0fdh,07fh,0ffh,0f2h,0fdh,02ah,0aah,0a2h,0fdh,07fh,0ffh	; 4282  R.........*.....
	defb 0f2h,0fdh,07fh,0ffh,0fah,0fdh,07fh,0ffh,0f2h,0fdh,07fh,0ffh,0eah,0fdh,07fh,0ffh	; 4292  ................
	defb 0f2h,0fdh,07fh,0ffh,0eah,0fdh,07fh,0ffh,0f2h,0fdh,07fh,0ffh,0e2h,0fdh,07fh,0ffh	; 42a2  ................
	defb 0d2h,0fdh,07fh,0ffh,0a2h,0fdh,055h,055h,042h,0fdh,07fh,0ffh,0a2h,0fdh,07fh,0fdh	; 42b2  ......UUB.......
	defb 042h,0fdh,07fh,0aah,082h,0fdh,000h,000h,000h,0fdh,07fh,0ffh,0aah,0fdh,07fh,0dbh	; 42c2  B...............
	defb 002h,001h,07fh,0ffh,0feh,0ffh,000h,000h,000h,000h,054h,0aah,0a5h,055h,0edh,077h	; 42d2  ..........T..U.w
	defb 0eeh,0bah,0d5h,0dfh,06bh,0efh,046h,046h,006h,047h,046h,046h,006h,047h,046h,046h	; 42e2  ....k.FF.GFF.GFF
	defb 006h,047h,046h,046h,006h,047h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,040h,000h	; 42f2  .GFF.G........@.
	defb 000h,000h,040h,000h,000h,000h,045h,055h,055h,055h,04ah,0aah,0aah,0aah,045h,055h	; 4302  ..@...EUUUJ...EU
	defb 055h,055h,04ah,0aah,0aah,0aah,045h,055h,055h,051h,04ah,0aah,0aah,0a7h,045h,055h	; 4312  UUJ...EUUQJ...EU
	defb 050h,05fh,04ah,0aah,08fh,01fh,044h,000h,07fh,0deh,04ah,0ffh,0ffh,0ffh,044h,0ffh	; 4322  P_J...D...J...D.
	defb 0f9h,0ffh,048h,001h,0f0h,0ffh,044h,001h,0f4h,0ffh,04ah,001h,0f9h,0feh,044h,0ffh	; 4332  ..H...D...J...D.
	defb 0ffh,0dfh,048h,0ffh,0ffh,01fh,044h,001h,0efh,09fh,04ah,001h,0e7h,0deh,044h,001h	; 4342  ..H...D...J...D.
	defb 0e3h,0e0h,04ah,0ffh,0e1h,080h,044h,0ffh,0c0h,001h,048h,000h,008h,00ah,040h,000h	; 4352  ..J...D...H...@.
	defb 000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h,02ah,0a9h,055h,04fh,07fh,0fah	; 4362  ..........*.UO..
	defb 0bfh,0d0h,059h,0dbh,0fbh,055h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4372  ..Y..UFFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 4382  FFFFFF..........
	defb 000h,001h,000h,00ah,00ch,001h,055h,03fh,04eh,055h,0a8h,0ffh,02fh,029h,053h,0f8h	; 4392  ......U?NU../)S.
	defb 001h,095h,003h,0e3h,0fdh,0c9h,0fbh,0cfh,0fdh,0e5h,0ffh,0ffh,001h,0c1h,0ffh,0f8h	; 43a2  ................
	defb 001h,085h,03fh,0e0h,02fh,009h,03bh,0c7h,08eh,015h,073h,0dfh,08ch,029h,0fbh,0fch	; 43b2  ..?./.;...s..)..
	defb 000h,055h,0ffh,0f0h,000h,0a9h,03fh,0c0h,001h,055h,03dh,080h,0a2h,0a9h,078h,005h	; 43c2  .U....?..U=...x.
	defb 055h,055h,0f2h,00ah,0aah,0a9h,0c0h,055h,055h,055h,002h,0aah,0aah,0a9h,005h,055h	; 43d2  UU.....UUU.....U
	defb 055h,055h,02ah,0aah,0aah,0a9h,055h,055h,055h,055h,0aah,0aah,0aah,0a9h,000h,000h	; 43e2  UU*...UUUU......
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0f8h,0aah,0a5h,055h,005h,077h	; 43f2  .............U.w
	defb 0eeh,0bah,095h,0dfh,06bh,0efh,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4402  ....k.FFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,040h,000h	; 4412  FFFFFF........@.
	defb 000h,000h,040h,000h,000h,000h,045h,053h,0e5h,055h,04ah,0a7h,0cah,0aah,045h,047h	; 4422  ..@...ES.UJ...EG
	defb 0d5h,055h,048h,00fh,080h,000h,045h,0ffh,0ffh,0feh,049h,0ffh,0c0h,070h,045h,0ffh	; 4432  .UH...E...I..pE.
	defb 01fh,017h,048h,00eh,07fh,0c7h,045h,04eh,0fbh,0e7h,04ah,09eh,0f1h,0e7h,045h,05eh	; 4442  ..H...EN..J...E^
	defb 0f1h,0e7h,04ah,09eh,0f1h,0e7h,045h,05eh,0fbh,0efh,04ah,09eh,07fh,0cfh,040h,01fh	; 4452  ..J...E^..J...@.
	defb 01fh,01fh,04fh,0cfh,0c0h,07eh,04fh,0efh,0f7h,0fch,040h,007h,0f7h,0f9h,045h,051h	; 4462  ..O..~O...@...EQ
	defb 0f7h,0e0h,04ah,0a8h,037h,00ah,045h,055h,000h,055h,04ah,0aah,0aah,0aah,040h,000h	; 4472  ..J.7.EU.UJ...@.
	defb 000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h,02ah,0a9h,055h,04fh,07fh,0fah	; 4482  ..........*.UO..
	defb 0bfh,0d0h,059h,0dbh,0fbh,055h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4492  ..Y..UFFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 44a2  FFFFFF..........
	defb 000h,001h,000h,000h,000h,001h,055h,055h,055h,055h,0aah,0aah,0aah,0a9h,055h,055h	; 44b2  ......UUUU....UU
	defb 055h,055h,0aah,0aah,0aah,0a9h,055h,055h,055h,055h,000h,0a0h,00ah,0a9h,07ch,047h	; 44c2  UU....UUUU....|G
	defb 0c5h,055h,0ffh,01fh,0f2h,0a9h,0efh,0beh,0f9h,055h,0c7h,0bch,07ah,0a9h,0c7h,0bch	; 44d2  .U.......U..z...
	defb 079h,055h,0c7h,0bch,078h,0a9h,0efh,0beh,0fah,055h,0ffh,01fh,0f2h,029h,07ch,007h	; 44e2  yU..x....U...)|.
	defb 0cah,095h,000h,000h,007h,009h,0f7h,03bh,0fdh,0e5h,0e8h,04ah,027h,009h,00eh,057h	; 44f2  .......;...J'..W
	defb 04ah,095h,082h,094h,042h,029h,03ch,0e8h,092h,055h,082h,002h,02ah,0a9h,000h,000h	; 4502  J...B)<..U..*...
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0f8h,0aah,0a5h,055h,005h,077h	; 4512  .............U.w
	defb 0eeh,0bah,095h,0dfh,06bh,0efh,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4522  ....k.FFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,000h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,060h,000h	; 4532  FFFFFF....?...`.
	defb 000h,000h,04ah,0aah,0aah,0aah,048h,088h,088h,088h,04ah,0aah,0aah,0aah,04ah,0aah	; 4542  ..J...H...J...J.
	defb 0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah	; 4552  ..J...J...J...J.
	defb 0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah	; 4562  ..J...J...J...J.
	defb 0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah	; 4572  ..J...J...J...J.
	defb 0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah,0aah,0aah,04ah,0aah	; 4582  ..J...J...J...J.
	defb 0aah,0aah,060h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,040h,000h,000h,000h,040h,080h	; 4592  ..`...?...@...@.
	defb 000h,000h,07ch,01fh,0ffh,0ffh,001h,0c0h,000h,000h,02ah,0a9h,055h,04ah,07fh,0fah	; 45a2  ..|.......*.UJ..
	defb 0bfh,0d5h,059h,0dbh,0fbh,05fh,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 45b2  ..Y.._EEEEEEEEEE
	defb 045h,045h,047h,047h,047h,047h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h	; 45c2  EEGGGG..........
	defb 000h,003h,0aah,0aah,0aah,0a9h,088h,088h,088h,089h,0aah,0aah,0aah,0a9h,0aah,0aah	; 45d2  ................
	defb 0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah	; 45e2  ................
	defb 0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah	; 45f2  ................
	defb 0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah	; 4602  ................
	defb 0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0a9h,0aah,0aah	; 4612  ................
	defb 0aah,0a9h,000h,000h,000h,003h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,001h,000h,000h	; 4622  ................
	defb 000h,081h,0ffh,0ffh,0fch,01fh,000h,000h,001h,0c0h,054h,0aah,0a5h,055h,0edh,077h	; 4632  ..........T..U.w
	defb 0eeh,0bah,0d5h,0dfh,06bh,0efh,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 4642  ....k.EEEEEEEEEE
	defb 045h,045h,047h,047h,047h,047h,000h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,060h,000h	; 4652  EEGGGG....?...`.
	defb 000h,000h,048h,08ah,08ah,0aah,048h,0a8h,0a8h,088h,048h,088h,08ah,0aah,048h,0aah	; 4662  ..H...H...H...H.
	defb 0aah,0aah,048h,088h,08ah,0aah,04ah,0a8h,0aah,0aah,04ah,088h,08ah,0aah,04ah,0a8h	; 4672  ..H...J...J...J.
	defb 0aah,0aah,04ah,088h,08ah,0aah,04ah,0aah,0aah,0aah,04ah,08ah,08ah,0aah,04ah,0aah	; 4682  ..J...J...J...J.
	defb 0aah,0aah,048h,08ah,08ah,0aah,048h,0aah,0aah,0aah,048h,08ah,08ah,0aah,04ah,08ah	; 4692  ..H...H...H...J.
	defb 0aah,0aah,048h,08ah,08ah,0aah,04ah,08ah,0aah,0aah,048h,08ah,08ah,0aah,04ah,0aah	; 46a2  ..H...J...H...J.
	defb 0aah,0aah,060h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,040h,000h,000h,000h,04ah,080h	; 46b2  ..`...?...@...J.
	defb 054h,000h,064h,01fh,029h,0ffh,001h,0c0h,000h,000h,02ah,0a9h,055h,04ah,07fh,0fah	; 46c2  T.d.).....*.UJ..
	defb 0bfh,0d5h,059h,0dbh,0fbh,05fh,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 46d2  ..Y.._EEEEEEEEEE
	defb 045h,045h,047h,047h,047h,047h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h	; 46e2  EEGGGG..........
	defb 000h,003h,0aah,08ah,0aah,0a9h,088h,0a8h,088h,089h,0aah,088h,0aah,0a9h,0aah,0aah	; 46f2  ................
	defb 08ah,0a9h,0aah,08ah,0aah,0a9h,0aah,0a8h,08ah,0a9h,0aah,088h,0aah,0a9h,0aah,0aah	; 4702  ................
	defb 08ah,0a9h,0aah,088h,0aah,0a9h,0aah,0a8h,08ah,0a9h,0aah,08ah,0aah,0a9h,0aah,0aah	; 4712  ................
	defb 08ah,0a9h,0aah,08ah,0aah,0a9h,0aah,0aah,08ah,0a9h,0aah,08ah,08ah,0a9h,0aah,0aah	; 4722  ................
	defb 0aah,0a9h,0aah,08ah,08ah,0a9h,0aah,0aah,0aah,0a9h,0aah,08ah,08ah,0a9h,0aah,0aah	; 4732  ................
	defb 08ah,0a9h,000h,000h,000h,003h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,001h,000h,091h	; 4742  ................
	defb 010h,081h,0feh,028h,0a8h,01fh,000h,000h,001h,0c0h,054h,0aah,0a5h,055h,0edh,077h	; 4752  ...(......T..U.w
	defb 0eeh,0bah,0d5h,0dfh,06bh,0efh,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 4762  ....k.EEEEEEEEEE
	defb 045h,045h,047h,047h,047h,047h,000h,000h,000h,0ffh,0ffh,0ffh,00fh,0ffh,000h,000h	; 4772  EEGGGG..........
	defb 0ffh,0ffh,0aah,00fh,0ffh,0ffh,050h,0ffh,0ffh,0ffh,0e7h,0ffh,0f0h,000h,0dfh,0f0h	; 4782  ......P.........
	defb 00fh,0ffh,0a0h,00fh,0ffh,0ffh,09dh,0d7h,0ffh,0ffh,0b5h,017h,0feh,000h,0aah,02fh	; 4792  .............../
	defb 0f8h,000h,093h,0efh,0e0h,000h,080h,01fh,0c0h,056h,000h,000h,001h,000h,0ffh,0ffh	; 47a2  .........V......
	defb 004h,000h,000h,000h,008h,000h,000h,000h,000h,01fh,080h,000h,010h,064h,0e4h,088h	; 47b2  .............d..
	defb 000h,0feh,0c0h,000h,020h,0bbh,080h,000h,021h,0ffh,0bfh,0ffh,021h,0f6h,080h,000h	; 47c2  .... ...!...!...
	defb 021h,063h,0c0h,000h,001h,07dh,0ffh,0ffh,0c0h,0feh,0ffh,0ffh,0c0h,0d4h,000h,000h	; 47d2  !c...}..........
	defb 000h,068h,0ffh,0ffh,0e0h,01eh,000h,000h,000h,000h,054h,0aah,0a0h,000h,0edh,077h	; 47e2  .h........T....w
	defb 0e8h,000h,0d5h,0dfh,068h,000h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 47f2  ....h.GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,0ffh,0fbh,0ffh,0eah,0ffh,0f7h,0ffh,0ffh,0ffh,0f7h	; 4802  GGGGGG..........
	defb 0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,000h,00ah,0aah,0aah,0ffh,0f7h,0ffh,0ffh,0ffh,0f7h	; 4812  ................
	defb 0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,03fh,097h,0ffh,0ffh,00dh,042h	; 4822  ..........?....B
	defb 0aah,0aah,003h,09fh,0ffh,0ffh,001h,000h,000h,000h,040h,080h,000h,000h,008h,07fh	; 4832  ..........@.....
	defb 0ffh,0ffh,004h,077h,0ffh,0ffh,000h,037h,0ffh,0ffh,082h,037h,0ffh,0ffh,040h,037h	; 4842  ...w...7...7..@7
	defb 0ffh,0ffh,081h,000h,000h,000h,021h,01bh,0ffh,0ffh,0a1h,011h,055h,055h,001h,00ah	; 4852  ......!.....UU..
	defb 0aah,0aah,020h,000h,000h,000h,000h,01ah,0c9h,02ch,000h,000h,000h,000h,080h,000h	; 4862  .. ......,......
	defb 000h,000h,001h,0ffh,0ffh,0ffh,000h,000h,000h,000h,002h,0a9h,055h,04ah,007h,0fah	; 4872  ............UJ..
	defb 0bfh,0d5h,009h,0dbh,0fbh,05fh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4882  ....._GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,0aah,0aah,0a8h,0aah,0ffh,0f8h,00fh,0ffh,0ffh,0f2h	; 4892  GGGGGG..........
	defb 01dh,0ffh,0ffh,0ffh,0fdh,0ffh,0aah,0aah,0aah,0aah,0ffh,0ffh,09dh,0ffh,0ffh,0ffh	; 48a2  ................
	defb 09fh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,0aah	; 48b2  ................
	defb 0aah,0aah,0ffh,0ffh,0fbh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 48c2  ................
	defb 0fdh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh	; 48d2  ................
	defb 0fdh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0feh,0ffh,055h,055h,054h,055h,0aah,0aah	; 48e2  ..........UUTU..
	defb 0aah,0aah,000h,000h,000h,000h,08ah,0c9h,088h,0cch,000h,000h,000h,000h,000h,000h	; 48f2  ................
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,054h,0ffh,08ah,0abh,0edh,000h	; 4902  ..........T.....
	defb 057h,07eh,0d5h,059h,05dh,0f7h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4912  W~.Y].GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,0aah,0aah,0aah,0aah,0ffh,0ffh,080h,0dfh,0ffh,0ffh	; 4922  GGGGGG..........
	defb 021h,0dfh,0ffh,0ffh,0ffh,0dfh,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh	; 4932  !...............
	defb 0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0feh,055h,0ffh,0ffh,0f9h,0ffh,0aah,0aah	; 4942  .........U......
	defb 0a6h,000h,0ffh,0ffh,0d8h,000h,000h,000h,0a0h,056h,000h,001h,041h,000h,0ffh,0ffh	; 4952  .........V..A...
	defb 044h,000h,0ffh,0feh,088h,000h,0ffh,0feh,080h,01fh,0ffh,0fdh,010h,064h,0ffh,0fdh	; 4962  D............d..
	defb 000h,0feh,000h,000h,020h,0bbh,0ffh,0ffh,021h,0ffh,055h,055h,021h,0f6h,0aah,0aah	; 4972  .... ...!.UU!...
	defb 021h,063h,000h,000h,001h,07dh,092h,0c8h,000h,0feh,000h,001h,0c0h,0d4h,040h,000h	; 4982  !c...}........@.
	defb 000h,068h,07fh,0ffh,0e0h,01eh,000h,000h,000h,000h,02ah,0a9h,050h,000h,07fh,0fah	; 4992  .h........*.P...
	defb 0b8h,000h,059h,0dbh,0f8h,000h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 49a2  ..Y...GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,0aah,0aah,0abh,0a8h,0ffh,0ffh,0ffh,0a5h,0ffh,0ffh	; 49b2  GGGGGG..........
	defb 0ffh,0bdh,0ffh,0ffh,0ffh,081h,0aah,0aah,0aah,0bdh,0ffh,0ffh,0ffh,081h,0ffh,0ffh	; 49c2  ................
	defb 0ffh,08dh,0ffh,0ffh,0ffh,0a5h,055h,055h,055h,099h,0ffh,0ffh,0ffh,0c1h,00ch,000h	; 49d2  ......UUU.......
	defb 000h,001h,003h,0ffh,0ffh,0fdh,001h,000h,000h,001h,040h,0b4h,0aah,0a5h,008h,040h	; 49e2  ..........@....@
	defb 000h,000h,004h,02bh,0bah,0aah,000h,000h,000h,000h,082h,010h,000h,001h,040h,010h	; 49f2  ...+..........@.
	defb 000h,001h,081h,00ah,0edh,08dh,021h,008h,000h,03dh,0a1h,008h,001h,0fdh,001h,008h	; 4a02  ......!..=......
	defb 01fh,0fdh,020h,007h,0ffh,0fdh,000h,0ffh,0ffh,0fdh,000h,0ffh,0ffh,0fdh,080h,000h	; 4a12  .. .............
	defb 000h,001h,001h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0aah,0a5h,055h,005h,077h	; 4a22  .............U.w
	defb 0eeh,0bah,005h,0dfh,06bh,0efh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4a32  ....k.GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,000h,06ah,000h,000h,0ffh,072h,0ffh,0feh,000h,05ah	; 4a42  GGGGGG.j...r...Z
	defb 000h,003h,0aah,072h,0aah,0a9h,088h,07ah,088h,089h,0aah,072h,0aah,0a9h,0aah,06ah	; 4a52  ...r...z...r...j
	defb 0aah,0a9h,0aah,072h,0aah,0a9h,0aah,07ah,0aah,0a9h,0aah,052h,0aah,0a9h,0aah,07ah	; 4a62  ...r...z...R...z
	defb 0aah,0a9h,0aah,072h,0aah,0a9h,0aah,06ah,0aah,0a9h,0aah,072h,0aah,0a9h,0aah,06ah	; 4a72  ...r...j...r...j
	defb 0aah,0a9h,0aah,000h,02ah,0a9h,0aah,0ffh,02ah,0a9h,0aah,0a9h,02ah,0a9h,0aah,0f5h	; 4a82  ....*...*...*...
	defb 02ah,0a9h,0aah,0c1h,02ah,0a9h,0aah,0d1h,02ah,0a9h,0aah,0d9h,02ah,0a9h,0aah,0d1h	; 4a92  *...*...*...*...
	defb 02ah,0a9h,000h,0c9h,000h,003h,0feh,0d1h,07fh,0feh,000h,0c1h,000h,001h,000h,0a9h	; 4aa2  *...............
	defb 000h,081h,0feh,0d1h,07ch,01fh,000h,000h,001h,0c0h,054h,0aah,0a5h,055h,0edh,077h	; 4ab2  ....|.....T..U.w
	defb 0eeh,0bah,0d5h,0dfh,06bh,0efh,045h,007h,045h,045h,045h,007h,045h,045h,045h,007h	; 4ac2  ....k.E.EEE.EEE.
	defb 045h,045h,047h,007h,047h,047h,000h,000h,000h,000h,07fh,0feh,03fh,0feh,05fh,0bfh	; 4ad2  EEG.GG......?._.
	defb 06fh,0bbh,055h,0fbh,055h,0edh,04ah,0afh,04ah,0bfh,060h,015h,061h,055h,03fh,0feh	; 4ae2  o.U.U.J.J.`.aU?.
	defb 03fh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,044h,029h,054h,015h,0aah,054h	; 4af2  ?.........D)T..T
	defb 0a8h,04ah,055h,028h,055h,015h,000h,000h,000h,000h,01fh,0ffh,02fh,0dfh,0aah,02bh	; 4b02  .JU(U......./..+
	defb 054h,0aah,015h,055h,029h,055h,000h,000h,000h,000h,076h,03fh,0feh,03dh,0abh,055h	; 4b12  T..U)U....v?.=.U
	defb 055h,06ah,055h,028h,0abh,045h,000h,000h,000h,000h,01dh,0d6h,03dh,0f7h,0aah,0abh	; 4b22  UjU(.E......=...
	defb 04ah,0aah,015h,015h,015h,015h,040h,048h,020h,040h,092h,059h,022h,092h,08ah,0b3h	; 4b32  J.....@H @.Y"...
	defb 06ah,0aah,0d5h,054h,0a5h,054h,06ah,0aah,08fh,0abh,0d5h,0d7h,055h,056h,0bah,0bah	; 4b42  j..T.Tj.....UV..
	defb 0bbh,03ah,054h,051h,0d5h,054h,047h,047h,047h,047h,007h,007h,007h,007h,007h,007h	; 4b52  .:TQ.TGGGG......
	defb 007h,007h,044h,044h,044h,044h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,040h,000h	; 4b62  ..DDDD........@.
	defb 000h,000h,040h,000h,000h,000h,045h,055h,055h,055h,04ah,0aah,0aah,0aah,045h,055h	; 4b72  ..@...EUUUJ...EU
	defb 055h,055h,04ah,0aah,0aah,0aah,044h,000h,000h,005h,04ah,0ffh,07fh,0aah,044h,080h	; 4b82  UUJ...D...J...D.
	defb 040h,0a5h,04ah,0aah,054h,0aah,044h,080h,040h,0a5h,04ah,0ffh,07fh,0aah,044h,001h	; 4b92  @.J.T.D.@.J...D.
	defb 040h,0a5h,04ah,0a9h,04ah,0aah,044h,001h,054h,0a0h,04ah,0ffh,04ah,0bfh,044h,000h	; 4ba2  @.J.J.D.T.J.J.D.
	defb 014h,000h,04ah,0aah,0aah,0aah,045h,055h,055h,055h,04ah,0aah,0aah,0aah,045h,055h	; 4bb2  ..J...EUUUJ...EU
	defb 055h,055h,04ah,0aah,0aah,0aah,045h,055h,055h,050h,04ah,0aah,0aah,00fh,040h,000h	; 4bc2  UUJ...EUUPJ...@.
	defb 000h,0f0h,07fh,0ffh,00fh,004h,000h,000h,0f0h,04ah,02dh,00fh,004h,0ach,050h,0f0h	; 4bd2  .........J-...P.
	defb 04ah,0cah,00fh,00ch,0ach,0ach,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4be2  J.....GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 4bf2  GGGGGG..........
	defb 000h,001h,000h,000h,000h,001h,055h,055h,055h,055h,0aah,0aah,0aah,0a9h,055h,055h	; 4c02  ......UUUU....UU
	defb 055h,055h,0aah,0aah,0aah,0a9h,040h,000h,000h,015h,09fh,07eh,03fh,0c9h,044h,043h	; 4c12  UU....@....~?.DC
	defb 020h,055h,0a5h,049h,0aah,049h,054h,054h,0a0h,055h,0a5h,04ah,0bfh,0c9h,054h,054h	; 4c22   U.I.ITT.U.J..TT
	defb 0a0h,055h,0a5h,049h,0aah,049h,004h,043h,025h,050h,0dfh,07eh,02ah,00fh,000h,000h	; 4c32  .U.I.I.C%P.~*...
	defb 080h,0f1h,0aah,0aah,00fh,001h,055h,050h,0f0h,049h,0aah,00fh,004h,0adh,050h,0f0h	; 4c42  ......UP.I....P.
	defb 04ah,0c9h,00fh,004h,0ach,0adh,0f0h,04ah,0cah,0c9h,004h,0ach,0ach,0adh,04ah,0cah	; 4c52  J......J......J.
	defb 0cah,0c9h,0ach,0ach,0ach,0adh,0cah,0cah,0cah,0c9h,0ach,0ach,0ach,0adh,0cah,0cah	; 4c62  ................
	defb 0cah,0c9h,0ach,0ach,0ach,0adh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 4c72  ......GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,05eh,05ah,05eh,05eh,07dh,07dh,07ch,07dh,05eh,05eh	; 4c82  GGGGGG^Z^^}}|}^^
	defb 056h,05eh,07dh,07dh,07dh,07ch,05eh,05eh,05ah,05ah,07bh,07dh,07dh,07dh,05eh,05eh	; 4c92  V^}}}|^^ZZ{}}}^^
	defb 058h,05eh,07dh,07ch,07dh,07dh,058h,05ah,05eh,05eh,07dh,07dh,07dh,07dh,05eh,05eh	; 4ca2  X^}|}}XZ^^}}}}^^
	defb 05eh,05ch,07fh,077h,07dh,07dh,05eh,05eh,05eh,05eh,07dh,07dh,07ch,075h,05eh,05eh	; 4cb2  ^\.w}}^^^^}}|u^^
	defb 05eh,05eh,077h,07dh,07dh,07ch,05eh,05eh,05ah,05ah,07dh,07dh,07dh,07dh,05eh,058h	; 4cc2  ^^w}}|^^ZZ}}}}^X
	defb 05eh,05eh,07fh,07dh,075h,07dh,05ah,05eh,05ch,056h,07dh,07ch,07dh,07dh,05ah,05eh	; 4cd2  ^^.}u}Z^\V}|}}Z^
	defb 05eh,05ah,015h,011h,01dh,03dh,040h,048h,020h,040h,092h,059h,022h,092h,08ah,0b3h	; 4ce2  ^Z...=@H @.Y"...
	defb 06ah,0aah,0d5h,054h,0a5h,054h,06ah,0aah,08fh,0abh,0d5h,0d7h,055h,056h,0bah,0bah	; 4cf2  j..T.Tj.....UV..
	defb 0bbh,03ah,054h,051h,0d5h,054h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 4d02  .:TQ.TFFFFFFFFFF
	defb 046h,046h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d12  FFDDDD..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 4d92  ......EEEEEEEEEE
	defb 045h,045h,045h,045h,045h,045h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4da2  EEEEEE..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4db2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh	; 4dd2  ................
	defb 0ffh,0c3h,0ffh,0ffh,0ffh,081h,0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0feh,0d0h,0ffh,0ffh	; 4de2  ................
	defb 0fch,0a8h,0ffh,0ffh,0f8h,0d0h,0ffh,0ffh,0f0h,0a8h,0ffh,0ffh,0e0h,054h,0ffh,0ffh	; 4df2  .............T..
	defb 0c0h,0aah,0ffh,0ffh,080h,054h,0ffh,0ffh,0feh,0a0h,0ffh,0feh,0fdh,054h,0ffh,0fch	; 4e02  .....T.......T..
	defb 0fah,02ah,0ffh,0f8h,0fch,054h,0ffh,0f0h,0fah,0aah,0ffh,0c0h,0d5h,055h,0ffh,000h	; 4e12  .*...T.......U..
	defb 0aeh,0aah,0feh,000h,05fh,055h,045h,045h,045h,045h,045h,045h,045h,045h,045h,045h	; 4e22  ...._UEEEEEEEEEE
	defb 07dh,047h,07dh,07dh,047h,047h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e32  }G}}GG..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0feh,0bfh,0feh,07fh,0fch	; 4e72  ................
	defb 01fh,0fch,07fh,0fch,08fh,0f8h,03fh,0f8h,047h,0f0h,01fh,0f0h,083h,0e0h,01fh,0c0h	; 4e82  ......?.G.......
	defb 001h,0c0h,00fh,000h,0a0h,080h,007h,0fdh,041h,0feh,003h,0fah,087h,0adh,001h,0fdh	; 4e92  ........A.......
	defb 01fh,0dfh,000h,02ah,07fh,0f7h,080h,011h,0ffh,0ffh,000h,002h,0bfh,0feh,080h,000h	; 4ea2  ...*............
	defb 057h,0ffh,050h,000h,00bh,0ffh,045h,045h,045h,045h,045h,045h,045h,045h,045h,07dh	; 4eb2  W.P...EEEEEEEEE}
	defb 045h,07dh,047h,047h,047h,047h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ec2  E}GGGG..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ed2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0feh,03fh,0ffh,0ffh,0fch,01fh	; 4ee2  ...........?....
	defb 0ffh,0ffh,0f8h,00fh,0ffh,0ffh,0f0h,087h,0ffh,0ffh,0e0h,003h,0f3h,0ffh,0c0h,081h	; 4ef2  ................
	defb 0e9h,0ffh,080h,040h,051h,0ffh,0feh,080h,008h,0ffh,0fbh,040h,034h,0ffh,0feh,080h	; 4f02  ...@Q......@4...
	defb 068h,07fh,0ddh,000h,0d4h,07fh,0aeh,021h,07ah,03fh,05dh,051h,0fch,03fh,0bah,0a2h	; 4f12  h......!z?]Q.?..
	defb 0dah,03fh,06dh,047h,0adh,01fh,0beh,08fh,0d6h,01fh,07dh,05eh,0eah,00fh,0efh,0b7h	; 4f22  .?mG......}^....
	defb 054h,00fh,0ffh,0efh,0e8h,007h,0feh,0ffh,0d5h,007h,0fdh,0efh,0aah,003h,057h,0ddh	; 4f32  T.............W.
	defb 054h,003h,0bbh,0beh,0fah,001h,045h,045h,045h,045h,07dh,045h,045h,045h,047h,047h	; 4f42  T.....EEEE}EEEGG
	defb 047h,045h,047h,047h,047h,045h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f52  GEGGGE..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh	; 4f62  ................
	defb 0ffh,0fch,0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh	; 4f72  ................
	defb 0ffh,000h,0ffh,0ffh,0feh,000h,0ffh,0ffh,0fch,000h,0ffh,0ffh,0f8h,000h,0ffh,0ffh	; 4f82  ................
	defb 0e0h,000h,0ffh,0ffh,0c0h,000h,0ffh,0ffh,0fah,0ffh,0ffh,0feh,0b9h,0ffh,0ffh,0fch	; 4f92  ................
	defb 075h,0ffh,0ffh,0f8h,0fbh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0e0h,0ffh,0ffh,0ffh,0c0h	; 4fa2  u...............
	defb 0feh,0feh,0ffh,080h,0bdh,075h,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0f8h,0ffh	; 4fb2  .....u..........
	defb 0efh,0ffh,0f0h,0feh,0ffh,0ffh,0e0h,0ffh,0fbh,0ffh,0c0h,0f5h,0d5h,07fh,080h,0fbh	; 4fc2  ................
	defb 0eah,0afh,000h,05fh,0fdh,055h,045h,045h,045h,07dh,045h,045h,07dh,07dh,045h,07dh	; 4fd2  ..._.UEEE}EE}}E}
	defb 047h,047h,07dh,047h,047h,047h,0fch,0fah,0fah,0a2h,0f8h,0f5h,0f5h,055h,0e0h,0dfh	; 4fe2  GG}GGG.......U..
	defb 0fah,00ah,080h,0bfh,0f4h,055h,000h,0ffh,0e8h,0abh,000h,0fdh,0d5h,057h,000h,0fbh	; 4ff2  .....U.......W..
	defb 0e8h,0bfh,000h,0f3h,0d1h,07eh,0f7h,0f6h,0a2h,0bch,0a7h,0fdh,055h,0fah,04fh,0feh	; 5002  .....~......U.O.
	defb 0abh,0b5h,0f7h,0fdh,057h,07bh,0efh,0eah,0bfh,0efh,0ffh,0f5h,07bh,0ffh,0ffh,0ebh	; 5012  ....W{......{...
	defb 0efh,0ffh,0ffh,0f7h,0ddh,0dfh,0ffh,0ffh,0fah,0abh,0ffh,0f7h,055h,055h,0ffh,0ebh	; 5022  ............UU..
	defb 0aah,08ah,0f5h,0f7h,051h,055h,0fah,0feh,0a8h,0a8h,0d5h,055h,045h,005h,0aah,0aah	; 5032  ....QU.....UE...
	defb 0a8h,082h,057h,055h,010h,004h,0afh,0aah,0aah,00ah,0f7h,0f4h,055h,005h,0ffh,0fah	; 5042  ..WU........U...
	defb 0aah,082h,0ffh,0f5h,055h,001h,0ffh,0dah,0eah,0a0h,0feh,0f5h,055h,040h,0f5h,068h	; 5052  ....U.......U@.h
	defb 0a8h,0a8h,0aah,0b5h,051h,054h,07dh,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5062  ....QT}GGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,0aah,000h,005h,07fh,055h,000h,000h,0bfh,0aah,040h	; 5072  GGGGGG....U....@
	defb 000h,057h,055h,000h,000h,02bh,0a8h,0a8h,040h,015h,0f5h,055h,000h,002h,0eah,02ah	; 5082  .WU..+..@..U...*
	defb 0a0h,001h,0fdh,015h,054h,000h,07ah,02ah,0aah,000h,0b5h,055h,045h,040h,07eh,0bah	; 5092  ....T.z*...UE@~.
	defb 0aah,0a0h,0ffh,0f5h,054h,054h,0efh,0dfh,0a8h,00ah,0d3h,0fdh,0d5h,014h,0a9h,0f7h	; 50a2  ....TT..........
	defb 0fah,028h,0f5h,0ebh,0f5h,055h,0ffh,0f6h,0feh,08ah,05fh,0fdh,05fh,055h,0aeh,0bfh	; 50b2  .(...U...._._U..
	defb 0aeh,0aah,057h,055h,0ffh,055h,0aah,0aah,0afh,0e8h,055h,055h,055h,054h,02ah,02ah	; 50c2  ..WU.U....UUUT**
	defb 0aah,0aah,010h,010h,051h,054h,08ah,00ah,02ah,02ah,045h,015h,014h,045h,0aah,008h	; 50d2  ....QT..**E..E..
	defb 0aah,0aah,055h,044h,054h,045h,0eah,0aah,02ah,08ah,054h,054h,015h,055h,028h,0aah	; 50e2  ..UDTE..*.TT.U(.
	defb 00ah,088h,055h,054h,041h,050h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 50f2  ..UTAPGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,077h,0d5h,0fdh,040h,0bfh,0abh,0feh,0a0h,0dfh,037h	; 5102  GGGGGGw..@.....7
	defb 0fbh,050h,0ffh,05fh,07fh,0a8h,07eh,0bbh,0bdh,0d4h,0bfh,067h,0fbh,0aah,07dh,0edh	; 5112  .P._..~....g..}.
	defb 0ffh,055h,0bfh,0feh,0feh,0a2h,057h,0f5h,05dh,075h,02bh,0eah,0aeh,0eah,015h,075h	; 5122  .U....W.]u+....u
	defb 01fh,0d1h,002h,0abh,08bh,0e2h,001h,056h,0c5h,0d1h,000h,02bh,0eah,0eah,000h,015h	; 5132  .......V...+....
	defb 0f5h,055h,040h,002h,0b8h,0aah,0a0h,000h,055h,051h,054h,000h,00ah,0aah,0a8h,000h	; 5142  .U@.....UQT.....
	defb 005h,055h,051h,000h,000h,0a2h,02ah,080h,000h,005h,055h,050h,000h,000h,022h,0aah	; 5152  .UQ...*...UP..".
	defb 000h,000h,001h,015h,040h,000h,02ah,0aah,08ah,000h,015h,045h,055h,010h,00ah,0a8h	; 5162  ....@.*....EU...
	defb 0a2h,08ah,005h,044h,051h,055h,0a0h,0a0h,028h,0aah,051h,050h,044h,045h,0a0h,0a8h	; 5172  ...DQU..(.QPDE..
	defb 0a0h,022h,040h,011h,041h,051h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5182  ."@.AQGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,03fh,0ffh	; 5192  GGGGGG........?.
	defb 0ffh,0ffh,01fh,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,007h,0ffh,0ffh,0ffh,003h,0ffh	; 51a2  ................
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,040h,03fh,0ffh,0ffh,080h,01fh,0ffh,0ffh,000h,00fh	; 51b2  ......@?........
	defb 0ffh,0ffh,0a0h,007h,0ffh,0ffh,050h,007h,0ffh,0ffh,0a8h,003h,0ffh,0ffh,050h,001h	; 51c2  ......P.......P.
	defb 0ffh,0ffh,022h,000h,0ffh,0ffh,055h,010h,07fh,0ffh,00ah,0a8h,03fh,0ffh,005h,050h	; 51d2  .."...U.....?..P
	defb 01fh,0ffh,080h,0a8h,00fh,0ffh,050h,010h,007h,0ffh,0aah,0a2h,003h,0ffh,005h,055h	; 51e2  ......P........U
	defb 001h,0ffh,000h,02ah,000h,0ffh,000h,004h,080h,07fh,000h,000h,020h,07fh,000h,000h	; 51f2  ...*........ ...
	defb 010h,03fh,000h,000h,004h,01fh,0a2h,080h,001h,00fh,051h,014h,000h,007h,08ah,0a2h	; 5202  .?........Q.....
	defb 0a0h,001h,005h,015h,004h,000h,045h,045h,045h,045h,047h,045h,045h,045h,047h,047h	; 5212  ......EEEEGEEEGG
	defb 045h,045h,047h,047h,047h,045h,000h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,06ah,0aah	; 5222  EEGGGE....?...j.
	defb 0aah,0aah,07fh,0ffh,0ffh,0ffh,055h,055h,055h,055h,02ah,0aah,0aah,0aah,000h,000h	; 5232  ......UUUU*.....
	defb 000h,000h,000h,000h,000h,000h,008h,002h,008h,088h,055h,042h,055h,055h,03eh,02ah	; 5242  ..........UBUU>*
	defb 0bfh,0ffh,05fh,052h,07fh,0ffh,03eh,06ah,03fh,0fbh,09fh,072h,07ch,0ffh,02fh,06ah	; 5252  .._R..>j?..r|./j
	defb 0beh,0ffh,05eh,000h,05fh,0ffh,03eh,0f9h,03fh,0efh,05eh,0a9h,05fh,0ffh,03eh,041h	; 5262  ..^._.>.?.^._.>A
	defb 03fh,0ffh,05eh,000h,05fh,0ffh,0bfh,052h,0bfh,0ffh,07eh,062h,07fh,0ffh,03fh,072h	; 5272  ?.^._..R..~b..?r
	defb 037h,0ffh,05fh,06ah,07fh,0ffh,03eh,072h,0bfh,0ffh,05eh,06ah,07fh,0ffh,01fh,062h	; 5282  7._j..>r..^j...b
	defb 0bfh,0ffh,04fh,072h,07fh,0ffh,03eh,06ah,03fh,0dfh,09fh,072h,07fh,0ffh,0beh,06ah	; 5292  ..Or..>j?..r...j
	defb 0bfh,0ffh,01fh,072h,07fh,0ffh,007h,007h,007h,007h,047h,005h,047h,047h,047h,005h	; 52a2  ...r......G.GGG.
	defb 047h,047h,047h,005h,047h,047h,03eh,072h,0bfh,0ffh,05fh,06ah,077h,0ffh,09eh,062h	; 52b2  GGG.GG>r.._jw..b
	defb 0a7h,0ffh,05fh,072h,07fh,0ffh,03eh,06ah,0ffh,0fdh,05eh,072h,07fh,0fch,03fh,06ah	; 52c2  .._r..>j..^r..?j
	defb 0fbh,0ffh,05eh,072h,07fh,0ffh,08fh,072h,0bfh,0ffh,05eh,06ah,07fh,0ffh,03fh,062h	; 52d2  ..^r...r..^j..?b
	defb 03fh,0ffh,05eh,072h,07fh,0ffh,03fh,06ah,0bfh,0ffh,09eh,072h,07ch,0ffh,0afh,06ah	; 52e2  ?.^r..?j...r|..j
	defb 0beh,0ffh,05fh,072h,07fh,0fbh,03eh,072h,0bfh,0ffh,05fh,06ah,07fh,0ffh,03eh,062h	; 52f2  .._r..>r.._j..>b
	defb 0bfh,0ffh,05fh,072h,07fh,0ffh,0bfh,06ah,0bfh,0ffh,07eh,072h,07fh,0ffh,03eh,06ah	; 5302  .._r...j..~r..>j
	defb 0f7h,0ffh,05fh,072h,07fh,0ffh,03eh,072h,0bfh,0ffh,05fh,06ah,07fh,0ffh,09fh,062h	; 5312  .._r..>r.._j...b
	defb 0bfh,0ffh,04eh,072h,07fh,0ffh,03fh,06ah,07fh,0dfh,05eh,072h,0bfh,0ffh,03fh,06ah	; 5322  ..Nr..?j..^r..?j
	defb 07fh,0ffh,05eh,072h,03fh,0ffh,047h,005h,047h,047h,047h,005h,047h,047h,047h,005h	; 5332  ..^r?.G.GGG.GGG.
	defb 047h,047h,047h,005h,047h,047h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0fdh	; 5342  GGG.GG..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5352  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0f7h,0ffh,0ffh,0dfh	; 5362  ................
	defb 0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh	; 5372  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5382  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh	; 5392  ...............?
	defb 0f7h,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 53a2  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h	; 53b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 53c2  ......GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0aah,0aah	; 53d2  GGGGGG..........
	defb 0aah,0aah,0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,0aah,0aah,0aah,0aah,000h,000h	; 53e2  ......UUUU......
	defb 000h,000h,000h,000h,000h,000h,088h,088h,088h,088h,055h,055h,055h,055h,0ffh,0ffh	; 53f2  ..........UUUU..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0fbh,0ffh,0ffh,0fch,0ffh,0efh,0ffh	; 5402  ................
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5412  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh	; 5422  ...............?
	defb 0f7h,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 5432  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h	; 5442  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,007h,007h,007h,007h,047h,047h,047h,047h,047h,047h	; 5452  ..........GGGGGG
	defb 047h,047h,047h,047h,047h,047h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0fch,0aah,0aah	; 5462  GGGGGG..........
	defb 0aah,0aah,0ffh,0ffh,0ffh,0feh,055h,055h,055h,054h,0aah,0aah,0aah,0aah,000h,000h	; 5472  ......UUUT......
	defb 000h,000h,000h,000h,000h,000h,088h,088h,088h,088h,055h,055h,055h,054h,0ffh,0ffh	; 5482  ..........UUUT..
	defb 0ffh,0f8h,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0f9h,0ffh,0ffh,0ffh,0fdh,0bfh,0ffh	; 5492  ................
	defb 0ffh,0f8h,0ffh,0ffh,0ffh,0fch,0ffh,0fbh,0ffh,0eah,0ffh,0ffh,0ffh,0fch,0ffh,0ffh	; 54a2  ................
	defb 0ffh,0fah,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fch,0ffh,03fh	; 54b2  ...............?
	defb 0f7h,0feh,0ffh,07fh,0ffh,0fch,0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,07fh,0fdh,0ffh,0ffh	; 54c2  ................
	defb 0ffh,0fah,0efh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0dah,0ffh,0ffh,0ffh,0fch,0ffh,0f7h	; 54d2  ................
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0fch,007h,007h,007h,007h,047h,047h,047h,047h,047h,047h	; 54e2  ..........GGGGGG
	defb 047h,047h,047h,047h,047h,047h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0bch,0ffh,0fdh	; 54f2  GGGGGG..........
	defb 0ffh,0fah,0ffh,0ffh,0ffh,0fch,0f9h,0ffh,0ffh,0f9h,0fdh,0ffh,0ffh,0fdh,0ffh,0ffh	; 5502  ................
	defb 0ffh,0f8h,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0f7h,0fch,0ffh,0dfh	; 5512  ................
	defb 0f3h,0fah,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fch,0bfh,0ffh	; 5522  ................
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0fch,0ffh,0fbh,0ffh,0f8h,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh	; 5532  ................
	defb 0ffh,0fah,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0dah,0ffh,0ffh,0ffh,0fch,0ffh,03fh	; 5542  ...............?
	defb 0f7h,0feh,0ffh,07fh,0ffh,0fch,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,07fh,0bdh,0ffh,0ffh	; 5552  ................
	defb 0ffh,0fch,0efh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0dch,0ffh,0ffh,0ffh,0fah,0ffh,0f7h	; 5562  ................
	defb 0ffh,0fdh,0ffh,0ffh,0ffh,0f8h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5572  ......GGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,000h,0ffh,0ffh,0ffh,05ah,0ffh,0ffh,0ffh,000h,0ffh	; 5582  GGGGGG....Z.....
	defb 0ffh,0ffh,05ah,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,05ah,0ffh,0ffh,0ffh,000h,0ffh	; 5592  ..Z.......Z.....
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,05ah,0ffh,0ffh,0ffh,000h,0ffh	; 55a2  ..........Z.....
	defb 0ffh,0ffh,05ah,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,05ah,0ffh,0ffh,0ffh,000h,0ffh	; 55b2  ..Z.......Z.....
	defb 080h,0ffh,000h,0ffh,080h,0ffh,000h,0feh,000h,0ffh,05ah,0feh,02ah,087h,000h,0feh	; 55c2  ..........Z.*...
	defb 000h,087h,05ah,0feh,02ah,080h,000h,0feh,000h,080h,05ah,0feh,02ah,000h,000h,0f0h	; 55d2  ..Z.*.....Z.*...
	defb 000h,000h,000h,0f0h,02ah,000h,000h,000h,000h,000h,05ah,049h,02ah,024h,000h,000h	; 55e2  ....*.....ZI*$..
	defb 000h,000h,05ah,000h,02ah,000h,000h,049h,000h,024h,05ah,000h,02ah,000h,000h,000h	; 55f2  ..Z.*..I.$Z.*...
	defb 000h,000h,000h,000h,000h,000h,007h,045h,045h,045h,007h,045h,045h,045h,007h,045h	; 5602  .......EEE.EEE.E
	defb 007h,045h,007h,007h,007h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5612  .E..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5622  ................
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,066h,0ffh,0ffh,0ffh,000h,0ffh	; 5632  ..........f.....
	defb 0ffh,0ffh,066h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,066h,01fh,0ffh,0ffh,000h,01fh	; 5642  ..f.......f.....
	defb 0ffh,0ffh,066h,01fh,0ffh,0ffh,000h,01fh,000h,0ffh,066h,01fh,03ch,0ffh,000h,01fh	; 5652  ..f.......f.<...
	defb 000h,0ffh,066h,01fh,03ch,0ffh,000h,01fh,000h,0ffh,066h,011h,03ch,0ffh,000h,001h	; 5662  ..f.<.....f.<...
	defb 000h,037h,066h,001h,03ch,003h,000h,000h,000h,000h,000h,008h,03ch,048h,000h,000h	; 5672  .7f.<.......<H..
	defb 000h,000h,066h,022h,03ch,048h,000h,000h,000h,000h,000h,008h,03ch,048h,000h,000h	; 5682  ..f"<H......<H..
	defb 000h,000h,000h,000h,000h,000h,045h,045h,045h,045h,007h,045h,045h,045h,007h,045h	; 5692  ......EEEE.EEE.E
	defb 007h,045h,007h,007h,007h,007h,080h,000h,000h,001h,07fh,0ffh,0ffh,0d4h,05fh,0b7h	; 56a2  .E............_.
	defb 06ah,0a8h,060h,000h,000h,004h,06fh,0fdh,0aah,092h,060h,000h,000h,000h,06dh,07fh	; 56b2  j.`...o...`...m.
	defb 0feh,0b2h,040h,000h,000h,004h,068h,000h,000h,012h,060h,000h,000h,004h,068h,000h	; 56c2  ..@...h...`...h.
	defb 000h,016h,060h,000h,000h,004h,068h,003h,0d0h,012h,060h,005h,0a8h,004h,068h,00ah	; 56d2  ..`...h...`...h.
	defb 004h,016h,060h,00dh,0f2h,004h,068h,019h,064h,011h,0a0h,00dh,0f2h,004h,068h,019h	; 56e2  ..`...h.d.....h.
	defb 0f4h,016h,060h,025h,092h,004h,068h,01eh,0ech,016h,060h,03fh,01eh,004h,068h,05bh	; 56f2  ..`%..h...`?..h[
	defb 0f7h,012h,040h,0f7h,0a5h,005h,000h,000h,000h,000h,07fh,0ffh,0ffh,0b2h,000h,000h	; 5702  ..@.............
	defb 000h,000h,055h,055h,055h,052h,066h,066h,022h,002h,066h,066h,066h,042h,07fh,0ffh	; 5712  ..UUURff".fffB..
	defb 0fdh,046h,0aah,0aah,0aah,0adh,006h,006h,006h,006h,006h,007h,007h,006h,006h,007h	; 5722  .F..............
	defb 007h,006h,045h,045h,045h,045h,080h,000h,000h,001h,07fh,0ffh,0ffh,0d4h,05fh,0b7h	; 5732  ..EEEE........_.
	defb 06ah,0a8h,060h,000h,000h,004h,06fh,0fdh,0aah,092h,060h,000h,000h,000h,06dh,07fh	; 5742  j.`...o...`...m.
	defb 0feh,0b2h,040h,000h,000h,004h,060h,000h,000h,002h,068h,000h,000h,014h,060h,000h	; 5752  ..@...`...h...`.
	defb 000h,006h,060h,000h,000h,004h,068h,003h,0e0h,012h,060h,005h,0d0h,004h,060h,00ah	; 5762  ..`...h...`...`.
	defb 028h,006h,068h,00bh,0f0h,014h,060h,006h,0d0h,001h,0a0h,007h,0f0h,004h,068h,003h	; 5772  (.h...`.......h.
	defb 0f0h,016h,060h,003h,030h,004h,060h,00dh,0ech,006h,068h,036h,01fh,014h,060h,05fh	; 5782  ..`.0.`...h6..`_
	defb 0fbh,082h,040h,0f7h,0f3h,085h,068h,0e0h,00ah,0d6h,061h,085h,051h,0c4h,061h,04ah	; 5792  ..@...h...a.Q.aJ
	defb 0a1h,0c2h,068h,085h,048h,094h,060h,000h,003h,006h,06fh,0ffh,0f7h,0a4h,000h,000h	; 57a2  ..h.H.`...o.....
	defb 007h,000h,07fh,0ffh,0f0h,09ah,006h,006h,006h,006h,006h,007h,007h,006h,006h,007h	; 57b2  ................
	defb 007h,006h,006h,006h,006h,006h,080h,000h,000h,001h,07fh,0ffh,0ffh,0d4h,05fh,0b7h	; 57c2  .............._.
	defb 06ah,0a8h,060h,000h,000h,004h,06fh,0fdh,0aah,012h,060h,000h,000h,000h,06fh,0ffh	; 57d2  j.`...o...`...o.
	defb 0f7h,052h,040h,000h,000h,004h,06fh,0ffh,0ffh,0e2h,060h,000h,000h,004h,06fh,0ffh	; 57e2  .R@...o...`...o.
	defb 0fdh,0f6h,060h,000h,000h,004h,06fh,0ffh,0ffh,0e2h,060h,000h,000h,004h,06dh,07fh	; 57f2  ..`...o...`...m.
	defb 0feh,0b6h,060h,000h,000h,004h,068h,000h,000h,011h,0a0h,000h,000h,004h,060h,000h	; 5802  ..`...h.......`.
	defb 000h,006h,068h,000h,000h,014h,060h,001h,000h,006h,060h,025h,054h,004h,068h,02bh	; 5812  ..h...`...`%T.h+
	defb 0ach,012h,040h,05eh,0fah,005h,000h,000h,000h,000h,07fh,0ffh,0ffh,0b2h,000h,000h	; 5822  ..@^............
	defb 000h,000h,055h,055h,055h,052h,066h,066h,022h,002h,066h,066h,066h,042h,07fh,0ffh	; 5832  ..UUURff".fffB..
	defb 0fdh,046h,0aah,0aah,0aah,0adh,006h,006h,006h,006h,006h,006h,006h,006h,006h,004h	; 5842  .F..............
	defb 004h,006h,007h,007h,007h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5852  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5862  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5872  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh	; 5882  ................
	defb 0fch,010h,0ffh,0ffh,0f8h,008h,0ffh,0ffh,0c0h,000h,0ffh,0f8h,020h,000h,0ffh,0c4h	; 5892  ............ ...
	defb 000h,000h,0fch,000h,000h,000h,0aah,000h,080h,008h,0fdh,055h,040h,054h,0ffh,0fah	; 58a2  ...........U@T..
	defb 0aah,0aah,0ffh,0ffh,0f5h,075h,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 58b2  .....u..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 58c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,045h,045h,045h,045h,045h,045h,07dh,07dh,07dh,07dh	; 58d2  ......EEEEEE}}}}
	defb 07dh,07dh,045h,045h,045h,07dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 58e2  }}EEE}..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 58f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5902  ................
	defb 0ffh,0ffh,01fh,0ffh,0ffh,0ffh,007h,0ffh,0ffh,0ffh,002h,09fh,0ffh,0ffh,001h,00fh	; 5912  ................
	defb 0ffh,0ffh,000h,001h,0afh,0ffh,000h,000h,055h,0ffh,000h,000h,000h,0bfh,000h,000h	; 5922  ........U.......
	defb 000h,00fh,000h,010h,005h,055h,000h,02ah,0aah,0bfh,001h,055h,055h,0ffh,0aah,0afh	; 5932  .....U.*...UU...
	defb 0ffh,0ffh,057h,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5942  ..W.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5952  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,045h,045h,045h,045h,07dh,07dh,07dh,045h,07dh,07dh	; 5962  ......EEEE}}}E}}
	defb 07dh,07dh,07dh,045h,045h,045h,09bh,0bfh,0ffh,0ffh,035h,0fdh,0feh,0ffh,067h,07fh	; 5972  }}}EEE....5...g.
	defb 0dfh,0f7h,0b5h,0ffh,0ffh,0ffh,05bh,0f7h,0ffh,0ffh,071h,0bfh,0fbh,0efh,0abh,0ffh	; 5982  ......[...q.....
	defb 07fh,0ffh,05eh,0f7h,0ffh,0fdh,02fh,0ffh,0ffh,0bfh,055h,0dfh,0efh,0ffh,02fh,0fdh	; 5992  ..^.../...U.../.
	defb 0ffh,0ffh,00ah,0ffh,0ffh,0fdh,0a4h,06fh,0fdh,0ffh,002h,0fdh,0dfh,0efh,015h,05fh	; 59a2  .......o......._
	defb 0ffh,0ffh,082h,08fh,0ffh,0ffh,080h,05eh,0fbh,0ffh,0d0h,0abh,0dfh,0beh,0e0h,011h	; 59b2  .......^........
	defb 0ffh,0ffh,0e8h,02bh,0f7h,0f7h,0f8h,015h,07eh,0deh,0fah,002h,057h,0f7h,0feh,000h	; 59c2  ...+....~...W...
	defb 022h,0bfh,0ffh,000h,001h,015h,0ffh,048h,000h,000h,0ffh,0e9h,000h,000h,0ffh,0fah	; 59d2  "......H........
	defb 000h,000h,0ffh,0feh,090h,000h,0ffh,0ffh,0b2h,000h,0ffh,0ffh,0f6h,000h,0ffh,0ffh	; 59e2  ................
	defb 0feh,090h,0ffh,0ffh,0ffh,0e8h,044h,044h,044h,044h,044h,044h,044h,044h,045h,044h	; 59f2  ......DDDDDDDDED
	defb 044h,044h,045h,045h,045h,045h,07dh,0d5h,055h,051h,0ffh,062h,0a2h,0a0h,0f6h,0d4h	; 5a02  DDEEEE}.UQ.b....
	defb 055h,051h,0ffh,07ah,0aeh,0aah,0bdh,0d5h,055h,055h,0ffh,0bah,0aah,0aah,0feh,0dch	; 5a12  UQ.z....UU......
	defb 074h,055h,0fbh,0fah,0aeh,0a8h,0ffh,06dh,055h,055h,0dfh,0b6h,0aah,0aah,0fdh,0edh	; 5a22  tU.....mUU......
	defb 015h,015h,0ffh,076h,0a2h,0aah,0ffh,0bdh,055h,054h,076h,0eeh,0eah,0aah,0ffh,0f5h	; 5a32  ...v....UTv.....
	defb 054h,015h,0fdh,0aeh,0aeh,02ah,0efh,0f4h,055h,015h,0fbh,06eh,08ah,02ah,0bdh,0d5h	; 5a42  T....*..U..n.*..
	defb 05ch,051h,0efh,0eah,0eah,02ah,0f7h,05dh,055h,055h,0bdh,0b8h,0aah,0a2h,0efh,015h	; 5a52  \Q...*.]UU......
	defb 0c5h,045h,0beh,0aah,0aah,02ah,053h,045h,045h,051h,028h,008h,088h,084h,081h,002h	; 5a62  .E...*SEEQ(.....
	defb 022h,000h,010h,020h,000h,040h,000h,000h,088h,000h,002h,008h,000h,000h,000h,000h	; 5a72  ".. .@..........
	defb 000h,000h,000h,000h,000h,000h,044h,044h,004h,004h,044h,044h,004h,004h,044h,044h	; 5a82  ......DD..DD..DD
	defb 004h,004h,044h,044h,004h,004h,055h,051h,010h,03fh,08ah,0aah,0a8h,03fh,054h,051h	; 5a92  ..DD..UQ.?...?TQ
	defb 050h,01fh,0aah,028h,088h,01fh,015h,051h,044h,01fh,0aah,02ah,088h,00fh,055h,055h	; 5aa2  P..(...QD..*..UU
	defb 050h,01fh,0aah,0aah,0a8h,01fh,041h,055h,004h,01fh,0a2h,08ah,088h,01fh,055h,015h	; 5ab2  P.....AU......U.
	defb 050h,01fh,0aah,02ah,028h,02fh,055h,055h,040h,03fh,0aah,0a8h,0a0h,03fh,051h,050h	; 5ac2  P..*(/UU@?...?QP
	defb 040h,05fh,08ah,0a8h,0a0h,03fh,005h,051h,000h,07fh,0aah,0aah,000h,0ffh,054h,045h	; 5ad2  @_...?.Q......TE
	defb 001h,07fh,0aah,02ah,000h,0ffh,050h,050h,009h,0ffh,08ah,0a0h,005h,0ffh,004h,000h	; 5ae2  ...*..PP........
	defb 00fh,0ffh,0a0h,000h,02fh,0ffh,000h,000h,0bfh,0ffh,000h,001h,0ffh,0ffh,000h,002h	; 5af2  ..../...........
	defb 0ffh,0ffh,000h,00bh,0ffh,0ffh,000h,06fh,0ffh,0ffh,000h,0bfh,0ffh,0ffh,015h,0ffh	; 5b02  .......o........
	defb 0ffh,0ffh,07fh,0ffh,0ffh,0ffh,004h,004h,004h,045h,004h,004h,004h,045h,004h,004h	; 5b12  .........E...E..
	defb 045h,045h,045h,045h,045h,045h,040h,000h,000h,015h,0e8h,000h,00ah,0afh,0feh,040h	; 5b22  EEEEEE@........@
	defb 017h,0ffh,0ffh,042h,0dfh,0ffh,0ffh,050h,0ffh,0ffh,0ffh,07ah,0ffh,0ffh,0ffh,054h	; 5b32  ...B...P...z...T
	defb 0ffh,0ffh,0ffh,079h,0ffh,0ffh,0ffh,034h,0ffh,0ffh,0ffh,07ah,0ffh,0ffh,0ffh,070h	; 5b42  ...y...4...z...p
	defb 0ffh,0ffh,0ffh,03ah,0ffh,0ffh,0ffh,06ch,0ffh,0ffh,0ffh,07ah,0ffh,0ffh,0ffh,03ch	; 5b52  ...:...l...z...<
	defb 0ffh,0ffh,0ffh,06ah,0ffh,0ffh,0ffh,07ch,0ffh,0ffh,0feh,099h,0ffh,0ffh,0feh,0cch	; 5b62  ...j...|........
	defb 0ffh,0ffh,0feh,0e8h,0bfh,0ffh,0ffh,07ch,07fh,0ffh,0ffh,028h,0ffh,0ffh,0ffh,07ch	; 5b72  .......|...(...|
	defb 0ffh,0ffh,0ffh,058h,0ffh,0ffh,0ffh,074h,07fh,0ffh,0ffh,03ah,07fh,0ffh,0fdh,074h	; 5b82  ...X...t...:...t
	defb 07fh,0ffh,0feh,058h,03fh,0ffh,0ffh,07ch,07fh,0ffh,0feh,0bah,07fh,0ffh,0feh,0ech	; 5b92  ...X?..|........
	defb 07fh,0ffh,0ffh,07ah,07fh,0ffh,045h,006h,045h,045h,045h,006h,045h,045h,045h,006h	; 5ba2  ...z..E.EEE.EEE.
	defb 045h,045h,045h,006h,045h,045h,0ffh,06ch,03fh,0ffh,0ffh,05eh,03fh,0ffh,0ffh,06dh	; 5bb2  EEE.EE.l?..^?..m
	defb 03fh,0ffh,0ffh,05eh,01fh,0ffh,0ffh,075h,017h,0ffh,0feh,0feh,00fh,0ffh,0feh,0c5h	; 5bc2  ?..^...u........
	defb 01fh,0ffh,0feh,072h,01fh,0ffh,0feh,0c8h,03fh,0ffh,0feh,0cah,03fh,0ffh,0feh,0b0h	; 5bd2  ...r....?...?...
	defb 03fh,0ffh,0feh,082h,03fh,0ffh,0feh,0d4h,03fh,0ffh,0ffh,06ah,01fh,0ffh,0ffh,07dh	; 5be2  ?...?...?..j...}
	defb 01fh,0ffh,0ffh,05ah,01fh,0ffh,0ffh,06dh,01fh,0ffh,0ffh,07eh,01fh,0ffh,0ffh,035h	; 5bf2  ...Z...m...~...5
	defb 01fh,0ffh,0ffh,06ch,00fh,0ffh,0feh,079h,00dh,0ffh,0ffh,01ah,00bh,0ffh,0ffh,04dh	; 5c02  ...l...y.......M
	defb 005h,0ffh,0ffh,06eh,007h,0ffh,0ffh,03dh,00fh,0ffh,0feh,05eh,00fh,0ffh,0feh,0b5h	; 5c12  ...n...=...^....
	defb 00fh,0ffh,0feh,05eh,00fh,0ffh,0feh,03ch,007h,0ffh,0feh,0aah,007h,0ffh,0fch,07ch	; 5c22  ...^...<.......|
	defb 007h,0ffh,0fch,0b4h,007h,0ffh,045h,006h,045h,045h,045h,006h,045h,045h,045h,006h	; 5c32  ......E.EEE.EEE.
	defb 045h,045h,045h,006h,045h,045h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c42  EEE.EE..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c72  ................
	defb 0ffh,0ffh,0e4h,0c0h,031h,0ffh,0cbh,03ch,040h,03fh,09fh,0eeh,0a0h,01fh,037h,07bh	; 5c82  ....1..<@?....7{
	defb 014h,00fh,05dh,0f6h,0aah,007h,037h,0dfh,051h,003h,0aeh,0fbh,08ah,003h,07fh,0f7h	; 5c92  ..]...7.Q.......
	defb 054h,001h,07bh,0bdh,0a2h,001h,02fh,0efh,055h,001h,0beh,0fbh,0aah,000h,057h,0bfh	; 5ca2  T.{.../.U.....W.
	defb 044h,001h,03bh,0d6h,08ah,001h,05eh,0fbh,050h,002h,037h,0beh,028h,001h,00bh,0edh	; 5cb2  D.;...^.P.7.(...
	defb 040h,005h,081h,05ah,000h,003h,045h,045h,045h,045h,045h,045h,045h,045h,044h,044h	; 5cc2  @..Z..EEEEEEEEDD
	defb 004h,045h,044h,044h,004h,045h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5cd2  .EDD.E..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ce2  ................
	defb 0ffh,0ffh,0feh,000h,003h,0ffh,0f0h,0aah,0a8h,0e0h,0c7h,07fh,0feh,02eh,09ch,030h	; 5cf2  ...............0
	defb 011h,08eh,03eh,0eeh,0eeh,0eeh,07eh,0ech,0cch,0eeh,055h,010h,011h,04eh,07fh,0fdh	; 5d02  ..>...~...U..N..
	defb 0ffh,0eeh,000h,000h,000h,000h,07fh,0ffh,0ffh,0cch,055h,055h,055h,048h,07fh,0ffh	; 5d12  ..........UUUH..
	defb 0ffh,0c4h,02ah,0aah,0aah,088h,097h,0ffh,0ffh,044h,082h,022h,022h,088h,0c1h,055h	; 5d22  ..*......D.""..U
	defb 054h,020h,0f0h,00ah,0a0h,0e0h,0feh,000h,003h,0ffh,0ffh,0f7h,0dfh,0ffh,0ffh,0f8h	; 5d32  T ..............
	defb 03fh,0ffh,0ffh,0f8h,03fh,0ffh,0ffh,0fch,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d42  ?...?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,045h,045h,045h,045h,046h,046h,046h,046h,006h,006h	; 5d52  ......EEEEFFFF..
	defb 006h,006h,045h,045h,045h,045h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d62  ..EEEE..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0f7h,0c7h,0ffh,0e7h	; 5d72  ................
	defb 077h,0c7h,0ffh,0c7h,073h,0afh,000h,000h,000h,000h,07fh,07fh,0ffh,0ffh,000h,000h	; 5d82  w...s...........
	defb 000h,000h,055h,000h,000h,000h,02ah,02ah,0aah,0aah,07fh,07fh,0ffh,0ffh,07fh,07fh	; 5d92  ..U...**........
	defb 0ffh,0ffh,07fh,07fh,0ffh,0ffh,07fh,07eh,000h,000h,07fh,07eh,0b6h,0dah,07fh,07eh	; 5da2  .......~...~...~
	defb 000h,000h,07fh,07eh,0b6h,0dah,07fh,07eh,0b6h,0dah,07fh,07eh,000h,000h,07fh,07eh	; 5db2  ...~...~...~...~
	defb 0b6h,0dah,07fh,07eh,000h,000h,07fh,07fh,0ffh,0ffh,07fh,07fh,0ffh,0ffh,07fh,07fh	; 5dc2  ...~............
	defb 0ffh,0ffh,07fh,07fh,0ffh,0ffh,07fh,07fh,0ffh,0ffh,07fh,07fh,0ffh,0ffh,07fh,07fh	; 5dd2  ................
	defb 0ffh,0fah,07fh,07fh,0ffh,0d5h,045h,045h,045h,045h,047h,007h,007h,007h,047h,007h	; 5de2  ......EEEEG...G.
	defb 005h,005h,047h,007h,007h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5df2  ..G.............
	defb 0ffh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,00fh,0efh,0ffh,0ffh,00dh,0efh,0dfh,0f7h,00dh	; 5e02  ................
	defb 0efh,0dfh,000h,000h,000h,000h,07eh,0ffh,0ffh,0feh,000h,000h,000h,000h,054h,000h	; 5e12  ......~.......T.
	defb 000h,000h,07eh,0ffh,0ffh,0fah,07eh,0ffh,0ffh,0fch,07eh,0ffh,0ffh,0fah,07eh,0ffh	; 5e22  ..~...~...~...~.
	defb 0ffh,0fch,07eh,0feh,000h,07ah,07eh,0feh,0eeh,07ch,07eh,0feh,0eeh,07ah,07eh,0feh	; 5e32  ..~..z~..|~..z~.
	defb 000h,07ch,07eh,0feh,0eeh,07ah,07eh,0feh,0eeh,07ch,07eh,0feh,000h,07ah,07eh,0feh	; 5e42  .|~..z~..|~..z~.
	defb 0eeh,07ch,07eh,0feh,0eeh,07ah,07eh,0feh,0eeh,07ch,07eh,0feh,0eeh,07ah,07eh,0feh	; 5e52  .|~..z~..|~..z~.
	defb 000h,07ch,07eh,0feh,0eeh,07ah,07eh,0feh,0eeh,07ch,07eh,0feh,000h,07ah,07eh,0feh	; 5e62  .|~..z~..|~..z~.
	defb 0eeh,07ch,07eh,0feh,0eeh,07ah,045h,045h,045h,045h,047h,007h,007h,007h,047h,007h	; 5e72  .|~..zEEEEG...G.
	defb 005h,007h,047h,007h,005h,007h,07eh,0feh,0eeh,07ch,07eh,0feh,0eeh,07ah,05eh,0feh	; 5e82  ..G...~..|~..z^.
	defb 000h,07ch,05eh,0feh,0eeh,07ah,05eh,0feh,0eeh,07ch,05eh,0feh,000h,07ah,04eh,0feh	; 5e92  .|^..z^..|^..zN.
	defb 0eeh,07ch,04eh,0feh,0eeh,07ah,000h,0feh,0eeh,07ch,0feh,0feh,0eeh,078h,000h,0feh	; 5ea2  .|N..z...|...x..
	defb 000h,07ch,000h,0feh,0eeh,07ah,0aah,0feh,0eeh,07ch,0fch,0feh,000h,07ah,0feh,0feh	; 5eb2  .|...z...|...z..
	defb 0eeh,07ch,0fch,0feh,0eeh,07ah,07eh,0feh,0eeh,07ch,07ch,0feh,0eeh,078h,07ah,0feh	; 5ec2  .|...z~..||..xz.
	defb 000h,07ch,07ch,0feh,0eeh,07ah,07ah,0feh,0eeh,074h,07ch,0feh,000h,078h,07ah,0feh	; 5ed2  .||..zz..t|..xz.
	defb 0eeh,074h,074h,0feh,0eeh,078h,0fah,0feh,0eeh,074h,0f4h,0feh,0eeh,068h,0e8h,0feh	; 5ee2  .tt..x...t...h..
	defb 000h,050h,0d4h,0feh,0eeh,06ah,0e0h,0feh,0eeh,050h,050h,0feh,000h,020h,0a0h,0feh	; 5ef2  .P...j...PP.. ..
	defb 0eeh,048h,000h,0feh,0eeh,000h,047h,007h,005h,007h,007h,007h,005h,007h,007h,007h	; 5f02  .H....G.........
	defb 005h,007h,007h,007h,005h,007h,0ffh,000h,0fch,000h,00fh,000h,080h,000h,0ffh,000h	; 5f12  ................
	defb 0f8h,003h,006h,0f0h,000h,05ch,0ffh,000h,0f0h,007h,000h,0e1h,000h,0c3h,0ffh,000h	; 5f22  .....\..........
	defb 0f0h,00fh,000h,043h,000h,0fch,0ffh,000h,0f0h,00fh,000h,0b5h,000h,0f7h,0ffh,000h	; 5f32  ...C............
	defb 0f0h,006h,000h,013h,000h,0e0h,0ffh,000h,0f8h,001h,000h,065h,000h,0f0h,0ffh,000h	; 5f42  ...........e....
	defb 0fch,001h,000h,0fbh,000h,0e0h,0ffh,000h,0feh,000h,000h,01bh,000h,0c0h,0ffh,000h	; 5f52  ................
	defb 0ffh,000h,0e0h,001h,01fh,0c0h,0ffh,000h,0f8h,000h,000h,000h,01fh,000h,0ffh,000h	; 5f62  ................
	defb 0f0h,007h,000h,0bbh,01fh,0c0h,0ffh,000h,0e0h,00ch,000h,001h,01ch,0c0h,0ffh,000h	; 5f72  ................
	defb 0e3h,008h,0e0h,007h,010h,0c0h,0ffh,000h,0e0h,008h,000h,01fh,000h,081h,0ffh,000h	; 5f82  ................
	defb 0f0h,007h,000h,078h,000h,07bh,0ffh,000h,0f0h,007h,000h,0c0h,000h,007h,0ffh,000h	; 5f92  ...x.{..........
	defb 0f0h,007h,003h,018h,080h,017h,0ffh,000h,0f8h,002h,0c3h,010h,080h,02fh,0ffh,000h	; 5fa2  ............./..
	defb 000h,000h,001h,004h,080h,00fh,0fch,000h,07fh,000h,088h,022h,0c0h,00fh,0f9h,000h	; 5fb2  ..........."....
	defb 0fah,000h,084h,021h,040h,013h,0f3h,000h,0edh,000h,012h,040h,000h,088h,0e7h,000h	; 5fc2  ...!@......@....
	defb 0ffh,000h,019h,040h,000h,054h,0cdh,000h,0feh,000h,02ch,080h,081h,028h,0dbh,000h	; 5fd2  ...@.T....,..(..
	defb 0fch,001h,05eh,000h,0c1h,014h,09dh,000h,0fch,001h,076h,000h,061h,008h,0b7h,000h	; 5fe2  ..^.......v.a...
	defb 0f8h,002h,0ffh,000h,061h,004h,0bbh,000h,0f1h,000h,0ffh,000h,060h,00ah,0bfh,000h	; 5ff2  ....a.......`...
	defb 0e3h,008h,0ffh,000h,040h,011h,0b7h,000h,0f7h,000h,0ffh,000h,000h,00ch,0bfh,000h	; 6002  ....@...........
	defb 0ffh,000h,0ffh,000h,000h,000h,09fh,000h,0ffh,000h,0f6h,000h,070h,000h,0dfh,000h	; 6012  ............p...
	defb 0ffh,000h,0deh,000h,0feh,000h,0cdh,000h,07fh,000h,0ach,000h,0ffh,000h,0e6h,000h	; 6022  ................
	defb 0feh,000h,0f9h,000h,0ffh,000h,0f3h,000h,0bfh,000h,073h,000h,0ffh,000h,0f9h,000h	; 6032  ..........s.....
	defb 0ffh,000h,0e7h,000h,0ffh,000h,0fch,000h,07fh,000h,08fh,000h,0ffh,000h,0ffh,000h	; 6042  ................
	defb 000h,000h,03fh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,080h	; 6052  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,003h,070h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ech	; 6062  .......p........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0f3h,07fh,000h,0ffh,000h,0ffh,000h,000h,0fch	; 6072  ................
	defb 03fh,080h,0ffh,000h,0ffh,000h,000h,03fh,01fh,0c0h,0ffh,000h,0ffh,000h,000h,00fh	; 6082  ?......?........
	defb 00fh,0e0h,0ffh,000h,0ffh,000h,000h,007h,00fh,0e0h,0ffh,000h,0ffh,000h,000h,00fh	; 6092  ................
	defb 00fh,0e0h,0ffh,000h,0ffh,000h,080h,01fh,001h,0e0h,0ffh,000h,0ffh,000h,000h,03eh	; 60a2  ...............>
	defb 000h,0d4h,0ffh,000h,0ffh,000h,000h,03dh,001h,028h,0ffh,000h,0ffh,000h,000h,0dah	; 60b2  .......=.(......
	defb 007h,000h,0ffh,000h,0ffh,000h,000h,0ech,007h,010h,0ffh,000h,0ffh,000h,000h,0f1h	; 60c2  ................
	defb 007h,0f0h,0ffh,000h,0ffh,000h,000h,0f0h,003h,028h,0ffh,000h,0ffh,000h,00fh,0c0h	; 60d2  .........(......
	defb 003h,048h,0ffh,000h,0ffh,000h,03fh,000h,010h,044h,000h,000h,0ffh,000h,00eh,080h	; 60e2  .H....?..D......
	defb 031h,084h,0feh,000h,03fh,000h,006h,0f0h,020h,082h,0dfh,000h,09fh,000h,000h,0b9h	; 60f2  1...?... .......
	defb 048h,002h,0afh,000h,0cfh,000h,000h,0cdh,01ch,001h,07fh,000h,067h,000h,000h,03ah	; 6102  H...........g..:
	defb 0b4h,001h,07fh,000h,0b3h,000h,0c0h,007h,00ah,000h,03fh,080h,0dbh,000h,0f0h,003h	; 6112  ..........?.....
	defb 00eh,0c0h,03fh,080h,0f9h,000h,0f0h,005h,00fh,040h,01fh,040h,0ddh,000h,0e0h,008h	; 6122  ..?......@.@....
	defb 00fh,0c0h,01fh,040h,0edh,000h,002h,000h,00fh,080h,09fh,000h,0fdh,000h,000h,07ch	; 6132  ...@...........|
	defb 01fh,000h,08fh,020h,0fdh,000h,010h,0c6h,01fh,000h,0dfh,000h,0fdh,000h,068h,080h	; 6142  ... ..........h.
	defb 02fh,000h,0ffh,000h,0fdh,000h,020h,080h,05fh,000h,0ffh,000h,0f9h,000h,010h,0c6h	; 6152  /..... ._.......
	defb 06bh,000h,0ffh,000h,0fbh,000h,001h,07ch,03fh,000h,0ffh,000h,0b3h,000h,083h,000h	; 6162  k......|?.......
	defb 09bh,000h,0fdh,000h,067h,000h,0ffh,000h,0cfh,000h,0f6h,000h,0cfh,000h,0ffh,000h	; 6172  ....g...........
	defb 0e7h,000h,0dbh,000h,09fh,000h,0ffh,000h,0f1h,000h,0feh,000h,03fh,000h,0ffh,000h	; 6182  ............?...
	defb 0fch,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6192  ................
	defb 0fch,000h,00fh,000h,0e0h,000h,0ffh,000h,0f8h,003h,006h,0e0h,000h,01fh,0ffh,000h	; 61a2  ................
	defb 0f0h,007h,000h,041h,000h,0e0h,0ffh,000h,0f0h,00fh,000h,0b3h,000h,0ffh,0ffh,000h	; 61b2  ...A............
	defb 0f0h,00eh,000h,015h,000h,0e3h,0ffh,000h,0f0h,005h,000h,063h,000h,0f0h,0ffh,000h	; 61c2  ...........c....
	defb 0f8h,001h,000h,0fdh,000h,0e0h,0ffh,000h,0fch,001h,000h,0fbh,000h,0e0h,0ffh,000h	; 61d2  ................
	defb 0feh,000h,000h,01bh,000h,0c0h,0ffh,000h,0ffh,000h,0e0h,001h,01eh,0c0h,0ffh,000h	; 61e2  ................
	defb 0f8h,000h,000h,000h,018h,000h,0ffh,000h,0f0h,007h,000h,0bbh,000h,0c7h,0ffh,000h	; 61f2  ................
	defb 0e0h,008h,000h,005h,000h,0dfh,0ffh,000h,0e0h,007h,000h,03fh,000h,0dfh,0ffh,000h	; 6202  ...........?....
	defb 0f0h,007h,000h,0ffh,000h,0b7h,0ffh,000h,0f0h,007h,000h,0e0h,000h,078h,0ffh,000h	; 6212  .............x..
	defb 0f8h,003h,002h,010h,001h,06ch,0ffh,000h,0fch,000h,0c1h,004h,001h,034h,0ffh,000h	; 6222  .....l.......4..
	defb 000h,000h,000h,022h,080h,01ch,0fch,000h,07fh,000h,08ch,021h,040h,00eh,0f9h,000h	; 6232  ...".......!@...
	defb 0ebh,000h,006h,040h,020h,084h,0f3h,000h,0b7h,000h,013h,040h,010h,043h,0e6h,000h	; 6242  ...@ ......@.C..
	defb 0feh,000h,039h,080h,088h,023h,0cfh,000h,0fch,001h,06ch,000h,0c4h,011h,0dfh,000h	; 6252  ..9..#....l.....
	defb 0fch,001h,07eh,000h,0e2h,008h,09fh,000h,0f8h,002h,0f6h,000h,070h,004h,0bfh,000h	; 6262  ..~.........p...
	defb 0f1h,000h,0ffh,000h,078h,002h,0bfh,000h,0e3h,008h,0fbh,000h,07ch,000h,0bbh,000h	; 6272  ....x.......|...
	defb 0f7h,000h,0f7h,000h,07ch,000h,0bfh,000h,0ffh,000h,0fbh,000h,07fh,000h,09dh,000h	; 6282  ....|...........
	defb 0ffh,000h,0feh,000h,07eh,000h,09bh,000h,0ffh,000h,0feh,000h,07eh,000h,0cdh,000h	; 6292  ....~.......~...
	defb 0ffh,000h,0fch,000h,0feh,000h,0c7h,000h,0ffh,000h,0f8h,000h,0ffh,000h,0e3h,000h	; 62a2  ................
	defb 0d7h,000h,071h,000h,0fch,000h,0f1h,000h,0edh,000h,0e3h,000h,0f8h,000h,0f8h,000h	; 62b2  ..q.............
	defb 07fh,000h,087h,000h,0ffh,000h,0fch,000h,000h,000h,00fh,000h,0ffh,000h,0ffh,000h	; 62c2  ................
	defb 000h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 62d2  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0e0h	; 62e2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0f4h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0f9h	; 62f2  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,000h,03eh,03fh,080h,0ffh,000h,0ffh,000h,000h,00fh	; 6302  .......>?.......
	defb 01fh,0c0h,0ffh,000h,0ffh,000h,000h,003h,00fh,0e0h,0ffh,000h,0ffh,000h,000h,007h	; 6312  ................
	defb 00fh,0e0h,0ffh,000h,0ffh,000h,000h,03fh,001h,0e0h,0ffh,000h,0ffh,000h,000h,0ffh	; 6322  .......?........
	defb 000h,0eah,0ffh,000h,0ffh,000h,000h,07eh,001h,0c0h,0ffh,000h,0ffh,000h,000h,06bh	; 6332  .......~.......k
	defb 007h,010h,0ffh,000h,0ffh,000h,000h,0bch,007h,070h,0ffh,000h,0ffh,000h,000h,080h	; 6342  .........p......
	defb 003h,028h,0ffh,000h,0ffh,000h,001h,014h,003h,048h,0ffh,000h,0ffh,000h,003h,028h	; 6352  .(.......H.....(
	defb 011h,044h,0ffh,000h,0ffh,000h,002h,050h,030h,084h,000h,000h,0ffh,000h,006h,0a0h	; 6362  .D.....P0.......
	defb 038h,082h,0feh,000h,03fh,000h,00ch,041h,060h,002h,0f7h,000h,09fh,000h,00ch,0a1h	; 6372  8...?..A`.......
	defb 04ch,001h,06ah,000h,0cfh,000h,000h,052h,094h,001h,07fh,000h,067h,000h,000h,082h	; 6382  L.j....R....g...
	defb 0aeh,000h,03fh,080h,0f3h,000h,001h,0e4h,076h,000h,03fh,080h,0fbh,000h,001h,0a0h	; 6392  ..?.....v.?.....
	defb 05fh,000h,01fh,040h,0f9h,000h,000h,060h,0ffh,000h,01fh,040h,0fdh,000h,002h,040h	; 63a2  _..@...`...@...@
	defb 0dfh,000h,09fh,000h,0fdh,000h,004h,000h,0ffh,000h,08fh,020h,0edh,000h,002h,000h	; 63b2  ........... ....
	defb 0ffh,000h,0dfh,000h,0ddh,000h,000h,04ch,0ffh,000h,0ffh,000h,0edh,000h,028h,0c6h	; 63c2  .......L......(.
	defb 07fh,000h,0ffh,000h,0d9h,000h,044h,082h,06fh,000h,0ffh,000h,0b9h,000h,028h,0c6h	; 63d2  ......D.o.....(.
	defb 03fh,000h,0ffh,000h,0f3h,000h,001h,07ch,01ah,000h,0ffh,000h,0e3h,000h,003h,000h	; 63e2  ?......|........
	defb 08dh,000h,0dfh,000h,0c7h,000h,03fh,000h,0c7h,000h,06fh,000h,08fh,000h,0ffh,000h	; 63f2  ......?...o.....
	defb 0e1h,000h,0feh,000h,01fh,000h,0ffh,000h,0f0h,000h,000h,000h,03fh,000h,0ffh,000h	; 6402  ............?...
	defb 0fch,000h,000h,000h,0ffh,000h,0ffh,000h,0fch,000h,00fh,000h,080h,000h,0ffh,000h	; 6412  ................
	defb 0f8h,003h,006h,0f0h,000h,05ch,0ffh,000h,0f0h,007h,000h,0e1h,000h,0c3h,0ffh,000h	; 6422  .....\..........
	defb 0f0h,00fh,000h,043h,000h,0fch,0ffh,000h,0f0h,00fh,000h,0b5h,000h,0f7h,0ffh,000h	; 6432  ...C............
	defb 0f0h,006h,000h,013h,000h,0e0h,0ffh,000h,0f8h,001h,000h,065h,000h,0f0h,0ffh,000h	; 6442  ...........e....
	defb 0fch,001h,000h,0fbh,000h,0e0h,0ffh,000h,0feh,000h,000h,01bh,000h,0c0h,0ffh,000h	; 6452  ................
	defb 0ffh,000h,0e0h,001h,01fh,0c0h,0ffh,000h,0f8h,000h,000h,000h,01fh,000h,0ffh,000h	; 6462  ................
	defb 0f0h,007h,000h,0bbh,01eh,0c0h,0ffh,000h,0e0h,00ch,000h,001h,01ch,0c0h,0ffh,000h	; 6472  ................
	defb 0e3h,008h,0e0h,007h,010h,0c3h,0ffh,000h,0e0h,008h,000h,01fh,000h,08fh,0ffh,000h	; 6482  ................
	defb 0f0h,007h,000h,078h,000h,05fh,0ffh,000h,0f0h,007h,000h,0c0h,000h,03fh,0ffh,000h	; 6492  ...x._.......?..
	defb 0f0h,007h,003h,018h,080h,03eh,0ffh,000h,0f8h,002h,0c3h,010h,080h,03dh,0ffh,000h	; 64a2  .....>.......=..
	defb 000h,000h,001h,004h,080h,03eh,0fch,000h,07fh,000h,088h,022h,0c0h,01ah,0f9h,000h	; 64b2  .....>....."....
	defb 0fah,000h,084h,021h,040h,01eh,0f3h,000h,0edh,000h,012h,040h,000h,09ah,0e7h,000h	; 64c2  ...!@......@....
	defb 0ffh,000h,019h,040h,000h,05eh,0cdh,000h,0feh,000h,02ch,080h,081h,020h,0dbh,000h	; 64d2  ...@.^....,.. ..
	defb 0fch,001h,05eh,000h,0c1h,00ch,09dh,000h,0fch,001h,076h,000h,061h,00ch,0b7h,000h	; 64e2  ..^.......v.a...
	defb 0f8h,002h,0ffh,000h,061h,00ch,0bbh,000h,0f1h,000h,0ffh,000h,060h,00ch,0bfh,000h	; 64f2  ....a.......`...
	defb 0e3h,008h,0ffh,000h,040h,011h,0b7h,000h,0f7h,000h,0ffh,000h,000h,00ch,0bfh,000h	; 6502  ....@...........
	defb 0ffh,000h,0ffh,000h,000h,000h,09fh,000h,0ffh,000h,0f6h,000h,060h,000h,0dfh,000h	; 6512  ............`...
	defb 0ffh,000h,0deh,000h,0feh,000h,0cdh,000h,07fh,000h,0ach,000h,0ffh,000h,0e6h,000h	; 6522  ................
	defb 0feh,000h,0f9h,000h,0ffh,000h,0f3h,000h,0bfh,000h,073h,000h,0ffh,000h,0f9h,000h	; 6532  ..........s.....
	defb 0ffh,000h,0e7h,000h,0ffh,000h,0fch,000h,07fh,000h,08fh,000h,0ffh,000h,0ffh,000h	; 6542  ................
	defb 000h,000h,03fh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,080h	; 6552  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,003h,070h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ech	; 6562  .......p........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0f3h,07fh,000h,0ffh,000h,0ffh,000h,000h,0fch	; 6572  ................
	defb 03fh,080h,0ffh,000h,0ffh,000h,000h,03fh,01fh,0c0h,0ffh,000h,0ffh,000h,000h,00fh	; 6582  ?......?........
	defb 00fh,0e0h,0ffh,000h,0ffh,000h,000h,007h,00fh,0e0h,0ffh,000h,0ffh,000h,000h,00fh	; 6592  ................
	defb 00fh,0e0h,0ffh,000h,0ffh,000h,080h,03fh,001h,0e0h,0ffh,000h,0ffh,000h,000h,07fh	; 65a2  .......?........
	defb 000h,0d4h,0ffh,000h,0ffh,000h,000h,0fdh,001h,028h,0ffh,000h,0ffh,000h,000h,076h	; 65b2  .........(.....v
	defb 007h,000h,0ffh,000h,0ffh,000h,000h,058h,007h,010h,0ffh,000h,0ffh,000h,000h,0a7h	; 65c2  .......X........
	defb 007h,0f0h,0ffh,000h,0ffh,000h,000h,080h,003h,028h,0ffh,000h,0ffh,000h,04fh,000h	; 65d2  .........(....O.
	defb 003h,048h,0ffh,000h,0ffh,000h,03fh,000h,010h,044h,000h,000h,0ffh,000h,00eh,080h	; 65e2  .H....?..D......
	defb 031h,084h,0feh,000h,03fh,000h,006h,050h,020h,082h,0dfh,000h,09fh,000h,000h,0a9h	; 65f2  1...?..P .......
	defb 048h,002h,0afh,000h,0cfh,000h,000h,045h,01ch,001h,07fh,000h,067h,000h,000h,02ah	; 6602  H......E....g..*
	defb 0b4h,001h,07fh,000h,0b3h,000h,0c0h,002h,00ah,000h,03fh,080h,0dbh,000h,0f0h,004h	; 6612  ..........?.....
	defb 00eh,040h,03fh,080h,0f9h,000h,0f0h,005h,00fh,000h,01fh,040h,0ddh,000h,0e0h,008h	; 6622  .@?........@....
	defb 00fh,040h,01fh,040h,0edh,000h,002h,000h,00fh,000h,09fh,000h,0fdh,000h,000h,07ch	; 6632  .@.@...........|
	defb 01fh,000h,08fh,020h,0fdh,000h,010h,0c6h,01fh,000h,0dfh,000h,0fdh,000h,068h,082h	; 6642  ... ..........h.
	defb 02fh,000h,0ffh,000h,0fdh,000h,00ch,002h,05fh,000h,0ffh,000h,0f9h,000h,010h,0c6h	; 6652  /......._.......
	defb 06bh,000h,0ffh,000h,0fbh,000h,001h,07ch,03fh,000h,0ffh,000h,0b3h,000h,083h,000h	; 6662  k......|?.......
	defb 09bh,000h,0fdh,000h,067h,000h,0ffh,000h,0cfh,000h,0f6h,000h,0cfh,000h,0ffh,000h	; 6672  ....g...........
	defb 0e7h,000h,0dbh,000h,09fh,000h,0ffh,000h,0f1h,000h,0feh,000h,03fh,000h,0ffh,000h	; 6682  ............?...
	defb 0fch,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h,000h,0ffh,000h	; 6692  ................
	defb 0fch,000h,00fh,000h,000h,033h,0ffh,000h,0f8h,003h,004h,0f0h,000h,0d9h,0ffh,000h	; 66a2  .....3..........
	defb 0f0h,007h,000h,0f3h,000h,0c6h,0ffh,000h,0f0h,00fh,000h,0e3h,000h,0f8h,0ffh,000h	; 66b2  ................
	defb 0f0h,00fh,000h,055h,000h,0ffh,0ffh,000h,0f0h,007h,000h,093h,000h,0f7h,0ffh,000h	; 66c2  ...U............
	defb 0f8h,000h,000h,065h,000h,0f9h,0ffh,000h,0fch,000h,000h,0fbh,000h,0e0h,0ffh,000h	; 66d2  ...e............
	defb 0feh,000h,000h,003h,00ch,0c0h,0ffh,000h,0fch,000h,0e0h,00bh,01fh,0c0h,0ffh,000h	; 66e2  ................
	defb 0f8h,002h,000h,001h,018h,0c0h,0ffh,000h,0f0h,007h,000h,0bah,000h,005h,0ffh,000h	; 66f2  ................
	defb 0e0h,00ch,000h,001h,000h,0d2h,0ffh,000h,0e3h,008h,0e0h,007h,000h,0c9h,0ffh,000h	; 6702  ................
	defb 0e0h,008h,080h,01fh,000h,080h,0ffh,000h,0e0h,007h,000h,07ch,000h,07fh,0ffh,000h	; 6712  ...........|....
	defb 0f0h,007h,000h,0e0h,000h,000h,0ffh,000h,0f0h,007h,003h,098h,081h,014h,0ffh,000h	; 6722  ................
	defb 000h,002h,003h,010h,0c0h,00ah,0fch,000h,000h,000h,001h,004h,0e0h,004h,0f8h,000h	; 6732  ................
	defb 07fh,000h,080h,022h,0f0h,000h,0f1h,000h,0ebh,000h,080h,021h,078h,002h,0e3h,000h	; 6742  ...".......!x...
	defb 0b7h,000h,010h,040h,03ch,081h,0c6h,000h,0ffh,000h,018h,040h,01eh,040h,0cfh,000h	; 6752  ...@<......@.@..
	defb 0feh,000h,02ch,080h,08fh,020h,09fh,000h,0fch,001h,07eh,000h,047h,010h,09fh,000h	; 6762  ..,.. ....~.G...
	defb 0fch,001h,076h,000h,063h,008h,0bfh,000h,0f8h,002h,0ffh,000h,071h,004h,0bfh,000h	; 6772  ..v.c.......q...
	defb 0f1h,000h,0fbh,000h,078h,002h,0bbh,000h,0e3h,008h,0f7h,000h,07ch,000h,0bfh,000h	; 6782  ....x.......|...
	defb 0f7h,000h,0fbh,000h,07eh,000h,09dh,000h,0ffh,000h,0feh,000h,07eh,000h,0dbh,000h	; 6792  ....~.......~...
	defb 0ffh,000h,0feh,000h,0feh,000h,0cdh,000h,0ffh,000h,0fch,000h,0ffh,000h,0e7h,000h	; 67a2  ................
	defb 0ffh,000h,0f9h,000h,0fch,000h,0f3h,000h,0d7h,000h,073h,000h,0f8h,000h,0f9h,000h	; 67b2  ..........s.....
	defb 0edh,000h,0e7h,000h,0feh,000h,0fch,000h,07fh,000h,08fh,000h,0ffh,000h,0ffh,000h	; 67c2  ................
	defb 000h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h	; 67d2  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,007h,060h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0d8h	; 67e2  .......`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0dch,0ffh,000h,0ffh,000h,0ffh,000h,000h,0e6h	; 67f2  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,000h,0f9h,03fh,080h,0ffh,000h,0ffh,000h,000h,0ffh	; 6802  ........?.......
	defb 01fh,0c0h,0ffh,000h,0ffh,000h,000h,03fh,00fh,0e0h,0ffh,000h,0ffh,000h,000h,00fh	; 6812  .......?........
	defb 00fh,0e0h,0ffh,000h,0ffh,000h,000h,007h,001h,0e0h,0ffh,000h,0ffh,000h,000h,0afh	; 6822  ................
	defb 000h,0eah,0ffh,000h,0ffh,000h,000h,05eh,000h,0d4h,0ffh,000h,0ffh,000h,000h,09fh	; 6832  .......^........
	defb 001h,028h,0ffh,000h,0ffh,000h,000h,03dh,007h,000h,0ffh,000h,0ffh,000h,000h,00ah	; 6842  .(.....=........
	defb 007h,000h,0ffh,000h,0ffh,000h,000h,075h,007h,0f0h,0ffh,000h,0ffh,000h,000h,078h	; 6852  .......u.......x
	defb 003h,028h,0ffh,000h,0ffh,000h,003h,078h,000h,048h,000h,000h,0ffh,000h,007h,0f0h	; 6862  .(.....x.H......
	defb 030h,044h,000h,000h,03fh,000h,00eh,0e0h,021h,084h,0ffh,000h,01fh,000h,00eh,0e0h	; 6872  0D..?...!.......
	defb 040h,082h,0f7h,000h,08fh,000h,004h,0f1h,008h,002h,0eah,000h,0c7h,000h,000h,051h	; 6882  @..............Q
	defb 09ch,001h,07fh,000h,063h,000h,000h,05ah,034h,001h,07fh,000h,0f3h,000h,001h,07ah	; 6892  ....c..Z4......z
	defb 06eh,000h,03fh,080h,0f9h,000h,000h,068h,076h,000h,03fh,080h,0f9h,000h,000h,070h	; 68a2  n.?....hv.?....p
	defb 0dfh,000h,01fh,040h,0fdh,000h,000h,072h,0ffh,000h,01fh,040h,0fdh,000h,000h,010h	; 68b2  ...@...r...@....
	defb 0dfh,000h,09fh,000h,0edh,000h,000h,06ch,0ffh,000h,08fh,020h,0ddh,000h,008h,066h	; 68c2  .......l... ...f
	defb 0ffh,000h,0dfh,000h,0edh,000h,00ch,062h,07fh,000h,0ffh,000h,0d9h,000h,000h,056h	; 68d2  .......b.......V
	defb 077h,000h,0ffh,000h,0bbh,000h,001h,024h,03fh,000h,0ffh,000h,0f3h,000h,003h,000h	; 68e2  w......$?.......
	defb 09ah,000h,0ffh,000h,0e7h,000h,00fh,000h,0cdh,000h,0dfh,000h,0cfh,000h,03fh,000h	; 68f2  ..............?.
	defb 0e7h,000h,06fh,000h,09fh,000h,0ffh,000h,0f1h,000h,0feh,000h,03fh,000h,0ffh,000h	; 6902  ..o.........?...
	defb 0fch,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6912  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6922  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6932  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,03eh,000h,003h,000h,0ffh,000h	; 6942  ..........>.....
	defb 0e0h,00fh,018h,0c1h,000h,070h,0ffh,000h,0c0h,01fh,000h,087h,000h,006h,0ffh,000h	; 6952  .....p..........
	defb 0c0h,03dh,000h,00fh,000h,0f9h,0ffh,000h,0c0h,03eh,000h,0d7h,000h,0efh,0ffh,000h	; 6962  .=.......>......
	defb 0c0h,018h,000h,04fh,000h,083h,0ffh,000h,0e0h,005h,000h,097h,000h,0c0h,0ffh,000h	; 6972  ...O............
	defb 0f0h,007h,000h,0efh,000h,080h,0ffh,000h,0f8h,000h,000h,06fh,030h,000h,0ffh,000h	; 6982  ...........o0...
	defb 0ffh,000h,080h,007h,07ch,000h,0ffh,000h,0ffh,000h,0e0h,008h,0feh,000h,0ffh,000h	; 6992  ....|...........
	defb 0ffh,000h,0e0h,00eh,0fch,000h,0ffh,000h,0f8h,000h,000h,00eh,0f8h,001h,0ffh,000h	; 69a2  ................
	defb 0f0h,007h,000h,0a6h,0f0h,004h,0ffh,000h,0e0h,00ch,000h,01eh,0f0h,003h,0ffh,000h	; 69b2  ................
	defb 0e3h,008h,0c1h,01ch,0e0h,00bh,0ffh,000h,0e0h,008h,000h,038h,000h,007h,0ffh,000h	; 69c2  ...........8....
	defb 0f0h,007h,000h,063h,000h,0f7h,0ffh,000h,0f0h,007h,000h,0c0h,000h,007h,0ffh,000h	; 69d2  ...c............
	defb 0f0h,007h,003h,018h,0c0h,00fh,0ffh,000h,0f8h,002h,0c3h,010h,0c0h,00fh,0ffh,000h	; 69e2  ................
	defb 000h,000h,001h,004h,0e0h,00fh,0fch,000h,07fh,000h,088h,022h,0e0h,007h,0f9h,000h	; 69f2  ..........."....
	defb 0fah,000h,084h,021h,060h,00bh,0f3h,000h,0edh,000h,012h,040h,020h,084h,0e7h,000h	; 6a02  ...!`......@ ...
	defb 0ffh,000h,019h,040h,000h,04ah,0cdh,000h,0feh,000h,02ch,080h,080h,024h,0dbh,000h	; 6a12  ...@.J....,..$..
	defb 0fch,001h,05eh,000h,0c1h,010h,09dh,000h,0fch,001h,076h,000h,061h,008h,0b7h,000h	; 6a22  ..^.......v.a...
	defb 0f8h,002h,0ffh,000h,061h,004h,0bbh,000h,0f1h,000h,0ffh,000h,060h,00ah,0bfh,000h	; 6a32  ....a.......`...
	defb 0e3h,008h,0ffh,000h,040h,011h,0b7h,000h,0f7h,000h,0ffh,000h,000h,00ch,0bfh,000h	; 6a42  ....@...........
	defb 0ffh,000h,0ffh,000h,000h,000h,09fh,000h,0ffh,000h,0f6h,000h,070h,000h,0dfh,000h	; 6a52  ............p...
	defb 0ffh,000h,0deh,000h,0feh,000h,0cdh,000h,07fh,000h,0ach,000h,0ffh,000h,0e6h,000h	; 6a62  ................
	defb 0feh,000h,0f9h,000h,0ffh,000h,0f3h,000h,0bfh,000h,073h,000h,0ffh,000h,0f9h,000h	; 6a72  ..........s.....
	defb 0ffh,000h,0e7h,000h,0ffh,000h,0fch,000h,07fh,000h,08fh,000h,0ffh,000h,0ffh,000h	; 6a82  ................
	defb 000h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6a92  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6aa2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6ab2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 6ac2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,01fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0a0h	; 6ad2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,007h,0d0h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0e8h	; 6ae2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,001h,0f4h,0ffh,000h,0ffh,000h,0ffh,000h,001h,03ch	; 6af2  ...............<
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,01eh,0ffh,000h,0ffh,000h,0ffh,000h,000h,03eh	; 6b02  ...............>
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,001h,0fch	; 6b12  .......z........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,001h,0f4h,0e1h,000h,0ffh,000h,0ffh,000h,002h,0e8h	; 6b22  ................
	defb 000h,014h,0ffh,000h,0ffh,000h,004h,070h,001h,0a0h,0ffh,000h,0ffh,000h,00eh,080h	; 6b32  .......p........
	defb 007h,000h,0ffh,000h,0ffh,000h,000h,0e0h,007h,010h,0ffh,000h,0ffh,000h,000h,0dfh	; 6b42  ................
	defb 007h,0f0h,0ffh,000h,0ffh,000h,000h,0c0h,003h,028h,0ffh,000h,0ffh,000h,03fh,080h	; 6b52  .........(....?.
	defb 003h,048h,0ffh,000h,0ffh,000h,03fh,000h,010h,044h,000h,000h,0ffh,000h,00eh,0c0h	; 6b62  .H....?..D......
	defb 031h,084h,0feh,000h,03fh,000h,006h,0f0h,020h,082h,0dfh,000h,09fh,000h,000h,0b9h	; 6b72  1...?... .......
	defb 048h,002h,0afh,000h,0cfh,000h,000h,0cdh,01ch,001h,07fh,000h,067h,000h,000h,03ah	; 6b82  H...........g..:
	defb 0b4h,001h,07fh,000h,0b3h,000h,0c0h,007h,00ah,000h,03fh,080h,0dbh,000h,0f0h,003h	; 6b92  ..........?.....
	defb 00eh,0c0h,03fh,080h,0f9h,000h,0f4h,001h,00fh,040h,01fh,040h,0ddh,000h,0e8h,000h	; 6ba2  ..?......@.@....
	defb 00fh,0c0h,01fh,040h,0edh,000h,002h,000h,00fh,080h,09fh,000h,0fdh,000h,000h,07ch	; 6bb2  ...@...........|
	defb 01fh,000h,08fh,020h,0fdh,000h,010h,0c6h,01fh,000h,0dfh,000h,0fdh,000h,068h,080h	; 6bc2  ... ..........h.
	defb 02fh,000h,0ffh,000h,0fdh,000h,020h,080h,05fh,000h,0ffh,000h,0f9h,000h,010h,0c6h	; 6bd2  /..... ._.......
	defb 06bh,000h,0ffh,000h,0fbh,000h,001h,07ch,03fh,000h,0ffh,000h,0b3h,000h,083h,000h	; 6be2  k......|?.......
	defb 09bh,000h,0fdh,000h,067h,000h,0ffh,000h,0cfh,000h,0f6h,000h,0cfh,000h,0ffh,000h	; 6bf2  ....g...........
	defb 0e7h,000h,0dbh,000h,09fh,000h,0ffh,000h,0f1h,000h,0feh,000h,03fh,000h,0ffh,000h	; 6c02  ............?...
	defb 0fch,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6c12  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6c22  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6c32  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6c42  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,03fh,000h,0ffh,000h,0ffh,000h	; 6c52  ..........?.....
	defb 0e0h,00dh,018h,080h,001h,000h,0ffh,000h,0c0h,01fh,000h,007h,000h,0eah,0ffh,000h	; 6c62  ................
	defb 0c0h,03eh,000h,0cfh,000h,0bfh,0ffh,000h,0c0h,038h,000h,057h,000h,0cfh,0ffh,000h	; 6c72  .>.......8.W....
	defb 0c0h,015h,000h,08fh,000h,080h,0ffh,000h,0e0h,007h,000h,0f7h,000h,080h,0ffh,000h	; 6c82  ................
	defb 0f0h,007h,000h,0efh,000h,000h,0ffh,000h,0f8h,000h,000h,06fh,000h,000h,0ffh,000h	; 6c92  ...........o....
	defb 0ffh,000h,080h,007h,078h,000h,0ffh,000h,0ffh,000h,0e0h,008h,0f0h,001h,0ffh,000h	; 6ca2  ....x...........
	defb 0ffh,000h,0e0h,00eh,0c0h,00eh,0ffh,000h,0f8h,000h,000h,00eh,000h,03fh,0ffh,000h	; 6cb2  .............?..
	defb 0f0h,007h,000h,0a6h,000h,0ffh,0ffh,000h,0e0h,00ch,000h,01eh,000h,0efh,0ffh,000h	; 6cc2  ................
	defb 0e2h,008h,000h,0ddh,000h,0f0h,0ffh,000h,0e0h,008h,000h,039h,000h,0d8h,0ffh,000h	; 6cd2  ...........9....
	defb 0f0h,007h,000h,066h,000h,0ebh,0ffh,000h,0f0h,007h,000h,0d0h,000h,07ch,0ffh,000h	; 6ce2  ...f.........|..
	defb 0f0h,007h,007h,000h,000h,03ch,0ffh,000h,000h,002h,003h,028h,080h,01eh,0fch,000h	; 6cf2  .....<.....(....
	defb 07dh,000h,001h,044h,0c0h,00ch,0f9h,000h,0ebh,000h,000h,042h,0e0h,003h,0f3h,000h	; 6d02  }..D.......B....
	defb 0a2h,000h,030h,081h,070h,003h,0e6h,000h,0f6h,000h,038h,080h,038h,081h,0cfh,000h	; 6d12  ..0.p.....8.8...
	defb 0fch,001h,06ch,000h,01ch,040h,0dfh,000h,0fch,001h,07eh,000h,08eh,020h,09fh,000h	; 6d22  ..l..@....~.. ..
	defb 0f8h,002h,0f6h,000h,046h,010h,0bfh,000h,0f1h,000h,0ffh,000h,062h,008h,0bfh,000h	; 6d32  ....F.......b...
	defb 0e3h,008h,0fbh,000h,070h,004h,0bfh,000h,0f7h,000h,0fbh,000h,078h,002h,09dh,000h	; 6d42  ....p.......x...
	defb 0ffh,000h,0feh,000h,07ch,000h,09bh,000h,0ffh,000h,0feh,000h,07eh,000h,0cdh,000h	; 6d52  ....|.......~...
	defb 0ffh,000h,0fch,000h,0feh,000h,0c7h,000h,0ffh,000h,0f8h,000h,0ffh,000h,0e3h,000h	; 6d62  ................
	defb 0d7h,000h,071h,000h,0fch,000h,0f1h,000h,0edh,000h,0e3h,000h,0f8h,000h,0f8h,000h	; 6d72  ..q.............
	defb 07fh,000h,087h,000h,0ffh,000h,0fch,000h,000h,000h,00fh,000h,0ffh,000h,0ffh,000h	; 6d82  ................
	defb 000h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d92  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6da2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6db2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6dc2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6dd2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0c0h	; 6de2  ......?.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,007h,0a0h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0f0h	; 6df2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,001h,03ch,0ffh,000h,0ffh,000h,0ffh,000h,001h,00ch	; 6e02  .......<........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,00eh,0ffh,000h,0ffh,000h,0ffh,000h,000h,03eh	; 6e12  ...............>
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0feh,0ffh,000h,0ffh,000h,0ffh,000h,000h,0fah	; 6e22  ................
	defb 081h,000h,0ffh,000h,0ffh,000h,001h,06ch,000h,02ah,0ffh,000h,0ffh,000h,002h,050h	; 6e32  .......l.*.....P
	defb 000h,000h,0ffh,000h,0ffh,000h,007h,080h,001h,010h,0ffh,000h,0ffh,000h,007h,050h	; 6e42  ...............P
	defb 0c7h,010h,0ffh,000h,0ffh,000h,000h,000h,007h,010h,0ffh,000h,0ffh,000h,000h,0ffh	; 6e52  ................
	defb 003h,0f8h,0ffh,000h,0ffh,000h,000h,000h,003h,028h,0ffh,000h,0ffh,000h,00fh,0a0h	; 6e62  .........(......
	defb 010h,044h,000h,000h,0ffh,000h,00fh,040h,011h,044h,0feh,000h,03fh,000h,00eh,0a0h	; 6e72  .D.....@.D..?...
	defb 020h,082h,0f7h,000h,09fh,000h,006h,050h,048h,082h,0eah,000h,0cfh,000h,004h,081h	; 6e82   ......PH.......
	defb 014h,001h,07fh,000h,067h,000h,000h,0e1h,0ach,001h,07fh,000h,0f3h,000h,000h,0a2h	; 6e92  ....g...........
	defb 076h,000h,03fh,080h,0fbh,000h,001h,060h,05eh,000h,03fh,080h,0f9h,000h,000h,040h	; 6ea2  v.?....`^.?....@
	defb 0ffh,000h,01fh,040h,0fdh,000h,002h,000h,0dfh,000h,01fh,040h,0fdh,000h,000h,000h	; 6eb2  ...@.......@....
	defb 0ffh,000h,08fh,020h,0edh,000h,000h,04ch,0ffh,000h,0dfh,000h,0edh,000h,020h,0ceh	; 6ec2  ... ...L...... .
	defb 07fh,000h,0ffh,000h,0d9h,000h,044h,082h,06fh,000h,0ffh,000h,0b9h,000h,028h,0c6h	; 6ed2  ......D.o.....(.
	defb 03fh,000h,0ffh,000h,0f3h,000h,001h,07ch,01ah,000h,0ffh,000h,0e3h,000h,003h,000h	; 6ee2  ?......|........
	defb 08dh,000h,0dfh,000h,0c7h,000h,03fh,000h,0c7h,000h,06fh,000h,08fh,000h,0ffh,000h	; 6ef2  ......?...o.....
	defb 0e1h,000h,0feh,000h,01fh,000h,0ffh,000h,0f0h,000h,000h,000h,03fh,000h,0ffh,000h	; 6f02  ............?...
	defb 0fch,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6f12  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6f22  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6f32  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,03eh,000h,003h,000h,0ffh,000h	; 6f42  ..........>.....
	defb 0e0h,00fh,018h,0c1h,000h,070h,0ffh,000h,0c0h,01fh,000h,087h,000h,006h,0ffh,000h	; 6f52  .....p..........
	defb 0c0h,03dh,000h,00fh,000h,0f9h,0ffh,000h,0c0h,03eh,000h,0d7h,000h,0efh,0ffh,000h	; 6f62  .=.......>......
	defb 0c0h,018h,000h,04fh,000h,083h,0ffh,000h,0e0h,005h,000h,097h,000h,0c0h,0ffh,000h	; 6f72  ...O............
	defb 0f0h,007h,000h,0efh,000h,080h,0ffh,000h,0f8h,000h,000h,06fh,030h,000h,0ffh,000h	; 6f82  ...........o0...
	defb 0ffh,000h,080h,007h,07ch,000h,0ffh,000h,0ffh,000h,0e0h,008h,0feh,000h,0ffh,000h	; 6f92  ....|...........
	defb 0ffh,000h,0e0h,00eh,0fch,000h,0ffh,000h,0f8h,000h,000h,00eh,0f8h,001h,0ffh,000h	; 6fa2  ................
	defb 0f0h,007h,000h,0a6h,0f0h,004h,0ffh,000h,0e0h,00ch,000h,01eh,0f0h,003h,0ffh,000h	; 6fb2  ................
	defb 0e3h,008h,0c1h,01ch,0e0h,00bh,0ffh,000h,0e0h,008h,000h,038h,000h,007h,0ffh,000h	; 6fc2  ...........8....
	defb 0f0h,007h,000h,063h,000h,0f7h,0ffh,000h,0f0h,007h,000h,0c0h,000h,007h,0ffh,000h	; 6fd2  ...c............
	defb 0f0h,007h,003h,018h,0c0h,00fh,0ffh,000h,0f8h,002h,0c3h,010h,0c0h,00dh,0ffh,000h	; 6fe2  ................
	defb 000h,000h,001h,004h,0c0h,01eh,0fch,000h,07fh,000h,088h,022h,0c0h,01ah,0f9h,000h	; 6ff2  ..........."....
	defb 0fah,000h,084h,021h,040h,01eh,0f3h,000h,0edh,000h,012h,040h,000h,09ah,0e7h,000h	; 7002  ...!@......@....
	defb 0ffh,000h,019h,040h,000h,05eh,0cdh,000h,0feh,000h,02ch,080h,081h,02ch,0dbh,000h	; 7012  ...@.^....,..,..
	defb 0fch,001h,05eh,000h,0c1h,000h,09dh,000h,0fch,001h,076h,000h,061h,00ch,0b7h,000h	; 7022  ..^.......v.a...
	defb 0f8h,002h,0ffh,000h,061h,00ch,0bbh,000h,0f1h,000h,0ffh,000h,060h,00ch,0bfh,000h	; 7032  ....a.......`...
	defb 0e3h,008h,0feh,000h,040h,011h,0b7h,000h,0f7h,000h,0feh,000h,000h,00ch,0bfh,000h	; 7042  ....@...........
	defb 0ffh,000h,0ffh,000h,000h,000h,09fh,000h,0ffh,000h,0f6h,000h,070h,000h,0dfh,000h	; 7052  ............p...
	defb 0ffh,000h,0deh,000h,0feh,000h,0cdh,000h,07fh,000h,0ach,000h,0ffh,000h,0e6h,000h	; 7062  ................
	defb 0feh,000h,0f9h,000h,0ffh,000h,0f3h,000h,0bfh,000h,073h,000h,0ffh,000h,0f9h,000h	; 7072  ..........s.....
	defb 0ffh,000h,0e7h,000h,0ffh,000h,0fch,000h,07fh,000h,08fh,000h,0ffh,000h,0ffh,000h	; 7082  ................
	defb 000h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7092  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 70a2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 70b2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 70c2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,01fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0a0h	; 70d2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,007h,0d0h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0e8h	; 70e2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,001h,0f4h,0ffh,000h,0ffh,000h,0ffh,000h,001h,03ch	; 70f2  ...............<
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,01eh,0ffh,000h,0ffh,000h,0ffh,000h,000h,03eh	; 7102  ...............>
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,001h,0fch	; 7112  .......z........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,001h,0f4h,0e1h,000h,0ffh,000h,0ffh,000h,002h,0e8h	; 7122  ................
	defb 000h,014h,0ffh,000h,0ffh,000h,004h,070h,001h,0a0h,0ffh,000h,0ffh,000h,00eh,080h	; 7132  .......p........
	defb 007h,000h,0ffh,000h,0ffh,000h,000h,0e0h,007h,010h,0ffh,000h,0ffh,000h,000h,0dfh	; 7142  ................
	defb 007h,0f0h,0ffh,000h,0ffh,000h,000h,0c0h,003h,028h,0ffh,000h,0ffh,000h,03fh,080h	; 7152  .........(....?.
	defb 003h,048h,0ffh,000h,0ffh,000h,03fh,000h,010h,044h,000h,000h,0ffh,000h,00eh,080h	; 7162  .H....?..D......
	defb 031h,084h,0feh,000h,03fh,000h,006h,050h,020h,082h,0dfh,000h,09fh,000h,000h,0a9h	; 7172  1...?..P .......
	defb 048h,002h,0afh,000h,0cfh,000h,000h,045h,01ch,001h,07fh,000h,067h,000h,000h,02ah	; 7182  H......E....g..*
	defb 034h,001h,07fh,000h,0b3h,000h,0c0h,002h,00ah,000h,03fh,080h,0dbh,000h,0f0h,004h	; 7192  4.........?.....
	defb 00eh,000h,03fh,080h,0f9h,000h,0f0h,004h,00fh,040h,01fh,040h,0ddh,000h,0e0h,008h	; 71a2  ..?......@.@....
	defb 00fh,0c0h,01fh,040h,0edh,000h,002h,000h,00fh,080h,09fh,000h,0fdh,000h,000h,07ch	; 71b2  ...@...........|
	defb 01fh,000h,08fh,020h,0fdh,000h,010h,0c6h,01fh,000h,0dfh,000h,0fdh,000h,068h,082h	; 71c2  ... ..........h.
	defb 02fh,000h,0ffh,000h,0fdh,000h,00ch,002h,05fh,000h,0ffh,000h,0f9h,000h,010h,0c6h	; 71d2  /......._.......
	defb 06bh,000h,0ffh,000h,0fbh,000h,001h,07ch,03fh,000h,0ffh,000h,0b3h,000h,083h,000h	; 71e2  k......|?.......
	defb 09bh,000h,0fdh,000h,067h,000h,0ffh,000h,0cfh,000h,0f6h,000h,0cfh,000h,0ffh,000h	; 71f2  ....g...........
	defb 0e7h,000h,0dbh,000h,09fh,000h,0ffh,000h,0f1h,000h,0feh,000h,03fh,000h,0ffh,000h	; 7202  ............?...
	defb 0fch,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7212  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7222  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7232  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7242  ................
	defb 0ffh,000h,0ffh,000h,003h,000h,0ffh,000h,0f0h,000h,038h,000h,000h,0a4h,0ffh,000h	; 7252  ..........8.....
	defb 0e0h,00fh,010h,0c7h,000h,0b3h,0ffh,000h,0c0h,01fh,000h,0cfh,000h,08eh,0ffh,000h	; 7262  ................
	defb 0c0h,03fh,000h,08fh,000h,0f1h,0ffh,000h,0c0h,03dh,000h,057h,000h,0ffh,0ffh,000h	; 7272  .?.......=.W....
	defb 0c0h,01eh,000h,04fh,000h,0dfh,0ffh,000h,0e0h,001h,000h,097h,000h,0e7h,0ffh,000h	; 7282  ...O............
	defb 0f0h,003h,000h,0efh,000h,080h,0ffh,000h,0f8h,000h,000h,00fh,030h,000h,0ffh,000h	; 7292  ............0...
	defb 0ffh,000h,0c0h,01fh,07ch,000h,0ffh,000h,0feh,000h,040h,007h,078h,000h,0ffh,000h	; 72a2  ....|.....@.x...
	defb 0fch,001h,000h,088h,0e0h,005h,0ffh,000h,0f8h,002h,000h,00eh,080h,00ah,0ffh,000h	; 72b2  ................
	defb 0f0h,007h,000h,0a6h,000h,054h,0ffh,000h,0e0h,00ch,000h,01eh,000h,0aah,0ffh,000h	; 72c2  .....T..........
	defb 0e3h,008h,0c0h,01ch,000h,054h,0ffh,000h,0e0h,008h,080h,038h,000h,000h,0ffh,000h	; 72d2  .....T.....8....
	defb 0e0h,007h,000h,065h,000h,0feh,0ffh,000h,0f0h,007h,000h,0c0h,000h,000h,0ffh,000h	; 72e2  ...e............
	defb 0f0h,007h,003h,018h,080h,014h,0ffh,000h,000h,002h,003h,010h,0c0h,00ah,0fch,000h	; 72f2  ................
	defb 000h,000h,001h,044h,0e0h,004h,0f8h,000h,07fh,000h,000h,042h,0f0h,002h,0f1h,000h	; 7302  ...D.......B....
	defb 0eah,000h,020h,081h,078h,003h,0e3h,000h,0b6h,000h,030h,080h,03ch,081h,0c6h,000h	; 7312  .. .x.....0.<...
	defb 0fch,001h,078h,000h,01eh,040h,0cfh,000h,0fch,001h,06ch,000h,08fh,020h,09fh,000h	; 7322  ..x..@....l.. ..
	defb 0f8h,002h,0feh,000h,047h,010h,09fh,000h,0f1h,000h,0f6h,000h,063h,008h,0bfh,000h	; 7332  ....G.......c...
	defb 0e3h,008h,0ffh,000h,070h,004h,0bfh,000h,0f7h,000h,0fbh,000h,078h,002h,09bh,000h	; 7342  ....p.......x...
	defb 0ffh,000h,0f7h,000h,07ch,000h,09dh,000h,0ffh,000h,0feh,000h,07eh,000h,0dbh,000h	; 7352  ....|.......~...
	defb 0ffh,000h,0feh,000h,0feh,000h,0cdh,000h,0ffh,000h,0fch,000h,0ffh,000h,0e7h,000h	; 7362  ................
	defb 0ffh,000h,0f9h,000h,0fch,000h,0f3h,000h,0d7h,000h,073h,000h,0f8h,000h,0f9h,000h	; 7372  ..........s.....
	defb 0edh,000h,0e7h,000h,0feh,000h,0fch,000h,07fh,000h,08fh,000h,0ffh,000h,0ffh,000h	; 7382  ................
	defb 000h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7392  ..?.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 73a2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 73b2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 73c2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h	; 73d2  ..............?.
	defb 0ffh,000h,0ffh,000h,0ffh,000h,00fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,007h,0b0h	; 73e2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,003h,0b8h,0ffh,000h,0ffh,000h,0ffh,000h,003h,0d8h	; 73f2  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,001h,0e8h,0ffh,000h,0ffh,000h,0ffh,000h,001h,0f4h	; 7402  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,03eh,0ffh,000h,0ffh,000h,0ffh,000h,000h,03eh	; 7412  .......>.......>
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,07eh,0e3h,000h,0ffh,000h,0ffh,000h,000h,07eh	; 7422  .......~.......~
	defb 001h,014h,0ffh,000h,0ffh,000h,000h,07ah,000h,0aah,0ffh,000h,0ffh,000h,000h,0fdh	; 7432  .......z........
	defb 000h,054h,0ffh,000h,0ffh,000h,000h,0f8h,001h,0a8h,0ffh,000h,0ffh,000h,001h,0f4h	; 7442  .T..............
	defb 003h,000h,0ffh,000h,0ffh,000h,000h,0f8h,007h,000h,0ffh,000h,0ffh,000h,000h,00bh	; 7452  ................
	defb 003h,0f8h,0ffh,000h,0ffh,000h,000h,0f0h,003h,028h,0ffh,000h,0ffh,000h,007h,0f0h	; 7462  .........(......
	defb 010h,044h,000h,000h,0ffh,000h,00fh,0e0h,030h,044h,000h,000h,03fh,000h,00eh,0e0h	; 7472  .D......0D..?...
	defb 020h,082h,0ffh,000h,01fh,000h,006h,0f0h,040h,082h,0f7h,000h,08fh,000h,004h,051h	; 7482   .......@......Q
	defb 00ch,001h,06ah,000h,0c7h,000h,000h,059h,09ch,001h,07fh,000h,063h,000h,000h,07ah	; 7492  ..j....Y....c..z
	defb 036h,000h,03fh,080h,0f3h,000h,001h,06ah,06eh,000h,03fh,080h,0f9h,000h,000h,074h	; 74a2  6.?....jn.?....t
	defb 077h,000h,01fh,040h,0f9h,000h,000h,074h,0dfh,000h,01fh,040h,0fdh,000h,000h,010h	; 74b2  w..@...t...@....
	defb 0ffh,000h,08fh,020h,0fdh,000h,000h,060h,0dfh,000h,0dfh,000h,0edh,000h,000h,064h	; 74c2  ... ...`.......d
	defb 0ffh,000h,0ffh,000h,0d9h,000h,000h,066h,07fh,000h,0ffh,000h,0d9h,000h,000h,056h	; 74d2  .......f.......V
	defb 077h,000h,0ffh,000h,0bbh,000h,001h,024h,03fh,000h,0ffh,000h,0f3h,000h,003h,000h	; 74e2  w......$?.......
	defb 09ah,000h,0ffh,000h,0e7h,000h,00fh,000h,0cdh,000h,0dfh,000h,0cfh,000h,03fh,000h	; 74f2  ..............?.
	defb 0e7h,000h,06fh,000h,09fh,000h,0ffh,000h,0f1h,000h,0feh,000h,03fh,000h,0ffh,000h	; 7502  ..o.........?...
	defb 0fch,000h,000h,000h,0ffh,000h	; 7512

; ======================================================================
; CODIGO 0x7518..0x7604  (236 bytes)
; ======================================================================


mueve_al_publico:		; Doscientos uno, repartidos por el recorrido
	ld iy,09490h		;7518   ; doscientos uno
	ld a,0c9h		;751c
uno_del_recorrido:		; Uno del recorrido
	push af			;751e   ; guarda A y banderas: se saca mas adelante, en otra parte
	bit 7,(iy+005h)		;751f
	jp nz,siguiente_del_recorrido		;7523   ; no: siguiente del recorrido
	ld e,(iy+000h)		;7526
	ld d,(iy+001h)		;7529
	ld hl,(024a4h)		;752c   ; lo que falta para la meta
	ld bc,0fffbh		;752f   ; 5 menos, al sumarlo
	add hl,bc			;7532   ; lo que falta para la meta + 5 menos, al sumarlo
	and a			;7533   ; quita el acarreo antes de restar
	sbc hl,de		;7534   ; lo que falta para la meta - DE
	jr nc,siguiente_del_recorrido		;7536   ; no: siguiente del recorrido
	ld hl,(024a4h)		;7538   ; lo que falta para la meta
	ld bc,0001ch		;753b   ; 28: para sumarlo
	add hl,bc			;753e   ; lo que falta para la meta + 28: para sumarlo
	ex de,hl			;753f   ; HL pasa a DE: lo que falta para la meta
	sbc hl,de		;7540   ; HL - lo que falta para la meta
	jr c,dibujalo		;7542   ; si: dibujalo
	set 7,(iy+005h)		;7544
	jp siguiente_del_recorrido		;7548   ; siguiente del recorrido
dibujalo:		; Dibujalo
	ld l,(iy+004h)		;754b
	ld h,000h		;754e   ; H a cero, para multiplicar solo L
	add hl,hl			;7550   ; HL x 2, y ya esta
	push hl			;7551   ; guarda HL, que saldra en BC
	add hl,hl			;7552   ; HL x 2, y ya esta
	pop bc			;7553   ; BC, con lo que habia en HL
	add hl,bc			;7554   ; HL + BC
	ld bc,07604h		;7555
	add hl,bc			;7558   ; HL + seis bytes por gesto
	push hl			;7559   ; HL pasa a IX
	pop ix		;755a   ; y ya esta en IX
	call anima_a_uno_del_publico		;755c   ; anima a uno del publico
siguiente_del_recorrido:		; Siguiente del recorrido
	ld bc,00006h		;755f   ; 6: para sumarlo
	add iy,bc		;7562   ; IY, 6 mas: a lo que sigue
	pop af			;7564   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;7565
	jp nz,uno_del_recorrido		;7566   ; no: uno del recorrido
	ret			;7569   ; fin de siguiente_del_recorrido
anima_a_uno_del_publico:		; Anima a uno del publico
	ld hl,0000ch		;756a
	ld e,(ix+002h)		;756d
	ld d,000h		;7570
	and a			;7572   ; quita el acarreo antes de restar
	sbc hl,de		;7573   ; HL - DE
	ld (iy+002h),l		;7575
	ld (iy+003h),h		;7578
	ld c,(ix+003h)		;757b
	call esta_a_la_vista		;757e   ; con acarreo si no se ve
	ret c			;7581   ; sale de anima_a_uno_del_publico si esta_a_la_vista vuelve con C
	ld d,000h		;7582
	rl d		;7584   ; D: a la izquierda, con el acarreo
	rl a		;7586   ; A: a la izquierda, con el acarreo
	rl d		;7588   ; D: a la izquierda, con el acarreo
	rl a		;758a   ; A: a la izquierda, con el acarreo
	rl d		;758c   ; D: a la izquierda, con el acarreo
	rl a		;758e   ; A: a la izquierda, con el acarreo
	ld d,a			;7590
	ex af,af'			;7591   ; guarda A en el otro juego
	ld e,000h		;7592
	rl e		;7594   ; E: a la izquierda, con el acarreo
	rl a		;7596   ; A: a la izquierda, con el acarreo
	rl e		;7598   ; E: a la izquierda, con el acarreo
	rl a		;759a   ; A: a la izquierda, con el acarreo
	rl e		;759c   ; E: a la izquierda, con el acarreo
	rl a		;759e   ; A: a la izquierda, con el acarreo
	ld e,a			;75a0
	ld a,(iy+004h)		;75a1
	cp 003h		;75a4   ; 3?
	jr c,segun_por_donde_vaya		;75a6   ; si: segun por donde vaya
	cp 009h		;75a8   ; 9?
	jr c,salta_o_aplaude		;75aa   ; si: salta o aplaude
	cp 014h		;75ac   ; 0x14?
	jr z,uno_que_a_veces_cambia		;75ae   ; si: uno que a veces cambia
	inc a			;75b0
	jr z,y_vuelve		;75b1   ; si: Y vuelve
apuntalo:		; Apuntalo
	push ix		;75b3   ; IX pasa a BC
	pop bc			;75b5   ; y ya esta en BC
	call apunta_uno_del_publico		;75b6   ; apunta uno del publico
	ret			;75b9   ; fin de apuntalo
segun_por_donde_vaya:		; Segun por donde vaya
	ld c,000h		;75ba
	ld a,e			;75bc
	cp 050h		;75bd   ; 0x50?
	jr c,otro_gesto		;75bf   ; si: otro gesto
	ld c,001h		;75c1
	cp 090h		;75c3   ; 0x90?
	jr c,otro_gesto		;75c5   ; si: otro gesto
	ld c,002h		;75c7
otro_gesto:		; Otro gesto
	ld (iy+004h),c		;75c9
	jr apuntalo		;75cc   ; apuntalo
salta_o_aplaude:		; Salta o aplaude
	ld c,a			;75ce
	ld a,e			;75cf
	cp 030h		;75d0   ; 0x30?
	jr c,apuntalo		;75d2   ; si: apuntalo
	call al_azar_2		;75d4   ; con el registro R
	and 001h		;75d7   ; A: solo los bits de 1
	jr z,deja_el_gesto		;75d9   ; si: deja el gesto
	ld a,c			;75db
	dec a			;75dc
	and 0feh		;75dd   ; A: solo los bits de 0xFE
	inc a			;75df
	cp c			;75e0
	jr nz,gesto_distinto		;75e1   ; no: gesto distinto
	inc a			;75e3
gesto_distinto:		; Gesto distinto
	ld c,a			;75e4
deja_el_gesto:		; Deja el gesto
	ld (iy+004h),c		;75e5
	jr apuntalo		;75e8   ; apuntalo
uno_que_a_veces_cambia:		; Uno que a veces cambia
	call al_azar_2		;75ea   ; con el registro R
	and 001h		;75ed   ; A: solo los bits de 1
	jr z,apuntalo		;75ef   ; si: apuntalo
	ld (iy+004h),015h		;75f1
	jr apuntalo		;75f5   ; apuntalo
y_vuelve:		; Y vuelve
	call al_azar_2		;75f7   ; con el registro R
	and 001h		;75fa   ; A: solo los bits de 1
	jr z,apuntalo		;75fc   ; si: apuntalo
	ld (iy+004h),014h		;75fe
	jr apuntalo		;7602   ; apuntalo

; ----------------------------------------------------------------------
; DATOS publico: Seis bytes por gesto: dibujo, alto y sitio
;   0x7604..0x9210  (7180 bytes)
DATA_publico:
	defb 0b8h,076h,003h,004h,078h,077h,084h,077h,003h,004h,044h,078h,050h,078h,003h,004h	; 7604  .v..xw.w..DxPx..
	defb 010h,079h,01ch,079h,003h,004h,0dch,079h,0e8h,079h,003h,004h,0a8h,07ah,0b4h,07ah	; 7614  .y.y...y.y...z.z
	defb 003h,004h,074h,07bh,080h,07bh,003h,004h,040h,07ch,04ch,07ch,003h,004h,00ch,07dh	; 7624  ..t{.{..@|L|...}
	defb 018h,07dh,003h,004h,0d8h,07dh,0e4h,07dh,00bh,004h,0a4h,080h,0d0h,080h,008h,004h	; 7634  .}...}.}........
	defb 0d0h,082h,0f0h,082h,002h,004h,070h,083h,078h,083h,001h,004h,0f8h,084h,0b8h,083h	; 7644  ......p.x.......
	defb 002h,004h,0f8h,084h,038h,084h,003h,004h,0f8h,084h,004h,085h,003h,004h,0f8h,084h	; 7654  ....8...........
	defb 0c4h,085h,003h,004h,0f8h,084h,084h,086h,003h,004h,0f8h,084h,044h,087h,003h,004h	; 7664  ............D...
	defb 0f8h,084h,004h,088h,003h,004h,0f8h,084h,0c4h,088h,003h,004h,084h,089h,090h,089h	; 7674  ................
	defb 003h,004h,050h,08ah,05ch,08ah,002h,004h,0dch,08ah,0e4h,08ah,007h,004h,0a4h,08ch	; 7684  ..P.\...........
	defb 0c0h,08ch,004h,004h,0c0h,08dh,0d0h,08dh,004h,004h,0d0h,08eh,0e0h,08eh,003h,004h	; 7694  ................
	defb 0a0h,08fh,0ach,08fh,003h,004h,06ch,090h,078h,090h,003h,004h,038h,091h,044h,091h	; 76a4  ......l.x...8.D.
	defb 003h,004h,004h,092h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 76b4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 76c4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0ffh,000h,0ffh,000h,0f0h,000h	; 76d4  ................
	defb 03fh,000h,0ffh,000h,0ffh,000h,0e0h,00fh,01eh,0c0h,0ffh,000h,0ffh,000h,0c0h,01dh	; 76e4  ?...............
	defb 01eh,080h,0ffh,000h,0ffh,000h,0c0h,01ah,000h,000h,001h,000h,0ffh,000h,080h,027h	; 76f4  ...............'
	defb 000h,055h,000h,03ch,0ffh,000h,000h,054h,000h,02ah,000h,062h,0ffh,000h,000h,05fh	; 7704  .U.<...T.*.b..._
	defb 000h,07fh,000h,048h,0ffh,000h,080h,00fh,000h,04ah,000h,054h,0feh,000h,000h,06ch	; 7714  ...H.....J.T...l
	defb 000h,03fh,000h,048h,0fch,001h,000h,0f7h,000h,047h,000h,062h,0f8h,003h,000h,0b8h	; 7724  .?.H.....G.b....
	defb 000h,03bh,000h,0bch,0f8h,003h,000h,0deh,000h,078h,001h,000h,0f8h,003h,000h,0e1h	; 7734  .;.......x......
	defb 000h,0b9h,01fh,0c0h,0f8h,001h,000h,0dfh,000h,0b5h,01fh,0c0h,0fch,000h,000h,0ffh	; 7744  ................
	defb 000h,080h,01fh,0c0h,0feh,000h,000h,03fh,006h,030h,03fh,000h,0feh,000h,000h,000h	; 7754  .......?.0?.....
	defb 006h,070h,03fh,080h,0ffh,000h,000h,02fh,006h,070h,03fh,000h,0ffh,000h,000h,01fh	; 7764  .p?..../.p?.....
	defb 007h,070h,0ffh,000h,000h,000h,000h,000h,000h,047h,046h,006h,000h,047h,047h,000h	; 7774  .p.......GF..GG.
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7784  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h	; 7794  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,00fh,000h,0ffh,000h	; 77a4  ................
	defb 0ffh,000h,0f0h,003h,007h,060h,0ffh,000h,0ffh,000h,0f0h,007h,007h,070h,0ffh,000h	; 77b4  .....`.......p..
	defb 0ffh,000h,0f0h,000h,007h,000h,0ffh,000h,0ffh,000h,0f0h,003h,007h,0e0h,0ffh,000h	; 77c4  ................
	defb 0ffh,000h,0f0h,006h,007h,030h,0ffh,000h,0ffh,000h,0c0h,004h,007h,090h,0ffh,000h	; 77d4  .....0..........
	defb 0ffh,000h,000h,035h,001h,0d0h,0ffh,000h,0fch,000h,000h,0e4h,000h,096h,0ffh,000h	; 77e4  ...5............
	defb 0f8h,003h,000h,096h,000h,037h,07fh,000h,0f0h,007h,000h,033h,000h,0e1h,03fh,080h	; 77f4  .....7.....3..?.
	defb 0f0h,007h,000h,0b8h,000h,003h,01fh,0c0h,0f8h,003h,000h,0d9h,000h,0dfh,01fh,0c0h	; 7804  ................
	defb 0fch,000h,000h,0e1h,000h,0efh,03fh,080h,0ffh,000h,000h,00ah,000h,0deh,07fh,000h	; 7814  ......?.........
	defb 0ffh,000h,000h,02eh,001h,000h,0ffh,000h,0ffh,000h,000h,01eh,007h,0b0h,0ffh,000h	; 7824  ................
	defb 0ffh,000h,000h,02eh,007h,030h,0ffh,000h,0ffh,000h,000h,01fh,007h,070h,0ffh,000h	; 7834  .....0.......p..
	defb 000h,000h,000h,000h,000h,046h,046h,000h,000h,047h,047h,000h,0ffh,000h,0ffh,000h	; 7844  .....FF..GG.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7854  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 7864  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e0h,000h,07fh,000h,0ffh,000h,0ffh,000h,040h,00fh	; 7874  ..............@.
	defb 03fh,080h,0ffh,000h,0ffh,000h,000h,01bh,01fh,0c0h,0ffh,000h,080h,000h,000h,000h	; 7884  ?...............
	defb 01fh,0c0h,0ffh,000h,000h,03ch,000h,0aah,00fh,020h,0ffh,000h,000h,046h,000h,054h	; 7894  .....<... ...F.T
	defb 007h,050h,0ffh,000h,000h,012h,000h,0feh,007h,0d0h,0ffh,000h,000h,02ah,000h,042h	; 78a4  .P...........*.B
	defb 00fh,080h,0ffh,000h,000h,012h,000h,0d4h,003h,0b0h,0ffh,000h,000h,046h,000h,0eeh	; 78b4  .............F..
	defb 001h,07ch,0ffh,000h,000h,03dh,000h,0fch,000h,0ceh,0ffh,000h,080h,000h,000h,003h	; 78c4  .|...=..........
	defb 000h,09eh,0ffh,000h,0c0h,01bh,000h,09ch,000h,07eh,0ffh,000h,0c0h,00bh,000h,0bfh	; 78d4  .........~......
	defb 000h,0bch,0ffh,000h,0e0h,001h,000h,0bfh,001h,0f8h,0ffh,000h,0fch,000h,000h,007h	; 78e4  ................
	defb 003h,0e0h,0ffh,000h,0fch,001h,000h,018h,003h,008h,0ffh,000h,0fch,000h,000h,02fh	; 78f4  .............../
	defb 007h,070h,0ffh,000h,0ffh,000h,080h,01fh,007h,070h,0ffh,000h,000h,000h,000h,000h	; 7904  .p.......p......
	defb 046h,006h,047h,000h,047h,047h,047h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7914  F.G.GGG.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7924  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7934  ................
	defb 0f8h,000h,0ffh,000h,007h,000h,08fh,000h,0f0h,007h,07ch,000h,003h,000h,007h,070h	; 7944  ..........|....p
	defb 0f0h,007h,038h,080h,003h,000h,003h,058h,0f0h,005h,038h,080h,003h,040h,083h,028h	; 7954  ..8....X..8..@.(
	defb 0f0h,002h,078h,000h,003h,0f8h,087h,000h,0f0h,004h,0f0h,002h,003h,090h,087h,030h	; 7964  ..x............0
	defb 0e0h,00ah,0f0h,003h,003h,0f8h,087h,000h,0e0h,00ch,0f0h,001h,003h,0c8h,007h,070h	; 7974  ...............p
	defb 0e0h,00eh,0c0h,005h,001h,088h,007h,070h,0c0h,01eh,000h,02ah,000h,0f6h,007h,070h	; 7984  .......p...*...p
	defb 0c0h,01eh,000h,0fdh,000h,00bh,007h,070h,0c0h,01dh,000h,0feh,000h,057h,007h,0b0h	; 7994  .......p.....W..
	defb 0e0h,00fh,000h,0dfh,000h,05dh,00fh,0e0h,0f0h,007h,000h,01bh,000h,0ddh,00fh,0e0h	; 79a4  .....]..........
	defb 0f8h,000h,080h,01ah,000h,0dch,01fh,000h,0ffh,000h,080h,011h,003h,0b8h,0ffh,000h	; 79b4  ................
	defb 0ffh,000h,000h,03fh,003h,0b8h,0ffh,000h,0ffh,000h,000h,03fh,007h,070h,0ffh,000h	; 79c4  ...?.......?.p..
	defb 0ffh,000h,000h,03fh,007h,070h,0ffh,000h,000h,000h,000h,000h,000h,000h,047h,000h	; 79d4  ...?.p........G.
	defb 000h,047h,047h,000h,0f8h,000h,0ffh,000h,0ffh,000h,08fh,000h,0f0h,007h,07fh,000h	; 79e4  .GG.............
	defb 0ffh,000h,007h,070h,0f0h,007h,03fh,080h,0ffh,000h,003h,058h,0f0h,005h,03fh,080h	; 79f4  ...p..?....X..?.
	defb 0ffh,000h,083h,028h,0f0h,002h,07fh,000h,007h,000h,087h,000h,0f0h,004h,0fch,000h	; 7a04  ...(............
	defb 003h,000h,087h,030h,0e0h,00ah,0f8h,000h,003h,000h,087h,000h,0e0h,00ch,0f8h,000h	; 7a14  ...0............
	defb 003h,040h,007h,070h,0e0h,00eh,0f8h,000h,003h,0f8h,007h,070h,0c0h,01eh,0f0h,002h	; 7a24  .@.p.......p....
	defb 003h,090h,007h,070h,0c0h,01eh,0f0h,003h,003h,0f8h,007h,070h,0c0h,01ch,070h,001h	; 7a34  ...p.......p..p.
	defb 002h,0f8h,007h,030h,0e0h,00fh,000h,085h,000h,089h,007h,0f0h,0f0h,007h,000h,0eah	; 7a44  ...0............
	defb 000h,0f5h,00fh,0e0h,0f8h,003h,000h,0fdh,000h,00bh,01fh,0c0h,0fch,001h,000h,0feh	; 7a54  ................
	defb 000h,057h,03fh,080h,0feh,000h,000h,06fh,000h,05fh,07fh,000h,0ffh,000h,080h,01bh	; 7a64  .W?....o._......
	defb 000h,0dch,0ffh,000h,0ffh,000h,080h,01ah,001h,0dch,0ffh,000h,0ffh,000h,080h,011h	; 7a74  ................
	defb 003h,0b8h,0ffh,000h,0ffh,000h,000h,03fh,003h,0b8h,0ffh,000h,0ffh,000h,000h,03fh	; 7a84  .......?.......?
	defb 007h,070h,0ffh,000h,0ffh,000h,000h,03fh,007h,070h,0ffh,000h,0ffh,000h,000h,03fh	; 7a94  .p.....?.p.....?
	defb 007h,070h,0ffh,000h,000h,000h,000h,000h,000h,000h,047h,000h,000h,047h,047h,000h	; 7aa4  .p........G..GG.
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h,0fch,000h,07fh,000h	; 7ab4  ................
	defb 083h,038h,0ffh,000h,0f8h,003h,03fh,080h,081h,03ch,0ffh,000h,0f8h,002h,01fh,0c0h	; 7ac4  .8....?..<......
	defb 081h,02ch,0f8h,000h,03ch,001h,01fh,040h,083h,020h,0e0h,007h,01ch,0c0h,03fh,080h	; 7ad4  .,..<..@. ....?.
	defb 087h,030h,0c0h,01fh,00ch,0e1h,03fh,080h,087h,030h,080h,03dh,00ch,0a1h,03fh,080h	; 7ae4  .0....?..0.=..?.
	defb 087h,030h,080h,03ah,004h,051h,03fh,080h,087h,030h,000h,068h,000h,099h,03fh,080h	; 7af4  .0.:.Q?..0.h..?.
	defb 087h,030h,000h,057h,004h,0d0h,03fh,080h,087h,030h,080h,02fh,000h,0d9h,03fh,080h	; 7b04  .0.W..?..0./..?.
	defb 083h,020h,000h,067h,000h,053h,03fh,080h,080h,03ch,000h,043h,000h,08fh,07fh,000h	; 7b14  . .g.S?..<.C....
	defb 0c0h,01fh,000h,028h,000h,05eh,0ffh,000h,0e0h,00fh,000h,0d7h,001h,0ach,0ffh,000h	; 7b24  ...(.^..........
	defb 0f0h,003h,000h,0dah,003h,0b0h,0ffh,000h,0fch,000h,000h,0bch,003h,078h,0ffh,000h	; 7b34  .............x..
	defb 0ffh,000h,000h,03fh,001h,0fch,0ffh,000h,0feh,000h,000h,0b6h,001h,0f4h,0ffh,000h	; 7b44  ...?............
	defb 0ffh,000h,000h,01eh,003h,078h,0ffh,000h,0ffh,000h,080h,021h,007h,080h,0ffh,000h	; 7b54  .....x.....!....
	defb 0ffh,000h,0c0h,01fh,01fh,0c0h,0ffh,000h,0ffh,000h,0c0h,01fh,03fh,080h,0ffh,000h	; 7b64  ............?...
	defb 000h,000h,000h,000h,000h,047h,047h,000h,000h,047h,047h,000h,0ffh,000h,0ffh,000h	; 7b74  .....GG..GG.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7b84  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7b94  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,07fh,000h,0ffh,000h,08fh,000h,0c0h,00fh	; 7ba4  ................
	defb 038h,080h,0ffh,000h,007h,070h,080h,03fh,010h,0c7h,07fh,000h,003h,078h,000h,07bh	; 7bb4  8....p.?.....x.{
	defb 010h,045h,03fh,080h,003h,058h,000h,074h,008h,0a2h,03fh,080h,006h,040h,000h,0d1h	; 7bc4  .E?..X.t..?..@..
	defb 008h,021h,07fh,000h,00eh,060h,000h,0afh,018h,083h,07fh,000h,00eh,060h,000h,09ch	; 7bd4  .!...`.......`..
	defb 008h,0a3h,07fh,000h,00ch,061h,000h,04ch,008h,0a3h,07fh,000h,00ch,060h,000h,007h	; 7be4  .....a.L.....`..
	defb 018h,003h,07fh,000h,000h,063h,000h,0a8h,000h,041h,07fh,000h,000h,06fh,000h,0d7h	; 7bf4  .....c...A...o..
	defb 000h,0afh,07fh,000h,000h,07fh,000h,0b9h,000h,077h,07fh,000h,080h,03ch,000h,06eh	; 7c04  .........w...<.n
	defb 000h,0e8h,0ffh,000h,0c0h,002h,000h,07fh,003h,0f8h,0ffh,000h,0f0h,005h,000h,03ch	; 7c14  ...............<
	defb 007h,0f0h,0ffh,000h,0fah,000h,000h,043h,00fh,000h,0ffh,000h,0ffh,000h,000h,07eh	; 7c24  .......C.......~
	defb 01fh,0c0h,0ffh,000h,0ffh,000h,080h,03eh,03fh,080h,0ffh,000h,000h,000h,000h,000h	; 7c34  .......>?.......
	defb 000h,047h,047h,000h,000h,047h,047h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7c44  .GG..GG.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7c54  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7c64  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,007h,000h,0ffh,000h	; 7c74  ................
	defb 0ffh,000h,0fch,000h,003h,080h,0ffh,000h,0ffh,000h,0f8h,001h,001h,0c4h,0ffh,000h	; 7c84  ................
	defb 0ffh,000h,0f8h,000h,001h,0fch,0e3h,000h,0ffh,000h,0f8h,001h,001h,0fch,0c1h,01ch	; 7c94  ................
	defb 0ffh,000h,0f0h,002h,001h,090h,0c0h,01eh,0ffh,000h,0f8h,003h,003h,0f8h,0e0h,00eh	; 7ca4  ................
	defb 0ffh,000h,0f0h,001h,003h,0f8h,0e0h,002h,0ffh,000h,0c0h,001h,000h,088h,0e1h,00ch	; 7cb4  ................
	defb 0ffh,000h,000h,036h,000h,0f3h,041h,01ch,0fch,000h,000h,0dbh,000h,00bh,001h,08ch	; 7cc4  ...6..A.........
	defb 0f8h,003h,000h,0f9h,000h,0fbh,003h,0d8h,0f0h,007h,000h,0edh,000h,0f7h,003h,0f8h	; 7cd4  ................
	defb 0e0h,00fh,000h,0ddh,000h,0f4h,007h,0f0h,0c0h,01ah,000h,01dh,001h,0f4h,007h,070h	; 7ce4  ...............p
	defb 081h,030h,000h,01ch,003h,000h,08fh,000h,083h,038h,000h,03bh,003h,0f0h,0ffh,000h	; 7cf4  .0.......8.;....
	defb 083h,038h,000h,03bh,007h,0f0h,0ffh,000h,000h,000h,000h,000h,000h,000h,047h,000h	; 7d04  .8.;..........G.
	defb 047h,047h,047h,047h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7d14  GGGG............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7d24  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 7d34  ................
	defb 007h,000h,0ffh,000h,0ffh,000h,0fch,000h,003h,080h,0ffh,000h,0ffh,000h,0f8h,001h	; 7d44  ................
	defb 001h,0c4h,0ffh,000h,0ffh,000h,0f8h,000h,001h,0fch,0ffh,000h,0ffh,000h,0f8h,001h	; 7d54  ................
	defb 001h,0fch,0ffh,000h,0ffh,000h,0f0h,002h,001h,090h,0ffh,000h,0ffh,000h,0f8h,003h	; 7d64  ................
	defb 003h,0f8h,0ffh,000h,0ffh,000h,0f0h,001h,003h,0c8h,0e3h,000h,0ffh,000h,0c0h,001h	; 7d74  ................
	defb 001h,088h,0c1h,01ch,0ffh,000h,080h,016h,000h,0f2h,0c0h,01eh,0feh,000h,000h,06bh	; 7d84  ...............k
	defb 000h,00bh,060h,00eh,0fch,001h,000h,0f9h,000h,0fbh,060h,002h,0f8h,003h,000h,0f5h	; 7d94  ..`.......`.....
	defb 000h,0f7h,021h,08ch,0f0h,007h,000h,0ddh,000h,0f7h,001h,09ch,0e0h,00dh,000h,08dh	; 7da4  ..!.............
	defb 000h,0f5h,001h,0bch,0c0h,018h,000h,01ch,000h,005h,003h,0f8h,0c1h,01ch,000h,01bh	; 7db4  ................
	defb 002h,0f0h,003h,0f8h,081h,03ch,000h,03bh,007h,0f0h,007h,070h,083h,038h,000h,03bh	; 7dc4  .....<.;...p.8.;
	defb 007h,0f0h,08fh,000h,000h,000h,000h,000h,000h,000h,047h,000h,047h,047h,047h,047h	; 7dd4  ..........G.GGGG
	defb 080h,000h,000h,000h,001h,000h,0ffh,000h,000h,03fh,000h,0fdh,000h,054h,0ffh,000h	; 7de4  .........?...T..
	defb 000h,07eh,000h,0eah,000h,082h,0ffh,000h,000h,075h,000h,054h,000h,002h,0ffh,000h	; 7df4  .~.......u.T....
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h,080h,03fh,000h,0ffh,001h,044h,0ffh,000h	; 7e04  .........?...D..
	defb 080h,01fh,000h,0eah,001h,088h,0ffh,000h,0c0h,000h,000h,000h,003h,000h,0ffh,000h	; 7e14  ................
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 7e24  ...r.......z....
	defb 0ffh,000h,000h,052h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 7e34  ...R.......z....
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7e44  ...r.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7e54  ...j.......r....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,052h,0ffh,000h,0ffh,000h	; 7e64  ...z.......R....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7e74  ...z.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7e84  ...j.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7e94  ...j.......r....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7ea4  ...z.......r....
	defb 0ffh,000h,000h,052h,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7eb4  ...R.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7ec4  ...j.......r....
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 7ed4  ...r.......z....
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 7ee4  ...r.......z....
	defb 0ffh,000h,000h,052h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 7ef4  ...R.......z....
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7f04  ...r.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7f14  ...j.......r....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,052h,0ffh,000h,0ffh,000h	; 7f24  ...z.......R....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7f34  ...z.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7f44  ...j.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7f54  ...j.......r....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7f64  ...z.......r....
	defb 0ffh,000h,000h,052h,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7f74  ...R.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7f84  ...j.......r....
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 7f94  ...r.......z....
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 7fa4  ...r.......z....
	defb 0ffh,000h,000h,052h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 7fb4  ...R.......z....
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7fc4  ...r.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7fd4  ...j.......r....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,052h,0ffh,000h,0ffh,000h	; 7fe4  ...z.......R....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 7ff4  ...z.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 8004  ...j.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 8014  ...j.......r....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 8024  ...z.......r....
	defb 0ffh,000h,000h,052h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h	; 8034  ...R.......z....
	defb 0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 8044  ...r.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 8054  ...j.......r....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,052h,0ffh,000h,0ffh,000h	; 8064  ...z.......R....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 8074  ...z.......r....
	defb 0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 8084  ...j.......r....
	defb 0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h	; 8094  ...z.......r....
	defb 007h,007h,007h,000h,000h,007h,000h,000h,000h,007h,000h,000h,000h,007h,000h,000h	; 80a4  ................
	defb 000h,007h,000h,000h,000h,007h,000h,000h,000h,007h,000h,000h,000h,007h,000h,000h	; 80b4  ................
	defb 000h,007h,000h,000h,000h,007h,000h,000h,000h,007h,000h,000h,0ffh,000h,081h,000h	; 80c4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0feh,000h,000h,000h	; 80d4  .......z........
	defb 07fh,000h,0ffh,000h,0feh,000h,000h,0f5h,07fh,000h,0ffh,000h,0feh,000h,000h,000h	; 80e4  ................
	defb 07fh,000h,0ffh,000h,0fch,000h,000h,0ffh,03fh,000h,0ffh,000h,0fch,001h,000h,081h	; 80f4  ........?.......
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,042h,03fh,080h,0ffh,000h,0fch,001h,000h,018h	; 8104  ?......B?.......
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,03ch,03fh,080h,0ffh,000h,0fch,001h,000h,018h	; 8114  ?......<?.......
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,042h,03fh,080h,0ffh,000h,0fch,001h,000h,07eh	; 8124  ?......B?......~
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,042h,03fh,080h,0ffh,000h,0fch,001h,000h,018h	; 8134  ?......B?.......
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,034h,03fh,080h,0ffh,000h,0fch,001h,000h,018h	; 8144  ?......4?.......
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,042h,03fh,080h,0ffh,000h,0fch,001h,000h,07eh	; 8154  ?......B?......~
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,042h,03fh,080h,0ffh,000h,0fch,001h,000h,008h	; 8164  ?......B?.......
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,014h,03fh,080h,0ffh,000h,0fch,001h,000h,008h	; 8174  ?.......?.......
	defb 03fh,080h,0ffh,000h,0fch,001h,000h,042h,03fh,080h,0ffh,000h,0fch,001h,000h,081h	; 8184  ?......B?.......
	defb 03fh,080h,0ffh,000h,0fch,000h,000h,0ffh,03fh,000h,0ffh,000h,0feh,000h,000h,000h	; 8194  ?.......?.......
	defb 07fh,000h,0ffh,000h,0ffh,000h,000h,06ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h	; 81a4  .......j........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,042h,0ffh,000h,0ffh,000h,0ffh,000h,000h,06ah	; 81b4  .......B.......j
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,062h	; 81c4  .......r.......b
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,06ah	; 81d4  .......r.......j
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah	; 81e4  .......r.......z
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,06ah	; 81f4  .......r.......j
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah	; 8204  .......r.......z
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,052h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah	; 8214  .......R.......z
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,06ah	; 8224  .......r.......j
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,06ah	; 8234  .......r.......j
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah	; 8244  .......r.......z
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,052h	; 8254  .......r.......R
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,0ffh,000h,000h,072h	; 8264  .......z.......r
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,06ah	; 8274  .......r.......j
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah	; 8284  .......r.......z
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,052h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah	; 8294  .......R.......z
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,06ah	; 82a4  .......r.......j
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,0ffh,000h,000h,07ah	; 82b4  .......r.......z
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,072h,0ffh,000h,0ffh,000h,000h,007h,000h,000h	; 82c4  .......r........
	defb 000h,007h,000h,000h,000h,007h,000h,000h,000h,007h,000h,000h,000h,007h,000h,000h	; 82d4  ................
	defb 000h,007h,000h,000h,000h,007h,000h,000h,000h,007h,000h,000h,000h,000h,000h,000h	; 82e4  ................
	defb 000h,000h,0ffh,000h,000h,07fh,000h,0ffh,000h,0fah,0ffh,000h,000h,000h,000h,000h	; 82f4  ................
	defb 000h,000h,0ffh,000h,000h,02ah,000h,0aah,000h,082h,0ffh,000h,000h,07dh,000h,055h	; 8304  .....*.......}.U
	defb 000h,050h,0ffh,000h,000h,07fh,000h,0ffh,000h,0eah,0ffh,000h,000h,055h,000h,055h	; 8314  .P...........U.U
	defb 000h,050h,0ffh,000h,000h,07fh,000h,0ffh,000h,0eah,0ffh,000h,000h,07fh,000h,099h	; 8324  .P..............
	defb 000h,0f2h,0ffh,000h,000h,07fh,000h,03ch,000h,0fah,0ffh,000h,000h,07fh,000h,066h	; 8334  .......<.......f
	defb 000h,0f2h,0ffh,000h,000h,07fh,000h,024h,000h,0eah,0ffh,000h,000h,07fh,000h,081h	; 8344  .......$........
	defb 000h,0f2h,0ffh,000h,000h,07fh,000h,0e7h,000h,0fah,0ffh,000h,000h,07fh,000h,0ffh	; 8354  ................
	defb 000h,0f2h,0ffh,000h,000h,07fh,000h,0ffh,000h,0eah,0ffh,000h,046h,046h,006h,000h	; 8364  ............FF..
	defb 046h,046h,006h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8374  FF..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8384  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8394  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,0ffh,000h,0ffh,000h	; 83a4  ................
	defb 0ffh,000h,000h,007h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 83b4  ................
	defb 0ffh,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0ffh,000h,0ffh,000h	; 83c4  ................
	defb 0ffh,000h,0c8h,003h,0ffh,000h,0ffh,000h,0ffh,000h,020h,007h,0ffh,000h,0ffh,000h	; 83d4  .......... .....
	defb 0fch,000h,0c0h,01ch,0ffh,000h,0ffh,000h,0f3h,000h,000h,038h,0ffh,000h,0ffh,000h	; 83e4  ...........8....
	defb 0ceh,000h,001h,0e0h,0ffh,000h,0ffh,000h,038h,001h,003h,0c0h,0ffh,000h,0fch,000h	; 83f4  ........8.......
	defb 0f0h,007h,007h,080h,0ffh,000h,0b3h,000h,0e0h,00eh,003h,068h,0ffh,000h,0cfh,000h	; 8404  ...........h....
	defb 080h,01ch,003h,028h,0ffh,000h,033h,000h,000h,078h,001h,024h,0f0h,000h,00eh,000h	; 8414  ...(..3..x.$....
	defb 000h,0f4h,001h,004h,000h,00fh,000h,081h,000h,0e4h,000h,020h,000h,0ffh,000h,0fbh	; 8424  ........... ....
	defb 000h,0fah,000h,03fh,0ffh,000h,0feh,000h,00fh,000h,0ffh,000h,0ffh,000h,0f1h,000h	; 8434  ...?............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,08fh,000h,000h,000h,000h,000h,0feh,000h,078h,000h	; 8444  ..............x.
	defb 000h,000h,000h,000h,0f9h,000h,0e0h,000h,0ffh,000h,0ffh,000h,0f0h,000h,000h,000h	; 8454  ................
	defb 000h,000h,000h,000h,0e0h,00fh,000h,0ffh,000h,0ffh,000h,07fh,0c0h,007h,000h,0ffh	; 8464  ................
	defb 000h,0ffh,000h,07fh,000h,01eh,000h,000h,000h,006h,000h,0e0h,000h,078h,000h,000h	; 8474  .............x..
	defb 000h,002h,000h,0c0h,001h,0e0h,0ffh,000h,0f0h,002h,00fh,0c0h,007h,080h,07fh,000h	; 8484  ................
	defb 0f8h,002h,01fh,0c0h,01eh,000h,0ffh,000h,0f8h,002h,01eh,0c0h,03dh,000h,07fh,000h	; 8494  ............=...
	defb 0f8h,002h,01fh,0c0h,0feh,000h,0ffh,000h,0f0h,006h,003h,0c0h,0fdh,000h,0ffh,000h	; 84a4  ................
	defb 0f0h,006h,001h,0c0h,0ffh,000h,0ffh,000h,0f0h,005h,001h,080h,0ffh,000h,0fdh,000h	; 84b4  ................
	defb 0f0h,005h,001h,080h,0ffh,000h,0feh,000h,0a0h,00dh,003h,080h,0ffh,000h,0ffh,000h	; 84c4  ................
	defb 0a0h,00dh,02fh,080h,0ffh,000h,0feh,000h,020h,00dh,007h,080h,0ffh,000h,0ffh,000h	; 84d4  ../..... .......
	defb 0e0h,00dh,007h,080h,000h,000h,000h,000h,000h,00dh,000h,080h,000h,0ffh,000h,0ffh	; 84e4  ................
	defb 000h,0fdh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 84f4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8504  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8514  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8524  ................
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0bfh,000h,0ffh	; 8534  ................
	defb 000h,000h,000h,001h,000h,0b8h,000h,000h,000h,000h,000h,000h,000h,0dch,000h,000h	; 8544  ................
	defb 0ffh,000h,0feh,000h,000h,06ch,0ffh,000h,07fh,000h,0ffh,000h,000h,036h,06ah,000h	; 8554  .....l.......6j.
	defb 0bfh,000h,0ffh,000h,080h,036h,077h,000h,07fh,000h,0ffh,000h,080h,01bh,03ah,000h	; 8564  .....6w.......:.
	defb 0ffh,000h,0f7h,000h,0c0h,01bh,03fh,000h,0ffh,000h,0eah,000h,0c0h,00dh,01fh,080h	; 8574  ......?.........
	defb 0ffh,000h,0d5h,000h,0c0h,00dh,01fh,080h,0ffh,000h,0ebh,000h,080h,016h,00fh,0c0h	; 8584  ................
	defb 0ffh,000h,0dfh,000h,080h,006h,00fh,0c0h,0ffh,000h,0bfh,000h,080h,02bh,007h,060h	; 8594  .............+.`
	defb 0ffh,000h,0ffh,000h,000h,003h,003h,060h,0ffh,000h,0ffh,000h,000h,051h,000h,0b0h	; 85a4  .......`.....Q..
	defb 000h,000h,000h,000h,000h,001h,000h,0b8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0dfh	; 85b4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 85c4  ................
	defb 003h,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 85d4  ................
	defb 0fch,000h,03fh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,03fh,000h,0ffh,000h	; 85e4  ..?.........?...
	defb 000h,0ffh,000h,0ffh,01fh,0c0h,0ffh,000h,000h,0ffh,000h,0ffh,01fh,080h,0ffh,000h	; 85f4  ................
	defb 000h,000h,000h,003h,00fh,0e0h,0ffh,000h,000h,000h,000h,000h,007h,0f0h,0ffh,000h	; 8604  ................
	defb 0ffh,000h,0f8h,000h,003h,078h,0ffh,000h,0dfh,000h,0feh,000h,001h,03ch,0ffh,000h	; 8614  .....x.......<..
	defb 0ffh,000h,0ffh,000h,000h,01eh,0ffh,000h,0ffh,000h,0ffh,000h,080h,00fh,07fh,000h	; 8624  ................
	defb 07fh,000h,0ffh,000h,080h,007h,07fh,000h,0ffh,000h,0ffh,000h,0c0h,007h,03fh,080h	; 8634  ..............?.
	defb 0ffh,000h,0feh,000h,0c0h,003h,03fh,080h,0ffh,000h,0ffh,000h,060h,003h,01fh,0c0h	; 8644  ......?.....`...
	defb 0ffh,000h,0feh,000h,0e0h,001h,01fh,0c0h,0ffh,000h,0f5h,000h,060h,001h,00fh,0e0h	; 8654  ............`...
	defb 0ffh,000h,0ffh,000h,0c0h,001h,00fh,0e0h,000h,000h,000h,000h,000h,001h,007h,0d0h	; 8664  ................
	defb 000h,000h,000h,000h,000h,003h,007h,0b0h,000h,0ffh,000h,0ffh,000h,0feh,003h,0a8h	; 8674  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8684  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8694  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,07fh,000h,0feh,000h,07fh,000h	; 86a4  ................
	defb 0e0h,00fh,03fh,080h,0feh,000h,03fh,000h,0c0h,007h,03fh,080h,0feh,000h,03fh,000h	; 86b4  ..?...?...?...?.
	defb 000h,01eh,03fh,000h,0feh,000h,03fh,000h,000h,078h,07fh,000h,0feh,000h,03fh,000h	; 86c4  ..?...?..x....?.
	defb 001h,0e0h,0ffh,000h,0fch,000h,03fh,000h,007h,080h,0ffh,000h,0fch,000h,03fh,000h	; 86d4  ......?.......?.
	defb 01fh,000h,0ffh,000h,0fch,000h,01fh,000h,03fh,000h,0ffh,000h,0f8h,000h,01fh,000h	; 86e4  ........?.......
	defb 0ffh,000h,0ffh,000h,0f0h,004h,01fh,000h,0ffh,000h,0ffh,000h,0f0h,000h,01fh,000h	; 86f4  ................
	defb 0ffh,000h,0ffh,000h,0f0h,004h,01fh,000h,0ffh,000h,0ffh,000h,0f8h,000h,01fh,000h	; 8704  ................
	defb 0ffh,000h,0ffh,000h,0fch,000h,01fh,000h,0ffh,000h,0ffh,000h,0f8h,000h,01fh,000h	; 8714  ................
	defb 0ffh,000h,0ffh,000h,0fch,000h,01fh,000h,0ffh,000h,0ffh,000h,0e0h,000h,01fh,000h	; 8724  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0fdh,000h,0ffh	; 8734  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8744  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8754  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8764  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8774  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8784  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8794  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 87a4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 87b4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h	; 87c4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,080h,007h,0ffh,000h,0ffh,000h,0f8h,000h,000h,078h	; 87d4  ...............x
	defb 0ffh,000h,0ffh,000h,0c0h,007h,000h,081h,0ffh,000h,0fch,000h,000h,038h,000h,00ah	; 87e4  .............8..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0dfh	; 87f4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8804  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8814  ................
	defb 0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8824  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h	; 8834  ................
	defb 0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h	; 8844  ................
	defb 0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h	; 8854  ................
	defb 0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h	; 8864  ................
	defb 0feh,000h,01dh,000h,0ffh,000h,0ffh,000h,0e0h,001h,00dh,0e0h,0ffh,000h,0ffh,000h	; 8874  ................
	defb 000h,01fh,001h,050h,0ffh,000h,0ffh,000h,000h,0e2h,000h,0fch,0ffh,000h,0ffh,000h	; 8884  ...P............
	defb 000h,017h,000h,0d5h,07fh,000h,0dfh,000h,000h,02dh,000h,0a8h,000h,000h,00fh,020h	; 8894  .........-..... 
	defb 000h,057h,000h,041h,000h,0ffh,00fh,0e0h,000h,080h,000h,03ah,000h,0ffh,007h,0d0h	; 88a4  .W.A.......:....
	defb 000h,07fh,000h,0f9h,000h,0ffh,007h,0b0h,000h,0ffh,000h,0ffh,000h,0feh,003h,0a8h	; 88b4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 88c4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 88d4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 88e4  ................
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0ffh,000h,0fch,000h,003h,0e8h,0ffh,000h	; 88f4  ................
	defb 0ffh,000h,0f8h,003h,000h,0c0h,07fh,000h,0ffh,000h,0f8h,002h,000h,0bfh,07fh,000h	; 8904  ................
	defb 0ffh,000h,0f8h,001h,000h,0c2h,0ffh,000h,0ffh,000h,0f0h,002h,001h,010h,0ffh,000h	; 8914  ................
	defb 0ffh,000h,0f8h,002h,003h,0f8h,0ffh,000h,0ffh,000h,0f0h,001h,003h,0c0h,0ffh,000h	; 8924  ................
	defb 0ffh,000h,0c0h,001h,001h,088h,0ffh,000h,0ffh,000h,000h,02ah,000h,0f2h,0ffh,000h	; 8934  ...........*....
	defb 0fch,000h,000h,0d5h,000h,00ah,0ffh,000h,0f8h,003h,000h,0f5h,000h,0fah,0ffh,000h	; 8944  ................
	defb 0f0h,007h,000h,0eah,000h,0f4h,0ffh,000h,0e0h,00fh,000h,0dah,000h,0f4h,0efh,000h	; 8954  ................
	defb 0c0h,01ah,000h,01ah,000h,0f5h,003h,010h,081h,030h,000h,01bh,000h,02bh,001h,0bch	; 8964  .........0...+..
	defb 083h,038h,000h,03bh,000h,0d9h,003h,078h,083h,038h,000h,03bh,006h,0f0h,007h,070h	; 8974  .8.;...x.8.;...p
	defb 000h,000h,000h,000h,000h,000h,047h,000h,047h,047h,047h,000h,0ffh,000h,0ffh,000h	; 8984  ......G.GGG.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8994  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0dfh,000h,0ffh,000h,0ffh,000h	; 89a4  ................
	defb 0ffh,000h,08fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,007h,070h,0ffh,000h,0ffh,000h	; 89b4  ... .......p....
	defb 007h,000h,003h,078h,0ffh,000h,0fch,000h,003h,0e8h,083h,038h,0ffh,000h,0f8h,003h	; 89c4  ...x.......8....
	defb 000h,0c0h,083h,000h,0ffh,000h,0f8h,002h,000h,0bfh,087h,030h,0ffh,000h,0f8h,001h	; 89d4  ...........0....
	defb 000h,0c2h,087h,030h,0ffh,000h,0f0h,002h,001h,010h,007h,070h,0ffh,000h,0f8h,002h	; 89e4  ...0.......p....
	defb 003h,0f8h,007h,070h,0ffh,000h,0f0h,001h,002h,0f8h,007h,030h,0ffh,000h,0c0h,001h	; 89f4  ...p.......0....
	defb 000h,089h,007h,0f0h,0ffh,000h,000h,02ah,000h,0f2h,00fh,0e0h,0fch,000h,000h,0d5h	; 8a04  .......*........
	defb 000h,00ah,01fh,0c0h,0f8h,003h,000h,0f5h,000h,0fah,03fh,080h,0f0h,007h,000h,0eah	; 8a14  ..........?.....
	defb 000h,0f5h,07fh,000h,0e0h,00fh,000h,0dah,000h,0f4h,0ffh,000h,0c0h,01ah,000h,01ah	; 8a24  ................
	defb 001h,0f4h,0ffh,000h,081h,030h,000h,01bh,003h,028h,0ffh,000h,083h,038h,000h,03bh	; 8a34  .....0...(...8.;
	defb 003h,0d8h,0ffh,000h,083h,038h,000h,03bh,007h,0f0h,0ffh,000h,000h,000h,000h,000h	; 8a44  .....8.;........
	defb 000h,000h,047h,000h,047h,047h,047h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a54  ..G.GGG.........
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0feh,000h,040h,000h,000h,000h,000h,000h,002h	; 8a64  .........@......
	defb 000h,05eh,000h,01eh,000h,01eh,000h,01ah,000h,05ch,000h,03ch,000h,03ch,000h,03ah	; 8a74  .^.......\.<.<.:
	defb 000h,058h,000h,078h,000h,078h,000h,07ah,000h,050h,000h,0f0h,000h,0f0h,000h,0f2h	; 8a84  .X.x.x.z.P......
	defb 000h,041h,000h,0e1h,000h,0e1h,000h,0e2h,000h,041h,000h,0e1h,000h,0e1h,000h,0e2h	; 8a94  .A.......A......
	defb 000h,050h,000h,0f0h,000h,0f0h,000h,0f2h,000h,058h,000h,078h,000h,078h,000h,07ah	; 8aa4  .P.......X.x.x.z
	defb 000h,05ch,000h,03ch,000h,03ch,000h,03ah,000h,05eh,000h,01eh,000h,01eh,000h,01ah	; 8ab4  .\.<.<.:.^......
	defb 000h,040h,000h,000h,000h,000h,000h,002h,000h,07fh,000h,0ffh,000h,0ffh,000h,0feh	; 8ac4  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,046h,046h,046h,046h,046h,046h,046h,046h	; 8ad4  ........FFFFFFFF
	defb 0c0h,000h,000h,000h,000h,000h,003h,000h,080h,03fh,000h,0ffh,000h,0fah,001h,088h	; 8ae4  .........?......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,000h,0ffh,000h,0ffh,000h,042h	; 8af4  ...............B
	defb 000h,07fh,000h,0ffh,000h,0feh,000h,0a2h,000h,07fh,000h,0ffh,000h,0ffh,000h,042h	; 8b04  ...............B
	defb 000h,07fh,000h,0ffh,000h,0feh,000h,0a2h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b14  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h,000h,07fh,000h,0ffh,000h,0ffh,000h,042h	; 8b24  ...............B
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h,000h,07fh,000h,0ffh,000h,0ffh,000h,042h	; 8b34  ...............B
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h,000h,07fh,000h,0ffh,000h,0ffh,000h,0c2h	; 8b44  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b54  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0c2h,000h,07ch,000h,03fh,000h,0f1h,000h,0a2h	; 8b64  .........|.?....
	defb 000h,07ch,000h,007h,000h,081h,000h,042h,000h,07ch,000h,0e0h,000h,019h,000h,0a2h	; 8b74  .|.....B.|......
	defb 000h,07ch,000h,0fch,000h,0f9h,000h,042h,000h,07ch,000h,0ffh,000h,0f9h,000h,0a2h	; 8b84  .|.....B.|......
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0c2h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b94  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h,000h,07ch,000h,000h,000h,001h,000h,042h	; 8ba4  .........|.....B
	defb 000h,07ch,000h,0ffh,000h,0ffh,000h,0a2h,000h,07ch,000h,001h,000h,0ffh,000h,0c2h	; 8bb4  .|.......|......
	defb 000h,07ch,000h,0ffh,000h,0ffh,000h,0a2h,000h,07ch,000h,000h,000h,001h,000h,042h	; 8bc4  .|.......|.....B
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h,000h,000h,000h,000h,000h,000h,000h,000h	; 8bd4  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0c2h,000h,07ch,000h,000h,000h,001h,000h,0a2h	; 8be4  .........|......
	defb 000h,07fh,000h,0fch,000h,0ffh,000h,042h,000h,07fh,000h,0fch,000h,0ffh,000h,0a2h	; 8bf4  .......B........
	defb 000h,07fh,000h,0fch,000h,0ffh,000h,0c2h,000h,07fh,000h,0fch,000h,0ffh,000h,0a2h	; 8c04  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,042h,000h,000h,000h,000h,000h,000h,000h,000h	; 8c14  .......B........
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h,000h,07ch,000h,000h,000h,001h,000h,042h	; 8c24  .........|.....B
	defb 000h,07ch,000h,0ffh,000h,0f9h,000h,0a2h,000h,07ch,000h,0ffh,000h,0f9h,000h,0c2h	; 8c34  .|.......|......
	defb 000h,07ch,000h,000h,000h,001h,000h,0a2h,000h,07ch,000h,0ffh,000h,0f9h,000h,042h	; 8c44  .|.......|.....B
	defb 000h,07ch,000h,0ffh,000h,0f9h,000h,0a2h,000h,07fh,000h,0ffh,000h,0ffh,000h,0c2h	; 8c54  .|..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h	; 8c64  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0c2h,000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h	; 8c74  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,042h,000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h	; 8c84  .......B........
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,042h,000h,07fh,000h,0ffh,000h,0ffh,000h,0a2h	; 8c94  .......B........
	defb 047h,047h,007h,007h,042h,042h,001h,001h,047h,047h,007h,007h,042h,042h,001h,001h	; 8ca4  GG..BB..GG..BB..
	defb 047h,047h,007h,007h,042h,042h,001h,001h,047h,047h,007h,007h,0ffh,000h,0ffh,000h	; 8cb4  GG..BB..GG......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8cc4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8cd4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8ce4  ................
	defb 0ffh,000h,0ffh,000h,0c1h,000h,0e1h,000h,0c1h,000h,0c1h,000h,080h,01ch,0c0h,01ah	; 8cf4  ................
	defb 080h,01eh,080h,01ch,000h,03ah,000h,03dh,000h,03ch,000h,03eh,000h,05eh,000h,05eh	; 8d04  .....:.=.<.>.^.^
	defb 000h,056h,000h,05eh,000h,07dh,000h,07dh,000h,07dh,000h,07dh,000h,05eh,000h,05eh	; 8d14  .V.^.}.}.}.}.^.^
	defb 000h,05ah,000h,05ah,000h,07bh,000h,07dh,000h,07dh,000h,07dh,000h,05eh,000h,05eh	; 8d24  .Z.Z.{.}.}.}.^.^
	defb 000h,058h,000h,05eh,000h,07dh,000h,07ch,000h,07dh,000h,07dh,000h,05eh,000h,05ah	; 8d34  .X.^.}.|.}.}.^.Z
	defb 000h,05eh,000h,05eh,000h,07dh,000h,07dh,000h,07dh,000h,07dh,000h,05eh,000h,05eh	; 8d44  .^.^.}.}.}.}.^.^
	defb 000h,05eh,000h,05ch,000h,07fh,000h,077h,000h,07dh,000h,07dh,000h,05eh,000h,05eh	; 8d54  .^.\...w.}.}.^.^
	defb 000h,05eh,000h,05eh,000h,07dh,000h,07dh,000h,07ch,000h,075h,000h,000h,000h,000h	; 8d64  .^.^.}.}.|.u....
	defb 000h,000h,000h,000h,000h,07dh,000h,0c7h,000h,0dfh,000h,077h,000h,0aah,000h,0aah	; 8d74  .....}.....w....
	defb 000h,08ah,000h,0aah,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,040h	; 8d84  ...............@
	defb 000h,012h,000h,00ah,000h,07fh,000h,07dh,000h,075h,000h,07dh,000h,05ah,000h,05eh	; 8d94  .......}.u.}.Z.^
	defb 000h,05ch,000h,056h,000h,07dh,000h,07ch,000h,07dh,000h,07dh,000h,05ah,000h,05eh	; 8da4  .\.V.}.|.}.}.Z.^
	defb 000h,05eh,000h,05ah,000h,075h,000h,07dh,000h,07dh,000h,07dh,000h,000h,000h,000h	; 8db4  .^.Z.u.}.}.}....
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,0ffh,000h,0ffh,000h	; 8dc4  FFFFFFFFFFFF....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8dd4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 8de4  ................
	defb 00fh,000h,0ffh,000h,0ffh,000h,0fch,000h,007h,000h,0ffh,000h,0ffh,000h,0f8h,000h	; 8df4  ................
	defb 007h,0d0h,0ffh,000h,0ffh,000h,0f8h,001h,00fh,0a0h,0ffh,000h,0ffh,000h,0f8h,001h	; 8e04  ................
	defb 007h,0f0h,0ffh,000h,0ffh,000h,0fch,001h,007h,0d0h,0feh,000h,0ffh,000h,0f8h,000h	; 8e14  ................
	defb 00fh,0e0h,0f8h,000h,0ffh,000h,0e0h,007h,003h,010h,0f4h,000h,0ffh,000h,080h,01fh	; 8e24  ................
	defb 000h,0fch,070h,001h,018h,000h,000h,07ah,000h,005h,000h,083h,000h,007h,000h,025h	; 8e34  ..p....z.......%
	defb 000h,0fbh,000h,066h,000h,006h,000h,08bh,000h,0bch,000h,05bh,000h,0a5h,000h,097h	; 8e44  ...f.......[....
	defb 000h,045h,000h,02bh,000h,0a2h,000h,014h,000h,0fah,000h,083h,000h,044h,000h,002h	; 8e54  .E.+.........D..
	defb 000h,091h,000h,0b3h,000h,00ah,000h,093h,000h,0f9h,000h,005h,000h,06ch,000h,059h	; 8e64  .............l.Y
	defb 000h,0bah,000h,074h,000h,02eh,000h,0ddh,000h,0cbh,000h,075h,000h,0deh,000h,00eh	; 8e74  ...t.......u....
	defb 000h,0f1h,000h,075h,000h,01eh,000h,0e2h,000h,007h,000h,076h,000h,09dh,000h,0f7h	; 8e84  ...u.......v....
	defb 000h,076h,000h,0b7h,000h,0efh,000h,0d7h,000h,026h,000h,0eeh,000h,0f7h,000h,01bh	; 8e94  .v.......&......
	defb 000h,051h,000h,0eeh,000h,0d8h,000h,01bh,000h,06eh,000h,00dh,000h,0deh,000h,098h	; 8ea4  .Q.......n......
	defb 000h,067h,000h,01dh,000h,06dh,000h,035h,000h,0b8h,000h,01dh,000h,061h,000h,0b3h	; 8eb4  .g...m.5.....a..
	defb 000h,0d3h,000h,020h,000h,06dh,000h,03dh,000h,0d7h,000h,07ah,000h,000h,000h,000h	; 8ec4  ... .m.=...z....
	defb 000h,047h,047h,000h,047h,047h,047h,047h,047h,047h,047h,047h,0ffh,000h,0ffh,000h	; 8ed4  .GG.GGGGGGGG....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,007h,000h,0ffh,000h	; 8ee4  ................
	defb 0ffh,000h,0ffh,000h,00eh,000h,07fh,000h,0ffh,000h,0ffh,000h,004h,0c1h,03fh,080h	; 8ef4  ..............?.
	defb 0ffh,000h,0ffh,000h,00ch,0e1h,01fh,0c0h,0ffh,000h,0ffh,000h,00ch,000h,01eh,0c0h	; 8f04  ................
	defb 007h,000h,0ffh,000h,00ch,020h,008h,001h,001h,0f8h,0ffh,000h,008h,0e2h,000h,007h	; 8f14  ..... ..........
	defb 000h,0feh,0ffh,000h,008h,0e3h,000h,037h,001h,09ch,0e3h,000h,000h,007h,000h,04dh	; 8f24  .......7.......M
	defb 000h,06eh,0c1h,01ch,000h,0d7h,000h,06ah,001h,090h,0c0h,01eh,000h,03bh,000h,05bh	; 8f34  .n.....j.....;.[
	defb 003h,0f8h,0e0h,00eh,000h,05eh,000h,02dh,003h,0f8h,0e0h,006h,000h,054h,000h,0c1h	; 8f44  .....^.-.....T..
	defb 000h,088h,0e1h,00ch,000h,0c1h,000h,01eh,000h,0f3h,041h,01ch,000h,0d4h,000h,0ceh	; 8f54  ..........A.....
	defb 000h,006h,001h,08ch,000h,0cbh,000h,0eeh,000h,0f5h,003h,0d8h,000h,0d7h,000h,0eeh	; 8f64  ................
	defb 000h,0f5h,003h,0f8h,000h,08fh,000h,0deh,000h,0ech,007h,0f0h,000h,09ah,000h,01fh	; 8f74  ................
	defb 001h,01ch,007h,070h,000h,031h,000h,01fh,003h,0f8h,08fh,000h,000h,0bah,000h,03fh	; 8f84  ...p.1.........?
	defb 003h,0f0h,0ffh,000h,000h,03bh,000h,03fh,007h,0f0h,0ffh,000h,000h,000h,000h,000h	; 8f94  .....;.?........
	defb 047h,047h,047h,000h,047h,047h,047h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8fa4  GGG.GGG.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h	; 8fb4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f4h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,001h	; 8fc4  ................
	defb 018h,000h,0feh,000h,007h,000h,080h,003h,000h,007h,07ch,000h,003h,000h,000h,076h	; 8fd4  ..........|....v
	defb 000h,007h,008h,080h,000h,000h,000h,05bh,000h,0a5h,000h,0a0h,000h,041h,000h,02bh	; 8fe4  .......[.....A.+
	defb 000h,0a2h,000h,030h,000h,0fah,000h,083h,000h,044h,000h,002h,000h,091h,000h,0b3h	; 8ff4  ...0.....D......
	defb 000h,00ah,000h,093h,000h,0f9h,000h,005h,000h,06ch,000h,051h,000h,0cah,000h,074h	; 9004  .........l.Q...t
	defb 000h,02eh,000h,0c5h,000h,089h,000h,075h,000h,0deh,000h,02ah,000h,0f6h,000h,075h	; 9014  .......u...*...u
	defb 000h,01eh,000h,0fdh,000h,00bh,000h,076h,000h,09dh,000h,0feh,000h,057h,000h,0b6h	; 9024  .......v.....W..
	defb 000h,0efh,000h,0dfh,000h,05dh,000h,0eeh,000h,0f7h,000h,01bh,000h,0ddh,000h,0eeh	; 9034  .....]..........
	defb 000h,0d8h,000h,01ah,000h,0dch,000h,00dh,000h,0deh,000h,091h,000h,0bbh,000h,01dh	; 9044  ................
	defb 000h,06dh,000h,03fh,000h,0b8h,000h,01dh,000h,061h,000h,03fh,000h,073h,000h,020h	; 9054  .m.?.....a.?.s. 
	defb 000h,06dh,000h,03fh,000h,077h,000h,07ah,000h,000h,000h,000h,047h,047h,047h,047h	; 9064  .m.?.w.z....GGGG
	defb 047h,047h,047h,047h,0dfh,000h,0ffh,000h,0ffh,000h,0ffh,000h,02fh,000h,0ffh,000h	; 9074  GGGG......../...
	defb 0ffh,000h,0ffh,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,00eh,000h,00fh,000h	; 9084  ................
	defb 0ffh,000h,0ffh,000h,004h,0c0h,007h,0f0h,0ffh,000h,0ffh,000h,00ch,0e1h,003h,0c8h	; 9094  ................
	defb 0f8h,000h,03eh,000h,008h,043h,000h,030h,0e0h,000h,018h,000h,000h,0e2h,000h,008h	; 90a4  ..>..C.0........
	defb 040h,000h,000h,007h,000h,0e9h,000h,0f2h,000h,000h,000h,00fh,000h,0e3h,000h,0fbh	; 90b4  @...............
	defb 000h,002h,000h,052h,000h,009h,000h,0fah,000h,000h,000h,09dh,000h,0d2h,000h,091h	; 90c4  ...R............
	defb 000h,057h,000h,0d2h,000h,03bh,000h,0fah,000h,08fh,000h,0dfh,000h,055h,000h,0fbh	; 90d4  .W...;.......U..
	defb 000h,006h,000h,05fh,000h,041h,000h,089h,000h,003h,000h,08ch,000h,08eh,000h,0f2h	; 90e4  ..._.A..........
	defb 000h,028h,000h,056h,000h,03eh,000h,006h,000h,0d7h,000h,089h,000h,07bh,000h,06dh	; 90f4  .(.V.>.......{.m
	defb 000h,0dah,000h,0a4h,000h,0f9h,000h,06dh,000h,0bch,000h,076h,000h,0e3h,000h,09dh	; 9104  .......m...v....
	defb 000h,0bfh,000h,0f6h,000h,0cfh,000h,0dbh,000h,0bfh,000h,0f6h,000h,0efh,000h,0dbh	; 9114  ................
	defb 000h,01eh,000h,0ebh,000h,0f7h,000h,0b3h,000h,087h,000h,0d3h,000h,07bh,000h,0b3h	; 9124  .............{..
	defb 000h,05fh,000h,0dah,000h,000h,000h,000h,047h,047h,047h,047h,047h,047h,047h,047h	; 9134  ._......GGGGGGGG
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9144  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9154  ................
	defb 0ffh,000h,0f0h,000h,03fh,000h,0ffh,000h,0ffh,000h,0e0h,00fh,010h,0c0h,07eh,000h	; 9164  ....?.........~.
	defb 0ffh,000h,0c0h,01dh,000h,080h,018h,000h,0ffh,000h,0c0h,01ah,000h,040h,000h,007h	; 9174  .............@..
	defb 0ffh,000h,080h,027h,000h,0c5h,000h,08fh,0ffh,000h,000h,054h,000h,095h,000h,0d2h	; 9184  ...'.......T....
	defb 0ffh,000h,000h,05fh,000h,0deh,000h,0ddh,0ffh,000h,080h,00fh,000h,0c6h,000h,012h	; 9194  ..._............
	defb 0ffh,000h,080h,00ch,000h,05ah,000h,09fh,0feh,000h,000h,077h,000h,0bdh,000h,0dfh	; 91a4  .....Z.....w....
	defb 0fch,001h,000h,0b8h,000h,03dh,000h,0cch,0f8h,003h,000h,0feh,000h,07dh,000h,0d6h	; 91b4  .....=.......}..
	defb 0f0h,007h,000h,0dfh,000h,077h,000h,0c9h,0f0h,007h,000h,0afh,000h,077h,000h,0a4h	; 91c4  .....w.......w..
	defb 0e0h,00fh,000h,09fh,000h,071h,000h,0b6h,0e0h,00dh,000h,01fh,000h,06ch,000h,076h	; 91d4  .....q.......l.v
	defb 0c0h,01eh,000h,02fh,000h,06fh,000h,0f6h,0c0h,01eh,000h,01fh,000h,061h,000h,06bh	; 91e4  .../.o.......a.k
	defb 0c0h,01eh,000h,01fh,000h,04bh,000h,0d3h,0c0h,01ch,000h,02fh,000h,047h,000h,0dah	; 91f4  .....K...../.G..
	defb 000h,000h,000h,000h,000h,047h,047h,047h,047h,047h,047h,047h	; 9204  .....GGGGGGG

; ----------------------------------------------------------------------
; DATOS fila_del_fondo_del_mapa: Los edificios
;   0x9210..0x9390  (384 bytes)
DATA_fila_del_fondo_del_mapa:
	defb 017h,017h,017h,021h,028h,022h,029h,022h,02ah,025h,017h,017h,033h,017h,02dh,02eh	; 9210  ...!(")"*%..3.-.
	defb 02fh,02bh,02ch,021h,022h,022h,022h,022h,022h,025h,017h,017h,017h,017h,017h,017h	; 9220  /+,!"""""%......
	defb 017h,02bh,02ch,017h,017h,017h,017h,017h,02dh,02eh,02fh,030h,02dh,02eh,02fh,030h	; 9230  .+,.....-./0-./0
	defb 032h,017h,018h,019h,01ah,017h,021h,022h,025h,017h,017h,017h,02bh,02ch,017h,017h	; 9240  2.....!"%...+,..
	defb 017h,02dh,02eh,02fh,020h,023h,024h,02ch,017h,020h,023h,024h,017h,017h,017h,02dh	; 9250  .-./ #$,. #$...-
	defb 02eh,02fh,033h,017h,018h,019h,01ah,02bh,02ch,021h,022h,022h,025h,017h,017h,017h	; 9260  ./3....+,!""%...
	defb 017h,017h,017h,021h,028h,022h,02ah,025h,02ch,017h,017h,02dh,02eh,02fh,017h,017h	; 9270  ...!("*%,..-./..
	defb 02bh,02ch,02dh,02eh,02fh,017h,017h,020h,023h,023h,024h,033h,017h,020h,023h,024h	; 9280  +,-./.. ##$3. #$
	defb 017h,017h,017h,020h,023h,023h,023h,023h,023h,024h,017h,035h,017h,032h,017h,030h	; 9290  ... #####$.5.2.0
	defb 020h,023h,023h,021h,028h,022h,02ah,022h,029h,025h,02ch,017h,017h,035h,018h,019h	; 92a0   ##!("*")%,..5..
	defb 01ah,017h,017h,017h,033h,017h,017h,035h,032h,030h,017h,031h,035h,030h,032h,031h	; 92b0  ....3..520.15021
	defb 030h,01bh,01ch,01dh,01eh,01fh,020h,023h,024h,017h,017h,035h,017h,017h,017h,033h	; 92c0  0..... #$..5...3
	defb 017h,032h,030h,032h,021h,02ah,025h,019h,01ah,021h,029h,025h,017h,017h,017h,017h	; 92d0  .202!*%..!)%....
	defb 030h,017h,017h,01bh,01ch,01dh,020h,023h,023h,021h,02ah,029h,025h,017h,035h,017h	; 92e0  0..... ##!*)%.5.
	defb 017h,033h,017h,020h,023h,023h,023h,024h,018h,019h,01ah,017h,030h,032h,017h,018h	; 92f0  .3. ###$....02..
	defb 019h,01ah,017h,030h,017h,035h,017h,021h,02ah,029h,025h,017h,02bh,021h,02ah,025h	; 9300  ...0.5.!*)%.+!*%
	defb 027h,026h,027h,021h,028h,022h,028h,022h,029h,025h,034h,036h,026h,030h,035h,031h	; 9310  '&'!("(")%46&051
	defb 021h,029h,022h,020h,023h,023h,023h,023h,023h,024h,026h,027h,034h,036h,01ch,01dh	; 9320  !)" #####$&'46..
	defb 01eh,01fh,027h,027h,026h,027h,034h,020h,023h,023h,023h,023h,023h,023h,023h,023h	; 9330  ..''&'4 ########
	defb 023h,023h,023h,023h,023h,023h,021h,028h,025h,027h,034h,036h,026h,027h,027h,026h	; 9340  ######!(%'46&''&
	defb 027h,030h,031h,030h,020h,023h,023h,023h,023h,023h,023h,024h,027h,027h,026h,027h	; 9350  '010 ######$''&'
	defb 031h,034h,020h,023h,023h,023h,021h,022h,022h,020h,023h,023h,024h,034h,036h,026h	; 9360  14 ###!"" ##$46&
	defb 027h,026h,027h,021h,022h,022h,022h,025h,01ch,01dh,01eh,01fh,031h,030h,020h,023h	; 9370  '&'!"""%....10 #
	defb 023h,023h,024h,031h,034h,036h,026h,020h,023h,023h,024h,026h,027h,021h,022h,025h	; 9380  ##$146& ##$&'!"%

; ----------------------------------------------------------------------
; DATOS mapa_del_recorrido: Que bloque va en cada sitio; con el bit 7, del
;   reves
;   0x9390..0x9484  (244 bytes)
DATA_mapa_del_recorrido:
	defb 013h,013h,013h,009h,00ah,007h,008h,009h,00ah,005h,006h,009h,012h,000h,00dh,00eh	; 9390  ................
	defb 00fh,010h,011h,005h,006h,003h,004h,007h,008h,009h,012h,013h,013h,013h,013h,013h	; 93a0  ................
	defb 013h,013h,009h,012h,013h,013h,013h,013h,009h,012h,013h,013h,013h,013h,013h,013h	; 93b0  ................
	defb 013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,016h,016h,013h,013h,013h,013h	; 93c0  ................
	defb 013h,013h,013h,013h,013h,013h,013h,009h,012h,013h,013h,013h,013h,009h,012h,013h	; 93d0  ................
	defb 013h,013h,016h,016h,016h,013h,013h,013h,009h,012h,013h,013h,013h,013h,013h,013h	; 93e0  ................
	defb 00bh,00ah,009h,00ah,009h,012h,013h,013h,013h,013h,003h,004h,007h,008h,003h,00dh	; 93f0  ................
	defb 00eh,00fh,010h,011h,013h,013h,013h,013h,013h,013h,013h,00bh,012h,007h,008h,005h	; 9400  ................
	defb 006h,009h,012h,013h,013h,013h,013h,009h,00ah,005h,006h,009h,00ah,007h,008h,009h	; 9410  ................
	defb 00ah,016h,016h,016h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h	; 9420  ................
	defb 013h,013h,013h,003h,002h,000h,00dh,00eh,00fh,010h,011h,009h,00ah,001h,002h,007h	; 9430  ................
	defb 008h,003h,004h,005h,006h,009h,00ah,009h,012h,013h,013h,013h,016h,016h,013h,013h	; 9440  ................
	defb 013h,013h,013h,013h,013h,013h,009h,012h,009h,00ah,009h,00ch,007h,008h,000h,00dh	; 9450  ................
	defb 00eh,00fh,010h,011h,009h,00ah,009h,012h,013h,013h,013h,013h,013h,013h,013h,016h	; 9460  ................
	defb 016h,016h,013h,013h,00bh,012h,005h,006h,003h,00dh,00eh,00fh,010h,011h,003h,002h	; 9470  ................
	defb 007h,008h,001h,004h	; 9480

; ----------------------------------------------------------------------
; DATOS carteles_que_cambian: Carteles que cambian
;   0x9484..0x9490  (12 bytes)
DATA_carteles_que_cambian:
	defb 014h,015h,007h,008h,013h,013h,013h,013h,013h,013h,013h,013h	; 9484  ............

; ----------------------------------------------------------------------
; DATOS publico_del_recorrido: Doscientos uno: columna y gesto
;   0x9490..0x994c  (1212 bytes)
DATA_publico_del_recorrido:
	defb 00ch,000h,009h,000h,01dh,000h,010h,000h,008h,000h,019h,000h,014h,000h,009h,000h	; 9490  ................
	defb 01ah,000h,018h,000h,005h,000h,017h,000h,01ch,000h,009h,000h,01dh,000h,020h,000h	; 94a0  .............. .
	defb 009h,000h,01bh,000h,024h,000h,009h,000h,01ch,000h,028h,000h,008h,000h,019h,000h	; 94b0  ....$.....(.....
	defb 02ch,000h,009h,000h,01ah,000h,030h,000h,001h,000h,009h,000h,034h,000h,009h,000h	; 94c0  ,.....0.....4...
	defb 000h,000h,038h,000h,00bh,000h,00ch,000h,03ch,000h,00ah,000h,00dh,000h,040h,000h	; 94d0  ..8.....<.....@.
	defb 009h,000h,00eh,000h,044h,000h,009h,000h,00fh,000h,048h,000h,009h,000h,010h,000h	; 94e0  ....D.....H.....
	defb 058h,000h,00ah,000h,00bh,000h,068h,000h,001h,000h,009h,000h,074h,000h,009h,000h	; 94f0  X.....h.....t...
	defb 007h,000h,08ch,000h,004h,000h,00ah,000h,0a4h,000h,001h,000h,009h,000h,0b4h,000h	; 9500  ................
	defb 009h,000h,01dh,000h,0b8h,000h,008h,000h,019h,000h,0bch,000h,009h,000h,01ch,000h	; 9510  ................
	defb 0c0h,000h,009h,000h,01bh,000h,0c4h,000h,009h,000h,01ah,000h,0e8h,000h,008h,000h	; 9520  ................
	defb 018h,000h,0ech,000h,008h,000h,018h,000h,00ah,001h,00ah,000h,016h,000h,020h,001h	; 9530  .............. .
	defb 004h,000h,00ah,000h,038h,001h,001h,000h,009h,000h,048h,001h,008h,000h,018h,000h	; 9540  ....8.....H.....
	defb 04ch,001h,008h,000h,018h,000h,050h,001h,008h,000h,018h,000h,064h,001h,001h,000h	; 9550  L.....P.....d...
	defb 009h,000h,070h,001h,009h,000h,01dh,000h,074h,001h,008h,000h,019h,000h,078h,001h	; 9560  ..p.....t.....x.
	defb 009h,000h,01ah,000h,080h,001h,009h,000h,007h,000h,094h,001h,004h,000h,00ah,000h	; 9570  ................
	defb 0ach,001h,00ah,000h,00bh,000h,0bch,001h,00bh,000h,00ch,000h,0c0h,001h,00ah,000h	; 9580  ................
	defb 00dh,000h,0c4h,001h,009h,000h,011h,000h,0c8h,001h,009h,000h,012h,000h,0cch,001h	; 9590  ................
	defb 009h,000h,013h,000h,0e0h,001h,00ah,000h,016h,000h,0ech,001h,009h,000h,003h,000h	; 95a0  ................
	defb 0f0h,001h,001h,000h,009h,000h,008h,002h,004h,000h,00ah,000h,01ch,002h,009h,000h	; 95b0  ................
	defb 01dh,000h,020h,002h,008h,000h,019h,000h,024h,002h,009h,000h,01ch,000h,028h,002h	; 95c0  .. .....$.....(.
	defb 009h,000h,01bh,000h,02ch,002h,009h,000h,01ch,000h,030h,002h,008h,000h,019h,000h	; 95d0  ....,.....0.....
	defb 034h,002h,009h,000h,01ah,000h,044h,002h,008h,000h,018h,000h,048h,002h,008h,000h	; 95e0  4.....D.....H...
	defb 018h,000h,04ch,002h,008h,000h,018h,000h,068h,002h,00ah,000h,016h,000h,090h,002h	; 95f0  ..L.....h.......
	defb 009h,000h,005h,000h,094h,002h,009h,000h,000h,000h,098h,002h,00bh,000h,00ch,000h	; 9600  ................
	defb 09ch,002h,00ah,000h,00dh,000h,0a0h,002h,009h,000h,00eh,000h,0a4h,002h,009h,000h	; 9610  ................
	defb 00fh,000h,0a8h,002h,009h,000h,010h,000h,0b4h,002h,009h,000h,007h,000h,0b8h,002h	; 9620  ................
	defb 009h,000h,005h,000h,0c8h,002h,00ah,000h,00bh,000h,0e0h,002h,004h,000h,00ah,000h	; 9630  ................
	defb 0f0h,002h,008h,000h,018h,000h,0f4h,002h,008h,000h,018h,000h,000h,003h,009h,000h	; 9640  ................
	defb 01dh,000h,004h,003h,009h,000h,01ch,000h,008h,003h,009h,000h,01bh,000h,00ch,003h	; 9650  ................
	defb 009h,000h,01ch,000h,010h,003h,008h,000h,019h,000h,014h,003h,009h,000h,01ah,000h	; 9660  ................
	defb 01ch,003h,004h,000h,00ah,000h,02ch,003h,009h,000h,005h,000h,038h,003h,009h,000h	; 9670  ......,.....8...
	defb 000h,000h,03ch,003h,00bh,000h,00ch,000h,040h,003h,00ah,000h,00dh,000h,044h,003h	; 9680  ..<.....@.....D.
	defb 009h,000h,011h,000h,048h,003h,009h,000h,012h,000h,04ch,003h,009h,000h,013h,000h	; 9690  ....H.....L.....
	defb 05ch,003h,001h,000h,009h,000h,06ch,003h,00ah,000h,016h,000h,07ch,003h,008h,000h	; 96a0  \.....l.....|...
	defb 018h,000h,07fh,003h,008h,000h,018h,000h,083h,003h,008h,000h,018h,000h,084h,003h	; 96b0  ................
	defb 008h,000h,018h,000h,090h,003h,009h,000h,003h,000h,094h,003h,001h,000h,009h,000h	; 96c0  ................
	defb 0a4h,003h,00bh,000h,00ch,000h,0a8h,003h,00ah,000h,00dh,000h,0ach,003h,009h,000h	; 96d0  ................
	defb 00eh,000h,0b0h,003h,009h,000h,00fh,000h,0b4h,003h,009h,000h,010h,000h,0bch,003h	; 96e0  ................
	defb 009h,000h,005h,000h,0c8h,003h,009h,000h,007h,000h,0cch,003h,00ah,000h,00bh,000h	; 96f0  ................
	defb 0eeh,003h,00ah,000h,016h,000h,001h,004h,001h,000h,009h,000h,016h,004h,009h,000h	; 9700  ................
	defb 005h,000h,030h,004h,004h,000h,00ah,000h,034h,004h,009h,000h,003h,000h,038h,004h	; 9710  ..0.....4.....8.
	defb 00bh,000h,00ch,000h,03ch,004h,00ah,000h,00dh,000h,040h,004h,009h,000h,00eh,000h	; 9720  ....<.....@.....
	defb 044h,004h,009h,000h,00fh,000h,048h,004h,009h,000h,010h,000h,058h,004h,00ah,000h	; 9730  D.....H.....X...
	defb 00bh,000h,068h,004h,001h,000h,009h,000h,08ch,004h,001h,000h,009h,000h,0a4h,004h	; 9740  ..h.............
	defb 004h,000h,00ah,000h,0b4h,004h,009h,000h,000h,000h,0c6h,004h,009h,000h,003h,000h	; 9750  ................
	defb 0e8h,004h,008h,000h,018h,000h,0ech,004h,008h,000h,018h,000h,002h,005h,00ah,000h	; 9760  ................
	defb 016h,000h,020h,005h,001h,000h,009h,000h,038h,005h,001h,000h,009h,000h,048h,005h	; 9770  .. .....8.....H.
	defb 008h,000h,018h,000h,04ch,005h,008h,000h,018h,000h,050h,005h,008h,000h,018h,000h	; 9780  ....L.....P.....
	defb 064h,005h,001h,000h,009h,000h,074h,005h,009h,000h,01dh,000h,078h,005h,009h,000h	; 9790  d.....t.....x...
	defb 01bh,000h,07ch,005h,009h,000h,01ch,000h,080h,005h,008h,000h,019h,000h,084h,005h	; 97a0  ..|.............
	defb 009h,000h,01ah,000h,094h,005h,004h,000h,00ah,000h,0ach,005h,00ah,000h,00bh,000h	; 97b0  ................
	defb 0bch,005h,00bh,000h,00ch,000h,0c0h,005h,00ah,000h,00dh,000h,0c4h,005h,009h,000h	; 97c0  ................
	defb 011h,000h,0c8h,005h,009h,000h,012h,000h,0cch,005h,009h,000h,013h,000h,0dch,005h	; 97d0  ................
	defb 00ah,000h,016h,000h,0ech,005h,009h,000h,000h,000h,0f0h,005h,001h,000h,009h,000h	; 97e0  ................
	defb 008h,006h,001h,000h,009h,000h,018h,006h,009h,000h,01dh,000h,01ch,006h,009h,000h	; 97f0  ................
	defb 01bh,000h,020h,006h,009h,000h,01ch,000h,024h,006h,008h,000h,019h,000h,028h,006h	; 9800  .. .....$.....(.
	defb 009h,000h,01ch,000h,02ch,006h,009h,000h,01bh,000h,030h,006h,009h,000h,01ah,000h	; 9810  ....,.....0.....
	defb 044h,006h,008h,000h,018h,000h,048h,006h,008h,000h,018h,000h,04ch,006h,008h,000h	; 9820  D.....H.....L...
	defb 018h,000h,073h,006h,00ah,000h,016h,000h,090h,006h,009h,000h,005h,000h,094h,006h	; 9830  ..s.............
	defb 009h,000h,000h,000h,098h,006h,00bh,000h,00ch,000h,09ch,006h,00ah,000h,00dh,000h	; 9840  ................
	defb 0a0h,006h,009h,000h,00eh,000h,0a4h,006h,009h,000h,00fh,000h,0a8h,006h,009h,000h	; 9850  ................
	defb 010h,000h,0b4h,006h,009h,000h,007h,000h,0b8h,006h,009h,000h,005h,000h,0c8h,006h	; 9860  ................
	defb 00ah,000h,00bh,000h,0e0h,006h,001h,000h,009h,000h,0f0h,006h,008h,000h,018h,000h	; 9870  ................
	defb 0f4h,006h,008h,000h,018h,000h,008h,007h,00ah,000h,016h,000h,01ch,007h,004h,000h	; 9880  ................
	defb 00ah,000h,02ch,007h,009h,000h,005h,000h,038h,007h,009h,000h,000h,000h,03ch,007h	; 9890  ..,.....8.....<.
	defb 00bh,000h,00ch,000h,040h,007h,00ah,000h,00dh,000h,044h,007h,009h,000h,011h,000h	; 98a0  ....@.....D.....
	defb 048h,007h,009h,000h,012h,000h,04ch,007h,009h,000h,013h,000h,05ch,007h,001h,000h	; 98b0  H.....L.....\...
	defb 009h,000h,06ch,007h,009h,000h,01dh,000h,070h,007h,008h,000h,019h,000h,074h,007h	; 98c0  ..l.....p.....t.
	defb 009h,000h,01ah,000h,07ch,007h,008h,000h,018h,000h,080h,007h,008h,000h,018h,000h	; 98d0  ....|...........
	defb 084h,007h,008h,000h,018h,000h,090h,007h,009h,000h,003h,000h,094h,007h,001h,000h	; 98e0  ................
	defb 009h,000h,0a4h,007h,00bh,000h,00ch,000h,0a8h,007h,00ah,000h,00dh,000h,0ach,007h	; 98f0  ................
	defb 009h,000h,00eh,000h,0b0h,007h,009h,000h,00fh,000h,0b4h,007h,009h,000h,010h,000h	; 9900  ................
	defb 0bch,007h,009h,000h,005h,000h,0c0h,007h,009h,000h,007h,000h,0c8h,007h,009h,000h	; 9910  ................
	defb 015h,000h,0cch,007h,00ah,000h,00bh,000h,0d0h,007h,009h,000h,01dh,000h,0d4h,007h	; 9920  ................
	defb 009h,000h,01bh,000h,0d8h,007h,009h,000h,01ch,000h,0dch,007h,008h,000h,019h,000h	; 9930  ................
	defb 0e0h,007h,009h,000h,01ah,000h,00ch,000h,00ah,000h,000h,000h	; 9940  ............

; ======================================================================
; CODIGO 0x994c..0x9990  (68 bytes)
; ======================================================================


arranca_la_musica:		; Arranca la musica
	xor a			;994c   ; A a cero, para si se ha quitado la musica
	ld (09990h),a		;994d   ; guarda si se ha quitado la musica
	ld (09991h),a		;9950   ; guarda si se ha callado la musica
	di			;9953   ; sin interrupciones mientras: pon las tres voces
	call pon_las_tres_voces		;9954   ; pon las tres voces
	ei			;9957   ; vuelven las interrupciones, y con ellas la musica
	ret			;9958   ; fin de arranca_la_musica
toca_si_no_se_ha_quitado:		; Toca si no se ha quitado
	ld a,(09991h)		;9959   ; si se ha callado la musica
	and a			;995c   ; es cero? (si se ha callado la musica)
	ret nz			;995d   ; sale de toca_si_no_se_ha_quitado si no es cero: si se ha callado la musica
	di			;995e   ; sin interrupciones mientras: las tres voces
	call toca_la_musica		;995f   ; las tres voces, la envolvente del ruido y al PSG
	ret			;9962   ; fin de toca_si_no_se_ha_quitado
calla_la_musica:		; Calla la musica
	ld a,001h		;9963   ; 1, para si se ha quitado la musica
	ld (09990h),a		;9965   ; guarda si se ha quitado la musica
	ld (09991h),a		;9968   ; guarda si se ha callado la musica
	di			;996b   ; sin interrupciones mientras: calla las tres voces
	call calla_las_tres_voces		;996c   ; calla las tres voces
	ei			;996f   ; vuelven las interrupciones, y con ellas la musica
	ret			;9970   ; fin de calla_la_musica
quita_o_pon_la_musica:		; Con la V
	ld a,005h		;9971
	call una_fila_del_teclado		;9973   ; la fila A, entera
	and 008h		;9976   ; A: solo los bits de 8
	ret nz			;9978   ; sale de quita_o_pon_la_musica si no es cero: la fila A, entera
espera_que_suelte_la_v:		; Espera que suelte la v
	ld a,005h		;9979
	call una_fila_del_teclado		;997b   ; la fila A, entera
	and 008h		;997e   ; A: solo los bits de 8
	jr z,espera_que_suelte_la_v		;9980   ; si: espera que suelte la v
	ld hl,09990h		;9982   ; si se ha quitado la musica
	ld a,001h		;9985   ; 1, para guardarlo en si se ha quitado la musica
	xor (hl)			;9987   ; 1, comparado, bit a bit, con si se ha quitado la musica
	ld (hl),a			;9988   ; lo guarda en si se ha quitado la musica
	ld (09991h),a		;9989   ; guarda si se ha callado la musica
	jr nz,calla_la_musica		;998c   ; no: calla la musica
	jr arranca_la_musica		;998e   ; arranca la musica

; ----------------------------------------------------------------------
; DATOS musica_quitada: Musica quitada
;   0x9990..0x9992  (2 bytes)
DATA_musica_quitada:
	defb 000h,000h	; 9990

; ======================================================================
; CODIGO 0x9992..0x9dad  (1051 bytes)
; ======================================================================


pon_las_tres_voces:		; Pon las tres voces
	di			;9992   ; sin interrupciones mientras: partitura de la voz 1
	xor a			;9993   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,0a4aeh		;9994   ; partitura de la voz 1
	call prepara_la_voz		;9997   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,0a4d1h		;999a   ; partitura de la voz 2
	inc a			;999d
	call prepara_la_voz		;999e   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,0a568h		;99a1   ; partitura de la voz 3
	inc a			;99a4
	call prepara_la_voz		;99a5   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;99a8   ; fin de pon_las_tres_voces
calla_las_tres_voces:		; Calla las tres voces
	di			;99a9   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;99aa   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;99ab
	call prepara_la_voz		;99ae   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;99b1
	call prepara_la_voz		;99b2   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;99b5
	call prepara_la_voz		;99b6   ; borra la ficha de la voz A y le apunta la partitura DE
	call toca_la_musica		;99b9   ; las tres voces, la envolvente del ruido y al PSG
	ei			;99bc   ; vuelven las interrupciones, y con ellas la musica
	ret			;99bd   ; fin de calla_las_tres_voces
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;99be   ; guarda A y banderas mientras llama a multiplica
	push de			;99bf   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;99c0
	call multiplica		;99c3   ; HL = A por DE
	ld de,09e96h		;99c6   ; las fichas de las voces
	add hl,de			;99c9   ; HL + las fichas de las voces
	push hl			;99ca   ; guarda HL: el bucle lo gasta
	xor a			;99cb   ; A a cero, y sin acarreo
	ld b,02eh		;99cc   ; 46 vueltas
borra_su_ficha:		; Borra su ficha
	ld (hl),a			;99ce   ; lo guarda donde apunta HL
	inc hl			;99cf   ; HL al byte siguiente, para la proxima
	djnz borra_su_ficha		;99d0   ; repite desde 0x99CE, 46 vueltas
	pop hl			;99d2   ; HL otra vez, como en 0x99CA
	pop de			;99d3   ; DE otra vez, como en 0x99BF
	ld (hl),e			;99d4
	inc hl			;99d5   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;99d6
	inc hl			;99d7   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;99d8
	inc hl			;99d9   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;99da
	pop af			;99db   ; A y banderas otra vez, como en 0x99BE
	ret			;99dc   ; fin de borra_su_ficha
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;99dd   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld b,003h		;99de
	xor a			;99e0   ; A a cero, y sin acarreo
	ld ix,09e96h		;99e1   ; las fichas de las voces
	ld de,09e8bh		;99e5   ; la copia de los registros del PSG
	ld hl,09e93h		;99e8   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;99eb   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;99ec   ; guarda HL: se saca mas adelante, en otra parte
	push de			;99ed   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;99ee   ; guarda BC: se saca mas adelante, en otra parte
	ld (09e89h),a		;99ef   ; guarda que voz es
	ld a,(ix+004h)		;99f2   ; lo que queda de la nota
	or (ix+005h)		;99f5   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;99f8   ; no: un cuadro menos de esta nota
	xor a			;99fb   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;99fc   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;99ff   ; por donde va la partitura
	ld b,(ix+003h)		;9a02   ; por donde va, byte alto
	ld a,b			;9a05   ; BC es cero? (por donde va, byte alto)
	or c			;9a06   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;9a07   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Hasta dar con una nota
	ld a,(bc)			;9a0a
	cp 080h		;9a0b   ; 0x80?
	jp c,es_una_nota		;9a0d   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;9a10   ; A - 0x80
	ld hl,09e6dh		;9a12   ; la rutina de cada orden, de 0x80 a 0x8E
	call palabra_de_una_tabla		;9a15   ; HL, y A el numero
	jp (hl)			;9a18   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;9a19   ; guarda A y banderas mientras llama a transporte_de_esta_voz
	call transporte_de_esta_voz		;9a1a   ; HL, donde se guarda
	pop af			;9a1d   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;9a1e
	ld hl,09dadh		;9a1f   ; el periodo del PSG para cada nota, 96
	call palabra_de_una_tabla		;9a22   ; HL, y A el numero
	ld (ix+00ah),l		;9a25   ; guarda el periodo
	ld (ix+00bh),h		;9a28   ; guarda el periodo, byte alto
	inc bc			;9a2b   ; BC, uno mas
empieza_la_nota:		; Empieza la nota
	ld a,(ix+008h)		;9a2c   ; si hay tono o ruido
	call mezcla_del_canal		;9a2f   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;9a32   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;9a35   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;9a39   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;9a3c   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;9a40   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Deja la partitura
	ld (ix+002h),c		;9a44   ; guarda por donde va la partitura
	ld (ix+003h),b		;9a47   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;9a4a   ; la duracion de las notas
	ld h,(ix+007h)		;9a4d   ; la duracion, byte alto
	ld (ix+004h),l		;9a50   ; guarda lo que queda de la nota
	ld (ix+005h),h		;9a53   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;9a56   ; lo que queda de la nota
	ld h,(ix+005h)		;9a59   ; lo que queda, byte alto
	dec hl			;9a5c   ; HL, al byte de antes
	ld (ix+004h),l		;9a5d   ; guarda lo que queda de la nota
	ld (ix+005h),h		;9a60   ; guarda lo que queda, byte alto
	push ix		;9a63   ; IX pasa a IY
	pop iy		;9a65   ; y ya esta en IY
	ld d,002h		;9a67
	ld c,000h		;9a69
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;9a6b   ; espera del volumen
	or a			;9a6e   ; espera del volumen: es cero?
	jr z,cuenta_de_volumen		;9a6f   ; si: cuenta de volumen
	dec a			;9a71   ; espera del volumen - 1
	ld (iy+00ch),a		;9a72   ; guarda espera del volumen
	inc c			;9a75
	jr fin_del_volumen		;9a76   ; fin del volumen
cuenta_de_volumen:		; Cuenta de volumen
	ld a,(iy+00eh)		;9a78
	or a			;9a7b   ; A es cero?
	jr z,otra_parte_del_volumen		;9a7c   ; si: otra parte del volumen
	dec a			;9a7e
	ld (iy+00eh),a		;9a7f
	ld a,(ix+02ah)		;9a82
	add a,(iy+01bh)		;9a85
	ld (ix+02ah),a		;9a88
	ld a,(iy+020h)		;9a8b
	ld (iy+00ch),a		;9a8e
	inc c			;9a91
	jr fin_del_volumen		;9a92   ; fin del volumen
otra_parte_del_volumen:		; Otra parte del volumen
	inc iy		;9a94   ; IY al byte siguiente
	dec d			;9a96
	jr nz,paso_de_volumen		;9a97   ; no: una de las dos partes de la envolvente de volumen
fin_del_volumen:		; Fin del volumen
	ld a,c			;9a99
	or a			;9a9a   ; A es cero?
	jr nz,empieza_el_tono		;9a9b   ; no: empieza el tono
	bit 0,(ix+02dh)		;9a9d
	call nz,arranca_el_volumen		;9aa1   ; carga las dos partes de la envolvente de volumen
empieza_el_tono:		; Empieza el tono
	push ix		;9aa4   ; IX pasa a IY
	pop iy		;9aa6   ; y ya esta en IY
	ld d,003h		;9aa8
	ld c,000h		;9aaa
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;9aac   ; espera del tono
	or a			;9aaf   ; espera del tono: es cero?
	jr z,cuenta_de_tono		;9ab0   ; si: cuenta de tono
	dec a			;9ab2   ; espera del tono - 1
	ld (iy+010h),a		;9ab3   ; guarda espera del tono
	inc c			;9ab6
	jr fin_del_tono		;9ab7   ; fin del tono
cuenta_de_tono:		; Cuenta de tono
	ld a,(iy+013h)		;9ab9
	or a			;9abc   ; A es cero?
	jr z,otra_parte_del_tono		;9abd   ; si: otra parte del tono
	dec a			;9abf
	ld (iy+013h),a		;9ac0
	ld a,(iy+01dh)		;9ac3
	or a			;9ac6   ; sin acarreo
	jp p,el_tono_sube		;9ac7   ; salta: el tono sube
	ld a,(iy+01dh)		;9aca
	cpl			;9acd
	inc a			;9ace
	ld e,a			;9acf
	ld a,(ix+02bh)		;9ad0
	sub e			;9ad3
	ld (ix+02bh),a		;9ad4
	ld a,(ix+02ch)		;9ad7
	sbc a,000h		;9ada   ; A - 0, con el acarreo
	and 00fh		;9adc   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;9ade
	jr guarda_la_espera_del_tono		;9ae1   ; guarda la espera del tono
el_tono_sube:		; El tono sube
	ld a,(ix+02bh)		;9ae3
	add a,(iy+01dh)		;9ae6
	ld (ix+02bh),a		;9ae9
	ld a,(ix+02ch)		;9aec
	adc a,000h		;9aef   ; A + 0, con el acarreo
	and 00fh		;9af1   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;9af3
guarda_la_espera_del_tono:		; Guarda la espera del tono
	ld a,(iy+022h)		;9af6
	ld (iy+010h),a		;9af9
	inc c			;9afc
	jr fin_del_tono		;9afd   ; fin del tono
otra_parte_del_tono:		; Otra parte del tono
	inc iy		;9aff   ; IY al byte siguiente
	dec d			;9b01
	jr nz,paso_de_tono		;9b02   ; no: una de las tres partes de la envolvente de tono
fin_del_tono:		; Fin del tono
	ld a,c			;9b04
	or a			;9b05   ; A es cero?
	jr nz,saca_la_voz		;9b06   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;9b08
	call nz,arranca_el_tono		;9b0c   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;9b0f   ; saca BC, que se guardo antes de llegar aqui
	pop de			;9b10   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;9b11   ; saca HL, que se guardo antes de llegar aqui
	ld a,(ix+009h)		;9b12   ; el volumen
	add a,(ix+02ah)		;9b15   ; lo que suma la envolvente al volumen
	and 00fh		;9b18   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;9b1a   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;9b1b   ; el periodo
	add a,(ix+02bh)		;9b1e   ; lo que suma la envolvente al periodo
	ld (de),a			;9b21   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;9b22   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;9b23   ; el periodo, byte alto
	adc a,(ix+02ch)		;9b26   ; lo que suma al periodo, byte alto
	ld (de),a			;9b29   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;9b2a   ; DE al byte siguiente, para la proxima
	push de			;9b2b   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;9b2c   ; 46: para sumarlo
	add ix,de		;9b2f   ; IX, 46 mas: a lo que sigue
	pop de			;9b31   ; DE otra vez, como en 0x9B2B
	pop af			;9b32   ; saca A y banderas, que se guardo antes de llegar aqui
	inc a			;9b33
	inc hl			;9b34   ; HL al byte siguiente, para la proxima
	dec b			;9b35
	jp nz,una_voz		;9b36   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,09f20h		;9b39   ; las cuentas del ruido
	ld d,002h		;9b3d
	ld c,000h		;9b3f
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;9b41   ; espera del ruido
	or a			;9b44   ; espera del ruido: es cero?
	jr z,cuenta_del_ruido		;9b45   ; si: cuenta del ruido
	dec a			;9b47   ; espera del ruido - 1
	ld (iy+000h),a		;9b48   ; guarda espera del ruido
	inc c			;9b4b
	jr fin_del_ruido		;9b4c   ; fin del ruido
cuenta_del_ruido:		; Cuenta del ruido
	ld a,(iy+002h)		;9b4e
	or a			;9b51   ; A es cero?
	jr z,otra_parte_del_ruido		;9b52   ; si: otra parte del ruido
	dec a			;9b54
	ld (iy+002h),a		;9b55
	ld a,(09f2ch)		;9b58   ; lo que suma su envolvente
	add a,(iy+006h)		;9b5b
	ld (09f2ch),a		;9b5e   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;9b61
	ld (iy+000h),a		;9b64
	inc c			;9b67
	jr fin_del_ruido		;9b68   ; fin del ruido
otra_parte_del_ruido:		; Otra parte del ruido
	inc iy		;9b6a   ; IY al byte siguiente
	dec d			;9b6c
	jr nz,envolvente_del_ruido		;9b6d   ; no: mueve el periodo del ruido
fin_del_ruido:		; Fin del ruido
	ld a,c			;9b6f
	or a			;9b70   ; A es cero?
	jr nz,saca_el_ruido		;9b71   ; no: saca el ruido
	ld a,(09f2ah)		;9b73   ; que envolventes se repiten
	bit 2,a		;9b76   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;9b78   ; carga las dos partes de la envolvente del ruido
saca_el_ruido:		; Saca el ruido
	ld a,(09f2bh)		;9b7b   ; el ruido de base
	ld e,a			;9b7e   ; el ruido de base, a E
	ld a,(09f2ch)		;9b7f   ; lo que suma su envolvente
	add a,e			;9b82   ; lo que suma su envolvente + el ruido de base
	ld (09e91h),a		;9b83   ; guarda el periodo del ruido
	call calla_el_psg		;9b86   ; nadie la llama
	pop af			;9b89   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;9b8a   ; fin de saca_el_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;9b8b   ; guarda IX: hace falta para otra cosa
	ld d,002h		;9b8d
una_parte_del_volumen:		; Una parte del volumen
	ld a,(ix+020h)		;9b8f
	ld (ix+00ch),a		;9b92
	ld a,(ix+016h)		;9b95
	ld (ix+00eh),a		;9b98
	inc ix		;9b9b   ; IX al byte siguiente
	dec d			;9b9d
	jr nz,una_parte_del_volumen		;9b9e   ; no: una parte del volumen
	pop ix		;9ba0   ; IX otra vez, como en 0x9B8B
	ret			;9ba2   ; fin de una_parte_del_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;9ba3
	push ix		;9ba5   ; guarda IX: hace falta para otra cosa
una_parte_del_tono:		; Una parte del tono
	ld a,(ix+022h)		;9ba7
	ld (ix+010h),a		;9baa
	ld a,(ix+018h)		;9bad
	ld (ix+013h),a		;9bb0
	inc ix		;9bb3   ; IX al byte siguiente
	dec d			;9bb5
	jr nz,una_parte_del_tono		;9bb6   ; no: una parte del tono
	pop ix		;9bb8   ; IX otra vez, como en 0x9BA5
	ret			;9bba   ; fin de una_parte_del_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;9bbb
	push iy		;9bbd   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,09f20h		;9bbf   ; las cuentas del ruido
una_parte_del_ruido:		; Una parte del ruido
	ld a,(iy+008h)		;9bc3
	ld (iy+000h),a		;9bc6
	ld a,(iy+004h)		;9bc9
	ld (iy+002h),a		;9bcc
	inc iy		;9bcf   ; IY al byte siguiente
	dec d			;9bd1
	jr nz,una_parte_del_ruido		;9bd2   ; no: una parte del ruido
	pop iy		;9bd4   ; IY otra vez, como en 0x9BBD
	ret			;9bd6   ; fin de una_parte_del_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;9bd7   ; BC, uno mas
	ld a,(bc)			;9bd8
	ld (ix+009h),a		;9bd9   ; guarda el volumen
	inc bc			;9bdc   ; BC, uno mas
	jp lee_la_partitura		;9bdd   ; hasta dar con una nota
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;9be0   ; BC, uno mas
	ld a,(bc)			;9be1
	ld de,(09e8ah)		;9be2   ; el tempo
	ld d,000h		;9be6
	call multiplica		;9be8   ; HL = A por DE
	ld (ix+006h),l		;9beb   ; guarda la duracion de las notas
	ld (ix+007h),h		;9bee   ; guarda la duracion, byte alto
	inc bc			;9bf1   ; BC, uno mas
	jp lee_la_partitura		;9bf2   ; hasta dar con una nota
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;9bf5   ; BC, uno mas
	ld a,(bc)			;9bf6
	and 009h		;9bf7   ; A: solo los bits de 9
	ld (ix+008h),a		;9bf9   ; guarda si hay tono o ruido
	inc bc			;9bfc   ; BC, uno mas
	jp lee_la_partitura		;9bfd   ; hasta dar con una nota
orden_fin:		; Calla la voz
	push ix		;9c00   ; IX pasa a HL
	pop hl			;9c02   ; y ya esta en HL
	xor a			;9c03   ; A a cero, y sin acarreo
	ld b,02eh		;9c04   ; 46 vueltas
borra_la_voz:		; Borra la voz
	ld (hl),a			;9c06   ; lo guarda donde apunta HL
	inc hl			;9c07   ; HL al byte siguiente, para la proxima
	djnz borra_la_voz		;9c08   ; repite desde 0x9C06, 46 vueltas: que voz es
	ld a,(09e89h)		;9c0a   ; que voz es
	ld hl,09f2dh		;9c0d   ; que voz lleva el ruido
	xor (hl)			;9c10   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;9c11   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,09f20h		;9c14   ; las cuentas del ruido
	ld de,09f21h		;9c17
	ld bc,0000ah		;9c1a   ; 10 bytes
	ld (hl),a			;9c1d   ; lo guarda en las cuentas del ruido
	ldir		;9c1e   ; copia las cuentas del ruido
	inc de			;9c20   ; DE al byte siguiente, que es el que toca
	ld (de),a			;9c21   ; lo guarda donde apunta DE
	jp saca_la_voz		;9c22   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;9c25   ; BC, uno mas
	ld a,(bc)			;9c26
	push bc			;9c27   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;9c28
	call multiplica		;9c2b   ; HL = A por DE
	ld bc,00bb8h		;9c2e
	push hl			;9c31   ; HL pasa a DE
	pop de			;9c32   ; y ya esta en DE
	call divide		;9c33   ; la cuenta del tempo
	ld a,c			;9c36
	ld (09e8ah),a		;9c37   ; guarda el tempo
	pop bc			;9c3a   ; BC otra vez, como en 0x9C27
	inc bc			;9c3b   ; BC, uno mas
	jp lee_la_partitura		;9c3c   ; hasta dar con una nota
orden_ruido:		; Fija el periodo del ruido
	inc bc			;9c3f   ; BC, uno mas
	ld a,(bc)			;9c40
	push af			;9c41   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;9c42   ; A: solo los bits de 0x1F
	ld (09f2bh),a		;9c44   ; guarda el ruido de base
	call arranca_el_ruido		;9c47   ; carga las dos partes de la envolvente del ruido
	pop af			;9c4a   ; A y banderas otra vez: salta: hasta dar con una nota
	inc bc			;9c4b   ; BC, uno mas
	or a			;9c4c   ; sin acarreo
	jp m,lee_la_partitura		;9c4d   ; salta: hasta dar con una nota
	jp empieza_la_nota		;9c50   ; empieza la nota
orden_silencio:		; Espera sin tocar
	inc bc			;9c53   ; BC, uno mas
	jp deja_la_partitura		;9c54   ; deja la partitura
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;9c57   ; el principio de la partitura
	ld b,(ix+001h)		;9c5a   ; el principio, byte alto
	ld (ix+002h),c		;9c5d   ; guarda por donde va la partitura
	ld (ix+003h),b		;9c60   ; guarda por donde va, byte alto
	jp lee_la_partitura		;9c63   ; hasta dar con una nota
orden_ligadura:		; Suma varias duraciones
	inc bc			;9c66   ; BC, uno mas
	ld a,(bc)			;9c67
	ld e,a			;9c68
	or (ix+02dh)		;9c69   ; que envolventes dan vueltas
	ld (ix+02dh),a		;9c6c   ; guarda que envolventes dan vueltas
	ld a,(09f2ah)		;9c6f   ; que envolventes se repiten
	or e			;9c72   ; que envolventes se repiten, junto con E
	ld (09f2ah),a		;9c73   ; guarda que envolventes se repiten
	inc bc			;9c76   ; BC, uno mas
	jp lee_la_partitura		;9c77   ; hasta dar con una nota
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;9c7a   ; BC, uno mas
	res 0,(ix+02dh)		;9c7b   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;9c7f   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;9c83
	ld de,0000fh		;9c84
	call multiplica		;9c87   ; HL = A por DE
	ld de,09f37h		;9c8a   ; siete de 15 bytes
	add hl,de			;9c8d   ; HL + siete de 15 bytes
	push ix		;9c8e   ; guarda IX: hace falta para otra cosa
	ld d,00fh		;9c90
un_byte_del_instrumento:		; Un byte del instrumento
	ld a,(hl)			;9c92   ; lee el byte que toca
	ld (ix+016h),a		;9c93
	inc hl			;9c96   ; HL al byte siguiente, para la proxima
	inc ix		;9c97   ; IX al byte siguiente
	dec d			;9c99
	jp nz,un_byte_del_instrumento		;9c9a   ; no: un byte del instrumento
	pop ix		;9c9d   ; IX otra vez, como en 0x9C8E
	inc bc			;9c9f   ; BC, uno mas
	ld (ix+00ch),000h		;9ca0
	ld (ix+00dh),000h		;9ca4
	ld (ix+010h),000h		;9ca8
	ld (ix+011h),000h		;9cac
	ld (ix+012h),000h		;9cb0
	ld (ix+02ah),000h		;9cb4
	ld (ix+02bh),000h		;9cb8
	ld (ix+02ch),000h		;9cbc
	jp lee_la_partitura		;9cc0   ; hasta dar con una nota
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;9cc3   ; BC, uno mas
	ld a,(09f2ah)		;9cc4   ; que envolventes se repiten
	res 2,a		;9cc7   ; quita el bit 2 de que envolventes se repiten
	ld (09f2ah),a		;9cc9   ; guarda que envolventes se repiten
	ld a,(bc)			;9ccc
	ld de,00006h		;9ccd
	call multiplica		;9cd0   ; HL = A por DE
	ld de,09fa0h		;9cd3   ; dos de seis
	add hl,de			;9cd6   ; HL + dos de seis
	ld iy,09f20h		;9cd7   ; las cuentas del ruido
	ld (iy+000h),000h		;9cdb   ; espera del ruido, a cero
	ld (iy+001h),000h		;9cdf   ; espera del ruido, parte 2, a cero
	ld d,006h		;9ce3
un_byte_del_ruido:		; Un byte del ruido
	ld a,(hl)			;9ce5   ; lee el byte que toca
	ld (iy+004h),a		;9ce6
	inc hl			;9ce9   ; HL al byte siguiente, para la proxima
	inc iy		;9cea   ; IY al byte siguiente
	dec d			;9cec
	jr nz,un_byte_del_ruido		;9ced   ; no: un byte del ruido
	xor a			;9cef   ; A a cero, para lo que suma su envolvente
	ld (09f2ch),a		;9cf0   ; guarda lo que suma su envolvente
	inc bc			;9cf3   ; BC, uno mas
	ld a,(09e89h)		;9cf4   ; que voz es
	ld (09f2dh),a		;9cf7   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;9cfa   ; hasta dar con una nota
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;9cfd   ; guarda DE: se saca mas adelante, en otra parte
	cpl			;9cfe
	ld e,a			;9cff
	ld d,009h		;9d00
	ld a,(09e89h)		;9d02   ; que voz es
corre_los_bits_de_la_voz:		; Corre los bits de la voz
	dec a			;9d05
	jp m,junta_la_mezcla		;9d06   ; salta: junta la mezcla
	scf			;9d09   ; acarreo: corre_los_bits_de_la_voz dice que no
	rl e		;9d0a   ; E: a la izquierda, con el acarreo
	sla d		;9d0c   ; D: x 2
	jr corre_los_bits_de_la_voz		;9d0e   ; corre los bits de la voz
junta_la_mezcla:		; Junta la mezcla
	ld a,(09e92h)		;9d10   ; la mezcla de los canales
	or d			;9d13   ; la mezcla de los canales, junto con D
	and e			;9d14   ; la mezcla de los canales, solo lo comun con E
	ld (09e92h),a		;9d15   ; guarda la mezcla de los canales
	pop de			;9d18   ; saca DE, que se guardo antes de llegar aqui
	ret			;9d19   ; fin de junta_la_mezcla
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(09e89h)		;9d1a   ; que voz es
	inc bc			;9d1d   ; BC, uno mas
	add a,a			;9d1e   ; x 2: que voz es
	ld l,a			;9d1f   ; que voz es + que voz es, a L
	ld h,000h		;9d20
	ld a,(bc)			;9d22
	inc bc			;9d23   ; BC, uno mas
	ld de,09f2eh		;9d24   ; donde vuelve cada frase
	add hl,de			;9d27   ; HL + donde vuelve cada frase
	ld (hl),c			;9d28   ; guarda C en donde vuelve cada frase
	inc hl			;9d29   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9d2a   ; guarda B en donde vuelve cada frase
	ld hl,09fach		;9d2b   ; la lista, y las frases
	call palabra_de_una_tabla		;9d2e   ; HL, y A el numero
	ld b,h			;9d31
	ld c,l			;9d32
	jp lee_la_partitura		;9d33   ; hasta dar con una nota
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(09e89h)		;9d36   ; que voz es
	add a,a			;9d39   ; x 2: que voz es
	ld l,a			;9d3a   ; que voz es + que voz es, a L
	ld h,000h		;9d3b
	ld de,09f2eh		;9d3d   ; donde vuelve cada frase
	add hl,de			;9d40   ; HL + donde vuelve cada frase
	ld c,(hl)			;9d41   ; C, byte bajo de la direccion leida
	inc hl			;9d42   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;9d43   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;9d44   ; hasta dar con una nota
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;9d47   ; BC, uno mas
	call transporte_de_esta_voz		;9d48   ; HL, donde se guarda
	ld a,(bc)			;9d4b
	inc bc			;9d4c   ; BC, uno mas
	ld (hl),a			;9d4d   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;9d4e   ; hasta dar con una nota
transporte_de_esta_voz:		; HL, donde se guarda
	ld a,(09e89h)		;9d51   ; que voz es
	ld l,a			;9d54   ; que voz es, a L
	ld h,000h		;9d55
	ld de,09f34h		;9d57   ; el transporte de cada voz
	add hl,de			;9d5a   ; HL + el transporte de cada voz
	ret			;9d5b   ; fin de transporte_de_esta_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;9d5c
	and a			;9d5f   ; mira si A es cero
	ret z			;9d60   ; sale de multiplica si es cero
	push bc			;9d61   ; guarda BC: el bucle lo gasta
	ld b,008h		;9d62   ; 8 vueltas
un_bit_del_producto:		; Un bit del producto
	srl a		;9d64   ; A: entre 2
	jr nc,dobla_de		;9d66   ; no: dobla de
	add hl,de			;9d68   ; HL + DE
dobla_de:		; Dobla de
	sla e		;9d69   ; E: x 2
	rl d		;9d6b   ; D: a la izquierda, con el acarreo
	djnz un_bit_del_producto		;9d6d   ; repite desde 0x9D64, 8 vueltas
	pop bc			;9d6f   ; BC otra vez, como en 0x9D61
	ret			;9d70   ; fin de dobla_de
divide:		; La cuenta del tempo
	push af			;9d71   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;9d72
	ld a,b			;9d75
	ld b,010h		;9d76   ; 16 vueltas
un_bit_de_la_division:		; Un bit de la division
	rl c		;9d78   ; C: a la izquierda, con el acarreo
	rla			;9d7a   ; A: a la izquierda, con el acarreo
	adc hl,hl		;9d7b   ; HL + HL
	sbc hl,de		;9d7d   ; HL - DE
	jr nc,no_cabe		;9d7f   ; no: no cabe
	add hl,de			;9d81   ; HL + DE
no_cabe:		; No cabe
	ccf			;9d82   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz un_bit_de_la_division		;9d83   ; repite desde 0x9D78, 16 vueltas
	rl c		;9d85   ; C: a la izquierda, con el acarreo
	rla			;9d87   ; A: a la izquierda, con el acarreo
	ld b,a			;9d88
	pop af			;9d89   ; A y banderas otra vez, como en 0x9D71
	ret			;9d8a   ; fin de no_cabe
palabra_de_una_tabla:		; HL, y A el numero
	push af			;9d8b   ; guarda A y banderas: hace falta para otra cosa (dos bytes por palabra)
	add a,a			;9d8c   ; dos bytes por palabra
	add a,l			;9d8d
	ld l,a			;9d8e
	jr nc,lee_la_palabra		;9d8f   ; no: lee la palabra
	inc h			;9d91
lee_la_palabra:		; Lee la palabra
	ld a,(hl)			;9d92   ; lee el byte que toca
	inc hl			;9d93   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;9d94
	ld l,a			;9d95
	pop af			;9d96   ; A y banderas otra vez, como en 0x9D8B
	ret			;9d97   ; fin de lee_la_palabra
calla_el_psg:		; Nadie la llama
	ld c,0fdh		;9d98
	ld hl,09e8bh		;9d9a   ; la copia de los registros del PSG
	xor a			;9d9d   ; A a cero, y sin acarreo
	ld d,00bh		;9d9e
un_registro_a_cero:		; Un registro a cero
	push af			;9da0   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	out (0a0h),a		;9da1   ; elige el registro del PSG
	ld a,(hl)			;9da3   ; lee la copia de los registros del PSG
	out (0a1h),a		;9da4   ; su valor
	pop af			;9da6   ; A y banderas otra vez, como en 0x9DA0
	inc a			;9da7
	inc hl			;9da8   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;9da9
	jr nz,un_registro_a_cero		;9daa   ; no: un registro a cero
	ret			;9dac   ; fin de un_registro_a_cero

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x9dad..0x9e6d  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; 9dad  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; 9dbd  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; 9dcd  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; 9ddd  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; 9ded  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; 9dfd  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; 9e0d  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; 9e1d  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; 9e2d  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; 9e3d  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; 9e4d  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; 9e5d  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x9e6d..0x9e89  (28 bytes)
DATA_ordenes_de_la_musica:
	defb 0d7h,09bh,0f5h,09bh,057h,09ch,0e0h,09bh,053h,09ch,025h,09ch,07ah,09ch,03fh,09ch	; 9e6d  ....W...S.%.z.?.
	defb 0c3h,09ch,066h,09ch,000h,09ch,01ah,09dh,036h,09dh,047h,09dh	; 9e7d  ..f.....6.G.

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x9e89..0x9f37  (174 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e89  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e99  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ea9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9eb9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ec9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ed9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ee9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ef9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f09  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f19  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f29  ..............

; ----------------------------------------------------------------------
; DATOS instrumentos: Siete de 15 bytes
;   0x9f37..0x9fa0  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 9f37  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h,003h,00ah	; 9f47  ................
	defb 000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h	; 9f57  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 9f67  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 9f77  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h,000h,0feh	; 9f87  ................
	defb 001h,000h,000h,000h,002h,001h,000h,000h,000h	; 9f97  .........

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos de seis
;   0x9fa0..0x9fac  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,000h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 9fa0  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: La lista, y las frases
;   0x9fac..0xa4ae  (1282 bytes)
DATA_frases_de_la_musica:
	defb 0d4h,09fh,006h,0a0h,031h,0a0h,038h,0a0h,053h,0a0h,06eh,0a0h,0a8h,0a0h,0f3h,0a0h	; 9fac  ....1.8.S.n.....
	defb 002h,0a1h,0aeh,0a1h,0fah,0a1h,095h,0a2h,0e5h,0a2h,0fch,0a3h,0d4h,09fh,0d4h,09fh	; 9fbc  ................
	defb 0d4h,09fh,0d4h,09fh,0d4h,09fh,0d4h,09fh,086h,003h,081h,001h,083h,01eh,018h,083h	; 9fcc  ................
	defb 00ah,018h,083h,01eh,017h,083h,00ah,017h,083h,01eh,015h,083h,00ah,015h,083h,01eh	; 9fdc  ................
	defb 013h,083h,00ah,013h,083h,00ah,011h,011h,011h,011h,010h,010h,010h,010h,011h,011h	; 9fec  ................
	defb 011h,083h,014h,013h,083h,00ah,013h,013h,013h,08ch,086h,000h,081h,001h,083h,014h	; 9ffc  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,086h,000h,081h,008h,00ch,081h,001h	; a00c  ................
	defb 00ch,081h,008h,00ch,081h,001h,00ch,081h,008h,083h,00ah,00ch,083h,014h,084h,083h	; a01c  ................
	defb 00ah,00ch,00ch,00ch,08ch,083h,050h,084h,084h,084h,084h,08ch,083h,00ah,086h,000h	; a02c  ......P.........
	defb 081h,001h,00ch,084h,086h,000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h	; a03c  ................
	defb 086h,000h,081h,008h,00ch,084h,08ch,083h,00ah,086h,000h,081h,001h,00ch,084h,086h	; a04c  ................
	defb 000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h,086h,000h,081h,008h,00ch	; a05c  ................
	defb 00ch,08ch,086h,003h,081h,001h,083h,00ah,084h,083h,00ah,040h,03eh,083h,014h,040h	; a06c  ...........@>..@
	defb 083h,00ah,040h,03eh,083h,014h,040h,083h,00ah,040h,03eh,083h,014h,040h,083h,00ah	; a07c  ..@>..@..@>..@..
	defb 040h,03eh,040h,083h,014h,03ch,03ch,037h,037h,083h,00ah,035h,037h,039h,083h,014h	; a08c  @>@..<<77..579..
	defb 037h,083h,00ah,037h,083h,005h,037h,037h,083h,00ah,037h,08ch,083h,00ah,018h,083h	; a09c  7..7..77..7.....
	defb 005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h,024h,024h,083h,00ah,018h	; a0ac  .$$....$...$$...
	defb 024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,013h,013h,083h	; a0bc  $...$$...$......
	defb 00ah,015h,017h,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h	; a0cc  ......$$....$...
	defb 024h,024h,083h,00ah,018h,024h,083h,005h,018h,024h,024h,024h,018h,024h,024h,018h	; a0dc  $$...$...$$$.$$.
	defb 083h,00ah,018h,013h,015h,017h,08ch,086h,004h,081h,001h,083h,096h,03ch,083h,005h	; a0ec  .............<..
	defb 037h,03ch,083h,0a0h,040h,08ch,083h,014h,084h,037h,035h,034h,083h,00ah,032h,083h	; a0fc  7<..@....754..2.
	defb 014h,034h,083h,046h,034h,083h,014h,034h,083h,00ah,032h,034h,032h,083h,06eh,030h	; a10c  .4.F4..4..242.n0
	defb 083h,014h,040h,040h,041h,083h,00ah,043h,083h,014h,03ch,083h,03ch,03ch,083h,00ah	; a11c  ..@@A..C..<.<<..
	defb 045h,045h,040h,045h,040h,03eh,083h,06eh,040h,083h,014h,041h,041h,083h,00ah,041h	; a12c  EE@E@>.n@..AA..A
	defb 041h,043h,083h,014h,03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h	; a13c  AC..>.(>..>..@@.
	defb 00ah,03eh,040h,03eh,083h,032h,03ch,083h,00ah,03bh,03ch,03bh,037h,083h,014h,035h	; a14c  .>@>.2<..;<;7..5
	defb 035h,083h,00ah,035h,033h,035h,083h,028h,037h,083h,00ah,037h,040h,03eh,03ch,083h	; a15c  5..535.(7..7@><.
	defb 050h,03ch,083h,06eh,03ah,083h,014h,041h,041h,083h,00ah,041h,041h,043h,083h,014h	; a16c  P<.n:..AA..AAC..
	defb 03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h,00ah,03eh,040h,03eh	; a17c  >.(>..>..@@..>@>
	defb 083h,032h,03ch,083h,00ah,045h,040h,03ch,040h,083h,014h,041h,041h,083h,00ah,045h	; a18c  .2<..E@<@..AA..E
	defb 047h,045h,083h,028h,043h,083h,00ah,043h,043h,045h,047h,083h,050h,03ch,083h,05ah	; a19c  GE.(C..CCEG.P<.Z
	defb 03ah,08ch,083h,00ah,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h	; a1ac  :......$$....$..
	defb 005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h	; a1bc  .$$...$...$$...$
	defb 018h,083h,005h,013h,013h,083h,00ah,015h,017h,015h,083h,005h,021h,021h,015h,015h	; a1cc  ............!!..
	defb 083h,00ah,021h,015h,083h,005h,021h,021h,083h,00ah,015h,021h,083h,005h,015h,015h	; a1dc  ..!...!!...!....
	defb 015h,021h,021h,015h,015h,083h,00fh,021h,083h,00ah,015h,021h,015h,08ch,083h,00ah	; a1ec  .!!....!...!....
	defb 011h,083h,005h,01dh,01dh,011h,011h,083h,00ah,01dh,011h,083h,005h,01dh,01dh,083h	; a1fc  ................
	defb 00ah,011h,01dh,013h,083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h	; a20c  ................
	defb 01fh,01fh,083h,00ah,013h,01fh,010h,083h,005h,01ch,01ch,010h,01ch,083h,00ah,010h	; a21c  ................
	defb 010h,083h,005h,01ch,01ch,083h,00ah,010h,01ch,015h,083h,005h,021h,021h,083h,00ah	; a22c  ............!!..
	defb 015h,021h,015h,083h,005h,021h,021h,013h,01fh,083h,00ah,013h,00eh,083h,005h,01ah	; a23c  .!...!!.........
	defb 01ah,00eh,00eh,083h,00ah,01ah,00eh,083h,005h,01ah,01ah,083h,00ah,00eh,01ah,013h	; a24c  ................
	defb 083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h,01fh,01fh,083h,00ah	; a25c  ................
	defb 013h,01fh,018h,083h,005h,024h,024h,018h,024h,083h,00ah,024h,018h,083h,005h,024h	; a26c  .....$$.$..$...$
	defb 024h,083h,00ah,018h,01ch,024h,083h,005h,018h,024h,083h,00ah,024h,018h,024h,083h	; a27c  $....$...$..$.$.
	defb 005h,018h,018h,024h,018h,083h,00ah,024h,08ch,083h,00ah,086h,000h,081h,001h,00ch	; a28c  ...$...$........
	defb 084h,081h,008h,00ch,084h,081h,001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch	; a29c  ................
	defb 084h,081h,008h,00ch,083h,005h,084h,00ch,083h,00ah,081h,001h,00ch,081h,008h,00ch	; a2ac  ................
	defb 083h,005h,00ch,00ch,083h,00ah,00ch,081h,001h,00ch,084h,081h,008h,00ch,084h,081h	; a2bc  ................
	defb 001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch,081h,008h,00ch,00ch,084h,00ch	; a2cc  ................
	defb 083h,005h,00ch,00ch,00ch,00ch,00ch,00ch,08ch,083h,014h,011h,011h,011h,011h,013h	; a2dc  ................
	defb 013h,013h,083h,00ah,013h,083h,005h,013h,013h,083h,014h,011h,011h,011h,011h,013h	; a2ec  ................
	defb 013h,083h,00ah,013h,013h,015h,013h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah	; a2fc  ................
	defb 011h,083h,005h,01dh,01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h	; a30c  ................
	defb 00ah,013h,083h,005h,01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h	; a31c  ................
	defb 00ah,013h,01fh,083h,005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h	; a32c  ..........!.!.!.
	defb 083h,005h,021h,021h,083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h	; a33c  ..!!...!.!...!!.
	defb 021h,021h,021h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; a34c  !!!.............
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; a35c  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; a36c  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; a37c  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; a38c  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; a39c  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; a3ac  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; a3bc  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; a3cc  ................
	defb 005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h,083h,005h,021h,021h	; a3dc  ......!.!.!...!!
	defb 083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h,021h,021h,021h,08ch	; a3ec  ...!.!...!!.!!!.
	defb 083h,014h,084h,035h,083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h	; a3fc  ...5..5..5..44..
	defb 032h,083h,046h,032h,083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h	; a40c  2.F2..5..579.(7.
	defb 00ah,03bh,083h,014h,03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h	; a41c  .;..<.(;..55..55
	defb 037h,083h,014h,03bh,083h,032h,037h,083h,00ah,03ch,03bh,039h,083h,005h,03bh,083h	; a42c  7..;.27..<;9..;.
	defb 00fh,03ch,083h,00ah,03bh,037h,083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,039h	; a43c  .<..;7..;..<..;9
	defb 083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,037h,083h,01eh,034h,083h,014h,035h	; a44c  ..;..<..;7..4..5
	defb 083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h,032h,083h,046h,032h	; a45c  ..5..5..44..2.F2
	defb 083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h,00ah,03bh,083h,014h	; a46c  ..5..579.(7..;..
	defb 03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h,039h,03bh,03ch,083h	; a47c  <.(;..55..559;<.
	defb 032h,03eh,083h,00ah,045h,040h,03eh,083h,005h,040h,083h,00fh,045h,083h,00ah,040h	; a48c  2>..E@>..@..E..@
	defb 03eh,083h,005h,03ch,083h,00fh,045h,083h,00ah,040h,03eh,083h,005h,040h,083h,02dh	; a49c  >..<..E..@>..@.-
	defb 045h,08ch	; a4ac

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_1: Partitura de la voz 1
;   0xa4ae..0xa4d1  (35 bytes)
DATA_partitura_de_la_voz_1:
	defb 085h,064h,080h,006h,08dh,00ch,08bh,000h,08bh,000h,08bh,006h,08bh,009h,08bh,009h	; a4ae  .d..............
	defb 08bh,00ah,08bh,00ah,08bh,002h,08bh,009h,08bh,009h,08bh,00ah,08bh,00ah,08bh,00ch	; a4be  ................
	defb 08bh,002h,082h	; a4ce

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_2: Partitura de la voz 2
;   0xa4d1..0xa568  (151 bytes)
DATA_partitura_de_la_voz_2:
	defb 085h,064h,080h,00eh,08dh,000h,08bh,001h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; a4d1  .d..............
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; a4e1  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; a4f1  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; a501  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,00bh,08bh,003h,08bh,003h,08bh,003h	; a511  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; a521  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; a531  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,001h,08bh,003h,08bh,003h	; a541  ................
	defb 08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h	; a551  ................
	defb 08bh,003h,08bh,004h,08bh,00bh,082h	; a561

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_3: Partitura de la voz 3
;   0xa568..0xa57f  (23 bytes)
DATA_partitura_de_la_voz_3:
	defb 085h,064h,080h,009h,08dh,000h,08bh,002h,08bh,005h,08bh,007h,08bh,008h,08bh,002h	; a568  .d..............
	defb 08bh,008h,08bh,00dh,08bh,002h,082h	; a578

; ======================================================================
; CODIGO 0xa57f..0xa595  (22 bytes)
; ======================================================================


prepara_la_interrupcion:		; Prepara la interrupcion
	xor a			;a57f   ; A a cero, para si corren los relojes
	ld (01852h),a		;a580   ; guarda si corren los relojes
	ld a,0c3h		;a583
	ld hl,01207h		;a585   ; la rutina: musica, relojes, pedales y, si la vista esta lista, a la pantalla
	ld (00038h),a		;a588
	ld (00039h),hl		;a58b
	im 1		;a58e
	call calla_las_tres_voces		;a590   ; calla las tres voces
	ei			;a593   ; vuelven las interrupciones, y con ellas la musica
	ret			;a594   ; fin de prepara_la_interrupcion

; ----------------------------------------------------------------------
; DATOS lineas_de_la_pantalla_del_spectrum: Se rellenan al empezar
;   0xa595..0xa5a0  (11 bytes)
DATA_lineas_de_la_pantalla_del_spectrum:
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a595  ...........
