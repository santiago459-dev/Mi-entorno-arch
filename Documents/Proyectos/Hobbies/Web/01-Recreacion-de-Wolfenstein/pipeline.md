# Objetivo

Crear el sistema de renderizado de un juego estilo `Doom` simulando el falso `3D`
mediante la tecnica de `Raycasting` dentro de un mes: `24/12/2025` - `24/01/2026`.

# Orden generalizado

1. Dibujado de un pared en pantalla _(con angulo)_
2. Implementar logica de raycasting
3. Dibujar la pared con raycasting
4. Implementar un movimiento de camara basico
5. Creacion del mapa
6. Extender la logica de movimiento de camara

# To-Do

0. [x] Averiguar sobre el raycast y iniciarlizar los archivos
1. [x] Creacion del mapa _Array bidimencional_
2. [x] Buscar como podria empezar el proyecto (que funcionalidad clave)
3. [x] Buscar que: **variables, constantes, ejes** utiliza el raycasting
4. [x] Repasar el proyecto de matematica del cubo
5. [x] Crear un array bidimencional para el mapa
6. [x] Hacer la funcion para el MainLoop
7. [x] Dibujar el mapa en 2d + crear el objeto del jugador
8. [x] Dibujar el jugador
9. [x] Logica de borrar solo el jugador
10. [x] Logica de movimiento de jugador
11. [x] Mejorar la logica respecto al registro de teclas (cancelar si se pulsa la tecla contraria)
12. [-] Logica de colicion de jugador
13. [ ] Logica de raycasting (DrawRay _Logica de lanzamiento_ y GetRay _Info de choque_) y dibujarlos
        en el entorno 2d
14. [ ] Obtener los datos de cada rayo (y su ditancia de colicion y eso)

# Diario

- En cuanto a la **colicion** obtuve la informacion con la cual la hare, ademas optimice el
  renderizado del map haciendo que calcule una unica vez la posicion de cada cuadrado y luego
  las almacene en un array que se utilizara para renderizar el mapa

- Podriamos devolver un objeto con cual eje coliciono (x,-x,y,-y)

# Notas

## Funcionamiento de raycast

- **Mapa**:
  - Array bidimencional (donde cada numero representa algo distinto)
- **Jugador**: Independiente del array y con propiedades como:
  - Posicion
  - Direccion (angulo)
  - Vista (Fov = Angulo total de vision)
  - Movimiento (velocidad y velocidad de rotacion)
- **Raycasting**: Lanza multiples rayos (aprox 400 x frame) del jugador con una formula matematica
  - DrawRay: Lanza y (opcional) lo renderiza graficamente.
  - GetRay: Obtiene la informacion de la colicion de cada raycast (Distancia)
- **Renderizado**:
  - Una vez que ya tenemos la informacion de la distancia de choque de cada rayo, los obtenemos y dibujamos una
    columna de 1px de ancho (opcional)
- **Texturizado**:
  - Partimos en columnas y con un calculo de proporcion podemos saber donde y con que size dibujarlo
- **Enemigos**:
  - Tenemos una variable `z-buffer` que indica el orden de dibujado de las columnas (osea la info de los rayos),
    esto para poder renderizar

## Herramientas que componen el Raycasting

1. **Geometria 2D**:
   - Plano cartesiano _(Supongo que todo estara representado en esto, 1,-1,...)_
   - Distancia euclidiana
2. **Trigonometria**:
   - Seno y coseno
   - Angulos
   - Indentidades trigonometricas
3. **Proyeccion**:
   - Formula que estoy utilizan
   - Formula para quitar el efecto "ojo"
4. **Algebra Elemental**:
   - Escalado
   - Normalizacion
   - Offset de pantalla
   - Convesion de mundo -> pantalla

## Funcion de dibujar figura para que no se me olvide

```js
const draw = () => {
  ctx.clearRect(0, 0, canvas.width, canvas.height);

  const nodesProjected = pyramidNodes.map(project); // Devuelve un array bidimencional donde cada subarray es la posicion x,y de cada nodo

  ctx.strokeStyle = "#0ff";
  ctx.fillStyle = "#0ff";
  ctx.lineWidth = 2;

  nodesProjected.map((node, i) => {
    ctx.beginPath();
    ctx.rect(node[0] - 2.5, node[1] - 2.5, 5, 5);
    ctx.fill();
  });

  pyramidEdges.forEach(([a, b]) => {
    const [x1, y1] = nodesProjected[a];
    const [x2, y2] = nodesProjected[b];

    ctx.beginPath();
    ctx.moveTo(x1, y1);
    ctx.lineTo(x2, y2);
    ctx.stroke();
  });
};
```

## Cosa que no tiene nada que ver con el juego directamente

> - Aprender sobre la marcha puede ser bueno para ir extendiendo “puntos” en áreas que aún no
>   he tocado, de modo que cuando las estudie de forma formal ya tenga una idea estructurada y
>   algo de práctica, además de saber en qué contextos pueden aplicarse.
>
> Ademas:
>
> - No me debo sentir frustado al aplicar alguna tenica ya hecha pensando en "entonces
>   no desarrollare logica propia y no podre resolver/crear cosas nuevas y mas si no lo
>   entiendo" dado que al aprender una tecnica ya hecha, primero debo investigar y como
>   esta hecha, aqui puedo ver una manera de pensar distinta, y ademas se basa en:
>   **Entender** el como lo hicieron y al aprender la tecnica me dara mas **herramientas**
>   a futuro que podre reutilizar y modifcar. Lo cual no afecta negativamente la capacidad
>   de idear soluciones ante un problema nuevo, ya que este se basa en **Entender -> Hacer
>   -> probar -> ajustar** hasta un punto de aplicar la solucion. De hecho, entender esas
>   tecnicas me ayudaran como herramienta para soluccionar problemas.
>
>   _Absorber patrones es la forma en el que descubrimos y aprendemos a aplicar la lógica. Como:_

> - Matematicas (Teoremas)
> - Electronicas (Topologias)
> - programación (algoritmos),
> - arquitectura de software (patrones).
