# Pai Panic - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Pai Panic** (ASCII, 1983) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 8,615 bytes of code and 7,769 of named data; not one byte unassigned.
- **40.9 %** of the instructions commented, 408 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The twenty-six hands, what they are worth and the ones it miscounts: [THE HANDS](docs/THE-HANDS.md).
- `tools/mano.py` asks the cartridge what any hand is worth.
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/PaiPanic-disassembly/>
(in Spanish: <https://antxiko.github.io/PaiPanic-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `paipanic.rom` (sha1 `5558ba63...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
