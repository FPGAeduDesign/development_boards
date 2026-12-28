# 20 · Cámara a 720p

[English](README.md) · [← 19](../19_microsd/README.es.md) · [Todos los ejemplos](../../README.es.md) · [22 →](../22_escaner_i2c/README.es.md)

<img src="docs/portada.png" width="600" alt="Cámara a 720p">

**Nivel 4** · VHDL · usa cámara, PSRAM y HDMI a 720p

La cámara en un monitor a **1280×720 a 60 Hz**, sin *tearing*. La imagen de la cámara es de 320×240 y se amplía **×3** (960×720), con franjas negras a los lados.

**Ojo:** 720p es la resolución de salida; el detalle sigue siendo el de 320×240. Mostrar 1280×720 reales pide unos 110 MB/s y esta memoria da unos 26.

## Qué aprendes

- Generar video a 1280×720.
- Sincronizar la pantalla con la cámara para evitar ruido visible.

## Qué cambia respecto al ejemplo 17

- `muestreo.vhd`: lee la cámara con el reloj de 27 MHz, porque su PCLK no entra por un pin de reloj.
- `reloj.vhd`: 75,6 MHz de píxel y 378 MHz para enviar en serie.
- `video.vhd`: los tiempos de 1280×720, sincronizados con la cámara.
- `escala.vhd`: repite cada píxel y cada línea tres veces.
- `tmds.vhd`: en seis etapas, para llegar a esa velocidad.
- Los tres cuadros en PSRAM son los mismos.

## Cómo usarlo

Con la cámara **OV2640** en el conector DVP y un monitor HDMI que admita 720p, abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**. **DIP 1** corrige los colores si se ven muy raros.

Créditos: controlador de PSRAM de [Takayuki Nagata](https://github.com/takayuki-nagata/psram_controller) (MIT); registros de la cámara del ejemplo `camera_hdmi` de Sipeed.

## En la simulación

![Ondas del testbench](docs/ondas.png)

## Cómo está armado

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/estructura-oscuro.png">
  <img src="docs/estructura.png" alt="Diagrama estructural">
</picture>

[Abrir en grande (SVG)](docs/estructura.svg)

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`cuadros.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_cuadros_estado-oscuro.png">
  <img src="docs/fsm_cuadros_estado.png" alt="Máquina de estados cuadros.estado">
</picture>

[SVG](docs/fsm_cuadros_estado.svg)

`ov2640.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_ov2640_estado-oscuro.png">
  <img src="docs/fsm_ov2640_estado.png" alt="Máquina de estados ov2640.estado">
</picture>

[SVG](docs/fsm_ov2640_estado.svg)

`psram.vhd` · `estado`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/fsm_psram_estado-oscuro.png">
  <img src="docs/fsm_psram_estado.png" alt="Máquina de estados psram.estado">
</picture>

[SVG](docs/fsm_psram_estado.svg)

## Por qué no usa los 74,25 MHz estándar

Las señales HDMI cambian muy rápido y meten un poco de ruido en la cámara. Con los tiempos estándar ese ruido aparecía como **franjas horizontales**. La solución es que dos líneas del monitor (2 × 1666 píxeles a 75,6 MHz) duren lo mismo que una línea de la cámara (1190 ciclos de 27 MHz): el ruido cae igual en todas las filas y las franjas desaparecen.

## Limitaciones

- Sobre fondos lisos y claros pueden verse líneas horizontales finas que se mueven, algo más que a 480p. Es ruido que la cámara recibe de la salida HDMI; la sincronización lo reduce, pero no lo elimina.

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
