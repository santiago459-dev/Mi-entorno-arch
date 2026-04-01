# Strings

## Concatenación (..)

- **Operador para unir strings**:
  - `local s = "Hola " .. "mundo"`
  - Si alguno no es string, Lua intenta convertirlo solo en esta operación:
    ```
    local n = 5
    local s = "Valor: " .. n   -- OK
    ```

## Longitud (#str)

En `Lua 5.1`, `#` devuelve la longitud en bytes del string: `local len = #"hola"   -- 4`
