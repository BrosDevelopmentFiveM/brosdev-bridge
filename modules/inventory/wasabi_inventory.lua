local Inventory = {}

local function normalizeItem(item)
    if not item then return nil end
    return {
        name = item.name,
        label = item.label or item.name,
        count = item.count or item.amount or 0,
        slot = item.slot,
        metadata = item.metadata or item.info or {},
    }
end

if IsDuplicityVersion() then
    local usableHandlers = {}
    local usableListening = false

    function Inventory.AddItem(src, item, count, metadata, slot)
        return exports.wasabi_inventory:AddItem(src, item, count or 1, metadata, slot) == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        return exports.wasabi_inventory:RemoveItem(src, item, count or 1, metadata, slot) == true
    end

    function Inventory.GetItemCount(src, item, metadata)
        return exports.wasabi_inventory:GetItemCount(src, item, metadata, true) or 0
    end

    function Inventory.HasItem(src, item, count, metadata)
        return Inventory.GetItemCount(src, item, metadata) >= (count or 1)
    end

    function Inventory.GetItem(src, item, metadata)
        local data = exports.wasabi_inventory:GetItem(src, item, metadata, false)
        if not data then return nil end
        if data[1] then return normalizeItem(data[1]) end
        return normalizeItem(data)
    end

    function Inventory.GetItems(src)
        local items = exports.wasabi_inventory:GetInventoryItems(src) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count, metadata)
        return exports.wasabi_inventory:CanCarryItem(src, item, count or 1, metadata) == true
    end

    function Inventory.RegisterStash(id, label, slots, weight, owner)
        exports.wasabi_inventory:RegisterStash(id, label or id, slots or 50, weight or 100000, owner)
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata, slot)
        return exports.wasabi_inventory:AddItem(stashId, item, count or 1, metadata, slot) == true
    end

    function Inventory.RemoveStashItem(stashId, item, count, metadata, slot)
        return exports.wasabi_inventory:RemoveItem(stashId, item, count or 1, metadata, slot) == true
    end

    function Inventory.GetStashItems(stashId)
        local items = exports.wasabi_inventory:GetInventoryItems(stashId) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CreateUsableItem(item, cb)
        usableHandlers[item] = cb
        if not usableListening then
            usableListening = true
            AddEventHandler('wasabi_inventory:usedItem', function(playerId, name, slotId, metadata)
                local fn = usableHandlers[name]
                if fn then
                    fn(playerId, { name = name, slot = slotId, metadata = metadata or {} })
                end
            end)
        end
    end

    function Inventory.GetItemLabel(item)
        local data = exports.wasabi_inventory:Items(item)
        return data and data.label or item
    end
else
    function Inventory.OpenStash(id)
        exports.wasabi_inventory:openInventory('stash', id)
    end

    function Inventory.GetItemCount(item, metadata)
        return exports.wasabi_inventory:GetItemCount(item, metadata, true) or 0
    end

    function Inventory.HasItem(item, count, metadata)
        return Inventory.GetItemCount(item, metadata) >= (count or 1)
    end

    function Inventory.GetItems()
        local items = exports.wasabi_inventory:GetPlayerItems() or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local data = exports.wasabi_inventory:Items(item)
        return data and data.label or item
    end
end

return Inventory