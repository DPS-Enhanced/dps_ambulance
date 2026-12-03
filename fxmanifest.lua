fx_version 'cerulean'
game 'gta5'

name 'dps_ambulance'
author 'DPS Enhanced. A port of qbx_ambulancejob by the Qbox Project.'
description 'The ambulance job for Del Perro Sands: hospital check-in, beds, revive, treatment, the medics\' garage, stash and armory. A port of qbx_ambulancejob.'
repository 'https://github.com/DPS-Enhanced/dps_ambulance'
version '1.0.0'
license 'GPL-3.0-or-later'

-- This resource takes the place of qbx_ambulancejob. Scripts that call exports.qbx_ambulancejob
-- keep working because of this line. Do not run qbx_ambulancejob next to it.
provide 'qbx_ambulancejob'

ox_lib 'locale'

dependencies {
    'qbx_core',
	'qbx_medical',
    'ox_lib',
	'ox_inventory'
}

shared_scripts {
	'@ox_lib/init.lua',
	'@qbx_core/modules/lib.lua',
}

client_scripts {
	'@qbx_core/modules/playerdata.lua',
	'@qbx_medical/shared/main.lua',
	'client/*.lua',
}

server_scripts {
	'server/*.lua',
}

files {
	'locales/*.json',
	'config/client.lua',
	'config/shared.lua',
}

lua54 'yes'
use_experimental_fxv2_oal 'yes'