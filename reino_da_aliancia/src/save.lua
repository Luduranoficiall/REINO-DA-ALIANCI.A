local Save = {}

local defaultData = {
    level = 1,
    player = {
        hp = 5,
        xp = 0,
        coins = 0
    }
}

function Save.load()
    if love.filesystem.getInfo("save.json") then
        local data = love.filesystem.read("save.json")
        Save.data = love.filesystem.decode("json", data)
    else
        Save.data = defaultData
        Save.save()
    end
end

function Save.save()
    love.filesystem.write("save.json", love.filesystem.encode("json", Save.data))
end

return Save
