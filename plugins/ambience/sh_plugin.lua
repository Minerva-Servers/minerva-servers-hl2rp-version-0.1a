local PLUGIN = PLUGIN

PLUGIN.name = "Ambience System"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

PLUGIN.enabled = true

PLUGIN.config = {
    ["rp_city17_litenetwork"] = {
        {
            startPosition = Vector(6046.2314453125, 5575.3959960938, -936.68218994141),
            endPosition = Vector(10146.252929688, -325.2502746582, 1565.4266357422),
            sound = "minerva/hl2rp/miscellaneous/metropolice_crowd.wav",
            randomSoundTimer = 10,
            randomSounds = {
                "ambient/levels/citadel/strange_talk1.wav",
                "ambient/levels/citadel/strange_talk3.wav",
                "ambient/levels/citadel/strange_talk4.wav",
                "ambient/levels/citadel/strange_talk5.wav",
                "ambient/levels/citadel/strange_talk6.wav",
                "ambient/levels/citadel/strange_talk7.wav",
                "ambient/levels/citadel/strange_talk8.wav",
                "ambient/levels/citadel/strange_talk9.wav",
                "ambient/levels/citadel/strange_talk10.wav",
                "ambient/levels/citadel/strange_talk11.wav",
                "ambient/levels/citadel/portal_beam_shoot1.wav",
                "ambient/levels/citadel/portal_beam_shoot2.wav",
                "ambient/levels/citadel/portal_beam_shoot3.wav",
                "ambient/levels/citadel/portal_beam_shoot4.wav",
                "ambient/levels/citadel/portal_beam_shoot5.wav",
                "ambient/levels/citadel/portal_beam_shoot6.wav",
                "ambient/levels/streetwar/apc_distant1.wav",
                "ambient/levels/streetwar/apc_distant2.wav",
                "ambient/levels/streetwar/apc_distant3.wav",
                "minerva/hl2rp/ambience/distant_battle_dropship01.wav",
                "minerva/hl2rp/ambience/distant_battle_dropship02.wav",
                "ambient/levels/streetwar/strider_distant1.wav",
                "ambient/levels/streetwar/strider_distant2.wav",
                "ambient/levels/streetwar/strider_distant3.wav",
                "ambient/levels/streetwar/gunship_distant1.wav",
                "ambient/levels/streetwar/gunship_distant2.wav",
                "ambient/levels/streetwar/heli_distant1.wav",
            },
            volume = 0.1,
        },
        {
            startPosition = Vector(1345.3405761719, -2510.6853027344, -127.96875),
            endPosition = Vector(-33.314598083496, -2921.3146972656, 42.375308990479),
            sound = "minerva/hl2rp/ambience/amb_abstract_air_lp_08.wav",
            randomSoundTimer = 10,
            randomSounds = {
                "",
            },
            volume = 0.2,
        },
        {
            startPosition = Vector(4953.3393554688, 1625.3110351563, -335.96875),
            endPosition = Vector(4230.6889648438, 902.68896484375, -211.49398803711),
            sound = "ambient/wind/dry_air_short_tunnel.wav",
            randomSoundTimer = 10,
            randomSounds = {
                "ambient/misc/carhonk1.wav",
                "ambient/misc/carhonk2.wav",
                "ambient/misc/carhonk3.wav",
                "ambient/misc/garbage_truck1.wav",
                "ambient/misc/truck_backup1.wav",
                "ambient/misc/truck_drive1.wav",
                "ambient/misc/truck_drive2.wav",
                "ambient/misc/crane_move1.wav",
                "ambient/wind/wind_gust_2.wav",
                "ambient/wind/wind_gust_8.wav",
                "ambient/wind/wind_gust_10.wav",
                "ambient/wind/wind_snippet1.wav",
                "ambient/wind/wind_snippet2.wav",
                "ambient/wind/wind_snippet3.wav",
                "ambient/wind/wind_snippet4.wav",
                "ambient/wind/wind_snippet5.wav",
                "ambient/overhead/plane1.wav",
                "ambient/overhead/plane2.wav",
                "ambient/overhead/plane3.wav",
                "ambient/misc/car1.wav",
                "ambient/misc/car2.wav",
                "ambient/water/distant_drip1.wav",
                "ambient/water/distant_drip2.wav",
                "ambient/water/distant_drip3.wav",
                "ambient/water/distant_drip4.wav",
                "ambient/levels/canals/windchime2.wav",
                "ambient/levels/canals/windchime4.wav",
                "ambient/levels/canals/windchime5.wav",
                "ambient/levels/canals/windchine1.wav",
            },
            volume = 1,
        },
        {
            startPosition = Vector(4676.4291992188, 3165.2270507813, 64.03125),
            endPosition = Vector(5232.6083984375, 2734.890625, 207.36911010742),
            sound = "ambient/voices/appartments_crowd_loop1.wav",
            randomSoundTimer = 60,
            randomSounds = {
                "ambient/voices/cough1.wav",
                "ambient/voices/cough2.wav",
                "ambient/voices/cough3.wav",
                "ambient/voices/cough4.wav",
            },
            volume = 0.05,
        },
        {
            startPosition = Vector(3414.6496582031, 2097.3503417969, 64.03125),
            endPosition = Vector(3889.3503417969, 1806.6496582031, 510.60473632813),
            sound = "ambient/voices/appartments_crowd_loop1.wav",
            randomSoundTimer = 25,
            randomSounds = {
                "ambient/voices/cough1.wav",
                "ambient/voices/cough2.wav",
                "ambient/voices/cough3.wav",
                "ambient/voices/cough4.wav",
                "ambient/misc/wood1.wav",
                "ambient/misc/wood2.wav",
                "ambient/misc/wood3.wav",
                "ambient/misc/wood4.wav",
                "ambient/misc/wood5.wav",
                "ambient/misc/wood6.wav",
                "ambient/misc/clank1.wav",
                "ambient/misc/clank2.wav",
                "ambient/misc/clank3.wav",
                "ambient/misc/clank4.wav",
                "ambient/misc/creak1.wav",
                "ambient/misc/creak2.wav", // this one is weird...
                "ambient/misc/creak3.wav",
                "ambient/misc/creak4.wav",
                "ambient/misc/shutter1.wav",
                "ambient/misc/shutter2.wav",
                "ambient/misc/shutter3.wav",
                "ambient/misc/shutter4.wav",
                "ambient/misc/shutter5.wav",
                "ambient/misc/shutter6.wav",
                "ambient/misc/shutter7.wav",
                "ambient/misc/shutter8.wav",
                "ambient/misc/flush1.wav",
            },
            volume = 0.1,
        },
    },
}

local meta = FindMetaTable("Player")

function meta:GetAmbienceZone()
    return self.ixAmbienceZone or 0
end

function meta:SetAmbienceZone(id)
    if not ( id ) then
        self.ixAmbienceZone = nil

        net.Start("ixAmbienceZoneClear")
        net.Send(self)
        
        hook.Run("PlayerAmbienceZoneChanged", self, nil)

        return
    end

    if ( ( self.ixAmbienceZone or -1 ) == id ) then
        return
    end

    self.ixAmbienceZone = id

    net.Start("ixAmbienceZoneUpdate")
        net.WriteUInt(id, 8)
    net.Send(self)
    
    hook.Run("PlayerAmbienceZoneChanged", self, id)
end

ix.util.Include("cl_plugin.lua")
ix.util.Include("sv_plugin.lua")
