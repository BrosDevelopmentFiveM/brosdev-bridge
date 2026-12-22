Config = {}

-- Enable startup summary & debug logs in console
Config.Debug = false
Config.CheckVersion = true

-- 'auto' uses ox_lib if started, otherwise uses built-in BrosDev fallbacks
Config.UseOxLib = 'auto' -- 'auto' | true | false

-- Leave as 'auto' for automatic priority detection.
-- Change to a specific adapter name ONLY if you want to force a script.
Config.Adapters = {
    Framework = 'auto', -- 'qbx_core', 'qb-core', 'es_extended', 'ox_core', 'ND_Core', 'standalone'
    Inventory = 'auto', -- 'ox_inventory', 'qb-inventory', 'qs-inventory', 'ps-inventory', 'lj-inventory', 'codem-inventory', 'tgiann-inventory', 'origen_inventory', 'core_inventory', 'ak47_inventory', 'jaksam_inventory', 'wasabi_inventory', 'esx_addoninventory', 'custom'
    Target    = 'auto', -- 'brosdev-interaction', 'ox_target', 'qb-target', 'sleepless_interact', 'interact', 'lation_interact', 'qtarget', 'fallback'
    Notify    = 'auto', -- 'BrosDev_notify', 'ox_lib', 'qs-interface', 'okokNotify', 'wasabi_notify', 'brutal_notify', 'lation_ui', 'vms_notifyv2', 'rtx_notify', 'framework', 'native'
    TextUI    = 'auto', -- 'brosdev-interaction', 'ox_lib', 'qs-interface', 'okokTextUI', 'jg-textui', 'cd_drawtextui', 'lation_ui', 'framework', 'native'
    Progress  = 'auto', -- 'ox_lib', 'progressbar', 'esx_progressbar', 'qs-interface', 'keep-progressbars', 'lation_ui', 'native'
    Menu      = 'auto', -- 'ox_lib', 'qb-menu', 'esx_menu_default', 'lation_ui', 'native'
    Minigame  = 'auto', -- 'ox_lib', 'bl_ui', 'ps-ui', 'qb-minigames', 'boii_minigames', 'native'
    Keys      = 'auto', -- 'qbx_vehiclekeys', 'qb-vehiclekeys', 'qs-vehiclekeys', 'Renewed-Vehiclekeys', 'wasabi_carlock', 'MrNewbVehicleKeys', 'mk_vehiclekeys', 'mm_carkeys', 'vehicles_keys', 'okokVehicleKeys', 'cd_garage', 't1ger_keys', 'none'
    Fuel      = 'auto', -- 'ox_fuel', 'ps-fuel', 'qs-fuelstations', 'LegacyFuel', 'cdn-fuel', 'lc_fuel', 'qb-fuel', 'Renewed-Fuel', 'rcore_fuel', 'okokGasStation', 'native'
    Garage    = 'auto', -- 'qbx_garages', 'qb-garages', 'qs-advancedgarages', 'jg-advancedgarages', 'cd_garage', 'op-garages', 'okokGarage', 'codem-garage', 'vms_garagesv2', 'loaf_garage', 'sql'
    Clothing  = 'auto', -- 'illenium-appearance', 'fivem-appearance', 'qb-clothing', 'esx_skin', 'qs-appearance', 'rcore_clothing', 'tgiann-clothing', 'codem-appearance', 'native'
    Dispatch  = 'auto', -- 'ps-dispatch', 'qs-dispatch', 'cd_dispatch', 'rcore_dispatch', 'core_dispatch', 'tk_dispatch', 'codem-dispatch', 'tgiann-dispatch', 'origen_police', 'lb-tablet', 'none'
    Banking   = 'auto', -- 'Renewed-Banking', 'ps-banking', 'qs-banking', 'okokBanking', 'fd_banking', 'tgg-banking', 'qb-banking', 'qb-management', 'esx_addonaccount', 'framework'
    Billing   = 'auto', -- 'okokBilling', 'qs-billing', 'tgg-billing', 'codem-billing', 'wasabi_billing', 'qb-billing', 'esx_billing', 'none'
    Medical   = 'auto', -- 'wasabi_ambulance', 'ars_ambulancejob', 'brutal_ambulancejob', 'osp_ambulance', 'qbx_medical', 'qb-ambulancejob', 'esx_ambulancejob', 'native'
    Doorlock  = 'auto', -- 'ox_doorlock', 'qb-doorlock', 'rcore_doorlock', 'doors_creator', 'none'
    Licenses  = 'auto', -- 'bcs_licensemanager', 'qs-licenses', 'cs_license', 'esx_license', 'framework'
    Phone     = 'auto', -- 'lb-phone', 'qs-smartphone-pro', 'yseries', 'gksphone', 'okokPhone', 'npwd', 'qb-phone', 'none'
    Housing   = 'auto', -- 'ps-housing', 'qs-housing', 'bcs_housing', 'nolag_properties', 'vms_housing', 'tk_housing', 'loaf_housing', 'qbx_properties', 'qb-houses', 'esx_property', 'none'
    Gangs     = 'auto', -- 'rcore_gangs', 'wasabi_gangs', 'pug-gangs', 'core_gangs', 'framework'
    Prison    = 'auto', -- 'rcore_prison', 'pickle_prisons', 'xt-prison', 'tk_jail', 'qb-prison', 'none'
    Weather   = 'auto', -- 'qs-weather', 'Renewed-Weathersync', 'cd_easytime', 'qb-weathersync', 'vSync', 'none'
    Voice     = 'auto', -- 'pma-voice', 'saltychat', 'yaca-voice', 'mumble-voip', 'none'
    Logging   = 'none', -- 'fivemanage', 'fivemerr', 'ox_lib', 'discord'
}

-- Priority order used when Config.Adapters[Category] == 'auto'
Config.Priority = {
    Framework = {
        { resource = 'qbx_core',    adapter = 'qbx_core' },
        { resource = 'qb-core',     adapter = 'qb-core' },
        { resource = 'es_extended', adapter = 'es_extended' },
        { resource = 'ox_core',     adapter = 'ox_core' },
        { resource = 'ND_Core',     adapter = 'ND_Core' },
    },
    Inventory = {
        { resource = 'ox_inventory',       adapter = 'ox_inventory' },
        { resource = 'qs-inventory',       adapter = 'qs-inventory' },
        { resource = 'tgiann-inventory',   adapter = 'tgiann-inventory' },
        { resource = 'codem-inventory',    adapter = 'codem-inventory' },
        { resource = 'ps-inventory',       adapter = 'ps-inventory' },
        { resource = 'lj-inventory',       adapter = 'lj-inventory' },
        { resource = 'origen_inventory',   adapter = 'origen_inventory' },
        { resource = 'core_inventory',     adapter = 'core_inventory' },
        { resource = 'ak47_inventory',     adapter = 'ak47_inventory' },
        { resource = 'ak47_qb_inventory',  adapter = 'ak47_inventory' },
        { resource = 'jaksam_inventory',   adapter = 'jaksam_inventory' },
        { resource = 'wasabi_inventory',   adapter = 'wasabi_inventory' },
        { resource = 'qb-inventory',       adapter = 'qb-inventory' },
        { resource = 'esx_addoninventory', adapter = 'esx_addoninventory' },
    },
    Target = {
        { resource = 'brosdev-interaction', adapter = 'brosdev-interaction' },
        { resource = 'ox_target',           adapter = 'ox_target' },
        { resource = 'qb-target',           adapter = 'qb-target' },
        { resource = 'sleepless_interact',  adapter = 'sleepless_interact' },
        { resource = 'interact',            adapter = 'interact' },
        { resource = 'lation_interact',     adapter = 'lation_interact' },
        { resource = 'qtarget',             adapter = 'qtarget' },
    },
    Notify = {
        { resource = 'BrosDev_notify', adapter = 'BrosDev_notify' },
        { resource = 'ox_lib',         adapter = 'ox_lib' },
        { resource = 'qs-interface',   adapter = 'qs-interface' },
        { resource = 'okokNotify',     adapter = 'okokNotify' },
        { resource = 'wasabi_notify',  adapter = 'wasabi_notify' },
        { resource = 'brutal_notify',  adapter = 'brutal_notify' },
        { resource = 'lation_ui',      adapter = 'lation_ui' },
        { resource = 'vms_notifyv2',   adapter = 'vms_notifyv2' },
        { resource = 'rtx_notify',     adapter = 'rtx_notify' },
    },
    TextUI = {
        { resource = 'brosdev-interaction', adapter = 'brosdev-interaction' },
        { resource = 'ox_lib',              adapter = 'ox_lib' },
        { resource = 'qs-textui',           adapter = 'qs-interface' },
        { resource = 'qs-interface',        adapter = 'qs-interface' },
        { resource = 'okokTextUI',          adapter = 'okokTextUI' },
        { resource = 'jg-textui',           adapter = 'jg-textui' },
        { resource = 'cd_drawtextui',       adapter = 'cd_drawtextui' },
        { resource = 'lation_ui',           adapter = 'lation_ui' },
    },
    Progress = {
        { resource = 'ox_lib',            adapter = 'ox_lib' },
        { resource = 'progressbar',       adapter = 'progressbar' },
        { resource = 'esx_progressbar',   adapter = 'esx_progressbar' },
        { resource = 'qs-interface',      adapter = 'qs-interface' },
        { resource = 'keep-progressbars', adapter = 'keep-progressbars' },
        { resource = 'keep-progressbar',  adapter = 'keep-progressbars' },
        { resource = 'lation_ui',         adapter = 'lation_ui' },
    },
    Menu = {
        { resource = 'ox_lib',           adapter = 'ox_lib' },
        { resource = 'qb-menu',          adapter = 'qb-menu' },
        { resource = 'esx_menu_default', adapter = 'esx_menu_default' },
        { resource = 'lation_ui',        adapter = 'lation_ui' },
    },
    Minigame = {
        { resource = 'ox_lib',         adapter = 'ox_lib' },
        { resource = 'bl_ui',          adapter = 'bl_ui' },
        { resource = 'ps-ui',          adapter = 'ps-ui' },
        { resource = 'qb-minigames',   adapter = 'qb-minigames' },
        { resource = 'boii_minigames', adapter = 'boii_minigames' },
    },
    Keys = {
        { resource = 'qbx_vehiclekeys',     adapter = 'qbx_vehiclekeys' },
        { resource = 'Renewed-Vehiclekeys', adapter = 'Renewed-Vehiclekeys' },
        { resource = 'wasabi_carlock',      adapter = 'wasabi_carlock' },
        { resource = 'qs-vehiclekeys',      adapter = 'qs-vehiclekeys' },
        { resource = 'MrNewbVehicleKeys',   adapter = 'MrNewbVehicleKeys' },
        { resource = 'mk_vehiclekeys',      adapter = 'mk_vehiclekeys' },
        { resource = 'mm_carkeys',          adapter = 'mm_carkeys' },
        { resource = 'vehicles_keys',       adapter = 'vehicles_keys' },
        { resource = 'okokVehicleKeys',     adapter = 'okokVehicleKeys' },
        { resource = 'okokGarage',          adapter = 'okokVehicleKeys' },
        { resource = 'cd_garage',           adapter = 'cd_garage' },
        { resource = 't1ger_keys',          adapter = 't1ger_keys' },
        { resource = 'qb-vehiclekeys',      adapter = 'qb-vehiclekeys' },
    },
    Fuel = {
        { resource = 'ox_fuel',         adapter = 'ox_fuel' },
        { resource = 'lc_fuel',         adapter = 'lc_fuel' },
        { resource = 'cdn-fuel',        adapter = 'cdn-fuel' },
        { resource = 'qs-fuelstations', adapter = 'qs-fuelstations' },
        { resource = 'ps-fuel',         adapter = 'ps-fuel' },
        { resource = 'Renewed-Fuel',    adapter = 'Renewed-Fuel' },
        { resource = 'rcore_fuel',      adapter = 'rcore_fuel' },
        { resource = 'okokGasStation',  adapter = 'okokGasStation' },
        { resource = 'LegacyFuel',      adapter = 'LegacyFuel' },
        { resource = 'qb-fuel',         adapter = 'qb-fuel' },
    },
    Garage = {
        { resource = 'qbx_garages',        adapter = 'qbx_garages' },
        { resource = 'jg-advancedgarages', adapter = 'jg-advancedgarages' },
        { resource = 'qs-advancedgarages', adapter = 'qs-advancedgarages' },
        { resource = 'cd_garage',          adapter = 'cd_garage' },
        { resource = 'op-garages',         adapter = 'op-garages' },
        { resource = 'okokGarage',         adapter = 'okokGarage' },
        { resource = 'codem-garage',       adapter = 'codem-garage' },
        { resource = 'vms_garagesv2',      adapter = 'vms_garagesv2' },
        { resource = 'loaf_garage',        adapter = 'loaf_garage' },
        { resource = 'qb-garages',         adapter = 'qb-garages' },
    },
    Clothing = {
        { resource = 'illenium-appearance', adapter = 'illenium-appearance' },
        { resource = 'rcore_clothing',      adapter = 'rcore_clothing' },
        { resource = 'tgiann-clothing',     adapter = 'tgiann-clothing' },
        { resource = 'codem-appearance',    adapter = 'codem-appearance' },
        { resource = 'qs-appearance',       adapter = 'qs-appearance' },
        { resource = 'fivem-appearance',    adapter = 'fivem-appearance' },
        { resource = 'qb-clothing',         adapter = 'qb-clothing' },
        { resource = 'esx_skin',            adapter = 'esx_skin' },
    },
    Dispatch = {
        { resource = 'ps-dispatch',     adapter = 'ps-dispatch' },
        { resource = 'qs-dispatch',     adapter = 'qs-dispatch' },
        { resource = 'cd_dispatch',     adapter = 'cd_dispatch' },
        { resource = 'rcore_dispatch',  adapter = 'rcore_dispatch' },
        { resource = 'core_dispatch',   adapter = 'core_dispatch' },
        { resource = 'tk_dispatch',     adapter = 'tk_dispatch' },
        { resource = 'codem-dispatch',  adapter = 'codem-dispatch' },
        { resource = 'tgiann-dispatch', adapter = 'tgiann-dispatch' },
        { resource = 'origen_police',   adapter = 'origen_police' },
        { resource = 'lb-tablet',       adapter = 'lb-tablet' },
    },
    Banking = {
        { resource = 'Renewed-Banking',  adapter = 'Renewed-Banking' },
        { resource = 'ps-banking',       adapter = 'ps-banking' },
        { resource = 'qs-banking',       adapter = 'qs-banking' },
        { resource = 'okokBanking',      adapter = 'okokBanking' },
        { resource = 'fd_banking',       adapter = 'fd_banking' },
        { resource = 'tgg-banking',      adapter = 'tgg-banking' },
        { resource = 'qb-banking',       adapter = 'qb-banking' },
        { resource = 'qb-management',    adapter = 'qb-management' },
        { resource = 'esx_addonaccount', adapter = 'esx_addonaccount' },
    },
    Billing = {
        { resource = 'okokBilling',    adapter = 'okokBilling' },
        { resource = 'qs-billing',     adapter = 'qs-billing' },
        { resource = 'tgg-billing',    adapter = 'tgg-billing' },
        { resource = 'codem-billing',  adapter = 'codem-billing' },
        { resource = 'wasabi_billing', adapter = 'wasabi_billing' },
        { resource = 'qb-billing',     adapter = 'qb-billing' },
        { resource = 'esx_billing',    adapter = 'esx_billing' },
    },
    Medical = {
        { resource = 'wasabi_ambulance',    adapter = 'wasabi_ambulance' },
        { resource = 'ars_ambulancejob',    adapter = 'ars_ambulancejob' },
        { resource = 'brutal_ambulancejob', adapter = 'brutal_ambulancejob' },
        { resource = 'osp_ambulance',       adapter = 'osp_ambulance' },
        { resource = 'qbx_medical',         adapter = 'qbx_medical' },
        { resource = 'qb-ambulancejob',     adapter = 'qb-ambulancejob' },
        { resource = 'esx_ambulancejob',    adapter = 'esx_ambulancejob' },
    },
    Doorlock = {
        { resource = 'ox_doorlock',    adapter = 'ox_doorlock' },
        { resource = 'rcore_doorlock', adapter = 'rcore_doorlock' },
        { resource = 'doors_creator',  adapter = 'doors_creator' },
        { resource = 'qb-doorlock',    adapter = 'qb-doorlock' },
    },
    Licenses = {
        { resource = 'bcs_licensemanager', adapter = 'bcs_licensemanager' },
        { resource = 'qs-licenses',        adapter = 'qs-licenses' },
        { resource = 'cs_license',         adapter = 'cs_license' },
        { resource = 'esx_license',        adapter = 'esx_license' },
    },
    Phone = {
        { resource = 'lb-phone',          adapter = 'lb-phone' },
        { resource = 'qs-smartphone-pro', adapter = 'qs-smartphone-pro' },
        { resource = 'qs-smartphone',     adapter = 'qs-smartphone-pro' },
        { resource = 'yseries',           adapter = 'yseries' },
        { resource = 'gksphone',          adapter = 'gksphone' },
        { resource = 'okokPhone',         adapter = 'okokPhone' },
        { resource = 'npwd',              adapter = 'npwd' },
        { resource = 'qb-phone',          adapter = 'qb-phone' },
    },
    Housing = {
        { resource = 'ps-housing',       adapter = 'ps-housing' },
        { resource = 'qs-housing',       adapter = 'qs-housing' },
        { resource = 'bcs_housing',      adapter = 'bcs_housing' },
        { resource = 'nolag_properties', adapter = 'nolag_properties' },
        { resource = 'vms_housing',      adapter = 'vms_housing' },
        { resource = 'tk_housing',       adapter = 'tk_housing' },
        { resource = 'loaf_housing',     adapter = 'loaf_housing' },
        { resource = 'qbx_properties',   adapter = 'qbx_properties' },
        { resource = 'qb-houses',        adapter = 'qb-houses' },
        { resource = 'esx_property',     adapter = 'esx_property' },
    },
    Gangs = {
        { resource = 'rcore_gangs',  adapter = 'rcore_gangs' },
        { resource = 'wasabi_gangs', adapter = 'wasabi_gangs' },
        { resource = 'pug-gangs',    adapter = 'pug-gangs' },
        { resource = 'core_gangs',   adapter = 'core_gangs' },
    },
    Prison = {
        { resource = 'rcore_prison',   adapter = 'rcore_prison' },
        { resource = 'pickle_prisons', adapter = 'pickle_prisons' },
        { resource = 'xt-prison',      adapter = 'xt-prison' },
        { resource = 'tk_jail',        adapter = 'tk_jail' },
        { resource = 'qb-prison',      adapter = 'qb-prison' },
    },
    Weather = {
        { resource = 'qs-weather',          adapter = 'qs-weather' },
        { resource = 'qs-weatherzone',      adapter = 'qs-weather' },
        { resource = 'Renewed-Weathersync', adapter = 'Renewed-Weathersync' },
        { resource = 'cd_easytime',         adapter = 'cd_easytime' },
        { resource = 'qb-weathersync',      adapter = 'qb-weathersync' },
        { resource = 'vSync',               adapter = 'vSync' },
    },
    Voice = {
        { resource = 'pma-voice',   adapter = 'pma-voice' },
        { resource = 'saltychat',   adapter = 'saltychat' },
        { resource = 'yaca-voice',  adapter = 'yaca-voice' },
        { resource = 'mumble-voip', adapter = 'mumble-voip' },
    },
    Logging = {
        { resource = 'fmsdk',      adapter = 'fivemanage' },
        { resource = 'fivemanage', adapter = 'fivemanage' },
        { resource = 'fm-logs',    adapter = 'fivemerr' },
        { resource = 'fivemerr',   adapter = 'fivemerr' },
        { resource = 'ox_lib',     adapter = 'ox_lib' },
    },
}

-- Safe defaults when no third-party script is detected for a category
Config.Fallbacks = {
    Framework = 'standalone',
    Inventory = 'custom',
    Target    = 'fallback',
    Notify    = 'native',
    TextUI    = 'native',
    Progress  = 'native',
    Menu      = 'native',
    Minigame  = 'native',
    Keys      = 'none',
    Fuel      = 'native',
    Garage    = 'sql',
    Clothing  = 'native',
    Dispatch  = 'none',
    Banking   = 'framework',
    Billing   = 'none',
    Medical   = 'native',
    Doorlock  = 'none',
    Licenses  = 'framework',
    Phone     = 'none',
    Housing   = 'none',
    Gangs     = 'framework',
    Prison    = 'none',
    Weather   = 'none',
    Voice     = 'none',
    Logging   = 'discord',
}

-- Optional Discord webhook URL used when Logging falls back to 'discord'
Config.DiscordWebhook = ''