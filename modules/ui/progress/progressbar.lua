local Progress = {}

if not IsDuplicityVersion() then
    local active = false

    function Progress.Start(data)
        local p = promise.new()
        active = true
        local disable = data.disable or {}
        exports['progressbar']:Progress({
            name = data.name or 'brosdev_progress',
            duration = data.duration or 3000,
            label = data.label or 'Working...',
            useWhileDead = data.useWhileDead == true,
            canCancel = data.canCancel ~= false,
            controlDisables = {
                disableMovement = disable.move == true,
                disableCarMovement = disable.car == true,
                disableMouse = disable.mouse == true,
                disableCombat = disable.combat == true,
            },
            animation = data.anim and {
                animDict = data.anim.dict,
                anim = data.anim.clip or data.anim.anim,
                flags = data.anim.flag or 49,
            } or {},
            prop = data.prop and {
                model = data.prop.model,
                bone = data.prop.bone,
                coords = data.prop.pos,
                rotation = data.prop.rot,
            } or {},
        }, function(cancelled)
            active = false
            p:resolve(not cancelled)
        end)
        return Citizen.Await(p)
    end

    function Progress.Cancel()
        active = false
        TriggerEvent('progressbar:client:cancel')
    end

    function Progress.IsActive()
        return active
    end
end

return Progress