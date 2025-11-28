trailer = {
    frames = {
        "assets/cutscene/trailer1.png",
        "assets/cutscene/trailer2.png",
        "assets/cutscene/trailer3.png",
        "assets/cutscene/trailer4.png"
    },
    index=1,
    timer=0,
    duration=2
}

function trailer.start()
    scenes.goto("cutscene")
    cutscene.start(trailer.frames)
end
