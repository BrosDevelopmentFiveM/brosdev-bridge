local Licenses = {}

if IsDuplicityVersion() then
    function Licenses.HasLicense(src, license)
        if exports['cs_license'].HasLicense then
            return exports['cs_license']:HasLicense(src, license) == true
        end
        return false
    end

    function Licenses.AddLicense(src, license)
        if exports['cs_license'].AddLicense then
            exports['cs_license']:AddLicense(src, license)
            return true
        end
        return false
    end

    function Licenses.RemoveLicense(src, license)
        if exports['cs_license'].RemoveLicense then
            exports['cs_license']:RemoveLicense(src, license)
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