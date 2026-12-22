local Minigame = {}

if not IsDuplicityVersion() then
    local function drawTxt(text, x, y)
        SetTextFont(4)
        SetTextScale(0.35, 0.35)
        SetTextColour(255, 255, 255, 255)
        SetTextCentre(true)
        SetTextOutline()
        BeginTextCommandDisplayText('STRING')
        AddTextComponentSubstringPlayerName(text)
        EndTextCommandDisplayText(x, y)
    end

    function Minigame.SkillCheck(difficulty, iterations)
        local rounds = iterations or 1
        local speed = difficulty == 'hard' and 0.016 or (difficulty == 'easy' and 0.008 or 0.012)
        local zoneWidth = difficulty == 'hard' and 0.032 or (difficulty == 'easy' and 0.060 or 0.044)
        local barWidth = 0.22

        for _ = 1, rounds do
            local cursor = 0.0
            local dir = 1
            local zoneCenter = math.random(25, 80) / 100
            local halfZone = zoneWidth / barWidth / 2
            local passed = nil

            while passed == nil do
                DisableControlAction(0, 38, true)
                DisableControlAction(0, 177, true)

                local dt = GetFrameTime() * 60.0
                cursor = cursor + (speed * dt * dir)
                if cursor >= 1.0 then
                    cursor = 1.0
                    dir = -1
                elseif cursor <= 0.0 then
                    cursor = 0.0
                    dir = 1
                end

                local baseX = 0.5 - (barWidth / 2)
                DrawRect(0.5, 0.84, barWidth, 0.028, 15, 15, 20, 210)
                DrawRect(baseX + barWidth * zoneCenter, 0.84, zoneWidth, 0.024, 46, 204, 113, 210)
                DrawRect(baseX + barWidth * cursor, 0.84, 0.006, 0.034, 255, 255, 255, 255)
                drawTxt('PRESS [E]', 0.5, 0.80)

                if IsDisabledControlJustReleased(0, 38) then
                    passed = math.abs(cursor - zoneCenter) <= halfZone
                elseif IsDisabledControlJustReleased(0, 177) then
                    passed = false
                end

                Wait(0)
            end

            if not passed then
                return false
            end
            Wait(150)
        end

        return true
    end

    function Minigame.Lockpick(difficulty, pins)
        return Minigame.SkillCheck(difficulty or 'medium', pins or 3)
    end

    function Minigame.Hack(difficulty)
        return Minigame.SkillCheck(difficulty or 'hard', 3)
    end
end

return Minigame