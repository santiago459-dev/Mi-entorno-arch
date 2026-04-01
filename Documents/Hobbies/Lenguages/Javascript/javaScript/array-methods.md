# Métodos de Arrays en JavaScript

## Métodos de Modificación (Mutables)

### `push()`

Agrega uno o más elementos al final del array y devuelve la nueva longitud.

```js
let arr = [1, 2, 3];
arr.push(4, 5);
console.log(arr); // [1, 2, 3, 4, 5]
```

### `pop()`

Elimina el último elemento del array y lo devuelve.

```js
let arr = [1, 2, 3];
let last = arr.pop();
console.log(arr); // [1, 2]
console.log(last); // 3
```

### `shift()`

Elimina el primer elemento del array y lo devuelve.

```js
let arr = [1, 2, 3];
let first = arr.shift();
console.log(arr); // [2, 3]
console.log(first); // 1
```

### `unshift()`

Agrega uno o más elementos al inicio del array y devuelve la nueva longitud.

```js
let arr = [2, 3];
arr.unshift(0, 1);
console.log(arr); // [0, 1, 2, 3]
```

### `splice()`

Añade o elimina elementos en una posición específica.

```js
let arr = [1, 2, 3, 4];
arr.splice(1, 2, "a", "b"); // Reemplaza 2 y 3 con "a" y "b"
console.log(arr); // [1, "a", "b", 4]
```

## Métodos No Mutables

### `slice()`

Devuelve una copia de una parte del array sin modificar el original.

```js
let arr = [1, 2, 3, 4, 5];
let newArr = arr.slice(1, 3);
console.log(newArr); // [2, 3]
console.log(arr); // [1, 2, 3, 4, 5]
```

### `concat()`

Une dos o más arrays y devuelve uno nuevo.

```js
let arr1 = [1, 2];
let arr2 = [3, 4];
let newArr = arr1.concat(arr2);
console.log(newArr); // [1, 2, 3, 4]
```

### `map()`

Crea un nuevo array aplicando una función a cada elemento del original.

```js
let arr = [1, 2, 3];
let newArr = arr.map((x) => x * 2);
console.log(newArr); // [2, 4, 6]
```

### `filter()`

Crea un nuevo array con elementos que cumplen una condición.

```js
let arr = [1, 2, 3, 4];
let newArr = arr.filter((x) => x % 2 === 0);
console.log(newArr); // [2, 4]
```

### `reduce()`

Reduce el array a un solo valor.

```js
let arr = [1, 2, 3, 4];
let sum = arr.reduce((acc, curr) => acc + curr, 0);
console.log(sum); // 10
```

## Métodos de Búsqueda

### `find()`

Devuelve el primer elemento que cumpla con una condición.

```js
let arr = [1, 2, 3, 4];
let found = arr.find((x) => x > 2);
console.log(found); // 3
```

### `findIndex()`

Devuelve el índice del primer elemento que cumpla con una condición.

```js
let arr = [1, 2, 3, 4];
let index = arr.findIndex((x) => x > 2);
console.log(index); // 2
```

### `includes()`

Comprueba si un elemento está en el array.

```js
let arr = [1, 2, 3];
console.log(arr.includes(2)); // true
console.log(arr.includes(5)); // false
```

### `indexOf()`

Devuelve el índice de la primera aparición de un elemento o -1 si no existe.

```js
let arr = [1, 2, 3, 4];
console.log(arr.indexOf(3)); // 2
console.log(arr.indexOf(5)); // -1
```

## Métodos de Ordenación

### `sort()`

Ordena el array (modificándolo).

```js
let arr = [3, 1, 4, 2];
arr.sort((a, b) => a - b);
console.log(arr); // [1, 2, 3, 4]
```

### `reverse()`

Invierte el orden de los elementos.

```js
let arr = [1, 2, 3];
arr.reverse();
console.log(arr); // [3, 2, 1]
```

## Métodos de Transformación

### `join()`

Convierte el array en un string con un separador.

```js
let arr = ["a", "b", "c"];
console.log(arr.join("-")); // "a-b-c"
```

### `toString()`

Convierte el array en un string separado por comas.

```js
let arr = [1, 2, 3];
console.log(arr.toString()); // "1,2,3"
```

## Métodos de Iteración

### `forEach()`

Ejecuta una función por cada elemento del array.

```js
let arr = [1, 2, 3];
arr.forEach((x) => console.log(x * 2)); // 2, 4, 6
```

---

Esta documentación cubre los métodos más comunes de los arrays en JavaScript.
