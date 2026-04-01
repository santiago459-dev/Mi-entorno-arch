# Sistema de estilos de GTK

GTK usa un motor de estilos **inspirado en CSS**, llamado GTK CSS. Esto significa que cada widget
(botón, label, box, etc.) tiene:

- Una **clase** CSS
- Un **nombre de widget** (name)
- Y puede recibir estilos desde:
  - Archivos `.css`
  - Estilos en tiempo de ejecución
  - O propiedades directas (como en AGS)

Los hijos pueden heredar las propiedades del padre:

```GTK
Window
 └── Box (class="bar")
       ├── Label (class="title")
       └── Button (class="icon-button")
```
