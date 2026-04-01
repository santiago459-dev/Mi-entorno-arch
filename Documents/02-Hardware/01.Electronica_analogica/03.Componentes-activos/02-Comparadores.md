# Comparadores

Componente activo diseñado para **comparar dos voltajes y producir una salida digital**: un nivel
`alto 1` o `bajo 0` según cuál entrada sea mayor.

A nivel interno **usa** transistores bipolares o MOSFET en una red diferencial similar a un op-amp,
pero optimizado para **cambiar rápidamente entre dos estados, no para amplificar de forma lineal**.

**Fisicamente**: detecta qué entrada tiene mayor potencial eléctrico y satura la salida hacia el
nivel alto (1) o bajo (0).

## Magnitudes, unidades o constantes

**Timepo de resupuesta**:

Tiempo que tarda el comparador en cambiar la salida después de un cambio en la entrada. se mide
en `NanoSegundos`.

**Histeresis (si existe internamente o añadida externamente)**:

Diff entre los **dos umbrales** de cambio para evitar oscilaciones por ruido. Se mide en `voltios`
Fórmula típica con retroalimentación:

- `ΔV = (R_fb / R_in) × V_out`
  - `ΔV`: Cambio de voltaje en la salida o la variación resultante.
    - Representa cuánto aumenta o disminuye el `V` como resultado de la ganancia del circuito
  - `R_fb`: Resistencia de realimentación (FeedBack) -
    - devuelve parte de la señal de salida hacia la entrada
  - `R_in`: Resistencia de entrada
    - Recibe la señal que amplificaremos. Junto con `R_fb` define la ganancia del amplificador.
  - `V_out`: señal de salida del amplificador operacional
    - Representa el voltaje que el op-amp entrega después de aplicar la ganancia.

**Rango de alimentación**

Voltaje que requiere para funcionar (Ej: `5V`, `3.3V`, `±15 V`).

**Entrada diferencial (V+ − V–)**

Voltaje que se compara.

## Partes del componente

- **Entrada no inversora (+)**
  - Si el voltaje aquí **es mayor que en la otra entrada**, la salida tiende a nivel alto.

- **Entrada inversora (–)**
  - **Si el voltaje aquí es mayor**, la salida cae a nivel bajo.

- **Salida**
  - Entrega un nivel lógico `0` o `1` (según el modelo: puede ser `push-pull` u `open-collector`).

- **V+ / V– (alimentación)**
  - Voltajes que permiten operar al comparador.

- **Transistores diferenciales internos (Operadores logicos)**
  - Comparan las dos entradas y forzan la salida a un estado lógico.

## Tipos / Variantes

- **LM311**: comparador clásico, salida open-collector.
- **LM393**: doble comparador, bajo consumo.
- **TLV170x**: alta precisión, rail-to-rail.
- **Comparadores rápidos**: tiempos de respuesta en nanosegundos.

## Modos de operación básicos

### Comprador simple

- Compara `V+` y `V–` y define la salida:
  - Si `V+ > V–` → salida **alta**
  - Si `V+ < V–` → salida **baja**

### Comparador con histéresis (Schmitt Trigger)

- Agrega un resistor de retroalimentación para crear dos umbrales:
  - uno para subir y otro para bajar.
  - Evita ruido y señales inestables.

#### Cálculo de umbrales en un Schmitt Trigger no inversor

- `V_thr(resistencia) = V_ref × (R2 / (R1 + R2))`
  - `V_thr`: umbral de cambio.
  - `V_ref`: voltaje de referencia o salida máxima.
  - `R1, R2`: resistencias del divisor.

Se usa para crear entradas digitales estables sin ruido.

### Comparador de ventana

Detecta si una señal está **dentro** o **fuera** de un rango.
