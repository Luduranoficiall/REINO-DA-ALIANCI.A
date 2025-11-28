local Cutscene = {}

Cutscene.active = false
Cutscene.timer = 0
Cutscene.sequence = {}
Cutscene.current = 1

function Cutscene.start(seq)
    Cutscene.active = true
    Cutscene.sequence = seq
    Cutscene.current = 1
    Cutscene.timer = 0
end

function Cutscene.update(dt)
    if not Cutscene.active then return end
    Cutscene.timer = Cutscene.timer + dt

    if Cutscene.timer >= Cutscene.sequence[Cutscene.current].duration then
        Cutscene.current = Cutscene.current + 1
        Cutscene.timer = 0

        if Cutscene.current > #Cutscene.sequence then
            Cutscene.active = false
        end
    end
end

function Cutscene.draw()
    if not Cutscene.active then return end

    local step = Cutscene.sequence[Cutscene.current]
    if step.draw then step.draw() end
end

return Cutscene
