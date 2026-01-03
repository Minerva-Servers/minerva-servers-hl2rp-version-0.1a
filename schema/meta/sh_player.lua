local PLAYER = FindMetaTable("Player")

function PLAYER:IsCP()
    return self:Team() == FACTION_CP
end

function PLAYER:IsOW()
    return self:Team() == FACTION_OW
end

function PLAYER:IsCombine()
    return self:IsCP() or self:IsOW()
end

function PLAYER:IsAdministrator()
    return self:Team() == FACTION_ADMINISTRATOR
end

function PLAYER:IsVortigaunt()
    return self:Team() == FACTION_VORTIGAUNT
end

function PLAYER:IsFreedVort()
    return ( self:GetBodygroup(7) == 0 and self:GetBodygroup(8) == 0 and self:GetBodygroup(9) == 0 )
end

function PLAYER:FreeVort()
    if not ( self:IsVortigaunt() ) then
        return
    end

    if ( self:IsFreedVort() ) then
        return
    end

    self:SetBodygroup(7, 0)
    self:SetBodygroup(8, 0)
    self:SetBodygroup(9, 0)
    self:Give("ix_vortbeam")
end

function PLAYER:IsDonator()
    return ( self:GetUserGroup() == "donator" or self:IsAdmin() )
end

function PLAYER:IsGamemaster()
    return ( self:GetUserGroup() == "gamemaster" or self:IsAdmin() )
end

function PLAYER:IsCombineCommand()
    if ( self:IsCP() and ( self:GetTeamRank() == RANK_CP_SQL or self:GetTeamRank() == RANK_CP_RL ) ) then
        return true
    end

    if ( self:IsOW() and self:GetTeamRank() == RANK_OW_LDR ) then
        return true
    end

    return false
end

function PLAYER:IsCombineSupervisor()
    if ( self:IsCP() and self:GetTeamRank() == RANK_CP_RL ) then
        return true
    end

    if ( self:IsOW() and self:GetTeamClass() == CLASS_COMMANDER ) then
        return true
    end

    return false
end

function PLAYER:SurfacePlaySound(sound)
    net.Start("ixSurfaceSound")
        net.WriteString(sound)
    net.Send(self)
end

function PLAYER:OpenVGUI(panel)
    if not ( isstring(panel) ) then
        ErrorNoHalt("Warning argument is required to be a string! Instead is "..type(panel).."\n")
        return
    end

    if ( SERVER ) then
        net.Start("ixOpenVGUI")
            net.WriteString(panel)
        net.Send(self)
    else
        vgui.Create(panel)
    end
end

net.Receive("ixOpenVGUI", function()
    local panel = net.ReadString()
    if not ( isstring(panel) ) then
        ErrorNoHalt("Warning argument is required to be a string! Instead is "..type(panel).."\n")
        return
    end

    vgui.Create(panel)
end)