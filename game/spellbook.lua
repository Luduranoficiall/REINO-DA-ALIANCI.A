spellbook = {
    spells = {
        heal = { name="Luz Curativa", heal=60 },
        smite = { name="Golpe Celestial", dmg=100 },
        shield = { name="Escudo Divino", def=10, duration=5 }
    }
}

function spellbook.cast(name)
    local s = spellbook.spells[name]
    if not s then return end

    if s.heal then player.heal(s.heal) end
    if s.dmg then battle.enemy.hp = battle.enemy.hp - s.dmg end
    if s.def then player.defense = player.defense + s.def end
end
