local Menu = {}

function Menu.draw()
  love.graphics.setColor(0, 0, 0)
  love.graphics.setFont(bigfont)
  love.graphics.printf("HUNGRY SNAKE", 0, 200, 800, "center")
  love.graphics.setFont(smallfont)
  love.graphics.printf("Press SPACE to play", 0, 300, 800, "center")
end

return Menu
