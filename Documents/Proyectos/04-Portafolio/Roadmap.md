# Proyectos

## 1. Portafolio Web:

- **Stack**: `Astro`, `tailwind`
- **Repo**: `https://github.com/juan-santiago-459/Portafolio`
- **Estilo**: `Minimalista/Editorial`

### Planeacion

- **Objetivo**: Tener una base para poder ir subiendo mis proyectos gradualmente
- **Paginas**: Inicio, sobre mi, proyectos, contactame
- **Funcionalidades**:
  - Formulario de contacto
  - Poder iniciar como admin para subir mis proyectos
- **Plan de trabajo**:
  1. [x] Buscar ideas para el estilo
  2. [x] Hacer los diseños
  3. [x] Comenzar a programar la pagian
  4. [ ] Despliegue

### Analisis

- **Comportamiento**:
  - **Paginas**
    - Inicio: Introduccion de lo que hago y quien soy resumidamente
    - Proyectos: Mis proyectos en una lista de cartas (Con su estack, github y el porque)
    - Sobre mi: Quien soy mas en detalle (como un lineTime) y mis estudios y eso
    - Contactame: Formulario de contacto
  - **Funcionalidades**:
    - Formulario: Utilizar un servicio |o| Hacer un mini servidor (aunque creo q es muy rebundante)
    - Admin: Utilizar routas protegidas + autenticacion oculta (sea en otra pagina o otras opciones _`Buscar`_)
- **Minimo necesario**
  - Las 4 paginas
  - Formulario de contacto

### Diseño

1. [Inspiracion 1 - IA](https://v0.app/chat/freelancer-portfolio-template-cwuH1Specct)
2. [Inspiracion 2 - Pinterest](https://co.pinterest.com/pin/13088655163264696/)
3. [Inspiracion 3 - Pinterest](https://co.pinterest.com/pin/14073817581022284/)

- [Fuentes](https://fontsource.org/)
  - [playfair-display](https://fontsource.org/fonts/playfair-display/install)
    - Titulos principales
  - [Inter](https://fontsource.org/fonts/inter/install) _(Jugar con las propiedades para cada una)_
    - Titulos de parrafos
    - Parrafos
    - Botones
    - Citas
- [Paleta](https://colorhunt.co/)
- [Iconos](https://icones.js.org/)
- [Iconos](https://icon-sets.iconify.design/)

#### iconos _(columna - fila)_

[Material icon](https://icon-sets.iconify.design/material-symbols-light/)

- phone
- email
- Mouse

[Dev icons minimalistas](https://icon-sets.iconify.design/simple-icons/)

- html
- css
- JS
- React
- Node js
- Bash
- Esp

### Implementacion - To-Do

1. [x] Subir el proyecto al repositorio
2. [x] Comenzar a buscar los assets (fonts, imagenes, etc...)
3. [x] Configurar el entorno de astro + Descargar tailwind
4. [x] Hacer un repaso de astro (buenas y malas practicas + sintaxis)
5. [x] Eliminar los archivos de page
6. [x] Pasar el layout al index directamente
7. [x] Pasar el header a un componente aparte
8. [x] Hacer clases para: Bordes, fondos y textos
9. [x] Terminar el hero section
10. [x] Inicar el header del body
11. [x] Subir al github el avance
12. [x] Pasar el header a un componente aparte
13. [x] borrar las carpetas que creen innecesarias
14. [x] Subir al github el avance
15. [x] Crear los componentes de la seccion sobre mio
16. [x] Terminar la seccion sobre mi + info mia
17. [x] Hacer la estructura de la seccion de proyectos
18. [x] Hacer la seccion/boton para cargar mas proyectos
19. [x] Crear componente de carta para los proyectos
20. [x] Hacer push a `GitHub`
21. [x] Continuar con la seccion de `Contacto`
22. [x] Finalizar con la seccion de `footer`
23. [x] Subir el avance del proyecto a github
24. [x] Mejorar, identar, modularizar y formatear el archivo `index.astro`
25. [x] Cambiar el color de algunos componentes (stack-item)
26. [x] buscar y agregar archivos de iconos
27. [-] Crear archivos de informacion real propia (`jsons`, `const`, ...)
28. [ ] Adapatar los componentes para que renderizen los datos
29. [ ] Comenzar con las **animaciones** y **efectos** de los componentes
30. [ ] Retocar detalles de la pagina (fuentes, hovers, size y eso)
31. [ ] Desarrollar la logica de la carga dinamica de proyectos
32. [ ] Desarrollar la logica para subir y bajaar con los botones del head
        y footer

- [ ] **Objetivo Diario**: Buscar todos los iconos y agregarlos

## 2. ... Web: Sala de chat (tipo whastapp)

## 3. ... Web + Electronica: Estacion meteorologica

## 4. ... Web: Sistema de reserva

---

# Ciclo de vida de un proyecto de software

## 1. Planeación

Definir qué se va a construir, por qué, para quién y con qué recursos (tiempo, dinero, equipo).

- **Proyectos grandes**:
  - In
  - Definir alcance completo
  - Roadmap por fases
  - Plan de recursos y riesgos

- **Proyectos medianos**:
  - Alcance claro
  - Lista de funcionalidades
  - Cronograma general
  - Asignación de tareas clave

- **Proyectos pequeños / personales**:
  - Objetivo principal
  - Lista corta de features
  - Mini-plan de trabajo

## 2. Análisis

Convertir la idea en requisitos claros y definir exactamente cómo debe funcionar el sistema.

- **Proyectos grandes**:
  - Requisitos funcionales y no funcionales
  - Casos de uso detallados
  - Validación con stakeholders

- **Proyectos medianos**:
  - Requisitos principales
  - Historias de usuario simples
  - Flujo general del sistema

- **Proyectos pequeños / personales**:
  - Anotar qué debe hacer
  - Definir lo mínimo necesario

## 3. Diseño

Planificar la experiencia visual (UI/UX) y estructura interna (arquitectura).

- **Proyectos grandes**:
  - Bocetos
  - Wireframes (baja → media)
  - Mockups de alta fidelidad
  - Prototipo interactivo
  - Arquitectura del sistema

- **Proyectos medianos**:
  - Wireframes básicos
  - Mockups simples
  - Arquitectura modular

- **Proyectos pequeños / personales**:
  - Bocetos rápidos
  - Wireframe sencillo
  - Diseño práctico

## 4. Implementación

Construir las funcionalidades escribiendo el código y ensamblando el sistema.

- **Proyectos grandes**:
  - Desarrollo por equipos y módulos
  - Revisiones de código
  - CI/CD
  - Gestión de ramas compleja

- **Proyectos medianos**:
  - Desarrollo por bloques
  - Revisión ligera
  - Flujo de ramas organizado

- **Proyectos pequeños / personales**:
  - Codear feature por feature
  - Refactorizar al final

## 5. Testing e Integración

Probar el sistema, detectar errores y asegurar que todas las partes funcionen juntas correctamente.

- **Proyectos grandes**:
  - Pruebas unitarias
  - Pruebas de integración
  - Pruebas end-to-end
  - Integración continua

- **Proyectos medianos**:
  - Unit tests básicos
  - Testing manual por módulos
  - Integración periódica

- **Proyectos pequeños / personales**:
  - Pruebas manuales
  - Corrección de bugs sobre la marcha

## 6. Mantenimiento

Corregir errores, actualizar dependencias y mejorar el sistema a largo plazo.

- **Proyectos grandes**:
  - Equipo dedicado
  - Monitoreo constante
  - Actualizaciones de seguridad

- **Proyectos medianos**:
  - Correcciones periódicas
  - Actualización de dependencias
  - Mejoras moderadas

- **Proyectos pequeños / personales**:
  - Arreglar cuando falla
  - Actualizar cuando es necesario
