# Resumen del prefacio de nand2Tetris

Ha medida que la informatica fue avanzando, los sistemas computacionales se volvieron cada
vez más complejos. Los ingenieros comenzaron a especializarse en áreas específicas, lo que
llevó a una **desconexión entre los diferentes niveles de abstracción** en el diseño de
computadoras.

Este libro busca cerrar esa brecha **al proporcionar una comprensión integral de cómo funcionan
las computadoras desde el hardware hasta el software**.

## Alance

Este libro expone una serie de conocomientos y habilidades necesarias para diseñar y construir
una computadora completa, en especifico se ilustra en forma practica los siguientes temas:

- **Hardware**: Compuertas logicas, aritmetica booleana, multiplexores, flip-flops, resgistros,
  memoria RAM, contadores, `HDL`, simulacion y pruebas de chips.

- **Arquitectura**: Diseño y implemetacion de `ALU` y `CPU`, codigo maquina, lenguage ensamblador,
  modos de direccionamiento, `I/O` mapeada en memoria.

- **Sistemas operativos**: Gestion de memoria, librerias matemtaicas, controladores basicos `I/O`,
  gestion de pantalla, `I/O` de archivos, soporte para lengauges de alto nivel.

- **Lenguages de programacion**: diseño y `Poo`, tipos de datos abstractos, reglas de alcance,
  sintaxis y semantica, referencias.

- **Compiladores**: analisis lexico, parsing descendente, tablas de simbolos, maquina virtual
  basada en pila, generacion de codigo, implementacion de arreglox y objetos.

- **Estructuras de datos y algoritmos**: Pilas, tablas hash, listas, recursion, algoritmos
  aritmeticos y geometricos, consideraciones de tiempo de ejecucion.

- **Ingeneria de software**: Diseño modular, paradigma `interfaz/implementación`, diseño y
  documentación de APIs, planificación proactiva de pruebas, programación a gran escala,
  aseguramiento de calidad.

**Todos los temas se presentan con un proposito claro**: construir una computadora moderna
funcional desde cero.

## Cursos

Dirigido a estudiantes de informaticas y toras diciplinas de ingenieria en universidades.
Tipicamente con los siguientes conocimientos:

- **CS-2**: Inmediatamente despues de aprender a programar
- **CS-199**: Como curso de cierre de la carrera

El primero puede servir como una introduccion a la infomratica orientadas a sistemas, y el
segundo como un curso integrado, pactico y basado en proyectos.

## Estructura

- **Introduccion**: Presenta el enfoque del libro y adelanta los temas que se cubriran.
- **Cap 1-5**: Se enfocan en la construccion de la plataforma de hardware.
- **Cap 6-12**: Se centran en la implementacion de una jerarquia tipica de software multinivel,
  termina con la creacion de un lenguaje de programacion `Poo` y un `OS` sencillo.

El libro se basa en el pradigma **abstraccion-implemnetacion**, Cada capitulo se divide en:

1. **Antecedentes**: Descibe conceptos relevantes y un sistema generico de hardware o software.
2. **Especificaciones**: Define con claridad la abstraccion del sistema: q Servicios proporcionara.
3. **Implementacion**: Discute como puede construirse dichas abstraccion.
4. **Perspectiva**: Resalta temas importantes que se dejan fuera del capitulo.
5. **Proyecto**: Proyecto implementado lo aprendido.

## Proyectos

Todo los proyectos del libro se pueden implementar fuera de las herramientas proporcionadas.

## Datos/Consejos sobre los proyectos

- El libro no se centra en la optimizacion, esto se deja para un curso mas especializado.
- El libro proporciona un conjunto de herramientas/archivos de software gratuitas.
- Cada proyecto equivale a una carga de trabajo semanal equivalente a un curso universitario.
- Cada proyecto son autocontenidos y puede realizarse (o salatearse) en cualquier orden.
  > _se recomienda seguir el orden del libro_

## IDE web

[Pagina web de nand2tetris](https://nand2tetris.github.io/web-ide/chip/)
