local Minigame = {}

if not IsDuplicityVersion() then
    function Minigame.SkillCheck(difficulty, _, keys)
        local diff = type(difficulty) == 'string' and difficulty or 'medium'
        local keyStr = type(keys) == 'table' and table.concat(keys) or (keys or '1234')
        local ok, res = pcall(function() return exports['qb-minigames']:Skillbar(diff, keyStr) == true end)
        return ok and res
    end

    function Minigame.Lockpick(difficulty, pins)
        local tries = tonumber(pins) or (difficulty == 'hard' and 5 or (difficulty == 'easy' and 2 or 3))
        local ok, res = pcall(function() return exports['qb-minigames']:Lockpick(tries) == true end)
        if ok then return res end
        return Minigame.SkillCheck(difficulty or 'medium')
    end

    function Minigame.Hack()
        local ok, res = pcall(function() return exports['qb-minigames']:Hacking(5, 30) == true end)
        if ok then return res end
        return Minigame.SkillCheck('hard')
    end
end

return Minigame