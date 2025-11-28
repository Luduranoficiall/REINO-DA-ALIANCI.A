audio = {}

function audio.load()
    audio.hit = love.audio.newSource("assets/sounds/hit.wav", "static")
    audio.confirm = love.audio.newSource("assets/sounds/confirm.wav", "static")
    audio.dialog = love.audio.newSource("assets/sounds/dialog.wav", "static")
end

function audio.play(sound)
    love.audio.play(audio[sound])
end
