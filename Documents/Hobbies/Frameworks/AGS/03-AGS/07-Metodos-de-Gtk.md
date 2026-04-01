# Utilities de AGS

**Funciones integradas para operaciones comunes**  
(Información confirmada de la API real — sin inventos)

---

# 1. Importación

```ts
import {
  readFile,
  readFileAsync,
  writeFile,
  writeFileAsync,
  readJson,
  readJsonAsync,
  writeJson,
  writeJsonAsync,
} from "ags/file";
```

---

# 2. File Functions — Funciones de archivos

## 📌 Leer archivos

```ts
function readFile(path: string): string;
function readFileAsync(path: string): Promise<string>;
```

### Ejemplo

```ts
import { readFile, readFileAsync } from "ags/file";

const contenido = readFile("/home/user/test.txt");
const asyncContenido = await readFileAsync("/home/user/test.txt");
```

---

## 📌 Escribir archivos

```ts
function writeFile(path: string, content: string): void;
function writeFileAsync(path: string, content: string): Promise<void>;
```

### Ejemplo

```ts
writeFile("/home/user/out.txt", "Hola mundo");
await writeFileAsync("/home/user/out2.txt", "Hola async");
```

---

## 📌 Leer JSON

```ts
function readJson(path: string): any;
function readJsonAsync(path: string): Promise<any>;
```

### Ejemplo

```ts
const obj = readJson("/home/user/data.json");
const objAsync = await readJsonAsync("/home/user/data.json");
```

---

## 📌 Escribir JSON

```ts
function writeJson(path: string, data: any): void;
function writeJsonAsync(path: string, data: any): Promise<void>;
```

### Ejemplo

```ts
writeJson("/home/user/data.json", { user: "santiago" });
await writeJsonAsync("/home/user/data2.json", { ok: true });
```

---

# 3. Otros Utilities disponibles en AGS

_(Confirmados oficialmente — si no están aquí, es porque NO existen en la API actual)_

### 📌 Timer utilities

```ts
import { timeout, interval } from "ags/utils";

function timeout(ms: number, callback: () => void): number;
function interval(ms: number, callback: () => void): number;
```

---

### 📌 Exec utilities (Ejecución de procesos)

```ts
import { exec, execAsync, sh, shAsync } from "ags/utils";

exec("ls");
await execAsync("ls");

sh(["ls", "-la"]);
await shAsync(["ls", "-la"]);
```

---

# FIN DEL BLOQUE
