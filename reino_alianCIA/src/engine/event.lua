local Event = { listeners = {} }

function Event.on(event, callback)
    if not Event.listeners[event] then
        Event.listeners[event] = {}
    end
    table.insert(Event.listeners[event], callback)
end

function Event.emit(event, ...)
    if Event.listeners[event] then
        for _, callback in ipairs(Event.listeners[event]) do
            callback(...)
        end
    end
end

return Event
