boss_inferno = {
    name="DEMONION - Rei do Fogo Eterno",
    hp=6000,
    attack=150,
    defense=80,
    phase=1
}

function boss_inferno.trigger()
    battle.enemy = boss_inferno
    gameState="battle"
end
