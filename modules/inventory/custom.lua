local Inventory = {}

if IsDuplicityVersion() then
    local memoryInv = {}
    local memoryStash = {}

    function Inventory.AddItem(src, item, count, metadata)
        memoryInv[src] = memoryInv[src] or {}
        for _, v in ipairs(memoryInv[src]) do
            if v.name == item and not metadata then
                v.count = v.count + (count or 1)
                return true
            end
        end
        memoryInv[src][#memoryInv[src] + 1] = {
            name = item,
            label = item,
            count = count or 1,
            slot = #memoryInv[src] + 1,
            metadata = metadata or {},
        }
        return true
    end

    function Inventory.RemoveItem(src, item, count)
        memoryInv[src] = memoryInv[src] or {}
        local target = count or 1
        for i, v in ipairs(memoryInv[src]) do
            if v.name == item and v.count >= target then
                v.count = v.count - target
                if v.count <= 0 then
                    table.remove(memoryInv[src], i)
                end
                return true
            end
        end
        return false
    end

    function Inventory.GetItemCount(src, item)
        local total = 0
        for _, v in ipairs(memoryInv[src] or {}) do
            if v.name == item then
                total = total + v.count
            end
        end
        return total
    end

    function Inventory.HasItem(src, item, count)
        return Inventory.GetItemCount(src, item) >= (count or 1)
    end

    function Inventory.GetItem(src, item)
        for _, v in ipairs(memoryInv[src] or {}) do
            if v.name == item then return v end
        end
        return nil
    end

    function Inventory.GetItems(src)
        return memoryInv[src] or {}
    end

    function Inventory.CanCarryItem()
        return true
    end

    function Inventory.RegisterStash(id)
        memoryStash[id] = memoryStash[id] or {}
        return true
    end

    function Inventory.AddStashItem(stashId, item, count, metadata)
        memoryStash[stashId] = memoryStash[stashId] or {}
        memoryStash[stashId][#memoryStash[stashId] + 1] = {
            name = item,
            label = item,
            count = count or 1,
            slot = #memoryStash[stashId] + 1,
            metadata = metadata or {},
        }
        return true
    end

    function Inventory.RemoveStashItem(stashId, item, count)
        memoryStash[stashId] = memoryStash[stashId] or {}
        local target = count or 1
        for i, v in ipairs(memoryStash[stashId]) do
            if v.name == item and v.count >= target then
                v.count = v.count - target
                if v.count <= 0 then
                    table.remove(memoryStash[stashId], i)
                end
                return true
            end
        end
        return false
    end

    function Inventory.GetStashItems(stashId)
        return memoryStash[stashId] or {}
    end

    function Inventory.CreateUsableItem() end

    function Inventory.GetItemLabel(item)
        return item
    end
else
    function Inventory.OpenStash() end

    function Inventory.GetItemCount()
        return 0
    end

    function Inventory.HasItem()
        return false
    end

    function Inventory.GetItems()
        return {}
    end

    function Inventory.GetItemLabel(item)
        return item
    end
end

return Inventory