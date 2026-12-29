local _, MDT = ...

MDT.changeLog = {
  {
    tag = "6.3.39",
    date = "2026-12-29",
    notes = {
      "The minimap button tooltip, key binding names and some chat messages are now translated again.",
    },
  },
  {
    tag = "6.3.38",
    date = "2026-12-16",
    notes = {
      "Updated Russian translation.",
    },
  },
  {
    tag = "6.3.37",
    date = "2026-12-14",
    notes = {
      "MDT now waits one second after the last zone or difficulty update before checking combat logging.",
      "In content selected for logging, MDT warns you when another addon tries to turn combat logging on or off.",
      "If another addon stops logging, MDT tries to restart it. When ArchonLogger is installed and loaded, MDT gives it the first chance to restart logging.",
    },
  },
}
