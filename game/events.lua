events = {}

function events.trigger(name)
    if name == "intro" then
        cutscene.start({
            "assets/cutscene/frame1.png",
            "assets/cutscene/frame2.png",
            "assets/cutscene/frame3.png"
        })
    elseif name == "boss_spawn" then
        dialog.start(2)
    end
end
