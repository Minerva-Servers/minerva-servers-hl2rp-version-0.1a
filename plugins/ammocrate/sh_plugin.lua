local PLUGIN = PLUGIN

PLUGIN.name = "Ammo Crate"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

PLUGIN.ammo = {
    ["AR2"] = 240,
    ["Pistol"] = 240,
    ["357"] = 240,
    ["Buckshot"] = 240,
    ["SMG1"] = 240,
    ["SniperPenetratedRound"] = 240,
    /*
    ["AR2"] = 300,
    ["Pistol"] = 150,
    ["357"] = 40,
    ["Buckshot"] = 60,
    ["SMG1"] = 500,
    ["SniperPenetratedRound"] = 60,
    */
}

ix.util.Include("sv_plugin.lua")
