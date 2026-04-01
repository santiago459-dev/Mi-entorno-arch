# MainLoop / Bucle principal

Es como un motor que nunca deja de girar. Mientras esté funcionando, la aplicación sigue viva:
escucha **clics**, **actualiza la interfaz**, **revisa si moviste el mouse y ejecuta tus funciones** cuando
algo ocurre. Si el bucle se detiene, la ventana muere.

GTK se encarga de este motor, tú solo lo enciendes. En resumen:

- Un **ciclo** infinito controlado.
- **Procesa** todo lo que pasa en tu app.
- **Mantiene** la ventana visible y reactiva.
- Se **apaga** cuando cierras la app.
