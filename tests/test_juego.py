"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import random
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import mano as M  # noqa: E402
import partida as J  # noqa: E402
import reglas as R  # noqa: E402


class Juego(unittest.TestCase):
    def test_lo_que_vale_una_mano(self):
        self.assertEqual(M.valora([0, 8, 9, 17, 18, 26, 27, 28, 29, 30, 31, 32, 33, 33], dora=1), (11, [("国士無双", 10)]))
        self.assertEqual(M.valora([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 18, 18, 18])[0], 0)

    def test_como_las_reglas_salvo_lo_que_sabemos(self):
        z, mal = random.Random(7), 0
        for _ in range(600):
            f, k = R.al_azar(z), (z.randrange(4), z.randrange(4), z.randrange(34))
            mal += M.valora(f, *k)[0] != R.valora(f, *k)[0]
        self.assertLess(mal, 30)

    def test_la_pareja_mas_alta(self):
        """223344 667788 de caracteres: con la pareja baja lo cuenta bien; con la alta, no."""
        f = [1, 1, 2, 2, 3, 3, 5, 5, 6, 6, 7, 7]
        self.assertIn(("二盃口", 3), M.valora([0, 0] + f)[1])
        self.assertIn(("七対子", 2), M.valora(f + [31, 31], viento=2)[1])

    def test_una_mano_en_el_nivel_1(self):
        p = J.Partida(nivel=1)
        self.assertEqual(p.mano(), "ron")
        antes, vale = p.m.w(0xE902), p.manos[0][0]
        p.fin_de_letrero()
        self.assertEqual(p.m.w(0xE902), antes + 100 * vale)


if __name__ == "__main__":
    unittest.main()
