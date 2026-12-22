local Inventory = {}

local function normalizeItem(item)
    if not item then return nil end
    return {
        name = item.name,
        label = item.label or item.name,
        count = item.amount or item.count or 0,
        slot = item.slot or item.slotId,
        metadata = item.metadata or item.info or {},
    }
end

if IsDuplicityVersion() then
    function Inventory.AddItem(src, item, count, metadata, slot)
        local ok = exports['jaksam_inventory']:addItem(src, item, count or 1, metadata, slot)
        return ok == true
    end

    function Inventory.RemoveItem(src, item, count, metadata, slot)
        local ok = exports['jaksam_inventory']:removeItem(src, item, count or 1, slot)
        return ok == true
    end

    function Inventory.GetItemCount(src, item)
        return exports['jaksam_inventory']:getTotalItemAmount(src, item) or 0
    end

    function Inventory.HasItem(src, item, count)
        return Inventory.GetItemCount(src, item) >= (count or 1)
    end

    function Inventory.GetItem(src, item)
        local items = Inventory.GetItems(src)
        for _, v in ipairs(items) do
            if v.name == item then return v end
        end
        return nil
    end

    function Inventory.GetItems(src)
        local inv = exports['jaksam_inventory']:getInventory(src)
        local items = inv and (inv.items or inv) or {}
        local result = {}
        for _, item in pairs(items) do
            if type(item) == 'table' and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CanCarryItem(src, item, count)
        if exports['jaksam_inventory'].canCarryItem then
            return exports['jaksam_inventory']:canCarryItem(src, item, count or 1) == true
        end
        return true
    end

    function Inventory.RegisterStash(id, label, slots, weight)
        exports['jaksam_inventory']:registerStash({
            id = id,
            label = label or id,
            slots = slots or 50,
            maxWeight = weight or 100000,
        })
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata, slot)
        return exports['jaksam_inventory']:addItem(stashId, item, count or 1, metadata, slot) == true
    end

    function Inventory.RemoveStashItem(stashId, item, count, metadata, slot)
        return exports['jaksam_inventory']:removeItem(stashId, item, count or 1, slot) == true
    end

    function Inventory.GetStashItems(stashId)
        local inv = exports['jaksam_inventory']:getInventory(stashId)
        local items = inv and (inv.items or inv) or {}
        local result = {}
        for _, item in pairs(items) do
            if type(item) == 'table' and item.name then
                result[#result + 1] = normalizeItem(item)
            end
        end
        return result
    end

    function Inventory.CreateUsableItem(item, cb)
        exports['jaksam_inventory']:registerUsableItem(item, function(src, itemData)
            cb(src, normalizeItem(itemData) or { name = item, count = 1, metadata = {} })
        end)
    end

    function Inventory.GetItemLabel(item)
        if exports['jaksam_inventory'].getItemLabel then
            return exports['jaksam_inventory']:getItemLabel(item) or item
        end
        return item
    end
else
    function Inventory.OpenStash(id)
        exports['jaksam_inventory']:openInventory(id)
    end

    function Inventory.GetItemCount(item)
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
        local inv = exports['jaksam_inventory']:getInventory()
        local items = inv and (inv.items or inv) or {}
        local result = {}
        for _, item in pairs(items) do
            if type(item) == 'table' and item.name then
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