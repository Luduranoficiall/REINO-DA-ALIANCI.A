
--[[
Módulo Save AAA
Padronizado, backup automático, suporte a múltiplos slots e save rápido.
]]

local Save = {}

local function backupSave(slot)
    local info = love.filesystem.getInfo("save.json")
    if info then
        local raw = love.filesystem.read("save.json")
        love.filesystem.write("save_backup_"..(slot or "auto")..".json", raw)
    end
end

function Save.write(data, slot)
    local encoded = love.data.encode("string", "json", data)
    love.filesystem.write("save.json", encoded)
    backupSave(slot)
end

function Save.writeProgress(slot)
    local Progression = require("src.game.progression")
    local data = {
        world = Progression.world,
        boss = Progression.bossDefeated,
        dlc1 = Progression.unlocked11,
        dlc2 = Progression.unlocked12
    }
    local encoded = love.data.encode("string", "json", data)
    love.filesystem.write("save.json", encoded)
    backupSave(slot)
end

function Save.read(slot)
    local file = slot and ("save_"..slot..".json") or "save.json"
    if not love.filesystem.getInfo(file) then return nil end
    local raw = love.filesystem.read(file)
    return love.data.decode("string", "json", raw)
end

function Save.readProgress(slot)
    local file = slot and ("save_"..slot..".json") or "save.json"
    if not love.filesystem.getInfo(file) then return nil end
    local raw = love.filesystem.read(file)
    return love.data.decode("string", "json", raw)
end

return Save
