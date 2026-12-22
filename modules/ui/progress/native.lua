local Progress = {}

if not IsDuplicityVersion() then
    local active = false
    local cancelled = false

    local function drawText(text, x, y)
        SetTextFont(4)
        SetTextScale(0.36, 0.36)
        SetTextColour(255, 255, 255, 255)
        SetTextCentre(true)
        SetTextOutline()
        BeginTextCommandDisplayText('STRING')
        AddTextComponentSubstringPlayerName(text)
        EndTextCommandDisplayText(x, y)
    end

    function Progress.Start(data)
        if active then return false end
        data = data or {}
        active = true
        cancelled = false

        local ped = PlayerPedId()
        local duration = math.max(1, tonumber(data.duration) or 3000)
        local canCancel = data.canCancel ~= false
        local disable = data.disable or {}
        local anim = data.anim

        if anim and anim.dict then
            RequestAnimDict(anim.dict)
            local t = GetGameTimer() + 3000
            while not HasAnimDictLoaded(anim.dict) and GetGameTimer() < t do Wait(10) end
            if HasAnimDictLoaded(anim.dict) then
                TaskPlayAnim(ped, anim.dict, anim.clip or anim.anim, 8.0, -8.0, -1, anim.flag or 49, 0.0, false, false, false)
            end
        end

        local startTime = GetGameTimer()
        local endTime = startTime + duration

        while GetGameTimer() < endTime and active and not cancelled do
            if not data.useWhileDead and IsEntityDead(ped) then
                cancelled = true
                break
            end
            if canCancel and (IsControlJustReleased(0, 73) or IsControlJustReleased(0, 200)) then
                cancelled = true
                break
            end
            if disable.move then
                DisableControlAction(0, 30, true)
                DisableControlAction(0, 31, true)
                DisableControlAction(0, 21, true)
                DisableControlAction(0, 22, true)
            end
            if disable.car then
                DisableControlAction(0, 71, true)
                DisableControlAction(0, 72, true)
                DisableControlAction(0, 63, true)
                DisableControlAction(0, 64, true)
            end
            if disable.combat then
                DisablePlayerFiring(PlayerId(), true)
                DisableControlAction(0, 24, true)
                DisableControlAction(0, 25, true)
            end

            local pct = math.min(1.0, (GetGameTimer() - startTime) / duration)
            DrawRect(0.5, 0.88, 0.18, 0.032, 15, 15, 20, 200)
            DrawRect(0.5 - 0.088 + (0.176 * pct) / 2, 0.88, 0.176 * pct, 0.022, 66, 153, 225, 230)
            drawText(data.label or 'Working...', 0.5, 0.866)
            Wait(0)
        end

        if anim and anim.dict then
            StopAnimTask(ped, anim.dict, anim.clip or anim.anim, 1.0)
            RemoveAnimDict(anim.dict)
        end

        local success = not cancelled and active
        active = false
        cancelled = false
        return success
    end

    function Progress.Cancel()
        if active then
            cancelled = true
        end
    end

    function Progress.IsActive()
        return active
    end
end

return Progress