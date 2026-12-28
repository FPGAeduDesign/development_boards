# 16 · Prueba de la PSRAM

[English](README.md) · [← 15](../15_camara_hdmi/README.es.md) · [Todos los ejemplos](../../README.es.md) · [17 →](../17_camara_psram/README.es.md)

<img src="docs/portada.png" width="600" alt="Prueba de la PSRAM">

**Nivel 3** · VHDL · usa PSRAM, display y LEDs

El chip trae **8 MB de PSRAM** dentro. Este ejemplo escribe un patrón en toda la memoria, lo lee de vuelta y cuenta los errores, una y otra vez. Es la base para proyectos que necesitan mucha memoria, como el video.

## Qué aprendes

- Leer y escribir en ráfagas.
- Comprobar una memoria con un patrón.

## Qué debes ver

- El display cuenta las pasadas (en hexadecimal) y **LD1** cambia con cada una.
- **LD8 apagado**: todo se leyó bien.
- Sube **DIP 1**: se inventan errores, LD8 se enciende y el display muestra cuántos. Para volver a empezar, carga de nuevo el diseño.

## Cómo usarlo

Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `psram.vhd`: el controlador, reutilizable. Ráfagas de 1 a 16 palabras de 32 bits, con el reloj de 27 MHz.
- `probador.vhd`: escribe, lee y compara.
- `prueba_psram.vhd`: une los bloques.
- `display.vhd`, `deco7seg.vhd`, `divisor.vhd`, `placa.vhd`.

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`probador.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_probador_estado-oscuro.png">
  <img src="docs/fsm_probador_estado.png" alt="Máquina de estados probador.estado">
</picture>

[SVG](docs/fsm_probador_estado.svg)

`psram.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_psram_estado-oscuro.png">
  <img src="docs/fsm_psram_estado.png" alt="Máquina de estados psram.estado">
</picture>

[SVG](docs/fsm_psram_estado.svg)

## Limitaciones

- Probado a 27 MHz (la memoria trabaja a 13,5 MHz): unos 26 MB/s teóricos.
- Una ráfaga no puede cruzar un múltiplo de 16 palabras.
- Siempre escribe las palabras completas.

El controlador está traducido a VHDL de [psram_controller](https://github.com/takayuki-nagata/psram_controller) de Takayuki Nagata (MIT).

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw` | DIP 1 | 11 | 1.8 V |
| `led[0]` / `led[1]` | LD1 / LD8 | 47 / 55 | 3.3 V |
| `seg`, `dig` | Display | ver `pins.cst` | |
| `*_psram_*` | PSRAM (interna) | `IOL…` | 1.8 V |

</details>
