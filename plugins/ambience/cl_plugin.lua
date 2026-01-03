local PLUGIN = PLUGIN

net.Receive("ixAmbienceZoneClear", function()
    LocalPlayer().ixAmbienceZone = nil
    
    hook.Run("PlayerAmbienceZoneChanged", LocalPlayer(), nil)
end)

net.Receive("ixAmbienceZoneUpdate", function()
    local zone = net.ReadUInt(8)
    
    LocalPlayer().ixAmbienceZone = zone
    
    hook.Run("PlayerAmbienceZoneChanged", LocalPlayer(), zone)
end)

PLUGIN.cache = {}
function PLUGIN:Think()
    if not ( self.enabled ) then
        return
    end

    local config = self.config[game.GetMap()]
    if not ( config ) then
        return
    end

    local ply = LocalPlayer()
    if not ( IsValid(ply) and ply:GetAmbienceZone() ) then
        return
    end

    local character = ply:GetCharacter()
    if not ( ply:Alive() or character ) then
        return
    end

    if ( ply:GetAmbienceZone() == 0 ) then
        for k, v in pairs(config) do
            if ( self.cache[k] ) then
                self.cache[k]:Stop()
                self.cache[k] = nil

                return
            end
        end
    end

    local ambienceConfig = self.config[game.GetMap()][ply:GetAmbienceZone()]
    if not ( ambienceConfig ) then
        return
    end

    if ( not self.cache[ply:GetAmbienceZone()] or self.cache[ply:GetAmbienceZone()] and not self.cache[ply:GetAmbienceZone()]:IsPlaying() ) then
        self.cache[ply:GetAmbienceZone()] = CreateSound(ply, ambienceConfig.sound)
        self.cache[ply:GetAmbienceZone()]:Play()
        self.cache[ply:GetAmbienceZone()]:ChangeVolume(ambienceConfig.volume, 0)
    end

    if ( self.cache[ply:GetAmbienceZone()] ) then
        if ( self.cache[ply:GetAmbienceZone()] and not self.cache[ply:GetAmbienceZone()]:IsPlaying() ) then
            self.cache[ply:GetAmbienceZone()]:Play()
        end

        if not ( ( self.cooldown or 0 ) > CurTime() ) then
            local randomSound = table.Random(ambienceConfig.randomSounds)
            ply:EmitSound(randomSound, 50, math.random(95, 105), 0.5)

            self.cooldown = CurTime() + ambienceConfig.randomSoundTimer
        end
    end

    for k, v in pairs(config) do
        if ( self.cache[k] and k != ply:GetAmbienceZone() ) then
            self.cache[k]:ChangeVolume(0, 2)
        elseif ( self.cache[k] and k == ply:GetAmbienceZone() ) then
            self.cache[k]:ChangeVolume(v.volume, 2)
        end
    end
end