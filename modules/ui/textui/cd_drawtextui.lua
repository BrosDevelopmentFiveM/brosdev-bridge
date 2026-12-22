local TextUI = {}

if not IsDuplicityVersion() then
    local isOpen = false

    function TextUI.Show(text)
        isOpen = true
        TriggerEvent('cd_drawtextui:ShowUI', 'show', text or '')
    end

    function TextUI.Hide()
        isOpen = false
        TriggerEvent('cd_drawtextui:HideUI')
    end

    function TextUI.IsOpen()
        return isOpen
    end
end

return TextUI