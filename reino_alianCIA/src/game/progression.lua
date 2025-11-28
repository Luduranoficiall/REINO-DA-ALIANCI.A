local Progression = {
    world = 1,
    bossDefeated = false,
    unlocked11 = false,
    unlocked12 = false
}

function Progression.reset()
    Progression.world = 1
    Progression.bossDefeated = false
    Progression.unlocked11 = false
    Progression.unlocked12 = false
end

function Progression.onBossDefeated()
    Progression.bossDefeated = true
    Progression.unlocked11 = true  -- libera DLC 1
end

function Progression.onFinalSecret()
    Progression.unlocked12 = true
end

return Progression
