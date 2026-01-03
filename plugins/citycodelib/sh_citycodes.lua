local PLUGIN = PLUGIN

ix.cityCode = ix.cityCode or {}
ix.cityCode.codes = ix.cityCode.codes or {}

--[[---------------------------------------------------------------------------
    City Code List
---------------------------------------------------------------------------]]--

ix.cityCode.codes = {
    ["aj"] = {
        color = Color(250, 200, 0),
        name = "Autonomous Judgement",
        description = [[Unfinished Description.]],
        onCheckAccess = function(ply)
            return ( ply:IsCombineSupervisor() or ply:IsAdmin() )
        end,
        onStart = function()
            ix.event.PlaySoundGlobal({
                sound = "npc/overwatch/cityvoice/f_protectionresponse_4_spkr.wav",
            })
        end,
        onStart = function()
            ix.event.PlaySoundGlobal({
                sound = "plats/tram_hit1.wav",
                volume = 0.5,
            })
            ix.event.PlaySoundGlobal({
                sound = "doors/door_metal_large_chamber_close1.wav",
                volume = 0.75,
                delay = 0.5,
            })
            ix.event.PlaySoundGlobal({
                sound = "ambient/levels/citadel/citadel_drone_loop1.wav",
                volume = 0.3,
                delay = 0.75,
            })
            ix.event.PlaySoundGlobal({
                sound = "plats/platform_citadel_ring.wav",
                volume = 1,
                delay = 1,
            })
            ix.event.PlaySoundGlobal({
                sound = "plats/platform_citadel_ring.wav",
                volume = 1,
                pitch = 90,
                delay = 2,
            })
            ix.event.EmitShake(1, 5, 5)

            ix.event.PlaySoundGlobal({
                sound = "npc/overwatch/cityvoice/f_protectionresponse_4_spkr.wav",
                volume = 1,
            })
            ix.dispatch.announce("Attention, all ground-protection teams, Autonomous Judgement is now in effect. Sentencing is now discretionary. Code, AMPUTATE, ZERO, CONFIRM.")

            timer.Create("aj_ambience1", 60, 0, function()
                ix.event.PlaySoundGlobal({
                    sound = "ambient/alarms/citadel_alert_loop2.wav",
                    pitch = 70,
                    volume = 0.8,
                })
                ix.event.EmitShake(2, 2, 4, 0.5)
                ix.event.EmitShake(1, 1, 5, 4.5)
            end)

            timer.Create("aj_ambience2", 3, 0, function()
                ix.event.PlaySoundGlobal({
                    sound = "ambient/levels/streetwar/city_battle"..math.random(1, 19)..".wav",
                    volume = math.random(0.10, 0.30),
                    delay = math.random(0, 2.0),
                })
            end)
        end,
        onEnd = function()
            ix.event.StopSoundGlobal("ambient/levels/citadel/citadel_drone_loop1.wav")

            timer.Remove("aj_ambience1")
            timer.Remove("aj_ambience2")
        end,
    },
    ["jw"] = {
        color = Color(150, 0, 0),
        name = "Judgement Waiver",
        description = [[Unfinished Description.]],
        onCheckAccess = function(ply)
            return ( ply:IsCombineCommand() or ply:IsAdmin() )
        end,
        onStart = function()
            for _, v in pairs(ents.FindByName("citadel")) do
                v:Fire("SetAnimation", "open")
            end

            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 90,
            })
            ix.event.EmitShake(5, 5, 0.5)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 80,
                delay = 0.5,
            })
            ix.event.EmitShake(5, 5, 0.5, 0.5)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 70,
                delay = 1,
            })
            ix.event.EmitShake(5, 5, 0.5, 1)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 60,
                delay = 1.5,
            })
            ix.event.EmitShake(5, 5, 0.5, 1.5)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 50,
                delay = 2,
            })
            ix.event.EmitShake(5, 5, 0.5, 2)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 40,
                delay = 2.5,
            })
            ix.event.EmitShake(5, 5, 0.5, 2.5)
            ix.event.PlaySoundGlobal({
                sound = "ambient/weather/thunder1.wav",
                volume = 1,
                delay = 3,
            })
            ix.event.PlaySoundGlobal({
                sound = "ambient/weather/thunder1.wav",
                volume = 1,
                delay = 3,
            })
            ix.event.PlaySoundGlobal({
                sound = "ambient/levels/citadel/citadel_drone_loop2.wav",
                volume = 0.3,
                delay = 3.5,
            })
            ix.event.EmitShake(7, 5, 5, 3)
            ix.dispatch.announce("Attention, all ground-protection teams, Judgement Waiver now in effect. Capital prosecution is discretionary.", 4)
            ix.event.PlaySoundGlobal({
                sound = "npc/overwatch/cityvoice/f_protectionresponse_5_spkr.wav",
                delay = 4,
            })
            ix.event.PlaySoundGlobal({
                sound = "ambient/levels/citadel/portal_beam_shoot"..math.random(1,6)..".wav",
                delay = 30,
            })
            ix.event.PlaySoundGlobal({
                sound = "ambient/levels/citadel/citadel_5sirens2.wav",
                pitch = 80,
                delay = 32,
            })
            ix.event.PlaySoundGlobal({
                sound = "ambient/levels/citadel/citadel_5sirens.wav",
                pitch = 80,
                delay = 40,
            })

            ix.event.PlaySoundGlobal({
                sound = "ambient/alarms/citadel_alert_loop2.wav",
                volume = 0.8,
                delay = 5,
            })
            ix.event.EmitShake(3, 3, 4, 0.5)
            ix.event.EmitShake(2, 2, 5, 4.5)

            timer.Create("jw_ambience1", 50, 0, function()
                ix.event.PlaySoundGlobal({
                    sound = "ambient/alarms/citadel_alert_loop2.wav",
                    volume = 0.8,
                })
                ix.event.EmitShake(3, 3, 4, 0.5)
                ix.event.EmitShake(2, 2, 5, 4.5)
            end)

            timer.Create("jw_ambience2", 30, 0, function()
                ix.event.PlaySoundGlobal({
                    sound = "ambient/levels/citadel/citadel_5sirens2.wav",
                    pitch = 80,
                })
                ix.event.EmitShake(1, 1, 5)
                ix.event.PlaySoundGlobal({
                    sound = "ambient/levels/citadel/citadel_5sirens.wav",
                    pitch = 80,
                    delay = 8,
                })
                ix.event.EmitShake(1, 1, 5, 8)
            end)

            timer.Create("jw_ambience3", 5, 0, function()
                ix.event.PlaySoundGlobal({
                    sound = "ambient/levels/streetwar/city_battle"..math.random(1, 19)..".wav",
                    volume = math.random(0.10, 0.30),
                    delay = math.random(0, 2.0),
                })
            end)

            timer.Create("jw_ambience4", 300, 0, function()
                ix.dispatch.announce("Judgement Waiver is still on-going. Capital prosecution is discretionary.")
                ix.event.PlaySoundGlobal({
                    sound = "ambient/levels/citadel/portal_beam_shoot"..math.random(1,6)..".wav",
                })
            end)
        end,
        onEnd = function()
            for _, v in pairs(ents.FindByName("citadel")) do
                v:Fire("SetAnimation", "idle")
            end

            ix.event.PlaySoundGlobal({
                sound = "ambient/levels/citadel/portal_beam_shoot"..math.random(1,6)..".wav",
            })

            ix.event.PlaySoundGlobal({
                sound = "ambient/levels/citadel/citadel_5sirens2.wav",
                pitch = 80,
            })

            ix.event.StopSoundGlobal("ambient/levels/citadel/citadel_drone_loop2.wav")

            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 40,
            })
            ix.event.EmitShake(5, 5, 0.5)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 50,
                delay = 0.5,
            })
            ix.event.EmitShake(5, 5, 0.5, 0.5)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 60,
                delay = 1,
            })
            ix.event.EmitShake(5, 5, 0.5, 1)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 70,
                delay = 1.5,
            })
            ix.event.EmitShake(5, 5, 0.5, 1.5)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 80,
                delay = 2,
            })
            ix.event.EmitShake(5, 5, 0.5, 2)
            ix.event.PlaySoundGlobal({
                sound = "plats/crane/vertical_stop.wav",
                volume = 0.4,
                pitch = 90,
                delay = 2.5,
            })
            ix.event.EmitShake(5, 5, 0.5, 2.5)

            timer.Remove("jw_ambience1")
            timer.Remove("jw_ambience2")
            timer.Remove("jw_ambience3")
            timer.Remove("jw_ambience4")
        end,
    },
    ["turmoil"] = {
        color = Color(250, 100, 0),
        name = "City Turmoil",
        description = [[Unfinished Description.]],
        onCheckAccess = function(ply)
            return ( ply:IsCombineCommand() or ply:IsAdmin() )
        end,
        onStart = function()
            ix.event.PlaySoundGlobal({
                sound = "npc/overwatch/cityvoice/f_protectionresponse_1_spkr.wav",
            })

            ix.dispatch.announce("Attention Protection Team: status evasion in progress in this community. Respond, isolate, inquire.")

            ix.event.PlaySoundGlobal({
                sound = "doors/door_metal_large_chamber_close1.wav",
                volume = 0.5,
            })
            ix.event.PlaySoundGlobal({
                sound = "doors/door_metal_large_chamber_close1.wav",
                volume = 0.4,
                delay = 0.5,
            })
            ix.event.PlaySoundGlobal({
                sound = "doors/door_metal_large_chamber_close1.wav",
                volume = 0.3,
                delay = 1,
            })
            ix.event.PlaySoundGlobal({
                sound = "doors/door_metal_large_chamber_close1.wav",
                volume = 0.2,
                delay = 1.5,
            })
            ix.event.PlaySoundGlobal({
                sound = "doors/door_metal_large_chamber_close1.wav",
                volume = 0.1,
                delay = 2,
            })

            ix.event.PlaySoundGlobal({
                sound = "ambient/alarms/city_siren_loop2.wav",
                volume = 0.1,
                delay = 2,
            })

            timer.Create("turmoil_ambience1", 5, 0, function()
                ix.event.PlaySoundGlobal({
                    sound = "ambient/levels/streetwar/city_battle"..math.random(1, 19)..".wav",
                    volume = math.random(0.10, 0.30),
                    delay = math.random(0, 2.0),
                })
            end)

            timer.Create("turmoil_ambience2", 20, 0, function()
                ix.event.PlaySoundGlobal({
                    sound = table.Random({
                        "ambient/alarms/manhack_alert_pass1.wav",
                        "ambient/alarms/scanner_alert_pass1.wav",
                    }),
                    volume = math.random(0.1, 0.3),
                })
            end)
        end,
        onEnd = function()
            ix.event.StopSoundGlobal("ambient/alarms/city_siren_loop2.wav")

            timer.Remove("turmoil_ambience1")
            timer.Remove("turmoil_ambience2")
        end,
    },
    ["unrest"] = {
        color = Color(250, 200, 0),
        name = "Unrest Procedure",
        description = [[Unfinished Description.]],
        onCheckAccess = function(ply)
            return ( ply:IsCombineCommand() or ply:IsAdmin() )
        end,
        onStart = function()
            ix.event.PlaySoundGlobal({
                sound = "npc/overwatch/cityvoice/f_unrestprocedure1_spkr.wav",
            })

            ix.dispatch.announce("Attention community: unrest procedure code is now in effect. Inoculate, shield, pacify. Code: pressure, sword, sterilize.")
        end,
        onEnd = function()
        end,
    },
    ["civil"] = {
        color = Color(0, 250, 0),
        name = "Civil",
        description = [[Unfinished Description.]],
        onCheckAccess = function(ply)
            return ( ply:IsCombineCommand() or ply:IsAdmin() )
        end,
        onStart = function()
        end,
        onEnd = function()
        end,
    },
}