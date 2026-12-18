local addonName, MDT = ...
local API = assert(_G.MythicDungeonToolsAPI, "MythicDungeonTools_UI requires MythicDungeonTools")

MDT.UIAddonName = addonName
MDT.AddonName = API:GetAddonName()
MDT.BackdropColor = { API:GetBackdropColor() }
MDT.L = setmetatable({}, { __index = function(_, key) return key end })
MDT.presetCommPrefix = API:GetPresetCommPrefix()
MDT.versionCheckPrefix = API:GetVersionCheckPrefix()
MDT.liveSessionPrefixes = API:GetLiveSessionPrefixes()
MDT.commsObject = {
  SendCommMessage = function(_, ...)
    return API:SendCommMessage(...)
  end,
}

setmetatable(MDT, { __index = API })

local pluginAPI = {}

function pluginAPI:GetCurrentSection()
  return MDT:GetCurrentSection()
end

function pluginAPI:SetCurrentSection(sectionKey)
  return MDT:SetCurrentSection(sectionKey)
end

function pluginAPI:HideAllDialogs()
  return MDT:HideAllDialogs()
end

local dungeonDataFields = {
  "dungeonEnemies",
  "dungeonList",
  "dungeonMaps",
  "dungeonSubLevels",
  "dungeonTotalCount",
  "mapInfo",
  "mapPOIs",
  "scaleMultiplier",
  "zoneIdToDungeonIdx",
}

function pluginAPI:RegisterDungeonData(data, seasons)
  assert(type(data) == "table", "Dungeon data must be a table")
  for key, value in pairs(data.L or {}) do
    if rawget(MDT.L, key) == nil then MDT.L[key] = value end
  end
  -- A dungeon MDT already ships, such as one back in a new season, keeps MDT's data.
  local shipped = {}
  for dungeonIndex in pairs(data.dungeonList) do
    if MDT.dungeonList[dungeonIndex] ~= nil then shipped[dungeonIndex] = true end
  end
  for _, fieldName in ipairs(dungeonDataFields) do
    local source = data[fieldName]
    local target = MDT[fieldName]
    assert(type(source) == "table", "Missing dungeon data field: "..fieldName)
    assert(type(target) == "table", "Missing MythicDungeonTools data field: "..fieldName)
    for key, value in pairs(source) do
      local dungeonIndex = fieldName == "zoneIdToDungeonIdx" and value or key
      if not shipped[dungeonIndex] then target[key] = value end
    end
  end

  for dungeonIndex, name in pairs(data.dungeonList) do
    if not shipped[dungeonIndex] then MDT.dungeonList[dungeonIndex] = MDT.L[name] end
  end
  for dungeonIndex, info in pairs(data.mapInfo) do
    if not shipped[dungeonIndex] and type(info) == "table" and type(info.shortName) == "string" then
      info.shortName = MDT.L[info.shortName]
    end
  end
  for dungeonIndex, sublevels in pairs(data.dungeonSubLevels) do
    if not shipped[dungeonIndex] then
      for sublevel, name in pairs(sublevels) do sublevels[sublevel] = MDT.L[name] end
    end
  end

  if seasons == nil then return end
  assert(type(seasons) == "table", "Dungeon seasons must be a table")
  for _, season in ipairs(seasons) do
    assert(type(season) == "table" and type(season.name) == "string" and type(season.dungeons) == "table", "Invalid dungeon season")
    table.insert(MDT.seasonList, MDT.L[season.name])
    table.insert(MDT.dungeonSelectionToIndex, season.dungeons)
  end
end

function MDT:AttachCoreAPI()
  API:AttachUI({
    ShowInterface = function(...) return MDT:ShowInterface(...) end,
    HandleSlashCommand = function(...) return MDT:HandleSlashCommand(...) end,
    HandleChatLink = function(...) return MDT:HandleChatLink(...) end,
    OnCommReceived = function(...) return MDT.commsObject:OnCommReceived(...) end,
    GetEnemyForces = function(...) return MDT:GetEnemyForces(...) end,
    GetDungeonName = function(...) return MDT:GetDungeonName(...) end,
    GetDungeonSublevels = function(...) return MDT:GetDungeonSublevels(...) end,
    OnMinimapVisibilityChanged = function() MDT:Settings_Refresh() end,
    GetShareableRoutes = function() return MDT:API_GetShareableRoutes() end,
    ExportRoutes = function(...) return MDT:API_ExportRoutes(...) end,
    DecodeRoutes = function(...) return MDT:API_DecodeRoutes(...) end,
    AreRouteStringsEqual = function(...) return MDT:API_AreRouteStringsEqual(...) end,
    ImportRoutes = function(...) return MDT:API_ImportRoutes(...) end,
  }, pluginAPI)
end
