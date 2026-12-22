local Logging = {}

if IsDuplicityVersion() then
    function Logging.Send(src, title, message, data)
        local d = data or {}
        local res = GetResourceState('fm-logs') == 'started' and 'fm-logs' or 'fivemerr'
        if GetResourceState(res) ~= 'started' then return false end
        local ok = pcall(function()
            exports[res]:createLog({
                LogType = d.category or d.dataset or 'Player',
                Message = ('%s: %s'):format(title or 'Log', message or ''),
                Level = d.level or 'info',
                Resource = GetCurrentResourceName(),
                Source = src or 0,
                Metadata = d.metadata or {},
            })
        end)
        return ok
    end
else
    function Logging.Send(title, message, data)
        TriggerServerEvent('brosdev-bridge:logging:server', title, message, data)
    end
end

return Logging