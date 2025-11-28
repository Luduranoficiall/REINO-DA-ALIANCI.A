utils = {}

function utils.collide(x1,y1,w1,h1, x2,y2,w2,h2)
    return x1 < x2+w2 and x2 < x1+w1 and y1 < y2+h2 and y2 < y1+h1
end

function utils.playSound(name)
    if not utils.sounds then
        utils.sounds = {
            levelup = love.audio.newSource("assets/sounds/levelup.wav", "static"),
            collect = love.audio.newSource("assets/sounds/collect.wav", "static"),
            complete = love.audio.newSource("assets/sounds/complete.wav", "static")
        }
    end
    local s = utils.sounds[name]
    if s then s:stop() s:play() end
end
