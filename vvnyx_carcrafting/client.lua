local QBCore = exports['qb-core']:GetCoreObject()

-- Mendaftarkan event dengan nama baru
RegisterNetEvent('vvnyx_carcrafting:client:useBox', function(item)
    -- Memicu event server dengan nama baru
    TriggerServerEvent('vvnyx_carcrafting:server:openBox', item.name)
end)