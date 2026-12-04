local _, MDT = ...
local L = MDT.L
local dungeonIndex = 41
MDT.dungeonList[dungeonIndex] = L["IronDocks"]
MDT.mapInfo[dungeonIndex] = {
  teleportId = 159896,
  shortName = L["ironDocksShortName"],
  englishName = "Iron Docks",
  mapID = 169
};

MDT:RegisterDungeonLocation(dungeonIndex, {
  zoneIds = { 595 },
})

MDT.dungeonMaps[dungeonIndex] = {
  [0] = "",
  [1] = {}, -- no map yet
}

MDT.dungeonSubLevels[dungeonIndex] = {
  [1] = L["IronDocks"],
}

MDT.dungeonTotalCount[dungeonIndex] = { normal = 0 }

MDT.mapPOIs[dungeonIndex] = {};

MDT.dungeonEnemies[dungeonIndex] = {};
