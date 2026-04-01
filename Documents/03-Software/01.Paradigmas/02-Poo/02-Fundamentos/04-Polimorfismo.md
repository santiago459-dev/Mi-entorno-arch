# Polimorfismo

El `polimorfismo` es la **capacidad** de tratar **objetos diferentes** de manera uniforme a **traves de
una misma** `interfaz`, permitiendo que cada objeto responda de forma **distinta** a la misma
operacion.

En `POO`, signifca que el mismo **mensaje** _(llamada a metodo)_ puede producir **comportamientos
distintos** segun el objeto que **reciba**.

## Tipos de polimorfismo

1. **Polimorfismo de inclusion (subtipo)**:

   Mas **importante** en `POO`. Ocurre cuando una `clase derivada` **puede usarse** donde se espera
   una `clase base`. El `metodo` que se ejecuta depende del **tipo real** del objeto en tiempo
   de ejecucion. _(Tipo real es lo que el objeto es de verdad. Ej: `Animal` de `perro`)_

2. **Polimorfismo parametrico**

   Un mismo codigo funciona con distintos `tipos` (_clase_) sin cambiar su logica. Se basa en la
   generalizacion de `tipos` _(clases)_.

3. **Polimorfismo ad-hoc**

   Un mismo nombre de operacion tiene comportamientos distintos segun el `tipo` o numero de
   `parametros`. Inluye la sobrecarga de metodos y operadores.

## Ejemplos

### Sin polimorfismo

El comportamiento **depende** de verificar manual mente el `tipo` del objeto.

```js
function hacerSonido(animal) {
  if (animal.tipo === "perro") {
    return "Ladra";
  }

  if (animal.tipo === "gato") {
    return "Maúlla";
  }

  return "Sonido desconocido";
}

const perro = { tipo: "perro" };
const gato = { tipo: "gato" };
```

### Con polimorfismo

El codigo trabaja con una `interfaz` **comun**, no con `tipos` _(clases)_ **concretos**.

```js
class Animal {
  hacerSonido() {
    return "Sonido genérico";
  }
}

class Perro extends Animal {
  hacerSonido() {
    return "Ladra";
  }
}

class Gato extends Animal {
  hacerSonido() {
    return "Maúlla";
  }
}

function reproducirSonido(animal) {
  return animal.hacerSonido();
}

const animales = [new Perro(), new Gato()];

animales.forEach((animal) => {
  console.log(reproducirSonido(animal));
});
```
