local Minigame = {}

if not IsDuplicityVersion() then
    local function mapMs(difficulty)
        if type(difficulty) == 'number' then return difficulty end
        if difficulty == 'easy' then return 20 end
        if difficulty == 'hard' then return 10 end
        return 14
    end

    function Minigame.SkillCheck(difficulty, iterations)
        local p = promise.new()
        exports['ps-ui']:Circle(function(success)
            p:resolve(success == true)
        end, iterations or 2, mapMs(difficulty))
        return Citizen.Await(p)
    end

    function Minigame.Lockpick(difficulty, pins)
        return Minigame.SkillCheck(difficulty, pins or 3)
    end

    function Minigame.Hack(difficulty, timeSeconds)
        local p = promise.new()
        local time = timeSeconds or (difficulty == 'hard' and 15 or 25)
        exports['ps-ui']:Scrambler(function(success)
            p:resolve(success == true)
        end, 'alphanumeric', time, 0)
        return Citizen.Await(p)
    end
end

return Minigame