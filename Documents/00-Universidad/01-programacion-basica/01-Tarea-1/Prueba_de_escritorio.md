# Prueba de escritorio por si el de la hoja no se entiende

| Línea | Efecto                                | cupos | estudiantes_aceptados | estado | continuar | nota | ingles | pasaporte | Pantalla                                   |
| ----- | ------------------------------------- | ----- | --------------------- | ------ | --------- | ---- | ------ | --------- | ------------------------------------------ |
| 1     | Definición de la función              |       |                       |        |           |      |        |           |                                            |
| 26    | Llamada a `inscripcion()`             |       |                       |        |           |      |        |           |                                            |
| 2     | `cupos = 5`                           | 5     |                       |        |           |      |        |           |                                            |
| 3     | `estudiantes_aceptados = 0`           | 5     | 0                     |        |           |      |        |           |                                            |
| 4     | `estado = 1`                          | 5     | 0                     | 1      |           |      |        |           |                                            |
| 6     | Evaluar `while` → True                | 5     | 0                     | 1      |           |      |        |           |                                            |
| 7     | `continuar = input()`                 | 5     | 0                     | 1      | "s"       |      |        |           | Desea inscribir un nuevo estudiante        |
| 9     | Evaluar `if continuar == "s"` → True  | 5     | 0                     | 1      | "s"       |      |        |           |                                            |
| 10    | `nota = input()`                      | 5     | 0                     | 1      | "s"       | 4.5  |        |           |                                            |
| 11    | `ingles = input()`                    | 5     | 0                     | 1      | "s"       | 4.5  | "s"    |           |                                            |
| 12    | `pasaporte = input()`                 | 5     | 0                     | 1      | "s"       | 4.5  | "s"    | "s"       |                                            |
| 14    | Evaluar condición completa → True     | 5     | 0                     | 1      | "s"       | 4.5  | "s"    | "s"       |                                            |
| 15    | `estudiantes_aceptados += 1`          | 5     | 1                     | 1      | "s"       | 4.5  | "s"    | "s"       |                                            |
| 16    | `print()`                             | 5     | 1                     | 1      | "s"       | 4.5  | "s"    | "s"       | Estudiante aceptado                        |
| 6     | Evaluar `while` → True                | 5     | 1                     | 1      |           |      |        |           |                                            |
| 7     | `continuar = input()`                 | 5     | 1                     | 1      | "s"       |      |        |           | Desea inscribir un nuevo estudiante        |
| 9     | Evaluar `if continuar == "s"` → True  | 5     | 1                     | 1      | "s"       |      |        |           |                                            |
| 10    | `nota = input()`                      | 5     | 1                     | 1      | "s"       | 4.2  |        |           |                                            |
| 11    | `ingles = input()`                    | 5     | 1                     | 1      | "s"       | 4.2  | "n"    |           |                                            |
| 12    | `pasaporte = input()`                 | 5     | 1                     | 1      | "s"       | 4.2  | "n"    | "s"       |                                            |
| 14    | Evaluar condición completa → False    | 5     | 1                     | 1      | "s"       | 4.2  | "n"    | "s"       |                                            |
| 18    | `print()`                             | 5     | 1                     | 1      | "s"       | 4.2  | "n"    | "s"       | El estudiante no cumple con los requisitos |
| 6     | Evaluar `while` → True                | 5     | 1                     | 1      |           |      |        |           |                                            |
| 7     | `continuar = input()`                 | 5     | 1                     | 1      | "n"       |      |        |           | Desea inscribir un nuevo estudiante        |
| 9     | Evaluar `if continuar == "s"` → False | 5     | 1                     | 1      | "n"       |      |        |           |                                            |
| 20    | `estado = 0`                          | 5     | 1                     | 0      | "n"       |      |        |           |                                            |
| 6     | Evaluar `while` → False               | 5     | 1                     | 0      |           |      |        |           |                                            |
| 22    | `print()`                             | 5     | 1                     | 0      |           |      |        |           | Estudiantes aceptados: 1                   |
| 23    | `print()`                             | 5     | 1                     | 0      |           |      |        |           | Cupos restantes: 4                         |
| 24    | `print()`                             | 5     | 1                     | 0      |           |      |        |           | Inscripcion finalizada                     |
