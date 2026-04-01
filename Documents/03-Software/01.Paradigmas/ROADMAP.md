# Roadmap de Paradigmas de Programación (80/20 Enfoque Práctico)

Este roadmap sigue el enfoque **80/20**:  
Aprende solo **el 20% esencial** de cada paradigma → **aplícalo con un proyecto pequeño** →  
**profundiza únicamente si lo necesitas** durante la práctica.

---

# Programación Imperativa

## Fundamentos (20%)

1. [x] ~Filosofia~
2. [x] ~Proposito~
3. [x] ~Conceptos Fundamentales~
4. [x] ~Ventajas y desventajas~
5. [x] ~Reglas del paradigmas~
6. [x] ~Variantes del paradigma~

- [-] **Proyecto (q aplica este paradigma)**: Simulación de Tráfico en una Intersección
  - [x] Variables para autos: posición, dirección, velocidad.
  - [x] Variables para semáforos: color actual, tiempo restante, prioridad de vía.
  - Sistema para avanzar o retroceder
  - Condicionales para decidir si autos avanzan o esperan según semáforo.
  - **Resumen**: 8 vias, 8 semafors, bucle inifinito hazta finaliza:
    - en cada frame/tick puedo decidir que semaforo poner en verde: 1 tick amarillo, luego verde
    - Condicionales para si un caminio se puede movilizar (1 carro) 2 tick en el centro
    - Array bidimencional simulando las vias:
      ```
      [
        [1, 1, 0, 1, 0, 1, 1]
        [1, 1, 0, 1, 0, 1, 1]
        [1, 1, 0, 1, 0, 1, 1]
        [0, 0, 0, 0, 0, 0, 0]
        [1, 1, 0, 0, 0, 1, 1]
        [0, 0, 0, 0, 0, 0, 0]
        [1, 1, 0, 1, 0, 1, 1]
        [1, 1, 0, 1, 0, 1, 1]
        [1, 1, 0, 1, 0, 1, 1]
      ]
      ```

> - **Tick**: Unidad de tiempo de un programa, se podria deducir como un `frame`

---

# Programación Orientada a Objetos (POO)

1. [x] **Introduccion**:
   - [x] Que es POO
   - [x] Historia de POO
   - [x] Ventajas y desventajas de POO
2. [x] **Fundamentos**:
   - [x] Que es un objeto
   - [x] Encapsulamiento
   - [x] Herencia
     - [x] overriding de metodos
     - [x] metodos virtuales
     - [x] clases selladas
     - [x] clases abstractas
     - [x] Interfaces
   - [x] Polimorfismo
     - [x] Tipos de polimorfismo
3. [-] **Aplicacion y usos**
   - [ ] Clases e instancias
   - [ ] Constructores y destructores
   - [ ] Variables y metodos de instancia
   - [ ] Variables y metodos estaticos
   - [ ] Getters y setters
   - [ ] sintaxis get y set
   - [ ] La referencia `self` / `this`
   - [ ] POCOs / DTOs
4. [ ] **Principios SOLID**
   - [ ] **S**: Single Responsibility Principle
   - [ ] **O**: Open/Closed Principle
   - [ ] **L**: Liskov Substitution Principle
   - [ ] **I**: Interface Segregation Principle
   - [ ] **D**: Dependency Inversion Principle
5. [ ] **Principios kiss y dry**
   - [ ] **Kiss**: Keep It Simple, Stupid
   - [ ] **Dry**: Don't Repeat Yourself

- **Proyecto:** "Gestor de Biblioteca"
  - Crear un programa con clases como `Libro`, `Usuario`, y `Prestamo`.
  - Simular préstamos, devoluciones y mostrar el catálogo.
  - Si notas duplicación o dificultad al extender funciones, **profundiza en herencia y polimorfismo**.

---

# Programación Estructurada

## Fundamentos (20%)

1. [ ] Filosofia (+ Diferencia entre sus variantes)
2. [ ] Proposito
3. [ ] Ventajas y desventajas
4. [ ] Conceptos Fundamentales
5. [ ] Reglas del paradigmas
6. [ ] Variantes del paradigma

- [ ] **Proyecto:** "Mini Calculadora Modular"
  - Crear una calculadora donde cada operación (suma, resta, etc.) sea una función independiente.
  - Enfocarse en dividir el código en partes reutilizables.
  - Si notas redundancia o dificultad al ampliar funciones, **profundiza en modularidad y alcance de variables**.

---

# Programación Declarativa

## Fundamentos (20%)

1. [ ] Filosofia (+ Diferencia entre sus variantes)
2. [ ] Proposito
3. [ ] Ventajas y desventajas
4. [ ] Conceptos Fundamentales
5. [ ] Reglas del paradigmas
6. [ ] Variantes del paradigma

- **Proyecto:** "Base de Conocimiento Simple"
  - Crear un pequeño sistema en Prolog o similar que responda preguntas sobre un conjunto de hechos (por ejemplo, relaciones familiares).
  - Si surge dificultad con la inferencia o las consultas, **aprende justo eso antes de seguir**.

---

---

# Programación Funcional

## Fundamentos (20%)

1. [ ] Qué es una función pura y cómo se diferencia de una subrutina
2. [ ] Inmutabilidad y ausencia de efectos secundarios
3. [ ] Funciones de orden superior y composición
4. [ ] Recursión vs iteración
5. [ ] Lenguajes representativos: Lisp, Haskell, Elixir, JavaScript (funcional parcial)

- **Proyecto:** "Procesador de Datos con Funciones Puras"
  - Crear un programa que transforme listas de datos (map, filter, reduce) sin modificar los originales.
  - Si necesitas entender recursión o closures, **pausa y estudia esos conceptos puntuales**.

---

# Programación Basada en Componentes

## Fundamentos (20%)

1. [ ] Extensión moderna del POO enfocada en _reutilización y ensamblaje_
2. [ ] Componentes independientes y comunicación entre ellos
3. [ ] Concepto de interfaz y desacoplamiento
4. [ ] Ejemplos: React (JS), Unity (C#), Web Components

- **Proyecto:** "Interfaz Modular de Tienda Online"
  - Crear una app donde cada parte (carrito, catálogo, buscador) sea un componente separado.
  - Si encuentras problemas de comunicación entre componentes, **aprende sobre props, eventos o interfaces**.

---

# Programación Orientada a Eventos

## Fundamentos (20%)

1. [ ] Qué son los eventos y cómo reaccionan los programas ante ellos
2. [ ] Ciclo de vida de un evento
3. [ ] Callbacks y manejadores de eventos
4. [ ] Uso común en interfaces gráficas y entornos interactivos

- **Proyecto:** "Panel Interactivo de Sensores"
  - Crear un dashboard que responda a eventos (clics, datos en tiempo real).
  - Si necesitas asincronía o promesas, **detente y aprende lo justo para seguir**.

---

# Programación Concurrente y Reactiva

## Fundamentos (20%)

1. [ ] Qué es la concurrencia y cómo se diferencia del paralelismo
2. [ ] Hilos, procesos y tareas asíncronas
3. [ ] Modelos de comunicación (mensajes, estados compartidos)
4. [ ] Concepto de reactividad (Rx, streams de datos)

- **Proyecto:** "Simulador de Sensores Concurrentes"
  - Crear un sistema donde múltiples sensores envíen datos simultáneamente.
  - Mostrar cómo se procesan en tiempo real sin bloquear el programa.
  - Si aparecen bloqueos o condiciones de carrera, **pausa y estudia sincronización**.

---
