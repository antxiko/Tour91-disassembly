; ==========================================================================
; TOUR 91 - MSX (Topo Soft) - el que lee las etapas y las lanza
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l02ffh:	equ 0x002ff

; ======================================================================
; CODIGO 0x0200..0x020e  (14 bytes)
; ======================================================================


prepara_y_sigue:		; Registros del VDP y pantalla limpia
	di			;0200   ; sin interrupciones mientras: los ocho del VDP
	call pon_los_registros		;0201   ; los ocho del VDP
	call limpia_la_pantalla		;0204   ; casillas, colores y puntos
	xor a			;0207   ; A a cero, para color del borde
	call color_del_borde		;0208   ; color del borde
	jp lee_la_pantalla_de_carga		;020b   ; Y se queda en la vuelta de las etapas

; ----------------------------------------------------------------------
; DATOS registros_del_vdp: Del 0 al 7
;   0x020e..0x0216  (8 bytes)
DATA_registros_del_vdp:
	defb 002h,0e2h,006h,0ffh,003h,036h,007h,001h	; 020e  .....6..

; ======================================================================
; CODIGO 0x0216..0x028d  (119 bytes)
; ======================================================================


limpia_la_pantalla:		; Casillas, colores y puntos
	call apaga_la_pantalla		;0216   ; apaga la pantalla
	ld hl,02000h		;0219
	ld bc,01800h		;021c
	ld a,0f1h		;021f
	ld (002bch),a		;0221
	call llena_la_vram		;0224   ; BC bytes con el valor de A, desde HL
	ld h,l			;0227
	ld (002beh),hl		;0228
	ld b,018h		;022b
	call llena_la_vram		;022d   ; BC bytes con el valor de A, desde HL
	ld hl,01b00h		;0230
	ld bc,00080h		;0233
	xor a			;0236   ; A a cero, para BC bytes con el valor de A, desde HL
	call llena_la_vram		;0237   ; BC bytes con el valor de A, desde HL
	ld hl,01800h		;023a
	ld bc,00300h		;023d
	xor a			;0240   ; A a cero, para las casillas, en orden
	call numeros_seguidos		;0241   ; las casillas, en orden
enciende_la_pantalla:		; Enciende la pantalla
	ld hl,0020fh		;0244
	set 6,(hl)		;0247
registro_1:		; Registro 1
	ld b,(hl)			;0249
	ld c,001h		;024a
escribe_un_registro:		; A, el valor; C, cual
	ld a,b			;024c
	nop			;024d
	nop			;024e
	nop			;024f
	out (099h),a		;0250   ; al VDP
	ld a,c			;0252
	or 080h		;0253
	nop			;0255
	nop			;0256
	nop			;0257
	out (099h),a		;0258   ; al VDP
	ret			;025a   ; fin de escribe_un_registro
apaga_la_pantalla:		; Apaga la pantalla
	ld hl,0020fh		;025b
	res 6,(hl)		;025e
	jr registro_1		;0260   ; registro 1
pon_los_registros:		; Los ocho del VDP
	ld hl,00215h		;0262
	ld c,007h		;0265
un_registro:		; Un registro
	ld b,(hl)			;0267
	call escribe_un_registro		;0268   ; A, el valor
	dec hl			;026b
	dec c			;026c
	jp p,un_registro		;026d   ; salta: un registro
	ret			;0270   ; fin de un_registro
numeros_seguidos:		; Las casillas, en orden
	ld e,a			;0271
	ld a,l			;0272
	nop			;0273
	nop			;0274
	nop			;0275
	out (099h),a		;0276   ; al VDP
	ld a,h			;0278
	or 040h		;0279
	nop			;027b
	nop			;027c
	nop			;027d
	out (099h),a		;027e   ; al VDP
un_numero:		; Un numero
	ld a,e			;0280
	nop			;0281
	nop			;0282
	nop			;0283
	out (098h),a		;0284   ; a la VRAM
	inc e			;0286
	dec bc			;0287   ; BC, una vuelta menos
	ld a,b			;0288   ; queda algo en BC?
	or c			;0289   ; cero si los dos bytes de BC lo son
	jr nz,un_numero		;028a   ; no: un numero
	ret			;028c   ; fin de un_numero

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_028D: Trozo sin usar 028D
;   0x028d..0x0296  (9 bytes)
DATA_trozo_sin_usar_028D:
	defb 036h,000h,0e5h,0d1h,013h,00bh,0edh,0b0h,0c9h	; 028d  6........

; ======================================================================
; CODIGO 0x0296..0x02bb  (37 bytes)
; ======================================================================


color_del_borde:		; Color del borde
	ld (00215h),a		;0296
	ld b,a			;0299
	ld c,007h		;029a
	jr $-80		;029c   ; A, el valor
llena_la_vram:		; BC bytes con el valor de A, desde HL
	ld e,a			;029e
	ld a,l			;029f
	di			;02a0   ; sin interrupciones mientras: al VDP
	nop			;02a1
	nop			;02a2
	nop			;02a3
	out (099h),a		;02a4   ; al VDP
	ld a,h			;02a6
	or 040h		;02a7
	nop			;02a9
	nop			;02aa
	nop			;02ab
	out (099h),a		;02ac   ; al VDP
	ei			;02ae   ; vuelven las interrupciones, y con ellas la musica
un_byte_igual:		; Un byte igual
	ld a,e			;02af
	nop			;02b0
	nop			;02b1
	nop			;02b2
	out (098h),a		;02b3   ; a la VRAM
	dec bc			;02b5   ; BC, una vuelta menos
	ld a,b			;02b6   ; queda algo en BC?
	or c			;02b7   ; cero si los dos bytes de BC lo son
	jr nz,un_byte_igual		;02b8   ; no: un byte igual
	ret			;02ba   ; fin de un_byte_igual

; ----------------------------------------------------------------------
; DATOS color_y_final: Color y final
;   0x02bb..0x02c0  (5 bytes)
DATA_color_y_final:
	defb 007h,007h,000h,000h,000h	; 02bb

; ======================================================================
; CODIGO 0x02c0..0x03b5  (245 bytes)
; ======================================================================


sube_la_pantalla_de_carga:		; Puntos por tercios, como en el Spectrum, y colores
	ld hl,04000h		;02c0
	ld de,00000h		;02c3
	call sube_un_tercio		;02c6   ; sube un tercio
	ld hl,04800h		;02c9
	ld de,00800h		;02cc
	call sube_un_tercio		;02cf   ; sube un tercio
	ld hl,05000h		;02d2
	ld de,01000h		;02d5
	call sube_un_tercio		;02d8   ; sube un tercio
	ld hl,05800h		;02db
	ld de,00000h		;02de
	call sube_los_colores		;02e1   ; del Spectrum al MSX, con una tabla
	ret			;02e4   ; fin de sube_la_pantalla_de_carga
sube_un_tercio:		; Sube un tercio
	ld a,e			;02e5
	nop			;02e6
	nop			;02e7
	nop			;02e8
	out (099h),a		;02e9   ; al VDP
	ld a,d			;02eb
	or 040h		;02ec
	nop			;02ee
	nop			;02ef
	nop			;02f0
	out (099h),a		;02f1   ; al VDP
	ld b,000h		;02f3   ; 0 vueltas
	ld de,006ffh		;02f5
sube_una_casilla:		; Sube una casilla
	push bc			;02f8   ; guarda BC: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;02f9   ; lee el byte que toca
	nop			;02fa
	nop			;02fb
	nop			;02fc
	out (098h),a		;02fd   ; a la VRAM
L_02FF:
	inc h			;02ff
	ld a,(hl)			;0300   ; lee el byte que toca
	nop			;0301
	nop			;0302
	nop			;0303
	out (098h),a		;0304   ; a la VRAM
	inc h			;0306
	ld a,(hl)			;0307   ; lee el byte que toca
	nop			;0308
	nop			;0309
	nop			;030a
	out (098h),a		;030b   ; a la VRAM
	inc h			;030d
	ld a,(hl)			;030e   ; lee el byte que toca
	nop			;030f
	nop			;0310
	nop			;0311
	out (098h),a		;0312   ; a la VRAM
	inc h			;0314
	ld a,(hl)			;0315   ; lee el byte que toca
	nop			;0316
	nop			;0317
	nop			;0318
	out (098h),a		;0319   ; a la VRAM
	inc h			;031b
	ld a,(hl)			;031c   ; lee el byte que toca
	nop			;031d
	nop			;031e
	nop			;031f
	out (098h),a		;0320   ; a la VRAM
	inc h			;0322
	ld a,(hl)			;0323   ; lee el byte que toca
	nop			;0324
	nop			;0325
	nop			;0326
	out (098h),a		;0327   ; a la VRAM
	inc h			;0329
	ld a,(hl)			;032a   ; lee el byte que toca
	nop			;032b
	nop			;032c
	nop			;032d
	out (098h),a		;032e   ; a la VRAM
	and a			;0330   ; quita el acarreo antes de restar
	sbc hl,de		;0331
	pop bc			;0333   ; BC otra vez, como en 0x02F8
	djnz sube_una_casilla		;0334   ; repite desde 0x02F8, 256 vueltas
	ret			;0336   ; fin de sube_una_casilla
sube_los_colores:		; Del Spectrum al MSX, con una tabla
	ld a,e			;0337
	nop			;0338
	nop			;0339
	nop			;033a
	out (099h),a		;033b   ; al VDP
	ld a,d			;033d
	or 020h		;033e
	nop			;0340
	nop			;0341
	nop			;0342
	out (099h),a		;0343   ; al VDP
	ld a,(hl)			;0345   ; lee el byte que toca
	res 6,a		;0346
	ld ix,00427h		;0348   ; el byte de color del MSX
	ld (00351h),a		;034c   ; lo escribe dentro de la instruccion de 0x034F
	ld a,(ix+000h)		;034f
	nop			;0352
	nop			;0353
	nop			;0354
	out (098h),a		;0355   ; a la VRAM
	nop			;0357
	nop			;0358
	nop			;0359
	out (098h),a		;035a   ; a la VRAM
	nop			;035c
	nop			;035d
	nop			;035e
	out (098h),a		;035f   ; a la VRAM
	nop			;0361
	nop			;0362
	nop			;0363
	out (098h),a		;0364   ; a la VRAM
	nop			;0366
	nop			;0367
	nop			;0368
	out (098h),a		;0369   ; a la VRAM
	nop			;036b
	nop			;036c
	nop			;036d
	out (098h),a		;036e   ; a la VRAM
	nop			;0370
	nop			;0371
	nop			;0372
	out (098h),a		;0373   ; a la VRAM
	inc hl			;0375   ; HL al byte siguiente, que es el que toca
	ld bc,l02ffh		;0376
siguiente_color:		; Siguiente color
	ld a,(hl)			;0379   ; lee el byte que toca
	res 6,a		;037a
	ld ix,00427h		;037c   ; el byte de color del MSX
	ld (00385h),a		;0380   ; lo escribe dentro de la instruccion de 0x0383
	ld a,(ix+000h)		;0383
	nop			;0386
	nop			;0387
	nop			;0388
	out (098h),a		;0389   ; a la VRAM
	nop			;038b
	nop			;038c
	nop			;038d
	out (098h),a		;038e   ; a la VRAM
	nop			;0390
	nop			;0391
	nop			;0392
	out (098h),a		;0393   ; a la VRAM
	nop			;0395
	nop			;0396
	nop			;0397
	out (098h),a		;0398   ; a la VRAM
	nop			;039a
	nop			;039b
	nop			;039c
	out (098h),a		;039d   ; a la VRAM
	nop			;039f
	nop			;03a0
	nop			;03a1
	out (098h),a		;03a2   ; a la VRAM
	nop			;03a4
	nop			;03a5
	nop			;03a6
	out (098h),a		;03a7   ; a la VRAM
	nop			;03a9
	nop			;03aa
	nop			;03ab
	out (098h),a		;03ac   ; a la VRAM
	inc hl			;03ae   ; HL al byte siguiente, para la proxima
	dec bc			;03af   ; BC, una vuelta menos
	ld a,b			;03b0   ; queda algo en BC?
	or c			;03b1   ; cero si los dos bytes de BC lo son
	jr nz,siguiente_color		;03b2   ; no: siguiente color
	ret			;03b4   ; fin de siguiente_color

; ----------------------------------------------------------------------
; DATOS trozo_sin_usar_03B5: Trozo sin usar 03B5
;   0x03b5..0x0427  (114 bytes)
DATA_trozo_sin_usar_03B5:
	defb 0f3h,006h,004h,0c5h,0e5h,0d5h,03eh,005h,032h,026h,004h,07bh,0d6h,001h,030h,008h	; 03b5  ......>.2&.{..0.
	defb 03eh,004h,032h,026h,004h,03eh,007h,023h,000h,000h,000h,0d3h,099h,07ah,0f6h,020h	; 03c5  >.2&.>.#.....z. 
	defb 000h,000h,000h,0d3h,099h,03ah,026h,004h,047h,07eh,0cbh,0b7h,0ddh,021h,027h,004h	; 03d5  .....:&.G~...!'.
	defb 032h,0eah,003h,0ddh,07eh,000h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h	; 03e5  2...~...........
	defb 000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h	; 03f5  ................
	defb 000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,023h,010h	; 0405  ..............#.
	defb 0c8h,0e1h,001h,000h,001h,009h,0ebh,0e1h,001h,020h,000h,009h,0c1h,010h,094h,0fbh	; 0415  ......... ......
	defb 0c9h,005h	; 0425

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El byte de color del MSX
;   0x0427..0x04a7  (128 bytes)
DATA_colores_del_spectrum:
	defb 011h,041h,081h,0d1h,021h,071h,0a1h,0e1h,014h,044h,084h,0d4h,024h,074h,0a4h,0e4h	; 0427  .A..!q...D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0a8h,0e8h,01dh,04dh,08dh,0ddh,02dh,07dh,0adh,0edh	; 0437  .H..(x...M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0a2h,0e2h,017h,047h,087h,0d7h,027h,077h,0a7h,0e7h	; 0447  .B.."r...G..'w..
	defb 01ah,04ah,08ah,0dah,02ah,07ah,0aah,0eah,01eh,04eh,08eh,0deh,02eh,07eh,0aeh,0eeh	; 0457  .J..*z...N...~..
	defb 011h,051h,091h,0d1h,031h,071h,0b1h,0f1h,015h,055h,095h,0d5h,035h,075h,0b5h,0f5h	; 0467  .Q..1q...U..5u..
	defb 019h,059h,099h,0d9h,039h,079h,0b9h,0f9h,01dh,05dh,09dh,0ddh,03dh,07dh,0bdh,0fdh	; 0477  .Y..9y...]..=}..
	defb 013h,053h,093h,0d3h,033h,073h,0b3h,0f3h,017h,057h,097h,0d7h,037h,077h,0b7h,0f7h	; 0487  .S..3s...W..7w..
	defb 01bh,05bh,09bh,0dbh,03bh,07bh,0bbh,0fbh,01fh,05fh,09fh,0dfh,03fh,07fh,0bfh,0ffh	; 0497  .[..;{..._..?...

; ======================================================================
; CODIGO 0x04a7..0x0520  (121 bytes)
; ======================================================================


lee_la_pantalla_de_carga:		; Y se queda en la vuelta de las etapas
	ld a,005h		;04a7
	call busca_una_parte		;04a9   ; A, su numero
	call sube_la_pantalla_de_carga		;04ac   ; puntos por tercios, como en el Spectrum, y colores
	xor a			;04af   ; A a cero, para si hay letreros
	ld (00520h),a		;04b0   ; si hay letreros
menu_y_a_correr:		; Lee el menu; luego, la etapa elegida o las cuatro seguidas
	ld a,000h		;04b3
	call lee_una_etapa_y_la_corre		;04b5   ; A, cual
	ld a,(01001h)		;04b8
	and a			;04bb   ; mira si A es cero
	jr z,el_tour_entero		;04bc   ; si: las cuatro, en orden
	ld a,001h		;04be
	ld (00520h),a		;04c0   ; si hay letreros
	ld a,(01001h)		;04c3
	call lee_una_etapa_y_la_corre		;04c6   ; A, cual
	jr menu_y_a_correr		;04c9   ; lee el menu
el_tour_entero:		; Las cuatro, en orden
	ld a,001h		;04cb
	ld (00520h),a		;04cd   ; si hay letreros
	ld a,001h		;04d0
	call lee_una_etapa_y_la_corre		;04d2   ; A, cual
	ld a,002h		;04d5
	call lee_una_etapa_y_la_corre		;04d7   ; A, cual
	ld a,003h		;04da
	call lee_una_etapa_y_la_corre		;04dc   ; A, cual
	ld a,004h		;04df
	call lee_una_etapa_y_la_corre		;04e1   ; A, cual
	jp menu_y_a_correr		;04e4   ; lee el menu
lee_una_etapa_y_la_corre:		; A, cual. Pone el letrero de que cara y que etapa se cargan
	ld (006c8h),a		;04e7
	ld a,(00520h)		;04ea   ; si hay letreros
	and a			;04ed   ; es cero? (si hay letreros)
	jr z,busca_en_la_cinta_y_entra		;04ee   ; si: busca en la cinta y entra
	xor a			;04f0   ; A a cero, para limpia antes de leer
	call limpia_antes_de_leer		;04f1   ; limpia antes de leer
	ld a,(006c8h)		;04f4
	push af			;04f7   ; guarda A y banderas mientras llama a un_letrero_de_carga
	ld hl,00521h		;04f8   ; letreros de carga
	call un_letrero_de_carga		;04fb   ; A, cual
	pop af			;04fe   ; A y banderas otra vez: A, cual
	ld hl,00523h		;04ff
	call un_letrero_de_carga		;0502   ; A, cual
busca_en_la_cinta_y_entra:		; Busca en la cinta y entra
	ld a,(006c8h)		;0505
	call busca_una_parte		;0508   ; A, su numero
	call 01200h		;050b
	di			;050e   ; sin interrupciones: va a usar la pila o el VDP
	ret			;050f   ; fin de busca_en_la_cinta_y_entra
un_letrero_de_carga:		; A, cual; usa la rutina de textos de lo que haya en la memoria
	add a,a			;0510   ; dos direcciones por letrero: que cara y que etapa
	add a,a			;0511   ; dos direcciones por letrero: que cara y que etapa
	ld c,a			;0512
	ld b,000h		;0513
	add hl,bc			;0515
	ld e,(hl)			;0516   ; E, byte bajo de la direccion leida
	inc hl			;0517   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;0518   ; D, byte alto de la direccion leida
	push de			;0519   ; DE pasa a IX
	pop ix		;051a   ; y ya esta en IX
	call 01203h		;051c
	ret			;051f   ; fin de un_letrero_de_carga

; ----------------------------------------------------------------------
; DATOS si_hay_letreros: Si hay letreros
;   0x0520..0x0521  (1 bytes)
DATA_si_hay_letreros:
	defb 000h	; 0520

; ----------------------------------------------------------------------
; DATOS letreros_de_carga: Letreros de carga
;   0x0521..0x05b8  (151 bytes)
DATA_letreros_de_carga:
	defb 039h,005h,061h,005h,039h,005h,069h,005h,039h,005h,07eh,005h,04dh,005h,091h,005h	; 0521  9.a.9.i.9.~.M...
	defb 04dh,005h,0a4h,005h,039h,005h,0b3h,005h,009h,007h,042h,043h,041h,052h,047h,041h	; 0531  M...9.....BCARGA
	defb 04eh,044h,04fh,020h,043h,041h,052h,041h,020h,041h,0bah,0ffh,009h,007h,042h,043h	; 0541  NDO CARA A....BC
	defb 041h,052h,047h,041h,04eh,044h,04fh,020h,043h,041h,052h,041h,020h,042h,0bah,0ffh	; 0551  ARGANDO CARA B..
	defb 00eh,009h,047h,04dh,045h,04eh,0d5h,0ffh,008h,009h,047h,045h,054h,041h,050h,041h	; 0561  ..GMEN....GETAPA
	defb 020h,043h,04fh,04eh,054h,052h,041h,052h,045h,04ch,04fh,0cah,0ffh,009h,009h,047h	; 0571   CONTRARELO....G
	defb 045h,054h,041h,050h,041h,020h,044h,045h,020h,04ch,04ch,041h,04eh,04fh,0d3h,0ffh	; 0581  ETAPA DE LLANO..
	defb 009h,009h,047h,045h,054h,041h,050h,041h,020h,044h,045h,020h,053h,055h,042h,049h	; 0591  ..GETAPA DE SUBI
	defb 044h,0c1h,0ffh,00bh,009h,047h,045h,054h,041h,050h,041h,020h,046h,049h,04eh,041h	; 05a1  D....GETAPA FINA
	defb 0cch,0ffh,000h,000h,000h,0a0h,0ffh	; 05b1

; ======================================================================
; CODIGO 0x05b8..0x06c4  (268 bytes)
; ======================================================================


busca_una_parte:		; A, su numero
	ld (006c8h),a		;05b8
mira_el_bloque_del_numero:		; Un bloque de un byte: si no es el que toca, sigue con la cinta
	ld ix,08000h		;05bb
	ld de,00001h		;05bf
	call lee_un_bloque_con_borde		;05c2   ; blanco mientras lee, negro al acabar
	ld a,(006c8h)		;05c5
	ld c,a			;05c8
	ld a,(08000h)		;05c9
	cp c			;05cc
	jr nz,mira_el_bloque_del_numero		;05cd   ; no: un bloque de un byte
	ld a,(006c8h)		;05cf
	cp 005h		;05d2
	jp z,lee_la_pantalla		;05d4   ; si: lee la pantalla
	cp 004h		;05d7
	jp z,lee_la_etapa_4		;05d9   ; si: lee la etapa 4
	cp 003h		;05dc
	jp z,lee_la_etapa_3		;05de   ; si: lee la etapa 3
	cp 002h		;05e1
	jp z,lee_la_etapa_2		;05e3   ; si: lee la etapa 2
	cp 001h		;05e6
	jp z,lee_la_etapa_1		;05e8   ; si: tres bloques
	ld de,03000h		;05eb
	ld bc,01000h		;05ee
	call lee_un_trozo		;05f1   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;05f4   ; no: un bloque de un byte
	ld de,016e0h		;05f7
	ld bc,04000h		;05fa
	call lee_un_trozo		;05fd   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;0600   ; no: un bloque de un byte
	ret			;0603   ; fin de mira_el_bloque_del_numero
lee_la_etapa_1:		; Tres bloques; si falla uno, vuelve a buscar
	ld de,02e00h		;0604
	ld bc,01200h		;0607
	call lee_un_trozo		;060a   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;060d   ; no: un bloque de un byte
	ld de,04000h		;0610
	ld bc,04000h		;0613
	call lee_un_trozo		;0616   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;0619   ; no: un bloque de un byte
	ld bc,08000h		;061c
	ld de,025a0h		;061f
	call lee_un_trozo		;0622   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;0625   ; no: un bloque de un byte
	ret			;0628   ; fin de lee_la_etapa_1
lee_la_etapa_2:		; Lee la etapa 2
	ld de,02e00h		;0629
	ld bc,01200h		;062c
	call lee_un_trozo		;062f   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;0632   ; no: un bloque de un byte
	ld de,04000h		;0635
	ld bc,04000h		;0638
	call lee_un_trozo		;063b   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;063e   ; no: un bloque de un byte
	ld bc,08000h		;0641
	ld de,01d20h		;0644
	call lee_un_trozo		;0647   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;064a   ; no: un bloque de un byte
	ret			;064d   ; fin de lee_la_etapa_2
lee_la_etapa_3:		; Lee la etapa 3
	ld de,02e00h		;064e
	ld bc,01200h		;0651
	call lee_un_trozo		;0654   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;0657   ; no: un bloque de un byte
	ld de,04000h		;065a
	ld bc,04000h		;065d
	call lee_un_trozo		;0660   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;0663   ; no: un bloque de un byte
	ld bc,08000h		;0666
	ld de,01d90h		;0669
	call lee_un_trozo		;066c   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;066f   ; no: un bloque de un byte
	ret			;0672   ; fin de lee_la_etapa_3
lee_la_etapa_4:		; Lee la etapa 4
	ld de,02e00h		;0673
	ld bc,01200h		;0676
	call lee_un_trozo		;0679   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;067c   ; no: un bloque de un byte
	ld de,04000h		;067f
	ld bc,04000h		;0682
	call lee_un_trozo		;0685   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;0688   ; no: un bloque de un byte
	ld bc,08000h		;068b
	ld de,023d0h		;068e
	call lee_un_trozo		;0691   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;0694   ; no: un bloque de un byte
	ret			;0697   ; fin de lee_la_etapa_4
lee_la_pantalla:		; Lee la pantalla
	ld de,01b00h		;0698
	ld bc,04000h		;069b
	call lee_un_trozo		;069e   ; A 0x8000, y de ahi a su sitio
	jp nc,mira_el_bloque_del_numero		;06a1   ; no: un bloque de un byte
	ret			;06a4   ; fin de lee_la_pantalla
lee_un_trozo:		; A 0x8000, y de ahi a su sitio
	ld (006c4h),de		;06a5   ; cuentas de la lectura
	ld (006c6h),bc		;06a9
	ld ix,08000h		;06ad
	call lee_un_bloque_con_borde		;06b1   ; blanco mientras lee, negro al acabar
	jr nc,trozo_leido		;06b4   ; no: trozo leido
	ld hl,08000h		;06b6
	ld de,(006c6h)		;06b9
	ld bc,(006c4h)		;06bd   ; cuentas de la lectura
	ldir		;06c1   ; copia BC bytes de HL a DE
trozo_leido:		; Trozo leido
	ret			;06c3   ; con acarreo, bien leido

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_lectura: Cuentas de la lectura
;   0x06c4..0x06c9  (5 bytes)
DATA_cuentas_de_la_lectura:
	defb 000h,000h,000h,000h,000h	; 06c4

; ======================================================================
; CODIGO 0x06c9..0x07bd  (244 bytes)
; ======================================================================


limpia_antes_de_leer:		; Limpia antes de leer
	call apaga_la_pantalla		;06c9   ; apaga la pantalla
	ld hl,02000h		;06cc
	ld bc,01800h		;06cf
	ld a,0f1h		;06d2
	ld (002bch),a		;06d4
	call llena_la_vram		;06d7   ; BC bytes con el valor de A, desde HL
	ld h,l			;06da
	ld (002beh),hl		;06db
	ld b,018h		;06de   ; 24 vueltas
	call llena_la_vram		;06e0   ; BC bytes con el valor de A, desde HL
	ld hl,01b00h		;06e3
	ld bc,00080h		;06e6
	xor a			;06e9   ; A a cero, para BC bytes con el valor de A, desde HL
	call llena_la_vram		;06ea   ; BC bytes con el valor de A, desde HL
	call enciende_la_pantalla		;06ed   ; enciende la pantalla
	ret			;06f0   ; fin de limpia_antes_de_leer
lee_un_bloque_con_borde:		; Blanco mientras lee, negro al acabar
	ld a,00fh		;06f1
	call color_del_borde		;06f3   ; color del borde
	ld a,0ffh		;06f6
	scf			;06f8   ; acarreo: lee_un_bloque_con_borde dice que no
	call lee_un_bloque		;06f9   ; la LD-BYTES del Spectrum, con los puertos del MSX
	push af			;06fc   ; guarda A y banderas mientras llama a color_del_borde
	ld a,000h		;06fd
	call color_del_borde		;06ff   ; color del borde
	pop af			;0702   ; A y banderas otra vez, como en 0x06FC
	ret			;0703   ; fin de lee_un_bloque_con_borde
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,acaba_de_leer		;0704   ; la rutina: para el motor
	push hl			;0707   ; guarda HL: se saca mas adelante, en otra parte
	push af			;0708   ; guarda A y banderas: hace falta para otra cosa (el motor del casete)
	ld a,008h		;0709
	out (0abh),a		;070b   ; el motor del casete
	ld a,00eh		;070d
	out (0a0h),a		;070f   ; elige el registro del PSG
	pop af			;0711   ; A y banderas otra vez, como en 0x0708
	inc d			;0712
	ex af,af'			;0713   ; guarda A en el otro juego
	dec d			;0714
	di			;0715   ; sin interrupciones mientras: cuenta en B lo que tarda la cinta en cambiar
	ld a,005h		;0716
	ld c,a			;0718
	cp a			;0719
busca_el_tono:		; Hace falta un tono piloto seguido
	call espera_un_cambio		;071a   ; cuenta en B lo que tarda la cinta en cambiar, y pone rayas en el borde
	jr nc,busca_el_tono		;071d   ; no: hace falta un tono piloto seguido
	ld hl,00415h		;071f
pausa_antes_del_tono:		; Pausa antes del tono
	djnz pausa_antes_del_tono		;0722   ; repite desde 0x0722, B vueltas
	dec hl			;0724
	ld a,h			;0725   ; queda algo en HL?
	or l			;0726   ; cero si los dos bytes de HL lo son
	jr nz,pausa_antes_del_tono		;0727   ; no: pausa antes del tono
	call espera_dos_cambios		;0729   ; espera dos cambios
	jr nc,busca_el_tono		;072c   ; no: hace falta un tono piloto seguido
cuenta_ondas_del_tono:		; Cuenta ondas del tono
	ld b,09ch		;072e
	call espera_dos_cambios		;0730   ; espera dos cambios
	jr nc,busca_el_tono		;0733   ; no: hace falta un tono piloto seguido
	ld a,0c6h		;0735
	cp b			;0737
	jr nc,busca_el_tono		;0738   ; no: hace falta un tono piloto seguido
	inc h			;073a
	jr nz,cuenta_ondas_del_tono		;073b   ; no: cuenta ondas del tono
espera_la_marca_de_principio:		; Espera la marca de principio
	ld b,0c9h		;073d
	call espera_un_cambio		;073f   ; cuenta en B lo que tarda la cinta en cambiar, y pone rayas en el borde
	jr nc,busca_el_tono		;0742   ; no: hace falta un tono piloto seguido
	ld a,b			;0744
	cp 0d4h		;0745
	jr nc,espera_la_marca_de_principio		;0747   ; no: espera la marca de principio
	call espera_un_cambio		;0749   ; cuenta en B lo que tarda la cinta en cambiar, y pone rayas en el borde
	ret nc			;074c   ; sale de espera_la_marca_de_principio si espera_un_cambio vuelve con NC
	ld h,000h		;074d
	ld b,0b0h		;074f
	jr empieza_un_byte		;0751   ; empieza un byte
guarda_el_byte:		; Guarda el byte
	ex af,af'			;0753   ; guarda A en el otro juego
	jr nz,comprueba_la_marca		;0754   ; no: comprueba la marca
	ld (ix+000h),l		;0756
	jr siguiente_sitio		;0759   ; siguiente sitio
comprueba_la_marca:		; Comprueba la marca
	rr c		;075b
	xor l			;075d
	ret nz			;075e   ; sale de comprueba_la_marca si no es cero
	ld a,c			;075f
	rla			;0760
	ld c,a			;0761
	inc de			;0762   ; DE al byte siguiente, para la proxima
	jr un_byte_menos		;0763   ; un byte menos
siguiente_sitio:		; Siguiente sitio
	inc ix		;0765   ; IX al byte siguiente
un_byte_menos:		; Un byte menos
	dec de			;0767
	ex af,af'			;0768   ; guarda A en el otro juego: espera dos cambios
	ld b,0b2h		;0769
empieza_un_byte:		; Empieza un byte
	ld l,001h		;076b
lee_un_byte:		; Bit a bit, por lo que tarda cada onda
	call espera_dos_cambios		;076d   ; espera dos cambios
	ret nc			;0770   ; sale de lee_un_byte si espera_dos_cambios vuelve con NC
	ld a,0cbh		;0771
	cp b			;0773
	rl l		;0774
	ld b,0b0h		;0776
	jp nc,lee_un_byte		;0778   ; no: bit a bit, por lo que tarda cada onda
	ld a,h			;077b
	xor l			;077c
	ld h,a			;077d
	ld a,d			;077e   ; DE es cero?
	or e			;077f   ; cero si los dos bytes de DE lo son
	jr nz,guarda_el_byte		;0780   ; no: guarda el byte
	ld a,h			;0782
	cp 001h		;0783
	ret c			;0785   ; sale de lee_un_byte si es menor
	ret			;0786   ; fin de lee_un_byte
espera_dos_cambios:		; Espera dos cambios
	call espera_un_cambio		;0787   ; cuenta en B lo que tarda la cinta en cambiar, y pone rayas en el borde
	ret nc			;078a   ; sale de espera_dos_cambios si espera_un_cambio vuelve con NC
espera_un_cambio:		; Cuenta en B lo que tarda la cinta en cambiar, y pone rayas en el borde
	ld a,016h		;078b
espera_corta:		; Espera corta
	dec a			;078d
	jr nz,espera_corta		;078e   ; no: espera corta
	and a			;0790   ; mira si A es cero
mira_la_cinta:		; Mira la cinta
	inc b			;0791
	nop			;0792
	ret z			;0793   ; sale de mira_la_cinta si es cero
	ld a,000h		;0794
	in a,(0a2h)		;0796   ; lee del PSG
	cpl			;0798
	xor c			;0799
	and 080h		;079a
	jp z,mira_la_cinta		;079c   ; si: mira la cinta
	ld a,c			;079f
	cpl			;07a0
	ld c,a			;07a1
	ld a,r		;07a2
	and 00fh		;07a4
	out (099h),a		;07a6   ; al VDP
	ld a,087h		;07a8
	out (099h),a		;07aa   ; al VDP
	scf			;07ac   ; acarreo: mira_la_cinta dice que no
	ret			;07ad   ; sale con acarreo de mira_la_cinta
acaba_de_leer:		; Para el motor
	ld e,013h		;07ae
	ld a,009h		;07b0
	out (0abh),a		;07b2   ; el motor del casete
	ld a,001h		;07b4
	out (099h),a		;07b6   ; al VDP
	ld a,087h		;07b8
	out (099h),a		;07ba   ; al VDP
	ret			;07bc   ; fin de acaba_de_leer

; ----------------------------------------------------------------------
; DATOS resto_07BD: Resto 07BD
;   0x07bd..0x07cd  (16 bytes)
DATA_resto_07BD:
	defb 0c1h,0fbh,0c9h,003h,00ah,023h,01fh,003h,005h,000h,0ffh,000h,0fbh,000h,09dh,000h	; 07bd  .....#..........

; ======================================================================
; CODIGO 0x07cd..0x07e1  (20 bytes)
; ======================================================================


empieza:		; Pone una interrupcion minima en 0x0038
	ld hl,interrupcion_minima		;07cd   ; la rutina: lo que se copia a 0x0038
	ld de,00038h		;07d0
	ld bc,00006h		;07d3
	ldir		;07d6   ; copia lo que se copia
	jp prepara_y_sigue		;07d8   ; registros del VDP y pantalla limpia
interrupcion_minima:		; Lo que se copia a 0x0038
	push af			;07db   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;07dc   ; al VDP
	pop af			;07de   ; A y banderas otra vez, como en 0x07DB
	ei			;07df   ; vuelven las interrupciones, y con ellas la musica
	ret			;07e0   ; fin de interrupcion_minima
