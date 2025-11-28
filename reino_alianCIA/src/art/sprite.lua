local Sprite = {}
Sprite.__index = Sprite

function Sprite.new(image, animations)
    return setmetatable({
        image = love.graphics.newImage(image),
        anim = animations,
        current = "idle",
        timer = 0,
        frame = 1,
        flip = 1,
        speed = 1
    }, Sprite)
end

function Sprite:set(name)
    if self.current ~= name then
        self.current = name
        self.frame = 1
        self.timer = 0
    end
end

function Sprite:update(dt)
    local a = self.anim[self.current]
    if not a then return end

    self.timer = self.timer + dt * self.speed
    if self.timer >= a.speed then
        self.timer = 0
        self.frame = self.frame % #a.frames + 1
    end
end

function Sprite:draw(x, y)
    local a = self.anim[self.current]
    if not a then return end

    local quad = a.frames[self.frame]
    local ox = (self.flip == -1) and a.w or 0

    love.graphics.draw(
        self.image,
        quad,
        x + ox, y,
        0,
        self.flip, 1
    )
end

return Sprite
