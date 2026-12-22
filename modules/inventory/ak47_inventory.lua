local Inventory = {}
local res = GetResourceState('ak47_qb_inventory') == 'started' and 'ak47_qb_inventory' or 'ak47_inventory'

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
    RegisterNetEvent(('brosdev-bridge:%s:ak47_inventory:openStash'):format(GetCurrentResourceName()), function(id, data)
        local src = source
        if exports[res].CreateInventory then
            exports[res]:CreateInventory(id, {
                label = data and data.label or id,
                maxWeight = data and data.weight or 100000,
                slots = data and data.slots or 50,
            })
        end
        exports[res]:OpenInventory(src, id)
    end)

    function Inventory.AddItem(src, item, count, metadata, slot)
        local ok = exports[res]:AddItem(src, item, count or 1, slot, metadata)
        return ok == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        local ok = exports[res]:RemoveItem(src, item, count or 1, slot)
        return ok == true
    end

    function Inventory.GetItemCount(src, item)
        return exports[res]:GetAmount(src, item) or 0
    end

    function Inventory.HasItem(src, item, count)
        return exports[res]:HasItems(src, item, count or 1) == true
    end

    function Inventory.GetItem(src, item)
        return normalizeItem(exports[res]:GetItem(src, item))
    end

    function Inventory.GetItems(src)
        local items = exports[res]:GetInventoryItems(src) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count)
        return exports[res]:CanAddItem(src, item, count or 1) == true
    end

    function Inventory.RegisterStash(id, label, slots, weight)
        if exports[res].CreateInventory then
            exports[res]:CreateInventory(id, {
                label = label or id,
                maxWeight = weight or 100000,
                slots = slots or 50,
            })
        end
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata, slot)
        return exports[res]:AddItem(stashId, item, count or 1, slot, metadata) == true
    end

    function Inventory.RemoveStashItem(stashId, item, count, metadata, slot)
        return exports[res]:RemoveItem(stashId, item, count or 1, slot) == true
    end

    function Inventory.GetStashItems(stashId)
        local items = exports[res]:GetInventoryItems(stashId) or {}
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
        return exports[res]:GetItemLabel(item) or item
    end
else
    function Inventory.OpenStash(id, data)
        TriggerServerEvent(('brosdev-bridge:%s:ak47_inventory:openStash'):format(GetCurrentResourceName()), id, data or {})
    end

    function Inventory.GetItemCount(item)
        if exports[res].GetAmount then
            return exports[res]:GetAmount(item) or 0
        end
        local total = 0
        for _, v in ipairs(Inventory.GetItems()) do
            if v.name == item then total = total + v.count end
        end
        return total
    end

    function Inventory.HasItem(item, count)
        return Inventory.GetItemCount(item) >= (count or 1)
    end

    function Inventory.GetItems()
        local items = exports[res].GetInventoryItems and exports[res]:GetInventoryItems() or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        if exports[res].GetItemLabel then
            return exports[res]:GetItemLabel(item) or item
        end
        return item
    end
end

return Inventory