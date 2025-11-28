quests = {
    active = {},
    completed = {}
}

function quests.start(id, name, req, rewardXP, rewardGold)
    quests.active[id] = {
        name = name,
        req = req,
        progress = 0,
        rewardXP = rewardXP,
        rewardGold = rewardGold
    }
end

function quests.updateProgress(id)
    local q = quests.active[id]
    q.progress = q.progress + 1
    if q.progress >= q.req then
        player.addXP(q.rewardXP)
        player.gold = player.gold + q.rewardGold
        quests.completed[id] = quests.active[id]
        quests.active[id] = nil
    end
end

function quests.draw()
    local y = 100
    for id,q in pairs(quests.active) do
        love.graphics.print(q.name .. " (" .. q.progress .. "/" .. q.req .. ")", 900, y)
        y = y + 30
    end
end
