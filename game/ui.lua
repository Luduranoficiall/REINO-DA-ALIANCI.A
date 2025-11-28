ui = {}

selectedWorld = nil

function ui.load()
    font = love.graphics.newFont(22)
    love.graphics.setFont(font)
end

-- MENU
function ui.drawMenu()
    love.graphics.printf("REINO DA ALIANCI.A", 0, 100, love.graphics.getWidth(), "center")
    love.graphics.printf("[CLIQUE PARA ENTRAR]", 0, 200, love.graphics.getWidth(), "center")
end

function ui.updateMenu(dt) end
function ui.mousePressed(x,y,button)
    if gameState == "menu" then gameState = "mapa" end
end

-- MAPA
function ui.drawMap()
    love.graphics.printf("MAPA DO REINO", 0, 40, love.graphics.getWidth(), "center")

    local y = 120
    for i,world in ipairs(worlds) do
        local status = (player.level >= world.required) and "LIBERADO" or "BLOQUEADO"
        love.graphics.print(i .. ". " .. world.name .. " (" .. status .. ")", 80, y)
        y = y + 40
    end

    love.graphics.print("Clique no número do mundo para entrar.", 80, y + 20)
end

function ui.updateMap(dt) end

function ui.mousePressed(x,y,button)
    if gameState == "menu" then 
        gameState = "mapa"
        return
    end

    if gameState == "mapa" then
        -- Aqui você pode adicionar lógica para selecionar o mundo
    end
end

-- FASES
function ui.drawFases()
    local w = worlds[selectedWorld]
    love.graphics.printf("FASES DO MUNDO: " .. w.name, 0, 40, love.graphics.getWidth(), "center")

    local y = 120
    for i,phase in ipairs(w.phases) do
        local quest = phase.quest
        local questStr = ""
        if quest then
            local statusStr = "[?]"
            if quest.status == "nao_iniciada" then statusStr = "[Não iniciada]"
            elseif quest.status == "em_andamento" then statusStr = "[Em andamento]"
            elseif quest.status == "completa" then statusStr = "[Completa]" end
            questStr = " | Missão: " .. quest.description .. " " .. statusStr
        end
        love.graphics.print(i .. ". " .. phase.name .. " (XP: " .. phase.xp .. ")" .. questStr, 80, y)
        y = y + 40
    end
end

function ui.updateFases(dt) end

-- HUD
function ui.drawHUD()
    love.graphics.print("Nível: " .. player.level, 20, 20)
    love.graphics.print("XP: " .. player.xp .. "/" .. player.nextLevel, 20, 50)
    love.graphics.print("Companheiro: " .. marido.name .. " (Nível: " .. (marido.level or 1) .. ")", 20, 80)
    love.graphics.print("Bônus XP: +" .. (marido.bonusXP or 0), 40, 100)
    love.graphics.print("Buff Ataque: x" .. string.format("%.2f", marido.loveBoost or 1), 40, 120)
    love.graphics.setColor(0.6, 0.4, 1)
    love.graphics.print("\"" .. (marido.currentMsg or "") .. "\"", 40, 140)
    love.graphics.setColor(1,1,1)
    -- Inventário
    love.graphics.print("Inventário:", 20, 170)
    local inv = player.listInventory()
    for i, item in ipairs(inv) do
        love.graphics.print("- " .. item, 40, 170 + i * 20)
    end
    -- Habilidades
    local skills = player.listSkills and player.listSkills() or {}
    love.graphics.print("Habilidades:", 20, 200 + #inv * 20)
    for i, skill in ipairs(skills) do
        love.graphics.print("- " .. skill.name .. ": " .. skill.desc, 40, 200 + #inv * 20 + i * 20)
    end
end
