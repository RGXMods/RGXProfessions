-- Run: lua5.1 tests/MaterialsSummary.test.lua   (from the repository root)
-- Checks the to-max materials summary: the pure totals, and which rows the Materials card shows.
local function check(cond, msg) if not cond then error("CHECK FAILED: " .. msg, 2) end end

-- SummarizeMats lives in Core/DataManager.lua; load only that function.
local dm = assert(io.open("Core/DataManager.lua", "r")):read("*a")
local a = assert(dm:find("function RGXProf.DataManager.SummarizeMats", 1, true))
local b = assert(dm:find("\n-- The \"to max\" totals", a, true))
RGXProf = { DataManager = {} }
assert(loadstring(dm:sub(a, b - 1)))()
local Summarize = RGXProf.DataManager.SummarizeMats

local have = { [1] = 10, [2] = 0, [3] = 4 }
local r = Summarize({ [1] = 6, [2] = 5, [3] = 4 }, function(id) return have[id] end)
check(r.items == 3 and r.needed == 15, "items and total needed")
check(r.missing == 5, "missing counts only the shortfall (item 2 short by 5, others covered), got " .. r.missing)
r = Summarize({ [1] = 20 }, function(id) return have[id] end)
check(r.missing == 10, "partially held item contributes its shortfall")
r = Summarize({}, function() return 0 end)
check(r.items == 0 and r.needed == 0 and r.missing == 0, "empty table")
r = Summarize({ [9] = 3 }, nil)
check(r.missing == 3, "no counter means nothing held")

-- BuildMaterialEntries lives in UI/BookWindow.lua between markers.
local bw = assert(io.open("UI/BookWindow.lua", "r")):read("*a")
local s = assert(bw:find("-- BEGIN MATERIAL ENTRIES", 1, true))
local e = assert(bw:find("-- END MATERIAL ENTRIES", s, true))
RGXProf = { BookWindow = {} }
assert(loadstring(bw:sub(s, e - 1)))()
local Build = RGXProf.BookWindow.BuildMaterialEntries

local function reagents(n) local t = {} for i = 1, n do t[i] = { itemID = i } end return t end
local e0 = Build(reagents(0))
check(#e0 == 1 and e0[1].kind == "empty", "no reagent data shows only the empty row")
local e3 = Build(reagents(3))
check(#e3 == 3 and e3[3].kind == "reagent", "3 current-step reagents, no route summary row")
local e7 = Build(reagents(7))
check(#e7 == 7 and e7[7].kind == "reagent", "7 reagents fit the card without a summary row")
local e10 = Build(reagents(10))
check(#e10 == 7 and e10[7].kind == "more" and e10[7].hidden == 4,
  "more than 7 reagents collapse to 6 plus a +4 more row, got " .. #e10)
for _, entries in ipairs({ e0, e3, e7, e10 }) do
  for _, entry in ipairs(entries) do
    check(entry.kind ~= "summary", "individual steps never render a to-max summary entry")
  end
end
check(e10[7].kind == "more" and e10[7].hidden == 4, "overflow row counts the hidden reagents (10 - 6)")
check(e10[8] == nil, "no summary row is appended after the overflow row")
local legacyArg = Build(reagents(3), true)
check(#legacyArg == 3 and legacyArg[4] == nil, "the retired summary argument cannot add a summary row")

print("MaterialsSummary test OK")
