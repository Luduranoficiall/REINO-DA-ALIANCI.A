debug = { enabled = false }

function debug.draw()
    if not debug.enabled then return end
    love.graphics.print("DEBUG ATIVO", 20, 680)
    love.graphics.print("Posição: "..player.x..","..player.y, 20, 650)
    love.graphics.print("Estado: "..gameState, 20, 620)
end
