local _, MDT = ...
local L = MDT.L
local dungeonIndex = 171
MDT.dungeonList[dungeonIndex] = L["TheStonecore"]
MDT.mapInfo[dungeonIndex] = {
  shortName = L["stonecoreShortName"],
  englishName = "The Stonecore"
};

MDT:RegisterDungeonLocation(dungeonIndex, {
  zoneIds = {},
})

MDT.dungeonMaps[dungeonIndex] = {
  [0] = "",
  [1] = {}, -- no map yet
}

MDT.dungeonSubLevels[dungeonIndex] = {
  [1] = L["TheStonecore"],
}

MDT.dungeonTotalCount[dungeonIndex] = { normal = 0 }

MDT.mapPOIs[dungeonIndex] = {};

MDT.dungeonEnemies[dungeonIndex] = {};
