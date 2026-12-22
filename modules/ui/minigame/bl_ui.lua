local Minigame = {}

if not IsDuplicityVersion() then
    local function mapDifficulty(difficulty)
        if type(difficulty) == 'number' then return difficulty end
        if difficulty == 'easy' then return 35 end
        if difficulty == 'hard' then return 75 end
        return 50
    end

    function Minigame.SkillCheck(difficulty, iterations)
        return exports.bl_ui:CircleProgress(iterations or 1, mapDifficulty(difficulty)) == true
    end

    function Minigame.Lockpick(difficulty, pins)
        return exports.bl_ui:Progress(pins or 3, mapDifficulty(difficulty)) == true
    end

    function Minigame.Hack(difficulty)
        local diff = mapDifficulty(difficulty)
        if exports.bl_ui.NumberSlide then
            return exports.bl_ui:NumberSlide(2, diff, 3) == true
        end
        return exports.bl_ui:CircleProgress(3, diff) == true
    end
end

return Minigame