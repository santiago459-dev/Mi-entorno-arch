# Estructura

```

~/.config/ags/
├── @girs/
├── node_modules/
│   └── astal
├── widget/
│   └── Bar.tsx
├── app.js
├── package.json
```

- `@girs/`: aquí van los tipos generados para GObject Introspection (GI)
- `node_modules/`: incluso si no usas Node para runtime, se usa para dependencias de tipos
  (“astal” por ejemplo) para el esquema de desarrollo.
- `widget`: Widgets del program
- `app.js`: Archivo principal del programa
- `package.json`: para definir dependencias (principalmente para dev / types).

> **Ejecutar un programa**: `ags run .config/ags/app.js`
