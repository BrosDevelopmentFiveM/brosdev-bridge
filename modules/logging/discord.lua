local Logging = {}

if IsDuplicityVersion() then
    local function getPlayerLines(src)
        if not src or src <= 0 then return nil end
        local lines = { ('**Player:** %s (ID: %d)'):format(GetPlayerName(src) or 'Unknown', src) }
        for _, id in ipairs(GetPlayerIdentifiers(src)) do
            if id:sub(1, 8) == 'license:' or id:sub(1, 8) == 'discord:' then
                lines[#lines + 1] = ('`%s`'):format(id)
            end
        end
        return table.concat(lines, '\n')
    end

    function Logging.Send(src, title, message, data)
        local d = data or {}
        local webhook = d.webhook or (Bridge and Bridge.Config and Bridge.Config.DiscordWebhook) or ''
        if webhook == '' then return false end

        local desc = message or ''
        local playerInfo = getPlayerLines(src)
        if playerInfo then
            desc = desc ~= '' and (desc .. '\n\n' .. playerInfo) or playerInfo
        end

        PerformHttpRequest(webhook, function() end, 'POST', json.encode({
            username = d.username or 'BrosDev Logs',
            embeds = {
                {
                    title = title or GetCurrentResourceName(),
                    description = desc,
                    color = d.color or 3447003,
                    footer = { text = GetCurrentResourceName() .. ' • ' .. os.date('%Y-%m-%d %H:%M:%S') },
                }
            },
        }), { ['Content-Type'] = 'application/json' })
        return true
    end
else
    function Logging.Send(title, message, data)
        TriggerServerEvent('brosdev-bridge:logging:server', title, message, data)
    end
end

return Logging