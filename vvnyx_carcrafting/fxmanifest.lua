fx_version 'cerulean'
game 'gta5'
author 'vvnyx & Partner Coding'
description 'Script Gift Box Mobil untuk QBCore'

shared_scripts {
    '@qb-core/shared/locale.lua',
    'config.lua'
}

client_script 'client.lua'
server_script 'server.lua'

dependencies {
    'qb-core',
    'ox_inventory',
    'oxmysql' -- Pastikan baris ini ada
}

lua54 'yes'