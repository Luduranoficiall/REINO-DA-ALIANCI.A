input = {}

function input.update(dt)
end

function input.keyPressed(key)
    if gameState == "title" then title.keyPressed(key)
    elseif gameState == "menu" then menu.keyPressed(key)
    elseif gameState == "story" then story.keyPressed(key)
    elseif gameState == "battle" then battle.keyPressed(key)
    end
end

function input.mousePressed(x,y,button)
    if gameState == "menu" then
        menu.mousePressed(x,y,button)
    end
end
