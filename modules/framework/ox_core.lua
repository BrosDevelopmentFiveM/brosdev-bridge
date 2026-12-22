local Framework = {}

if not Ox then
    local chunk = LoadResourceFile('ox_core', 'lib/init.lua')
    if chunk then
        local fn = load(chunk, '@@ox_core/lib/init.lua')
        if fn then pcall(fn) end
    end
end

if IsDuplicityVersion() then
    function Framework.GetPlayer(src)
        return Ox and Ox.GetPlayer(src) or nil
    end

    function Framework.GetPlayerByIdentifier(identifier)
        if not Ox then return nil end
        return Ox.GetPlayerFromFilter({ stateId = identifier })
    end

    function Framework.GetIdentifier(src)
        local player = Ox and Ox.GetPlayer(src)
        return player and (player.stateId or tostring(player.charId)) or nil
    end

    function Framework.GetName(src)
        local player = Ox and Ox.GetPlayer(src)
        if not player then return GetPlayerName(src) end
        return ('%s %s'):format(player.get('firstName') or '', player.get('lastName') or '')
    end

    function Framework.GetJob(src)
        local player = Ox and Ox.GetPlayer(src)
        if not player then return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = '', onDuty = false } end
        local group, grade = player.getGroupByType('job')
        return {
            name = group or 'unemployed',
            label = group or 'Unemployed',
            grade = grade or 0,
            gradeName = '',
            onDuty = group ~= nil,
        }
    end

    function Framework.GetGang(src)
        local player = Ox and Ox.GetPlayer(src)
        if not player then return { name = 'none', label = 'None', grade = 0, gradeName = '' } end
        local group, grade = player.getGroupByType('gang')
        return {
            name = group or 'none',
            label = group or 'None',
            grade = grade or 0,
            gradeName = '',
        }
    end

    function Framework.GetMoney(src, account)
        local player = Ox and Ox.GetPlayer(src)
        if not player then return 0 end
        if account == 'bank' then
            local acc = player.getAccount()
            return acc and acc.get('balance') or 0
        end
        if GetResourceState('ox_inventory') == 'started' then
            return exports.ox_inventory:GetItemCount(src, 'money') or 0
        end
        return 0
    end

    function Framework.AddMoney(src, account, amount, reason)
        local player = Ox and Ox.GetPlayer(src)
        if not player then return false end
        if account == 'bank' then
            local acc = player.getAccount()
            if not acc then return false end
            return acc.addBalance({ amount = amount, message = reason or 'brosdev-bridge' })
        end
        if GetResourceState('ox_inventory') == 'started' then
            return exports.ox_inventory:AddItem(src, 'money', amount)
        end
        return false
    end

    function Framework.RemoveMoney(src, account, amount, reason)
        local player = Ox and Ox.GetPlayer(src)
        if not player then return false end
        if account == 'bank' then
            local acc = player.getAccount()
            if not acc then return false end
            return acc.removeBalance({ amount = amount, message = reason or 'brosdev-bridge' })
        end
        if GetResourceState('ox_inventory') == 'started' then
            return exports.ox_inventory:RemoveItem(src, 'money', amount)
        end
        return false
    end

    function Framework.GetMetadata(src, key)
        local player = Ox and Ox.GetPlayer(src)
        return player and player.get(key) or nil
    end

    function Framework.SetMetadata(src, key, value)
        local player = Ox and Ox.GetPlayer(src)
        if not player then return false end
        player.set(key, value, true)
        return true
    end

    function Framework.IsAdmin(src)
        return IsPlayerAceAllowed(src, 'command') or IsPlayerAceAllowed(src, 'admin')
    end

    function Framework.GetPlayers()
        local list = {}
        if not Ox then return list end
        for _, player in ipairs(Ox.GetPlayers()) do
            list[#list + 1] = player.source
        end
        return list
    end

    function Framework.OnPlayerLoaded(cb)
        AddEventHandler('ox:playerLoaded', function(playerId, userId, charId)
            cb(playerId, { userId = userId, charId = charId })
        end)
    end

    function Framework.OnPlayerUnload(cb)
        AddEventHandler('ox:playerLogout', function(playerId)
            cb(playerId)
        end)
    end
else
    function Framework.GetPlayerData()
        return Ox and Ox.GetPlayer() or {}
    end

    function Framework.GetIdentifier()
        local player = Ox and Ox.GetPlayer()
        return player and player.stateId or nil
    end

    function Framework.GetName()
        local player = Ox and Ox.GetPlayer()
        if not player then return GetPlayerName(PlayerId()) end
        return ('%s %s'):format(player.get('firstName') or '', player.get('lastName') or '')
    end

    function Framework.GetJob()
        local player = Ox and Ox.GetPlayer()
        if not player then return { name = 'unemployed', label = 'Unemployed', grade = 0, gradeName = '', onDuty = false } end
        local group, grade = player.getGroupByType('job')
        return {
            name = group or 'unemployed',
            label = group or 'Unemployed',
            grade = grade or 0,
            gradeName = '',
            onDuty = group ~= nil,
        }
    end

    function Framework.GetGang()
        local player = Ox and Ox.GetPlayer()
        if not player then return { name = 'none', label = 'None', grade = 0, gradeName = '' } end
        local group, grade = player.getGroupByType('gang')
        return {
            name = group or 'none',
            label = group or 'None',
            grade = grade or 0,
            gradeName = '',
        }
    end

    function Framework.GetMoney(account)
        if account ~= 'bank' and GetResourceState('ox_inventory') == 'started' then
            return exports.ox_inventory:GetItemCount('money') or 0
        end
        return 0
    end

    function Framework.IsLoaded()
        local player = Ox and Ox.GetPlayer()
        return player ~= nil and player.charId ~= nil
    end

    function Framework.OnPlayerLoaded(cb)
        AddEventHandler('ox:playerLoaded', function()
            cb(Ox and Ox.GetPlayer() or {})
        end)
    end

    function Framework.OnPlayerUnload(cb)
        AddEventHandler('ox:playerLogout', function()
            cb()
        end)
    end

    function Framework.OnJobUpdate(cb)
        AddEventHandler('ox:setGroup', function(name, grade)
            cb({
                name = name or 'unemployed',
                label = name or 'Unemployed',
                grade = grade or 0,
                gradeName = '',
                onDuty = name ~= nil,
            })
        end)
    end
end

return Framework