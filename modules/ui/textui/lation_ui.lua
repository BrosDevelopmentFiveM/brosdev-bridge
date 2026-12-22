local TextUI = {}

if not IsDuplicityVersion() then
    local isOpen = false

    function TextUI.Show(text, options)
        local opts = options or {}
        isOpen = true
        exports.lation_ui:showText({
            title = opts.title,
            description = text or '',
            keybind = opts.key or opts.keybind,
            icon = opts.icon,
            position = opts.position,
        })
    end

    function TextUI.Hide()
        isOpen = false
        exports.lation_ui:hideText()
    end

    function TextUI.IsOpen()
        return isOpen
    end
end

return TextUI