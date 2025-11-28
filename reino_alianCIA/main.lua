local Autoload = require("src.engine.autoload")
local State = require("src.engine.state")

function love.load()
    Autoload.init()
    State.switch("menu")
end

function love.update(dt)
    State.update(dt)
end

function love.draw()
    State.draw()
end

function love.keypressed(key)
    State.keypressed(key)
end
