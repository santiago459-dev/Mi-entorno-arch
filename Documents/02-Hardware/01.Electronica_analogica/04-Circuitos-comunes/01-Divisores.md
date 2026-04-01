# Divisor de Voltaje

Circuito **pasivo** formado por dos resistencias (o impedancias) en serie que permite obtener un
voltaje reducido a partir de un voltaje mayor.

> **impedancia** (`Z`): Oposición **total** que un circuito eléctrico presenta al flujo de
> `corriente alterna`.

## Magnitudes, unidades o constantes

- **Voltaje de salida (V_out)**
  - Porción del voltaje total que aparece sobre `R_2`.
  - **Formula**: `V_out = V_in * (R_2 / (R_1 + R_2))` (Volts)

- **Impedancia del divisor (Z_div)**
  - Impedancia total vista desde la entrada.
  - **Fórmula**: `Z_div = R1 + R2` (ohms)

- **Corriente del divisor (I)**
  - Corriente que circula por ambas resistencias.
  - Fórmula:`I = Vin / (R1 + R2)`

## Partes del circuito

- **R1 (resistencia superior)**
  - Conectada al voltaje de entrada.
  - Determina qué parte del voltaje se **cae** antes de llegar a la salida.

- **R2 (resistencia inferior)**
  - Conectada a tierra.
  - Sobre ella aparece el voltaje escalado que tomamos como salida.

- **Nodo de salida**
  - Punto entre `R1` y `R2` donde se obtiene el voltaje dividido.
  - **Importante**: este nodo no puede entregar corriente alta.

- **V_in**
  - Fuente de voltaje de entrada.

- **V_out**
  - Voltaje reducido según la proporción `R1–R2`.

---

# Divisor de Corriente

Circuito **pasivo** que reparte la corriente de entrada entre dos o más ramas en paralelo,
según la **inversión proporcional** _(Proporcionalidad de 2 var)_ de sus resistencias.

A **diferencia** del divisor de voltaje, aquí la tensión es la misma en todas las ramas,
pero la corriente se distribuye.

## Magnitudes, constantes o variables

- **Corriente total (I_t)**
  - Suma de las corrientes en cada rama.
  - `I_t = I_1 + I_2 ` _(para dos ramas)_
- **Corriente en una rama (I_x)**
  - Regla fundamental del divisor de corriente:
  - `I_x = I_t * ( R_total_paralelo / R_x )`

## Partes del circuito

- **Ramas en paralelo (R_1, R_2, ...)**
  - Resistencias que comparten los mismos dos nodos.
  - Cada una deriva parte de la corriente total según su valor.

- **Nodo de entrada**:
  - Punto donde ingresa la corriente total It.

- **Nodo común / retorno**
  - Punto donde todas las corrientes se suman y regresan a la fuente.

- **Fuente de corriente o voltaje**
  - Si es fuente de voltaje, la corriente se distribuye según las resistencias.
  - Si es fuente de corriente, el reparto es más directo (It fija).
