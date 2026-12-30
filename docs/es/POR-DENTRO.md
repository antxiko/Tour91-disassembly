# Por dentro

## Los números

| | |
|---|---|
| Volcado, cara A | sha1 `fb07db64663f24fa23d3719cf60534b707560c69` |
| Volcado, cara B | sha1 `86d3f1d8c8a9eb7cb0158ae4fe69fbdf83c0e745` |
| Bytes en los listados | 168.044 |
| Código | 38.935 bytes |
| Datos, todos con nombre | 129.109 bytes |
| Instrucciones | 20.609, comentadas 16.009: el 77,7 % |

Al reensamblar los listados salen **las dos caras de la cinta, byte a byte**.

Los nombres de rutinas, variables y datos están escritos a mano, o heredados de una etapa a otra cuando el código es el mismo. Casi todos los comentarios de cada línea los escribe un programa nuestro a partir de esos nombres.

## Las piezas

| | |
|---|---|
| `cargador.asm` | busca la RAM |
| `lector.asm` | lee las etapas y las lanza. Se queda siempre en la memoria |
| `menu.asm` | el menú y los adversarios |
| `etapa1.asm` a `etapa4.asm` | las cuatro carreras |

La cara A lleva el menú y las dos primeras etapas; la B, las otras dos. Cada parte va detrás de un bloque de un solo byte, **su número**: si no es el que toca, se sigue leyendo. Por eso se puede entrenar cualquiera sin buscarla.

## Cuatro programas, dos motores

La contrarreloj y la final son **el mismo motor de lado**, y los llanos y la subida, **el mismo desde arriba**. Cada etapa es un programa entero, con su copia de todo, hasta de la música.

## Los mapas

Los de los llanos y la subida son **250 filas**. Cada fila guarda dónde empieza la carretera y 23 o 21 bloques; a los lados, siempre el mismo. Así un mapa de 8.000 puntos de alto cabe en unos 6.000 bytes. Los bloques son de 32 por 32 puntos: 71 y 70.

La carretera no va aparte: **es el brillo**. Los colores son los de un Spectrum, y donde una casilla lleva el bit de brillo se puede pasar. Donde no, te caes.

Los rivales no piensan. Cada uno sigue **un camino grabado**: tantas vueltas, tal rumbo, tal velocidad.

## Un piloto

Con esos mapas hicimos un piloto que calcula el camino más corto y lo sigue **pulsando teclas**. Ha ganado el Tour entero, de principio a fin:

| Etapa | Tiempo |
|---|---|
| Contrarreloj | 1:56 |
| Llanos | 2:03 |
| Subida | 2:19 |
| Final | 2:26 |
| **Total** | **8:44**, primero |

| En `lector.asm` | |
|---|---|
| `menu_y_a_correr` (0x04B3) | el menú y las etapas, por turnos |
| `lee_un_bloque` (0x0704) | leer un bloque de la cinta |

| En `menu.asm` | |
|---|---|
| `dale_puesto_en_una` (0x3007) | repartir los puestos |

| En `etapa1.asm` | |
|---|---|
| `vuelta_de_la_carrera` (0x1ADE) | una vuelta de la contrarreloj |
| `tiempos_de_los_rivales` (0x1B4C) | los tiempos de los rivales, a suertes |
| `elige_el_mensaje` (0x38F2) | el locutor |
| `pedalea` (0x3C68) | los pedales |

| En `etapa2.asm` | |
|---|---|
| `endereza_por_la_derecha` (0x1E50) | la bici que se endereza |
| `choca_con_otro` (0x2708) | chocar |

| En `etapa3.asm` | |
|---|---|
| `mueve_al_corredor` (0x1CB1) | tu bici |
| `mira_el_suelo` (0x1FCE) | mirar si pisas la carretera |
| `guarda_el_sitio` (0x3A73) | guardar el sitio, por si te caes |
| `mueve_a_los_rivales` (0x3E57) | los rivales, por su camino grabado |

| En `etapa4.asm` | |
|---|---|
| `cambia_de_linea` (0x1CB3) | cambiar de línea |
| `ordena_la_general` (0x3CF8) | la general en vivo, la que decide el dibujo |
| `fin_del_tour` (0x4388) | el podio |


## Las otras copias

- **Un volcado en .cas:** solo cambia el cargador.
- Las cintas TSX que hemos encontrado son iguales.

## Comprobado

- El Tour entero, con las teclas y de una vez, hasta el podio.
- El ritmo de los pedales, cuadro a cuadro.
- Los cuatro finales, y los dos podios equivocados.
- La vista de los llanos y la de la subida, contra los mapas de esta web.
- El choque en los llanos.

**Sin comprobar:** no lo hemos probado en un MSX de verdad ni con joystick. Los choques en la subida y en la final están leídos en el programa. Y nadie ha escuchado la música al lado de la original.

## Rehacerlo

Pon las dos caras de tu cinta en la raíz, como `tour91_a.tsx` y `tour91_b.tsx`, y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
