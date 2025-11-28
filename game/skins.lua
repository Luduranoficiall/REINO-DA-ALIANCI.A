skins = {
    current = "default",
    list = {
        default = "assets/sprites/player_default.png",
        azul = "assets/sprites/player_blue.png",
        ouro = "assets/sprites/player_gold.png"
    }
}

function skins.set(name)
    if skins.list[name] then
        skins.current = name
        player.animation = animations.new(skins.list[name], 48, 48, 0.12)
    end
end
