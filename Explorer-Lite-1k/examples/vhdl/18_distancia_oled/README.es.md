# 18 · Regla con OLED

[English](README.md) · [← 17](../17_distancia/README.es.md) · [Todos los ejemplos](../../README.es.md)

<img src="docs/portada.png" width="600" alt="Regla con OLED">

**Nivel 3** · VHDL · usa un sensor HC-SR04 y una OLED de 1,3" (SH1106)

## Qué verás en tu placa

La OLED muestra la distancia en letras grandes y una barra que crece un punto por centímetro, hasta 100.

<img src="docs/foto.jpg" width="600" alt="La regla con OLED en la Explorer Lite-1k">

## Cómo conectar el sensor

Directo en la fila del LCD, con los sensores mirando hacia afuera de la placa. La propia FPGA lo alimenta:

| HC-SR04 | `Vcc` | `Trig` | `Echo` | `Gnd` |
|---|---|---|---|---|
| Pin | **40** | 41 | 42 | **43** |

> [!CAUTION]
> Un pin de la FPGA no es una fuente de alimentación. Se probó con un módulo **RCWL-9610A**, que funciona a 3,3 V y consume poco. **No uses un HC-SR04 que solo admita 5 V** ni lo pongas al revés: puedes dañar la placa. La forma segura es cablear `Vcc` a 3V3 y `Gnd` a GND, dejando `Trig` en 41 y `Echo` en 42.

La OLED va en el conector I2C, fila `GND 3V3 SCL SDA`, como en el [ejemplo 16](../16_oled_sh1106/README.es.md). Conéctala **antes** de cargar: solo se prepara al arrancar.

## Precisión

Muestra **décimas de centímetro** y la mediana de las tres últimas lecturas, para descartar una suelta. El decimal es resolución, no exactitud: espera alrededor de ±1 cm, según el ángulo del objeto y la temperatura (se supone 20 °C). Para calibrar, compara con una regla y ajusta `CICLOS_PASO`.

## Qué aprendes

- Unir dos ejemplos: el medidor del [17](../17_distancia/README.es.md) y la pantalla del 16.
- Dibujar letras al doble de tamaño.
- Dibujar una barra proporcional.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode) 0.21.0 o posterior.
2. Conecta el USB-C marcado **JTAG**.
3. Pulsa **Build and Program** (carga en SRAM).

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- [`distancia_oled.vhd`](src/distancia_oled.vhd)
- [`divisor.vhd`](src/divisor.vhd)
- [`filtro.vhd`](src/filtro.vhd)
- [`i2c.vhd`](src/i2c.vhd)
- [`medidor.vhd`](src/medidor.vhd)
- [`oled.vhd`](src/oled.vhd)
- [`pantalla.vhd`](src/pantalla.vhd)
- [`placa.vhd`](src/placa.vhd)

## Máquinas de estados

`oled.vhd` · `bloque`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_bloque-oscuro.png">
  <img src="docs/fsm_oled_bloque.png" alt="oled.bloque">
</picture>

[SVG](docs/fsm_oled_bloque.svg)

`oled.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_oled_estado-oscuro.png">
  <img src="docs/fsm_oled_estado.png" alt="oled.estado">
</picture>

[SVG](docs/fsm_oled_estado.svg)

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin |
|---|---|---|
| `clk` | 27 MHz | 47 |
| `vcc` | HC-SR04 Vcc | 40 |
| `disparo` | HC-SR04 Trig | 41 |
| `eco` | HC-SR04 Echo | 42 |
| `gnd` | HC-SR04 Gnd | 43 |
| `scl` | I2C SCL | 28 |
| `sda` | I2C SDA | 27 |

Todas las señales son de 3.3 V.

</details>
