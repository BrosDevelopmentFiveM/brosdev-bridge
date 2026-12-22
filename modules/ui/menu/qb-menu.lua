local Menu = {}

if not IsDuplicityVersion() then
    function Menu.Open(data)
        data = data or {}
        local menuList = {
            {
                header = data.title or 'Menu',
                isMenuHeader = true,
            }
        }
        for _, opt in ipairs(data.options or {}) do
            menuList[#menuList + 1] = {
                header = opt.title or opt.label or '',
                txt = opt.description or '',
                icon = opt.icon,
                disabled = opt.disabled == true,
                params = {
                    isAction = opt.onSelect ~= nil,
                    isServer = opt.serverEvent ~= nil,
                    event = opt.onSelect and function(args)
                        opt.onSelect(args)
                    end or (opt.serverEvent or opt.event),
                    args = opt.args,
                },
            }
        end
        if data.menu then
            menuList[#menuList + 1] = {
                header = 'Back',
                icon = 'fas fa-arrow-left',
                params = {
                    isAction = true,
                    event = function()
                        if data.onExit then data.onExit() end
                    end,
                },
            }
        end
        exports['qb-menu']:openMenu(menuList)
        return data.id or 'qb_menu'
    end

    function Menu.Close()
        exports['qb-menu']:closeMenu()
    end

    function Menu.Input(title, rows)
        if GetResourceState('qb-input') ~= 'started' then return nil end
        local inputs = {}
        for i, row in ipairs(rows or {}) do
            local rType = 'text'
            if row.type == 'number' or row.type == 'slider' then
                rType = 'number'
            elseif row.type == 'select' then
                rType = 'select'
            elseif row.type == 'checkbox' then
                rType = 'checkbox'
            elseif row.password then
                rType = 'password'
            end
            local mappedOpts = nil
            if row.options then
                mappedOpts = {}
                for j, o in ipairs(row.options) do
                    if type(o) == 'table' then
                        mappedOpts[j] = { value = o.value, text = o.label or tostring(o.value) }
                    else
                        mappedOpts[j] = { value = o, text = tostring(o) }
                    end
                end
            end
            inputs[i] = {
                text = row.label or ('Field ' .. i),
                name = 'field_' .. i,
                type = rType,
                isRequired = row.required == true,
                default = row.default,
                options = mappedOpts,
            }
        end
        local dialog = exports['qb-input']:ShowInput({
            header = title or 'Input',
            submitText = 'Submit',
            inputs = inputs,
        })
        if not dialog then return nil end
        local ordered = {}
        for i = 1, #inputs do
            local val = dialog['field_' .. i]
            if rows[i] and (rows[i].type == 'number' or rows[i].type == 'slider') then
                val = tonumber(val)
            elseif rows[i] and rows[i].type == 'checkbox' then
                val = val == 'true' or val == true
            end
            ordered[i] = val
        end
        return ordered
    end

    function Menu.Alert(data)
        data = data or {}
        local p = promise.new()
        exports['qb-menu']:openMenu({
            { header = data.header or data.title or 'Confirm', txt = data.content or '', isMenuHeader = true },
            {
                header = (data.labels and data.labels.confirm) or 'Confirm',
                icon = 'fas fa-check',
                params = { isAction = true, event = function() p:resolve('confirm') end },
            },
            {
                header = (data.labels and data.labels.cancel) or 'Cancel',
                icon = 'fas fa-times',
                params = { isAction = true, event = function() p:resolve('cancel') end },
            },
        })
        return Citizen.Await(p)
    end
end

return Menu