# Que es GJS

Sistema que permite usar JavaScript para crear **interfaces GTK**. Lo logra combinando un motor de `JS`
con un mecanismo automático que conecta (hace bindings) el código `JS` con las **funciones de GTK**.

En resumen:

**GJS** te deja programar **apps** de Linux (GTK) usando JavaScript gracias a que **traduce** automáticamente
entre JS y las librerías de GTK.

- **GObject Introspection**: es un sistema que describe (traduce) automáticamente las funciones,
  clases y tipos escritos en C

- **SpiderMonkey**: Es un motor de ejecución para JS y WebAssembly, desarrollado por Mozilla. Está
  escrito en C++ y Rust. Es usado originalmente en el navegador Firefox, aunque también puede
  ser embebido en otras aplicaciones.
