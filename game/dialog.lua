dialog = {
    active = false,
    text = "",
    index = 1,
    speed = 0.03,
    timer = 0,
    printing = "",
}

dialogsDB = {
    [1] = {
        "Bem-vindo ao Reino da ALIANCI.A!",
        "Eu sou o Guardião Azul.",
        "Sua jornada começa hoje!",
    },
    [2] = {
        "Olá, guerreiro.",
        "O Marido te acompanha, isso é raro.",
        "Vocês dois juntos são imbatíveis!",
    }
}

function dialog.start(id)
    dialog.active = true
    dialog.index = 1
    dialog.printing = ""
    dialog.text = dialogsDB[id]
    gameState = "dialog"
end

function dialog.update(dt)
    if not dialog.active then return end
    dialog.timer = dialog.timer + dt
    if dialog.timer >= dialog.speed then
        dialog.timer = 0
        local line = dialog.text[dialog.index]
        if #dialog.printing < #line then
            dialog.printing = line:sub(1, #dialog.printing + 1)
        end
    end
end

function dialog.draw()
    love.graphics.setColor(0,0,0,0.7)
    love.graphics.rectangle("fill", 50, 500, 1180, 180)
    love.graphics.setColor(1,1,1)
    love.graphics.printf(dialog.printing, 80, 540, 1120)
end

function love.keypressed(key)
    if gameState == "dialog" then
        if key == "space" then
            if dialog.index < #dialog.text then
                dialog.index = dialog.index + 1
                dialog.printing = ""
            else
                dialog.active = false
                gameState = "explore"
            end
        end
    end
end
