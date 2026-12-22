local Inventory = {}

local function normalizeItem(item)
    if not item then return nil end
    return {
        name = item.name,
        label = item.label or item.name,
        count = item.amount or item.count or 0,
        slot = item.slot,
        metadata = item.metadata or item.info or {},
    }
end

if IsDuplicityVersion() then
    function Inventory.AddItem(src, item, count, metadata, slot)
        return exports.origen_inventory:addItem(src, item, count or 1, metadata, slot) == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        return exports.origen_inventory:removeItem(src, item, count or 1, metadata, slot) == true
    end

    function Inventory.GetItemCount(src, item)
        return exports.origen_inventory:getItemCount(src, item) or 0
    end

    function Inventory.HasItem(src, item, count)
        return Inventory.GetItemCount(src, item) >= (count or 1)
    end

    function Inventory.GetItem(src, item)
        local items = Inventory.GetItems(src)
        for _, v in ipairs(items) do
            if v.name == item then
                return v
            end
        end
        return nil
    end

    function Inventory.GetItems(src)
        local items = exports.origen_inventory:getInventory(src) or {}
        local result = {}
        for _, item in pairs(items.inventory or items) do
            if type(item) == 'table' and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count)
        return exports.origen_inventory:canCarryItem(src, item, count or 1) == true
    end

    function Inventory.RegisterStash(id, label, slots, weight)
        exports.origen_inventory:registerStash(id, label or id, slots or 50, weight or 100000)
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata, slot)
        return exports.origen_inventory:addItem(stashId, item, count or 1, metadata, slot) == true
    end

    function Inventory.RemoveStashItem(stashId, item, count, metadata, slot)
        return exports.origen_inventory:removeItem(stashId, item, count or 1, metadata, slot) == true
    end

    function Inventory.GetStashItems(stashId)
        local items = exports.origen_inventory:getStashItems(stashId) or {}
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
        local items = exports.origen_inventory:Items()
        return items and items[item] and items[item].label or item
    end
else
    function Inventory.OpenStash(id, data)
        exports.origen_inventory:openInventory('stash', id, {
            label = data and data.label or id,
            maxweight = data and data.weight or 100000,
            slots = data and data.slots or 50,
        })
    end

    function Inventory.GetItemCount(item)
        return exports.origen_inventory:Search('count', item) or 0
    end

    function Inventory.HasItem(item, count)
        return Inventory.GetItemCount(item) >= (count or 1)
    end

    function Inventory.GetItems()
        local items = exports.origen_inventory:getInventory() or {}
        local result = {}
        for _, item in pairs(items) do
            if type(item) == 'table' and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local items = exports.origen_inventory:Items()
        return items and items[item] and items[item].label or item
    end
end

return Inventory