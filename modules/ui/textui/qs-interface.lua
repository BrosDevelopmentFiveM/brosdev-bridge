local TextUI = {}

if not IsDuplicityVersion() then
    local isOpen = false

    local function mapPos(pos)
        if pos == 'right-center' or pos == 'right' then return 'right' end
        return 'left'
    end

    function TextUI.Show(text, options)
        local opts = options or {}
        isOpen = true
        if GetResourceState('qs-textui') == 'started' then
            pcall(function() exports['qs-textui']:displayTextUI(text or '', opts.key or opts.keybind or 'E', mapPos(opts.position)) end)
        elseif GetResourceState('qs-interface') == 'started' then
            pcall(function() exports['qs-interface']:DrawTextUI(text or '', opts.key or opts.keybind or 'E') end)
        end
    end

    function TextUI.Hide()
        isOpen = false
        if GetResourceState('qs-textui') == 'started' then
            pcall(function() exports['qs-textui']:hideTextUI() end)
        elseif GetResourceState('qs-interface') == 'started' then
            pcall(function() exports['qs-interface']:HideTextUI() end)
        end
    end

    function TextUI.IsOpen()
        return isOpen
    end
end

return TextUI