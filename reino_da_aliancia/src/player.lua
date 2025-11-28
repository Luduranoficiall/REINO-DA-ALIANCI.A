local Player = {}

Player.x = 100
Player.y = 100
Player.w = 28
Player.h = 48
Player.vx = 0
Player.vy = 0
Player.onGround = false
Player.color = {0.2, 0.6, 1}
Player.hp = 5
Player.maxHp = 5
Player.xp = 0
Player.level = 1
Player.coins = 0
Player.facing = 1

local GRAVITY = 900
local SPEED = 220
local JUMP = 480

function Player.reset()
    Player.x = 100
    Player.y = 100
    Player.hp = Player.maxHp
end

function Player.update(dt)
    Player.vx = 0
    if love.keyboard.isDown("left", "a") then
        Player.vx = -SPEED
        Player.facing = -1
    elseif love.keyboard.isDown("right", "d") then
        Player.vx = SPEED
        Player.facing = 1
    end

    Player.vy = Player.vy + GRAVITY * dt
    Player.x = Player.x + Player.vx * dt
    Player.y = Player.y + Player.vy * dt
end

function Player.draw()
    love.graphics.setColor(Player.color)
    love.graphics.rectangle("fill", Player.x, Player.y, Player.w, Player.h)
end

function Player.keypressed(key)
    if key == "space" and Player.onGround then
        Player.vy = -JUMP
    end
end

return Player
