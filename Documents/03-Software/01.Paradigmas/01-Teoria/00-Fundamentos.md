# Que son y para que sirven los paradigmas de programacion

Son enfoques o estilos para resolver problemas, que define como se estrucutra y organiza el codigo.
Cada paradigma tiene su propio conjunto de reglas y conceptos que influye en la forma en que los programadores
piensan (al escribir codigo) y escriben codigo.

# Abstraccion

Es el proceso de simplificar un sistema complejo ocultando detalles inecesarios y mostrando solo informacion
esencial. Ejemplo: Crear una funcion con un nombre que explique lo que hace sin tener que leer todo el codigo
`BorrarTerminal()` Sabemos que hace pero no es estricatamente necesario leer el codigo para saber lo que hace.

# Tipos de flujo de ejecucion

Es el orden en que se ejecutan las instrucciones de un programa. Algunos tipos de lujo principales son:

1. **Secuencial**: La froma mas basica, donde las instrucciones se ejecunta en el orden en que aparece en el
   codigo.

2. **Flujo de Repeticion (Iterativo)**: Ejecuta un bloque de codigo multiples veces. Ej: `for`, `funciones`,
   `while`.

3. **Flujo de Decision (Condicional)**: Ejecuta una parte de codigo u otra dependiendo de una condicion. Ej:
   `if`, `else`, `switch`

4. **Combinacional y saltos**: Aunque no es principal si es un tipo **Derivado** o **Adicional**
   - **Llamadas/Reentradas**: Alteran el flujo, lo interrumpen y luego lo retoman. Ej: `LlamadaDeFuncion()`,
     `goto`, `break`, `continue`, `return`. (evitar el uso ya que puede complicar el codigo).
