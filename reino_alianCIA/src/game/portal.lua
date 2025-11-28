local Portal = {}
Portal.__index = Portal

function Portal.new(x, y, w, h, targetWorld)
    return setmetatable({
        x=x, y=y, w=w, h=h, targetWorld=targetWorld
    }, Portal)
end

function Portal:check(player)
    if player.x + player.w > self.x and
       player.x < self.x + self.w and
       player.y + player.h > self.y and
       player.y < self.y + self.h then
        return true
    end
    return false
end

function Portal:draw()
    love.graphics.setColor(0.6,0.2,1,0.5)
    love.graphics.rectangle("fill", self.x, self.y, self.w, self.h)
    love.graphics.setColor(1,1,1)
end

return Portal
