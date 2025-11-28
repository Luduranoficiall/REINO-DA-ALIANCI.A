class_arcanjo = {
    name = "Arcanjo da Aliança",
    bonusAttack = 15,
    bonusDefense = 10,
    bonusHP = 200,
    skillMultiplier = 1.25
}

function class_arcanjo.apply()
    player.attack = player.attack + class_arcanjo.bonusAttack
    player.defense = player.defense + class_arcanjo.bonusDefense
    player.maxHP = player.maxHP + class_arcanjo.bonusHP
    player.hp = player.maxHP
end
