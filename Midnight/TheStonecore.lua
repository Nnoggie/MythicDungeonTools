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
  [0] = "TheStoneCore",
  [1] = "TheStoneCore1_",
}

MDT.dungeonSubLevels[dungeonIndex] = {
  [1] = L["TheStonecore"],
}

MDT.dungeonTotalCount[dungeonIndex] = { normal = 0 }

MDT.mapPOIs[dungeonIndex] = {
  [1] = {
    [1] = {
      ["type"] = "dungeonEntrance",
      ["x"] = 455.1,
      ["y"] = -536.1,
      ["sizeMult"] = 1.2,
    },
  },
};

MDT.dungeonEnemies[dungeonIndex] = {};
