local Vector = {}
Vector.__index = Vector

function Vector.new(x, y)
    return setmetatable({x = x or 0, y = y or 0}, Vector)
end

function Vector:add(v)
    self.x = self.x + v.x
    self.y = self.y + v.y
end

function Vector:sub(v)
    self.x = self.x - v.x
    self.y = self.y - v.y
end

function Vector:mul(s)
    self.x = self.x * s
    self.y = self.y * s
end

function Vector:clone()
    return Vector.new(self.x, self.y)
end

return Vector
