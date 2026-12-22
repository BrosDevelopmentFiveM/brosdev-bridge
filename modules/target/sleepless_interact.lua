local Target = {}

if not IsDuplicityVersion() then
    local function mapOptions(options, defaultDist, extraBones)
        local mapped = {}
        for i, opt in ipairs(options or {}) do
            mapped[i] = {
                name = opt.name or opt.label,
                label = opt.label,
                icon = opt.icon,
                distance = opt.distance or defaultDist or 2.5,
                groups = opt.groups or opt.job,
                items = opt.items or opt.item,
                bones = opt.bones or extraBones,
                canInteract = opt.canInteract,
                onSelect = function(data)
                    if opt.onSelect then
                        opt.onSelect(data)
                    elseif opt.action then
                        opt.action(data.entity)
                    end
                end,
                event = opt.event,
                serverEvent = opt.serverEvent,
                args = opt.args,
            }
        end
        return mapped
    end

    function Target.AddBoxZone(data)
        return exports.sleepless_interact:addCoords(data.coords, mapOptions(data.options, data.distance))
    end

    function Target.AddSphereZone(data)
        return exports.sleepless_interact:addCoords(data.coords, mapOptions(data.options, data.distance))
    end

    function Target.RemoveZone(id)
        exports.sleepless_interact:removeCoords(id)
    end

    function Target.AddModel(models, options)
        local list = type(models) == 'table' and models or { models }
        local mapped = mapOptions(options)
        for _, model in ipairs(list) do
            exports.sleepless_interact:addModel(model, mapped)
        end
    end

    function Target.RemoveModel(models, optionNames)
        local list = type(models) == 'table' and models or { models }
        for _, model in ipairs(list) do
            exports.sleepless_interact:removeModel(model, optionNames)
        end
    end

    function Target.AddLocalEntity(entity, options)
        exports.sleepless_interact:addLocalEntity(entity, mapOptions(options))
    end

    function Target.RemoveLocalEntity(entity, optionNames)
        exports.sleepless_interact:removeLocalEntity(entity, optionNames)
    end

    function Target.AddEntity(netId, options)
        exports.sleepless_interact:addEntity(netId, mapOptions(options))
    end

    function Target.RemoveEntity(netId, optionNames)
        exports.sleepless_interact:removeEntity(netId, optionNames)
    end

    function Target.AddVehicleBone(bone, options)
        exports.sleepless_interact:addGlobalVehicle(mapOptions(options, nil, bone))
    end

    function Target.RemoveVehicleBone(_, optionNames)
        exports.sleepless_interact:removeGlobalVehicle(optionNames)
    end

    function Target.AddGlobalVehicle(options)
        exports.sleepless_interact:addGlobalVehicle(mapOptions(options))
    end

    function Target.RemoveGlobalVehicle(optionNames)
        exports.sleepless_interact:removeGlobalVehicle(optionNames)
    end

    function Target.AddGlobalPed(options)
        exports.sleepless_interact:addGlobalPed(mapOptions(options))
    end

    function Target.RemoveGlobalPed(optionNames)
        exports.sleepless_interact:removeGlobalPed(optionNames)
    end

    function Target.AddGlobalPlayer(options)
        exports.sleepless_interact:addGlobalPlayer(mapOptions(options))
    end

    function Target.RemoveGlobalPlayer(optionNames)
        exports.sleepless_interact:removeGlobalPlayer(optionNames)
    end

    function Target.AddGlobalObject(options)
        exports.sleepless_interact:addGlobalObject(mapOptions(options))
    end

    function Target.RemoveGlobalObject(optionNames)
        exports.sleepless_interact:removeGlobalObject(optionNames)
    end

    function Target.Disable(state)
        exports.sleepless_interact:disableInteract(state == true)
    end
end

return Target