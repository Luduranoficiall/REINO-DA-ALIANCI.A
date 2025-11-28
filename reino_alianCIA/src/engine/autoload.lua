local Autoload = {}

local function scan(dir)
    local files = love.filesystem.getDirectoryItems(dir)
    local list = {}

    for _, file in ipairs(files) do
        local path = dir .. "/" .. file

        if love.filesystem.getInfo(path).type == "directory" then
            local sub = scan(path)
            for _, s in ipairs(sub) do table.insert(list, s) end
        elseif file:match("%.lua$") then
            table.insert(list, path:gsub("%.lua$", ""))
        end
    end

    return list
end

function Autoload.init()
    local modules = scan("src/states")
    local State = require("src.engine.state")

    for _, mod in ipairs(modules) do
        local name = mod:match("states/(.+)")
        local smod = require(mod)
        State.register(name, smod)
    end
end

return Autoload
