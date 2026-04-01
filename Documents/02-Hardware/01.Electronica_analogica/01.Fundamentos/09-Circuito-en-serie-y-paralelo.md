# Circuito en Serie vs Paralelo

Son dos formas básicas de **conectar** componentes. La diferencia principal es **cómo circula la
corriente y cómo se reparte el voltaje**.

## Circuito en Serie

Los componentes están **uno después del otro**, en una sola ruta de corriente. Si un componente se
abre/interrumpe → todo el circuito se apaga, estos circuitos **dividen** el voltaje. Se usa para:

- Para limitar corriente de manera natural.
- Para crear divisores de voltaje.
- Para que la corriente sea la misma en todos los componentes.

### Características clave

- La corriente es **igual** para todos los elementos: `I_total = I1 = I2 = ...`
- El voltaje se **reparte/divide** entre componentes: `V_total = V1 + V2 + ...`
- Resistencia total se **suman/aumenta**: `R_total = R1 + R2 + ...`. **Analogia**:
  - **Serie**: una sola vía, cada semáforo es una resistencia.
    - → Si agregas más semáforos → todo se vuelve más lento → resistencia aumenta.

---

## Circuito en Paralelo

Los componentes se **conectan en ramas separadas**, compartiendo el mismo voltaje. Cada componente
tiene su propio “camino” para la corriente. el voltaje es **igual** en todo momento, se usa para:

- Para que cada componente tenga el mismo voltaje.
- Para alimentar varios dispositivos independientemente.
- Para evitar que si uno falla se apague todo.

### Caracteristicas clave

- El voltaje es **igual** en todas las ramas: `V_total = V1 = V2 = ...`
- La corriente **se divide entre las ramas según su resistencia**: `I_total = I1 + I2 + ...`
- Resistencias total se **dismunye/resta**: `1/R_total = 1/R1 + 1/R2 + ...`. **Analogia**:
  - **Paralelo**: varias vías en paralelo.
    - → Si abres más vías → más autos pueden pasar al mismo tiempo → resistencia baja (capacidad
      mayor).
