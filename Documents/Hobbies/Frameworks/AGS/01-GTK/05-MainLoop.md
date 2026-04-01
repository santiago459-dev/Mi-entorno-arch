# Main loop de GTK

Es el corazón del ciclo de ejecución de la aplicación gráfica. Es el que:

- **Espera** eventos (clics, teclado, timers, señales del sistema).
  - Los **distribuye** a los widgets correspondientes.
- **Redibuja** la interfaz cuando algo cambia.
- **Mantiene** la app viva mientras haya ventanas abiertas.

El main loop pertenece a `GLib`, y `GTK` se ejecuta encima de `GLib` usando `GMainLoop`.
**Conceptualmente** se veria algo asi:

```GTK
-- Main Loop:
  ├─ Espera eventos (input del SO)
  ├─ Llama callbacks conectados (on_clicked, on_draw, etc.)
  ├─ Actualiza estados de widgets
  ├─ Redibuja la interfaz
  ├─ Ejecuta timeouts e intervalos
  └─ Repite... hasta que se cierra la app
```
