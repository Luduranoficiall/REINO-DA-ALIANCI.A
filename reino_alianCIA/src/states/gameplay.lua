local Player = require("src.core.player")
local Enemy = require("src.core.enemy")
local Boss = require("src.core.boss")

local HUD = require("src.systems.hud")
local Spawner = require("src.systems.spawner")
local Dialog = require("src.systems.dialog")
local Cutscene = require("src.systems.cutscene")

local WorldManager = require("src.game.world_manager")
local Portal = require("src.game.portal")
local Progression = require("src.game.progression")

local Gameplay = {
    world = nil,
    portals = {}
}

function Gameplay.load(fromContinue)
    WorldManager.register()

    if fromContinue then
        local Save = require("src.systems.save")
        local data = Save.read()
        if data then
            Progression.world = data.world
        end
    end

    Gameplay.world = WorldManager.loadWorld(Progression.world)
    Player:load()

    Gameplay.portals = {
        Portal.new(2800, 600, 100, 100, Progression.world + 1)
    }
end

function Gameplay.update(dt)
    Gameplay.player:update(dt, Gameplay.world)
    Spawner.update(dt, Gameplay.world, Gameplay.player)

    Dialog.update(dt)
    Cutscene.update(dt)

    for _,p in ipairs(Gameplay.portals) do
        if p.targetWorld and p:check(Player) then
            if p.targetWorld <= 10 then
                Progression.world = p.targetWorld
                Gameplay.world = WorldManager.loadWorld(p.targetWorld)
            elseif p.targetWorld == 11 and Progression.unlocked11 then
                Progression.world = 11
                Gameplay.world = WorldManager.loadWorld(11)
            elseif p.targetWorld == 12 and Progression.unlocked12 then
                Progression.world = 12
                Gameplay.world = WorldManager.loadWorld(12)
            end
        end
    end
end

function Gameplay.draw()
    Gameplay.world.draw()

    Spawner.draw()
    Gameplay.player:draw()

    HUD.draw(Gameplay.player, Gameplay.boss)
    Dialog.draw()
    Cutscene.draw()

    for _,p in ipairs(Gameplay.portals) do
        p:draw()
    end
end

function Gameplay.keypressed(key)
    if key == "escape" then
        local State = require("src.engine.state")
        State.switch("pause")
    end
end

return Gameplay
