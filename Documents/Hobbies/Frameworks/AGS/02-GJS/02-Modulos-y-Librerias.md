# Modulos y librerias en GJS

En una aplicación escrita en **GJS**, los módulos se importan usando `GObject Introspection` a
través del esquema `gi://`, además de módulos internos propios de **GJS** y módulos estándar del
motor `SpiderMonkey`. El formato general mezcla tres fuentes:

- **Módulos GI**: permiten acceder a librerías nativas como `GTK`, `Adwaita` o `GLib`.
- **Módulos propios de GJS**: añaden utilidades extra como **manejo** de archivos, bucles de eventos o
  clases

El estilo típico de una app GJS sigue un patrón como:

- **Importar** librerías del entorno GNOME (`Gtk`, `Gio`, `GLib`, `GObject`, etc.).
- **Inicializar** la versión requerida (`Gtk.init()`, `Adw.init()` o uso de `Application`).
- **Definir** clases usando `GObject.registerClass`.
- **Construir** la interfaz mediante objetos `GTK/Adwaita`.

> - **Adwaita**: Tema oficial de `GNOME` que da a las aplicaciones un estilo uniforme y coherente
>   según su lenguaje de diseño (Cojunto de reglas y principios de como debe verse y comportarse
>   una interfaz grafica para q todas las partes sean coherentes y uniformes).

> - **Glib** GLib es la biblioteca base del ecosistema `GNOME`. Proporciona las funciones
>   fundamentales que usan GTK (Ej. Manejo de mem, estructura de datos, señales y eventos, etc...)

> - **GI**: Abreviatura de **GObject Introspection**.

# Modulos/Liberiras comunes

## Bibliotecas GTK / Adwaita (interfaz gráfica)

- `gi://Gtk`: Widgets gráficos (botones, ventanas, cajas, labels, entradas).
- `gi://Adw (libadwaita)`: Estilos GNOME modernos, navegación, hojas, vistas, estilos adaptativos.
- `gi://Gdk`: Manejo de display, eventos del sistema, teclado, ratón, ventanas de bajo nivel.
- `gi://Pango`: Renderizado avanzado de texto.
- `gi://Gsk`: Rendering gráfico moderno (GPU pipeline de GTK4).

## Sistema de objetos y señales

- `gi://GObject`: Sistema de clases, propiedades y señales; base para definir tus propios widgets.
- `gi://Gio`: Entrada/salida del sistema, archivos, streams, acciones, settings, DBus.
- `gi://GLib`: Tipos básicos, utilidades del sistema, bucle principal, timers, procesos.

## Módulos típicos en apps GNOME

- `gi://Soup`: Peticiones HTTP, APIs REST.
- `gi://Notify`: Notificaciones del sistema.
- `gi://Secret`: Manejo de contraseñas (Keyring).
- `gi://GdkPixbuf`: Cargar imágenes, iconos (GTK4 usa más Gdk.Texture).
- `gi://Vte: Terminal embebido (para apps tipo consola).

## Módulos internos de GJS

- `imports.gi`: Espacio global para cargar librerías GI (ej. imports.gi.Gtk).
- `imports.mainloop`: Control del loop principal si no usas Gtk.Application/Adw.Application.
- `imports.byteArray`: Conversión entre ByteArray ↔ Uint8Array, útil para IO.
- `imports.searchPath`: Añade rutas para módulos JS locales.
- `imports.misc.fileUtils`: Utilidades internas (rutas, archivos).
