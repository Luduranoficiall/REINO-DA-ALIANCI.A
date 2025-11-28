local Class = {}

function Class:new(base)
    local cls = {}
    cls.__index = cls
    cls.__type = "class"
    setmetatable(cls, { __index = base })
    return cls
end

function Class:instantiate(...)
    local obj = setmetatable({}, self)
    if obj.init then obj:init(...) end
    return obj
end

return setmetatable(Class, {
    __call = function(_, base) return Class:new(base) end
})
