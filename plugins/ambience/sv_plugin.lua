local PLUGIN = PLUGIN

util.AddNetworkString("ixAmbienceZoneClear")
util.AddNetworkString("ixAmbienceZoneUpdate")

function PLUGIN:InitPostEntity()
    for k, v in pairs(ents.FindByClass("env_soundscape")) do
        v:Remove()
    end
end

if not ( PLUGIN.enabled ) then
    return
end

for k, v in pairs(ents.FindByClass("ix_ambiencezone")) do
    v:Remove()
end

if ( PLUGIN.config[game.GetMap()] ) then
    for k, v in pairs(PLUGIN.config[game.GetMap()]) do
        local zone = ents.Create("ix_ambiencezone")
        zone:SetBounds(v.startPosition, v.endPosition)
        zone.AmbienceZone = k
    end
end