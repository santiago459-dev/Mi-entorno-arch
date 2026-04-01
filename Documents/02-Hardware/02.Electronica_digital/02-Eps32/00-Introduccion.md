# Placas ESP

Familia de **microcontroladores SoC** orientados a **IoT y sistemas embebidos**, caracterizados por
integrar **CPU, Wi‑Fi, Bluetooth, periféricos digitales/analógicos y gestión de energía** en un
solo chip.

Características clave:

- Conectividad integrada (Wi‑Fi / Bluetooth)
- Ejecución de firmware `bare‑metal` o con `RTOS`
- Amplio soporte de periféricos (GPIO, UART, SPI, I2C, ADC, PWM, etc.)
- Ecosistema de herramientas y SDK oficiales

> **SoC**: circuito integrado que consolida todos los componentes de un ordenador en un solo chip.

## Toolchain

Un `toolchain` es el **conjunto de herramientas** que transforman tu código fuente en un programa
ejecutable para una plataforma específica. En resumen:

> Es la **cadena de herramientas** que **convierte** `código` → `binario` que corre en una máquina.

Estas herramientas trabajan en **cadena** (por eso se llama `chain`), una despues de otra:

```
.c / .cpp
 ↓
Preprocesador
 ↓
Compilador
 ↓
Assembler
 ↓
Linker
 ↓
.bin / .elf
```

1. **Compilador**
   - Traduce `C/C++` a código máquina intermedio.

2. **Assembler**
   - Convierte ensamblador → código máquina.

3. **Linker**
   - Une: Codigo - Libreria - Runtime - Mapa de memoria. Y produce un ejecutable final, el `ld`.

> **Mapa de memoria**: `Estructura de datos` que **detalla** cómo se **organiza** y **asigna** la memoria (RAM, ROM)
> en un sistema informático.

- `idf.py`: es como el **frontend** que orquesta el `toochain` de `esp32`

  ```
  Toolchain real:
  - xtensa-esp32-elf-gcc / riscv32-esp-elf-gcc
  - binutils (ld, objcopy, etc.)
  - OpenOCD
  - CMake
  - Ninja

  idf.py:
  → Script de control (frontend)
  → Maneja TODO lo anterior
  ```

Para cada arquitectura hay un `toolchain` distinto, Ejs:

| CPU               | Toolchain              |
| ----------------- | ---------------------- |
| x86-64            | `gcc`                  |
| ARM Cortex-M      | `arm-none-eabi-gcc`    |
| ESP32 (Xtensa)    | `xtensa-esp32-elf-gcc` |
| ESP32-C3 (RISC-V) | `riscv32-esp-elf-gcc`  |
