# 1.1 Antecedentes

Este capitulo se enfoca en la construcicon de una familia de chips llamados **Puertas Booleanas**,
dado que las `Puertas logicas` son **implementaciones fisicas** de las `funciones booleanas`
comenzaremos con una introdccuion breve a **algebra booleana**. Luego mostramos como las `puertas
logicas booleanas` que implentan estas `funciones bololeanas` simplens puede **interconectarse**
para ofrecer la funcionalidad de **chips mas complejos**.

En resumen:

Las `puertas logicas` implementan las `funciones booleanas` de manera fisica. Con la union de
estas `puertas logicas fisicas` podremos **consturir** funcionalidades de chips mas complejos.

---

---

# 1.1.1 Algebra Booleana

El algebra booleana trata con **valores booleanos** tambien llamados `binarios (0,1)` _(on/off)_.

Una **funcion booleana** es una funcion que **opera sobre entradas binarias** y devuelve salidas  
binarias. Las funciones booleanas juegan un papel central en el hardware:

- Espesifacion del hardware
- Construccion del hardware
- Optimizacion de artquitecturas de hardware

Por lo tanto, la **capacidad** de formular y analizar funciones booleanas es el **primer paso** hacia
la construccion de **arquitecturas de computadoras**.

---

## Representacion mediante tabla de verdad

La forma mas simple de especificar una **funcion booleana** es `enumerar` todos los valores
posibles de las variables de la **entrada** de la funcion, junto con el valor de **salida**
correspondiente.

> - Las primeras columnas son las entradas
>   - Normalmente asignadas a un numero: `x`,`y`,`z`
> - La ultima columna es la salida de la funcion
>   - Representado con una funcion de los numeros de las variables: `f(x,y,z)`

### Figura 1.1 - Represetancion mediante tabla de verdad de una funcion booleana. Ejemplo

| x   | y   | z   | f(x, y, z) |
| --- | --- | --- | ---------- |
| 0   | 0   | 0   | 0          |
| 0   | 0   | 1   | 0          |
| 0   | 1   | 0   | 1          |
| 0   | 1   | 1   | 0          |
| 1   | 0   | 0   | 1          |
| 1   | 0   | 1   | 0          |
| 1   | 1   | 0   | 1          |
| 1   | 1   | 1   | 0          |

---

## Expresiones booleanas

Ademas de las `tablas de verdad`, una funcion tambien puede especificarse usando `operaciones
booleanas` sobre sus variables de entrada. Operadores booleanes basicos comunes:

- **And**: `x And y` es `1` exactamente cuando `x` como `y` son `1`.
- **Or**: `x Or y` es `1` exactamente cuando `x`, `y` o **ambos**, son `1`.
- **Not**: `Not x` es `1` exactamente cuando `x` es `0`.

Notacion comun _(Similiar a la aritmetica)_:

- `x ⋅ y` o `xy`: Significa `x And y`.
- `x + y` Significa `x Or y`.
- `x (linea arriba)` significa `Not x`

---

## Represenctacion canonica

Toda `funcion booleana` puede expresarse mediante almenos una `expresion booleana` llamada la
`representacion canonica`.

Partiendo de la `tabla de verda` de la funcion:

- Nos enfocamos en todas las filas en las que la funcion tiene valor `1`
- Para cada una de estas filas construimos un **termino** _(Parte que suma o resta de una expesion)_
- Dicho **termino** se obtiene haciendo `And` entre literales (Cariables o sus negacioenes) que
  fijan los valores de todas las entradas de la fila.

Representacion canonica de la funcion booleana mostrada en la `figura 1.1`:

- `f(x,y,z) = !x y !z + x !y !z + x y !z`
  > _f es una funcion que depende de `x, y, z`_

Esta construccion conduce a un conclucion importante:

- **Toda** funcion booleana, sin importar cuan compleja se, puede expresarse utilzando unicamente
  tres operadores booleanos: `And`, `Or` y `Not`.

---

## Funciones booleanas de dos entradas

Una inspección de la `figura 1.1` revela que el número de funciones booleanas que pueden
definirse sobre `n` variables binarias es `2^2^n`. Ejemplo:

`16 funciones booleanas` que pueden definirse sobre `2 variables` se muestre en la `figura 1.2`
Estas funciones se construyen sistematicamente:

- **Enumerando** todas las combinaciones posibles de valores binarios y **asignando** todas las
  combinaciones posibles de saldas en las cuatro columnas derechas.

Cada funcion tiene un nombre convenciona que busca **describir su operacion**:

- **Nor**:
  - Abreviatura de `Not-Or`: se calcula el `Or` de `x` e `y` y luego se **niega** el resultado.
- **Xor**:
  - Abreviatura de `exclusive or`: Devuelve `1` cuando las `2 variables` tienen valores
    de verdad opuestos, y `0` en caso contrario
- **Equivalence**:
  - Devuelve `1` cuando ambas variables tienen valores de verdad identicos.
- **If x then y**:
  - (tambien conocida como `x -> y` o `x implica y`) devuelve `1` cuando `x = 0` o cuando tanto
    `x` como `y` son `1`

### Figura 1.2 - Todas las funciones boobleanas de dos variables

| Función     | Expresión | x   | 0   | 0   | 1   | 1   |
| ----------- | --------- | --- | --- | --- | --- | --- |
|             |           | y   | 0   | 1   | 0   | 1   |
| Constant 0  | 0         |     | 0   | 0   | 0   | 0   |
| And         | x·y       |     | 0   | 0   | 0   | 1   |
| x And Not y | x·ȳ       |     | 0   | 0   | 1   | 0   |
| Not x And y | x̄·y       |     | 0   | 1   | 0   | 0   |
| Xor         | x·ȳ + x̄·y |     | 0   | 1   | 1   | 0   |
| Or          | x + y     |     | 0   | 1   | 1   | 1   |
| Nor         | x̄ + ȳ     |     | 1   | 0   | 0   | 0   |
| Equivalence | x·y + x̄·ȳ |     | 1   | 0   | 0   | 1   |
| Not y       | ȳ         |     | 1   | 0   | 1   | 0   |
| If y then x | ȳ + x     |     | 1   | 0   | 1   | 1   |
| Not x       | x̄         |     | 1   | 1   | 0   | 0   |
| If x then y | x̄ + y     |     | 1   | 1   | 0   | 1   |
| Nand        | x̄·ȳ       |     | 1   | 1   | 1   | 0   |
| Constant 1  | 1         |     | 1   | 1   | 1   | 1   |

---

## La funcion Nand

La funcion `Nand` (al igual que la funcion `Nor`) posee una propieada teoria interesante.

- Cada una de las operaciones `And`, `Or` y `not` puede construirse a partir de ella y **solo**
  a partir de ella. Ejemplo: `x Or y = (x Nand x) Nand (y Nand y)`.

---

---

# 1.1.2 Puertas logicas

Una **puerta** es un dispositivo fisico que implementa una `funcion booleana`. Si una `funcion f`
booleana opera sobre `n` variables y devuelve `m` resultados binarios, entonces la **puerta**
que implementa la `funcion f` tendra:

- `n` pines de entrada
- `m` pines de salida

La estructura interna de la `puerta/chip` debe **calcular** y **producir** una salida como de la
`funcion f`. Estas **puertas** estan echas con `transistores`, pero tambien se pueden aplicar
con cualquier dispositivo que tenga las capacidades de **conmutar** y **conducir**.

Los `fisicos` y los `ingenieros electricos` se encargan de **materealizar** el hardware real, q
nosotros creamos con `puertas logicas` con un `lenguage de descripcion de hardware` (HDL).

Una **puerta primitiva** _(And, Or, Not)_ puede verse como una **caja negra** que **implementa** una
`funcion f` logica de alguna manera _(No nos importa como a nivel fisico)_.

Estas **puertas primitivas** permiten hacer crear funcionalidades mas complejas interconectandolas
lo que conduce a la construccion de **compuertas compuestas** _(Nand, nor, xor, etc...)_

```
And gate            Or gate             Not gate

 a ----\             a ----\             in ----|>o---- out
        )---- out            )---- out
 b ----/             b ----/
```

> _En este libro se usan las palabras `chips` y `puerta` de manera intercambiable, aunq se usa
> el termino de `puerta` para `chips simples_

---

## Puertas primitivas y compuestas

Dado que todas las `puertas logicas` tienen la misma semantica de `I/O`, pueden **encadenarse**,
crenado `puertas logicas` compuestas de complejidad arbitraria. Ej:

> Supongamos que nos piden implementar una `funcion booleana` de `3` entradas `And(a,b,c)` (_la
> salida solo es `1` si `a,b,c` es `1`_).
>
> Usando **algebra booleana**, podemos observar que: `a x b x c = (a x b) x c` _(asociativa)_, o
> usando **notacion prefija**: `And(a,b,c) = And(And(a,b),c)`. _(cada And es un bloque logico)_
>
> - Para entender `And(a,b,c) = And(And(a,b),c)`:
>   - Se evalua: `x = And(a,b)`
>   - Luego: `x = And(x,c)`
>     > _Donde `x` es un valor intermediario_
>
> El final del entendimiento de la funcion booleana _(q dividimos en bloques)_ quedaria:

```
 a ──┐
    AND ─── x ───┐
 b ──┘          AND ── salida
            c ───┘
```

> _Las funciones booleanas se resueven de dentro para afuera_

Apartir de ese resutlado **podremos construir la puerta compuesta** de la `figura 1.4`

### Figura 1.4 - Implementacion compuesta de una puerta `And` de `3` entradas

Esta `puerta` esta implementada con la anterior `funcion booleana`:

```

 a ----\
 b -----)---- out
 c ----/

 If a=b=c=1 then out=1
 else out=0
```

La construccion descrita en la `figura 1.4` es un ejemplo simple de **logica de puertas** o **diseño
lógico**. Es el arte de **interconectar** puertas para implementar funcionalidades mas complejas

Cualquier `puerta logica` puede analizarse desde `2` perspectivas:

- **Externa**: Describe la `interfaz` _(Punto de interaccion)_ de la puerta: Pines de `I/O`.
- **Interna**: Describe la `arquitectura` interna o `implementacion` de la puerta.

El lado **derecho** de la `figura 1.4` Muestra la **implementacion** interna el cual es relevante para
el `diseñador`. El lado **izquierda** muestra la **interfaz** el cual es util para el detalle
para otros `diseñadores` que desean usar la puerta como **componente abstracto la construido**.

### Ejemplo - Diseño logica de la puerta `xor`

`Xor(a,b)` es `1` cuando:

- `a = 1` y `b = 0` ;||; `a = 0` y `b = 1`

Dicho de otra manera:

- `Xor(a,b) = Or(And(a,Not(b)), And(Not(a),b))`

Esta definicion conduce al diseño logico mostrado en la `figura 1.5`

#### Figura 1.5

```hdl
-- Interfaz Xor --

 a ----\
        )---- out
 b ----/


 Tabla de verdad
 a b | out
 ----+----
 0 0 |  0
 0 1 |  1
 1 0 |  1
 1 1 |  0

-- Implementacion interna --


Implementación interna

 a ----\      ----\
        )--->|NOT |----\
        |     ----      )----\
        |                )---- out
        |     ----      )----/
 b ----/---->|NOT |----/
              ----
```

Hay maneras **diversas** maneras de implementar esta `puerta`, algunas mejores que otras en
diferentes terminos, como: **costo**, **velocidad**, **simplicidad**.

El **arte del diseño lógico** puede describirse:

- Dado un `especificación` de una puerta _(interfaz)_, encontrar una forma **eficiente** de
  implementarla usado otras `puertas` ya implementadas.

  > _Especificacion: describe que debe hacer la puerta, no como la hace._

---

---

# 1.1.3 Construcción real del hardware
