local Difficulty = require("src.difficulty")
local Game = require("src.game")

local DifficultyMenu = {}

DifficultyMenu.options = {
    "FÁCIL",
    "NORMAL",
    "DIFÍCIL",
    "FODA",
    "LENDÁRIO",
    "INSANO"
}

DifficultyMenu.map = {
    ["FÁCIL"] = "easy",
    ["NORMAL"] = "normal",
    ["DIFÍCIL"] = "hard",
    ["FODA"] = "foda",
    ["LENDÁRIO"] = "lendario",
    ["INSANO"] = "insane"
}

DifficultyMenu.selected = 1

function DifficultyMenu.load()
    DifficultyMenu.selected = 1
end

function DifficultyMenu.update(dt) end

function DifficultyMenu.draw()
    love.graphics.setColor(0,0,0,0.8)
    love.graphics.rectangle("fill",0,0,1280,720)

    love.graphics.setColor(0,0.8,1)
    love.graphics.printf("ESCOLHA A DIFICULDADE",0,100,1280,"center")

    for i,opt in ipairs(DifficultyMenu.options) do
        if i == DifficultyMenu.selected then
            love.graphics.setColor(1,1,1)
        else
            love.graphics.setColor(0.7,0.7,0.7)
        end
        love.graphics.printf(opt,0,180 + i*40,1280,"center")
    end
end

function DifficultyMenu.keypressed(key)
    if key == "down" then
        DifficultyMenu.selected = DifficultyMenu.selected % #DifficultyMenu.options + 1

    elseif key == "up" then
        DifficultyMenu.selected = (DifficultyMenu.selected - 2) % #DifficultyMenu.options + 1

    elseif key == "return" then
        local name = DifficultyMenu.options[DifficultyMenu.selected]
        local keyMode = DifficultyMenu.map[name]

        Difficulty.current = keyMode
        Difficulty.stats = Difficulty.modes[keyMode]

        Game.state = "menu"
    end
end

return DifficultyMenu
