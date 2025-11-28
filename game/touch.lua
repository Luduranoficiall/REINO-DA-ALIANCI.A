touch = { x=0, y=0 }

function love.touchmoved(id, x, y)
    touch.x = x * 1280
    touch.y = y * 720
end

function touch.update()
    if touch.y > 600 then
        if touch.x < 426 then player.x = player.x - 5 end
        if touch.x > 853 then player.x = player.x + 5 end
    end
end
