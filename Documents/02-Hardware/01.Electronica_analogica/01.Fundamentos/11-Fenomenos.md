# Feonomos

Efectos y comportamientos de las cargas eléctricas, tanto en reposo (electrostática) como en
movimiento (corriente eléctrica).

## Saturación

Ocurre cuando un **dispositivo activo** alcanza su límite físico de salida y ya no puede aumentar su
voltaje o corriente aunque la señal de entrada siga creciendo.

> _En este punto, la respuesta deja de ser proporcional a la entrada, rompiendo la linealidad del
> circuito y generando distorsión_.

## Corte (Cut-off)

Condición en la cual un dispositivo (típicamente un transistor BJT o MOSFET) **no** conduce corriente
porque su entrada no alcanza el umbral necesario.

## Distorsión

Cualquier cambio **no deseado** en la forma original de la señal causado por la no-linealidad de un
circuito.

- Puede ser armónica, intermodulación o de amplitud/fase.
- En audio, es especialmente crítica porque degrada la calidad.
- Aparece en cualquier etapa no perfectamente lineal.

## Generación de armónicos

Sucede cuando una señal pasa por un elemento no lineal que altera su forma y produce componentes
`senoidales` en frecuencias múltiplos de la fundamental. Estos armónicos no existían en la señal
original y son una firma directa de **no-linealidad**.

- Si el sistema fuera perfectamente lineal, no existirían armónicos nuevos.
- Armónicos pares e impares indican diferentes tipos de no-linealidad.
- Se utiliza también de forma intencional (sintetizadores, audio, PWM).

## Conmutación (Switching)

Dispositivo electrónico cambia entre estados de conducción y no-conducción (ON/OFF).

- Genera EMI (interferencia electromagnética).
- Produce calor por pérdidas de conmutación.
- El tiempo de subida y bajada afecta la velocidad y calidad de señal.
- Fundamental en lógica digital, PWM y electrónica de potencia.
