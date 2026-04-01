# Herramientas

Son métodos sistemáticos que permiten **analizar, simplificar o resolver** circuitos eléctricos y
electrónicos. La mayoría proviene de los **principios de linealidad** y de las **leyes
fundamentales de circuitos** (Ohm, Kirchhoff) o de la necesidad de representar señales y
componentes en formas equivalentes para facilitar su estudio.

---

## Superposición

Permite analizar un circuito lineal con múltiples fuentes separando el efecto de cada una y luego
sumando los resultados.

- **Formula**: _(no tiene fórmula directa, es un procedimiento basado en linealidad)_
- **Ejemplo**: Si un circuito tiene una fuente de `10 V` y otra de `5 A`, se calcula la corriente
  en la resistencia actuando **solo** la fuente de `10 V` (apagando la de 5 A), luego solo la de `5A`, y al final se suman ambas respuestas.

---

## Teorema de Thevenin

Convierte cualquier red lineal vista desde dos terminales en un **voltaje equivalente en serie con una resistencia**.

- **Formula**:
  - `Vth = V_oc` (voltaje en circuito abierto)
  - `Rth = Voc / Isc` (opcionalmente)
- **Ejemplo**: Una red compleja que entrega 12 V en circuito abierto y una corriente de corto de 3 A se reemplaza por un Thevenin con: `Vth = 12 V`, `Rth = 4 Ω`.

---

## Teorema de Norton

Es equivalente a Thevenin, pero usa una **fuente de corriente en paralelo con una resistencia**.

- **Formula**:
  - `In = Isc`
  - `Rn = V_oc / Isc`
- **Ejemplo**: Una red que entrega 2 A cuando se cortocircuitan los terminales y 10 V en circuito abierto tiene un Norton: `In = 2 A`, `Rn = 5 Ω`.

---

## Impedancias

Permite representar la oposición al paso de corriente en **AC**, unificando resistencias, inductores y capacitores en un solo modelo complejo.

- **Formula**:
  - Resistencia: `Z = R`
  - Inductor: `Z = jωL`
  - Capacitor: `Z = 1 / (jωC)`
- **Ejemplo**: Un capacitor de 10 µF a 1000 rad/s tiene: `Z = 1 / (j 1000 × 10e-6) = -j100 Ω`.

---

## Fasores

Transforman señales sinusoidales en representaciones en **el plano complejo**, facilitando resolver AC como si fuera DC.

- **Formula**:
  - `V(t) = Vm cos(ωt + φ) → Fasor: V = Vm/√2 ∠ φ`
- **Ejemplo**: La señal `10 cos(100t + 30°)` se transforma en un fasor: `7.07 ∠ 30°`.

---

## Mallas (Método de corrientes de malla)

Resuelve circuitos encontrando corrientes cerradas alrededor de las mallas.

- **Formula**: No tiene una fórmula universal; se aplica **KVL** escribiendo ecuaciones de la forma:
  - `ΣV = 0`.
- **Ejemplo**: En una malla con una resistencia de 10 Ω y fuente de 5 V:  
  `-5 + 10I = 0 → I = 0.5 A`.

---

## Nodos (Método de nodos)

Resuelve circuitos trabajando con **tensiones en nodos** usando KCL.

- **Formula**:
  - Ecuación general de nodo: `Σ (Vn − Vk) / Rnk = 0`
- **Ejemplo**: Si un nodo está conectado a tierra por 10 Ω y a 5 V por 20 Ω:  
  `(Vn - 0)/10 + (Vn - 5)/20 = 0 → Vn = 3.33 V`.

---

## Diagramas de Bode

Herramienta para analizar **frecuencia**, muy usada en filtros, control y amplificadores.

- **Formula**: No hay fórmula única, son gráficas:
  - Magnitud: `20 log10(|H(jω)|)`
  - Fase: `arg(H(jω))`
- **Ejemplo**: Un RC con `H(jω) = 1 / (1 + jωRC)` muestra caída de -20 dB/dec desde su frecuencia de corte.

---

## Transformada de Laplace

Convierte ecuaciones diferenciales en algebraicas para analizar sistemas dinámicos.

- **Formula**:
  - `L{f(t)} = ∫₀∞ f(t) e^{-st} dt`
- **Ejemplo**: `L{e^{-2t}} = 1 / (s + 2)`.

---

## Transformada de Fourier

Representa señales como suma de senoidales, útil para frecuencias, espectros y análisis de ruido.

- **Formula**:
  - `F(ω) = ∫_{-∞}^{∞} f(t) e^{-jωt} dt`
- **Ejemplo**: Una onda cuadrada genera armónicos impares visibles en el espectro.

---

## Diagramas de Karnaugh (Digital)

Simplifican expresiones lógicas reduciendo compuertas en circuitos digitales.

- **Formula**: _(no tiene fórmula; es un método de agrupación)_
- **Ejemplo**: La función `F(A,B,C) = Σ(1,3,5,7)` se simplifica a `F = A + BC`.

---

## Álgebra Booleana (Digital)

Conjunto de reglas para manipular funciones lógicas.

- **Formula**:
  - Identidad: `A + 0 = A`
  - Complemento: `A + A' = 1`
  - Producto: `A·1 = A`
- **Ejemplo**: `A·B + A·B' = A(B + B') = A`.

---

## Estados y Tablas de Transición (Digital)

Herramienta para diseñar secuenciales como flip-flops o máquinas de estados.

- **Formula**: _(no contiene fórmula; es un procedimiento lógico)_
- **Ejemplo**: Un contador binario usa una tabla que define cómo pasa de 00 → 01 → 10 → 11 → 00`.
