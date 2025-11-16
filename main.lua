local sti = require 'sti'

player = require "player"
enemy = require "enemy"
flower = require "flower"


function love.load()
    map = sti("maps/map.lua") 
     enemy.load()  
    flower.load() 

--loading the background song:)
   song = love.audio.newSource("audio/in_the_sea.mp3", "stream")  
    love.audio.play(song)
    
--the font
   gameFont= love.graphics.newFont("chainsawzbb_reg.ttf", 36)
end

function checkCollision(a, b) --checking
    return a.x < b.x + b.width and
           b.x < a.x + a.width and
           a.y < b.y + b.height and
           b.y < a.y + a.height
end


function love.update(dt)
    map:update(dt)
    player:update(dt, enemy) 
    enemy.update(dt)
end


function love.draw()
    map:draw()
  
    enemy.draw()
    flower.draw() 

--showing the texts
    love.graphics.setFont(gameFont)

    local text = "Bomb Denji the chainsaw :)"
    love.graphics.setColor(1, 1, 1)  
    love.graphics.print(text, 20, 510)

    local text2 = "press esc to restart"
    love.graphics.setColor(1, 1, 1)  
    love.graphics.print(text2, 20, 20)



    player:draw()
end

function love.keypressed(key)
    if key == "escape" then
        enemy.reset()  
    end
end