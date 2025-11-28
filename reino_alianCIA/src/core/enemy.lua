
--[[
Módulo Enemy AAA
Modularizado, IA otimizada, pronto para múltiplos tipos e expansão de comportamento.
]]

local Physics = require("src.core.physics")

local Enemy = {}
Enemy.__index = Enemy

function Enemy.new(x, y, enemyType)
    local types = {
        basic = {w=32, h=32, speed=120, color={1,0.2,0.2}},
        fast = {w=28, h=28, speed=180, color={1,0.7,0.2}},
        tank = {w=40, h=40, speed=80, color={0.7,0.2,1}}
    }
    local t = types[enemyType] or types.basic
    return setmetatable({
        x = x, y = y,
        w = t.w, h = t.h,
        vx = 0, vy = 0,
        speed = t.speed,
        dir = 1,
        range = 220,
        state = "patrol",
        color = t.color,
        enemyType = enemyType or "basic"
    }, Enemy)
end

function Enemy:update(dt, world, player)
    local dx = player.x - self.x

    -- Estados: patrol, chase, attack
    if math.abs(dx) < self.range then
        self.state = "chase"
        if math.abs(dx) < 40 then self.state = "attack" end
    else
        self.state = "patrol"
    end

    if self.state == "chase" then
        self.vx = self.speed * (dx > 0 and 1 or -1)
    elseif self.state == "attack" then
        self.vx = 0 -- ataque futuro
    else
        self.vx = self.speed * self.dir
    end

    Physics.applyGravity(self, dt)
    Physics.move(self, dt, world)
end

function Enemy:draw()
    love.graphics.setColor(self.color)
    love.graphics.rectangle("fill", self.x, self.y, self.w, self.h)
    love.graphics.setColor(1,1,1)
end

return Enemy
