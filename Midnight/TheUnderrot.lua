local _, MDT = ...
local L = MDT.L
local dungeonIndex = 22
MDT.dungeonList[dungeonIndex] = L["TheUnderrot"]
MDT.mapInfo[dungeonIndex] = {
  teleportId = 410074,
  shortName = L["underrotShortName"],
  englishName = "The Underrot",
  mapID = 251
};

MDT:RegisterDungeonLocation(dungeonIndex, {
  zoneIds = { 1041, 1042 },
})

MDT.dungeonMaps[dungeonIndex] = {
  [0] = "",
  [1] = {}, -- no map yet
}

MDT.dungeonSubLevels[dungeonIndex] = {
  [1] = L["TheUnderrot"],
}

MDT.dungeonTotalCount[dungeonIndex] = { normal = 0 }

MDT.mapPOIs[dungeonIndex] = {};

MDT.dungeonEnemies[dungeonIndex] = {};
