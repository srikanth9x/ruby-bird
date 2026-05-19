CountDownState = Class{__includes = BaseState}

COUNTDOWN_TIME = 0.75

function CountDownState:init()
  self.name = 'countdown'
  self.count = 3
  self.timer = 0
end

function CountDownState:update(dt)
  self.timer = self.timer + dt
  
  if self.timer > COUNTDOWN_TIME then
    self.timer = self.timer % COUNTDOWN_TIME
    self.count = self.count - 1
    
    if self.count == 0 then
      gStateMachine:change('play')
    end
  end
end

function CountDownState:draw()
  love.graphics.setFont(largeFont)
  love.graphics.printf(tostring(self.count), 0, 100, VIRTUAL_WIDTH, 'center')
end