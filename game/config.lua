config = {}

function config.load()
    love.window.setMode(1280, 720)
    love.window.setTitle("REINO DA ALIANCI.A - VINEL AAA")
    config.debug = false

    config.colors = {
        primary = {0.6, 0.4, 1},
        danger = {1, 0.2, 0.2},
        success = {0.3, 1, 0.4},
        bg = {0.05, 0.05, 0.07}
    }

    config.font = love.graphics.newFont("assets/ui/font.ttf", 26)
    love.graphics.setFont(config.font)
end
