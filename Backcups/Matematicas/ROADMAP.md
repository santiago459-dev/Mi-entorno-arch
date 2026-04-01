# Equema que debo completar para cada tema antes de pasar al siguiente

1. **Definicion Formal** + Defincion con mis propias palabras
2. **Lista de propiedades** y/o teoremas clave
3. **Pruebas o justificaciones** basicas de esas propiedades
4. **Algoritmos y procedimientos** de calculo paso a paso
5. **Ejercicios de modelado** (traduce un problema real)
6. **Mini‑proyecto o implementación en código**

# Aritmética — Enfoque estructural y lógico

1. [ ] Comprender qué es la aritmética
   - [ ] Diferenciarla del álgebra y la lógica matemática
   - [ ] Entender su objetivo: describir y analizar la estructura de los números y sus relaciones
   - 🧠 **Proyecto:** "Simulador de operaciones humanas"
     - Crea un programa que “razone” como una persona resolvería 3 + 4 o 12 ÷ 3.
     - El objetivo es que el programa explique cada paso en texto (no solo el resultado), mostrando _cómo entiende_ cada operación.

2. [ ] Estructura del número
   - [ ] Tipos de números: naturales, enteros, racionales e irracionales
   - [ ] Concepto de valor posicional y magnitud
   - [ ] Sistema decimal y bases numéricas (cómo cambian la representación)
   - 🧠 **Proyecto:** “Descomponedor de números”
     - Escribe un código que descomponga un número en su estructura interna:  
       Ejemplo: 432 → 400 + 30 + 2 → {centenas: 4, decenas: 3, unidades: 2}
     - Reflexiona en código sobre _cómo se forma un número_ en base 10.

3. [ ] Operaciones fundamentales
   - [ ] Suma y resta → relación directa e inversa
   - [ ] Multiplicación y división → repetición y reparto
   - [ ] Cómo derivan unas operaciones de otras
   - 🧠 **Proyecto:** “Motor de operaciones básicas”
     - Implementa un sistema que realice suma, resta, multiplicación y división **sin usar operadores aritméticos directos (`+`, `-`, `*`, `/`)**.
     - Debes usar repeticiones, comparaciones y lógica.
     - Objetivo: entender qué _estructura lógica_ hay detrás de cada operación.

4. [ ] Propiedades estructurales de las operaciones
   - [ ] Conmutativa, asociativa y distributiva
   - [ ] Elementos neutros e inversos
   - [ ] Cómo estas propiedades permiten reorganizar expresiones manteniendo su valor lógico
   - 🧠 **Proyecto:** “Verificador de propiedades”
     - Programa que pruebe si una operación cumple con las propiedades conmutativa, asociativa y distributiva.
     - Entrada: conjuntos de números y operación.
     - Salida: texto que indique si se cumple o no cada propiedad.

5. [ ] Relaciones y equivalencias
   - [ ] Igualdad y desigualdad: su significado lógico
   - [ ] Equivalencia estructural entre expresiones distintas
   - 🧠 **Proyecto:** “Analizador de igualdad”
     - El programa recibe dos expresiones (como cadenas de texto), las evalúa y determina si son _estructuralmente equivalentes_.
     - Ejemplo: `3 + 2` y `2 + 3` → equivalentes por conmutatividad.

6. [ ] Múltiplos y divisores
   - [ ] Qué significa dividir realmente (estructura de factores)
   - [ ] MCD y MCM: por qué se buscan y qué representan estructuralmente
   - [ ] Aplicación en fracciones y proporciones
   - 🧠 **Proyecto:** “Analizador de estructura numérica”
     - Implementa un sistema que muestre la descomposición en factores primos y resalte visualmente (texto) los múltiplos y divisores de un número dado.
     - Enfócate en mostrar las relaciones estructurales (no solo listas de números).

7. [ ] Fracciones desde su estructura
   - [ ] Interpretar numerador y denominador como partes de una relación
   - [ ] Equivalencia y proporcionalidad
   - [ ] Operaciones entre fracciones entendidas desde su estructura lógica
   - 🧠 **Proyecto:** “Simulador de fracciones equivalentes”
     - Dado una fracción, genera todas sus equivalentes hasta cierto límite.
     - Explica en texto _por qué_ son equivalentes (relación proporcional entre numerador y denominador).

8. [ ] Potencias y raíces
   - [ ] Qué representan estructuralmente (repetición o descomposición)
   - [ ] Relación con multiplicación y división
   - [ ] Propiedades y su justificación lógica
   - 🧠 **Proyecto:** “Analizador de crecimiento”
     - Dado un número base, genera una tabla que muestre su crecimiento por potencias y su descomposición inversa por raíces.
     - Reflexiona en el código sobre el patrón estructural (crecimiento vs. descomposición).

9. [ ] Proporcionalidad y razón
   - [ ] Analizar relaciones entre magnitudes
   - [ ] Conexión con fracciones, porcentajes y escalas
   - 🧠 **Proyecto:** “Balanceador de proporciones”
     - Crea un programa que, dadas tres magnitudes de una proporción `a:b = c:x`, encuentre `x` **explicando el proceso paso a paso**.
     - El foco es entender cómo la proporción se mantiene estructuralmente igual.

10. [ ] Pensamiento algebraico inicial
    - [ ] Ver operaciones como estructuras generales
    - [ ] Pasar de ejemplos numéricos a relaciones abstractas
    - [ ] Uso simbólico sin perder el sentido estructural
    - 🧠 **Proyecto:** “Analizador simbólico simple”
      - Simula la lógica de un mini-motor algebraico:
        - Recibe expresiones con letras y números (como `2x + 3x`).
        - Detecta patrones estructurales y los simplifica (`2x + 3x = 5x`).
      - No necesitas álgebra, solo patrones aritméticos generalizados.

11. [ ] Resolución estructural de problemas
    - [ ] Identificar qué se busca (meta del problema)
    - [ ] Reconocer la estructura subyacente (comparación, reparto, suma, etc.)
    - [ ] Diseñar secuencias de operaciones válidas y lógicamente coherentes
    - 🧠 **Proyecto:** “Intérprete lógico de problemas”
      - Tu programa recibe un texto corto (“Tengo 3 manzanas y compro 2 más”) y traduce eso a una estructura aritmética (`3 + 2`).
      - El objetivo es _entender la estructura del problema antes de calcularlo_.

12. [ ] Desarrollo del pensamiento lógico
    - [ ] Razonamiento deductivo: inferir lo que se sigue de cada paso
    - [ ] Coherencia y consistencia en los razonamientos
    - [ ] Detectar errores por contradicción o ruptura de estructura
    - 🧠 **Proyecto:** “Razonador paso a paso”
      - Programa que resuelve operaciones complejas pero **explica en texto cada paso lógico** antes de mostrar el resultado.
      - Por ejemplo:
        - Paso 1: identifico que hay una multiplicación antes que una suma
        - Paso 2: resuelvo la multiplicación
        - Paso 3: sumo los resultados

13. [ ] Conexión con otras áreas
    - [ ] Cómo la aritmética fundamenta el álgebra y la geometría
    - [ ] Patrones numéricos como base de funciones
    - [ ] Transición del razonamiento aritmético al estructural general
    - 🧠 **Proyecto:** “Mapa de estructuras”
      - Crea un programa que muestre cómo una idea aritmética se conecta con otra (por ejemplo, multiplicación → área en geometría, división → pendiente en álgebra).
      - Salida en texto: relaciones entre operaciones y conceptos.

## 🧩 Proyecto Final — “Motor Aritmético Estructural”

### 🎯 Objetivo:

Evaluar si dominas la **lógica estructural** de la aritmética y estás listo para **pre-álgebra**.

### 🧠 Requisitos:

1. Modularidad → Cada módulo representa un concepto (números, operaciones, relaciones, fracciones, proporciones).
2. Explicativo → El programa debe **explicar cómo razona** cada operación antes de resolverla.
3. Diagnóstico → Si el programa no puede resolver algo, debe indicar _en qué parte del razonamiento falla_ (por ejemplo: “no entiendo cómo comparar fracciones no equivalentes”).

### 💡 Idea base:

Un “mini-intérprete aritmético”:

- Entrada: texto como `2/3 + 1/2` o `3 + (4 × 2)`
- Proceso:
  1. Analiza la estructura del problema (operaciones, jerarquías, equivalencias).
  2. Ejecuta paso a paso explicando su razonamiento.
  3. Si falla, informa en qué módulo (concepto) hubo un error lógico.
- Salida:

---

2. [ ] Pre-Algebra
3. [ ] Algebra 1
4. [ ] Geometria
5. [ ] Algebra 2
6. [ ] Trigonometria
7. [ ] Pre-calculo
8. [ ] Probabilidad y estadistica
9. [ ] calculo 1
10. [ ] calculo 2
11. [ ] estaditica avanzada
12. [ ] calculo multivariable
13. [ ] Ecuaciones diferenciales
14. [ ] Algebra lineal

# Esquema para aprender cualquier tema bien antes de pasar al siguiente

| Paso                            | Objetivo                                    |
| ------------------------------- | ------------------------------------------- |
| 1. Comprensión del concepto     | Entender de qué se trata es lo primero.     |
| 2. Teoría base                  | Saber el "por qué" y "cómo funciona".       |
| 3. Reglas y propiedades clave   | Te da herramientas para resolver problemas. |
| 4. Ejercicio paso a paso guiado | Te asegura que entiendes la aplicación.     |
| 5.Ejercicios propios sin ayuda  | Es donde realmente aprendes.                |
| 6. Técnica Feynman              | Demuestra si entiendes de verdad.           |
| 7. Check de dominio total       | Autovalidación antes de avanzar.            |

# Aritmética

## Fundamentos

1. [x] ~¿Qué es la aritmética?~
2. [x] ~¿Para qué sirve?~
3. [x] ~¿Dónde se aplica?~
4. [x] ~¿Por qué es importante?~

## Conceptos Previos

1. [x] ~Qué son números~
2. [x] ~Qué es valor posicional~
3. [x] ~Qué son las operaciones~
4. [x] ~Qué son las propiedades~
5. [x] ~Qué son las fracciones~
6. [x] ~Qué son los decimales~
7. [x] ~Qué es el porcentaje~
8. [x] ~Qué es la proporción~
9. [x] ~Qué es la jerarquía de operaciones~

## Sección 1 — Base y Lógica Numérica

1. [x] ~Contar y cardinalidad~
2. [x] ~Comparar cantidades (>, <, ==, !=, …)~
3. [x] ~Línea numérica y orden numérico~
4. [x] ~Conjuntos numéricos (ℕ, ℤ, ℚ, decimales, fracciones, irracionales)~

## Sección 2 — Sistema de Numeración

1. [x] ~Sistema decimal (base 10)~
2. [x] ~Valor posicional (unidades, decenas, centenas, …)~
3. [x] ~Lectura y escritura de números~
4. [x] ~Redondeo, truncamiento y estimaciones~

## Sección 3 — Operaciones Fundamentales

### Suma y Resta

1. [x] ~Suma con y sin llevadas~
2. [x] ~Resta con y sin préstamo~
3. [x] ~Propiedades asociadas (conmutativa, asociativa, elemento neutro)~
4. [x] ~Inverso aditivo~

### Multiplicación y División

5. [x] ~Multiplicación por 1 y varias cifras~
6. [x] ~División exacta y con residuo~
7. [x] ~División larga~
8. [x] ~Inverso multiplicativo~

## Sección 4 — Jerarquía de Operaciones

1. [x] ~Orden correcto (paréntesis, exponentes, multiplicación/división, suma/resta)~
2. [x] ~Resolución de paréntesis anidados~
3. [x] ~Reglas de signos~
4. [x] ~Uso de paréntesis y combinaciones~
5. [x] ~Aplicación a problemas reales~

## Sección 5 — Múltiplos, Divisores y Primos

1. [x] ~Qué es múltiplo y qué es divisor~
2. [x] ~Números primos y compuestos~
3. [x] ~Criterios de divisibilidad (2, 3, 5, 9, 10, etc.)~
4. [x] ~MCD (Máximo Común Divisor)~
5. [x] ~MCM (Mínimo Común Múltiplo)~
6. [x] ~Descomposición factorial~

## Sección 6 — Fracciones

1. [x] ~Definición y modelos visuales~
2. [x] ~Tipos de fracciones (propias, impropias, mixtas)~
3. [x] ~Simplificación de fracciones~
4. [ ] Conversión entre impropias y mixtas
5. [ ] Suma y resta con igual y distinto denominador
6. [ ] Multiplicación y división de fracciones
7. [ ] Comparación y orden de fracciones

## Sección 7 — Decimales

1. [ ] Parte entera y parte decimal
2. [ ] Lectura, escritura y ubicación en la recta
3. [ ] Comparación y orden
4. [ ] Conversión fracción ↔ decimal
5. [ ] Suma y resta con decimales
6. [ ] Multiplicación y división con decimales
7. [ ] Redondeo y estimación con decimales

## Sección 8 — Porcentajes

1. [ ] Qué es un porcentaje
2. [ ] Cálculo de porcentaje de una cantidad
3. [ ] Aumentos y descuentos porcentuales
4. [ ] Conversión entre fracción, decimal y porcentaje
5. [ ] Aplicación en problemas cotidianos (IVA, rebajas, propinas)

## Sección 9 — Razones y Proporciones

1. [ ] Definición de razón
2. [ ] Proporciones equivalentes
3. [ ] Regla de tres simple (directa e inversa)
4. [ ] Aplicaciones (planos, escalas, mapas, recetas)

## Sección 10 — Números Enteros y Operaciones

1. [ ] Enteros positivos y negativos
2. [ ] Recta numérica con enteros
3. [ ] Suma y resta con enteros
4. [ ] Multiplicación y división con enteros
5. [ ] Valor absoluto
6. [ ] Problemas con temperaturas, ganancias/pérdidas, etc.

## Sección 11 — Potencias y Raíces (nivel aritmético)

1. [ ] Cuadrados y cubos perfectos
2. [ ] Potencias de 10
3. [ ] Propiedades básicas de potencias
4. [ ] Raíz cuadrada (enteros y visual)
5. [ ] Raíz cúbica (conceptual)
6. [ ] Relación potencia ↔ raíz
