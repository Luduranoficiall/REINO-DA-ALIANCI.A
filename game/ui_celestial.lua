ui_celestial = {}

function ui_celestial.drawBorder()
    love.graphics.setColor(1,1,1,0.3)
    love.graphics.rectangle("line", 10, 10, 1260, 700)
    love.graphics.rectangle("line", 20, 20, 1240, 680)
    love.graphics.setColor(1,1,1)
end
