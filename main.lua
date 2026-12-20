function love.load() --------------------------------------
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
    movetimer = 0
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
end
