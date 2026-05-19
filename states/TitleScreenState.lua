TitleScreenState = Class{__includes = BaseState}

function TitleScreenState:init()
  self.name = 'title'
end

function TitleScreenState:draw()
  love.graphics.setFont(flappyFont)
  love.graphics.printf('Ruby Bird', 0, 64, VIRTUAL_WIDTH, 'center')
  
  love.graphics.setFont(mediumFont)
  love.graphics.printf('Tap to Start', 0, 100, VIRTUAL_WIDTH, 'center')
end