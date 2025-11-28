boss_titanio = {
    name="O GIGANTE IMORTAL",
    hp=9000,
    attack=200,
    defense=120,
    special="Punho do Infinito"
}

function boss_titanio.trigger()
    battle.enemy = boss_titanio
    gameState = "battle"
end
