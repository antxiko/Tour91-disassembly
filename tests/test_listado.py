"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"cargador": 0x8CA0, "lector": 0x0200, "menu": 0x1000, "etapa1": 0x1200, "etapa2": 0x1200, "etapa3": 0x1200, "etapa4": 0x1200}
CODIGO = list(ORG)


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_dos_caras_se_montan(self):
        """Con los trozos sale el sha256 de las originales. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG) + ("pantalla",):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            for c in "ab":
                self.assertEqual(hashlib.sha256(monta_cinta.monta(d, c)).hexdigest(), monta_cinta.SHA[c])
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in CODIGO:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in CODIGO[1:]:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; TOUR 91 - MSX \(Topo Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_los_recorridos(self):
        """250 filas, y ningun bloque que no exista"""
        for e, tope in ((2, 71), (3, 70)):
            for y in range(250):
                x, b = F.fila(e, y)
                self.assertLess(x, 40)
                self.assertTrue(all((n & 127) < tope for n in b), (e, y))

    def test_el_letrero_de_otro_juego(self):
        self.assertIn(b"ZONA 0", F.M["menu"][0x19C5:0x1A05])

    def test_el_titulo_equivocado(self):
        """La etapa final guarda el titulo de la de subida"""
        self.assertIn(b"CLASIFICACION SUBIDA", F.M["etapa4"])
        self.assertIn(b"CLASIFICACION SUBIDA", F.M["etapa3"])

    def test_la_misma_musica(self):
        r = bytes(F.M["menu"][0x5588:0x5659])
        for m, a in (("etapa1", 0xA4AE), ("etapa2", 0x84C7), ("etapa3", 0x8720), ("etapa4", 0xA2E4)):
            self.assertEqual(len(r), 209)
            self.assertEqual(sum(x != y for x, y in zip(r, F.M[m][a:a + 209])) < 40, True, m)


if __name__ == "__main__":
    unittest.main()
