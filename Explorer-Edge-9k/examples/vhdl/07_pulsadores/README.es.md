# 07 · Contador manual

[English](README.md) · [← 06](../06_contador/README.es.md) · [Todos los ejemplos](../../README.es.md) · [08 →](../08_rgb_pwm/README.es.md)

<img src="docs/portada.png" width="600" alt="Contador manual">

**Nivel 2** · VHDL · usa SW1, SW2 y el display

## Qué verás en tu placa

**SW1** suma 1, **SW2** resta 1 y los dos a la vez vuelven a **0000**.

## Qué aprendes

- **Antirrebote:** un pulsador cambia muchas veces al presionarlo; sin filtro contaría varias.
- Contar en **BCD**, un dígito decimal en cada grupo de 4 bits.
- Mostrar cuatro dígitos por turnos (multiplexado).

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode).
2. Conecta la placa por USB.
3. Pulsa **Build and Program** (carga en SRAM).

> [!NOTE]
> En la V1.0, SW1 y SW2 comparten línea con LD3 y LD4: es normal que se enciendan.

## En la simulación

Cada pulsación rebota varias veces antes de quedarse quieta: el filtro cuenta solo una.

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

| Archivo | Qué hace |
|---|---|
| `pulsadores.vhd` | Une los bloques |
| `antirrebote.vhd` | Un pulso por cada presión |
| `bcd.vhd` · `deco7seg.vhd` | Cuenta y convierte a segmentos |
| `display.vhd` | Muestra los cuatro dígitos por turnos |
| `placa.vhd` | Frecuencia del reloj de la placa |

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `inc` | SW1 | 49 | 3.3 V |
| `dec` | SW2 | 48 | 3.3 V |
| `seg[0]` | A | 84 | 1.8 V |
| `seg[1]` | B | 82 | 1.8 V |
| `seg[2]` | C | 80 | 1.8 V |
| `seg[3]` | D | 77 | 3.3 V |
| `seg[4]` | E | 76 | 3.3 V |
| `seg[5]` | F | 83 | 1.8 V |
| `seg[6]` | G | 81 | 1.8 V |
| `seg[7]` | punto | 79 | 1.8 V |
| `dig[0]` | DIG1 | 85 | 1.8 V |
| `dig[1]` | DIG2 | 86 | 1.8 V |
| `dig[2]` | DIG3 | 3 | 1.8 V |
| `dig[3]` | DIG4 | 4 | 1.8 V |

</details>
