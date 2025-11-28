-- story.lua
-- Modo história cinematográfico para o RPG

local story = {
    index = 1,
    lines = {
        "Bem-vindo, Líder.",
        "O Reino da ALIANCI.A está corrompido por forças sombrias.",
        "Somente você e o Marido podem restaurar a luz.",
        "A jornada será longa, mas o destino aguarda."
    }
}

function story.update(dt)
    -- Nenhuma lógica de tempo por enquanto
end

function story.draw()
    love.graphics.setColor(0,0,0,0.8)
    love.graphics.rectangle("fill", 0, 0, 1280, 720)
    love.graphics.setColor(1,1,1)
    love.graphics.printf(story.lines[story.index], 0, 300, 1280, "center")
    love.graphics.printf("(ENTER para continuar)", 0, 380, 1280, "center")
end

function story.keyPressed(key)
    if key == "return" then
        story.index = story.index + 1
        if story.index > #story.lines then
            story.index = 1
            if scenes and scenes.goto then
                scenes.goto("mapa")
            end
        end
    end
end

return story
