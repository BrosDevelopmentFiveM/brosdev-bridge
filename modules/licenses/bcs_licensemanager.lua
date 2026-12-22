local Licenses = {}

if IsDuplicityVersion() then
    function Licenses.HasLicense(src, license)
        return exports['bcs_licensemanager']:HasLicense(src, license) == true
    end

    function Licenses.AddLicense(src, license)
        exports['bcs_licensemanager']:GiveLicense(src, license)
        return true
    end

    function Licenses.RemoveLicense(src, license)
        exports['bcs_licensemanager']:RevokeLicense(src, license)
        return true
    end
else
    function Licenses.HasLicense(license)
        if exports['bcs_licensemanager'].HasLicense then
            return exports['bcs_licensemanager']:HasLicense(license) == true
        end
        return false
    end
end

return Licenses