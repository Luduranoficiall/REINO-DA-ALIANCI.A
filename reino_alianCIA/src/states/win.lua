local State = require("src.engine.state")

local Win = {}

function Win.load()
end

function Win.draw()
    love.graphics.setColor(0,0,0,0.8)
    love.graphics.rectangle("fill",0,0,1280,720)

    love.graphics.setColor(1,1,1)
    love.graphics.printf("VOCÊ VENCEU!",0,200,1280,"center")
    love.graphics.printf("Obrigado por restaurar o Infinito Azul.",0,260,1280,"center")
    love.graphics.printf("Pressione ENTER para voltar ao menu.",0,340,1280,"center")
end

function Win.keypressed(key)
    if key == "return" then
        State.switch("menu")
    end
end

return Win
