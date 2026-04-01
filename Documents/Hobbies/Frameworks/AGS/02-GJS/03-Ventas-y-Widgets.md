# Ventajas y widgets en GJS

Crear una ventana o widget en GJS es como armar una maqueta con piezas: cada pieza es un `objeto`
que puedes fabricar con `new`, **ponerle atributos**, y luego meterla dentro de otra pieza más grande.

Una ventana es como la “caja grande”, y adentro le vas pegando botones, textos o lo que quieras.
Cada vez que creas un widget, lo agregas al contenedor adecuado, y GTK se encarga de dibujarlo y
mantenerlo en pantalla.

En resumen:

- **Haces** una ventana → como la caja principal.
- **Creas** widgets → como botones o textos.
- Los **pones** dentro de la ventana o de otros contenedores.
- GTK se **encarga** del dibujo y de actualizar todo.
