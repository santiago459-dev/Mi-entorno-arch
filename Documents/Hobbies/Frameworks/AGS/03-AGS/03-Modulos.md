# Núcleo de la App

1. `import app from "ags/gtk4/app"`: controla ciclo de vida y ventanas.
2. `import { Astal } from "ags/gtk4"`: utilidades de capas y posición (layer-shell).

# Reactividad / Estado

1. `import { createState } from "ags"`: crea estado reactivo.
2. `import { createBinding } from "ags"`: vincula propiedades a estados.
3. `import { createPoll } from "ags/time"`: polling reactivo periódico.
4. `import { interval } from "ags/time"`: ejecuta repetidamente cada intervalo.
5. `import { timeout } from "ags/time"`: ejecuta después de un retardo.

# Sistema / Procesos / Archivos

1. `import { exec } from "ags/process"`: ejecuta comando sincrónicamente.
2. `import { execAsync } from "ags/process"`: ejecuta comando asíncronamente.
3. `import { readFile } from "ags/file"`: lee archivo sincrónicamente.
4. `import { readFileAsync } from "ags/file"`: lee archivo de forma asíncrona.
5. `import { fetch } from "ags/fetch"`: realiza petición HTTP.

# Variables / Utils

1. `import { Variable } from "ags/variable"`: almacena valor reactivo mutable.
2. `import { derive } from "ags/utils"`: genera valor derivado de estados.

# Servicios Integrados (services)

1. `import { applications } from "ags/service/applications"`: lista/lanzador de apps.
2. `import { audio } from "ags/service/audio"`: volumen, streams, micrófono.
3. `import { battery } from "ags/service/battery"`: datos de batería.
4. `import { bluetooth } from "ags/service/bluetooth"`: estado de Bluetooth.
5. `import { hyprland } from "ags/service/hyprland"`: eventos de Hyprland.
6. `import { mpris } from "ags/service/mpris"`: control multimedia MPRIS.
7. `import { network } from "ags/service/network"`: estado de red.
8. `import { notifications } from "ags/service/notifications"`: gestor de notificaciones.
9. `import { powerprofiles } from "ags/service/powerprofiles"`: perfiles de energía.
10. `import { systemtray } from "ags/service/systemtray"`: iconos de bandeja.

# CLI

1. `import * as CLI from "ags/cli"`: acceso a herramientas CLI de AGS.

# Configuración

1. `import { config } from "ags/app"`: configuración global de la app.

# Imports GI (sección final)

1. `import Gtk from "gi://Gtk?version=4"`: acceso nativo a GTK4.
2. `import Gdk from "gi://Gdk?version=4"`: acceso a bajo nivel gráfico.
3. `import Gio from "gi://Gio"`: utilidades del sistema/GIO.
4. `import GLib from "gi://GLib"`: herramientas del sistema y bucle principal.
