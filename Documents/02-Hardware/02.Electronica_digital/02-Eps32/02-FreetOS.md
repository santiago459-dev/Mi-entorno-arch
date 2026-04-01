# FreeRTOS

FreeRTOS es un **sistema operativo en tiempo real (RTOS)** diseñado para **microcontroladores** y
sistemas embebidos. Su función principal es **administrar la ejecución concurrente de múltiples
tareas** de forma determinista, es decir, con tiempos de respuesta predecibles.

En el contexto del **ESP32**, FreeRTOS permite aprovechar:

- **Multitarea real** sobre uno o dos núcleos
- **Separación clara de responsabilidades** (red, sensores, lógica)
- **Control preciso del tiempo** mediante prioridades e interrupciones

No es un sistema operativo “completo” como Linux: **no hay procesos, usuarios ni memoria virtual**.
Todo corre en el mismo espacio de memoria, priorizando **eficiencia, control y bajo consumo**.

## Servicios que provee

1. **Gestión de tareas (Tasks)**
   - Permite definir múltiples funciones independientes que se ejecutan concurrentemente.
   - Cada tarea tiene **prioridad**, **stack propio** y estado (running, ready, blocked, suspended).

2. **Planificador (Scheduler)**
   - Decide qué tarea se ejecuta en cada instante según prioridades y estado.
   - Es **determinista**: una tarea de mayor prioridad siempre preemp­ta a una de menor prioridad.

3. **Delays y temporización**
   - Funciones para suspender tareas por tiempo definido sin bloquear la CPU.
   - Permite diseño basado en tiempo real sin bucles ocupados (busy-wait).

4. **Colas (Queues)**
   - Mecanismo seguro para **comunicación entre tareas** o entre interrupciones y tareas.
   - Garantiza integridad de datos sin acceso concurrente peligroso.

5. **Semáforos (Semaphores)**
   - Sincronizan tareas y controlan acceso a recursos compartidos.
   - Útiles para señalización de eventos (ej: interrupción → tarea).

6. **Mutex**
   - Variante de semáforo con **herencia de prioridad**.
   - Evita inversión de prioridades al proteger recursos compartidos.

7. **Timers de software**
   - Ejecutan callbacks tras cierto tiempo o de forma periódica.
   - Funcionan como temporizadores sin depender de hardware dedicado.

8. **Gestión de interrupciones (ISR-safe APIs)**
   - Conjunto de funciones seguras para usar dentro de interrupciones.
   - Permite despertar tareas o enviar datos desde una ISR.

9. **Hooks y callbacks del sistema**
   - Puntos de extensión para reaccionar a eventos del sistema (idle, stack overflow, malloc fail).
   - Útiles para depuración y control fino del sistema.

10. **Soporte multiprocesador (en ESP32)**
    - FreeRTOS en ESP32 soporta **SMP** o asignación de tareas por núcleo.
    - Permite separar tareas críticas y de red en distintos cores.
