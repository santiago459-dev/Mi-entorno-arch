# xdg-shell vs layer-shell

- **Shell**: Capa de interaccion entre el usuario y el sistema
- **xdg**: Extencion del protocolo de wayland (Todas las ventanas las utilizan)
- **Layer**: Capas sobre la pantalla (no interactua con ventanas)

## xdg-shell

**Para aplicaciones normales**:

- Ventanas normales
- Diálogos
- Ventanas que se pueden mover, redimensionar, minimizar, etc.

**Características clave**:

- El compositor decide el comportamiento de la ventana.
- Respeta bordes, decoración, focus, stacking normal.
- No puede colocarse por encima de todo.
- No puede comportarse como una barra de estado o overlay.

## layer-shell

**Para elementos de interfaz anclados al servidor gráfico**:

- Barras (Waybar, AGS panels)
- Overlays
- Backgrounds del escritorio
- Notificaciones ancladas
- Elementos “siempre arriba” o “siempre abajo”

**Características clave**:

- El cliente (mi app) decide la capa:
  - background (fondo)
  - bottom
  - top
  - overlay (encima de todo)
- Control total del tamaño y posición.
- Puede ignorar el focus del teclado/mouse (opcional)
- Se integra directamente con protocolos de compositor (Hyprland, Sway, etc.)

# GJS

GJS es el **runtime que permite ejecutar JavaScript dentro del ecosistema GNOME**, usando el
sistema de introspection para acceder directamente a librerías escritas en C como GTK, GLib
o Mutter. Funciona como un “intérprete especializado” que traduce tu JS al mundo de GNOME y
expone sus objetos como si fueran módulos nativos.

> **GJS** es como un adaptador que te deja usar `JS` para controlar cosas que normalmente solo
> entienden `C` o `Vala`.

- Permite usar `gi://Gtk`, `gi://GLib`, etc.
- Es la base sobre la que funcionan extensiones de GNOME, apps JS y frameworks como AGS.

# Astal

**Conjunto de librerías nativas escritas en Vala/C** pensadas para construir interfaces y
componentes del escritorio usando `GTK` y para exponer `APIs` del sistema (audio, red, batería,
ventanas, etc.) de forma accesible desde **GJS**. _(Lo hizo el desr)_

> Astal es como la caja de herramientas grande que te da piezas listas del sistema, para que no
> tengas que hacer todo desde cero.

# Gnim

**Capa** que añade `JSX` y un `sistema reactivo` **sobre GJS**, permitiendo construir interfaces GTK
con una sintaxis parecida a `React` con el protocol `xdg-shell`.

> **Sistema reactivo**: sistema diseñado para responder automáticamente y de forma continua a
> cambios en su entorno, manteniendo coherencia interna sin que el desarrollador tenga que
> actualizar manualmente cada parte.

- Introduce `createState`, `createBinding`, `<With>`, `<For>`, etc...
- Convierte `JSX` en llamadas nativas a `widgets GTK`.

# AGS (Aylur’s Gtk Shell)

Framework completo construido encima de **GJS + Astal + Gnim (este ultimo unicamente la sintaxis
no las <etiquetas/>)** para crear interfaces gráficas de escritorio de forma declarativa y
reactiva, esta mas especificado para crear `layer-shell`. Combina:

- las **capacidades** de `GJS` para ejecutar JavaScript,
- las `APIs` del sistema **expuestas** por Astal,
- el modelo `JSX` + **estados reactivos** de `Gnim`.

> es como **“React pero para tu escritorio Linux”**, hecho para crear barras y paneles altamente
> personalizables usando JavaScript.

> _Si quiero crear apps/ventas (`xdg-shell`), utilizo Gnim unicamente_

# Como se conectan

GJS es la **base**, Astal es el **código nativo que ofrece funcionalidades**, y Gnim es el **motor**
`JSX–reactivo` que hace más agradable construir UI>

> GJS ejecuta el código JS.
> Astal provee APIs nativas.
> Gnim da la sintaxis JSX/reactiva.
> AGS junta todo para crear interfaces tipo “desktop shell” con JavaScript.
