-- apresentacao.lua
apresentacao = {
    alpha = 1,
    timer = 0,
    duration = 3,
    done = false
}

function apresentacao.update(dt)
    apresentacao.timer = apresentacao.timer + dt
    -- fade out
    if apresentacao.timer >= apresentacao.duration then
        apresentacao.alpha = apresentacao.alpha - dt
        if apresentacao.alpha <= 0 then
            if scenes and scenes.goto then
                scenes.goto("loading")
            end
        end
    end
end

function apresentacao.draw()
    love.graphics.setColor(1,1,1, apresentacao.alpha)
    local img = love.graphics.newImage("assets/ui/aliancia_logo.png")
    love.graphics.draw(img, 640 - img:getWidth()/2, 360 - img:getHeight()/2)
end
