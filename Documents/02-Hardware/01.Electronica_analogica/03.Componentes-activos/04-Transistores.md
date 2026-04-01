# Transistores

Componentes fundamentales usados para/como: **Interruptores**, **amplificar**, **conmutar**, **regular** y
**controlar señales**. Son la base de la electronica moderna: Desde `fuentes`, `sensores`, `audio`
hasta `CIs`, `CPUs`, ...

- Fabricados con **semiconductores** que controlan el flujo de electrones. (`N` y `P`)

> **En esencia**: un transistor permite controlar una señal grande usando una pequeña.

## Magnitudes / unidades importantes

- **Ganancia** (`β` para `BJT` / `gm` para `MOSFET`):
  - Cuánto “multiplica” o controla la entrada.

- **Vth (MOSFET)**:
  - Voltaje mínimo para encender el canal.

- **Ic, Id (corrientes manejadas)**
  - A **mayor potencia** → **transistores más grandes**.

- **Vce(sat), Rds(on)**
  - Parámetros clave para entender pérdidas de potencia.

- **Potencia máxima (W)**
  - Indica qué tanto calor puede disipar antes de dañarse.

## Tipos de transistores

1. **MOSFET**
   - Transistor controlado por `voltaje`. La `gate(G)` crea un **campo eléctrico** que abre o
     cierra un canal entre **drain → source**.
1. **BJT (Bipolar Junction Transistor)**:
   - Transistor controlado por `corriente` que pasa mediante la base. Util para aplificar Señales
     pequeñas, etapas donde importa la **linealidad**.
1. **NPN (Subtipo de BJT)**:
   - Tipo de BJT con estructura `N-P-N` Los portadores mayoritarios son electrones que **fluyen del
     emisor al colector**
1. **PNP**
   - Complemento del `NPN`. Los portadores son huecos. Sentido inverso al del `NPN`

## Partes del componente

### BJT/NPN/PNP _`(gran mayoria)`_

- **Colector (C)**: entrada de corriente grande.
- **Base (B)**: control de la corriente.
- **Emisor (E)**: salida a tierra o a la carga.

### MOSFET

- **Gate (G)**: controla el canal por voltaje (no por corriente).
- **Drain (D)**: entrada de corriente.
- **Source (S)**: salida a tierra o a la carga.
- **Body/Substrate**: parte interna unida al source normalmente.

---

> _Las espesificaciones del transistor se encuentra en su hoja de datos_.
