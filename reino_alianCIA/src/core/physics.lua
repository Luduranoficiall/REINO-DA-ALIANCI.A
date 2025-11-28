local Physics = {}

Physics.gravity = 1200
Physics.friction = 8
Physics.maxFall = 900

function Physics.applyGravity(body, dt)
    body.vy = body.vy + Physics.gravity * dt
    if body.vy > Physics.maxFall then
        body.vy = Physics.maxFall
    end
end

function Physics.move(body, dt, world)
    -- Aplica movimento horizontal
    body.x = body.x + body.vx * dt
    -- Verificar colisão horizontal
    for _, block in ipairs(world.solid or {}) do
        if Physics.check(body, block) then
            if body.vx > 0 then body.x = block.x - body.w
            else body.x = block.x + block.w end
            body.vx = 0
        end
    end

    -- Aplica movimento vertical
    body.y = body.y + body.vy * dt
    body.onGround = false

    for _, block in ipairs(world.solid or {}) do
        if Physics.check(body, block) then
            if body.vy > 0 then
                body.y = block.y - body.h
                body.onGround = true
            else
                body.y = block.y + block.h
            end
            body.vy = 0
        end
    end
end

function Physics.check(a, b)
    return a.x < b.x + b.w and
           b.x < a.x + a.w and
           a.y < b.y + b.h and
           b.y < a.y + a.h
end

function Physics.applyFriction(body, dt)
    if body.onGround then
        body.vx = body.vx - body.vx * math.min(1, Physics.friction * dt)
    end
end

return Physics
