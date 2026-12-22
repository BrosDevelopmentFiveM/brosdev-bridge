local Version = {}

local function parseVersion(v)
    local major, minor, patch = tostring(v):match('(%d+)%.(%d+)%.(%d+)')
    if not major then return 0, 0, 0 end
    return tonumber(major), tonumber(minor), tonumber(patch)
end

local function isOutdated(current, latest)
    local c1, c2, c3 = parseVersion(current)
    local l1, l2, l3 = parseVersion(latest)
    if l1 ~= c1 then return l1 > c1 end
    if l2 ~= c2 then return l2 > c2 end
    return l3 > c3
end

function Version.Check(resourceName, githubRepo)
    if not githubRepo or githubRepo == '' then return end
    local res = resourceName or GetCurrentResourceName()
    local current = GetResourceMetadata(res, 'version', 0) or '1.0.0'
    local url = ('https://raw.githubusercontent.com/%s/main/fxmanifest.lua'):format(githubRepo)

    PerformHttpRequest(url, function(status, body)
        if status ~= 200 or not body then return end
        local latest = body:match("version%s+['\"]([^'\"]+)['\"]")
        if not latest then return end

        if isOutdated(current, latest) then
            print(('^3[%s] Update available! Current: v%s -> Latest: v%s (github.com/%s)^0'):format(res, current, latest, githubRepo))
        end
    end, 'GET')
end

if GetCurrentResourceName() == 'brosdev-bridge' then
    exports('CheckVersion', Version.Check)
end

return Version