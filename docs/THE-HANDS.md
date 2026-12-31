# The hands

![the hands](imagenes/jugadas.png)

*The names, just as they are drawn in the ROM, and an example of each. All of them were counted by the cartridge itself.*

Each point is 1,000 on the score. All the ones you have add up, plus **always 1**, for not having taken tiles from anyone (門前清).

| Hand | What it is | Worth |
|---|---|---|
| 大三元 | Triplets of the three dragons | 10 |
| 四喜和 | The four winds | 10 |
| 字一色 | Only dragons and winds | 10 |
| 清老頭 | Only ones and nines | 10 |
| 緑一色 | Only green tiles | 10 |
| 大車輪 | 2 to 8 of circles, two of each | 10 |
| 九蓮宝燈 | 1112345678999 of one suit and one more | 10 |
| 国士無双 | The thirteen orphans | 10 |
| 四暗刻 | Four triplets | 10 |
| 清一色 | A single suit | 6 |
| 純全帯么 | A 1 or a 9 in every group | 3 |
| 二盃口 | Two equal runs, twice | 3 |
| 混一色 | A single suit, with dragons or winds | 3 |
| 七対子 | Seven pairs | 2 |
| 一気通貫 | 1 to 9 of one suit | 2 |
| 三色同順 | The same run in all three suits | 2 |
| 三色同刻 | The same triplet in all three suits | 2 |
| 三連刻 | Three triplets in a row | 2 |
| 三暗刻 | Three triplets | 2 |
| 小三元 | Two dragon triplets and a pair of the other | 2 |
| 混老頭 | Only ones, nines, dragons and winds | 2 |
| 全帯么 | A 1, a 9, a dragon or a wind in every group | 2 |
| 平和 | Four runs | 1 |
| 断么九 | No ones, nines, dragons or winds | 1 |
| 一盃口 | Two equal runs | 1 |
| 飜牌 | Triplet of dragons or of your wind | 1 each |
| ドラ | The dora | 1 per tile |

Two winds count: the one of the round and your own. They change with every hand.

## The ones it gets wrong

We wrote the same rules in a different way and compared **20,000 random hands** with what the cartridge says. 19,562 agree. The others are nearly all because of this:

**一盃口, two equal runs.** The game only compares groups that end up next to each other. Sometimes a triplet falls in between, and it misses the hand. It happened in 423 hands. For example, 111 456 456 of characters, a triplet of winds and a pair.

**二盃口, two equal runs, twice.** Those hands are also seven pairs. The game tries one pair after another, and at the seventh, **without looking any further, it says seven pairs**. If the right pair is the highest one, you lose 1,000 points.

Just once in the 20,000 it also missed a run from 1 to 9.

## How to play it

You need a lot of luck for a 10, but **four triplets** (四暗刻) is within reach here, because you can keep tiles and swap them. Our program, which cheats by looking at which tiles are going to come, did this in three games per level, of four hands at most:

| Level | Hands won | Best game | Blows taken |
|---|---|---|---|
| 1 | 4/4, 4/4, 3/4 | 74,560 | 0, 2, 0 |
| 2 | 3/4, 4/4, 4/4 | 68,560 | 5, 3, 4 |
| 3 | 4/4, 1/2, 3/4 | 67,560 | 8, 7, 4 |
| 4 | 2/3, 2/3, 1/2 | 36,370 | 8, 8, 7 |
