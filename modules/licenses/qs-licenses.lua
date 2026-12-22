local Licenses = {}

if IsDuplicityVersion() then
    function Licenses.HasLicense(src, license)
        if exports['qs-licenses'].CheckLicense then
            return exports['qs-licenses']:CheckLicense(src, license) == true
        end
        return false
    end

    function Licenses.AddLicense(src, license)
        if exports['qs-licenses'].GiveLicense then
            exports['qs-licenses']:GiveLicense(src, license)
            return true
        end
        return false
    end

    function Licenses.RemoveLicense(src, license)
        if exports['qs-licenses'].RemoveLicense then
            exports['qs-licenses']:RemoveLicense(src, license)
            return true
        end
        return false
    end
else
    function Licenses.HasLicense()
        return false
    end
end

return Licenses