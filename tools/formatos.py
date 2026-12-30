"""Lo que hay en la cinta de Tour 91, sacado de sus bytes: bloques, recorridos, corredores y textos. Sin emulador."""
import os
try:
    import numpy as np                                        # solo hace falta para dibujar
except ImportError:
    np = None
RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORG = {"menu": 0x1000, "etapa1": 0x1200, "etapa2": 0x1200, "etapa3": 0x1200, "etapa4": 0x1200}
M = {}
for _m, _o in ORG.items():
    M[_m] = bytearray(0x10000)
    with open(os.path.join(RAIZ, "work", _m + ".raw"), "rb") as _f:
        _d = _f.read()
    M[_m][_o:_o + len(_d)] = _d
PAL = [(0, 0, 0), (0, 0, 0), (33, 200, 66), (94, 220, 120), (84, 85, 237), (125, 118, 252), (212, 82, 77), (66, 235, 245), (252, 85, 84), (255, 121, 120), (212, 193, 84), (230, 206, 128), (33, 176, 59), (201, 91, 186), (204, 204, 204), (255, 255, 255)]
BLOQUES = {1: 0x4028, 2: 0x51BB, 3: 0x54A4, 4: 0x4BD8}        # 144 bytes cada uno: 32 lineas de 4 bytes y 16 colores del Spectrum
MAPA = {2: (0x8598, 24), 3: (0x87F1, 22)}                     # 250 filas: donde empieza la carretera, y los bloques
LEJOS = {1: (0x9210, 3), 4: (0x9482, 2)}                      # el fondo: filas de 128 bloques, que se repiten
CERCA = {1: (0x9390, 1), 4: (0x9582, 2)}                      # lo de delante: filas de 256


def w(b, a):
    return b[a] | b[a + 1] << 8


def color(m, c):
    """El color del Spectrum c, en (tinta, papel) del MSX"""
    v = M[m][0x1700 + (c & 127)]
    return v >> 4, v & 15


_B = {}


def bloque(e, n):
    """El bloque n de la etapa e, de 32 x 32; con el bit 7, del reves"""
    if (e, n) not in _B:
        m = "etapa%d" % e
        a, b = BLOQUES[e] + 144 * (n & 127), M[m]
        p = np.unpackbits(np.frombuffer(bytes(b[a:a + 128]), np.uint8).reshape(32, 4), axis=1)
        c = np.array([[color(m, b[a + 128 + 4 * f + k]) for k in range(4)] for f in range(4)])
        if n > 127:
            p, c = p[:, ::-1], c[:, ::-1]
        t = np.array(PAL, np.uint8)[np.where(p, c[:, :, 0].repeat(8, 0).repeat(8, 1), c[:, :, 1].repeat(8, 0).repeat(8, 1))]
        _B[e, n] = t
    return _B[e, n]


def fila(e, y):
    """(donde empieza, bloques) de la fila y de las etapas 2 y 3"""
    a, an = MAPA[e]
    r = M["etapa%d" % e][a + an * y:a + an * y + an]
    return r[0], list(r[1:])


def ancho(e):
    return max(fila(e, y)[0] for y in range(250)) + MAPA[e][1] - 1


def recorrido(e):
    """El mapa entero de las etapas 2 y 3, visto desde arriba; la meta, arriba"""
    an = ancho(e)
    o = np.zeros((250 * 32, an * 32, 3), np.uint8)
    for y in range(250):
        x0, bl = fila(e, y)
        for x in range(an):
            n = bl[x - x0] if 0 <= x - x0 < len(bl) else 0
            o[y * 32:y * 32 + 32, x * 32:x * 32 + 32] = bloque(e, n)
    return o


def tira(e):
    """El de las etapas 1 y 4, de lado: 256 bloques, con el fondo pegado; la meta, a la izquierda"""
    m, (l, nl), (c, nc) = M["etapa%d" % e], LEJOS[e], CERCA[e]
    o = np.zeros(((nl + nc) * 32, 256 * 32, 3), np.uint8)
    for f in range(nl + nc):
        for x in range(256):
            n = m[l + 128 * f + (x & 127)] if f < nl else m[c + 256 * (f - nl) + x]
            o[f * 32:f * 32 + 32, x * 32:x * 32 + 32] = bloque(e, n)
    return o
