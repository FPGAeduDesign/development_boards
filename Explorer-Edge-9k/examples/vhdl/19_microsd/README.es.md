# 19 · Tarjeta microSD

[English](README.md) · [← 18](../18_bsram_vs_psram/README.es.md) · [Todos los ejemplos](../../README.es.md) · [20 →](../20_camara_720p/README.es.md)

<img src="docs/portada.png" width="600" alt="Tarjeta microSD">

**Nivel 3** · VHDL · usa microSD, display y UART

Inicia una tarjeta **microSD** en modo SPI, averigua su tipo y lee el **sector 0**. **Solo lee**: no modifica nada en la tarjeta.

## Qué aprendes

- Iniciar una tarjeta en modo SPI.
- Leer un sector y enviarlo por serie.

## Qué debes ver

| DIP 1 | DIP 2 | El display muestra |
|---|---|---|
| OFF | OFF | `000t`: tipo de tarjeta (1 = SD v1, 2 = SD v2, 3 = SDHC o SDXC) |
| ON | OFF | Bytes 510 y 511: `55AA` en una tarjeta formateada |
| OFF | ON | Bytes 0 y 1 |
| ON | ON | Bytes 2 y 3 |

Si el display muestra `E0pr`, falló la orden número `p` (0 = sin tarjeta o no responde). Se vuelve a intentar solo.

El sector completo sale por el **UART** a 115200 baudios, 16 bytes por línea. **SW1** vuelve a leer la tarjeta (por ejemplo, después de cambiarla).

## Cómo usarlo

Pon la tarjeta, abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `spi.vhd`: un byte de ida y uno de vuelta.
- `sd.vhd`: las órdenes para iniciar y leer la tarjeta.
- `volcado.vhd` y `transmisor.vhd`: guardan el sector y lo envían.
- `antirrebote.vhd`, `display.vhd`, `deco7seg.vhd`, `divisor.vhd`, `placa.vhd`.
- `microsd.vhd`: une los bloques.

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`sd.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sd_estado-oscuro.png">
  <img src="docs/fsm_sd_estado.png" alt="Máquina de estados sd.estado">
</picture>

[SVG](docs/fsm_sd_estado.svg)

`sd.vhd` · `paso`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_sd_paso-oscuro.png">
  <img src="docs/fsm_sd_paso.png" alt="Máquina de estados sd.paso">
</picture>

[SVG](docs/fsm_sd_paso.svg)

## Limitaciones

- No entiende archivos ni carpetas (FAT): lee sectores.
- No comprueba el CRC de los datos.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw[0]` / `sw[1]` | DIP 1 / 2 | 11 / 13 | 1.8 V |
| `btn` | SW1 | 49 | 3.3 V |
| `sd_cs` / `sd_mosi` | microSD | 42 / 41 | 3.3 V |
| `sd_clk` / `sd_miso` | microSD | 40 / 39 | 3.3 V |
| `tx` | UART | 51 | 3.3 V |
| `seg`, `dig` | Display | ver `pins.cst` | |

</details>
