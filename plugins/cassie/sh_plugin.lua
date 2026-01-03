local PLUGIN = PLUGIN

PLUGIN.name = "Minerva Servers Cassie"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

ix.cassie = ix.cassie or {}

ix.lang.AddTable("english", {
    optAdminOnDuty = "On Duty",
    optdAdminOnDuty = "(DO NOT LEAVE UNTICKED FOR A LONG TIME)",
})

ix.option.Add("adminOnDuty", ix.type.bool, false, {
    category = PLUGIN.name,
})

ix.util.Include("cl_plugin.lua")
ix.util.Include("sv_plugin.lua")

concommand.Add("cassie_menu", function(ply, cmd, args)
    if ( CLIENT ) then
        return
    end

    net.Start("ixCassieOpenMenu")
    net.Send(ply)
end)
