# Pai Panic - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Pai Panic** (ASCII, 1983) para MSX, un cartucho de 16 KB.

- **100 %** del binario explicado: 8.615 bytes de código y 7.769 de datos con nombre; ni un byte sin asignar.
- **40,9 %** de las instrucciones comentadas, 408 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las veintiséis jugadas, lo que valen y las que cuenta mal: [LAS JUGADAS](docs/es/LAS-JUGADAS.md).
- `tools/mano.py` le pregunta al cartucho lo que vale una mano cualquiera.
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/PaiPanic-disassembly/es/>
(en inglés: <https://antxiko.github.io/PaiPanic-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `paipanic.rom` (sha1 `5558ba63...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
