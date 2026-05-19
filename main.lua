--[[
Ruby Bird
v1.0.0 | May 2026

A reimagining of Flappy Bird (Dong Nguyen, 2013), built as a learning project following CS50's Introduction to Game Development. 
Adapted for touch input on Android.

Author : Bandari Srikanth (https://github.com/srikanth9x)

Assets : CS50 Game Development — Harvard University
https://github.com/games50

MIT License — Copyright (c) 2026 Bandari Srikanth
]]

push = require 'lib.push'
Class = require 'lib.class'

require 'entities.Bird'
require 'entities.Pipe'
require 'entities.PipePair'
require 'entities.StateMachine'

require 'states.BaseState'
require 'states.TitleScreenState'
require 'states.PlayState'
require 'states.ScoreState'
require 'states.CountDownState'

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

local backgroundScroll = 0
local groundScroll = 0

local BACKGROUND_SCROLL_SPEED = 30
local GROUND_SCROLL_SPEED = 60

local BACKGROUND_LOOPING_POINT = 413
local GROUND_LOOPING_POINT = 514

function love.load()
  love.graphics.setDefaultFilter('nearest', 'nearest')
  
  love.window.setTitle('Ruby Bird')
  
  background = love.graphics.newImage('/images/background.png')
  ground = love.graphics.newImage('/images/ground.png')
  
  smallFont = love.graphics.newFont('/fonts/font.ttf', 8)
  mediumFont = love.graphics.newFont('/fonts/flappy.ttf', 14)
  flappyFont = love.graphics.newFont('/fonts/flappy.ttf', 28)
  largeFont = love.graphics.newFont('/fonts/flappy.ttf', 56)
  love.graphics.setFont(flappyFont)
  
  gSounds = {
    ['explosion'] = love.audio.newSource('/sounds/explosion.wav', 'static'),
    ['hurt'] = love.audio.newSource('/sounds/jump.wav', 'static'),
    ['jump'] = love.audio.newSource('/sounds/jump.wav', 'static'),
    ['score'] = love.audio.newSource('/sounds/score.wav', 'static'),
    ['music'] = love.audio.newSource('/sounds/marios_way.mp3', 'static'),
  }
  
  gSounds['music']:setLooping(true)
  gSounds['music']:play()
  
  love.window.setMode(WINDOW_WIDTH, WINDOW_HEIGHT, {
    resizable = false,
    vsync = true,
    fullscreen = false
  })

  push.setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, {upscale = 'normal'})
  
  gStateMachine = StateMachine {
    ['title'] = function() return TitleScreenState() end,
    ['play'] = function() return PlayState() end,
    ['score'] = function() return ScoreState() end,
    ['countdown'] = function() return CountDownState() end,
  }
  
  gStateMachine:change('title')
end

--[[
function love.resize(w, h)
  push.resize(w, h)
end
]]

function love.touchpressed(id, x, y)
  if gStateMachine.current.name == 'title' then
    gStateMachine:change('countdown')
  elseif gStateMachine.current.name == 'play' then
    gStateMachine.current.bird.dy = -200
    gSounds['jump']:play()
  elseif gStateMachine.current.name == 'score' then
      if not gStateMachine.current.canTouch then
        return
      else
        gStateMachine:change('countdown')
      end
  end
end

function love.update(dt)
    backgroundScroll = (backgroundScroll + BACKGROUND_SCROLL_SPEED * dt) % BACKGROUND_LOOPING_POINT
  
    groundScroll = (groundScroll + GROUND_SCROLL_SPEED * dt) % GROUND_LOOPING_POINT
  
    gStateMachine:update(dt)
end

function love.draw()
  push.start()
  
  love.graphics.draw(background, -backgroundScroll, 0)
  
  gStateMachine:draw()
  
  love.graphics.draw(ground, -groundScroll, VIRTUAL_HEIGHT - 16)
  
  push.finish()
end