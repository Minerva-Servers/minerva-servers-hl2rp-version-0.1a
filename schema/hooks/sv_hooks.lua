-- Here is where all serverside hooks should go.

function Schema:PostPlayerSay(client, chatType, message, anonymous)
    if ( chatType == "ic" ) then
        ix.log.Add(client, "chat", chatType and chatType:utf8upper() or "??", text or message)
    end
end

function Schema:simfphysUse(ent, ply)
    if ( ent:GetModel():find("combine_apc") ) then
        if ( ply:IsCombine() ) then
            ply:Notify("You bypassed the biolock on the Combine APC.")
            
            if ( ply:GetTeamClass() != CLASS_CP_TECHNICIAN ) then
                local driver = ent:GetDriver()
                if ( IsValid(driver) and driver == ply ) then
                    driver:ExitVehicle()
                end
            end
        else
            ent:EmitSound("buttons/combine_button_locked.wav", 80)
            
            return "no"
        end
    end
end

function Schema:PlayerUse(ply, ent)
    if ( ent:GetClass():find("gmod_sent_vehicle_fphysics_*") and ent:GetClass() != "gmod_sent_vehicle_fphysics_base" ) then
        return false
    end
end

function Schema:PlayerInteractItem(ply, action, item)
    if ( action == "drop" ) then
        timer.Simple(0.1, function()
            item:GetEntity():SetCollisionGroup(COLLISION_GROUP_WORLD)
        end)
    end
end

function Schema:PostPlayerLoadout(ply)
    ply:SetViewOffset(Vector(0, 0, 66))
end

function Schema:CanPlayerSpawnContainer(ply)
    return ply:IsAdmin()
end

function Schema:PlayerUseDoor(ply, door)
    if ( door:GetClass() == "func_door" and ( ply:IsCombine() or ply:IsAdministrator() ) ) then
        if not ( door:HasSpawnFlags(256) or door:HasSpawnFlags(1024) ) then
            door:Fire("open")
            door:EmitSound("buttons/combine_button1.wav")
        end
    end
end

function Schema:PlayerHurt(ply, attacker, hpRemaining, amount)
    local newAmount = math.Clamp(amount / 10, 0.1, 1.5)
    ply:ScreenFade(SCREENFADE.IN, Color(255, 0, 0, 10), newAmount, newAmount)
end

function Schema:EntityTakeDamage(ply, dmg)
    if ( IsValid(ply) and ply:IsPlayer() and dmg:IsDamageType(DMG_CRUSH) ) then
        if not ( IsValid(ply.ixRagdoll) or ( dmg:GetAttacker() and dmg:GetAttacker():GetClass() == "gmod_sent_vehicle_fphysics_base" ) ) then
            return true
        end
    end
end

function Schema:DoPlayerDeath(ply, attacker, dmgInfo)
    if ( ply:IsCombine() ) then
        local deathPosition = ply:GetPos()
        local combineName = ply:Nick()
        local location = ply:GetArea()
        if ( location == "" or location == nil ) then
            location = "unknown location"
        end

        local sounds = {
            "npc/overwatch/radiovoice/on3.wav",
            "npc/overwatch/radiovoice/attention.wav",
            "npc/overwatch/radiovoice/lostbiosignalforunit.wav",
            "npc/overwatch/radiovoice/off4.wav",
            "hl1/fvox/_comma.wav",
            "npc/overwatch/radiovoice/on1.wav",
            "npc/overwatch/radiovoice/unitdownat.wav",
            "npc/overwatch/radiovoice/404zone.wav",
            "npc/overwatch/radiovoice/reinforcementteamscode3.wav",
            "npc/overwatch/radiovoice/investigateandreport.wav",
            "npc/overwatch/radiovoice/off2.wav",
        }

        for k, v in pairs(player.GetAll()) do
            if not ( v:IsCombine() ) then
                continue
            end

            ix.util.EmitQueuedSounds(v, sounds, 3, 0.2, 40)
        end

        timer.Simple(4, function()
            ix.chat.Send(ply, "dispatchradio", "Attention, lost biosignal for protection team unit "..combineName..".", false)
            timer.Simple(4, function()
                ix.chat.Send(ply, "dispatchradio", "Unit down at, "..location.." reinforcement teams code 3. Investigate and report.", false)
                Schema:AddWaypoint(deathPosition, "LOST BIO-SIGNAL FOR "..string.upper(combineName).." AT "..string.upper(location).."!", Color(250, 50, 50), 180, ply)
            end)
        end)
    end
end

function Schema:GetPlayerPainSound(ply)
    if ( ply:IsOW() ) then
        return "npc/combine_soldier/pain"..math.random(1, 3)..".wav"
    elseif ( ply:IsCP() ) then
        return "npc/metropolice/pain"..math.random(1, 4)..".wav"
    elseif ( ply:IsVortigaunt() ) then
        return table.Random({
            "vo/npc/vortigaunt/vortigese02.wav",
            "vo/npc/vortigaunt/vortigese03.wav",
            "vo/npc/vortigaunt/vortigese04.wav",
            "vo/npc/vortigaunt/vortigese05.wav",
            "vo/npc/vortigaunt/vortigese07.wav",
            "vo/npc/vortigaunt/vortigese08.wav",
            "vo/npc/vortigaunt/vortigese09.wav",
        })
    end
end

function Schema:GetPlayerDeathSound(ply)
    if ( ply:IsOW() ) then
        return "npc/combine_soldier/pain"..math.random(1, 3)..".wav"
    elseif ( ply:IsCP() ) then
        return "npc/metropolice/die"..math.random(1, 4)..".wav"
    elseif ( ply:IsVortigaunt() ) then
        return table.Random({
            "vo/npc/vortigaunt/vortigese02.wav",
            "vo/npc/vortigaunt/vortigese03.wav",
            "vo/npc/vortigaunt/vortigese04.wav",
            "vo/npc/vortigaunt/vortigese05.wav",
            "vo/npc/vortigaunt/vortigese07.wav",
            "vo/npc/vortigaunt/vortigese08.wav",
            "vo/npc/vortigaunt/vortigese09.wav",
        })
    end
end

function Schema:PlayerSpray()
    return true
end

function Schema:OnDamagedByExplosion()
    return true
end

function Schema:PlayerSpawnRagdoll(ply)
    return ply:IsAdmin() or ply:IsGamemaster()
end

function Schema:PlayerSpawnEffect(ply)
    return ply:IsAdmin() or ply:IsGamemaster()
end

function Schema:PlayerSpawnSENT(ply)
    return ply:IsSuperAdmin() or ply:IsGamemaster()
end

function Schema:PlayerSpawnSWEP(ply)
    return ply:IsSuperAdmin() or ply:IsGamemaster()
end

function Schema:PlayerSpawnVehicle(ply)
    return ply:IsSuperAdmin() or ply:IsGamemaster()
end

local damageScaleValues = {
    [HITGROUP_HEAD] = 1.5,
    [HITGROUP_CHEST] = 1.1,
    [HITGROUP_STOMACH] = 1,

    [HITGROUP_LEFTARM] = 0.8,
    [HITGROUP_RIGHTARM] = 0.8,

    [HITGROUP_LEFTLEG] = 0.9,
    [HITGROUP_RIGHTLEG] = 0.9,

    [HITGROUP_GEAR] = 0,
}

local function EquippedItem(ply, item)
    local char = ply:GetCharacter()
    return char:GetInventory():HasItem(item, {["equip"] = true})
end

function Schema:ScalePlayerDamage(ply, hitgroup, dmginfo)
    local char = ply:GetCharacter()
    local attacker = dmginfo:GetAttacker()

    if ( IsValid(attacker) and attacker:IsNPC() ) then
        dmginfo:ScaleDamage(2)
    end

    // Buff the Pulse-Rifle, and SPAS-12
    if ( attacker.GetActiveWeapon and attacker:GetActiveWeapon() ) then
        local attackerWep = attacker:GetActiveWeapon()
        if ( attackerWep and IsValid(attackerWep) ) then
            if ( attackerWep:GetClass() == "ix_ar2" ) then
                dmginfo:ScaleDamage(1.5)
            end
        end
    end

    if ( EquippedItem(ply, "torso_blue_rebel") or EquippedItem(ply, "torso_gray_rebel") or EquippedItem(ply, "torso_green_rebel") ) or ( ply:IsCP() ) then
        dmginfo:ScaleDamage(0.9)
    elseif ( ply:IsOW() ) then
        dmginfo:ScaleDamage(0.8)
    end

    dmginfo:ScaleDamage(damageScaleValues[hitgroup] or 1)
end

function Schema:CanPlayerDropItem(ply, item)
    if not ( item ) then
        return
    end

    local instanceItem = ix.item.instances[item]

    if ( instanceItem:GetData("Restricted") ) then
        ply:Notify("You are not allowed to drop this Item!")
        return false
    end
end

function Schema:CanTool(ply, trace, toolName, tool, button)
    ix.log.AddRaw(ply:Nick().." used the tool "..toolName.."!")
end