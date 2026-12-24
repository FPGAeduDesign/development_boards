# 16 · PSRAM test

[Español](README.es.md)

The chip has **8 MB of PSRAM** inside. This example writes a pattern to the whole memory, reads it back and counts errors, over and over. It is the base for projects that need a lot of memory, such as video.

## What you should see

- The display counts the passes (hexadecimal) and **LD1** toggles on each one.
- **LD8 off**: everything was read correctly.
- Raise **DIP 1**: errors are faked, LD8 lights up and the display shows how many. Load the design again to start over.

## Blocks

- `psram.vhd`: the reusable controller. Bursts of 1 to 16 words of 32 bits, on the 27 MHz clock.
- `probador.vhd`: writes, reads and compares.
- `prueba_psram.vhd`: connects the blocks.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`, `placa.vhd`.

## Pins

| Signal | On the board | Pin | Voltage |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw` | DIP 1 | 11 | 1.8 V |
| `led[0]` / `led[1]` | LD1 / LD8 | 47 / 55 | 3.3 V |
| `seg`, `dig` | Display | ver `pins.cst` | |
| `*_psram_*` | PSRAM (interna) | `IOL…` | 1.8 V |

## How to use it

Open this folder in VS Code with **FPGAeduDesign HDL Workbench** and press **Build and Program**.

## Limitations

- Tested at 27 MHz (the memory runs at 13.5 MHz): about 26 MB/s in theory.
- A burst cannot cross a multiple of 16 words.
- It always writes whole words.

The controller is a VHDL translation of Takayuki Nagata's [psram_controller](https://github.com/takayuki-nagata/psram_controller) (MIT).
