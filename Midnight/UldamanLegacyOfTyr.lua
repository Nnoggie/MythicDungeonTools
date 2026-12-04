local _, MDT = ...
local addonName = MDT.AddonName
local L = MDT.L
local dungeonIndex = 51
MDT.dungeonList[dungeonIndex] = L["UldamanLegacyOfTyr"]
MDT.mapInfo[dungeonIndex] = {
  teleportId = 393222,
  shortName = L["uldamanShortName"],
  englishName = "Uldaman: Legacy of Tyr",
  mapID = 403
};

MDT:RegisterDungeonLocation(dungeonIndex, {
  zoneIds = { 2071, 2072 },
})

MDT.dungeonMaps[dungeonIndex] = {
  [0] = "",
  [1] = { customTextures = 'Interface\\AddOns\\'..addonName..'\\Midnight\\Textures\\Uldaman' },
}

MDT.dungeonSubLevels[dungeonIndex] = {
  [1] = L["UldamanLegacyOfTyr"],
}

MDT.dungeonTotalCount[dungeonIndex] = { normal = 0 }

MDT.mapPOIs[dungeonIndex] = {};

MDT.dungeonEnemies[dungeonIndex] = {};
