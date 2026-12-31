#!/usr/bin/env python3
"""Jugar, solo con las teclas.

    p = Partida(nivel=1)   elige nivel y se queda al empezar la primera mano
    p.mano()               completa una mano y canta ron; devuelve "ron", "sin ganador" o "sin martillos"

El piloto hace trampas: lee en la memoria las 56 fichas que van a salir y elige con ellas la mano que mas vale. Lo demas son las reglas del
codigo: que ficha queda encima de cada hueco, cuanto tarda en llegar, y por donde van a pasar los dados.
"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import reglas as R  # noqa: E402
from maquina import ROM, Maquina  # noqa: E402

VUELTA = 0x8488
BOTE = ROM[0x126A:0x128A]
CINTA, QUIETA, PASO = 184, 128, 24              # vueltas de hueco a hueco, las que se para la cinta (y vale el boton), y las que anda el jugador


def elige(muro, ronda, viento, dora, cuantas=60):
    """La mano que mas vale con las fichas de este muro."""
    c = collections.Counter(muro)
    g = [("t", x) for x in range(34) if c[x] >= 3] + [("s", x) for x in range(27) if x % 9 < 7 and c[x] and c[x + 1] and c[x + 2]] * 2
    g.sort(key=lambda q: (q[0], q[1]))
    mejor = [0, None]

    def fichas(q):
        return [q[1]] * 3 if q[0] == "t" else [q[1], q[1] + 1, q[1] + 2]

    def baja(i, grupos, usa):
        if len(grupos) == 4:
            f = [x for q in grupos for x in fichas(q)]
            for p in range(34):
                if c[p] - usa[p] >= 2:
                    v = 1 + sum(R.jugadas(p, grupos, f + [p, p], ronda, viento, dora).values())
                    if v > mejor[0]:
                        mejor[:] = [v, sorted(f + [p, p])]
            return
        for k in range(i, len(g)):
            if k > i and g[k] == g[k - 1]:
                continue
            u = usa + collections.Counter(fichas(g[k]))
            if all(c[x] >= n for x, n in u.items()):
                baja(k + 1, grupos + [g[k]], u)
    baja(0, [], collections.Counter())
    par = [x for x in c if c[x] >= 2]
    if len(par) >= 7 and mejor[0] < 3:
        mejor = [3, sorted(par[:7] * 2)]
    return mejor


class Partida:
    def __init__(self, nivel=1, m=None, antes=0):
        m = self.m = m or Maquina()
        self.mira = lambda: None
        self.manos, self.golpes = [], 0
        m.hasta(0x828A, tope=3000)
        m.cuadros(30 + antes)
        for _ in range(nivel - 1):
            m.pulsa("abajo")
            while m.mem[0xE9F0] == _:
                m.cuadros(1)
            m.pulsa()
            m.cuadros(6)
        while m.mem[0xE913] != nivel - 1 or not m.mem[0xE90A]:
            m.cuadros(3)
            m.pulsa("espacio")
            if m.mem[0xE9F0] != nivel - 1:
                m.pulsa("abajo")
        m.hasta(VUELTA, tope=3000)
        m.pulsa()

    def b(self, a, n=1):
        return self.m.mem[a] if n == 1 else [self.m.mem[a + i] for i in range(n)]

    def vuelta(self):
        """Una vuelta del juego. Devuelve False si ha salido del bucle."""
        q = self.m.hasta(VUELTA, 0x8119, tope=600)                   # 8119: donde vuelve la mano
        self.mira()
        return q == VUELTA

    # ------------------------------------------------------------ los dados
    def peligros(self, n=90):
        """Para las proximas n vueltas, donde esta cada dado: {vuelta: [(x, y, margen de lado, margen de alto)]}"""
        r = [[] for _ in range(n)]
        for k in range(2):
            x, f, s = self.b(0xE836 + 3 * k, 3)
            if s & 128:
                t = self.b(0xE80E)
                for v in range(n):
                    t += 1
                    if t == 6:
                        t, x, f = 0, x + (2 if s & 1 else -2), f + (1 if s & 1 else -1)
                    if 0 < x < 240:
                        r[v].append((x, BOTE[f & 31], 11, 13))
            x, y, s = self.b(0xE830 + 3 * k, 3)
            if s & 128:
                t = self.b(0xE80D)
                for v in range(n):
                    t += 1
                    if t == 2:
                        t = 0
                        if s & 64:
                            s -= 1
                            if not s & 64:
                                s = 0x100                             # hacia un lado o hacia el otro: no se sabe
                        elif s & 3 == 0:
                            y += 2
                            if y >= 0x6F:
                                y, s = 0x71, 0xDC
                        elif s < 0x100:
                            x += -2 if s & 4 else 2
                            if s & 1:
                                y -= 2
                    r[v].append((x, y, 13 if s & 3 and s < 0x100 else 9, 15))
        return r

    def donde(self, u, cara):
        return (u >> 2) * 14 + 0 + (u & 3) // 2 * 7 + (u & 1) * 3 + 14 + cara

    def choque(self, u, cara, meta, d, salta=False):
        """En cuantas vueltas le da un dado si va de u a meta (en cuartos) y se queda alli, o si salta ahora."""
        t, ts, paso = self.b(0xE80A), self.b(0xE80B), 0
        for v in range(len(d)):
            t, ts = t + 1, ts + 1
            if t >= 6:
                t = 0
                if salta and not paso and v < 8:
                    paso = 1
                elif u != meta and not paso:
                    cara = int(meta > u)
                    u += 1 if meta > u else -1
            if ts >= 4:
                ts = 0
                paso = (paso + 1) % 16 if paso else 0
            x, yo = self.donde(u, cara), 0x77 - ROM[0x0BF8 + paso]
            for a, y, lx, ly in d[v]:
                if abs(a - x) < lx + 1 and abs(y - yo) < ly + 1:
                    return v
        return 999

    # ------------------------------------------------------------ una mano
    def fin_de_letrero(self):
        """Hasta la mano siguiente."""
        self.m.pulsa()
        for _ in range(4000):
            q = self.m.hasta(VUELTA, 0x828A, tope=2)
            self.mira()
            if q:
                return q
        raise AssertionError("no sigue")

    def quiere(self, falta, u):
        """El hueco al que ir: el de la ficha que antes se pueda coger, y en cuantas vueltas."""
        cinta, mano = self.b(0xE1F0, 16), self.b(0xE3F0, 15)
        t6 = self.b(0xE806)
        parada = t6 >= 4
        falta_para = 256 - t6 + 56 if parada else (14 - self.b(0xE807)) * 4 - t6
        r = []
        for i, f in enumerate(cinta):
            if falta.get(f, 0) <= 0:
                continue
            for a in range(max(1, i - 1), 15):
                if mano[a] != 0xFF and (a == self.b(0xE805) and self.b(0xE803) or mano[a] in self.buenas(mano)):
                    continue
                k = a + 1 - i
                if k == 0 and not parada:
                    continue
                llega = 0 if k == 0 else falta_para + (k - 1) * CINTA
                acaba = 256 - t6 if k == 0 else llega + QUIETA
                for p, cara in ((a + 1, 0), (a - 1, 1)):
                    if not 0 <= p <= 15:
                        continue
                    ando = abs(4 * p - u) * PASO // 4 + 14
                    t = max(ando, llega)
                    if ando < acaba - 6:
                        r.append((t, 4 * p, cara, a, f))
        return sorted(r)

    def buenas(self, mano):
        return self.meta

    def mano(self, meta=None):
        m, b = self.m, self.b
        muro = b(0xE740, 56)
        vale, elegida = meta or elige(muro, b(0xE907), b(0xE908), b(0xE906))
        self.meta = set(elegida or [])
        ini = m.cuadro
        antes = 0
        while True:
            u, cara, est, salto = b(0xE821), b(0xE822) & 1, b(0xE822) & 14, b(0xE820)
            mano = [x for x in b(0xE3F1, 14) if x != 0xFF]
            falta = collections.Counter(elegida)
            falta.subtract(mano)
            if est and not antes:
                self.golpes += 1
            antes = est
            teclas = []
            if not est and not salto:
                d = self.peligros()
                if not +falta and len(mano) == 14:
                    metas = [(0, 0, 0, -1, 0)]
                else:
                    metas = self.quiere(falta, u)
                ve = [(self.choque(u, cara, q[1], d), q) for q in metas]
                quieto = self.choque(u, cara, u, d)
                pone = next((q for c, q in ve if c == 999), None)
                if pone is None and quieto < 45 and self.choque(u, cara, u, d, True) == 999:
                    teclas.append("arriba")
                elif pone is None:
                    pone = next((q for c, q in ve if c > 50), None)
                    if pone is None:                                  # a donde mas tarde en darle uno, lo mas cerca
                        k = max(range(0, 61, 2), key=lambda k: (self.choque(u, cara, k, d), -abs(k - u)))
                        pone = (0, k, cara, 0, 0)
                if pone:
                    _, p, c, a, f = pone
                    if u != p:
                        teclas.append("derecha" if p > u else "izquierda")
                    elif cara != c:
                        teclas.append("derecha" if c else "izquierda")
                    elif a and not b(0xE803) and b(0xE806) >= 4 and b(0xE1F0 + a + 1) == f and falta.get(f, 0) > 0 or a == -1:
                        if b(0xE80F) == 0:
                            teclas.append("espacio")
            m.pulsa(*teclas)
            if not self.vuelta():
                r = m.z.b
                self.manos.append((vale, {0x88: "ron", 0: "sin ganador", 0xFF: "sin martillos"}.get(r, r), m.cuadro - ini, b(0xE90B)))
                m.pulsa()
                return self.manos[-1][1]
