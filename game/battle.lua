battle = {
    mode = "normal",
    turn = "player",
    enemy = nil,
    boss = false
}

function battle.start(worldID, phaseID, isBoss)
    gameState = "battle"
    battle.turn = "player"
    battle.boss = isBoss

    if isBoss then
        battle.enemy = bosses.get(worldID)
    else
        battle.enemy = enemy.create(worldID, phaseID)
    end
end

local function playerAttack()
    local dmg = math.max(1, player.attack - battle.enemy.defense)
    dmg = marido.applyBonusAttack(dmg)
    battle.enemy.hp = battle.enemy.hp - dmg    
    combat_effects.flash("enemy")
    if ultimate then ultimate.charge = ultimate.charge + 10 end
end

local function enemyAttack()
    local dmg = math.max(1, battle.enemy.attack - player.defense)
    player.takeDamage(dmg)
    combat_effects.flash("player")
end

function battle.update(dt)
    combat_effects.update(dt)

    if battle.enemy.hp <= 0 then
        player.addXP(battle.enemy.xp or battle.enemy.rewardXP)
        player.gold = player.gold + (battle.enemy.gold or battle.enemy.rewardGold)
        gameState = "fase"
        return
    end

    if player.hp <= 0 then
        player.hp = player.maxHP
        gameState = "mapa"
        return
    end
end

function battle.draw()
    love.graphics.printf("BATALHA!", 0, 40, 1280, "center")

    love.graphics.print("VOCÊ", 100, 150)
    love.graphics.print("HP: " .. player.hp .. "/" .. player.maxHP, 100, 180)

    love.graphics.print(battle.enemy.name, 900, 150)
    love.graphics.print("HP: " .. battle.enemy.hp .. "/" .. battle.enemy.maxHP, 900, 180)

    -- Botões
    love.graphics.rectangle("line", 200, 600, 200, 60)
    love.graphics.print("ATACAR (1)", 240, 620)

    love.graphics.rectangle("line", 500, 600, 200, 60)
    love.graphics.print("DEFENDER (2)", 540, 620)

    love.graphics.rectangle("line", 800, 600, 200, 60)
    love.graphics.print("CURAR (3)", 850, 620)

    combat_effects.draw()
end

function love.keypressed(key)
    if gameState ~= "battle" then return end

    if key == "1" then
        playerAttack()
        enemyAttack()

    elseif key == "2" then
        player.defense = player.defense + 4
        enemyAttack()
        player.defense = player.defense - 4

    elseif key == "3" then
        player.heal(30)
        enemyAttack()
    end
end
