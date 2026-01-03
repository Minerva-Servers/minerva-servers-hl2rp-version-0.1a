
local PANEL = {}

function PANEL:Init()
    local parent = self:GetParent()

    self:SetSize(parent:GetWide() * 0.6, parent:GetTall())
    self:Dock(RIGHT)

    self.VBar:SetWide(0)

    -- entry setup
    local suppress = {}
    suppress.description = true
    hook.Run("CanCreateCharacterInfo", suppress)

    if (!suppress.time) then
        local format = ix.option.Get("24hourTime", false) and "%A, %B %d, %Y. %H:%M" or "%A, %B %d, %Y. %I:%M %p"

        self.time = self:Add("DLabel")
        self.time:SetFont("ixMediumFont")
        self.time:SetTall(28)
        self.time:SetContentAlignment(5)
        self.time:Dock(TOP)
        self.time:SetTextColor(color_white)
        self.time:SetExpensiveShadow(1, Color(0, 0, 0, 66))
        self.time:DockMargin(0, 0, 0, 32)
        self.time:SetText(ix.date.GetFormatted(format))
        self.time.Think = function(this)
            if ((this.nextTime or 0) < CurTime()) then
                this:SetText(ix.date.GetFormatted(format))
                this.nextTime = CurTime() + 0.5
            end
        end
    end

    if (!suppress.name) then
        self.name = self:Add("ixLabel")
        self.name:Dock(TOP)
        self.name:DockMargin(0, 0, 0, 8)
        self.name:SetFont("ixBigFont")
        self.name:SetContentAlignment(5)
        self.name:SetTextColor(color_white)
        self.name:SetPadding(8)
        self.name:SetScaleWidth(true)
    end

    if (!suppress.description) then
        self.description = self:Add("DLabel")
        self.description:Dock(TOP)
        self.description:DockMargin(0, 0, 0, 8)
        self.description:SetFont("ixMediumLightFont")
        self.description:SetTextColor(color_white)
        self.description:SetContentAlignment(5)
        self.description:SetMouseInputEnabled(true)
        self.description:SetCursor("hand")

        self.description.Paint = function(this, width, height)
            surface.SetDrawColor(0, 0, 0, 66)
            surface.DrawRect(0, 0, width, height)
        end

        self.description.OnMousePressed = function(this, code)
            if (code == MOUSE_LEFT) then
                ix.command.Send("CharDesc")

                if (IsValid(ix.gui.menu)) then
                    ix.gui.menu:Remove()
                end
            end
        end

        self.description.SizeToContents = function(this)
            if (this.bWrap) then
                -- sizing contents after initial wrapping does weird things so we'll just ignore (lol)
                return
            end

            local width, height = this:GetContentSize()

            if (width > self:GetWide()) then
                this:SetWide(self:GetWide())
                this:SetTextInset(16, 8)
                this:SetWrap(true)
                this:SizeToContentsY()
                this:SetTall(this:GetTall() + 16) -- eh

                -- wrapping doesn't like middle alignment so we'll do top-center
                self.description:SetContentAlignment(8)
                this.bWrap = true
            else
                this:SetSize(width + 16, height + 16)
            end
        end
    end

    if (!suppress.characterInfo) then
        self.characterInfo = self:Add("Panel")
        self.characterInfo.list = {}
        self.characterInfo:Dock(TOP) -- no dock margin because this is handled by ixListRow
        self.characterInfo.SizeToContents = function(this)
            local height = 0

            for _, v in ipairs(this:GetChildren()) do
                if (IsValid(v) and v:IsVisible()) then
                    local _, top, _, bottom = v:GetDockMargin()
                    height = height + v:GetTall() + top + bottom
                end
            end

            this:SetTall(height)
        end

        if (!suppress.faction) then
            self.faction = self.characterInfo:Add("ixListRow")
            self.faction:SetList(self.characterInfo.list)
            self.faction:Dock(TOP)
        end

        if (!suppress.class) then
            self.class = self.characterInfo:Add("ixListRow")
            self.class:SetList(self.characterInfo.list)
            self.class:Dock(TOP)
        end

        if (!suppress.money) then
            self.money = self.characterInfo:Add("ixListRow")
            self.money:SetList(self.characterInfo.list)
            self.money:Dock(TOP)
            self.money:SizeToContents()
        end

        hook.Run("CreateCharacterInfo", self.characterInfo)
        self.characterInfo:SizeToContents()
    end

    hook.Run("CreateCharacterInfoCategory", self)

    if ( ix.option.Get("youTabInventory") ) then
        local canvas = self:Add("DTileLayout")
        local canvasLayout = canvas.PerformLayout
        canvas.PerformLayout = nil -- we'll layout after we add the panels instead of each time one is added
        canvas:SetBorder(0)
        canvas:SetSpaceX(2)
        canvas:SetSpaceY(2)
        canvas:Dock(FILL)

        ix.gui.menuInventoryContainer = canvas

        local panel = canvas:Add("ixInventory")
        panel:SetPos(0, 0)
        panel:SetDraggable(false)
        panel:SetSizable(false)
        panel:SetTitle(nil)
        panel.bNoBackgroundBlur = true
        panel.childPanels = {}

        local inventory = LocalPlayer():GetCharacter():GetInventory()

        if (inventory) then
            panel:SetInventory(inventory)
        end

        ix.gui.inv1 = panel

        if (ix.option.Get("openBags", true)) then
            for _, v in pairs(inventory:GetItems()) do
                if (!v.isBag) then
                    continue
                end

                v.functions.View.OnClick(v)
            end
        end

        canvas.PerformLayout = canvasLayout
        canvas:Layout()
    end
end

function PANEL:Update(character)
    if (!character) then
        return
    end

    local faction = ix.faction.indices[character:GetFaction()]
    local class = ix.class.list[character:GetClass()]

    if (self.name) then
        self.name:SetText(character:GetName())

        if (faction) then
            self.name.backgroundColor = ColorAlpha(faction.color, 150) or Color(0, 0, 0, 150)
        end

        self.name:SizeToContents()
    end

    if (self.description) then
        self.description:SetText(character:GetDescription())
        self.description:SizeToContents()
    end

    if (self.faction) then
        self.faction:SetLabelText(L("faction"))
        self.faction:SetText(L(faction.name))
        self.faction:SizeToContents()
    end

    if (self.class) then
        -- don't show class label if the class is the same name as the faction
        if (class and class.name != faction.name) then
            self.class:SetLabelText(L("class"))
            self.class:SetText(L(class.name))
            self.class:SizeToContents()
        else
            self.class:SetVisible(false)
        end
    end

    if (self.money) then
        self.money:SetLabelText(L("money"))
        self.money:SetText(ix.currency.Get(character:GetMoney()))
        self.money:SizeToContents()
    end

    hook.Run("UpdateCharacterInfo", self.characterInfo, character)

    self.characterInfo:SizeToContents()

    hook.Run("UpdateCharacterInfoCategory", self, character)
end

function PANEL:OnSubpanelRightClick()
    properties.OpenEntityMenu(LocalPlayer())
end

vgui.Register("ixCharacterInfo", PANEL, "DScrollPanel")

hook.Add("CreateMenuButtons", "ixCharInfo", function(tabs)
    tabs["you"] = {
        bHideBackground = true,
        buttonColor = team.GetColor(LocalPlayer():Team()),
        Create = function(info, container)
            container.infoPanel = container:Add("ixCharacterInfo")

            container.OnMouseReleased = function(this, key)
                if (key == MOUSE_RIGHT) then
                    this.infoPanel:OnSubpanelRightClick()
                end
            end
        end,
        OnSelected = function(info, container)
            container.infoPanel:Update(LocalPlayer():GetCharacter())
            ix.gui.menu:SetCharacterOverview(true)
        end,
        OnDeselected = function(info, container)
            ix.gui.menu:SetCharacterOverview(false)
        end
    }
end)
