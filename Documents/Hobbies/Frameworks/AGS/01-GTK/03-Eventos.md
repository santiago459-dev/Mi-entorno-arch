# Señales y eventos

Una **señal es un evento** al que puedes conectarte para ejecutar código cuando ocurre. GTK/AGS tiene
dos formas de manejar eventos:

| Tipo               | Forma                              | Ejemplo                             |
| ------------------ | ---------------------------------- | ----------------------------------- |
| Atajo              | `on_<nombre>`                      | `on_clicked`, `on_hover`, ...       |
| Conexión explícita | `widget.connect(signal, callback)` | `btn.connect("clicked", () => ...)` |

## Eventos comunes según tipo de widget o layout

| Señal                                         | Descripción                                      |
| --------------------------------------------- | ------------------------------------------------ |
| `on_show`                                     | Se emite cuando la ventana se muestra.           |
| `on_hide`                                     | Cuando se oculta.                                |
| `on_destroy`                                  | Cuando se cierra.                                |
| `on_map`                                      | Cuando se "mapea" (visible en pantalla).         |
| `on_unmap`                                    | Cuando deja de ser visible.                      |
| `on_focus_in_event` / `on_focus_out_event`    | Entrada/salida de foco.                          |
| `on_key_press_event` / `on_key_release_event` | Eventos de teclado cuando la ventana tiene foco. |

## Eventos comunes para contenedores

| Señal                                               | Descripción                                     |
| --------------------------------------------------- | ----------------------------------------------- |
| `on_draw`                                           | Se dispara cuando el contenedor debe dibujarse. |
| `on_size_allocate`                                  | Cuando el layout recibe su tamaño.              |
| `on_button_press_event` / `on_button_release_event` | Clicks dentro del área del layout.              |
| `on_scroll_event`                                   | Rueda del ratón o gestos de desplazamiento.     |
| `on_enter_notify_event` / `on_leave_notify_event`   | Cursor entra/sale del área.                     |

## Eventos comunes para componentes clickleables

| Señal                                             | Descripción                               |
| ------------------------------------------------- | ----------------------------------------- |
| `on_clicked`                                      | Al hacer clic.                            |
| `on_pressed` / `on_released`                      | Presión y liberación del botón del ratón. |
| `on_enter_notify_event` / `on_leave_notify_event` | Hover.                                    |
| `on_key_press_event`                              | Cuando se presiona una tecla con foco.    |

## Eventos comunes para textomás

| Señal              | Descripción              |
| ------------------ | ------------------------ |
| `on_draw`          | Al redibujar texto.      |
| `on_query_tooltip` | Al mostrar un tooltip.   |
| `on_size_allocate` | Cuando cambia su tamaño. |

## Eventos comunes para scroll

| Señal              | Descripción                     |
| ------------------ | ------------------------------- |
| `on_edge_reached`  | Llegas al final de un scroll.   |
| `on_scroll_event`  | Cualquier evento de scroll.     |
| `on_size_allocate` | Cambio de tamaño del contenido. |

## Eventos comunes para imagenes

| Señal                   | Descripción                   |
| ----------------------- | ----------------------------- |
| `on_draw`               | Cuando se redibuja la imagen. |
| `on_button_press_event` | Si la haces interactiva.      |
