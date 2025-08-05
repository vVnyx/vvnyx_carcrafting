-- Mengambil fungsi oxmysql secara paksa di awal script
local MySQL = exports['oxmysql']
local QBCore = exports['qb-core']:GetCoreObject()

-- =========================== FUNGSI GeneratePlate KITA SEDERHANAKAN ===========================
-- Kita tidak lagi memeriksa ke database di sini untuk menghindari error load order.
-- Plat nomor yang dihasilkan tetap sangat acak.

-- Fungsi GeneratePlate sederhana yang tidak memanggil database (ini sudah benar)
-- ================== FUNGSI GeneratePlate BARU ==================
-- Menghasilkan plat dengan format: AS<4 Angka Acak>RP
local function GeneratePlate()
    -- Menghasilkan angka acak antara 0 dan 9999
    local randomNumber = math.random(0, 9999) 
    
    -- Memformat angka agar selalu 4 digit dengan awalan nol jika perlu (contoh: 123 menjadi "0123")
    local middleNumbers = string.format("%04d", randomNumber)

    -- Menggabungkan awalan "AS", 4 angka, dan akhiran "RP"
    return "AS" .. middleNumbers .. "RP"
end
-- ==============================================================

RegisterNetEvent('vvnyx_carcrafting:server:openBox', function(itemName)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return end

    local boxConfig = Config.GiftBoxes[itemName]

    if not boxConfig then
        print(string.format("[vvnyx_carcrafting] Error: Tidak ada konfigurasi ditemukan untuk item '%s'", itemName))
        return
    end

    Player.Functions.RemoveItem(itemName, 1)
    TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[itemName], "remove")

    local plate = GeneratePlate()
    local vehicle = boxConfig.vehicle

    -- =========================== PERBAIKAN FINAL SINTAKS DATABASE ===========================
    -- Kita siapkan data untuk dimasukkan
    local values = {
        license = Player.PlayerData.license,
        citizenid = Player.PlayerData.citizenid,
        vehicle = vehicle,
        hash = GetHashKey(vehicle),
        mods = json.encode({}),
        plate = plate,
        garage = boxConfig.garage,
        state = 1
    }

    -- Kita gunakan fungsi :execute dengan query SQL lengkap, yang sekarang seharusnya sudah bisa dipanggil
    exports['oxmysql']:execute('INSERT INTO player_vehicles (license, citizenid, vehicle, hash, mods, plate, garage, state) VALUES (@license, @citizenid, @vehicle, @hash, @mods, @plate, @garage, @state)', values)
    -- ========================================================================================
    
    local vehicleLabel = QBCore.Shared.Vehicles[vehicle] and QBCore.Shared.Vehicles[vehicle].name or vehicle
    TriggerClientEvent('QBCore:Notify', src, string.format("Selamat! Anda mendapatkan sebuah %s. Mobil telah dikirim ke garasi %s.", vehicleLabel, boxConfig.garage), 'success', 7000)
end)