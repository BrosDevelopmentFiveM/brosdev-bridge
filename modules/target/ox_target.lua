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
                onSelect = (opt.onSelect or opt.action) and function(data)
                    if opt.onSelect then
                        opt.onSelect(data)
                    elseif opt.action then
                        opt.action(data.entity)
                    end
                end or nil,
                event = opt.event,
                serverEvent = opt.serverEvent,
                args = opt.args,
            }
        end
        return mapped
    end

    function Target.AddBoxZone(data)
        data = data or {}
        if not data.coords then return nil end
        local ok, id = pcall(function()
            return exports.ox_target:addBoxZone({
                name = data.name,
                coords = data.coords,
                size = data.size or vector3(2.0, 2.0, 2.0),
                rotation = data.rotation or data.heading or 0.0,
                debug = data.debug == true,
                options = mapOptions(data.options, data.distance),
            })
        end)
        return ok and id or nil
    end

    function Target.AddSphereZone(data)
        data = data or {}
        if not data.coords then return nil end
        local ok, id = pcall(function()
            return exports.ox_target:addSphereZone({
                name = data.name,
                coords = data.coords,
                radius = data.radius or 1.5,
                debug = data.debug == true,
                options = mapOptions(data.options, data.distance),
            })
        end)
        return ok and id or nil
    end

    function Target.RemoveZone(id)
        exports.ox_target:removeZone(id)
    end

    function Target.AddModel(models, options)
        exports.ox_target:addModel(models, mapOptions(options))
    end

    function Target.RemoveModel(models, optionNames)
        exports.ox_target:removeModel(models, optionNames)
    end

    function Target.AddLocalEntity(entity, options)
        exports.ox_target:addLocalEntity(entity, mapOptions(options))
    end

    function Target.RemoveLocalEntity(entity, optionNames)
        exports.ox_target:removeLocalEntity(entity, optionNames)
    end

    function Target.AddEntity(netId, options)
        exports.ox_target:addEntity(netId, mapOptions(options))
    end

    function Target.RemoveEntity(netId, optionNames)
        exports.ox_target:removeEntity(netId, optionNames)
    end

    function Target.AddVehicleBone(bone, options)
        exports.ox_target:addGlobalVehicle(mapOptions(options, nil, bone))
    end

    function Target.RemoveVehicleBone(_, optionNames)
        exports.ox_target:removeGlobalVehicle(optionNames)
    end

    function Target.AddGlobalVehicle(options)
        exports.ox_target:addGlobalVehicle(mapOptions(options))
    end

    function Target.RemoveGlobalVehicle(optionNames)
        exports.ox_target:removeGlobalVehicle(optionNames)
    end

    function Target.AddGlobalPed(options)
        exports.ox_target:addGlobalPed(mapOptions(options))
    end

    function Target.RemoveGlobalPed(optionNames)
        exports.ox_target:removeGlobalPed(optionNames)
    end

    function Target.AddGlobalPlayer(options)
        exports.ox_target:addGlobalPlayer(mapOptions(options))
    end

    function Target.RemoveGlobalPlayer(optionNames)
        exports.ox_target:removeGlobalPlayer(optionNames)
    end

    function Target.AddGlobalObject(options)
        exports.ox_target:addGlobalObject(mapOptions(options))
    end

    function Target.RemoveGlobalObject(optionNames)
        exports.ox_target:removeGlobalObject(optionNames)
    end

    function Target.Disable(state)
        exports.ox_target:disableTargeting(state == true)
    end
end

return Target