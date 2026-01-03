local PLUGIN = PLUGIN

AddCSLuaFile()

ENT.Base = "base_ai"
ENT.Type = "ai"
ENT.PrintName = "Mike Pence"
ENT.Author = "Riggs"
ENT.Category = "HL2 RP"
ENT.UIName = "Mike Pence"
ENT.UIDesc = "Buys your hardly earned Cocaine."

ENT.Spawnable = true
ENT.AdminOnly = true

ENT.bNoPersist = true

local NoGoodStuffQuotes = {
	"You got the good stuff? Drop it near my feet.",
	"Where is it? I don't see it.",
	--"Nigga, where the fuck is my cocaine.", -- right...
	"Where's the fucking crack, dude? Put it next to my boots!",
	"Aye, stop messing around. Drop it on the floor near my boots!",
	"Don't have crack? Then make some!",
	"Man drop the stuff on the ground.",
    "Man get your dick away Walter, wait who even are you? GET THE FUCK OUT OF HERE!",
}

local SellQuotes = {
	"I used to be Vice-President, ya know? Here, straight from the Federal Reserve!",
	"Take your reward good sir.",
	"Why am I buying this? Best way to bring back the freedom of the states!",
	"You know, I have a unique ability to detect BULLSHIT. This is crack, here's your smack.",
	"You like videogames, don't you? How much women have you harassed? I'm joking...! TAKE YOUR FUCKING CASH!",
	"I'm the most savage dealer you'll ever meet, I'm combophobic so please don't call the Civil Protection. Take this cash and fuck outta here.",
	"You met Matthew Freeman from the Lambda Resistance? He buys my crack, I'm technically a middleman here! Shit, take this. That looks good!",
	"Professionals have STANDARDS. Be polite, be efficient, have a plan to buy every cocaine I find! Thanks mate, here's ya check!",
	"Just because I bought this off you doesn't give you an excuse to call this town DarkRP, here's your cash.",
}

if ( SERVER ) then
    function ENT:Initialize()
        self:SetModel("models/humans/group02/male_07.mdl")
        self:SetHullType(HULL_HUMAN)
        self:SetHullSizeNormal()
        self:SetSolid(SOLID_BBOX)
        self:SetUseType(SIMPLE_USE)
        self:DropToFloor()
    end

    function ENT:Use(ply)
        local char = ply:GetCharacter()
        if ( ply:Team() == FACTION_CITIZEN ) then
            local quotes = table.Random(NoGoodStuffQuotes)

            for k, v in pairs(ents.FindInSphere(self:GetPos(), 20)) do
                if ( v:GetClass() == "ix_item" and v:GetItemID() == "cocaine" ) then
                    char:GiveMoney(PLUGIN.Cocaine.Reward)
                    quotes = table.Random(SellQuotes)

                    v:EmitSound("physics/cardboard/cardboard_box_break"..math.random(1, 3)..".wav")

                    local position = v:LocalToWorld(v:OBBCenter())
                    local effect = EffectData()
                        effect:SetStart(position)
                        effect:SetOrigin(position)
                        effect:SetScale(3)
                    util.Effect("GlassImpact", effect)

                    SafeRemoveEntity(v)
                else
                    quotes = table.Random(NoGoodStuffQuotes)
                end
            end

            ply:ChatNotify(quotes)
        else
            ply:Notify("You are unable to talk to this vendor.")
        end
    end
end
