# Recursion

Es una tecnica de resolucion de problemas en la que una funciona **se llama a asi misma** para
resolver versiones mas **pequeñas** o **más simples** del mismo problema. Mas formalmente seria:

> Un proceso es recursivo cuando su definición se expresa en términos de una versión más **simple
> de sí mismo**, y tiene una condición que detiene esa auto-referencia (llamada **caso base**).

En **programación**, la recursión divide un problema en subproblemas más pequeños, hasta que llega a
uno que ya puede resolverse **directamente**.

## Componentes fundamentales

1. **Caso base**
   - Es la condicion que **detiene** la recursion
   - Evita llamadas infinitas
   - **Ejemplo**: `if n == 0: return 1`

2. **Caso recursivo**
   - Es la parte **divide** el problema en una version mas simple de si mismo
   - **Ejemplo**: `return n * factorial(n - 1)` _<- Ej con factorial en mate_

## Que hace y como funciona

[chatgpt](https://chatgpt.com/share/68fbe4d6-bc00-8013-b537-715cc9fe552d)

- **La recursión crea una pila de llamadas (stack)**: cada llamada se guarda en memoria hasta
  que la siguiente se resuelve.

- **Cuando se llega al caso base**: la pila comienza a desapilarse, resolviendo las llamadas
  pendientes en orden inverso.

- **Ejemplo**:

  ```
  factorial(3)
  = 3 * factorial(2)
  = 3 * (2 * factorial(1))
  = 3 * (2 * (1))
  = 6
  ```

## Para que sirve

- El problema puede dividirse en subproblemas del mismo tipo.
- Cuando la **estructura del problema es naturalmente recursiva**, como:
  - Estructuras jerárquicas (árboles, grafos).
  - Problemas matemáticos (factoriales, Fibonacci).
  - Búsquedas (DFS, backtracking).
  - Algoritmos de ordenamiento y división (merge sort, quicksort).

# Tipos de recursiones

## Recursión directa

Una función **se llama directamente a sí misma** dentro de su definición. Es la forma más básica
y común de recursión. **Funciona**:

- La funciona hace una parte del trabajo
- Luego se llama a si misma con un **problema mas simple**
- Al alcanzar el **caso base**, la ejecucion retoran y las llamadas se resueven en orden inverso osea:
  - **“Al alcanzar el caso base, la ejecución retorna”**: cuando se cumple la condición final, la
    función deja de llamarse a sí misma y empieza a devolverse.
  - **“Las llamadas se resuelven en orden inverso”**: las últimas funciones que se llamaron son las
    primeras en terminar, y las primeras se resuelven al final (como una pila que se vacía).

- Funciona para problemas lineales que se reduce a paso a paso, Ej: Factorial, conteo, etc...

```py
    def factorial(n):
        if n == 0:        # Caso base
            return 1
        return n * factorial(n - 1)  # Llamada directa
```

## Recursión indirecta

## Recursión múltiple

## Recursión con memorización (Memoization)

# Conexion estrucutral entre los distintos tipos de recursion
