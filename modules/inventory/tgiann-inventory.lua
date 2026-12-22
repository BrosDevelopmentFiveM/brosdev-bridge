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
    RegisterNetEvent(('brosdev-bridge:%s:tgiann-inventory:openStash'):format(GetCurrentResourceName()), function(id, data)
        local src = source
        exports['tgiann-inventory']:OpenInventory(src, 'stash', id, {
            maxweight = data and data.weight or 100000,
            slots = data and data.slots or 50,
            label = data and data.label or id,
        })
    end)

    function Inventory.AddItem(src, item, count, metadata, slot)
        return exports['tgiann-inventory']:AddItem(src, item, count or 1, slot, metadata) == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        return exports['tgiann-inventory']:RemoveItem(src, item, count or 1, slot) == true
    end

    function Inventory.GetItemCount(src, item)
        return exports['tgiann-inventory']:GetItemCount(src, item) or 0
    end

    function Inventory.HasItem(src, item, count)
        return exports['tgiann-inventory']:HasItem(src, item, count or 1) == true
    end

    function Inventory.GetItem(src, item)
        return normalizeItem(exports['tgiann-inventory']:GetItemByName(src, item))
    end

    function Inventory.GetItems(src)
        local items = exports['tgiann-inventory']:GetPlayerItems(src) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count)
        return exports['tgiann-inventory']:CanCarryItem(src, item, count or 1) == true
    end

    function Inventory.RegisterStash(id, label, slots, weight)
        exports['tgiann-inventory']:RegisterStash(id, label or id, slots or 50, weight or 100000)
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata, slot)
        return exports['tgiann-inventory']:AddItem(stashId, item, count or 1, slot, metadata) == true
    end

    function Inventory.RemoveStashItem(stashId, item, count, metadata, slot)
        return exports['tgiann-inventory']:RemoveItem(stashId, item, count or 1, slot) == true
    end

    function Inventory.GetStashItems(stashId)
        local items = exports['tgiann-inventory']:GetStashItems(stashId) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CreateUsableItem(item, cb)
        if GetResourceState('qb-core') == 'started' then
            local QBCore = exports['qb-core']:GetCoreObject()
            QBCore.Functions.CreateUseableItem(item, function(src, itemData)
                cb(src, normalizeItem(itemData))
            end)
        elseif GetResourceState('es_extended') == 'started' then
            local ESX = exports['es_extended']:getSharedObject()
            ESX.RegisterUsableItem(item, function(src)
                cb(src, { name = item, count = 1, metadata = {} })
            end)
        end
    end

    function Inventory.GetItemLabel(item)
        local data = exports['tgiann-inventory']:Items(item)
        return data and data.label or item
    end
else
    function Inventory.OpenStash(id, data)
        TriggerServerEvent(('brosdev-bridge:%s:tgiann-inventory:openStash'):format(GetCurrentResourceName()), id, data or {})
    end

    function Inventory.GetItemCount(item)
        return exports['tgiann-inventory']:GetItemCount(item) or 0
    end

    function Inventory.HasItem(item, count)
        return Inventory.GetItemCount(item) >= (count or 1)
    end

    function Inventory.GetItems()
        local items = exports['tgiann-inventory']:GetPlayerItems() or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local data = exports['tgiann-inventory']:Items(item)
        return data and data.label or item
    end
end

return Inventory