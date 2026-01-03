FACTION.name = "Overwatch Transhuman Arm"
FACTION.description = "The Overwatch Transhuman Arm are the military wing of the Universal Union's forces. They are highly trained and extensively modified super soldiers, far stronger than any normal human. They are entirely without fear or emotion of any kind, called on to the streets only when circumstances are at their most dire. Otherwise, they remain in the Nexus or guarding hardpoints around the city. They are completely obedient to their commander, following orders without regard to their own safety. Operating in small squads, the Overwatch Transhuman Arm are a force to be reckoned with, and haunt the dreams of any citizen with common sense."
FACTION.color = Color(150, 50, 50)
FACTION.isDefault = true

FACTION.models = {
    "models/player/soldier_stripped.mdl",
}

FACTION.bodyGroups = nil

FACTION.xp = 500

FACTION.rationItems = {"comfort_supplements", "drink_water"}
FACTION.rationMoney = 300

FACTION.ranks = {
    {
        name = "OWS",
        description = "",
        health = 0,
        armor = 0,
        xp = 500,
    },
    {
        name = "EOW",
        description = "",
        health = 20,
        armor = 10,
        xp = 1500,
    },
    {
        name = "LDR",
        description = "",
        health = 40,
        armor = 20,
        xp = 0,
        whitelistUID = "LDR",
    },
}

FACTION.classes = {
    {
        name = "Soldier",
        description = "Soldier units are highly trained medium-range combat units. Soldier units are a jack of all trades, master of none. They have access to a mix of close and medium range weaponry.",
        health = 120,
        armor = 50,
        xp = 500,
        model = "models/nemez/combine_soldiers/combine_soldier_h.mdl",
        skin = 0,
        onBecome = function(ply, char, inv, rank)
            inv:Add("wep_grenade", 1, {["Restricted"] = true})

            if ( rank.name == "EOW" or rank.name == "LDR" ) then
                inv:Add("wep_ar2", 1, {["Restricted"] = true})
            else
                inv:Add("wep_mp7", 1, {["Restricted"] = true})
            end

            inv:Add("wep_rappel", 1, {["Restricted"] = true})
        end,
    },
    {
        name = "Shotgunner",
        description = "Shotgunner units are close-quaters engagement specialists. They are ineffective at medium and long ranges however they excel at close-quaters due to their SPAS-12 shotgun and heavy armour. Shotgunner units are un-efficient at performing raids and bruteforcing into enemy strongholds. Their strenght is to crouch down and shoot their targets.",
        health = 120,
        armor = 60,
        xp = 1000,
        model = "models/nemez/combine_soldiers/combine_soldier_h.mdl",
        skin = 1,
        onBecome = function(ply, char, inv, rank)
            inv:Add("wep_grenade", 1, {["Restricted"] = true})
            inv:Add("wep_spas12", 1, {["Restricted"] = true})
            inv:Add("wep_rappel", 1, {["Restricted"] = true})
        end,
    },
    {
        name = "Prisonguard",
        description = "Prisonguards are charged with guarding, manning and maintaining prisons of Universal Union facilities. In the detention, they are in charge. And when someone escapes, they are at fault.",
        health = 120,
        armor = 60,
        xp = 1200,
        model = "models/nemez/combine_soldiers/combine_soldier_nova_h.mdl",
        skin = 0,
        onBecome = function(ply, char, inv, rank)
            inv:Add("wep_grenade")

            if ( rank.name == "LDR" ) then
                ply:SetSkin(1)
                inv:Add("wep_spas12", 1, {["Restricted"] = true})
            elseif ( rank.name == "EOW" ) then
                inv:Add("wep_ar2", 1, {["Restricted"] = true})
            else
                inv:Add("wep_mp7", 1, {["Restricted"] = true})
            end

            inv:Add("wep_rappel", 1, {["Restricted"] = true})
        end,
    },
    {
        name = "Supplier",
        description = "Supplier's are basic Overwatch Soldiers which are allowed to carry a lot more ammo than usual, they can also deploy Turrets and Manhacks during the field. It would not be recommended to bring them to the front of the fights. Although they are very effective in the background. Their weaponry are limited to a H&K MP7 most of the time.",
        health = 120,
        armor = 40,
        xp = 2300,
        model = "models/nemez/combine_soldiers/combine_soldier_recon_h.mdl",
        skin = 0,
        onBecome = function(ply, char, inv, rank)
            inv:Add("wep_grenade", 1, {["Restricted"] = true})
            inv:Add("wep_mp7", 1, {["Restricted"] = true})
            inv:Add("wep_rappel", 1, {["Restricted"] = true})
        end,
    },
    {
        name = "Medic",
        description = "The Medic is one of the most valuable assets in the Overwatch Transhuman Arm as they have the ability to heal other Overwatch Units in battle and aswell as anywhere else. They are equipped with a H&K MP7 but they are able to switch to their SPAS-12 at any time if the wish so. Although they do not carry any grenades on themselves, they have a medical kit to heal other Units. As a downside their armor is very weak.",
        health = 120,
        armor = 20,
        xp = 3800,
        model = "models/minerva/combine_medic.mdl",
        skin = 0,
        onBecome = function(ply, char, inv, rank)
            ply:Give("weapon_medkit")

            inv:Add("wep_mp7", 1, {["Restricted"] = true})
            inv:Add("wep_spas12", 1, {["Restricted"] = true})
            inv:Add("wep_rappel", 1, {["Restricted"] = true})
        end,
    },
    {
        name = "Super",
        description = "Super soldiers are the best of the best in the Overwatch Arsenal, they are equipped with a Pulse-Rifle or sometimes a SPAS-12. They've gone through so much advanced firearms training that no human can beat theam in a 1 to 1 combat. Their loyalty and advanced training allows them to lead any specific Overwatch Unit at any given time. You do not want to face them up close.",
        health = 140,
        armor = 80,
        xp = 0,
        model = "models/nemez/combine_soldiers/combine_soldier_elite_h.mdl",
        skin = 0,
        onBecome = function(ply, char, inv, rank)
            inv:Add("wep_grenade", 1, {["Restricted"] = true})
            inv:Add("wep_ar2", 1, {["Restricted"] = true})
            inv:Add("wep_rappel", 1, {["Restricted"] = true})
        end,
        whitelistUID = "Super",
    },
    {
        name = "Commander",
        description = "",
        health = 100,
        armor = 60,
        xp = 0,
        model = "models/nemez/combine_soldiers/combine_soldier_elite_wpu_h.mdl",
        onBecome = function(ply, char, inv, rank)
            inv:Add("wep_grenade", 2, {["Restricted"] = true})
            inv:Add("wep_spas12", 1, {["Restricted"] = true})
            inv:Add("wep_ar2", 1, {["Restricted"] = true})
            inv:Add("wep_rappel", 1, {["Restricted"] = true})
            char:SetName(ix.config.Get("sectorIndex")..".OW:CmD")
        end,
        whitelistUID = "OWCommander",
    },
}

FACTION.canSeeWaypoints = true
FACTION.canAddWaypoints = true
FACTION.canRemoveWaypoints = true
FACTION.canUpdateWaypoints = true

FACTION_OW = FACTION.index

RANK_OW_OWS = 1
RANK_OW_EOW = 2
RANK_OW_LDR = 3

CLASS_OW_SOLDIER = 1
CLASS_OW_SHOTGUNNER = 2
CLASS_OW_GUARD = 3
CLASS_OW_SUPPLIER = 4
CLASS_OW_MEDICAL = 5
CLASS_OW_SUPER = 6
CLASS_OW_COMMANDER = 7