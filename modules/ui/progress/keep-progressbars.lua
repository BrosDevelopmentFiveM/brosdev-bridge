local Progress = {}

if not IsDuplicityVersion() then
    local active = false

    function Progress.Start(data)
        local p = promise.new()
        active = true
        local res = GetResourceState('keep-progressbars') == 'started' and 'keep-progressbars' or 'keep-progressbar'
        local disable = data.disable or {}
        exports[res]:Start({
            label = data.label or 'Working...',
            duration = data.duration or 3000,
            useWhileDead = data.useWhileDead == true,
            canCancel = data.canCancel ~= false,
            disable = {
                move = disable.move == true,
                car = disable.car == true,
                mouse = disable.mouse == true,
                combat = disable.combat == true,
            },
            anim = data.anim and {
                dict = data.anim.dict,
                clip = data.anim.clip or data.anim.anim,
                flag = data.anim.flag or 49,
            } or nil,
        }, function(cancelled)
            active = false
            p:resolve(not cancelled)
        end)
        return Citizen.Await(p)
    end

    function Progress.Cancel()
        active = false
        local res = GetResourceState('keep-progressbars') == 'started' and 'keep-progressbars' or 'keep-progressbar'
        if exports[res].Cancel then
            exports[res]:Cancel()
        end
    end

    function Progress.IsActive()
        return active
    end
end

return Progress