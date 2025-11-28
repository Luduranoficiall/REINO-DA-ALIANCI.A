local Menu = {}
local Game = nil

function Menu.load()
    Game = require("src.game")
end

function Menu.update(dt)
end

function Menu.draw()
    love.graphics.printf("REINO DA ALIANCI.A\n\nPressione ENTER", 0, 200, 960, "center")
end

function Menu.keypressed(key)
    if key == "return" then
        Game.state = "playing"
    end
end

return Menu
