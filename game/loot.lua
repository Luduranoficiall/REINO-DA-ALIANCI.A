loot = {}

function loot.roll()
    local chance = love.math.random(1,100)
    if chance <= 60 then
        return items.common[love.math.random(#items.common)]
    elseif chance <= 90 then
        return items.rare[love.math.random(#items.rare)]
    else
        return items.epic[love.math.random(#items.epic)]
    end
end
