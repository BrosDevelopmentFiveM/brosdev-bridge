local Target = {}

if not IsDuplicityVersion() then
    local function mapOptions(options)
        local mapped = {}
        for i, opt in ipairs(options or {}) do
            mapped[i] = {
                name = opt.name or opt.label,
                label = opt.label,
                icon = opt.icon,
                distance = opt.distance or 2.5,
                groups = opt.groups or opt.job,
                items = opt.items or opt.item,
                bones = opt.bones,
                canInteract = opt.canInteract,
                onSelect = opt.onSelect,
                action = opt.action,
                event = opt.event,
                serverEvent = opt.serverEvent,
                args = opt.args,
            }
        end
        return mapped
    end

    function Target.AddBoxZone(data)
        return exports['brosdev-interaction']:brosdev_addBoxZone({
            name = data.name,
            coords = data.coords,
            size = data.size or vector3(2.0, 2.0, 2.0),
            rotation = data.rotation or data.heading or 0.0,
            distance = data.distance or 2.5,
            options = mapOptions(data.options),
        })
    end

    function Target.AddSphereZone(data)
        return exports['brosdev-interaction']:brosdev_addSphereZone({
            name = data.name,
            coords = data.coords,
            radius = data.radius or 1.5,
            distance = data.distance or 2.5,
            options = mapOptions(data.options),
        })
    end

    function Target.RemoveZone(id)
        exports['brosdev-interaction']:brosdev_removeZone(id)
    end

    function Target.AddModel(models, options)
        local list = type(models) == 'table' and models or { models }
        local mapped = mapOptions(options)
        for _, model in ipairs(list) do
            exports['brosdev-interaction']:brosdev_addModel(model, mapped)
        end
    end

    function Target.RemoveModel(models, optionNames)
        local list = type(models) == 'table' and models or { models }
        for _, model in ipairs(list) do
            exports['brosdev-interaction']:brosdev_removeModel(model, optionNames)
        end
    end

    function Target.AddLocalEntity(entity, options)
        exports['brosdev-interaction']:brosdev_addLocalEntity(entity, mapOptions(options))
    end

    function Target.RemoveLocalEntity(entity, optionNames)
        exports['brosdev-interaction']:brosdev_removeLocalEntity(entity, optionNames)
    end

    function Target.AddEntity(netId, options)
        exports['brosdev-interaction']:brosdev_addEntity(netId, mapOptions(options))
    end

    function Target.RemoveEntity(netId, optionNames)
        exports['brosdev-interaction']:brosdev_removeEntity(netId, optionNames)
    end

    function Target.AddVehicleBone(bone, options)
        exports['brosdev-interaction']:brosdev_addVehicleBone(bone, mapOptions(options))
    end

    function Target.RemoveVehicleBone(bone, optionNames)
        exports['brosdev-interaction']:brosdev_removeVehicleBone(bone, optionNames)
    end

    function Target.AddGlobalVehicle(options)
        exports['brosdev-interaction']:brosdev_addGlobalVehicle(mapOptions(options))
    end

    function Target.RemoveGlobalVehicle(optionNames)
        exports['brosdev-interaction']:brosdev_removeGlobalVehicle(optionNames)
    end

    function Target.AddGlobalPed(options)
        exports['brosdev-interaction']:brosdev_addGlobalPed(mapOptions(options))
    end

    function Target.RemoveGlobalPed(optionNames)
        exports['brosdev-interaction']:brosdev_removeGlobalPed(optionNames)
    end

    function Target.AddGlobalPlayer(options)
        exports['brosdev-interaction']:brosdev_addGlobalPlayer(mapOptions(options))
    end

    function Target.RemoveGlobalPlayer(optionNames)
        exports['brosdev-interaction']:brosdev_removeGlobalPlayer(optionNames)
    end

    function Target.AddGlobalObject(options)
        exports['brosdev-interaction']:brosdev_addGlobalObject(mapOptions(options))
    end

    function Target.RemoveGlobalObject(optionNames)
        exports['brosdev-interaction']:brosdev_removeGlobalObject(optionNames)
    end

    function Target.Disable(state)
        exports['brosdev-interaction']:brosdev_disableTargeting(state == true)
    end
end

return Target