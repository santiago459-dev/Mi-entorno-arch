# Circuitos lineales

Aquel donde **todos los componentes tienen relaciones voltaje-corriente proporcionales y constantes**,
de modo que si duplicas la entrada, la salida también se duplica, y si sumas entradas
independientes, las salidas se suman igual.

Se **cumplen** los principios de superposición y homogeneidad, lo que simplifica muchísimo el
análisis. Sus ecuaciones son lineales y se pueden resolver usando herramientas como:
`superposición`, `Thévenin`, `Norton`, `impedancias` y `fasores`

Estos circuitos usan componentes como:

- resistencias.
- capacitores e inductores ideales.
- fuentes independientes lineales.

## Principios

Los principios de los circuitos lineales **sirven para describir cómo se comportan las señales
dentro del circuito** cuando sus componentes mantienen relaciones proporcionales entre voltaje
y corriente. Todos estos principios **se basan en una misma regla general**:

> El circuito responde de forma proporcional y aditiva a las entradas.

### Principio de Homogeneidad

Si multiplicas la entrada por un factor, la salida se multiplica por el mismo factor.

- **Ejemplo**: Si una señal causa `1A`, entonces duplicar la señal causa `4A`.

### Principio de Superposición

La respuesta total de un circuito debido a **varias fuentes** es la suma de las respuestas
individuales de cada fuente actuando por separado. Solo funciona cuando todo es lineal.

- **Ejemplo**: Si una resistencia tiene `2V` por una fuente `A` y `3V` por una fuente `B`, juntas
  producirán `5V`.

### Principio de Aditividad

Si aplicas dos señales diferentes por separado y produces dos respuestas, entonces aplicarlas
juntas produce la **suma** de esas respuestas. Es parte de la superposición \*(pero se menciona como
principio independiente).

- **Ejemplo**: Si la entrada `X` causa `2A` y la entrada `Y` causa `1A`, `X+Y` causa `3A`.

### Principio de Proporcionalidad

La salida siempre es proporcional a la entrada (la relación entrada–salida es constante).

- **Ejemplo**: En una resistencia de `10Ω`, si aplicas `1V → 0.1A`, si aplicas `2V → 0.2A`.

# Circuitos no lineales

Aquel donde al menos un componente **no** mantiene una relación proporcional entre voltaje y
corriente, lo que hace que **la salida no sea directamente proporcional a la entrada**.

Esto provoca que no se cumplan los principios de **superposición** ni **homogeneidad**, por lo que no
puedo `sumar efectos` ni `escalar` la respuesta fácilmente.

Su comportamiento depende del **punto de operación (estado de corriente y voltaje de CC en un
dispositivo activos)** y puede cambiar según la magnitud de la señal.

Aquí aparecen fenómenos como `saturación`, `corte`, `distorsión`, `generación de armónicos` y `conmutación`.

Esto ocurre en componentes como:

- diodos (con su curva exponencial),
- transistores (dependen de regiones de operación),
- LEDs, LDR, varistores, circuitos conmutados _(sistema eléctrico que permite encender o apagar un
  dispositivo, como una lámpara, desde dos o más ubicaciones diferentes mediante el uso de
  interruptores conmutadores.)_, amplificadores saturados, etc.

## Principios

### Dependencia del Punto de Operación

El comportamiento del componente **cambia** según en qué parte de su curva característica está
operando (por ejemplo, región activa, saturación o corte en un transistor).

### No Proporcionalidad Entrada–Salida

La salida no escala igual que la entrada; pequeñas variaciones pueden producir cambios enormes o al
revés. Ejemplo: en un diodo, un pequeño aumento de voltaje produce un gran aumento de corriente.

### No Aditividad

Las respuestas **no** se pueden sumar. Si aplicas dos señales, la respuesta combinada no es la
suma de las respuestas individuales.

### Regiones de Operación

El circuito puede comportarse como varias `máquinas diferentes` según la señal: lineal, saturado,
cortado, exponencial, etc. Cada región sigue su propio comportamiento físico.

### Generación de Armónicos

Debido a la curvatura de la relación `V–I`, una señal senoidal puede producir múltiples
frecuencias nuevas (armónicos), algo imposible en sistemas lineales.
