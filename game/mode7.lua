mode7 = {}

function mode7.drawFake3D()
    love.graphics.setColor(0.1,0.1,0.1)
    love.graphics.rectangle("fill",0,360,1280,360)

    for y=0,360 do
        local scale = 1 + (y/360)*4
        love.graphics.setColor(1,1,1,1-(y/360))
        love.graphics.draw(tilemap.tileset, 0, 360+y*scale, 0, scale, 1)
    end

    love.graphics.setColor(1,1,1)
end
