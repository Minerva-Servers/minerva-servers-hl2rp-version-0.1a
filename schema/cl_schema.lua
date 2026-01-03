-- Here is where all clientside functions should go.

net.Receive("ixSurfaceSound", function()
    local sound = net.ReadString()

    surface.PlaySound(sound)
end)

function ix.util.DrawTexture(material, color, x, y, w, h)
    surface.SetDrawColor(color or color_white)
    surface.SetMaterial(ix.util.GetMaterial(material))
    surface.DrawTexturedRect(x, y, w, h)
end

concommand.Add("ix_debug_pos", function(ply)
    local pos = ply:GetPos()

    local output = "Vector("..pos.x..", "..pos.y..", "..pos.z..")"
    chat.AddText(output)

    SetClipboardText(output)
end)

concommand.Add("ix_debug_eyepos", function(ply)
    local pos = ply:EyePos()

    local output = "Vector("..pos.x..", "..pos.y..", "..pos.z..")"
    chat.AddText(output)

    SetClipboardText(output)
end)

concommand.Add("ix_debug_ang", function(ply)
    local pos = ply:EyeAngles()

    local output = "Angle("..pos.p..", "..pos.y..", "..pos.r..")"
    chat.AddText(output)

    SetClipboardText(output)
end)

concommand.Add("ix_debug_getbones", function(ply)
    local ent = ply:GetEyeTrace().Entity
    if not ( ent and IsValid(ent) ) then
        print("Invalid entity")
        return
    end
    
    for i = 0, ent:GetBoneCount() - 1 do
        local bonepos = ent:GetBonePosition(i)
        print("Bone "..i.."\nName: "..ent:GetBoneName(i).."\nVector("..bonepos.x..", "..bonepos.y..", "..bonepos.z..")")
    end
end)

concommand.Add("ix_debug_getattachments", function(ply)
    local ent = ply:GetEyeTrace().Entity
    if not ( ent and IsValid(ent) ) then
        print("Invalid entity")
        return
    end
    
    PrintTable(ent:GetAttachments())
end)

sound.Add({
    name = "Helix.Whoosh",
    sound = "",
})

sound.Add({
    name = "Helix.Rollover",
    volume = 0.1,
    pitch = 100,
    sound = "ui/buttonrollover.wav",
})

sound.Add({
    name = "Helix.Press",
    volume = 0.6,
    pitch = 100,
    sound = "ui/buttonclickrelease.wav",
})

sound.Add({
    name = "Helix.Notify",
    volume = 0.4,
    pitch = 120,
    sound = "buttons/blip1.wav",
})

surface.CreateFont("ixRadioFont", {
    font = "Consolas",
    size = math.max(ScreenScale(7), 17) * ix.option.Get("chatFontScale", 1),
    scanlines = 2,
    antialias = true,
    shadow = true,
})

local hookRun = hook.Run

do
    local aimLength = 0.35
    local aimTime = 0
    local aimEntity
    local lastEntity
    local lastTrace = {}

    timer.Create("ixCheckTargetEntity", 0.1, 0, function()
        local client = LocalPlayer()
        local time = SysTime()

        if (!IsValid(client)) then
            return
        end

        local character = client:GetCharacter()

        if (!character) then
            return
        end

        /*
        lastTrace.start = client:GetShootPos()
        lastTrace.endpos = lastTrace.start + client:GetAimVector(client) * 160
        lastTrace.filter = client
        lastTrace.mask = MASK_SHOT_HULL

        lastEntity = util.TraceHull(lastTrace).Entity
        */

        for k, lastEntity in pairs(ents.FindInSphere(client:EyePos(), 256)) do
            if not ( lastEntity:IsLineOfSightClear(client:EyePos()) ) then
                continue
            end

            if ( lastEntity == client ) then
                continue
            end

            if ( lastEntity:GetMoveType() == MOVETYPE_NOCLIP ) then
                continue
            end

            local panel = ix.gui.entityInfo
            local bShouldShow = time >= aimTime and (!IsValid(ix.gui.menu) or ix.gui.menu.bClosing) and
                (!IsValid(ix.gui.characterMenu) or ix.gui.characterMenu.bClosing)
            local bShouldPopulate = lastEntity.OnShouldPopulateEntityInfo and lastEntity:OnShouldPopulateEntityInfo() or true

            if (bShouldShow and IsValid(lastEntity) and hookRun("ShouldPopulateEntityInfo", lastEntity) != false and
                (lastEntity.PopulateEntityInfo or bShouldPopulate)) then

                if (!IsValid(panel) or (IsValid(panel) and panel:GetEntity() != lastEntity)) then
                    if (IsValid(ix.gui.entityInfo)) then
                        ix.gui.entityInfo:Remove()
                    end

                    local infoPanel = vgui.Create(ix.option.Get("minimalTooltips", false) and "ixTooltipMinimal" or "ixTooltip")
                    local entityPlayer = lastEntity:GetNetVar("player")

                    if (entityPlayer) then
                        infoPanel:SetEntity(entityPlayer)
                        infoPanel.entity = lastEntity
                    else
                        infoPanel:SetEntity(lastEntity)
                    end

                    infoPanel:SetDrawArrow(true)
                    ix.gui.entityInfo = infoPanel
                end
            elseif (IsValid(panel)) then
                panel:Remove()
            end
        end
    end)
end