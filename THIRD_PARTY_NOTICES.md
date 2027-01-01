# Créditos y licencias de terceros · Third-party notices

## psram_controller — Takayuki Nagata (MIT)

`psram.vhd`, en los ejemplos 16, 17, 18 y 20 de la Explorer Edge-9k, es una traducción a VHDL de
[psram_controller](https://github.com/takayuki-nagata/psram_controller).
*The file `psram.vhd` in Explorer Edge-9k examples 16, 17, 18 and 20 is a VHDL translation of that project.*

```
Copyright (c) 2026 Takayuki Nagata

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## TangNano-4K-example — Sipeed

Los valores de los registros de la cámara OV2640 (`ov2640_tabla.vhd`) se tomaron del ejemplo `camera_hdmi` de
[sipeed/TangNano-4K-example](https://github.com/sipeed/TangNano-4K-example). Ese repositorio no declara una licencia;
esos valores no quedan cubiertos por la licencia de este repositorio.

*The OV2640 register values come from Sipeed's `camera_hdmi` example. That repository declares no license;
those values are not covered by this repository's license.*

## Registros de la OV7670 — esp32-camera / OpenMV y Linux

Los valores de los registros de la cámara (`ov7670_tabla.vhd`, ejemplos 25 a 28 de la Kallpax Core-20k y 23 y 24 de la Explorer Edge-9k) se basan en
`sensors/ov7670.c` de [esp32-camera](https://github.com/espressif/esp32-camera), que procede del proyecto OpenMV
(autor: Juan Schiavoni, licencia MIT). El balance de blancos y la matriz de color siguen los valores del controlador
`ov7670` de [Linux](https://github.com/torvalds/linux) (GPL-2.0); no se copió su código.

*The OV7670 register values in Kallpax Core-20k examples 25 to 28 and Explorer Edge-9k examples 23 and 24 are based on `sensors/ov7670.c` from esp32-camera
(OpenMV project, author Juan Schiavoni, MIT). White balance and color matrix values follow the Linux `ov7670` driver
(GPL-2.0); none of its code was copied.*

```
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
