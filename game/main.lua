require("multiplayer")
require("mode7")
require("boss_inferno")
require("trailer")
-- ===========================================
-- REINO DA ALIANCI.A — PREMIUM RPG (Lua)
-- ===========================================





require("config")
require("player")
require("marido")
require("worlds")
require("phases")
require("ui")
require("save")
require("particles")
require("utils")
require("loading")
require("apresentacao")

require("fps")
require("weather")
require("portals")
require("skills")
require("spellbook")
require("ultimate")
require("pets")
require("boss_eclipse")
require("relics")
require("ui_celestial")
require("class_arcanjo")
local story = require("story")

gameState = "apresentacao"  -- apresentacao, loading, title, menu, story, mapa, fases

function love.load()
    multiplayer.connect("Jogador_1")
    multiplayer.connect("Jogador_2")
    multiplayer.connect("Jogador_3")
    config.load()
    particles.load()
    ui.load()
    player.load()
    marido.load()
    worlds.load()
    save.loadGame()
    if scenes and scenes.goto then
        scenes.goto("apresentacao")
    else
        gameState = "apresentacao"
    end
end

function love.update(dt)
    particles.update(dt)
    weather.update(dt)
    if portals and portals.update then portals.update(dt) end
    if ultimate and ultimate.update then ultimate.update(dt) end
    if gameState == "apresentacao" then
        apresentacao.update(dt)
    elseif gameState == "loading" then
        loading.update(dt)
    elseif gameState == "title" and title and title.update then
        title.update(dt)
    elseif gameState == "story" then
        story.update(dt)
    elseif gameState == "menu" then
        ui.updateMenu(dt)
    elseif gameState == "mapa" then
        ui.updateMap(dt)
    elseif gameState == "fases" then
        ui.updateFases(dt)
    end
end

    weather.draw()
    if portals and portals.draw then portals.draw() end
    if mode7 and mode7.drawFake3D then mode7.drawFake3D() end
    if multiplayer and multiplayer.draw then multiplayer.draw() end
    if gameState == "apresentacao" then
        apresentacao.draw()
    elseif gameState == "loading" then
        loading.draw()
    elseif gameState == "title" and title and title.draw then
        title.draw()
    elseif gameState == "story" then
        story.draw()
    elseif gameState == "menu" then
        ui.drawMenu()
    elseif gameState == "mapa" then
        ui.drawMap()
    elseif gameState == "fases" then
        ui.drawFases()
    end

    ui.drawHUD()
    particles.draw()
    if fps and fps.draw then fps.draw() end
    if ui_celestial and ui_celestial.drawBorder then ui_celestial.drawBorder() end
end


function love.keypressed(key)
    if gameState == "story" then
        story.keyPressed(key)
    else
        if ui.keyPressed then ui.keyPressed(key) end
    end
end

function love.mousepressed(x,y,button)
    ui.mousePressed(x,y,button)
end
