local Difficulty = {}

Difficulty.modes = {
    easy =   { hp=8, enemySpeed=0.7, damage=0.5, jumps=2 },
    normal = { hp=5, enemySpeed=1.0, damage=1.0, jumps=2 },
    hard =   { hp=4, enemySpeed=1.3, damage=1.5, jumps=2 },
    insane = { hp=1, enemySpeed=2.0, damage=2.5, jumps=3 },
    foda =   { hp=3, enemySpeed=1.7, damage=2.0, jumps=3 },
    lendario= { hp=1, enemySpeed=3.0, damage=3.0, jumps=3 },
}

Difficulty.current = "normal"
Difficulty.stats = Difficulty.modes[Difficulty.current]

return Difficulty
