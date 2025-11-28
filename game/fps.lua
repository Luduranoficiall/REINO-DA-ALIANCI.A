-- fps.lua
fps = {}

function fps.draw()
    love.graphics.setColor(0,1,0)
    love.graphics.print("FPS: " .. tostring(love.timer.getFPS()), 20, 100)
    love.graphics.setColor(1,1,1)
end
