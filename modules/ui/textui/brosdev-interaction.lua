local TextUI = {}

if not IsDuplicityVersion() then
    local isOpen = false

    function TextUI.Show(text, options)
        local opts = options or {}
        isOpen = true
        exports['brosdev-interaction']:brosdev_showTextUI(text or '', {
            key = opts.key or opts.keybind,
            footer = opts.footer,
        })
    end

    function TextUI.Hide()
        isOpen = false
        exports['brosdev-interaction']:brosdev_hideTextUI()
    end

    function TextUI.IsOpen()
        return isOpen
    end
end

return TextUI