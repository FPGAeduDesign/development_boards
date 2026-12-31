#!/usr/bin/env python3
"""escuchar.py [puerto]: reproduce en la PC (Linux) el audio que la placa envía por la UART. Ctrl+C para salir."""
import termios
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
print('Escuchando la placa en', P, '(Ctrl+C para salir)')
try:
    while True:
        audio.stdin.write(os.read(fd, 256)); audio.stdin.flush()
except KeyboardInterrupt:
    pass
finally:
    audio.kill()
