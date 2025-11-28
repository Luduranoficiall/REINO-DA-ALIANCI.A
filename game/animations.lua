animations = {}

function animations.new(img, frameW, frameH, duration)
    local anim = {}
    anim.sprite = love.graphics.newImage(img)
    anim.frames = {}
    anim.index = 1
    anim.timer = 0
    anim.duration = duration or 0.12

    local imgW = anim.sprite:getWidth()
    local imgH = anim.sprite:getHeight()

    for y = 0, imgH/frameH - 1 do
        for x = 0, imgW/frameW - 1 do
            table.insert(anim.frames, love.graphics.newQuad(x*frameW, y*frameH, frameW, frameH, imgW, imgH))
        end
    end

    return anim
end

function animations.update(dt)
    for _,anim in pairs(animations) do
        if type(anim) == "table" and anim.sprite then
            anim.timer = anim.timer + dt
            if anim.timer >= anim.duration then
                anim.timer = 0
                anim.index = anim.index % #anim.frames + 1
            end
        end
    end
end

function animations.draw(anim, x, y)
    love.graphics.draw(anim.sprite, anim.frames[anim.index], x, y)
end
