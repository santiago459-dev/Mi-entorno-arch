# Tablas

## Tablas como array

Lua usa índices numéricos empezando en 1 por convención:

```lua
local t = {10, 20, 30}

print(t[1])      -- 10
t[2] = 99        -- editar
t[4] = 40        -- Insertar nuevos elementos
```

## Tablas como diccionario

Claves pueden ser cualquier valor excepto, las claves string permiten sintaxis tipo objeto:

```lua
local user = {
    name = "Ana",
    age = 19
}

print(user.name)    -- "Ana"
user.age = 20       -- editar
user["full name"] = "Ana Perez" -- Clave string larga
```

## Editar valores

- **Editar valor**:

  ```lua
    local t = {x = 1}
    t.x = 5
  ```

- **Eliminar valor**
  ```lua
    t.x = nil   -- elimina la clave "x"
  ```

## Mixto (array + diccionario)

Una tabla puede ser ambas cosas: `local t = {1, 2, 3, name = "box"}`
