local Prison = {}

if IsDuplicityVersion() then
    function Prison.Jail(src, minutes)
        if GetResourceState('qbx_core') == 'started' then
            exports.qbx_core:SetMetadata(src, 'injail', minutes or 5)
        elseif GetResourceState('qb-core') == 'started' then
            local p = exports['qb-core']:GetCoreObject().Functions.GetPlayer(src)
            if p then p.Functions.SetMetaData('injail', minutes or 5) end
        end
        TriggerClientEvent('prison:client:Enter', src, minutes or 5)
        return true
    end

    function Prison.Unjail(src)
        if GetResourceState('qbx_core') == 'started' then
            exports.qbx_core:SetMetadata(src, 'injail', 0)
        elseif GetResourceState('qb-core') == 'started' then
            local p = exports['qb-core']:GetCoreObject().Functions.GetPlayer(src)
            if p then p.Functions.SetMetaData('injail', 0) end
        end
        TriggerClientEvent('prison:client:UnjailPerson', src)
        return true
    end

    function Prison.IsJailed(src)
        if Bridge and Bridge.Framework and Bridge.Framework.GetMetadata then
            return (Bridge.Framework.GetMetadata(src, 'injail') or 0) > 0
        end
        return false
    end
else
    function Prison.IsJailed()
        if GetResourceState('qb-core') == 'started' then
            local data = exports['qb-core']:GetCoreObject().Functions.GetPlayerData()
            return (data and data.metadata and data.metadata.injail or 0) > 0
        end
        return false
    end
end

return Prison