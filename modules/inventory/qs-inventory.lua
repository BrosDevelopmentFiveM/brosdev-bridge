local Inventory = {}

local function normalizeItem(item)
    if not item then return nil end
    return {
        name = item.name,
        label = item.label or item.name,
        count = item.amount or item.count or 0,
        slot = item.slot,
        metadata = item.info or item.metadata or {},
    }
end

if IsDuplicityVersion() then
    function Inventory.AddItem(src, item, count, metadata, slot)
        return exports['qs-inventory']:AddItem(src, item, count or 1, slot, metadata) == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        return exports['qs-inventory']:RemoveItem(src, item, count or 1, slot, metadata) == true
    end

    function Inventory.GetItemCount(src, item)
        return exports['qs-inventory']:GetItemTotalAmount(src, item) or 0
    end

    function Inventory.HasItem(src, item, count)
        return Inventory.GetItemCount(src, item) >= (count or 1)
    end

    function Inventory.GetItem(src, item)
        return normalizeItem(exports['qs-inventory']:GetItemByName(src, item))
    end

    function Inventory.GetItems(src)
        local items = exports['qs-inventory']:GetInventory(src) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count)
        return exports['qs-inventory']:CanCarryItem(src, item, count or 1) == true
    end

    function Inventory.RegisterStash(id, label, slots, weight)
        exports['qs-inventory']:RegisterStash(0, id, slots or 50, weight or 100000)
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata)
        return exports['qs-inventory']:AddItemIntoStash(stashId, item, count or 1, nil, metadata) == true
    end

    function Inventory.RemoveStashItem(stashId, item, count)
        return exports['qs-inventory']:RemoveItemIntoStash(stashId, item, count or 1) == true
    end

    function Inventory.GetStashItems(stashId)
        local items = exports['qs-inventory']:GetStashItems(stashId) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CreateUsableItem(item, cb)
        exports['qs-inventory']:CreateUsableItem(item, function(src, itemData)
            cb(src, normalizeItem(itemData))
        end)
    end

    function Inventory.GetItemLabel(item)
        local list = exports['qs-inventory']:GetItemList()
        return list and list[item] and list[item].label or item
    end
else
    function Inventory.OpenStash(id, data)
        TriggerServerEvent('inventory:server:OpenInventory', 'stash', id, {
            maxweight = data and data.weight or 100000,
            slots = data and data.slots or 50,
        })
        TriggerEvent('inventory:client:SetCurrentStash', id)
    end

    function Inventory.GetItemCount(item)
        return exports['qs-inventory']:Search(item) or 0
    end

    function Inventory.HasItem(item, count)
        return Inventory.GetItemCount(item) >= (count or 1)
    end

    function Inventory.GetItems()
        local items = exports['qs-inventory']:GetUserInventory() or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local list = exports['qs-inventory']:GetItemList()
        return list and list[item] and list[item].label or item
    end
end

return Inventory