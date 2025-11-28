local Cutscene = {
    active = false,
    steps = {},
    timer = 0,
    index = 1
}

function Cutscene.start(steps)
    Cutscene.active = true
    Cutscene.steps = steps
    Cutscene.timer = 0
    Cutscene.index = 1
end

function Cutscene.update(dt)
    if not Cutscene.active then return end

    local step = Cutscene.steps[Cutscene.index]
    if not step then
        Cutscene.active = false
        return
    end

    Cutscene.timer = Cutscene.timer + dt
    if step.update then step.update(dt) end

    if Cutscene.timer >= step.duration then
        Cutscene.index = Cutscene.index + 1
        Cutscene.timer = 0
    end
end

function Cutscene.draw()
    if not Cutscene.active then return end

    local step = Cutscene.steps[Cutscene.index]
    if step and step.draw then
        step.draw()
    end
end

return Cutscene
