ALWAYS_RAISED["swep_construction_kit"] = true
ALWAYS_RAISED["ix_grenade"] = true
ALWAYS_RAISED["cityworker_pliers"] = true
ALWAYS_RAISED["cityworker_shovel"] = true
ALWAYS_RAISED["cityworker_wrench"] = true

ix.config.Add("cityName", "City Seventeen", "", nil, {
    category = "Appearance",
})

ix.config.Add("cityIndex", "c17", "", nil, {
    category = "Appearance",
})

ix.config.Add("sectorIndex", "s17", "", nil, {
    category = "Appearance",
})

ix.config.Add("currencyPlural", "tokens", "", nil, {
    category = "Appearance",
})

ix.config.Add("currencySingular", "token", "", nil, {
    category = "Appearance",
})

ix.config.Add("currencySymbol", "T", "", nil, {
    category = "Appearance",
})

ix.config.Add("discordURL", "https://discord.gg/vV7DAWgTkc", "", nil, {
    category = "Appearance",
})

ix.config.Add("contentURL", "https://steamcommunity.com/sharedfiles/filedetails/?id=2884206618", "", nil, {
    category = "Appearance",
})

ix.config.Add("rulesURL", "https://docs.google.com/document/d/1BF82QLNwS76gHMAmLNhCtWVhejsjXG2Nc02peUwmyqY/edit", "", nil, {
    category = "Appearance",
})

ix.config.Add("rulesEmbedURL", "https://docs.google.com/document/d/e/2PACX-1vQsL-ZSXjEqy-zUeIF2ctyyTNiGD_c3OW_4ZCcPIEChbYwy2c6WA5Sr195xJ0a0VrvaptaJOgKj2aNw/pub", "", nil, {
    category = "Appearance",
})

ix.config.SetDefault("color", Color(150, 150, 150))
ix.config.SetDefault("communityText", "Discord Invite")
ix.config.SetDefault("communityURL", ix.config.Get("discordURL"))
ix.config.SetDefault("music", "music/hl1_song26.mp3")
ix.config.SetDefault("font", "Futura Std Medium")
ix.config.SetDefault("genericFont", "Futura Std Light")
ix.config.SetDefault("allowVoice", true)
ix.config.SetDefault("inventoryHeight", 4)
ix.config.SetDefault("inventoryWidth", 8)
ix.config.SetDefault("allowPush", true)
ix.config.SetDefault("loocDelay", 2)
ix.config.SetDefault("oocDelay", 5)
ix.config.SetDefault("itemPickupTime", 0.2)
ix.config.SetDefault("weaponRaiseTime", 0.2)
ix.config.SetDefault("spawnTime", 30)
ix.config.SetDefault("walkSpeed", 100)
ix.config.SetDefault("runSpeed", 220)
ix.config.SetDefault("ATM Model", "models/props_combine/combine_intwallunit.mdl")
ix.config.SetDefault("voiceDistance", 800)
ix.config.SetDefault("staminaCrouchRegeneration", 10)
ix.config.SetDefault("staminaDrain", 0)
ix.config.SetDefault("staminaRegeneration", 10)
ix.config.SetDefault("thirdperson", true)

ix.config.Set("staminaCrouchRegeneration", 10)
ix.config.Set("staminaDrain", 0)
ix.config.Set("staminaRegeneration", 10)
ix.config.Set("thirdperson", true)

ix.anim.SetModelClass("models/cfe_ragdoll/cfe_male_ragdoll/cfe_male_01_ragdoll.mdl", "metrocop")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_beta_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_border_patrol_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_coordinator_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_elite_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_elite_wpu_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_nova_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_recon_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_urban_h.mdl", "overwatch")
ix.anim.SetModelClass("models/nemez/combine_soldiers/combine_soldier_urban_shotgunner_h.mdl", "overwatch")
ix.anim.SetModelClass("models/minerva/combine_medic.mdl", "overwatch")

ix.currency.plural = ix.config.Get("currencyPlural")
ix.currency.singular = ix.config.Get("currencySingular")
ix.currency.symbol = ix.config.Get("currencySymbol")

if ( game.GetMap() == "rp_city17_litenetwork" and SERVER ) then
    RunConsoleCommand("sv_skyname", "sky_day02_01")

    for k, v in pairs(ents.FindByName("citadel")) do
        v:SetModelScale(2)
        v:SetPos(Vector(-8727.8505859375, -13123.782226563, -7562.2358398438))
    end
end