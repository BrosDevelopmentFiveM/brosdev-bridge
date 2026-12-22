local Progress = {}

if not IsDuplicityVersion() then
    local active = false

    function Progress.Start(data)
        if active then return false end
        data = data or {}
        active = true
        local duration = data.duration or 3000
        local disable = data.disable or {}
        local anim = data.anim and {
            animDict = data.anim.dict,
            anim = data.anim.clip or data.anim.anim,
            flags = data.anim.flag or 49,
        } or nil
        local prop = data.prop and {
            model = data.prop.model,
            bone = data.prop.bone,
            coords = data.prop.pos,
            rotation = data.prop.rot,
        } or nil
        local controls = {
            disableMovement = disable.move == true,
            disableCarMovement = disable.car == true,
            disableMouse = disable.mouse == true,
            disableCombat = disable.combat == true,
        }

        local ok, res = pcall(function()
            return exports['qs-interface']:ProgressBar({
                duration = duration,
                label = data.label or 'Working...',
                useWhileDead = data.useWhileDead == true,
                canCancel = data.canCancel ~= false,
                controlDisables = controls,
                animation = anim,
                prop = prop,
            })
        end)

        if ok then
            active = false
            return res == true
        end

        Wait(duration)
        local finished = active
        active = false
        return finished
    end

    function Progress.Cancel()
        active = false
        pcall(function() exports['qs-interface']:CancelProgress() end)
    end

    function Progress.IsActive()
        return active
    end
end

return Progress