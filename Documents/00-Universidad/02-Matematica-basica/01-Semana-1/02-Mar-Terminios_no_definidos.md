# Terminos no definidos: Punto, recta y plano

## Punto

- Un punto como parte de un objeto fisico
- Un punto como la marca mas pequeña que se puede dibujar
- Un punto es una idea o abstraccion. Un punto puede definirse con terminos mas sencillos es un
  termino indifinido

Es la `ubiacion` mas pequeña que se tiene ne geometrica. Es infinitesimalmente pequeña, no
tiene longitud, anchura, ni grosor, es decir no tiene dimensiones (0) (adimencional).

Se les puede agregar un id, normamente una letra.

## Recta

- Una recta como parte de una situacion fisica
- Una recta como la linea ms delgada que se puede dibujar
- Un punto es una idea o abstraccion. Un punto puede definirse con terminos mas sencillos es un
  termino indifinido

Es una suvesion consecutiva e infinita de puntos en la dimencion a la que pertenence, **si**
tiene longitud entonces no tiene anchura ni altura. Un recta esta en una unica dimension.

Para determinar una recta requiere de almenos `2` puntos

```tex
    a      b
<---o------o--->
$$\vec{ab}$$
$$\vec{ba}$$


    a    b    c
<---o----o----o--->
$$\vec{abc}$$
$$\vec{cba}$$
$$\vec{bca}$$
$$\vec{acb}$$
```

## plano

- Un plano como parte de un objeto fisico
- Un plano como el corte mas delgado posible
- Un punto es una idea o abstraccion. Un punto puede definirse con terminos mas sencillos es un
  termino indifinido

Es una sucesion consecutiva e infinita de puntos en las dos dimensiones a las que pertenece.
Si tiene longitud y anchura, entonces no tiene grososr. Es decir un plano esta solamente en 2D

Para determinar un plano se requiere de alemenos `3` puntos no colineales entre si

```
> Imagina un rectangulo o triangulo con perspectiva cada nodo tiene una id (a,c,b o d)


Plano ABC, Plano BAC, PLANO CBA, ... <- triangulo

PLANO ABCD, PLANO DCAB, ... <- cuadrado
```

> _`No colinieales`: conjuntos de tres o más puntos que no se encuentran en la misma línea recta_

## Espacio

- Hay puntos sobre, dentro y fuera del globo
- El esapcio como lo que queda al destruir (Nada)
- Esapcio ilimitado, sin longitud, anchura ni altura
- El espacio es el conjunto de todos los puntos

Es una sucesion consecutiva e infinita de puntos en las tes dimensiones, tiene longitud, anchura
y grosor inifinitos, es decir, el esapcio ocupa las `3D`.

Para dterminar el espacio requiere de almenos `4` puntos no coplanares entre si

```
> Imaginate una piramiede (A, b, c, d)

ABCD, ACDB, BCDA, BACD, ...
```

> _`No coplanares`: Lineas o puntos que no se encuentre en el mismo plano_

# Relaciones entre puntos, rectas y planos

Las relaciones entre algunos conceptos basicos que se pueden dar son entre las siguientes parejas
de elementos:

- Dos rectas
- Una recta y un plano
- Dos planos

## Relaciones entre dos rectas

### Rectas paraleleas

Son aquellas rectas que pertenecen a un mismo plano y **no** tienen puntos en comun

`AB || CD`

### Rectas intersectantes

La interseccion entre dos rectas **siempre** es un **punto**. La interseccion entra la reacta `AB` y
la recta `CD` es el punto `E`. `E ∈ AB n CD` _E pertenece a la union de AB y CD_

`> Imagina 2 rectas cruzandoze`

> _`∈`: pertenece a_

### Rectas alabeadas

Son aquellas rectas que estan en `3D`, que **no** paralelas pero **tampoco** intersectan

`> Imagina rectas que estan en un plano 3D`

## Relacion entre una recta y un plano

### Recta y plano intersectantes

La interseccion entre una recta y un plano _(No paralelos)_ siempre es un punto.
`G ∈ EF n Plano ABCD`

`> Imagina dos planos (cuadrados 4 nodos con id), uno arriba y otro abajo, Donde ambos son
atravezados por una recta creando (EF)`

### Planos paralelos

Son aquellos planos que no tienen puntos en comoun _(NO recta || nodos atravezandolos, tipo
como dos rectas sin tocarse pero con planos)_

`Imagina 2 planos sin tocarse`

`ø ∈ plano ABCD n plano HIJK`:

> _`ø`: Conjunto vacio_

### Planos intersecantes

La interseccion de 2 planos _(no paralalos)_ siempres es una recta

`Imgaina 2 planos haciendo un "cruz" 3D, siendo atravezado en el centro por una recta (AD)`

# Rectas perpendiculares

Son rectas intersecantes que su interseccion forman angulos de `90grados`

```
        |
        o A
        |
 D      | 90 grados
-o------E------o-
        |      B
        |
      C o
        |

Si AB T CD, entonces M(angulo) AEC = M(angulo) BED... = 90 grados
```

# Segemento y rayo

- **Segmento**: Es el subconjunto de puntos de una recta que estan entre dos puntos extremos.
  `A o---------o B` `AB -`

- **Rayo** Es el subcojunto de puntos de una recta, a partir de un punto extre **hacia** el infinito
  en un **sentido** determinado
  `A o--------o> B` `AB ->`

# Angulo

Es la **Union** de dos **rayos** **No** colineales en sus extremos

```
        >
       /
    A o
     /
    /
 B o --- o --->
         c

Angulo (ABC), Angulo (CBA), Angulo (B)
```

> _`Colineal`: Puntos que se encuentra en la misma recta_
