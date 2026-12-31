#!/usr/bin/env python3
"""Lo que vale una mano, preguntado al propio cartucho: se ejecuta A679 con las catorce fichas puestas.

    valora([0, 1, 2, ...], ronda=0, viento=0, dora=33)  ->  (total, [(jugada, cuanto vale)])

Fichas: 0 a 8 caracteres, 9 a 17 circulos, 18 a 26 bambues, 27 blanco, 28 verde, 29 rojo, 30 a 33 este, sur, oeste y norte."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ctypes as ct  # noqa: E402
from maquina import Maquina  # noqa: E402


class Z(ct.Structure):
    _fields_ = [(k, ct.c_uint16) for k in ("pc", "sp", "ix", "iy")] + [(k, ct.c_uint8) for k in "afbcdehl"]


JUGADAS = ["大三元", "四喜和", "字一色", "清老頭", "緑一色", "大車輪", "九蓮宝燈", "国士無双", "四暗刻", "清一色", "純全帯么", "二盃口", "混一色", "七対子", "一気通貫",
           "三色同順", "三色同刻", "三連刻", "三暗刻", "小三元", "混老頭", "全帯么", "平和", "断么九", "一盃口", "飜牌", "ドラ"]
CUENTA, MEJOR = 0xA679, 0xAD8E                                      # la rutina, y donde ya ha elegido la pareja que mas vale
_m = [None, None]


def maquina():
    if not _m[0]:
        m = _m[0] = Maquina()
        m.hasta(0x828A, tope=3000)                                  # el menu
        _m[1] = m.guarda()
    return _m


def cruda(fichas, ronda=0, viento=0, dora=33):
    """(lo que vale, los cuatro bytes de jugadas)"""
    m, e = maquina()
    m.recupera(e)
    for i, f in enumerate(fichas):
        m.mem[0xE3F1 + i] = f
    m.mem[0xE907], m.mem[0xE908], m.mem[0xE906] = ronda, viento, dora
    z = Z.in_dll(m.d, "z")
    z.pc = CUENTA
    assert m.hasta(MEJOR, tope=600) == MEJOR
    p = z.h << 8 | z.l
    return z.c, bytes(m.mem[p + i] for i in range(4)) if z.c else bytes(4)


def nombres(b):
    r = []
    for i, n in enumerate(JUGADAS):
        if b[i // 8] >> (7 - i % 8) & 1:
            v = 10 if i <= 8 else 6 if i == 9 else 3 if i <= 12 else 2 if i <= 21 else 1
            if n == "飜牌":
                v = b[3] >> 2 & 7
            if n == "ドラ":
                v = (b[3] & 3) + 1
            r.append((n, v))
    return r


def valora(*a, **k):
    t, b = cruda(*a, **k)
    return t, nombres(b)
