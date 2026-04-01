# Roadmap de Electrónica Analógica (80/20 Enfoque Práctico)

[Pagina para hacer circuitos](https://app.cirkitdesigner.com/project)

Enfoque: **Aprender solo lo esencial** para entender **cómo funcionan los componentes más comunes**  
y poder aplicarlos luego en **electrónica digital y proyectos reales**.  
Filosofía: _Aprende lo básico → Aplica → Profundiza solo si lo necesitas para avanzar._

---

# Fundamentos

1. [x] ~Que es la electronica analogica~
2. [x] Qué es la electricidad (flujo de electrones)
   - [x] Carga, corriente, voltaje y resistencia
   - [x] Diferencia entre corriente continua (DC) y alterna (AC)
3. [x] ~Ley de Ohm: relación entre voltaje, corriente y resistencia~
4. [x] ~Leyes de kirchhoff~
5. [x] ~Potencia eléctrica (P = V × I)~
6. [x] ~Polaridad y cómo afecta los circuitos~
7. [x] ~Tipo de componentes hay (pasivo, activos, etc...)~
8. [x] ~Conductores, semiconductores y aislantes~
9. [x] ~Circuito en paralelo y en serie~
10. [x] ~Circuitos lineales y no lineales + sus principios~
11. [x] ~Fenomenos en circuitos (Como: Saturacion, corte, distorcion, etc...)~
12. [x] ~Herramientas para resolver problemas (como: Superposicion, thevenin, norton, impedancias, fasores, ...)~
13. [x] ~Investigar los diferentes esquematicos y aprender a leerlos~

- [x] **Proyecto:** "Simulador básico de circuito en protoboard (o en Tinkercad)"
  - Encender un LED con una resistencia y fuente de voltaje.
  - Medir cómo cambian el brillo o corriente al variar la resistencia.
  - Si no entiendes el comportamiento, **profundiza en la Ley de Ohm o en el flujo de corriente**.

---

# Componentes comunes

## Componentes pasivos

1. [x] ~Resistencias~
2. [x] ~Capacitores~
3. [x] ~Inductores~
4. [x] ~Cristales osciladores~

## Componentes activos

1. [x] Amplificadores operacionales (uso fundamental)
2. [x] Comparadores
3. [x] Reguladores de voltaje (lineales y conmutados)
4. [x] Transistores

---

# Extra

## Circuitos Comunes de la Electrónica Analógica

1. [x] Divisores: Voltaje y corriente
2. [x] Filtros: AC/DC
3. [x] Conversores: AC -> DC y DC -> AC

## Instrumentación y Medición Básica

1. [x] Herramientas: Multimetro

---

# Proyecto Final

- [ ] **Proyecto**: Sistema analógico de control de velocidad para motor DC mediante transistor
  - [ ] Controlar la velocidad de un motor DC usando un potenciómetro
  - [ ] Amplificación de señal para entregar corriente adecuada al transistor de potencia
  - [ ] Protección contra picos inductivos mediante diodo flyback
  - [ ] Indicador LED que muestra proporcionalmente la velocidad (brillo según nivel de control)
  - [ ] Regulación lineal de `9–12V` a `5V` para alimentar la etapa de control
  - [ ] Limitación de corriente para evitar daño al motor en arranque
