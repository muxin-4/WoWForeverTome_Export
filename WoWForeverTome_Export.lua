-- WoWForeverTome_Export (v1.0.0)
-- Type /wft in game to export your equipped gear, enchant IDs, and Fire Resistance
-- Paste the string at https://wowforevertome.com/addon for an instant Dec 9 Raid Audit.

local SLOTS = {
  {1, "Head"}, {2, "Neck"}, {3, "Shoulder"}, {15, "Back"},
  {5, "Chest"}, {9, "Wrist"}, {10, "Hands"}, {6, "Waist"},
  {7, "Legs"}, {8, "Feet"}, {11, "Finger1"}, {12, "Finger2"},
  {13, "Trinket1"}, {14, "Trinket2"}, {16, "MainHand"},
  {17, "OffHand"}, {18, "Ranged"}
}

local function sanitize(s)
  if not s then return "" end
  return string.gsub(tostring(s), "[|;~\n\r]", "")
end

local function buildExportString()
  local name = sanitize(UnitName("player") or "Unknown")
  local realm = sanitize(GetRealmName() or "Forever")
  local _, classFile = UnitClass("player")
  local level = UnitLevel("player") or 60
  local _, fireRes = UnitResistance("player", 2)
  fireRes = fireRes or 0

  local parts = {
    "WFT1",
    name .. "@" .. realm,
    sanitize(classFile or "WARRIOR"),
    tostring(level),
    "FR=" .. tostring(fireRes)
  }

  local gearList = {}
  for _, info in ipairs(SLOTS) do
    local slotId, slotName = info[1], info[2]
    local link = GetInventoryItemLink("player", slotId)
    if link then
      local itemId, enchantId = string.match(link, "item:(%d+):(%d*)")
      itemId = tonumber(itemId) or 0
      enchantId = tonumber(enchantId) or 0
      local itemName, _, quality, ilvl = GetItemInfo(link)
      ilvl = ilvl or 0
      quality = quality or 1
      itemName = sanitize(itemName or ("Item#" .. itemId))
      table.insert(gearList, slotName .. "~" .. itemId .. "~" .. enchantId .. "~" .. ilvl .. "~" .. quality .. "~" .. itemName)
    else
      table.insert(gearList, slotName .. "~0~0~0~0~Empty")
    end
  end

  table.insert(parts, table.concat(gearList, ";"))
  return table.concat(parts, "|")
end

local frame
local function showExportFrame(text)
  if not frame then
    frame = CreateFrame("Frame", "WFTExportFrame", UIParent, "BasicFrameTemplateWithInset")
    frame:SetSize(520, 260)
    frame:SetPoint("CENTER")
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    frame.title:SetPoint("LEFT", frame.TitleBg, "LEFT", 8, 0)
    frame.title:SetText("WoW Forever Tome Export — Copy & paste at wowforevertome.com/addon")

    local scroll = CreateFrame("ScrollFrame", nil, frame, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 14, -34)
    scroll:SetPoint("BOTTOMRIGHT", -34, 14)

    local edit = CreateFrame("EditBox", nil, scroll)
    edit:SetMultiLine(true)
    edit:SetFontObject(ChatFontNormal)
    edit:SetWidth(460)
    edit:SetAutoFocus(true)
    edit:SetScript("OnEscapePressed", function() frame:Hide() end)
    scroll:SetScrollChild(edit)
    frame.edit = edit
  end

  frame.edit:SetText(text)
  frame.edit:HighlightText()
  frame:Show()
end

SLASH_WFT1 = "/wft"
SlashCmdList["WFT"] = function()
  local str = buildExportString()
  showExportFrame(str)
  print("|cffd4a853[WoW Forever Tome]|r Export ready! Press Ctrl+C and paste at wowforevertome.com/addon")
end
