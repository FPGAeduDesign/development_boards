# 14 · LCD 16x2 por I2C

[English](README.md) · [← 13](../13_oled/README.es.md) · [Todos los ejemplos](../../README.es.md) · [15 →](../15_teclado/README.es.md)

<img src="docs/portada.png" width="600" alt="LCD I2C">

VHDL · usa el bus I2C · LCD HD44780 con módulo PCF8574 (HW-61)

Escribe dos líneas en un LCD 1602 usando solo dos pines. La segunda cuenta los segundos.

```
Explorer Lite-1k
Segundos:   0012
```

<img src="docs/foto.jpg" width="600" alt="LCD mostrando el texto">

## Conexión

El módulo se enchufa **directo** en el conector I2C, sin cables.

<img src="docs/conexion.jpg" width="420" alt="Módulo HW-61 enchufado en el conector I2C">

| Módulo HW-61 | Queda en la placa | Pin FPGA |
|---|---|---|
| GND | GND | |
| VCC | 3.3 | |
| SDA | SCL | 28 |
| SCL | SDA | 27 |

Las dos señales **quedan cruzadas** porque el módulo y la placa las ordenan distinto. No hace falta corregirlo con cables: `pins.cst` ya asigna `sda` al pin 28 y `scl` al 27. Si prefieres cables y conectas letra con letra, usa `scl` = 28 y `sda` = 27.

> [!WARNING]
> El conector tiene dos filas, con **GND y 3.3 en orden contrario**. Usa la que coincide con `GND VCC` del módulo: al revés puedes quemarlo. Y aliméntalo con **3.3 V, no 5 V**, porque los pines de la FPGA no toleran 5 V.

**Si no aparece nada:**

1. La luz de fondo está apagada: revisa VCC, GND y el puente `LED` del módulo.
2. Hay luz pero no letras: gira el potenciómetro azul (contraste). Algunos LCD necesitan 5 V y a 3.3 V no muestran texto.
3. El contraste está bien y sigue en blanco: revisa que `scl` y `sda` en `pins.cst` correspondan a tu forma de conectar (directo o con cables).
4. Ejecuta el ejemplo del escáner I2C (12), poniendo en su `pins.cst` los mismos pines `scl` y `sda` que aquí. El módulo responde en `0x27` (PCF8574) o `0x3F` (PCF8574A). Si es `0x3F`, cambia `LCD_DIR` en `src/placa.vhd`.

## Cómo usarlo

1. Enchufa el LCD con la placa apagada.
2. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.

## Qué aprendes

- Manejar un LCD HD44780 en modo de 4 bits.
- Usar un expansor I2C como salidas extra: `D7-D4` datos, `D3` luz, `D2` E, `D1` R/W, `D0` RS.

## Cómo está armado

- `i2c.vhd`: maestro I2C.
- `lcd.vhd`: prepara la pantalla y la redibuja sin parar.
- `contador.vhd`: segundos en cuatro cifras.
- `hola_lcd.vhd`: une las piezas. `placa.vhd`: reloj y dirección del módulo.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Diagramas

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Structure">
</picture>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_lcd_estado-oscuro.png">
  <img src="docs/fsm_lcd_estado.png" alt="lcd.estado">
</picture>

## Prueba tú

Cambia `LINEA1` en `lcd.vhd` por tu nombre (exactamente 16 caracteres).

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

