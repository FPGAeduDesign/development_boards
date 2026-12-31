# 27 · Cámara a 640×480

[English](README.md) · [← 26](../26_ov7670_color/README.es.md) · [Todos los ejemplos](../../README.es.md) · [28 →](../28_bsram_vs_sdram/README.es.md)

<img src="docs/portada.png" width="600" alt="Cámara a 640×480">

**Nivel 4** · VHDL · usa la cámara OV7670, la SDRAM y HDMI

## Qué verás en tu placa

La cámara a **640×480** y a color, con todos sus píxeles. La imagen no se corta al moverte, porque hay tres cuadros en la memoria.

| Interruptor | Efecto |
|---|---|
| SW1 arriba | Escala de grises |
| SW2 arriba | Quita las líneas horizontales de ruido |
| SW3 arriba | Congela la imagen |

## Qué aprendes

- Compartir una memoria entre la cámara y la pantalla.
- Usar tres cuadros para que la imagen no se corte.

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

Archivos: [`a_rgb.vhd`](src/a_rgb.vhd) · [`captura.vhd`](src/captura.vhd) · [`empaqueta.vhd`](src/empaqueta.vhd) · [`filtro.vhd`](src/filtro.vhd) · [`gestor.vhd`](src/gestor.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`lineas.vhd`](src/lineas.vhd) · [`muestreo.vhd`](src/muestreo.vhd) · [`ov7670.vhd`](src/ov7670.vhd) · [`ov7670_tabla.vhd`](src/ov7670_tabla.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`reloj.vhd`](src/reloj.vhd) · [`sdram.vhd`](src/sdram.vhd) · [`serial.vhd`](src/serial.vhd) · [`tmds.vhd`](src/tmds.vhd) · [`video.vhd`](src/video.vhd) · [`ov7670_sdram.vhd`](src/ov7670_sdram.vhd).

## Máquinas de estados

`filtro.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_filtro_estado-oscuro.png">
  <img src="docs/fsm_filtro_estado.png" alt="Máquina de estados filtro.estado">
</picture>

[SVG](docs/fsm_filtro_estado.svg)

`sdram.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sdram_estado-oscuro.png">
  <img src="docs/fsm_sdram_estado.png" alt="Máquina de estados sdram.estado">
</picture>

[SVG](docs/fsm_sdram_estado.svg)

Repetidas de otros ejemplos: `ov7670.vhd` en el [ejemplo 25](../25_ov7670_gris/README.es.md).

## Prueba tú

Usa un solo cuadro y mueve la mano: verás el corte.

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
| `sw[0..2]` | SW1 a SW3 | 7 10 12 |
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
