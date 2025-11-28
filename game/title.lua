title = {
    blink = 0,
    showPress = true
}

function title.load()
    music.switch("theme")
end

function title.update(dt)
    title.blink = title.blink + dt
    if title.blink >= 0.6 then
        title.blink = 0
        title.showPress = not title.showPress
    end
end

function title.draw()
    love.graphics.setColor(1,1,1)
    local img = love.graphics.newImage("assets/ui/title.png")
    love.graphics.draw(img, 0, 0)
    love.graphics.printf("REINO DA ALIANCI.A", 0, 200, 1280, "center")
    if title.showPress then
        love.graphics.printf("PRESSIONE ENTER", 0, 500, 1280, "center")
    end
end

function title.keyPressed(key)
    if key == "return" then
        scenes.goto("menu")
        audio.play("confirm")
    end
end
