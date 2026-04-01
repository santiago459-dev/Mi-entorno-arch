# Fuerza bruta

Enumeras todas las posibles soluciones y prueba cada una de ellas hasta encontra una solucion o salida que
satisfaga el problema en si.

# Caracteristicas

**Ventajas**

- Facil de implementar
- Siempre encuentra la solucion optimia si existe
- Util como referencia o brenchmark (referencia para evaluar rendimientos entre algoritmos o demas)

**Desventajas**

- Extremadamente lento para grandes espacios de busquedas
- Ineficiente en terminos de tiempo y aveces memoria.
- No es escalable

# Practica/Proyecto

Dado a un diccionario y un array de letras encontrar todas las posibles combinaciones validas segun el
diccionario de palabras y un largo de la plabra. Recorrer cada una de las letras combinandolas.

```
Diccionario de palabras validas:
["Carro","Avion","Pez", "otorrinolaringologo","portatil"]

Letras disponibles:
["a","b","c","e","i","o","u","s","r","m","n","p","z","v"]

Largo maximo de la palabra 4
length = 4

output:

pez
carro
avion
```

## Razonamiento/Analisis

### Bloque 1

Tengo 1 diccionario, letras disponibles y
un largo fijo de las palabras que se pueden
formar, como puedo aplicarlo con la fuerza
bruta, que es lo primero que debo hacer?
Intancio el array, las letras disponibles y
el largo maximo para la palabras, hasta aqui
todo perfecto. Pero como tal la logica como
la aplicaria?

Puedo aplicar un `for` en el array de letras,
pero que haria con esto? por cada letra ir
comparando cada letra de cada valor del
diccionario, tonces esto seria doble bucle.
Debo tener encuenta que aqui no importa la
optimizacion ya que estoy testiando y asi
es la tecnica algoritmica. Bueno sigo con
el analisis.

Primero recorro el diccionario, luego recorro
cada letra de las palabras, siguiente a esto
comparo letra por letra si tiene las letras
del array de letras, ir descartando si no las
tiene e ir confirmando si las tiene.

Muy bien entonces como aplicaria esto en
codigo? primero 2 `for` anidados, el primero es
el del diccionario y las palabras del
diccionario, cada iteracion del diccionario
obtendra la palabras el cual sera convertido
en un array el cual sera el segundo `for` y
cada iteracion del segundo `for` obtender
el indice y este indice sera puesto para
obtener el valor del array de las letras,
si la letra de la palabra de la iteracion
es corresponde con la del las letras.

Espera van haber 3 iteraciones? por que la
primera que seria el diccionario, la segunda  
que serian las palabras del diccionario y la
tercera seria para compara cada letra de la
palabra.

### Bloque 2

Si seguimos con la logica anterior quedarian 3
iteraciones, pero por que y cuales son:

Las iteraciones son: Recorrer palabra por palabra,
obtener cada letra de las palabras, comprar cada
letra si esta dentro del array de letras. Entonces
el orden seria el siguiente:

1. `for` principal para obtener cada palabra

### Bloque 3

Como hibamos? Estabamos analizando la funcion de
cada bucle, su por que y que hara.

Que pasa si el primer bucle seria recorriendo las
letas disponibles?

Primera iteracion -> letra N -> recorremos el array de palabras
-> Recorremos el string -> obtenos los indices donde se encontro
la concidencia -> Si no se encunetra en la palabra la descartamos


No se encuentra que? La letra y seguimos con la siguiente letra.

Osea cada iteracion recorrera cada palabra del array para haber si 
tiene resultado?

Si.

1. Bucle: Array de letras
2. Bucle: Array de palabras
3. Bucle: Letra de cada palabra

Que hara cada uno?

1. Bucle: Dentro de este estaran los 2 bucles
2. Bucle: Este recorrera el array de palabras  
3. Bucle: Comparar cada letra de la palabra actual con la letra 
   global, almacenara el indice de la letra en la palabra y el 
   indice  de la palabra como tal: [0][1] [0][2] [1][2] [1][0] 
   
No crees que estas coplicando mucho? Estoy pensando eso, pero no se.

Recuearda el obj:

**Deacuerdo a dos arrays: Letras y palabras. Analizar cuantas de las 
palabras disponibles se puden armar**

Entonces segun esta solucion puedo llegar al objetivo?


Quiza si pero de la misma form, podria intenar que en cada iteracion
se confime si se conforma la palabra con letras. pero costaria mucho
aunque comota esta tecnica es de eso.

Entonces volvamos a intentar con: bucle1: palabras, Bucle2: Letras de 
las palabras, Bucle3: letras.



