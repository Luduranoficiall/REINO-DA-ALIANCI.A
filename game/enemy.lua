enemy = {}

function enemy.create(worldID, phaseID)
    return {
        name = "Criatura da Fase " .. phaseID,
        hp = 50 + worldID * 15,
        maxHP = 50 + worldID * 15,
        attack = 8 + worldID * 2,
        defense = 4 + worldID,
        xp = 40 + worldID * 5,
        gold = 10 + worldID * 2
    }
end
