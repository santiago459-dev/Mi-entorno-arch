# Hooks

En AGS, los `hooks` funcionan como reactividad declarativa:

cambias un estado -> todos los widgets o propiedades ligadas a ese estado se actualizan
automáticamente, sin re-renderizar toda la UI.

## createState

- **Modulo**: `import { createState } from "ags"`
  - crea un estado reactivo que notifica cambios y actualiza widgets vinculados.

```js
import { createState } from "ags";
import Gtk from "gi://Gtk?version=4";

const count = createState(0);

export default () => (
  <window visible>
    <box orientation={Gtk.Orientation.VERTICAL} spacing={10}>
      {/* El texto se actualiza automáticamente cuando cambia el estado */}
      <label label={count} />

      <button
        onClicked={() => count.set(count.get() + 1)}
        label="Incrementar"
      />
    </box>
  </window>
);
```

## createBinding

- **Modulo**: `import { createBinding } from "ags"`
  - vincula un estado a una propiedad de un widget (como computed props).

```js
import { createState, createBinding } from "ags";
import Gtk from "gi://Gtk?version=4";

const isOpen = createState(false);

const labelText = createBinding(isOpen, (v) => (v ? "Abierto" : "Cerrado"));

export default () => (
  <window visible>
    <box orientation={Gtk.Orientation.VERTICAL} spacing={10}>
      <label label={labelText} />

      <button onClicked={() => isOpen.set(!isOpen.get())} label="Toggle" />
    </box>
  </window>
);
```

## Variable

- **Modulo**: `import { Variable } from "ags/variable"`
  - valor reactivo mutable, similar a createState, pero más “bajo nivel” y usado para modelos de
    datos

```js
import { Variable } from "ags/variable";
import Gtk from "gi://Gtk?version=4";

const username = new Variable(" invitado ");

export default () => (
  <window visible>
    <box orientation={Gtk.Orientation.VERTICAL} spacing={10}>
      <label label={username.bind()} />

      <button
        label="Cambiar nombre"
        onClicked={() => username.set("Santiago")}
      />
    </box>
  </window>
);
```

## derive

- **Modulo**: `import { derive } from "ags/utils"`
  - crea un valor derivado (computed) dependiendo de uno o más estados.

```js
import { Variable } from "ags/variable";
import { derive } from "ags/utils";
import Gtk from "gi://Gtk?version=4";

const a = new Variable(3);
const b = new Variable(4);

// Se actualiza automáticamente cuando cualquiera cambia
const sum = derive([a, b], (x, y) => x + y);

export default () => (
  <window visible>
    <box orientation={Gtk.Orientation.VERTICAL} spacing={10}>
      <label label={() => `a: ${a.get()}`} />
      <label label={() => `b: ${b.get()}`} />
      <label label={() => `resultado: ${sum.get()}`} />

      <button onClicked={() => a.set(a.get() + 1)} label="a++" />
      <button onClicked={() => b.set(b.get() + 1)} label="b++" />
    </box>
  </window>
);
```
