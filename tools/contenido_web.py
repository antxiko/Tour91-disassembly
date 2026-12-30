#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Tour 91'
EDITOR = 'Topo Soft'
ANIO = 1991
REPOSITORIO = 'https://github.com/antxiko/Tour91-disassembly'
SHA1 = 'fb07db64663f24fa23d3719cf60534b707560c69'
TAM = 168044
CODIGO = 38935
DATOS = 129109
RUTINAS = 1920
INSTRUCCIONES = 20609
COMENTARIOS = 16009


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Tour 91</em> es un juego de Topo Soft de 1991 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Tour 91</em> is a 1991 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Tour 91 - desensamblado comentado',
        'claim': 'Cuatro etapas y cuatro maneras de pedalear. Con <b>los recorridos enteros</b>, <b>a qu&eacute; ritmo hay que '
                 'darle</b> y un fallo tremendo: puedes <b>ganar el Tour y que te suban al segundo caj&oacute;n</b>.',
        'ficha': ['Topo Soft - <b>1991</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>, dos caras',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>fb07db64...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Tour 91 - commented disassembly',
        'claim': 'Four stages and four ways to pedal. With <b>the whole courses</b>, <b>the rhythm it takes</b> and one hell of '
                 'a bug: you can <b>win the Tour and be sent to the second step</b>.',
        'ficha': ['Topo Soft - <b>1991</b>',
                  '<b>one</b> player',
                  '<b>tape</b>, two sides',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>fb07db64...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'menu, keys and rivals', 'men&uacute;, teclas y adversarios'),
  ('THE-TIME-TRIAL.html',
   'LA-CONTRARRELOJ.html',
   'The time trial',
   'La contrarreloj',
   'stage 1, and its rhythm',
   'la etapa 1, y su ritmo'),
  ('THE-FLAT-STAGE.html', 'LOS-LLANOS.html', 'The flat stage', 'Los llanos', 'stage 2, whole', 'la etapa 2, entera'),
  ('THE-CLIMB.html', 'LA-SUBIDA.html', 'The climb', 'La subida', 'stage 3, whole', 'la etapa 3, entera'),
  ('THE-FINAL.html', 'LA-FINAL.html', 'The final', 'La final', 'stage 4 and the podium', 'la etapa 4 y el podio'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'a single tune', 'una sola m&uacute;sica'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the wrong podium, and a sign from another game',
   'el podio equivocado y un letrero de otro juego')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
