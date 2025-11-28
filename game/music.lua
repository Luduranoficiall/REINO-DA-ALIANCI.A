music = {}

function music.load()
    music.theme = love.audio.newSource("assets/music/theme.ogg", "stream")
    music.battle = love.audio.newSource("assets/music/battle.ogg", "stream")
    music.explore = love.audio.newSource("assets/music/explore.ogg", "stream")

    music.theme:setLooping(true)
    music.battle:setLooping(true)
    music.explore:setLooping(true)

    music.theme:play()
end

function music.switch(track)
    music.theme:stop()
    music.battle:stop()
    music.explore:stop()

    if track == "battle" then music.battle:play()
    elseif track == "explore" then music.explore:play()
    else music.theme:play()
    end
end
