bosses = {}

function bosses.get(worldID)
    return {
        name = "Guardião Supremo do Mundo " .. worldID,
        hp = 180 + (worldID * 40),
        maxHP = 180 + (worldID * 40),
        attack = 25 + (worldID * 5),
        defense = 10 + (worldID * 2),
        rewardXP = 200 + (worldID * 20),
        rewardGold = 100 + (worldID * 10)
    }
end
