local Animation = {}
Animation.__index = Animation

function Animation.new(image, frames, speed)
    return setmetatable({
        image = image,
        frames = frames,
        speed = speed or 0.1,
        timer = 0,
        current = 1
    }, Animation)
end

function Animation:update(dt)
    self.timer = self.timer + dt
    if self.timer >= self.speed then
        self.timer = 0
        self.current = self.current % #self.frames + 1
    end
end

function Animation:draw(x, y, flip)
    local frame = self.frames[self.current]
    local sx = flip and -1 or 1
    local ox = flip and frame.w or 0

    love.graphics.draw(
        self.image,
        frame.quad,
        x + ox,
        y,
        0,
        sx, 1
    )
end

return Animation
