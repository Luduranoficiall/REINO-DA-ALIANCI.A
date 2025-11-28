
marido = {
    name = "Marido",
    level = 1,
    bonusXP = 10,
    companion = true,
    loveBoost = 1.10, -- buff de 10% no ataque do jogador
    evolutions = {
        { level = 1, bonusXP = 10, loveBoost = 1.10, msg = "Sempre ao seu lado!" },
        { level = 5, bonusXP = 20, loveBoost = 1.20, msg = "Juntos somos mais fortes!" },
        { level = 10, bonusXP = 35, loveBoost = 1.35, msg = "Nada pode nos parar!" },
        { level = 15, bonusXP = 50, loveBoost = 1.50, msg = "Amor supremo desbloqueado!" }
    },
    currentMsg = "Sempre ao seu lado!"
}


function marido.load()
    marido.checkEvolution(player.level or 1)
end

function marido.checkEvolution(playerLevel)
    local evo = marido.evolutions[1]
    for i = #marido.evolutions, 1, -1 do
        if playerLevel >= marido.evolutions[i].level then
            evo = marido.evolutions[i]
            break
        end
    end
    if marido.level ~= evo.level then
        marido.level = evo.level
        marido.bonusXP = evo.bonusXP
        marido.loveBoost = evo.loveBoost
        marido.currentMsg = evo.msg
        if utils and utils.playSound then utils.playSound("complete") end
        if particles and particles.emitBurst then particles.emitBurst(600, 80, 40) end
    end
end


function marido.applyBonusAttack(damage)
    return damage * marido.loveBoost
end


function marido.bonus()
    return marido.bonusXP
end
