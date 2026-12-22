local Framework = {}

if IsDuplicityVersion() then
    function Framework.GetPlayer(src)
        return exports.ND_Core:getPlayer(src)
    end

    function Framework.GetPlayerByIdentifier(identifier)
        local players = exports.ND_Core:getPlayers()
        for _, player in pairs(players) do
            if player.identifier == identifier or tostring(player.id) == tostring(identifier) then
                return player
            end
        end
        return nil
    end

    function Framework.GetIdentifier(src)
        local player = exports.ND_Core:getPlayer(src)
        return player and (player.identifier or tostring(player.id)) or nil
    end

    function Framework.GetName(src)
        local player = exports.ND_Core:getPlayer(src)
        if not player then return GetPlayerName(src) end
        return player.fullname or ('%s %s'):format(player.firstname or '', player.lastname or '')
    end

    function Framework.GetJob(src)
        local player = exports.ND_Core:getPlayer(src)
        if not player then return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = '', onDuty = false } end
        local jobInfo = player.jobInfo or {}
        return {
            name = player.job or 'unemployed',
            label = jobInfo.label or player.job or 'Unemployed',
            grade = jobInfo.rank or 0,
            gradeName = jobInfo.rankName or '',
            onDuty = true,
        }
    end

    function Framework.GetGang(src)
        local player = exports.ND_Core:getPlayer(src)
        if not player or not player.getGroup then
            return { name = 'none', label = 'None', grade = 0, gradeName = '' }
        end
        local gang = player.getGroup('gang')
        return {
            name = gang and gang.name or 'none',
            label = gang and gang.label or 'None',
            grade = gang and gang.rank or 0,
            gradeName = gang and gang.rankName or '',
        }
    end

    function Framework.GetMoney(src, account)
        local player = exports.ND_Core:getPlayer(src)
        if not player then return 0 end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return player[acc] or 0
    end

    function Framework.AddMoney(src, account, amount, reason)
        local player = exports.ND_Core:getPlayer(src)
        if not player then return false end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return player.addMoney(acc, amount, reason or 'brosdev-bridge')
    end

    function Framework.RemoveMoney(src, account, amount, reason)
        local player = exports.ND_Core:getPlayer(src)
        if not player then return false end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return player.deductMoney(acc, amount, reason or 'brosdev-bridge')
    end

    function Framework.GetMetadata(src, key)
        local player = exports.ND_Core:getPlayer(src)
        if not player or not player.getMetadata then return nil end
        return player.getMetadata(key)
    end

    function Framework.SetMetadata(src, key, value)
        local player = exports.ND_Core:getPlayer(src)
        if not player or not player.setMetadata then return false end
        player.setMetadata(key, value)
        return true
    end

    function Framework.IsAdmin(src)
        return IsPlayerAceAllowed(src, 'admin') or IsPlayerAceAllowed(src, 'command')
    end

    function Framework.GetPlayers()
        local list = {}
        local players = exports.ND_Core:getPlayers()
        for src, _ in pairs(players) do
            list[#list + 1] = src
        end
        return list
    end

    function Framework.OnPlayerLoaded(cb)
        AddEventHandler('ND:characterLoaded', function(player)
            if player and player.source then
                cb(player.source, player)
            end
        end)
    end

    function Framework.OnPlayerUnload(cb)
        AddEventHandler('ND:characterUnloaded', function(src)
            cb(src)
        end)
    end
else
    function Framework.GetPlayerData()
        return exports.ND_Core:getPlayer() or {}
    end

    function Framework.GetIdentifier()
        local player = exports.ND_Core:getPlayer()
        return player and (player.identifier or tostring(player.id)) or nil
    end

    function Framework.GetName()
        local player = exports.ND_Core:getPlayer()
        if not player then return GetPlayerName(PlayerId()) end
        return player.fullname or ('%s %s'):format(player.firstname or '', player.lastname or '')
    end

    function Framework.GetJob()
        local player = exports.ND_Core:getPlayer()
        if not player then return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = '', onDuty = false } end
        local jobInfo = player.jobInfo or {}
        return {
            name = player.job or 'unemployed',
            label = jobInfo.label or player.job or 'Unemployed',
            grade = jobInfo.rank or 0,
            gradeName = jobInfo.rankName or '',
            onDuty = true,
        }
    end

    function Framework.GetGang()
        return { name = 'none', label = 'None', grade = 0, gradeName = '' }
    end

    function Framework.GetMoney(account)
        local player = exports.ND_Core:getPlayer()
        if not player then return 0 end
        local acc = account == 'money' and 'cash' or (account or 'cash')
        return player[acc] or 0
    end

    function Framework.IsLoaded()
        return exports.ND_Core:getPlayer() ~= nil
    end

    function Framework.OnPlayerLoaded(cb)
        RegisterNetEvent('ND:characterLoaded', function(character)
            cb(character)
        end)
    end

    function Framework.OnPlayerUnload(cb)
        RegisterNetEvent('ND:characterUnloaded', function()
            cb()
        end)
    end

    function Framework.OnJobUpdate(cb)
        RegisterNetEvent('ND:updateCharacter', function(character)
            if character then
                local jobInfo = character.jobInfo or {}
                cb({
                    name = character.job or 'unemployed',
                    label = jobInfo.label or character.job or 'Unemployed',
                    grade = jobInfo.rank or 0,
                    gradeName = jobInfo.rankName or '',
                    onDuty = true,
                })
            end
        end)
    end
end

return Framework