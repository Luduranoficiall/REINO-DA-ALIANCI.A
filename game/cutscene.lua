cutscene = {
    active = false,
    frames = {},
    index = 1,
    timer = 0,
    duration = 3
}

function cutscene.start(frames)
    cutscene.frames = frames
    cutscene.index = 1
    cutscene.timer = 0
    cutscene.active = true
    gameState = "cutscene"
end

function cutscene.update(dt)
    cutscene.timer = cutscene.timer + dt
    if cutscene.timer >= cutscene.duration then
        cutscene.timer = 0
        cutscene.index = cutscene.index + 1
        if cutscene.index > #cutscene.frames then
            cutscene.active = false
            gameState = "explore"
        end
    end
end

function cutscene.draw()
    local img = love.graphics.newImage(cutscene.frames[cutscene.index])
    love.graphics.draw(img, 0, 0)
end
