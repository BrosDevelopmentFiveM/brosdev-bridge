local TextUI = {}

if not IsDuplicityVersion() then
    local isOpen = false

    function TextUI.Show(text)
        isOpen = true
        exports['jg-textui']:DrawText(text or '')
    end

    function TextUI.Hide()
        isOpen = false
        exports['jg-textui']:HideText()
    end

    function TextUI.IsOpen()
        return isOpen
    end
end

return TextUI