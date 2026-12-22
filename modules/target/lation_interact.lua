local chunk = LoadResourceFile('brosdev-bridge', 'modules/target/fallback.lua')
local fn = chunk and load(chunk, '@@brosdev-bridge/modules/target/fallback.lua')
return fn and fn() or {}