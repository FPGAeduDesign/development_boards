# 14 · HDMI: barras de color

[English](README.md)

![Vista previa](docs/preview.png)

Genera una imagen de **640×480 a 60 Hz** con ocho barras de color. Enseña cómo se forma el video: contadores de píxel y línea, codificación **TMDS** y envío en serie.

## Qué necesitas

Un monitor o televisor con entrada HDMI y su cable.

## Bloques

- `video.vhd`: cuenta píxeles y líneas y genera los sincronismos.
- `barras.vhd`: elige el color según la columna.
- `tmds.vhd`: codifica cada color de 8 bits en 10.
- `serial.vhd`: envía los 10 bits por un par diferencial (propio de Gowin).
- `reloj.vhd`: 126 MHz y 25,2 MHz a partir de 27 MHz (propio de Gowin).
- `hdmi_barras.vhd`: une los bloques.

## Pines

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `tmds_clk_p` / `_n` | HDMI CK | 69 / 68 | 3.3 V |
| `tmds_data_p[0]` / `_n` | HDMI D0 | 71 / 70 | 3.3 V |
| `tmds_data_p[1]` / `_n` | HDMI D1 | 73 / 72 | 3.3 V |
| `tmds_data_p[2]` / `_n` | HDMI D2 | 75 / 74 | 3.3 V |

## Cómo usarlo

1. Conecta el cable HDMI.
2. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.

Debes ver, de izquierda a derecha: blanco, amarillo, cian, verde, magenta, rojo, azul y negro.

## Portar a otra placa

Cambia `pins.cst` y, si el reloj no es de 27 MHz, los divisores del PLL en `reloj.vhd`.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)
