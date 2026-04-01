# Condicionales

```lua
    if condicion then
        ...
    elseif otra_condicion then
        ...
    else
        ...
    end
```

- Solo `false` y `nil` son `falsos`. Todo lo demás es verdadero.
- No existe elseif con espacio: es elseif (una sola palabra).
- Debe cerrarse con end.

## Ejemplo

```lua
local x = 5

if x > 10 then
    print("grande")
elseif x > 3 then
    print("medio")
else
    print("pequeño")
end
```
