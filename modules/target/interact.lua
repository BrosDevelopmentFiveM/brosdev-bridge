local Target = {}

if not IsDuplicityVersion() then
    local function mapOptions(options)
        local mapped = {}
        local maxDist = 2.5
        for i, opt in ipairs(options or {}) do
            if opt.distance and opt.distance > maxDist then
                maxDist = opt.distance
            end
            mapped[i] = {
                name = opt.name or opt.label,
                label = opt.label,
                icon = opt.icon,
                groups = opt.groups or opt.job,
                canInteract = opt.canInteract,
                action = (opt.onSelect or opt.action) and function(entity, coords)
                    if opt.onSelect then
                        opt.onSelect({
                            entity = entity,
                            coords = coords,
                            name = opt.name or opt.label,
                        })
                    elseif opt.action then
                        opt.action(entity)
                    end
                end or nil,
                event = opt.event,
                serverEvent = opt.serverEvent,
                args = opt.args,
            }
        end
        return mapped, maxDist
    end

    function Target.AddBoxZone(data)
        data = data or {}
        if not data.coords then return nil end
        local id = data.name or ('brosdev_int_' .. math.random(100000, 999999))
        local opts, dist = mapOptions(data.options)
        exports.interact:AddInteraction({
            id = id,
            name = id,
            coords = data.coords,
            distance = (data.distance or dist) + 2.0,
            interactDst = data.distance or dist,
            options = opts,
        })
        return id
    end

    function Target.AddSphereZone(data)
        return Target.AddBoxZone(data)
    end

    function Target.RemoveZone(id)
        exports.interact:RemoveInteraction(id)
    end

    function Target.AddModel(models, options)
        local list = type(models) == 'table' and models or { models }
        local opts, dist = mapOptions(options)
        for _, model in ipairs(list) do
            exports.interact:AddModelInteraction({
                model = model,
                id = 'brosdev_model_' .. tostring(model),
                distance = dist + 2.0,
                interactDst = dist,
                options = opts,
            })
        end
    end

    function Target.RemoveModel(models, optionNames)
        local list = type(models) == 'table' and models or { models }
        for _, model in ipairs(list) do
            exports.interact:RemoveModelInteraction(model, 'brosdev_model_' .. tostring(model))
        end
    end

    function Target.AddLocalEntity(entity, options)
        local opts, dist = mapOptions(options)
        exports.interact:AddLocalEntityInteraction({
            entity = entity,
            id = 'brosdev_ent_' .. tostring(entity),
            distance = dist + 2.0,
            interactDst = dist,
            options = opts,
        })
    end

    function Target.RemoveLocalEntity(entity)
        exports.interact:RemoveLocalEntityInteraction(entity, 'brosdev_ent_' .. tostring(entity))
    end

    function Target.AddEntity(netId, options)
        local opts, dist = mapOptions(options)
        exports.interact:AddEntityInteraction({
            netId = netId,
            id = 'brosdev_net_' .. tostring(netId),
            distance = dist + 2.0,
            interactDst = dist,
            options = opts,
        })
    end

    function Target.RemoveEntity(netId)
        exports.interact:RemoveEntityInteraction(netId, 'brosdev_net_' .. tostring(netId))
    end

    function Target.AddVehicleBone(bone, options)
        local opts, dist = mapOptions(options)
        exports.interact:AddGlobalVehicleInteraction({
            id = 'brosdev_bone_' .. tostring(bone),
            bone = bone,
            distance = dist + 2.0,
            interactDst = dist,
            options = opts,
        })
    end

    function Target.RemoveVehicleBone(bone)
        exports.interact:RemoveGlobalVehicleInteraction('brosdev_bone_' .. tostring(bone))
    end

    function Target.AddGlobalVehicle(options)
        local opts, dist = mapOptions(options)
        exports.interact:AddGlobalVehicleInteraction({
            id = 'brosdev_global_veh',
            distance = dist + 2.0,
            interactDst = dist,
            options = opts,
        })
    end

    function Target.RemoveGlobalVehicle()
        exports.interact:RemoveGlobalVehicleInteraction('brosdev_global_veh')
    end

    function Target.AddGlobalPed(options)
        local opts, dist = mapOptions(options)
        exports.interact:AddGlobalPedInteraction({
            id = 'brosdev_global_ped',
            distance = dist + 2.0,
            interactDst = dist,
            options = opts,
        })
    end

    function Target.RemoveGlobalPed()
        exports.interact:RemoveGlobalPedInteraction('brosdev_global_ped')
    end

    function Target.AddGlobalPlayer(options)
        local opts, dist = mapOptions(options)
        exports.interact:AddGlobalPlayerInteraction({
            id = 'brosdev_global_player',
            distance = dist + 2.0,
            interactDst = dist,
            options = opts,
        })
    end

    function Target.RemoveGlobalPlayer()
        exports.interact:RemoveGlobalPlayerInteraction('brosdev_global_player')
    end

    function Target.AddGlobalObject(options)
        local opts, dist = mapOptions(options)
        exports.interact:AddGlobalObjectInteraction({
            id = 'brosdev_global_obj',
            distance = dist + 2.0,
            interactDst = dist,
            options = opts,
        })
    end

    function Target.RemoveGlobalObject()
        exports.interact:RemoveGlobalObjectInteraction('brosdev_global_obj')
    end

    function Target.Disable(state)
        pcall(function() exports.interact:Disable(state == true) end)
    end
end

return Target