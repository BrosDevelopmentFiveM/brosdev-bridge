local Progress = {}

if not IsDuplicityVersion() then
    function Progress.Start(data)
        return exports.lation_ui:progressBar({
            label = data.label or 'Working...',
            description = data.description,
            duration = data.duration or 3000,
            icon = data.icon,
            useWhileDead = data.useWhileDead == true,
            canCancel = data.canCancel ~= false,
            disable = data.disable or { move = true, car = true, combat = true },
            anim = data.anim and {
                dict = data.anim.dict,
                clip = data.anim.clip or data.anim.anim,
                flag = data.anim.flag or 49,
            } or nil,
            prop = data.prop,
        }) == true
    end

    function Progress.Cancel()
        if exports.lation_ui.cancelProgress then
            exports.lation_ui:cancelProgress()
        end
    end

    function Progress.IsActive()
        if exports.lation_ui.progressActive then
            return exports.lation_ui:progressActive() == true
        end
        return false
    end
end

return Progress