# Jerarquia de componentes

```GTK
🧩 GObject.Object
│   - Base de todo el sistema de objetos.
│   - Maneja señales, propiedades y memoria.
│   - No se muestra en pantalla.
│
└── 🎨 Gtk.Widget
    - Base de todos los elementos gráficos visibles.
    - Define tamaño, visibilidad, eventos, estilo y layout.
    │
    ├── 🪟 Gtk.Window
    │     - Ventana principal o diálogo.
    │     - Muestra el contenedor raíz de la aplicación.
    │     - Solo admite un hijo (normalmente un layout).
    │
    ├── 📦 Layouts / Contenedores
    │     - Organizan otros widgets dentro de la ventana.
    │     - Ejemplos:
    │         • Gtk.Box → disposición lineal (fila o columna)
    │         • Gtk.Grid → disposición en cuadrícula
    │         • Gtk.FlowBox → flujo adaptable tipo galería
    │         • Gtk.Stack → varias páginas intercambiables
    │
    ├── 🕹️ Controles (Interactivos)
    │     - Permiten interacción con el usuario.
    │     - Ejemplos:
    │         • Gtk.Button → clic
    │         • Gtk.Entry → texto
    │         • Gtk.Switch / Gtk.CheckButton → booleanos
    │         • Gtk.Scale / Gtk.SpinButton → valores numéricos
    │
    ├── 🪞 Visuales (No interactivos)
    │     - Muestran información o estado.
    │     - Ejemplos:
    │         • Gtk.Label → texto
    │         • Gtk.Image → imagen
    │         • Gtk.ProgressBar → progreso
    │         • Gtk.Separator → división visual
    │
    ├── 📋 Modelos y Vistas
    │     - Separan datos y visualización.
    │     - Ejemplos:
    │         • Gtk.ListView / Gtk.GridView → muestran colecciones
    │         • Gtk.StringList → lista simple de strings
    │         • Gtk.SingleSelection → selección de un elemento
    │
    ├── ⚙️ Gtk.LayoutManager
    │     - Sistema interno de disposición (reemplaza Gtk.Container).
    │     - Controla cómo se ubican los hijos dentro de un widget.
    │
    └── 🎨 Gtk.CssProvider
          - Aplica estilos con CSS.
          - Controla colores, bordes, márgenes y temas visuales.
```

## Resumen

```GTK
GObject
 └ Gtk.Widget  → Base visual
      ├ Gtk.Window         → Ventana principal
      ├ Layouts            → Organizan (Box, Grid, Stack…)
      ├ Controles          → Interactúan (Button, Entry, Switch…)
      ├ Visuales           → Muestran (Label, Image, ProgressBar…)
      ├ Modelos/Vistas     → Datos (ListView, GridView…)
      ├ LayoutManager      → Reglas internas de disposición
      └ CssProvider        → Apariencia (colores, bordes, márgenes)
```
