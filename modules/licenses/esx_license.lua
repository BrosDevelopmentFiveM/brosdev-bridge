local Licenses = {}

if IsDuplicityVersion() then
    function Licenses.HasLicense(src, license)
        if GetResourceState('esx_license') ~= 'started' then return false end
        local p = promise.new()
        local done = false
        SetTimeout(5000, function()
            if not done then done = true p:resolve(false) end
        end)
        TriggerEvent('esx_license:checkLicense', src, license, function(has)
            if not done then done = true p:resolve(has == true) end
        end)
        return Citizen.Await(p)
    end

    function Licenses.AddLicense(src, license)
        if GetResourceState('esx_license') ~= 'started' then return false end
        local p = promise.new()
        local done = false
        SetTimeout(5000, function()
            if not done then done = true p:resolve(false) end
        end)
        TriggerEvent('esx_license:addLicense', src, license, function()
            if not done then done = true p:resolve(true) end
        end)
        return Citizen.Await(p)
    end

    function Licenses.RemoveLicense(src, license)
        if GetResourceState('esx_license') ~= 'started' then return false end
        local p = promise.new()
        local done = false
        SetTimeout(5000, function()
            if not done then done = true p:resolve(false) end
        end)
        TriggerEvent('esx_license:removeLicense', src, license, function()
            if not done then done = true p:resolve(true) end
        end)
        return Citizen.Await(p)
    end
else
    function Licenses.HasLicense()
        return false
    end
end

return Licenses