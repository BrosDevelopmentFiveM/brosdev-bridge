local Menu = {}

if not IsDuplicityVersion() then
    local menuOpen = false

    local function drawTxt(text, x, y, scale, center, r, g, b, a)
        SetTextFont(4)
        SetTextScale(scale, scale)
        SetTextColour(r or 255, g or 255, b or 255, a or 255)
        SetTextCentre(center == true)
        SetTextOutline()
        BeginTextCommandDisplayText('STRING')
        AddTextComponentSubstringPlayerName(text)
        EndTextCommandDisplayText(x, y)
    end

    function Menu.Open(data)
        menuOpen = false
        Wait(0)
        local options = data.options or {}
        if #options == 0 then return nil end

        menuOpen = true
        local idx = 1
        CreateThread(function()
            while menuOpen do
                DisableControlAction(0, 172, true)
                DisableControlAction(0, 173, true)
                DisableControlAction(0, 191, true)
                DisableControlAction(0, 177, true)

                if IsDisabledControlJustReleased(0, 172) then
                    idx = idx > 1 and idx - 1 or #options
                elseif IsDisabledControlJustReleased(0, 173) then
                    idx = idx < #options and idx + 1 or 1
                elseif IsDisabledControlJustReleased(0, 191) then
                    local opt = options[idx]
                    if opt and not opt.disabled then
                        menuOpen = false
                        if opt.onSelect then
                            opt.onSelect(opt.args)
                        elseif opt.serverEvent then
                            TriggerServerEvent(opt.serverEvent, opt.args)
                        elseif opt.event then
                            TriggerEvent(opt.event, opt.args)
                        end
                    end
                elseif IsDisabledControlJustReleased(0, 177) then
                    menuOpen = false
                    if data.onExit then data.onExit() end
                end

                local h = 0.036
                local totalH = (#options + 1) * h
                local startY = 0.25
                DrawRect(0.16, startY - h / 2, 0.22, h, 25, 118, 210, 230)
                drawTxt(data.title or 'Menu', 0.16, startY - h / 2 - 0.013, 0.38, true)

                for i, opt in ipairs(options) do
                    local y = startY + (i - 0.5) * h
                    local selected = (i == idx)
                    DrawRect(0.16, y, 0.22, h, selected and 240 or 15, selected and 240 or 15, selected and 240 or 20, selected and 235 or 200)
                    local tr, tg, tb = selected and 15 or 240, selected and 15 or 240, selected and 20 or 240
                    if opt.disabled then tr, tg, tb = 120, 120, 120 end
                    drawTxt(opt.title or opt.label or '', 0.056, y - 0.013, 0.34, false, tr, tg, tb, 255)
                end

                if options[idx] and options[idx].description and options[idx].description ~= '' then
                    local descY = startY + (#options + 0.5) * h
                    DrawRect(0.16, descY, 0.22, h, 10, 10, 15, 200)
                    drawTxt(options[idx].description, 0.056, descY - 0.012, 0.30, false, 200, 200, 200, 255)
                end

                Wait(0)
            end
        end)
        return data.id or 'native_menu'
    end

    function Menu.Close()
        menuOpen = false
    end

    function Menu.Input(title, rows)
        local results = {}
        for i, row in ipairs(rows or {}) do
            AddTextEntry('BROSDEV_INPUT', ('%s: %s'):format(title or 'Input', row.label or ('Field ' .. i)))
            DisplayOnscreenKeyboard(1, 'BROSDEV_INPUT', '', tostring(row.default or ''), '', '', '', 64)
            while UpdateOnscreenKeyboard() == 0 do
                DisableAllControlActions(0)
                Wait(0)
            end
            if UpdateOnscreenKeyboard() == 2 then
                return nil
            end
            local val = GetOnscreenKeyboardResult()
            if row.type == 'number' then
                val = tonumber(val)
            elseif row.type == 'checkbox' then
                val = val == 'true' or val == '1' or val == 'yes'
            end
            results[i] = val
        end
        return results
    end

    function Menu.Alert(data)
        local p = promise.new()
        Menu.Open({
            title = data.header or data.title or 'Confirm',
            options = {
                { title = (data.labels and data.labels.confirm) or 'Confirm', description = data.content, onSelect = function() p:resolve('confirm') end },
                { title = (data.labels and data.labels.cancel) or 'Cancel', onSelect = function() p:resolve('cancel') end },
            },
            onExit = function() p:resolve('cancel') end,
        })
        return Citizen.Await(p)
    end
end

return Menu