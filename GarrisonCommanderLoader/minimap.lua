-- Modifier-clicks on the minimap's expansion button open the older landing pages.
-- Part of the loader so they work before GarrisonCommander loads (#29). Upstream's
-- GarrisonCommander-Broker used to share this file and add the same hooks; it now finds
-- an empty GarrisonCommander/minimap.lua instead, so the hooks are added only here.
local garrison,orderhall,champion,sanctum=
MINIMAP_GARRISON_LANDING_PAGE_TOOLTIP,
MINIMAP_ORDER_HALL_LANDING_PAGE_TOOLTIP,
GARRISON_TYPE_8_0_LANDING_PAGE_TOOLTIP,
GARRISON_TYPE_9_0_LANDING_PAGE_TOOLTIP
local LE_GARRISON_TYPE_6_0=Enum.GarrisonType.Type_6_0_Garrison
local LE_GARRISON_TYPE_7_0=Enum.GarrisonType.Type_7_0_Garrison
local LE_GARRISON_TYPE_8_0=Enum.GarrisonType.Type_8_0_Garrison
local LE_GARRISON_TYPE_9_0=Enum.GarrisonType.Type_9_0_Garrison
local function addTooltip(d,key,message)
  if (d==message) then return end
  GameTooltip:AddLine(key .. " " .. message)
end
do
     ExpansionLandingPageMinimapButton:HookScript("OnEnter",
     function(this)
      local d=this.description
        if garrison then addTooltip(d,CTRL_KEY_TEXT,garrison) end
        if orderhall then addTooltip(d,SHIFT_KEY_TEXT,orderhall) end
        if champion then addTooltip(d,CTRL_KEY_TEXT .. '-' .. SHIFT_KEY_TEXT,champion) end
        if sanctum then addTooltip(d,CTRL_KEY_TEXT .. '-' .. ALT_KEY_TEXT,sanctum) end
        GameTooltip:Show()
    end
    )
    ExpansionLandingPageMinimapButton:HookScript("OnClick",
      function ()
        local shift,ctrl,alt=IsShiftKeyDown(),IsControlKeyDown(),IsAltKeyDown()
        local requested
        if ctrl then
          if alt then
            requested=LE_GARRISON_TYPE_9_0
          elseif shift then
            requested=LE_GARRISON_TYPE_8_0
          else
            requested=LE_GARRISON_TYPE_6_0
          end
        elseif shift then
          requested=LE_GARRISON_TYPE_7_0
        else
          return
        end
        if not GarrisonLandingPage then
          Garrison_LoadUI()
        end
          if InCombatLockdown() then return end
        local actual=GarrisonLandingPage.garrTypeID
        if ExpansionLandingPage and ExpansionLandingPage:IsShown() then
           ExpansionLandingPage:Hide()
        end
        if actual ~= requested then
          pcall(ShowGarrisonLandingPage,requested);
       end
     end
    )
end
