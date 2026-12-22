local Callbacks = {}
local resName = GetCurrentResourceName()
local reqPrefix = ('brosdev:cb:req:%s:'):format(resName)
local resEvent = ('brosdev:cb:res:%s'):format(resName)
local pending = {}
local registered = {}
local reqCounter = 0

if IsDuplicityVersion() then
    RegisterNetEvent(resEvent, function(id, ...)
        local p = pending[id]
        if not p then return end
        pending[id] = nil
        p:resolve(table.pack(...))
    end)

    function Callbacks.Register(name, fn)
        if registered[name] then return end
        registered[name] = true
        RegisterNetEvent(reqPrefix .. name, function(id, ...)
            local src = source
            local args = table.pack(...)
            local ok, results = pcall(function()
                return table.pack(fn(src, table.unpack(args, 1, args.n)))
            end)
            if not ok then
                print(('^1[%s -> brosdev-bridge] Callback "%s" error: %s^0'):format(resName, tostring(name), tostring(results)))
                TriggerClientEvent(resEvent, src, id)
                return
            end
            TriggerClientEvent(resEvent, src, id, table.unpack(results, 1, results.n))
        end)
    end

    function Callbacks.AwaitClient(name, target, ...)
        if not target or target <= 0 or not GetPlayerName(target) then
            return nil
        end
        reqCounter = reqCounter + 1
        local id = reqCounter
        local p = promise.new()
        pending[id] = p
        TriggerClientEvent(reqPrefix .. name, target, id, ...)
        SetTimeout(15000, function()
            if pending[id] then
                pending[id] = nil
                p:resolve({ n = 0 })
            end
        end)
        local res = Citizen.Await(p)
        return table.unpack(res, 1, res.n or #res)
    end
else
    RegisterNetEvent(resEvent, function(id, ...)
        local p = pending[id]
        if not p then return end
        pending[id] = nil
        p:resolve(table.pack(...))
    end)

    function Callbacks.Await(name, ...)
        reqCounter = reqCounter + 1
        local id = reqCounter
        local p = promise.new()
        pending[id] = p
        TriggerServerEvent(reqPrefix .. name, id, ...)
        SetTimeout(15000, function()
            if pending[id] then
                pending[id] = nil
                p:resolve({ n = 0 })
            end
        end)
        local res = Citizen.Await(p)
        return table.unpack(res, 1, res.n or #res)
    end

    function Callbacks.RegisterClient(name, fn)
        if registered[name] then return end
        registered[name] = true
        RegisterNetEvent(reqPrefix .. name, function(id, ...)
            local args = table.pack(...)
            local ok, results = pcall(function()
                return table.pack(fn(table.unpack(args, 1, args.n)))
            end)
            if not ok then
                print(('^1[%s -> brosdev-bridge] Client callback "%s" error: %s^0'):format(resName, tostring(name), tostring(results)))
                TriggerServerEvent(resEvent, id)
                return
            end
            TriggerServerEvent(resEvent, id, table.unpack(results, 1, results.n))
        end)
    end
end

return Callbacks