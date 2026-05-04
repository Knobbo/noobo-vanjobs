return {
    
    -- Do not touch any of the below, this is purely used for state + script management. All configs are under config/[shared|server].lua
    vehicles = {},
    missionBlip = nil,
    combatPeds = {},
    modelTimeout = 1000,
    PlayerData = {},
    friendlyPeds = {},
    states = {
        ["StartingPed"] = {},
        ["InProgress"] = false,
        ["RetrievedPaper"] = false,
        ["RetrievedCrate"] = false,
        ["FightStarted"] = false,
    },
    zone = nil,
    currentMission = nil,
    currentMissionIndex = nil,
}