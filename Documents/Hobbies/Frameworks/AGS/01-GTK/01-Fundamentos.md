# GTK

Kit de herramientas de widgets. Cada interfaz de usuario creada por GTK consta de **elementos UI
conocidos como widgets** _(Widgets = elementos UI)_.

Este se basa en el paradigma de **Programacion Orientada a Objetos**; Esto quiere decir que Los widgets
estan organizados por una **jerarquia** de clases \*(Ej. Widget de <Windows> tambien es un contendor
especializado, llamado bin, que puede contener como maximo un widget secundiario. <Windows>
heredaria las clases realiconadas de widget).

Se puede crear interfazes utilizando los metodos/funciones de **GTK**, pero si quieres ir un paso mas
alla se recomienda describir la estrucutra utilizando **XML** _(Asi como HTML)_.

GTK es impulsado por **eventos**, el kit escucha eventos como cliks, resize, etc... y notifica al
widget _(elemento UI)_ de su aplicacion.
