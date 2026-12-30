; ==========================================================================
; TOUR 91 - MSX (Topo Soft) - el que busca la RAM
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08ca0


; ======================================================================
; CODIGO 0x8ca0..0x8ceb  (75 bytes)
; ======================================================================


busca_la_ram_y_sigue:		; Pone RAM en las paginas 0 y 1, copia el lector a 0x0200 y salta
	di			;8ca0   ; sin interrupciones mientras: pon la ram
	ld sp,0ff00h		;8ca1
	call pon_la_ram		;8ca4   ; pon la ram
	ld hl,08e47h		;8ca7   ; lo que se copia a 0x0200
	ld de,00200h		;8caa
	ld bc,005e1h		;8cad
	ldir		;8cb0   ; copia lo que se copia
	jp 007cdh		;8cb2
pon_la_ram:		; Pon la ram
	di			;8cb5   ; sin interrupciones mientras: al VDP
	in a,(099h)		;8cb6   ; al VDP
	ld b,001h		;8cb8
	call ranura_de_una_pagina		;8cba   ; B, la pagina
	ld (08e2eh),a		;8cbd   ; ranuras encontradas
	ld a,040h		;8cc0
	ld (08e32h),a		;8cc2
	call busca_ram		;8cc5   ; en las cuatro ranuras
	jp c,no_hay_ram		;8cc8   ; si: lo dice y arranca de nuevo
	ld a,(08e33h)		;8ccb
	ld (08e2fh),a		;8cce
	ld b,000h		;8cd1
	call ranura_de_una_pagina		;8cd3   ; B, la pagina
	ld (08e2eh),a		;8cd6   ; ranuras encontradas
	ld a,000h		;8cd9
	ld (08e32h),a		;8cdb
	call busca_ram		;8cde   ; en las cuatro ranuras
	jp c,no_hay_ram		;8ce1   ; si: lo dice y arranca de nuevo
	ld a,(08e33h)		;8ce4
	ld (08e2fh),a		;8ce7
	ret			;8cea   ; fin de pon_la_ram

; ----------------------------------------------------------------------
; DATOS arranca_otra_ranura: Trozo que nadie ejecuta
;   0x8ceb..0x8cfc  (17 bytes)
DATA_arranca_otra_ranura:
	defb 07bh,0f3h,000h,000h,000h,0d3h,099h,07ah,0f6h,040h,000h,000h,000h,0d3h,099h,0fbh	; 8ceb  {......z.@......
	defb 0c9h	; 8cfb

; ======================================================================
; CODIGO 0x8cfc..0x8e2e  (306 bytes)
; ======================================================================


no_hay_ram:		; Lo dice y arranca de nuevo
	ld hl,08e34h		;8cfc   ; "Insuficiente RAM!"
una_letra_del_aviso:		; Una letra del aviso
	ld a,(hl)			;8cff   ; lee "Insuficiente RAM!"
	cp 0ffh		;8d00   ; es 0xFF?
	jr z,espera_y_arranca		;8d02   ; si: espera y arranca
	call 000a2h		;8d04   ; BIOS CHPUT - Displays one character
	inc hl			;8d07   ; HL al byte siguiente, para la proxima
	jr una_letra_del_aviso		;8d08   ; una letra del aviso
espera_y_arranca:		; Espera y arranca
	ld a,0ffh		;8d0a
	call pausa		;8d0c   ; pausa
	rst 0			;8d0f
pausa:		; Pausa
	ld b,a			;8d10
vuelta_larga:		; Vuelta larga
	ld hl,003e8h		;8d11
vuelta_corta:		; Vuelta corta
	dec hl			;8d14
	ld a,h			;8d15   ; queda algo en HL?
	or l			;8d16   ; cero si los dos bytes de HL lo son
	jr nz,vuelta_corta		;8d17   ; no: vuelta corta
	djnz vuelta_larga		;8d19   ; repite desde 0x8D11, B vueltas
	ret			;8d1b   ; fin de vuelta_corta
ranura_de_una_pagina:		; B, la pagina; en A, su ranura y su subranura
	in a,(0a8h)		;8d1c   ; las ranuras de las cuatro paginas
	inc b			;8d1e
	push bc			;8d1f   ; guarda BC: se saca mas adelante, en otra parte
corre_la_pagina:		; Corre la pagina
	dec b			;8d20
	jr z,mira_si_esta_ampliada		;8d21   ; si: mira si esta ampliada
	rrca			;8d23   ; dos bits por pagina
	rrca			;8d24   ; dos bits por pagina
	jr corre_la_pagina		;8d25   ; corre la pagina
mira_si_esta_ampliada:		; Mira si esta ampliada
	and 003h		;8d27
	ld e,a			;8d29
	ld d,000h		;8d2a
	ld hl,0fcc1h		;8d2c
	add hl,de			;8d2f
	ld e,a			;8d30
	ld a,(hl)			;8d31   ; lee el byte que toca
	and 080h		;8d32
	or e			;8d34
	ld e,a			;8d35
	inc hl			;8d36   ; HL al byte siguiente, para la proxima
	inc hl			;8d37   ; HL al byte siguiente, para la proxima
	inc hl			;8d38   ; HL al byte siguiente, para la proxima
	inc hl			;8d39   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8d3a   ; lee el byte que toca
	pop bc			;8d3b   ; saca BC, que se guardo antes de llegar aqui
corre_la_subranura:		; Corre la subranura
	dec b			;8d3c
	jr z,junta_las_dos		;8d3d   ; si: junta las dos
	rrca			;8d3f   ; dos bits por pagina
	rrca			;8d40   ; dos bits por pagina
	jr corre_la_subranura		;8d41   ; corre la subranura
junta_las_dos:		; Junta las dos
	rlca			;8d43   ; la subranura va en los bits 2 y 3
	rlca			;8d44   ; la subranura va en los bits 2 y 3
	and 00ch		;8d45
	or e			;8d47
	ret			;8d48   ; fin de junta_las_dos
busca_ram:		; En las cuatro ranuras; con acarreo, no hay
	xor a			;8d49   ; A a cero, y sin acarreo
prueba_una_ranura:		; Prueba una ranura
	ld (08e30h),a		;8d4a
	ld e,a			;8d4d
	ld d,000h		;8d4e
	ld hl,0fcc1h		;8d50
	add hl,de			;8d53
	bit 7,(hl)		;8d54
	jr nz,ranura_ampliada		;8d56   ; no: ranura ampliada
	ld a,(08e32h)		;8d58
	ld h,a			;8d5b
	ld a,(08e30h)		;8d5c
	ld (08e33h),a		;8d5f
	call cambia_de_ranura		;8d62   ; A, la ranura
	call prueba_si_es_ram		;8d65   ; cambia un byte y lo lee
	jr nz,ranura_siguiente		;8d68   ; no: ranura siguiente
	xor a			;8d6a   ; A a cero y Z
	ret			;8d6b   ; sale con A a cero y Z de prueba_una_ranura
ranura_siguiente:		; Ranura siguiente
	ld a,(08e30h)		;8d6c
	inc a			;8d6f
	cp 004h		;8d70
	jr c,prueba_una_ranura		;8d72   ; si: prueba una ranura
	scf			;8d74   ; acarreo: ranura_siguiente dice que no
	ret			;8d75   ; sale con acarreo de ranura_siguiente
ranura_ampliada:		; Ranura ampliada
	xor a			;8d76   ; A a cero, y sin acarreo
prueba_una_subranura:		; Prueba una subranura
	ld (08e31h),a		;8d77
	rlca			;8d7a   ; la subranura va en los bits 2 y 3
	rlca			;8d7b   ; la subranura va en los bits 2 y 3
	and 00ch		;8d7c
	set 7,a		;8d7e
	ld e,a			;8d80
	ld a,(08e30h)		;8d81
	or e			;8d84
	ld e,a			;8d85
	ld a,(08e32h)		;8d86
	ld h,a			;8d89
	ld a,e			;8d8a
	ld (08e33h),a		;8d8b
	call cambia_de_ranura		;8d8e   ; A, la ranura
	call prueba_si_es_ram		;8d91   ; cambia un byte y lo lee
	jr nz,subranura_siguiente		;8d94   ; no: subranura siguiente
	xor a			;8d96   ; A a cero y Z
	ret			;8d97   ; sale con A a cero y Z de prueba_una_subranura
subranura_siguiente:		; Subranura siguiente
	ld a,(08e31h)		;8d98
	inc a			;8d9b
	cp 004h		;8d9c
	jr c,prueba_una_subranura		;8d9e   ; si: prueba una subranura
	jr ranura_siguiente		;8da0   ; ranura siguiente
prueba_si_es_ram:		; Cambia un byte y lo lee; dieciseis veces
	ld a,(08e32h)		;8da2
	ld h,a			;8da5
	ld l,000h		;8da6
	ld b,010h		;8da8   ; 16 vueltas
prueba_un_byte:		; Prueba un byte
	ld a,(hl)			;8daa   ; lee el byte que toca
	cpl			;8dab
	ld (hl),a			;8dac   ; lo guarda donde apunta HL
	cp (hl)			;8dad
	ret nz			;8dae   ; sale de prueba_un_byte si no es igual
	cpl			;8daf
	ld (hl),a			;8db0   ; lo guarda donde apunta HL
	inc hl			;8db1   ; HL al byte siguiente, para la proxima
	djnz prueba_un_byte		;8db2   ; repite desde 0x8DAA, 16 vueltas
	ret			;8db4   ; fin de prueba_un_byte
cambia_de_ranura:		; A, la ranura; H, la pagina
	call separa_los_bits		;8db5   ; separa los bits
	jp m,cambia_la_subranura		;8db8   ; salta: cambia la subranura
	in a,(0a8h)		;8dbb   ; las ranuras de las cuatro paginas
	and c			;8dbd
	or b			;8dbe
	out (0a8h),a		;8dbf   ; las ranuras de las cuatro paginas
	ret			;8dc1   ; fin de cambia_de_ranura
cambia_la_subranura:		; Cambia la subranura
	push hl			;8dc2   ; guarda HL mientras llama a escribe_la_subranura
	call escribe_la_subranura		;8dc3   ; escribe la subranura
	ld c,a			;8dc6
	ld b,000h		;8dc7   ; 0 vueltas
	ld a,l			;8dc9
	and h			;8dca
	or d			;8dcb
	ld hl,0fcc5h		;8dcc
	add hl,bc			;8dcf
	ld (hl),a			;8dd0   ; lo guarda donde apunta HL
	pop hl			;8dd1   ; HL otra vez, como en 0x8DC2
	ld a,c			;8dd2
	jr cambia_de_ranura		;8dd3   ; A, la ranura
separa_los_bits:		; Separa los bits
	di			;8dd5   ; sin interrupciones mientras: dos bits por pagina
	push af			;8dd6   ; guarda A y banderas: hace falta para otra cosa (dos bits por pagina)
	ld a,h			;8dd7
	rlca			;8dd8   ; dos bits por pagina
	rlca			;8dd9   ; dos bits por pagina
	and 003h		;8dda
	ld e,a			;8ddc
	ld a,0c0h		;8ddd
corre_la_mascara:		; Corre la mascara
	rlca			;8ddf   ; dos bits por pagina
	rlca			;8de0   ; dos bits por pagina
	dec e			;8de1
	jp p,corre_la_mascara		;8de2   ; salta: corre la mascara
	ld e,a			;8de5
	cpl			;8de6
	ld c,a			;8de7
	pop af			;8de8   ; A y banderas otra vez, como en 0x8DD6
	push af			;8de9   ; guarda A y banderas: el bucle lo gasta
	and 003h		;8dea
	inc a			;8dec
	ld b,a			;8ded
	ld a,0abh		;8dee
repite_la_ranura:		; Repite la ranura
	add a,055h		;8df0
	djnz repite_la_ranura		;8df2   ; repite desde 0x8DF0, B vueltas
	ld d,a			;8df4
	and e			;8df5
	ld b,a			;8df6
	pop af			;8df7   ; A y banderas otra vez, como en 0x8DE9
	and a			;8df8   ; sale sin acarreo, y con Z si A es cero
	ret			;8df9   ; sale con Z si A es cero, y sin acarreo de repite_la_ranura
escribe_la_subranura:		; Escribe la subranura
	push af			;8dfa   ; guarda A y banderas: hace falta para otra cosa
	ld a,d			;8dfb
	and 0c0h		;8dfc
	ld c,a			;8dfe
	pop af			;8dff   ; A y banderas otra vez: las ranuras de las cuatro paginas
	push af			;8e00   ; guarda A y banderas: hace falta para otra cosa (las ranuras de las cuatro paginas)
	ld d,a			;8e01
	in a,(0a8h)		;8e02   ; las ranuras de las cuatro paginas
	ld b,a			;8e04
	and 03fh		;8e05
	or c			;8e07
	out (0a8h),a		;8e08   ; las ranuras de las cuatro paginas
	ld a,d			;8e0a
	rrca			;8e0b   ; dos bits por pagina
	rrca			;8e0c   ; dos bits por pagina
	and 003h		;8e0d
	ld d,a			;8e0f
	ld a,0abh		;8e10
repite_la_subranura:		; Repite la subranura
	add a,055h		;8e12
	dec d			;8e14
	jp p,repite_la_subranura		;8e15   ; salta: repite la subranura
	and e			;8e18
	ld d,a			;8e19
	ld a,e			;8e1a
	cpl			;8e1b
	ld h,a			;8e1c
	ld a,(0ffffh)		;8e1d
	cpl			;8e20
	ld l,a			;8e21
	and h			;8e22
	or d			;8e23
	ld (0ffffh),a		;8e24
	ld a,b			;8e27
	out (0a8h),a		;8e28   ; las ranuras de las cuatro paginas
	pop af			;8e2a   ; A y banderas otra vez, como en 0x8E00
	and 003h		;8e2b
	ret			;8e2d   ; fin de repite_la_subranura

; ----------------------------------------------------------------------
; DATOS ranuras_encontradas: Ranuras encontradas
;   0x8e2e..0x8e34  (6 bytes)
DATA_ranuras_encontradas:
	defb 000h,000h,000h,000h,000h,000h	; 8e2e

; ----------------------------------------------------------------------
; DATOS aviso_de_poca_memoria: "Insuficiente RAM!"
;   0x8e34..0x8e47  (19 bytes)
DATA_aviso_de_poca_memoria:
	defb 00dh,049h,06eh,073h,075h,066h,069h,063h,069h,065h,06eh,074h,065h,020h,052h,041h	; 8e34  .Insuficiente RA
	defb 04dh,021h,0ffh	; 8e44

; ----------------------------------------------------------------------
; DATOS lector_mudado: Lo que se copia a 0x0200: lector.asm
;   0x8e47..0x942b  (1508 bytes)
DATA_lector_mudado:
	defb 0f3h,0cdh,062h,002h,0cdh,016h,002h,0afh,0cdh,096h,002h,0c3h,0a7h,004h,002h,0e2h	; 8e47  ..b.............
	defb 006h,0ffh,003h,036h,007h,001h,0cdh,05bh,002h,021h,000h,020h,001h,000h,018h,03eh	; 8e57  ...6...[.!. ...>
	defb 0f1h,032h,0bch,002h,0cdh,09eh,002h,065h,022h,0beh,002h,006h,018h,0cdh,09eh,002h	; 8e67  .2.....e".......
	defb 021h,000h,01bh,001h,080h,000h,0afh,0cdh,09eh,002h,021h,000h,018h,001h,000h,003h	; 8e77  !.........!.....
	defb 0afh,0cdh,071h,002h,021h,00fh,002h,0cbh,0f6h,046h,00eh,001h,078h,000h,000h,000h	; 8e87  ..q.!....F..x...
	defb 0d3h,099h,079h,0f6h,080h,000h,000h,000h,0d3h,099h,0c9h,021h,00fh,002h,0cbh,0b6h	; 8e97  ..y........!....
	defb 018h,0e7h,021h,015h,002h,00eh,007h,046h,0cdh,04ch,002h,02bh,00dh,0f2h,067h,002h	; 8ea7  ..!....F.L.+..g.
	defb 0c9h,05fh,07dh,000h,000h,000h,0d3h,099h,07ch,0f6h,040h,000h,000h,000h,0d3h,099h	; 8eb7  ._}.....|.@.....
	defb 07bh,000h,000h,000h,0d3h,098h,01ch,00bh,078h,0b1h,020h,0f4h,0c9h,036h,000h,0e5h	; 8ec7  {.......x. ..6..
	defb 0d1h,013h,00bh,0edh,0b0h,0c9h,032h,015h,002h,047h,00eh,007h,018h,0aeh,05fh,07dh	; 8ed7  ......2..G...._}
	defb 0f3h,000h,000h,000h,0d3h,099h,07ch,0f6h,040h,000h,000h,000h,0d3h,099h,0fbh,07bh	; 8ee7  ......|.@......{
	defb 000h,000h,000h,0d3h,098h,00bh,078h,0b1h,020h,0f5h,0c9h,007h,007h,000h,000h,000h	; 8ef7  ......x. .......
	defb 021h,000h,040h,011h,000h,000h,0cdh,0e5h,002h,021h,000h,048h,011h,000h,008h,0cdh	; 8f07  !.@......!.H....
	defb 0e5h,002h,021h,000h,050h,011h,000h,010h,0cdh,0e5h,002h,021h,000h,058h,011h,000h	; 8f17  ..!.P......!.X..
	defb 000h,0cdh,037h,003h,0c9h,07bh,000h,000h,000h,0d3h,099h,07ah,0f6h,040h,000h,000h	; 8f27  ..7..{.....z.@..
	defb 000h,0d3h,099h,006h,000h,011h,0ffh,006h,0c5h,07eh,000h,000h,000h,0d3h,098h,024h	; 8f37  .........~.....$
	defb 07eh,000h,000h,000h,0d3h,098h,024h,07eh,000h,000h,000h,0d3h,098h,024h,07eh,000h	; 8f47  ~.....$~.....$~.
	defb 000h,000h,0d3h,098h,024h,07eh,000h,000h,000h,0d3h,098h,024h,07eh,000h,000h,000h	; 8f57  ....$~.....$~...
	defb 0d3h,098h,024h,07eh,000h,000h,000h,0d3h,098h,024h,07eh,000h,000h,000h,0d3h,098h	; 8f67  ..$~.....$~.....
	defb 0a7h,0edh,052h,0c1h,010h,0c2h,0c9h,07bh,000h,000h,000h,0d3h,099h,07ah,0f6h,020h	; 8f77  ..R....{.....z. 
	defb 000h,000h,000h,0d3h,099h,07eh,0cbh,0b7h,0ddh,021h,027h,004h,032h,051h,003h,0ddh	; 8f87  .....~...!'.2Q..
	defb 07eh,000h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h	; 8f97  ~...............
	defb 098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h	; 8fa7  ................
	defb 000h,000h,000h,0d3h,098h,023h,001h,0ffh,002h,07eh,0cbh,0b7h,0ddh,021h,027h,004h	; 8fb7  .....#...~...!'.
	defb 032h,085h,003h,0ddh,07eh,000h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h	; 8fc7  2...~...........
	defb 000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h	; 8fd7  ................
	defb 000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,023h,00bh	; 8fe7  ..............#.
	defb 078h,0b1h,020h,0c5h,0c9h,0f3h,006h,004h,0c5h,0e5h,0d5h,03eh,005h,032h,026h,004h	; 8ff7  x. ........>.2&.
	defb 07bh,0d6h,001h,030h,008h,03eh,004h,032h,026h,004h,03eh,007h,023h,000h,000h,000h	; 9007  {..0.>.2&.>.#...
	defb 0d3h,099h,07ah,0f6h,020h,000h,000h,000h,0d3h,099h,03ah,026h,004h,047h,07eh,0cbh	; 9017  ..z. .....:&.G~.
	defb 0b7h,0ddh,021h,027h,004h,032h,0eah,003h,0ddh,07eh,000h,000h,000h,000h,0d3h,098h	; 9027  ..!'.2...~......
	defb 000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h	; 9037  ................
	defb 000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h,000h,0d3h,098h,000h,000h	; 9047  ................
	defb 000h,0d3h,098h,023h,010h,0c8h,0e1h,001h,000h,001h,009h,0ebh,0e1h,001h,020h,000h	; 9057  ...#.......... .
	defb 009h,0c1h,010h,094h,0fbh,0c9h,005h,011h,041h,081h,0d1h,021h,071h,0a1h,0e1h,014h	; 9067  ........A..!q...
	defb 044h,084h,0d4h,024h,074h,0a4h,0e4h,018h,048h,088h,0d8h,028h,078h,0a8h,0e8h,01dh	; 9077  D..$t...H..(x...
	defb 04dh,08dh,0ddh,02dh,07dh,0adh,0edh,012h,042h,082h,0d2h,022h,072h,0a2h,0e2h,017h	; 9087  M..-}...B.."r...
	defb 047h,087h,0d7h,027h,077h,0a7h,0e7h,01ah,04ah,08ah,0dah,02ah,07ah,0aah,0eah,01eh	; 9097  G..'w...J..*z...
	defb 04eh,08eh,0deh,02eh,07eh,0aeh,0eeh,011h,051h,091h,0d1h,031h,071h,0b1h,0f1h,015h	; 90a7  N...~...Q..1q...
	defb 055h,095h,0d5h,035h,075h,0b5h,0f5h,019h,059h,099h,0d9h,039h,079h,0b9h,0f9h,01dh	; 90b7  U..5u...Y..9y...
	defb 05dh,09dh,0ddh,03dh,07dh,0bdh,0fdh,013h,053h,093h,0d3h,033h,073h,0b3h,0f3h,017h	; 90c7  ]..=}...S..3s...
	defb 057h,097h,0d7h,037h,077h,0b7h,0f7h,01bh,05bh,09bh,0dbh,03bh,07bh,0bbh,0fbh,01fh	; 90d7  W..7w...[..;{...
	defb 05fh,09fh,0dfh,03fh,07fh,0bfh,0ffh,03eh,005h,0cdh,0b8h,005h,0cdh,0c0h,002h,0afh	; 90e7  _..?...>........
	defb 032h,020h,005h,03eh,000h,0cdh,0e7h,004h,03ah,001h,010h,0a7h,028h,00dh,03eh,001h	; 90f7  2 .>....:...(.>.
	defb 032h,020h,005h,03ah,001h,010h,0cdh,0e7h,004h,018h,0e8h,03eh,001h,032h,020h,005h	; 9107  2 .:.......>.2 .
	defb 03eh,001h,0cdh,0e7h,004h,03eh,002h,0cdh,0e7h,004h,03eh,003h,0cdh,0e7h,004h,03eh	; 9117  >....>....>....>
	defb 004h,0cdh,0e7h,004h,0c3h,0b3h,004h,032h,0c8h,006h,03ah,020h,005h,0a7h,028h,015h	; 9127  .......2..: ..(.
	defb 0afh,0cdh,0c9h,006h,03ah,0c8h,006h,0f5h,021h,021h,005h,0cdh,010h,005h,0f1h,021h	; 9137  ....:...!!.....!
	defb 023h,005h,0cdh,010h,005h,03ah,0c8h,006h,0cdh,0b8h,005h,0cdh,000h,012h,0f3h,0c9h	; 9147  #....:..........
	defb 087h,087h,04fh,006h,000h,009h,05eh,023h,056h,0d5h,0ddh,0e1h,0cdh,003h,012h,0c9h	; 9157  ..O...^#V.......
	defb 000h,039h,005h,061h,005h,039h,005h,069h,005h,039h,005h,07eh,005h,04dh,005h,091h	; 9167  .9.a.9.i.9.~.M..
	defb 005h,04dh,005h,0a4h,005h,039h,005h,0b3h,005h,009h,007h,042h,043h,041h,052h,047h	; 9177  .M...9.....BCARG
	defb 041h,04eh,044h,04fh,020h,043h,041h,052h,041h,020h,041h,0bah,0ffh,009h,007h,042h	; 9187  ANDO CARA A....B
	defb 043h,041h,052h,047h,041h,04eh,044h,04fh,020h,043h,041h,052h,041h,020h,042h,0bah	; 9197  CARGANDO CARA B.
	defb 0ffh,00eh,009h,047h,04dh,045h,04eh,0d5h,0ffh,008h,009h,047h,045h,054h,041h,050h	; 91a7  ...GMEN....GETAP
	defb 041h,020h,043h,04fh,04eh,054h,052h,041h,052h,045h,04ch,04fh,0cah,0ffh,009h,009h	; 91b7  A CONTRARELO....
	defb 047h,045h,054h,041h,050h,041h,020h,044h,045h,020h,04ch,04ch,041h,04eh,04fh,0d3h	; 91c7  GETAPA DE LLANO.
	defb 0ffh,009h,009h,047h,045h,054h,041h,050h,041h,020h,044h,045h,020h,053h,055h,042h	; 91d7  ...GETAPA DE SUB
	defb 049h,044h,0c1h,0ffh,00bh,009h,047h,045h,054h,041h,050h,041h,020h,046h,049h,04eh	; 91e7  ID....GETAPA FIN
	defb 041h,0cch,0ffh,000h,000h,000h,0a0h,0ffh,032h,0c8h,006h,0ddh,021h,000h,080h,011h	; 91f7  A.......2...!...
	defb 001h,000h,0cdh,0f1h,006h,03ah,0c8h,006h,04fh,03ah,000h,080h,0b9h,020h,0ech,03ah	; 9207  .....:..O:... .:
	defb 0c8h,006h,0feh,005h,0cah,098h,006h,0feh,004h,0cah,073h,006h,0feh,003h,0cah,04eh	; 9217  ..........s....N
	defb 006h,0feh,002h,0cah,029h,006h,0feh,001h,0cah,004h,006h,011h,000h,030h,001h,000h	; 9227  ....)........0..
	defb 010h,0cdh,0a5h,006h,0d2h,0bbh,005h,011h,0e0h,016h,001h,000h,040h,0cdh,0a5h,006h	; 9237  ............@...
	defb 0d2h,0bbh,005h,0c9h,011h,000h,02eh,001h,000h,012h,0cdh,0a5h,006h,0d2h,0bbh,005h	; 9247  ................
	defb 011h,000h,040h,001h,000h,040h,0cdh,0a5h,006h,0d2h,0bbh,005h,001h,000h,080h,011h	; 9257  ..@..@..........
	defb 0a0h,025h,0cdh,0a5h,006h,0d2h,0bbh,005h,0c9h,011h,000h,02eh,001h,000h,012h,0cdh	; 9267  .%..............
	defb 0a5h,006h,0d2h,0bbh,005h,011h,000h,040h,001h,000h,040h,0cdh,0a5h,006h,0d2h,0bbh	; 9277  .......@..@.....
	defb 005h,001h,000h,080h,011h,020h,01dh,0cdh,0a5h,006h,0d2h,0bbh,005h,0c9h,011h,000h	; 9287  ..... ..........
	defb 02eh,001h,000h,012h,0cdh,0a5h,006h,0d2h,0bbh,005h,011h,000h,040h,001h,000h,040h	; 9297  ............@..@
	defb 0cdh,0a5h,006h,0d2h,0bbh,005h,001h,000h,080h,011h,090h,01dh,0cdh,0a5h,006h,0d2h	; 92a7  ................
	defb 0bbh,005h,0c9h,011h,000h,02eh,001h,000h,012h,0cdh,0a5h,006h,0d2h,0bbh,005h,011h	; 92b7  ................
	defb 000h,040h,001h,000h,040h,0cdh,0a5h,006h,0d2h,0bbh,005h,001h,000h,080h,011h,0d0h	; 92c7  .@..@...........
	defb 023h,0cdh,0a5h,006h,0d2h,0bbh,005h,0c9h,011h,000h,01bh,001h,000h,040h,0cdh,0a5h	; 92d7  #............@..
	defb 006h,0d2h,0bbh,005h,0c9h,0edh,053h,0c4h,006h,0edh,043h,0c6h,006h,0ddh,021h,000h	; 92e7  ......S...C...!.
	defb 080h,0cdh,0f1h,006h,030h,00dh,021h,000h,080h,0edh,05bh,0c6h,006h,0edh,04bh,0c4h	; 92f7  ....0.!...[...K.
	defb 006h,0edh,0b0h,0c9h,000h,000h,000h,000h,000h,0cdh,05bh,002h,021h,000h,020h,001h	; 9307  ..........[.!. .
	defb 000h,018h,03eh,0f1h,032h,0bch,002h,0cdh,09eh,002h,065h,022h,0beh,002h,006h,018h	; 9317  ..>.2.....e"....
	defb 0cdh,09eh,002h,021h,000h,01bh,001h,080h,000h,0afh,0cdh,09eh,002h,0cdh,044h,002h	; 9327  ...!..........D.
	defb 0c9h,03eh,00fh,0cdh,096h,002h,03eh,0ffh,037h,0cdh,004h,007h,0f5h,03eh,000h,0cdh	; 9337  .>....>.7....>..
	defb 096h,002h,0f1h,0c9h,021h,0aeh,007h,0e5h,0f5h,03eh,008h,0d3h,0abh,03eh,00eh,0d3h	; 9347  ....!....>...>..
	defb 0a0h,0f1h,014h,008h,015h,0f3h,03eh,005h,04fh,0bfh,0cdh,08bh,007h,030h,0fbh,021h	; 9357  ......>.O....0.!
	defb 015h,004h,010h,0feh,02bh,07ch,0b5h,020h,0f9h,0cdh,087h,007h,030h,0ech,006h,09ch	; 9367  ....+|. ....0...
	defb 0cdh,087h,007h,030h,0e5h,03eh,0c6h,0b8h,030h,0e0h,024h,020h,0f1h,006h,0c9h,0cdh	; 9377  ...0.>..0.$ ....
	defb 08bh,007h,030h,0d6h,078h,0feh,0d4h,030h,0f4h,0cdh,08bh,007h,0d0h,026h,000h,006h	; 9387  ..0.x..0.....&..
	defb 0b0h,018h,018h,008h,020h,005h,0ddh,075h,000h,018h,00ah,0cbh,019h,0adh,0c0h,079h	; 9397  .... ..u.......y
	defb 017h,04fh,013h,018h,002h,0ddh,023h,01bh,008h,006h,0b2h,02eh,001h,0cdh,087h,007h	; 93a7  .O....#.........
	defb 0d0h,03eh,0cbh,0b8h,0cbh,015h,006h,0b0h,0d2h,06dh,007h,07ch,0adh,067h,07ah,0b3h	; 93b7  .>.......m.|.gz.
	defb 020h,0d1h,07ch,0feh,001h,0d8h,0c9h,0cdh,08bh,007h,0d0h,03eh,016h,03dh,020h,0fdh	; 93c7   .|........>.= .
	defb 0a7h,004h,000h,0c8h,03eh,000h,0dbh,0a2h,02fh,0a9h,0e6h,080h,0cah,091h,007h,079h	; 93d7  ....>.../......y
	defb 02fh,04fh,0edh,05fh,0e6h,00fh,0d3h,099h,03eh,087h,0d3h,099h,037h,0c9h,01eh,013h	; 93e7  /O._....>...7...
	defb 03eh,009h,0d3h,0abh,03eh,001h,0d3h,099h,03eh,087h,0d3h,099h,0c9h,0c1h,0fbh,0c9h	; 93f7  >...>...>.......
	defb 003h,00ah,023h,01fh,003h,005h,000h,0ffh,000h,0fbh,000h,09dh,000h,021h,0dbh,007h	; 9407  ..#..........!..
	defb 011h,038h,000h,001h,006h,000h,0edh,0b0h,0c3h,000h,002h,0f5h,0dbh,099h,0f1h,0fbh	; 9417  .8..............
	defb 0c9h,0fbh,000h,07fh	; 9427
