ScoreState = Class{__includes = BaseState}

function ScoreState:init()
  self.name = 'score' 
  self.canTouch = false
  self.timer = 0
end

function ScoreState:enter(params)
  self.score = params.score
end

function ScoreState:update(dt)
  self.timer = self.timer + dt
  
  if self.timer >= 1 then
    self.canTouch = true
  end
end

function ScoreState:draw()
  love.graphics.setFont(flappyFont)
  love.graphics.printf('Ooh! You lost!', 0, 64, VIRTUAL_WIDTH, 'center')
  
  love.graphics.setFont(mediumFont)
  love.graphics.printf('Score: ' .. tostring(self.score), 0, 100, VIRTUAL_WIDTH, 'center')
  
  if self.canTouch then
    love.graphics.printf('Tap to Play Again!', 0, 160, VIRTUAL_WIDTH, 'center')
  end
end