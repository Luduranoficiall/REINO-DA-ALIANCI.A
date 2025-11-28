shop = {
    items = {
        { name="Poção de Vida", price=20 },
        { name="Espada de Safira", price=150 },
        { name="Skin Azul", price=80, skin="azul" },
        { name="Skin Ouro", price=150, skin="ouro" }
    },
    open = false
}

function shop.toggle()
    shop.open = not shop.open
end

function shop.draw()
    if not shop.open then return end

    love.graphics.setColor(0,0,0,0.8)
    love.graphics.rectangle("fill", 200, 100, 880, 520)
    love.graphics.setColor(1,1,1)

    love.graphics.printf("LOJA", 0, 120, 1280, "center")

    local y = 200
    for i,item in ipairs(shop.items) do
        love.graphics.print(item.name .. " - " .. item.price .. " ouro", 260, y)
        y = y + 40
    end
end

function shop.mousePressed(x,y,button)
    if not shop.open then return end

    local y = 200
    for i,item in ipairs(shop.items) do
        if y < y+40 then
            if player.gold >= item.price then
                player.gold = player.gold - item.price
                if item.skin then
                    skins.set(item.skin)
                else
                    inventory.add(item.name)
                end
            end
        end
        y = y + 40
    end
end
