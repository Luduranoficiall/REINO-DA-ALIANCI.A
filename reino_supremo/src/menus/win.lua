local Game = require("src.game")

local Win = {}

function Win.draw()
    love.graphics.setColor(0,0,0,0.8)
    love.graphics.rectangle("fill",0,0,1280,720)

    love.graphics.setColor(0,0.8,1)
    love.graphics.printf("VOCÊ ZEROU O JOGO!",0,150,1280,"center")
    love.graphics.printf("REINO DA ALIANCI.A — EDIÇÃO SUPREMA",0,250,1280,"center")

    love.graphics.setColor(1,1,1)
    love.graphics.printf("Pressione ENTER para voltar ao menu",0,450,1280,"center")
end

function Win.keypressed(key)
    if key == "return" then
        Game.state = "menu"
    end
end

return Win
