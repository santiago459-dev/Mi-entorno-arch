# Entorno de trabajo

El desarrollo de proyectos **ESP32 en C** se realiza principalmente usando **ESP-IDF**, el framework
oficial de `Espressif`. Este entorno provee el **toolchain**, sistema de compilación, flasheo y
monitoreo necesarios para crear firmware que corre sobre **FreeRTOS** o en configuraciones
cercanas al bare metal.

Todo el flujo se maneja desde **línea de comandos**, aunque puede integrarse con `IDEs` como `vsCode`.

## Entorno en Linux

### Requerimientos

- **ESP-IDF**: framework principal (drivers, FreeRTOS, build system).
- **Toolchain Xtensa / RISC-V**: compilador cruzado para ESP32.
- **Python 3 + pip + venv**: ejecuta scripts y herramientas de ESP-IDF.
- **CMake**: genera el sistema de compilación del proyecto.
- **Ninja**: ejecuta builds rápidos y eficientes.
- **Git**: clonar ESP-IDF y gestionar versiones.
- **Drivers USB / permisos serial**: comunicación y flasheo del ESP32.

### Comandos comunes

- **`idf.py set-target esp32`**: define el chip objetivo.
- **`idf.py menuconfig`**: configura el proyecto (Wi‑Fi, pines, particiones).
- **`idf.py build`**: compila todo el firmware.
- **`idf.py -p <PUERTO> flash`**: graba el firmware en la placa.
- **`idf.py monitor`**: abre el monitor serial.
- **`idf.py flash monitor`**: flashea y abre el monitor en un solo paso.

> [Tutorial en youtube](https://www.youtube.com/watch?v=dOVjb2wXI84&list=LL&index=5&t=742s)
