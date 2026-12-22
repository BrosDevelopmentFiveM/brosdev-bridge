local Inventory = {}
local ESX = exports['es_extended']:getSharedObject()

local function normalizeItem(item)
    if not item then return nil end
    return {
        name = item.name,
        label = item.label or item.name,
        count = item.count or 0,
        slot = nil,
        metadata = {},
    }
end

if IsDuplicityVersion() then
    function Inventory.AddItem(src, item, count)
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then return false end
        xPlayer.addInventoryItem(item, count or 1)
        return true
    end

    function Inventory.RemoveItem(src, item, count)
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then return false end
        local data = xPlayer.getInventoryItem(item)
        if not data or data.count < (count or 1) then return false end
        xPlayer.removeInventoryItem(item, count or 1)
        return true
    end

    function Inventory.GetItemCount(src, item)
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then return 0 end
        local data = xPlayer.getInventoryItem(item)
        return data and data.count or 0
    end

    function Inventory.HasItem(src, item, count)
        return Inventory.GetItemCount(src, item) >= (count or 1)
    end

    function Inventory.GetItem(src, item)
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then return nil end
        local data = xPlayer.getInventoryItem(item)
        return data and data.count > 0 and normalizeItem(data) or nil
    end

    function Inventory.GetItems(src)
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then return {} end
        local result = {}
        for _, item in ipairs(xPlayer.getInventory() or {}) do
            if item and item.count and item.count > 0 then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count)
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer or not xPlayer.canCarryItem then return true end
        return xPlayer.canCarryItem(item, count or 1) == true
    end

    function Inventory.RegisterStash()
        return true
    end

    function Inventory.AddStashItem(stashId, item, count)
        local p = promise.new()
        TriggerEvent('esx_addoninventory:getSharedInventory', stashId, function(inv)
            if inv then
                inv.addItem(item, count or 1)
                p:resolve(true)
            else
                p:resolve(false)
            end
        end)
        return Citizen.Await(p)
    end

    function Inventory.RemoveStashItem(stashId, item, count)
        local p = promise.new()
        TriggerEvent('esx_addoninventory:getSharedInventory', stashId, function(inv)
            if inv then
                local existing = inv.getItem(item)
                if existing and existing.count >= (count or 1) then
                    inv.removeItem(item, count or 1)
                    p:resolve(true)
                    return
                end
            end
            p:resolve(false)
        end)
        return Citizen.Await(p)
    end

    function Inventory.GetStashItems(stashId)
        local p = promise.new()
        TriggerEvent('esx_addoninventory:getSharedInventory', stashId, function(inv)
            local result = {}
            if inv and inv.items then
                for _, item in ipairs(inv.items) do
                    if item.count and item.count > 0 then
                        result[#result + 1] = normalizeItem(item)
                    end
                end
            end
            p:resolve(result)
        end)
        return Citizen.Await(p)
    end

    function Inventory.CreateUsableItem(item, cb)
        ESX.RegisterUsableItem(item, function(src)
            cb(src, { name = item, count = 1, metadata = {} })
        end)
    end

    function Inventory.GetItemLabel(item)
        if ESX.GetItemLabel then
            return ESX.GetItemLabel(item) or item
        end
        return item
    end
else
    function Inventory.OpenStash() end

    function Inventory.GetItemCount(item)
        local data = ESX.GetPlayerData()
        for _, v in ipairs(data and data.inventory or {}) do
            if v.name == item then
                return v.count or 0
            end
        end
        return 0
    end

    function Inventory.HasItem(item, count)
        return Inventory.GetItemCount(item) >= (count or 1)
    end

    function Inventory.GetItems()
        local data = ESX.GetPlayerData()
        local result = {}
        for _, item in ipairs(data and data.inventory or {}) do
            if item and item.count and item.count > 0 then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local data = ESX.GetPlayerData()
        for _, v in ipairs(data and data.inventory or {}) do
            if v.name == item then
                return v.label or item
            end
        end
        return item
    end
end

return Inventory