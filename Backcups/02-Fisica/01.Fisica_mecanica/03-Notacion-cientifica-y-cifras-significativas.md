# Notación científica y Cifras Significativas

Forma estándar de escribir números muy grandes o muy pequeños usando potencias de 10.

## Notacion cientifica

Escribir un número en notación científica significa expresarlo como:

- `N = a x 10^b` :
  - `a` es un número entre `1` y `10`
  - `b` es un entero (positivo o negativo)

## Cifras significativas

Indican cuántos dígitos de un número representan información real y no “ruido” o redondeo. En
física, **casi todos los valores provienen de mediciones**, y estas nunca son infinitamente precisas.

**Ejemplo**:

| Número      | Cifras significativas | Razón                                      |
| ----------- | --------------------- | ------------------------------------------ |
| 2500        | 2                     | ceros finales sin punto decimal no cuentan |
| 2500.       | 4                     | punto decimal → ceros significativos       |
| 0.0042      | 2                     | ceros iniciales no cuentan                 |
| 30.05       | 4                     | cero interno es significativo              |
| 1.230 × 10³ | 4                     | todos los dígitos de 1.230 cuentan         |
