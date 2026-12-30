# Under the hood

## The numbers

| | |
|---|---|
| Dump, side A | sha1 `fb07db64663f24fa23d3719cf60534b707560c69` |
| Dump, side B | sha1 `86d3f1d8c8a9eb7cb0158ae4fe69fbdf83c0e745` |
| Bytes in the listings | 168,044 |
| Code | 38,935 bytes |
| Data, all of it named | 129,109 bytes |
| Instructions | 20,609, 16,009 commented: 77.7% |

Reassembling the listings gives **both sides of the tape, byte for byte**.

The names of routines, variables and data are written by hand, or carried over from one stage to another when the code is the same. Almost all the line-by-line comments are written by a program of ours from those names. The listings are in Spanish.

## The pieces

| | |
|---|---|
| `cargador.asm` | finds the RAM |
| `lector.asm` | reads the stages and starts them. It always stays in memory |
| `menu.asm` | the menu and the rivals |
| `etapa1.asm` to `etapa4.asm` | the four races |

Side A holds the menu and the first two stages; side B, the other two. Every part sits behind a block of a single byte, **its number**: if it is not the right one, it keeps reading. That is why you can practise any of them without looking for it.

## Four programs, two engines

The time trial and the final are **the same engine from the side**, and the flat stage and the climb, **the same one from above**. Every stage is a whole program, with its own copy of everything, music included.

## The maps

Those of the flat stage and the climb are **250 rows**. Each row stores where the road begins and 23 or 21 blocks; on either side, always the same one. That way a map 8,000 pixels tall fits in some 6,000 bytes. The blocks are 32 by 32 pixels: 71 and 70 of them.

The road is not kept apart: **it is the brightness**. The colours are those of a Spectrum, and where a cell has the bright bit on you can ride. Where it does not, you fall.

The rivals do not think. Each one follows **a recorded path**: so many turns, this heading, this speed.

## A pilot

With those maps we made a pilot that works out the shortest path and follows it **by pressing keys**. It has won the whole Tour, from beginning to end:

| Stage | Time |
|---|---|
| Time trial | 1:56 |
| Flat stage | 2:03 |
| Climb | 2:19 |
| Final | 2:26 |
| **Total** | **8:44**, first |

| In `lector.asm` | |
|---|---|
| `menu_y_a_correr` (0x04B3) | the menu and the stages, in turn |
| `lee_un_bloque` (0x0704) | reading a block from the tape |

| In `menu.asm` | |
|---|---|
| `dale_puesto_en_una` (0x3007) | handing out the places |

| In `etapa1.asm` | |
|---|---|
| `vuelta_de_la_carrera` (0x1ADE) | one turn of the time trial |
| `tiempos_de_los_rivales` (0x1B4C) | the rivals' times, at random |
| `elige_el_mensaje` (0x38F2) | the commentator |
| `pedalea` (0x3C68) | the pedals |

| In `etapa2.asm` | |
|---|---|
| `endereza_por_la_derecha` (0x1E50) | the bike straightening up |
| `choca_con_otro` (0x2708) | crashing into someone |

| In `etapa3.asm` | |
|---|---|
| `mueve_al_corredor` (0x1CB1) | your bike |
| `mira_el_suelo` (0x1FCE) | checking you are on the road |
| `guarda_el_sitio` (0x3A73) | saving your place, in case you fall |
| `mueve_a_los_rivales` (0x3E57) | the rivals, along their recorded path |

| In `etapa4.asm` | |
|---|---|
| `cambia_de_linea` (0x1CB3) | changing lanes |
| `ordena_la_general` (0x3CF8) | the live standings, which decide the picture |
| `fin_del_tour` (0x4388) | the podium |


## The other copies

- **A .cas dump:** only the loader changes.
- The TSX tapes we have found are the same.

## Checked

- The whole Tour, with the keys and in one go, up to the podium.
- The rhythm of the pedals, frame by frame.
- The four endings, and the two wrong podiums.
- The view of the flat stage and that of the climb, against the maps on this site.
- The crash in the flat stage.

**Not checked:** we have not tried it on a real MSX, nor with a joystick. The crashes in the climb and in the final were read in the program. And nobody has listened to the music next to the original.

## Rebuilding it

Put both sides of your tape in the root, as `tour91_a.tsx` and `tour91_b.tsx`, and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
