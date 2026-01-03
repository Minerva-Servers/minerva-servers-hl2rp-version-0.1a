AddCSLuaFile()

SWEP.Base = "ls_base"

SWEP.PrintName = "Pulse-Rifle"
SWEP.Category = "HL2 RP"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "ar2"

SWEP.WorldModel = Model("models/weapons/w_irifle.mdl")
SWEP.ViewModel = Model("models/weapons/c_irifle.mdl")
SWEP.ViewModelOffset = Vector(-1, -2, -0.25)
SWEP.ViewModelOffsetAng = Angle(0, 0, 0)
SWEP.ViewModelFOV = 50

SWEP.LowerAngles = Angle(5, -3, -3)
SWEP.LowerAngles2 = SWEP.LowerAngles

SWEP.Slot = 3
SWEP.SlotPos = 1

SWEP.CSMuzzleFlashes = false

SWEP.ReloadSound = Sound("Weapon_AR2.Reload")
SWEP.EmptySound = Sound("Weapon_AR2.Empty")

SWEP.Primary.Sound = Sound("Weapon_AR2.Single")
SWEP.Primary.Recoil = 0.6 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Damage = 12
SWEP.Primary.NumShots = 1
SWEP.Primary.Cone = 0.008 -- base spread value
SWEP.Primary.Delay = RPM(700)
SWEP.Primary.Tracer = "AR2Tracer"

SWEP.Primary.Ammo = "ar2"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1

SWEP.Spread = {}
SWEP.Spread.Min = 0
SWEP.Spread.Max = 5
SWEP.Spread.IronsightsMod = 0.6 -- multiply
SWEP.Spread.CrouchMod = 0.6 -- crouch effect (multiply)
SWEP.Spread.AirMod = 1.4 -- how does if the player is in the air effect spread (multiply)
SWEP.Spread.RecoilMod = 0.055 -- how does the recoil effect the spread (sustained fire) (additional)
SWEP.Spread.VelocityMod = 0.05 -- movement speed effect on spread (additonal)

SWEP.IronsightsPos = Vector(-2.12, 2, 0.72)
SWEP.IronsightsAng = Angle(0.893, 1.784, -10.06)
SWEP.IronsightsFOV = 0.8
SWEP.IronsightsSensitivity = 0.8
SWEP.IronsightsCrosshair = true
SWEP.IronsightsRecoilVisualMultiplier = 1
SWEP.IronsightsMuzzleFlash = "AirboatMuzzleFlash"

SWEP.UseIronsightsRecoil = false