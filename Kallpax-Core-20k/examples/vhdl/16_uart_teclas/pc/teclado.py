#!/usr/bin/env python3
"""teclado.py [puerto]: envía las teclas a la placa y reproduce en la PC (Linux) el audio que devuelve."""
import select, termios, tty
import glob, os, shutil, subprocess, sys
puertos = sys.argv[1:] or sorted(glob.glob('/dev/serial/by-id/*FPGAeduDesign*if01*'))
if not puertos: sys.exit('No encuentro el puerto de la placa. Indícalo, por ejemplo: /dev/ttyUSB1')
P = puertos[0]
if shutil.which('pacat'): rep = ['pacat', '--raw', '--format=u8', '--rate=8000', '--channels=1', '--latency-msec=80']
elif shutil.which('aplay'): rep = ['aplay', '-q', '-t', 'raw', '-f', 'U8', '-r', '8000', '-c', '1', '--buffer-time=80000']
else: sys.exit('Instala pacat (PulseAudio/PipeWire) o aplay (ALSA)')
subprocess.run(['stty', '-F', P, '115200', 'raw', '-echo'], check=True)
fd = os.open(P, os.O_RDWR | os.O_NOCTTY)
termios.tcflush(fd, termios.TCIFLUSH)
audio = subprocess.Popen(rep, stdin=subprocess.PIPE)
if not sys.stdin.isatty(): audio.kill(); sys.exit('Ejecútalo en una terminal: necesita leer el teclado')
print('Teclas 1 a 8: Do a Do. Tecla q para salir.')
antes = termios.tcgetattr(sys.stdin)
try:
    tty.setcbreak(sys.stdin)
    while True:
        for f in select.select([fd, sys.stdin], [], [])[0]:
            if f == fd:
                audio.stdin.write(os.read(fd, 256)); audio.stdin.flush()
            else:
                t = os.read(sys.stdin.fileno(), 1)
                if t == b'q': raise KeyboardInterrupt
                os.write(fd, t)
except KeyboardInterrupt:
    pass
finally:
    termios.tcsetattr(sys.stdin, termios.TCSADRAIN, antes)
    audio.kill()
