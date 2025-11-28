achievements = {
    unlocked = {}
}

function achievements.unlock(name)
    achievements.unlocked[name] = true
end

function achievements.draw()
    local y = 300
    for name,_ in pairs(achievements.unlocked) do
        love.graphics.print("Conquista: " .. name, 950, y)
        y = y + 30
    end
end
