document.addEventListener("DOMContentLoaded", () => {
  const canvas = document.getElementById("canvas");
  const ctx = canvas.getContext("2d");

  const canvas_w = canvas.width;
  const canvas_h = canvas.height;

  const map = [
    [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
    [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
    [1, 0, 1, 0, 1, 1, 1, 0, 1, 1, 0, 1],
    [1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1],
    [1, 0, 1, 1, 1, 0, 1, 1, 0, 1, 0, 1],
    [1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1],
    [1, 1, 1, 0, 1, 1, 1, 1, 0, 1, 0, 1],
    [1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1],
    [1, 0, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1],
    [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
    [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  ];

  const player = {
    size: { w: 15, h: 15 },
    view: { fov: 100, numRays: 300 },
    position: { x: 60, y: 60, angle: 0 },
    movement: { speed: 0.5, rotationSpeed: 20 },
  };

  let keys = { w: false, a: false, s: false, d: false };

  let mapData = [];

  const getMapData = () => {
    for (let i = 0; i <= map.length; i++) {
      for (let ii = 0; ii <= map[i]?.length; ii++) {
        if (map[i][ii] == undefined || map[i][ii] == 0) continue;

        mapData.push({
          square_w: canvas_w / map[i]?.length, // Width
          square_h: canvas_h / map?.length, // Height
          square_x: (canvas_w / map[i]?.length) * ii, // x = calculado con width (ii)
          square_y: (canvas_h / map?.length) * i, // y = calculado con height (i)
        });
      }
    }
  };

  const draw2DMap = () => {
    for (let i = 0; i <= mapData.length; i++) {
      if (mapData[i] == undefined) continue;
      ctx.fillStyle = "grey";

      ctx.fillRect(
        mapData[i].square_x,
        mapData[i].square_y,
        mapData[i].square_w,
        mapData[i].square_h,
      );
    }
  };

  const drawPlayer = () => {
    ctx.fillStyle = "#8FAFD6";

    ctx.fillRect(
      player.position.x,
      player.position.y,
      player.size.w,
      player.size.w,
    );

    ctx.stroke();
  };

  const calculatePlayerCollision = () => {
    const playerLeft = player.position.x;
    const playerRight = player.position.x + player.size.w;
    const playerTop = player.position.y;
    const playerBottom = player.position.y + player.size.h;

    // averiguar sistemas de coliciones
    
    for (let i = 0; i < mapData.length; i++) {
      const wallLeft = mapData[i].square_x;
      const wallRight = mapData[i].square_x + mapData[i].square_w;
      const wallTop = mapData[i].square_y;
      const wallBottom = mapData[i].square_y + mapData[i].square_h;

      if (
        playerRight > wallLeft &&
        playerLeft < wallRight &&
        playerBottom > wallTop &&
        playerTop < wallBottom
      )
        return false;
    }

    return true;
  };

  const clearCanvas = () => ctx.clearRect(0, 0, canvas_w, canvas_h);

  const renderFrame = () => {
    clearCanvas();
    draw2DMap();
    drawPlayer();
  };

  const gameLoop = (e) => {
    if (keys.w == true) {

      console.log(calculatePlayerCollision());
      if(!calculatePlayerCollision())return

      player.position.y -= player.movement.speed;
      renderFrame();
    }

    if (keys.a == true) {
      console.log(calculatePlayerCollision());
      player.position.x -= player.movement.speed;
      renderFrame();
    }

    if (keys.s == true) {
      console.log(calculatePlayerCollision());
      player.position.y += player.movement.speed;
      renderFrame();
    }

    if (keys.d == true) {
      console.log(calculatePlayerCollision());
      player.position.x += player.movement.speed;
      renderFrame();
    }

    requestAnimationFrame(gameLoop);
  };

  document.addEventListener("keydown", (e) => (keys[e.key] = true));
  document.addEventListener("keyup", (e) => (keys[e.key] = false));

  gameLoop();
  getMapData();
  renderFrame();
});
