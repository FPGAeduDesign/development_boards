# 18 · BSRAM contra PSRAM

[English](README.md)

La misma cámara con **las dos memorias a la vez**, en una sola imagen: la mitad izquierda sale de la BSRAM y la derecha de la PSRAM. Mueve la mano de un lado al otro y compara.

| | BSRAM (izquierda) | PSRAM (derecha) |
|---|---|---|
| Dónde está | Bloques dentro de la FPGA | Memoria de 8 MB en el mismo chip |
| Tamaño | 468 Kbit | 64 Mbit |
| Uso | Directo: un reloj y la dirección | Necesita un controlador |
| Imagen aquí | 160×120, un cuadro | 320×240, tres cuadros |
| Al moverte | Hay *tearing* | No hay *tearing* |

## Interruptores

| DIP | Efecto |
|---|---|
| 2 y 3 abajo | Pantalla partida |
| 2 arriba | Todo desde la BSRAM |
| 3 arriba | Todo desde la PSRAM |
| 1 arriba | Corrige los colores si se ven muy raros |

## Bloques

- Camino BSRAM: `captura_bsram.vhd`, `memoria.vhd` (ejemplo 15).
- Camino PSRAM: `cuadros.vhd`, `captura.vhd`, `linea.vhd`, `psram.vhd` (ejemplo 17).
- `muestreo.vhd`: lee la cámara con el reloj de 27 MHz, porque su PCLK no entra por un pin de reloj.
- `comparador.vhd`: elige el lado y escribe los rótulos.
- `bsram_vs_psram.vhd`: une los bloques.

## Pines

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `sw[0..2]` | DIP 1 a 3 | 11, 13, 14 | 1.8 V |
| `clk` | 27 MHz | 52 | 3.3 V |
| `cam_xclk` | XCLK | 33 | 3.3 V |
| `cam_pclk` | PCLK | 30 | 3.3 V |
| `cam_vsync` / `cam_href` | VSYNC / HREF | 36 / 35 | 3.3 V |
| `cam_scl` / `cam_sda` | SIO_CLK / SIO_DAT | 37 / 38 | 3.3 V |
| `cam_data[0..7]` | PDATA2..PDATA9 | 28,26,25,27,29,31,32,34 | 3.3 V |
| `tmds_*` | HDMI | 68–75 | 3.3 V |
| `*_psram_*` | PSRAM (interna) | `IOL…` | 1.8 V |

## Cómo usarlo

Con la cámara **OV2640** en el conector DVP y el monitor HDMI, abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.

Créditos: controlador de PSRAM de [Takayuki Nagata](https://github.com/takayuki-nagata/psram_controller) (MIT); registros de la cámara del ejemplo `camera_hdmi` de Sipeed.
