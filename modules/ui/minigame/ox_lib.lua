local Minigame = {}

if not IsDuplicityVersion() then
    function Minigame.SkillCheck(difficulty, iterations, keys)
        local diff = difficulty or 'medium'
        local rounds = iterations or 1
        local pattern = {}
        if type(diff) == 'table' then
            pattern = diff
        else
            for i = 1, rounds do
                pattern[i] = diff
            end
        end
        return exports.ox_lib:skillCheck(pattern, keys or { 'e' }) == true
    end

    function Minigame.Lockpick(difficulty, pins)
        return Minigame.SkillCheck(difficulty or 'medium', pins or 3, { 'w', 'a', 's', 'd' })
    end

    function Minigame.Hack(difficulty)
        return Minigame.SkillCheck(difficulty or 'hard', 4, { '1', '2', '3', '4' })
    end
end

return Minigame