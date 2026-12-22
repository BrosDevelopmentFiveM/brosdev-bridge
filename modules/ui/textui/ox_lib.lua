local TextUI = {}

if not IsDuplicityVersion() then
    function TextUI.Show(text, options)
        local opts = options or {}
        exports.ox_lib:showTextUI(text or '', {
            position = opts.position or 'right-center',
            icon = opts.icon,
            iconColor = opts.iconColor,
            style = opts.style,
        })
    end

    function TextUI.Hide()
        exports.ox_lib:hideTextUI()
    end

    function TextUI.IsOpen()
        return exports.ox_lib:isTextUIOpen() == true
    end
end

return TextUI