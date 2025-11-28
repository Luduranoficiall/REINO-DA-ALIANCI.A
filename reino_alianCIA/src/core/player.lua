
--[[
Módulo Player AAA
Modularizado, comentado, pronto para expansão de habilidades e integração com sistemas avançados.
]]

local Physics = require("src.core.physics")
local Animation = require("src.core.animation")
local Camera = require("src.engine.camera").new()

local Player = {
    x = 200, y = 100,
    w = 32, h = 48,
    vx = 0, vy = 0,
    speed = 260,
    jumpForce = -460,
    doubleJump = true,
    canDash = true,
    dashTime = 0,
    facing = 1,
    animations = {},
    state = "idle", -- idle, run, jump, attack, dash
    abilities = {}, -- para expansão futura
    hp = 100,
    onGround = false
}

-- Carrega animações do player
function Player:load()
    local img = love.graphics.newImage("assets/images/player.png")
    local idle = {}
    for i = 0,3 do
        table.insert(idle, {
            quad = love.graphics.newQuad(i*32,0,32,48,img:getWidth(),img:getHeight()),
            w=32,h=48
        })
    end
    self.animations.idle = Animation.new(img, idle, 0.15)
    self.anim = self.animations.idle
end

-- Atualiza estado e física do player
function Player:update(dt, world)
    self.vx = 0
    -- Movimento horizontal
    if love.keyboard.isDown("right") then
        self.vx = self.speed
        self.facing = 1
        self.state = "run"
    elseif love.keyboard.isDown("left") then
        self.vx = -self.speed
        self.facing = -1
        self.state = "run"
    else
        self.state = "idle"
    end

    -- Pulo e pulo duplo
    if love.keyboard.isDown("space") then
        if self.onGround then
            self.vy = self.jumpForce
            self.doubleJump = true
            self.state = "jump"
        elseif self.doubleJump then
            self.vy = self.jumpForce
            self.doubleJump = false
            self.state = "jump"
        end
    end

    -- Dash otimizado
    if love.keyboard.isDown("lshift") and self.canDash then
        self.vx = self.facing * 600
        self.canDash = false
        self.dashTime = 0.1
        self.state = "dash"
    end

    -- Atualiza física
    Physics.applyGravity(self, dt)
    Physics.move(self, dt, world)

    -- Timer do dash
    if self.dashTime > 0 then
        self.dashTime = self.dashTime - dt
        if self.dashTime <= 0 then
            self.canDash = true
            self.state = "idle"
        end
    end

    -- Atualiza animação
    if self.anim then self.anim:update(dt) end
end

-- Desenha o player
function Player:draw()
    if self.anim then
        self.anim:draw(self.x, self.y, 0, self.facing, 1)
    else
        love.graphics.setColor(0,0.7,1)
        love.graphics.rectangle("fill", self.x, self.y, self.w, self.h)
        love.graphics.setColor(1,1,1)
    end
end

-- Expansão: adicionar habilidades
function Player:addAbility(name, func)
    self.abilities[name] = func
end

return Player

    if not self.canDash then
        self.dashTime = self.dashTime - dt
        if self.dashTime <= 0 then
            self.canDash = true
        end
    end

    -- Física
    Physics.applyGravity(self, dt)
    Physics.move(self, dt, world)
    Physics.applyFriction(self, dt)

    -- Animação
    self.anim:update(dt)

    -- Câmera segue o player
    Camera:setTarget(self.x - 600, self.y - 350)
    Camera:update(dt)
end

function Player:draw()
    Camera:apply()
    self.anim:draw(self.x, self.y, self.facing == -1)
    Camera:clear()
end

return Player
