local _, ns = ...
local _G=_G
ns.Configure()
local addon=ns.addon --#addon
local pairs=pairs
local GetItemInfo=GetItemInfo
local GarrisonMissionFrame_SetItemRewardDetails=GarrisonMissionFrame_SetItemRewardDetails
local GetItemCount=GetItemCount
local strsplit=strsplit
local CONFIRM_GARRISON_FOLLOWER_UPGRADE=CONFIRM_GARRISON_FOLLOWER_UPGRADE
local GameTooltip=GameTooltip
---@diagnostic disable-next-line: undefined-field
local GARRISON_FOLLOWER_MAX_ITEM_LEVEL= _G.GARRISON_FOLLOWER_MAX_ITEM_LEVEL or 675
local module=addon:NewSubClass("FollowerPage") --#module
function module:ShowImprovements()
	local scroller=self:GetScroller("Items")
	scroller:AddRow("Follower Upgrades",C.Orange())
	for i,v in pairs(self:GetUpgrades()) do
		scroller:AddRow(i,C.Yellow())
		for itemID,_ in pairs(v) do
			local b=scroller:AddItem(itemID)
			b:SetUserData("item",itemID)
			b:SetCallback("OnEnter",function(this)

--@debug@
			print("Item:",this:GetUserData("item"))
--@end-debug@
			GameTooltip:SetOwner(this.frame,"ANCHOR_CURSOR")
			GameTooltip:AddLine("Reward")
			GameTooltip:SetItemByID(this:GetUserData("item"))
			GameTooltip:Show() end)
			b:SetCallback("OnLeave",function() GameTooltip:Hide() end)
--@debug@
			b:SetCallback("OnClick",function() print("Click") end)
--@end-debug@
		end
	end
	scroller:AddRow("Item Tokens",C.Orange())
	for i,_ in pairs(self:GetItems()) do
		scroller:AddItem(i)
	end
end
local CONFIRM1=L["Upgrading to |cff00ff00%d|r"].."\n" .. CONFIRM_GARRISON_FOLLOWER_UPGRADE
local CONFIRM2=L["Upgrading to |cff00ff00%d|r"].."\n|cffffd200 "
	..L["You are wasting |cffff0000%d|cffffd200 point(s)!!!"].."|r\n" .. CONFIRM_GARRISON_FOLLOWER_UPGRADE
local function DoUpgradeFollower(this)
		G.CastSpellOnFollower(this.data);
end
local function UpgradeFollower(this)
	local follower=this:GetParent()
	local followerID=follower.followerID
	local upgradelevel=this.rawlevel
	local genere=this.tipo:sub(1,1)
	local currentlevel=genere=="w" and follower.ItemWeapon.itemLevel or  follower.ItemArmor.itemLevel
	local name = ITEM_QUALITY_COLORS[G.GetFollowerQuality(followerID)].hex..G.GetFollowerName(followerID)..FONT_COLOR_CODE_CLOSE;
	---@type number|boolean
	local losing=false
	local upgrade=math.min(upgradelevel>600 and upgradelevel or upgradelevel+currentlevel,GARRISON_FOLLOWER_MAX_ITEM_LEVEL)
	if upgradelevel > 600 and currentlevel>600 then
		if (currentlevel > upgradelevel) then
			losing=upgradelevel - 600
		else
			losing=currentlevel -600
		end
	elseif upgrade > GARRISON_FOLLOWER_MAX_ITEM_LEVEL then
		losing=(upgrade)-GARRISON_FOLLOWER_MAX_ITEM_LEVEL
	end
	if losing then
		return module:Popup(format(CONFIRM2,upgrade,losing,name),0,DoUpgradeFollower,true,followerID,true)
	else
		if addon:GetToggle("NOCONFIRM") then
			return G.CastSpellOnFollower(followerID);
		else
			return module:Popup(format(CONFIRM1,upgrade,name),0,DoUpgradeFollower,true,followerID,true)
		end
	end
end
local colors={
	[1]="Yellow",
	[3]="Uncommon",
	[6]="Rare",
	[9]="Epic",
	[615]="Uncommon",
	[630]="Rare",
	[645]="Epic"
}
function addon:ApplyUPG()
	module:ShowUpgradeButtons()
end
function addon:ApplySWAPBUTTONS()
	module:ShowUpgradeButtons()
end
function module:BindingClick(tipo,level)
	local gf=GMF.FollowerTab
	if (not gf:IsVisible() or not gf.upgradeButtons) then return end
	if (not gf.ItemWeapon:IsVisible() or not gf.ItemArmor:IsVisible()) then
		return
	end
	local current=tipo=="w" and gf.ItemWeapon.itemLevel or gf.ItemArmor.itemLevel
	for _,b in pairs(gf.upgradeButtons) do
		if b:IsVisible() then
			print(current,b.tipo,b.Level:GetText(),b.rawLevel)
			if (tipo==tipo:sub(1,1) and level==b.rawlevel) then
				b:Click()
			end
		else
			return
		end
	end
end
local upgradeButtons
function module:ShowUpgradeButtons(force)
	if InCombatLockdown() then
		self:ScheduleLeaveCombatAction("ShowUpgradeButtons",force)
		return
	end
	local gf=GMF.FollowerTab
	if not self:GetBoolean("UPG") then
		if not upgradeButtons then return end
		local b=upgradeButtons
		for i=1,#b	 do
			b[i]:Hide()
		end
		return
	end
	if (not force and not gf:IsVisible()) then return end
	if not upgradeButtons then upgradeButtons ={} end
	--if not gf.upgradeFrame then gf.upgradeFrame=CreateFrame("Frame",nil,gf.model) end
	local b=upgradeButtons
	local upgrades=self:GetUpgrades()
	local axpos=self:GetBoolean("SWAPBUTTONS") and 7 or 243
	local wxpos=self:GetBoolean("SWAPBUTTONS") and 243 or 7
	local wypos=-85
	local aypos=-85
	local used=1
	if not gf.followerID then
		return self:DelayedRefresh(0.1)
	end
	local followerID=gf.followerID
	local followerInfo = followerID and G.GetFollowerInfo(followerID);

	local canUpgrade = followerInfo and followerInfo.isCollected and gf.ItemWeapon.itemLevel + gf.ItemArmor.itemLevel < GARRISON_FOLLOWER_MAX_ITEM_LEVEL * 2
	if canUpgrade and (not followerInfo.status or followerInfo.status == GARRISON_FOLLOWER_INACTIVE) and followerInfo.isMaxLevel then
		ClearOverrideBindings(gf)
		local binded={}
		local currentType=""
		local shown
		local reuse
		for i=#upgrades,1,-1 do
			---@type string,string,string|number?
			local tipo,itemID,level=strsplit(":",upgrades[i])
			if not b[used] then
				b[used]=CreateFrame("Button","GCUPGRADES"..used,gf,"GarrisonCommanderUpgradeButton,SecureActionbuttonTemplate")
			end
			level=tonumber(level)
			local A=b[used]
			local qt=GetItemCount(itemID)
--@debug@
			print(tipo,level)
--@end-debug@
			repeat
				if (qt>0) then
					A:ClearAllPoints()
					A.tipo=tipo
					if tipo ~=currentType then
						shown=false
						currentType=tipo
					end
					local currentlevel=tipo:sub(1,1)=="w" and gf.ItemWeapon.itemLevel or  gf.ItemArmor.itemLevel
					if currentlevel == GARRISON_FOLLOWER_MAX_ITEM_LEVEL then
						break
					end
					if level > 600 and level <= currentlevel then
						break -- Pointless item for this toon
					end
					if level<600 and level + currentlevel > GARRISON_FOLLOWER_MAX_ITEM_LEVEL then
						if shown then
							reuse=true
						end
					end
					if (not binded[tipo]) then
						binded[tipo]=true
						local kb=GetBindingKey("GC" .. tipo:upper())
						if (kb ) then
							SetOverrideBindingClick(gf,false,kb,A:GetName())
							A.Shortcut:SetText(GetBindingText(kb,"",true))
						else
							A.Shortcut:SetText('')
						end
					else
						A.Shortcut:SetText('')
					end
					shown=true
					if reuse then
						A=b[used-1]
						reuse=false
					else
						used=used+1
						if (tipo:sub(1,1)=="a") then
							A:SetPoint("TOPLEFT",axpos,aypos)
							aypos=aypos-45
						else
							A:SetPoint("TOPLEFT",wxpos,wypos)
							wypos=wypos-45
						end
					end
					A:SetSize(40,40)
					A.Icon:SetSize(40,40)
					A.itemID=itemID
					GarrisonMissionFrame_SetItemRewardDetails(A)
					A.rawlevel=level
					A.Level:SetText(level < 600 and (currentlevel+level) or level)
					local c=colors[level]
					A.Level:SetTextColor(C[c]())
					A.Quantity:SetFormattedText("%d",qt)
					A.Quantity:SetTextColor(C.Yellow())
					A:SetFrameLevel(20)
					A.Quantity:Show()
					A.Level:Show()
					A:EnableMouse(true)
					A:RegisterForClicks("LeftButtonDown")
					A:SetAttribute("type","item")
					A:SetAttribute("item",select(2,GetItemInfo(itemID)))
					A:Show()
					if tipo=="at" or tipo =="wt" then
						A.Level:Hide()
						A:SetScript("PostClick",nil)
					else
						A.Level:Show()
						A:SetScript("PostClick",UpgradeFollower)
					end
				end
			until true -- Continue dei poveri
		end
	end
	for i=used,#b do
		b[i]:Hide()
	end
	-- fix Blizzard UI Bug
	if followerInfo and not followerInfo.isCollected then
		GarrisonFollowerPage_SetItem(gf.ItemWeapon)
		GarrisonFollowerPage_SetItem(gf.ItemArmor)
	end
end
function module:DelayedRefresh(delay)
	if GMF.FollowerTab:IsShown() then
		if not tonumber(delay) then delay=0.5 end
		return C_Timer.After(delay,function() module:ShowUpgradeButtons() end)
	end
end
function module:OnInitialized()
	self:SafeSecureHookScript("GarrisonMissionFrame","OnShow","Setup")
	self:SafeSecureHookScript("GarrisonMissionFrame","OnHide","Cleanup")
end
function module:Setup()
	self:RegisterEvent("GARRISON_FOLLOWER_UPGRADED","DelayedRefresh")
	self:RegisterEvent("CHAT_MSG_LOOT","DelayedRefresh")
	self:ShowUpgradeButtons()
end
-- Away from the table nothing here should run: CHAT_MSG_LOOT fires everywhere, and the
-- upgrade-key overrides would keep those keys from their normal bindings (#29).
function module:Cleanup()
	self:UnregisterAllEvents()
	self:ClearUpgradeBindings()
end
function module:ClearUpgradeBindings()
	if GMF:IsShown() then return end
	if InCombatLockdown() then
		self:ScheduleLeaveCombatAction("ClearUpgradeBindings")
		return
	end
	ClearOverrideBindings(GMF.FollowerTab)
end
-- Binding descriptions
---@diagnostic disable-next-line: inject-field
_G.BINDING_HEADER_GCFOLLOWER="Garrison Commander - Follower Page"

for _,v in pairs(addon:GetUpgrades()) do
	---@type string,string,string|number?
	local t,_,l=strsplit(':',v)
	t=t:upper()
	l=tonumber(l)
	local keyname="BINDING_NAME_GC"..t..l
	if (l<600) then
			_G[keyname]= format(L["Add %1$d levels to %2$s"],l,(t:sub(1,1)=="W" and "weapon" or "armor"))
	else
			_G[keyname]=  format(L["Upgrade %1$s to  %2$d itemlevel"],(t:sub(1,1)=="W" and "weapon" or "armor"),l)
	end
end
---@diagnostic disable-next-line: inject-field
_G.BINDING_NAME_GCWE=L["Applies the best weapon upgrade"]
---@diagnostic disable-next-line: inject-field
_G.BINDING_NAME_GCAE=L["Applies the best armor upgrade"]
---@diagnostic disable-next-line: inject-field
_G.BINDING_NAME_GCWF=L["Applies the best weapon set"]
---@diagnostic disable-next-line: inject-field
_G.BINDING_NAME_GCAF=L["Applies the best armor set"]
---@diagnostic disable-next-line: inject-field
_G.BINDING_NAME_GCWT=L["Uses weapon token"]
---@diagnostic disable-next-line: inject-field
_G.BINDING_NAME_GCAT=L["Uses armor token"]
