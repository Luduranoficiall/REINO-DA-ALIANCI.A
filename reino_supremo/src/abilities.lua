local Abilities = {}

Abilities.list = {
    double_jump = { unlocked = false },
    dash = { unlocked = false, cooldown = 0.6, timer = 0 },
    slam = { unlocked = false },
    infinity_burst = { unlocked = false, cooldown = 2.0, timer = 0 },
    shield = { unlocked = false, duration = 3, active=false, timer=0 },
    speed = { unlocked = false }
}

function Abilities.update(dt)
    for _,ab in pairs(Abilities.list) do
        if ab.timer then
            ab.timer = math.max(0, ab.timer - dt)
        end
    end
end

function Abilities.unlock(ability)
    Abilities.list[ability].unlocked = true
end

return Abilities
