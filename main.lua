local foodvisible = true

function love.load() --------------------------------------
  -- Food
  math.randomseed(os.time())
  food = {
    x = 20,
    y = 15
  }
  ----------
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
  love.graphics.setBackgroundColor(0.1, 0.1, 0.1)
  -- Food
  if foodvisible then
    love.graphics.setColor(1, 0, 0)
    love.graphics.circle(
      "fill",
      food.x * cellsize + cellsize / 2,
      food.y * cellsize + cellsize / 2,
      12
    )
  end
  -- Game Over
  if gameover then
    love.graphics.setColor(1, 1, 1)
    love.graphics.setFont(bigfont)
    love.graphics.printf("Game Over", 0, 250, 800, "center")
    love.graphics.setFont(smallfont)
    love.graphics.printf("Maybe skill issue", 0, 300, 800, "center")
    love.graphics.printf("Press R to Retry", 0, 350, 800, "center")
  end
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
  if not gameover then
    movetimer = movetimer + dt
    if movetimer >= movedelay then
      snakemove()
      boundry()
      -- Snake
      if not gameover and snake[1].x == food.x and snake[1].y == food.y then
        spawnfood()
      end
      movetimer = 0
    end
  end
end

function love.keypressed(key) ---------------------------------------------
  if (key == "w" or key == "up") and direction ~= "down" then
    direction = "up"
  elseif (key == "s" or key == "down") and direction ~= "up" then
    direction = "down"
  elseif (key == "a" or key == "left") and direction ~= "right" then
    direction = "left"
  elseif (key == "d" or key == "right") and direction ~= "left" then
    direction = "right"
  end
  if key == "r" and gameover then
    resetGame()
  end
end

function boundry() ------------------------------------------------
  if snake[1].x < 0 or snake[1].x >= 40 or snake[1].y < 0 or snake[1].y >= 30 then
    gameover = true
    print("Game Over")
  end
end

function resetGame() ------------------------------------------------
  snake = {
    {x = 10, y = 10},
    {x = 9, y = 10},
    {x = 8, y = 10}
  }
  direction = "right"
  movetimer = 0
  gameover = false
  foodvisible = true
  spawnfood()
end

function spawnfood() --------------------------------------------------
  local validPosition = false
  while not validPosition do
    food.x = math.random(0, 39)
    food.y = math.random(0, 29)
    validPosition = true
    for i, segment in ipairs(snake) do
      if segment.x == food.x and segment.y == food.y then
        validPosition = false
        break
      end
    end
  end
  foodvisible = true
end
