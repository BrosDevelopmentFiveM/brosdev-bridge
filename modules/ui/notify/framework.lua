local Notify = {}
local nativeEvt = (('brosdev-bridge:%s:notify:native'):format(GetCurrentResourceName())):format(GetCurrentResourceName())
local cachedQB, cachedESX

local function getQB()
    if cachedQB then return cachedQB end
    local ok, obj = pcall(function() return exports['qb-core']:GetCoreObject() end)
    if ok and obj then cachedQB = obj end
    return cachedQB
end

local function getESX()
    if cachedESX then return cachedESX end
    local ok, obj = pcall(function() return exports['es_extended']:getSharedObject() end)
    if ok and obj then cachedESX = obj end
    return cachedESX
end

local function normalizeArgs(a, b, c, d)
    if type(a) == 'table' then
        return a.message or a.description or '', a.type or 'info', a.duration or 5000, a.title
    end
    return a or '', b or 'info', c or 5000, d
end

if IsDuplicityVersion() then
    function Notify.Send(src, a, b, c, d)
        if not src or src <= 0 then return end
        local msg, nType, duration, title = normalizeArgs(a, b, c, d)
        if GetResourceState('qbx_core') == 'started' then
            pcall(function() exports.qbx_core:Notify(src, msg, nType == 'info' and 'inform' or nType, duration, title) end)
        elseif GetResourceState('qb-core') == 'started' then
            TriggerClientEvent('QBCore:Notify', src, msg, nType == 'info' and 'primary' or nType, duration)
        elseif GetResourceState('es_extended') == 'started' then
            TriggerClientEvent('esx:showNotification', src, msg, nType, duration)
        else
            TriggerClientEvent(nativeEvt, src, msg)
        end
    end
else
    RegisterNetEvent(nativeEvt, function(msg)
        BeginTextCommandThefeedPost('STRING')
        AddTextComponentSubstringPlayerName(msg)
        EndTextCommandThefeedPostTicker(false, true)
    end)

    function Notify.Send(a, b, c, d)
        local msg, nType, duration, title = normalizeArgs(a, b, c, d)
        if GetResourceState('qbx_core') == 'started' then
            pcall(function() exports.qbx_core:Notify(msg, nType == 'info' and 'inform' or nType, duration, title) end)
        elseif GetResourceState('qb-core') == 'started' then
            local QBCore = getQB()
            if QBCore then QBCore.Functions.Notify(msg, nType == 'info' and 'primary' or nType, duration) end
        elseif GetResourceState('es_extended') == 'started' then
            local ESX = getESX()
            if ESX then ESX.ShowNotification(msg, nType, duration) end
        else
            BeginTextCommandThefeedPost('STRING')
            AddTextComponentSubstringPlayerName(msg)
            EndTextCommandThefeedPostTicker(false, true)
        end
    end
end

return Notify