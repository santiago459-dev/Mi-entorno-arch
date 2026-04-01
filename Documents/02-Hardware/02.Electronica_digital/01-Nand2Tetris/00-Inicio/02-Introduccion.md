# Introducción: Hola, mundo de abajo

En este libro se aprendera `3` cosas:

1. Como funcionan las computadoras.
2. como descomponer problemas complejos en modulos manejables.
3. Como desarrollar sistemas de hardware y software a gran escala.

Estara enfocado en un proceso **practico** _(hands-on)_: creare un sistema computacional completo
y funcional desde cero, empezando con los componentes mas basicos y avanzando hasta un sistema
completo.

Ls lecciones que aprenderas _(-Mucho mas importantes que la computadora en si-)_ surgiran como
**efecto secundarios** del desarrollo del sistema computacional. En otras palabras:

- **Desarrollaras una forma de pensar**

# El mundo de arriba

Un sistema computacional es un monton de capas de abstraccion apiladas una encima de la otra.
la union de todas estas capas es lo que hace posible que las computadoras modernas, y que
acciones que nos parecen simples (como abrir un navegador web) sean posibles.

Los sistemas computacionales modernos son un `iceberg` enorme, con muchas capas de abstraccion.
La mayoria de las personas solo ven la punta del `iceberg` o conocen por encima a nivel
esquemtico.

En este libro comenzaremos desde las `compuertas logicas` hasta `sistemas operativos` y tener
un sistema computacional completo y funcional, aplicando de manera simplificada _(relativamente)_
estas capas de abstraccion.

# Abstracciones

Este libro se enfoca en ir **dividiendo** cada proyecto en **modulos** y tratando cada modulo por
**separado**, en un captulo independente. En resumen: Utilizara un enfoque de **diseño modular**.
pero, ¿que implica un buen **diseño modular**?

- **Poder trabajar en los modulos individuales de manera independiente**, ignorando por completo
  el resto del sistema.
- **Consturir modulos en el orden que queramos**, sin importar el orden en que seran ensamblados
  finalmente.

¿Que es la nocion de abstraccion?

Suele entederse como expresion mental que busca **seperar** en el pensamiento y capturar, de forma
concisa, la **esencia de alguna entidad**. En informatica tomamos esta nocion de manera muy
concreta y la finimos como:

> Descripcion de **<<que hace el componente/entidad>>**, ignorando deliberadamente los detalles de
> **<<como lo hace>>**.

El desarrollo de estas abstracciones suelen construirse capas por capa. Diseñando buenas
abstracciones es un **arte** practico que se aprende con la experiencia y viendo ejemplos.

Por esta razon el libro se basa en el pardigma **abstraccion-implementacion**. Donde cada capítulo
presenta una **abstracción clave** de hardware o software, junto con un **proyecto diseñado para
implementarla** realmente. Cada capitulo invita al lector a concetrarse unicamente en dos cosas:

1. **Comporender** la abstraccion presentanda _(Util por si solo)_
2. **Implementar** utilizando servicios abstractos y bloques de construccion de nivel inferior _(Como
   parte de un sistema mas grande)_

# El mundo de abajo

Las abstracciones subyace en el diseño de un sistema computacional se puede describir de dos
formas:

- **Top-Down**: Las abstraccioens de alto nivel puede expresarse mediante otras mas simples.
- **Down-Top**: Las abstracciones de bajo nivel pueden utilizarse para constuir otras mas complejas.

El recorrido del libro consta de **tres grandes etapas**:

1. **La cima**: Donde las personas escriben y ejecutan programas de lato nivel `(Cap 9-12)`
2. **El desenzo hacia el hardware**: Recorremos el camino que lleva al hardware `(Cap 6-11)`
3. **Las tierras bajas**: Se describe como funciona una plataforma de hardware `(Cap 1-5)`

# Tierra de lenguajes de alto nivel

La abstraccion mas **alta** del libro es el **arte de programar**, donde emprendedores y programdores
imaginan aplicacioes y escriben el software que las hace realidad. Suele estar sentadas en `2`
herramientas tipicas/claves:

- El **lenguage de alto nivel** en el que trabajan
- Una **rica bibliotica de servicios** que lo acompaña.

Estos lenguages ofrecen servicios que permiten hacer cosas sin tener que saber la **abstraccion**
que hay detras de cada linea. Pero si investigamos un poco, cada una de estos servicios vienen
de algun lado, como por ejemplo de: `Sistema operativo anfrition` o la `biblioteca estandar
del lengauge`. (Que es `os` se explica en el `cap 12` que presentan `algoritmos`, `I/O`, ...
Este `os` que desarrollaremos estara ehecho con `Jack` que es un lengauge propio del libro
este se presenta en el `cap 9`).

> Acuerdate que **todo** se puede hacer con hardware y software reales.

# El camino hacia la tierra del hardware

Antes de cualquier programa pueda ejecutarse, este debe **compilarse** que es el proceso de
pasar `caracteres` entendibles por el humano -> `lenguage maquina` que es el lengauge
que entiende la computadora _(`binario`)_. Este proceso de **compilacion** es lo suficientemente
complejo para dividirse en 3 capas:

- Un **compliador**
- Una **implementacion de maquina virtual (VM)**
- Un **ensamblador**

La tarea de traduccion del compilador sa realiza **en dos etapas**:

1. **Análisis sintáctico (syntax analysis)**: Se ve en el `cap 10`
2. **Generación de código (code generation)**: se ve en el `cap 11`

# Tierra de hardware

Esta es la seccion mas **profundo** del libro: **el descenso desde el lenguaje maquina hasta
la maquina misma**, el punto en el que el **Software fianlmente se encuentra con el Harware**.

Aqui es donde entra **Hack**: Es un sistema computacional de proposito _(Puede relizar amplia
cantidad de tareas comunes)_, Diseñado para lograr un equilibrio entre **simplicidad y potencia**.

El plan completo **(orden del devenir)**:

1. **Construcción de compuertas lógicas elementales** `(cap 1)`.
2. **Chips combinacionales y secuenciales** `(cap 2-3)`.
3. **Diseño de una arquitectura de computadora típica** `(cap 4-5)`.
4. **Jerarquía típica de software** `(cap 6-8)`.
5. **Implementación de un compilador** `(cap 10-11)` para un lenguaje moderno `Poo`.
6. **Diseño e implementación de un sistema operativo simple** `(cap 12)`.

> **Basicamente**: el `sistema hack` es el que desarrollaremos a lo largo del libro, es una idea
> conceptual original y desarrollada por los creadores de `nand2tetris`
