# Métodos de Strings en JavaScript

## Métodos de Manipulación

### `charAt()`

Devuelve el carácter en una posición específica.

```js
let str = "Hola";
console.log(str.charAt(1)); // "o"
```

### `concat()`

Concatena una o más cadenas y devuelve una nueva.

```js
let str1 = "Hola";
let str2 = " Mundo";
console.log(str1.concat(str2)); // "Hola Mundo"
```

### `repeat()`

Repite la cadena un número de veces.

```js
let str = "Hola";
console.log(str.repeat(3)); // "HolaHolaHola"
```

### `replace()`

Reemplaza una parte de la cadena con otra.

```js
let str = "Hola mundo";
console.log(str.replace("mundo", "JavaScript")); // "Hola JavaScript"
```

### `replaceAll()`

Reemplaza todas las coincidencias de un valor en la cadena.

```js
let str = "Hola mundo, mundo!";
console.log(str.replaceAll("mundo", "JS")); // "Hola JS, JS!"
```

## Métodos de Extracción

### `slice()`

Extrae una parte de la cadena sin modificar la original.

```js
let str = "JavaScript";
console.log(str.slice(0, 4)); // "Java"
```

### `substring()`

Similar a `slice()`, pero no admite índices negativos.

```js
let str = "JavaScript";
console.log(str.substring(0, 4)); // "Java"
```

### `substr()` _(obsoleto)_

```js
let str = "JavaScript";
console.log(str.substr(0, 4)); // "Java"
```

## Métodos de Conversión

### `toUpperCase()`

Convierte la cadena a mayúsculas.

```js
let str = "hola";
console.log(str.toUpperCase()); // "HOLA"
```

### `toLowerCase()`

Convierte la cadena a minúsculas.

```js
let str = "HOLA";
console.log(str.toLowerCase()); // "hola"
```

## Métodos de Búsqueda

### `indexOf()`

Devuelve la posición de la primera aparición de un valor.

```js
let str = "Hola mundo";
console.log(str.indexOf("mundo")); // 5
```

### `lastIndexOf()`

Devuelve la posición de la última aparición de un valor.

```js
let str = "Hola mundo mundo";
console.log(str.lastIndexOf("mundo")); // 11
```

### `includes()`

Verifica si una cadena contiene otra.

```js
let str = "Hola mundo";
console.log(str.includes("mundo")); // true
```

### `startsWith()`

Verifica si una cadena comienza con otra.

```js
let str = "Hola mundo";
console.log(str.startsWith("Hola")); // true
```

### `endsWith()`

Verifica si una cadena termina con otra.

```js
let str = "Hola mundo";
console.log(str.endsWith("mundo")); // true
```

## Métodos de División y Unión

### `split()`

Divide una cadena en un array según un separador.

```js
let str = "Hola mundo";
console.log(str.split(" ")); // ["Hola", "mundo"]
```

### `trim()`

Elimina espacios en blanco al inicio y final de la cadena.

```js
let str = "  Hola mundo  ";
console.log(str.trim()); // "Hola mundo"
```

### `trimStart()`

Elimina espacios en blanco solo al inicio.

```js
let str = "  Hola mundo";
console.log(str.trimStart()); // "Hola mundo"
```

### `trimEnd()`

Elimina espacios en blanco solo al final.

```js
let str = "Hola mundo  ";
console.log(str.trimEnd()); // "Hola mundo"
```

---

Esta documentación cubre los métodos más comunes de los strings en JavaScript.
