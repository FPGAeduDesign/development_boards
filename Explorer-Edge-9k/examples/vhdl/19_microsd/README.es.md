# 19 · Tarjeta microSD

[English](README.md)

![Vista previa](docs/preview.png)

Inicia una tarjeta **microSD** en modo SPI, averigua su tipo y lee el **sector 0**. **Solo lee**: no modifica nada en la tarjeta.

## Qué debes ver

| DIP 1 | DIP 2 | El display muestra |
|---|---|---|
| OFF | OFF | `000t`: tipo de tarjeta (1 = SD v1, 2 = SD v2, 3 = SDHC o SDXC) |
| ON | OFF | Bytes 510 y 511: `55AA` en una tarjeta formateada |
| OFF | ON | Bytes 0 y 1 |
| ON | ON | Bytes 2 y 3 |

Si el display muestra `E0pr`, falló la orden número `p` (0 = sin tarjeta o no responde). Se vuelve a intentar solo.

El sector completo sale por el **UART** a 115200 baudios, 16 bytes por línea. **SW1** vuelve a leer la tarjeta (por ejemplo, después de cambiarla).

## Bloques

- `spi.vhd`: un byte de ida y uno de vuelta.
- `sd.vhd`: las órdenes para iniciar y leer la tarjeta.
- `volcado.vhd` y `transmisor.vhd`: guardan el sector y lo envían.
- `antirrebote.vhd`, `display.vhd`, `deco7seg.vhd`, `divisor.vhd`, `placa.vhd`.
- `microsd.vhd`: une los bloques.

## Pines

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw[0]` / `sw[1]` | DIP 1 / 2 | 11 / 13 | 1.8 V |
| `btn` | SW1 | 49 | 3.3 V |
| `sd_cs` / `sd_mosi` | microSD | 42 / 41 | 3.3 V |
| `sd_clk` / `sd_miso` | microSD | 40 / 39 | 3.3 V |
| `tx` | UART | 51 | 3.3 V |
| `seg`, `dig` | Display | ver `pins.cst` | |

## Cómo usarlo

Pon la tarjeta, abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.

## Limitaciones

- No entiende archivos ni carpetas (FAT): lee sectores.
- No comprueba el CRC de los datos.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`sd.vhd` · `estado`

[![Máquina de estados sd.estado](docs/fsm_sd_estado.png)](docs/fsm_sd_estado.svg)

`sd.vhd` · `paso`

[![Máquina de estados sd.paso](docs/fsm_sd_paso.png)](docs/fsm_sd_paso.svg)
