#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Pai Panic'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/PaiPanic-disassembly'
SHA1 = '5558ba634018b22dcc687a01f9422fe60ea57adc'
TAM = 16384
CODIGO = 8615
DATOS = 7769
RUTINAS = 408
INSTRUCCIONES = 4128
COMENTARIOS = 1689


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Pai Panic</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Pai Panic</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Pai Panic - desensamblado comentado',
        'claim': 'Mahjong <b>a martillazos</b>: las fichas pasan por una cinta y t&uacute; las tiras a tu mano mientras te '
                 'llueven <b>dados</b>. Cuenta veintis&eacute;is jugadas, y <b>dos las cuenta mal</b>.',
        'ficha': ['<b>ASCII, 1983</b>', 'de <b>Y. Komatsuda</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Volcado <b>5558ba63...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Pai Panic - commented disassembly',
        'claim': 'Mahjong <b>with a hammer</b>: the tiles go by on a belt and you knock them down into your hand while '
                 '<b>dice</b> rain on you. It counts twenty-six hands, and <b>gets two of them wrong</b>.',
        'ficha': ['<b>ASCII, 1983</b>', 'by <b>Y. Komatsuda</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Dump <b>5558ba63...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the belt, the hammer and the dice',
   'la cinta, el martillo y los dados'),
  ('THE-HANDS.html',
   'LAS-JUGADAS.html',
   'The hands',
   'Las jugadas',
   'what each is worth, and two mistakes',
   'lo que vale cada una, y dos fallos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the music and five noises, in MP3',
   'la m&uacute;sica y cinco ruidos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'what it says in Japanese',
   'lo que dice en japon&eacute;s, traducido')],
 [('SECRETS.html',
   'SECRETOS.html',
   'What was left inside',
   'Lo que se qued&oacute; dentro',
   'who made the music, and the date',
   'qui&eacute;n hizo la m&uacute;sica, y la fecha')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
