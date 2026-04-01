# Paradigma Imperativo

Se basa en la idea de dar **órdenes explícitas** al computador para que ejecute acciones en un orden
definido. Se podria interpretar como seguir una recesta **paso a paso**.

- El programador **controla** cómo se hacen las cosas, no solo qué resultado se busca.
- Las variables **Cambian/Mutan** constantemente según las instrucciones.

## Proposito

**Describir** de forma explícita cómo resolver un problema mediante una **secuencia de pasos**.

- Es ideal cuando se requiere **control preciso sobre el flujo de ejecución**.
- Se usa en contextos donde el **rendimiento**, la **claridad** secuencial o el **control** bajo nivel son
  importantes

## Conceptos Fundamentales

Estos son los pilares del pensamiento imperativo:

- **Estado**: representación de la memoria o las variables en un momento dado.
- **Instrucción**: orden que cambia el estado del programa.
- **Secuencia**: ejecución ordenada de las instrucciones.
- **Control de flujo**: decisiones y repeticiones (if, for, etc.) que modifican el orden natural de
  ejecución.
- **Entrada/Salida**: comunicación entre el programa y su entorno (teclado, archivos, etc.).
- **Subrutinas o funciones**: bloques de código reutilizables que dividen tareas grandes en pasos más
  pequeños.

## Ventajas

- **Claridad secuencial**: el código refleja paso a paso el flujo de ejecución.
- **Alta eficiencia**: permite controlar los recursos del sistema (memoria, tiempo de CPU, etc.).
- **Aprendizaje rápido**: es el paradigma más intuitivo para principiantes.
- **Base de otros paradigmas**: la mayoría de los lenguajes modernos incluyen raíces imperativas.

## Desventajas

- **Difícil de mantener**: cuando el código crece (muchas variables, condiciones y dependencias).
- **Poca abstracción**: se centra más en el “cómo” que en el “qué”, lo que puede dificultar la
  comprensión del propósito global.
- **Mayor probabilidad de errores**: debido a la mutación de estados.
- **Difícil de paralelizar**: ya que las instrucciones suelen depender del estado anterior.

## Reglas del Paradigma Imperativo

- **Sigue una secuencia lógica**
  - cada instrucción debe tener sentido en el orden en que se ejecuta.
- **Usa variables para almacenar estado**
  - modifica su valor de forma controlada.
- **Evita dependencias innecesarias**
  - entre partes del código (aunque son inevitables en cierta medida).
- **Controla el flujo explícitamente**
  - usa condicionales y bucles para guiar la ejecución.
- **Agrupa código repetido en funciones o subrutinas**
  - para mantener claridad.

## Variantes del Paradigma Imperativo

Dentro del paradigma imperativo nacen otros subestilos más especializados:

- **Programación estructurada**:
  - evita el uso de goto y organiza el código en bloques lógicos (if, while, for).
- **Programación procedimental**:
  - divide el programa en funciones o procedimientos reutilizables.
- **Programación modular**:
  - estructura el código en módulos independientes y bien definidos.
- **Programación orientada a objetos**:
  - aunque más moderna, sigue siendo imperativa en esencia, solo que encapsula estado y comportamiento
    dentro de objetos.
