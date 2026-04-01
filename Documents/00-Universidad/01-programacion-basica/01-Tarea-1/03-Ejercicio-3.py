def inscripcion():
    cupos = 5
    estudiantes_aceptados = 0
    estado = 1

    while estudiantes_aceptados < cupos and estado == 1:
        continuar = input("Desea inscribir un nuevo estudiante (s o n): ")

        if continuar == "s":
            nota = float(input("Nota de los primeros 2 tercios: "))
            ingles = input("Habla ingles (s o n): ")
            pasaporte = input("Tiene pasaporte vigente (s o n): ")

            if nota > 4.0 and ingles == "s" and pasaporte == "s":
                estudiantes_aceptados += 1
                print("Estudiante aceptado")
            else:
                print("El estudiante no cumple con los requisitos")
        else:
            estado = 0

    print("Estudiantes aceptados:", estudiantes_aceptados)
    print("Cupos restantes:", cupos - estudiantes_aceptados)
    print("Inscripcion finalizada")


inscripcion()
