if ( SERVER ) then
    ENT.Base = "base_brush"
    ENT.Type = "brush"
    ENT.IsZoneTrigger = true

    function ENT:SetBounds(min, max)
        self:DrawShadow(false)
        self:SetNotSolid(true)
        self:SetSolid(SOLID_BBOX)
        self:SetCollisionGroup(COLLISION_GROUP_DEBRIS_TRIGGER)

        self:SetCollisionBounds(min, max)
        self:SetTrigger(true)
        self:SetMoveType(MOVETYPE_NONE)
    end

    function ENT:StartTouch(ent)
        if not ent:IsPlayer() then
            return
        end

        ent:SetAmbienceZone(self.AmbienceZone)
    end

    function ENT:Touch()
        return
    end

    function ENT:EndTouch(ent)
        if not ent:IsPlayer() then
            return
        end

        ent:SetAmbienceZone(nil)
    end

    function ENT:UpdateTransmitState()
        return TRANSMIT_NEVER
    end
end