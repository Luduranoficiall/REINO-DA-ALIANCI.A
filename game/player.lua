player.x = 640
player.y = 360


player = {
    name = "Líder",
    level = 1,
    xp = 0,
    nextLevel = 100,
    hp = 100,
    maxHP = 100,
    attack = 10,
    defense = 5,
    gold = 0,
    inventory = {},
    skills = {},
    allSkills = {
        { name = "Regeneração", level = 2, desc = "Recupera 5 HP por turno." },
        { name = "Ataque Duplo", level = 4, desc = "Ataca duas vezes em um turno." },
        { name = "Defesa Extra", level = 6, desc = "+5 de defesa permanente." },
        { name = "Crítico", level = 8, desc = "Chance de causar dano crítico." }
    }
}


function player.load()
end



function player.addXP(amount)
    player.xp = player.xp + amount

    while player.xp >= player.nextLevel do
        player.xp = player.xp - player.nextLevel
        player.level = player.level + 1

        player.maxHP = player.maxHP + 25
        player.hp = player.maxHP

        player.attack = player.attack + 6
        player.defense = player.defense + 3

        player.nextLevel = math.floor(player.nextLevel * 1.5)

        player.unlockSkills()
        if marido and marido.checkEvolution then marido.checkEvolution(player.level) end
        if utils and utils.playSound then utils.playSound("levelup") end
        if particles and particles.emitBurst then particles.emitBurst(400, 200, 60) end
        if save and save.saveGame then save.saveGame() end
    end
    if player.level >= 100 then
        player.class = "Deus da Aliança"
        player.attack = player.attack + 100
        player.defense = player.defense + 100
        player.maxHP = player.maxHP + 1000
    end
end
function player.takeDamage(amount)
    player.hp = math.max(0, player.hp - amount)
end

function player.heal(amount)
    player.hp = math.min(player.maxHP, player.hp + amount)
end

function player.unlockSkills()
    for _, skill in ipairs(player.allSkills) do
        if player.level >= skill.level and not player.hasSkill(skill.name) then
            table.insert(player.skills, skill)
        end
    end
end

function player.hasSkill(skillName)
    for _, s in ipairs(player.skills) do
        if s.name == skillName then return true end
    end
    return false
end

function player.addItem(item)
    table.insert(player.inventory, item)
    if utils and utils.playSound then utils.playSound("collect") end
    if particles and particles.emitBurst then particles.emitBurst(420, 120, 20) end
    if save and save.saveGame then save.saveGame() end
end

function player.removeItem(item)
    for i, v in ipairs(player.inventory) do
        if v == item then
            table.remove(player.inventory, i)
            if save and save.saveGame then save.saveGame() end
            break
        end
    end
end


function player.listInventory()
    return player.inventory
end

function player.listSkills()
    return player.skills
end
