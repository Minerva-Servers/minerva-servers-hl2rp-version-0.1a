-- Schema info

Schema.name = "Half-Life 2 Roleplay"
Schema.description = "A Server made by Minerva Servers, heavily inspired by Lite Network 2021."
Schema.author = "Minerva Servers"

Schema.version = "0.1"
Schema.versionText = "Complete remade schema from scratch."

-- Schema includes

ix.util.Include("cl_schema.lua")
ix.util.Include("sv_schema.lua")

ix.util.IncludeDir("hooks")
ix.util.IncludeDir("meta")

ix.util.Include("sh_chat.lua")
ix.util.Include("sh_commands.lua")
ix.util.Include("sh_config.lua")

-- Here is where all shared functions should go.

player_manager.AddValidModel("CombineSoldierHands", "models/cfe_ragdoll/cfe_male_ragdoll/cfe_male_01_ragdoll.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_beta_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_border_patrol_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_coordinator_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_elite_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_elite_wpu_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_nova_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_recon_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_urban_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/nemez/combine_soldiers/combine_soldier_urban_shotgunner_h.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/minerva/combine_medic.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/combine_super_soldier.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/combine_soldier.mdl")
player_manager.AddValidModel("CombineSoldierHands", "models/combine_soldier_prisonguard.mdl")
player_manager.AddValidHands("CombineSoldierHands", "models/weapons/c_arms_combine.mdl", 1, "0000000")

function Schema:ZeroNumber(number, length)
    local amount = math.max(0, length - string.len(number))
    return string.rep("0", amount)..tostring(number)
end

local ent = FindMetaTable("Entity")
function ent:IsInRoom(target)
    local tracedata = {}
    tracedata.start = self:GetPos()
    tracedata.endpos = target:GetPos()
    local trace = util.TraceLine(tracedata)

    return not trace.HitWorld
end

function Schema:IsInRoom(ent, target)
    local tracedata = {}
    tracedata.start = ent:GetPos()
    tracedata.endpos = target:GetPos()
    local trace = util.TraceLine(tracedata)

    return not trace.HitWorld
end

function Schema:InitPostEntity()
    local toolgun = weapons.GetStored("gmod_tool")

    if not ( istable(toolgun) ) then
        return
    end

    function toolgun:DoShootEffect(hitpos, hitnorm, ent, physbone, predicted)
        self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
        self:GetOwner():SetAnimation(PLAYER_ATTACK1)

        return false
    end
end

ix.char.RegisterVar("description", {
    bNoDisplay = true,
})

sound.Add({
    name = "Weapon_AR2.Single",
    channel = CHAN_WEAPON,
    level = 140,
    volume = 0.7,
    pitch = {90, 110},
    sound = "^weapons/ar1/ar1_dist1.wav",
})

sound.Add({
    name = "Weapon_AR2.Reload",
    channel = CHAN_ITEM,
    level = 80,
    volume = 0.7,
    sound = "weapons/ar2/npc_ar2_reload.wav",
})

sound.Add({
    name = "Weapon_Pistol.Single",
    channel = CHAN_WEAPON,
    level = 140,
    volume = 0.7,
    pitch = {90, 120},
    sound = "^weapons/pistol/pistol_fire3.wav",
})

sound.Add({
    name = "Weapon_Pistol.Reload",
    channel = CHAN_ITEM,
    level = 80,
    volume = 0.7,
    sound = "weapons/smg1/smg1_reload.wav",
})

sound.Add({
    name = "Weapon_SMG1.Single",
    channel = CHAN_WEAPON,
    level = 140,
    volume = 0.7,
    pitch = {90, 110},
    sound = "^weapons/smg1/npc_smg1_fire1.wav",
})

sound.Add({
    name = "Weapon_SMG1.Reload",
    channel = CHAN_ITEM,
    level = 80,
    volume = 0.7,
    sound = "weapons/smg1/smg1_reload.wav",
})

sound.Add({
    name = "Weapon_Shotgun.Single",
    channel = CHAN_WEAPON,
    level = 140,
    volume = 0.95,
    pitch = {90, 110},
    sound = "weapons/shotgun/shotgun_fire6.wav",
})

sound.Add({
    name = "Weapon_Shotgun.Double",
    channel = CHAN_WEAPON,
    level = 140,
    volume = 0.95,
    pitch = {90, 110},
    sound = "weapons/shotgun/shotgun_dbl_fire.wav",
})

sound.Add({
    name = "Weapon_Shotgun.Reload",
    channel = CHAN_ITEM,
    level = 80,
    volume = 0.7,
    sound = {"weapons/shotgun/shotgun_reload1.wav", "weapons/shotgun/shotgun_reload2.wav", "weapons/shotgun/shotgun_reload3.wav"},
})