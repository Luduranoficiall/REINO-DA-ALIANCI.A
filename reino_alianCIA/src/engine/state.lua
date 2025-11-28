local State = { current = nil, list = {} }

function State.register(name, mod)
    State.list[name] = mod
end

function State.switch(name, ...)
    local next = State.list[name]
    if not next then
        error("Estado inexistente: " .. name)
    end

    State.current = next
    if State.current.load then
        State.current.load(...)
    end
end

function State.update(dt)
    if State.current and State.current.update then
        State.current.update(dt)
    end
end

function State.draw()
    if State.current and State.current.draw then
        State.current.draw()
    end
end

function State.keypressed(key)
    if State.current and State.current.keypressed then
        State.current.keypressed(key)
    end
end

return State
