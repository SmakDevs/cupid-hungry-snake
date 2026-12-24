-- Menu
local Menu = require("menu")

local foodvisible = true

function love.load() --------------------------------------
  -- Score
  score = 0
  -- Food
  math.randomseed(os.time())
  food = {
    x = 20,
    y = 15
  }
  ----------


  back = love.graphics.newImage("sprites/back.png")
  apple = love.graphics.newImage("sprites/apple.png")
  eat = love.audio.newSource("sfx/eat.wav", "static")
  bigfont = love.graphics.newFont("PressStart2P-Regular.ttf", 56)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 12)
  gameover = false
  gameState = "menu"
  love.window.setMode(800, 600)
  cellsize = 20
  -- Snake Table
  direction = "right"
  movetimer = 0
  movedelay = 0.15
  grow = false
  snake = {
    {x = 10, y = 10}, -- Head
    {x = 9, y = 10},
    {x = 8, y = 10}
  }
end

function love.draw() ---------------------------------------
  love.graphics.setBackgroundColor(0.1, 0.1, 0.1)
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(
    back,
    0,
    0,
    0,
    800 / back:getWidth(),
    600 / back:getHeight()
  )
  if gameState == "menu" then
    Menu.draw()
  elseif gameState == "playing" or gameState == "gameover" then
    -- Score
    love.graphics.setColor(0, 0, 0)
    love.graphics.setFont(smallfont)
    love.graphics.print("Growth: " ..score, 10, 10)
    -- Food
    if foodvisible then
      love.graphics.setColor(1, 0, 0)
      love.graphics.draw(
        apple,
        food.x * cellsize,
        food.y * cellsize,
        0,
        cellsize / apple:getWidth(),
        cellsize / apple:getHeight()
      )
    end
    -- Game Over
    if gameover then
      love.graphics.setColor(0, 0, 0)
      love.graphics.setFont(bigfont)
      love.graphics.printf("Game Over", 0, 200, 800, "center")
      love.graphics.setFont(smallfont)
      love.graphics.printf("Maybe skill issue", 0, 300, 800, "center")
      love.graphics.printf("Press R to Retry", 0, 350, 800, "center")
    end
    -- Snak Visual
    for i, segment in ipairs(snake) do
      love.graphics.setColor(139, 128, 0)
      love.graphics.rectangle(
        "fill",
        segment.x * cellsize,
        segment.y * cellsize,
        cellsize,
        cellsize
      )
      if i == 1 then
        love.graphics.setColor(0, 0, 0)
        love.graphics.circle(
          "fill",
          segment.x * cellsize + 15,
          segment.y * cellsize + 5,
          3
        )
        love.graphics.circle(
          "fill",
          segment.x * cellsize + 15,
          segment.y * cellsize + 15,
          3
        )
      end
    end
  end
end

function snakemove() -----------------------------------------
  if grow then
    table.insert(snake, {
        x = snake[#snake].x,
        y = snake[#snake].y
    })
    grow = false
  end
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
  if gameState == "playing" and not gameover then
    movetimer = movetimer + dt
    if movetimer >= movedelay then
      snakemove()
      boundry()
      -- Snake Sucide
      for i = 2, #snake do
        if snake[1].x == snake[i].x and snake[1].y == snake[i].y then
          gameover = true
          gameState = "gameover"
        end
      end
      -- Snake
      if not gameover and snake[1].x == food.x and snake[1].y == food.y then
        grow = true
        love.audio.play(eat)
        score = score + 1
        spawnfood()
      end
      movetimer = 0
    end
  end
end

function love.keypressed(key) ---------------------------------------------
  if gameState == "menu" and key == "space" then
    resetGame()
    gameState = "playing"
  end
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
    gameState = "playing"
  end
end

function boundry() ------------------------------------------------
  if snake[1].x < 0 or snake[1].x >= 40 or snake[1].y < 0 or snake[1].y >= 30 then
    gameover = true
    gameState = "gameover"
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
  score = 0
  grow = false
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
