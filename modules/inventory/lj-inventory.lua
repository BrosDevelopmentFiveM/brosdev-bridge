local Inventory = {}
local QBCore = exports['qb-core']:GetCoreObject()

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
        local amount = count or 1
        local ok = exports['lj-inventory']:AddItem(src, item, amount, slot or false, metadata or false)
        if ok then
            TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[item], 'add', amount)
        end
        return ok == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        local amount = count or 1
        local ok = exports['lj-inventory']:RemoveItem(src, item, amount, slot or false)
        if ok then
            TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[item], 'remove', amount)
        end
        return ok == true
    end

    function Inventory.GetItemCount(src, item)
        local player = QBCore.Functions.GetPlayer(src)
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
        return exports['lj-inventory']:HasItem(src, item, count or 1) == true
    end

    function Inventory.GetItem(src, item)
        return normalizeItem(exports['lj-inventory']:GetItemByName(src, item))
    end

    function Inventory.GetItems(src)
        local player = QBCore.Functions.GetPlayer(src)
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
        QBCore.Functions.CreateUseableItem(item, function(src, itemData)
            cb(src, normalizeItem(itemData))
        end)
    end

    function Inventory.GetItemLabel(item)
        local shared = QBCore.Shared and QBCore.Shared.Items and QBCore.Shared.Items[item]
        return shared and shared.label or item
    end
else
    function Inventory.OpenStash(id, data)
        TriggerEvent('inventory:client:SetCurrentStash', id)
        TriggerServerEvent('inventory:server:OpenInventory', 'stash', id, {
            maxweight = data and data.weight or 100000,
            slots = data and data.slots or 50,
        })
    end

    function Inventory.GetItemCount(item)
        local data = QBCore.Functions.GetPlayerData()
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
        local data = QBCore.Functions.GetPlayerData()
        local result = {}
        for _, item in pairs(data and data.items or {}) do
            if item and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.GetItemLabel(item)
        local shared = QBCore.Shared and QBCore.Shared.Items and QBCore.Shared.Items[item]
        return shared and shared.label or item
    end
end

return Inventory