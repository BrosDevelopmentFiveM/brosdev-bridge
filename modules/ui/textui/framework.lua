local TextUI = {}

if not IsDuplicityVersion() then
    local isOpen = false

    function TextUI.Show(text, options)
        local opts = options or {}
        isOpen = true
        if GetResourceState('qb-core') == 'started' then
            exports['qb-core']:DrawText(text or '', opts.position or 'left')
        elseif GetResourceState('esx_textui') == 'started' then
            exports['esx_textui']:TextUI(text or '', opts.type or 'info')
        elseif GetResourceState('es_extended') == 'started' then
            local ESX = exports['es_extended']:getSharedObject()
            if ESX.TextUI then ESX.TextUI(text or '') end
        end
    end

    function TextUI.Hide()
        isOpen = false
        if GetResourceState('qb-core') == 'started' then
            exports['qb-core']:HideText()
        elseif GetResourceState('esx_textui') == 'started' then
            exports['esx_textui']:HideUI()
        elseif GetResourceState('es_extended') == 'started' then
            local ESX = exports['es_extended']:getSharedObject()
            if ESX.HideUI then ESX.HideUI() end
        end
    end

    function TextUI.IsOpen()
        return isOpen
    end
end

return TextUI