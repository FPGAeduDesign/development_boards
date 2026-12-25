# 19 · microSD card

[Español](README.es.md)

![Preview (in Spanish)](docs/preview.png)

Starts a **microSD** card in SPI mode, finds its type and reads **sector 0**. **Read only**: nothing on the card is changed.

## What you should see

| DIP 1 | DIP 2 | The display shows |
|---|---|---|
| OFF | OFF | `000t`: card type (1 = SD v1, 2 = SD v2, 3 = SDHC or SDXC) |
| ON | OFF | Bytes 510 and 511: `55AA` on a formatted card |
| OFF | ON | Bytes 0 and 1 |
| ON | ON | Bytes 2 and 3 |

If the display shows `E0pr`, command number `p` failed (0 = no card or no answer). It retries on its own.

The whole sector is sent on the **UART** at 115200 baud, 16 bytes per line. **SW1** reads the card again (for example after swapping it).

## Blocks

- `spi.vhd`: one byte out, one byte back.
- `sd.vhd`: the commands to start and read the card.
- `volcado.vhd` and `transmisor.vhd`: store the sector and send it.
- `antirrebote.vhd`, `display.vhd`, `deco7seg.vhd`, `divisor.vhd`, `placa.vhd`.
- `microsd.vhd`: connects the blocks.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw[0]` / `sw[1]` | DIP 1 / 2 | 11 / 13 | 1.8 V |
| `btn` | SW1 | 49 | 3.3 V |
| `sd_cs` / `sd_mosi` | microSD | 42 / 41 | 3.3 V |
| `sd_clk` / `sd_miso` | microSD | 40 / 39 | 3.3 V |
| `tx` | UART | 51 | 3.3 V |
| `seg`, `dig` | Display | ver `pins.cst` | |

## How to use it

Insert the card, open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.

## Limitations

- It does not understand files or folders (FAT): it reads sectors.
- It does not check the data CRC.

## Structural diagram

Generated with the RTL view of the FPGAeduDesign HDL Workbench extension.

[![Structural diagram](docs/estructura.png)](docs/estructura.svg)

## State machines

Exported from the extension's FSM view. The initial state has a thick border; “en otro caso” (otherwise) means the machine stays in that state; very long conditions are cut here and shown in full in the view's table.

`sd.vhd` · `estado`

[![State machine sd.estado](docs/fsm_sd_estado.png)](docs/fsm_sd_estado.svg)

`sd.vhd` · `paso`

[![State machine sd.paso](docs/fsm_sd_paso.png)](docs/fsm_sd_paso.svg)
