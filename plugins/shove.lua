local PLUGIN = PLUGIN

PLUGIN.name = "Minerva Servers Overwatch Shove"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

ix.config.Add("shoveTime", 20, "How long should a character be unconscious after being knocked out?", nil, {
    data = {min = 5, max = 60},
})

ix.command.Add("Shove", {
    description = "",
    OnRun = function(self, ply)
        if not ( ply:IsOW() ) then
            return false, "You need to be an Overwatch Unit to run this command."
        end

        local ent = ply:GetEyeTraceNoCursor().Entity

        if not ( ent:IsPlayer() ) then 
            return false, "You must be looking at someone!"    
        end

        if ( ent and ent:GetPos():Distance(ply:GetPos()) >= 50 ) then
            return false, "You need to be close to your target!"
        end 

        ply:ForceSequence("melee_gunhit", function()
            if ( IsValid(ent) and IsValid(ply) ) then
                ply:EmitSound("physics/body/body_medium_impact_hard6.wav")
                ent:SetRagdolled(true, ix.config.Get("shoveTime", 20))
            end
        end, 0.3)
        ent:SetVelocity(ply:GetAimVector() * 512)
    end,
})
