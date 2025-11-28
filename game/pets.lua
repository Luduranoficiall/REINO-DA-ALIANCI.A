pets = {
    active = nil,
    list = {
        wolf = { name="Lobo Branco", atk=6 },
        phoenix = { name="Fênix Dourada", atk=12, revive=true }
    }
}

function pets.set(name)
    pets.active = pets.list[name]
end

function pets.getBonus()
    return pets.active and pets.active.atk or 0
end
