local Difficulty = require("src.difficulty")

local Player = {}

function Player.reset()
    Player.x = 100
    Player.y = 400
    Player.w = 32
    Player.h = 48

    Player.vx = 0
    Player.vy = 0

    Player.onGround = false
    Player.jumpCount = 0

    Player.hp = Difficulty.stats.hp
    Player.maxHp = Difficulty.stats.hp
end

function Player.update(dt)
    Player.vy = Player.vy + 800 * dt

    Player.x = Player.x + Player.vx * dt
    Player.y = Player.y + Player.vy * dt

    if Player.y > 600 then
        Player.reset()
    end
end

function Player.keypressed(key)
    if key == "space" then
        if Player.onGround then
            Player.vy = -380
            Player.onGround = false
            Player.jumpCount = 1
        elseif Player.jumpCount < Difficulty.stats.jumps then
            Player.vy = -350
            Player.jumpCount = Player.jumpCount + 1
        end
    end
end

function Player.draw()
    love.graphics.setColor(0, 0.8, 1)
    love.graphics.rectangle("fill", Player.x, Player.y, Player.w, Player.h)
end

return Player
