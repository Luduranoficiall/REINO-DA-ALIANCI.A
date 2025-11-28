skills = {
    list = {
        slash = { name="Corte Divino", dmg=30 },
        beam = { name="Raio de Luz", dmg=50 },
        purge = { name="Purificação", dmg=80 }
    }
}

function skills.use(name)
    local skill = skills.list[name]
    if not skill then return end

    local base = skill.dmg + companions.totalBonusAtk()
    return math.floor(base)
end
