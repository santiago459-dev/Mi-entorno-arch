# Múltiplo y Divisor

## Multiplo

Es el **resultado de multiplicar** un numero por un **numero entero**, siguiendo la siguiente "analogica":
`A` es **multiplo** de `B` **si existe un numero entero** `K` tal que `A = B x K`

**Ejemplo**:

- Multiplos de `4`:
  - `4 x 1 = 4`; `4 x 2 = 8`; `4 x 3 = 12`; `4 x 4 = 16`; `4 x 5 = 20`; `4 x 6 = 24`; `4 x 7 = 28`; `4 x 8 = 32`; `4 x 9 = 36`; etc...

> Osea `4`, `8`, `12`, `16`, `20`, `24`, `28`, `32`, `36`, `40`, etc... **son multiplos de 4**. _Son el resultado
> basicamente_

## Divisor

Un divisor de un número es **otro número que lo divide de forma exacta, sin dejar residuo**. Es decir:
`B` es divisor de `A` **si** `A / B` **es exacto**

**Ejemplo**:

- Divisores de `12`:
  - `12 / 1 = 12`; `12 / 2 = 6`, `12 / 3 = 4 `, `12 / 4 = 3`, `12 / 6 = 2`, `12 / 12 = 1`

> osea: `1`, `2`, `3`, `4`, `6`, `12` **son divisores de 12**. Numeros q den resultados sin residuo

---

# Números primos y compuestos

## Numeros primos

Un número primo es aquel que **solo tiene 2 divisores**: `1` y **él mismo**. No se puede descomponer en
otros números enteros.

**Ejemplos**:

- `2` → **divisores**: `1` y `2` ✅
- `3` → **divisores**: `1` y `3` ✅
- `5` → **divisores**: `1` y `5` ✅
- `7` → **divisores**: `1` y `7` ✅

## Números compuestos

Un número compuesto es aquel que **tiene más de 2 divisores**. **Se puede descomponer en factores
distintos** de `1` y **él mismo**.

**Ejemplos**:

- `4` → **divisores**: `1`, `2`, `4`, etc... (más de 2) → **compuesto**.
- `6` → **divisores**: `1`, `2`, `3`, etc... (más de 2) → **compuesto**.
- `9` → **divisores**: `1`, `3`, `9`, etc... (más de 2) → **compuesto**.

---

# MCD y MCM

## Maximo Común Divisor (MCD)

Es el **mayor número que divide exactamente a dos o más números**. En otras palabras: el número
más grande que es divisor común de todos ellos.

**Ejemplo**:

- Divisores de `18`: 1, 2, 3, 6, 9, 18
- Divisores de `24`: 1, 2, 3, 4, 6, 8, 12, 24
  - **Comunes**: `1`, `2`, `3`, `6`
  - **El máximo es**: `6`
    - `MCD(18,24)=6`

> Se usa para **simplificar fracciones**.

### Metodo para encontrar MCD de 2 numeros a la vez - Algoritmo de Euclides

- **Concidera**: `48` y `18`

1. _Divide el numero mayor entre el menor_:
   - `48 / 18 = 2` residuo `12`

2. _Ahora tomo el residuo_ `(18,12)`:
   - `18 / 12` residuo `6`

3. _Ahora tomo el residuo_ `(12,6)`;
   - `12 / 6` residuo `0`

4. _El ulitmo divisor disto de_ `0` _es_ `6`, _entonces_:
   - `MCD(48,18) = 6`

> **Aclaracion**: Cuando el residuo de la division sea cero, se detiene y el penultimo valor
> (antes de 0) se toma como el MCD

## Mínimo Común Múltiplo (MCM)

Es el **menor número positivo** que es múltiplo común de dos o más números. En otras palabras: el
número más pequeño en el que ambos “coinciden” al hacer su lista de múltiplos.

**Ejemplo**:

- Múltiplos de `6`: 6, 12, 18, 24, 30, 36…
- Múltiplos de `8`: 8, 16, 24, 32, 40…
  - **Comunes**: `24`, `48`, …
  - **El mínimo es**: `24`

> Se usa para **sumar fracciones con denominadores distintos**.

### Metodo para encontrar MCM de 2 numeros a la vez - Formula con MCD

- **Formula general**:

```

                a x b
  MCM(a,b) = ----------- = ?
              MCD(a, b)

```

- **Concidera**: `48` y `18`

1. _Buscar el MCD de_ `48` y `18`:
   - En este caso es `MCD(48,18) = 6`.

2. _Calcula el producto_:
   - `48 x 18 = 864`

3. _Divide_:
   - `864 / 6  = 144`

4. _El minimo comun divisor de_ `48` y `18`, _Es_:
   - `MCM(48,18) = 144`

- > Con la formula: `MCM = 48x18 | 6 = 864 | 6 = 144`
