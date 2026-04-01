# Nombre Completo: __________________________


def mostrar_menu():
    print("\n╔══════════════════════════════╗")
    print("║        MENU GIMNASIO         ║")
    print("╠══════════════════════════════╣")
    print("║ 1. Vender plan 2 horas       ║")
    print("║ 2. Vender plan pasadia       ║")
    print("║ 3. Finalizar dia             ║")
    print("╚══════════════════════════════╝")

    opcion = int(input("Seleccione una opcion: "))
    return opcion


def menu_pasadia():
    print("\nOpciones disponibles:")
    print("1. Cardio")
    print("2. Pilates")
    print("3. Cycling")
    print("4. Spinning")
    print("5. Sauna")
    print("6. Masaje")

    opcion = int(input("Seleccione opcion: "))
    return opcion


def procesar_plan_2_horas():
    paquetes = 1
    pesas = 1
    spinning = 1

    return [paquetes, pesas, spinning]


def procesar_pasadia():
    cardio = 0
    pilates = 0
    cycling = 0
    spinning = 0
    sauna = 0
    masaje = 0

    cantidad = int(input("Cuantas actividades desea (max 4): "))

    if cantidad > 4:
        cantidad = 4

    i = 0
    while i < cantidad:
        opcion = menu_pasadia()

        if opcion == 1:
            cardio = cardio + 1
        elif opcion == 2:
            pilates = pilates + 1
        elif opcion == 3:
            cycling = cycling + 1
        elif opcion == 4:
            spinning = spinning + 1
        elif opcion == 5:
            sauna = sauna + 1
        elif opcion == 6:
            masaje = masaje + 1

        i = i + 1

    paquetes = 1

    return [paquetes, cardio, pilates, cycling, spinning, sauna, masaje]


def mostrar_resultados(
    plan2, pasadia, cardio, pilates, cycling, spinning, pesas, sauna, masaje
):

    print("\n===== RESULTADOS DEL DIA =====")

    print("Paquetes 2 horas vendidos:", plan2)
    print("Paquetes pasadia vendidos:", pasadia)

    print("Total sesiones cardio:", cardio)
    print("Total sesiones pilates:", pilates)
    print("Total sesiones cycling:", cycling)
    print("Total sesiones spinning:", spinning)

    print("Total horas pesas:", pesas)

    print("Total sesiones sauna:", sauna)
    print("Total masajes:", masaje)


def main():

    paquetes_2h = 0
    paquetes_pasadia = 0

    cardio = 0
    pilates = 0
    cycling = 0
    spinning = 0
    pesas = 0
    sauna = 0
    masaje = 0

    activo = True

    while activo:

        opcion = mostrar_menu()

        if opcion == 1:

            [p, h_pesas, s_spin] = procesar_plan_2_horas()

            paquetes_2h = paquetes_2h + p
            pesas = pesas + h_pesas
            spinning = spinning + s_spin

        elif opcion == 2:

            [p, c, pi, cy, sp, sa, ma] = procesar_pasadia()

            paquetes_pasadia = paquetes_pasadia + p
            cardio = cardio + c
            pilates = pilates + pi
            cycling = cycling + cy
            spinning = spinning + sp
            sauna = sauna + sa
            masaje = masaje + ma

        elif opcion == 3:
            activo = False

    mostrar_resultados(
        paquetes_2h,
        paquetes_pasadia,
        cardio,
        pilates,
        cycling,
        spinning,
        pesas,
        sauna,
        masaje,
    )


main()
