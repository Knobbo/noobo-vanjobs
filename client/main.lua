
---------------
-- Variables --
---------------
local config       = require 'config.client'
local sharedConfig = require 'config.shared'
local serverConfig = lib.callback.await('noobo-vanjobs:server:getConfig')

---------------
-- Functions --
---------------
function makeFriendlyPeds()
    removeFriendlyPeds()

    Wait(1500)

    -----------------------
    -- Mission Start Ped --
    -----------------------

    -- Make the ped
    local missionStart = serverConfig.MissionStart
    local missionStartPed = makePed(missionStart.model, missionStart.coords, missionStart.collision, missionStart.freeze, missionStart.scenario)
    table.insert(config.friendlyPeds, missionStartPed)

    -- Make the target
    local zone_id = exports.ox_target:addBoxZone({
        coords   = missionStart.coords,
        size     = vec3(2.0, 2.0, 2.0),
        rotation = 60.0,
        debug    = false,
        options  = {
            {
                name = 'target_mission_start',
                event = 'noobo-vanjobs:client:talk',
                icon = 'fa-solid fa-user-secret',
                label = 'Talk',
                canInteract = function(entity, distance, coords, name)
                    return true
                end
            },
        }
    })

end

function removeFriendlyPeds()
    for _, v in pairs(config.friendlyPeds) do unloadModel(GetEntityModel(v)) DeletePed(v) end
end

-- This function is used to spawn the peds FACING the player.
local function calculateHeadingTowards(fromPos, toPos)
    -- Calculate the direction vector from 'fromPos' to 'toPos'
    local dx = toPos.x - fromPos.x
    local dy = toPos.y - fromPos.y
    
    -- Calculate the angle in radians and then convert to degrees
    local headingRadians = math.atan2(dy, dx)
    local headingDegrees = headingRadians * 180 / math.pi
    
    -- Adjust heading to make it relative to the north (0 degrees)
    -- FiveM's heading is 0 at north and increases clockwise, so we need to adjust by 90 degrees
    local heading = (headingDegrees - 90) % 360
    
    -- Ensure the heading is non-negative
    if heading < 0 then
        heading = heading + 360
    end

    return heading
end

-- This function is used to the generation of peds in a random place in a radius.
local function getRandomPointWithinRadius(x, y, z, radius)
    -- Helper to generate a random floating-point number between min and max
    local function randomFloat(min, max)
        return min + math.random() * (max - min)
    end

    -- Generate random X and Y within the specified radius from the point (x, y)
    -- Ensure the point is at least 5 units away from the center, but no further than the radius
    local angle = randomFloat(0, math.pi * 2)
    local minDistance = 5  -- Minimum distance from the center
    local maxDistance = radius  -- Maximum distance, defined by the radius parameter
    if minDistance > maxDistance then
        lib.print.error("Minimum distance cannot be greater than the radius")
    end
    local distance = randomFloat(minDistance, maxDistance)
    local offsetX = math.cos(angle) * distance
    local offsetY = math.sin(angle) * distance
    local randomX = x + offsetX
    local randomY = y + offsetY

    -- Try to get the ground Z coordinate at the random X and Y position
    local foundGround, groundZ = GetGroundZFor_3dCoord(randomX, randomY, z + 50.0, false)

    -- Return the appropriate vector based on whether a valid ground Z was found
    if foundGround then
        return vector3(randomX, randomY, groundZ)
    else
        return vector3(randomX, randomY, z)  -- fallback to the input z if ground Z isn't found
    end
end

function loadModel(model) 
    if not HasModelLoaded(model) then
        while not HasModelLoaded(model) do
            if config.modelTimeout > 0 then 
                config.modelTimeout = config.modelTimeout - 1 RequestModel(model)
            else 
                config.modelTimeout = 1000 
                lib.print.error("unloading "..model.." has failed!")
                break
            end
            Wait(10)
        end
    end 
end

function unloadModel(model) 
    SetModelAsNoLongerNeeded(model) 
end

function makePed(model, coords, freeze, collision, scenario, anim)
    loadModel(model)
    local ped = CreatePed(0, model, coords.x, coords.y, coords.z-1.03, coords.w, false, false)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, freeze or true)
       if not collision then SetEntityNoCollisionEntity(ped, PlayerPedId(), false) end
       if scenario then 
          TaskStartScenarioInPlace(ped, scenario, 0, true) 
       end
       if anim then
          loadAnimDict(anim[1])
          TaskPlayAnim(ped, anim[1], anim[2], 1.0, 1.0, -1, 1, 0.2, 0, 0, 0)
       end
    return ped
 end

function onEnter(self)

    if config.states.FightStarted == false then
        config.states.FightStarted = true

        local mission = config.currentMission

        if config.currentMission == nil then
            return
        end

        -- Alert the Police
        exports['ps-dispatch']:VanJobsStolen(config.currentMission.location)

        -- Prep the area
        ClearAreaOfVehicles(mission.location.x, mission.location.y, mission.location.z, 15.0, false, false, false, false, false)

        -- Spawn the vehicle
        lib.print.debug("Spawning Van", mission.location)
        lib.requestModel(`rumpo`)
        local vehicle = CreateVehicle(`rumpo`, mission.location.x, mission.location.y, mission.location.z, mission.location.w, true, true)
        config.vehicles[#config.vehicles + 1] = vehicle
        lib.print.debug("vehicle", vehicle)
        SetVehicleUndriveable(vehicle, true)    

        -- Create a target for the vehicle
        exports.ox_target:addLocalEntity(vehicle, {
            {
                name = "getLoot", 
                label = "Retrieve Loot",
                icon = "fas fa-magnifying-glass",
                onSelect = function(data)

                    lib.print.debug("Starting Retrieve Loot")

                    -- Alert the Police
                    exports['ps-dispatch']:VanJobsFight()

                    if lib.progressBar({
                        duration = 30000,
                        label = "Unloading Crate",
                        useWhileDead = false,
                        canCancel = true,   
                        disable = {
                            car = false,
                            move = yes,
                            combat = yes,
                            mouse = false
                        },
                        anim = {
                            dict = 'oddjobs@shop_robbery@rob_till',
                            clip = 'loop',
                            flag = 1,
                        }
                    }) then
                        lib.print.debug("Retrieving Reward")
TriggerServerEvent('noobo-vanjobs:server:getReward', config.currentMission)
                        exports.ox_target:removeLocalEntity(vehicle)

                        config.states.RetrievedCrate = true

                            if config.states.RetrievedCrate and config.states.RetrievedPaper then
                                TriggerServerEvent('noobo-vanjobs:server:resetMission', config.currentMissionIndex)
                                resetEverything(120000)
                            end

                    else
                        exports.qbx_core:Notify("Cancelled!", 'error')
                    end

                end,
                canInteract = function(entity, distance, data)
                    return distance <= 2.0
                end,    
                options = {
                    distance = 2.0,
                },
            }
        })

        -- Prepare the area for spawning of peds
        ClearAreaOfPeds(mission.location.x, mission.location.y, mission.location.z, 50.0, 1)
        SetPedRelationshipGroupHash(PlayerPedId(), `PLAYER`)
        AddRelationshipGroup('MissionNPCs')

        -- Let's pick a special ped from our list, to have our piece of paper
        local randomPedIndex = math.random(1, #mission.goons)

        -- Spawn the goons, and the truck, make them hostile to the player
        for k,v in pairs(mission.goons) do

            lib.print.debug("Starting Goon Spawn for ", mission.goons[k].model)

            -- Find our random locations
            local coords = getRandomPointWithinRadius(mission.location.x, mission.location.y, mission.location.z, 15.0)
            local heading = calculateHeadingTowards(coords, GetEntityCoords(PlayerPedId()))

            -- Create our ped
            lib.requestModel(GetHashKey(v.model), 2000)

            local ped = CreatePed(24, GetHashKey(v.model), coords.x, coords.y, coords.z, heading, true, false)
            lib.print.debug("Spawning model to attack ped", v.model, cache.ped)
            SetEntityAsMissionEntity(ped, true, true)
            SetPedRelationshipGroupHash(ped, `HATES_PLAYER`)
            SetPedCanRagdoll(ped, false)
            SetPedAccuracy(ped, v.accuracy)
            SetEntityMaxHealth(ped, v.health)
            SetEntityHealth(ped, v.health)
            SetPedCombatAttributes(ped, 46, true)
            SetPedDropsWeaponsWhenDead(ped, false)
            SetPedFleeAttributes(ped, 0, false)
            GiveWeaponToPed(ped, v.weapon, 999, false, false)
            SetCanAttackFriendly(ped, false, true)
            SetPedSuffersCriticalHits(ped, false)
            TaskCombatPed(ped, cache.ped, 0, 16)
            SetPedCombatMovement(ped, 3)
            SetPedCombatAbility(ped, 2)
            SetPedAsCop(ped, true)

            config.combatPeds[#config.combatPeds + 1] = ped

            -- Let's put a target on one of them
            if k == randomPedIndex then
                lib.print.debug("Picking a target", ped)

                lib.showTextUI('Search the bodies!', {
                    position = "top-center",
                    icon = 'hand',
                    style = {
                        borderRadius = 0,
                        backgroundColor = '#48BB78',
                        color = 'white'
                    }
                })
 
                lib.print.debug("Making a target", ped)
                exports.ox_target:addEntity(NetworkGetNetworkIdFromEntity(ped), {
                    {
                        name = "getPaper", 
                        label = "Retrieve paper",
                        icon = "fas fa-magnifying-glass",
                        onSelect = function(data)

                            -- Retrieve the item
TriggerServerEvent('noobo-vanjobs:server:getPaper', mission)

                            -- Clean up the targeting and iterface stuff
                            exports.ox_target:removeEntity(NetworkGetNetworkIdFromEntity(ped))
                            lib.hideTextUI()

                            -- Remove the blip
                            RemoveBlip(config.missionBlip)

                            -- Set our state
                            config.states.RetrievedPaper = true

                            -- Set the mission to not in use on the server
                            if config.states.RetrievedCrate and config.states.RetrievedPaper then
                                TriggerServerEvent('noobo-vanjobs:server:resetMission', config.currentMissionIndex)
                                resetEverything(120000)
                            end

                        end,
                        canInteract = function(entity, distance, data)
                            return IsPedDeadOrDying(ped)
                        end,    
                        options = {
                            distance = 2.0,
                        },
                    }
                })
            end
        end

    end

end
 
function onExit(self)
    print('exited zone', self.id)
end
 
function inside(self)

end

function deletePeds(delay)

    if delay then
        Wait(delay)
    end

    for i = 1, #config.combatPeds do
        if DoesEntityExist(config.combatPeds[i]) then
            DeleteEntity(config.combatPeds[i])
        end
    end
end

function deleteVehicles(delay)

    if delay then
        Wait(delay)
    end

    for i = 1, #config.vehicles do
        DeleteVehicle(config.vehicles[i])
    end
end

function resetEverything(delay)

    -- Reset our states
    config.states.InProgress = false
    config.states.RetrievedPaper = false
    config.states.RetrievedCrate = false
    config.states.FightStarted = false
    config.currentMission = nil
    config.currentMissionIndex = nil

    -- Delete our zone
    if config.zone then
        config.zone:remove()
    end

    -- Delete objects
    deletePeds(delay)
    deleteVehicles(delay)

end

function tovector3(vec4)
    return {x = vec4.x, y = vec4.y, z = vec4.z}
end

function createBlip(l)
    lib.print.debug(l.x, l.y, l.z)
    SetNewWaypoint(l.x, l.y)
	local blip = AddBlipForCoord(l.x, l.y, l.z)
	SetBlipSprite(blip, 303)
	SetBlipColour(blip, 1)
	AddTextEntry('MYBLIP', "Stolen Van")
	BeginTextCommandSetBlipName('MYBLIP')
	AddTextComponentSubstringPlayerName("Stolen Van")
	EndTextCommandSetBlipName(blip)
	SetBlipScale(blip, 2.0) -- set scale
	SetBlipAsShortRange(blip, true)
	SetBlipRoute(blip, true)
	SetBlipRouteColour(blip, 5)
	return blip
end

-------------
-- Threads --
-------------


------------
-- Events --
------------
RegisterNetEvent('noobo-vanjobs:client:dumpstates', function()
    lib.print.debug("states", config.states)
end)

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    makeFriendlyPeds()
end)

AddEventHandler('onResourceStart', function(resource) 
    lib.print.debug("Starting", resource)
    if GetCurrentResourceName() ~= resource then 
        return 
    end

    makeFriendlyPeds()

end)

AddEventHandler('onResourceStop', function(resource)
    lib.print.debug("Stopping", resource)
    if (GetCurrentResourceName() ~= resource) then
      return
    end

    resetEverything()
    removeFriendlyPeds()
    lib.hideTextUI()
end)


RegisterNetEvent('noobo-vanjobs:client:testblip', function()
    exports['ps-dispatch']:VanJobsFight()
end)

RegisterNetEvent('noobo-vanjobs:client:createExplosion', function()
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)

    -- AddExplosion(x, y, z, explosionType, damageScale, isAudible, isInvisible, cameraShake)
    AddExplosion(coords.x, coords.y, coords.z, 2, 1.0, true, false, 0.1)
end)

RegisterNetEvent('noobo-vanjobs:client:talk', function(data)

    -- Check for police
local numberCops = lib.callback.await('noobo-vanjobs:server:getCops')

    if numberCops >= sharedConfig.requiredPoliceOnline then

        local level = nil

        lib.registerContext({
            id = 'vanjobs_level_chooser',
            title = 'Choose a difficulty',
            options = {
                {
                    title = 'Easy',
                    description = "You're soft, weak; so go the easy route.",
                    icon = 'ghost',
                    onSelect = function()

                        TriggerServerEvent("InteractSound_SV:PlayWithinDistance", 2.5, "van_jobs_start_easy", .75)
                        Wait(15000)

                        TriggerServerEvent("noobo-vanjobs:server:givecrack", "easy")
                        config.states.InProgress = true
                    end,
                },
                {
                    title = 'Medium',
                    description = "You might be able to handle this.",
                    icon = 'check',
                    onSelect = function()

                        TriggerServerEvent("InteractSound_SV:PlayWithinDistance", 2.5, "van_jobs_start_medium", .75)
                        Wait(8000)

                        TriggerServerEvent("noobo-vanjobs:server:givecrack", "medium")
                        config.states.InProgress = true
                    end,
                },
                {
                    title = 'Hard',
                    description = "It's hilarious you think you can do this.",
                    icon = 'skull',
                    onSelect = function()

                        TriggerServerEvent("InteractSound_SV:PlayWithinDistance", 2.5, "van_jobs_start_hard", .75)
                        Wait(8000)

                        TriggerServerEvent("noobo-vanjobs:server:givecrack", "hard")
                        config.states.InProgress = true
                    end,
                },
                {
                    title = 'Insane',
                    description = "Nice try.",
                    icon = 'skull-crossbones',
                    onSelect = function()

                        TriggerServerEvent("InteractSound_SV:PlayWithinDistance", 2.5, "van_jobs_start_insane", .75)
                        Wait(10000)

                        TriggerServerEvent("noobo-vanjobs:server:givecrack", "insane")
                        config.states.InProgress = true
                    end,
                },
            }
        })

        lib.showContext('vanjobs_level_chooser')
    else

        TriggerServerEvent("InteractSound_SV:PlayWithinDistance", 2.5, "need_cops", .75)

        local moreCopsNeeded = sharedConfig.requiredPoliceOnline - numberCops

        lib.notify({
            title = 'Not enough cops!',
            description = 'Need '..moreCopsNeeded..' more LEO on duty.',
            type = 'error',
            position = 'top',
            duration = 10000,
        })
    end

end)

RegisterNetEvent('noobo-vanjobs:client:startjob')
AddEventHandler('noobo-vanjobs:client:startjob', function(data)

    local slot = data.slot
    local level = "easy"
    local itemEpoch = nil

-- Remove the item
    TriggerServerEvent('noobo-vanjobs:server:removeBySlot', "crackjoint", slot)

    -- This is where we scrape data from the item's metadata.
    local item = exports.ox_inventory:Search('slots', 'crackjoint')
    for _, v in pairs(item) do
        if (v.slot == slot) then 
            local metadata = v.metadata

            if metadata.level then
                level = metadata.level
            end

            if metadata.epoch then
                itemEpoch = metadata.epoch
            end

        end
    end

    -- If the item does not have an epoch, return and delete the item.
    if itemEpoch == nil then
        lib.notify({
            title = 'Waited too long!',
            description = 'This is just a regular crack joint.\nNow you\'re just a poor shitty crack head.',
            type = 'error',
            position = 'top',
            duration = 10000,
        })
        TriggerServerEvent('sudo-vanjobs:server:removeBySlot', "crackjoint", slot)
        return
    end

    -- This is where we see if it's an old crack joint.
local currentEpoch = lib.callback.await('noobo-vanjobs:server:getEpoch')

    if (currentEpoch-itemEpoch) > 60 then
        lib.notify({
            title = 'Waited too long!',
            description = 'You waited too long to smoke this crack joint, no one cares.\nNow you\'re just a poor shitty crack head.',
            type = 'error',
            position = 'top',
            duration = 10000,
        })

        TriggerServerEvent('sudo-vanjobs:server:removeBySlot', "crackjoint", slot)
        return
    end

    lib.progressBar({
        duration = 5000,
        label = 'Smoking Funny Smelling Joint',
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            movement = true,
            combat = true,
        },
        anim = {
            dict = 'amb@world_human_aa_smoke@male@idle_a',
            clip = 'idle_c'
        },
        prop = {
            model = `bzzz_cigarpack_cig003`,
            pos = vec3(0.03, 0.00, 0.00),
            rot = vec3(0.0, 0.0, 0.0),
            bone = 28422
        },
    })

    if config.states.InProgress == false then
        lib.notify({
            title = 'Not In Progress',
            description = 'Reporting suspective explotation to Sudo',
            type = 'error',
            position = 'top',
            duration = 10000,
        })

        -- return
    end

    TriggerServerEvent("InteractSound_SV:PlayWithinDistance", 2.5, "van_job_start_you_are_good", .75)

    lib.print.debug("level", level)

    -- Find an unused mission, then pull it.
local mission, missionIndex  = lib.callback.await('noobo-vanjobs:server:pullmission', 60000, level)
    lib.print.debug("mission", mission)

    if mission then

        lib.print.debug("mission.location", mission.location)
        config.missionBlip = createBlip(mission.location)
        
        local box = lib.zones.box({
            coords = mission.location,
            size = vector3(mission.distToSpawn, mission.distToSpawn, mission.distToSpawn),
            rotation = 45,
            debug = false,
            inside = inside,
            onEnter = onEnter,
            onExit = onExit
        })
        config.zone = box

        config.currentMission = mission
        config.currentMissionIndex = missionIndex
    else
        lib.notify({
            title = 'Could not pull mission',
            description = 'Report this to the developers',
            type = 'error',
            position = 'top',
            duration = 10000,
        })
    end
    
end)

RegisterNetEvent('noobo-vanjobs:client:copy')
AddEventHandler('noobo-vanjobs:client:copy', function(str)
    exports["sudo-lib"]:copytext(str)
end)

-------------
-- Threads --
-------------