tilemap = {
    tileset = nil,
    quads = {},
    map = {},
    tileSize = 48,
    width = 40,
    height = 20
}

function tilemap.load()
    tilemap.tileset = love.graphics.newImage("assets/tiles/tileset.png")

    local ts = tilemap.tileSize
    local imgW = tilemap.tileset:getWidth()
    local imgH = tilemap.tileset:getHeight()

    for y = 0, imgH / ts - 1 do
        for x = 0, imgW / ts - 1 do
            table.insert(tilemap.quads, love.graphics.newQuad(x*ts, y*ts, ts, ts, imgW, imgH))
        end
    end

    for y = 1, tilemap.height do
        tilemap.map[y] = {}
        for x = 1, tilemap.width do
            tilemap.map[y][x] = love.math.random(1, #tilemap.quads)
        end
    end
end

function tilemap.draw()
    for y = 1, tilemap.height do
        for x = 1, tilemap.width do
            love.graphics.draw(tilemap.tileset, tilemap.quads[tilemap.map[y][x]], (x-1)*tilemap.tileSize, (y-1)*tilemap.tileSize)
        end
    end
end
