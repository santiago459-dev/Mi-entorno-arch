# Esquemáticos

**Representaciones gráficas de circuitos electrónicos**. Se usan para diseñar, `simular`, `analizar`
y `comunicar` cómo está construido un circuito antes de llevarlo a la práctica.

Estos **NO** buscan representar **la forma fisica real del circuito**, sino las conexiones logicas y
electricas de los componentes electronicos.

## Tipos de esquemáticos

Existen varios tipos, cada uno tiene su propocito y uso.

### 1. Esquemático Electrónico Clasico [!](Mas usado en electronica digital)

Este es el mas utilizando en electronica **analogica** y **digital**, representan los componentes
utilizando simbolos generalizados/normativos. Ademas es facil de leer, permite analizar:
funcionamiento, fallas y diseño eléctrico.

- **Para leerlo solo necesitamos interpretar**:
  - Simbolos
  - Pines (sus nombres en los componentes)
  - Nodos
  - Referencias (R1, C2, U3)

> **Referencias**:
>
> Identificadores alfanuméricos únicos que se asignan a cada componente para identificarlo.
> La **letra** indica el tipo de componente (EJ `R`: resistencia) y el **numero** lo distingue de
> otros componentes del mismo **tipo** (EJ: `R1` !== `R2`).

### 2. Diagramas de Bloques

Se usan para representar la **arquitectura general** de un sistema **sin** entar en detalles electricos.
Es muy usado en: `Sistemas digitales grandes`, `microprocesadores`, `FPGAs` _(Field Programable Gate
Arrays - Puede ser re/programado)_ y `arquitecturas de control` _(Representación detallada de los
componentes y la interconexión de un sistema que regula un proceso)_

- Representa módulos como `bloques` y sus relaciones funcionales.

### 3. Diagramas de Conexioneso

Se usa para mostrar cables reales, colores, longitudes, conexiones fisicas, etc... Es util en:
instalaciones electricas, robotica, prototipado con sensores/actuadores.

- No muestra símbolos electrónicos, sino el camino físico de los cables.

### 4. Layout PCB / Digrama de ruteo

Representa la **version fisica** en una placa `PCB` **del esquematico**, tiene: `pistas`, `pads` _(areas
metalicas expuestas donde se sueldan los componentes electronicos)_, `GNDs`, `ubicacion de los 
componentes` etc...

- No se usa para entender la logica del circuito _(eso va en los diagramas como tal)_, sino para
  la **creacion** fisica de este. _resaltar resaltar que ya debes haber hecho los esquematicos
  y haberlo testeado en el protoboard para saber que funciona teoricamente_.

### 5. Diagramas logicos

Muestra unicamente las compuertas logicas y lo `interno` de los componentes que utilizan estas,
como: flip-flops, multiplexores, contadores, etc...

- Util para entender cómo **funciona digitalmente un módulo** antes de pasar al esquemático real.

## Cómo crear un esquemático

1. **Define entradas y salidas del circuito**:
   - Qué entra (sensores, señales) y qué sale (LEDs, motores, datos).
2. **Selecciona componentes + sus valores**:
   - Resistores, puertas, reguladores, chips, etc.
3. **Coloca los símbolos en el plano**:
   - Organizados por función, de izquierda a derecha (entrada → salida).
4. **Conecta pines relacionados**:
   - Respetando nombres y números reales del datasheet.
5. **Añade etiquetas y referencias**:
   - EJ: R1, C2, U1, etc...
   - Net labels: VCC, GND, CLK, DATA
6. **Revisa reglas eléctricas (ERC)**:
   - Pines sin conectar
   - Cortos accidentales
   - Polaridades incorrectas
7. **Testear**:
   - Testearlo en un protoboard fisico/digital
   - Testearlo haciendo un modelo en un `layout pcb`

> _`Net Labels`: etiquetas que le pones a las conexiones en un esquemático para nombrar una señal_.

## Cómo leer cualquier esquemático

1. **Identifica los símbolos**:
   - Resistores, transistores, puertas lógicas, conectores, integrados.
2. **Sigue el flujo del circuito**:
   - Generalmente de izquierda _(`entrada`)_ a derecha _(`salida`)_.
3. **Detecta nodos importantes**:
   - GND, VCC, señales clave (CLK, SCL, SDA, RESET)
4. **Leer los componentes por referencia**:
   - EJ: `U3A` = compuerta `A` de un `IC U3`
   - EJ: `R4` = resistor 4
5. **Analiza función por bloques**:
   - Dividir el esquemático en:
     - alimentación
     - digital
     - analógico
     - comunicación
6. **Revisa los pines en el datasheet**:
   - Necesario para entender `CIs` y `MCU` _(Micro Controller Unit)_
