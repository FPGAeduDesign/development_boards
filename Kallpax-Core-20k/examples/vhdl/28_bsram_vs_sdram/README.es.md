# 28 · BSRAM contra SDRAM

[English](README.md) · [← 27](../27_ov7670_sdram/README.es.md) · [Todos los ejemplos](../../README.es.md) · [29 →](../29_vumetro/README.es.md)

<img src="docs/portada.png" width="600" alt="BSRAM contra SDRAM">

**Nivel 4** · VHDL · usa la cámara OV7670, la BSRAM, la SDRAM y HDMI

## Qué verás en tu placa

La misma cámara con **las dos memorias a la vez**: la mitad izquierda sale de la BSRAM y la derecha, de la SDRAM. Mueve la mano de un lado al otro y compara.

| | BSRAM (izquierda) | SDRAM (derecha) |
|---|---|---|
| Dónde está | Bloques dentro de la FPGA | Memoria aparte, en el mismo encapsulado |
| Tamaño | 828 Kbit | 64 Mbit |
| Uso | Directo: un reloj y la dirección | Necesita un controlador |
| Imagen aquí | 160×120, un cuadro | 640×480, tres cuadros |
| Al moverte | Se corta (*tearing*) | No se corta |

| Interruptor | Efecto |
|---|---|
| SW1 arriba | Filtra el ruido del lado SDRAM |
| SW2 arriba | Todo desde la BSRAM |
| SW3 arriba | Todo desde la SDRAM |

## Qué aprendes

- Comparar la memoria de bloques con la SDRAM.
- Ver el efecto de tener uno o tres cuadros.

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

Archivos: [`a_rgb.vhd`](src/a_rgb.vhd) · [`captura.vhd`](src/captura.vhd) · [`captura_bsram.vhd`](src/captura_bsram.vhd) · [`comparador.vhd`](src/comparador.vhd) · [`empaqueta.vhd`](src/empaqueta.vhd) · [`filtro.vhd`](src/filtro.vhd) · [`gestor.vhd`](src/gestor.vhd) · [`i2c.vhd`](src/i2c.vhd) · [`lineas.vhd`](src/lineas.vhd) · [`memoria.vhd`](src/memoria.vhd) · [`muestreo.vhd`](src/muestreo.vhd) · [`ov7670.vhd`](src/ov7670.vhd) · [`ov7670_tabla.vhd`](src/ov7670_tabla.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`reloj.vhd`](src/reloj.vhd) · [`sdram.vhd`](src/sdram.vhd) · [`serial.vhd`](src/serial.vhd) · [`tmds.vhd`](src/tmds.vhd) · [`video.vhd`](src/video.vhd) · [`bsram_vs_sdram.vhd`](src/bsram_vs_sdram.vhd).

## Máquinas de estados

Repetidas de otros ejemplos: `ov7670.vhd` en el [ejemplo 25](../25_ov7670_gris/README.es.md); `filtro.vhd` y `sdram.vhd` en el [ejemplo 27](../27_ov7670_sdram/README.es.md).

## Prueba tú

Mueve la línea divisoria con dos interruptores.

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
