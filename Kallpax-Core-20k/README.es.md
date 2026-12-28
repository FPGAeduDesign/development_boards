# Kallpax Core-20k

[English](README.md) · [Todas las placas](../README.md)

Placa con FPGA **Gowin GW2AR-18** para proyectos de video, audio, red y sistemas completos.

<img src="docs/img/placa.png" width="640" alt="Kallpax Core-20k">

## Qué trae

| Bloque | Detalle |
|---|---|
| Video | Salida HDMI |
| Cámara | Conector DVP de 24 pines |
| Audio | Salida I2S (MAX98357A) y entrada estéreo (PCM1808) |
| Red | Ethernet 10/100 (LAN8742A) |
| Almacenamiento | microSD y Flash SPI de 64 Mbit |
| Analógico | ADC de 8 canales y 12 bits (MCP3208) |
| Controles | OLED I2C, 8 LEDs, 8 interruptores y pulsadores |
| Expansión | 32 GPIO en un header 2×20 |

## Especificaciones

| Recurso | Valor |
|---|---|
| Lógica | 20 736 LUT4 · 15 552 FF |
| Memoria de bloques | 828 Kbit |
| SDRAM | 8 MB en el mismo chip |
| Multiplicadores 18×18 | 48 |
| PLL | 4 |
| Reloj | 100 MHz |
| Programador | CH32V203 integrado: JTAG y UART por USB-C |

Dispositivo: `GW2AR-LV18EQ144C8/I7`.

## Manual de usuario

<a href="docs/Manual_Kallpax_Core-20k_v1.2_es.pdf"><img src="docs/img/manual.png" alt="Páginas del manual"></a>

**[Abrir el manual (PDF, v1.2)](docs/Manual_Kallpax_Core-20k_v1.2_es.pdf)**: esquemáticos y asignación de pines de cada periférico.

## Ejemplos

Los ejemplos para esta placa están en desarrollo. Mientras tanto, usa el [archivo de restricciones base](hardware/kallpax_core_20k.cst).
