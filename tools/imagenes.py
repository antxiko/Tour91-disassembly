#!/usr/bin/env python3
"""Las imagenes: los recorridos, desde los datos de la cinta; las pantallas, dejando que las pinte el juego. Uso: imagenes.py carpeta"""
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402


def foto(g, escala=2):
    return pantalla.pinta(g.vram, g.vr, escala).convert("RGB")


def mapa(e, tramos=4, hueco=24, escala=3):
    """El recorrido de las etapas 2 y 3, en columnas: se lee de abajo arriba y de izquierda a derecha"""
    t = Image.fromarray(F.recorrido(e))
    al = t.height // tramos
    o = Image.new("RGB", (tramos * (t.width + hueco) - hueco, al), (24, 16, 30))
    for k in range(tramos):
        y = t.height - (k + 1) * al
        o.paste(t.crop((0, y, t.width, y + al)), (k * (t.width + hueco), 0))
    return t, o.resize((o.width // escala, o.height // escala), Image.LANCZOS)


def tira(e, filas=4):
    """El de las etapas 1 y 4: se lee de derecha a izquierda y de arriba abajo"""
    t = Image.fromarray(F.tira(e))
    an = t.width // filas
    o = Image.new("RGB", (an, filas * (t.height + 12) - 12), (24, 16, 30))
    for k in range(filas):
        x = t.width - (k + 1) * an
        o.paste(t.crop((x, 0, x + an, t.height)), (0, k * (t.height + 12)))
    return t, o


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-24s %5d x %5d  %5d KB" % (n, *im.size, os.path.getsize(os.path.join(d, n + ".png")) // 1024), flush=True)
    for e, n in ((2, "llanos"), (3, "subida")):
        t, o = mapa(e)
        pon("recorrido_%s_entero" % n, t)
        pon("recorrido_%s" % n, o)
    for e, n in ((1, "contrarreloj"), (4, "final")):
        t, o = tira(e)
        pon("recorrido_%s_entero" % n, t)
        pon("recorrido_%s" % n, o)
    g = P.Maquina().carga()
    pon("titulo", foto(g))
    g = P.menu()
    for _ in range(40):
        P.cuadros(g, 60)
        if g.pc in range(0x1A66, 0x1A85) or 0x1A74 <= g.w(g.z.sp) < 0x1A85:
            break
    P.cuadros(g, 200)
    pon("creditos", foto(g))
    g = E.fichas()
    pon("adversarios", foto(g))
    pon("informe", foto(E.informe()))
    for n, e in (("presentacion_contrarreloj", 1), ("presentacion_llanos", 2), ("presentacion_subida", 3), ("presentacion_final", 4)):
        pon(n, foto(P.presentacion(e)))
    for p, n in ((1, "podio_segundo"), (2, "podio_tercero")):
        pon(n, foto(E.podio(p)))


if __name__ == "__main__":
    main(sys.argv[1])
