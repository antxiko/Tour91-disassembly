#!/usr/bin/env python3
"""Las dos caras de la cinta (dos TSX), en las dos direcciones. La cara A lleva el menu y las etapas 1 y 2; la B, la 3 y la 4.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              cargador.raw  0x8CA0  busca la RAM y copia el lector a 0x0200
              lector.raw    0x0200  un trozo del cargador que se muda ahi: lee las etapas y las lanza
              pantalla.raw  0x4000  la pantalla de carga, como las del Spectrum
              menu.raw      0x1000  el menu, en dos bloques seguidos
              etapa1.raw .. etapa4.raw  0x1200  cada etapa, tres bloques seguidos
            delante de cada parte hay un bloque de un byte: su numero
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta_*.json a las dos caras enteras, y mira que su sha256 es el de las originales
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = {"a": "e8abb02b85e397f0cb1d779b2df08937d970dee7f1953c034a426375657736c4", "b": "14a9db740eda4a37696f742df33f13dd8ed4dce07641d012ceb9d282e43e5f25"}
NOMBRES = {4: b"\xEA" * 10 + b"Tour91", 6: b"\xD0" * 10 + b"Tour91"}
CABECERA = struct.pack("<HHH", 0x8CA0, 0x942A, 0x8CA0)
LECTOR = 0x01A7, 0x0788                                     # donde va, dentro del cargador, lo que se copia a 0x0200: lector.asm
NUMEROS = {"a": {8: 5, 10: 0, 13: 1, 17: 2}, "b": {4: 3, 8: 4}}
ETAPA = (0, 0x2E00), (0x2E00, 0x6E00), (0x6E00, None)
TROZOS = {"a": dict([(9, ("pantalla", 0, None)), (11, ("menu", 0, 0x3000)), (12, ("menu", 0x3000, None))] + [(k + i, ("etapa%d" % n,) + t) for k, n in ((14, 1), (18, 2)) for i, t in enumerate(ETAPA)]),
          "b": dict((k + i, ("etapa%d" % n,) + t) for k, n in ((5, 3), (9, 4)) for i, t in enumerate(ETAPA))}
CARAS = {"a": range(4, 21), "b": range(4, 12)}


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques(c):
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta_" + c, "block%02d.raw" % n) for n in CARAS[c]}


def todos():
    """Los de las dos caras, seguidos"""
    return list(bloques("a").values()) + list(bloques("b").values())


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    sale = {}
    for c in CARAS:
        b = bloques(c)
        if c == "a":
            for n, x in NOMBRES.items():
                assert b[n] == x, n
            assert b[7][:6] == CABECERA
            sale["cargador"] = b[7][6:]
        for n, (m, x, _y) in TROZOS[c].items():
            assert b[n] == cierra(0xFF, b[n][1:-1]), n
            assert len(sale.get(m, b"")) == x
            sale[m] = sale.get(m, b"") + b[n][1:-1]
        for n, q in NUMEROS[c].items():
            assert b[n] == cierra(0xFF, bytes([q])), n
    sale["lector"] = sale["cargador"][slice(*LECTOR)]
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d, c):
    def r(m):
        return lee(d, m + ".bin")
    datos = {n: cierra(0xFF, bytes([q])) for n, q in NUMEROS[c].items()}
    datos.update({n: cierra(0xFF, r(m)[x:y]) for n, (m, x, y) in TROZOS[c].items()})
    if c == "a":
        assert r("lector") == r("cargador")[slice(*LECTOR)], "lector.asm no es lo que cargador.asm copia a 0x0200"
        datos.update(NOMBRES)
        with open(os.path.join(RAIZ, "src", "autoejecutable.bas"), encoding="ascii") as h:
            datos[5] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
        datos[7] = CABECERA + r("cargador")
    with open(os.path.join(RAIZ, "src", "cinta_%s.json" % c), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    mal = 0
    for c in CARAS:
        t = monta(sys.argv[2], c)
        h = hashlib.sha256(t).hexdigest()
        print("  cara %s: %d bytes  %s  %s" % (c.upper(), len(t), h, "IDENTICA a la original" if h == SHA[c] else "DISTINTA"))
        mal += h != SHA[c]
    return mal


if __name__ == "__main__":
    sys.exit(main())
