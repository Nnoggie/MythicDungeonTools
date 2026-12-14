local _, MDT = ...

MDT.changeLog = {
  {
    tag = "6.3.37",
    date = "2026-12-14",
    notes = {
      "MDT now waits one second after the last zone or difficulty update before checking combat logging.",
      "In content selected for logging, MDT warns you when another addon tries to turn combat logging on or off.",
      "If another addon stops logging, MDT tries to restart it. When ArchonLogger is installed and loaded, MDT gives it the first chance to restart logging.",
    },
  },
  {
    tag = "6.3.36",
    date = "2026-12-14",
    notes = {
      "With Mythic+ logging enabled, MDT now starts logging when you enter a Mythic dungeon, even if you don't start a key.",
      "MDT no longer stops combat logs you or another addon started.",
      "Error reports from PTR, XPTR and Beta now show 'Test client' instead of a region.",
    },
  },
  {
    tag = "6.3.35",
    date = "2026-11-25",
    notes = {
      "The first time you open MDT, you can now pick its size: 85%, 100%, 120% or 140%.",
    },
  },
}
