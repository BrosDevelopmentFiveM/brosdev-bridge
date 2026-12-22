local Menu = {}

if not IsDuplicityVersion() then
    local cachedESX
    local function getESX()
        if cachedESX then return cachedESX end
        local ok, obj = pcall(function() return exports['es_extended']:getSharedObject() end)
        if ok and obj then cachedESX = obj end
        return cachedESX
    end

    function Menu.Open(data)
        data = data or {}
        local ESX = getESX()
        if not ESX then return nil end
        local id = data.id or ('brosdev_esx_' .. math.random(100000, 999999))
        local elements = {}
        local handlers = {}
        for i, opt in ipairs(data.options or {}) do
            local label = opt.title or opt.label or ''
            if opt.description and opt.description ~= '' then
                label = ('%s - %s'):format(label, opt.description)
            end
            elements[i] = {
                label = label,
                value = i,
                disabled = opt.disabled == true,
            }
            handlers[i] = opt
        end
        ESX.UI.Menu.Open('default', GetCurrentResourceName(), id, {
            title = data.title or 'Menu',
            align = 'top-left',
            elements = elements,
        }, function(selected, menu)
            local opt = handlers[selected.current.value]
            if not opt or opt.disabled then return end
            menu.close()
            if opt.onSelect then
                opt.onSelect(opt.args)
            elseif opt.serverEvent then
                TriggerServerEvent(opt.serverEvent, opt.args)
            elseif opt.event then
                TriggerEvent(opt.event, opt.args)
            end
        end, function(_, menu)
            menu.close()
            if data.onExit then data.onExit() end
        end)
        return id
    end

    function Menu.Close()
        local ESX = getESX()
        if ESX then ESX.UI.Menu.CloseAll() end
    end

    function Menu.Input(title, rows)
        local ESX = getESX()
        if not ESX then return nil end
        local results = {}
        for i, row in ipairs(rows or {}) do
            local p = promise.new()
            ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'brosdev_dialog_' .. i, {
                title = ('%s - %s'):format(title or 'Input', row.label or ('Field ' .. i)),
            }, function(data, menu)
                menu.close()
                local val = data.value
                if row.type == 'number' then val = tonumber(val) end
                p:resolve(val)
            end, function(_, menu)
                menu.close()
                p:resolve(nil)
            end)
            local res = Citizen.Await(p)
            if res == nil and row.required then
                return nil
            end
            results[i] = res
        end
        return results
    end

    function Menu.Alert(data)
        data = data or {}
        local ESX = getESX()
        if not ESX then return 'cancel' end
        local p = promise.new()
        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'brosdev_esx_alert', {
            title = data.header or data.title or 'Confirm',
            align = 'center',
            elements = {
                { label = (data.labels and data.labels.confirm) or 'Confirm', value = 'confirm' },
                { label = (data.labels and data.labels.cancel) or 'Cancel', value = 'cancel' },
            },
        }, function(selected, menu)
            menu.close()
            p:resolve(selected.current.value)
        end, function(_, menu)
            menu.close()
            p:resolve('cancel')
        end)
        return Citizen.Await(p)
    end
end

return Menu