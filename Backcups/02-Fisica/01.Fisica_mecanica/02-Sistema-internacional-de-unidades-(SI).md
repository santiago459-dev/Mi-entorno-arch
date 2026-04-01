# Sistema Internacional de Unidades (SI)

**Conjunto** de unidades básicas y reglas que permiten medir cualquier magnitud física de manera
coherente, garantizando: Compatibiliad, coparacion y concistencia en los resultados.

## Unidades Fundamentales del SI

| Magnitud              | Símbolo | Unidad SI | Símbolo unidad |
| --------------------- | ------- | --------- | -------------- |
| Longitud              | L       | metro     | m              |
| Masa                  | m       | kilogramo | kg             |
| Tiempo                | t       | segundo   | s              |
| Corriente eléctrica   | I       | ampere    | A              |
| Temperatura           | T       | kelvin    | K              |
| Cantidad de sustancia | n       | mol       | mol            |
| Intensidad luminosa   | Iv      | candela   | cd             |

> Son la base de toda la fisica. Con esto se construye las unidades derivadas.

## Unidades Derivadas del SI

| Magnitud    | Unidad | Expresión en SI |
| ----------- | ------ | --------------- |
| Velocidad   | m/s    | `m·s⁻¹`         |
| Aceleración | m/s²   | `m·s⁻²`         |
| Fuerza      | newton | `kg·m·s⁻²`      |
| Energía     | joule  | `kg·m²·s⁻²`     |
| Potencia    | watt   | `kg·m²·s⁻³`     |
| Presión     | pascal | `kg·m⁻¹·s⁻²`    |

> Se obtienen **combinando** las fundamentale mediante: multiplicacion, division y potencias

## Prefijos del SI (relacionado porque extiende unidades)

| Prefijo | Símbolo | Factor |
| ------- | ------- | ------ |
| kilo    | k       | `10³`  |
| centi   | c       | `10⁻²` |
| mili    | m       | `10⁻³` |
| micro   | µ       | `10⁻⁶` |
| nano    | n       | `10⁻⁹` |

> Permiten expresar valores muy **grandes** o muy **pequeños** sin numeros largos.

## Operaciones comunes

### Conversion de unidades

**Transformar** una unidad en otra equivalente usando un factor de conversión.

- **Definición**: `Valor_nuevo = Valor_original × (Unidad_final / Unidad_inicial)`
- **Ejemplo**:
  - `5km -> m`
  - `5 x 1000 = 5000m`

### Descomposición de unidades (aplica mucho dentro del SI)

**Expresar** una unidad derivada en sus unidades fundamentales.

- **Definición**: `[Unidad] = [Base_1]^a [Base_2]^b ...`
- **Ejemplo**: `[N] = kg x m x s^{-2}`

### Construcción de unidades derivadas

**Combinar** unidades fundamentales según su ecuación física.

- **Definición**: `Unidad_derivada = f(Unidades_base)`
- **Ejemplo**: `v = m / s` -> `[v] = m x s^{-1}`

> **Ecuacion fisica**: Igualdad matemática que describe una ley/relación entre magnitudes y es
> dimensionalmente `[Lado izquierdo] = [Lado derecho]` coherente.
>
> **Ejemplo**:
>
> - categorías fundamentales:
>   - longitud → `L`
>   - tiempo → `T`
>   - masa → `M`
> - Formula dimension:
>   - velocidad = `LT^{-1}`
>   - Fuerza = `MLT^{-2}`
>
> Las **formulas dimencionales** sirven para: Verificar exactitud de una ecuacion, convertir
> magnitudes entre **diferentes** sistemas de unidades y derivar relaciones entre cantidades
> fisicas.
