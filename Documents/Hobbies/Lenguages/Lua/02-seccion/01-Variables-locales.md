# Variables locales (`local x = ...`)

En Lua, **toda variable es global por defecto**, a menos que uses local. local limita la variable al
ámbito léxico donde fue declarada: un **bloque**, **función**, o **chunk**.

## Alance

- **Bloque**:

```lua
do
    local a = 5
    print(a)   -- OK
end

print(a)       -- error: a is nil (no existe aquí)
```

- **Funciones**:

```lua
local function foo()
    local n = 3
    print(n)
end
```

## Asignación múltiple

Puedes declarar y asignar varias locales a la vez:

`local a, b, c = 1, 2, 3`
