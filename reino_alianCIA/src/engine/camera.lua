local Camera = {}
Camera.__index = Camera

function Camera.new()
    return setmetatable({
        x = 0, y = 0,
        smooth = 0.1,
        target = {x = 0, y = 0}
    }, Camera)
end

function Camera:setTarget(x, y)
    self.target.x = x
    self.target.y = y
end

function Camera:update(dt)
    self.x = self.x + (self.target.x - self.x) * (self.smooth)
    self.y = self.y + (self.target.y - self.y) * (self.smooth)
end

function Camera:apply()
    love.graphics.push()
    love.graphics.translate(-math.floor(self.x), -math.floor(self.y))
end

function Camera:clear()
    love.graphics.pop()
end

return Camera
