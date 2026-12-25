# 17 · Cámara sin tearing (con la PSRAM)

[English](README.md)

![Vista previa](docs/preview.png)

La misma cámara del ejemplo 15, ahora a **320×240** reales (el doble de detalle) y **sin tearing**, usando la PSRAM de 8 MB del chip.

## Cómo se quita el tearing

Hay **tres cuadros** en la memoria: la cámara escribe en uno, el monitor muestra otro y el tercero guarda el último completo. La pantalla solo cambia de cuadro al empezar una imagen nueva, y la cámara nunca escribe en el que se está mostrando.

## Qué necesitas

- Cámara **OV2640** en el conector DVP (conéctala con la placa apagada).
- Monitor HDMI y su cable.

## Bloques

- `muestreo.vhd`: lee la cámara con el reloj de 27 MHz, porque su PCLK no entra por un pin de reloj.
- `cuadros.vhd`: los tres cuadros y el reparto de la memoria.
- `psram.vhd`: el controlador del ejemplo 16.
- `captura.vhd` y `linea.vhd`: memorias de una línea entre relojes distintos.
- `ov2640.vhd`, `ov2640_tabla.vhd`, `i2c.vhd`: configuran la cámara.
- `video.vhd`, `tmds.vhd`, `serial.vhd`, `reloj.vhd`: salida HDMI.
- `camara_psram.vhd`: une los bloques.

## Pines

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

## Cómo usarlo

1. Abre esta carpeta en VS Code con **FPGAeduDesign HDL Workbench** y pulsa **Build and Program**.
2. Si los colores se ven muy raros, sube **DIP 1**.

## Limitaciones

- Imagen de 320×240 ampliada a 640×480.
- El monitor va a 60 Hz y la cámara a 34 cuadros por segundo: algunos cuadros se muestran dos veces.
- Solo muestra en vivo: no guarda fotos ni video.

Créditos: el controlador de PSRAM viene de [psram_controller](https://github.com/takayuki-nagata/psram_controller) de Takayuki Nagata (MIT) y los registros de la cámara, del ejemplo `camera_hdmi` de Sipeed.

## Diagrama estructural

Generado con la vista RTL de la extensión FPGAeduDesign HDL Workbench.

[![Diagrama estructural](docs/estructura.png)](docs/estructura.svg)

## Máquinas de estados

Exportadas con la vista FSM de la extensión. El estado inicial tiene el borde grueso; «en otro caso» indica que la máquina permanece en el estado; las condiciones muy largas se abrevian y están completas en la tabla de la vista.

`cuadros.vhd` · `estado`

[![Máquina de estados cuadros.estado](docs/fsm_cuadros_estado.png)](docs/fsm_cuadros_estado.svg)

`ov2640.vhd` · `estado`

[![Máquina de estados ov2640.estado](docs/fsm_ov2640_estado.png)](docs/fsm_ov2640_estado.svg)

`psram.vhd` · `estado`

[![Máquina de estados psram.estado](docs/fsm_psram_estado.png)](docs/fsm_psram_estado.svg)
