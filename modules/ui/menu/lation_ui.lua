local Menu = {}

if not IsDuplicityVersion() then
    function Menu.Open(data)
        local id = data.id or ('brosdev_lation_' .. math.random(100000, 999999))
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
                menu = opt.menu,
                args = opt.args,
                onSelect = opt.onSelect,
                event = opt.event,
                serverEvent = opt.serverEvent,
            }
        end
        exports.lation_ui:registerMenu({
            id = id,
            title = data.title or 'Menu',
            subtitle = data.subtitle,
            menu = data.menu,
            onExit = data.onExit,
            options = options,
        })
        exports.lation_ui:showMenu(id)
        return id
    end

    function Menu.Close()
        exports.lation_ui:hideMenu()
    end

    function Menu.Input(title, rows)
        return exports.lation_ui:input({
            title = title or 'Input',
            options = rows or {},
        })
    end

    function Menu.Alert(data)
        return exports.lation_ui:alert({
            header = data.header or data.title or 'Confirm',
            content = data.content or data.description or '',
            centered = data.centered ~= false,
            cancel = data.cancel ~= false,
            labels = data.labels,
        })
    end
end

return Menu