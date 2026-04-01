# Encapsulamiento

Consiste en **ocultar el estado interno de un objeto** y **controlar el acceso** a este estado unicamente
con `interfazes` _(normalmenete `metodos`)_. La idea basicamente es **protejer** la coherencia del objeto
y evitar usos incorrectos desde el **exterior**.

En terminos conceptuales el encapsulamiento **separa** 2 cosas:

- **Que hace el objeto** (interfaz publica).
- **Como lo hace internamente** (implementacion interna).

Esto permite que el **interior del objeto cambie sin romper el código** que lo usa, siempre que la
interfaz se mantenga. El encapsulamiento resuelve:

- Evita que cualquier parte del programa modifique datos críticos sin control.
- Reduce el acoplamiento entre partes del sistema.
- Obliga a que las reglas del dominio se cumplan en un solo lugar.
- Hace el código más fácil de mantener y razonar.

> **Interfaz**:
>
> - Punto de `interaccion` entre `2` sistemas o componentes que les permite comunicarse e
>   intercambiar información. Pueden ser un cojunto de metodos (funciones).

> **Acoplamiento**:
>
> - Grado de `interdependencia` entre modulos, clases o funciones: Mide cuanto un componente
>   necesita de otro para funcionar.

## Ejemplos

- **Sin encapsulamiento**:
  Los datos están expuestos y pueden modificarse libremente.

  ```js
  const cuenta = {
    saldo: 100,
  };

  // Cualquier parte del programa puede hacer esto
  cuenta.saldo = -500;
  console.log(cuenta.saldo); // -500 (estado inválido)
  ```

- **Con encapsulamiento**;:
  El estado interno no se modifica directamente, solo a través de métodos (interfazes)

  ```js
  class Cuenta {
    #saldo; // campo privado

    constructor(saldoInicial) {
      this.#saldo = saldoInicial;
    }

    depositar(cantidad) {
      if (cantidad > 0) {
        this.#saldo += cantidad;
      }
    }

    retirar(cantidad) {
      if (cantidad > 0 && cantidad <= this.#saldo) {
        this.#saldo -= cantidad;
      }
    }

    obtenerSaldo() {
      return this.#saldo;
    }
  }

  const cuenta = new Cuenta(100);
  cuenta.retirar(50);

  console.log(cuenta.obtenerSaldo()); // 50
  ```
