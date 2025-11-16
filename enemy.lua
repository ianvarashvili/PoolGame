local enemy = {}

enemy.scale = 0.3 
local enemy_start_x = 300
local enemy_start_y = 300

-----------------explosion animation------------------------
enemy.explosionSheet = love.graphics.newImage("assets/explosion.png") 
local explosionCols = 3
local explosionRows = 2
local explosionFrames = explosionCols * explosionRows -- 6 frames
enemy.explosionQuads = {}

--create quads for each frame
local frameWidth = enemy.explosionSheet:getWidth() / explosionCols
local frameHeight = enemy.explosionSheet:getHeight() / explosionRows

for i = 0, explosionRows-1 do
    for j = 0, explosionCols-1 do
        local index = i * explosionCols + j + 1
        enemy.explosionQuads[index] = love.graphics.newQuad(j * frameWidth, i * frameHeight, frameWidth, frameHeight, enemy.explosionSheet:getDimensions()
        )
    end
end

enemy.exploding = false
enemy.explosionTimer = 0
enemy.currentExplosionFrame = 1
local explosionFrameDuration = 0.07 -- seconds per frame

enemy.explosionScale = 0.6 

--sound effect for explosion
enemy.explosionSound = nil

function enemy.load()
    enemy.x = enemy_start_x
    enemy.y = enemy_start_y
    enemy.image = love.graphics.newImage("assets/denji.png")
    enemy.width = enemy.image:getWidth() * enemy.scale
    enemy.height = enemy.image:getHeight() * enemy.scale
    enemy.dead = false 

    --explosion sound
    enemy.explosionSound = love.audio.newSource("audio/explosion.mp3", "static")
end

function enemy.update(dt)
    if enemy.exploding then
        enemy.explosionTimer = enemy.explosionTimer + dt
        
        if enemy.explosionTimer >= explosionFrameDuration then
     enemy.explosionTimer = 0
     enemy.currentExplosionFrame = enemy.currentExplosionFrame + 1
     
     --end explosion when all frames are done
     if enemy.currentExplosionFrame > explosionFrames then
         enemy.exploding = false
         enemy.dead = true
            end
        end
    end
end

function enemy.draw()
    if enemy.dead then
        --dont draw anything if enemy is dead
        return

    elseif enemy.exploding then
        --draw current explosion frame
        love.graphics.draw(enemy.explosionSheet, enemy.explosionQuads[enemy.currentExplosionFrame], enemy.x, enemy.y, 0, enemy.explosionScale, enemy.explosionScale)
    else
--else draw original 
        love.graphics.draw(enemy.image, enemy.x, enemy.y, 0, enemy.scale, enemy.scale)
    end
end

--triggering explosion
function enemy.explode()
    if not enemy.exploding and not enemy.dead then
        enemy.exploding = true
        enemy.explosionTimer = 0
        enemy.currentExplosionFrame = 1

        -- play explosion sound
        if enemy.explosionSound then
            love.audio.play(enemy.explosionSound)
        end
    end
end

--check if enemy is alive
function enemy.isAlive()
    return not enemy.dead
end


--function to reset enemy
function enemy.reset()
    enemy.x = enemy_start_x
    enemy.y = enemy_start_y
    enemy.dead = false
    enemy.exploding = false
    enemy.explosionTimer = 0
    enemy.currentExplosionFrame = 1

      --reset the sound 
    if enemy.explosionSound then
        enemy.explosionSound:stop()
    end
end

return enemy