local Difficulty = {
    mode = "normal",
    list = {
        easy =  { playerHP=10, enemyDMG=0.5, bossDMG=0.7 },
        normal ={ playerHP=6, enemyDMG=1.0, bossDMG=1.0 },
        hard =  { playerHP=4, enemyDMG=1.5, bossDMG=1.5 },
        foda =  { playerHP=3, enemyDMG=2.0, bossDMG=2.0 },
        lendario={ playerHP=1, enemyDMG=3.0, bossDMG=3.0 },
        insano = { playerHP=1, enemyDMG=4.0, bossDMG=5.0 }
    }
}

function Difficulty.setMode(mode)
    Difficulty.mode = mode
end

function Difficulty.apply(player, enemy, boss)
    local m = Difficulty.list[Difficulty.mode]
    if player then player.hp = m.playerHP end
    if enemy then enemy.dmg = m.enemyDMG end
    if boss then boss.dmg = m.bossDMG end
end

return Difficulty
