#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Los dibujos salen de la ROM; lo demas, del cartucho en marcha y jugado solo con el
teclado; los ruidos sueltos, llamando a su rutina.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import ctypes as ct  # noqa: E402
import numpy as np  # noqa: E402
import mano as M  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None):
        self.m, self.t = m, []

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= 2):
            self.t.append((self.m.cuadro, self.m.indices()))


def ficha(w, k, x0, y0, e=2):
    a = 0x16B8 + 32 * k
    for y in range(16):
        for x in range(16):
            if ROM[a + y + 16 * (x // 8)] >> (7 - x % 8) & 1:
                w.paste((250, 250, 250), (x0 + e * x, y0 + e * y, x0 + e * x + e, y0 + e * y + e))


def fichas():
    w = Image.new("RGB", (9 * 36 + 8, 4 * 36 + 8), (20, 20, 40))
    for k in range(34):
        ficha(w, k, 6 + k % 9 * 36, 6 + k // 9 * 36)
    w.save(os.path.join(CAR, "fichas.png"))


def sprites():
    w = Image.new("RGB", (11 * 36 + 4, 4 * 36 + 4), (0, 0, 0))
    for k in range(44):
        a = 0x1AF8 + 32 * k
        for y in range(16):
            for x in range(16):
                if ROM[a + y + 16 * (x // 8)] >> (7 - x % 8) & 1:
                    x0, y0 = 4 + k % 11 * 36 + 2 * x, 4 + k // 11 * 36 + 2 * y
                    w.paste((230, 230, 230), (x0, y0, x0 + 2, y0 + 2))
    w.save(os.path.join(CAR, "sprites.png"))


EJEMPLOS = [
    ("大三元", "PPP FFF CCC 123m 55p"), ("四喜和", "EEE SSS WWW 234m NN"), ("字一色", "EEE SSS PPP FFF CC"), ("清老頭", "111m 999m 111p 999p 11s"), ("緑一色", "223344s 666s 888s FF"),
    ("大車輪", "223344556677p 88p"), ("九蓮宝燈", "1112345678999m 5m"), ("国士無双", "19m 19p 19s ESWNPFC N"), ("四暗刻", "222m 444p 666p 888s 33m"),
    ("清一色", "123m 345m 678m 999m 22m"), ("純全帯么", "123m 789m 123p 789s 99p"), ("二盃口", "223344m 667788p 11m"), ("混一色", "123m 456m 678m EEE PP"), ("七対子", "1199m 2255p 33s PP EE"),
    ("一気通貫", "123456789m 234p 55s"), ("三色同順", "234m 234p 234s 678m 99p"), ("三色同刻", "222m 222p 222s 456m 99s"), ("三連刻", "222333444m 678p 99s"), ("三暗刻", "222m 555p 777s 456m 99s"),
    ("小三元", "PPP FFF 123m 456p CC"), ("混老頭", "111m 999p EEE 999s NN"), ("全帯么", "123m EEE 789p 111s NN"), ("平和", "234m 567p 345s 678s 99m"), ("断么九", "234m 567p 345s 678s 55m"),
    ("一盃口", "112233m 567p 345s 99m"), ("飜牌", "123m 456p 789s PPP 55m")]


def lee(t):
    r = []
    for g in t.split():
        b = {"m": 0, "p": 9, "s": 18}.get(g[-1])
        r += [dict(zip("PFCESWN", range(27, 34)))[c] for c in g] if b is None else [b + int(c) - 1 for c in g[:-1]]
    return r


def jugadas():
    """Los nombres, dibujados como en la ROM, con una mano de ejemplo que el propio cartucho ha contado."""
    w = Image.new("RGB", (76 * 2 + 14 * 34 + 24, len(EJEMPLOS) * 38 + 8), (20, 20, 40))
    MED["jugadas"] = []
    for i, (n, t) in enumerate(EJEMPLOS):
        f = lee(t)
        assert len(f) == 14, t
        v, j = M.valora(f, 0, 3 if "EEE" not in t else 1, 5 if 5 not in f else 24)
        assert n in dict(j), (n, t, v, j)
        MED["jugadas"].append([n, dict(j)[n], t, v, [list(x) for x in j]])
        k = M.JUGADAS.index(n)
        for c in range(4):
            a = 0x31BA + 32 * ROM[0x3142 + 4 * k + c]
            for y in range(16):
                for x in range(16):
                    if ROM[a + y + 16 * (x // 8)] >> (7 - x % 8) & 1:
                        x0, y0 = 6 + 34 * c + 2 * x, 6 + 38 * i + 2 * y
                        w.paste((110, 230, 130), (x0, y0, x0 + 2, y0 + 2))
        for c, x in enumerate(sorted(f)):
            ficha(w, x, 160 + 34 * c, 6 + 38 * i)
    w.save(os.path.join(CAR, "jugadas.png"))
    print(len(EJEMPLOS), "jugadas")


def menu():
    m = Maquina()
    m.hasta(0x828A, tope=3000)
    m.cuadros(5)
    png(m, "menu")


def una_mano():
    p = J.Partida(nivel=1)
    m, c = p.m, Cinta(p.m)
    p.mira = c
    r = p.mano()
    assert r == "ron", r
    m.hasta(0x81C2, tope=900)
    png(m, "puntos")
    MED["mano"] = [p.manos[0][0], p.manos[0][2], p.golpes]
    t = c.t
    gif([x for x in t if x[0] - t[0][0] < 1500][::2], "empieza")
    gif([x for x in t if t[-1][0] - x[0] < 1100][::2] + [(t[-1][0] + 4, m.indices())], "ron", pausa=2500)


def castigo():
    """Cantar ron con la mano vacia."""
    p = J.Partida(nivel=1)
    m = p.m
    while m.mem[0xE821]:
        m.pulsa("izquierda")
        p.vuelta()
    m.pulsa()
    for _ in range(20):
        p.vuelta()
    c = Cinta(m)
    m.pulsa("izquierda")
    for _ in range(30):
        p.vuelta()
        c()
    m.pulsa("espacio")
    for _ in range(420):
        m.cuadros(1)
        c()
    gif(c.t, "castigo")


def golpe():
    """Quieto en el centro del nivel 4 hasta que le dan."""
    p = J.Partida(nivel=4)
    m, c = p.m, Cinta(p.m)
    while not m.mem[0xE822] & 14:
        p.vuelta()
        c()
    k = m.cuadro
    while m.mem[0xE822] & 14:
        p.vuelta()
        c()
    for _ in range(60):
        p.vuelta()
        c()
    MED["golpe"] = m.cuadro - k
    gif([x for x in c.t if x[0] > k - 240], "golpe")
    p.mira = lambda: None
    while p.b(0xE90B) != 0xFF:
        if not p.vuelta():
            break
    m.hasta(0x81D3, tope=600)
    m.cuadros(3)
    png(m, "game_over")


def sin_ganador():
    p = J.Partida(nivel=1)
    m = p.m
    while m.hasta(0x84CC, J.VUELTA, tope=600) == J.VUELTA:
        m.pulsa()
        if m.mem[0xE90B] < 3:
            m.mem[0xE90B] = 5
    m.cuadros(2)
    png(m, "sin_ganador")


def niveles():
    """Cuatro manos en cada nivel, o las que aguante, tres veces."""
    MED["niveles"] = {}
    for n in range(1, 5):
        r = []
        for a in (0, 11, 23):
            p = J.Partida(nivel=n, antes=a)
            while len(p.manos) < 4:
                x = p.mano()
                if x == "sin martillos" or p.fin_de_letrero() != J.VUELTA:
                    break
            r.append([len(p.manos), sum(q[1] == "ron" for q in p.manos), p.m.w(0xE902) * 10, p.golpes])
            print(n, r[-1], flush=True)
        MED["niveles"][n] = r


def llama(m, pc, vuelve, **reg):
    z = M.Z.in_dll(m.d, "z")
    z.sp -= 2
    m.pw(z.sp, vuelve)
    for k, v in reg.items():
        setattr(z, k, v)
    z.pc = pc


def sonidos():
    p = J.Partida(nivel=1)
    m = p.m
    m.mem[0xE82A] = m.mem[0xE828] = 0
    graba(m, "musica", lambda: m.cuadros(60 * 45))
    p = J.Partida(nivel=1)
    m = p.m
    m.mem[0xE82A] = m.mem[0xE828] = 0
    llama(m, 0xBD81, J.VUELTA, a=0x15)
    m.cuadros(10)
    m.hasta(J.VUELTA)
    for k, n in enumerate(("paso", "salto", "martillazo", "golpe", "recoge")):
        llama(m, 0xBE69, J.VUELTA, c=8 * k)
        graba(m, n, lambda: m.cuadros(80))
        m.hasta(J.VUELTA)


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["fichas", "sprites", "jugadas", "menu", "una_mano", "castigo", "golpe", "sin_ganador", "sonidos", "niveles"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
