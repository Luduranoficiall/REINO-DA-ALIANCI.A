local Inventory = {}

Inventory.items = {}
Inventory.currency = 0

function Inventory.addItem(item)
    table.insert(Inventory.items, item)
end

function Inventory.addMoney(amount)
    Inventory.currency = Inventory.currency + amount
end

function Inventory.hasItem(name)
    for _,i in ipairs(Inventory.items) do
        if i.name == name then return true end
    end
    return false
end

return Inventory
