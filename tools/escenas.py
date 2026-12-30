#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import ctypes
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
import piloto as L  # noqa: E402

TOCADO = {}


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = P.cuadros(self.g, 1, *pcs)
            if r is not None and r in pcs:
                return r
            self.apunta()
        return None

    def apunta(self):
        """El cuadro que se acaba de ver"""
        if self.k % self.cada == 0:
            x, y, z, w = self.caja
            i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
            if not self.im or (i != self.im[-1]).any():
                self.im.append(i.copy())
                self.t.append(self.k)
        self.k += 1

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def pasos(c, *p):
    """[(teclas, cuadros)]"""
    for t, n in p:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()




def pulsa_y_espera(g, t, n=12, luego=250):
    P.toca(g, t, n=n, luego=luego)
    return g


def fichas():
    """Las ocho caras, desde el menu: el 3 y otra tecla"""
    g = P.menu()
    pulsa_y_espera(g, "3", 10, 900)
    return pulsa_y_espera(g, "X", 20, 900)


def ficha():
    return pulsa_y_espera(fichas(), "espacio", 12, 900)


def informe():
    return pulsa_y_espera(ficha(), "I", 12, 900)


def etapa_final(tiempos, ritmo=4):
    """La etapa final entera, como en el Tour, con lo que llevaba cada uno puesto a mano: los ocho y tu. En el podio"""
    k = "podio", tuple(tiempos), ritmo
    if k not in P.BASE:
        g = P.carrera(4)
        m = g.mem
        m[0x1001] = 0                                         # como en el Tour entero, y no entrenando
        for j, t in enumerate(tiempos):
            m[0x100F + 2 * j], m[0x1010 + 2 * j] = t & 255, t >> 8
        assert L.pedalea(g, 4, ritmo)
        for _ in range(400):
            g.pulsa("N")
            r = P.cuadros(g, 6, 0x4388)
            g.pulsa()
            if r or P.cuadros(g, 14, 0x4388):
                break
        P.cuadros(g, 420)
        P.guarda(g, k)
    return P.pon(k)


def podio(p):
    """Con un minuto entre cada dos: tu, en el puesto p (0, el primero)"""
    t = [300 + 60 * j for j in range(9)]
    return etapa_final(t[:p] + t[p + 1:] + [t[p]])


@graba("menu")
def menu(r):
    c = Camara(P.menu(), cada=2)
    pasos(c, ((), 60), (("4",), 10), ((), 70), (("4",), 10), ((), 70), (("4",), 10), ((), 70), (("4",), 10), ((), 70), (("4",), 10), ((), 90))
    c.guarda(r)


@graba("adversarios")
def adversarios(r):
    c = Camara(fichas(), cada=2)
    pasos(c, ((), 40), (("P",), 12), ((), 60), (("P",), 12), ((), 60), (("espacio",), 12), ((), 420), (("I",), 12), ((), 700))
    c.guarda(r)


def ya(e):
    """La carrera, con la primera vista ya en la pantalla"""
    g = P.carrera(e)
    for _ in range(3):
        P.cuadros(g, 1)
        P.cuadros(g, 400, P.VUELTA[e])
    return g


def de_lado(g, e, c, n, ritmo):
    L.pedalea(g, e, ritmo, tope=n, cada=lambda _g: c.apunta())


@graba("contrarreloj")
def contrarreloj(r):
    c = Camara(ya(1), cada=2)
    de_lado(c.g, 1, c, 900, 6)
    c.guarda(r)


@graba("contrarreloj_meta", "se empezo cerca de la meta, y ya lanzado")
def contrarreloj_meta(r):
    g = ya(1)
    g.mem[0x24A4], g.mem[0x24A5], g.mem[0x1DC7] = 150, 0, 120
    c = Camara(g, cada=2)
    de_lado(g, 1, c, 2000, 6)
    c.cuadros(120)
    c.guarda(r)


def desde_arriba(e, r, n, salta=0):
    g = ya(e)
    c = Camara(g, cada=3)
    k = [0]

    def cada(_g):
        k[0] += 1
        P.cuadros(g, 1) if k[0] <= salta else c.cuadros(1)
    L.conduce(g, e, salta + n, cada, c)
    c.guarda(r)


@graba("llanos")
def llanos(r):
    desde_arriba(2, r, 150)


@graba("subida")
def subida(r):
    desde_arriba(3, r, 150)


@graba("caida")
def caida(r):
    g = ya(2)
    c = Camara(g, cada=2)
    pasos(c, (("Q",), 170), (("Q", "P"), 230), ((), 120), (("X",), 20), ((), 200), (("Q",), 160))
    c.guarda(r)


@graba("final")
def final(r):
    c = Camara(ya(4), cada=2)
    de_lado(c.g, 4, c, 900, 4)
    c.guarda(r)


A_MANO = "los tiempos de las otras etapas se pusieron a mano"


def del_podio(nombre, g):
    @graba(nombre, A_MANO)
    def _(r):
        c = Camara(g(), cada=2)
        pasos(c, ((), 400))
        c.guarda(r)


del_podio("ganador", lambda: podio(0))
del_podio("en_el_suelo", lambda: podio(6))
del_podio("ganas_y_eres_segundo", lambda: etapa_final([300, 400, 460, 520, 580, 640, 700, 760, 302], 2))
del_podio("segundo_y_quinto", lambda: etapa_final([300, 302, 304, 306, 308, 310, 312, 314, 306], 2))


def main():
    d = sys.argv[1]
    os.makedirs(d, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        ESCENAS[n](os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main()
