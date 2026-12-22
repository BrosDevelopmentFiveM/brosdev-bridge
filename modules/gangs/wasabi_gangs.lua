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
        local data = exports.wasabi_gangs.getPlayerGang and exports.wasabi_gangs:getPlayerGang(src) or nil
        return normalizeGang(data)
    end

    function Gangs.IsInGang(src, gangName)
        local gang = Gangs.GetPlayerGang(src)
        if not gangName then return gang.name ~= 'none' end
        return gang.name == gangName
    end
else
    function Gangs.GetPlayerGang()
        local data = exports.wasabi_gangs.getPlayerGang and exports.wasabi_gangs:getPlayerGang() or nil
        return normalizeGang(data)
    end

    function Gangs.IsInGang(gangName)
        local gang = Gangs.GetPlayerGang()
        if not gangName then return gang.name ~= 'none' end
        return gang.name == gangName
    end
end

return Gangs