local Framework = {}
local cachedQB

local function getQB()
    if cachedQB then return cachedQB end
    local ok, obj = pcall(function() return exports['qb-core']:GetCoreObject() end)
    if ok and obj then cachedQB = obj end
    return cachedQB
end

if IsDuplicityVersion() then
    function Framework.GetPlayer(src)
        local QBCore = getQB()
        return QBCore and QBCore.Functions.GetPlayer(src) or nil
    end

    function Framework.GetPlayerByIdentifier(identifier)
        local QBCore = getQB()
        return QBCore and QBCore.Functions.GetPlayerByCitizenId(identifier) or nil
    end

    function Framework.GetIdentifier(src)
        local player = Framework.GetPlayer(src)
        return player and player.PlayerData.citizenid or nil
    end

    function Framework.GetName(src)
        local player = Framework.GetPlayer(src)
        if not player or not player.PlayerData.charinfo then return GetPlayerName(src) or ('Player ' .. tostring(src)) end
        local info = player.PlayerData.charinfo
        return ('%s %s'):format(info.firstname or '', info.lastname or '')
    end

    function Framework.GetJob(src)
        local player = Framework.GetPlayer(src)
        local job = player and player.PlayerData.job
        if not job then return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = 'Freelancer', onDuty = false } end
        return {
            name = job.name,
            label = job.label,
            grade = job.grade and job.grade.level or 0,
            gradeName = job.grade and job.grade.name or '',
            onDuty = job.onduty == true,
        }
    end

    function Framework.GetGang(src)
        local player = Framework.GetPlayer(src)
        if not player then return { name = 'none', label = 'None', grade = 0, gradeName = '' } end
        local gang = player.PlayerData.gang
        return {
            name = gang and gang.name or 'none',
            label = gang and gang.label or 'None',
            grade = gang and gang.grade and gang.grade.level or 0,
            gradeName = gang and gang.grade and gang.grade.name or '',
        }
    end

    function Framework.GetMoney(src, account)
        local player = Framework.GetPlayer(src)
        if not player then return 0 end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return player.Functions.GetMoney(acc) or 0
    end

    function Framework.AddMoney(src, account, amount, reason)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        local player = Framework.GetPlayer(src)
        if not player then return false end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return player.Functions.AddMoney(acc, amount, reason or 'brosdev-bridge') == true
    end

    function Framework.RemoveMoney(src, account, amount, reason)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        local player = Framework.GetPlayer(src)
        if not player then return false end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return player.Functions.RemoveMoney(acc, amount, reason or 'brosdev-bridge') == true
    end

    function Framework.GetMetadata(src, key)
        local player = Framework.GetPlayer(src)
        if not player or not player.PlayerData.metadata then return nil end
        return player.PlayerData.metadata[key]
    end

    function Framework.SetMetadata(src, key, value)
        local player = Framework.GetPlayer(src)
        if not player then return false end
        player.Functions.SetMetaData(key, value)
        return true
    end

    function Framework.IsAdmin(src)
        local QBCore = getQB()
        if QBCore and type(QBCore.Functions.HasPermission) == 'function' then
            if QBCore.Functions.HasPermission(src, 'admin') or QBCore.Functions.HasPermission(src, 'god') then
                return true
            end
        end
        return IsPlayerAceAllowed(src, 'admin') or IsPlayerAceAllowed(src, 'command')
    end

    function Framework.GetPlayers()
        local QBCore = getQB()
        return QBCore and QBCore.Functions.GetPlayers() or {}
    end

    function Framework.OnPlayerLoaded(cb)
        AddEventHandler('QBCore:Server:PlayerLoaded', function(player)
            if player and player.PlayerData then
                cb(player.PlayerData.source, player)
            end
        end)
    end

    function Framework.OnPlayerUnload(cb)
        AddEventHandler('QBCore:Server:OnPlayerUnload', function(src)
            cb(src)
        end)
    end
else
    function Framework.GetPlayerData()
        local QBCore = getQB()
        return (QBCore and QBCore.Functions.GetPlayerData()) or {}
    end

    function Framework.GetIdentifier()
        local data = Framework.GetPlayerData()
        return data and data.citizenid or nil
    end

    function Framework.GetName()
        local data = Framework.GetPlayerData()
        if not data or not data.charinfo then return GetPlayerName(PlayerId()) end
        return ('%s %s'):format(data.charinfo.firstname or '', data.charinfo.lastname or '')
    end

    function Framework.GetJob()
        local data = Framework.GetPlayerData()
        local job = data and data.job
        if not job then return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = 'Freelancer', onDuty = false } end
        return {
            name = job.name,
            label = job.label,
            grade = job.grade and job.grade.level or 0,
            gradeName = job.grade and job.grade.name or '',
            onDuty = job.onduty == true,
        }
    end

    function Framework.GetGang()
        local data = Framework.GetPlayerData()
        local gang = data and data.gang
        if not gang then return { name = 'none', label = 'None', grade = 0, gradeName = '' } end
        return {
            name = gang.name,
            label = gang.label,
            grade = gang.grade and gang.grade.level or 0,
            gradeName = gang.grade and gang.grade.name or '',
        }
    end

    function Framework.GetMoney(account)
        local data = Framework.GetPlayerData()
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return data and data.money and data.money[acc] or 0
    end

    function Framework.IsLoaded()
        return LocalPlayer.state.isLoggedIn == true
    end

    function Framework.OnPlayerLoaded(cb)
        RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
            cb(Framework.GetPlayerData())
        end)
    end

    function Framework.OnPlayerUnload(cb)
        RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
            cb()
        end)
    end

    function Framework.OnJobUpdate(cb)
        RegisterNetEvent('QBCore:Client:OnJobUpdate', function(job)
            if not job then return end
            cb({
                name = job.name,
                label = job.label,
                grade = job.grade and job.grade.level or 0,
                gradeName = job.grade and job.grade.name or '',
                onDuty = job.onduty == true,
            })
        end)
    end
end

return Framework