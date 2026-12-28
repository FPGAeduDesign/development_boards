# 15 · Cámara OV2640 en el monitor

[English](README.md) · [← 14](../14_hdmi_barras/README.es.md) · [Todos los ejemplos](../../README.es.md) · [16 →](../16_psram/README.es.md)

<img src="docs/portada.png" width="600" alt="Cámara en el monitor">

**Nivel 4** · VHDL · usa cámara OV2640 y HDMI

Muestra en el monitor lo que ve la cámara. La cámara entrega 320×240 a 34 cuadros por segundo; la FPGA guarda 1 de cada 2 píxeles (**160×120 a color**) y lo amplía a 640×480, por eso se ve pixelado. Enseña a configurar un sensor, usar memoria de bloques y unir **dos relojes** distintos.

## Qué aprendes

- Configurar un sensor por I2C.
- Unir dos relojes con memoria de bloques.

## Qué necesitas

- Cámara **OV2640** con conector de 24 pines, en el conector DVP (conéctala con la placa apagada).
- Monitor HDMI y su cable.

## Algo que vas a notar

Al mover algo rápido (la mano, por ejemplo) se ve **cortado o desplazado en una franja**. Se llama *tearing*: la cámara escribe el cuadro nuevo en la memoria mientras la pantalla todavía la está leyendo, así que en una misma imagen aparecen dos momentos distintos.

Se evita con **dos o tres memorias de cuadro** (una se escribe mientras otra se muestra). Aquí no caben: un cuadro ya usa 19 de los 26 bloques de RAM del chip.

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.
2. Espera un segundo: la cámara se configura sola.
3. Si los colores se ven muy raros, sube **DIP 1**.

Los registros de la cámara vienen del ejemplo `camera_hdmi` de Sipeed (TangNano-4K-example).

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

- `muestreo.vhd`: lee la cámara con el reloj de 27 MHz, porque su PCLK no entra por un pin de reloj.
- `ov2640.vhd` + `ov2640_tabla.vhd` + `i2c.vhd`: configuran la cámara.
- `captura.vhd`: recibe los píxeles.
- `memoria.vhd`: un cuadro; la cámara escribe y la pantalla lee.
- `video.vhd`, `tmds.vhd`, `serial.vhd`, `reloj.vhd`: la salida HDMI del ejemplo 14.
- `camara_hdmi.vhd`: une los bloques.

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`ov2640.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_ov2640_estado-oscuro.png">
  <img src="docs/fsm_ov2640_estado.png" alt="Máquina de estados ov2640.estado">
</picture>

[SVG](docs/fsm_ov2640_estado.svg)

## Limitaciones

- La imagen real es de **160×120** ampliada: se ve pixelada.
- Hay *tearing* con movimientos rápidos.
- No sirve para tomar fotos ni guardar video: solo muestra en vivo.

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

</details>
