; ==========================================================================
; TOUR 91 - MSX (Topo Soft) - el menu y los adversarios
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01000


; ----------------------------------------------------------------------
; DATOS opciones: El mando, que se corre y las seis teclas; las etapas las
;   leen aqui
;   0x1000..0x1021  (33 bytes)
DATA_opciones:
	defb 000h,000h,0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h,0f3h,020h,000h,000h	; 1000  .....@.@... . ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1010  ................
	defb 000h	; 1020

; ----------------------------------------------------------------------
; DATOS nombres: Los ocho corredores y el tuyo, de ocho letras
;   0x1021..0x1069  (72 bytes)
DATA_nombres:
	defb 04ah,04fh,055h,052h,04fh,04eh,020h,020h,042h,045h,052h,05ah,04fh,053h,041h,020h	; 1021  JOURON  BERZOSA 
	defb 047h,041h,04ch,04ch,045h,047h,04fh,020h,052h,055h,049h,05ah,020h,020h,020h,020h	; 1031  GALLEGO RUIZ    
	defb 056h,045h,052h,044h,045h,053h,020h,020h,041h,04ch,056h,041h,052h,045h,05ah,020h	; 1041  VERDES  ALVAREZ 
	defb 043h,041h,053h,054h,049h,04ch,04ch,04fh,043h,04fh,052h,04fh,04eh,045h,04ch,020h	; 1051  CASTILLOCORONEL 
	defb 045h,04ch,020h,050h,052h,04fh,054h,041h	; 1061  EL PROTA

; ----------------------------------------------------------------------
; DATOS puestos_en_el_llano: Quien es el primero, el segundo...; lo mira cada
;   etapa
;   0x1069..0x1075  (12 bytes)
DATA_puestos_en_el_llano:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,000h,000h,000h,000h	; 1069  ............

; ----------------------------------------------------------------------
; DATOS puestos_en_la_contrarreloj: Puestos en la contrarreloj
;   0x1075..0x107d  (8 bytes)
DATA_puestos_en_la_contrarreloj:
	defb 001h,002h,003h,004h,005h,006h,007h,008h	; 1075  ........

; ----------------------------------------------------------------------
; DATOS puestos_en_la_subida: Puestos en la subida
;   0x107d..0x1089  (12 bytes)
DATA_puestos_en_la_subida:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,000h,000h,000h,000h	; 107d  ............

; ----------------------------------------------------------------------
; DATOS puestos_en_la_final: Puestos en la final
;   0x1089..0x1200  (375 bytes)
DATA_puestos_en_la_final:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 1089  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1099  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 10a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,042h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 10f9  .......B........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1109  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1119  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1129  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1139  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1149  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1159  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1169  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1179  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1189  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1199  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 11a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,01ah,016h,01ah,016h,01ah,016h,0f2h,09eh	; 11b9  ................
	defb 0feh,003h,08bh,09eh,093h,09eh,044h,000h,054h,000h,062h,099h,01eh,012h,0f2h,025h	; 11c9  ......D.T.b....%
	defb 051h,026h,0feh,0f7h,001h,000h,010h,093h,002h,001h,01eh,000h,0c7h,0b6h,0aeh,053h	; 11d9  Q&.............S
	defb 02ch,020h,070h,026h,041h,0b3h,008h,001h,025h,0b3h,010h,093h,008h,001h,010h,092h	; 11e9  , p&A...%.......
	defb 0c1h,024h,0ebh,01ah,054h,000h,000h	; 11f9

; ======================================================================
; CODIGO 0x1200..0x1203  (3 bytes)
; ======================================================================


entrada:		; Lo que llama el lector
	jp empieza		;1200   ; prepara la pantalla, la musica y el menu

; ----------------------------------------------------------------------
; DATOS entrada_de_los_textos_sin_usar: Entrada de los textos sin usar
;   0x1203..0x1206  (3 bytes)
DATA_entrada_de_los_textos_sin_usar:
	defb 0c3h,0cch,013h	; 1203

; ======================================================================
; CODIGO 0x1206..0x1295  (143 bytes)
; ======================================================================


linea_de_debajo:		; HL, en la VRAM con las casillas por columnas
	inc l			;1206
	ld a,l			;1207
	and 03fh		;1208   ; A: solo los bits de 0x3F
	ret nz			;120a   ; sale de linea_de_debajo si no es cero
	ld a,l			;120b
	sub 040h		;120c   ; A - 0x40
	ld l,a			;120e
	ld a,h			;120f
	add a,008h		;1210   ; A + 8
	ld h,a			;1212
	ret			;1213   ; fin de linea_de_debajo
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1214   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1215
	and 0f8h		;1216   ; A: solo los bits de 0xF8
	ld l,a			;1218
	ld h,000h		;1219   ; H a cero, para multiplicar solo L
	add hl,hl			;121b   ; HL x 2, y quedan 2
	add hl,hl			;121c   ; HL x 2, y quedan 1
	add hl,hl			;121d   ; HL x 2, y ya esta
	ld a,b			;121e
	and 03fh		;121f   ; A: solo los bits de 0x3F
	or l			;1221
	ld l,a			;1222
	ld a,b			;1223
	and 0c0h		;1224   ; A: solo los bits de 0xC0
	rrca			;1226   ; A: gira a la derecha
	rrca			;1227   ; A: gira a la derecha
	rrca			;1228   ; A: gira a la derecha
	or h			;1229   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;122a
	pop af			;122b   ; A y banderas otra vez, como en 0x1214
	ret			;122c   ; fin de casilla_a_vram
pega_un_dibujo:		; Puntos y colores
	push af			;122d   ; guarda A y banderas mientras llama a casilla_a_vram y color_del_msx
	push hl			;122e   ; guarda HL mientras llama a casilla_a_vram
	push bc			;122f   ; guarda BC mientras llama a casilla_a_vram
	ld c,e			;1230
	sla c		;1231   ; C: x 2
	sla c		;1233   ; C: x 2
	sla c		;1235   ; C: x 2
	ld b,d			;1237
	sla b		;1238   ; B: x 2
	sla b		;123a   ; B: x 2
	sla b		;123c   ; B: x 2
	call casilla_a_vram		;123e   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;1241
	add a,020h		;1242   ; A + 0x20
	ld h,a			;1244
	ex de,hl			;1245   ; HL pasa a DE, y al reves
	pop bc			;1246   ; BC otra vez, como en 0x122F
	pop hl			;1247   ; HL otra vez, como en 0x122E
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;1248   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;1249   ; guarda DE mientras llama a color_del_msx y llena_la_vram
una_casilla_del_dibujo:		; Una casilla del dibujo
	push bc			;124a   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;124b   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;124c   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;124f   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1250
	call llena_la_vram		;1253   ; BC bytes con el valor de A
	ld bc,00040h		;1256   ; 64: para sumarlo
	add hl,bc			;1259   ; HL + 64: para sumarlo
	ex de,hl			;125a   ; HL pasa a DE, y al reves
	inc hl			;125b   ; HL al byte siguiente, para la proxima
	pop bc			;125c   ; BC otra vez, como en 0x124A
	dec c			;125d
	jp nz,una_casilla_del_dibujo		;125e   ; no: una casilla del dibujo
	pop de			;1261   ; DE otra vez: HL, en la VRAM con las casillas por columnas
	ld bc,00007h		;1262   ; 7: para sumarlo
	ex de,hl			;1265   ; HL pasa a DE, y al reves
	add hl,bc			;1266   ; HL + 7: para sumarlo
	call linea_de_debajo		;1267   ; HL, en la VRAM con las casillas por columnas
	ex de,hl			;126a   ; HL pasa a DE: HL, en la VRAM con las casillas por columnas
	pop bc			;126b   ; BC otra vez, como en 0x1248
	djnz colores_de_un_dibujo		;126c   ; repite desde 0x1248, B vueltas: el color del Spectrum que hay en A
	pop af			;126e   ; A y banderas otra vez, como en 0x122D
	ret			;126f   ; fin de una_casilla_del_dibujo
dibujo_de_un_color:		; B y C, en casillas; D y E, el tamano
	push hl			;1270   ; guarda HL, que saldra en DE
	call casilla_a_vram		;1271   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;1274
	ld c,e			;1275
	add a,a			;1276   ; de casillas a lineas
	add a,a			;1277   ; de casillas a lineas
	add a,a			;1278   ; de casillas a lineas
	ld b,a			;1279
	pop de			;127a   ; DE, con lo que habia en HL
una_linea_del_dibujo:		; Una linea del dibujo
	push bc			;127b   ; guarda BC mientras llama a un_byte_a_vram y linea_de_debajo
	push hl			;127c   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;127d
un_byte_del_dibujo:		; Un byte del dibujo
	push bc			;127f   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;1280   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;1281   ; A, en HL
	ld c,040h		;1284
	add hl,bc			;1286   ; HL + BC
	inc de			;1287   ; DE al byte siguiente, para la proxima
	pop bc			;1288   ; BC otra vez: HL, en la VRAM con las casillas por columnas
	dec c			;1289
	jp nz,un_byte_del_dibujo		;128a   ; no: un byte del dibujo
	pop hl			;128d   ; HL otra vez: HL, en la VRAM con las casillas por columnas
	call linea_de_debajo		;128e   ; HL, en la VRAM con las casillas por columnas
	pop bc			;1291   ; BC otra vez, como en 0x127B
	djnz una_linea_del_dibujo		;1292   ; repite desde 0x127B, B vueltas
	ret			;1294   ; fin de un_byte_del_dibujo

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1295: Un trozo de programa que nadie ejecuta
;   0x1295..0x12c8  (51 bytes)
DATA_trozo_sin_usar_1295:
	defb 0cdh,014h,012h,0ebh,0ddh,07eh,000h,0ddh,023h,0feh,0ffh,0c8h,0d5h,06fh,026h,000h	; 1295  .....~..#....o&.
	defb 001h,0c6h,015h,0d6h,010h,06fh,029h,029h,029h,029h,025h,025h,009h,001h,010h,000h	; 12a5  .....o))))%%....
	defb 0cdh,03eh,021h,0e1h,001h,040h,000h,009h,0ebh,018h,0d9h,0cdh,0c8h,012h,032h,0c7h	; 12b5  .>!..@........2.
	defb 012h,0c9h,000h	; 12c5

; ======================================================================
; CODIGO 0x12c8..0x1339  (113 bytes)
; ======================================================================


mira_el_mando:		; Un bit por direccion: derecha, izquierda, abajo, arriba, fuego y pausa
	ld a,(01000h)		;12c8   ; si se juega con joystick
	and a			;12cb   ; es cero? (si se juega con joystick)
	jr z,mira_el_teclado		;12cc   ; si: las cinco teclas elegidas
	jp lee_el_joystick		;12ce   ; lee el joystick
mira_el_teclado:		; Las cinco teclas elegidas
	ld ix,01002h		;12d1   ; las teclas elegidas
	ld e,000h		;12d5
	ld b,005h		;12d7   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;12d9   ; IX, su fila y su bit
	jr nz,tecla_sin_pulsar		;12dc   ; no: tecla sin pulsar
	scf			;12de   ; acarreo: mira_las_cinco dice que no
	rl e		;12df   ; E: a la izquierda, con el acarreo
	jp tecla_siguiente		;12e1   ; tecla siguiente
tecla_sin_pulsar:		; Tecla sin pulsar
	and a			;12e4   ; mira si A es cero
	rl e		;12e5   ; E: a la izquierda, con el acarreo
tecla_siguiente:		; Tecla siguiente
	inc ix		;12e7   ; IX al byte siguiente: la tecla de la pausa
	inc ix		;12e9   ; IX al byte siguiente: la tecla de la pausa
	djnz mira_las_cinco		;12eb   ; repite desde 0x12D9, 5 vueltas: IX, su fila y su bit
lee_la_tecla_de_las_granadas:		; Va aparte, y vale con teclado y con joystick
	ld ix,0100ch		;12ed   ; la tecla de la pausa
	call mira_una_tecla		;12f1   ; IX, su fila y su bit
	jr nz,guarda_los_mandos		;12f4   ; no: guarda los mandos
	set 5,e		;12f6   ; pone el bit 5 de E
guarda_los_mandos:		; Guarda los mandos
	ld a,e			;12f8
	ret			;12f9   ; fin de guarda_los_mandos
mira_una_tecla:		; IX, su fila y su bit
	ld a,(ix+000h)		;12fa   ; la fila
	out (0aah),a		;12fd   ; que fila del teclado
	in a,(0a9h)		;12ff   ; la fila del teclado
	and (ix+001h)		;1301   ; el bit
	ret			;1304   ; fin de mira_una_tecla
lee_el_joystick:		; Lee el joystick
	ld a,007h		;1305
	out (0a0h),a		;1307   ; elige el registro del PSG
	in a,(0a2h)		;1309   ; lee del PSG
	or 0c0h		;130b   ; A, con los bits de 0xC0 puestos
	push af			;130d   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;130e
	out (0a0h),a		;1310   ; elige el registro del PSG
	pop af			;1312   ; A y banderas otra vez: su valor
	out (0a1h),a		;1313   ; su valor
	ld a,00eh		;1315
	out (0a0h),a		;1317   ; elige el registro del PSG
	in a,(0a2h)		;1319   ; lee del PSG
	ld e,000h		;131b
	rra			;131d   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_abajo		;131e   ; si: joystick abajo
	set 3,e		;1320   ; pone el bit 3 de E
joystick_abajo:		; Joystick abajo
	rra			;1322   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_izquierda		;1323   ; si: joystick izquierda
	set 2,e		;1325   ; pone el bit 2 de E
joystick_izquierda:		; Joystick izquierda
	rra			;1327   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_derecha		;1328   ; si: joystick derecha
	set 1,e		;132a   ; pone el bit 1 de E
joystick_derecha:		; Joystick derecha
	rra			;132c   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,joystick_disparo		;132d   ; si: joystick disparo
	set 0,e		;132f   ; pone el bit 0 de E
joystick_disparo:		; Joystick disparo
	rra			;1331   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,junta_la_pausa		;1332   ; si: junta la pausa
	set 4,e		;1334   ; pone el bit 4 de E
junta_la_pausa:		; Junta la pausa
	ld a,e			;1336
	jr lee_la_tecla_de_las_granadas		;1337   ; va aparte, y vale con teclado y con joystick

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1339: Trozo sin usar 1339
;   0x1339..0x133f  (6 bytes)
DATA_trozo_sin_usar_1339:
	defb 0cdh,054h,013h,028h,0fbh,0c9h	; 1339

; ======================================================================
; CODIGO 0x133f..0x1345  (6 bytes)
; ======================================================================


espera_que_suelten:		; Todas
	call hay_alguna_tecla		;133f   ; mira las nueve filas
	jr nz,espera_que_suelten		;1342   ; no: todas
	ret			;1344   ; fin de espera_que_suelten

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1345: Trozo sin usar 1345
;   0x1345..0x1354  (15 bytes)
DATA_trozo_sin_usar_1345:
	defb 0c5h,04fh,0f3h,0dbh,0aah,0e6h,0f0h,081h,0d3h,0aah,0dbh,0a9h,0fbh,0c1h,0c9h	; 1345  .O.............

; ======================================================================
; CODIGO 0x1354..0x140e  (186 bytes)
; ======================================================================


hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;1354
mira_una_fila_de_teclas:		; Mira una fila de teclas
	in a,(0aah)		;1356   ; que fila del teclado
	and 0f0h		;1358   ; A: solo los bits de 0xF0
	add a,c			;135a
	out (0aah),a		;135b   ; que fila del teclado
	in a,(0a9h)		;135d   ; la fila del teclado
	cp 0ffh		;135f   ; es 0xFF? (la fila del teclado)
	ret nz			;1361   ; sale de mira_una_fila_de_teclas si no es igual (la fila del teclado)
	inc c			;1362
	ld a,009h		;1363
	cp c			;1365
	ret z			;1366   ; sale de mira_una_fila_de_teclas si es igual
	jr mira_una_fila_de_teclas		;1367   ; mira una fila de teclas
una_letra:		; Sus ocho puntos y su color
	push hl			;1369   ; guarda HL, que saldra en DE
	ld de,01286h		;136a
	cp 041h		;136d   ; 0x41?
	jr nc,letra_a_la_vram		;136f   ; no: letra a la vram
	ld de,01576h		;1371
	cp 020h		;1374   ; 0x20?
	jr z,letra_a_la_vram		;1376   ; si: letra a la vram
	ld de,0128eh		;1378   ; 4750: para sumarlo
letra_a_la_vram:		; Letra a la vram
	ld l,a			;137b
	ld h,000h		;137c   ; H a cero, para multiplicar solo L
	add hl,hl			;137e   ; HL x 2, y quedan 2
	add hl,hl			;137f   ; HL x 2, y quedan 1
	add hl,hl			;1380   ; HL x 2, y ya esta
	add hl,de			;1381   ; HL + DE
	pop de			;1382   ; DE, con lo que habia en HL
	push de			;1383   ; guarda DE, que saldra en HL
	ld bc,00008h		;1384
	call copia_a_vram_2		;1387   ; BC bytes de HL a DE
	exx			;138a   ; cambia al otro juego de registros
	push bc			;138b   ; guarda BC: hace falta para otra cosa
	exx			;138c   ; vuelve a los de antes
	pop bc			;138d   ; BC otra vez, como en 0x138B
	pop hl			;138e   ; HL, con lo que habia en DE
	ld a,h			;138f
	add a,020h		;1390   ; A + 0x20
	ld h,a			;1392
	ld a,c			;1393
	call color_del_msx		;1394   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1397
	call llena_la_vram		;139a   ; BC bytes con el valor de A
	ret			;139d   ; fin de letra_a_la_vram
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;139e   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;13a1   ; lee el byte que toca
	exx			;13a2   ; cambia al otro juego de registros
	ld c,a			;13a3
	exx			;13a4   ; vuelve a los de antes
	inc de			;13a5   ; DE al byte siguiente, que es el que toca
letra_siguiente:		; Letra siguiente
	ld a,(de)			;13a6   ; lee el byte que toca
	res 7,a		;13a7   ; quita el bit 7 de A
	push hl			;13a9   ; guarda HL mientras llama a una_letra
	push de			;13aa   ; guarda DE mientras llama a una_letra
	call una_letra		;13ab   ; sus ocho puntos y su color
	pop de			;13ae   ; DE otra vez, como en 0x13AA
	pop hl			;13af   ; HL otra vez, como en 0x13A9
	ld bc,00040h		;13b0   ; 64: para sumarlo
	ld a,h			;13b3
	or 007h		;13b4   ; A, con los bits de 7 puestos
	add hl,bc			;13b6   ; HL + 64: para sumarlo
	cp h			;13b7   ; A, contra 64: para sumarlo, byte alto
	jr nc,mira_si_acaba_el_texto		;13b8   ; no: mira si acaba el texto
	res 6,l		;13ba   ; quita el bit 6 de 64: para sumarlo, byte bajo
	res 7,l		;13bc   ; quita el bit 7 de 64: para sumarlo, byte bajo
	and 018h		;13be   ; A: solo los bits de 0x18
	ld h,a			;13c0
	ld a,008h		;13c1
	add a,l			;13c3
	ld l,a			;13c4
mira_si_acaba_el_texto:		; Mira si acaba el texto
	ld a,(de)			;13c5   ; lee el byte que toca
	inc de			;13c6   ; DE al byte siguiente, para la proxima
	bit 7,a		;13c7   ; bit 7 de A?
	jr z,letra_siguiente		;13c9   ; no: letra siguiente
	ret			;13cb   ; fin de mira_si_acaba_el_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;13cc
	cp 0ffh		;13cf   ; es 0xFF?
	ret z			;13d1   ; sale de escribe_los_textos si es igual
	add a,a			;13d2   ; de casillas a puntos
	add a,a			;13d3   ; de casillas a puntos
	add a,a			;13d4   ; de casillas a puntos
	ld c,a			;13d5
	ld a,(ix+001h)		;13d6
	add a,a			;13d9   ; de casillas a puntos
	add a,a			;13da   ; de casillas a puntos
	add a,a			;13db   ; de casillas a puntos
	ld b,a			;13dc
	push ix		;13dd   ; IX pasa a DE
	pop de			;13df   ; y ya esta en DE
	inc de			;13e0   ; DE al byte siguiente, para la proxima
	inc de			;13e1   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;13e2   ; el color, y letras hasta la que lleva el bit 7
	push de			;13e5   ; DE pasa a IX
	pop ix		;13e6   ; y ya esta en IX
	jr escribe_los_textos		;13e8   ; columna, linea y texto, hasta un 0xFF
pantalla_en_negro:		; Pantalla en negro
	xor a			;13ea   ; A a cero, para el color del Spectrum que hay en A, traducido
	call color_del_msx		;13eb   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;13ee
	ld bc,01800h		;13f1
	call llena_la_vram		;13f4   ; BC bytes con el valor de A
	ld hl,00000h		;13f7
	ld a,h			;13fa
	ld bc,01800h		;13fb
	call llena_la_vram		;13fe   ; BC bytes con el valor de A
	ld hl,01b00h		;1401
	call quita_los_sprites		;1404   ; para el VDP en el primero que toque
	ret			;1407   ; fin de pantalla_en_negro
quita_los_sprites:		; Para el VDP en el primero que toque
	ld a,0d0h		;1408
	call un_byte_a_vram		;140a   ; A, en HL
	ret			;140d   ; fin de quita_los_sprites

; ----------------------------------------------------------------------
; DATOS letras: Las cifras y el alfabeto, ocho bytes cada una
;   0x140e..0x1686  (632 bytes)
DATA_letras:
	defb 000h,07ch,0c6h,0a6h,0d6h,0cah,0c6h,07ch,000h,018h,038h,018h,018h,018h,018h,07eh	; 140e  .|.....|..8....~
	defb 000h,07ch,0c6h,006h,03ch,060h,0c2h,0feh,000h,07ch,0c6h,006h,03ch,006h,0c6h,07ch	; 141e  .|..<`...|..<..|
	defb 000h,01ch,03ch,06ch,0cch,0feh,00ch,01eh,000h,0feh,0c2h,0c0h,0fch,006h,0c6h,07ch	; 142e  ..<l...........|
	defb 000h,07ch,0c6h,0c0h,0fch,0c6h,0c6h,07ch,000h,0feh,086h,00ch,018h,030h,030h,030h	; 143e  .|.....|.....000
	defb 000h,07ch,0c6h,0c6h,07ch,0c6h,0c6h,07ch,000h,07ch,0c6h,0c6h,07eh,006h,0c6h,07ch	; 144e  .|..|..|.|..~..|
	defb 000h,000h,000h,018h,018h,000h,018h,018h,000h,000h,000h,000h,000h,018h,018h,000h	; 145e  ................
	defb 000h,026h,055h,045h,046h,045h,055h,025h,000h,059h,09ah,09ah,052h,052h,052h,091h	; 146e  .&UEFEU%.Y..RRR.
	defb 000h,022h,055h,044h,022h,011h,055h,022h,000h,022h,055h,044h,042h,041h,055h,022h	; 147e  ."UD".U"."UDBAU"
	defb 000h,07ch,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,000h,0fch,066h,066h,07ch,066h,066h,0fch	; 148e  .|........ff|ff.
	defb 000h,03ch,066h,0c0h,0c0h,0c0h,066h,03ch,000h,0f8h,06ch,066h,066h,066h,06ch,0f8h	; 149e  .<f...f<..lfffl.
	defb 000h,0feh,062h,068h,078h,068h,062h,0feh,000h,0feh,062h,068h,078h,068h,060h,0f0h	; 14ae  ..bhxhb...bhxh`.
	defb 000h,03ch,066h,0c0h,0c0h,0ceh,066h,03ch,000h,0e6h,066h,066h,07eh,066h,066h,0e6h	; 14be  .<f...f<..ff~ff.
	defb 000h,03ch,018h,018h,018h,018h,018h,03ch,000h,01eh,00ch,00ch,00ch,0cch,0cch,078h	; 14ce  .<.....<.......x
	defb 000h,0e6h,066h,06ch,078h,06ch,066h,0e6h,000h,0f0h,060h,060h,060h,060h,062h,0feh	; 14de  ..flxlf...````b.
	defb 000h,0c6h,0eeh,0feh,0d6h,0c6h,0c6h,0c6h,000h,0c6h,0e6h,0f6h,0deh,0ceh,0c6h,0c6h	; 14ee  ................
	defb 000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0fch,066h,066h,07ch,060h,060h,0f0h	; 14fe  .|.....|..ff|``.
	defb 000h,07ch,0c6h,0c6h,0c6h,0c2h,0cch,076h,000h,0fch,066h,066h,07ch,06ch,066h,0f6h	; 150e  .|.....v..ff|lf.
	defb 000h,07ch,0c6h,0c0h,07ch,006h,0c6h,07ch,000h,07eh,05ah,018h,018h,018h,018h,03ch	; 151e  .|..|..|.~Z....<
	defb 000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0c6h,0c6h,0c6h,0c6h,0c6h,06ch,038h	; 152e  .......|......l8
	defb 000h,0c6h,0c6h,0c6h,0d6h,0d6h,0feh,06ch,000h,0c6h,0c6h,06ch,038h,06ch,0c6h,0c6h	; 153e  .......l...l8l..
	defb 000h,066h,066h,066h,03ch,018h,018h,03ch,000h,0feh,086h,00ch,018h,030h,062h,0feh	; 154e  .fff<..<.....0b.
	defb 000h,010h,030h,07eh,0feh,07eh,030h,010h,000h,000h,04ah,0aah,0ach,0aah,0aah,04ah	; 155e  ..0~.~0...J....J
	defb 000h,07ch,0c6h,0bah,0a2h,0bah,0c6h,07ch,000h,0c6h,0ceh,01ch,038h,070h,0e6h,0c6h	; 156e  .|.....|....8p..
	defb 0feh,000h,0c6h,0e6h,0f6h,0deh,0ceh,0c6h,000h,000h,000h,00fh,008h,008h,008h,008h	; 157e  ................
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0f0h,010h,010h,010h,010h	; 158e  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; 159e  ................
	defb 008h,008h,008h,00fh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h	; 15ae  ................
	defb 010h,010h,010h,0f0h,000h,000h,000h,000h,000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h	; 15be  .........|......
	defb 000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,000h,000h,010h,030h,030h,030h,030h,010h	; 15ce  .......|...0000.
	defb 000h,010h,030h,030h,030h,030h,010h,000h,000h,07ch,03ah,006h,006h,006h,006h,03ah	; 15de  ..0000...|:....:
	defb 07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,000h,07ch,03ah,006h,006h,006h,006h,03ah	; 15ee  |......|.|:....:
	defb 07ch,03ah,006h,006h,006h,006h,03ah,07ch,000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah	; 15fe  |:....:|........
	defb 07ch,03ah,006h,006h,006h,006h,002h,000h,000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h	; 160e  |:.......|......
	defb 07ch,03ah,006h,006h,006h,006h,03ah,07ch,000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h	; 161e  |:....:|.|......
	defb 07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,000h,07ch,03ah,006h,006h,006h,006h,002h	; 162e  |......|.|:.....
	defb 000h,002h,006h,006h,006h,006h,002h,000h,000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah	; 163e  .........|......
	defb 07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah	; 164e  |......|.|......
	defb 07ch,03ah,006h,006h,006h,006h,03ah,07ch,000h,000h,000h,000h,018h,018h,000h,000h	; 165e  |:....:|........
	defb 000h,000h,018h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 166e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 167e  ........

; ======================================================================
; CODIGO 0x1686..0x1695  (15 bytes)
; ======================================================================


al_azar:		; Con el registro R
	push hl			;1686   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(01695h)		;1687   ; la semilla del azar
	ld a,r		;168a   ; un numero al azar: el registro R
	rrca			;168c   ; un numero al azar: gira a la derecha
	adc a,l			;168d   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;168e   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;168f   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (01695h),hl		;1690   ; guarda la semilla del azar
	pop hl			;1693   ; HL otra vez, como en 0x1686
	ret			;1694   ; fin de al_azar

; ----------------------------------------------------------------------
; DATOS semilla_del_azar: Semilla del azar
;   0x1695..0x1716  (129 bytes)
DATA_semilla_del_azar:
	defb 000h,012h,0d5h,0c5h,02ah,0bdh,016h,07dh,0b4h,020h,009h,021h,014h,0bch,022h,0bdh	; 1695  ....*..}. .!..".
	defb 016h,0c1h,0d1h,0c9h,001h,0edh,043h,0cdh,0cbh,016h,0ebh,0a7h,0edh,052h,030h,001h	; 16a5  ......C......R0.
	defb 023h,022h,0bdh,016h,07dh,0c1h,0d1h,0c9h,000h,000h,0e5h,02ah,0c9h,016h,023h,022h	; 16b5  #"..}......*..#"
	defb 0c9h,016h,0e1h,0c9h,000h,000h,0ddh,0e5h,0ebh,078h,006h,010h,0ddh,021h,000h,000h	; 16c5  .........x...!..
	defb 021h,000h,000h,0ddh,029h,0edh,06ah,0cbh,011h,017h,030h,009h,0ddh,019h,0d5h,011h	; 16d5  !...).j...0.....
	defb 000h,000h,0edh,05ah,0d1h,010h,0ech,0ddh,0e5h,0d1h,0ebh,0ddh,0e1h,03eh,0ffh,038h	; 16e5  ...Z.........>.8
	defb 001h,03ch,032h,08ah,019h,0c9h,0cdh,014h,012h,0ebh,079h,0e6h,007h,021h,00eh,017h	; 16f5  .<2.......y..!..
	defb 085h,06fh,07ch,0ceh,000h,067h,07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h	; 1705  .o|..g~...@ ....
	defb 001h	; 1715

; ======================================================================
; CODIGO 0x1716..0x174c  (54 bytes)
; ======================================================================


lee_todo_el_teclado:		; Las nueve filas, y los dos joysticks
	di			;1716   ; sin interrupciones mientras: el teclado leido
	ld hl,0174ch		;1717   ; el teclado leido
	ld c,000h		;171a
una_fila:		; Una fila
	in a,(0aah)		;171c   ; que fila del teclado
	and 0f0h		;171e   ; A: solo los bits de 0xF0
	add a,c			;1720
	out (0aah),a		;1721   ; que fila del teclado
	in a,(0a9h)		;1723   ; la fila del teclado
	ld (hl),a			;1725   ; lo guarda en el teclado leido
	inc hl			;1726   ; HL al byte siguiente de el teclado leido
	inc c			;1727
	ld a,c			;1728
	cp 009h		;1729   ; 9?
	jr c,una_fila		;172b   ; si: una fila
	ld bc,0af03h		;172d
	call un_joystick		;1730   ; un joystick
	ld bc,0df4ch		;1733
un_joystick:		; Un joystick
	ld a,00fh		;1736
	out (0a0h),a		;1738   ; elige el registro del PSG
	in a,(0a2h)		;173a   ; lee del PSG
	and b			;173c
	or c			;173d
	out (0a1h),a		;173e   ; su valor
	ld a,00eh		;1740   ; 0x0E, para guardarlo donde apunta HL
	out (0a0h),a		;1742   ; elige el registro del PSG
	in a,(0a2h)		;1744   ; lee del PSG
	or 0c0h		;1746   ; A, con los bits de 0xC0 puestos
	ld (hl),a			;1748   ; lo guarda donde apunta HL: elige el registro del PSG
	inc hl			;1749   ; HL al byte siguiente, para la proxima
	ei			;174a   ; vuelven las interrupciones, y con ellas la musica
	ret			;174b   ; fin de un_joystick

; ----------------------------------------------------------------------
; DATOS teclado_leido: Nueve filas y dos joysticks
;   0x174c..0x1758  (12 bytes)
DATA_teclado_leido:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 174c  ............

; ======================================================================
; CODIGO 0x1758..0x179d  (69 bytes)
; ======================================================================


que_tecla_se_pulsa:		; Su letra en A; si no hay ninguna, NZ
	push ix		;1758   ; guarda IX mientras llama a lee_todo_el_teclado
	call lee_todo_el_teclado		;175a   ; las nueve filas, y los dos joysticks
	ld ix,0174ch		;175d   ; el teclado leido
	ld b,00bh		;1761   ; 11 vueltas
empieza_una_fila:		; Empieza una fila
	ld de,00880h		;1763
una_tecla:		; Una tecla
	ld a,(ix+000h)		;1766
	cpl			;1769
	cp e			;176a
	jr z,tecla_encontrada		;176b   ; si: tecla encontrada
	srl e		;176d   ; E: entre 2
	dec d			;176f
	jr nz,una_tecla		;1770   ; no: una tecla
	inc ix		;1772   ; IX al byte siguiente
	djnz empieza_una_fila		;1774   ; repite desde 0x1763, 11 vueltas
	ld a,0ffh		;1776
	cp 000h		;1778   ; 0?
	ld d,0ffh		;177a
	pop ix		;177c   ; IX otra vez, como en 0x1758
	ret			;177e   ; fin de una_tecla
tecla_encontrada:		; Tecla encontrada
	ld a,00ch		;177f   ; 0x0C menos B
	sub b			;1781   ; 0x0C menos B - B
	add a,a			;1782   ; ocho teclas por fila
	add a,a			;1783   ; ocho teclas por fila
	add a,a			;1784   ; ocho teclas por fila
	add a,d			;1785
	sub 009h		;1786   ; A - 9
	ld (017a3h),a		;1788   ; guarda donde esta la tecla
	ld hl,017a5h		;178b   ; la letra de cada tecla
	call suma_a_hl		;178e   ; HL + A, sin tocar otros registros: la letra de cada tecla
	ld a,(017a3h)		;1791   ; donde esta la tecla
	ld d,a			;1794   ; donde esta la tecla, a D
	ld a,(hl)			;1795   ; lee el byte que toca: la tecla
	ld (017a4h),a		;1796   ; guarda la tecla
	cp a			;1799
	pop ix		;179a   ; saca IX, que se guardo antes de llegar aqui
	ret			;179c   ; fin de tecla_encontrada

; ----------------------------------------------------------------------
; DATOS suelto_179D: Suelto 179D
;   0x179d..0x179e  (1 bytes)
DATA_suelto_179D:
	defb 087h	; 179d

; ======================================================================
; CODIGO 0x179e..0x17a3  (5 bytes)
; ======================================================================


suma_a_hl:		; HL + A
	add a,l			;179e
	ld l,a			;179f
	ret nc			;17a0   ; sale de suma_a_hl si no hay acarreo
	inc h			;17a1
	ret			;17a2   ; fin de suma_a_hl

; ----------------------------------------------------------------------
; DATOS tecla_encontrada_en: Tecla encontrada en
;   0x17a3..0x17a5  (2 bytes)
DATA_tecla_encontrada_en:
	defb 000h,000h	; 17a3

; ----------------------------------------------------------------------
; DATOS letra_de_cada_tecla: Letra de cada tecla
;   0x17a5..0x1800  (91 bytes)
DATA_letra_de_cada_tecla:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,05bh,05dh,03bh	; 17a5  0123456789-=\[];
	defb 07bh,07dh,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 17b5  {},./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 17c5  KLMNOPQRSTUVWXYZ
	defb 026h,03fh,03fh,03fh,03fh,061h,062h,063h,065h,066h,01bh,03fh,03fh,010h,03fh,00dh	; 17d5  &????abcef.??.?.
	defb 020h,03fh,03fh,010h,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,0ffh,0ffh,0ffh	; 17e5   ??.?????????...
	defb 03fh,03fh,03fh,03fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 17f5  ?????......

; ----------------------------------------------------------------------
; DATOS resto_1800: Resto 1800
;   0x1800..0x1811  (17 bytes)
DATA_resto_1800:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,02eh,038h,026h,000h,01eh,017h,016h,018h,00eh,008h,006h	; 1800  ......8&........
	defb 000h	; 1810

; ======================================================================
; CODIGO 0x1811..0x1860  (79 bytes)
; ======================================================================


pinta_un_recuadro:		; Se abre desde el centro; L, el color; B y C, el sitio; D y E, el tamano
	ld a,d			;1811
	sub 002h		;1812   ; A - 2
	add a,a			;1814   ; de casillas a puntos
	add a,a			;1815   ; de casillas a puntos
	add a,a			;1816   ; de casillas a puntos
	ld (01922h),a		;1817   ; guarda el alto en puntos
	srl d		;181a   ; D: entre 2
	dec d			;181c
	ld (0191fh),de		;181d   ; guarda el tamanio del recuadro
	ld a,l			;1821
	call color_del_msx		;1822   ; el color del Spectrum que hay en A, traducido
	ld l,a			;1825
	ld (0191dh),hl		;1826   ; guarda el color del recuadro
	sla c		;1829   ; C: x 2
	sla c		;182b   ; C: x 2
	sla c		;182d   ; C: x 2
	sla b		;182f   ; B: x 2
	sla b		;1831   ; B: x 2
	sla b		;1833   ; B: x 2
	ld (01923h),bc		;1835   ; guarda el sitio del recuadro
	ld c,e			;1839
	ld b,d			;183a
	inc b			;183b
ensancha_el_recuadro:		; Ensancha el recuadro
	push bc			;183c   ; guarda BC mientras llama a pausa_quitada y pinta_los_dos_bordes
	ld a,(01924h)		;183d   ; la fila del recuadro
	ld (01861h),a		;1840   ; guarda la columna del recuadro
	ld (01863h),a		;1843   ; guarda la columna del recuadro
	ld b,c			;1846
	call pausa_quitada		;1847   ; aqui iria una pausa
una_columna_del_recuadro:		; Una columna del recuadro
	push bc			;184a   ; guarda BC mientras llama a pinta_los_dos_bordes
	call pinta_los_dos_bordes		;184b   ; pinta los dos bordes
	ld a,(01861h)		;184e   ; la columna del recuadro
	add a,008h		;1851   ; la columna del recuadro + 8
	ld (01861h),a		;1853   ; guarda la columna del recuadro
	ld (01863h),a		;1856   ; guarda la columna del recuadro
	pop bc			;1859   ; BC otra vez, como en 0x184A
	djnz una_columna_del_recuadro		;185a   ; repite desde 0x184A, B vueltas: pinta los dos bordes
	pop bc			;185c   ; BC otra vez, como en 0x183C
	djnz ensancha_el_recuadro		;185d   ; repite desde 0x183C, B vueltas: la fila del recuadro
	ret			;185f   ; fin de una_columna_del_recuadro

; ----------------------------------------------------------------------
; DATOS cuentas_del_recuadro: Cuentas del recuadro
;   0x1860..0x1864  (4 bytes)
DATA_cuentas_del_recuadro:
	defb 000h,000h,000h,000h	; 1860

; ======================================================================
; CODIGO 0x1864..0x1914  (176 bytes)
; ======================================================================


pinta_los_dos_bordes:		; Pinta los dos bordes
	ld a,(01923h)		;1864   ; el sitio del recuadro
	ld (01860h),a		;1867   ; guarda la columna del borde de arriba
	ld c,a			;186a   ; el sitio del recuadro, a C
	ld a,(01922h)		;186b   ; el alto en puntos
	add a,c			;186e   ; el alto en puntos + el sitio del recuadro
	ld (01862h),a		;186f   ; guarda la columna del borde de abajo
	ld a,(01920h)		;1872   ; lo que queda por abrir
	ld b,a			;1875   ; lo que queda por abrir, a B
sube_y_baja_el_borde:		; Sube y baja el borde
	push bc			;1876   ; guarda BC mientras llama a lee_una_casilla y escribe_una_casilla
	ld bc,(01860h)		;1877   ; la columna del borde de arriba
	push bc			;187b   ; guarda BC mientras llama a lee_una_casilla
	ld a,c			;187c   ; la columna del borde de arriba, byte bajo, a A
	add a,008h		;187d   ; la columna del borde de arriba, byte bajo + 8
	ld c,a			;187f   ; la columna del borde de arriba, byte bajo, a C
	call lee_una_casilla		;1880   ; lee una casilla
	pop bc			;1883   ; BC otra vez: escribe una casilla
	call escribe_una_casilla		;1884   ; escribe una casilla
	ld bc,(01862h)		;1887   ; la columna del borde de abajo
	push bc			;188b   ; guarda BC mientras llama a lee_una_casilla
	call lee_una_casilla		;188c   ; lee una casilla
	pop bc			;188f   ; BC otra vez: escribe una casilla
	ld a,c			;1890
	add a,008h		;1891   ; A + 8
	ld c,a			;1893
	call escribe_una_casilla		;1894   ; escribe una casilla
	ld a,(01860h)		;1897   ; la columna del borde de arriba
	add a,008h		;189a   ; la columna del borde de arriba + 8
	ld (01860h),a		;189c   ; guarda la columna del borde de arriba
	ld a,(01862h)		;189f   ; la columna del borde de abajo
	sub 008h		;18a2   ; la columna del borde de abajo - 8
	ld (01862h),a		;18a4   ; guarda la columna del borde de abajo
	pop bc			;18a7   ; BC otra vez: la columna del borde de arriba
	djnz sube_y_baja_el_borde		;18a8   ; repite desde 0x1876, B vueltas: la columna del borde de arriba
	ld bc,(01860h)		;18aa   ; la columna del borde de arriba
	call casilla_a_vram		;18ae   ; de la linea B y la columna C, en puntos, a HL
	push hl			;18b1   ; guarda HL mientras llama a copia_a_vram
	ld a,(0191eh)		;18b2   ; el dibujo del recuadro
	call copia_a_vram		;18b5   ; BC bytes de HL a DE
	pop hl			;18b8   ; HL otra vez: el color del recuadro
	ld a,h			;18b9
	add a,020h		;18ba   ; A + 0x20
	ld h,a			;18bc
	ld a,(0191dh)		;18bd   ; el color del recuadro
	call copia_a_vram		;18c0   ; BC bytes de HL a DE
	ld bc,(01862h)		;18c3   ; la columna del borde de abajo
	ld a,c			;18c7   ; la columna del borde de abajo, byte bajo, a A
	add a,008h		;18c8   ; la columna del borde de abajo, byte bajo + 8
	ld c,a			;18ca   ; la columna del borde de abajo, byte bajo, a C
	call casilla_a_vram		;18cb   ; de la linea B y la columna C, en puntos, a HL
	push hl			;18ce   ; guarda HL mientras llama a copia_a_vram
	ld a,(0191eh)		;18cf   ; el dibujo del recuadro
	call copia_a_vram		;18d2   ; BC bytes de HL a DE
	pop hl			;18d5   ; HL otra vez: el color del recuadro
	ld a,h			;18d6
	add a,020h		;18d7   ; A + 0x20
	ld h,a			;18d9
	ld a,(0191dh)		;18da   ; el color del recuadro
	call copia_a_vram		;18dd   ; BC bytes de HL a DE
	ret			;18e0   ; fin de sube_y_baja_el_borde
lee_una_casilla:		; Lee una casilla
	call casilla_a_vram		;18e1   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;18e4   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;18e5   ; guarda DE, que saldra en HL
	ld hl,0192dh		;18e6   ; la casilla guardada
	ld b,008h		;18e9
	call lee_b_bytes		;18eb   ; lee b bytes
	pop hl			;18ee   ; HL, con lo que habia en DE
	ld a,h			;18ef
	add a,020h		;18f0   ; A + 0x20
	ld h,a			;18f2
	call un_byte_de_la_vram		;18f3   ; el de HL
	ld (01935h),a		;18f6   ; guarda el color guardado
	ret			;18f9   ; fin de lee_una_casilla
escribe_una_casilla:		; Escribe una casilla
	call casilla_a_vram		;18fa   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;18fd   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
	push de			;18fe   ; guarda DE, que saldra en HL
	ld hl,0192dh		;18ff   ; la casilla guardada
	ld b,008h		;1902
	call copia_b_bytes		;1904   ; copia b bytes
	pop hl			;1907   ; HL, con lo que habia en DE
	ld a,h			;1908
	add a,020h		;1909   ; A + 0x20
	ld h,a			;190b
	ld a,(01935h)		;190c   ; el color guardado
	call copia_a_vram		;190f   ; BC bytes de HL a DE
	ret			;1912   ; fin de escribe_una_casilla
pausa_quitada:		; Aqui iria una pausa: solo vuelve
	ret			;1913   ; aqui habia una pausa

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1914: Trozo sin usar 1914
;   0x1914..0x191d  (9 bytes)
DATA_trozo_sin_usar_1914:
	defb 0f5h,0dbh,099h,0a7h,0eah,015h,019h,0f1h,0c9h	; 1914  .........

; ----------------------------------------------------------------------
; DATOS datos_del_recuadro: Datos del recuadro
;   0x191d..0x192d  (16 bytes)
DATA_datos_del_recuadro:
	defb 007h,0aah,017h,018h,000h,000h,000h,000h,030h,000h,030h,000h,000h,040h,000h,058h	; 191d  ........0.0..@.X

; ----------------------------------------------------------------------
; DATOS casilla_guardada: Casilla guardada
;   0x192d..0x1935  (8 bytes)
DATA_casilla_guardada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 192d  ........

; ----------------------------------------------------------------------
; DATOS color_guardado: Y un trozo de programa que nadie ejecuta
;   0x1935..0x19b1  (124 bytes)
DATA_color_guardado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ebh,006h,008h,021h,000h,000h,0cbh,039h	; 1935  ...........!...9
	defb 030h,001h,019h,0cbh,023h,0cbh,012h,010h,0f5h,0c9h,0d5h,0ebh,078h,006h,010h,021h	; 1945  0...#.......x..!
	defb 000h,000h,029h,0cbh,011h,017h,030h,001h,019h,010h,0f7h,0d1h,03eh,0ffh,038h,001h	; 1955  ..)...0.....>.8.
	defb 03ch,032h,08ah,019h,0c9h,0d5h,011h,000h,000h,0ebh,03eh,010h,0cbh,013h,0cbh,012h	; 1965  <2........>.....
	defb 0edh,06ah,0edh,042h,030h,001h,009h,03fh,03dh,020h,0f1h,0cbh,013h,0cbh,012h,022h	; 1975  .j.B0..?= ....."
	defb 08ch,019h,0ebh,0d1h,0c9h,000h,000h,000h,000h,001h,03ch,000h,01eh,0ffh,01ch,0a7h	; 1985  ..........<.....
	defb 0edh,042h,030h,0fah,009h,07bh,016h,02fh,014h,0d6h,00ah,030h,0fbh,0c6h,03ah,05fh	; 1995  .B0..{./...0..:_
	defb 07dh,006h,02fh,004h,0d6h,00ah,030h,0fbh,0c6h,03ah,04fh,0c9h	; 19a5  }./...0..:O.

; ======================================================================
; CODIGO 0x19b1..0x19c5  (20 bytes)
; ======================================================================


numero_en_letras:		; A, en decenas y unidades
	ld e,02fh		;19b1
quita_centenas:		; Quita centenas
	inc e			;19b3
	sub 064h		;19b4   ; A - 0x64
	jr nc,quita_centenas		;19b6   ; no: quita centenas
	add a,064h		;19b8   ; A + 0x64
	ld b,02fh		;19ba
quita_decenas:		; Quita decenas
	inc b			;19bc
	sub 00ah		;19bd   ; A - 0x0A
	jr nc,quita_decenas		;19bf   ; no: quita decenas
	add a,03ah		;19c1   ; A + 0x3A
	ld c,a			;19c3
	ret			;19c4   ; fin de quita_decenas

; ----------------------------------------------------------------------
; DATOS letrero_de_otro_juego: "PARA EL CASETE, ZONA 0": es de otro juego de
;   Topo, y nadie lo ensenia
;   0x19c5..0x1a05  (64 bytes)
DATA_letrero_de_otro_juego:
	defb 009h,006h,002h,050h,041h,052h,041h,020h,045h,04ch,020h,043h,041h,053h,045h,054h	; 19c5  ...PARA EL CASET
	defb 0c5h,0ffh,008h,008h,002h,020h,020h,020h,020h,05ah,04fh,04eh,041h,020h,030h,020h	; 19d5  .....    ZONA 0 
	defb 020h,0a0h,0ffh,004h,006h,046h,050h,04fh,04eh,020h,045h,04eh,020h,04dh,041h,052h	; 19e5   ....FPON EN MAR
	defb 043h,048h,041h,020h,045h,04ch,020h,043h,041h,053h,045h,054h,045h,020h,0a0h,0ffh	; 19f5  CHA EL CASETE ..

; ======================================================================
; CODIGO 0x1a05..0x1a8a  (133 bytes)
; ======================================================================


empieza:		; Prepara la pantalla, la musica y el menu
	di			;1a05   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;1a06   ; guarda IX: se saca mas adelante, en otra parte
	push iy		;1a08   ; guarda IY: se saca mas adelante, en otra parte
	exx			;1a0a   ; cambia al otro juego de registros
	push hl			;1a0b   ; guarda HL: se saca mas adelante, en otra parte
	push de			;1a0c   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;1a0d   ; guarda BC: se saca mas adelante, en otra parte
	exx			;1a0e   ; vuelve a los de antes: la pila del lector
	ex af,af'			;1a0f   ; guarda A en el otro juego: la pila del lector
	push af			;1a10   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld (01b81h),sp		;1a11   ; guarda la pila del lector
	ld (01b83h),sp		;1a15   ; guarda la pila del lector
	ld sp,01000h		;1a19   ; si se juega con joystick
	xor a			;1a1c   ; A a cero, para color del borde
	call color_del_borde		;1a1d   ; color del borde
	call prepara_la_pantalla		;1a20   ; SCREEN 2, con la VRAM limpia
	call pide_musica		;1a23   ; pide musica
	call prepara_la_interrupcion		;1a26   ; prepara la interrupcion
	call pinta_todo_el_menu		;1a29   ; pinta todo el menu
	di			;1a2c   ; sin interrupciones mientras: musica si toca
	call musica_si_toca		;1a2d   ; musica si toca
	ei			;1a30   ; vuelven las interrupciones, y con ellas la musica
	jr menu		;1a31   ; treinta segundos, y luego los creditos
vuelve_a_repartir:		; Adversarios nuevos, y el menu entero
	call reparte_los_adversarios_y_pinta		;1a33   ; reparte los adversarios y pinta
menu:		; Treinta segundos, y luego los creditos
	ld hl,005dch		;1a36
	ld (01a8ah),hl		;1a39   ; guarda lo que se espera
mira_las_opciones:		; Del 0 al 4
	halt			;1a3c
	ld hl,(01a8ah)		;1a3d   ; lo que se espera
	dec hl			;1a40   ; HL, al byte de antes de lo que se espera
	ld (01a8ah),hl		;1a41   ; guarda lo que se espera
	ld a,h			;1a44   ; queda algo en HL?
	or l			;1a45   ; cero si los dos bytes de HL lo son
	jr z,creditos		;1a46   ; si: creditos
	call que_tecla_se_pulsa		;1a48   ; su letra en A
	jr nz,mira_las_opciones		;1a4b   ; no: del 0 al 4
	cp 030h		;1a4d   ; 0x30?
	jp z,sale_del_menu		;1a4f   ; si: calla la musica y vuelve al lector
	cp 031h		;1a52   ; 0x31?
	jr z,$+56		;1a54   ; si: teclado o joystick
	cp 032h		;1a56   ; 0x32?
	jp z,redefine_las_teclas		;1a58   ; si: redefine las teclas
	cp 033h		;1a5b   ; 0x33?
	jp z,elige_adversarios		;1a5d   ; si: tu nombre y las ocho fichas
	cp 034h		;1a60   ; 0x34?
	jr z,$+88		;1a62   ; si: el Tour entero, o una de las cuatro etapas
	jr mira_las_opciones		;1a64   ; del 0 al 4
creditos:		; Creditos
	call que_tecla_se_pulsa		;1a66   ; su letra en A
	jr z,creditos		;1a69   ; si: creditos
	call pinta_los_creditos		;1a6b   ; pinta los creditos
	ld hl,001f4h		;1a6e
	ld (01a8ah),hl		;1a71   ; guarda lo que se espera
espera_en_los_creditos:		; Espera en los creditos
	halt			;1a74
	ld hl,(01a8ah)		;1a75   ; lo que se espera
	dec hl			;1a78   ; HL, al byte de antes de lo que se espera
	ld (01a8ah),hl		;1a79   ; guarda lo que se espera
	ld a,h			;1a7c   ; queda algo en HL?
	or l			;1a7d   ; cero si los dos bytes de HL lo son
	jr z,vuelve_de_los_creditos		;1a7e   ; si: vuelve de los creditos
	call que_tecla_se_pulsa		;1a80   ; su letra en A
	jr nz,espera_en_los_creditos		;1a83   ; no: espera en los creditos
vuelve_de_los_creditos:		; Vuelve de los creditos
	call recuadro_del_menu		;1a85   ; recuadro del menu
	jr menu		;1a88   ; treinta segundos, y luego los creditos

; ----------------------------------------------------------------------
; DATOS espera_del_menu: Espera del menu
;   0x1a8a..0x1a8c  (2 bytes)
DATA_espera_del_menu:
	defb 000h,000h	; 1a8a

; ======================================================================
; CODIGO 0x1a8c..0x1b14  (136 bytes)
; ======================================================================


cambia_el_mando:		; Teclado o joystick
	ld a,(01000h)		;1a8c   ; si se juega con joystick
	inc a			;1a8f   ; si se juega con joystick + 1
	cp 002h		;1a90   ; si se juega con joystick: 2?
	jr c,ensenia_el_mando		;1a92   ; si: ensenia el mando
	ld a,000h		;1a94   ; 0, para si se juega con joystick
ensenia_el_mando:		; Ensenia el mando
	ld (01000h),a		;1a96   ; guarda si se juega con joystick
	ld l,04fh		;1a99
	ld h,000h		;1a9b
	ld e,001h		;1a9d
	ld d,00ah		;1a9f
	ld c,00bh		;1aa1
	ld b,00ah		;1aa3   ; 10 vueltas
	call pinta_un_recuadro		;1aa5   ; se abre desde el centro
	ld a,(01000h)		;1aa8   ; si se juega con joystick
	ld hl,01bech		;1aab   ; lista de mandos
	call escribe_uno_de_la_lista		;1aae   ; HL, la lista
	ld b,019h		;1ab1   ; 25 vueltas
pausa_corta:		; Pausa corta
	ei			;1ab3   ; vuelven las interrupciones, y con ellas la musica
	halt			;1ab4
	djnz pausa_corta		;1ab5   ; repite desde 0x1AB3, 25 vueltas
	jp mira_las_opciones		;1ab7   ; del 0 al 4
cambia_que_se_corre:		; El Tour entero, o una de las cuatro etapas
	ld a,(01001h)		;1aba   ; que se corre
	inc a			;1abd   ; que se corre + 1
	cp 005h		;1abe   ; que se corre: 5?
	jr c,ensenia_que_se_corre		;1ac0   ; si: ensenia que se corre
	ld a,000h		;1ac2   ; 0, para que se corre
ensenia_que_se_corre:		; Ensenia que se corre
	ld (01001h),a		;1ac4   ; guarda que se corre
	ld l,04fh		;1ac7
	ld h,000h		;1ac9
	ld e,002h		;1acb
	ld d,00ch		;1acd
	ld c,00bh		;1acf
	ld b,011h		;1ad1
	call pinta_un_recuadro		;1ad3   ; se abre desde el centro
	ld a,(01001h)		;1ad6   ; que se corre
	ld hl,01bf0h		;1ad9   ; Y los textos de las dos listas, con los mandos de un Spectrum
	call escribe_uno_de_la_lista		;1adc   ; HL, la lista
	call colores_de_los_cuatro		;1adf   ; en color el elegido
	jp mira_las_opciones		;1ae2   ; del 0 al 4
redefine_las_teclas:		; Redefine las teclas
	ld l,050h		;1ae5
	ld h,000h		;1ae7
	ld e,00dh		;1ae9
	ld d,010h		;1aeb
	ld c,008h		;1aed
	ld b,009h		;1aef
	call pinta_un_recuadro		;1af1   ; se abre desde el centro
	call redefine_y_deja_el_teclado		;1af4   ; redefine y deja el teclado
	call recuadro_del_menu		;1af7   ; recuadro del menu
	jp menu		;1afa   ; treinta segundos, y luego los creditos
pinta_los_creditos:		; Pinta los creditos
	ld l,048h		;1afd
	ld h,000h		;1aff
	ld e,00dh		;1b01
	ld d,010h		;1b03
	ld c,008h		;1b05
	ld b,009h		;1b07
	call pinta_un_recuadro		;1b09   ; se abre desde el centro
	ld ix,01b14h		;1b0c   ; textos de los creditos
	call escribe_los_textos		;1b10   ; columna, linea y texto, hasta un 0xFF
	ret			;1b13   ; fin de pinta_los_creditos

; ----------------------------------------------------------------------
; DATOS textos_de_los_creditos: Textos de los creditos
;   0x1b14..0x1b6b  (87 bytes)
DATA_textos_de_los_creditos:
	defb 009h,00ah,04ah,050h,052h,04fh,047h,052h,041h,04dh,041h,0bah,00ch,00bh,04fh,04ah	; 1b14  ..JPROGRAMA...OJ
	defb 03bh,046h,041h,046h,055h,04ch,0c1h,009h,00dh,04ah,047h,052h,041h,046h,049h,043h	; 1b24  ;FAFUL...JGRAFIC
	defb 04fh,053h,0bah,00eh,00eh,04eh,049h,047h,04fh,0d2h,009h,010h,04ah,04dh,055h,053h	; 1b34  OS...NIGO...JMUS
	defb 049h,043h,041h,0bah,009h,011h,04dh,04ch,04fh,052h,044h,053h,020h,04fh,046h,020h	; 1b44  ICA...MLORDS OF 
	defb 053h,04fh,055h,04eh,0c4h,009h,014h,04bh,05dh,020h,031h,039h,039h,031h,020h,042h	; 1b54  SOUN...K] 1991 B
	defb 059h,020h,054h,04fh,050h,0cfh,0ffh	; 1b64

; ======================================================================
; CODIGO 0x1b6b..0x1b81  (22 bytes)
; ======================================================================


sale_del_menu:		; Calla la musica y vuelve al lector
	call calla_si_toca		;1b6b   ; calla si toca
	call pantalla_en_negro		;1b6e   ; pantalla en negro
	di			;1b71   ; sin interrupciones mientras: la pila del lector
	ld sp,(01b81h)		;1b72   ; la pila del lector
	pop af			;1b76   ; saca A y banderas, que se guardo antes de llegar aqui
	ex af,af'			;1b77   ; guarda A en el otro juego
	pop bc			;1b78   ; saca BC, que se guardo antes de llegar aqui
	pop de			;1b79   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;1b7a   ; saca HL, que se guardo antes de llegar aqui
	exx			;1b7b   ; cambia al otro juego de registros
	pop iy		;1b7c   ; saca IY, que se guardo antes de llegar aqui
	pop ix		;1b7e   ; saca IX, que se guardo antes de llegar aqui
	ret			;1b80   ; fin de sale_del_menu

; ----------------------------------------------------------------------
; DATOS pila_del_lector: Pila del lector
;   0x1b81..0x1b85  (4 bytes)
DATA_pila_del_lector:
	defb 000h,000h,000h,000h	; 1b81

; ======================================================================
; CODIGO 0x1b85..0x1bec  (103 bytes)
; ======================================================================


pinta_todo_el_menu:		; Pinta todo el menu
	ei			;1b85   ; vuelven las interrupciones, y con ellas la musica
	call pantalla_en_negro		;1b86   ; pantalla en negro
	jr pinta_el_fondo_y_el_menu		;1b89   ; pinta el fondo y el menu
reparte_los_adversarios_y_pinta:		; Reparte los adversarios y pinta
	ei			;1b8b   ; vuelven las interrupciones, y con ellas la musica
	call reparte_a_todos		;1b8c   ; los ocho, al empezar
	ld l,000h		;1b8f
	ld h,000h		;1b91
	ld e,018h		;1b93
	ld d,020h		;1b95
	ld c,000h		;1b97
	ld b,000h		;1b99
	call pinta_un_recuadro		;1b9b   ; se abre desde el centro
pinta_el_fondo_y_el_menu:		; Pinta el fondo y el menu
	call pinta_el_fondo		;1b9e   ; el letrero de TOUR 91 y los cuatro dibujos de las etapas
recuadro_del_menu:		; Recuadro del menu
	ld l,048h		;1ba1
	ld h,000h		;1ba3
	ld e,00dh		;1ba5
	ld d,010h		;1ba7
	ld c,008h		;1ba9
	ld b,009h		;1bab
	call pinta_un_recuadro		;1bad   ; se abre desde el centro
	call textos_del_menu		;1bb0   ; textos del menu
	ret			;1bb3   ; fin de recuadro_del_menu
textos_del_menu:		; Textos del menu
	ld a,(01000h)		;1bb4   ; si se juega con joystick
	ld hl,01bech		;1bb7   ; lista de mandos
	call escribe_uno_de_la_lista		;1bba   ; HL, la lista
	ld ix,01ceah		;1bbd   ; textos del menu
	call escribe_los_textos		;1bc1   ; columna, linea y texto, hasta un 0xFF
	ld ix,01cfah		;1bc4
	call escribe_los_textos		;1bc8   ; columna, linea y texto, hasta un 0xFF
	ld a,(01001h)		;1bcb   ; que se corre
	ld hl,01bf0h		;1bce   ; Y los textos de las dos listas, con los mandos de un Spectrum
	call escribe_uno_de_la_lista		;1bd1   ; HL, la lista
	ld ix,01d18h		;1bd4
	call escribe_los_textos		;1bd8   ; columna, linea y texto, hasta un 0xFF
	ret			;1bdb   ; fin de textos_del_menu
escribe_uno_de_la_lista:		; HL, la lista; A, cual
	add a,a			;1bdc   ; dos bytes por texto de la lista
	add a,l			;1bdd   ; HL + A, sin tocar otros registros
	ld l,a			;1bde   ; L, ya sumado
	adc a,h			;1bdf   ; el acarreo pasa a H
	sub l			;1be0   ; sin contar L dos veces
	ld h,a			;1be1   ; H, ya sumado: HL listo
	ld e,(hl)			;1be2   ; E, byte bajo de la direccion leida
	inc hl			;1be3   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;1be4   ; D, byte alto: columna, linea y texto, hasta
	push de			;1be5   ; DE pasa a IX
	pop ix		;1be6   ; y ya esta en IX
	call escribe_los_textos		;1be8   ; columna, linea y texto, hasta un 0xFF
	ret			;1beb   ; fin de escribe_uno_de_la_lista

; ----------------------------------------------------------------------
; DATOS lista_de_mandos: Lista de mandos
;   0x1bec..0x1bf0  (4 bytes)
DATA_lista_de_mandos:
	defb 0fah,01bh,009h,01ch	; 1bec

; ----------------------------------------------------------------------
; DATOS lista_de_lo_que_se_corre: Y los textos de las dos listas, con los
;   mandos de un Spectrum
;   0x1bf0..0x1cea  (250 bytes)
DATA_lista_de_lo_que_se_corre:
	defb 045h,01ch,066h,01ch,087h,01ch,0a8h,01ch,0c9h,01ch,009h,00ah,04fh,031h,03ah,020h	; 1bf0  E.f.........O1: 
	defb 054h,045h,043h,04ch,041h,044h,04fh,0a0h,0ffh,009h,00ah,04fh,031h,03ah,020h,04ah	; 1c00  TECLADO....O1: J
	defb 04fh,059h,053h,054h,049h,043h,0cbh,0ffh,009h,00ah,04fh,031h,03ah,020h,053h,049h	; 1c10  OYSTIC....O1: SI
	defb 04eh,043h,04ch,041h,049h,0d2h,0ffh,009h,00ah,04fh,031h,03ah,020h,04bh,045h,04dh	; 1c20  NCLAI....O1: KEM
	defb 050h,053h,054h,04fh,0ceh,0ffh,009h,00ah,04fh,031h,03ah,020h,043h,055h,052h,053h	; 1c30  PSTO....O1: CURS
	defb 04fh,052h,020h,0a0h,0ffh,009h,011h,04fh,034h,03ah,020h,043h,04fh,052h,052h,045h	; 1c40  OR ....O4: CORRE
	defb 052h,020h,045h,0cch,009h,012h,04fh,020h,020h,020h,020h,020h,020h,020h,020h,054h	; 1c50  R E...O        T
	defb 04fh,055h,052h,020h,0a0h,0ffh,009h,011h,04fh,034h,03ah,020h,050h,052h,041h,043h	; 1c60  OUR ....O4: PRAC
	defb 054h,049h,043h,041h,0d2h,009h,012h,04fh,020h,020h,020h,043h,04fh,04eh,054h,052h	; 1c70  TICA...O   CONTR
	defb 041h,052h,045h,04ch,04fh,0cah,0ffh,009h,011h,04fh,034h,03ah,020h,050h,052h,041h	; 1c80  ARELO....O4: PRA
	defb 043h,054h,049h,043h,041h,0d2h,009h,012h,04fh,020h,020h,045h,054h,041h,050h,041h	; 1c90  CTICA...O  ETAPA
	defb 020h,04ch,04ch,041h,04eh,04fh,0d3h,0ffh,009h,011h,04fh,034h,03ah,020h,050h,052h	; 1ca0   LLANO....O4: PR
	defb 041h,043h,054h,049h,043h,041h,0d2h,009h,012h,04fh,020h,020h,045h,054h,041h,050h	; 1cb0  ACTICA...O  ETAP
	defb 041h,020h,053h,055h,042h,049h,044h,0c1h,0ffh,009h,011h,04fh,034h,03ah,020h,050h	; 1cc0  A SUBID....O4: P
	defb 052h,041h,043h,054h,049h,043h,041h,0d2h,009h,012h,04fh,020h,020h,020h,045h,054h	; 1cd0  RACTICA...O   ET
	defb 041h,050h,041h,020h,046h,049h,04eh,041h,0cch,0ffh	; 1ce0  APA FINA..

; ----------------------------------------------------------------------
; DATOS textos_del_menu: Textos del menu
;   0x1cea..0x1d27  (61 bytes)
DATA_textos_del_menu:
	defb 009h,00ch,04fh,032h,03ah,020h,052h,045h,044h,045h,046h,049h,04eh,049h,0d2h,0ffh	; 1cea  ..O2: REDEFINI..
	defb 009h,00eh,04fh,033h,03ah,020h,045h,04ch,045h,047h,049h,0d2h,009h,00fh,04fh,020h	; 1cfa  ..O3: ELEGI...O 
	defb 020h,020h,041h,044h,056h,045h,052h,053h,041h,052h,049h,04fh,0d3h,0ffh,009h,014h	; 1d0a    ADVERSARIO....
	defb 04fh,030h,03ah,020h,043h,04fh,04dh,045h,04eh,05ah,041h,0d2h,0ffh	; 1d1a  O0: COMENZA..

; ======================================================================
; CODIGO 0x1d27..0x1dea  (195 bytes)
; ======================================================================


pinta_el_fondo:		; El letrero de TOUR 91 y los cuatro dibujos de las etapas
	ld a,000h		;1d27
	call color_del_borde		;1d29   ; color del borde
	call pantalla_en_negro		;1d2c   ; pantalla en negro
	ld hl,043ffh		;1d2f   ; sus puntos
	ld b,000h		;1d32
	ld c,018h		;1d34
	ld d,007h		;1d36
	ld e,01ah		;1d38
	call dibujo_de_un_color		;1d3a   ; B y C, en casillas
	ld de,00003h		;1d3d
	ld hl,049afh		;1d40   ; colores del letrero
	ld b,007h		;1d43
	ld c,01ah		;1d45
	call pega_un_dibujo		;1d47   ; puntos y colores
	call los_cuatro_dibujos		;1d4a   ; los cuatro dibujos
	call colores_de_los_cuatro		;1d4d   ; en color el elegido
	ret			;1d50   ; fin de pinta_el_fondo
los_cuatro_dibujos:		; Los cuatro dibujos
	ld hl,03eefh		;1d51
	ld b,040h		;1d54
	ld c,000h		;1d56
	ld d,006h		;1d58
	ld e,006h		;1d5a
	call dibujo_de_un_color		;1d5c   ; B y C, en casillas
	ld hl,04033h		;1d5f
	ld b,040h		;1d62
	ld c,0d0h		;1d64
	ld d,006h		;1d66
	ld e,006h		;1d68
	call dibujo_de_un_color		;1d6a   ; B y C, en casillas
	ld hl,04177h		;1d6d
	ld b,090h		;1d70
	ld c,000h		;1d72
	ld d,006h		;1d74
	ld e,006h		;1d76
	call dibujo_de_un_color		;1d78   ; B y C, en casillas
	ld hl,042bbh		;1d7b
	ld b,090h		;1d7e
	ld c,0d0h		;1d80
	ld d,006h		;1d82
	ld e,006h		;1d84
	call dibujo_de_un_color		;1d86   ; B y C, en casillas
	ret			;1d89   ; fin de los_cuatro_dibujos
colores_de_los_cuatro:		; En color el elegido; los demas, en rojo
	ld a,(01001h)		;1d8a   ; que se corre
	ld hl,0400fh		;1d8d
	and a			;1d90   ; es cero? (que se corre)
	jr z,color_del_primero		;1d91   ; si: color del primero
	cp 001h		;1d93   ; 1?
	jr z,color_del_primero		;1d95   ; si: color del primero
	ld hl,01deah		;1d97   ; los colores del dibujo que no se corre
color_del_primero:		; Color del primero
	ld de,00800h		;1d9a
	ld b,006h		;1d9d
	ld c,006h		;1d9f
	call pega_un_dibujo		;1da1   ; puntos y colores
	ld hl,04153h		;1da4
	and a			;1da7   ; es cero? (puntos y colores)
	jr z,color_del_segundo		;1da8   ; si: color del segundo
	cp 002h		;1daa   ; 2?
	jr z,color_del_segundo		;1dac   ; si: color del segundo
	ld hl,01deah		;1dae   ; los colores del dibujo que no se corre
color_del_segundo:		; Color del segundo
	ld de,0081ah		;1db1
	ld b,006h		;1db4
	ld c,006h		;1db6
	call pega_un_dibujo		;1db8   ; puntos y colores
	ld hl,04297h		;1dbb
	and a			;1dbe   ; es cero? (puntos y colores)
	jr z,color_del_tercero		;1dbf   ; si: color del tercero
	cp 003h		;1dc1   ; 3?
	jr z,color_del_tercero		;1dc3   ; si: color del tercero
	ld hl,01deah		;1dc5   ; los colores del dibujo que no se corre
color_del_tercero:		; Color del tercero
	ld de,01200h		;1dc8   ; la rutina: lo que llama el lector
	ld b,006h		;1dcb
	ld c,006h		;1dcd
	call pega_un_dibujo		;1dcf   ; puntos y colores
	ld hl,043dbh		;1dd2
	and a			;1dd5   ; es cero? (puntos y colores)
	jr z,color_del_cuarto		;1dd6   ; si: color del cuarto
	cp 004h		;1dd8   ; 4?
	jr z,color_del_cuarto		;1dda   ; si: color del cuarto
	ld hl,01deah		;1ddc   ; los colores del dibujo que no se corre
color_del_cuarto:		; Color del cuarto
	ld de,0121ah		;1ddf
	ld b,006h		;1de2
	ld c,006h		;1de4
	call pega_un_dibujo		;1de6   ; puntos y colores
	ret			;1de9   ; fin de color_del_cuarto

; ----------------------------------------------------------------------
; DATOS todo_en_rojo: Los colores del dibujo que no se corre
;   0x1dea..0x1e7e  (148 bytes)
DATA_todo_en_rojo:
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 1dea  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 1dfa  ................
	defb 006h,006h,006h,006h,021h,0efh,03eh,006h,048h,00eh,000h,016h,006h,01eh,006h,0cdh	; 1e0a  ....!.>.H.......
	defb 070h,012h,021h,00fh,040h,011h,000h,009h,006h,006h,00eh,006h,0cdh,02dh,012h,0c9h	; 1e1a  p.!.@........-..
	defb 021h,033h,040h,006h,048h,00eh,0d0h,016h,006h,01eh,006h,0cdh,070h,012h,021h,053h	; 1e2a  !3@.H.......p.!S
	defb 041h,011h,01ah,009h,006h,006h,00eh,006h,0cdh,02dh,012h,0c9h,021h,077h,041h,006h	; 1e3a  A........-..!wA.
	defb 090h,00eh,000h,016h,006h,01eh,006h,0cdh,070h,012h,021h,097h,042h,011h,000h,012h	; 1e4a  ........p.!.B...
	defb 006h,006h,00eh,006h,0cdh,02dh,012h,0c9h,021h,0bbh,042h,006h,090h,00eh,0d0h,016h	; 1e5a  .....-..!.B.....
	defb 006h,01eh,006h,0cdh,070h,012h,021h,0dbh,043h,011h,01ah,012h,006h,006h,00eh,006h	; 1e6a  ....p.!.C.......
	defb 0cdh,02dh,012h,0c9h	; 1e7a

; ----------------------------------------------------------------------
; DATOS textos_de_las_teclas: Textos de las teclas
;   0x1e7e..0x1ee4  (102 bytes)
DATA_textos_de_las_teclas:
	defb 00ah,00ah,057h,046h,055h,045h,047h,04fh,03bh,03bh,03bh,03bh,03bh,020h,03dh,0a0h	; 1e7e  ..WFUEGO;;;;; =.
	defb 0ffh,00ah,00ch,057h,041h,052h,052h,049h,042h,041h,03bh,03bh,03bh,03bh,020h,051h	; 1e8e  ...WARRIBA;;;; Q
	defb 0a0h,0ffh,00ah,00eh,057h,041h,042h,041h,04ah,04fh,03bh,03bh,03bh,03bh,03bh,020h	; 1e9e  ....WABAJO;;;;; 
	defb 041h,0a0h,0ffh,00ah,010h,057h,049h,05ah,051h,055h,049h,045h,052h,044h,041h,03bh	; 1eae  A....WIZQUIERDA;
	defb 020h,04fh,0a0h,0ffh,00ah,012h,057h,044h,045h,052h,045h,043h,048h,041h,03bh,03bh	; 1ebe   O....WDERECHA;;
	defb 03bh,020h,050h,0a0h,0ffh,00ah,014h,057h,050h,041h,055h,053h,041h,03bh,03bh,03bh	; 1ece  ; P....WPAUSA;;;
	defb 03bh,03bh,020h,048h,0a0h,0ffh	; 1ede

; ======================================================================
; CODIGO 0x1ee4..0x1f9e  (186 bytes)
; ======================================================================


redefine_y_deja_el_teclado:		; Redefine y deja el teclado
	call pide_las_seis_teclas		;1ee4   ; pide las seis teclas
	ld a,000h		;1ee7   ; 0, para si se juega con joystick
	ld (01000h),a		;1ee9   ; guarda si se juega con joystick
	ret			;1eec   ; fin de redefine_y_deja_el_teclado
pide_las_seis_teclas:		; Pide las seis teclas
	call empieza_a_apuntar		;1eed   ; quita las marcas del teclado
	ld ix,01e7eh		;1ef0   ; textos de las teclas
	call escribe_los_textos		;1ef4   ; columna, linea y texto, hasta un 0xFF
	call pide_una_tecla		;1ef7   ; la apunta con su fila y su bit
	ld a,047h		;1efa
	ex af,af'			;1efc   ; guarda A en el otro juego: la letra de la tecla
	ld a,(0209bh)		;1efd   ; la letra de la tecla
	ld (01e8ch),a		;1f00
	ld ix,01e7eh		;1f03   ; textos de las teclas
	call escribe_los_textos		;1f07   ; columna, linea y texto, hasta un 0xFF
	call espera_medio_segundo		;1f0a   ; espera medio segundo
	ld ix,01e8fh		;1f0d
	call escribe_los_textos		;1f11   ; columna, linea y texto, hasta un 0xFF
	call pide_una_tecla		;1f14   ; la apunta con su fila y su bit
	ld a,047h		;1f17
	ex af,af'			;1f19   ; recupera el A guardado: la letra de la tecla
	ld a,(0209bh)		;1f1a   ; la letra de la tecla
	ld (01e9dh),a		;1f1d
	ld ix,01e8fh		;1f20
	call escribe_los_textos		;1f24   ; columna, linea y texto, hasta un 0xFF
	call espera_medio_segundo		;1f27   ; espera medio segundo
	ld ix,01ea0h		;1f2a
	call escribe_los_textos		;1f2e   ; columna, linea y texto, hasta un 0xFF
	call pide_una_tecla		;1f31   ; la apunta con su fila y su bit
	ld a,047h		;1f34
	ex af,af'			;1f36   ; guarda A en el otro juego: la letra de la tecla
	ld a,(0209bh)		;1f37   ; la letra de la tecla
	ld (01eaeh),a		;1f3a
	ld ix,01ea0h		;1f3d
	call escribe_los_textos		;1f41   ; columna, linea y texto, hasta un 0xFF
	call espera_medio_segundo		;1f44   ; espera medio segundo
	ld ix,01eb1h		;1f47
	call escribe_los_textos		;1f4b   ; columna, linea y texto, hasta un 0xFF
	call pide_una_tecla		;1f4e   ; la apunta con su fila y su bit
	ld a,047h		;1f51
	ex af,af'			;1f53   ; recupera el A guardado: la letra de la tecla
	ld a,(0209bh)		;1f54   ; la letra de la tecla
	ld (01ebfh),a		;1f57
	ld ix,01eb1h		;1f5a
	call escribe_los_textos		;1f5e   ; columna, linea y texto, hasta un 0xFF
	call espera_medio_segundo		;1f61   ; espera medio segundo
	ld ix,01ec2h		;1f64
	call escribe_los_textos		;1f68   ; columna, linea y texto, hasta un 0xFF
	call pide_una_tecla		;1f6b   ; la apunta con su fila y su bit
	ld a,047h		;1f6e
	ex af,af'			;1f70   ; guarda A en el otro juego: la letra de la tecla
	ld a,(0209bh)		;1f71   ; la letra de la tecla
	ld (01ed0h),a		;1f74
	ld ix,01ec2h		;1f77
	call escribe_los_textos		;1f7b   ; columna, linea y texto, hasta un 0xFF
	call espera_medio_segundo		;1f7e   ; espera medio segundo
	ld ix,01ed3h		;1f81
	call escribe_los_textos		;1f85   ; columna, linea y texto, hasta un 0xFF
	call pide_una_tecla		;1f88   ; la apunta con su fila y su bit
	ld a,047h		;1f8b
	ex af,af'			;1f8d   ; recupera el A guardado: la letra de la tecla
	ld a,(0209bh)		;1f8e   ; la letra de la tecla
	ld (01ee1h),a		;1f91
	ld ix,01ed3h		;1f94
	call escribe_los_textos		;1f98   ; columna, linea y texto, hasta un 0xFF
	jp espera_medio_segundo		;1f9b   ; espera medio segundo

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_1F9E: Trozo sin usar 1F9E
;   0x1f9e..0x1fca  (44 bytes)
DATA_trozo_sin_usar_1F9E:
	defb 0feh,020h,020h,006h,011h,0d4h,01fh,0c3h,09ch,020h,0feh,021h,020h,006h,011h,0dfh	; 1f9e  .  ...... .! ...
	defb 01fh,0c3h,09ch,020h,0feh,022h,020h,006h,011h,0e8h,01fh,0c3h,09ch,020h,011h,0f1h	; 1fae  ... ." ...... ..
	defb 01fh,0c3h,09ch,020h,011h,0d2h,01fh,012h,01bh,0c3h,09ch,020h	; 1fbe  ... ....... 

; ======================================================================
; CODIGO 0x1fca..0x1fd1  (7 bytes)
; ======================================================================


espera_medio_segundo:		; Espera medio segundo
	ei			;1fca   ; vuelven las interrupciones, y con ellas la musica
	ld b,019h		;1fcb   ; 25 vueltas
un_cuadro_mas:		; Un cuadro mas
	halt			;1fcd
	djnz un_cuadro_mas		;1fce   ; repite desde 0x1FCD, 25 vueltas
	ret			;1fd0   ; fin de un_cuadro_mas

; ----------------------------------------------------------------------
; DATOS teclas_con_nombre: Espacio, SHIFT, ENTER, como en un Spectrum; nadie
;   las ensenia
;   0x1fd1..0x1ff8  (39 bytes)
DATA_teclas_con_nombre:
	defb 047h,030h,0a0h,047h,045h,053h,050h,041h,043h,049h,04fh,020h,020h,0a0h,047h,053h	; 1fd1  G0.GESPACIO  .GS
	defb 020h,053h,048h,049h,046h,054h,0a0h,047h,043h,020h,053h,048h,049h,046h,054h,0a0h	; 1fe1   SHIFT.GC SHIFT.
	defb 047h,045h,04eh,054h,045h,052h,0a0h	; 1ff1

; ======================================================================
; CODIGO 0x1ff8..0x2051  (89 bytes)
; ======================================================================


empieza_a_apuntar:		; Quita las marcas del teclado
	ld hl,01002h		;1ff8   ; las teclas elegidas
	ld (02099h),hl		;1ffb   ; guarda donde se apunta la tecla
	ld hl,02051h		;1ffe   ; con el bit 7, ya usada
	ld b,048h		;2001   ; 72 vueltas
una_marca_menos:		; Una marca menos
	res 7,(hl)		;2003   ; quita el bit 7 de lo que hay en HL
	inc hl			;2005   ; HL al byte siguiente de con el bit 7, ya usada
	djnz una_marca_menos		;2006   ; repite desde 0x2003, 72 vueltas
	ret			;2008   ; fin de una_marca_menos
pide_una_tecla:		; La apunta con su fila y su bit; si ya se ha usado, pide otra
	ld hl,(02099h)		;2009   ; donde se apunta la tecla
	call espera_que_suelten		;200c   ; todas
vuelve_a_mirar:		; Vuelve a mirar
	ld de,0f000h		;200f
mira_una_fila_mas:		; Mira una fila mas
	ld a,d			;2012
	out (0aah),a		;2013   ; que fila del teclado
	in a,(0a9h)		;2015   ; la fila del teclado
	ld b,008h		;2017   ; 8 vueltas
mira_un_bit:		; Mira un bit
	rrca			;2019   ; A: gira a la derecha
	jr nc,tecla_que_vale		;201a   ; no: tecla que vale
	inc e			;201c
	djnz mira_un_bit		;201d   ; repite desde 0x2019, 8 vueltas
	inc d			;201f
	ld a,d			;2020
	cp 0f9h		;2021   ; 0xF9?
	jr nz,mira_una_fila_mas		;2023   ; no: mira una fila mas
	jr vuelve_a_mirar		;2025   ; vuelve a mirar
tecla_que_vale:		; Tecla que vale
	ld a,000h		;2027   ; 0, para guardarlo donde apunta HL
	scf			;2029   ; acarreo: tecla_que_vale dice que no
pon_su_bit:		; Pon su bit
	rra			;202a   ; A: a la derecha: el bit 0 sale al acarreo
	djnz pon_su_bit		;202b   ; repite desde 0x202A, B vueltas
	ld (hl),d			;202d
	inc hl			;202e   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;202f   ; lo guarda donde apunta HL
	inc hl			;2030   ; HL al byte siguiente, para la proxima
	push hl			;2031   ; guarda HL: hace falta para otra cosa (con el bit 7, ya usada)
	ld d,000h		;2032   ; D a cero: solo cuenta E
	ld hl,02051h		;2034   ; con el bit 7, ya usada
	add hl,de			;2037   ; con el bit 7, ya usada + DE
	ld a,(hl)			;2038   ; lee con el bit 7, ya usada
	bit 7,a		;2039   ; bit 7 de con el bit 7, ya usada?
	jr z,mira_si_se_puede_usar		;203b   ; no: mira si se puede usar
	pop hl			;203d   ; HL otra vez, como en 0x2031
	jr pide_una_tecla		;203e   ; la apunta con su fila y su bit
mira_si_se_puede_usar:		; Mira si se puede usar
	cp 030h		;2040   ; con el bit 7, ya usada: 0x30?
	jr nc,tecla_buena		;2042   ; no: tecla buena
	pop hl			;2044   ; saca HL, que se guardo antes de llegar aqui
	jr pide_una_tecla		;2045   ; la apunta con su fila y su bit
tecla_buena:		; Tecla buena
	ld (0209bh),a		;2047   ; guarda la letra de la tecla
	set 7,(hl)		;204a   ; pone el bit 7 de con el bit 7, ya usada
	pop hl			;204c   ; saca HL, que se guardo antes de llegar aqui
	ld (02099h),hl		;204d   ; guarda donde se apunta la tecla
	ret			;2050   ; fin de tecla_buena

; ----------------------------------------------------------------------
; DATOS teclas_que_valen: Con el bit 7, ya usada
;   0x2051..0x2099  (72 bytes)
DATA_teclas_que_valen:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,02dh,02dh,02dh,02dh,02dh	; 2051  0123456789------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 2061  ------ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 2071  KLMNOPQRSTUVWXYZ
	defb 03eh,002h,003h,03fh,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,03ch	; 2081  >..?...........<
	defb 03dh,012h,013h,014h,015h,016h,017h,018h	; 2091  =.......

; ----------------------------------------------------------------------
; DATOS donde_se_apunta_la_tecla: Donde se apunta la tecla
;   0x2099..0x209f  (6 bytes)
DATA_donde_se_apunta_la_tecla:
	defb 000h,000h,000h,0c9h,0c9h,0c9h	; 2099

; ======================================================================
; CODIGO 0x209f..0x20c3  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call pon_los_registros		;209f   ; los ocho del VDP
	call borra_los_puntos		;20a2   ; los 16 KB
	call casillas_por_columnas		;20a5   ; la casilla de debajo es la siguiente
	ld b,0f1h		;20a8
	call llena_los_colores		;20aa   ; todos con el valor de B
	jp enciende_la_pantalla		;20ad   ; enciende la pantalla
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;20b0
	ld hl,020c3h		;20b2   ; del 0 al 7
	ld b,008h		;20b5
un_registro:		; Un registro
	outi		;20b7
	ld a,b			;20b9
	or 080h		;20ba   ; A, con los bits de 0x80 puestos
	out (c),a		;20bc
	and 07fh		;20be   ; A: solo los bits de 0x7F
	jr nz,un_registro		;20c0   ; no: un registro
	ret			;20c2   ; fin de un_registro

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 0 al 7
;   0x20c3..0x20cb  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 20c3  ..6.....

; ======================================================================
; CODIGO 0x20cb..0x215e  (147 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;20cb
	ld de,04000h		;20ce   ; mas dibujos del menu
	ld b,000h		;20d1   ; 0 vueltas
	jr llena_de_un_valor		;20d3   ; llena de un valor
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;20d5
	ld de,01800h		;20d8   ; resto 1800
llena_de_un_valor:		; Llena de un valor
	call apunta_para_escribir		;20db   ; HL, la direccion de la VRAM
	ld c,098h		;20de
un_byte_igual:		; Un byte igual
	out (c),b		;20e0
	dec de			;20e2   ; DE, una vuelta menos
	ld a,d			;20e3   ; queda algo en DE?
	or e			;20e4   ; cero si los dos bytes de DE lo son
	jr nz,un_byte_igual		;20e5   ; no: un byte igual
	ret			;20e7   ; fin de un_byte_igual
casillas_por_columnas:		; La casilla de debajo es la siguiente: asi una columna se sube de corrido
	ld hl,01800h		;20e8   ; resto 1800
	call apunta_para_escribir		;20eb   ; HL, la direccion de la VRAM
	ld a,098h		;20ee
	ld b,003h		;20f0   ; 3 vueltas
un_tercio_de_casillas:		; Un tercio de casillas
	xor a			;20f2   ; A a cero, y sin acarreo
una_fila_de_casillas:		; Una fila de casillas
	out (c),a		;20f3
	add a,008h		;20f5   ; A + 8
	jr nc,una_fila_de_casillas		;20f7   ; no: una fila de casillas
	inc a			;20f9
	cp 008h		;20fa   ; 8?
	jr nz,una_fila_de_casillas		;20fc   ; no: una fila de casillas
	djnz un_tercio_de_casillas		;20fe   ; repite desde 0x20F2, 3 vueltas
	ret			;2100   ; fin de una_fila_de_casillas
enciende_la_pantalla:		; Enciende la pantalla
	ld c,099h		;2101
	ld b,0e2h		;2103   ; 226 vueltas
	out (c),b		;2105
	ld b,081h		;2107   ; 129 vueltas
	out (c),b		;2109
	ret			;210b   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;210c   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;210d   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;210e   ; HL, la direccion de la VRAM
un_byte_mas:		; Un byte mas
	ex af,af'			;2111   ; guarda A en el otro juego: a la VRAM
	out (098h),a		;2112   ; a la VRAM
	ex af,af'			;2114   ; recupera el A guardado
	dec bc			;2115   ; BC, una vuelta menos
	ld a,b			;2116   ; queda algo en BC?
	or c			;2117   ; cero si los dos bytes de BC lo son
	jr nz,un_byte_mas		;2118   ; no: un byte mas
	ei			;211a   ; vuelven las interrupciones, y con ellas la musica
	ret			;211b   ; fin de un_byte_mas
un_byte_a_vram:		; A, en HL
	di			;211c   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;211d   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;211e   ; HL, la direccion de la VRAM
	ex af,af'			;2121   ; recupera el A guardado: a la VRAM
	out (098h),a		;2122   ; a la VRAM
	ei			;2124   ; vuelven las interrupciones, y con ellas la musica
	ret			;2125   ; fin de un_byte_a_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;2126   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;2127   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;2128   ; HL, la direccion de la VRAM
	ex af,af'			;212b   ; recupera el A guardado: 8 vueltas
	ld b,008h		;212c   ; 8 vueltas
otra_vez_el_mismo:		; Otra vez el mismo
	out (098h),a		;212e   ; a la VRAM
	djnz otra_vez_el_mismo		;2130   ; repite desde 0x212E, 8 vueltas: a la VRAM
	ei			;2132   ; vuelven las interrupciones, y con ellas la musica
	ret			;2133   ; fin de otra_vez_el_mismo
un_byte_de_la_vram:		; El de HL
	di			;2134   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;2135   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;2136   ; HL, la direccion de la VRAM
	ex af,af'			;2139   ; recupera el A guardado: a la VRAM
	in a,(098h)		;213a   ; a la VRAM
	ei			;213c   ; vuelven las interrupciones, y con ellas la musica
	ret			;213d   ; fin de un_byte_de_la_vram
copia_a_vram_2:		; BC bytes de HL a DE
	di			;213e   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;213f   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;2140   ; HL, la direccion de la VRAM
	ex de,hl			;2143   ; HL pasa a DE: HL, la direccion de la VRAM
copia_otro_byte:		; Copia otro byte
	ld a,(hl)			;2144   ; lee el byte que toca: a la VRAM
	out (098h),a		;2145   ; a la VRAM
	inc hl			;2147   ; HL al byte siguiente, para la proxima
	dec bc			;2148   ; BC, una vuelta menos
	ld a,b			;2149   ; queda algo en BC?
	or c			;214a   ; cero si los dos bytes de BC lo son
	jp nz,copia_otro_byte		;214b   ; no: copia otro byte
	ei			;214e   ; vuelven las interrupciones, y con ellas la musica
	ret			;214f   ; fin de copia_otro_byte
copia_b_bytes:		; Copia b bytes
	di			;2150   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;2151   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;2152   ; HL, la direccion de la VRAM
	ex de,hl			;2155   ; HL pasa a DE: HL, la direccion de la VRAM
copia_uno:		; Copia uno
	ld a,(hl)			;2156   ; lee el byte que toca: a la VRAM
	out (098h),a		;2157   ; a la VRAM
	inc hl			;2159   ; HL al byte siguiente, para la proxima
	djnz copia_uno		;215a   ; repite desde 0x2156, B vueltas: a la VRAM
	ei			;215c   ; vuelven las interrupciones, y con ellas la musica
	ret			;215d   ; fin de copia_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_215E: Trozo sin usar 215E
;   0x215e..0x2170  (18 bytes)
DATA_trozo_sin_usar_215E:
	defb 0f3h,0ebh,0cdh,09dh,021h,0ebh,0dbh,098h,077h,023h,00bh,078h,0b1h,0c2h,064h,021h	; 215e  ....!...w#.x..d!
	defb 0fbh,0c9h	; 216e

; ======================================================================
; CODIGO 0x2170..0x217e  (14 bytes)
; ======================================================================


lee_b_bytes:		; Lee b bytes
	di			;2170   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;2171   ; HL pasa a DE, y al reves
	call apunta_para_leer		;2172   ; HL, la direccion de la VRAM
	ex de,hl			;2175   ; HL pasa a DE: HL, la direccion de la VRAM
lee_uno:		; Lee uno
	in a,(098h)		;2176   ; a la VRAM
	ld (hl),a			;2178   ; lo guarda donde apunta HL: a la VRAM
	inc hl			;2179   ; HL al byte siguiente, para la proxima
	djnz lee_uno		;217a   ; repite desde 0x2176, B vueltas: a la VRAM
	ei			;217c   ; vuelven las interrupciones, y con ellas la musica
	ret			;217d   ; fin de lee_uno

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_217E: Trozo sin usar 217E
;   0x217e..0x218f  (17 bytes)
DATA_trozo_sin_usar_217E:
	defb 0f3h,0ebh,0cdh,08fh,021h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,084h,021h	; 217e  ....!.~..#.x...!
	defb 0c9h	; 218e

; ======================================================================
; CODIGO 0x218f..0x21a8  (25 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	di			;218f   ; sin interrupciones mientras: al VDP
	ld a,l			;2190
	out (099h),a		;2191   ; al VDP
	ld a,h			;2193
	and 03fh		;2194   ; solo 14 bits de direccion
	or 040h		;2196   ; bit 6: es para escribir
	out (099h),a		;2198   ; al VDP
	ex (sp),hl			;219a   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;219b   ; tiempo muerto: el VDP no va mas deprisa
	ret			;219c   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;219d
	out (099h),a		;219e   ; al VDP
	ld a,h			;21a0
	and 03fh		;21a1   ; solo 14 bits de direccion
	out (099h),a		;21a3   ; al VDP
	ex (sp),hl			;21a5   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;21a6   ; tiempo muerto: el VDP no va mas deprisa
	ret			;21a7   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_21A8: Trozo sin usar 21A8
;   0x21a8..0x21b5  (13 bytes)
DATA_trozo_sin_usar_21A8:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 21a8  {..z.?.@.....

; ======================================================================
; CODIGO 0x21b5..0x21be  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;21b5   ; guarda HL: hace falta para otra cosa (el byte de color del MSX)
	ld hl,02200h		;21b6   ; el byte de color del MSX
	add a,l			;21b9   ; A + el byte de color del MSX, byte bajo
	ld l,a			;21ba
	ld a,(hl)			;21bb   ; lee el byte que toca
	pop hl			;21bc   ; HL otra vez, como en 0x21B5
	ret			;21bd   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_21BE: Trozo sin usar 21BE
;   0x21be..0x2200  (66 bytes)
DATA_trozo_sin_usar_21BE:
	defb 0d0h,0afh,032h,052h,018h,03eh,004h,032h,04dh,012h,03eh,001h,03dh,032h,0e1h,021h	; 21be  ..2R.>.2M.>.=2.!
	defb 0c0h,03eh,005h,032h,04dh,012h,0cdh,096h,013h,0e6h,003h,020h,0f9h,0cdh,063h,099h	; 21ce  .>.2M...... ..c.
	defb 0c3h,01dh,02ch,000h,03eh,047h,0cdh,037h,014h,006h,080h,00eh,000h,0cdh,076h,012h	; 21de  ..,.>G.7......v.
	defb 07ch,0c6h,020h,067h,0ebh,021h,002h,023h,001h,020h,001h,0cdh,0d7h,012h,006h,0a0h	; 21ee  |. g.!.#. ......
	defb 00eh,000h	; 21fe

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El byte de color del MSX
;   0x2200..0x2280  (128 bytes)
DATA_colores_del_spectrum:
	defb 011h,041h,061h,0d1h,0c1h,071h,091h,0e1h,014h,044h,064h,0d4h,0c4h,074h,094h,0e4h	; 2200  .Aa..q...Dd..t..
	defb 016h,046h,066h,0d6h,0c6h,076h,096h,0e6h,01dh,04dh,06dh,0ddh,0cdh,07dh,09dh,0edh	; 2210  .Ff..v...Mm..}..
	defb 01ch,04ch,06ch,0dch,0cch,07ch,09ch,0ech,017h,047h,067h,0d7h,0c7h,077h,097h,0e7h	; 2220  .Ll..|...Gg..w..
	defb 019h,049h,069h,0d9h,0c9h,079h,099h,0e9h,01eh,04eh,06eh,0deh,0ceh,07eh,09eh,0eeh	; 2230  .Ii..y...Nn..~..
	defb 011h,041h,061h,081h,021h,071h,0a1h,0f1h,014h,044h,064h,084h,024h,074h,0a4h,0f4h	; 2240  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,086h,026h,076h,0a6h,0f6h,018h,048h,068h,088h,028h,078h,0a8h,0f8h	; 2250  .Ff.&v...Hh.(x..
	defb 012h,042h,062h,082h,022h,072h,0a2h,0f2h,017h,047h,067h,087h,027h,077h,0a7h,0f7h	; 2260  .Bb."r...Gg.'w..
	defb 01ah,04ah,06ah,08ah,02ah,07ah,0aah,0fah,01fh,04fh,06fh,08fh,02fh,07fh,0afh,0ffh	; 2270  .Jj.*z...Oo./...

; ======================================================================
; CODIGO 0x2280..0x246d  (493 bytes)
; ======================================================================


elige_adversarios:		; Tu nombre y las ocho fichas
	call borra_el_reparto		;2280   ; nadie tiene puesto en ninguna etapa
	ld l,000h		;2283
	ld h,000h		;2285
	ld e,018h		;2287
	ld d,020h		;2289
	ld c,000h		;228b
	ld b,000h		;228d
	call pinta_un_recuadro		;228f   ; se abre desde el centro
	ld l,04fh		;2292
	ld h,000h		;2294
	ld e,010h		;2296
	ld d,018h		;2298
	ld c,004h		;229a
	ld b,004h		;229c
	call pinta_un_recuadro		;229e   ; se abre desde el centro
	ld a,008h		;22a1   ; 8, para la ficha resaltada
	ld (024ach),a		;22a3   ; guarda la ficha resaltada
	ld hl,030afh		;22a6   ; las ocho caras y los cuatro cuadros de las etapas
	ld (02c6dh),hl		;22a9   ; guarda el texto del nombre
	call copia_el_nombre_al_texto		;22ac   ; copia el nombre al texto
	ld ix,03095h		;22af
	call escribe_los_textos		;22b3   ; columna, linea y texto, hasta un 0xFF
espera_c_o_seguir:		; Con la C cambias tu nombre
	halt			;22b6
	halt			;22b7
	halt			;22b8
	call que_tecla_se_pulsa		;22b9   ; su letra en A
	jr nz,espera_c_o_seguir		;22bc   ; no: con la C cambias tu nombre
	cp 043h		;22be   ; 0x43?
	jr nz,pantalla_de_las_fichas		;22c0   ; no: pantalla de las fichas
	ld l,04fh		;22c2
	ld h,000h		;22c4
	ld e,010h		;22c6
	ld d,018h		;22c8
	ld c,004h		;22ca
	ld b,004h		;22cc
	call pinta_un_recuadro		;22ce   ; se abre desde el centro
	ld l,078h		;22d1
	ld h,000h		;22d3
	ld e,003h		;22d5
	ld d,00eh		;22d7
	ld c,009h		;22d9
	ld b,008h		;22db
	call pinta_un_recuadro		;22dd   ; se abre desde el centro
	ld hl,0308ch		;22e0
	ld (02c6dh),hl		;22e3   ; guarda el texto del nombre
	call copia_el_nombre_al_texto		;22e6   ; copia el nombre al texto
	ld ix,03063h		;22e9   ; textos de tu nombre
	call escribe_los_textos		;22ed   ; columna, linea y texto, hasta un 0xFF
	call pide_tu_nombre		;22f0   ; pide tu nombre
espera_que_suelte_el_fuego:		; Espera que suelte el fuego
	call mira_el_mando		;22f3   ; un bit por direccion
	bit 4,a		;22f6   ; bit 4 de A?
	jr nz,espera_que_suelte_el_fuego		;22f8   ; si: espera que suelte el fuego
pantalla_de_las_fichas:		; Pantalla de las fichas
	call borra_el_reparto		;22fa   ; nadie tiene puesto en ninguna etapa
	call pantalla_en_negro		;22fd   ; pantalla en negro
pinta_las_fichas:		; Pinta las fichas
	ld ix,02aa6h		;2300   ; texto de elegir
	call escribe_los_textos		;2304   ; columna, linea y texto, hasta un 0xFF
	call dibuja_las_ocho_fichas		;2307   ; dibuja las ocho fichas
resalta_la_ficha:		; Resalta la ficha
	call pinta_los_marcos_de_las_fichas		;230a   ; en otro color la elegida y las ya usadas
mueve_por_las_fichas:		; Mueve por las fichas
	halt			;230d
	halt			;230e
	halt			;230f
	call que_tecla_se_pulsa		;2310   ; su letra en A
	jr nz,mueve_por_las_fichas		;2313   ; no: mueve por las fichas
	cp 00dh		;2315   ; 0x0D?
	jp z,reparte_los_que_faltan		;2317   ; si: con RETURN
	call mira_el_mando		;231a   ; un bit por direccion
	and 013h		;231d   ; A: solo los bits de 0x13
	jr z,mueve_por_las_fichas		;231f   ; si: mueve por las fichas
	bit 4,a		;2321   ; bit 4 de A?
	jr nz,elige_una_ficha		;2323   ; si: elige una ficha
	bit 0,a		;2325   ; bit 0 de A?
	jr z,ficha_de_antes		;2327   ; no: ficha de antes
	call ficha_siguiente		;2329   ; ficha siguiente
	jr resalta_la_ficha		;232c   ; resalta la ficha
ficha_de_antes:		; Ficha de antes
	ld a,(024ach)		;232e   ; la ficha resaltada
	dec a			;2331   ; la ficha resaltada - 1
	and 007h		;2332   ; la ficha resaltada: solo los bits de 7
	ld (024ach),a		;2334   ; guarda la ficha resaltada
	ld hl,024aeh		;2337   ; si cada ficha esta elegida
	add a,l			;233a   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;233b   ; L, ya sumado
	adc a,h			;233c   ; el acarreo pasa a H
	sub l			;233d   ; sin contar L dos veces
	ld h,a			;233e   ; H, ya sumado: HL listo
	ld a,(hl)			;233f   ; lee el byte que toca
	cp 0ffh		;2340   ; es 0xFF?
	jr z,ficha_de_antes		;2342   ; si: ficha de antes
	jr resalta_la_ficha		;2344   ; resalta la ficha
elige_una_ficha:		; Elige una ficha
	ld a,(024ach)		;2346   ; la ficha resaltada
	ld hl,024aeh		;2349   ; si cada ficha esta elegida
	add a,l			;234c   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;234d   ; L, ya sumado
	adc a,h			;234e   ; el acarreo pasa a H
	sub l			;234f   ; sin contar L dos veces
	ld h,a			;2350   ; H, ya sumado: HL listo
	ld (hl),0ffh		;2351
espera_que_suelte:		; Espera que suelte
	call mira_el_mando		;2353   ; un bit por direccion
	bit 4,a		;2356   ; bit 4 de A?
	jr nz,espera_que_suelte		;2358   ; si: espera que suelte
	call ficha_de_un_corredor		;235a   ; nombre, edad y peso, y las opciones
cuenta_los_elegidos:		; Hasta ocho
	call mira_el_mando		;235d   ; un bit por direccion
	bit 4,a		;2360   ; bit 4 de A?
	jr nz,cuenta_los_elegidos		;2362   ; si: hasta ocho
	ld a,(024abh)		;2364   ; cuantos van elegidos
	inc a			;2367   ; cuantos van elegidos + 1
	ld (024abh),a		;2368   ; guarda cuantos van elegidos
	cp 008h		;236b   ; cuantos van elegidos: 8?
	jr z,empieza_otra_vez		;236d   ; si: empieza otra vez
	call ficha_siguiente		;236f   ; ficha siguiente
	call pantalla_en_negro		;2372   ; pantalla en negro
	jp pinta_las_fichas		;2375   ; pinta las fichas
reparte_los_que_faltan:		; Con RETURN
	ld a,(024abh)		;2378   ; cuantos van elegidos
	ld c,a			;237b   ; cuantos van elegidos, a C
	ld a,008h		;237c   ; 8 menos cuantos van elegidos
	sub c			;237e   ; 8 menos cuantos van elegidos - cuantos van elegidos
	ld b,a			;237f   ; 8 menos cuantos van elegidos - cuantos van, a B
otro_que_falta:		; Otro que falta
	push bc			;2380   ; guarda BC mientras llama a datos_de_un_corredor y dale_puesto_en_las_cuatro_etapas
busca_uno_sin_elegir:		; Busca uno sin elegir
	ld a,(024ach)		;2381   ; la ficha resaltada
	inc a			;2384   ; la ficha resaltada + 1
	and 007h		;2385   ; la ficha resaltada: solo los bits de 7
	ld (024ach),a		;2387   ; guarda la ficha resaltada
	ld hl,024aeh		;238a   ; si cada ficha esta elegida
	add a,l			;238d   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;238e   ; L, ya sumado
	adc a,h			;238f   ; el acarreo pasa a H
	sub l			;2390   ; sin contar L dos veces
	ld h,a			;2391   ; H, ya sumado: HL listo
	ld a,(hl)			;2392   ; lee el byte que toca
	cp 0ffh		;2393   ; es 0xFF?
	jr z,busca_uno_sin_elegir		;2395   ; si: busca uno sin elegir
	ld (hl),0ffh		;2397
	call datos_de_un_corredor		;2399   ; IX, su ficha
	call dale_puesto_en_las_cuatro_etapas		;239c   ; dale puesto en las cuatro etapas
	pop bc			;239f   ; BC otra vez, como en 0x2380
	djnz otro_que_falta		;23a0   ; repite desde 0x2380, B vueltas: la ficha resaltada
empieza_otra_vez:		; Empieza otra vez
	jp vuelve_a_repartir		;23a2   ; adversarios nuevos, y el menu entero
ficha_siguiente:		; Ficha siguiente
	ld a,(024ach)		;23a5   ; la ficha resaltada
	inc a			;23a8   ; la ficha resaltada + 1
	and 007h		;23a9   ; la ficha resaltada: solo los bits de 7
	ld (024ach),a		;23ab   ; guarda la ficha resaltada
	ld hl,024aeh		;23ae   ; si cada ficha esta elegida
	add a,l			;23b1   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;23b2   ; L, ya sumado
	adc a,h			;23b3   ; el acarreo pasa a H
	sub l			;23b4   ; sin contar L dos veces
	ld h,a			;23b5   ; H, ya sumado: HL listo
	ld a,(hl)			;23b6   ; lee el byte que toca
	cp 0ffh		;23b7   ; es 0xFF?
	jr z,ficha_siguiente		;23b9   ; si: ficha siguiente
	ret			;23bb   ; fin de ficha_siguiente
borra_el_reparto:		; Nadie tiene puesto en ninguna etapa
	xor a			;23bc   ; A a cero, para la ficha resaltada
	ld (024ach),a		;23bd   ; guarda la ficha resaltada
	ld (024abh),a		;23c0   ; guarda cuantos van elegidos
	inc a			;23c3
	ld (024adh),a		;23c4   ; guarda la ficha de antes
	ld hl,024aeh		;23c7   ; si cada ficha esta elegida
	ld de,024afh		;23ca   ; si cada ficha esta elegida
	ld (hl),000h		;23cd   ; 0, en si cada ficha esta elegida
	ld bc,00007h		;23cf   ; 7 bytes
	ldir		;23d2   ; copia si cada ficha esta elegida en: si cada ficha esta elegida
	ld hl,01075h		;23d4   ; los puestos en la contrarreloj
	call borra_ocho		;23d7   ; borra ocho
	ld hl,01069h		;23da   ; los puestos en el llano
	call borra_ocho		;23dd   ; borra ocho
	ld hl,0107dh		;23e0   ; los puestos en la subida
	call borra_ocho		;23e3   ; borra ocho
	ld hl,01089h		;23e6   ; los puestos en la final
	call borra_ocho		;23e9   ; borra ocho
	ret			;23ec   ; fin de borra_el_reparto
borra_ocho:		; Borra ocho
	ld e,l			;23ed
	ld d,h			;23ee
	inc de			;23ef   ; DE al byte siguiente, para la proxima
	ld bc,00007h		;23f0   ; 7 bytes
	ld (hl),000h		;23f3
	ldir		;23f5   ; copia BC bytes de HL a DE
	ret			;23f7   ; fin de borra_ocho
pinta_los_marcos_de_las_fichas:		; En otro color la elegida y las ya usadas
	ld ix,024b6h		;23f8   ; los sitios de las fichas
	ld b,008h		;23fc   ; 8 vueltas
	ld c,000h		;23fe
un_marco:		; Un marco
	push bc			;2400   ; guarda BC mientras llama a pega_un_dibujo
	ld a,c			;2401
	ld (0246dh),a		;2402   ; ficha que se pinta
	ld hl,024aeh		;2405   ; si cada ficha esta elegida
	add a,l			;2408   ; HL + A, sin tocar otros registros: si cada ficha esta elegida
	ld l,a			;2409   ; L, ya sumado
	adc a,h			;240a   ; el acarreo pasa a H
	sub l			;240b   ; sin contar L dos veces
	ld h,a			;240c   ; H, ya sumado: HL listo
	ld a,(hl)			;240d   ; lee el byte que toca: colores de ficha normal
	ld de,029feh		;240e   ; colores de ficha normal
	cp 0ffh		;2411   ; es 0xFF?
	jr z,color_del_marco		;2413   ; si: color del marco
	ld de,02a36h		;2415   ; colores de ficha usada
	ld a,(024ach)		;2418   ; la ficha resaltada
	cp c			;241b   ; la ficha resaltada, contra C
	jr nz,color_del_marco		;241c   ; no: color del marco
	ld de,02a6eh		;241e   ; colores de ficha elegida
color_del_marco:		; Color del marco
	push de			;2421   ; guarda DE, que saldra en HL
	ld d,(ix+003h)		;2422
	ld e,(ix+002h)		;2425
	pop hl			;2428   ; HL, con lo que habia en DE
	ld b,008h		;2429
	ld c,007h		;242b
	call pega_un_dibujo		;242d   ; puntos y colores
	ld bc,00004h		;2430   ; 4: para sumarlo
	add ix,bc		;2433   ; IX, 4 mas: a lo que sigue
	pop bc			;2435   ; BC otra vez: la ficha de antes
	inc c			;2436
	djnz un_marco		;2437   ; repite desde 0x2400, 8 vueltas: ficha que se pinta
	ld a,(024adh)		;2439   ; la ficha de antes
	ld c,a			;243c   ; la ficha de antes, a C
	ld a,(024ach)		;243d   ; la ficha resaltada
	jr z,fichas_ya_pintadas		;2440   ; si: fichas ya pintadas
	ld (024adh),a		;2442   ; guarda la ficha de antes
	push af			;2445   ; guarda A y banderas mientras llama a escribe_los_textos
	ld a,c			;2446   ; la ficha de antes, a A
	ld hl,024e6h		;2447   ; textos de las fichas
	add a,a			;244a   ; la ficha de antes + la ficha de antes
	add a,l			;244b   ; HL + A, sin tocar otros registros: textos de las fichas
	ld l,a			;244c   ; L, ya sumado
	adc a,h			;244d   ; el acarreo pasa a H
	sub l			;244e   ; sin contar L dos veces
	ld h,a			;244f   ; H, ya sumado: HL listo
	ld e,(hl)			;2450   ; E, byte bajo de la direccion leida
	inc hl			;2451   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2452   ; D, byte alto: columna, linea y texto, hasta
	push de			;2453   ; DE pasa a IX
	pop ix		;2454   ; y ya esta en IX
	call escribe_los_textos		;2456   ; columna, linea y texto, hasta un 0xFF
	pop af			;2459   ; A y banderas otra vez: bordes de las fichas
	ld hl,024d6h		;245a   ; bordes de las fichas
	add a,a			;245d   ; x 2: A y banderas otra vez: bordes de las fichas
	add a,l			;245e   ; HL + A, sin tocar otros registros: bordes de las fichas
	ld l,a			;245f   ; L, ya sumado
	adc a,h			;2460   ; el acarreo pasa a H
	sub l			;2461   ; sin contar L dos veces
	ld h,a			;2462   ; H, ya sumado: HL listo
	ld e,(hl)			;2463   ; E, byte bajo de la direccion leida
	inc hl			;2464   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2465   ; D, byte alto: columna, linea y texto, hasta
	push de			;2466   ; DE pasa a IX
	pop ix		;2467   ; y ya esta en IX
	call escribe_los_textos		;2469   ; columna, linea y texto, hasta un 0xFF
fichas_ya_pintadas:		; Fichas ya pintadas
	ret			;246c   ; las ocho fichas estan pintadas

; ----------------------------------------------------------------------
; DATOS ficha_que_se_pinta: Ficha que se pinta
;   0x246d..0x246e  (1 bytes)
DATA_ficha_que_se_pinta:
	defb 000h	; 246d

; ======================================================================
; CODIGO 0x246e..0x249d  (47 bytes)
; ======================================================================


dibuja_las_ocho_fichas:		; Dibuja las ocho fichas
	ld ix,024b6h		;246e   ; los sitios de las fichas
	ld b,008h		;2472   ; 8 vueltas
dibuja_una_ficha:		; Dibuja una ficha
	push bc			;2474   ; guarda BC mientras llama a dibujo_de_un_color
	ld l,(ix+000h)		;2475   ; el dibujo
	ld h,(ix+001h)		;2478   ; el dibujo, byte alto
	ld b,(ix+003h)		;247b   ; la fila
	sla b		;247e   ; la fila: x 2
	sla b		;2480   ; la fila: x 2
	sla b		;2482   ; la fila: x 2
	ld c,(ix+002h)		;2484   ; la columna
	sla c		;2487   ; la columna: x 2
	sla c		;2489   ; la columna: x 2
	sla c		;248b   ; la columna: x 2
	ld d,008h		;248d
	ld e,007h		;248f
	call dibujo_de_un_color		;2491   ; B y C, en casillas
	ld bc,00004h		;2494   ; 4: para sumarlo
	add ix,bc		;2497   ; IX, 4 mas: a lo que sigue
	pop bc			;2499   ; BC otra vez, como en 0x2474
	djnz dibuja_una_ficha		;249a   ; repite desde 0x2474, 8 vueltas: el dibujo
	ret			;249c   ; fin de dibuja_una_ficha

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_249D: Trozo sin usar 249D
;   0x249d..0x24ab  (14 bytes)
DATA_trozo_sin_usar_249D:
	defb 011h,003h,000h,021h,0afh,049h,006h,007h,00eh,01ah,0cdh,02dh,012h,0c9h	; 249d  ...!.I.....-..

; ----------------------------------------------------------------------
; DATOS fichas_elegidas: Fichas elegidas
;   0x24ab..0x24b6  (11 bytes)
DATA_fichas_elegidas:
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 24ab  ...........

; ----------------------------------------------------------------------
; DATOS sitios_de_las_fichas: Dibujo, columna y fila
;   0x24b6..0x24d6  (32 bytes)
DATA_sitios_de_las_fichas:
	defb 0efh,030h,001h,006h,0afh,032h,009h,006h,06fh,034h,011h,006h,02fh,036h,019h,006h	; 24b6  .0...2..o4../6..
	defb 0efh,037h,019h,00fh,0afh,039h,011h,00fh,06fh,03bh,009h,00fh,02fh,03dh,001h,00fh	; 24c6  .7...9..o;../=..

; ----------------------------------------------------------------------
; DATOS bordes_de_las_fichas: Bordes de las fichas
;   0x24d6..0x24e6  (16 bytes)
DATA_bordes_de_las_fichas:
	defb 0f6h,024h,04fh,025h,0a8h,025h,001h,026h,038h,026h,06fh,026h,0c8h,026h,021h,027h	; 24d6  .$O%.%.&8&o&.&!'

; ----------------------------------------------------------------------
; DATOS textos_de_las_fichas: Textos de las fichas
;   0x24e6..0x29fe  (1304 bytes)
DATA_textos_de_las_fichas:
	defb 07ah,027h,0d3h,027h,02ch,028h,085h,028h,0bch,028h,0f3h,028h,04ch,029h,0a5h,029h	; 24e6  z'.',(.(.(.(L).)
	defb 000h,005h,042h,060h,061h,061h,061h,061h,061h,061h,061h,0e2h,000h,006h,042h,0e3h	; 24f6  ..B`aaaaaaa...B.
	defb 008h,006h,042h,0e4h,000h,007h,042h,0e3h,008h,007h,042h,0e4h,000h,008h,042h,0e3h	; 2506  ..B...B...B...B.
	defb 008h,008h,042h,0e4h,000h,009h,042h,0e3h,008h,009h,042h,0e4h,000h,00ah,042h,0e3h	; 2516  ..B...B...B...B.
	defb 008h,00ah,042h,0e4h,000h,00bh,042h,0e3h,008h,00bh,042h,0e4h,000h,00ch,042h,0e3h	; 2526  ..B...B...B...B.
	defb 008h,00ch,042h,0e4h,000h,00dh,042h,0e3h,008h,00dh,042h,0e4h,000h,00eh,042h,065h	; 2536  ..B...B...B...Be
	defb 066h,066h,066h,066h,066h,066h,066h,0e7h,0ffh,008h,005h,042h,060h,061h,061h,061h	; 2546  fffffff....B`aaa
	defb 061h,061h,061h,061h,0e2h,008h,006h,042h,0e3h,010h,006h,042h,0e4h,008h,007h,042h	; 2556  aaaa...B...B...B
	defb 0e3h,010h,007h,042h,0e4h,008h,008h,042h,0e3h,010h,008h,042h,0e4h,008h,009h,042h	; 2566  ...B...B...B...B
	defb 0e3h,010h,009h,042h,0e4h,008h,00ah,042h,0e3h,010h,00ah,042h,0e4h,008h,00bh,042h	; 2576  ...B...B...B...B
	defb 0e3h,010h,00bh,042h,0e4h,008h,00ch,042h,0e3h,010h,00ch,042h,0e4h,008h,00dh,042h	; 2586  ...B...B...B...B
	defb 0e3h,010h,00dh,042h,0e4h,008h,00eh,042h,065h,066h,066h,066h,066h,066h,066h,066h	; 2596  ...B...Befffffff
	defb 0e7h,0ffh,010h,005h,042h,060h,061h,061h,061h,061h,061h,061h,061h,0e2h,010h,006h	; 25a6  ....B`aaaaaaa...
	defb 042h,0e3h,018h,006h,042h,0e4h,010h,007h,042h,0e3h,018h,007h,042h,0e4h,010h,008h	; 25b6  B...B...B...B...
	defb 042h,0e3h,018h,008h,042h,0e4h,010h,009h,042h,0e3h,018h,009h,042h,0e4h,010h,00ah	; 25c6  B...B...B...B...
	defb 042h,0e3h,018h,00ah,042h,0e4h,010h,00bh,042h,0e3h,018h,00bh,042h,0e4h,010h,00ch	; 25d6  B...B...B...B...
	defb 042h,0e3h,018h,00ch,042h,0e4h,010h,00dh,042h,0e3h,018h,00dh,042h,0e4h,010h,00eh	; 25e6  B...B...B...B...
	defb 042h,065h,066h,066h,066h,066h,066h,066h,066h,0e7h,0ffh,018h,005h,042h,060h,061h	; 25f6  Befffffff....B`a
	defb 061h,061h,061h,061h,061h,0e1h,018h,006h,042h,0e3h,018h,007h,042h,0e3h,018h,008h	; 2606  aaaaa...B...B...
	defb 042h,0e3h,018h,009h,042h,0e3h,018h,00ah,042h,0e3h,018h,00bh,042h,0e3h,018h,00ch	; 2616  B...B...B...B...
	defb 042h,0e3h,018h,00dh,042h,0e3h,018h,00eh,042h,065h,066h,066h,066h,066h,066h,066h	; 2626  B...B...Beffffff
	defb 0e6h,0ffh,018h,00eh,042h,060h,061h,061h,061h,061h,061h,061h,0e1h,018h,00fh,042h	; 2636  ....B`aaaaaa...B
	defb 0e3h,018h,010h,042h,0e3h,018h,011h,042h,0e3h,018h,012h,042h,0e3h,018h,013h,042h	; 2646  ...B...B...B...B
	defb 0e3h,018h,014h,042h,0e3h,018h,015h,042h,0e3h,018h,016h,042h,0e3h,018h,017h,042h	; 2656  ...B...B...B...B
	defb 065h,066h,066h,066h,066h,066h,066h,0e6h,0ffh,010h,00eh,042h,060h,061h,061h,061h	; 2666  effffff....B`aaa
	defb 061h,061h,061h,061h,0e2h,010h,00fh,042h,0e3h,018h,00fh,042h,0e4h,010h,010h,042h	; 2676  aaaa...B...B...B
	defb 0e3h,018h,010h,042h,0e4h,010h,011h,042h,0e3h,018h,011h,042h,0e4h,010h,012h,042h	; 2686  ...B...B...B...B
	defb 0e3h,018h,012h,042h,0e4h,010h,013h,042h,0e3h,018h,013h,042h,0e4h,010h,014h,042h	; 2696  ...B...B...B...B
	defb 0e3h,018h,014h,042h,0e4h,010h,015h,042h,0e3h,018h,015h,042h,0e4h,010h,016h,042h	; 26a6  ...B...B...B...B
	defb 0e3h,018h,016h,042h,0e4h,010h,017h,042h,065h,066h,066h,066h,066h,066h,066h,066h	; 26b6  ...B...Befffffff
	defb 0e7h,0ffh,008h,00eh,042h,060h,061h,061h,061h,061h,061h,061h,061h,0e2h,008h,00fh	; 26c6  ....B`aaaaaaa...
	defb 042h,0e3h,010h,00fh,042h,0e4h,008h,010h,042h,0e3h,010h,010h,042h,0e4h,008h,011h	; 26d6  B...B...B...B...
	defb 042h,0e3h,010h,011h,042h,0e4h,008h,012h,042h,0e3h,010h,012h,042h,0e4h,008h,013h	; 26e6  B...B...B...B...
	defb 042h,0e3h,010h,013h,042h,0e4h,008h,014h,042h,0e3h,010h,014h,042h,0e4h,008h,015h	; 26f6  B...B...B...B...
	defb 042h,0e3h,010h,015h,042h,0e4h,008h,016h,042h,0e3h,010h,016h,042h,0e4h,008h,017h	; 2706  B...B...B...B...
	defb 042h,065h,066h,066h,066h,066h,066h,066h,066h,0e7h,0ffh,000h,00eh,042h,060h,061h	; 2716  Befffffff....B`a
	defb 061h,061h,061h,061h,061h,061h,0e2h,000h,00fh,042h,0e3h,008h,00fh,042h,0e4h,000h	; 2726  aaaaaa...B...B..
	defb 010h,042h,0e3h,008h,010h,042h,0e4h,000h,011h,042h,0e3h,008h,011h,042h,0e4h,000h	; 2736  .B...B...B...B..
	defb 012h,042h,0e3h,008h,012h,042h,0e4h,000h,013h,042h,0e3h,008h,013h,042h,0e4h,000h	; 2746  .B...B...B...B..
	defb 014h,042h,0e3h,008h,014h,042h,0e4h,000h,015h,042h,0e3h,008h,015h,042h,0e4h,000h	; 2756  .B...B...B...B..
	defb 016h,042h,0e3h,008h,016h,042h,0e4h,000h,017h,042h,065h,066h,066h,066h,066h,066h	; 2766  .B...B...Befffff
	defb 066h,066h,0e7h,0ffh,000h,005h,042h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h	; 2776  ff....B        .
	defb 000h,006h,042h,0a0h,008h,006h,042h,0a0h,000h,007h,042h,0a0h,008h,007h,042h,0a0h	; 2786  ..B...B...B...B.
	defb 000h,008h,042h,0a0h,008h,008h,042h,0a0h,000h,009h,042h,0a0h,008h,009h,042h,0a0h	; 2796  ..B...B...B...B.
	defb 000h,00ah,042h,0a0h,008h,00ah,042h,0a0h,000h,00bh,042h,0a0h,008h,00bh,042h,0a0h	; 27a6  ..B...B...B...B.
	defb 000h,00ch,042h,0a0h,008h,00ch,042h,0a0h,000h,00dh,042h,0a0h,008h,00dh,042h,0a0h	; 27b6  ..B...B...B...B.
	defb 000h,00eh,042h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh,008h,005h,042h	; 27c6  ..B        ....B
	defb 020h,020h,020h,020h,020h,020h,020h,020h,0a0h,008h,006h,042h,0a0h,010h,006h,042h	; 27d6          ...B...B
	defb 0a0h,008h,007h,042h,0a0h,010h,007h,042h,0a0h,008h,008h,042h,0a0h,010h,008h,042h	; 27e6  ...B...B...B...B
	defb 0a0h,008h,009h,042h,0a0h,010h,009h,042h,0a0h,008h,00ah,042h,0a0h,010h,00ah,042h	; 27f6  ...B...B...B...B
	defb 0a0h,008h,00bh,042h,0a0h,010h,00bh,042h,0a0h,008h,00ch,042h,0a0h,010h,00ch,042h	; 2806  ...B...B...B...B
	defb 0a0h,008h,00dh,042h,0a0h,010h,00dh,042h,0a0h,008h,00eh,042h,020h,020h,020h,020h	; 2816  ...B...B...B    
	defb 020h,020h,020h,020h,0a0h,0ffh,010h,005h,042h,020h,020h,020h,020h,020h,020h,020h	; 2826      ....B       
	defb 020h,0a0h,010h,006h,042h,0a0h,018h,006h,042h,0a0h,010h,007h,042h,0a0h,018h,007h	; 2836   ...B...B...B...
	defb 042h,0a0h,010h,008h,042h,0a0h,018h,008h,042h,0a0h,010h,009h,042h,0a0h,018h,009h	; 2846  B...B...B...B...
	defb 042h,0a0h,010h,00ah,042h,0a0h,018h,00ah,042h,0a0h,010h,00bh,042h,0a0h,018h,00bh	; 2856  B...B...B...B...
	defb 042h,0a0h,010h,00ch,042h,0a0h,018h,00ch,042h,0a0h,010h,00dh,042h,0a0h,018h,00dh	; 2866  B...B...B...B...
	defb 042h,0a0h,010h,00eh,042h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh,018h	; 2876  B...B        ...
	defb 005h,042h,020h,020h,020h,020h,020h,020h,020h,0a0h,018h,006h,042h,0a0h,018h,007h	; 2886  .B       ...B...
	defb 042h,0a0h,018h,008h,042h,0a0h,018h,009h,042h,0a0h,018h,00ah,042h,0a0h,018h,00bh	; 2896  B...B...B...B...
	defb 042h,0a0h,018h,00ch,042h,0a0h,018h,00dh,042h,0a0h,018h,00eh,042h,020h,020h,020h	; 28a6  B...B...B...B   
	defb 020h,020h,020h,020h,0a0h,0ffh,018h,00eh,042h,020h,020h,020h,020h,020h,020h,020h	; 28b6      ....B       
	defb 0a0h,018h,00fh,042h,0a0h,018h,010h,042h,0a0h,018h,011h,042h,0a0h,018h,012h,042h	; 28c6  ...B...B...B...B
	defb 0a0h,018h,013h,042h,0a0h,018h,014h,042h,0a0h,018h,015h,042h,0a0h,018h,016h,042h	; 28d6  ...B...B...B...B
	defb 0a0h,018h,017h,042h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh,010h,00eh,042h	; 28e6  ...B       ....B
	defb 020h,020h,020h,020h,020h,020h,020h,020h,0a0h,010h,00fh,042h,0a0h,018h,00fh,042h	; 28f6          ...B...B
	defb 0a0h,010h,010h,042h,0a0h,018h,010h,042h,0a0h,010h,011h,042h,0a0h,018h,011h,042h	; 2906  ...B...B...B...B
	defb 0a0h,010h,012h,042h,0a0h,018h,012h,042h,0a0h,010h,013h,042h,0a0h,018h,013h,042h	; 2916  ...B...B...B...B
	defb 0a0h,010h,014h,042h,0a0h,018h,014h,042h,0a0h,010h,015h,042h,0a0h,018h,015h,042h	; 2926  ...B...B...B...B
	defb 0a0h,010h,016h,042h,0a0h,018h,016h,042h,0a0h,010h,017h,042h,020h,020h,020h,020h	; 2936  ...B...B...B    
	defb 020h,020h,020h,020h,0a0h,0ffh,008h,00eh,042h,020h,020h,020h,020h,020h,020h,020h	; 2946      ....B       
	defb 020h,0a0h,008h,00fh,042h,0a0h,010h,00fh,042h,0a0h,008h,010h,042h,0a0h,010h,010h	; 2956   ...B...B...B...
	defb 042h,0a0h,008h,011h,042h,0a0h,010h,011h,042h,0a0h,008h,012h,042h,0a0h,010h,012h	; 2966  B...B...B...B...
	defb 042h,0a0h,008h,013h,042h,0a0h,010h,013h,042h,0a0h,008h,014h,042h,0a0h,010h,014h	; 2976  B...B...B...B...
	defb 042h,0a0h,008h,015h,042h,0a0h,010h,015h,042h,0a0h,008h,016h,042h,0a0h,010h,016h	; 2986  B...B...B...B...
	defb 042h,0a0h,008h,017h,042h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh,000h	; 2996  B...B        ...
	defb 00eh,042h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,000h,00fh,042h,0a0h,008h	; 29a6  .B        ...B..
	defb 00fh,042h,0a0h,000h,010h,042h,0a0h,008h,010h,042h,0a0h,000h,011h,042h,0a0h,008h	; 29b6  .B...B...B...B..
	defb 011h,042h,0a0h,000h,012h,042h,0a0h,008h,012h,042h,0a0h,000h,013h,042h,0a0h,008h	; 29c6  .B...B...B...B..
	defb 013h,042h,0a0h,000h,014h,042h,0a0h,008h,014h,042h,0a0h,000h,015h,042h,0a0h,008h	; 29d6  .B...B...B...B..
	defb 015h,042h,0a0h,000h,016h,042h,0a0h,008h,016h,042h,0a0h,000h,017h,042h,020h,020h	; 29e6  .B...B...B...B  
	defb 020h,020h,020h,020h,020h,020h,0a0h,0ffh	; 29f6        ..

; ----------------------------------------------------------------------
; DATOS colores_de_ficha_normal: Colores de ficha normal
;   0x29fe..0x2a36  (56 bytes)
DATA_colores_de_ficha_normal:
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 29fe  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 2a0e  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 2a1e  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h	; 2a2e  ........

; ----------------------------------------------------------------------
; DATOS colores_de_ficha_usada: Colores de ficha usada
;   0x2a36..0x2a6e  (56 bytes)
DATA_colores_de_ficha_usada:
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 2a36  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 2a46  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 2a56  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h	; 2a66  ........

; ----------------------------------------------------------------------
; DATOS colores_de_ficha_elegida: Colores de ficha elegida
;   0x2a6e..0x2aa6  (56 bytes)
DATA_colores_de_ficha_elegida:
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 2a6e  GGGGGGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 2a7e  GGGGGGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 2a8e  GGGGGGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h	; 2a9e  GGGGGGGG

; ----------------------------------------------------------------------
; DATOS texto_de_elegir: Texto de elegir
;   0x2aa6..0x2ad9  (51 bytes)
DATA_texto_de_elegir:
	defb 005h,002h,046h,045h,04ch,049h,047h,045h,020h,054h,055h,053h,020h,041h,044h,056h	; 2aa6  ..FELIGE TUS ADV
	defb 045h,052h,053h,041h,052h,049h,04fh,053h,0bah,005h,004h,042h,050h,055h,04ch,053h	; 2ab6  ERSARIOS...BPULS
	defb 041h,020h,045h,04eh,054h,045h,052h,020h,050h,041h,052h,041h,020h,053h,041h,04ch	; 2ac6  A ENTER PARA SAL
	defb 049h,0d2h,0ffh	; 2ad6

; ======================================================================
; CODIGO 0x2ad9..0x2c6a  (401 bytes)
; ======================================================================


ficha_de_un_corredor:		; Nombre, edad y peso, y las opciones
	ld l,070h		;2ad9
	ld h,000h		;2adb
	ld e,00fh		;2add
	ld d,016h		;2adf
	ld c,005h		;2ae1
	ld b,004h		;2ae3
	call pinta_un_recuadro		;2ae5   ; se abre desde el centro
	call copia_el_nombre_a_la_ficha		;2ae8   ; copia el nombre a la ficha
	ld a,(ix+001h)		;2aeb
	call numero_en_letras		;2aee   ; A, en decenas y unidades
	ld hl,02d0ch		;2af1   ; edad en letras
	ld (hl),b			;2af4   ; guarda B en edad en letras
	inc hl			;2af5   ; HL al byte siguiente de edad en letras
	ld a,c			;2af6
	add a,080h		;2af7   ; A + 0x80
	ld (hl),a			;2af9   ; lo guarda en edad en letras
	ld a,(ix+002h)		;2afa
	call numero_en_letras		;2afd   ; A, en decenas y unidades
	ld hl,02d11h		;2b00   ; peso en letras
	ld (hl),b			;2b03   ; guarda B en peso en letras
	inc hl			;2b04   ; HL al byte siguiente de peso en letras
	ld a,c			;2b05
	add a,080h		;2b06   ; A + 0x80
	ld (hl),a			;2b08   ; lo guarda en peso en letras
	call dale_puesto_en_las_cuatro_etapas		;2b09   ; dale puesto en las cuatro etapas
	ld a,(024ach)		;2b0c   ; la ficha resaltada
	ld hl,024b6h		;2b0f   ; los sitios de las fichas
	add a,a			;2b12   ; x 4: la ficha resaltada
	add a,a			;2b13   ; x 4: la ficha resaltada
	add a,l			;2b14   ; HL + A, sin tocar otros registros: los sitios de las fichas
	ld l,a			;2b15   ; L, ya sumado
	adc a,h			;2b16   ; el acarreo pasa a H
	sub l			;2b17   ; sin contar L dos veces
	ld h,a			;2b18   ; H, ya sumado: HL listo
	ld e,(hl)			;2b19   ; E, byte bajo de la direccion leida
	inc hl			;2b1a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2b1b   ; D, byte alto: 56 vueltas
	inc hl			;2b1c   ; HL al byte siguiente, para la proxima
	ex de,hl			;2b1d   ; HL pasa a DE, y al reves
	ld b,038h		;2b1e   ; 56 vueltas
	ld c,038h		;2b20
	ld d,008h		;2b22
	ld e,007h		;2b24
	call dibujo_de_un_color		;2b26   ; B y C, en casillas
	ld de,00707h		;2b29
	ld hl,02a6eh		;2b2c   ; colores de ficha elegida
	ld b,008h		;2b2f   ; 8 vueltas
	ld c,007h		;2b31
	call pega_un_dibujo		;2b33   ; puntos y colores
	ld ix,02cbch		;2b36   ; textos de la ficha
	call escribe_los_textos		;2b3a   ; columna, linea y texto, hasta un 0xFF
ensenia_la_ficha:		; Ensenia la ficha
	ld ix,02d14h		;2b3d   ; letrero del nombre
	call escribe_los_textos		;2b41   ; columna, linea y texto, hasta un 0xFF
opciones_de_la_ficha:		; S, cambiar el nombre; I, el informe
	halt			;2b44
	call mira_el_mando		;2b45   ; un bit por direccion
	bit 4,a		;2b48   ; bit 4 de A?
	jr nz,ficha_vista		;2b4a   ; si: ficha vista
	call que_tecla_se_pulsa		;2b4c   ; su letra en A
	jr nz,opciones_de_la_ficha		;2b4f   ; no: S, cambiar el nombre
	cp 053h		;2b51   ; 0x53?
	jr z,cambia_su_nombre		;2b53   ; si: cambia su nombre
	cp 049h		;2b55   ; 0x49?
	jr nz,ficha_vista		;2b57   ; no: ficha vista
	call informe		;2b59   ; los cuatro puestos previstos y los puntos
	ret			;2b5c   ; fin de opciones_de_la_ficha
ficha_vista:		; Ficha vista
	ret			;2b5d   ; otra tecla: deja la ficha
cambia_su_nombre:		; Cambia su nombre
	call que_tecla_se_pulsa		;2b5e   ; su letra en A
	cp 053h		;2b61   ; 0x53?
	jr z,cambia_su_nombre		;2b63   ; si: cambia su nombre
	call escribe_el_nombre_de_un_corredor		;2b65   ; escribe el nombre de un corredor
	jp ensenia_la_ficha		;2b68   ; ensenia la ficha
escribe_el_nombre_de_un_corredor:		; Escribe el nombre de un corredor
	ld hl,02d14h		;2b6b   ; letrero del nombre
	ld (02c6bh),hl		;2b6e   ; guarda el letrero del nombre
	ld hl,02d17h		;2b71
	ld (02c6dh),hl		;2b74   ; guarda el texto del nombre
teclea_un_nombre:		; Siete letras
	call datos_de_un_corredor		;2b77   ; IX, su ficha
	ld a,001h		;2b7a
	call color_del_borde		;2b7c   ; color del borde
	xor a			;2b7f   ; A a cero, para por que letra se va
	ld (02c6fh),a		;2b80   ; guarda por que letra se va
	ld hl,(02c93h)		;2b83   ; el nombre que se escribe
	ld (02c70h),hl		;2b86   ; guarda donde va la letra
	ld e,l			;2b89   ; el nombre que se escribe, byte bajo, a E
	ld d,h			;2b8a   ; el nombre que se escribe, byte alto, a D
	inc de			;2b8b   ; DE al byte siguiente, para la proxima
	ld bc,00007h		;2b8c   ; 7 bytes
	ld (hl),03bh		;2b8f   ; 0x3B, en el nombre que se escribe
	ldir		;2b91   ; copia el nombre que se escribe
	ld hl,(02c93h)		;2b93   ; el nombre que se escribe
	ld (hl),020h		;2b96   ; 0x20, en el nombre que se escribe
espera_una_letra:		; Espera una letra
	ld b,007h		;2b98   ; 7 vueltas
unos_cuadros_mas:		; Unos cuadros mas
	push bc			;2b9a   ; guarda BC mientras llama a que_tecla_se_pulsa
	halt			;2b9b
	call que_tecla_se_pulsa		;2b9c   ; su letra en A
	pop bc			;2b9f   ; BC otra vez: su letra en A
	jr z,mira_que_letra_es		;2ba0   ; si: mira que letra es
	djnz unos_cuadros_mas		;2ba2   ; repite desde 0x2B9A, 7 vueltas: su letra en A
	call que_tecla_se_pulsa		;2ba4   ; su letra en A
	jr nz,espera_una_letra		;2ba7   ; no: espera una letra
mira_que_letra_es:		; Mira que letra es
	ld (02c6ah),a		;2ba9   ; guarda la ultima letra pulsada
	ld hl,(02c70h)		;2bac   ; donde va la letra
	cp 05bh		;2baf   ; 0x5B?
	jr nc,espera_una_letra		;2bb1   ; no: espera una letra
	cp 041h		;2bb3   ; 0x41?
	jr nc,pon_la_letra		;2bb5   ; no: pon la letra
	cp 00dh		;2bb7   ; 0x0D?
	jr z,fin_del_nombre		;2bb9   ; si: fin del nombre
	cp 010h		;2bbb   ; 0x10?
	jr z,borra_una_letra		;2bbd   ; si: borra una letra
	cp 020h		;2bbf   ; 0x20?
	jr nz,espera_una_letra		;2bc1   ; no: espera una letra
pon_la_letra:		; Pon la letra
	ld (hl),a			;2bc3   ; lo guarda en donde va la letra
	jr pasa_a_la_siguiente		;2bc4   ; pasa a la siguiente
fin_del_nombre:		; Fin del nombre
	ld a,(02c6fh)		;2bc6   ; por que letra se va
	cp 007h		;2bc9   ; por que letra se va: 7?
	jr nz,rellena_con_espacios		;2bcb   ; no: rellena con espacios
	ld hl,(02c70h)		;2bcd   ; donde va la letra
	ld a,(hl)			;2bd0   ; lee donde va la letra
	cp 03bh		;2bd1   ; donde va la letra: 0x3B?
	jr nz,nombre_acabado		;2bd3   ; no: nombre acabado
	ld (hl),020h		;2bd5   ; 0x20, en donde va la letra
	jr nombre_acabado		;2bd7   ; nombre acabado
rellena_con_espacios:		; Rellena con espacios
	ld hl,(02c70h)		;2bd9   ; donde va la letra
un_espacio:		; Un espacio
	ld (hl),020h		;2bdc
	ld a,(02c6fh)		;2bde   ; por que letra se va
	inc a			;2be1   ; por que letra se va + 1
	ld (02c6fh),a		;2be2   ; guarda por que letra se va
	cp 008h		;2be5   ; por que letra se va: 8?
	jr nc,nombre_acabado		;2be7   ; no: nombre acabado
	ld c,a			;2be9   ; por que letra se va, a C
	ld b,000h		;2bea   ; 0 vueltas
	ld hl,(02c93h)		;2bec   ; el nombre que se escribe
	add hl,bc			;2bef   ; el nombre que se escribe + BC
	ld (02c70h),hl		;2bf0   ; guarda donde va la letra
	jr un_espacio		;2bf3   ; un espacio
borra_una_letra:		; Borra una letra
	ld a,(02c6fh)		;2bf5   ; por que letra se va
	cp 001h		;2bf8   ; por que letra se va: 1?
	jr c,espera_una_letra		;2bfa   ; si: espera una letra
	ld (hl),03bh		;2bfc   ; 0x3B, en donde va la letra
	dec a			;2bfe   ; por que letra se va - 1
	ld (02c6fh),a		;2bff   ; guarda por que letra se va
	ld c,a			;2c02   ; por que letra se va, a C
	ld b,000h		;2c03   ; 0 vueltas
	ld hl,(02c93h)		;2c05   ; el nombre que se escribe
	add hl,bc			;2c08   ; el nombre que se escribe + BC
	ld (hl),020h		;2c09   ; 0x20, en el nombre que se escribe
	ld (02c70h),hl		;2c0b   ; guarda donde va la letra
	call copia_el_nombre_al_texto		;2c0e   ; copia el nombre al texto
	ld ix,(02c6bh)		;2c11   ; el letrero del nombre
	call escribe_los_textos		;2c15   ; columna, linea y texto, hasta un 0xFF
espera_que_suelte_el_borrar:		; Espera que suelte el borrar
	call que_tecla_se_pulsa		;2c18   ; su letra en A
	cp 010h		;2c1b   ; 0x10?
	jr z,espera_que_suelte_el_borrar		;2c1d   ; si: espera que suelte el borrar
	jp espera_una_letra		;2c1f   ; espera una letra
pasa_a_la_siguiente:		; Pasa a la siguiente
	ld a,(02c6fh)		;2c22   ; por que letra se va
	cp 007h		;2c25   ; por que letra se va: 7?
	jr z,ensenia_lo_escrito		;2c27   ; si: ensenia lo escrito
	inc a			;2c29   ; por que letra se va + 1
	ld (02c6fh),a		;2c2a   ; guarda por que letra se va
	ld c,a			;2c2d   ; por que letra se va, a C
	ld b,000h		;2c2e   ; 0 vueltas
	ld hl,(02c93h)		;2c30   ; el nombre que se escribe
	add hl,bc			;2c33   ; el nombre que se escribe + BC
	ld (hl),020h		;2c34   ; 0x20, en el nombre que se escribe
	ld (02c70h),hl		;2c36   ; guarda donde va la letra
ensenia_lo_escrito:		; Ensenia lo escrito
	call copia_el_nombre_al_texto		;2c39   ; copia el nombre al texto
	ld ix,(02c6bh)		;2c3c   ; el letrero del nombre
	call escribe_los_textos		;2c40   ; columna, linea y texto, hasta un 0xFF
espera_que_suelte_la_letra:		; Espera que suelte la letra
	call que_tecla_se_pulsa		;2c43   ; su letra en A
	ld c,a			;2c46
	ld a,(02c6ah)		;2c47   ; la ultima letra pulsada
	cp c			;2c4a   ; la ultima letra pulsada, contra C
	jr z,espera_que_suelte_la_letra		;2c4b   ; si: espera que suelte la letra
	jp espera_una_letra		;2c4d   ; espera una letra
nombre_acabado:		; Nombre acabado
	call copia_el_nombre_al_texto		;2c50   ; copia el nombre al texto
	ld ix,(02c6bh)		;2c53   ; el letrero del nombre
	call escribe_los_textos		;2c57   ; columna, linea y texto, hasta un 0xFF
	ld b,032h		;2c5a   ; 50 vueltas
espera_un_segundo:		; Espera un segundo
	halt			;2c5c
	djnz espera_un_segundo		;2c5d   ; repite desde 0x2C5C, 50 vueltas: su letra en A
espera_que_no_haya_tecla:		; Espera que no haya tecla
	call que_tecla_se_pulsa		;2c5f   ; su letra en A
	ld c,a			;2c62
	ld a,(02c6ah)		;2c63   ; la ultima letra pulsada
	cp c			;2c66   ; la ultima letra pulsada, contra C
	jr z,espera_que_no_haya_tecla		;2c67   ; si: espera que no haya tecla
	ret			;2c69   ; fin de espera_que_no_haya_tecla

; ----------------------------------------------------------------------
; DATOS estado_del_teclado_de_nombres: Estado del teclado de nombres
;   0x2c6a..0x2c72  (8 bytes)
DATA_estado_del_teclado_de_nombres:
	defb 000h,014h,02dh,017h,02dh,000h,000h,000h	; 2c6a  ..-.-...

; ======================================================================
; CODIGO 0x2c72..0x2c93  (33 bytes)
; ======================================================================


copia_el_nombre_al_texto:		; Copia el nombre al texto
	call datos_de_un_corredor		;2c72   ; IX, su ficha
	ld de,(02c6dh)		;2c75   ; el texto del nombre
	ld bc,00007h		;2c79   ; 7 bytes
	ldir		;2c7c   ; copia BC bytes de HL a DE en: el texto del nombre
	ld a,(hl)			;2c7e   ; lee el byte que toca
	add a,080h		;2c7f   ; A + 0x80
	ld (de),a			;2c81   ; lo guarda en el texto del nombre
	ret			;2c82   ; fin de copia_el_nombre_al_texto
copia_el_nombre_a_la_ficha:		; Copia el nombre a la ficha
	call datos_de_un_corredor		;2c83   ; IX, su ficha
	ld de,02d17h		;2c86
	ld bc,00007h		;2c89   ; 7 bytes
	ldir		;2c8c   ; copia BC bytes de HL a DE
	ld a,(hl)			;2c8e   ; lee el byte que toca
	add a,080h		;2c8f   ; A + 0x80
	ld (de),a			;2c91   ; lo guarda donde apunta DE
	ret			;2c92   ; fin de copia_el_nombre_a_la_ficha

; ----------------------------------------------------------------------
; DATOS nombre_que_se_escribe: Nombre que se escribe
;   0x2c93..0x2c95  (2 bytes)
DATA_nombre_que_se_escribe:
	defb 000h,000h	; 2c93

; ======================================================================
; CODIGO 0x2c95..0x2cbb  (38 bytes)
; ======================================================================


datos_de_un_corredor:		; IX, su ficha; HL, su nombre
	ld a,(024ach)		;2c95   ; la ficha resaltada
	ld hl,02d20h		;2c98   ; cuatro bytes
	add a,a			;2c9b   ; x 4: la ficha resaltada
	add a,a			;2c9c   ; x 4: la ficha resaltada
	add a,l			;2c9d   ; HL + A, sin tocar otros registros: cuatro bytes
	ld l,a			;2c9e   ; L, ya sumado
	adc a,h			;2c9f   ; el acarreo pasa a H
	sub l			;2ca0   ; sin contar L dos veces
	ld h,a			;2ca1   ; H, ya sumado: HL listo
	push hl			;2ca2   ; HL pasa a IX
	pop ix		;2ca3   ; y ya esta en IX
	ld a,(ix+000h)		;2ca5
	dec a			;2ca8
	ld (02cbbh),a		;2ca9   ; guarda el corredor que se mira
	ld hl,01021h		;2cac   ; los nombres
	add a,a			;2caf   ; ocho letras por nombre
	add a,a			;2cb0   ; ocho letras por nombre
	add a,a			;2cb1   ; ocho letras por nombre
	add a,l			;2cb2   ; HL + A, sin tocar otros registros: los nombres
	ld l,a			;2cb3   ; L, ya sumado
	adc a,h			;2cb4   ; el acarreo pasa a H
	sub l			;2cb5   ; sin contar L dos veces
	ld h,a			;2cb6   ; H, ya sumado: HL listo
	ld (02c93h),hl		;2cb7   ; guarda el nombre que se escribe
	ret			;2cba   ; fin de datos_de_un_corredor

; ----------------------------------------------------------------------
; DATOS corredor_que_se_mira: Corredor que se mira
;   0x2cbb..0x2cbc  (1 bytes)
DATA_corredor_que_se_mira:
	defb 000h	; 2cbb

; ----------------------------------------------------------------------
; DATOS textos_de_la_ficha: Textos de la ficha
;   0x2cbc..0x2d0c  (80 bytes)
DATA_textos_de_la_ficha:
	defb 006h,005h,073h,050h,055h,04ch,053h,041h,020h,053h,020h,020h,050h,041h,052h,041h	; 2cbc  ..sPULSA S  PARA
	defb 020h,04eh,04fh,04dh,042h,052h,0c5h,010h,008h,070h,04eh,04fh,04dh,042h,052h,045h	; 2ccc   NOMBR...pNOMBRE
	defb 0bah,010h,00bh,070h,045h,044h,041h,044h,0bah,010h,00dh,070h,050h,045h,053h,04fh	; 2cdc  ...pEDAD...pPESO
	defb 0bah,00ah,010h,072h,049h,020h,020h,050h,041h,052h,041h,020h,04dh,041h,0d3h,00ah	; 2cec  ...rI  PARA MA..
	defb 011h,072h,049h,04eh,046h,04fh,052h,04dh,041h,043h,049h,04fh,0ceh,017h,00bh,078h	; 2cfc  .rINFORMACIO...x

; ----------------------------------------------------------------------
; DATOS edad_en_letras: Edad en letras
;   0x2d0c..0x2d11  (5 bytes)
DATA_edad_en_letras:
	defb 030h,0b1h,017h,00dh,078h	; 2d0c

; ----------------------------------------------------------------------
; DATOS peso_en_letras: Peso en letras
;   0x2d11..0x2d14  (3 bytes)
DATA_peso_en_letras:
	defb 030h,0b1h,0ffh	; 2d11

; ----------------------------------------------------------------------
; DATOS letrero_del_nombre: Letrero del nombre
;   0x2d14..0x2d20  (12 bytes)
DATA_letrero_del_nombre:
	defb 011h,009h,078h,030h,031h,032h,033h,034h,035h,036h,0b7h,0ffh	; 2d14  ..x0123456..

; ----------------------------------------------------------------------
; DATOS datos_de_los_corredores: Cuatro bytes: numero, edad y peso
;   0x2d20..0x2d44  (36 bytes)
DATA_datos_de_los_corredores:
	defb 002h,017h,043h,000h,007h,01bh,046h,000h,001h,019h,046h,000h,008h,015h,041h,000h	; 2d20  ..C...F...F...A.
	defb 006h,01ch,049h,000h,005h,01bh,04ah,000h,004h,014h,045h,000h,003h,01ah,048h,000h	; 2d30  ..I...J...E...H.
	defb 009h,018h,043h,000h	; 2d40

; ======================================================================
; CODIGO 0x2d44..0x2ed1  (397 bytes)
; ======================================================================


informe:		; Los cuatro puestos previstos y los puntos
	ld l,000h		;2d44
	ld h,000h		;2d46
	ld e,018h		;2d48
	ld d,020h		;2d4a
	ld c,000h		;2d4c
	ld b,000h		;2d4e
	call pinta_un_recuadro		;2d50   ; se abre desde el centro
	call datos_del_informe		;2d53   ; datos del informe
	call puestos_y_puntos		;2d56   ; lo que se espera de el en cada etapa
	ld a,(024ach)		;2d59   ; la ficha resaltada
	ld hl,024b6h		;2d5c   ; los sitios de las fichas
	add a,a			;2d5f   ; x 4: la ficha resaltada
	add a,a			;2d60   ; x 4: la ficha resaltada
	add a,l			;2d61   ; HL + A, sin tocar otros registros: los sitios de las fichas
	ld l,a			;2d62   ; L, ya sumado
	adc a,h			;2d63   ; el acarreo pasa a H
	sub l			;2d64   ; sin contar L dos veces
	ld h,a			;2d65   ; H, ya sumado: HL listo
	ld e,(hl)			;2d66   ; E, byte bajo de la direccion leida
	inc hl			;2d67   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;2d68   ; D, byte alto de la direccion leida
	inc hl			;2d69   ; HL al byte siguiente, para la proxima
	ex de,hl			;2d6a   ; HL pasa a DE, y al reves
	ld b,000h		;2d6b
	ld c,000h		;2d6d
	ld d,008h		;2d6f
	ld e,007h		;2d71
	call dibujo_de_un_color		;2d73   ; B y C, en casillas
	ld de,00000h		;2d76
	ld hl,02a6eh		;2d79   ; colores de ficha elegida
	ld b,008h		;2d7c
	ld c,007h		;2d7e
	call pega_un_dibujo		;2d80   ; puntos y colores
	ld hl,03eefh		;2d83
	ld b,000h		;2d86
	ld c,068h		;2d88
	ld d,006h		;2d8a
	ld e,006h		;2d8c
	call dibujo_de_un_color		;2d8e   ; B y C, en casillas
	ld de,0000dh		;2d91
	ld hl,0400fh		;2d94
	ld b,006h		;2d97
	ld c,006h		;2d99
	call pega_un_dibujo		;2d9b   ; puntos y colores
	ld hl,04033h		;2d9e
	ld b,030h		;2da1
	ld c,068h		;2da3
	ld d,006h		;2da5
	ld e,006h		;2da7
	call dibujo_de_un_color		;2da9   ; B y C, en casillas
	ld de,0060dh		;2dac
	ld hl,04153h		;2daf
	ld b,006h		;2db2
	ld c,006h		;2db4
	call pega_un_dibujo		;2db6   ; puntos y colores
	ld hl,04177h		;2db9
	ld b,060h		;2dbc
	ld c,068h		;2dbe
	ld d,006h		;2dc0
	ld e,006h		;2dc2
	call dibujo_de_un_color		;2dc4   ; B y C, en casillas
	ld de,00c0dh		;2dc7
	ld hl,04297h		;2dca
	ld b,006h		;2dcd
	ld c,006h		;2dcf
	call pega_un_dibujo		;2dd1   ; puntos y colores
	ld hl,042bbh		;2dd4
	ld b,090h		;2dd7
	ld c,068h		;2dd9
	ld d,006h		;2ddb
	ld e,006h		;2ddd
	call dibujo_de_un_color		;2ddf   ; B y C, en casillas
	ld de,0120dh		;2de2
	ld hl,043dbh		;2de5
	ld b,006h		;2de8
	ld c,006h		;2dea
	call pega_un_dibujo		;2dec   ; puntos y colores
	ld ix,02f0eh		;2def   ; textos del informe
	call escribe_los_textos		;2df3   ; columna, linea y texto, hasta un 0xFF
	ld ix,02fa8h		;2df6
	call escribe_los_textos		;2dfa   ; columna, linea y texto, hasta un 0xFF
	ld ix,02fc5h		;2dfd
	call escribe_los_textos		;2e01   ; columna, linea y texto, hasta un 0xFF
espera_el_fuego:		; Espera el fuego
	call mira_el_mando		;2e04   ; un bit por direccion
	bit 4,a		;2e07   ; bit 4 de A?
	jr z,espera_el_fuego		;2e09   ; no: espera el fuego
	ret			;2e0b   ; fin de espera_el_fuego
datos_del_informe:		; Datos del informe
	call datos_de_un_corredor		;2e0c   ; IX, su ficha
	ld de,02fbch		;2e0f
	ld bc,00007h		;2e12   ; 7 bytes
	ldir		;2e15   ; copia BC bytes de HL a DE
	ld a,(hl)			;2e17   ; lee el byte que toca
	add a,080h		;2e18   ; A + 0x80
	ld (de),a			;2e1a   ; lo guarda donde apunta DE
	ld a,(ix+001h)		;2e1b
	call numero_en_letras		;2e1e   ; A, en decenas y unidades
	ld hl,02fb0h		;2e21
	ld (hl),b			;2e24
	inc hl			;2e25   ; HL al byte siguiente, que es el que toca
	ld a,c			;2e26
	add a,080h		;2e27   ; A + 0x80
	ld (hl),a			;2e29   ; lo guarda donde apunta HL
	ld a,(ix+002h)		;2e2a
	call numero_en_letras		;2e2d   ; A, en decenas y unidades
	ld hl,02fabh		;2e30
	ld (hl),b			;2e33
	inc hl			;2e34   ; HL al byte siguiente, que es el que toca
	ld a,c			;2e35
	add a,080h		;2e36   ; A + 0x80
	ld (hl),a			;2e38   ; lo guarda donde apunta HL
	ret			;2e39   ; fin de datos_del_informe
puestos_y_puntos:		; Lo que se espera de el en cada etapa
	xor a			;2e3a   ; A a cero, para la suma de los puntos
	ld (02ed7h),a		;2e3b   ; guarda la suma de los puntos
	ld hl,01075h		;2e3e   ; los puestos en la contrarreloj
	ld de,02fc8h		;2e41
	ld bc,02fcdh		;2e44
	ld ix,02eeeh		;2e47   ; puntos de la contrarreloj
	call puesto_en_una_etapa		;2e4b   ; puesto en una etapa
	ld hl,01069h		;2e4e   ; los puestos en el llano
	ld de,02fd2h		;2e51
	ld bc,02fd7h		;2e54
	ld ix,02ef6h		;2e57   ; puntos del llano
	call puesto_en_una_etapa		;2e5b   ; puesto en una etapa
	ld hl,0107dh		;2e5e   ; los puestos en la subida
	ld de,02fdch		;2e61
	ld bc,02fe1h		;2e64
	ld ix,02efeh		;2e67   ; puntos de la subida
	call puesto_en_una_etapa		;2e6b   ; puesto en una etapa
	ld hl,01089h		;2e6e   ; los puestos en la final
	ld de,02fe6h		;2e71
	ld bc,02febh		;2e74
	ld ix,02f06h		;2e77   ; puntos de la final
	call puesto_en_una_etapa		;2e7b   ; puesto en una etapa
	ld a,(02ed7h)		;2e7e   ; la suma de los puntos
	srl a		;2e81   ; entre 2: la suma de los puntos
	call numero_en_letras		;2e83   ; A, en decenas y unidades
	ld hl,02fb5h		;2e86
	ld (hl),b			;2e89
	inc hl			;2e8a   ; HL al byte siguiente, que es el que toca
	ld a,c			;2e8b
	ld (hl),c			;2e8c
	ret			;2e8d   ; fin de puestos_y_puntos
puesto_en_una_etapa:		; Puesto en una etapa
	ld (02ed1h),de		;2e8e   ; guarda donde va el puesto
	ld (02ed3h),bc		;2e92   ; guarda donde van los puntos
	ld (02ed5h),ix		;2e96   ; guarda los puntos de la etapa
	ld a,(02cbbh)		;2e9a   ; el corredor que se mira
	ld c,a			;2e9d   ; el corredor que se mira, a C
	call busca_su_puesto		;2e9e   ; busca su puesto
	ld c,a			;2ea1
	ld b,000h		;2ea2   ; B a cero: solo cuenta C
	push bc			;2ea4   ; guarda BC mientras llama a numero_en_letras
	ld hl,02ee6h		;2ea5   ; de 99 a 30
	add hl,bc			;2ea8   ; de 99 a 30 + BC
	ld a,(hl)			;2ea9   ; lee de 99 a 30
	call numero_en_letras		;2eaa   ; A, en decenas y unidades
	ld hl,(02ed1h)		;2ead   ; donde va el puesto
	ld (hl),b			;2eb0   ; guarda B en donde va el puesto
	inc hl			;2eb1   ; HL al byte siguiente de donde va el puesto
	ld a,c			;2eb2
	add a,080h		;2eb3   ; A + 0x80
	ld (hl),a			;2eb5   ; lo guarda en donde va el puesto
	pop bc			;2eb6   ; BC otra vez: los puntos de la etapa
	ld hl,(02ed5h)		;2eb7   ; los puntos de la etapa
	add hl,bc			;2eba   ; los puntos de la etapa + BC
	ld c,(hl)			;2ebb   ; C, de los puntos de la etapa
	ld a,(02ed7h)		;2ebc   ; la suma de los puntos
	add a,c			;2ebf   ; la suma de los puntos + los puntos de la etapa
	ld (02ed7h),a		;2ec0   ; guarda la suma de los puntos
	ld a,c			;2ec3   ; los puntos de la etapa, a A
	call numero_en_letras		;2ec4   ; A, en decenas y unidades
	ld hl,(02ed3h)		;2ec7   ; donde van los puntos
	ld (hl),b			;2eca   ; guarda B en donde van los puntos
	inc hl			;2ecb   ; HL al byte siguiente de donde van los puntos
	ld a,c			;2ecc
	add a,080h		;2ecd   ; A + 0x80
	ld (hl),a			;2ecf   ; lo guarda en donde van los puntos
	ret			;2ed0   ; fin de puesto_en_una_etapa

; ----------------------------------------------------------------------
; DATOS cuentas_del_informe: Cuentas del informe
;   0x2ed1..0x2ed8  (7 bytes)
DATA_cuentas_del_informe:
	defb 000h,000h,000h,000h,000h,000h,000h	; 2ed1

; ======================================================================
; CODIGO 0x2ed8..0x2ee6  (14 bytes)
; ======================================================================


busca_su_puesto:		; Busca su puesto
	inc c			;2ed8
	ld b,008h		;2ed9   ; 8 vueltas
mira_un_puesto:		; Mira un puesto
	ld a,(hl)			;2edb   ; lee el byte que toca
	cp c			;2edc
	jr z,puesto_encontrado		;2edd   ; si: puesto encontrado
	inc hl			;2edf   ; HL al byte siguiente, para la proxima
	djnz mira_un_puesto		;2ee0   ; repite desde 0x2EDB, 8 vueltas
puesto_encontrado:		; Puesto encontrado
	ld a,008h		;2ee2   ; 8 menos B
	sub b			;2ee4   ; 8 menos B - B
	ret			;2ee5   ; fin de puesto_encontrado

; ----------------------------------------------------------------------
; DATOS nota_segun_el_puesto: De 99 a 30
;   0x2ee6..0x2eee  (8 bytes)
DATA_nota_segun_el_puesto:
	defb 063h,05ah,050h,046h,03ch,032h,028h,01eh	; 2ee6  cZPF<2(.

; ----------------------------------------------------------------------
; DATOS puntos_de_la_contrarreloj: Puntos de la contrarreloj
;   0x2eee..0x2ef6  (8 bytes)
DATA_puntos_de_la_contrarreloj:
	defb 045h,03fh,038h,031h,02ah,023h,01ch,015h	; 2eee  E?81*#..

; ----------------------------------------------------------------------
; DATOS puntos_del_llano: Puntos del llano
;   0x2ef6..0x2efe  (8 bytes)
DATA_puntos_del_llano:
	defb 027h,024h,020h,01ch,018h,014h,010h,00ch	; 2ef6  '$ .....

; ----------------------------------------------------------------------
; DATOS puntos_de_la_subida: Puntos de la subida
;   0x2efe..0x2f06  (8 bytes)
DATA_puntos_de_la_subida:
	defb 031h,02dh,028h,023h,01eh,019h,014h,00fh	; 2efe  1-(#....

; ----------------------------------------------------------------------
; DATOS puntos_de_la_final: Puntos de la final
;   0x2f06..0x2f0e  (8 bytes)
DATA_puntos_de_la_final:
	defb 027h,024h,020h,01ch,018h,014h,010h,00ch	; 2f06  '$ .....

; ----------------------------------------------------------------------
; DATOS textos_del_informe: Textos del informe
;   0x2f0e..0x2fee  (224 bytes)
DATA_textos_del_informe:
	defb 000h,009h,042h,04eh,04fh,04dh,042h,052h,045h,0bah,000h,00dh,042h,050h,045h,053h	; 2f0e  ..BNOMBRE...BPES
	defb 04fh,0bah,000h,011h,042h,045h,044h,041h,044h,0bah,000h,015h,042h,056h,041h,04ch	; 2f1e  O...BEDAD...BVAL
	defb 049h,041h,0bah,006h,00eh,045h,04bh,047h,053h,0bbh,006h,012h,045h,041h,05fh,04fh	; 2f2e  IA...EKGS...EA_O
	defb 0d3h,013h,001h,044h,043h,04fh,04eh,054h,052h,041h,052h,045h,04ch,04fh,0cah,013h	; 2f3e  ...DCONTRARELO..
	defb 007h,044h,045h,054h,041h,050h,041h,020h,04ch,04ch,041h,04eh,04fh,0d3h,013h,00dh	; 2f4e  .DETAPA LLANO...
	defb 044h,045h,054h,041h,050h,041h,020h,053h,055h,042h,049h,044h,0c1h,013h,013h,044h	; 2f5e  DETAPA SUBID...D
	defb 053h,050h,052h,049h,04eh,054h,020h,041h,020h,04dh,045h,054h,0c1h,016h,003h,045h	; 2f6e  SPRINT A MET...E
	defb 0deh,01ch,003h,045h,050h,054h,04fh,0d3h,016h,009h,045h,0deh,01ch,009h,045h,050h	; 2f7e  ...EPTO...E...EP
	defb 054h,04fh,0d3h,016h,00fh,045h,0deh,01ch,00fh,045h,050h,054h,04fh,0d3h,016h,015h	; 2f8e  TO...E...EPTO...
	defb 045h,0deh,01ch,015h,045h,050h,054h,04fh,0d3h,0ffh,003h,00eh,045h,030h,0b1h,003h	; 2f9e  E...EPTO....E0..
	defb 012h,045h,030h,0b1h,003h,016h,045h,030h,031h,020h,0deh,003h,00ah,045h,030h,031h	; 2fae  .E0...E01 ...E01
	defb 032h,033h,034h,035h,036h,0b7h,0ffh,013h,003h,045h,030h,0b1h,019h,003h,045h,030h	; 2fbe  23456....E0...E0
	defb 0b1h,013h,009h,045h,030h,0b1h,019h,009h,045h,030h,0b1h,013h,00fh,045h,030h,0b1h	; 2fce  ...E0...E0...E0.
	defb 019h,00fh,045h,030h,0b1h,013h,015h,045h,030h,0b1h,019h,015h,045h,030h,0b1h,0ffh	; 2fde  ..E0...E0...E0..

; ======================================================================
; CODIGO 0x2fee..0x3035  (71 bytes)
; ======================================================================


dale_puesto_en_las_cuatro_etapas:		; Dale puesto en las cuatro etapas
	ld de,01075h		;2fee   ; los puestos en la contrarreloj
	call dale_puesto_en_una		;2ff1   ; al azar entre los mejores que queden libres
	ld de,01069h		;2ff4   ; los puestos en el llano
	call dale_puesto_en_una		;2ff7   ; al azar entre los mejores que queden libres
	ld de,0107dh		;2ffa   ; los puestos en la subida
	call dale_puesto_en_una		;2ffd   ; al azar entre los mejores que queden libres
	ld de,01089h		;3000   ; los puestos en la final
	call dale_puesto_en_una		;3003   ; al azar entre los mejores que queden libres
	ret			;3006   ; fin de dale_puesto_en_las_cuatro_etapas
dale_puesto_en_una:		; Al azar entre los mejores que queden libres
	ld (03035h),de		;3007   ; guarda la etapa que se reparte
	call al_azar		;300b   ; con el registro R
	cp 0c8h		;300e   ; 0xC8?
	jr c,entre_los_dos_primeros		;3010   ; si: cuatro de cada cinco veces
	and 003h		;3012   ; A: solo los bits de 3
	jr cuantos_libres_salta		;3014   ; cuantos libres salta
entre_los_dos_primeros:		; Cuatro de cada cinco veces
	and 001h		;3016   ; A: solo los bits de 1
cuantos_libres_salta:		; Cuantos libres salta
	inc a			;3018
	ld b,a			;3019
	ld e,0ffh		;301a
busca_uno_libre:		; Busca uno libre
	inc e			;301c
	ld a,e			;301d
	and 007h		;301e   ; A: solo los bits de 7
	ld e,a			;3020
	ld hl,(03035h)		;3021   ; la etapa que se reparte
	ld d,000h		;3024   ; D a cero: solo cuenta E
	add hl,de			;3026   ; la etapa que se reparte + DE
	ld a,(hl)			;3027   ; lee la etapa que se reparte
	and a			;3028   ; mira si A es cero
	jr z,puesto_libre		;3029   ; si: puesto libre
	jr busca_uno_libre		;302b   ; busca uno libre
puesto_libre:		; Puesto libre
	djnz busca_uno_libre		;302d   ; repite desde 0x301C, B vueltas: la etapa que se reparte
	ld a,(02cbbh)		;302f   ; el corredor que se mira
	inc a			;3032   ; el corredor que se mira + 1
	ld (hl),a			;3033   ; lo guarda en la etapa que se reparte
	ret			;3034   ; fin de puesto_libre

; ----------------------------------------------------------------------
; DATOS etapa_que_se_reparte: Etapa que se reparte
;   0x3035..0x3037  (2 bytes)
DATA_etapa_que_se_reparte:
	defb 000h,000h	; 3035

; ======================================================================
; CODIGO 0x3037..0x3063  (44 bytes)
; ======================================================================


reparte_a_todos:		; Los ocho, al empezar
	call borra_el_reparto		;3037   ; nadie tiene puesto en ninguna etapa
	ld b,008h		;303a   ; 8 vueltas
	ld c,000h		;303c
otro_corredor:		; Otro corredor
	push bc			;303e   ; guarda BC mientras llama a dale_puesto_en_las_cuatro_etapas
	ld a,c			;303f
	ld (02cbbh),a		;3040   ; guarda el corredor que se mira
	call dale_puesto_en_las_cuatro_etapas		;3043   ; dale puesto en las cuatro etapas
	pop bc			;3046   ; BC otra vez, como en 0x303E
	inc c			;3047
	djnz otro_corredor		;3048   ; repite desde 0x303E, 8 vueltas: el corredor que se mira
	ret			;304a   ; fin de otro_corredor
pide_tu_nombre:		; Pide tu nombre
	ld a,008h		;304b   ; 8, para la ficha resaltada
	ld (024ach),a		;304d   ; guarda la ficha resaltada
	ld hl,03089h		;3050
	ld (02c6bh),hl		;3053   ; guarda el letrero del nombre
	ld hl,0308ch		;3056
	ld (02c6dh),hl		;3059   ; guarda el texto del nombre
	call copia_el_nombre_al_texto		;305c   ; copia el nombre al texto
	call teclea_un_nombre		;305f   ; siete letras
	ret			;3062   ; fin de pide_tu_nombre

; ----------------------------------------------------------------------
; DATOS textos_de_tu_nombre: Textos de tu nombre
;   0x3063..0x30af  (76 bytes)
DATA_textos_de_tu_nombre:
	defb 008h,00dh,055h,043h,041h,04dh,042h,049h,041h,020h,045h,04ch,020h,04eh,04fh,04dh	; 3063  ..UCAMBIA EL NOM
	defb 042h,052h,0c5h,00eh,00eh,055h,043h,04fh,0ceh,00bh,00fh,055h,045h,04ch,020h,054h	; 3073  BR...UCO...UEL T
	defb 045h,043h,04ch,041h,044h,0cfh,00ch,009h,078h,03bh,03bh,03bh,03bh,03bh,03bh,03bh	; 3083  ECLAD...x;;;;;;;
	defb 0bbh,0ffh,006h,006h,04fh,054h,055h,020h,04eh,04fh,04dh,042h,052h,045h,020h,041h	; 3093  ....OTU NOMBRE A
	defb 043h,054h,055h,041h,04ch,020h,045h,053h,0bah,00ch,009h,047h	; 30a3  CTUAL ES...G

; ----------------------------------------------------------------------
; DATOS dibujos_del_menu: Las ocho caras y los cuatro cuadros de las etapas
;   0x30af..0x4000  (3921 bytes)
DATA_dibujos_del_menu:
	defb 030h,031h,032h,033h,034h,035h,036h,0b7h,00ah,00ch,04ah,050h,055h,04ch,053h,041h	; 30af  0123456...JPULSA
	defb 020h,043h,020h,050h,041h,052h,0c1h,00bh,00dh,04ah,043h,041h,04dh,042h,049h,041h	; 30bf   C PAR...JCAMBIA
	defb 052h,04ch,0cfh,00bh,00fh,04bh,04fh,054h,052h,041h,020h,054h,045h,043h,04ch,0c1h	; 30cf  RL...KOTRA TECL.
	defb 00ah,010h,04bh,050h,041h,052h,041h,020h,020h,053h,045h,047h,055h,049h,0d2h,0ffh	; 30df  ..KPARA  SEGUI..
	defb 000h,001h,080h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,00ch	; 30ef  ...... .........
	defb 000h,000h,000h,000h,008h,000h,010h,000h,000h,000h,000h,004h,000h,000h,000h,000h	; 30ff  ................
	defb 000h,000h,008h,000h,040h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; 310f  ....@...........
	defb 000h,000h,000h,000h,000h,000h,000h,004h,002h,000h,000h,000h,000h,000h,000h,000h	; 311f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h,054h,004h,000h,000h	; 312f  ...........UT...
	defb 02ah,0aah,0aah,0aah,000h,005h,055h,055h,055h,055h,054h,00ah,0aah,0aah,0aah,0aah	; 313f  *.....UUUUT.....
	defb 0aah,0aah,011h,055h,055h,055h,055h,055h,054h,00ah,0aah,0aah,0aah,0aah,0aah,0aah	; 314f  ...UUUUUT.......
	defb 011h,055h,055h,055h,055h,055h,054h,020h,0aah,0aah,0aah,0aah,0aah,0aah,010h,055h	; 315f  .UUUUUT .......U
	defb 055h,055h,055h,055h,054h,020h,008h,0aah,0aah,0aah,0aah,0aah,010h,000h,055h,055h	; 316f  UUUUT ........UU
	defb 054h,000h,004h,020h,00ah,0aah,0a0h,003h,0ffh,0f0h,014h,050h,000h,001h,0ffh,0afh	; 317f  T.. .......P....
	defb 0fch,028h,000h,000h,03fh,0fdh,057h,0feh,000h,000h,000h,0ffh,0e8h,003h,0f2h,040h	; 318f  .(..?.W........@
	defb 000h,001h,0dfh,0c0h,000h,0c2h,000h,000h,003h,0ffh,080h,001h,084h,001h,080h,001h	; 319f  ................
	defb 0feh,000h,003h,008h,083h,0c0h,003h,0f8h,000h,003h,000h,007h,000h,003h,0fch,080h	; 31af  ................
	defb 007h,090h,006h,000h,007h,0fdh,044h,04fh,080h,004h,0c0h,00fh,0f6h,0d0h,03fh,0c0h	; 31bf  ......DO......?.
	defb 005h,080h,02fh,0ffh,0e1h,05fh,0c0h,001h,000h,0bfh,0ffh,0eah,0bfh,0c0h,083h,081h	; 31cf  ../.._..........
	defb 0ffh,0f5h,0f5h,0ffh,0e0h,003h,041h,0ffh,0fbh,0ffh,0ffh,0e0h,003h,0e3h,0ffh,0fdh	; 31df  ......A.........
	defb 05fh,0ffh,0e0h,001h,0a7h,07fh,0ffh,0ffh,0efh,0f0h,081h,0cfh,0ffh,0ffh,0ffh,0fbh	; 31ef  _...............
	defb 0f0h,000h,0fdh,0bfh,0ffh,0ffh,0bfh,0f8h,001h,039h,0efh,0ffh,0ffh,0bfh,0f8h,040h	; 31ff  .........9.....@
	defb 080h,0d7h,0ffh,0ffh,01fh,0f8h,001h,040h,067h,0ffh,0fch,080h,0f0h,010h,0aah,073h	; 320f  .......@g......s
	defb 0ffh,0f1h,04ah,000h,000h,052h,0ebh,0ffh,0e7h,0fdh,040h,006h,0abh,0f5h,0ffh,0cfh	; 321f  ..J..R....@.....
	defb 0f8h,080h,00eh,055h,0fah,0ffh,0bdh,0fdh,040h,0eeh,02ah,0fdh,03fh,0fbh,0ffh,080h	; 322f  ...U....@.*.?...
	defb 0e7h,079h,0deh,0aah,0ffh,080h,000h,0f7h,06dh,0afh,057h,0feh,03fh,000h,0f3h,03ch	; 323f  .y......m.W.?..<
	defb 0d7h,0ffh,0fch,000h,000h,01bh,0beh,07ah,0ffh,0f6h,000h,000h,009h,095h,01dh,07fh	; 324f  .......z........
	defb 0f3h,0ffh,000h,00dh,0cah,087h,0bfh,0d9h,0aah,000h,004h,0e4h,051h,0efh,0f8h,000h	; 325f  ............Q...
	defb 040h,042h,072h,0a0h,07fh,0bch,002h,030h,023h,039h,054h,01fh,07dh,056h,01eh,031h	; 326f  @Br....0#9T.}V.1
	defb 09ch,02ah,006h,0beh,0ach,007h,01fh,0cfh,005h,001h,07fh,0fch,000h,01fh,0e7h,0c0h	; 327f  .*..............
	defb 080h,03fh,0f8h,000h,00fh,0f3h,0f0h,000h,01fh,0b0h,000h,03fh,0f8h,0fch,010h,000h	; 328f  .?.........?....
	defb 000h,004h,067h,0feh,03fh,001h,020h,000h,00ah,083h,087h,08fh,0e0h,014h,000h,0bfh	; 329f  ..g.?. .........
	defb 000h,000h,057h,0f5h,0ffh,000h,000h,000h,000h,0bfh,0fbh,0ffh,080h,000h,000h,001h	; 32af  ..W.............
	defb 05fh,0ffh,0ffh,0c0h,000h,000h,004h,0b8h,000h,01fh,0e0h,000h,000h,008h,007h,0feh	; 32bf  _...............
	defb 003h,0e0h,000h,000h,003h,0ffh,0ffh,0e0h,0f0h,000h,000h,00dh,0ffh,0ffh,0f8h,030h	; 32cf  ...............0
	defb 000h,000h,013h,0ffh,0ffh,0feh,010h,000h,000h,025h,0fdh,07fh,0ffh,088h,000h,000h	; 32df  .........%......
	defb 042h,0ceh,06bh,0ffh,0c0h,000h,000h,047h,014h,0e3h,01fh,0e4h,000h,000h,08bh,04dh	; 32ef  B.k....G.......M
	defb 076h,0afh,0f0h,000h,000h,085h,0ffh,0ffh,0fdh,0f0h,000h,000h,083h,0ffh,0ffh,0ffh	; 32ff  v...............
	defb 0fah,000h,001h,005h,0ffh,0c0h,001h,0fch,000h,001h,002h,0f0h,030h,0d0h,07ch,000h	; 330f  ............0.|.
	defb 001h,001h,00fh,0fbh,0fch,03ch,000h,001h,004h,03fh,0efh,0feh,01eh,000h,001h,010h	; 331f  .....<...?......
	defb 0ffh,0ffh,0ech,00eh,000h,001h,021h,0afh,0ffh,05dh,006h,000h,000h,083h,0d5h,0deh	; 332f  ......!..]......
	defb 0beh,002h,000h,000h,085h,0fbh,0ffh,0f6h,000h,000h,000h,083h,0feh,0efh,081h,002h	; 333f  ................
	defb 000h,000h,001h,003h,0deh,000h,000h,000h,000h,000h,000h,0ech,000h,000h,000h,000h	; 334f  ................
	defb 080h,000h,078h,000h,081h,000h,000h,000h,000h,038h,001h,082h,000h,000h,040h,024h	; 335f  ..x......8....@$
	defb 03ch,04bh,040h,000h,000h,002h,081h,0f8h,095h,0c2h,000h,000h,045h,07fh,0fch,07fh	; 336f  <K@.........E...
	defb 0e0h,000h,000h,003h,0feh,0d8h,0deh,0a4h,000h,000h,025h,0b7h,0dch,075h,060h,000h	; 337f  ..........%..u`.
	defb 000h,003h,0ffh,0fah,03ah,0e8h,000h,000h,007h,0ffh,07dh,02fh,0c0h,000h,000h,007h	; 338f  ....:.....}/....
	defb 0feh,0dfh,057h,0d0h,000h,000h,003h,0feh,0feh,02fh,080h,000h,000h,003h,0fbh,03ch	; 339f  ..W....../.....<
	defb 017h,000h,000h,000h,001h,0e7h,000h,01eh,080h,000h,000h,000h,0c7h,0c0h,02fh,000h	; 33af  ............../.
	defb 000h,000h,000h,00fh,0f1h,0d7h,080h,000h,000h,002h,04eh,01eh,00fh,080h,000h,000h	; 33bf  ..........N.....
	defb 036h,028h,000h,077h,030h,000h,003h,0f6h,05fh,0ffh,0efh,03ah,000h,01eh,0a3h,02dh	; 33cf  6(.w0..._..:...-
	defb 0ffh,03eh,039h,0c0h,075h,057h,01fh,080h,0feh,07ah,0bch,0aah,0ebh,01fh,0ffh,0dch	; 33df  .>9.uW...z......
	defb 079h,017h,057h,0abh,08eh,0f7h,0fdh,06ch,0abh,0bfh,029h,08dh,0ebh,0e8h,0fdh,0fdh	; 33ef  y.W....l..).....
	defb 07fh,04bh,0a7h,0f7h,0fah,0ech,0feh,0feh,0e9h,0d3h,0ffh,0f2h,0fdh,05fh,0fdh,04bh	; 33ff  .K..........._.K
	defb 0c9h,0ffh,0e5h,0ech,0efh,0ffh,0abh,0c4h,0f7h,0cdh,0d6h,077h,0d7h,0d5h,0e8h,000h	; 340f  ...........w....
	defb 01bh,0e6h,0ebh,0afh,093h,0e4h,000h,033h,0ceh,077h,0c7h,055h,0f2h,001h,057h,0a6h	; 341f  .......3.w.U..W.
	defb 03bh,0efh,093h,0f1h,00ah,027h,04eh,0bdh,0f7h,055h,0f8h,097h,06eh,096h,07fh,0efh	; 342f  ;....'N..U..n...
	defb 092h,0f9h,02dh,0cfh,00eh,01fh,0ffh,019h,07ch,096h,09eh,01eh,003h,0f8h,00eh,03ch	; 343f  ..-.....|......<
	defb 04fh,01dh,03ch,000h,0c0h,001h,0eah,02ch,03eh,078h,000h,000h,000h,01ch,000h,035h	; 344f  O.<....,>x.....5
	defb 0e0h,000h,000h,000h,001h,040h,09fh,080h,000h,000h,000h,000h,0adh,0c0h,000h,000h	; 345f  .....@..........
	defb 002h,0e0h,000h,007h,0f7h,0ffh,080h,005h,080h,000h,000h,0fah,0fbh,080h,00ch,000h	; 346f  ................
	defb 000h,000h,03dh,075h,0c0h,008h,000h,000h,000h,01fh,0e3h,0c0h,000h,000h,000h,000h	; 347f  ..=u............
	defb 00fh,0f7h,0c0h,010h,000h,020h,000h,007h,06bh,0a0h,000h,000h,050h,000h,003h,0f7h	; 348f  ..... ..k...P...
	defb 0e0h,010h,000h,038h,000h,003h,0efh,0e0h,010h,000h,050h,010h,001h,0ffh,0e0h,002h	; 349f  ...8......P.....
	defb 000h,0b8h,030h,001h,0ffh,0a0h,002h,000h,05ch,038h,001h,07fh,060h,010h,000h,0bah	; 34af  ..0.....\8..`...
	defb 010h,001h,01eh,0a0h,008h,001h,07dh,000h,002h,005h,060h,00ch,002h,0beh,0a0h,004h	; 34bf  ......}...`.....
	defb 000h,0c0h,00bh,055h,0ffh,0ffh,0f8h,000h,000h,006h,0a0h,000h,001h,0ffh,080h,040h	; 34cf  ...U...........@
	defb 000h,000h,000h,000h,000h,018h,000h,002h,000h,000h,000h,000h,001h,000h,000h,000h	; 34df  ................
	defb 000h,000h,000h,000h,040h,001h,02fh,0c0h,000h,000h,000h,000h,000h,05fh,0ffh,0f0h	; 34ef  ....@./......_..
	defb 000h,000h,000h,000h,0bfh,0f7h,0ffh,043h,000h,040h,000h,05fh,0efh,0ffh,0a8h,018h	; 34ff  .......C.@._....
	defb 000h,000h,0bfh,0f7h,0ffh,0d4h,001h,080h,001h,01fh,0efh,0feh,0eah,000h,020h,000h	; 350f  .............. .
	defb 003h,0ffh,0fdh,0f4h,000h,000h,000h,080h,0efh,082h,0eah,000h,000h,001h,040h,07eh	; 351f  ..............@~
	defb 001h,0f5h,000h,020h,000h,081h,01ch,080h,0bbh,001h,080h,001h,012h,0cfh,0a2h,05eh	; 352f  ... ...........^
	defb 083h,0c0h,001h,0cfh,0dfh,0c1h,07fh,0c6h,060h,000h,0ffh,09fh,0fah,0bfh,08dh,020h	; 353f  ........`...... 
	defb 001h,0ffh,03bh,0f5h,07fh,0d8h,0a0h,000h,0ffh,0bfh,0feh,0feh,0f5h,040h,001h,0dfh	; 354f  ..;..........@..
	defb 03bh,0ffh,0fdh,0e2h,080h,000h,0feh,0b7h,0ffh,0fah,089h,080h,001h,07fh,03bh,0ffh	; 355f  ;.............;.
	defb 0fdh,051h,000h,000h,0feh,075h,0ffh,0dah,081h,060h,000h,07ch,07bh,0ffh,0f5h,012h	; 356f  .Q...u...`.|{...
	defb 03ch,000h,0deh,076h,0ffh,0ebh,09ah,007h,000h,07ch,0ffh,07fh,0f7h,00ch,000h,000h	; 357f  <..v.....|......
	defb 06ch,0ffh,07fh,0eeh,0a0h,000h,01fh,03ah,072h,0ffh,0ffh,010h,001h,0f0h,09dh,007h	; 358f  l......:r.......
	defb 0bfh,0feh,0a0h,001h,0c0h,03ah,0aah,0ffh,07fh,050h,001h,000h,015h,055h,05fh,0efh	; 359f  .....:...P...U_.
	defb 028h,001h,002h,0aah,0bfh,0afh,055h,054h,003h,006h,015h,0ffh,0feh,0aeh,0a8h,003h	; 35af  (.....UT........
	defb 08ch,08eh,07fh,01dh,05ah,05ch,007h,0d8h,015h,000h,07eh,0fch,0bah,00dh,058h,08fh	; 35bf  ....Z\....~...X.
	defb 0ffh,0bdh,0f5h,05ch,038h,0d8h,04bh,07fh,07fh,0e8h,0beh,070h,0dah,0a7h,0adh,0ffh	; 35cf  ...\8.K....p....
	defb 0d1h,07ch,030h,09eh,047h,07fh,0feh,0a2h,0bch,01ch,08ch,0a3h,0bfh,0fdh,045h,074h	; 35df  .|0.G.........Et
	defb 007h,080h,053h,0ffh,0eah,08bh,0f9h,001h,000h,0b9h,07fh,0f7h,017h,0fah,080h,002h	; 35ef  ..S.............
	defb 058h,0ffh,0ech,01fh,0e9h,060h,00fh,03ch,0ffh,0f0h,03fh,0f2h,0d8h,07fh,05ch,077h	; 35ff  X....`.<..?...\w
	defb 0e0h,0b7h,0f5h,0f6h,0ffh,0beh,03fh,0c1h,0afh,0f3h,0ffh,0ffh,09fh,000h,002h,057h	; 360f  ......?........W
	defb 0e5h,0dfh,0ffh,0afh,080h,015h,06fh,0ebh,0f7h,0ffh,09bh,0c0h,0aah,07fh,0e7h,0ebh	; 361f  ......o.........
	defb 015h,0feh,07fh,0ffh,0ffh,03fh,020h,000h,0fdh,0ffh,0ffh,0ffh,0deh,0a0h,011h,0fah	; 362f  .....? .........
	defb 09fh,0ffh,0ffh,0efh,020h,012h,0f5h,0d6h,0ffh,0fbh,0f6h,0a0h,001h,06bh,0bbh,0c7h	; 363f  .... ........k..
	defb 0e4h,0f5h,020h,000h,0a9h,0f2h,0eah,061h,0fah,020h,001h,053h,0ffh,048h,0f7h,0f9h	; 364f  .. ....a. .S.H..
	defb 020h,008h,095h,0ffh,0ffh,0ffh,0fch,040h,008h,023h,0ffh,0ffh,0ffh,0fch,040h,000h	; 365f   ......@.#....@.
	defb 021h,0ffh,080h,01fh,0fch,000h,004h,022h,0f8h,000h,0e0h,0feh,040h,000h,045h,005h	; 366f  !......"....@.E.
	defb 01dh,0fah,00eh,040h,002h,008h,01fh,0bfh,0feh,002h,080h,000h,0a3h,0bfh,0afh,0ffh	; 367f  ...@............
	defb 040h,080h,000h,006h,07fh,0ffh,0ffh,0e0h,080h,001h,008h,007h,0efh,0f0h,021h,000h	; 368f  @.............!.
	defb 002h,000h,001h,0ffh,080h,000h,000h,001h,000h,001h,0bfh,000h,000h,000h,001h,001h	; 369f  ................
	defb 0fch,0feh,03fh,040h,000h,002h,003h,0ffh,0fbh,0ffh,0a1h,000h,002h,005h,003h,0b5h	; 36af  ..?@............
	defb 041h,080h,000h,000h,000h,005h,0fbh,090h,040h,000h,002h,008h,0c3h,0b0h,0c3h,060h	; 36bf  A.......@......`
	defb 080h,002h,00fh,03fh,079h,0f8h,0d0h,080h,004h,01bh,0fbh,0b0h,0dfh,0a0h,040h,004h	; 36cf  ...?y.........@.
	defb 01fh,06fh,039h,0fah,0f0h,040h,000h,01fh,0ffh,074h,0ffh,0e0h,000h,002h,01fh,0feh	; 36df  .o9..@...t......
	defb 0fah,0ffh,0d0h,080h,000h,01fh,0fdh,0bfh,07fh,0e0h,080h,000h,00fh,0fdh,0ffh,07fh	; 36ef  ................
	defb 0c0h,000h,001h,00fh,0ffh,07ch,07fh,0a0h,080h,001h,007h,0fbh,080h,0bfh,0c0h,080h	; 36ff  .....|..........
	defb 002h,083h,0ffh,0e1h,05fh,040h,000h,000h,005h,0efh,0d6h,0afh,080h,000h,002h,002h	; 370f  ...._@..........
	defb 0ffh,0edh,057h,000h,000h,001h,005h,0dfh,0fch,02eh,080h,080h,001h,003h,0fch,0fah	; 371f  ..W.............
	defb 017h,001h,000h,000h,003h,0feh,000h,08eh,001h,000h,000h,001h,0fbh,0ffh,017h,000h	; 372f  ................
	defb 000h,001h,001h,0fch,0fch,02fh,000h,000h,002h,001h,0ffh,000h,01fh,002h,000h,002h	; 373f  ...../..........
	defb 000h,0ffh,0fah,0beh,002h,000h,002h,000h,0ffh,0fdh,07eh,001h,000h,000h,000h,07fh	; 374f  ..........~.....
	defb 0d7h,0fch,001h,000h,001h,000h,07fh,0ffh,0fch,000h,000h,001h,000h,03dh,0ffh,078h	; 375f  .............=.x
	defb 000h,000h,000h,000h,01fh,0ffh,0f0h,002h,000h,000h,000h,007h,0ffh,0e0h,002h,000h	; 376f  ................
	defb 000h,040h,001h,0ffh,080h,004h,000h,000h,000h,000h,07eh,000h,004h,000h,000h,030h	; 377f  .@........~....0
	defb 000h,000h,000h,028h,000h,000h,020h,000h,000h,000h,010h,000h,000h,020h,000h,000h	; 378f  ...(.. ...... ..
	defb 000h,010h,000h,000h,020h,000h,028h,004h,008h,000h,000h,040h,000h,050h,000h,008h	; 379f  .... .(....@.P..
	defb 000h,000h,080h,020h,020h,00ah,004h,000h,000h,080h,050h,000h,010h,002h,000h,003h	; 37af  ...  .....P.....
	defb 000h,008h,020h,02ah,001h,000h,01fh,000h,055h,054h,056h,000h,0c0h,0fbh,000h,0aah	; 37bf  .. *....UTV.....
	defb 0aah,0ach,000h,0b0h,06fh,080h,055h,075h,0fch,001h,0cch,09bh,080h,03ah,0abh,0b8h	; 37cf  ....o.Uu.....:..
	defb 001h,0b3h,006h,040h,01fh,057h,058h,003h,048h,008h,060h,007h,0ffh,0f0h,007h,090h	; 37df  ...@.WX.H.`.....
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,001h,0f8h,00fh,0ffh,0ffh,0f8h,000h,003h	; 37ef  ................
	defb 0f2h,0a0h,07fh,0ffh,0e8h,000h,000h,000h,055h,01fh,0fbh,0f8h,000h,007h,0ffh,002h	; 37ff  ........U.......
	defb 0a1h,0fdh,0f4h,000h,000h,000h,0f9h,049h,0fbh,0e4h,000h,02ah,0beh,006h,025h,0f5h	; 380f  .......I...*..%.
	defb 0d4h,001h,055h,0ffh,0f1h,08bh,0c7h,0e4h,002h,0afh,0ffh,0fch,063h,0efh,0d4h,001h	; 381f  ..U.........c...
	defb 057h,0ffh,0dfh,01bh,0fbh,0a4h,002h,0afh,0ffh,0e3h,0c5h,0d7h,0c4h,001h,05fh,0ffh	; 382f  W............._.
	defb 0f7h,0f2h,0afh,0a4h,002h,0afh,0ffh,0ffh,0f9h,07fh,048h,001h,05fh,0ffh,0fdh,07ch	; 383f  ..........H._..|
	defb 0bfh,088h,000h,0afh,0ffh,0feh,0beh,05fh,008h,000h,017h,0ffh,0ffh,0efh,02eh,090h	; 384f  ......._........
	defb 000h,043h,0ffh,0ffh,0d7h,095h,010h,000h,048h,03fh,0ffh,0ebh,08ah,010h,000h,095h	; 385f  .C......H?......
	defb 040h,03fh,0ffh,0c8h,020h,000h,002h,0ffh,0c0h,001h,0c4h,020h,000h,0a9h,07fh,0ffh	; 386f  @?.. ...... ....
	defb 0f0h,002h,040h,001h,054h,0f8h,00fh,0fch,000h,000h,000h,00ah,075h,051h,0fah,000h	; 387f  ..@.T.......uQ..
	defb 040h,000h,054h,07ah,0feh,07eh,000h,000h,000h,002h,07fh,0ffh,0bfh,000h,000h,000h	; 388f  @.Tz.~..........
	defb 000h,07eh,00fh,0ffh,080h,040h,000h,024h,0f8h,003h,0ffh,007h,000h,000h,000h,0f1h	; 389f  .~...@.$........
	defb 021h,0dfh,089h,080h,000h,029h,0fch,036h,0ffh,050h,080h,000h,055h,0eeh,04fh,0ffh	; 38af  !....).6.P..U.O.
	defb 0e0h,080h,000h,02bh,0ffh,03fh,0ffh,0c2h,080h,000h,053h,0f7h,09fh,0fdh,045h,080h	; 38bf  ...+.?....S...E.
	defb 000h,027h,0edh,0cfh,0fch,0e9h,000h,000h,017h,0feh,0efh,0f9h,075h,000h,000h,027h	; 38cf  .'..........u..'
	defb 0feh,0f7h,0f2h,0e9h,000h,000h,003h,0feh,07fh,0e5h,0f2h,000h,000h,010h,03dh,03fh	; 38df  ..............=?
	defb 0dah,0deh,000h,000h,028h,002h,0bfh,0edh,0cch,000h,000h,017h,007h,01fh,0fbh,0c0h	; 38ef  ....(...........
	defb 000h,000h,02eh,0ffh,0bfh,0ffh,0d0h,000h,000h,017h,07fh,05fh,0fdh,094h,000h,000h	; 38ff  ..........._....
	defb 00ah,0ffh,0bfh,0fbh,093h,000h,000h,001h,0ffh,0dfh,0f5h,090h,0c0h,000h,028h,00fh	; 390f  ..............(.
	defb 0ffh,0ebh,038h,018h,001h,08fh,003h,0bfh,0f7h,038h,006h,00ch,007h,0f8h,07fh,0eeh	; 391f  ..8......8......
	defb 078h,000h,0c0h,000h,0ffh,0ffh,0dch,078h,000h,000h,028h,00eh,0dfh,0f8h,0b2h,000h	; 392f  x......x..(.....
	defb 000h,006h,001h,0ffh,071h,071h,040h,00ah,02ah,083h,0efh,0e3h,0b2h,020h,055h,007h	; 393f  ....qq@.*.... U.
	defb 07fh,0f7h,0c7h,065h,054h,02ah,0a2h,0ffh,0efh,00eh,0e2h,0aah,015h,005h,07fh,0f4h	; 394f  ...eT*..........
	defb 05dh,067h,0d5h,02ah,0a3h,0ffh,0e0h,0beh,0e5h,0eah,015h,011h,0ffh,085h,07dh,0cfh	; 395f  ]g.*..........}.
	defb 0fdh,002h,080h,07eh,00ah,0bfh,0cfh,0beh,005h,054h,000h,051h,07bh,09fh,0f7h,08ah	; 396f  ...~.....T.Q{...
	defb 08ah,020h,026h,0afh,09fh,0e3h,005h,045h,095h,05bh,05fh,03bh,0f7h,0a2h,0aah,0cah	; 397f  . &....E.[_;....
	defb 0afh,0ebh,020h,0bdh,041h,055h,0e7h,03fh,0feh,056h,076h,0a2h,0a2h,0eeh,09dh,07ch	; 398f  .. .AU.?.Vv....|
	defb 0e0h,0a4h,055h,051h,064h,04eh,0b9h,0a6h,040h,0a0h,0aah,0c2h,087h,0f3h,0c4h,0cdh	; 399f  ..UQdN..@.......
	defb 004h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,008h,000h	; 39af  ................
	defb 000h,000h,000h,000h,008h,010h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h	; 39bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,020h,000h,000h,000h,000h,000h	; 39cf  .......... .....
	defb 000h,020h,002h,0d8h,000h,000h,000h,004h,010h,00fh,0ffh,001h,054h,000h,000h,000h	; 39df  . ..........T...
	defb 03fh,0ffh,0c7h,0eah,080h,000h,020h,05fh,0ffh,0efh,0fdh,040h,004h,000h,07fh,0ffh	; 39ef  ?..... _...@....
	defb 0ffh,0feh,0a0h,004h,000h,0bfh,0ffh,0ffh,0fdh,050h,000h,020h,0ffh,0ffh,0ffh,0feh	; 39ff  .........P. ....
	defb 088h,000h,011h,07eh,0afh,0fdh,057h,050h,004h,020h,0f5h,055h,0eah,022h,0a8h,000h	; 3a0f  ...~..WP. .U."..
	defb 021h,06bh,0fah,0d5h,0d1h,044h,008h,000h,0ffh,0ffh,0ffh,0fah,0a8h,000h,011h,0ffh	; 3a1f  !k...D..........
	defb 0ffh,07fh,0d5h,054h,008h,010h,0ffh,0feh,0ffh,0aah,0a2h,008h,001h,0ffh,0ffh,07dh	; 3a2f  ...T...........}
	defb 050h,014h,010h,010h,0f0h,01fh,0fah,080h,00ah,008h,021h,0e2h,087h,075h,015h,004h	; 3a3f  P.........!..u..
	defb 010h,011h,08fh,0ffh,0fah,06ah,0c4h,000h,001h,0fch,01bh,0f4h,000h,0aah,000h,010h	; 3a4f  .....j..........
	defb 0f9h,02dh,0eah,022h,054h,010h,028h,0f0h,0ffh,0d4h,001h,022h,000h,029h,0ffh,0fdh	; 3a5f  .-."T.(....".)..
	defb 0e8h,056h,0d4h,030h,024h,0ffh,0ebh,0d0h,0bfh,06ah,068h,029h,0ffh,0d5h,0e1h,07fh	; 3a6f  .V.0$....jh)....
	defb 0f4h,048h,014h,0ffh,0efh,0d0h,0bah,0fah,0c8h,011h,0fdh,07dh,0e1h,05dh,06ch,008h	; 3a7f  .H.........}.]l.
	defb 010h,0fah,0ffh,0d0h,0bfh,0d5h,028h,00dh,0f7h,0ffh,0f4h,05fh,0fch,010h,00ch,0ffh	; 3a8f  ......(...._....
	defb 0f7h,0eah,02fh,0fch,0b0h,00ah,0ffh,0efh,0ffh,057h,0f8h,020h,007h,0ffh,0ffh,0ffh	; 3a9f  ../......W. ....
	defb 02fh,0f4h,0a0h,005h,07fh,0edh,0f2h,05fh,0e9h,040h,007h,03fh,0f8h,0e0h,02bh,0d4h	; 3aaf  /......_.@.?..+.
	defb 0c0h,003h,01fh,0efh,0fdh,03dh,0e9h,080h,000h,02fh,0dfh,0dfh,09fh,0d0h,000h,000h	; 3abf  .....=.../......
	defb 047h,0afh,0bfh,057h,0a0h,000h,000h,02bh,0dfh,0dfh,0abh,0c0h,000h,000h,035h,0ffh	; 3acf  G..W...+......5.
	defb 0afh,0f1h,088h,000h,000h,06eh,0bfh,0ffh,0fah,0d0h,000h,000h,037h,0f8h,000h,01dh	; 3adf  .....n......7...
	defb 0e8h,000h,000h,03fh,0e1h,0ffh,008h,0d0h,000h,000h,03fh,0f8h,000h,02dh,060h,000h	; 3aef  ...?......?..-`.
	defb 000h,01fh,0efh,0ffh,0dah,0d0h,000h,000h,02fh,0f8h,000h,02dh,0a0h,000h,000h,01fh	; 3aff  ......../..-....
	defb 0ffh,0dfh,0ffh,040h,000h,000h,017h,0ffh,0efh,0bah,0a0h,000h,000h,00bh,0ffh,0dfh	; 3b0f  ...@............
	defb 0d1h,048h,000h,000h,007h,0ffh,0efh,0aah,088h,000h,000h,013h,0ffh,0ffh,054h,014h	; 3b1f  .H............T.
	defb 000h,000h,014h,0ffh,0dbh,0a8h,024h,000h,000h,002h,03fh,0ffh,041h,044h,000h,000h	; 3b2f  ......$...?.AD..
	defb 025h,047h,0feh,08ah,0a2h,000h,000h,023h,0a8h,000h,057h,041h,000h,000h,003h,0f4h	; 3b3f  %G.....#..WA....
	defb 0b2h,0beh,080h,0c0h,000h,083h,0ffh,079h,05dh,000h,038h,001h,001h,0ffh,0b0h,0e8h	; 3b4f  .......y].8.....
	defb 000h,06fh,00ch,041h,0f7h,079h,050h,000h,0d0h,0c0h,0e0h,0fbh,0a2h,080h,000h,0e0h	; 3b5f  .o.A.yP.........
	defb 000h,003h,0ffh,085h,07dh,0f0h,000h,000h,005h,0ffh,00ah,0ffh,0f8h,000h,000h,00fh	; 3b6f  ....}...........
	defb 0feh,0b7h,0ffh,078h,000h,000h,00fh,0ffh,05fh,0feh,0bch,000h,000h,017h,0feh,0ffh	; 3b7f  ...x...._.......
	defb 0ffh,05ch,000h,000h,01fh,0ffh,0ffh,0ffh,0ach,000h,000h,02fh,0fdh,0ffh,0fdh,05eh	; 3b8f  .\........./...^
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,08eh,000h,000h,02fh,0fdh,0ffh,0ffh,056h,000h,000h	; 3b9f  ........./...V..
	defb 01fh,0ffh,0ffh,0f7h,08bh,000h,000h,06fh,0ffh,0ffh,0ffh,0c5h,000h,000h,01fh,0ffh	; 3baf  .......o........
	defb 0ffh,0feh,0e3h,000h,000h,060h,0ffh,0ffh,0ffh,0d5h,000h,000h,01fh,000h,001h,0ffh	; 3bbf  .....`..........
	defb 0ebh,000h,000h,0c0h,0ffh,0feh,000h,0ffh,000h,000h,03fh,000h,001h,0ffh,001h,000h	; 3bcf  ..........?.....
	defb 001h,000h,0ffh,0feh,000h,0feh,080h,000h,08fh,000h,001h,0ffh,002h,060h,001h,01fh	; 3bdf  .............`..
	defb 0ffh,0feh,000h,0fdh,018h,000h,01fh,0fbh,0ffh,000h,002h,08ch,000h,030h,07dh,0f0h	; 3bef  .............0}.
	defb 000h,001h,044h,001h,020h,01bh,0c0h,000h,002h,0ach,001h,000h,00dh,080h,010h,000h	; 3bff  ..D. ...........
	defb 054h,000h,000h,007h,006h,000h,000h,0fch,001h,000h,00fh,001h,010h,005h,068h,001h	; 3c0f  T.............h.
	defb 005h,02eh,094h,038h,002h,0f0h,000h,008h,097h,0e1h,0fah,002h,000h,000h,08ah,02eh	; 3c1f  ...8............
	defb 0ffh,0edh,030h,000h,000h,08ch,0f7h,0f7h,07ah,06ah,000h,000h,00fh,0efh,0ffh,0feh	; 3c2f  ..0.....zj......
	defb 0d4h,000h,000h,057h,079h,0dfh,0fdh,0cch,000h,000h,09dh,0efh,07fh,0feh,0a4h,000h	; 3c3f  ...Wy...........
	defb 000h,05fh,05fh,0efh,0fch,0cah,000h,000h,01eh,097h,07fh,039h,048h,000h,000h,01dh	; 3c4f  .__........9H...
	defb 040h,01fh,080h,058h,000h,000h,00ah,0a0h,03bh,041h,074h,000h,000h,025h,0fdh,07dh	; 3c5f  @..X....;At..%.}
	defb 0aah,0a0h,000h,000h,003h,0fah,0fbh,0d5h,008h,000h,000h,005h,0bdh,0feh,0aah,000h	; 3c6f  ................
	defb 000h,000h,003h,060h,007h,0d5h,010h,000h,000h,007h,0dfh,0f3h,06ah,020h,000h,000h	; 3c7f  ...`........j ..
	defb 003h,0c0h,009h,0d4h,020h,000h,000h,001h,0efh,0f3h,0e8h,040h,000h,000h,001h,0f0h	; 3c8f  .... ......@....
	defb 00fh,0f1h,000h,000h,000h,000h,0ffh,0f9h,0e8h,080h,000h,000h,000h,0b7h,0c3h,0d0h	; 3c9f  ................
	defb 000h,000h,000h,000h,060h,007h,062h,000h,000h,000h,000h,070h,00fh,044h,000h,000h	; 3caf  ....`.b....p.D..
	defb 000h,000h,078h,03fh,082h,000h,000h,000h,000h,03fh,0ffh,005h,000h,000h,000h,001h	; 3cbf  ..x?.....?......
	defb 01eh,0fch,00bh,000h,000h,000h,003h,000h,000h,056h,080h,000h,000h,003h,090h,002h	; 3ccf  .........V......
	defb 0aeh,080h,000h,000h,005h,0c0h,005h,05dh,040h,000h,000h,009h,0e0h,02ah,0fbh,0c0h	; 3cdf  .......]@....*..
	defb 000h,000h,008h,0f5h,055h,0b7h,0a0h,000h,000h,010h,0f8h,0a3h,06eh,090h,000h,000h	; 3cef  ....U.......n...
	defb 0e0h,07eh,055h,0dfh,028h,000h,007h,0e0h,03fh,0adh,0bdh,041h,000h,03fh,0f0h,01fh	; 3cff  .~U.(...?..A.?..
	defb 05ah,07eh,080h,040h,0fdh,0b0h,00fh,0a1h,0fdh,000h,030h,0ebh,078h,007h,0e7h,0feh	; 3d0f  Z~.@......0.x...
	defb 000h,0eah,0f1h,0fch,001h,0e7h,0f8h,001h,075h,0eah,0feh,000h,067h,0e0h,003h,0fah	; 3d1f  ........u...g...
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,003h,0f7h,0ffh,0ffh,0ffh,0ffh,0a0h,003h,0efh	; 3d2f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0c0h,005h,057h,0ffh,0ffh,0ffh,0ffh,0a0h,007h,08fh,0ffh,0ffh	; 3d3f  ......W.........
	defb 0ffh,0ffh,040h,003h,01fh,0eah,0bfh,055h,0ffh,0a0h,005h,0b5h,054h,00ch,00ah,0afh	; 3d4f  ..@....U....T...
	defb 050h,002h,0dah,083h,0ffh,0f0h,054h,080h,005h,094h,07fh,0ffh,0ffh,08ah,050h,003h	; 3d5f  P.....T.......P.
	defb 023h,0ffh,00fh,0ffh,0f4h,0a0h,002h,04fh,0feh,01fh,0ffh,0ffh,050h,001h,09fh,0feh	; 3d6f  #......O....P...
	defb 07fh,0ffh,0ffh,0a0h,002h,0ffh,0ffh,0c3h,0ffh,0ffh,010h,001h,07fh,0ffh,007h,0ffh	; 3d7f  ................
	defb 0fch,000h,001h,07fh,0feh,00fh,0ffh,0f0h,000h,000h,03fh,0ffh,01fh,0ffh,0c0h,008h	; 3d8f  ..........?.....
	defb 000h,01fh,0ffh,0bfh,0feh,000h,000h,000h,007h,0ffh,0ffh,0c1h,040h,000h,001h,000h	; 3d9f  ............@...
	defb 0ffh,0e0h,02ah,080h,000h,000h,002h,000h,015h,057h,0d0h,008h,000h,001h,07fh,0ffh	; 3daf  ..*......W......
	defb 0ffh,0e0h,000h,000h,002h,0abh,0bfh,0ffh,0b0h,000h,002h,001h,010h,06fh,0c0h,068h	; 3dbf  .............o.h
	defb 000h,000h,000h,000h,01eh,000h,030h,010h,000h,000h,000h,00ch,000h,018h,018h,000h	; 3dcf  ......0.........
	defb 000h,03ah,098h,016h,088h,008h,006h,001h,041h,048h,040h,07ch,018h,00dh,002h,0a4h	; 3ddf  .:......AH@|....
	defb 09dh,011h,028h,028h,008h,085h,003h,05ah,0a8h,094h,018h,004h,043h,0beh,09ch,07fh	; 3def  ..((...Z....C...
	defb 0feh,028h,004h,007h,0dfh,05ch,03fh,05ch,0c0h,004h,04bh,0bfh,09ah,05fh,0aeh,090h	; 3dff  .(...\?\..K.._..
	defb 001h,007h,0ffh,03ch,03fh,0f7h,010h,002h,04ah,0feh,09dh,05fh,0feh,090h,002h,085h	; 3e0f  ...<?...J.._....
	defb 0ffh,03eh,02fh,0feh,060h,003h,041h,0feh,03fh,01fh,0fch,0ech,001h,003h,0feh,07fh	; 3e1f  .>/.`.A.?.......
	defb 0ceh,0feh,0c7h,001h,0a5h,0ffh,07fh,0dfh,0bch,081h,000h,0d3h,0feh,0bfh,01fh,0dah	; 3e2f  ................
	defb 000h,001h,025h,0ffh,061h,0cfh,0ach,000h,00eh,002h,0feh,0ffh,0e5h,0d8h,080h,038h	; 3e3f  ..%.a..........8
	defb 001h,07bh,0fbh,0d2h,0e5h,000h,0f0h,022h,0afh,07fh,0abh,068h,080h,0c0h,001h,057h	; 3e4f  .{....."...h...W
	defb 0ffh,0ffh,0d1h,000h,001h,004h,0aeh,03fh,0c7h,0eah,080h,006h,000h,05dh,040h,00fh	; 3e5f  .......?.....]@.
	defb 0c3h,040h,005h,002h,02ah,0ffh,0f7h,08ah,080h,010h,080h,017h,0e0h,0cfh,043h,040h	; 3e6f  .@..*.........C@
	defb 018h,041h,02bh,0ffh,0ffh,097h,080h,07ch,0a4h,017h,0fbh,0ffh,007h,040h,0efh,082h	; 3e7f  .A+....|.....@..
	defb 00bh,0edh,0ffh,0aeh,080h,0c7h,08fh,005h,0fbh,0f7h,04fh,000h,086h,00fh,082h,0ffh	; 3e8f  ..........O.....
	defb 0e2h,09eh,0a0h,0dch,017h,0c5h,05fh,0f5h,01fh,0b8h,0f8h,00fh,0e2h,0bbh,0fah,03dh	; 3e9f  ......_........=
	defb 0beh,070h,02fh,0f1h,01fh,0ech,07fh,0bfh,000h,047h,0f8h,0adh,0b1h,07fh,0bfh,000h	; 3eaf  .p/......G......
	defb 0a7h,0fch,056h,0c2h,07fh,0bfh,001h,0d7h,0feh,000h,008h,0ffh,0bfh,007h,0e7h,0ffh	; 3ebf  ..V.............
	defb 045h,055h,0ffh,0bfh,00fh,0d1h,0ffh,0aah,0f9h,0feh,03fh,06fh,0eah,07fh,0d7h,0d3h	; 3ecf  EU........?o....
	defb 0f8h,0efh,0f7h,0f5h,007h,0e7h,0e7h,0e3h,0c3h,0ffh,0ffh,0f8h,003h,0ffh,0ffh,0ffh	; 3edf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3eef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3eff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,080h	; 3f0f  ................
	defb 001h,000h,000h,000h,000h,080h,001h,00fh,080h,000h,000h,080h,001h,038h,0e0h,000h	; 3f1f  .............8..
	defb 000h,080h,001h,060h,030h,000h,000h,080h,001h,041h,098h,000h,000h,080h,001h,0c2h	; 3f2f  ...`0....A......
	defb 0c8h,000h,000h,080h,001h,085h,048h,0d5h,000h,080h,001h,08ah,08bh,0fah,0a0h,080h	; 3f3f  ......H.........
	defb 001h,0c9h,027h,000h,050h,080h,001h,046h,074h,055h,028h,080h,001h,060h,0aah,08ah	; 3f4f  ..'.P..FtU(..`..
	defb 094h,080h,001h,038h,055h,055h,00ah,080h,001h,00fh,02eh,0aah,0a4h,080h,001h,000h	; 3f5f  ...8UU..........
	defb 0d9h,055h,052h,080h,001h,001h,09dh,0aah,0a9h,080h,001h,001h,0bfh,055h,052h,080h	; 3f6f  .UR..........UR.
	defb 001h,003h,03fh,0eah,0a9h,080h,001h,003h,03fh,0d5h,042h,080h,001h,003h,03fh,0c6h	; 3f7f  ..?.....?.B...?.
	defb 0a9h,080h,001h,003h,02fh,0afh,052h,080h,001h,003h,03fh,06fh,0abh,080h,001h,003h	; 3f8f  ..../.R...?o....
	defb 03ah,0efh,052h,080h,001h,003h,059h,0efh,0abh,080h,001h,001h,098h,0c7h,096h,080h	; 3f9f  :.R...Y.........
	defb 001h,001h,0afh,0c7h,0d6h,080h,001h,000h,0d7h,0efh,0ech,080h,001h,000h,0e9h,0ffh	; 3faf  ................
	defb 09ch,080h,001h,000h,072h,000h,038h,080h,001h,000h,03ch,000h,0f0h,080h,001h,000h	; 3fbf  ....r.8...<.....
	defb 00fh,0ffh,0c0h,080h,001h,000h,003h,0ffh,000h,080h,001h,000h,000h,000h,000h,080h	; 3fcf  ................
	defb 001h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fef  ................
	defb 000h	; 3fff

; ----------------------------------------------------------------------
; DATOS mas_dibujos_del_menu: Mas dibujos del menu
;   0x4000..0x43ff  (1023 bytes)
DATA_mas_dibujos_del_menu:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,042h	; 4000  ...............B
	defb 042h,042h,042h,042h,042h,042h,047h,007h,007h,007h,042h,042h,047h,047h,007h,007h	; 4010  BBBBBBG...BBGG..
	defb 042h,042h,047h,047h,047h,007h,042h,042h,047h,047h,047h,047h,042h,042h,042h,042h	; 4020  BBGGG.BBGGGGBBBB
	defb 042h,042h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4030  BBB.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4040  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh	; 4050  ................
	defb 0ffh,0ffh,080h,001h,0feh,058h,08dh,010h,080h,001h,0ech,0a8h,08ah,0a8h,080h,001h	; 4060  .....X..........
	defb 0feh,044h,005h,050h,080h,001h,0feh,02ah,022h,0aah,080h,001h,0dch,055h,011h,055h	; 4070  .D.P...*"....U.U
	defb 080h,001h,0fch,02bh,001h,0aah,080h,001h,0feh,055h,080h,0d4h,080h,001h,0f6h,0aah	; 4080  ...+.....U......
	defb 084h,082h,080h,001h,0fch,000h,044h,03ch,080h,001h,0f8h,055h,040h,05eh,080h,001h	; 4090  ......D<...U@^..
	defb 0fch,055h,040h,0b7h,080h,001h,0beh,055h,044h,09dh,080h,001h,0fch,000h,044h,0afh	; 40a0  .U@....UD.....D.
	defb 080h,001h,0fch,0aah,040h,095h,080h,001h,0f6h,055h,040h,042h,080h,001h,0feh,000h	; 40b0  ....@....U@B....
	defb 040h,038h,080h,001h,0fch,080h,088h,081h,080h,001h,0beh,02bh,010h,08ah,080h,001h	; 40c0  @8.........+....
	defb 0feh,046h,001h,051h,080h,001h,0feh,028h,002h,0aah,080h,001h,0fch,050h,084h,054h	; 40d0  .F.Q...(.....P.T
	defb 080h,001h,0fch,021h,00ah,0aah,080h,001h,0eeh,060h,035h,045h,080h,001h,0feh,040h	; 40e0  ...!.....`5E...@
	defb 040h,0aah,080h,001h,0feh,044h,03ch,055h,080h,001h,0fch,044h,05eh,028h,080h,001h	; 40f0  @....D<U...D^(..
	defb 0bch,040h,0b7h,014h,080h,001h,0feh,080h,09dh,02ah,080h,001h,0feh,040h,0afh,010h	; 4100  .@.......*...@..
	defb 080h,001h,0fch,044h,095h,028h,080h,001h,0ech,044h,042h,054h,080h,001h,0fch,040h	; 4110  ...D.(...DBT...@
	defb 038h,088h,080h,001h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h	; 4120  8...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4130  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4140  ................
	defb 000h,000h,000h,042h,042h,042h,042h,042h,042h,042h,07dh,046h,046h,046h,042h,042h	; 4150  ...BBBBBBB}FFFBB
	defb 07dh,002h,046h,004h,042h,042h,07dh,046h,046h,046h,042h,042h,07dh,046h,004h,046h	; 4160  }.F.BB}FFFBB}F.F
	defb 042h,042h,042h,042h,042h,042h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4170  BBBBBBB.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4180  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4190  ................
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,080h,001h,000h,000h,000h,000h,080h,001h,000h,001h	; 41a0  ................
	defb 000h,000h,080h,001h,000h,002h,080h,000h,080h,001h,000h,002h,0c0h,000h,080h,001h	; 41b0  ................
	defb 000h,004h,0c0h,000h,080h,001h,000h,005h,060h,000h,080h,001h,000h,008h,0e0h,000h	; 41c0  ........`.......
	defb 080h,001h,000h,002h,050h,000h,080h,001h,000h,011h,028h,000h,080h,001h,000h,002h	; 41d0  ....P.....(.....
	defb 0f8h,000h,080h,001h,000h,025h,074h,000h,080h,001h,000h,002h,0fch,000h,080h,001h	; 41e0  .....%t.........
	defb 000h,0a5h,07eh,020h,080h,001h,001h,008h,0bfh,070h,080h,001h,000h,005h,07eh,0f0h	; 41f0  ..~ .....p....~.
	defb 080h,001h,002h,04ah,0aeh,0a8h,080h,001h,000h,001h,055h,050h,080h,001h,000h,02ah	; 4200  ...J......UP...*
	defb 0a8h,0f8h,080h,001h,008h,094h,051h,058h,080h,001h,000h,00ah,0a2h,0dch,080h,001h	; 4210  ......QX........
	defb 002h,011h,045h,06ch,080h,001h,006h,04ah,02ah,0fah,080h,001h,027h,005h,054h,0feh	; 4220  ..El...J*...'.T.
	defb 080h,001h,00bh,000h,029h,05fh,080h,001h,014h,044h,044h,0b7h,080h,001h,002h,0c5h	; 4230  ....)_...DD.....
	defb 04eh,07bh,080h,001h,027h,06ah,0eeh,0b6h,080h,001h,002h,0a6h,0abh,07dh,080h,001h	; 4240  N{..'j.......}..
	defb 087h,077h,076h,03eh,080h,001h,04ah,0aah,0efh,054h,080h,001h,015h,06eh,0aah,020h	; 4250  .wv>..J..T...n. 
	defb 080h,001h,000h,044h,076h,000h,080h,001h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h	; 4260  ...Dv...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4270  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4280  ................
	defb 000h,000h,000h,000h,000h,000h,000h,042h,042h,042h,042h,042h,042h,042h,000h,007h	; 4290  .......BBBBBBB..
	defb 047h,000h,042h,042h,005h,005h,045h,047h,042h,042h,007h,005h,005h,045h,042h,042h	; 42a0  G.BB..EGBB...EBB
	defb 005h,004h,044h,045h,042h,042h,042h,042h,042h,042h,042h,000h,000h,000h,000h,000h	; 42b0  ..DEBBBBBBB.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42d0  ................
	defb 000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,080h,001h,000h,000h,000h,000h	; 42e0  ................
	defb 080h,001h,000h,000h,000h,000h,080h,001h,000h,000h,040h,000h,080h,001h,000h,000h	; 42f0  ..........@.....
	defb 0f0h,000h,080h,001h,000h,000h,0dch,000h,080h,001h,000h,003h,037h,000h,080h,001h	; 4300  ............7...
	defb 000h,004h,00dh,0c0h,080h,001h,000h,018h,033h,070h,080h,001h,000h,0fch,07ch,0dch	; 4310  ........3p....|.
	defb 080h,001h,003h,0f1h,0fbh,037h,080h,001h,004h,040h,060h,08dh,080h,001h,008h,020h	; 4320  .....7...@`.... 
	defb 000h,082h,080h,001h,010h,070h,061h,000h,080h,001h,01ch,079h,0f1h,000h,080h,001h	; 4330  .....pa....y....
	defb 03fh,07dh,0feh,000h,080h,001h,03fh,078h,078h,000h,080h,001h,03fh,018h,010h,000h	; 4340  ?}....?xx...?...
	defb 080h,001h,017h,000h,020h,000h,080h,001h,011h,006h,020h,000h,080h,001h,010h,087h	; 4350  .... ..... .....
	defb 0c0h,000h,080h,001h,020h,0c7h,0c0h,000h,080h,001h,018h,0f7h,0c0h,000h,080h,001h	; 4360  .... ...........
	defb 006h,0f8h,0e0h,000h,080h,001h,001h,0f0h,020h,000h,080h,001h,000h,070h,020h,000h	; 4370  ........ ....p .
	defb 080h,001h,000h,018h,020h,000h,080h,001h,000h,006h,040h,000h,080h,001h,000h,001h	; 4380  .... .....@.....
	defb 080h,000h,080h,001h,000h,000h,000h,000h,080h,001h,000h,000h,000h,000h,080h,001h	; 4390  ................
	defb 000h,000h,000h,000h,080h,001h,000h,000h,000h,000h,080h,001h,0ffh,0ffh,0ffh,0ffh	; 43a0  ................
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,042h,042h,042h,042h,042h	; 43d0  ...........BBBBB
	defb 042h,042h,000h,047h,046h,046h,042h,042h,047h,047h,047h,046h,042h,042h,047h,047h	; 43e0  BB.GFFBBGGGFBBGG
	defb 047h,000h,042h,042h,000h,047h,047h,000h,042h,042h,042h,042h,042h,042h,042h	; 43f0  G.BB.GG.BBBBBBB

; ----------------------------------------------------------------------
; DATOS letrero_de_tour_91: Sus puntos
;   0x43ff..0x49af  (1456 bytes)
DATA_letrero_de_tour_91:
	defb 000h,000h,000h,000h,003h,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; 440f  ................
	defb 0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 441f  ................
	defb 000h,000h,000h,000h,000h,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h	; 442f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,000h,00fh	; 443f  .............x..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 444f  ................
	defb 000h,000h,000h,000h,000h,000h,001h,0fch,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h	; 445f  .........?......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0f8h,000h,000h,000h	; 446f  ................
	defb 007h,0feh,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h	; 447f  ................
	defb 000h,000h,000h,000h,000h,03fh,0feh,000h,000h,000h,01fh,0feh,000h,0ffh,0ffh,0ffh	; 448f  .....?..........
	defb 0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh	; 449f  ................
	defb 0ffh,000h,000h,000h,07fh,0feh,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 44af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,000h,000h,001h,0ffh,0feh	; 44bf  ................
	defb 003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44cf  ................
	defb 000h,000h,03fh,0ffh,0ffh,000h,000h,007h,0ffh,0fch,007h,0ffh,0ffh,0ffh,0ffh,0ffh	; 44df  ..?.............
	defb 0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0feh,000h	; 44ef  ................
	defb 000h,01fh,0ffh,0fch,007h,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h	; 44ff  ................
	defb 000h,000h,000h,000h,000h,003h,0ffh,0ffh,0f8h,000h,000h,07fh,0ffh,0f8h,00fh,0ffh	; 450f  ................
	defb 0f8h,03fh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; 451f  .?..............
	defb 0ffh,0ffh,080h,000h,001h,0ffh,0ffh,0f8h,00fh,0feh,000h,07fh,0ffh,0c0h,000h,000h	; 452f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0ffh,0f8h,000h,000h,007h,0ffh	; 453f  .........?......
	defb 0ffh,0f0h,007h,0c0h,000h,07fh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 454f  ................
	defb 000h,000h,000h,0ffh,0ffh,0c0h,0f8h,000h,01fh,0ffh,0ffh,0e0h,000h,000h,000h,0ffh	; 455f  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0ffh,0ffh,003h	; 456f  ................
	defb 0fch,000h,07fh,0ffh,0ffh,0c0h,000h,000h,001h,0ffh,0feh,000h,000h,000h,000h,000h	; 457f  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0ffh,0fch,007h,0feh,001h,0ffh,0ffh,0ffh,0c0h	; 458f  ................
	defb 000h,000h,001h,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 459f  ................
	defb 03fh,0ffh,0f0h,00fh,0feh,007h,0ffh,0efh,0ffh,080h,000h,000h,003h,0ffh,0fch,000h	; 45af  ?...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0c0h,03fh,0fch,01fh	; 45bf  .............?..
	defb 0ffh,01fh,0ffh,000h,000h,000h,007h,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h	; 45cf  ................
	defb 000h,000h,000h,001h,0ffh,0ffh,000h,0ffh,0f8h,07fh,0f8h,01fh,0feh,000h,000h,000h	; 45df  ................
	defb 007h,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0ffh,0fch	; 45ef  ................
	defb 003h,0ffh,0f1h,0ffh,0e0h,03fh,0feh,000h,000h,000h,00fh,0ffh,0e0h,000h,000h,000h	; 45ff  .....?..........
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,0ffh,0f0h,00fh,0ffh,0e7h,0ffh,080h,03fh	; 460f  ...............?
	defb 0fch,000h,000h,000h,01fh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 461f  ................
	defb 000h,01fh,0ffh,0c0h,07fh,0ffh,0dfh,0feh,000h,07fh,0f8h,000h,000h,000h,01fh,0ffh	; 462f  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0ffh,003h,0ffh,0ffh	; 463f  ...........?....
	defb 0ffh,0f8h,000h,0ffh,0f0h,000h,000h,000h,03fh,0ffh,080h,000h,000h,000h,000h,000h	; 464f  ........?.......
	defb 000h,000h,000h,000h,000h,0ffh,0fch,01fh,0ffh,0ffh,0ffh,0e0h,001h,0ffh,0e0h,000h	; 465f  ................
	defb 000h,000h,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh	; 466f  ................
	defb 0f0h,0ffh,0ffh,0ffh,07fh,080h,001h,0ffh,0e0h,000h,000h,000h,07fh,0feh,000h,000h	; 467f  ................
	defb 000h,000h,000h,000h,00eh,01fh,0fch,000h,003h,0ffh,0e7h,0ffh,0ffh,0feh,03eh,000h	; 468f  ..............>.
	defb 003h,0ffh,0c0h,000h,000h,000h,0ffh,0fch,000h,000h,0f8h,000h,0e0h,000h,03fh,03fh	; 469f  ..............??
	defb 0ffh,0c0h,007h,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,007h,0ffh,080h,000h,000h,001h	; 46af  ................
	defb 0ffh,0f8h,000h,0e7h,0feh,001h,0f0h,000h,07fh,0ffh,0ffh,0f0h,00fh,0ffh,0ffh,0ffh	; 46bf  ................
	defb 0ffh,0f8h,000h,000h,00fh,0ffh,000h,000h,000h,001h,0ffh,0f8h,003h,0ffh,0ffh,003h	; 46cf  ................
	defb 0f0h,000h,0ffh,0ffh,0ffh,0f8h,01fh,0ffh,0ffh,0feh,07fh,0f0h,000h,000h,01fh,0feh	; 46df  ................
	defb 000h,000h,000h,003h,0ffh,0f0h,00fh,0ffh,0ffh,087h,0f0h,001h,0ffh,0ffh,0ffh,0fch	; 46ef  ................
	defb 01fh,0ffh,0ffh,0f0h,0ffh,0e0h,000h,000h,03fh,0fch,000h,000h,000h,007h,0ffh,0e0h	; 46ff  ........?.......
	defb 01fh,0ffh,0ffh,087h,0f0h,003h,0ffh,0ffh,0ffh,0fch,01fh,0ffh,0ffh,081h,0ffh,0c0h	; 470f  ................
	defb 000h,000h,03fh,0f8h,000h,000h,000h,007h,0ffh,0c0h,03fh,0ffh,0ffh,0cfh,0f0h,007h	; 471f  ..?.......?.....
	defb 0fdh,0feh,007h,0fch,01fh,0ffh,0f8h,003h,0ffh,080h,000h,000h,07fh,0f0h,000h,000h	; 472f  ................
	defb 000h,00fh,0ffh,0c0h,07fh,0e0h,07fh,0dfh,0e0h,007h,0fbh,0fch,01fh,0f8h,00fh,0ffh	; 473f  ................
	defb 0c0h,007h,0ffh,000h,000h,000h,0ffh,0e0h,000h,000h,000h,01fh,0ffh,080h,0ffh,080h	; 474f  ................
	defb 03fh,0ffh,0e0h,00fh,0f3h,0f8h,0ffh,0f0h,003h,0f8h,000h,00fh,0feh,000h,000h,001h	; 475f  ?...............
	defb 0ffh,0c0h,000h,000h,000h,01fh,0ffh,001h,0feh,000h,03fh,0ffh,0c0h,01fh,0e7h,0f7h	; 476f  ..........?.....
	defb 0ffh,0c0h,000h,000h,000h,01fh,0fch,000h,000h,003h,0ffh,080h,000h,000h,000h,03fh	; 477f  ...............?
	defb 0feh,003h,0fch,000h,03fh,0ffh,080h,03fh,0c7h,0ffh,0ffh,000h,000h,000h,000h,03fh	; 478f  ....?..?.......?
	defb 0f8h,000h,000h,007h,0ffh,000h,000h,000h,000h,03fh,0feh,007h,0f8h,000h,07fh,07fh	; 479f  .........?......
	defb 000h,07fh,09fh,0ffh,0f8h,000h,000h,000h,000h,07fh,0f0h,000h,000h,00fh,0feh,000h	; 47af  ................
	defb 000h,000h,000h,07fh,0fch,00fh,0f0h,000h,0feh,07fh,000h,0ffh,07fh,0ffh,000h,000h	; 47bf  ................
	defb 000h,000h,000h,0ffh,0e0h,000h,000h,01fh,0fch,000h,000h,000h,000h,07fh,0f8h,00fh	; 47cf  ................
	defb 0e0h,001h,0fch,0feh,001h,0feh,0ffh,0f8h,000h,000h,000h,000h,001h,0ffh,0c0h,000h	; 47df  ................
	defb 000h,03fh,0f8h,000h,000h,000h,000h,0ffh,0f0h,01fh,0e0h,007h,0f8h,0feh,003h,0fch	; 47ef  .?..............
	defb 0ffh,0feh,000h,000h,000h,000h,003h,0ffh,080h,000h,000h,07fh,0f0h,000h,000h,000h	; 47ff  ................
	defb 000h,0ffh,0e0h,01fh,0c0h,01fh,0f0h,0fch,00fh,0f8h,07fh,0ffh,080h,000h,000h,000h	; 480f  ................
	defb 007h,0ffh,000h,000h,000h,0ffh,0e0h,000h,000h,000h,001h,0ffh,0c0h,03fh,0c0h,0ffh	; 481f  .............?..
	defb 0c1h,0feh,03fh,0f0h,0ffh,0ffh,0e0h,000h,000h,000h,00fh,0feh,000h,000h,001h,0ffh	; 482f  ..?.............
	defb 0c0h,000h,000h,000h,001h,0ffh,0c0h,03fh,087h,0ffh,001h,0ffh,0ffh,0e0h,0ffh,0ffh	; 483f  .......?........
	defb 0f8h,000h,000h,000h,01fh,0fch,000h,000h,003h,0ffh,080h,000h,000h,000h,003h,0ffh	; 484f  ................
	defb 080h,03fh,0ffh,0fch,001h,0ffh,0ffh,0c1h,0fch,0ffh,0fch,000h,000h,000h,03fh,0f8h	; 485f  .?............?.
	defb 000h,000h,007h,0ffh,000h,000h,000h,000h,003h,0ffh,080h,03fh,0ffh,0f0h,000h,0ffh	; 486f  ...........?....
	defb 0ffh,0e1h,0f8h,03fh,0feh,000h,000h,000h,07fh,0f0h,000h,000h,00fh,0feh,000h,000h	; 487f  ...?............
	defb 000h,000h,007h,0ffh,000h,03fh,0ffh,080h,000h,0ffh,0dfh,0e1h,0f0h,007h,0ffh,000h	; 488f  .....?..........
	defb 000h,000h,0ffh,0e0h,000h,000h,01fh,0fch,000h,000h,000h,000h,007h,0ffh,000h,01fh	; 489f  ................
	defb 0fch,000h,000h,07fh,01fh,0c0h,0e0h,000h,0ffh,000h,000h,001h,0ffh,0c0h,000h,000h	; 48af  ................
	defb 03fh,0f8h,000h,000h,000h,000h,00fh,0feh,000h,00fh,0c0h,000h,000h,03ch,00fh,080h	; 48bf  ?............<..
	defb 000h,000h,01eh,000h,000h,003h,0ffh,080h,000h,000h,03fh,0f0h,000h,000h,000h,000h	; 48cf  ..........?.....
	defb 00fh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; 48df  ................
	defb 0ffh,000h,000h,000h,03fh,0c0h,000h,000h,000h,000h,01fh,0fch,000h,000h,000h,000h	; 48ef  ....?...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,0fch,000h,000h,000h,01fh,000h	; 48ff  ................
	defb 000h,000h,000h,000h,01fh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 490f  ................
	defb 000h,000h,000h,01fh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0f8h	; 491f  ..............?.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0f0h,000h	; 492f  .............?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03fh,0f8h,000h,000h,000h,000h,000h,000h	; 493f  ........?.......
	defb 000h,000h,000h,000h,000h,000h,000h,03fh,0c0h,000h,000h,000h,000h,000h,000h,000h	; 494f  .......?........
	defb 000h,000h,03fh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 495f  ..?.............
	defb 000h,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0f0h,000h,000h	; 496f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 497f  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 498f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 499f  ................

; ----------------------------------------------------------------------
; DATOS colores_del_letrero: Colores del letrero
;   0x49af..0x4a65  (182 bytes)
DATA_colores_del_letrero:
	defb 002h,002h,002h,002h,002h,002h,002h,002h,000h,000h,000h,000h,000h,000h,000h,000h	; 49af  ................
	defb 000h,000h,002h,002h,002h,000h,000h,002h,002h,002h,042h,042h,042h,042h,042h,042h	; 49bf  ..........BBBBBB
	defb 042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,042h,042h,042h,042h,042h,042h	; 49cf  B.........BBBBBB
	defb 042h,042h,042h,042h,000h,000h,006h,006h,006h,000h,000h,000h,000h,000h,000h,000h	; 49df  BBBB............
	defb 000h,000h,000h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,000h,046h	; 49ef  ...............F
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 49ff  FFFFFFFFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,000h,000h,046h,046h,046h,046h,046h,046h,046h	; 4a0f  FFFFFFF..FFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,000h,000h,046h,046h,046h	; 4a1f  FFFFFFFFFFF..FFF
	defb 000h,000h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,000h	; 4a2f  ..GGGGGGGGGGGGG.
	defb 000h,047h,047h,047h,000h,000h,047h,047h,047h,000h,000h,000h,007h,007h,000h,000h	; 4a3f  .GGG..GGG.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,000h,000h,000h	; 4a4f  ................
	defb 007h,007h,000h,000h,000h,000h	; 4a5f

; ======================================================================
; CODIGO 0x4a65..0x4a6b  (6 bytes)
; ======================================================================


pide_musica:		; Pide musica
	ld a,001h		;4a65   ; 1, para si hay musica
	ld (0100eh),a		;4a67   ; guarda si hay musica
	ret			;4a6a   ; fin de pide_musica

; ----------------------------------------------------------------------
; DATOS suelto_4A6B: Suelto 4A6B
;   0x4a6b..0x4a6c  (1 bytes)
DATA_suelto_4A6B:
	defb 000h	; 4a6b

; ======================================================================
; CODIGO 0x4a6c..0x4e87  (1051 bytes)
; ======================================================================


arranca_la_musica:		; Arranca la musica
	di			;4a6c   ; sin interrupciones mientras: partitura de la voz 1
	xor a			;4a6d   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,05588h		;4a6e   ; partitura de la voz 1
	call prepara_la_voz		;4a71   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,055abh		;4a74   ; partitura de la voz 2
	inc a			;4a77
	call prepara_la_voz		;4a78   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,05642h		;4a7b   ; partitura de la voz 3
	inc a			;4a7e
	call prepara_la_voz		;4a7f   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;4a82   ; fin de arranca_la_musica
calla_las_voces:		; Calla las voces
	di			;4a83   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;4a84   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;4a85
	call prepara_la_voz		;4a88   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;4a8b
	call prepara_la_voz		;4a8c   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;4a8f
	call prepara_la_voz		;4a90   ; borra la ficha de la voz A y le apunta la partitura DE
	call toca_la_musica		;4a93   ; las tres voces, la envolvente del ruido y al PSG
	ei			;4a96   ; vuelven las interrupciones, y con ellas la musica
	ret			;4a97   ; fin de calla_las_voces
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;4a98   ; guarda A y banderas mientras llama a multiplica
	push de			;4a99   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;4a9a
	call multiplica		;4a9d   ; HL = A por DE
	ld de,04f70h		;4aa0   ; las fichas de las voces
	add hl,de			;4aa3   ; HL + las fichas de las voces
	push hl			;4aa4   ; guarda HL: el bucle lo gasta
	xor a			;4aa5   ; A a cero, y sin acarreo
	ld b,02eh		;4aa6   ; 46 vueltas
borra_su_ficha:		; Borra su ficha
	ld (hl),a			;4aa8   ; lo guarda donde apunta HL
	inc hl			;4aa9   ; HL al byte siguiente, para la proxima
	djnz borra_su_ficha		;4aaa   ; repite desde 0x4AA8, 46 vueltas
	pop hl			;4aac   ; HL otra vez, como en 0x4AA4
	pop de			;4aad   ; DE otra vez, como en 0x4A99
	ld (hl),e			;4aae
	inc hl			;4aaf   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;4ab0
	inc hl			;4ab1   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;4ab2
	inc hl			;4ab3   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;4ab4
	pop af			;4ab5   ; A y banderas otra vez, como en 0x4A98
	ret			;4ab6   ; fin de borra_su_ficha
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;4ab7   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld b,003h		;4ab8
	xor a			;4aba   ; A a cero, y sin acarreo
	ld ix,04f70h		;4abb   ; las fichas de las voces
	ld de,04f65h		;4abf   ; la copia de los registros del PSG
	ld hl,04f6dh		;4ac2   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;4ac5   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;4ac6   ; guarda HL: se saca mas adelante, en otra parte
	push de			;4ac7   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;4ac8   ; guarda BC: se saca mas adelante, en otra parte
	ld (04f63h),a		;4ac9   ; guarda que voz es
	ld a,(ix+004h)		;4acc   ; lo que queda de la nota
	or (ix+005h)		;4acf   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;4ad2   ; no: un cuadro menos de esta nota
	xor a			;4ad5   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;4ad6   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;4ad9   ; por donde va la partitura
	ld b,(ix+003h)		;4adc   ; por donde va, byte alto
	ld a,b			;4adf   ; BC es cero? (por donde va, byte alto)
	or c			;4ae0   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;4ae1   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Hasta dar con una nota
	ld a,(bc)			;4ae4
	cp 080h		;4ae5   ; 0x80?
	jp c,es_una_nota		;4ae7   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;4aea   ; A - 0x80
	ld hl,04f47h		;4aec   ; la rutina de cada orden, de 0x80 a 0x8E
	call palabra_de_una_tabla		;4aef   ; HL, y A el numero
	jp (hl)			;4af2   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;4af3   ; guarda A y banderas mientras llama a transporte_de_esta_voz
	call transporte_de_esta_voz		;4af4   ; HL, donde se guarda
	pop af			;4af7   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;4af8
	ld hl,04e87h		;4af9   ; el periodo del PSG para cada nota, 96
	call palabra_de_una_tabla		;4afc   ; HL, y A el numero
	ld (ix+00ah),l		;4aff   ; guarda el periodo
	ld (ix+00bh),h		;4b02   ; guarda el periodo, byte alto
	inc bc			;4b05   ; BC, uno mas
empieza_la_nota:		; Empieza la nota
	ld a,(ix+008h)		;4b06   ; si hay tono o ruido
	call mezcla_del_canal		;4b09   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;4b0c   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;4b0f   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;4b13   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;4b16   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;4b1a   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Deja la partitura
	ld (ix+002h),c		;4b1e   ; guarda por donde va la partitura
	ld (ix+003h),b		;4b21   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;4b24   ; la duracion de las notas
	ld h,(ix+007h)		;4b27   ; la duracion, byte alto
	ld (ix+004h),l		;4b2a   ; guarda lo que queda de la nota
	ld (ix+005h),h		;4b2d   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;4b30   ; lo que queda de la nota
	ld h,(ix+005h)		;4b33   ; lo que queda, byte alto
	dec hl			;4b36   ; HL, al byte de antes
	ld (ix+004h),l		;4b37   ; guarda lo que queda de la nota
	ld (ix+005h),h		;4b3a   ; guarda lo que queda, byte alto
	push ix		;4b3d   ; IX pasa a IY
	pop iy		;4b3f   ; y ya esta en IY
	ld d,002h		;4b41
	ld c,000h		;4b43
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;4b45   ; espera del volumen
	or a			;4b48   ; espera del volumen: es cero?
	jr z,cuenta_de_volumen		;4b49   ; si: cuenta de volumen
	dec a			;4b4b   ; espera del volumen - 1
	ld (iy+00ch),a		;4b4c   ; guarda espera del volumen
	inc c			;4b4f
	jr fin_del_volumen		;4b50   ; fin del volumen
cuenta_de_volumen:		; Cuenta de volumen
	ld a,(iy+00eh)		;4b52
	or a			;4b55   ; A es cero?
	jr z,otra_parte_del_volumen		;4b56   ; si: otra parte del volumen
	dec a			;4b58
	ld (iy+00eh),a		;4b59
	ld a,(ix+02ah)		;4b5c
	add a,(iy+01bh)		;4b5f
	ld (ix+02ah),a		;4b62
	ld a,(iy+020h)		;4b65
	ld (iy+00ch),a		;4b68
	inc c			;4b6b
	jr fin_del_volumen		;4b6c   ; fin del volumen
otra_parte_del_volumen:		; Otra parte del volumen
	inc iy		;4b6e   ; IY al byte siguiente
	dec d			;4b70
	jr nz,paso_de_volumen		;4b71   ; no: una de las dos partes de la envolvente de volumen
fin_del_volumen:		; Fin del volumen
	ld a,c			;4b73
	or a			;4b74   ; A es cero?
	jr nz,empieza_el_tono		;4b75   ; no: empieza el tono
	bit 0,(ix+02dh)		;4b77
	call nz,arranca_el_volumen		;4b7b   ; carga las dos partes de la envolvente de volumen
empieza_el_tono:		; Empieza el tono
	push ix		;4b7e   ; IX pasa a IY
	pop iy		;4b80   ; y ya esta en IY
	ld d,003h		;4b82
	ld c,000h		;4b84
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;4b86   ; espera del tono
	or a			;4b89   ; espera del tono: es cero?
	jr z,cuenta_de_tono		;4b8a   ; si: cuenta de tono
	dec a			;4b8c   ; espera del tono - 1
	ld (iy+010h),a		;4b8d   ; guarda espera del tono
	inc c			;4b90
	jr fin_del_tono		;4b91   ; fin del tono
cuenta_de_tono:		; Cuenta de tono
	ld a,(iy+013h)		;4b93
	or a			;4b96   ; A es cero?
	jr z,otra_parte_del_tono		;4b97   ; si: otra parte del tono
	dec a			;4b99
	ld (iy+013h),a		;4b9a
	ld a,(iy+01dh)		;4b9d
	or a			;4ba0   ; sin acarreo
	jp p,el_tono_sube		;4ba1   ; salta: el tono sube
	ld a,(iy+01dh)		;4ba4
	cpl			;4ba7
	inc a			;4ba8
	ld e,a			;4ba9
	ld a,(ix+02bh)		;4baa
	sub e			;4bad
	ld (ix+02bh),a		;4bae
	ld a,(ix+02ch)		;4bb1
	sbc a,000h		;4bb4   ; A - 0, con el acarreo
	and 00fh		;4bb6   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;4bb8
	jr guarda_la_espera_del_tono		;4bbb   ; guarda la espera del tono
el_tono_sube:		; El tono sube
	ld a,(ix+02bh)		;4bbd
	add a,(iy+01dh)		;4bc0
	ld (ix+02bh),a		;4bc3
	ld a,(ix+02ch)		;4bc6
	adc a,000h		;4bc9   ; A + 0, con el acarreo
	and 00fh		;4bcb   ; A: solo los bits de 0x0F
	ld (ix+02ch),a		;4bcd
guarda_la_espera_del_tono:		; Guarda la espera del tono
	ld a,(iy+022h)		;4bd0
	ld (iy+010h),a		;4bd3
	inc c			;4bd6
	jr fin_del_tono		;4bd7   ; fin del tono
otra_parte_del_tono:		; Otra parte del tono
	inc iy		;4bd9   ; IY al byte siguiente
	dec d			;4bdb
	jr nz,paso_de_tono		;4bdc   ; no: una de las tres partes de la envolvente de tono
fin_del_tono:		; Fin del tono
	ld a,c			;4bde
	or a			;4bdf   ; A es cero?
	jr nz,saca_la_voz		;4be0   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;4be2
	call nz,arranca_el_tono		;4be6   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;4be9   ; saca BC, que se guardo antes de llegar aqui
	pop de			;4bea   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;4beb   ; saca HL, que se guardo antes de llegar aqui
	ld a,(ix+009h)		;4bec   ; el volumen
	add a,(ix+02ah)		;4bef   ; lo que suma la envolvente al volumen
	and 00fh		;4bf2   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;4bf4   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;4bf5   ; el periodo
	add a,(ix+02bh)		;4bf8   ; lo que suma la envolvente al periodo
	ld (de),a			;4bfb   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;4bfc   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;4bfd   ; el periodo, byte alto
	adc a,(ix+02ch)		;4c00   ; lo que suma al periodo, byte alto
	ld (de),a			;4c03   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;4c04   ; DE al byte siguiente, para la proxima
	push de			;4c05   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;4c06   ; 46: para sumarlo
	add ix,de		;4c09   ; IX, 46 mas: a lo que sigue
	pop de			;4c0b   ; DE otra vez, como en 0x4C05
	pop af			;4c0c   ; saca A y banderas, que se guardo antes de llegar aqui
	inc a			;4c0d
	inc hl			;4c0e   ; HL al byte siguiente, para la proxima
	dec b			;4c0f
	jp nz,una_voz		;4c10   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,04ffah		;4c13   ; las cuentas del ruido
	ld d,002h		;4c17
	ld c,000h		;4c19
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;4c1b   ; espera del ruido
	or a			;4c1e   ; espera del ruido: es cero?
	jr z,cuenta_del_ruido		;4c1f   ; si: cuenta del ruido
	dec a			;4c21   ; espera del ruido - 1
	ld (iy+000h),a		;4c22   ; guarda espera del ruido
	inc c			;4c25
	jr fin_del_ruido		;4c26   ; fin del ruido
cuenta_del_ruido:		; Cuenta del ruido
	ld a,(iy+002h)		;4c28
	or a			;4c2b   ; A es cero?
	jr z,otra_parte_del_ruido		;4c2c   ; si: otra parte del ruido
	dec a			;4c2e
	ld (iy+002h),a		;4c2f
	ld a,(05006h)		;4c32   ; lo que suma su envolvente
	add a,(iy+006h)		;4c35
	ld (05006h),a		;4c38   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;4c3b
	ld (iy+000h),a		;4c3e
	inc c			;4c41
	jr fin_del_ruido		;4c42   ; fin del ruido
otra_parte_del_ruido:		; Otra parte del ruido
	inc iy		;4c44   ; IY al byte siguiente
	dec d			;4c46
	jr nz,envolvente_del_ruido		;4c47   ; no: mueve el periodo del ruido
fin_del_ruido:		; Fin del ruido
	ld a,c			;4c49
	or a			;4c4a   ; A es cero?
	jr nz,saca_el_ruido		;4c4b   ; no: saca el ruido
	ld a,(05004h)		;4c4d   ; que envolventes se repiten
	bit 2,a		;4c50   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;4c52   ; carga las dos partes de la envolvente del ruido
saca_el_ruido:		; Saca el ruido
	ld a,(05005h)		;4c55   ; el ruido de base
	ld e,a			;4c58   ; el ruido de base, a E
	ld a,(05006h)		;4c59   ; lo que suma su envolvente
	add a,e			;4c5c   ; lo que suma su envolvente + el ruido de base
	ld (04f6bh),a		;4c5d   ; guarda el periodo del ruido
	call manda_al_psg		;4c60   ; los once primeros registros, de la copia al PSG
	pop af			;4c63   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;4c64   ; fin de saca_el_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;4c65   ; guarda IX: hace falta para otra cosa
	ld d,002h		;4c67
una_parte_del_volumen:		; Una parte del volumen
	ld a,(ix+020h)		;4c69
	ld (ix+00ch),a		;4c6c
	ld a,(ix+016h)		;4c6f
	ld (ix+00eh),a		;4c72
	inc ix		;4c75   ; IX al byte siguiente
	dec d			;4c77
	jr nz,una_parte_del_volumen		;4c78   ; no: una parte del volumen
	pop ix		;4c7a   ; IX otra vez, como en 0x4C65
	ret			;4c7c   ; fin de una_parte_del_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;4c7d
	push ix		;4c7f   ; guarda IX: hace falta para otra cosa
una_parte_del_tono:		; Una parte del tono
	ld a,(ix+022h)		;4c81
	ld (ix+010h),a		;4c84
	ld a,(ix+018h)		;4c87
	ld (ix+013h),a		;4c8a
	inc ix		;4c8d   ; IX al byte siguiente
	dec d			;4c8f
	jr nz,una_parte_del_tono		;4c90   ; no: una parte del tono
	pop ix		;4c92   ; IX otra vez, como en 0x4C7F
	ret			;4c94   ; fin de una_parte_del_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;4c95
	push iy		;4c97   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,04ffah		;4c99   ; las cuentas del ruido
una_parte_del_ruido:		; Una parte del ruido
	ld a,(iy+008h)		;4c9d
	ld (iy+000h),a		;4ca0
	ld a,(iy+004h)		;4ca3
	ld (iy+002h),a		;4ca6
	inc iy		;4ca9   ; IY al byte siguiente
	dec d			;4cab
	jr nz,una_parte_del_ruido		;4cac   ; no: una parte del ruido
	pop iy		;4cae   ; IY otra vez, como en 0x4C97
	ret			;4cb0   ; fin de una_parte_del_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;4cb1   ; BC, uno mas
	ld a,(bc)			;4cb2
	ld (ix+009h),a		;4cb3   ; guarda el volumen
	inc bc			;4cb6   ; BC, uno mas
	jp lee_la_partitura		;4cb7   ; hasta dar con una nota
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;4cba   ; BC, uno mas
	ld a,(bc)			;4cbb
	ld de,(04f64h)		;4cbc   ; el tempo
	ld d,000h		;4cc0
	call multiplica		;4cc2   ; HL = A por DE
	ld (ix+006h),l		;4cc5   ; guarda la duracion de las notas
	ld (ix+007h),h		;4cc8   ; guarda la duracion, byte alto
	inc bc			;4ccb   ; BC, uno mas
	jp lee_la_partitura		;4ccc   ; hasta dar con una nota
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;4ccf   ; BC, uno mas
	ld a,(bc)			;4cd0
	and 009h		;4cd1   ; A: solo los bits de 9
	ld (ix+008h),a		;4cd3   ; guarda si hay tono o ruido
	inc bc			;4cd6   ; BC, uno mas
	jp lee_la_partitura		;4cd7   ; hasta dar con una nota
orden_fin:		; Calla la voz
	push ix		;4cda   ; IX pasa a HL
	pop hl			;4cdc   ; y ya esta en HL
	xor a			;4cdd   ; A a cero, y sin acarreo
	ld b,02eh		;4cde   ; 46 vueltas
borra_la_voz:		; Borra la voz
	ld (hl),a			;4ce0   ; lo guarda donde apunta HL
	inc hl			;4ce1   ; HL al byte siguiente, para la proxima
	djnz borra_la_voz		;4ce2   ; repite desde 0x4CE0, 46 vueltas: que voz es
	ld a,(04f63h)		;4ce4   ; que voz es
	ld hl,05007h		;4ce7   ; que voz lleva el ruido
	xor (hl)			;4cea   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;4ceb   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,04ffah		;4cee   ; las cuentas del ruido
	ld de,04ffbh		;4cf1
	ld bc,0000ah		;4cf4   ; 10 bytes
	ld (hl),a			;4cf7   ; lo guarda en las cuentas del ruido
	ldir		;4cf8   ; copia las cuentas del ruido
	inc de			;4cfa   ; DE al byte siguiente, que es el que toca
	ld (de),a			;4cfb   ; lo guarda donde apunta DE
	jp saca_la_voz		;4cfc   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;4cff   ; BC, uno mas
	ld a,(bc)			;4d00
	push bc			;4d01   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;4d02
	call multiplica		;4d05   ; HL = A por DE
	ld bc,00bb8h		;4d08
	push hl			;4d0b   ; HL pasa a DE
	pop de			;4d0c   ; y ya esta en DE
	call divide		;4d0d   ; la cuenta del tempo
	ld a,c			;4d10
	ld (04f64h),a		;4d11   ; guarda el tempo
	pop bc			;4d14   ; BC otra vez, como en 0x4D01
	inc bc			;4d15   ; BC, uno mas
	jp lee_la_partitura		;4d16   ; hasta dar con una nota
orden_ruido:		; Fija el periodo del ruido
	inc bc			;4d19   ; BC, uno mas
	ld a,(bc)			;4d1a
	push af			;4d1b   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;4d1c   ; A: solo los bits de 0x1F
	ld (05005h),a		;4d1e   ; guarda el ruido de base
	call arranca_el_ruido		;4d21   ; carga las dos partes de la envolvente del ruido
	pop af			;4d24   ; A y banderas otra vez: salta: hasta dar con una nota
	inc bc			;4d25   ; BC, uno mas
	or a			;4d26   ; sin acarreo
	jp m,lee_la_partitura		;4d27   ; salta: hasta dar con una nota
	jp empieza_la_nota		;4d2a   ; empieza la nota
orden_silencio:		; Espera sin tocar
	inc bc			;4d2d   ; BC, uno mas
	jp deja_la_partitura		;4d2e   ; deja la partitura
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;4d31   ; el principio de la partitura
	ld b,(ix+001h)		;4d34   ; el principio, byte alto
	ld (ix+002h),c		;4d37   ; guarda por donde va la partitura
	ld (ix+003h),b		;4d3a   ; guarda por donde va, byte alto
	jp lee_la_partitura		;4d3d   ; hasta dar con una nota
orden_ligadura:		; Suma varias duraciones
	inc bc			;4d40   ; BC, uno mas
	ld a,(bc)			;4d41
	ld e,a			;4d42
	or (ix+02dh)		;4d43   ; que envolventes dan vueltas
	ld (ix+02dh),a		;4d46   ; guarda que envolventes dan vueltas
	ld a,(05004h)		;4d49   ; que envolventes se repiten
	or e			;4d4c   ; que envolventes se repiten, junto con E
	ld (05004h),a		;4d4d   ; guarda que envolventes se repiten
	inc bc			;4d50   ; BC, uno mas
	jp lee_la_partitura		;4d51   ; hasta dar con una nota
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;4d54   ; BC, uno mas
	res 0,(ix+02dh)		;4d55   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;4d59   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;4d5d
	ld de,0000fh		;4d5e
	call multiplica		;4d61   ; HL = A por DE
	ld de,05011h		;4d64   ; siete de 15 bytes
	add hl,de			;4d67   ; HL + siete de 15 bytes
	push ix		;4d68   ; guarda IX: hace falta para otra cosa
	ld d,00fh		;4d6a
un_byte_del_instrumento:		; Un byte del instrumento
	ld a,(hl)			;4d6c   ; lee el byte que toca
	ld (ix+016h),a		;4d6d
	inc hl			;4d70   ; HL al byte siguiente, para la proxima
	inc ix		;4d71   ; IX al byte siguiente
	dec d			;4d73
	jp nz,un_byte_del_instrumento		;4d74   ; no: un byte del instrumento
	pop ix		;4d77   ; IX otra vez, como en 0x4D68
	inc bc			;4d79   ; BC, uno mas
	ld (ix+00ch),000h		;4d7a
	ld (ix+00dh),000h		;4d7e
	ld (ix+010h),000h		;4d82
	ld (ix+011h),000h		;4d86
	ld (ix+012h),000h		;4d8a
	ld (ix+02ah),000h		;4d8e
	ld (ix+02bh),000h		;4d92
	ld (ix+02ch),000h		;4d96
	jp lee_la_partitura		;4d9a   ; hasta dar con una nota
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;4d9d   ; BC, uno mas
	ld a,(05004h)		;4d9e   ; que envolventes se repiten
	res 2,a		;4da1   ; quita el bit 2 de que envolventes se repiten
	ld (05004h),a		;4da3   ; guarda que envolventes se repiten
	ld a,(bc)			;4da6
	ld de,00006h		;4da7
	call multiplica		;4daa   ; HL = A por DE
	ld de,0507ah		;4dad   ; dos de seis
	add hl,de			;4db0   ; HL + dos de seis
	ld iy,04ffah		;4db1   ; las cuentas del ruido
	ld (iy+000h),000h		;4db5   ; espera del ruido, a cero
	ld (iy+001h),000h		;4db9   ; espera del ruido, parte 2, a cero
	ld d,006h		;4dbd
un_byte_del_ruido:		; Un byte del ruido
	ld a,(hl)			;4dbf   ; lee el byte que toca
	ld (iy+004h),a		;4dc0
	inc hl			;4dc3   ; HL al byte siguiente, para la proxima
	inc iy		;4dc4   ; IY al byte siguiente
	dec d			;4dc6
	jr nz,un_byte_del_ruido		;4dc7   ; no: un byte del ruido
	xor a			;4dc9   ; A a cero, para lo que suma su envolvente
	ld (05006h),a		;4dca   ; guarda lo que suma su envolvente
	inc bc			;4dcd   ; BC, uno mas
	ld a,(04f63h)		;4dce   ; que voz es
	ld (05007h),a		;4dd1   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;4dd4   ; hasta dar con una nota
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;4dd7   ; guarda DE: se saca mas adelante, en otra parte
	cpl			;4dd8
	ld e,a			;4dd9
	ld d,009h		;4dda
	ld a,(04f63h)		;4ddc   ; que voz es
corre_los_bits_de_la_voz:		; Corre los bits de la voz
	dec a			;4ddf
	jp m,junta_la_mezcla		;4de0   ; salta: junta la mezcla
	scf			;4de3   ; acarreo: corre_los_bits_de_la_voz dice que no
	rl e		;4de4   ; E: a la izquierda, con el acarreo
	sla d		;4de6   ; D: x 2
	jr corre_los_bits_de_la_voz		;4de8   ; corre los bits de la voz
junta_la_mezcla:		; Junta la mezcla
	ld a,(04f6ch)		;4dea   ; la mezcla de los canales
	or d			;4ded   ; la mezcla de los canales, junto con D
	and e			;4dee   ; la mezcla de los canales, solo lo comun con E
	ld (04f6ch),a		;4def   ; guarda la mezcla de los canales
	pop de			;4df2   ; saca DE, que se guardo antes de llegar aqui
	ret			;4df3   ; fin de junta_la_mezcla
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(04f63h)		;4df4   ; que voz es
	inc bc			;4df7   ; BC, uno mas
	add a,a			;4df8   ; x 2: que voz es
	ld l,a			;4df9   ; que voz es + que voz es, a L
	ld h,000h		;4dfa
	ld a,(bc)			;4dfc
	inc bc			;4dfd   ; BC, uno mas
	ld de,05008h		;4dfe   ; donde vuelve cada frase
	add hl,de			;4e01   ; HL + donde vuelve cada frase
	ld (hl),c			;4e02   ; guarda C en donde vuelve cada frase
	inc hl			;4e03   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;4e04   ; guarda B en donde vuelve cada frase
	ld hl,05086h		;4e05   ; la lista, y las frases
	call palabra_de_una_tabla		;4e08   ; HL, y A el numero
	ld b,h			;4e0b
	ld c,l			;4e0c
	jp lee_la_partitura		;4e0d   ; hasta dar con una nota
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(04f63h)		;4e10   ; que voz es
	add a,a			;4e13   ; x 2: que voz es
	ld l,a			;4e14   ; que voz es + que voz es, a L
	ld h,000h		;4e15
	ld de,05008h		;4e17   ; donde vuelve cada frase
	add hl,de			;4e1a   ; HL + donde vuelve cada frase
	ld c,(hl)			;4e1b   ; C, byte bajo de la direccion leida
	inc hl			;4e1c   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;4e1d   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;4e1e   ; hasta dar con una nota
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;4e21   ; BC, uno mas
	call transporte_de_esta_voz		;4e22   ; HL, donde se guarda
	ld a,(bc)			;4e25
	inc bc			;4e26   ; BC, uno mas
	ld (hl),a			;4e27   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;4e28   ; hasta dar con una nota
transporte_de_esta_voz:		; HL, donde se guarda
	ld a,(04f63h)		;4e2b   ; que voz es
	ld l,a			;4e2e   ; que voz es, a L
	ld h,000h		;4e2f
	ld de,0500eh		;4e31   ; el transporte de cada voz
	add hl,de			;4e34   ; HL + el transporte de cada voz
	ret			;4e35   ; fin de transporte_de_esta_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;4e36
	and a			;4e39   ; mira si A es cero
	ret z			;4e3a   ; sale de multiplica si es cero
	push bc			;4e3b   ; guarda BC: el bucle lo gasta
	ld b,008h		;4e3c   ; 8 vueltas
un_bit_del_producto:		; Un bit del producto
	srl a		;4e3e   ; A: entre 2
	jr nc,dobla_de		;4e40   ; no: dobla de
	add hl,de			;4e42   ; HL + DE
dobla_de:		; Dobla de
	sla e		;4e43   ; E: x 2
	rl d		;4e45   ; D: a la izquierda, con el acarreo
	djnz un_bit_del_producto		;4e47   ; repite desde 0x4E3E, 8 vueltas
	pop bc			;4e49   ; BC otra vez, como en 0x4E3B
	ret			;4e4a   ; fin de dobla_de
divide:		; La cuenta del tempo
	push af			;4e4b   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;4e4c
	ld a,b			;4e4f
	ld b,010h		;4e50   ; 16 vueltas
un_bit_de_la_division:		; Un bit de la division
	rl c		;4e52   ; C: a la izquierda, con el acarreo
	rla			;4e54   ; A: a la izquierda, con el acarreo
	adc hl,hl		;4e55   ; HL + HL
	sbc hl,de		;4e57   ; HL - DE
	jr nc,no_cabe		;4e59   ; no: no cabe
	add hl,de			;4e5b   ; HL + DE
no_cabe:		; No cabe
	ccf			;4e5c   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz un_bit_de_la_division		;4e5d   ; repite desde 0x4E52, 16 vueltas
	rl c		;4e5f   ; C: a la izquierda, con el acarreo
	rla			;4e61   ; A: a la izquierda, con el acarreo
	ld b,a			;4e62
	pop af			;4e63   ; A y banderas otra vez, como en 0x4E4B
	ret			;4e64   ; fin de no_cabe
palabra_de_una_tabla:		; HL, y A el numero
	push af			;4e65   ; guarda A y banderas: hace falta para otra cosa (dos bytes por palabra)
	add a,a			;4e66   ; dos bytes por palabra
	add a,l			;4e67
	ld l,a			;4e68
	jr nc,lee_la_palabra		;4e69   ; no: lee la palabra
	inc h			;4e6b
lee_la_palabra:		; Lee la palabra
	ld a,(hl)			;4e6c   ; lee el byte que toca
	inc hl			;4e6d   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;4e6e
	ld l,a			;4e6f
	pop af			;4e70   ; A y banderas otra vez, como en 0x4E65
	ret			;4e71   ; fin de lee_la_palabra
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,04f65h		;4e72   ; la copia de los registros del PSG
	ld a,000h		;4e75
	ld d,00bh		;4e77
un_registro_del_psg:		; Un registro del psg
	push af			;4e79   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;4e7a
	out (0a0h),a		;4e7b   ; elige el registro del PSG
	ld a,c			;4e7d
	out (0a1h),a		;4e7e   ; su valor
	pop af			;4e80   ; A y banderas otra vez, como en 0x4E79
	inc a			;4e81
	inc hl			;4e82   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;4e83
	jr nz,un_registro_del_psg		;4e84   ; no: un registro del psg
	ret			;4e86   ; fin de un_registro_del_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x4e87..0x4f47  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; 4e87  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; 4e97  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; 4ea7  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; 4eb7  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; 4ec7  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; 4ed7  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; 4ee7  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; 4ef7  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; 4f07  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; 4f17  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; 4f27  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; 4f37  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x4f47..0x4f63  (28 bytes)
DATA_ordenes_de_la_musica:
	defb 0b1h,04ch,0cfh,04ch,031h,04dh,0bah,04ch,02dh,04dh,0ffh,04ch,054h,04dh,019h,04dh	; 4f47  .L.L1M.L-M.LTM.M
	defb 09dh,04dh,040h,04dh,0dah,04ch,0f4h,04dh,010h,04eh,021h,04eh	; 4f57  .M@M.L.M.N!N

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x4f63..0x5011  (174 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fa3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fe3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4ff3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5003  ..............

; ----------------------------------------------------------------------
; DATOS instrumentos: Siete de 15 bytes
;   0x5011..0x507a  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 5011  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h,003h,00ah	; 5021  ................
	defb 000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h	; 5031  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 5041  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 5051  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h,000h,0feh	; 5061  ................
	defb 001h,000h,000h,000h,002h,001h,000h,000h,000h	; 5071  .........

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos de seis
;   0x507a..0x5086  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,000h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 507a  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: La lista, y las frases
;   0x5086..0x5588  (1282 bytes)
DATA_frases_de_la_musica:
	defb 0aeh,050h,0e0h,050h,00bh,051h,012h,051h,02dh,051h,048h,051h,082h,051h,0cdh,051h	; 5086  .P.P.Q.Q-QHQ.Q.Q
	defb 0dch,051h,088h,052h,0d4h,052h,06fh,053h,0bfh,053h,0d6h,054h,0aeh,050h,0aeh,050h	; 5096  .Q.R.RoS.S.T.P.P
	defb 0aeh,050h,0aeh,050h,0aeh,050h,0aeh,050h,086h,003h,081h,001h,083h,01eh,018h,083h	; 50a6  .P.P.P.P........
	defb 00ah,018h,083h,01eh,017h,083h,00ah,017h,083h,01eh,015h,083h,00ah,015h,083h,01eh	; 50b6  ................
	defb 013h,083h,00ah,013h,083h,00ah,011h,011h,011h,011h,010h,010h,010h,010h,011h,011h	; 50c6  ................
	defb 011h,083h,014h,013h,083h,00ah,013h,013h,013h,08ch,086h,000h,081h,001h,083h,014h	; 50d6  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,086h,000h,081h,008h,00ch,081h,001h	; 50e6  ................
	defb 00ch,081h,008h,00ch,081h,001h,00ch,081h,008h,083h,00ah,00ch,083h,014h,084h,083h	; 50f6  ................
	defb 00ah,00ch,00ch,00ch,08ch,083h,050h,084h,084h,084h,084h,08ch,083h,00ah,086h,000h	; 5106  ......P.........
	defb 081h,001h,00ch,084h,086h,000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h	; 5116  ................
	defb 086h,000h,081h,008h,00ch,084h,08ch,083h,00ah,086h,000h,081h,001h,00ch,084h,086h	; 5126  ................
	defb 000h,081h,008h,00ch,084h,086h,000h,081h,001h,00ch,084h,086h,000h,081h,008h,00ch	; 5136  ................
	defb 00ch,08ch,086h,003h,081h,001h,083h,00ah,084h,083h,00ah,040h,03eh,083h,014h,040h	; 5146  ...........@>..@
	defb 083h,00ah,040h,03eh,083h,014h,040h,083h,00ah,040h,03eh,083h,014h,040h,083h,00ah	; 5156  ..@>..@..@>..@..
	defb 040h,03eh,040h,083h,014h,03ch,03ch,037h,037h,083h,00ah,035h,037h,039h,083h,014h	; 5166  @>@..<<77..579..
	defb 037h,083h,00ah,037h,083h,005h,037h,037h,083h,00ah,037h,08ch,083h,00ah,018h,083h	; 5176  7..7..77..7.....
	defb 005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h,024h,024h,083h,00ah,018h	; 5186  .$$....$...$$...
	defb 024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,013h,013h,083h	; 5196  $...$$...$......
	defb 00ah,015h,017h,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h,005h	; 51a6  ......$$....$...
	defb 024h,024h,083h,00ah,018h,024h,083h,005h,018h,024h,024h,024h,018h,024h,024h,018h	; 51b6  $$...$...$$$.$$.
	defb 083h,00ah,018h,013h,015h,017h,08ch,086h,004h,081h,001h,083h,096h,03ch,083h,005h	; 51c6  .............<..
	defb 037h,03ch,083h,0a0h,040h,08ch,083h,014h,084h,037h,035h,034h,083h,00ah,032h,083h	; 51d6  7<..@....754..2.
	defb 014h,034h,083h,046h,034h,083h,014h,034h,083h,00ah,032h,034h,032h,083h,06eh,030h	; 51e6  .4.F4..4..242.n0
	defb 083h,014h,040h,040h,041h,083h,00ah,043h,083h,014h,03ch,083h,03ch,03ch,083h,00ah	; 51f6  ..@@A..C..<.<<..
	defb 045h,045h,040h,045h,040h,03eh,083h,06eh,040h,083h,014h,041h,041h,083h,00ah,041h	; 5206  EE@E@>.n@..AA..A
	defb 041h,043h,083h,014h,03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h	; 5216  AC..>.(>..>..@@.
	defb 00ah,03eh,040h,03eh,083h,032h,03ch,083h,00ah,03bh,03ch,03bh,037h,083h,014h,035h	; 5226  .>@>.2<..;<;7..5
	defb 035h,083h,00ah,035h,033h,035h,083h,028h,037h,083h,00ah,037h,040h,03eh,03ch,083h	; 5236  5..535.(7..7@><.
	defb 050h,03ch,083h,06eh,03ah,083h,014h,041h,041h,083h,00ah,041h,041h,043h,083h,014h	; 5246  P<.n:..AA..AAC..
	defb 03eh,083h,028h,03eh,083h,00ah,03eh,083h,014h,040h,040h,083h,00ah,03eh,040h,03eh	; 5256  >.(>..>..@@..>@>
	defb 083h,032h,03ch,083h,00ah,045h,040h,03ch,040h,083h,014h,041h,041h,083h,00ah,045h	; 5266  .2<..E@<@..AA..E
	defb 047h,045h,083h,028h,043h,083h,00ah,043h,043h,045h,047h,083h,050h,03ch,083h,05ah	; 5276  GE.(C..CCEG.P<.Z
	defb 03ah,08ch,083h,00ah,018h,083h,005h,024h,024h,018h,018h,083h,00ah,024h,018h,083h	; 5286  :......$$....$..
	defb 005h,024h,024h,083h,00ah,018h,024h,018h,083h,005h,024h,024h,083h,00ah,018h,024h	; 5296  .$$...$...$$...$
	defb 018h,083h,005h,013h,013h,083h,00ah,015h,017h,015h,083h,005h,021h,021h,015h,015h	; 52a6  ............!!..
	defb 083h,00ah,021h,015h,083h,005h,021h,021h,083h,00ah,015h,021h,083h,005h,015h,015h	; 52b6  ..!...!!...!....
	defb 015h,021h,021h,015h,015h,083h,00fh,021h,083h,00ah,015h,021h,015h,08ch,083h,00ah	; 52c6  .!!....!...!....
	defb 011h,083h,005h,01dh,01dh,011h,011h,083h,00ah,01dh,011h,083h,005h,01dh,01dh,083h	; 52d6  ................
	defb 00ah,011h,01dh,013h,083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h	; 52e6  ................
	defb 01fh,01fh,083h,00ah,013h,01fh,010h,083h,005h,01ch,01ch,010h,01ch,083h,00ah,010h	; 52f6  ................
	defb 010h,083h,005h,01ch,01ch,083h,00ah,010h,01ch,015h,083h,005h,021h,021h,083h,00ah	; 5306  ............!!..
	defb 015h,021h,015h,083h,005h,021h,021h,013h,01fh,083h,00ah,013h,00eh,083h,005h,01ah	; 5316  .!...!!.........
	defb 01ah,00eh,00eh,083h,00ah,01ah,00eh,083h,005h,01ah,01ah,083h,00ah,00eh,01ah,013h	; 5326  ................
	defb 083h,005h,01fh,01fh,013h,013h,083h,00ah,01fh,013h,083h,005h,01fh,01fh,083h,00ah	; 5336  ................
	defb 013h,01fh,018h,083h,005h,024h,024h,018h,024h,083h,00ah,024h,018h,083h,005h,024h	; 5346  .....$$.$..$...$
	defb 024h,083h,00ah,018h,01ch,024h,083h,005h,018h,024h,083h,00ah,024h,018h,024h,083h	; 5356  $....$...$..$.$.
	defb 005h,018h,018h,024h,018h,083h,00ah,024h,08ch,083h,00ah,086h,000h,081h,001h,00ch	; 5366  ...$...$........
	defb 084h,081h,008h,00ch,084h,081h,001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch	; 5376  ................
	defb 084h,081h,008h,00ch,083h,005h,084h,00ch,083h,00ah,081h,001h,00ch,081h,008h,00ch	; 5386  ................
	defb 083h,005h,00ch,00ch,083h,00ah,00ch,081h,001h,00ch,084h,081h,008h,00ch,084h,081h	; 5396  ................
	defb 001h,00ch,084h,081h,008h,00ch,084h,081h,001h,00ch,081h,008h,00ch,00ch,084h,00ch	; 53a6  ................
	defb 083h,005h,00ch,00ch,00ch,00ch,00ch,00ch,08ch,083h,014h,011h,011h,011h,011h,013h	; 53b6  ................
	defb 013h,013h,083h,00ah,013h,083h,005h,013h,013h,083h,014h,011h,011h,011h,011h,013h	; 53c6  ................
	defb 013h,083h,00ah,013h,013h,015h,013h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah	; 53d6  ................
	defb 011h,083h,005h,01dh,01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h	; 53e6  ................
	defb 00ah,013h,083h,005h,01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h	; 53f6  ................
	defb 00ah,013h,01fh,083h,005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h	; 5406  ..........!.!.!.
	defb 083h,005h,021h,021h,083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h	; 5416  ..!!...!.!...!!.
	defb 021h,021h,021h,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 5426  !!!.............
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 5436  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 5446  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 5456  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 5466  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 5476  ................
	defb 005h,01fh,01fh,083h,00ah,011h,083h,005h,01dh,01dh,083h,00ah,011h,083h,005h,01dh	; 5486  ................
	defb 01dh,011h,01dh,083h,00ah,011h,01dh,083h,005h,01dh,01dh,083h,00ah,013h,083h,005h	; 5496  ................
	defb 01fh,01fh,083h,00ah,013h,083h,005h,01fh,01fh,013h,01fh,083h,00ah,013h,01fh,083h	; 54a6  ................
	defb 005h,01fh,01fh,083h,00ah,015h,021h,015h,021h,015h,021h,015h,083h,005h,021h,021h	; 54b6  ......!.!.!...!!
	defb 083h,00ah,015h,021h,015h,021h,015h,083h,005h,021h,021h,015h,021h,021h,021h,08ch	; 54c6  ...!.!...!!.!!!.
	defb 083h,014h,084h,035h,083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h	; 54d6  ...5..5..5..44..
	defb 032h,083h,046h,032h,083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h	; 54e6  2.F2..5..579.(7.
	defb 00ah,03bh,083h,014h,03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h	; 54f6  .;..<.(;..55..55
	defb 037h,083h,014h,03bh,083h,032h,037h,083h,00ah,03ch,03bh,039h,083h,005h,03bh,083h	; 5506  7..;.27..<;9..;.
	defb 00fh,03ch,083h,00ah,03bh,037h,083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,039h	; 5516  .<..;7..;..<..;9
	defb 083h,005h,03bh,083h,00fh,03ch,083h,00ah,03bh,037h,083h,01eh,034h,083h,014h,035h	; 5526  ..;..<..;7..4..5
	defb 083h,00ah,035h,083h,014h,035h,083h,00ah,034h,034h,083h,014h,032h,083h,046h,032h	; 5536  ..5..5..44..2.F2
	defb 083h,014h,035h,083h,00ah,035h,037h,039h,083h,028h,037h,083h,00ah,03bh,083h,014h	; 5546  ..5..579.(7..;..
	defb 03ch,083h,028h,03bh,083h,014h,035h,035h,083h,00ah,035h,035h,039h,03bh,03ch,083h	; 5556  <.(;..55..559;<.
	defb 032h,03eh,083h,00ah,045h,040h,03eh,083h,005h,040h,083h,00fh,045h,083h,00ah,040h	; 5566  2>..E@>..@..E..@
	defb 03eh,083h,005h,03ch,083h,00fh,045h,083h,00ah,040h,03eh,083h,005h,040h,083h,02dh	; 5576  >..<..E..@>..@.-
	defb 045h,08ch	; 5586

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_1: Partitura de la voz 1
;   0x5588..0x55ab  (35 bytes)
DATA_partitura_de_la_voz_1:
	defb 085h,064h,080h,006h,08dh,00ch,08bh,000h,08bh,000h,08bh,006h,08bh,009h,08bh,009h	; 5588  .d..............
	defb 08bh,00ah,08bh,00ah,08bh,002h,08bh,009h,08bh,009h,08bh,00ah,08bh,00ah,08bh,00ch	; 5598  ................
	defb 08bh,002h,082h	; 55a8

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_2: Partitura de la voz 2
;   0x55ab..0x5642  (151 bytes)
DATA_partitura_de_la_voz_2:
	defb 085h,064h,080h,00eh,08dh,000h,08bh,001h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 55ab  .d..............
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 55bb  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 55cb  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h	; 55db  ................
	defb 08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,00bh,08bh,003h,08bh,003h,08bh,003h	; 55eb  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; 55fb  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h	; 560b  ................
	defb 08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,001h,08bh,003h,08bh,003h	; 561b  ................
	defb 08bh,003h,08bh,004h,08bh,003h,08bh,003h,08bh,003h,08bh,004h,08bh,003h,08bh,003h	; 562b  ................
	defb 08bh,003h,08bh,004h,08bh,00bh,082h	; 563b

; ----------------------------------------------------------------------
; DATOS partitura_de_la_voz_3: Partitura de la voz 3
;   0x5642..0x5659  (23 bytes)
DATA_partitura_de_la_voz_3:
	defb 085h,064h,080h,009h,08dh,000h,08bh,002h,08bh,005h,08bh,007h,08bh,008h,08bh,002h	; 5642  .d..............
	defb 08bh,008h,08bh,00dh,08bh,002h,082h	; 5652

; ======================================================================
; CODIGO 0x5659..0x56a9  (80 bytes)
; ======================================================================


prepara_la_interrupcion:		; Prepara la interrupcion
	di			;5659   ; sin interrupciones mientras: la rutina: toca la musica
	ld a,0c3h		;565a
	ld hl,interrupcion		;565c   ; la rutina: toca la musica
	ld (00038h),a		;565f
	ld (00039h),hl		;5662
	im 1		;5665
	call calla_si_toca		;5667   ; calla si toca
	ei			;566a   ; vuelven las interrupciones, y con ellas la musica
	ret			;566b   ; fin de prepara_la_interrupcion
interrupcion:		; Toca la musica
	push af			;566c   ; guarda A y banderas mientras llama a color_del_borde y segundo_punto_de_entrada
	in a,(099h)		;566d   ; al VDP
	and a			;566f   ; es cero? (al VDP)
	jp p,acaba_la_interrupcion		;5670   ; salta: acaba la interrupcion
	push hl			;5673   ; guarda HL mientras llama a color_del_borde y segundo_punto_de_entrada
	push de			;5674   ; guarda DE mientras llama a color_del_borde y segundo_punto_de_entrada
	push bc			;5675   ; guarda BC mientras llama a color_del_borde y segundo_punto_de_entrada
	exx			;5676   ; cambia al otro juego de registros
	ex af,af'			;5677   ; guarda A en el otro juego
	push af			;5678   ; guarda A y banderas mientras llama a color_del_borde y segundo_punto_de_entrada
	push hl			;5679   ; guarda HL mientras llama a color_del_borde y segundo_punto_de_entrada
	push de			;567a   ; guarda DE mientras llama a color_del_borde y segundo_punto_de_entrada
	push bc			;567b   ; guarda BC mientras llama a color_del_borde y segundo_punto_de_entrada
	push ix		;567c   ; guarda IX mientras llama a color_del_borde y segundo_punto_de_entrada
	push iy		;567e   ; guarda IY mientras llama a color_del_borde y segundo_punto_de_entrada
	ld a,(056aah)		;5680
	call color_del_borde		;5683   ; color del borde
	xor a			;5686   ; A a cero, y sin acarreo
	ld (056aah),a		;5687
	call segundo_punto_de_entrada		;568a   ; nadie lo llama
	pop iy		;568d   ; IY otra vez, como en 0x567E
	pop ix		;568f   ; IX otra vez, como en 0x567C
	pop bc			;5691   ; BC otra vez, como en 0x567B
	pop de			;5692   ; DE otra vez, como en 0x567A
	pop hl			;5693   ; HL otra vez, como en 0x5679
	pop af			;5694   ; A y banderas otra vez, como en 0x5678
	ex af,af'			;5695   ; recupera el A guardado
	exx			;5696   ; vuelve a los de antes: al VDP
	pop bc			;5697   ; BC otra vez: al VDP
	pop de			;5698   ; DE otra vez: al VDP
	pop hl			;5699   ; HL otra vez: al VDP
	in a,(099h)		;569a   ; al VDP
	ld a,(056a9h)		;569c   ; registro 1 y un resto
	out (099h),a		;569f   ; al VDP
	ld a,081h		;56a1
	out (099h),a		;56a3   ; al VDP
acaba_la_interrupcion:		; Acaba la interrupcion
	pop af			;56a5   ; A y banderas otra vez: al VDP
	ei			;56a6   ; vuelven las interrupciones, y con ellas la musica
	reti		;56a7

; ----------------------------------------------------------------------
; DATOS registro_1_y_un_resto: Registro 1 y un resto
;   0x56a9..0x56ae  (5 bytes)
DATA_registro_1_y_un_resto:
	defb 0e2h,000h,0cdh,0b5h,021h	; 56a9

; ======================================================================
; CODIGO 0x56ae..0x56cd  (31 bytes)
; ======================================================================


color_del_borde:		; Color del borde
	out (099h),a		;56ae   ; al VDP
	ld a,087h		;56b0
	out (099h),a		;56b2   ; al VDP
	ret			;56b4   ; fin de color_del_borde
musica_si_toca:		; Musica si toca
	ld a,(0100eh)		;56b5   ; si hay musica
	and a			;56b8   ; es cero? (si hay musica)
	ret z			;56b9   ; sale de musica_si_toca si es cero: si hay musica
	jp arranca_la_musica		;56ba   ; arranca la musica
segundo_punto_de_entrada:		; Nadie lo llama
	ld a,(0100eh)		;56bd   ; si hay musica
	and a			;56c0   ; es cero? (si hay musica)
	ret z			;56c1   ; sale de segundo_punto_de_entrada si es cero: si hay musica
	jp toca_la_musica		;56c2   ; las tres voces, la envolvente del ruido y al PSG
calla_si_toca:		; Calla si toca
	ld a,(0100eh)		;56c5   ; si hay musica
	and a			;56c8   ; es cero? (si hay musica)
	ret z			;56c9   ; sale de calla_si_toca si es cero: si hay musica
	jp calla_las_voces		;56ca   ; calla las voces

; ----------------------------------------------------------------------
; DATOS resto_56CD: Resto 56CD
;   0x56cd..0x56e0  (19 bytes)
DATA_resto_56CD:
	defb 0c1h,0fbh,0c9h,068h,000h,000h,016h,060h,000h,000h,004h,068h,003h,0d0h,012h,060h	; 56cd  ...h...`...h...`
	defb 005h,0a8h,004h	; 56dd
