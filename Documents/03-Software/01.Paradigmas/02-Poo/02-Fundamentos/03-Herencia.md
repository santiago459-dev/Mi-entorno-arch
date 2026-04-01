# Herencia

Es un **mecanismo** de la `Poo` que permite crear una clase apartir de otra, **reutilizando** y
**extendiendo** su comportamiento.

- **Clase base**: Define comportamientos generales.
- **Clase derivada**: Puede espesificar de la clase base.

## overriding de metodos

Ocurre cuando una `clase derivada` **redefine un método heredado** para cambiar o especializar su
comportamiento.

Se usa intencionalmente para **personalizar** el comportamiento **heredado del padre**, permitiendo
que una `subclase` ofrezca una implementación específica de un método de su clase padre.

La decisión de qué **versión del método se ejecuta** se toma en tiempo de ejecución, según el tipo
real del objeto.

## Metodos virtuales

Un **método virtual** es aquel que puede ser redefinido por una clase derivada. En muchos lenguajes
`poo`, los metodos **deben** marcarse explicitamente como virtuales para permitir el overriding

## Clases selladas

Una **calse sellada** es un clase q **no puede ser heredada**. Se utiliza cuan el creardor del sistema
quiere evitar extesniones que **rompan** variantes o reglas internas.

> _Clases selladas !== sellar objetos_

## Clases abstractas

Una **clase abstracta** es una clase que **no puede instanciarse** directamente. Su proposito es servir
como **base** para otras clases, definiendo el comportamiento comun y deja partes sin implementar.

> _Instaciar: Crea un `objeto` a partir de una clase `new ...`_

## Interfaces

Una **interfaz** define un **contacto**, no una implementacion _(abstraccion)_. Espesifica que `metodos`
debe tener una clase, pero **no** como deben funcionar internamente.

> _Ej: `Animal.atacar()`_

## Ejemplos

### Sin herencia

No existe una relacion formal entre las entidades. El comportamietno comun se repite, lo que
dificulta el mantenimiento.

```js
function crearPerro(nombre) {
  return {
    nombre,
    hacerSonido() {
      return "Ladra";
    },
  };
}

function crearGato(nombre) {
  return {
    nombre,
    hacerSonido() {
      return "Maúlla";
    },
  };
}

const perro = crearPerro("Rex");
const gato = crearGato("Michi");
```

### Con herencia

Se define una clase base y clases derivadas que **heredan** y **especializan** su comportamiento.

```js
class Animal {
  hacerSonido() {
    return "Sonido genérico";
  }
}

class Perro extends Animal {
  hacerSonido() {
    return "Ladra"; // overriding
  }
}

class Gato extends Animal {
  hacerSonido() {
    return "Maúlla"; // overriding
  }
}

const animales = [new Perro(), new Gato()]; // INSTANCIA la clase (crea un objeto)

animales.forEach((animal) => {
  console.log(animal.hacerSonido()); // Uso de la INTERFAZ (metedo de interaccion) de Animal
});
```
