-- loading.lua
loading = {
    time = 0,
    duration = 2, -- 2 segundos
    done = false
}

function loading.update(dt)
    loading.time = loading.time + dt
    if loading.time >= loading.duration then
        loading.done = true
        if scenes and scenes.goto then
            scenes.goto("title")
        end
    end
end

function loading.draw()
    love.graphics.setColor(1,1,1)
    love.graphics.printf("CARREGANDO...", 0, 360, 1280, "center")

    local percent = loading.time / loading.duration
    love.graphics.rectangle("line", 340, 420, 600, 30)
    love.graphics.rectangle("fill", 340, 420, 600 * percent, 30)
end
