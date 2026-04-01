document.addEventListener("DOMContentLoaded", () => {
  const canvas = document.querySelector(".canvas");
  const ctx = canvas.getContext("2d");

  canvas.width = window.innerWidth;
  canvas.height = window.innerHeight;

  const originalNodes = [
    // Nodo superior
    [0, -1, 0],
    // Nodos base
    [-1, 1, 1],
    [1, 1, 1],
    [-1, 1, -1],
    [1, 1, -1],
  ];

  const edges = [
    // verticales
    [0, 1],
    [0, 2],
    [0, 3],
    [0, 4],
    // horizontales
    [1, 2],
    [2, 4],
    [4, 3],
    [3, 1],
  ];

  let points = [
    // Nodo superior
    [0, -1, 0],
    // Nodos base
    [-1, 1, 1],
    [1, 1, 1],
    [-1, 1, -1],
    [1, 1, -1],
  ];

  let distance = 5;
  let angularVelocity = 0.1;

  const addHoldingSign = (n, adding) => {
    const isNegative = n < 0;
    const result = Math.abs(n) + adding;

    return isNegative ? -result : result;
  };

  const project = ([x, y, z]) => {
    const factor = distance / (z + distance);

    return [
      x * factor * 100 + canvas.width / 2,
      y * factor * 100 + canvas.height / 2,
    ];
  };

  const move_x = (direction) => {
    points.forEach((i) => {
      if (direction == "R") {
        i[0] += 0.1;
      } else if (direction == "L") {
        i[0] -= 0.1;
      }
    });
    draw();
  };

  const move_y = (direction) => {
    points.forEach((i) => {
      if (direction == "U") {
        i[1] -= 0.1;
      } else if (direction == "D") {
        i[1] += 0.1;
      }
    });
    draw();
  };

  const scale_x = () => {
    points.map((node, i) => {
      if (i == 0) return;
      node[0] = addHoldingSign(node[0], 0.1);
    });
    draw();
  };

  const scale_y = () => {
    points.map((node, i) => {
      if (i == 0) return;
      node[1] = addHoldingSign(node[1], 0.1);
    });
    draw();
  };

  const scale_z = () => {
    points.map((node, i) => {
      node[2] = addHoldingSign(node[2], 0.1);
    });
    draw();
  };

  const rotate_x = () => {
    // pasa por cada nodo de la piramide
    points.map(([x, _, z], i) => {
      // Devuelve entre -1 a 1 en radianes de un circulo unario
      
      // 0.1 = Aungulo en radianes y devuelve las coors (y) del punto de la circunferencia del ciruclo unario
      const cos = Math.cos(0.1); 
      // 0.1 = Aungulo en radianes y devuelve las coors (x) del punto de la circunferencia del ciruclo unario
      const sin = Math.sin(0.1);
      console.log(cos, sin)

      const nx = x * cos - z * sin;
      const nz = x * sin + z * cos;

      points[i][0] = nx
      points[i][2] = nz 
    });
    draw();
  };

  const reset = () => {
    points = originalNodes.map((node) => [...node]);
    draw();
  };

  const draw = () => {
    ctx.clearRect(0, 0, canvas.width, canvas.height);

    const projected = points.map(project);

    ctx.strokeStyle = "red";
    ctx.lineWidth = 1;

    edges.forEach(([a, b]) => {
      const [x1, y1] = projected[a];
      const [x2, y2] = projected[b];

      ctx.beginPath();
      ctx.moveTo(x1, y1);
      ctx.lineTo(x2, y2);
      ctx.stroke();
    });
  };

  document.addEventListener("keydown", (e) => {
    if (e.key == "ArrowRight") move_x("R");
    else if (e.key == "ArrowLeft") move_x("L");
    else if (e.key == "ArrowUp") move_y("U");
    else if (e.key == "ArrowDown") move_y("D");

    if (e.key == "x") scale_x();
    else if (e.key == "y") scale_y();
    else if (e.key == "z") scale_z();

    if (e.key == "w") rotate_x();

    if (e.key == "r") reset();
  });

  draw();
});
