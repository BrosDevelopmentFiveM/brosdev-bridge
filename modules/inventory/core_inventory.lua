local Inventory = {}

local function normalizeItem(item)
    if not item then return nil end
    return {
        name = item.name,
        label = item.label or item.name,
        count = item.amount or item.count or 0,
        slot = item.slot or item.id,
        metadata = item.metadata or item.info or {},
    }
end

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:core_inventory:openStash'):format(GetCurrentResourceName()), function(id, data)
        local src = source
        exports['core_inventory']:openInventory(src, id, 'stash', data and data.label or id, nil, true)
    end)

    function Inventory.AddItem(src, item, count, metadata)
        return exports['core_inventory']:addItem(src, item, count or 1, metadata) == true
    end

    function Inventory.RemoveItem(src, item, count)
        return exports['core_inventory']:removeItem(src, item, count or 1) == true
    end

    function Inventory.GetItemCount(src, item)
        local items = exports['core_inventory']:getItems(src, item) or {}
        local total = 0
        for _, v in pairs(items) do
            total = total + (v.amount or v.count or 1)
        end
        return total
    end

    function Inventory.HasItem(src, item, count)
        return exports['core_inventory']:hasItem(src, item, count or 1) == true
    end

    function Inventory.GetItem(src, item)
        return normalizeItem(exports['core_inventory']:getItem(src, item))
    end

    function Inventory.GetItems(src)
        local items = exports['core_inventory']:getInventory(src) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count, metadata)
        return exports['core_inventory']:canCarry(src, item, count or 1, metadata) == true
    end

    function Inventory.RegisterStash()
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata)
        return exports['core_inventory']:addItem(stashId, item, count or 1, metadata, 'stash') == true
    end

    function Inventory.RemoveStashItem(stashId, item, count)
        return exports['core_inventory']:removeItem(stashId, item, count or 1, 'stash') == true
    end

    function Inventory.GetStashItems(stashId)
        local items = exports['core_inventory']:getInventory(stashId) or {}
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
        return item
    end
else
    function Inventory.OpenStash(id, data)
        TriggerServerEvent(('brosdev-bridge:%s:core_inventory:openStash'):format(GetCurrentResourceName()), id, data or {})
    end

    function Inventory.GetItemCount(item)
        local items = Inventory.GetItems()
        local total = 0
        for _, v in ipairs(items) do
            if v.name == item then
                total = total + v.count
            end
        end
        return total
    end

    function Inventory.HasItem(item, count)
        return Inventory.GetItemCount(item) >= (count or 1)
    end

    function Inventory.GetItems()
        local items = exports['core_inventory']:getInventory() or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        return item
    end
end

return Inventory