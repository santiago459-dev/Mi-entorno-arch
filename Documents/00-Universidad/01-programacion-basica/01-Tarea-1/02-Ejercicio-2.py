def ingredientes():
    total_personas = 12
    ingrediente_mas_caro = 0
    valor_total = 0

    estado = 1

    while estado == 1:
        valor_actual = int(input("Ingrese el valor del ingrediente: "))
        valor_total += valor_actual

        if valor_actual > ingrediente_mas_caro:
            ingrediente_mas_caro = valor_actual

        estado = int(input("Desea agregar un ingrediente mas (0: No, 1: Si)? "))

    print("Valor total de los ingredientes:", valor_total)
    print("Precio de cada porcion:", valor_total / total_personas)
    print("Ingrediente mas costoso:", ingrediente_mas_caro)


ingredientes()
