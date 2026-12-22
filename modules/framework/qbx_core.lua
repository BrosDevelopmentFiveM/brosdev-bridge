local Framework = {}

if IsDuplicityVersion() then
    function Framework.GetPlayer(src)
        return exports.qbx_core:GetPlayer(src)
    end

    function Framework.GetPlayerByIdentifier(identifier)
        return exports.qbx_core:GetPlayerByCitizenId(identifier)
    end

    function Framework.GetIdentifier(src)
        local player = exports.qbx_core:GetPlayer(src)
        return player and player.PlayerData.citizenid or nil
    end

    function Framework.GetName(src)
        local player = exports.qbx_core:GetPlayer(src)
        if not player or not player.PlayerData.charinfo then return GetPlayerName(src) or ('Player ' .. tostring(src)) end
        local info = player.PlayerData.charinfo
        return ('%s %s'):format(info.firstname or '', info.lastname or '')
    end

    function Framework.GetJob(src)
        local player = exports.qbx_core:GetPlayer(src)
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
        local player = exports.qbx_core:GetPlayer(src)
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
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return exports.qbx_core:GetMoney(src, acc) or 0
    end

    function Framework.AddMoney(src, account, amount, reason)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return exports.qbx_core:AddMoney(src, acc, amount, reason or 'brosdev-bridge') == true
    end

    function Framework.RemoveMoney(src, account, amount, reason)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return exports.qbx_core:RemoveMoney(src, acc, amount, reason or 'brosdev-bridge') == true
    end

    function Framework.GetMetadata(src, key)
        local player = exports.qbx_core:GetPlayer(src)
        if not player or not player.PlayerData.metadata then return nil end
        return player.PlayerData.metadata[key]
    end

    function Framework.SetMetadata(src, key, value)
        if not exports.qbx_core:GetPlayer(src) then return false end
        exports.qbx_core:SetMetadata(src, key, value)
        return true
    end

    function Framework.IsAdmin(src)
        return IsPlayerAceAllowed(src, 'admin') or IsPlayerAceAllowed(src, 'command')
    end

    function Framework.GetPlayers()
        local list = {}
        local players = exports.qbx_core:GetQBPlayers()
        for src, _ in pairs(players) do
            list[#list + 1] = src
        end
        return list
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
        return exports.qbx_core:GetPlayerData() or {}
    end

    function Framework.GetIdentifier()
        local data = exports.qbx_core:GetPlayerData()
        return data and data.citizenid or nil
    end

    function Framework.GetName()
        local data = exports.qbx_core:GetPlayerData()
        if not data or not data.charinfo then return GetPlayerName(PlayerId()) end
        return ('%s %s'):format(data.charinfo.firstname or '', data.charinfo.lastname or '')
    end

    function Framework.GetJob()
        local data = exports.qbx_core:GetPlayerData()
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
        local data = exports.qbx_core:GetPlayerData()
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
        local data = exports.qbx_core:GetPlayerData()
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return data and data.money and data.money[acc] or 0
    end

    function Framework.IsLoaded()
        return LocalPlayer.state.isLoggedIn == true
    end

    function Framework.OnPlayerLoaded(cb)
        RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
            cb(exports.qbx_core:GetPlayerData())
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