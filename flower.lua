local flower = {}

flower.scale = 0.2
  flower.x = 620
  flower.y = 50


function flower.load()
    flower.image = love.graphics.newImage("assets/flower.png")
    
  flower.width = flower.image:getWidth() * flower.scale
    flower.height = flower.image:getHeight() * flower.scale
    
end

function flower.draw()
    love.graphics.draw(flower.image, flower.x,flower.y, 0, flower.scale, flower.scale)
end


return flower