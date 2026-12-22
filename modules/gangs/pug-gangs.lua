local Gangs = {}

local function normalizeGang(data)
    if not data or not data.name or data.name == '' then
        return { name = 'none', label = 'None', grade = 0, gradeName = '' }
    end
    return {
        name = data.name,
        label = data.label or data.name,
        grade = type(data.grade) == 'table' and (data.grade.level or 0) or (data.grade or data.rank or 0),
        gradeName = type(data.grade) == 'table' and (data.grade.name or '') or (data.gradeName or ''),
    }
end

if IsDuplicityVersion() then
    function Gangs.GetPlayerGang(src)
        local data
        if exports['pug-gangs'].GetPlayerGang then
            data = exports['pug-gangs']:GetPlayerGang(src)
        elseif exports['pug-gangs'].getPlayerGang then
            data = exports['pug-gangs']:getPlayerGang(src)
        elseif Bridge and Bridge.Framework and Bridge.Framework.GetGang then
            return Bridge.Framework.GetGang(src)
        end
        return normalizeGang(data)
    end

    function Gangs.IsInGang(src, gangName)
        local gang = Gangs.GetPlayerGang(src)
        if not gangName then return gang.name ~= 'none' end
        return gang.name == gangName
    end
else
    function Gangs.GetPlayerGang()
        local data
        if exports['pug-gangs'].GetPlayerGang then
            data = exports['pug-gangs']:GetPlayerGang()
        elseif exports['pug-gangs'].getPlayerGang then
            data = exports['pug-gangs']:getPlayerGang()
        elseif Bridge and Bridge.Framework and Bridge.Framework.GetGang then
            return Bridge.Framework.GetGang()
        end
        return normalizeGang(data)
    end

    function Gangs.IsInGang(gangName)
        local gang = Gangs.GetPlayerGang()
        if not gangName then return gang.name ~= 'none' end
        return gang.name == gangName
    end
end

return Gangs