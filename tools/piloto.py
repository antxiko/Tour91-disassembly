"""Un piloto que solo usa teclas. En las etapas de lado cambia de pedal a su ritmo; en las vistas desde arriba sigue el camino mas corto por la carretera, sacado del mapa."""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

# donde estan, en cada etapa: columna, linea, rumbo, velocidad, relojes y tu puesto
VAR = {2: dict(x=0x2B97, y=0x2B9A, r=0x1F23, v=0x1F24, reloj=0x1C86, avance=0x1F28), 3: dict(x=0x2B51, y=0x2B54, r=0x1E49, v=0x1E4A, reloj=0x1B7A, avance=0x1E4E, puesto=0x3B25)}
RUMBOS = [12, 13, 14, 15, 0, 1, 2, 3, 4]                       # de la izquierda a la derecha
ENDEREZA = {5: 4, 1: 0, 11: 12, 15: 0}                         # en los llanos, sin tocar nada
_V = {}


def carretera(e):
    """Las casillas por las que se puede ir: las que llevan el brillo del Spectrum"""
    m, an = F.M["etapa%d" % e], F.ancho(e)
    o = np.zeros((1000, an * 4), bool)
    for y in range(250):
        x0, bl = F.fila(e, y)
        for x in range(an):
            n = bl[x - x0] if 0 <= x - x0 < len(bl) else 0
            a = F.BLOQUES[e] + 144 * (n & 127) + 128
            c = np.array(list(m[a:a + 16])).reshape(4, 4) & 0x40 > 0
            o[4 * y:4 * y + 4, 4 * x:4 * x + 4] = c[:, ::-1] if n > 127 else c
    return o


def valor(e, margen=1):
    """Cuantas vueltas faltan desde cada media casilla y cada rumbo, a toda velocidad"""
    if (e, margen) in _V:
        return _V[e, margen]
    m, s = F.M["etapa%d" % e], lambda v: v - 256 * (v > 127)
    mov = [(s(m[VAR[e]["avance"] + 96 + 2 * r]) // 16, s(m[VAR[e]["avance"] + 97 + 2 * r]) // 16) for r in RUMBOS]
    cuesta = [2 if e == 3 and r % 2 else 1 for r in RUMBOS]   # en la subida, los rumbos impares andan el doble, una vuelta de cada dos
    c = carretera(e)
    for _ in range(margen):
        d = c.copy()
        d[1:] &= c[:-1]
        d[:-1] &= c[1:]
        d[:, 1:] &= c[:, :-1]
        d[:, :-1] &= c[:, 1:]
        c = d
    s = c.repeat(2, 0).repeat(2, 1)
    al, an = s.shape
    v = np.full((9, al, an), 65535, np.uint16)
    meta = s.copy()
    meta[2 * 25:] = False                                     # la linea 14 de la vista, mas las once de la bici
    v[:, meta] = 0
    cola = {0: [[np.nonzero(v[r] == 0)] for r in range(9)]}
    k = 0
    while cola:
        if k not in cola:
            k += 1
            if k > max(cola):
                break
            continue
        fr = cola.pop(k)
        for r in range(9):
            if not fr[r]:
                continue
            y, x = np.concatenate([a for a, _ in fr[r]]), np.concatenate([b for _, b in fr[r]])
            q = v[r, y, x] == k
            y, x = np.unique(np.stack((y[q], x[q])), axis=1) if q.any() else (y[:0], x[:0])
            y, x, c = y - mov[r][1], x - mov[r][0], k + cuesta[r]
            q = (y >= 0) & (y < al) & (x >= 0) & (x < an)
            y, x = y[q], x[q]
            q = s[y, x]
            y, x = y[q], x[q]
            for a in (r - 1, r, r + 1):
                if 0 <= a < 9:
                    q = v[a, y, x] > c
                    if not q.any():
                        continue
                    v[a, y[q], x[q]] = c
                    cola.setdefault(c, [[] for _ in range(9)])[a].append((y[q], x[q]))
    _V[e, margen] = v, mov
    return v, mov


def conduce(g, e, vueltas=4000, cada=None, camara=None):
    """Sigue el camino hasta la meta; llama a cada(g) en cada vuelta"""
    mapas = [valor(e, k) for k in ((1, 0) if e == 2 else (2, 1, 0))]
    v, mov = mapas[0]
    q, m = VAR[e], g.mem
    al, an = v.shape[1:]
    for k in range(vueltas):
        if g.pc != P.VUELTA[e]:
            P.cuadros(g, 400, P.VUELTA[e])
        if m[q["reloj"]] == 0 and k > 5:
            return k
        x = 2 * (g.w(q["x"]) + 11) + (m[q["x"] - 1] >> 7)
        y = 2 * (g.w(q["y"]) + 11) + (m[q["y"] - 1] >> 7)
        r = m[q["r"]] & 15
        t = ["Q"]
        if r in RUMBOS:
            i = RUMBOS.index(r)
            for v, mov in mapas:                              # primero con margen; si no hay por donde, mas justo
                op = []
                for a, tecla in ((0, ()), (-1, ("O",)), (1, ("P",))):
                    j = i + a
                    if a == 0 and e == 2 and r in ENDEREZA:
                        j = RUMBOS.index(ENDEREZA[r])
                    if 0 <= j < 9:
                        yy, xx = y + mov[j][1], x + mov[j][0]
                        if 0 <= yy < al and 0 <= xx < an:
                            op.append((int(v[j, yy, xx]) + (2 if e == 3 and RUMBOS[j] % 2 else 1), abs(a), tecla))
                b = min(op) if op else (65535, 0, ())
                if b[0] < 65535:
                    break
            t += b[2]
        else:
            t += ("O",) if r < 8 else ("P",)
        g.pulsa(*t)
        if cada:
            cada(g)
        else:
            P.cuadros(g, 1)
        (camara or P).cuadros(*(() if camara else (g,)), 400, P.VUELTA[e])
    return None


RELOJ = {1: 0x1852, 2: 0x1C86, 3: 0x1B7A, 4: 0x1B49}


def pedalea(g, e, ritmo=2, tope=60000, cada=None):
    """Las etapas de lado: izquierda y derecha por turnos en la 1; el fuego en la 4. Hasta la meta"""
    t = 0
    for _ in range(tope // ritmo):
        g.pulsa(*((("O",) if t else ("P",)) if e == 1 else (("espacio",) if t else ())))
        t ^= 1
        for _ in range(ritmo):
            P.cuadros(g, 1)
            if cada:
                cada(g)
        if not g.mem[RELOJ[e]]:
            g.pulsa()
            return True
    return False


def hasta_correr(g, e, tope=400):
    """Pasa las pantallas que haya, leyendo la cinta si hace falta, hasta que se corra la etapa e"""
    for _ in range(tope):
        for t, n in (((), 14), (("N",), 6)):                    # la N pasa a la prueba siguiente, y vale de "cualquier tecla"
            g.pulsa(*t)
            if P.cuadros(g, n, P.VUELTA[e]) and g.mem[RELOJ[e]] and _etapa(g) == e:
                g.pulsa()
                return True
    return False


def _etapa(g):
    """Cual esta en la memoria, por lo que hay en su entrada"""
    for e in (1, 2, 3, 4):
        if bytes(g.mem[0x1200:0x1206]) == bytes(F.M["etapa%d" % e][0x1200:0x1206]):
            return e
    return None


def corre(g, e, ritmo=2, cada=None):
    return pedalea(g, e, ritmo, cada=cada) if e in (1, 4) else conduce(g, e)


def tour(ritmo=2, cuenta=None):
    """El Tour entero, desde el menu y solo con teclas. Devuelve la maquina, en el podio"""
    g = P.menu()
    g.pulsa("0")
    P.cuadros(g, 10)
    g.pulsa()
    for e in (1, 2, 3, 4):
        assert hasta_correr(g, e), e
        r = corre(g, e, ritmo)
        if cuenta:
            cuenta(g, e, r)
    return g
