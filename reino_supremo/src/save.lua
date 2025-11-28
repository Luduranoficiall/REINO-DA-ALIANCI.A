local Save = {}

function Save.write(data)
    local json = love.filesystem.write("save.json", love.data.encode("string", "json", data))
end

function Save.load()
    if not love.filesystem.getInfo("save.json") then return nil end
    local content = love.filesystem.read("save.json")
    return love.data.decode("string", "json", content)
end

return Save
