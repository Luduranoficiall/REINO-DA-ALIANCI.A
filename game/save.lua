save = {}

local serpent = require("serpent")

function save.loadGame()
    if love.filesystem.getInfo("savegame.lua") then
        local chunk = love.filesystem.load("savegame.lua")
        local data = chunk()
        if data and data.player then
            for k,v in pairs(data.player) do
                player[k] = v
            end
        end
    end
end

function save.saveGame()
    local data = {
        player = {
            name = player.name,
            level = player.level,
            xp = player.xp,
            nextLevel = player.nextLevel,
            inventory = player.inventory,
            skills = player.skills,
            hp = player.hp,
            maxHP = player.maxHP,
            attack = player.attack,
            defense = player.defense,
            gold = player.gold
        }
    }
    local str = "return " .. serpent.block(data)
    love.filesystem.write("savegame.lua", str)
end
