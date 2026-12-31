# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Código | 8.615 bytes |
| Datos | 7.769 bytes |
| Instrucciones | 4.128 |
| Comentadas | 1.689, el 40,9 % |
| Rutinas y etiquetas | 408 |
| sha1 del volcado | `5558ba634018b22dcc687a01f9422fe60ea57adc` |

El listado reensambla en **el mismo cartucho, byte a byte**. De los comentarios, 613 están escritos a mano; el resto dicen qué variable, qué registro o qué rutina se toca.

## Cómo cuenta una mano

`cuenta_la_mano` (0xA679) ordena las catorce fichas y hace **una copia por cada pareja que encuentra**. En cada copia prueba si las otras doce son cuatro tríos, luego si son escaleras y tríos, y al final los trece huérfanos. Las jugadas las apunta en 27 bits, y se queda la copia que más vale.

Con `tools/mano.py` se le puede preguntar lo que vale cualquier mano.

## La cinta

Las fichas no son sprites. La cinta es un dibujo de 256 puntos en la memoria que corre **un punto a la derecha** cada vez, bit a bit. Cuando se tira una ficha, se recorta del dibujo con una máscara y baja convertida en sprite.

Cada catorce puntos la cinta se para un rato. **Solo entonces vale el martillazo.**

## Los dados

El blanco del dado son caracteres y los puntos van en un sprite encima. Los que botan siguen una lista de 32 alturas; los que ruedan, dos bits que dicen hacia dónde van.

## El azar

Sale de una cuenta que se baraja con el registro R al empezar la partida y **cada vez que ordenas la mano**.

## Qué se ha comprobado

- Las 26 jugadas y 20.000 manos al azar, preguntadas al cartucho.
- Partidas en los cuatro niveles, con las teclas en nuestro emulador.
- No hemos jugado de dos en dos ni con joystick.
- No está probado en un MSX de verdad.
