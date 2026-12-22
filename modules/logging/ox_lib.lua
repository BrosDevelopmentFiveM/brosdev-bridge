local Logging = {}

if IsDuplicityVersion() then
    function Logging.Send(src, title, message, data)
        local d = data or {}
        local meta = {}
        if type(d.metadata) == 'table' then
            for k, v in pairs(d.metadata) do meta[k] = v end
        end
        meta.resource = GetCurrentResourceName()
        local event = d.category or title or 'log'
        local msg = message or title or ''

        if lib and type(lib.logger) == 'function' then
            local ok = pcall(lib.logger, src or 0, event, msg)
            if ok then return true end
        end

        if GetResourceState('ox_lib') == 'started' then
            local okExport = pcall(function()
                exports.ox_lib:internal_logMessage(src or 0, event, msg, meta)
            end)
            if okExport then return true end
        end

        local webhook = d.webhook or (Bridge and Bridge.Config and Bridge.Config.DiscordWebhook) or ''
        if webhook ~= '' then
            PerformHttpRequest(webhook, function() end, 'POST', json.encode({
                username = 'BrosDev Logs',
                embeds = {{
                    title = tostring(title or 'Log'),
                    description = tostring(msg),
                    color = tonumber(d.color) or 61695,
                }}
            }), { ['Content-Type'] = 'application/json' })
            return true
        end
        return false
    end
else
    function Logging.Send(title, message, data)
        TriggerServerEvent('brosdev-bridge:logging:server', title, message, data)
    end
end

return Logging