net = { ws=nil, players={} }

function net.connect()
    net.ws = WebSocket("ws://localhost:8080")

    net.ws:on_message(function(msg)
        local data = json.decode(msg)

        if data.type == "players" then
            net.players = data.players
        end
    end)
end

function net.update()
    if not net.ws then return end

    net.ws:send(json.encode({
        type="update",
        x=player.x,
        y=player.y,
        level=player.level
    }))
end

function net.draw()
    -- desenhar outros jogadores
    for id,p in pairs(net.players) do
        if id ~= "you" then
            love.graphics.setColor(0,1,0)
            love.graphics.circle("fill", p.x, p.y, 14)
            love.graphics.setColor(1,1,1)
            love.graphics.print("P."..id.." (Lv."..p.level..")", p.x-20, p.y-30)
        end
    end
end
