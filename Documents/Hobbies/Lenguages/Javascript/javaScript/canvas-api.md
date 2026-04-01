# API de Date en JavaScript

La API `Date` en JavaScript permite manipular fechas y horas de manera sencilla. Se usa para representar y manejar fechas en diversos formatos.

## 📌 Crear un Objeto de Fecha

```js
let fechaActual = new Date();
console.log(fechaActual);
```

Para crear una fecha específica:

```js
let fecha = new Date(2025, 0, 15); // Año, Mes (0-indexado), Día
console.log(fecha);
```

## 📌 Métodos de Obtención de Datos

```js
let fecha = new Date();
console.log(fecha.getFullYear()); // Año
console.log(fecha.getMonth()); // Mes (0-11)
console.log(fecha.getDate()); // Día del mes
console.log(fecha.getDay()); // Día de la semana (0-Domingo, 6-Sábado)
console.log(fecha.getHours()); // Horas
console.log(fecha.getMinutes()); // Minutos
console.log(fecha.getSeconds()); // Segundos
console.log(fecha.getMilliseconds()); // Milisegundos
```

## 📌 Métodos de Modificación de Fecha

```js
let fecha = new Date();
fecha.setFullYear(2030);
fecha.setMonth(5); // Junio (0-indexado)
fecha.setDate(20);
fecha.setHours(14);
fecha.setMinutes(30);
fecha.setSeconds(45);
console.log(fecha);
```

## 📌 Convertir Fecha a String

```js
let fecha = new Date();
console.log(fecha.toString()); // Representación completa
console.log(fecha.toDateString()); // Solo fecha
console.log(fecha.toTimeString()); // Solo hora
console.log(fecha.toISOString()); // Formato ISO 8601
console.log(fecha.toUTCString()); // UTC
console.log(fecha.toLocaleString()); // Local
console.log(fecha.toLocaleDateString()); // Fecha local
console.log(fecha.toLocaleTimeString()); // Hora local
```

## 📌 Obtener Timestamp

```js
let fecha = new Date();
console.log(fecha.getTime()); // Milisegundos desde 1970-01-01
console.log(Date.now()); // Tiempo actual en milisegundos
```

## 📌 Comparar Fechas

```js
let fecha1 = new Date(2025, 5, 10);
let fecha2 = new Date(2025, 5, 15);

if (fecha1 < fecha2) {
  console.log("fecha1 es anterior a fecha2");
} else {
  console.log("fecha1 es posterior o igual a fecha2");
}
```

## 📌 Sumar y Restar Tiempo

```js
let fecha = new Date();
fecha.setDate(fecha.getDate() + 7); // Sumar 7 días
console.log(fecha);

fecha.setHours(fecha.getHours() - 5); // Restar 5 horas
console.log(fecha);
```

## 📌 Notas

- Los meses en `Date` son 0-indexados (Enero es 0, Diciembre es 11).
- `Date.now()` es más eficiente para obtener timestamps que `new Date().getTime()`.
- La API `Intl.DateTimeFormat` es útil para formatos avanzados.

---

🔹 **Referencia oficial**: [MDN Web Docs - Date API](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Date)
