local Target = {}

if not IsDuplicityVersion() then
    local zones = {}
    local localEntities = {}
    local modelEntries = {}
    local boneEntries = {}
    local globalVehicle = {}
    local globalPed = {}
    local globalObject = {}
    local disabled = false
    local running = false
    local zoneCounter = 0

    local function showHelp(msg)
        BeginTextCommandDisplayHelp('STRING')
        AddTextComponentSubstringPlayerName(msg)
        EndTextCommandDisplayHelp(0, false, true, -1)
    end

    local function triggerOption(opt, entity, coords)
        if opt.onSelect then
            opt.onSelect({ entity = entity or 0, coords = coords, name = opt.name or opt.label })
        elseif opt.action then
            opt.action(entity or 0)
        elseif opt.serverEvent then
            TriggerServerEvent(opt.serverEvent, opt.args)
        elseif opt.event then
            TriggerEvent(opt.event, opt.args)
        end
    end

    local function canUseOption(opt, entity, dist, coords)
        if opt.canInteract then
            local ok, res = pcall(opt.canInteract, entity or 0, dist, coords, opt.name or opt.label)
            if not ok or not res then return false end
        end
        return true
    end

    local function removeByNames(list, optionNames)
        local lookup = {}
        local names = type(optionNames) == 'table' and optionNames or { optionNames }
        for _, n in ipairs(names) do lookup[n] = true end
        for i = #list, 1, -1 do
            local key = list[i].name or list[i].label
            if not optionNames or lookup[key] then
                table.remove(list, i)
            end
        end
    end

    local function startLoop()
        if running then return end
        running = true
        CreateThread(function()
            while true do
                local waitTime = 500
                if not disabled then
                    local ped = PlayerPedId()
                    local pCoords = GetEntityCoords(ped)
                    local bestDist = 999.0
                    local bestOpt, bestEntity, bestCoords

                    for _, z in pairs(zones) do
                        local dist = #(pCoords - z.coords)
                        if dist <= z.distance and dist < bestDist then
                            for _, opt in ipairs(z.options) do
                                if canUseOption(opt, 0, dist, z.coords) then
                                    bestDist = dist
                                    bestOpt = opt
                                    bestEntity = 0
                                    bestCoords = z.coords
                                    break
                                end
                            end
                        end
                    end

                    for ent, opts in pairs(localEntities) do
                        if DoesEntityExist(ent) then
                            local eCoords = GetEntityCoords(ent)
                            local dist = #(pCoords - eCoords)
                            for _, opt in ipairs(opts) do
                                local maxD = opt.distance or 2.5
                                if dist <= maxD and dist < bestDist and canUseOption(opt, ent, dist, eCoords) then
                                    bestDist = dist
                                    bestOpt = opt
                                    bestEntity = ent
                                    bestCoords = eCoords
                                    break
                                end
                            end
                        else
                            localEntities[ent] = nil
                        end
                    end

                    if #boneEntries > 0 or #globalVehicle > 0 then
                        local vehicles = GetGamePool('CVehicle')
                        for i = 1, #vehicles do
                            local veh = vehicles[i]
                            local vCoords = GetEntityCoords(veh)
                            if #(pCoords - vCoords) < 8.0 then
                                for _, entry in ipairs(boneEntries) do
                                    local boneIdx = GetEntityBoneIndexByName(veh, entry.bone)
                                    local bCoords = boneIdx ~= -1 and GetWorldPositionOfEntityBone(veh, boneIdx) or vCoords
                                    local dist = #(pCoords - bCoords)
                                    for _, opt in ipairs(entry.options) do
                                        local maxD = opt.distance or 2.5
                                        if dist <= maxD and dist < bestDist and canUseOption(opt, veh, dist, bCoords) then
                                            bestDist = dist
                                            bestOpt = opt
                                            bestEntity = veh
                                            bestCoords = bCoords
                                            break
                                        end
                                    end
                                end
                                for _, opt in ipairs(globalVehicle) do
                                    local dist = #(pCoords - vCoords)
                                    local maxD = opt.distance or 3.0
                                    if dist <= maxD and dist < bestDist and canUseOption(opt, veh, dist, vCoords) then
                                        bestDist = dist
                                        bestOpt = opt
                                        bestEntity = veh
                                        bestCoords = vCoords
                                        break
                                    end
                                end
                            end
                        end
                    end

                    if next(modelEntries) or #globalObject > 0 then
                        local objects = GetGamePool('CObject')
                        for i = 1, #objects do
                            local obj = objects[i]
                            local oCoords = GetEntityCoords(obj)
                            local dist = #(pCoords - oCoords)
                            if dist < 5.0 then
                                local model = GetEntityModel(obj)
                                local mOpts = modelEntries[model]
                                if mOpts then
                                    for _, opt in ipairs(mOpts) do
                                        local maxD = opt.distance or 2.5
                                        if dist <= maxD and dist < bestDist and canUseOption(opt, obj, dist, oCoords) then
                                            bestDist = dist
                                            bestOpt = opt
                                            bestEntity = obj
                                            bestCoords = oCoords
                                            break
                                        end
                                    end
                                end
                                for _, opt in ipairs(globalObject) do
                                    local maxD = opt.distance or 2.5
                                    if dist <= maxD and dist < bestDist and canUseOption(opt, obj, dist, oCoords) then
                                        bestDist = dist
                                        bestOpt = opt
                                        bestEntity = obj
                                        bestCoords = oCoords
                                        break
                                    end
                                end
                            end
                        end
                    end

                    if #globalPed > 0 then
                        local peds = GetGamePool('CPed')
                        for i = 1, #peds do
                            local targetPed = peds[i]
                            if targetPed ~= ped and not IsPedAPlayer(targetPed) then
                                local tCoords = GetEntityCoords(targetPed)
                                local dist = #(pCoords - tCoords)
                                if dist < 4.0 then
                                    for _, opt in ipairs(globalPed) do
                                        local maxD = opt.distance or 2.5
                                        if dist <= maxD and dist < bestDist and canUseOption(opt, targetPed, dist, tCoords) then
                                            bestDist = dist
                                            bestOpt = opt
                                            bestEntity = targetPed
                                            bestCoords = tCoords
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if bestOpt then
                        waitTime = 0
                        showHelp(('~INPUT_CONTEXT~ %s'):format(bestOpt.label or 'Interact'))
                        if IsControlJustReleased(0, 38) then
                            triggerOption(bestOpt, bestEntity, bestCoords)
                        end
                    end
                end
                Wait(waitTime)
            end
        end)
    end

    function Target.AddBoxZone(data)
        zoneCounter = zoneCounter + 1
        local id = data.name or ('brosdev_fb_' .. zoneCounter)
        zones[id] = {
            coords = data.coords,
            distance = data.distance or 2.5,
            options = data.options or {},
        }
        startLoop()
        return id
    end

    function Target.AddSphereZone(data)
        return Target.AddBoxZone(data)
    end

    function Target.RemoveZone(id)
        zones[id] = nil
    end

    function Target.AddModel(models, options)
        local list = type(models) == 'table' and models or { models }
        for _, m in ipairs(list) do
            local hash = type(m) == 'number' and m or joaat(m)
            modelEntries[hash] = modelEntries[hash] or {}
            for _, opt in ipairs(options or {}) do
                modelEntries[hash][#modelEntries[hash] + 1] = opt
            end
        end
        startLoop()
    end

    function Target.RemoveModel(models, optionNames)
        local list = type(models) == 'table' and models or { models }
        for _, m in ipairs(list) do
            local hash = type(m) == 'number' and m or joaat(m)
            if modelEntries[hash] then
                removeByNames(modelEntries[hash], optionNames)
            end
        end
    end

    function Target.AddLocalEntity(entity, options)
        localEntities[entity] = localEntities[entity] or {}
        for _, opt in ipairs(options or {}) do
            localEntities[entity][#localEntities[entity] + 1] = opt
        end
        startLoop()
    end

    function Target.RemoveLocalEntity(entity, optionNames)
        if not localEntities[entity] then return end
        if not optionNames then
            localEntities[entity] = nil
        else
            removeByNames(localEntities[entity], optionNames)
        end
    end

    function Target.AddEntity(netId, options)
        local entity = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0
        if entity ~= 0 then Target.AddLocalEntity(entity, options) end
    end

    function Target.RemoveEntity(netId, optionNames)
        local entity = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0
        if entity ~= 0 then Target.RemoveLocalEntity(entity, optionNames) end
    end

    function Target.AddVehicleBone(bone, options)
        boneEntries[#boneEntries + 1] = { bone = bone, options = options or {} }
        startLoop()
    end

    function Target.RemoveVehicleBone(bone, optionNames)
        for i = #boneEntries, 1, -1 do
            if boneEntries[i].bone == bone then
                if not optionNames then
                    table.remove(boneEntries, i)
                else
                    removeByNames(boneEntries[i].options, optionNames)
                end
            end
        end
    end

    function Target.AddGlobalVehicle(options)
        for _, opt in ipairs(options or {}) do globalVehicle[#globalVehicle + 1] = opt end
        startLoop()
    end

    function Target.RemoveGlobalVehicle(optionNames)
        removeByNames(globalVehicle, optionNames)
    end

    function Target.AddGlobalPed(options)
        for _, opt in ipairs(options or {}) do globalPed[#globalPed + 1] = opt end
        startLoop()
    end

    function Target.RemoveGlobalPed(optionNames)
        removeByNames(globalPed, optionNames)
    end

    function Target.AddGlobalPlayer() end
    function Target.RemoveGlobalPlayer() end

    function Target.AddGlobalObject(options)
        for _, opt in ipairs(options or {}) do globalObject[#globalObject + 1] = opt end
        startLoop()
    end

    function Target.RemoveGlobalObject(optionNames)
        removeByNames(globalObject, optionNames)
    end

    function Target.Disable(state)
        disabled = state == true
    end
end

return Target