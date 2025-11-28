local Tileset = {}
Tileset.__index = Tileset

function Tileset.new(imgPath, tileW, tileH)
    local self = setmetatable({}, Tileset)
    self.image = love.graphics.newImage(imgPath)
    self.tileW = tileW
    self.tileH = tileH
    self.quads = {}

    local imgW, imgH = self.image:getWidth(), self.image:getHeight()

    for y=0, imgH-tileH, tileH do
        for x=0, imgW-tileW, tileW do
            table.insert(self.quads,
                love.graphics.newQuad(x,y,tileW,tileH,imgW,imgH)
            )
        end
    end

    return self
end

function Tileset:drawTile(id, x, y)
    if self.quads[id] then
        love.graphics.draw(self.image, self.quads[id], x, y)
    end
end

return Tileset
