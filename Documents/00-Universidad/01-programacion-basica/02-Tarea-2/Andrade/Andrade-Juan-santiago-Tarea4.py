# Juan Santiago Andrade Tuiran


def calcular_formacion():
    print("Seleccione su formación:")
    print("1. Bachiller")
    print("2. Profesional en ingeniería de sistemas")
    print("3. Especialista en desarrollo de software")

    opcion = int(input("Ingrese opción (1-3): "))
    puntos = 0

    if opcion == 1:
        puntos = 10
    elif opcion == 2:
        puntos = 30
    elif opcion == 3:
        puntos = 50
    else:
        print("Opción inválida")

    return puntos


def calcular_experiencia():
    meses = int(input("Ingrese meses de experiencia laboral: "))
    puntos = meses

    desarrollo = input("¿Tiene experiencia en desarrollo de software? (si/no): ")

    if desarrollo == "si":
        puntos = puntos + 10

    return puntos


def calcular_otros():
    lenguajes = int(input("¿Cuántos lenguajes de programación maneja?: "))
    puntos = lenguajes * 5
    return puntos


def clasificar_cargo(puntaje_total):
    cargo = ""
    correo = ""

    if puntaje_total >= 80:
        cargo = "Desarrollador"
        correo = "desarrollador@empresa.com"
    elif puntaje_total >= 45:
        cargo = "Analista de pruebas"
        correo = "analista@empresa.com"
    elif puntaje_total >= 30:
        cargo = "Preparador de datos"
        correo = "preparador@empresa.com"
    else:
        cargo = "No cumple requisitos"

    return cargo, correo


def imprimir_resultado(puntaje_total, cargo, correo):
    print("\n--- RESULTADO ---")
    print("Puntaje total:", puntaje_total)

    if cargo != "No cumple requisitos":
        print("Puede postularse a:", cargo)
        print("Enviar hoja de vida a:", correo)
    else:
        print("No alcanza el puntaje mínimo para ningún cargo.")


def main():
    continuar = "si"

    while continuar == "si":
        print("\n--- CÁLCULO DE PUNTAJE ---")

        formacion = calcular_formacion()
        experiencia = calcular_experiencia()
        otros = calcular_otros()

        total = formacion + experiencia + otros

        cargo, correo = clasificar_cargo(total)

        imprimir_resultado(total, cargo, correo)

        continuar = input("¿Desea evaluar otro aspirante? (si/no): ")


main()
