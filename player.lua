local player = {}

player.img = love.graphics.newImage("assets/reze_spritesheet.png")

local spriteWidth = player.img:getWidth() / 2
local spriteHeight = player.img:getHeight() / 2

local PLAYER_START_X = 100
local PLAYER_START_Y = 100
local PLAYER_SPEED   = 500
local PLAYER_SCALE   = 0.4

------------------------------------------ANIMATION-------------------------------------------------
--quads for each dir
player.quads = {
    front = love.graphics.newQuad(0, 0, spriteWidth, spriteHeight, player.img:getDimensions()),
    right = love.graphics.newQuad(spriteWidth, 0, spriteWidth, spriteHeight, player.img:getDimensions()),
    left  = love.graphics.newQuad(0, spriteHeight, spriteWidth, spriteHeight, player.img:getDimensions()),
    back  = love.graphics.newQuad(spriteWidth, spriteHeight, spriteWidth, spriteHeight, player.img:getDimensions())
}

--player initial state
player.x = PLAYER_START_X
player.y = PLAYER_START_Y
player.speed = PLAYER_SPEED
local scale = PLAYER_SCALE
player.current = player.quads.front

--calc dimensions
player.width = spriteWidth * scale 
player.height = spriteHeight * scale 
------------------------------------------MOVEMENTS-------------------------------------------------
function player:update(dt, enemy)
    local dx, dy = 0, 0
    
    if love.keyboard.isDown("up") then dy = dy - 1 end
    if love.keyboard.isDown("down") then dy = dy + 1 end
    if love.keyboard.isDown("left") then dx = dx - 1 end
    if love.keyboard.isDown("right") then dx = dx + 1 end
    
    --normalize diagonal movement
    local movementLength = math.sqrt(dx * dx + dy * dy)
    if movementLength > 0 then
        dx = dx / movementLength
        dy = dy / movementLength
    end
    
    --updating animation based on movement dir
    if dy < 0 then
        self.current = self.quads.back
    elseif dy > 0 then
        self.current = self.quads.front
    end
    
    if dx < 0 then
        self.current = self.quads.left
    elseif dx > 0 then
        self.current = self.quads.right
    end
    
------------------------------------------COLLISION-------------------------------------------------

    --calc new position
    local newX = self.x + dx * self.speed * dt
    local newY = self.y + dy * self.speed * dt
    
    --store old position
    local oldX = self.x
    local oldY = self.y
    
    --try X movement
    self.x = newX
    local collisionX = false
    if enemy and enemy.isAlive and enemy:isAlive() and checkCollision(self, enemy) then
        self.x = oldX  -- undo X movement if collision
        collisionX = true
    end
    
    --try Y movement
    self.y = newY
    local collisionY = false
    if enemy and enemy.isAlive and enemy:isAlive() and checkCollision(self, enemy) then
        self.y = oldY  -- undo Y movement if collision
        collisionY = true
    end

    -- check if we have collision and trigger explosion
    if enemy and enemy.isAlive and enemy:isAlive() and (collisionX or collisionY) then
        enemy:explode()
    end
    
    --not crossing window borders
    local windowWidth = love.graphics.getWidth()
    local windowHeight = love.graphics.getHeight()
    
    self.x = math.max(0, math.min(self.x, windowWidth - self.width))
    self.y = math.max(0, math.min(self.y, windowHeight - self.height))
end

function player:draw()
   love.graphics.draw(player.img, self.current, self.x, self.y, 0, scale, scale)
end

return player