# 17 · HDMI: barras de color

[English](README.md) · [← 16](../16_uart_teclas/README.es.md) · [Todos los ejemplos](../../README.es.md) · [18 →](../18_microsd/README.es.md)

<img src="docs/portada.png" width="600" alt="HDMI: barras de color">

**Nivel 4** · VHDL · usa la salida HDMI

## Qué verás en tu placa

Ocho barras de color en el monitor: 640×480 a 60 Hz.

## Qué aprendes

- Contar píxeles y líneas para formar una imagen.
- Codificar y enviar video a 250 Mbit/s por canal.

## Qué necesitas

- Monitor HDMI y su cable.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

El par D0 usa una salida diferencial emulada (`ELVDS_OBUF`): en este encapsulado sus pines no son LVDS verdadero.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`barras.vhd`](src/barras.vhd) · [`placa.vhd`](src/placa.vhd) · [`reloj.vhd`](src/reloj.vhd) · [`serial.vhd`](src/serial.vhd) · [`tmds.vhd`](src/tmds.vhd) · [`video.vhd`](src/video.vhd) · [`hdmi_barras.vhd`](src/hdmi_barras.vhd).

## Prueba tú

Dibuja un cuadrado en el centro.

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

Todas las señales son de 3.3 V.

</details>
