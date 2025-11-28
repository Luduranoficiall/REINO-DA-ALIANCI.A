local Dialog = {}

Dialog.active = false
Dialog.lines = {}
Dialog.current = 1
Dialog.name = ""

function Dialog.start(name, lines)
    Dialog.active = true
    Dialog.lines = lines
    Dialog.name = name
    Dialog.current = 1
end

function Dialog.draw()
    if not Dialog.active then return end
    love.graphics.setColor(0,0,0,0.7)
    love.graphics.rectangle("fill", 50, 500, 1180, 200)

    love.graphics.setColor(1,1,1)
    love.graphics.print(Dialog.name, 70, 510)
    love.graphics.print(Dialog.lines[Dialog.current], 70, 550)
end

function Dialog.keypressed(key)
    if not Dialog.active then return end

    if key == "return" or key == "space" then
        Dialog.current = Dialog.current + 1
        if Dialog.current > #Dialog.lines then
            Dialog.active = false
        end
    end
end

return Dialog
