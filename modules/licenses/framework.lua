local Licenses = {}

local function copyTable(tbl)
    local out = {}
    if type(tbl) == 'table' then
        for k, v in pairs(tbl) do out[k] = v end
    end
    return out
end

if IsDuplicityVersion() then
    function Licenses.HasLicense(src, license)
        if not (Bridge and Bridge.Framework and Bridge.Framework.GetMetadata) then return false end
        local licences = Bridge.Framework.GetMetadata(src, 'licences')
        return type(licences) == 'table' and licences[license] == true
    end

    function Licenses.AddLicense(src, license)
        if not (Bridge and Bridge.Framework and Bridge.Framework.GetMetadata and Bridge.Framework.SetMetadata) then return false end
        local licences = copyTable(Bridge.Framework.GetMetadata(src, 'licences'))
        licences[license] = true
        return Bridge.Framework.SetMetadata(src, 'licences', licences) == true
    end

    function Licenses.RemoveLicense(src, license)
        if not (Bridge and Bridge.Framework and Bridge.Framework.GetMetadata and Bridge.Framework.SetMetadata) then return false end
        local licences = copyTable(Bridge.Framework.GetMetadata(src, 'licences'))
        licences[license] = false
        return Bridge.Framework.SetMetadata(src, 'licences', licences) == true
    end
else
    function Licenses.HasLicense(license)
        if not (Bridge and Bridge.Framework and Bridge.Framework.GetPlayerData) then return false end
        local data = Bridge.Framework.GetPlayerData()
        local licences = data and data.metadata and data.metadata.licences
        return type(licences) == 'table' and licences[license] == true
    end
end

return Licenses