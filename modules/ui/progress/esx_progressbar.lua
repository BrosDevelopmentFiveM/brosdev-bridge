local Progress = {}

if not IsDuplicityVersion() then
    local active = false

    function Progress.Start(data)
        local p = promise.new()
        active = true
        local disable = data.disable or {}
        exports['esx_progressbar']:Progressbar(data.label or 'Working...', data.duration or 3000, {
            FreezePlayer = disable.move == true,
            animation = data.anim and {
                type = 'anim',
                dict = data.anim.dict,
                lib = data.anim.clip or data.anim.anim,
            } or nil,
            onFinish = function()
                active = false
                p:resolve(true)
            end,
            onCancel = function()
                active = false
                p:resolve(false)
            end,
        })
        return Citizen.Await(p)
    end

    function Progress.Cancel()
        active = false
        if exports['esx_progressbar'].CancelProgressbar then
            exports['esx_progressbar']:CancelProgressbar()
        end
    end

    function Progress.IsActive()
        return active
    end
end

return Progress