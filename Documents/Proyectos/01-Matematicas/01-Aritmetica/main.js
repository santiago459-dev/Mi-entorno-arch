document.addEventListener("DOMContentLoaded", () => {
  const canvas = document.querySelector(".canvas");
  const ctx = canvas.getContext("2d");

  canvas.width = window.innerWidth;
  canvas.height = window.innerHeight;

  const points = [
    //Z,Y,Z; cubo 8 nodos
    [-1, -1, -1],
    [1, -1, -1],
    [1, 1, -1],
    [-1, 1, -1],
    [-1, -1, 1],
    [1, -1, 1],
    [1, 1, 1],
    [-1, 1, 1],
  ];

  const edges = [
    // Aristas del cubo (pares de índices); Cubo = 12 aristas
    [0, 1],
    [1, 2],
    [2, 3],
    [3, 0],
    //
    [4, 5],
    [5, 6],
    [6, 7],
    [7, 4],
    //
    [0, 4],
    [1, 5],
    [2, 6],
    [3, 7],
  ];

  //  let angle = 0;

  function project([x, y, z]) {
    const distance = 5;
    const factor = distance / (z + distance); // Factor = Numero que multiplica otro

    // EJ: 5 / (1 + 5) -> 5 / 6 = 0.86... <- Para el nodo [1, 1, 1]
    // - Osea pasamos el indice z de cada nodo

    // Tiene sentido por que no hay una eje x de por si en canvas 2D
    return [
      // EJ: 1 * 0.86 = 164
      // - Osea el eje X de [1,1,1] =  164
      x * factor * 200 + canvas.width / 2, //  <- este ultimo es para centrar el cubo
      y * factor * 200 + canvas.height / 2, // y* factor == "factor" es el numero que multiplica y
    ];
  }

  function draw() {
    ctx.clearRect(0, 0, canvas.width, canvas.height);

    // Mapea los nodos y el pasa [x,y,z] de forma automatica == (_,i)=> project([...i])
    const projected = points.map(project); // Devuelve un array bidimencional donde cada subarray es la posicion x,y de cada nodo

    ctx.strokeStyle = "#0ff";
    ctx.lineWidth = 2;

    edges.forEach(([a, b]) => {
      const [x1, y1] = projected[a];
      const [x2, y2] = projected[b];

      ctx.beginPath();
      ctx.moveTo(x1, y1);
      ctx.lineTo(x2, y2);
      ctx.stroke();
    });

    // requestAnimationFrame(draw);
  }

  draw();
});
