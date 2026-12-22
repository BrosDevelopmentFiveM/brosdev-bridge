local Logging = {}

if IsDuplicityVersion() then
    function Logging.Send(src, title, message, data)
        local d = data or {}
        local level = d.level or 'info'
        local dataset = d.dataset or d.category or 'default'
        local meta = {}
        if type(d.metadata) == 'table' then
            for k, v in pairs(d.metadata) do meta[k] = v end
        end
        if src and src > 0 then
            meta.playerSource = src
        end
        meta.resource = GetCurrentResourceName()
        if title and title ~= '' then
            meta.title = title
        end

        if GetResourceState('fmsdk') == 'started' then
            return pcall(function() exports.fmsdk:Log(dataset, level, message or title or '', meta) end)
        elseif GetResourceState('fivemanage') == 'started' then
            return pcall(function() exports.fivemanage:log(level, ('[%s] %s'):format(title or dataset, message or ''), meta) end)
        end
        return false
    end
else
    function Logging.Send(title, message, data)
        TriggerServerEvent('brosdev-bridge:logging:server', title, message, data)
    end
end

return Logging