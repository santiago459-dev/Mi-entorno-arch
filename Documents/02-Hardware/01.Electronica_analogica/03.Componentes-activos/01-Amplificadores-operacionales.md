# Amplificador Operacional (Op-Amp)

Componente activo diseñado para **amplificar la diferencia entre dos señales**. Puede usarse para
amplificación, filtrado, comparación, sumas, diferencias y control analógico.

Dentro posee **transistores (NPN/PNP)**, **diodos**, **resistores** y **fuentes internas** que forman una red
diferencial.

El `op-amp` detecta la **diferencia de voltaje** entre sus entradas y entrega una salida que **intenta
compensarla** (según su configuración externa).

## Magnitudes, unidades o constantes

- **Ganancias de lazo abierto**:
  - ganancia de un sistema cuando se desconecta la retroalimentación.
  - **Valor tipico**: `10^5 - 10^6` (Muy alta) - Se mide: `adimensional`.
- **Voltaje de offset**:
  - Diferencia mínima entre entradas necesaria para que la salida sea exactamente cero. (`µV–mV`)
- **Impedancia de entrada**:
  - Oposición total que un circuito o dispositivo ofrece a la corriente cuando se le aplica una
    señal de voltaje. Se calcula: `Z_{in} = V_{in} / I_{in}` _(se mide en ohms)_
- **Impedancia de salida**:
  - Tesistencia interna que un dispositivo presenta a la corriente que sale de él hacia una carga.
- **Slew rate (SR)**
  - Tasa de cambio del voltaje de salida de un amplificador a lo largo del tiempo, medida en
    voltios por microsegundo. Se calcula: `V\Ms`.
- **Rango de alimentación**
  - voltaje y corriente que una fuente puede suministrar para operar un dispositivo.

## Partes del componente

- **Entrada inversora (–)**:
  - Invierte la señal según la configuración. Entrada de alta impedancia (casi no consume).
- **Entrada no inversora (+)**:
  - No invierte la señal. También es de alta impedancia.
- **Salida**:
  - Entrega la señal amplificada según la retroalimentación externa.
- **V+** (alimentación positiva)
- **V–** (alimentación negativa o GND en alimentación simple)
- **Red interna diferencial**:
  - Conjunto de transistores internos que compraran las entradas.

## Modos de operación básicos

1. **Seguidor de voltaje (buffer)**:
   - circuito que replica una señal de entrada en su salida con una ganancia de voltaje de `1`.
     Osea lo mismo: Se usa para aislar etapas de un circuitos
2. **Amplificador inversor**:
   - Configuración de circuito que utiliza un amplificador operacional para amplificar una señal
     de entrada y, al mismo tiempo, invertir su fase en `180grados`.
3. **Amplificador no inversor**:
   - circuito amplificador operacional con una tensión de salida en fase con la tensión de entrada
4. **Comparador**
   - Compara dos señales de voltaje de entrada y produce una salida digital (`0` o `1`)
5. **Sumador / restador**
   - Circuito digital//analogico que realiza operaciones de suma o resta binaria||señales
     analógicas. combinando ambas funciones en un solo circuito.
6. **Filtro activo (pasa-altos, pasa-bajos)**
   - combina una red de **componentes pasivos** con un amplificador activo, como un amplificador
     operacional.
     - **filtros pasa-altos**:
       - Dejan pasar las frecuencias altas y atenuan las bajas
     - **filtros pasa-bajos**:
       - Dejan pasar las frecuencias bajas y atenúan las altas.

> _Sin esto no se entiende que hace un `op-amp`_

## Tipos/variantes

- `LM741`: clásico general.
- `LM358 / LM324`: bajo consumo, alimentación simple.
- `TL081/TL082`: bajo ruido, alta impedancia.
- `Rail-to-rail`: llegan casi a los voltajes de alimentación.
- `Op-amps de precisión`: bajo offset.
- `Op-amps rápidos`: alta velocidad, SR alto.

## Operaciones comunes

### Ganancia del amplificador inversor

- `Av = - Rf / Rin`
  - `Av`: ganancia
  - `Rf`: resistencia de retroalimentación
  - `Rin`: resistencia de entrada

Diseñar amplificadores que invierten y escalan señales.

### Ganancia del amplificador no inversor

- `Av = 1 + (Rf / Rin)`
  - `Av`: ganancia
  - `Rf`: resistencia de retroalimentación
  - `Rin`: resistencia de entrada

Amplificar sin invertir.

### Comparación básica

Si:

- `V+ > V–` → salida = alta
- `V+ < V–` → salida = baja

Crear detectores, triggers, conversores analógico-digital básicos.
