local TextUI = {}

if not IsDuplicityVersion() then
    local isOpen = false
    local currentText = ''
    local threadToken = 0

    function TextUI.Show(text)
        currentText = text or ''
        if isOpen then return end
        isOpen = true
        threadToken = threadToken + 1
        local myToken = threadToken
        CreateThread(function()
            while isOpen and threadToken == myToken do
                BeginTextCommandDisplayHelp('STRING')
                AddTextComponentSubstringPlayerName(currentText)
                EndTextCommandDisplayHelp(0, false, true, -1)
                Wait(0)
            end
        end)
    end

    function TextUI.Hide()
        isOpen = false
        ClearAllHelpMessages()
    end

    function TextUI.IsOpen()
        return isOpen
    end
end

return TextUI