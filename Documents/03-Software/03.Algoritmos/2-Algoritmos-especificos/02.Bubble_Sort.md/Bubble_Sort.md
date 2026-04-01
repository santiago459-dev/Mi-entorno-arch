# Bubble sort

Algoritmo de ordenamiento basico que se basa en comparar pares adyacentes y los intercambina si estan en
el orden correcto.

> Solo con el concepto debo se capaz de pasarlo a condigo sin saber como se implementa realmente. la logica
> Se desarrolla de esta manera. Si, ya despues de esto ya puedo ver un codigo orginal haber si me salte algo
> o puedo mejorar algo (optimizacion, reautilizacion, etc...).

# Analisis

Utilizare el Método de George Pólya. Que se basa en 4 pasos (Contexto en un problema de pragramacion).

---

## Comprension del problema

> **Objetivo**: Saber exactamente lo que me piden:
>
> 1. Reformular el enunciado con mis propias palabras
> 2. Indentificar las entradas y salidas
> 3. Ejemplo simple de implementacion paso a paso sin ser muy especificos
> 4. Lista de restricciones o dificultades tecnicas de implementacion del algoritmo (velocidad, optimizacion, sintaxis etc..)
> 5. Solucion de estas restricciones/Dificultades tecnicas (Preliminar, no se si utilizare este punto)
> 6. Aclarar terminos ambiguos (terminos que no termino de entender. Ej: Adyacentes, niga, etc.)

### Enunciado con mis palabras:

El algoritmo se basa en compara pares en un array. Si la unidad de la izquierda es mayor entonces intercambiaran
posicion, asi con cada par hasta el final. Volver a ejecutar el codigo hasta confirmar que todos esten ordenandos.

### Inputs/Outputs:

- **Input**: El array a ordenar (numeros incialmente)
- **Output**: La salida de un nuevo array (o el mismo) ordenado de mayor a menor (luego puedo implementar uno alrevez).

### Ejemplo de implementacion simplificado:

1. Creo un array con los numeros desorganizados
2. Itero sobre el array comparando los pares
3. Vuelvo a comprar (segunda vuelta) para ver si estan organizados
4. El algoritmo parara cuando no haya ningun cambio en el orden de numero

> En resumen: Se podria utilizar programacion declarativa. Doy las reglas y este programa lo hace. Pone fin al bucle
> cuando en alguna iteracion no se cambie nada

### Lista de Restricciones/Dificultades:

**Restricciones**:

1. Dado que este algoritmo es linea, en arrays largos, tardar mucho mas.

**Dificultades**:

1. No estoy seguro de como cambiar las posiciones del array en `c`, si creando un nuevo o si se puede modificar el
   puntero que apunta hacia el indice del array

### Terminos Ambiguos

- **Adyacente**: Situado en la inmediación o proximidad de algo.
- **Inmediacion**: Cualidad de "inmediato".

---

## Idear una solucion

> **Objetivo**: Idear una estrategia antes de escribiar una sola linea de codigo:
>
> 1. Descomponer en subproblmeas (divide y venceras)
> 2. Trabar desde el objetivo hacia el inicio.
> 3. Buscar patrones en ejemplos; hallar variantes
> 4. Simplificar (Resolver una version mas pequeña y generaliza)
> 5. Identirtifar estrucutra de datos adecuada
> 6. Analogicas con conceptos que se pueden parecer

### Dividir el problema en sub-problemas

**Problema General**:

Aplicar el algoritmo de bubble sort que organiza pares hasta que todos esten organizados.

**Sub-Problemas**:

1. Recorrer el array
2. En cada interacion comparar pares
3. Si no en alguna iteracion no se organiza nada, entonces finaliza el bucle y codigo

### Del final hacia el principio

1. array completamente ordenado (no se hiceron mas cambios)
2. segunda vuelta comparado pares y ordenandolos
3. primera comparandos pares y ordenandolso
4. Se crea el array desorganizado

### Patrones

1. El algoritmo finaliza siempre que no se mofique mas en cualquier vuelta
2. Recorrer todos los elementos de una lista de numeros, compara pares y cambiar de posicion si es mayor el de la izquierda

## Ejecutar la solucion

> **Objetivo**: Llevar la idea a pasos concretos sin perder la claridad
>
> 1. Implemetar en pasos pequeños .
> 2. Mantén a la vista el invariante (lo que debe ser cierto tras cada paso).
> 3. Verificar con los ejemplos del paso anterior
> 4. Comienza la implementacion en codigo real

### pequeños pasos

1. Creo el array desoganizados
2. Creo un contadora de iteraciones
3. Creo un estado para saber si el array fue modificado
4. Comienzo con las iteracioens (funcion o bucle)
5. En cada iteracio hay 2 indicies el indice actual y +1
6. Se compara cual es mayor (si es mayor se invierten)
7. Si el array es impar entonces (11 22 33 44 5) entonces la ultima iteracion se compara en -1
8. Si el array no fue modificado entonces finaliza el programa con el nuevo array ordenado

### Invarianes de cada paso

1. Si o si debe haber un array desorganizado (que importar ser par o impar)
2. Contador de iteraciones (simplemente para saber cuantas iteraciones hizo)
3. Este estado es copiar el array en su estado actual y compararlo con el final (finalizar si no hay cambios)
4. Bucle que itera el array
5. Hay 2 variables, la priemra es del indice actual y la segunda del indicice siguiente (en caso impar es -1)
6. Se compararan
7. Array impar = a la primera variable es -1 del valor actual y la segunda variable toma valor de la iteracion
8. En cada fin del bucle se comprar si el array copiado es exactamente igual al nuevo array (si no, finaliza)

### Ejemplo

1. `[1,2,3,4,5,6,7]` = Impar
2. `int count = 0;` = contador
3. `strcpy(arra, copyarray);` = copia de array (averiguar que hace esa linea xd)
4. `for` =  Iteracion del array
5. `int value = arr[i-1]; int comparasion = array[i];` = Valor actual y la comparacion (en caso de impar)
6. `if(value == comparasion)` = Comparacion de los valores
7. `for == i -1` = Comparacion del array actual con la copia e iterar con un subfor para comparar valores


## Examinar la solucion

> **Objetivo**: Comprobar correcion, eficiencia y aprender
>
> 1. Validar con el orginal (En mi caso con los algoritmos)
> 2. Demostrar informalmente por que mi version garantiza la solucion
> 3. Compara la complejidad de mi codigo con el algotirmo original (Tiempo/Espacio)
> 4. Escribir los puntos que podrina haber sido mejor con respecto al algoritmo original
