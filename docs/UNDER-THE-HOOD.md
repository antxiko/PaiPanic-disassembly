# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Code | 8,615 bytes |
| Data | 7,769 bytes |
| Instructions | 4,128 |
| Commented | 1,689, 40.9% |
| Routines and labels | 408 |
| sha1 of the dump | `5558ba634018b22dcc687a01f9422fe60ea57adc` |

The listing reassembles into **the same cartridge, byte for byte**. Of the comments, in Spanish, 613 are written by hand; the rest say which variable, register or routine is touched.

## How it counts a hand

`cuenta_la_mano` (0xA679) sorts the fourteen tiles and makes **one copy for each pair it finds**. In each copy it tries whether the other twelve are four triplets, then whether they are runs and triplets, and finally the thirteen orphans. It notes the hands in 27 bits, and keeps the copy worth the most.

With `tools/mano.py` you can ask it what any hand is worth.

## The belt

The tiles are not sprites. The belt is a drawing 256 dots wide in memory that moves **one dot to the right** each time, bit by bit. When you knock a tile down, it is cut out of the drawing with a mask and comes down as a sprite.

Every fourteen dots the belt stops for a while. **Only then does the hammer work.**

## The dice

The white of a die is made of characters and the spots are a sprite on top. The bouncing ones follow a list of 32 heights; the rolling ones, two bits that say where they are going.

## Chance

It comes from a sum that is shuffled with the R register when the game starts and **every time you sort your hand**.

## What has been checked

- The 26 hands and 20,000 random ones, asked to the cartridge.
- Games at all four levels, with the keys on our emulator.
- We have not played with two players or with a joystick.
- It has not been tried on a real MSX.
