local _, MDT = ...
local L = MDT.L
local dungeonIndex = 33
MDT.dungeonList[dungeonIndex] = L["SanguineDepths"]
MDT.mapInfo[dungeonIndex] = {
  teleportId = 354469,
  shortName = L["sanguineDepthsShortName"],
  englishName = "Sanguine Depths",
  mapID = 380
};

MDT:RegisterDungeonLocation(dungeonIndex, {
  zoneIds = { 1675, 1676 },
})

MDT.dungeonMaps[dungeonIndex] = {
  [0] = "",
  [1] = {}, -- no map yet
}

MDT.dungeonSubLevels[dungeonIndex] = {
  [1] = L["SanguineDepths"],
}

MDT.dungeonTotalCount[dungeonIndex] = { normal = 0 }

MDT.mapPOIs[dungeonIndex] = {};

MDT.dungeonEnemies[dungeonIndex] = {};
