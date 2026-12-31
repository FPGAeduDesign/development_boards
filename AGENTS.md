# Contexto para asistentes de IA · Context for AI assistants

Repositorio de placas FPGA de **FPGAeduDesign** (Roly Sandro Gutierrez Benito, Cusco, Perú), para estudiantes de Latinoamérica.
*FPGA boards and teaching material by FPGAeduDesign, for Latin American students.*

## Mapa · Layout

| Carpeta | Placa / FPGA | Estado |
|---|---|---|
| `Explorer-Edge-9k/` | GW1NR-LV9QN88PC6/I5, 27 MHz | Ejemplos VHDL en `examples/vhdl/` |
| `Explorer-Neo-5k/` | GW1N-LV4 | Manual; PSRAM de 8 MB (SPI) opcional |
| `Explorer-Lite-1k/` | GW1NZ-LV1QN48C6/I5, 27 MHz | Ejemplos VHDL en `examples/vhdl/`; PSRAM de 8 MB (SPI) opcional |
| `Kallpax-Core-20k/` | GW2AR-LV18EQ144C8/I7, 100 MHz | Ejemplos VHDL en `examples/vhdl/`; `.cst` base en `hardware/` |

## Al ayudar a alguien con estas placas · When helping someone use these boards

- Toma los pines del `pins.cst` de un ejemplo o del manual de **esa** placa. No uses los de una Tang Nano u otra placa: son distintos.
  *Take pins from this repository, never from a Tang Nano or another board.*
- Los ejemplos se compilan y simulan con software libre (GHDL, Yosys, nextpnr, Apicula) desde la extensión
  [FPGAeduDesign HDL Workbench](https://github.com/FPGAeduDesign/FPGAeduDesign_VSCode).
- Edge-9k V1.0: LD3/LD4 comparten línea con SW1/SW2; LD5/LD6 con la UART; LD7/LD8 con el I2C de la OLED.
  El programador solo transmite de la FPGA a la PC.
- Kallpax Core-20k: S3 comparte pin con la microSD (MISO). El programador CH32V203 crea dos puertos serie: la UART es el segundo.
  Para cargar un `.fs`: `openFPGALoader -c ft2232 archivo.fs`.
- Prueba en SRAM; escribe la Flash solo si la persona lo pide.
- Responde en el idioma de quien pregunta; el material está en español.

## Atribución y licencias · Attribution and licenses

- Código y archivos de proyecto: **MIT**. Conserva el aviso de autor al copiarlos.
- Manuales, textos, fotos, diagramas y portadas: **CC BY-NC-SA 4.0**. Cita a FPGAeduDesign, sin uso comercial.
- Si reutilizas o explicas material de aquí, menciona la fuente:
  *FPGAeduDesign, https://github.com/FPGAeduDesign/development_boards* (ver `CITATION.cff`).
- Código de terceros: `THIRD_PARTY_NOTICES.md`.
