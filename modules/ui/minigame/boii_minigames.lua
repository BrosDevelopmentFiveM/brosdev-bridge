local Minigame = {}

if not IsDuplicityVersion() then
    function Minigame.SkillCheck(difficulty)
        local p = promise.new()
        local speed = difficulty == 'hard' and 0.8 or (difficulty == 'easy' and 0.35 or 0.55)
        local area = difficulty == 'hard' and 14 or (difficulty == 'easy' and 26 or 20)
        exports['boii_minigames']:skill_bar({
            style = 'default',
            orientation = 1,
            area_size = area,
            perfect_area_size = 5,
            speed = speed,
            moving_icon = true,
            icon_speed = 3,
        }, function(result)
            p:resolve(result == 'perfect' or result == 'success' or result == true)
        end)
        return Citizen.Await(p)
    end

    function Minigame.Lockpick(difficulty, pins)
        local p = promise.new()
        local locks = pins or (difficulty == 'hard' and 5 or (difficulty == 'easy' and 2 or 3))
        exports['boii_minigames']:safe_crack({
            style = 'default',
            difficulty = locks,
        }, function(success)
            p:resolve(success == true)
        end)
        return Citizen.Await(p)
    end

    function Minigame.Hack(_, timeSeconds)
        local p = promise.new()
        exports['boii_minigames']:wire_cut({
            style = 'default',
            timer = (timeSeconds or 45) * 1000,
        }, function(success)
            p:resolve(success == true)
        end)
        return Citizen.Await(p)
    end
end

return Minigame