document.addEventListener("DOMContentLoaded", () => {
  const nextTick = document.querySelector(".next-btn");
  const prevTick = document.querySelector(".prev-btn");

  const canvas = document.getElementById("canvas");
  const ctx = canvas.getContext("2d");

  const canvas_w = canvas.width;
  const canvas_h = canvas.height;

  const map = [
    // Muro: 1; carro: 3; Semaforos: 7 (verde) -> 8 (amarillo) -> 9 (verde);
    [1, 1, 1, 3, 1, 0, 1, 1, 1],
    [1, 1, 1, 0, 1, 0, 1, 1, 1],
    [1, 1, 1, 7, 1, 0, 1, 1, 1],
    [0, 0, 0, 0, 0, 0, 7, 0, 3],
    [1, 1, 1, 0, 0, 0, 1, 1, 1],
    [3, 0, 7, 0, 0, 0, 0, 0, 0],
    [1, 1, 1, 0, 1, 7, 1, 1, 1],
    [1, 1, 1, 0, 1, 0, 1, 1, 1],
    [1, 1, 1, 0, 1, 3, 1, 1, 1],
  ];

  let ticks = [];

  const drawMap = (currentMap) => {
    for (let i = 0; i <= map.length; i++) {
      for (let ii = 0; ii <= map[i]?.length; ii++) {
        if (map[i][ii] == undefined) continue;

        const squareW = canvas_w / map[i]?.length;
        const squareH = canvas_h / map?.length;

        if (map[i][ii] == 1) {
          ctx.fillStyle = "grey";
          ctx.fillRect(squareW * ii, squareH * i, squareW, squareH);
        } else if (map[i][ii] == 3) {
          ctx.fillStyle = "teal";
          ctx.fillRect(squareW * ii, squareH * i, squareW, squareH);
        } else if (map[i][ii] == 7) {
          ctx.fillStyle = "red";
          ctx.fillRect(squareW * ii, squareH * i, squareW, squareH);
        }
      }
    }
  };

  const mainLoop = (map) => {
    // Esta funcion se encargar de la gestion del mapa que pasemos (comparar, avanzar, semaforos, etc...)
    // Despues de codificar la funcionalidades la modularee en funciones mas chicas
    // 1. 
  };

  prevTick.onclick = (e) => console.log(e);
  nextTick.onclick = (e) => console.log(e);

  drawMap();
});
