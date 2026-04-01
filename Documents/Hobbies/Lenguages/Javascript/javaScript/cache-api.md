# API de Cache en JavaScript

La API de `Cache` en JavaScript permite almacenar y recuperar recursos de la red de manera eficiente dentro de Service Workers. Esta API es útil para mejorar el rendimiento de las aplicaciones web y habilitar el soporte sin conexión.

## 📌 Creación y Apertura de un Caché

```js
caches.open("mi-cache").then((cache) => {
  console.log("Cache abierta", cache);
});
```

## 📌 Almacenar Recursos en la Caché

```js
caches.open("mi-cache").then((cache) => {
  cache.add("/index.html");
});
```

Para almacenar múltiples recursos:

```js
caches.open("mi-cache").then((cache) => {
  cache.addAll(["/index.html", "/styles.css", "/script.js"]);
});
```

## 📌 Obtener Recursos desde la Caché

```js
caches.match("/index.html").then((response) => {
  if (response) {
    console.log("Recurso encontrado en caché", response);
  } else {
    console.log("Recurso no está en caché");
  }
});
```

## 📌 Recuperar una Caché Específica y Leer su Contenido

```js
caches.open("mi-cache").then((cache) => {
  cache
    .match("/index.html")
    .then((response) => {
      return response.text();
    })
    .then((text) => {
      console.log("Contenido del recurso:", text);
    });
});
```

## 📌 Eliminar un Recurso de la Caché

```js
caches.open("mi-cache").then((cache) => {
  cache.delete("/index.html").then((success) => {
    console.log("¿Recurso eliminado?", success);
  });
});
```

## 📌 Listar Todas las Cachés Disponibles

```js
caches.keys().then((keys) => {
  console.log("Cachés disponibles:", keys);
});
```

## 📌 Eliminar una Caché Completa

```js
caches.delete("mi-cache").then((success) => {
  console.log("¿Caché eliminada?", success);
});
```

## 📌 Uso en Service Workers

Esta API se usa comúnmente en los Service Workers para interceptar solicitudes y devolver recursos desde la caché.

```js
self.addEventListener("fetch", (event) => {
  event.respondWith(
    caches.match(event.request).then((response) => {
      return response || fetch(event.request);
    }),
  );
});
```

## 📌 Notas

- La API `Cache` solo está disponible en contextos seguros (`https://` o `localhost`).
- `Cache` no es lo mismo que `localStorage` o `sessionStorage`, ya que maneja respuestas HTTP completas, no solo pares clave-valor.

---

🔹 **Referencia oficial**: [MDN Web Docs - Cache API](https://developer.mozilla.org/en-US/docs/Web/API/Cache)
