local SQL = {}

local function hasOxMySQL()
    return GetResourceState('oxmysql') == 'started'
end

function SQL.IsReady()
    return hasOxMySQL()
end

function SQL.Query(query, params)
    if not hasOxMySQL() then return {} end
    local ok, res = pcall(exports.oxmysql.query_async, exports.oxmysql, query, params or {})
    return ok and res or {}
end

function SQL.Single(query, params)
    if not hasOxMySQL() then return nil end
    local ok, res = pcall(exports.oxmysql.single_async, exports.oxmysql, query, params or {})
    return ok and res or nil
end

function SQL.Scalar(query, params)
    if not hasOxMySQL() then return nil end
    local ok, res = pcall(exports.oxmysql.scalar_async, exports.oxmysql, query, params or {})
    return ok and res or nil
end

function SQL.Insert(query, params)
    if not hasOxMySQL() then return 0 end
    local ok, res = pcall(exports.oxmysql.insert_async, exports.oxmysql, query, params or {})
    return ok and res or 0
end

function SQL.Update(query, params)
    if not hasOxMySQL() then return 0 end
    local ok, res = pcall(exports.oxmysql.update_async, exports.oxmysql, query, params or {})
    return ok and res or 0
end

function SQL.Execute(query, params)
    if not hasOxMySQL() then return 0 end
    local ok, res = pcall(exports.oxmysql.query_async, exports.oxmysql, query, params or {})
    return ok and res or 0
end

function SQL.EnsureTable(query)
    if not hasOxMySQL() then return false end
    local ok = pcall(function()
        exports.oxmysql:query_async(query, {})
    end)
    return ok
end

return SQL