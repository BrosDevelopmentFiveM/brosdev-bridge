local TextUI = {}

if not IsDuplicityVersion() then
    local isOpen = false

    function TextUI.Show(text, options)
        local opts = options or {}
        isOpen = true
        exports['okokTextUI']:Open(text or '', opts.color or 'lightblue', opts.position or 'left', opts.sound ~= false)
    end

    function TextUI.Hide()
        isOpen = false
        exports['okokTextUI']:Close()
    end

    function TextUI.IsOpen()
        return isOpen
    end
end

return TextUI