local Inventory = {}

local function normalizeItem(item)
    if not item then return nil end
    return {
        name = item.name,
        label = item.label or item.name,
        count = item.count or item.amount or 0,
        slot = item.slot,
        metadata = item.metadata or {},
    }
end

if IsDuplicityVersion() then
    local usableHandlers = {}
    local usableListening = false

    function Inventory.AddItem(src, item, count, metadata, slot)
        local ok = exports.ox_inventory:AddItem(src, item, count or 1, metadata, slot)
        return ok == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        local ok = exports.ox_inventory:RemoveItem(src, item, count or 1, metadata, slot)
        return ok == true
    end

    function Inventory.GetItemCount(src, item, metadata)
        return exports.ox_inventory:GetItemCount(src, item, metadata, false) or 0
    end

    function Inventory.HasItem(src, item, count, metadata)
        return Inventory.GetItemCount(src, item, metadata) >= (count or 1)
    end

    function Inventory.GetItem(src, item, metadata)
        local data = exports.ox_inventory:GetSlotWithItem(src, item, metadata, false)
        if not data or (data.count or data.amount or 0) <= 0 then return nil end
        return normalizeItem(data)
    end

    function Inventory.GetItems(src)
        local items = exports.ox_inventory:GetInventoryItems(src) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count, metadata)
        return exports.ox_inventory:CanCarryItem(src, item, count or 1, metadata) == true
    end

    function Inventory.RegisterStash(id, label, slots, weight, owner)
        exports.ox_inventory:RegisterStash(id, label or id, slots or 50, weight or 100000, owner)
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata, slot)
        return exports.ox_inventory:AddItem(stashId, item, count or 1, metadata, slot) == true
    end

    function Inventory.RemoveStashItem(stashId, item, count, metadata, slot)
        return exports.ox_inventory:RemoveItem(stashId, item, count or 1, metadata, slot) == true
    end

    function Inventory.GetStashItems(stashId)
        local items = exports.ox_inventory:GetInventoryItems(stashId) or {}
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
            AddEventHandler('ox_inventory:usedItem', function(playerId, name, slotId, metadata)
                local fn = usableHandlers[name]
                if fn then
                    fn(playerId, { name = name, slot = slotId, metadata = metadata or {} })
                end
            end)
        end
    end

    function Inventory.GetItemLabel(item)
        local data = exports.ox_inventory:Items(item)
        return data and data.label or item
    end
else
    function Inventory.OpenStash(id)
        exports.ox_inventory:openInventory('stash', id)
    end

    function Inventory.GetItemCount(item, metadata)
        return exports.ox_inventory:GetItemCount(item, metadata, false) or 0
    end

    function Inventory.HasItem(item, count, metadata)
        return Inventory.GetItemCount(item, metadata) >= (count or 1)
    end

    function Inventory.GetItems()
        local items = exports.ox_inventory:GetPlayerItems() or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local data = exports.ox_inventory:Items(item)
        return data and data.label or item
    end
end

return Inventory