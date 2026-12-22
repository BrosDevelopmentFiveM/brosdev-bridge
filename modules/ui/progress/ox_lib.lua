local Progress = {}

if not IsDuplicityVersion() then
    function Progress.Start(data)
        local opts = {
            duration = data.duration or 3000,
            label = data.label or 'Working...',
            useWhileDead = data.useWhileDead == true,
            canCancel = data.canCancel ~= false,
            disable = data.disable or { move = true, car = true, combat = true },
            anim = data.anim and {
                dict = data.anim.dict,
                clip = data.anim.clip or data.anim.anim,
                flag = data.anim.flag or 49,
            } or nil,
            prop = data.prop,
        }
        if data.circle then
            return exports.ox_lib:progressCircle(opts) == true
        end
        return exports.ox_lib:progressBar(opts) == true
    end

    function Progress.Cancel()
        exports.ox_lib:cancelProgress()
    end

    function Progress.IsActive()
        return exports.ox_lib:progressActive() == true
    end
end

return Progress