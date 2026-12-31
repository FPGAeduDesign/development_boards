# 22 · Memoria Flash

[English](README.md) · [← 21](../21_sdram/README.es.md) · [Todos los ejemplos](../../README.es.md) · [25 →](../25_ov7670_gris/README.es.md)

<img src="docs/portada.png" width="600" alt="Memoria Flash">

**Nivel 3** · VHDL · usa la Flash SPI, la OLED, S1, la UART y los LEDs

## Qué verás en tu placa

La **OLED** muestra el identificador de la Flash, su tamaño, su número único y sus primeros bytes. Los LEDs muestran el código del fabricante. **S1** vuelve a leer. **Nunca escribe** en la Flash.

## Qué aprendes

- Enviar órdenes a una memoria SPI.
- Reconocer un chip por su identificador.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.26.0 o posterior.
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

El fabricante puede cambiar entre lotes: `68` es Boya y `EF` es Winbond. `17` significa 8 MB.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

Archivos: [`i2c.vhd`](src/i2c.vhd) · [`lector.vhd`](src/lector.vhd) · [`oled.vhd`](src/oled.vhd) · [`pantalla.vhd`](src/pantalla.vhd) · [`placa.vhd`](src/placa.vhd) · [`receptor.vhd`](src/receptor.vhd) · [`spi.vhd`](src/spi.vhd) · [`transmisor.vhd`](src/transmisor.vhd) · [`flash.vhd`](src/flash.vhd).

## Máquinas de estados

`lector.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_lector_estado-oscuro.png">
  <img src="docs/fsm_lector_estado.png" alt="Máquina de estados lector.estado">
</picture>

[SVG](docs/fsm_lector_estado.svg)

Repetidas de otros ejemplos: `oled.vhd` en el [ejemplo 12](../12_oled/README.es.md).

## Prueba tú

Lee otra dirección cambiándola en `lector.vhd`.

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | Reloj de 100 MHz | 6 |
| `btn` | S1 | 34 |
| `rx` | UART, desde la PC | 3 |
| `tx` | UART, hacia la PC | 4 |
| `flash_sclk` | Flash SPI | 93 |
| `flash_cs_n` | Flash SPI | 94 |
| `flash_mosi` | Flash SPI | 95 |
| `flash_miso` | Flash SPI | 96 |
| `oled_scl` | OLED | 43 |
| `oled_sda` | OLED | 44 |
| `led[0..7]` | LD1 a LD8 | 9 11 15 24 26 28 30 33 |

Todas las señales son de 3.3 V.

</details>
