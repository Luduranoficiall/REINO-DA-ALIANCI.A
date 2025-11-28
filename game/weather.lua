weather = {
    time = 0,
    mode = "day", -- day, night, rain, fog
    cycle = 30
}

function weather.update(dt)
    weather.time = weather.time + dt
    if weather.time >= weather.cycle then
        weather.time = 0
        local modes = {"day","night","rain","fog"}
        weather.mode = modes[love.math.random(#modes)]
    end
end

function weather.draw()
    if weather.mode == "night" then
        love.graphics.setColor(0,0,0,0.4)
        love.graphics.rectangle("fill",0,0,1280,720)
    elseif weather.mode == "rain" then
        love.graphics.setColor(0.6,0.6,1,0.4)
        for i=1,150 do
            love.graphics.line(love.math.random(1280), love.math.random(720), love.math.random(1280), love.math.random(720)+10)
        end
    elseif weather.mode == "fog" then
        love.graphics.setColor(1,1,1,0.2)
        love.graphics.rectangle("fill",0,0,1280,720)
    end
    love.graphics.setColor(1,1,1)
end
