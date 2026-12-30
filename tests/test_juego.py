"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

import numpy as np

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402
import piloto as L  # noqa: E402
import sonidos as S  # noqa: E402


def vista(g):
    return np.array(pantalla.pinta(g.vram, g.vr).convert("RGB"))


class Recorridos(unittest.TestCase):
    def test_desde_arriba_punto_a_punto(self):
        """Lo que pinta el juego en las etapas 2 y 3, contra el mapa de la web: solo sobran los corredores y los adornos"""
        for e, x0, ancho in ((2, 64, 192), (3, 0, 192)):
            g = E.ya(e)
            q = L.VAR[e]
            for _ in range(4):
                g.pulsa()
                P.cuadros(g, 1)
                P.cuadros(g, 400, P.VUELTA[e])
            x, y = g.w(q["x"]), g.w(q["y"])
            t = F.recorrido(e)[y * 8:y * 8 + 176, x * 8:x * 8 + 192]
            v = vista(g)
            mejor = min((v[:176 - 8 * dy, x0 + 8 * dx:x0 + 192] != t[8 * dy:176, :192 - 8 * dx]).any(axis=2).mean() for dx in range(3) for dy in range(3))
            self.assertLess(mejor, 0.12, e)


class Contrarreloj(unittest.TestCase):
    def test_el_ritmo(self):
        """Cambiar de pedal cada siete cuadros llega al tope; cada ocho, no"""
        for ritmo, tope in ((7, 127), (8, 96), (10, 80)):
            g = P.carrera(1)
            L.pedalea(g, 1, ritmo, tope=5000)
            self.assertLessEqual(abs(g.mem[0x1DC7] - tope), 1, ritmo)

    def test_los_dos_a_la_vez_no_valen(self):
        g = P.carrera(1)
        g.pulsa("O", "P")
        P.cuadros(g, 400)
        self.assertLess(g.mem[0x1DC7], 40)

    def test_el_reloj_va_despacio(self):
        g = P.carrera(1)
        a = g.cuadros
        self.assertTrue(L.pedalea(g, 1, 6))
        real, marca = (g.cuadros - a) / 50, g.w(0x1864)
        self.assertAlmostEqual(marca, 121, delta=4)
        self.assertGreater(real, 1.5 * marca)
        self.assertEqual(g.mem[0x345D], 0)                    # y gana


class DesdeArriba(unittest.TestCase):
    def test_se_acaban_con_las_teclas(self):
        for e, tope in ((2, 1100), (3, 1200)):
            g = P.carrera(e)
            self.assertLess(L.conduce(g, e), tope)

    def test_se_endereza_sola(self):
        """En los llanos; en la subida, no"""
        for e, queda in ((2, 0), (3, 1)):
            g = P.carrera(e)
            q = L.VAR[e]
            for t in [("Q",)] * 16 + [("Q", "P")] + [("Q",)] * 3:
                g.pulsa(*t)
                P.cuadros(g, 1)
                P.cuadros(g, 400, P.VUELTA[e])
            self.assertEqual(g.mem[q["r"]], queda, e)

    def test_el_choque(self):
        for dx, v in ((8, 44), (12, 60)):
            g = P.carrera(2)
            q, m = L.VAR[2], g.mem
            for _ in range(20):
                g.pulsa("Q")
                P.cuadros(g, 1)
                P.cuadros(g, 400, P.VUELTA[2])
            g.pulsa()
            for j in range(12):
                x, y = (g.w(q["x"]) + dx, g.w(q["y"]) + 9) if j == 0 else (3, 900)
                a = 0x40CB + 14 * j
                m[a], m[a + 1], m[a + 2], m[a + 3] = x & 255, x >> 8, y & 255, y >> 8
            P.cuadros(g, 1)
            P.cuadros(g, 400, P.VUELTA[2])
            self.assertEqual(m[q["v"]], v)

    def test_fuera_de_la_carretera_te_caes(self):
        for teclas, cae in ((("Q", "P"), True), (("Q",), False)):
            g = P.carrera(2)
            for _ in range(40):
                g.pulsa(*teclas)
                P.cuadros(g, 10)
                if not g.mem[L.RELOJ[2]]:
                    break
            self.assertEqual(not g.mem[L.RELOJ[2]], cae)


class Final(unittest.TestCase):
    def test_gana_el_tour_y_el_dibujo_no(self):
        g = E.etapa_final([300, 400, 460, 520, 580, 640, 700, 760, 302], 2)
        t = [g.w(0x100F + 2 * k) for k in range(9)]
        self.assertEqual(min(t), t[8])                        # en la lista, el primero
        self.assertEqual(g.mem[0x3D1F], 1)                    # y en el dibujo, el segundo

    def test_con_ventaja_no_falla(self):
        for p in (0, 1, 2, 6):
            g = E.podio(p)
            t = [g.w(0x100F + 2 * k) for k in range(9)]
            self.assertEqual((sorted(t).index(t[8]), g.mem[0x3D1F]), (p, p))

    def test_el_prot7(self):
        self.assertEqual(bytes(E.podio(6).mem[0x4629:0x4631]), b"EL PROT7")


class Menu(unittest.TestCase):
    def test_el_primero_que_eliges_sale_de_los_mejores(self):
        g = E.fichas()
        quien = g.mem[0x2D20]                                 # el de la primera ficha
        P.toca(g, "espacio", n=12, luego=900)
        P.toca(g, "X", n=12, luego=600)
        for a in (0x1069, 0x1075, 0x107D, 0x1089):
            self.assertIn(quien, list(g.mem[a:a + 4]))


class Musica(unittest.TestCase):
    def test_la_vuelta(self):
        self.assertEqual(S.vuelta_de_cada_voz(), [6720] * 3)


if __name__ == "__main__":
    unittest.main()
