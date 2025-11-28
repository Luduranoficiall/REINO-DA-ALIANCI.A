relics = {
    list = {
        "Halo Divino",
        "Tomo da Eternidade",
        "Asas do Infinito"
    }
}

function relics.obtain()
    local item = relics.list[love.math.random(#relics.list)]
    inventory.add(item)
end
