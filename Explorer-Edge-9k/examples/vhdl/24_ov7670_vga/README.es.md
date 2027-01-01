# 24 · Cámara OV7670 a 640×480

[English](README.md) · [← 23](../23_ov7670_color/README.es.md) · [Todos los ejemplos](../../README.es.md)

<img src="docs/portada.png" width="600" alt="Cámara OV7670 a 640×480">

**Nivel 4** · VHDL · usa la cámara OV7670, la PSRAM y HDMI

## Qué verás en tu placa

La imagen de la cámara a color en el monitor, a **640×480** y más de 30 cuadros por segundo, sin tearing. Cada punto del monitor es un píxel real de la cámara.

| Interruptor | Efecto |
|---|---|
| DIP 1 arriba | Blanco y negro |

## Qué aprendes

- Calcular cuántos datos por segundo necesita un video.
- Acelerar una memoria: subir su reloj y alargar las ráfagas.

## Qué necesitas

- Cámara **OV7670** de conector plano (24 pines), en el conector DVP. Conéctala con la placa apagada y el pin 1 hacia el «1» de la placa.
- Monitor HDMI y su cable.

## Cómo usarlo

1. Abre esta carpeta en VS Code con [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode).
2. Conecta el USB-C.
3. Pulsa **Build and Program** (carga en SRAM).

Si la imagen se ve borrosa, gira el lente con cuidado: se enfoca a mano.

## El reto: la velocidad de la memoria

| Quién usa la PSRAM | Datos por segundo |
|---|---|
| Monitor: 640×480, 2 bytes, 60 veces por segundo | 37 MB/s |
| Cámara, mientras envía una línea | 22 MB/s |
| **Hace falta** | **unos 60 MB/s** |
| Controlador del ejemplo 23 | 26 MB/s |
| **Controlador de este ejemplo** | **84 MB/s** |

- **Reloj:** de 27 a 54 MHz.
- **Ráfagas:** cada orden a la memoria gasta unos 35 ciclos antes y después de los datos. Con 64 palabras por orden, en vez de 16, ese gasto se reparte mejor. La memoria arranca con ráfagas de 16: `psram.vhd` cambia su registro CR0 al encender.
- **Lectura:** a 54 MHz el dato tarda casi un ciclo en volver, así que se toma medio ciclo después.

Los 84 MB/s se midieron en la placa, escribiendo y leyendo los 8 MB sin errores.

## En la simulación

![Ondas del testbench](docs/ondas.png)

`tb_ov7670_vga.vhd` comprueba que cada píxel llega a su sitio y que ninguna imagen mezcla dos cuadros; `tb_yuv_rgb.vhd` compara la conversión con la fórmula exacta.

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `ov7670.vhd`, `ov7670_tabla.vhd`, `i2c.vhd`: configuran la cámara.
- `muestreo.vhd`: lee la cámara a 54 MHz, porque su PCLK no entra por un pin de reloj.
- `captura.vhd`: separa brillo y color (YUV), y guarda los píxeles de dos en dos.
- `yuv_rgb.vhd`: convierte a RGB565, como en el [ejemplo 23](../23_ov7670_color/README.es.md).
- `cuadros.vhd`, `psram.vhd`, `linea.vhd`: los tres cuadros en la PSRAM, con ráfagas de 64 palabras.
- `reloj_mem.vhd`: genera los 54 MHz.
- `video.vhd`, `tmds.vhd`, `serial.vhd`, `reloj.vhd`: salida HDMI.
- `ov7670_vga.vhd`: une los bloques.

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`cuadros.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_cuadros_estado-oscuro.png">
  <img src="docs/fsm_cuadros_estado.png" alt="Máquina de estados cuadros.estado">
</picture>

[SVG](docs/fsm_cuadros_estado.svg)

`ov7670.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_ov7670_estado-oscuro.png">
  <img src="docs/fsm_ov7670_estado.png" alt="Máquina de estados ov7670.estado">
</picture>

[SVG](docs/fsm_ov7670_estado.svg)

`psram.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_psram_estado-oscuro.png">
  <img src="docs/fsm_psram_estado.png" alt="Máquina de estados psram.estado">
</picture>

[SVG](docs/fsm_psram_estado.svg)

## Limitaciones

- El monitor va a 60 Hz: cada cuadro de la cámara se muestra unas dos veces.
- Con poca luz se nota el grano del sensor.
- Solo muestra en vivo: no guarda fotos ni video.

Créditos: el controlador de PSRAM viene de [psram_controller](https://github.com/takayuki-nagata/psram_controller) de Takayuki Nagata (MIT) y los registros de la cámara se basan en [esp32-camera](https://github.com/espressif/esp32-camera) (MIT).

<details><summary><b>Cómo funciona, en figuras</b></summary>

<img src="docs/preview.png" width="620" alt="Figuras">

</details>

<details><summary><b>Pines</b></summary>

| Señal | En la placa | Pin | Voltaje |
|---|---|---|---|
| `clk` | 27 MHz | 52 | 3.3 V |
| `sw` | DIP 1 | 11 | 1.8 V |
| `cam_xclk` | XCLK | 33 | 3.3 V |
| `cam_pclk` | PCLK | 30 | 3.3 V |
| `cam_vsync` / `cam_href` | VSYNC / HREF | 36 / 35 | 3.3 V |
| `cam_scl` / `cam_sda` | SIO_CLK / SIO_DAT | 37 / 38 | 3.3 V |
| `cam_data[0..7]` | PDATA2..PDATA9 | 28,26,25,27,29,31,32,34 | 3.3 V |
| `tmds_*` | HDMI | 68–75 | 3.3 V |
| `*_psram_*` | PSRAM (interna) | `IOL…` | 1.8 V |

</details>
