companions = {
    active = { "Marido" },
    stats = {
        ["Marido"] = { level = 1, bonusAtk = 3, bonusXP = 10 },
        ["Guardião Azul"] = { level = 1, bonusAtk = 2, bonusXP = 5 },
        ["Lobo Dourado"] = { level = 1, bonusAtk = 4, bonusXP = 7 }
    }
}

function companions.add(name)
    if not companions.stats[name] then return end
    table.insert(companions.active, name)
end

function companions.totalBonusAtk()
    local atk = 0
    for _,c in ipairs(companions.active) do
        atk = atk + companions.stats[c].bonusAtk
    end
    return atk
end

function companions.totalBonusXP()
    local xp = 0
    for _,c in ipairs(companions.active) do
        xp = xp + companions.stats[c].bonusXP
    end
    return xp
end
