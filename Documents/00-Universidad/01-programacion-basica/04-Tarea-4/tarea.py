# Juan Santiago Andrade Tuiran


def tabla_precios(ordenado):
    print("┌────────┬─────────────────┐")
    print("│  Pos.  │     Precio      │")
    print("├────────┼─────────────────┤")
    for i in range(7):
        print(f"│  {i+1:>4}  │  ${ordenado[i]:>12,.2f}  │")
    print("└────────┴─────────────────┘")


def tabla_estudiantes(nombres, codigos, notas):
    print("┌──────────────────┬──────────┬───────┐")
    print("│ Nombre           │  Codigo  │ Nota  │")
    print("├──────────────────┼──────────┼───────┤")
    for i in range(5):
        print(f"│ {nombres[i]:<16} │ {codigos[i]:<8} │ {notas[i]:<5.1f} │")
    print("└──────────────────┴──────────┴───────┘")


def tabla_materias(materias, creditos):
    print("┌────┬──────────────────────┬──────────┐")
    print("│ #  │ Materia              │ Creditos │")
    print("├────┼──────────────────────┼──────────┤")
    for i in range(10):
        print(f"│ {i:>2} │ {materias[i]:<20} │ {creditos[i]:>8} │")
    print("└────┴──────────────────────┴──────────┘")


def tabla_inscripcion(materias, creditos, ya_inscritas, tomadas, total_cred):
    print("┌────┬──────────────────────┬──────────┐")
    print("│ #  │ Materia              │ Creditos │")
    print("├────┼──────────────────────┼──────────┤")
    for i in range(10):
        marca = "v" if ya_inscritas[i] == 1 else " "
        print(f"│{marca}{i:>2} │ {materias[i]:<20} │ {creditos[i]:>8} │")
    print("└────┴──────────────────────┴──────────┘")
    print(f"  Materias: {tomadas}/7  |  Creditos: {total_cred}/18")


def tabla_resumen(creditos_total, valor):
    print("┌──────────────────────────────────┐")
    print(f"│  Creditos inscritos : {creditos_total:>4}          │")
    print(f"│  Valor matricula    : ${valor:>12,.0f}  │")
    print("└──────────────────────────────────┘")


def tabla_reporte(materias, inscritos, total_matriculas):
    print("┌──────────────────────┬───────────┐")
    print("│ Materia              │ Inscritos │")
    print("├──────────────────────┼───────────┤")
    for i in range(10):
        print(f"│ {materias[i]:<20} │ {inscritos[i]:>9} │")
    print("├──────────────────────┴───────────┤")
    print(f"│  Total matriculas: ${total_matriculas:>14,.0f}  │")
    print("└───────────────────────────────────┘")


def vector_multiplos():
    print("\n--- Punto 1: Multiplos de 3 ---")
    v = [0 for i in range(10)]
    for i in range(10):
        v[i] = 3 * (i + 1)
    print(v)


def ordenar_precios():
    print("\n--- Punto 2: Ordenar precios ---")
    p = [0.0 for i in range(7)]
    for i in range(7):
        p[i] = float(input(f"Precio [{i+1}/7]: "))
    ordenado = sorted(p, reverse=True)
    print("Precios ordenados de mayor a menor:")
    tabla_precios(ordenado)


def estudiantes_aprobados():
    print("\n--- Punto 3: Estudiantes aprobados ---")
    nombres = ["" for i in range(5)]
    codigos = ["" for i in range(5)]
    notas = [0.0 for i in range(5)]
    i = 0
    while i < 5:
        print(f"Estudiante {i+1}/5")
        nombre = input("Nombre: ")
        codigo = input("Codigo: ")
        nota = float(input("Nota: "))
        if nota >= 3.0:
            nombres[i] = nombre
            codigos[i] = codigo
            notas[i] = nota
            i = i + 1
        else:
            print("No aprobo, ingrese otro estudiante.")
    tabla_estudiantes(nombres, codigos, notas)


def registrar_materias():
    print("\n--- Punto 4.1: Registro de materias ---")
    materias = ["" for i in range(10)]
    creditos = [0 for i in range(10)]
    for i in range(10):
        print(f"Materia {i+1}/10")
        materias[i] = input("Nombre: ")
        creditos[i] = int(input("Creditos: "))
    tabla_materias(materias, creditos)
    return materias, creditos


def inscripcion(materias, creditos):
    print("\n--- Punto 4.2: Inscripcion ---")
    inscritos = [0 for i in range(10)]
    precio_credito = 450000
    total_matriculas = 0
    continuar = "s"

    while continuar == "s":
        total_creditos = 0
        materias_tomadas = 0
        ya_inscritas = [0 for i in range(10)]
        salir = 0

        while materias_tomadas < 7 and salir == 0:
            tabla_inscripcion(
                materias, creditos, ya_inscritas, materias_tomadas, total_creditos
            )
            op = int(input("seleccione # materia (-1 para terminar): "))

            if op == -1:
                salir = 1
            elif op < 0 or op > 9:
                print("numero fuera de rango (0-9).")
            elif ya_inscritas[op] == 1:
                print("ya inscribio esa materia.")
            elif total_creditos + creditos[op] > 18:
                print("supera el limite de 18 creditos.")
            else:
                total_creditos = total_creditos + creditos[op]
                materias_tomadas = materias_tomadas + 1
                inscritos[op] = inscritos[op] + 1
                ya_inscritas[op] = 1
                print("materia inscrita. Creditos acumulados:", total_creditos)

        valor = total_creditos * precio_credito
        total_matriculas = total_matriculas + valor
        tabla_resumen(total_creditos, valor)
        continuar = input("Registrar otro estudiante? (s/n): ")

    print("\n--- Punto 4.3: Reporte final ---")
    tabla_reporte(materias, inscritos, total_matriculas)


def main():
    vector_multiplos()
    ordenar_precios()
    estudiantes_aprobados()
    materias, creditos = registrar_materias()
    inscripcion(materias, creditos)


main()
