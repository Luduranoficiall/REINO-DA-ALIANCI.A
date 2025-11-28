
--[[
Módulo Boss AAA
Modularizado, fases e ataques expansíveis, pronto para bosses customizados/DLC.
]]

local Physics = require("src.core.physics")

local Boss = {}
Boss.__index = Boss

function Boss.new(x, y, bossType)
    local types = {
        architect = {w=64, h=64, hp=300, color={0.4,0,1}},
        shadow = {w=72, h=72, hp=400, color={0.2,0,0.5}}
    }
    local t = types[bossType] or types.architect
    return setmetatable({
        x=x, y=y,
        w=t.w, h=t.h,
        vx=0, vy=0,
        hp=t.hp,
        maxHP=t.hp,
        phase=1,
        color=t.color,
        bossType=bossType or "architect"
    }, Boss)
end

function Boss:update(dt, world, player)
    -- Fases automáticas
    if self.hp <= self.maxHP*0.66 then self.phase = 2 end
    if self.hp <= self.maxHP*0.26 then self.phase = 3 end

    local dx = player.x - self.x

    -- Ataques e comportamento por fase
    if self.phase == 1 then
        self.vx = (dx > 0 and 1 or -1) * 180
        -- ataque básico
    elseif self.phase == 2 then
        self.vx = (dx > 0 and 1 or -1) * 260
        -- ataque especial
    else
        self.vx = (dx > 0 and 1 or -1) * 360
        -- ataque final
    end

    Physics.applyGravity(self, dt)
    Physics.move(self, dt, world)
end

function Boss:draw()
    love.graphics.setColor(self.color)
    love.graphics.rectangle("fill", self.x, self.y, self.w, self.h)
    love.graphics.setColor(1,1,1)
end

return Boss
