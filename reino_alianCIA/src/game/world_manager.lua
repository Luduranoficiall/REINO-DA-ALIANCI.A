local WorldManager = {
    current = 1,
    worlds = {},
}

function WorldManager.register()
    WorldManager.worlds = {
        require("src.worlds.world1"),
        require("src.worlds.world2"),
        require("src.worlds.world3"),
        require("src.worlds.world4"),
        require("src.worlds.world5"),
        require("src.worlds.world6"),
        require("src.worlds.world7"),
        require("src.worlds.world8"),
        require("src.worlds.world9"),
        require("src.worlds.world10"),
        require("src.worlds.world11"),
        require("src.worlds.world12"),
    }
end

function WorldManager.loadWorld(index)
    WorldManager.current = index
    local w = WorldManager.worlds[index]
    if w.load then w.load() end
    return w
end

function WorldManager.nextWorld()
    if WorldManager.current < #WorldManager.worlds then
        return WorldManager.loadWorld(WorldManager.current + 1)
    end
    return nil
end

return WorldManager
