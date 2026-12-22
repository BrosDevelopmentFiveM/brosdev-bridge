fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'brosdev-bridge'
author 'Bros Development'
description 'Zero-Config Auto-Detecting Multi-Framework & Resource Bridge for Bros Development'
version '1.1.0'

shared_scripts {
    'config.lua',
    'core/detect.lua',
    'core/callbacks.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'core/sql.lua',
    'core/version.lua',
    'core/server.lua',
}

files {
    'init.lua',
    'config.lua',
    'core/*.lua',
    'modules/**/*.lua',
}