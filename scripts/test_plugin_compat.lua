local root = arg[1] or "."

local function read(path)
  local file = assert(io.open(root.."/"..path, "rb"))
  local contents = file:read("*a")
  file:close()
  return contents
end

function CopyTable(source)
  local copy = {}
  for key, value in pairs(source) do copy[key] = type(value) == "table" and CopyTable(value) or value end
  return copy
end

function wipe(target)
  for key in pairs(target) do target[key] = nil end
end

local errors = {}
function geterrorhandler()
  return function(message) errors[#errors + 1] = message end
end

MythicDungeonToolsDB = {}
local loadCalls = 0
C_AddOns = {
  GetAddOnMetadata = function() return "6.2.0" end,
  LoadAddOn = function()
    loadCalls = loadCalls + 1
    return true
  end,
}
function GetBuildInfo() return "12.1.0", "", "", 120100 end
function UnitFactionGroup() return "Alliance", "Alliance" end

local core = {}
assert(loadfile(root.."/BuildCheck.lua"))("MythicDungeonTools", core)
local coreSource = read("Core/Bootstrap.lua")
local callUIWithLoadingSource = assert(coreSource:match(
  "(local function callUIWithLoading%([%s%S]-\r?\nend)\r?\n\r?\nfunction MDT:ShowInterface"))
local callUIWithLoadingChunk = assert(loadstring(callUIWithLoadingSource.."\nreturn callUIWithLoading", "@Core/Bootstrap.lua"))
local deferredCallback
local loadingShown
local calledMethod
local callUIWithLoadingEnvironment = setmetatable({
  C_Timer = { After = function(delay, callback)
    assert(delay == 0)
    deferredCallback = callback
  end },
  callUI = function(methodName) calledMethod = methodName end,
  isUILoaded = function() return false end,
  showUILoading = function() loadingShown = true end,
  unpack = unpack,
}, { __index = _G })
setfenv(callUIWithLoadingChunk, callUIWithLoadingEnvironment)
local callUIWithLoading = callUIWithLoadingChunk()
callUIWithLoading("ShowInterface")
assert(loadingShown, "UI loading spinner was not shown")
assert(not calledMethod, "UI loaded before the loading spinner could render")
assert(deferredCallback, "UI load was not deferred")
deferredCallback()
assert(calledMethod == "ShowInterface", "deferred UI call was lost")
local corePrefix = assert(coreSource:match("^([%s%S]-)\nlocal function isUILoaded%(%).*"))
assert(loadstring(corePrefix, "@Core/Bootstrap.lua"))("MythicDungeonTools", core)

local API = assert(_G.MythicDungeonToolsAPI)
assert(_G.MDT == nil)
assert(type(API.GetDB) == "function")
assert(type(API.RegisterUIInitializer) == "function")
assert(type(API.RegisterRouteChangedCallback) == "function")
local routeEvents = {}
API:RegisterRouteChangedCallback(function(dungeonIdx, presetIdx) routeEvents[#routeEvents + 1] = "early:"..dungeonIdx..":"..presetIdx end)
assert(not pcall(API.RegisterRouteChangedCallback, API, "not a function"))

local function loadLegacy(legacyRoot)
  local addon = {}
  for _, fileName in ipairs({ "versionCheck.lua", "buildCheck.lua", "core.lua" }) do
    assert(loadfile(legacyRoot.."/"..fileName))("MDT_Legacy", addon)
  end
  for _, directory in ipairs({ "Legion", "BattleForAzeroth", "Shadowlands", "Dragonflight", "TheWarWithin", "MistsOfPandaria" }) do
    local xml = assert(io.open(legacyRoot.."/"..directory.."/load_"..({
      Legion = "legion",
      BattleForAzeroth = "bfa",
      Shadowlands = "shadowlands",
      Dragonflight = "dragonflight",
      TheWarWithin = "thewarwithin",
      MistsOfPandaria = "mop",
    })[directory]..".xml", "rb"))
    local contents = xml:read("*a")
    xml:close()
    for fileName in contents:gmatch("<Script file='([^']+)'/>") do
      assert(loadfile(legacyRoot.."/"..directory.."/"..fileName))("MDT_Legacy", addon)
    end
  end
  GAME_LOCALE = "enUS"
  for _, fileName in ipairs({
    "Locales/enUS.lua",
    "Locales/deDE.lua",
    "Locales/frFR.lua",
    "Locales/koKR.lua",
    "Locales/zhCN.lua",
    "Locales/zhTW.lua",
    "Locales/esES.lua",
    "Locales/esMX.lua",
    "Locales/ruRU.lua",
    "Locales/ptBR.lua",
    "Locales/itIT.lua",
  }) do
    assert(loadfile(legacyRoot.."/"..fileName))("MDT_Legacy", addon)
  end
  assert(loadfile(legacyRoot.."/register.lua"))("MDT_Legacy", addon)
  return addon
end

local legacyInitialized = false

local legacyData = {}
for _, fieldName in ipairs({
  "dungeonEnemies",
  "dungeonList",
  "dungeonMaps",
  "dungeonSubLevels",
  "dungeonTotalCount",
  "mapInfo",
  "mapPOIs",
  "scaleMultiplier",
  "zoneIdToDungeonIdx",
}) do legacyData[fieldName] = {} end
legacyData.L = {
  ["Legacy Dungeon"] = "Plugin Dungeon",
  ["Plugin Only"] = "Plugin Only Value",
}
legacyData.dungeonList[900] = "Legacy Dungeon"
legacyData.mapInfo[900] = { shortName = "legacyShort" }
legacyData.dungeonSubLevels[900] = { "Legacy Floor" }
legacyData.dungeonEnemies[900] = {}
legacyData.dungeonMaps[900] = {}
legacyData.dungeonTotalCount[900] = { normal = 1 }
legacyData.mapPOIs[900] = {}
legacyData.scaleMultiplier[900] = 1
legacyData.zoneIdToDungeonIdx[999] = 900
-- Dungeon 901 is also shipped by MDT, so MDT's data must win.
legacyData.dungeonList[901] = "Legacy Dungeon"
legacyData.mapInfo[901] = { shortName = "legacyShort" }
legacyData.dungeonSubLevels[901] = { "Legacy Floor", "Legacy Second Floor" }
legacyData.dungeonEnemies[901] = { { name = "Legacy Enemy" } }
legacyData.dungeonMaps[901] = {}
legacyData.dungeonTotalCount[901] = { normal = 2 }
legacyData.mapPOIs[901] = {}
legacyData.scaleMultiplier[901] = 2
legacyData.zoneIdToDungeonIdx[998] = 901

API:RegisterUIInitializer(function(UI)
  legacyInitialized = true
  UI:RegisterDungeonData(legacyData, { { name = "Legacy Season", dungeons = { 900, 901 } } })
end)

local actualLegacy = arg[2] and loadLegacy(arg[2])
assert(not legacyInitialized)
if actualLegacy then assert(actualLegacy.Data.dungeonList[2] == "Cathedral of Eternal Night") end
assert(loadCalls == 0, "plugin registration loaded the UI")

local ui = {
  L = setmetatable({
    ["Legacy Dungeon"] = "Localized Dungeon",
    legacyShort = "Localized Short",
    ["Legacy Floor"] = "Localized Floor",
    ["Legacy Season"] = "Localized Season",
  }, { __index = function(_, key) return key end }),
  dungeonEnemies = { [901] = {} },
  dungeonList = { [901] = "Shipped Dungeon" },
  dungeonMaps = { [901] = {} },
  dungeonSubLevels = { [901] = { "Shipped Floor" } },
  dungeonTotalCount = { [901] = { normal = 1 } },
  mapInfo = { [901] = { shortName = "Shipped Short" } },
  mapPOIs = { [901] = {} },
  scaleMultiplier = { [901] = 1 },
  zoneIdToDungeonIdx = { [997] = 901 },
  seasonList = {},
  dungeonSelectionToIndex = {},
}
function ui:GetCurrentSection() return "maps" end
function ui:SetCurrentSection() end
function ui:HideAllDialogs() end
function ui:ToggleToolbarTooltip() end

local uiSource = read("MythicDungeonTools_UI/Bootstrap.lua")
local pluginBody = assert(uiSource:match("local pluginAPI = %{%}([%s%S]-)\nfunction MDT:AttachCoreAPI"))
local pluginChunk = assert(loadstring("local pluginAPI = {}"..pluginBody.."\nreturn pluginAPI", "@MythicDungeonTools_UI/Bootstrap.lua"))
setfenv(pluginChunk, setmetatable({ MDT = ui }, { __index = _G }))
local pluginAPI = pluginChunk()

local function noop() end
API:AttachUI({
  ShowInterface = noop,
  HandleSlashCommand = noop,
  HandleChatLink = noop,
  OnCommReceived = noop,
  GetEnemyForces = noop,
  GetDungeonName = noop,
  GetDungeonSublevels = noop,
}, pluginAPI)

assert(legacyInitialized)
API:RegisterRouteChangedCallback(function() error("callback boom") end)
API:RegisterRouteChangedCallback(function(dungeonIdx, presetIdx) routeEvents[#routeEvents + 1] = "late:"..dungeonIdx..":"..presetIdx end)
API:FireRouteChanged(160, 2)
assert(table.concat(routeEvents, ",") == "early:160:2,late:160:2", table.concat(routeEvents, ","))
assert(#errors == 1 and errors[1]:find("callback boom", 1, true), "a failing route callback was not routed to the error handler")
errors[1] = nil
assert(pluginAPI.RegisterNavigationSection == nil, "navigation sections leaked through the plugin API")
assert(pluginAPI.GetNavigationSectionContentFrame == nil, "section content frames leaked through the plugin API")
assert(ui.dungeonList[900] == "Localized Dungeon")
assert(ui.L["Legacy Dungeon"] == "Localized Dungeon")
assert(ui.L["Plugin Only"] == "Plugin Only Value")
assert(ui.mapInfo[900].shortName == "Localized Short")
assert(ui.dungeonSubLevels[900][1] == "Localized Floor")
assert(ui.seasonList[1] == "Localized Season")
assert(ui.dungeonSelectionToIndex[1][1] == 900)
assert(ui.dungeonSelectionToIndex[1][2] == 901)
assert(ui.dungeonList[901] == "Shipped Dungeon")
assert(#ui.dungeonSubLevels[901] == 1 and ui.dungeonSubLevels[901][1] == "Shipped Floor")
assert(#ui.dungeonEnemies[901] == 0)
assert(ui.dungeonTotalCount[901].normal == 1 and ui.scaleMultiplier[901] == 1)
assert(ui.mapInfo[901].shortName == "Shipped Short")
assert(ui.zoneIdToDungeonIdx[997] == 901 and ui.zoneIdToDungeonIdx[998] == nil)
if actualLegacy then
  assert(ui.dungeonList[2] == "Cathedral of Eternal Night")
  assert(ui.seasonList[2] == "War Within Season 3")
  assert(ui.seasonList[#ui.seasonList] == "Mists of Pandaria")
end
assert(loadCalls == 0, "UI attach path called LoadAddOn")
assert(#errors == 0, errors[1])

print("plugin compatibility mock passed")
