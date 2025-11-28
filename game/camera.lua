camera = {
    x = 0, y = 0
}

function camera.update(dt)
    camera.x = player.x - 640
    camera.y = player.y - 360
end

function camera.attach()
    love.graphics.push()
    love.graphics.translate(-camera.x, -camera.y)
end

function camera.detach()
    love.graphics.pop()
end
