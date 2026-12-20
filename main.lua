function love.load() --------------------------------------
  bigfont = love.graphics.newFont("PressStart2P-Regular.ttf", 30)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 12)
  gameover = false
  love.window.setMode(800, 600)
  cellsize = 20

  -- Snake Table
direction = "right"
movetimer = 0
movedelay = 0.15

snake = {
    {x = 10, y = 10}, -- Head
    {x = 9, y = 10},
    {x = 8, y = 10}
}
end

function love.draw() ---------------------------------------
  -- Game Over
  if gameover then
    love.graphics.setColor(1, 1, 1)
    love.graphics.setFont(bigfont)
    love.graphics.printf("Game Over", 0, 250, 800, "center")
    love.graphics.setFont(smallfont)
    love.graphics.printf("Maybe skill issue", 0, 300, 800, "center")
    love.graphics.printf("Press R to Retry", 0, 350, 800, "center")
  end
  love.graphics.setBackgroundColor(0.1, 0.1, 0.1)

  -- Snak Visual
  for i, segment in ipairs(snake) do
    love.graphics.setColor(0.2, 0.9, 0.2)
    love.graphics.rectangle(
      "fill",
      segment.x * cellsize,
      segment.y * cellsize,
      cellsize,
      cellsize
    )
  end
end

function snakemove() -----------------------------------------
  for i = #snake, 2, -1 do
    snake[i].x = snake[i - 1].x
    snake[i].y = snake[i - 1].y
  end
  if direction == "right" then
    snake[1].x = snake[1].x + 1
  elseif direction == "left" then
    snake[1].x = snake[1].x - 1
  elseif direction == "up" then
    snake[1].y = snake[1].y - 1
  elseif direction == "down" then
    snake[1].y = snake[1].y + 1
  end
end

function love.update(dt) ---------------------------------------
  -- Movement
  movetimer = movetimer + dt
  if movetimer >= movedelay then
    snakemove()
    boundry()
    movetimer = 0
  end
  if not gameover then
    movetimer = movetimer + dt
    if movetimer >= movedelay then
      snakemove()
      boundry()
      movetimer = 0
    end
  end
end

function love.keypressed(key) ---------------------------------------------
  if key == "w" and direction ~= "down" then
    direction = "up"
  elseif key == "s" and direction ~= "up" then
    direction = "down"
  elseif key == "a" and direction ~= "right" then
    direction = "left"
  elseif key == "d" and direction ~= "left" then
    direction = "right"
  end
  if key == "r" and gameover then
    resetGame()
  end
end

function boundry()
  if snake[1].x < 0 or snake[1].x >= 40 or snake[1].y < 0 or snake[1].y >= 30 then
    gameover = true
    print("Game Over")
  end
end

function resetGame()
  snake = {
    {x = 10, y = 10},
    {x = 9, y = 10},
    {x = 8, y = 10}
  }
  direction = "right"
  movetimer = 0
  gameover = false
end

