fx_version 'cerulean'
game 'gta5'

description 'noobo-vanjobs'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    '@qbx_core/modules/lib.lua',
    'noobo-lib/fxmanifest.lua',
}

files {
    'config/client.lua',
    'config/shared.lua',
    'config/server.lua',
}

server_scripts {
	'server/main.lua'
}

client_scripts {
    '@qbx_core/modules/playerdata.lua',
    'client/main.lua',
}

lua54 'yes'
use_experimental_fxv2_oal 'yes'