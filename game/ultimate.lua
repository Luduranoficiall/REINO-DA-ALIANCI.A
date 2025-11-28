ultimate = {
    ready = false,
    charge = 0,
    maxCharge = 100
}

function ultimate.update(dt)
    if ultimate.charge >= ultimate.maxCharge then
        ultimate.ready = true
    end
end

function ultimate.use()
    if not ultimate.ready then return end

    battle.enemy.hp = battle.enemy.hp - 300
    ultimate.charge = 0
    ultimate.ready = false
end
