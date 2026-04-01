**SHELL**: Capa de interaccion entre el usuario y el sistema, puede ser grafico (Ej: Gnome) o por de
texto (Alacritty, kitty, etc...)

# Roadmap GTK → GJS → AGS

## GTK

1. [x] ~Qué es GTK y su papel en la creación de interfaces gráficas en GNOME.~
2. [x] ~Jerarquía de widgets: cómo todo se organiza dentro de contenedores (Window → Box → Widgets).~
3. [x] ~Sistema de señales y eventos (clicked, changed, etc.) — cómo se comunican los elementos.~
4. [x] ~Concepto de propiedades y estilos (cómo GTK aplica CSS).~
5. [x] ~Main loop y gestión de eventos (base del ciclo de vida de una app gráfica).~

## 2. GJS (GTK + JavaScript)

1. [x] ~Qué es GJS y cómo actúa como puente entre GTK y JS.~
2. [x] ~Cómo se importan módulos y bibliotecas (`imports.gi.Gtk`, `imports.gi.GLib`, etc.).~
3. [x] ~Crear ventanas y widgets desde JavaScript (conceptualmente, sin profundizar en UI).~
4. [x] ~Señales y callbacks en GJS — cómo manejar interacciones.~
5. [x] ~Bucle principal (`Gtk.main()`) y cómo se mantiene viva la interfaz.~
6. [x] ~Cómo aplicar CSS desde GJS.~

## 3. AGS (Aylur’s GNOME Shell)

1. [x] Fundamentos: Que es AGS, Astal, Gnim y GJS + xdg-shell vs layer-shell
2. [x] Estructura de proyecto de AGS
3. [x] Modulos de AGS, Astal, GTK y Gnim (solo utiles para el desarrollo de barras)
4. [x] Estiquetas + propiedades de AGS + Eventos
5. [x] Hooks equivalentes de JSX en AGS
6. [x] Servicios de Astal
7. [x] Metodos del metodo `Gtk.`
8. [x] Utilidades de AGS, Astal o Gtk

- **Proyecto**: Crear barra para mi entorno en arch linux + Un layer que englobe el escritorio
