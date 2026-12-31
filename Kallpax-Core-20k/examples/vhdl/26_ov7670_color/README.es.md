# 26 · Cámara a color

[English](README.md) · [← 25](../25_ov7670_gris/README.es.md) · [Todos los ejemplos](../../README.es.md) · [27 →](../27_ov7670_sdram/README.es.md)

<img src="docs/portada.png" width="600" alt="Cámara a color">

**Nivel 4** · VHDL · usa la cámara OV7670, la BSRAM y HDMI

## Qué verás en tu placa

La imagen de la cámara a color, a 30 cuadros por segundo. El brillo se guarda a **320×240** y el color a **80×60**: el ojo casi no nota la diferencia y se ahorra memoria.

| Interruptor | Efecto |
|---|---|
| SW1 arriba | Escala de grises |
| SW2 arriba | Quita las líneas horizontales de ruido |

## Qué aprendes

- Separar brillo y color, como en una foto JPEG.
- Convertir de YCbCr a RGB.

## Qué necesitas

- Cámara **OV7670** de conector plano (24 pines), en el conector DVP. Conéctala con la placa apagada y el pin 1 hacia el «1» de la placa.
- Monitor HDMI y su cable.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`a_rgb.vhd`](src/a_rgb.vhd) · [`captura.vhd`](src/captura.vhd) · [`croma.vhd`](src/croma.vhd) · [`filtro.vhd`](src/filtro.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`memoria.vhd`](src/memoria.vhd) · [`memoria_color.vhd`](src/memoria_color.vhd) · [`muestreo.vhd`](src/muestreo.vhd) · [`ov7670.vhd`](src/ov7670.vhd) · [`ov7670_tabla.vhd`](src/ov7670_tabla.vhd) · [`placa.vhd`](src/placa.vhd) · [`reloj.vhd`](src/reloj.vhd) · [`serial.vhd`](src/serial.vhd) · [`tmds.vhd`](src/tmds.vhd) · [`video.vhd`](src/video.vhd) · [`ov7670_color.vhd`](src/ov7670_color.vhd).

## Máquinas de estados

Repetidas de otros ejemplos: `filtro.vhd` y `ov7670.vhd` en el [ejemplo 25](../25_ov7670_gris/README.es.md).

## Prueba tú

Duplica la intensidad del color en `a_rgb.vhd`.

Los registros de la cámara siguen los controladores de Linux y de `esp32-camera` ([créditos](../../../../THIRD_PARTY_NOTICES.md)).

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `tmds_clk_p` | HDMI | 134 |
| `tmds_clk_n` | HDMI | 133 |
| `tmds_data_p[0..2]` | HDMI | 136 138 140 |
| `tmds_data_n[0..2]` | HDMI | 135 137 139 |
| `sw[0..1]` | SW1 a SW2 | 7 10 |
| `led` | LD1 | 9 |
| `cam_scl` | Cámara | 131 |
| `cam_sda` | Cámara | 132 |
| `cam_vsync` | Cámara | 130 |
| `cam_href` | Cámara | 129 |
| `cam_pclk` | Cámara | 123 |
| `cam_xclk` | Cámara | 126 |
| `cam_data[0..7]` | Cámara | 121 119 118 120 122 124 125 128 |

Todas las señales son de 3.3 V.

</details>
