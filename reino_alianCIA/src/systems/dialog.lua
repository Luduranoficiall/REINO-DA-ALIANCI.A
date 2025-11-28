local Dialog = {
    active = false,
    text = "",
    speaker = "",
    index = 1,
    lines = {}
}

function Dialog.start(speaker, lines)
    Dialog.active = true
    Dialog.speaker = speaker
    Dialog.lines = lines
    Dialog.index = 1
    Dialog.text = Dialog.lines[1]
end

function Dialog.update()
    if Dialog.active and love.keyboard.isDown("return") then
        Dialog.index = Dialog.index + 1
        if Dialog.index > #Dialog.lines then
            Dialog.active = false
        else
            Dialog.text = Dialog.lines[Dialog.index]
        end
    end
end

function Dialog.draw()
    if not Dialog.active then return end

    love.graphics.setColor(0,0,0,0.7)
    love.graphics.rectangle("fill", 50, 550, 1180, 150)

    love.graphics.setColor(1,1,1)
    love.graphics.print(Dialog.speaker .. ":", 70, 560)
    love.graphics.printf(Dialog.text, 70, 600, 1140)
end

return Dialog
