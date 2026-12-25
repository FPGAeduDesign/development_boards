# 16 · Prueba de la PSRAM

[English](README.md)

![Vista previa](docs/preview.png)

El chip trae **8 MB de PSRAM** dentro. Este ejemplo escribe un patrón en toda la memoria, lo lee de vuelta y cuenta los errores, una y otra vez. Es la base para proyectos que necesitan mucha memoria, como el video.

## Qué debes ver

- El display cuenta las pasadas (en hexadecimal) y **LD1** cambia con cada una.
- **LD8 apagado**: todo se leyó bien.
- Sube **DIP 1**: se inventan errores, LD8 se enciende y el display muestra cuántos. Para volver a empezar, carga de nuevo el diseño.

## Bloques

- `psram.vhd`: el controlador, reutilizable. Ráfagas de 1 a 16 palabras de 32 bits, con el reloj de 27 MHz.
- `probador.vhd`: escribe, lee y compara.
- `prueba_psram.vhd`: une los bloques.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`, `placa.vhd`.

## Pines

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw` | DIP 1 | 11 | 1.8 V |
| `led[0]` / `led[1]` | LD1 / LD8 | 47 / 55 | 3.3 V |
| `seg`, `dig` | Display | ver `pins.cst` | |
| `*_psram_*` | PSRAM (interna) | `IOL…` | 1.8 V |

## Cómo usarlo

Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.

## Limitaciones

- Probado a 27 MHz (la memoria trabaja a 13,5 MHz): unos 26 MB/s teóricos.
- Una ráfaga no puede cruzar un múltiplo de 16 palabras.
- Siempre escribe las palabras completas.

El controlador está traducido a VHDL de [psram_controller](https://github.com/takayuki-nagata/psram_controller) de Takayuki Nagata (MIT).

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`probador.vhd` · `estado`

[![Máquina de estados probador.estado](docs/fsm_probador_estado.png)](docs/fsm_probador_estado.svg)

`psram.vhd` · `estado`

[![Máquina de estados psram.estado](docs/fsm_psram_estado.png)](docs/fsm_psram_estado.svg)
