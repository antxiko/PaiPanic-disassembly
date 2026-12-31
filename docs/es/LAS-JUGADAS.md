# Las jugadas

![las jugadas](../imagenes/jugadas.png)

*Los nombres, tal como están dibujados en la ROM, y una mano de ejemplo de cada una. Todas las ha contado el propio cartucho.*

Cada punto son 1.000 en el marcador. Se suman todas las que tengas, y además **1 siempre**, por no haber robado fichas a nadie (門前清).

| Jugada | Qué es | Vale |
|---|---|---|
| 大三元 | Tríos de los tres dragones | 10 |
| 四喜和 | Los cuatro vientos | 10 |
| 字一色 | Solo dragones y vientos | 10 |
| 清老頭 | Solo unos y nueves | 10 |
| 緑一色 | Solo fichas verdes | 10 |
| 大車輪 | Del 2 al 8 de círculos, dos de cada | 10 |
| 九蓮宝燈 | 1112345678999 de un palo y otra más | 10 |
| 国士無双 | Los trece huérfanos | 10 |
| 四暗刻 | Cuatro tríos | 10 |
| 清一色 | Un solo palo | 6 |
| 純全帯么 | Un 1 o un 9 en todos los grupos | 3 |
| 二盃口 | Dos veces dos escaleras iguales | 3 |
| 混一色 | Un solo palo, con dragones o vientos | 3 |
| 七対子 | Siete parejas | 2 |
| 一気通貫 | Del 1 al 9 de un palo | 2 |
| 三色同順 | La misma escalera en los tres palos | 2 |
| 三色同刻 | El mismo trío en los tres palos | 2 |
| 三連刻 | Tres tríos seguidos | 2 |
| 三暗刻 | Tres tríos | 2 |
| 小三元 | Dos tríos de dragones y la pareja del otro | 2 |
| 混老頭 | Solo unos, nueves, dragones y vientos | 2 |
| 全帯么 | Un 1, un 9, un dragón o un viento en todos los grupos | 2 |
| 平和 | Cuatro escaleras | 1 |
| 断么九 | Ni unos, ni nueves, ni dragones, ni vientos | 1 |
| 一盃口 | Dos escaleras iguales | 1 |
| 飜牌 | Trío de dragones o de tu viento | 1 cada uno |
| ドラ | El dora | 1 por ficha |

Los vientos que valen son dos: el de la ronda y el tuyo. Cambian en cada mano.

## Las que cuenta mal

Hemos escrito las mismas reglas de otra manera y hemos comparado **20.000 manos al azar** con lo que dice el cartucho. Coinciden 19.562. Las otras son casi todas por esto:

**一盃口, dos escaleras iguales.** El juego solo compara los grupos que le quedan uno al lado del otro. A veces cae un trío en medio, y no la ve. Pasó en 423 manos. Por ejemplo, 111 456 456 de caracteres, un trío de vientos y una pareja.

**二盃口, dos veces dos escaleras iguales.** Esas manos son también siete parejas. El juego prueba una pareja detrás de otra, y a la séptima, **sin mirar más, dice que son siete parejas**. Si la pareja buena es la más alta, pierde 1.000 puntos.

Solo una vez entre las 20.000 se le escapó también una escalera del 1 al 9.

## Cómo jugarla

Hace falta mucha suerte para una de 10, pero **cuatro tríos** (四暗刻) es asequible aquí, porque puedes ir guardando y cambiando. Nuestro programa, que hace trampas y mira qué fichas van a salir, hizo esto en tres partidas por nivel, de cuatro manos como mucho:

| Nivel | Manos ganadas | Mejor partida | Golpes recibidos |
|---|---|---|---|
| 1 | 4/4, 4/4, 3/4 | 74.560 | 0, 2, 0 |
| 2 | 3/4, 4/4, 4/4 | 68.560 | 5, 3, 4 |
| 3 | 4/4, 1/2, 3/4 | 67.560 | 8, 7, 4 |
| 4 | 2/3, 2/3, 1/2 | 36.370 | 8, 8, 7 |
