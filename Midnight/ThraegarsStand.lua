local _, MDT = ...
local L = MDT.L
local dungeonIndex = 170
MDT.dungeonList[dungeonIndex] = L["ThraegarsStand"]
MDT.mapInfo[dungeonIndex] = {
  shortName = L["ThraegarsStandShortName"],
  englishName = "Thraegar's Stand"
};

MDT:RegisterDungeonLocation(dungeonIndex, {
  zoneIds = {},
})

MDT.dungeonMaps[dungeonIndex] = {
  [0] = "",
  [1] = { customTextures = 'Interface\\AddOns\\'..MDT.AddonName..'\\Midnight\\Textures\\ThraegarsStand' }
}

MDT.dungeonSubLevels[dungeonIndex] = {
  [1] = L["ThraegarsStand"],
}

MDT.dungeonTotalCount[dungeonIndex] = { normal = 0 }

MDT.mapPOIs[dungeonIndex] = {};

MDT.dungeonEnemies[dungeonIndex] = {};
