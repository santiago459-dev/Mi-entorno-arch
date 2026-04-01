# Roadmap 20% de Lua (Fundamentos mínimos)

## Sección 0: Entorno e inicio

- [x] Instalar Lua 5.4+
- [x] Ejecutar scripts con `lua archivo.lua`
- [x] Probar expresiones en el REPL (`lua`)
- [x] Crear primer script: `print("Hola Lua")`
- [x] Conocer dónde ver la sintaxis oficial (Manual de Referencia)
  - [Documentacion de lua](https://www.lua.org/manual/5.1/es/)

## Sección 2: Conceptos esenciales

- [x] Variables locales (`local x = ...`)
- [x] Tipos: number, string, boolean, table, nil
- [x] Operadores básicos (aritméticos, comparación, lógicos)
- [x] Cadenas: concatenar (`..`), longitud (`#str`)
- [x] Tablas: como array, como diccionario, editar valores

## Sección 3: Control de flujo

- [ ] if / elseif / else
- [ ] while
- [ ] repeat ... until
- [ ] for (numérico)
- [ ] return & break

## Sección 4: Funciones

- [ ] Declarar funciones
- [ ] Retornar múltiples valores
- [ ] Funciones anónimas
- [ ] Ámbito (`local` vs global)
- [ ] Usar closures (función que recuerda variables)

## Sección 5: Módulos y utilidades

- [ ] Importar módulos (`require`)
- [ ] Crear módulo simple (`return { ... }`)
- [ ] Usar módulos base: `string`, `math`, `table`, `io`
- [ ] Leer/escribir archivos con `io.open`

# Proyectos

1. [ ] **Calculadora básica**
   - leer dos números y una operación con `io.read`
   - usar `if/elseif` para seleccionar operación
   - repetir hasta que el usuario escriba "salir"
   - manejar división por cero
   - mostrar historial simple guardado en una tabla

2. [ ] **Gestor de tareas (To-Do)**
   - mantener lista de tareas en una tabla numerada
   - opción para agregar tarea
   - opción para marcar como completada o eliminar
   - imprimir lista usando `ipairs`
   - guardar las tareas en archivo línea por línea
   - leer archivo al iniciar para restaurar estado

3. [ ] **Motor de Comandos (como una mini consola de desarrollador)**
   - Comandos: "spawn", "list", "move", "kill".
   - Cada comando ejecuta una función distinta.
   - Dividir comandos en una tabla: `Comandos["spawn"] = function(args) ... end`
   - Parsear la entrada del usuario en palabras.
   - Esto prepara tu lógica para herramientas en Roblox (Command Bar)

4. [ ] **Sistema de eventos**
   - crear tabla `eventos = {}`
   - registrar funciones: `eventos["click"] = function() ... end`
   - disparar evento llamando a `eventos[nombre]()`
   - pasar parámetros a los callbacks
   - agregar registro múltiple de eventos (varios callbacks por evento)
   - simular un "loop" donde los eventos se disparan según condiciones

5. [ ] **Simulación básica**
   - crear tabla con objetos `{x=0, y=0, vx=1, vy=1}`
   - actualizar posición en un bucle
   - imprimir posición en cada "frame"
   - simular colisiones simples (invertir velocidad)
   - permitir añadir más objetos desde input
   - control

6. [ ] **CLI (Interfaz de línea de comandos) mínima**
   - leer línea del usuario como comando
   - separar comando y argumentos con `string.gmatch`
   - mapear comandos a funciones en una tabla
   - comandos sugeridos: `saludar`, `hora`, `sumar`, `salir`
   - permitir agregar nuevos comandos desde código
   - imprimir ayuda automática leyendo las claves del comando
