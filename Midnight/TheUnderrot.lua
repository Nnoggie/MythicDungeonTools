local _, MDT = ...
local L = MDT.L
local dungeonIndex = 22
MDT.dungeonList[dungeonIndex] = L["TheUnderrot"]
MDT.mapInfo[dungeonIndex] = {
  viewportPositionOverrides =
  {
    [1] = {
      zoomScale = 1.2999999523163,
      horizontalPan = 140.28178402377,
      verticalPan = 46.130299439931,
    },
  },
  teleportId = 410074,
  shortName = L["underrotShortName"],
  englishName = "The Underrot",
  mapID = 251
};

MDT:RegisterDungeonLocation(dungeonIndex, {
  zoneIds = { 1041, 1042 },
})

MDT.dungeonMaps[dungeonIndex] = {
  [0] = "UnderrotExterior",
  [1] = "UnderrotExterior",
}

MDT.dungeonSubLevels[dungeonIndex] = {
  [1] = L["TheUnderrot"],
}

MDT.dungeonTotalCount[dungeonIndex] = { normal = 550 }

MDT.mapPOIs[dungeonIndex] = {
  [1] = {
    [1] = {
      ["template"] = "MapLinkPinTemplate",
      ["type"] = "tuSkip",
      ["x"] = 467.89305691257,
      ["y"] = -289.02272233371,
    },
    [2] = {
      ["type"] = "dungeonEntrance",
      ["x"] = 383.8,
      ["y"] = -509.7,
      ["sizeMult"] = 1.05,
    },
  },
};

MDT.dungeonEnemies[dungeonIndex] = {
  [1] = {
    ["name"] = "Underrot Tick",
    ["id"] = 131402,
    ["count"] = 1,
    ["health"] = 1333170,
    ["scale"] = 0.6,
    ["displayId"] = 81808,
    ["creatureType"] = "Beast",
    ["level"] = 90,
    ["characteristics"] = {
      ["Fear"] = true,
      ["Imprison"] = true,
      ["Incapacitate"] = true,
      ["Polymorph"] = true,
      ["Root"] = true,
      ["Sap"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
      [278637] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 371.574892,
        ["y"] = -454.441144,
        ["g"] = 1,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [2] = {
        ["x"] = 378.714892,
        ["y"] = -454.441144,
        ["g"] = 1,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [3] = {
        ["x"] = 368.004892,
        ["y"] = -460.624565,
        ["g"] = 1,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [4] = {
        ["x"] = 375.144892,
        ["y"] = -460.624565,
        ["g"] = 1,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [5] = {
        ["x"] = 364.434892,
        ["y"] = -454.441144,
        ["g"] = 1,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [6] = {
        ["x"] = 404.241854,
        ["y"] = -426.36261,
        ["g"] = 3,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [7] = {
        ["x"] = 407.811854,
        ["y"] = -432.546031,
        ["g"] = 3,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [8] = {
        ["x"] = 411.381854,
        ["y"] = -426.36261,
        ["g"] = 3,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [9] = {
        ["x"] = 414.951854,
        ["y"] = -432.546031,
        ["g"] = 3,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [10] = {
        ["x"] = 418.521854,
        ["y"] = -426.36261,
        ["g"] = 3,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [11] = {
        ["x"] = 486.695587,
        ["y"] = -314.356086,
        ["g"] = 13,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [12] = {
        ["x"] = 491.240358,
        ["y"] = -308.657123,
        ["g"] = 13,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [13] = {
        ["x"] = 501.452365,
        ["y"] = -321.462576,
        ["g"] = 13,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [14] = {
        ["x"] = 503.074375,
        ["y"] = -314.356086,
        ["g"] = 13,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [15] = {
        ["x"] = 488.317597,
        ["y"] = -321.462576,
        ["g"] = 13,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [16] = {
        ["x"] = 494.884981,
        ["y"] = -324.625262,
        ["g"] = 13,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
      [17] = {
        ["x"] = 498.529604,
        ["y"] = -308.657123,
        ["g"] = 13,
        ["sublevel"] = 1,
        ["scale"] = 1.417,
      },
    },
  },
  [2] = {
    ["name"] = "Chosen Blood Matron",
    ["id"] = 131436,
    ["count"] = 25,
    ["health"] = 11331941,
    ["scale"] = 1.2,
    ["stealthDetect"] = true,
    ["displayId"] = 85816,
    ["creatureType"] = "Humanoid",
    ["level"] = 91,
    ["characteristics"] = {
      ["Taunt"] = true,
    },
    ["spells"] = {
      [265015] = {
      },
      [265016] = {
      },
      [1327591] = {
      },
      [1332576] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 358.330003,
        ["y"] = -357.75685,
        ["g"] = 6,
        ["sublevel"] = 1,
        ["scale"] = 1.25,
        ["patrol"] = {
          [1] = {
            ["x"] = 350.868795,
            ["y"] = -376.291608,
          },
          [2] = {
            ["x"] = 351.557791,
            ["y"] = -387.398855,
          },
          [3] = {
            ["x"] = 358.079543,
            ["y"] = -403.703225,
          },
          [4] = {
            ["x"] = 351.557791,
            ["y"] = -387.398855,
          },
          [5] = {
            ["x"] = 350.868795,
            ["y"] = -376.291608,
          },
          [6] = {
            ["x"] = 354.818667,
            ["y"] = -363.05104,
          },
          [7] = {
            ["x"] = 358.514331,
            ["y"] = -346.964102,
          },
          [8] = {
            ["x"] = 354.818667,
            ["y"] = -363.05104,
          },
        },
      },
      [2] = {
        ["x"] = 410.60037,
        ["y"] = -394.730999,
        ["g"] = 9,
        ["sublevel"] = 1,
        ["scale"] = 1.25,
        ["patrol"] = {
          [1] = {
            ["x"] = 410.60037,
            ["y"] = -394.730999,
          },
          [2] = {
            ["x"] = 400.963988,
            ["y"] = -402.003721,
          },
          [3] = {
            ["x"] = 393.691274,
            ["y"] = -412.185534,
          },
          [4] = {
            ["x"] = 400.963988,
            ["y"] = -402.003721,
          },
          [5] = {
            ["x"] = 410.60037,
            ["y"] = -394.730999,
          },
          [6] = {
            ["x"] = 418.41853,
            ["y"] = -383.821904,
          },
          [7] = {
            ["x"] = 418.600351,
            ["y"] = -370.912814,
          },
          [8] = {
            ["x"] = 418.41853,
            ["y"] = -383.821904,
          },
        },
      },
    },
  },
  [3] = {
    ["name"] = "Fetid Maggot",
    ["id"] = 130909,
    ["count"] = 5,
    ["health"] = 6665848,
    ["scale"] = 1,
    ["displayId"] = 88361,
    ["creatureType"] = "Beast",
    ["level"] = 90,
    ["characteristics"] = {
      ["Disorient"] = true,
      ["Fear"] = true,
      ["Imprison"] = true,
      ["Incapacitate"] = true,
      ["Polymorph"] = true,
      ["Root"] = true,
      ["Sap"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
    },
    ["clones"] = {
      [1] = {
        ["x"] = 396.635885,
        ["y"] = -458.969063,
        ["g"] = 2,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [2] = {
        ["x"] = 494.884981,
        ["y"] = -316.225262,
        ["g"] = 13,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [3] = {
        ["x"] = 490.438644,
        ["y"] = -361.766228,
        ["g"] = 14,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [4] = {
        ["x"] = 600.382172,
        ["y"] = -267.551466,
        ["g"] = 24,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [5] = {
        ["x"] = 636.900866,
        ["y"] = -309.390186,
        ["g"] = 29,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [6] = {
        ["x"] = 618.311779,
        ["y"] = -340.819508,
        ["g"] = 32,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
        ["patrol"] = {
          [1] = {
            ["x"] = 582.122825,
            ["y"] = -345.884119,
          },
          [2] = {
            ["x"] = 600.687181,
            ["y"] = -346.402933,
          },
          [3] = {
            ["x"] = 622.252171,
            ["y"] = -337.690154,
          },
          [4] = {
            ["x"] = 600.687181,
            ["y"] = -346.402933,
          },
        },
        ["patrolEstimated"] = true,
      },
    },
  },
  [4] = {
    ["name"] = "Fanatical Headhunter",
    ["id"] = 133663,
    ["count"] = 5,
    ["health"] = 6665848,
    ["scale"] = 1,
    ["displayId"] = 79499,
    ["creatureType"] = "Humanoid",
    ["level"] = 90,
    ["characteristics"] = {
      ["Disorient"] = true,
      ["Fear"] = true,
      ["Imprison"] = true,
      ["Incapacitate"] = true,
      ["Root"] = true,
      ["Sap"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
      [265376] = {
      },
      [1327764] = {
        ["enrage"] = true,
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 383.929496,
        ["y"] = -409.51093,
        ["g"] = 4,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [2] = {
        ["x"] = 375.789181,
        ["y"] = -426.951099,
        ["g"] = 5,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [3] = {
        ["x"] = 385.449181,
        ["y"] = -426.951099,
        ["g"] = 5,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [4] = {
        ["x"] = 363.160003,
        ["y"] = -347.729488,
        ["g"] = 6,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [5] = {
        ["x"] = 347.79907,
        ["y"] = -338.918709,
        ["g"] = 7,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [6] = {
        ["x"] = 357.45907,
        ["y"] = -338.918709,
        ["g"] = 7,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [7] = {
        ["x"] = 415.43037,
        ["y"] = -404.758361,
        ["g"] = 9,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [8] = {
        ["x"] = 426.248746,
        ["y"] = -367.255805,
        ["g"] = 10,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [9] = {
        ["x"] = 426.69015,
        ["y"] = -347.426857,
        ["g"] = 11,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
    },
  },
  [5] = {
    ["name"] = "Devout Blood Priest",
    ["id"] = 131492,
    ["count"] = 7,
    ["health"] = 5999263,
    ["scale"] = 1,
    ["displayId"] = 75861,
    ["creatureType"] = "Humanoid",
    ["level"] = 90,
    ["characteristics"] = {
      ["Disorient"] = true,
      ["Fear"] = true,
      ["Incapacitate"] = true,
      ["Polymorph"] = true,
      ["Root"] = true,
      ["Sap"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
      [1327681] = {
        ["interruptible"] = true,
      },
      [1327711] = {
        ["interruptible"] = true,
        ["magic"] = true,
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 380.619181,
        ["y"] = -418.585293,
        ["g"] = 5,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [2] = {
        ["x"] = 353.500003,
        ["y"] = -347.729488,
        ["g"] = 6,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [3] = {
        ["x"] = 363.663612,
        ["y"] = -327.443458,
        ["g"] = 8,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [4] = {
        ["x"] = 405.77037,
        ["y"] = -404.758361,
        ["g"] = 9,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [5] = {
        ["x"] = 436.35015,
        ["y"] = -347.426857,
        ["g"] = 11,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
    },
  },
  [6] = {
    ["name"] = "Befouled Spirit",
    ["id"] = 133685,
    ["count"] = 40,
    ["health"] = 12665111,
    ["scale"] = 1.4,
    ["stealthDetect"] = true,
    ["displayId"] = 80852,
    ["creatureType"] = "Aberration",
    ["level"] = 91,
    ["characteristics"] = {
      ["Taunt"] = true,
    },
    ["spells"] = {
      [265568] = {
      },
      [1327641] = {
      },
      [1327669] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 352.62907,
        ["y"] = -328.891346,
        ["g"] = 7,
        ["sublevel"] = 1,
        ["scale"] = 1.071,
      },
      [2] = {
        ["x"] = 431.52015,
        ["y"] = -357.454219,
        ["g"] = 11,
        ["sublevel"] = 1,
        ["scale"] = 1.071,
      },
    },
  },
  [7] = {
    ["name"] = "Feral Bloodswarmer",
    ["id"] = 133835,
    ["count"] = 7,
    ["health"] = 6132580,
    ["scale"] = 1,
    ["displayId"] = 76653,
    ["creatureType"] = "Beast",
    ["level"] = 90,
    ["characteristics"] = {
      ["Disorient"] = true,
      ["Fear"] = true,
      ["Incapacitate"] = true,
      ["Polymorph"] = true,
      ["Root"] = true,
      ["Sap"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
      [266106] = {
        ["interruptible"] = true,
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 485.608644,
        ["y"] = -353.400422,
        ["g"] = 14,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [2] = {
        ["x"] = 495.268644,
        ["y"] = -353.400422,
        ["g"] = 14,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [3] = {
        ["x"] = 579.996002,
        ["y"] = -298.828528,
        ["g"] = 22,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [4] = {
        ["x"] = 620.554011,
        ["y"] = -282.679419,
        ["g"] = 26,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [5] = {
        ["x"] = 633.924964,
        ["y"] = -284.771144,
        ["g"] = 28,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [6] = {
        ["x"] = 607.165495,
        ["y"] = -334.880692,
        ["g"] = 33,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [7] = {
        ["x"] = 594.389149,
        ["y"] = -327.223291,
        ["g"] = 34,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [8] = {
        ["x"] = 652.499996,
        ["y"] = -169.559133,
        ["g"] = 41,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [9] = {
        ["x"] = 643.444068,
        ["y"] = -151.532882,
        ["g"] = 42,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [10] = {
        ["x"] = 637.592938,
        ["y"] = -144.511525,
        ["g"] = 43,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [11] = {
        ["x"] = 622,
        ["y"] = -139,
        ["g"] = 44,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
    },
  },
  [8] = {
    ["name"] = "Living Rot",
    ["id"] = 133852,
    ["count"] = 5,
    ["health"] = 6665848,
    ["scale"] = 1,
    ["displayId"] = 83311,
    ["creatureType"] = "Aberration",
    ["level"] = 90,
    ["characteristics"] = {
      ["Banish"] = true,
      ["Disorient"] = true,
      ["Fear"] = true,
      ["Incapacitate"] = true,
      ["Root"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
      [265668] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 563.676924,
        ["y"] = -363.49,
        ["g"] = 16,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [2] = {
        ["x"] = 552.805901,
        ["y"] = -349.97567,
        ["g"] = 17,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [3] = {
        ["x"] = 520.354297,
        ["y"] = -333.959636,
        ["g"] = 18,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [4] = {
        ["x"] = 531.998238,
        ["y"] = -334.560892,
        ["g"] = 19,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [5] = {
        ["x"] = 531.998238,
        ["y"] = -324.900892,
        ["g"] = 19,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [6] = {
        ["x"] = 574.761381,
        ["y"] = -310.349489,
        ["g"] = 21,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [7] = {
        ["x"] = 591.899613,
        ["y"] = -286.426407,
        ["g"] = 23,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [8] = {
        ["x"] = 610.241395,
        ["y"] = -280.39005,
        ["g"] = 25,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [9] = {
        ["x"] = 636.900866,
        ["y"] = -299.730186,
        ["g"] = 29,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [10] = {
        ["x"] = 633.125344,
        ["y"] = -318.979916,
        ["g"] = 30,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [11] = {
        ["x"] = 619.770878,
        ["y"] = -324.530401,
        ["g"] = 31,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [12] = {
        ["x"] = 580.144385,
        ["y"] = -337.566627,
        ["g"] = 36,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
    },
  },
  [9] = {
    ["name"] = "Diseased Lasher",
    ["id"] = 133870,
    ["count"] = 20,
    ["health"] = 9998772,
    ["scale"] = 1,
    ["displayId"] = 80467,
    ["creatureType"] = "Elemental",
    ["level"] = 91,
    ["characteristics"] = {
      ["Banish"] = true,
      ["Disorient"] = true,
      ["Fear"] = true,
      ["Incapacitate"] = true,
      ["Root"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
      [1327927] = {
        ["disease"] = true,
      },
      [1327968] = {
        ["disease"] = true,
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 517.15582,
        ["y"] = -360.130911,
        ["g"] = 15,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
        ["patrol"] = {
          [1] = {
            ["x"] = 521.16272,
            ["y"] = -370.395479,
          },
          [2] = {
            ["x"] = 516.071047,
            ["y"] = -343.23138,
          },
          [3] = {
            ["x"] = 521.16272,
            ["y"] = -370.395479,
          },
          [4] = {
            ["x"] = 545.412743,
            ["y"] = -375.395488,
          },
        },
      },
      [2] = {
        ["x"] = 552.805901,
        ["y"] = -361.10567,
        ["g"] = 17,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
      },
      [3] = {
        ["x"] = 564.902158,
        ["y"] = -317.958759,
        ["g"] = 20,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
      },
      [4] = {
        ["x"] = 628.319385,
        ["y"] = -272.344318,
        ["g"] = 27,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
      },
      [5] = {
        ["x"] = 596.648943,
        ["y"] = -338.523183,
        ["g"] = 35,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
      },
    },
  },
  [10] = {
    ["name"] = "Reanimated Chillbone",
    ["id"] = 133836,
    ["count"] = 5,
    ["health"] = 6665848,
    ["scale"] = 1,
    ["displayId"] = 88121,
    ["creatureType"] = "Undead",
    ["level"] = 90,
    ["characteristics"] = {
      ["Control Undead"] = true,
      ["Disorient"] = true,
      ["Incapacitate"] = true,
      ["Root"] = true,
      ["Shackle Undead"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
    },
    ["clones"] = {
      [1] = {
        ["x"] = 650.318123,
        ["y"] = -229.219622,
        ["g"] = 38,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [2] = {
        ["x"] = 650.621203,
        ["y"] = -248.533975,
        ["g"] = 39,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [3] = {
        ["x"] = 650.621203,
        ["y"] = -238.873975,
        ["g"] = 39,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [4] = {
        ["x"] = 647.349097,
        ["y"] = -161.387879,
        ["g"] = 40,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [5] = {
        ["x"] = 628.029097,
        ["y"] = -161.387879,
        ["g"] = 40,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [6] = {
        ["x"] = 642.519097,
        ["y"] = -169.753684,
        ["g"] = 40,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [7] = {
        ["x"] = 637.689097,
        ["y"] = -161.387879,
        ["g"] = 40,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [8] = {
        ["x"] = 469.313192,
        ["y"] = -199.215254,
        ["g"] = 48,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [9] = {
        ["x"] = 478.973192,
        ["y"] = -199.215254,
        ["g"] = 48,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [10] = {
        ["x"] = 461.967784,
        ["y"] = -205.488262,
        ["g"] = 49,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [11] = {
        ["x"] = 461.967784,
        ["y"] = -215.148262,
        ["g"] = 49,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [12] = {
        ["x"] = 436.338733,
        ["y"] = -132.397459,
        ["g"] = 58,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [13] = {
        ["x"] = 449.578794,
        ["y"] = -126.635316,
        ["g"] = 60,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [14] = {
        ["x"] = 444.409178,
        ["y"] = -111.722985,
        ["g"] = 59,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [15] = {
        ["x"] = 434.749178,
        ["y"] = -111.722985,
        ["g"] = 59,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
    },
  },
  [11] = {
    ["name"] = "Fallen Deathspeaker",
    ["id"] = 134284,
    ["count"] = 7,
    ["health"] = 6332555,
    ["scale"] = 1,
    ["displayId"] = 85815,
    ["creatureType"] = "Undead",
    ["level"] = 90,
    ["characteristics"] = {
      ["Control Undead"] = true,
      ["Disorient"] = true,
      ["Incapacitate"] = true,
      ["Root"] = true,
      ["Shackle Undead"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
      [266265] = {
        ["magic"] = true,
      },
      [1328030] = {
        ["interruptible"] = true,
        ["magic"] = true,
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 650.318123,
        ["y"] = -219.559622,
        ["g"] = 38,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [2] = {
        ["x"] = 632.859097,
        ["y"] = -169.753684,
        ["g"] = 40,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
        ["patrol"] = {
          [1] = {
            ["x"] = 617.921529,
            ["y"] = -151.279221,
          },
          [2] = {
            ["x"] = 606.971088,
            ["y"] = -149.447347,
          },
          [3] = {
            ["x"] = 617.921529,
            ["y"] = -151.279221,
          },
          [4] = {
            ["x"] = 627.492936,
            ["y"] = -152.850646,
          },
          [5] = {
            ["x"] = 632.529023,
            ["y"] = -157.720472,
          },
          [6] = {
            ["x"] = 633.415122,
            ["y"] = -166.201487,
          },
          [7] = {
            ["x"] = 632.529023,
            ["y"] = -157.720472,
          },
          [8] = {
            ["x"] = 627.492936,
            ["y"] = -152.850646,
          },
        },
      },
      [3] = {
        ["x"] = 619.906896,
        ["y"] = -187.137486,
        ["g"] = 45,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [4] = {
        ["x"] = 566.697183,
        ["y"] = -153.139439,
        ["g"] = 46,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [5] = {
        ["x"] = 576.357183,
        ["y"] = -153.139439,
        ["g"] = 46,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [6] = {
        ["x"] = 444.415229,
        ["y"] = -200.482893,
        ["g"] = 51,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [7] = {
        ["x"] = 444.415229,
        ["y"] = -210.142893,
        ["g"] = 51,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
    },
  },
  [12] = {
    ["name"] = "Bloodsworn Defiler",
    ["id"] = 133912,
    ["count"] = 25,
    ["health"] = 9998772,
    ["scale"] = 1,
    ["displayId"] = 79182,
    ["creatureType"] = "Undead",
    ["level"] = 91,
    ["characteristics"] = {
      ["Taunt"] = true,
    },
    ["spells"] = {
      [1328049] = {
        ["curse"] = true,
      },
      [1331524] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 619.906896,
        ["y"] = -176.007486,
        ["g"] = 45,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
        ["patrol"] = {
          [1] = {
            ["x"] = 608.746481,
            ["y"] = -177.951307,
          },
          [2] = {
            ["x"] = 618.877274,
            ["y"] = -179.75905,
          },
          [3] = {
            ["x"] = 608.746481,
            ["y"] = -177.951307,
          },
          [4] = {
            ["x"] = 594.927436,
            ["y"] = -172.179117,
          },
        },
      },
      [2] = {
        ["x"] = 571.527183,
        ["y"] = -163.166801,
        ["g"] = 46,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
      },
      [3] = {
        ["x"] = 380.577552,
        ["y"] = -208.464336,
        ["g"] = 53,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
      },
      [4] = {
        ["x"] = 388.614962,
        ["y"] = -169.503888,
        ["g"] = 54,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
      },
      [5] = {
        ["x"] = 439.579178,
        ["y"] = -121.750347,
        ["g"] = 59,
        ["sublevel"] = 1,
        ["scale"] = 1.5,
      },
    },
  },
  [13] = {
    ["name"] = "Grotesque Horror",
    ["id"] = 138187,
    ["count"] = 5,
    ["health"] = 6999140,
    ["scale"] = 1,
    ["displayId"] = 84808,
    ["creatureType"] = "Aberration",
    ["level"] = 90,
    ["characteristics"] = {
      ["Banish"] = true,
      ["Disorient"] = true,
      ["Fear"] = true,
      ["Incapacitate"] = true,
      ["Mind Control"] = true,
      ["Root"] = true,
      ["Silence"] = true,
      ["Slow"] = true,
      ["Stun"] = true,
      ["Taunt"] = true,
    },
    ["spells"] = {
      [272180] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 396.256684,
        ["y"] = -156.088845,
        ["g"] = 55,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [2] = {
        ["x"] = 382.490043,
        ["y"] = -127.224679,
        ["g"] = 56,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [3] = {
        ["x"] = 416.931376,
        ["y"] = -94.06177,
        ["g"] = 61,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [4] = {
        ["x"] = 459.616207,
        ["y"] = -93.477075,
        ["g"] = 62,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [5] = {
        ["x"] = 485.344163,
        ["y"] = -104.125111,
        ["g"] = 63,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [6] = {
        ["x"] = 481.84892,
        ["y"] = -129.991686,
        ["g"] = 64,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
      [7] = {
        ["x"] = 323.046246,
        ["y"] = -108.70474,
        ["g"] = 66,
        ["sublevel"] = 1,
        ["scale"] = 1.15,
      },
    },
  },
  [14] = {
    ["name"] = "Faceless Corruptor",
    ["id"] = 138281,
    ["count"] = 30,
    ["health"] = 11998526,
    ["scale"] = 1.4,
    ["displayId"] = 84376,
    ["creatureType"] = "Humanoid",
    ["level"] = 91,
    ["characteristics"] = {
      ["Taunt"] = true,
    },
    ["spells"] = {
      [1328159] = {
      },
      [1328166] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 445.151702,
        ["y"] = -221.247709,
        ["g"] = 50,
        ["sublevel"] = 1,
        ["scale"] = 1.071,
      },
      [2] = {
        ["x"] = 439.99794,
        ["y"] = -190.267861,
        ["g"] = 52,
        ["sublevel"] = 1,
        ["scale"] = 1.071,
      },
      [3] = {
        ["x"] = 395.770318,
        ["y"] = -117.820149,
        ["g"] = 57,
        ["sublevel"] = 1,
        ["scale"] = 1.071,
        ["patrol"] = {
          [1] = {
            ["x"] = 387.035019,
            ["y"] = -129.053438,
          },
          [2] = {
            ["x"] = 386.466507,
            ["y"] = -141.637372,
          },
          [3] = {
            ["x"] = 387.035019,
            ["y"] = -129.053438,
          },
          [4] = {
            ["x"] = 398.355086,
            ["y"] = -104.506682,
          },
        },
      },
      [4] = {
        ["x"] = 314.196723,
        ["y"] = -115.453818,
        ["g"] = 65,
        ["sublevel"] = 1,
        ["scale"] = 1.071,
      },
      [5] = {
        ["x"] = 323.046246,
        ["y"] = -97.57474,
        ["g"] = 66,
        ["sublevel"] = 1,
        ["scale"] = 1.071,
      },
    },
  },
  [15] = {
    ["name"] = "Elder Leaxa",
    ["id"] = 131318,
    ["count"] = 0,
    ["health"] = 40014065,
    ["scale"] = 1,
    ["displayId"] = 82394,
    ["creatureType"] = "Humanoid",
    ["level"] = 92,
    ["isBoss"] = true,
    ["encounterID"] = 2157,
    ["instanceID"] = 1022,
    ["characteristics"] = {
      ["Taunt"] = true,
    },
    ["spells"] = {
      [260685] = {
      },
      [260879] = {
      },
      [260894] = {
      },
      [264603] = {
      },
      [264757] = {
      },
      [1328533] = {
      },
      [1328535] = {
      },
      [1328539] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 402.736073,
        ["y"] = -294.472139,
        ["g"] = 12,
        ["sublevel"] = 1,
      },
    },
  },
  [16] = {
    ["name"] = "Cragmaw the Infested",
    ["id"] = 131817,
    ["count"] = 0,
    ["health"] = 46694371,
    ["scale"] = 1,
    ["displayId"] = 78855,
    ["creatureType"] = "Beast",
    ["level"] = 92,
    ["isBoss"] = true,
    ["encounterID"] = 2131,
    ["instanceID"] = 1022,
    ["characteristics"] = {
      ["Taunt"] = true,
    },
    ["spells"] = {
      [260292] = {
      },
      [260312] = {
      },
      [260333] = {
      },
      [260334] = {
      },
      [260793] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 607.075892,
        ["y"] = -300.236737,
        ["g"] = 37,
        ["sublevel"] = 1,
      },
    },
  },
  [17] = {
    ["name"] = "Sporecaller Zancha",
    ["id"] = 131383,
    ["count"] = 0,
    ["health"] = 46665725,
    ["scale"] = 1,
    ["displayId"] = 81977,
    ["creatureType"] = "Undead",
    ["level"] = 92,
    ["isBoss"] = true,
    ["encounterID"] = 2130,
    ["instanceID"] = 1022,
    ["characteristics"] = {
      ["Taunt"] = true,
    },
    ["spells"] = {
      [259718] = {
      },
      [259720] = {
      },
      [259732] = {
      },
      [259830] = {
      },
      [272457] = {
      },
      [274213] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 544.450041,
        ["y"] = -159.877009,
        ["g"] = 47,
        ["sublevel"] = 1,
      },
    },
  },
  [18] = {
    ["name"] = "Unbound Abomination",
    ["id"] = 133007,
    ["count"] = 0,
    ["health"] = 92771462,
    ["scale"] = 1,
    ["displayId"] = 86632,
    ["creatureType"] = "Humanoid",
    ["level"] = 92,
    ["isBoss"] = true,
    ["encounterID"] = 2158,
    ["instanceID"] = 1022,
    ["characteristics"] = {
      ["Taunt"] = true,
    },
    ["spells"] = {
      [269185] = {
      },
      [269301] = {
        ["disease"] = true,
      },
      [269303] = {
      },
      [269843] = {
      },
      [1331889] = {
      },
    },
    ["clones"] = {
      [1] = {
        ["x"] = 304.957962,
        ["y"] = -93.048209,
        ["g"] = 67,
        ["sublevel"] = 1,
      },
    },
  },
};
