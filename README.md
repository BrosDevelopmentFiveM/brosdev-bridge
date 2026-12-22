
# brosdev-bridge

Universal, zero-config, auto-detecting compatibility bridge for **Bros Development** FiveM resources.

- **Auto-Detects Everything** using strict priority order + `onResourceStart` hot-rebinding (works regardless of `server.cfg` load order).
- **Zero Export Overhead:** `init.lua` loads only the active adapters directly into your script's Lua VM via `LoadResourceFile`.
- **Optional `ox_lib` & `oxmysql`:** Uses them when present, and falls back to built-in callbacks, native GTA UI, and standalone defaults if absent.

---

## 1. Installation (`server.cfg`)

```cfg
ensure oxmysql        # optional (recommended for SQL/Garage/Clothing)
ensure ox_lib         # optional
ensure qb-core        # or qbx_core / es_extended / standalone
ensure brosdev-bridge
ensure your-brosdev-script
```

---

## 2. Connecting to Your Script

In **any** BrosDev script (`brosdev-trunksystem`, `bounty`, `billboards`, etc.), add this to its `fxmanifest.lua`:

```lua
shared_scripts {
    '@brosdev-bridge/init.lua',
}

dependencies {
    'brosdev-bridge'
}
```

Once added, a global **`Bridge`** table is automatically available in both **client** and **server** files of your script.

> **Important:** You do **not** need `@ox_lib/init.lua` or `@oxmysql/lib/MySQL.lua` in your script's `fxmanifest.lua` unless you want them directly—`Bridge.Callback`, `Bridge.SQL`, and all UI modules work out of the box.

---

## 3. Direct Resource Exports (`brosdev-bridge`)

If you need to inspect detection outside of `init.lua`:

```lua
local detected = exports['brosdev-bridge']:GetDetected()   -- table of detected adapter names
local cfg      = exports['brosdev-bridge']:GetConfig()     -- Config table
local hasOx    = exports['brosdev-bridge']:HasOxLib()      -- boolean
exports['brosdev-bridge']:RefreshDetection()               -- re-run detection

-- Server only:
exports['brosdev-bridge']:CheckVersion('YourResource', 'BrosDev/your-repo')
```

Also available inside your script after loading `init.lua`:
- `Bridge.Detected` (table)
- `Bridge.Config` (table)
- `Bridge.HasOxLib` (boolean)

---

## 4. Core Helpers

### `Bridge.Callback`
Built-in promise-based callbacks (no `ox_lib` required).

```lua
-- SERVER: Register callback
Bridge.Callback.Register('trunk:getItems', function(src, plate)
    return { items = {} }
end)

-- CLIENT: Call server & await result
local data = Bridge.Callback.Await('trunk:getItems', 'ABC 123')

-- CLIENT: Register client callback
Bridge.Callback.RegisterClient('trunk:getCoords', function()
    return GetEntityCoords(PlayerPedId())
end)

-- SERVER: Call client & await result
local coords = Bridge.Callback.AwaitClient('trunk:getCoords', src)
```

---

### `Bridge.SQL` *(Server Only)*
Safe `oxmysql` async wrappers.

```lua
Bridge.SQL.IsReady()                      -- boolean
Bridge.SQL.Query(query, params)           -- rows table
Bridge.SQL.Single(query, params)          -- single row or nil
Bridge.SQL.Scalar(query, params)          -- single value or nil
Bridge.SQL.Insert(query, params)          -- insertId
Bridge.SQL.Update(query, params)          -- affectedRows
Bridge.SQL.Execute(query, params)         -- raw result
Bridge.SQL.EnsureTable(createTableQuery)  -- boolean
```

---

### `Bridge.Utils`
```lua
-- Shared
Bridge.Utils.Trim(str)
Bridge.Utils.FormatPlate(plate)           -- trims & uppercases plate
Bridge.Utils.Round(num, decimals)
Bridge.Utils.DeepCopy(tbl)
Bridge.Utils.TableCount(tbl)
Bridge.Utils.RandomId(length)
Bridge.Utils.GetDistance(vecA, vecB)

-- Server Only
Bridge.Utils.GetIdentifiers(src)          -- { license = '...', discord = '...', ... }
Bridge.Utils.CheckVersion('Owner/Repo')

-- Client Only
Bridge.Utils.LoadModel(model)             -- returns hash or false
Bridge.Utils.UnloadModel(model)
Bridge.Utils.LoadAnimDict(dict)           -- returns boolean
Bridge.Utils.LoadPtfx(asset)              -- returns boolean
Bridge.Utils.PlaySound(soundName, soundSet)
Bridge.Utils.GetClosestVehicle(coords, maxDist)     -- returns veh, dist
Bridge.Utils.GetVehicleBootCoords(veh)              -- returns vector3 or nil
```

---

## 5. Modules Reference

### `Bridge.Framework`
Supports: `qbx_core`, `qb-core`, `es_extended`, `ox_core`, `ND_Core`, `standalone`

```lua
-- SERVER
Bridge.Framework.GetPlayer(src)
Bridge.Framework.GetPlayerByIdentifier(identifier)
Bridge.Framework.GetIdentifier(src)                 -- string | nil
Bridge.Framework.GetName(src)                       -- string
Bridge.Framework.GetJob(src)                        -- { name, label, grade, gradeName, onDuty }
Bridge.Framework.GetGang(src)                       -- { name, label, grade, gradeName }
Bridge.Framework.GetMoney(src, 'cash' | 'bank')     -- number
Bridge.Framework.AddMoney(src, 'cash', 500, 'reason')
Bridge.Framework.RemoveMoney(src, 'bank', 500, 'reason') -- boolean
Bridge.Framework.GetMetadata(src, key)
Bridge.Framework.SetMetadata(src, key, value)
Bridge.Framework.IsAdmin(src)                       -- boolean
Bridge.Framework.GetPlayers()                       -- array of server IDs
Bridge.Framework.OnPlayerLoaded(function(src, player) end)
Bridge.Framework.OnPlayerUnload(function(src) end)

-- CLIENT
Bridge.Framework.GetPlayerData()
Bridge.Framework.GetIdentifier()
Bridge.Framework.GetName()
Bridge.Framework.GetJob()
Bridge.Framework.GetGang()
Bridge.Framework.GetMoney('cash' | 'bank')
Bridge.Framework.IsLoaded()                         -- boolean
Bridge.Framework.OnPlayerLoaded(function(data) end)
Bridge.Framework.OnPlayerUnload(function() end)
Bridge.Framework.OnJobUpdate(function(job) end)
```

---

### `Bridge.Inventory`
Supports: `ox_inventory`, `qb-inventory` (v1 & v2), `qs-inventory`, `ps-inventory`, `lj-inventory`, `codem-inventory`, `tgiann-inventory`, `origen_inventory`, `core_inventory`, `ak47_inventory`, `jaksam_inventory`, `wasabi_inventory`, `esx_addoninventory`, `custom`

```lua
-- SERVER
Bridge.Inventory.AddItem(src, 'bread', 1, metadata, slot)       -- boolean
Bridge.Inventory.RemoveItem(src, 'bread', 1, metadata, slot)    -- boolean
Bridge.Inventory.GetItemCount(src, 'bread', metadata)           -- number
Bridge.Inventory.HasItem(src, 'bread', 1, metadata)             -- boolean
Bridge.Inventory.GetItem(src, 'bread', metadata)                -- { name, label, count, slot, metadata } | nil
Bridge.Inventory.GetItems(src)                                  -- array of normalized items
Bridge.Inventory.CanCarryItem(src, 'bread', 1, metadata)        -- boolean
Bridge.Inventory.RegisterStash(id, label, slots, weight, owner) -- boolean
Bridge.Inventory.AddStashItem(stashId, item, count, meta, slot) -- boolean
Bridge.Inventory.RemoveStashItem(stashId, item, count, meta, slot)
Bridge.Inventory.GetStashItems(stashId)                         -- array of normalized items
Bridge.Inventory.CreateUsableItem('duffel_bag', function(src, itemData) end)
Bridge.Inventory.GetItemLabel('bread')                          -- string

-- CLIENT
Bridge.Inventory.OpenStash(id, { label = 'Trunk', slots = 30, weight = 50000 })
Bridge.Inventory.GetItemCount('bread', metadata)                -- number
Bridge.Inventory.HasItem('bread', 1, metadata)                  -- boolean
Bridge.Inventory.GetItems()                                     -- array of normalized items
Bridge.Inventory.GetItemLabel('bread')
```

---

### `Bridge.Target` *(Client Only)*
Supports: `brosdev-interaction`, `ox_target`, `qb-target`, `sleepless_interact`, `interact`, `lation_interact`, `qtarget`, `fallback`

```lua
local options = {
    {
        name = 'open_trunk',
        label = 'Open Trunk',
        icon = 'fas fa-car',
        distance = 2.5,
        groups = 'police', -- optional
        items = 'lockpick', -- optional
        canInteract = function(entity, distance, coords)
            return true
        end,
        onSelect = function(data)
            -- data.entity, data.coords, data.name
        end
    }
}

local zoneId = Bridge.Target.AddBoxZone({
    name = 'my_zone',
    coords = vector3(0, 0, 0),
    size = vector3(2.0, 2.0, 2.0),
    rotation = 0.0,
    distance = 2.5,
    options = options
})

local sphereId = Bridge.Target.AddSphereZone({
    name = 'my_sphere',
    coords = vector3(0, 0, 0),
    radius = 1.5,
    distance = 2.5,
    options = options
})

Bridge.Target.RemoveZone(zoneId)
Bridge.Target.AddModel(`prop_cs_heist_bag_02`, options)
Bridge.Target.RemoveModel(`prop_cs_heist_bag_02`, { 'open_trunk' })
Bridge.Target.AddLocalEntity(entityHandle, options)
Bridge.Target.RemoveLocalEntity(entityHandle, { 'open_trunk' })
Bridge.Target.AddEntity(netId, options)
Bridge.Target.RemoveEntity(netId, { 'open_trunk' })
Bridge.Target.AddVehicleBone('boot', options)
Bridge.Target.RemoveVehicleBone('boot', { 'open_trunk' })
Bridge.Target.AddGlobalVehicle(options)
Bridge.Target.RemoveGlobalVehicle({ 'open_trunk' })
Bridge.Target.AddGlobalPed(options)
Bridge.Target.RemoveGlobalPed({ 'open_trunk' })
Bridge.Target.AddGlobalPlayer(options)
Bridge.Target.RemoveGlobalPlayer({ 'open_trunk' })
Bridge.Target.AddGlobalObject(options)
Bridge.Target.RemoveGlobalObject({ 'open_trunk' })
Bridge.Target.Disable(true)
```

---

### `Bridge.Notify`
Supports: `BrosDev_notify`, `ox_lib`, `qs-interface`, `okokNotify`, `wasabi_notify`, `brutal_notify`, `lation_ui`, `vms_notifyv2`, `rtx_notify`, `framework`, `native`

```lua
-- SERVER
Bridge.Notify.Send(src, 'Saved!', 'success', 5000, 'Trunk')
Bridge.Notify.Send(src, { title = 'Trunk', message = 'Saved!', type = 'success', duration = 5000 })

-- CLIENT
Bridge.Notify.Send('Saved!', 'success', 5000, 'Trunk')
Bridge.Notify.Send({ title = 'Trunk', message = 'Saved!', type = 'error', duration = 4000 })
```

---

### `Bridge.TextUI` *(Client Only)*
Supports: `brosdev-interaction`, `ox_lib`, `qs-interface` / `qs-textui`, `okokTextUI`, `jg-textui`, `cd_drawtextui`, `lation_ui`, `framework`, `native`

```lua
Bridge.TextUI.Show('Open Trunk', { key = 'E', position = 'left-center', icon = 'car' })
Bridge.TextUI.Hide()
local open = Bridge.TextUI.IsOpen()
```

---

### `Bridge.Progress` *(Client Only)*
Supports: `ox_lib`, `progressbar`, `esx_progressbar`, `qs-interface`, `keep-progressbars`, `lation_ui`, `native`

```lua
local finished = Bridge.Progress.Start({
    label = 'Stowing Rifle...',
    duration = 3000,
    canCancel = true,
    useWhileDead = false,
    disable = { move = true, car = true, combat = true },
    anim = { dict = 'mp_common', clip = 'givetake1_a', flag = 49 },
})

if finished then
    -- completed
end

Bridge.Progress.Cancel()
local active = Bridge.Progress.IsActive()
```

---

### `Bridge.Menu` *(Client Only)*
Supports: `ox_lib`, `qb-menu`, `esx_menu_default`, `lation_ui`, `native`

```lua
-- Context Menu
Bridge.Menu.Open({
    id = 'trunk_outfits',
    title = 'Vehicle Outfits',
    options = {
        {
            title = 'Heist Suit',
            description = 'Put on saved outfit',
            icon = 'fas fa-shirt',
            onSelect = function()
                -- apply outfit
            end
        }
    }
})
Bridge.Menu.Close()

-- Input Dialog (Always returns indexed array matching ox_lib!)
local input = Bridge.Menu.Input('Name This Outfit', {
    { type = 'input', label = 'Outfit Name', required = true },
    { type = 'number', label = 'Slot (1-5)', default = 1 },
})
if input then
    local name, slot = input[1], input[2]
end

-- Alert Dialog (Returns 'confirm' or 'cancel')
local choice = Bridge.Menu.Alert({
    header = 'Delete Outfit',
    content = 'Are you sure?',
    cancel = true,
})
```

---

### `Bridge.Minigame` *(Client Only)*
Supports: `ox_lib`, `bl_ui`, `ps-ui`, `qb-minigames`, `boii_minigames`, `native`

```lua
local ok1 = Bridge.Minigame.SkillCheck('medium', 2, { 'e' })   -- boolean
local ok2 = Bridge.Minigame.Lockpick('hard', 3)                -- boolean
local ok3 = Bridge.Minigame.Hack('medium', 20)                 -- boolean
```

---

### `Bridge.Keys`, `Bridge.Fuel`, `Bridge.Garage`

```lua
-- KEYS (Server & Client)
Bridge.Keys.GiveKeys(src, veh, plate)   -- Server (veh or plate can be nil if other is provided)
Bridge.Keys.RemoveKeys(src, veh, plate) -- Server
Bridge.Keys.HasKeys(src, veh, plate)    -- Server
Bridge.Keys.GiveKeys(veh, plate)        -- Client
Bridge.Keys.RemoveKeys(veh, plate)      -- Client
Bridge.Keys.HasKeys(veh, plate)         -- Client

-- FUEL (Server & Client)
local fuel = Bridge.Fuel.GetFuel(veh)
Bridge.Fuel.SetFuel(veh, 100.0)

-- GARAGE / OWNERSHIP
-- Server:
Bridge.Garage.IsVehicleOwned(plate)                 -- boolean
Bridge.Garage.GetVehicleOwner(plate)                -- citizenid/identifier | nil
Bridge.Garage.IsOwner(src, plate)                   -- boolean
Bridge.Garage.GetPlayerVehicles(src)                -- array of vehicles
Bridge.Garage.SetVehicleState(plate, state, garage) -- boolean
-- Client:
Bridge.Garage.GetPlate(veh)                         -- trimmed uppercase plate
local props = Bridge.Garage.GetVehicleProperties(veh)
Bridge.Garage.SetVehicleProperties(veh, props)
```

---

### `Bridge.Clothing`
Supports: `illenium-appearance`, `fivem-appearance`, `qb-clothing`, `esx_skin`, `qs-appearance`, `rcore_clothing`, `tgiann-clothing`, `codem-appearance`, `native`

```lua
-- CLIENT
local appearance = Bridge.Clothing.GetAppearance(ped)
Bridge.Clothing.SetAppearance(appearance, ped)
Bridge.Clothing.OpenMenu('clothing' | 'wardrobe' | 'barber' | 'tattoo')
Bridge.Clothing.ReloadSkin()

-- SERVER
local skin = Bridge.Clothing.GetSavedSkin(src)
local outfits = Bridge.Clothing.GetOutfits(src)
```

---

### `Bridge.Dispatch`
Supports: `ps-dispatch`, `qs-dispatch`, `cd_dispatch`, `rcore_dispatch`, `core_dispatch`, `tk_dispatch`, `codem-dispatch`, `tgiann-dispatch`, `origen_police`, `lb-tablet`, `none`

```lua
-- SERVER or CLIENT
Bridge.Dispatch.SendAlert({
    code = '10-31',
    title = 'Trunk Break-In',
    message = 'Someone is prying open a vehicle trunk!',
    coords = vector3(100.0, 200.0, 30.0),
    jobs = { 'police' },
    priority = 'medium',
    blip = { sprite = 161, color = 1, scale = 1.2, length = 5, flashes = true }
})
-- On server you can also pass src first: Bridge.Dispatch.SendAlert(src, data)
```

---

### `Bridge.Banking` & `Bridge.Billing`

```lua
-- BANKING (Server Only)
Bridge.Banking.GetAccount('police')                       -- number
Bridge.Banking.AddAccountMoney('police', 500, 'reason')   -- boolean
Bridge.Banking.RemoveAccountMoney('police', 500, 'reason')-- boolean
Bridge.Banking.AddPlayerMoney(src, 500, 'reason')         -- boolean
Bridge.Banking.RemovePlayerMoney(src, 500, 'reason')      -- boolean

-- BILLING
-- Server:
Bridge.Billing.CreateInvoice(senderSrc, targetSrc, 250, 'Fine', 'police', 'LSPD')
-- Client:
Bridge.Billing.CreateInvoice(targetSrc, 250, 'Fine', 'police', 'LSPD')
```

---

### `Bridge.Medical`, `Bridge.Doorlock`, `Bridge.Licenses`, `Bridge.Phone`

```lua
-- MEDICAL
Bridge.Medical.IsDead(src)  -- Server | Bridge.Medical.IsDead() on Client
Bridge.Medical.Revive(src)  -- Server | Bridge.Medical.Revive() on Client
Bridge.Medical.Heal(src)    -- Server | Bridge.Medical.Heal() on Client

-- DOORLOCK
Bridge.Doorlock.SetState(doorId, true) -- true = locked, false = unlocked (Server & Client)
Bridge.Doorlock.GetState(doorId)       -- Server
Bridge.Doorlock.IsLocked(doorId)       -- Server
Bridge.Doorlock.GetClosest()           -- Client

-- LICENSES
Bridge.Licenses.HasLicense(src, 'weapon')    -- Server | HasLicense('weapon') on Client
Bridge.Licenses.AddLicense(src, 'weapon')    -- Server
Bridge.Licenses.RemoveLicense(src, 'weapon') -- Server

-- PHONE
Bridge.Phone.GetPhoneNumber(src)                                           -- Server
Bridge.Phone.SendMail(src, { sender = 'Boss', subject = 'Job', message = 'Go!' }) -- Server
Bridge.Phone.SendMail({ sender = 'Boss', subject = 'Job', message = 'Go!' })      -- Client
Bridge.Phone.SendNotification(src, { title = 'Job', message = 'Ready', app = 'mail' })
```

---

### `Bridge.Housing`, `Bridge.Gangs`, `Bridge.Prison`, `Bridge.Weather`, `Bridge.Voice`

```lua
-- HOUSING
Bridge.Housing.GetPlayerProperties(src)      -- Server
Bridge.Housing.IsOwner(src, propertyId)      -- Server
Bridge.Housing.HasAccess(src, propertyId)    -- Server
Bridge.Housing.IsInside()                    -- Client
Bridge.Housing.GetCurrentProperty()          -- Client

-- GANGS
Bridge.Gangs.GetPlayerGang(src)              -- Server ({ name, label, grade, gradeName })
Bridge.Gangs.IsInGang(src, 'ballas')         -- Server
Bridge.Gangs.GetPlayerGang()                 -- Client
Bridge.Gangs.IsInGang('ballas')              -- Client

-- PRISON
Bridge.Prison.Jail(src, 15, 'Robbery')       -- Server
Bridge.Prison.Unjail(src)                    -- Server
Bridge.Prison.IsJailed(src)                  -- Server | IsJailed() on Client

-- WEATHER
Bridge.Weather.SetWeather('RAIN')            -- Server
Bridge.Weather.SetTime(14, 30)               -- Server
Bridge.Weather.GetWeather()                  -- Server & Client
Bridge.Weather.SetSync(false)                -- Client (pause sync inside interiors)

-- VOICE
Bridge.Voice.SetRadioChannel(src, 105)       -- Server | SetRadioChannel(105) on Client
Bridge.Voice.SetCallChannel(src, 12)         -- Server | SetCallChannel(12) on Client
Bridge.Voice.IsTalking()                     -- Client
```

---

### `Bridge.Logging` *(alias: `Bridge.Log`)*
Supports: `fivemanage` (`fmsdk`), `fivemerr` (`fm-logs`), `ox_lib`, `discord`

```lua
-- SERVER (Recommended for security)
Bridge.Logging.Send(src, 'Trunk Stash', 'Stowed Weapon_AssaultRifle', {
    level = 'info',
    category = 'trunk',
    color = 3447003,
    webhook = 'https://discord.com/api/webhooks/...', -- optional override
    metadata = { plate = 'ABC123' }
})
```

---

## 6. How to Add a Custom Adapter

1. Copy any existing file in `modules/<category>/` (for example `modules/inventory/custom.lua`).
2. Keep the exact same function names and return values.
3. Save it as `modules/<category>/myscript.lua`.
4. Set `Config.Adapters.<Category> = 'myscript'` in `config.lua` (or add `{ resource = 'myscript', adapter = 'myscript' }` to `Config.Priority.<Category>`).
```

