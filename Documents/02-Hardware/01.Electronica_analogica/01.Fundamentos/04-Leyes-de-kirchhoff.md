# Leyes de Kirchhoff

Se utilizan para **analizar** circuitos eléctricos, permitiendo encontrar `corrientes`, `tensiones` y
`potencias` **en cualquier parte del circuito**, incluso cuando no son simples (por ejemplo, cuando
hay múltiples fuentes, ramas y nodos).

- **Nodo**: Un punto de conexión donde convergen dos o más ramas (componentes).
  - Un conductor entre dos puntos no forma un nodo por sí solo; se **necesita la unión de al menos
    dos o más componentes** para tener un nodo.

- **Rama**: Es un camino que conecta dos nodos consecutivos.
  - Puede estar compuesta por uno o más elementos (Ej: resistencias, etc.) en **serie**.

- **Malla**: Es un camino cerrado que se puede formar con dos o más ramas.
  - Es un `bucle` o `lazo` que no tiene ningún otro nodo o rama en su interior.

## Ley 1 — Ley de Corrientes de Kirchhoff / Ley de Nodos (LCK)

Se utiliza para analizar como se **distribuye la corriente** cuando un conductor se divide en varias
ramas.

- **Establece que**:
  - La suma de todas las corrientes que entran en un `nodo` es igual a la suma de todas las
    corrientes que salen del mismo

- **Fórmula general**:
  - `∑ I_entrada = ∑ I_salida` o tambien: `∑ I = 0`

### Extra

- Es una consecuencia directa de la **conservación de la carga eléctrica**.
- Esta ley se usa en **métodos** como análisis nodal. Muy usado para resolver circuitos.

> **Resolver circuitos**: Analizar para determinar corrientes y voltajes en cada uno de los
> componentes, asi como la resistencia total equivalente.

## Ley 2 - Ley de Tensiones de Kirchhoff / Ley de Mallas

Se utiliza para analizar **como se reparten los voltajes en un circuito**, especialmente en mallas
cerradas.

- **Establece que**:
  - La suma de todas las diferencia de potencial (volts) en una malla cerrada **es igual a cero**.

- **Fórmula general**
  - `∑ v  = 0`. Incluye:
    - Caídas de voltaje (–)
    - Subidas de voltaje (+)

### Extra

- Surge de la **conservación de la energía**o
- Util en **circuitos con muchas resistencias y fuentes**.
