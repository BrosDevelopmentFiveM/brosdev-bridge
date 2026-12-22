local Menu = {}

if not IsDuplicityVersion() then
    function Menu.Open(data)
        local id = data.id or ('brosdev_menu_' .. math.random(100000, 999999))
        local options = {}
        for i, opt in ipairs(data.options or {}) do
            options[i] = {
                title = opt.title or opt.label or '',
                description = opt.description,
                icon = opt.icon,
                iconColor = opt.iconColor,
                disabled = opt.disabled == true,
                arrow = opt.arrow == true,
                metadata = opt.metadata,
                image = opt.image,
                menu = opt.menu,
                args = opt.args,
                onSelect = opt.onSelect,
                event = opt.event,
                serverEvent = opt.serverEvent,
            }
        end
        exports.ox_lib:registerContext({
            id = id,
            title = data.title or 'Menu',
            menu = data.menu,
            onExit = data.onExit,
            options = options,
        })
        exports.ox_lib:showContext(id)
        return id
    end

    function Menu.Close()
        exports.ox_lib:hideContext(false)
    end

    function Menu.Input(title, rows, options)
        return exports.ox_lib:inputDialog(title or 'Input', rows or {}, options)
    end

    function Menu.Alert(data)
        return exports.ox_lib:alertDialog({
            header = data.header or data.title or 'Confirm',
            content = data.content or data.description or '',
            centered = data.centered ~= false,
            cancel = data.cancel ~= false,
            labels = data.labels,
        })
    end
end

return Menu