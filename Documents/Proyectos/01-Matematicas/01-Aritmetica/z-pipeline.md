- Funcion de rotacion

  ```js
  function draw() {
    ctx.clearRect(0, 0, canvas.width, canvas.height);

    angle += 0.001;

    const rotated = points.map(([x, y, z]) => {
      const cos = Math.cos(angle);
      const sin = Math.sin(angle);

      const nx = x * cos - z * sin;
      const nz = x * sin + z * cos;

      return [nx, y, nz];
    });

    const projected = rotated.map(project);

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
  ```
