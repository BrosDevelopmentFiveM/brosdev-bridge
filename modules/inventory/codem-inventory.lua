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
    local stashes = {}

    function Inventory.AddItem(src, item, count, metadata, slot)
        return exports['codem-inventory']:AddItem(src, item, count or 1, slot, metadata) == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        return exports['codem-inventory']:RemoveItem(src, item, count or 1, slot) == true
    end

    function Inventory.GetItemCount(src, item)
        return exports['codem-inventory']:GetItemsTotalAmount(src, item) or 0
    end

    function Inventory.HasItem(src, item, count)
        return exports['codem-inventory']:HasItem(src, item, count or 1) == true
    end

    function Inventory.GetItem(src, item)
        return normalizeItem(exports['codem-inventory']:GetItemByName(src, item))
    end

    function Inventory.GetItems(src)
        local identifier = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        local items = exports['codem-inventory']:GetInventory(identifier, src) or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem()
        return true
    end

    function Inventory.RegisterStash(id, label, slots, weight)
        stashes[id] = { label = label or id, slots = slots or 50, weight = weight or 100000 }
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata)
        local items = exports['codem-inventory']:GetStashItems(stashId) or {}
        local found = false
        for _, v in pairs(items) do
            if v.name == item then
                v.amount = (v.amount or 0) + (count or 1)
                found = true
                break
            end
        end
        if not found then
            items[#items + 1] = {
                name = item,
                amount = count or 1,
                info = metadata or {},
                label = Inventory.GetItemLabel(item),
                type = 'item',
                slot = #items + 1,
            }
        end
        exports['codem-inventory']:UpdateStash(stashId, items)
        return true
    end

    function Inventory.RemoveStashItem(stashId, item, count)
        local items = exports['codem-inventory']:GetStashItems(stashId) or {}
        local target = count or 1
        for k, v in pairs(items) do
            if v.name == item then
                local cur = v.amount or 0
                if cur <= target then
                    items[k] = nil
                else
                    v.amount = cur - target
                end
                exports['codem-inventory']:UpdateStash(stashId, items)
                return true
            end
        end
        return false
    end

    function Inventory.GetStashItems(stashId)
        local items = exports['codem-inventory']:GetStashItems(stashId) or {}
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
        return exports['codem-inventory']:GetItemLabel(item) or item
    end
else
    function Inventory.OpenStash(id, data)
        TriggerServerEvent('codem-inventory:server:openstash', id, data and data.slots or 50, data and data.weight or 100000, data and data.label or id)
    end

    function Inventory.GetItemCount(item)
        local items = exports['codem-inventory']:GetClientPlayerInventory() or {}
        local total = 0
        for _, v in pairs(items) do
            if v and v.name == item then
                total = total + (v.amount or v.count or 0)
            end
        end
        return total
    end

    function Inventory.HasItem(item, count)
        return Inventory.GetItemCount(item) >= (count or 1)
    end

    function Inventory.GetItems()
        local items = exports['codem-inventory']:GetClientPlayerInventory() or {}
        local result = {}
        for _, item in pairs(items) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local list = exports['codem-inventory']:GetItemList()
        return list and list[item] and list[item].label or item
    end
end

return Inventory