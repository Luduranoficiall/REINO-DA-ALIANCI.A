boss_eclipse = {
    name = "Senhor do Eclipse",
    hp = 3000,
    attack = 85,
    defense = 40,
    ultimatePhase = false
}

function boss_eclipse.trigger()
    battle.enemy = boss_eclipse
    gameState = "battle"
end
