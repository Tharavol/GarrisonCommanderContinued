-- Loads GarrisonCommander only at a Draenor garrison mission table or shipyard (#29).
-- GarrisonCommander is LoadOnDemand without LoadWith, so nothing else loads it, not even
-- Blizzard_GarrisonUI, which the landing page, alerts and other addons load anywhere.
-- Once loaded it stays loaded until the next /reload.
local ADDON = "GarrisonCommander"
local GARRISON_FOLLOWER = Enum.GarrisonFollowerType.FollowerType_6_0_GarrisonFollower

local frame = CreateFrame("Frame")

local function TableOpen()
	local missions, shipyard = _G.GarrisonMissionFrame, _G.GarrisonShipyardFrame
	return missions and missions:IsShown() or shipyard and shipyard:IsShown()
end

local function Load()
	if C_AddOns.IsAddOnLoaded(ADDON) then
		frame:UnregisterAllEvents()
		return
	end
	-- It creates secure buttons while loading, which combat forbids.
	if InCombatLockdown() then
		frame:RegisterEvent("PLAYER_REGEN_ENABLED")
		return
	end
	frame:UnregisterAllEvents()
	local loaded, reason = C_AddOns.LoadAddOn(ADDON)
	if not loaded then
		print(format("GarrisonCommander Continued: %s", _G["ADDON_" .. tostring(reason)] or tostring(reason)))
	end
end

frame:SetScript("OnEvent", function(_, event, followerType)
	if event == "GARRISON_MISSION_NPC_OPENED" and followerType ~= GARRISON_FOLLOWER then
		return -- Order hall, war campaign and covenant tables: GarrisonCommander has nothing for them.
	end
	if event == "PLAYER_REGEN_ENABLED" then
		frame:UnregisterEvent(event)
		if not TableOpen() then return end
	end
	Load()
end)
frame:RegisterEvent("GARRISON_MISSION_NPC_OPENED")
frame:RegisterEvent("GARRISON_SHIPYARD_NPC_OPENED")
