"""Tour 91 en el emulador: el menu, las cuatro etapas, por separado o en el Tour entero, y unos pilotos sencillos."""
import ctypes
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import LEE, Maquina  # noqa: E402

BASE = {}
VUELTA = {1: 0x1ADE, 2: 0x1D1C, 3: 0x1C57, 4: 0x1BAB}        # la vuelta principal de cada carrera


def cuadros(g, n, *pcs):
    """n cuadros, dandole la cinta cuando la pide"""
    for _ in range(n):
        p = g.un_cuadro(LEE[0], *pcs)
        while p == LEE[0] and LEE[0] not in pcs:
            g.cinta_dada(p)
            p = g.un_cuadro(LEE[0], *pcs)
        if p is not None and p in pcs:
            return p
    return None


def toca(g, *t, n=8, luego=40):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, luego)


def pon(k):
    g = BASE["g"].vuelve(BASE[k][0])
    g.cinta, g.bloque, g.leidos = BASE[k][1:]
    g.pulsa()
    return g


def guarda(g, k):
    BASE["g"] = g
    BASE[k] = g.guarda(), g.cinta, g.bloque, g.leidos


def menu():
    if "menu" not in BASE:
        g = Maquina().carga()
        cuadros(g, 120)
        guarda(g, "menu")
    return pon("menu")


def presentacion(n):
    """La etapa n, entrenando: elegida con el 4 y empezada con el 0. En su pantalla de presentacion"""
    k = "presentacion", n
    if k not in BASE:
        g = menu()
        while g.mem[0x1001] != n:
            toca(g, "4", luego=60)
        g.pulsa("0")
        cuadros(g, 10)
        g.pulsa()
        for _ in range(3000):
            cuadros(g, 1)
            if g.mem[0x1200] == 0xC3 and g.bloque >= {1: 12, 2: 16, 3: 20, 4: 24}[n]:
                break
        cuadros(g, 600)
        guarda(g, k)
    return pon(k)


def carrera(n):
    """La misma, ya corriendo"""
    k = "carrera", n
    if k not in BASE:
        g = presentacion(n)
        for _ in range(60):                                   # hasta que haya pintado los recuadros no mira las teclas
            g.pulsa("X")
            r = cuadros(g, 20, VUELTA[n])
            g.pulsa()
            r = r or cuadros(g, 20, VUELTA[n])
            if r == VUELTA[n]:
                break
        assert r == VUELTA[n], n
        guarda(g, k)
    return pon(k)


def llama(g, *a, **k):
    antes = bytes(g.z)
    g.llama(*a, **k)
    ctypes.memmove(ctypes.byref(g.z), antes, len(antes))
