# Estilos

GTK permite aplicar estilos CSS utilizando un `Gtk.CssProvider`, una **clase** que carga una hoja de
estilo y la integra al sistema temático.

En **GJS**, el flujo consiste en crear un `CssProvider`, cargarle el **CSS** mediante `load_from_data()`
o `load_from_path()`, y luego registrar ese provider en el `Gtk.StyleContext` a nivel global usando
`Gtk.StyleContext.add_provider_for_display()`.

Cualquier widget cuya propiedad **css-name** coincida será estilado automáticamente.

Los **widgets** pueden recibir clases **adicionales** mediante el método `add_css_class()`. Todo el
sistema funciona igual que en **GTK** en C: **GJS** solo **facilita** el acceso usando sintaxis de `JS`

En resumen:

- **Crear** `CssProvider`.
- **Cargar** `CSS` desde **string** o **archivo**.
- **Registrar** provider a nivel de display.
- **Añadir** clases `CSS` a widgets con `.add_css_class("class-name")`.
- **GTK** hace el render final según su **motor** de estilos.
