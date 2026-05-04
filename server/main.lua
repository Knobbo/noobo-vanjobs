local serverConfig = require 'config.server'
local sharedConfig = require 'config.shared'

---------------
-- Variables --
---------------


---------------
-- Callbacks --
---------------
lib.callback.register('noobo-vanjobs:server:getCops', function(source)
    return exports.qbx_core:GetDutyCountType('leo')
end)

lib.callback.register('noobo-vanjobs:server:getEpoch', function(source)
    return os.time()
end)

lib.callback.register('noobo-vanjobs:server:getConfig', function(source)
    return serverConfig
end)

lib.callback.register('noobo-vanjobs:server:pullmission', function(source, level)
    -- Generate new password
    mission.rewards.password = math.random(1111, 9999)
    mission.rewards.redeemed = false
    local allMissions = serverConfig.Missions
    local filteredMissions = {}
    local src = source

    for i = 1, #allMissions do
        if allMissions[i].level == level then
            table.insert(filteredMissions, allMissions[i])
        end
    end
    
    local startTime = os.time()
    local citizenID = exports.qbx_core:GetPlayer(src).PlayerData.citizenid
    
    repeat
        -- Sanity check to make sure this isn't an infinite loop.
        if os.difftime(os.time(), startTime) > 5 then
            lib.print.error("Could not find a mission not in use within the time limit")
            return nil
        end
        
        if #filteredMissions == 0 then
            lib.print.error("No missions available at the specified level: " .. level)
            return nil
        end
        
        local randomIndex = math.random(1, #filteredMissions)
        local mission = filteredMissions[randomIndex]

        if not mission.inUse then
            -- Mark the mission as in use and assign it to the current player
            serverConfig.Missions[randomIndex].inUse = true
            serverConfig.Missions[randomIndex].ownedBy = citizenID
            lib.print.debug("Returning randomIndex", randomIndex)
            return mission, randomIndex
        end
        lib.print.debug("TICK")
        Wait(50)
    until false

    lib.print.error("Could not find a mission not in use")
end)


------------
-- Events --
------------
RegisterNetEvent('noobo-vanjobs:server:removeBySlot', function(item, slot)
    local src = source
    local removed = exports.ox_inventory:RemoveItem(src, item, 1, nil, slot)
end)

RegisterNetEvent('noobo-vanjobs:server:createExplosion', function(item, slot)
    local src = source

    local removed = exports.ox_inventory:RemoveItem(src, item, 1, nil, slot)

    TriggerClientEvent('noobo-vanjobs:client:createExplosion', src)
end)

RegisterNetEvent('noobo-vanjobs:server:openCrate', function(data, slot)
    local src = source
    local inv = exports.ox_inventory:GetInventory(src) -- Fetch the player's inventory
    local items = exports.ox_inventory:Items() -- Get details of all items including weights

    local totalWeight = 0

    -- Calculate total weight of items in the data
    for i = 1, #data do
        local itemData = data[i]
        lib.print.debug("itemData", itemData)
        local itemInfo = items[itemData.item] -- Find the item info based on item identifier
        lib.print.debug("itemInfo", itemInfo)
        if itemInfo and itemInfo.weight then
            totalWeight = totalWeight + (itemInfo.weight * itemData.amount)
        end
    end

    lib.print.debug("totalWeight", totalWeight)
    lib.print.debug("exports.ox_inventory:CanCarryAmount(inv, totalWeight)", exports.ox_inventory:CanCarryAmount(src, totalWeight))
    -- Check if the player can carry the total weight of items
    local canCarryWeight, freeWeight = exports.ox_inventory:CanCarryWeight(src, totalWeight)
    if canCarryWeight then
        -- If the player can carry, add items to inventory
        for i = 1, #data do
            local item = data[i].item
            local amount = data[i].amount
            local added = exports.ox_inventory:AddItem(src, item, amount)

            if added then
                local removed = exports.ox_inventory:RemoveItem(src, 'password_crate', 1, nil, slot)
            end
        end
    else
        -- Notify the player that they cannot carry the items due to weight restrictions
        local free = freeWeight / 1000
        local total = totalWeight / 1000

        TriggerClientEvent('ox_lib:notify', src, { 
            type = 'error', 
            description = '## Cannot carry all this weight!\n\n### Need: '..total..'kg \n ### Have: '..free..'kg',
            position = "top",
            duration = 10000,
        })
    end
end)


RegisterNetEvent('noobo-vanjobs:server:getReward', function(mission)
    local src = source

    -- Figure out our reward
    local rewards = mission.rewards
    local password = rewards.password

    -- Reward Calculation
    local items = {}
    local rareRoll = math.random(1,100)
    lib.print.debug("rareRoll", rareRoll)

    -- Rare calculation
    if rareRoll < rewards.rareChance then
        local itemData = rewards.rare.items[math.random(1, #rewards.rare.items)]
        local item = itemData.item
        local amount = math.random(itemData.min, itemData.max)

        items[#items + 1] = {item = item, amount = amount}
    end

    -- Normal item calculation
    local itemData = rewards.common.items[math.random(1, #rewards.common.items)]
    local item = itemData.item
    local amount = math.random(itemData.min, itemData.max)
    items[#items + 1] = {item = item, amount = amount}

    local metadata = {password = password, items = items}

    exports.ox_inventory:AddItem(src, 'password_crate', 1, metadata)

    local Player = exports.qbx_core:GetPlayer(src)
    TriggerEvent("qb-log:server:CreateLog", "vanjobs", "Van Job Complete", "blue", "\n**"..Player.PlayerData.name.."** has completed and received a crate on level "..mission.level)

end)

RegisterNetEvent('noobo-vanjobs:server:givecrack', function(level)
    local src = source
    local epoch = os.time()
    local metadata = {level = level, epoch = epoch}

    exports.ox_inventory:AddItem(src, 'crackjoint', 1, metadata)
end)

RegisterNetEvent('sudo-vanjobs:server:dv', function(veh)
    DeleteEntity(veh)
end)

RegisterNetEvent('noobo-vanjobs:server:getPaper', function(mission)
    local src = source
    local password = mission.rewards.password
    local randomIndex = math.random(1, #serverConfig.RandomPasswordPhrases)
    local randomText = serverConfig.RandomPasswordPhrases[randomIndex]
    randomText = randomText.." "..password

    exports.ox_inventory:AddItem(src, 'cwnote', 1, { title = "Memorize this, then burn", text = randomText})

end)

RegisterNetEvent('noobo-vanjobs:server:resetMission', function(i)
    lib.print.debug("running noobo-vanjobs:server:resetMission")
    serverConfig.Missions[i].inUse = false
    serverConfig.Missions[i].ownedBy = nil
end)

---------------
-- Callbacks --
---------------

--------------
-- Commands --
--------------
lib.addCommand('noobojobmission', {
    help = 'Simulate pulling a random mission',
    restricted = 'group.god',
    params = {
        {
            name = 'level',
            type = 'string',
            help = "difficulty"
        },
    },
 }, function(source, args, raw)
    TriggerClientEvent('noobo-vanjobs:client:startjobTest', source, args.level)
 end)

lib.addCommand('noobojobstates', {
    help = 'Dump out the van job states',
    restricted = 'group.god',
 }, function(source, args, raw)
    TriggerClientEvent('noobo-vanjobs:client:dumpstates', source)

    print("Mission States")

    for i = 1, #serverConfig.Missions do
        print(i, serverConfig.Missions[i].inUse)
        print(i, serverConfig.Missions[i].ownedBy)
    end
    
 end)

lib.addCommand('noobojobblip', {
    help = 'don be a daft slag',
    restricted = 'group.god'
 }, function(source, args, raw)
 
    TriggerClientEvent('noobo-vanjobs:client:testblip', source)
 end)

lib.addCommand('noobojobcopy', {
    help = 'Copy a van job location to clipboard',
    params = {
        {
            name = 'difficulty',
            type = 'string',
            help = "difficulty",
            optional = true,
        },
        {
            name = 'index',
            type = 'number',
            help = "index for the config",
            optional = true,
        },
    },
 }, function(source, args, raw)

    local x, y, z = table.unpack(GetEntityCoords(GetPlayerPed(source), false))
    local heading = GetEntityHeading(GetPlayerPed(source))
    local startIncr = args.index or 1
    local difficulty = args.difficulty or "easy"
    local var = nil

    if difficulty == "easy" then
        var = [[
            [%d] = {
                location = vector4(%f, %f, %f, %f), -- /tp %f, %f, %f
                inUse    = false,
                ownedBy  = nil,
                level    = "%s",
                distToSpawn = 400.0,
                spawnRadius = 10.0,
                goons    = {
                    [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 400, accuracy = 100 },
                    [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 400, accuracy = 100 },
                    [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 400, accuracy = 100 },
                },
                rewards = {
                    redeemed = false,   
                    rareChance = 10,
                    password = math.random(1111,9999),
                    common = { 
                        items = { 
                            [1] = {item = "black_money", min = 5000, max = 10000},
                        }
                    },
                    rare = {
                        items = {
                            [1] = {item = "goldbar", min = 1, max = 1},
                            [2] = {item = "weapon_appistol", min = 1, max = 1},
                        },
                    },
                }
            },
        ]]
    end

    if difficulty == "medium" then
        var = [[
            [%d] = {
                location = vector4(%f, %f, %f, %f), -- /tp %f, %f, %f
                inUse    = false,
                ownedBy  = nil,
                level    = "%s",
                distToSpawn = 400.0,
                spawnRadius = 10.0,
                goons    = {
                    [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                    [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                    [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                    [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                    [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                },
                rewards = {
                    redeemed = false,   
                    rareChance = 10,
                    password = math.random(1111,9999),
                    common = { 
                        items = { 
                            [1] = {item = "black_money", min = 10000, max = 15000},
                        }
                    },
                    rare = {
                        items = {
                            [1] = {item = "goldbar", min = 1, max = 2},
                            [2] = {item = "weapon_appistol", min = 1, max = 1},
                        },
                    },
                }
            },
        ]]
    end

    if difficulty == "hard" then
        var = [[
            [%d] = {
                location = vector4(%f, %f, %f, %f), -- /tp %f, %f, %f
                inUse    = false,
                ownedBy  = nil,
                level    = "%s",
                distToSpawn = 400.0,
                spawnRadius = 10.0,
                goons    = {
                    [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                    [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                    [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                    [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_DBSHOTGUN", health = 400, accuracy = 100 },
                    [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_DBSHOTGUN", health = 400, accuracy = 100 },
                    [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_HEAVYSHOTGUN", health = 400, accuracy = 100 },
                    [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                },
                rewards = {
                    redeemed = false,   
                    rareChance = 10,
                    password = math.random(1111,9999),
                    common = { 
                        items = { 
                            [1] = {item = "black_money", min = 10000, max = 20000},
                        }
                    },
                    rare = {
                        items = {
                            [1] = {item = "goldbar", min = 5, max = 10},
                            [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                        },
                    },
                }
            },
        ]]
    end

    local str = string.format(var, startIncr, x, y, z, heading, x, y, z, difficulty)

TriggerClientEvent('noobo-vanjobs:client:copy', source, str)


end)
---------------
-- Functions --
---------------
