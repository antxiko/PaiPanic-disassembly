#!/usr/bin/env python3
"""Las mismas jugadas, contadas de otra manera: se prueban todas las formas de partir la mano y se queda la que mas vale.
Sirve para saber si el cartucho se equivoca.   Uso: reglas.py [cuantas manos]"""
import collections
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
VERDES = {19, 20, 21, 23, 25, 28}
EXTREMOS = {0, 8, 9, 17, 18, 26} | set(range(27, 34))


def partes(c, n):
    """Todas las formas de sacar n grupos de la cuenta c."""
    if not n:
        return [[]]
    i = next((k for k in range(34) if c[k]), None)
    r = []
    if c[i] >= 3:
        c[i] -= 3
        r += [[("t", i)] + x for x in partes(c, n - 1)]
        c[i] += 3
    if i < 27 and i % 9 < 7 and c[i + 1] and c[i + 2]:
        for k in range(3):
            c[i + k] -= 1
        r += [[("s", i)] + x for x in partes(c, n - 1)]
        for k in range(3):
            c[i + k] += 1
    return r


def jugadas(p, g, f, ronda, viento, dora):
    """Las de una forma de partirla: la pareja p y los grupos g (None: siete parejas)."""
    j, u = {}, set(f)
    palos = {x // 9 for x in u if x < 27}
    honor = any(x > 26 for x in u)
    t = [x for k, x in g or [] if k == "t"]
    s = [x for k, x in g or [] if k == "s"]
    if g is None:
        j["七対子"] = 2
    if not palos:
        j["字一色"] = 10
    if len(palos) == 1:
        j.update({"混一色": 3} if honor else {"清一色": 6})
    if 28 in u and u <= VERDES:
        j["緑一色"] = 10
        j.pop("混一色", 0)
    if not u & EXTREMOS:
        j["断么九"] = 1
    if u <= EXTREMOS and palos:
        j.update({"混老頭": 2} if honor else {"清老頭": 10})
    if g is not None:
        if u == set(range(9, 18)) - {9, 17} and len(s) == 4 and all(v == 2 for v in collections.Counter(f).values()):
            j["大車輪"] = 10
        if len(palos) == 1 and not honor:
            b = min(palos) * 9
            c = collections.Counter(f)
            if all(c[b + k] >= (3 if k in (0, 8) else 1) for k in range(9)):
                j["九蓮宝燈"] = 10
                j.pop("清一色")
        if {27, 28, 29} <= set(t):
            j["大三元"] = 10
        elif len({27, 28, 29} & set(t)) == 2 and p in (27, 28, 29):
            j["小三元"] = 2
        if len([x for x in t + [p] if x > 29]) == 4:
            j["四喜和"] = 10
        if len(t) == 4:
            j["四暗刻"] = 10
        if len(t) == 3:
            j["三暗刻"] = 2
        for x in s:
            if x < 9 and x + 9 in s and x + 18 in s:
                j["三色同順"] = 2
            if x % 9 == 0 and x + 3 in s and x + 6 in s:
                j["一気通貫"] = 2
        for x in t:
            if x < 9 and x + 9 in t and x + 18 in t:
                j["三色同刻"] = 2
            if x < 27 and x % 9 < 7 and x + 1 in t and x + 2 in t:
                j["三連刻"] = 2
        if len(s) == 4:
            j["平和"] = 1
        d = sum(v // 2 for v in collections.Counter(s).values())
        if d and "大車輪" not in j:
            j.update({"二盃口": 3} if d == 2 else {"一盃口": 1})
        if all(x in EXTREMOS for x in t + [p]) and all(x % 9 in (0, 6) for x in s) and s:
            j.update({"全帯么": 2} if honor else {"純全帯么": 3})
        if "大三元" not in j:
            y = sum((x in (27, 28, 29)) + (x == 30 + ronda) + (x == 30 + viento) for x in t)
            if y:
                j["飜牌"] = y
    if f.count(dora):
        j["ドラ"] = f.count(dora)
    return j


def valora(f, ronda=0, viento=0, dora=33):
    c = collections.Counter(f)
    if c == collections.Counter({0, 8, 9, 17, 18, 26, 27, 28, 29, 30, 31, 32, 33}) + collections.Counter([x for x in c if c[x] == 2]) and len(c) == 13:
        return 11 + 0 * dora, {"国士無双": 10}
    r = []
    for p in range(34):
        if c[p] >= 2:
            d = [c[k] - 2 * (k == p) for k in range(34)]
            r += [jugadas(p, g, f, ronda, viento, dora) for g in partes(d, 4)]
    if len(c) == 7 and all(v == 2 for v in c.values()):
        r.append(jugadas(None, None, f, ronda, viento, dora))
    if not r:
        return 0, {}
    j = max(r, key=lambda x: sum(x.values()))
    return 1 + sum(j.values()), j


def al_azar(z):
    """Una mano completa, a veces de un solo palo para que salgan las raras."""
    while True:
        base = z.choice([None, None, 0, 9, 18])
        def ficha(seg):
            if base is not None and z.random() < .8:
                return base + z.randrange(7 if seg else 9)
            return z.randrange(3) * 9 + z.randrange(7) if seg else z.randrange(34)
        f = []
        for _ in range(4):
            if z.random() < .5:
                x = ficha(1)
                f += [x, x + 1, x + 2]
            else:
                f += [ficha(0)] * 3
        f += [ficha(0)] * 2
        if max(collections.Counter(f).values()) <= 4:
            z.shuffle(f)
            return f


if __name__ == "__main__":
    import mano
    z, mal, n = random.Random(1983), collections.Counter(), int(sys.argv[1]) if len(sys.argv) > 1 else 20000
    ej = {}
    for _ in range(n):
        f, k = al_azar(z), (z.randrange(4), z.randrange(4), z.randrange(34))
        a, ja = mano.valora(f, *k)
        b, jb = valora(f, *k)
        if a != b:
            q = (tuple(x for x in ja if x[0] not in jb or jb[x[0]] != x[1]), tuple(x for x in jb.items() if x not in ja))
            mal[q] += 1
            ej.setdefault(q, (sorted(f), k, a, b))
    print("%d manos, %d distintas" % (n, sum(mal.values())))
    for q, v in mal.most_common(30):
        print(v, "cartucho", q[0], "reglas", q[1], ej[q])
