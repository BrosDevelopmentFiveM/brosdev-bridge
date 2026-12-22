local Gangs = {}

if IsDuplicityVersion() then
    function Gangs.GetPlayerGang(src)
        if Bridge and Bridge.Framework and Bridge.Framework.GetGang then
            return Bridge.Framework.GetGang(src)
        end
        return { name = 'none', label = 'None', grade = 0, gradeName = '' }
    end

    function Gangs.IsInGang(src, gangName)
        local gang = Gangs.GetPlayerGang(src)
        if not gangName then return gang.name ~= 'none' end
        return gang.name == gangName
    end
else
    function Gangs.GetPlayerGang()
        if Bridge and Bridge.Framework and Bridge.Framework.GetGang then
            return Bridge.Framework.GetGang()
        end
        return { name = 'none', label = 'None', grade = 0, gradeName = '' }
    end

    function Gangs.IsInGang(gangName)
        local gang = Gangs.GetPlayerGang()
        if not gangName then return gang.name ~= 'none' end
        return gang.name == gangName
    end
end

return Gangs