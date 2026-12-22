local Framework = {}
local cachedESX

local function getESX()
    if cachedESX then return cachedESX end
    local ok, obj = pcall(function() return exports['es_extended']:getSharedObject() end)
    if ok and obj then
        cachedESX = obj
    else
        TriggerEvent('esx:getSharedObject', function(o) cachedESX = o end)
    end
    return cachedESX
end

local function mapAccount(account)
    if account == 'cash' then return 'money' end
    return account or 'money'
end

if IsDuplicityVersion() then
    function Framework.GetPlayer(src)
        local ESX = getESX()
        return ESX and ESX.GetPlayerFromId(src) or nil
    end

    function Framework.GetPlayerByIdentifier(identifier)
        local ESX = getESX()
        return ESX and ESX.GetPlayerFromIdentifier(identifier) or nil
    end

    function Framework.GetIdentifier(src)
        local xPlayer = Framework.GetPlayer(src)
        return xPlayer and xPlayer.identifier or nil
    end

    function Framework.GetName(src)
        local xPlayer = Framework.GetPlayer(src)
        return (xPlayer and xPlayer.getName()) or GetPlayerName(src) or ('Player ' .. tostring(src))
    end

    function Framework.GetJob(src)
        local xPlayer = Framework.GetPlayer(src)
        local job = xPlayer and xPlayer.getJob()
        if not job then return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = '', onDuty = false } end
        return {
            name = job.name,
            label = job.label,
            grade = job.grade or 0,
            gradeName = job.grade_label or '',
            onDuty = job.onDuty ~= false,
        }
    end

    function Framework.GetGang(src)
        return { name = 'none', label = 'None', grade = 0, gradeName = '' }
    end

    function Framework.GetMoney(src, account)
        local xPlayer = Framework.GetPlayer(src)
        if not xPlayer then return 0 end
        local acc = xPlayer.getAccount(mapAccount(account))
        return acc and acc.money or 0
    end

    function Framework.AddMoney(src, account, amount, reason)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        local xPlayer = Framework.GetPlayer(src)
        if not xPlayer then return false end
        local accName = mapAccount(account)
        if not xPlayer.getAccount(accName) then return false end
        xPlayer.addAccountMoney(accName, amount, reason or 'brosdev-bridge')
        return true
    end

    function Framework.RemoveMoney(src, account, amount, reason)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        local xPlayer = Framework.GetPlayer(src)
        if not xPlayer then return false end
        local accName = mapAccount(account)
        local acc = xPlayer.getAccount(accName)
        if not acc or acc.money < amount then return false end
        xPlayer.removeAccountMoney(accName, amount, reason or 'brosdev-bridge')
        return true
    end

    function Framework.GetMetadata(src, key)
        local xPlayer = Framework.GetPlayer(src)
        if not xPlayer or not xPlayer.getMeta then return nil end
        return xPlayer.getMeta(key)
    end

    function Framework.SetMetadata(src, key, value)
        local xPlayer = Framework.GetPlayer(src)
        if not xPlayer or not xPlayer.setMeta then return false end
        xPlayer.setMeta(key, value)
        return true
    end

    function Framework.IsAdmin(src)
        local xPlayer = Framework.GetPlayer(src)
        if not xPlayer then return IsPlayerAceAllowed(src, 'admin') or IsPlayerAceAllowed(src, 'command') end
        local group = xPlayer.getGroup()
        return group == 'admin' or group == 'superadmin' or IsPlayerAceAllowed(src, 'admin') or IsPlayerAceAllowed(src, 'command')
    end

    function Framework.GetPlayers()
        local ESX = getESX()
        if not ESX then return {} end
        if ESX.GetExtendedPlayers then
            local list = {}
            for _, xPlayer in ipairs(ESX.GetExtendedPlayers()) do
                list[#list + 1] = xPlayer.source
            end
            return list
        end
        return ESX.GetPlayers and ESX.GetPlayers() or {}
    end

    function Framework.OnPlayerLoaded(cb)
        AddEventHandler('esx:playerLoaded', function(playerId, xPlayer)
            cb(playerId, xPlayer)
        end)
    end

    function Framework.OnPlayerUnload(cb)
        AddEventHandler('esx:playerDropped', function(playerId)
            cb(playerId)
        end)
    end
else
    function Framework.GetPlayerData()
        local ESX = getESX()
        return (ESX and ESX.GetPlayerData()) or {}
    end

    function Framework.GetIdentifier()
        local data = Framework.GetPlayerData()
        return data and data.identifier or nil
    end

    function Framework.GetName()
        local data = Framework.GetPlayerData()
        if data and data.firstName and data.lastName then
            return ('%s %s'):format(data.firstName, data.lastName)
        end
        return GetPlayerName(PlayerId())
    end

    function Framework.GetJob()
        local data = Framework.GetPlayerData()
        local job = data and data.job
        if not job then return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = '', onDuty = false } end
        return {
            name = job.name,
            label = job.label,
            grade = job.grade or 0,
            gradeName = job.grade_label or '',
            onDuty = job.onDuty ~= false,
        }
    end

    function Framework.GetGang()
        return { name = 'none', label = 'None', grade = 0, gradeName = '' }
    end

    function Framework.GetMoney(account)
        local data = Framework.GetPlayerData()
        if not data then return 0 end
        local target = mapAccount(account)
        if data.accounts then
            for _, acc in pairs(data.accounts) do
                if type(acc) == 'table' and acc.name == target then
                    return acc.money or 0
                end
            end
        end
        if target == 'money' and type(data.money) == 'number' then
            return data.money
        end
        return 0
    end

    function Framework.IsLoaded()
        local ESX = getESX()
        if not ESX then return false end
        if ESX.IsPlayerLoaded then
            return ESX.IsPlayerLoaded() == true
        end
        local data = ESX.GetPlayerData()
        return data ~= nil and data.identifier ~= nil
    end

    function Framework.OnPlayerLoaded(cb)
        RegisterNetEvent('esx:playerLoaded', function(xPlayer)
            cb(xPlayer)
        end)
    end

    function Framework.OnPlayerUnload(cb)
        RegisterNetEvent('esx:onPlayerLogout', function()
            cb()
        end)
    end

    function Framework.OnJobUpdate(cb)
        RegisterNetEvent('esx:setJob', function(job)
            cb({
                name = job.name,
                label = job.label,
                grade = job.grade or 0,
                gradeName = job.grade_label or '',
                onDuty = job.onDuty ~= false,
            })
        end)
    end
end

return Framework