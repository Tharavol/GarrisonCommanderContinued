-- luacheck configuration (#10). CI runs `luacheck .` on every push and pull request.
--
-- Most files call ns.Configure() (Init.lua), which runs them in a private environment:
-- reads fall through to _G, and new "globals" land in that environment, never in _G.
-- The gcenv std below lists those names, so it applies only to files that call it.

std = "lua51+wow+gcenv"

-- The luarocks CI action installs into .luarocks/ inside the workspace. libs/ holds
-- third-party code, linted by its own authors.
exclude_files = {".luarocks/**", ".luarocks", "lua_modules/**", "libs/**"}

-- Upstream's code carries these warnings by the hundreds: unused variables and
-- arguments, shadowing, empty blocks, whitespace and line length. They are
-- ignored for now; #23 brings them to zero and removes this list. Undefined and
-- global-write checks (11x) stay on: they catch removed WoW APIs.
ignore = {
    "211", "212", "213", "231", "241", "311",
    "411", "412", "413", "421", "422", "431", "432",
    "511", "512", "542",
    "611", "612", "613", "614", "621", "631",
}

stds.wow = {
    globals = {
        -- Saved variables (GarrisonCommander.toc).
        "dbGAC", "dbGACperChar",
        -- Mutated in place: new popups, and fields on Blizzard's mission frame.
        "StaticPopupDialogs", "GarrisonBuildingFrame", "GarrisonMissionFrame",
        -- Defined in _G by FollowerPage.lua.
        "GarrisonTraitCounter_OnEnter",
        -- Named frames the addon creates.
        "GarrisonCommanderQuickMissionComplete", "GCQuickShipMissionCompletionButton",
    },
    read_globals = {
        -- Lua extensions in the WoW client
        "ceil", "date", "debugprofilestop", "debugstack", "floor", "format", "max", "min",
        "strcmputf8i", "strjoin", "strlower", "strsplit", "strupper", "tContains", "time",
        "tinsert", "tostringall", "tremove", "wipe",

        -- Namespaces, enums and mixins
        "BackdropTemplateMixin", "C_AddOns", "C_CurrencyInfo", "C_Garrison", "C_Item",
        "C_QuestLog", "C_Timer", "Enum", "LibStub", "Mixin", "SOUNDKIT",

        -- API
        "BreakUpLargeNumbers", "ClearOverrideBindings", "CreateFrame", "DevTools_Dump",
        "GetBindingKey", "GetBindingText", "GetBuildInfo", "GetFramesRegisteredForEvent",
        "GetLocale", "GetMoneyString", "GetTime", "HideUIPanel", "InCombatLockdown",
        "IsAltKeyDown", "IsControlKeyDown", "IsMouseButtonDown", "IsShiftKeyDown",
        "PanelTemplates_GetSelectedTab", "PlaySound", "ReloadUI", "SecondsToTime",
        "SetOverrideBindingClick", "StaticPopup_Hide", "StaticPopup_Show", "UnitFactionGroup",
        "hooksecurefunc",
        "UIDropDownMenu_AddButton", "UIDropDownMenu_CreateInfo", "UIDropDownMenu_Initialize",
        "UIDropDownMenu_JustifyText", "UIDropDownMenu_SetButtonWidth",
        "UIDropDownMenu_SetSelectedID", "UIDropDownMenu_SetText", "UIDropDownMenu_SetWidth",

        -- Garrison UI (Blizzard_GarrisonUI and the minimap button)
        "ExpansionLandingPage", "ExpansionLandingPageMinimapButton", "Garrison_LoadUI",
        "GarrisonFollowerPage_SetItem", "GarrisonFollowerTooltip",
        "GarrisonFollowerTooltip_Show", "GarrisonFollower_DisplayUpgradeConfirmation",
        "GarrisonLandingPage", "GarrisonMissionFrameMissions",
        "GarrisonMissionFrame_SetItemRewardDetails", "GarrisonMissionPageFollowerFrame_OnEnter",
        "GarrisonRecruiterFrame", "GarrisonShipyardFrame", "GarrisonShipyardMapMissionTooltip",
        "GarrisonShipyardMap_UpdateMissions", "GarrisonThreatCountersFrame",
        "ShowGarrisonLandingPage",
        "GARRISON_CURRENCY", "GARRISON_FOLLOWER_MAX_LEVEL", "GARRISON_FOLLOWER_MAX_UPGRADE_QUALITY",
        "GARRISON_LONG_MISSION_TIME", "GARRISON_LONG_MISSION_TIME_FORMAT",
        "GARRISON_SHIP_OIL_CURRENCY",

        -- Other frames, fonts, colors and constants
        "GameFontNormalSmall", "GameTooltip", "UIParent",
        "COPPER_PER_GOLD", "FONT_COLOR_CODE_CLOSE", "GREEN_FONT_COLOR_CODE",
        "ITEM_QUALITY_COLORS", "QuestDifficultyColors", "RED_FONT_COLOR_CODE",

        -- Global strings
        "ACCEPT", "ADDON_MISSING", "ALL", "ALT_KEY_TEXT", "AVAILABLE", "BONUS_ROLL_REWARD_MONEY",
        "CANCEL", "CLOSE", "CONFIRM_GARRISON_FOLLOWER_UPGRADE", "CTRL_KEY", "CTRL_KEY_TEXT",
        "DONE", "FAILED", "IGNORE", "LEVEL", "MINUTES", "NO", "NOT_COLLECTED", "OKAY",
        "PARENS_TEMPLATE", "PARTY", "READY", "REWARDS", "SECONDS", "SELL_PRICE",
        "SHIFT_KEY_TEXT", "SHORTDATE", "SPELL_TARGET_TYPE1_DESC", "SPELL_TARGET_TYPE4_DESC",
        "SUCCESS", "TABARDVENDORCOST", "TOKEN_CURRENT_AUCTION_VALUE", "TYPE", "UNAVAILABLE",
        "UNKNOWN", "YES",
        "GARRISON_CHOOSE_THREAT", "GARRISON_DURATION_DAYS", "GARRISON_DURATION_DAYS_HOURS",
        "GARRISON_DURATION_HOURS", "GARRISON_DURATION_HOURS_MINUTES", "GARRISON_DURATION_MINUTES",
        "GARRISON_DURATION_SECONDS", "GARRISON_FOLLOWERS", "GARRISON_FOLLOWER_INACTIVE",
        "GARRISON_FOLLOWER_IN_PARTY", "GARRISON_FOLLOWER_ITEM_LEVEL",
        "GARRISON_FOLLOWER_ON_MISSION", "GARRISON_FOLLOWER_WORKING",
        "GARRISON_MAX_FOLLOWERS_MISSION_TOOLTIP", "GARRISON_MISSION_AVAILABILITY",
        "GARRISON_MISSION_ENVIRONMENT", "GARRISON_MISSION_IN_PROGRESS",
        "GARRISON_MISSION_PERCENT_CHANCE", "GARRISON_MISSION_SUCCESS",
        "GARRISON_MISSION_TOOLTIP_NUM_REQUIRED_FOLLOWERS",
        "GARRISON_MISSION_TOOLTIP_RETURN_TO_START", "GARRISON_TYPE_8_0_LANDING_PAGE_TOOLTIP",
        "GARRISON_TYPE_9_0_LANDING_PAGE_TOOLTIP", "MINIMAP_GARRISON_LANDING_PAGE_TOOLTIP",
        "MINIMAP_ORDER_HALL_LANDING_PAGE_TOOLTIP",

        -- Optional: other addons, each checked before use
        "Atr_GetAuctionBuyout", "GetAuctionBuyout", "LibDebug", "MasterPlanMissionList",
        "TSM_API", "TUJMarketInfo",
    },
}

-- The private environment from ns.Configure(): the ns table's fields, the item
-- aliases from #3, and the pseudo-globals the files define there.
stds.gcenv = {
    globals = {
        "addon", "AceGUI", "AddBackdrop", "C", "D", "G", "I", "L", "del", "new", "toc",
        "EnsureBackdrop", "GMF", "GMFMissions", "GSF", "GSFMissions", "holdEvents",
        "releaseEvents", "allRewards", "blacklist",
        "GetItemInfo", "GetItemCount",
        "deleteGarrisonMissionFrame_SetFollowerPortrait",
    },
}

-- Files that don't call ns.Configure() see only _G.
for _, f in ipairs({"Init.lua", "minimap.lua", "RelNotes.lua", "localization.lua", "wowhead.lua"}) do
    files[f] = {std = "lua51+wow"}
end

-- Known problems, each tracked. Remove an entry when its issue is fixed.
files["MissionControl.lua"] = {ignore = {
    "113/GetMouseFocus", -- removed in 11.0; debug code only (#14)
    "113/event", "113/oldsettings", -- never defined (#23)
}}
files["ShipControl.lua"] = {ignore = {"113/GetMouseFocus"}} -- #14
files["FollowerPage.lua"] = {ignore = {
    "113/EasyMenu", -- removed in 11.0 (#16)
    "113/GarrisonTraitCountersFrame", -- not in the 12.1.7 UI (#18)
}}
files["GarrisonCommander.lua"] = {ignore = {
    "113/EasyMenu", -- #16
    "113/GarrisonFollowerPortrait_Set", -- gone; the file falls back to its own
    "113/GetSpecialization", "113/GetSpecializationInfo", -- deprecated (#18)
    "11./GMFMissionListButtons", -- in a hook 12.1.7 never calls (#18)
    "113/clone", "113/empty", "113/sorters", "113/MISSION_PAGE_FRAME", -- never defined (#23)
}}
files["quick.lua"] = {ignore = {
    "113/StopSpellCasting", "113/StopSpellCastingCleanup", -- gone; the code checks first
}}
files["MissionCache.lua"] = {ignore = {"113/GetSpecialization", "113/GetSpecializationInfo"}} -- #18
files["PartyCache.lua"] = {ignore = {"113/trace"}} -- never defined (#23)
files["Widgets.lua"] = {ignore = {"113/self"}} -- outside a method (#23)
