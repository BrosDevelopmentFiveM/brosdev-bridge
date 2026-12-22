local Inventory = {}
local openStashEvt = (('brosdev-bridge:%s:ps-inventory:openStash'):format(GetCurrentResourceName())):format(GetCurrentResourceName())
local cachedQB

local function getQB()
    if cachedQB then return cachedQB end
    local ok, obj = pcall(function() return exports['qb-core']:GetCoreObject() end)
    if ok and obj then cachedQB = obj end
    return cachedQB
end

local function isV2()
    local ver = GetResourceMetadata('ps-inventory', 'version', 0) or '1.0.0'
    local major = tonumber(ver:match('^(%d+)')) or 1
    return major >= 2
end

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
    RegisterNetEvent(openStashEvt, function(id, data)
        local src = source
        pcall(function()
            exports['ps-inventory']:OpenInventory(src, id, {
                label = data and data.label or id,
                maxweight = data and data.weight or 100000,
                slots = data and data.slots or 50,
            })
        end)
    end)

    function Inventory.AddItem(src, item, count, metadata, slot)
        local amount = count or 1
        local ok, added = pcall(function()
            return exports['ps-inventory']:AddItem(src, item, amount, slot, metadata)
        end)
        if ok and added then
            local QBCore = getQB()
            local itemDef = QBCore and QBCore.Shared and QBCore.Shared.Items and QBCore.Shared.Items[item]
            if itemDef then
                TriggerClientEvent('inventory:client:ItemBox', src, itemDef, 'add', amount)
            end
            return true
        end
        return false
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        local amount = count or 1
        local ok, removed = pcall(function()
            return exports['ps-inventory']:RemoveItem(src, item, amount, slot)
        end)
        if ok and removed then
            local QBCore = getQB()
            local itemDef = QBCore and QBCore.Shared and QBCore.Shared.Items and QBCore.Shared.Items[item]
            if itemDef then
                TriggerClientEvent('inventory:client:ItemBox', src, itemDef, 'remove', amount)
            end
            return true
        end
        return false
    end

    function Inventory.GetItemCount(src, item)
        local QBCore = getQB()
        local player = QBCore and QBCore.Functions.GetPlayer(src)
        if not player then return 0 end
        local total = 0
        for _, v in pairs(player.PlayerData.items or {}) do
            if v and v.name == item then
                total = total + (v.amount or 0)
            end
        end
        return total
    end

    function Inventory.HasItem(src, item, count)
        local ok, res = pcall(function() return exports['ps-inventory']:HasItem(src, item, count or 1) == true end)
        return ok and res
    end

    function Inventory.GetItem(src, item)
        local ok, res = pcall(function() return exports['ps-inventory']:GetItemByName(src, item) end)
        return ok and normalizeItem(res) or nil
    end

    function Inventory.GetItems(src)
        local QBCore = getQB()
        local player = QBCore and QBCore.Functions.GetPlayer(src)
        if not player then return {} end
        local result = {}
        for _, item in pairs(player.PlayerData.items or {}) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem()
        return true
    end

    function Inventory.RegisterStash()
        return true
    end

    function Inventory.AddStashItem()
        return false
    end

    function Inventory.RemoveStashItem()
        return false
    end

    function Inventory.GetStashItems()
        return {}
    end

    function Inventory.CreateUsableItem(item, cb)
        local QBCore = getQB()
        if not QBCore then return end
        QBCore.Functions.CreateUseableItem(item, function(src, itemData)
            cb(src, normalizeItem(itemData))
        end)
    end

    function Inventory.GetItemLabel(item)
        local QBCore = getQB()
        local shared = QBCore and QBCore.Shared and QBCore.Shared.Items and QBCore.Shared.Items[item]
        return shared and shared.label or item
    end
else
    function Inventory.OpenStash(id, data)
        if isV2() then
            TriggerServerEvent(openStashEvt, id, data or {})
        else
            TriggerEvent('inventory:client:SetCurrentStash', id)
            TriggerServerEvent('inventory:server:OpenInventory', 'stash', id, {
                maxweight = data and data.weight or 100000,
                slots = data and data.slots or 50,
            })
        end
    end

    function Inventory.GetItemCount(item)
        local QBCore = getQB()
        local data = QBCore and QBCore.Functions.GetPlayerData()
        local total = 0
        for _, v in pairs(data and data.items or {}) do
            if v and v.name == item then
                total = total + (v.amount or 0)
            end
        end
        return total
    end

    function Inventory.HasItem(item, count)
        return Inventory.GetItemCount(item) >= (count or 1)
    end

    function Inventory.GetItems()
        local QBCore = getQB()
        local data = QBCore and QBCore.Functions.GetPlayerData()
        local result = {}
        for _, item in pairs(data and data.items or {}) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local QBCore = getQB()
        local shared = QBCore and QBCore.Shared and QBCore.Shared.Items and QBCore.Shared.Items[item]
        return shared and shared.label or item
    end
end

return Inventory