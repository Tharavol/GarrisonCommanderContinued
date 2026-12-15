---@diagnostic disable: unused-local, undefined-global
local _,ns=...
ns.Configure()
local addon=addon
local module=addon:NewSubClass("RecruitingPage") --#module
function module:OnInitialize()
	--self:SafeSecureHook("GarrisonRecruiterFrame_AddEntryToDropdown")
	-- hooksecurefunc("GarrisonRecruiterFrame_AddEntryToDropdown",HookedGarrisonRecruiterFrame_AddEntryToDropdown)
end
