local Framework = {}
local memoryMoney = {}
local memoryMeta = {}

if IsDuplicityVersion() then
    function Framework.GetPlayer(src)
        if not GetPlayerName(src) then return nil end
        return { source = src, name = GetPlayerName(src), identifier = Framework.GetIdentifier(src) }
    end

    function Framework.GetPlayerByIdentifier(identifier)
        for _, srcStr in ipairs(GetPlayers()) do
            local src = tonumber(srcStr)
            if Framework.GetIdentifier(src) == identifier then
                return Framework.GetPlayer(src)
            end
        end
        return nil
    end

    function Framework.GetIdentifier(src)
        local license = GetPlayerIdentifierByType(src, 'license')
        if license then return license end
        for _, id in ipairs(GetPlayerIdentifiers(src)) do
            if id:sub(1, 8) == 'license:' then
                return id
            end
        end
        return tostring(src)
    end

    function Framework.GetName(src)
        return GetPlayerName(src) or ('Player %s'):format(tostring(src))
    end

    function Framework.GetJob()
        return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = 'Citizen', onDuty = true }
    end

    function Framework.GetGang()
        return { name = 'none', label = 'None', grade = 0, gradeName = '' }
    end

    function Framework.GetMoney(src, account)
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return memoryMoney[src] and memoryMoney[src][acc] or 0
    end

    function Framework.AddMoney(src, account, amount)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        memoryMoney[src] = memoryMoney[src] or { cash = 0, bank = 0 }
        memoryMoney[src][acc] = (memoryMoney[src][acc] or 0) + amount
        return true
    end

    function Framework.RemoveMoney(src, account, amount)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        memoryMoney[src] = memoryMoney[src] or { cash = 0, bank = 0 }
        if (memoryMoney[src][acc] or 0) < amount then return false end
        memoryMoney[src][acc] = memoryMoney[src][acc] - amount
        return true
    end

    function Framework.GetMetadata(src, key)
        return memoryMeta[src] and memoryMeta[src][key] or nil
    end

    function Framework.SetMetadata(src, key, value)
        memoryMeta[src] = memoryMeta[src] or {}
        memoryMeta[src][key] = value
        return true
    end

    function Framework.IsAdmin(src)
        return IsPlayerAceAllowed(src, 'command') or IsPlayerAceAllowed(src, 'admin')
    end

    function Framework.GetPlayers()
        local list = {}
        for _, srcStr in ipairs(GetPlayers()) do
            list[#list + 1] = tonumber(srcStr)
        end
        return list
    end

    function Framework.OnPlayerLoaded(cb)
        AddEventHandler('playerJoining', function()
            local src = source
            cb(src, Framework.GetPlayer(src))
        end)
    end

    AddEventHandler('playerDropped', function()
        local src = source
        memoryMoney[src] = nil
        memoryMeta[src] = nil
    end)

    function Framework.OnPlayerUnload(cb)
        AddEventHandler('playerDropped', function()
            cb(source)
        end)
    end
else
    function Framework.GetPlayerData()
        return { source = GetPlayerServerId(PlayerId()), name = GetPlayerName(PlayerId()) }
    end

    function Framework.GetIdentifier()
        return tostring(GetPlayerServerId(PlayerId()))
    end

    function Framework.GetName()
        return GetPlayerName(PlayerId())
    end

    function Framework.GetJob()
        return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = 'Citizen', onDuty = true }
    end

    function Framework.GetGang()
        return { name = 'none', label = 'None', grade = 0, gradeName = '' }
    end

    function Framework.GetMoney()
        return 0
    end

    function Framework.IsLoaded()
        return NetworkIsSessionStarted() == 1 or NetworkIsSessionStarted() == true
    end

    function Framework.OnPlayerLoaded(cb)
        AddEventHandler('playerSpawned', function()
            cb(Framework.GetPlayerData())
        end)
    end

    function Framework.OnPlayerUnload(cb)
        AddEventHandler('onResourceStop', function(res)
            if res == GetCurrentResourceName() then cb() end
        end)
    end

    function Framework.OnJobUpdate() end
end

return Framework