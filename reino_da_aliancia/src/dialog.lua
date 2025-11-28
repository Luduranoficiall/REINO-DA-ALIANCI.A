local Dialog = {}

Dialog.active = false
Dialog.text = {}
Dialog.line = 1
Dialog.npc = ""

local Game

function Dialog.load()
    Game = require("src.game")
end

function Dialog.start(npc, lines)
    Dialog.active = true
    Dialog.npc = npc
    Dialog.text = lines
    Dialog.line = 1
    Game.state = "dialog"
end

function Dialog.update(dt)
end

function Dialog.draw()
    love.graphics.setColor(0,0,0,0.7)
    love.graphics.rectangle("fill", 50, 400, 860, 120, 12)

    love.graphics.setColor(1,1,1)
    love.graphics.printf(Dialog.npc .. ":", 70, 420, 820, "left")
    love.graphics.printf(Dialog.text[Dialog.line], 70, 450, 820, "left")
end

function Dialog.keypressed(key)
    if key == "return" or key == "space" then
        Dialog.line = Dialog.line + 1
        if Dialog.line > #Dialog.text then
            Dialog.active = false
            Game.state = "playing"
        end
    end
end

return Dialog
