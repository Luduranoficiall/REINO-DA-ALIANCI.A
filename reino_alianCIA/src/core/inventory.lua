local Inventory = {
    items = {}
}

function Inventory:add(item)
    table.insert(self.items, item)
end

function Inventory:has(item)
    for _, v in ipairs(self.items) do
        if v == item then return true end
    end
    return false
end

return Inventory
