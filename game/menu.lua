menu = {
    options = { "Novo Jogo", "Continuar", "Créditos", "Sair" },
    index = 1
}

function menu.draw()
    love.graphics.printf("MENU PRINCIPAL", 0, 120, 1280, "center")
    local y = 240
    for i,opt in ipairs(menu.options) do
        if i == menu.index then
            love.graphics.setColor(0.6,0.4,1)
        else
            love.graphics.setColor(1,1,1)
        end
        love.graphics.printf(opt, 0, y, 1280, "center")
        y = y + 50
    end
end

function menu.keyPressed(key)
    if key == "down" then menu.index = math.min(menu.index + 1, #menu.options) end
    if key == "up" then menu.index = math.max(menu.index - 1, 1) end
    if key == "return" then
        local opt = menu.options[menu.index]
        if opt == "Novo Jogo" then
            player.level = 1
            player.xp = 0
            player.gold = 0
            scenes.goto("story")
        elseif opt == "Continuar" then
            save.loadGame()
            scenes.goto("mapa")
        elseif opt == "Créditos" then
            scenes.goto("credits")
        elseif opt == "Sair" then
            love.event.quit()
        end
    end
end
