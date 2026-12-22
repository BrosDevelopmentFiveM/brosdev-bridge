local Target = {}

if not IsDuplicityVersion() then
    local function mapOptions(options, defaultDist)
        local mapped = {}
        local maxDist = defaultDist or 2.5
        for i, opt in ipairs(options or {}) do
            if opt.distance and opt.distance > maxDist then
                maxDist = opt.distance
            end
            mapped[i] = {
                icon = opt.icon,
                label = opt.label,
                job = opt.groups or opt.job,
                item = opt.items or opt.item,
                canInteract = opt.canInteract,
                action = (opt.onSelect or opt.action) and function(entity)
                    if opt.onSelect then
                        opt.onSelect({
                            entity = entity,
                            coords = DoesEntityExist(entity) and GetEntityCoords(entity) or GetEntityCoords(PlayerPedId()),
                            name = opt.name or opt.label,
                        })
                    elseif opt.action then
                        opt.action(entity)
                    end
                end or nil,
                event = opt.serverEvent or opt.event,
                type = opt.serverEvent and 'server' or 'client',
                args = opt.args,
            }
        end
        return mapped, maxDist
    end

    function Target.AddBoxZone(data)
        data = data or {}
        if not data.coords then return nil end
        local name = data.name or ('brosdev_box_' .. math.random(100000, 999999))
        local size = data.size or vector3(2.0, 2.0, 2.0)
        local opts, dist = mapOptions(data.options, data.distance)
        exports['qb-target']:AddBoxZone(name, data.coords, size.y, size.x, {
            name = name,
            heading = data.rotation or data.heading or 0.0,
            debugPoly = data.debug == true,
            minZ = data.coords.z - (size.z / 2),
            maxZ = data.coords.z + (size.z / 2),
        }, {
            options = opts,
            distance = dist,
        })
        return name
    end

    function Target.AddSphereZone(data)
        data = data or {}
        if not data.coords then return nil end
        local name = data.name or ('brosdev_sphere_' .. math.random(100000, 999999))
        local opts, dist = mapOptions(data.options, data.distance)
        exports['qb-target']:AddCircleZone(name, data.coords, data.radius or 1.5, {
            name = name,
            debugPoly = data.debug == true,
            useZ = true,
        }, {
            options = opts,
            distance = dist,
        })
        return name
    end

    function Target.RemoveZone(id)
        exports['qb-target']:RemoveZone(id)
    end

    function Target.AddModel(models, options)
        local opts, dist = mapOptions(options)
        exports['qb-target']:AddTargetModel(models, { options = opts, distance = dist })
    end

    function Target.RemoveModel(models, optionNames)
        exports['qb-target']:RemoveTargetModel(models, optionNames)
    end

    function Target.AddLocalEntity(entity, options)
        local opts, dist = mapOptions(options)
        exports['qb-target']:AddTargetEntity(entity, { options = opts, distance = dist })
    end

    function Target.RemoveLocalEntity(entity, optionNames)
        exports['qb-target']:RemoveTargetEntity(entity, optionNames)
    end

    function Target.AddEntity(netId, options)
        local entity = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0
        if entity ~= 0 then
            Target.AddLocalEntity(entity, options)
        end
    end

    function Target.RemoveEntity(netId, optionNames)
        local entity = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0
        if entity ~= 0 then
            Target.RemoveLocalEntity(entity, optionNames)
        end
    end

    function Target.AddVehicleBone(bone, options)
        local opts, dist = mapOptions(options)
        exports['qb-target']:AddTargetBone(bone, { options = opts, distance = dist })
    end

    function Target.RemoveVehicleBone(bone, optionNames)
        exports['qb-target']:RemoveTargetBone(bone, optionNames)
    end

    function Target.AddGlobalVehicle(options)
        local opts, dist = mapOptions(options)
        exports['qb-target']:AddGlobalVehicle({ options = opts, distance = dist })
    end

    function Target.RemoveGlobalVehicle(optionNames)
        exports['qb-target']:RemoveGlobalVehicle(optionNames)
    end

    function Target.AddGlobalPed(options)
        local opts, dist = mapOptions(options)
        exports['qb-target']:AddGlobalPed({ options = opts, distance = dist })
    end

    function Target.RemoveGlobalPed(optionNames)
        exports['qb-target']:RemoveGlobalPed(optionNames)
    end

    function Target.AddGlobalPlayer(options)
        local opts, dist = mapOptions(options)
        exports['qb-target']:AddGlobalPlayer({ options = opts, distance = dist })
    end

    function Target.RemoveGlobalPlayer(optionNames)
        exports['qb-target']:RemoveGlobalPlayer(optionNames)
    end

    function Target.AddGlobalObject(options)
        local opts, dist = mapOptions(options)
        exports['qb-target']:AddGlobalObject({ options = opts, distance = dist })
    end

    function Target.RemoveGlobalObject(optionNames)
        exports['qb-target']:RemoveGlobalObject(optionNames)
    end

    function Target.Disable(state)
        exports['qb-target']:AllowTargeting(not (state == true))
    end
end

return Target