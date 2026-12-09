-- Individual guide steps render only current-step facts: no repeated
-- Materials-to-Max summary and no numeric yellow/green/grey ladder.
local function read(path)
    local file = assert(io.open(path, "rb"))
    local text = file:read("*a")
    file:close()
    return text
end
local function check(cond, msg) if not cond then error("CHECK FAILED: " .. msg, 2) end end

local bw = read("UI/BookWindow.lua")
local s = assert(bw:find("-- BEGIN MATERIAL ENTRIES", 1, true))
local e = assert(bw:find("-- END MATERIAL ENTRIES", s, true))
RGXProf = { BookWindow = {} }
assert(loadstring(bw:sub(s, e - 1)))()
local Build = RGXProf.BookWindow.BuildMaterialEntries

local a = assert(bw:find("RenderDetail = function(self)", 1, true))
local b = assert(bw:find("-- Click on the Where card", a, true))
local body = bw:sub(a, b - 1)
check(not body:find("GetRemainingMaterialsSummary", 1, true), "step pages never calculate route-wide materials")
check(not body:find("MATS_TO_MAX_SUMMARY", 1, true), "step pages never format a to-max summary")
check(not body:find("LADDER_LABEL", 1, true), "step pages never format the numeric color ladder")

local function widget()
    local w = { text = "", shown = true }
    function w:SetText(t) self.text = t end
    function w:GetText() return self.text end
    function w:SetTexture() end
    function w:SetTextColor() end
    function w:SetMinMaxValues() end
    function w:SetValue() end
    function w:Show() self.shown = true end
    function w:Hide() self.shown = false end
    return w
end

local function newDetail()
    local detail = {
        icon = widget(), title = widget(), stat = widget(), statLabel = widget(),
        instruct = widget(), ladder = widget(), meta = widget(), stepBar = widget(),
        barCaption = widget(), locHeader = widget(), locCoords = widget(),
        locAction = widget(), locHit = widget(), notesCard = widget(), notes = widget(),
        canvas = widget(), materials = {},
    }
    for i = 1, 8 do
        local row = { icon = widget(), name = widget(), count = widget(), shown = false }
        function row:Show() self.shown = true end
        function row:Hide() self.shown = false end
        detail.materials[i] = row
    end
    detail.ladder:SetText("Skill-ups 55 75 95")
    detail.materials[3].name:SetText("stale summary")
    detail.materials[3].shown = true
    return detail
end

local skill = 50
local step = {
    name = "Test Recipe", minSkill = 1, maxSkill = 100, spellID = 123,
    source = "trainer", colors = { y = 50, g = 80, r = 100 },
}
local reagents = {
    { itemID = 11, name = "Cloth", requiredCount = 4, onHandCount = 10, countKnown = true },
    { itemID = 12, name = "Thread", requiredCount = 2, onHandCount = 1, countKnown = true },
}

RGXProf = {
    BookWindow = { BuildMaterialEntries = Build },
    BrandHex = { accent = "" },
    L = setmetatable({}, { __index = function(_, k) return k end }),
    currentExpansion = { paths = { [171] = { [1] = step } } },
    WowAPI = {
        GetItemLinkAndIconOrSpell = function() return { icon = nil } end,
        GetPlayer = function() return { faction = "Alliance" } end,
    },
    DataManager = {
        GetEstimatedCrafts = function() return 3 end,
        GetRecipeKnowledge = function() return true end,
        GetReagentListWithDetails = function() return reagents end,
        GetRemainingMaterialsSummary = function() error("route summary must not be calculated") end,
        GetVendors = function() return {} end,
        GetTrainers = function() return {} end,
        GetProfessionTrainers = function() return {} end,
    },
}

local env = setmetatable({
    SelectedPage = function() return 1 end,
    LiveSkill = function() return skill end,
    Text = function() return "" end,
    C = function() return "" end,
    Dim = function() return "" end,
    Instruct = function() return "" end,
    BRAND_TEXT = { 1, 1, 1 },
    NearestNpc = function() return nil end,
    IsKeep = function() return false end,
    LayoutDetail = function() end,
}, { __index = _G })
local chunk = assert(loadstring(body, "RenderDetail"))
setfenv(chunk, env)
chunk()
local RenderDetail = env.RenderDetail
check(type(RenderDetail) == "function", "RenderDetail chunk loaded")

local self = { frame = { detail = newDetail() } }
function self:GetCurrentProfession() return 171 end
RenderDetail(self)
local detail = self.frame.detail
check(detail.ladder.text == "", "the numeric ladder is blank on a craft step")
check(detail.materials[1].need == 4 and detail.materials[1].have == 10, "current-step have/need counts remain")
check(detail.materials[1].count.text == "10/4", "covered reagent renders live counts")
check(detail.materials[2].count.text == "1/2", "short reagent renders live counts")
check(detail.materials[3].shown == false, "stale summary rows are hidden")
check(detail.materials[3].name.text ~= "stale summary" or detail.materials[3].shown == false,
    "no stale summary text remains visible")

skill = 150
self.frame.detail = newDetail()
RenderDetail(self)
check(self.frame.detail.stat.text == "OK", "completed steps still show their done state")
check(self.frame.detail.ladder.text == "", "completed steps have no ladder")

skill = 50
step.source = "gather"
self.frame.detail = newDetail()
RenderDetail(self)
check(self.frame.detail.statLabel.text == "STAT_POINTS", "gathering steps keep their points display")
step.source = "trainer"

reagents[1].countKnown = false
self.frame.detail = newDetail()
RenderDetail(self)
check(self.frame.detail.materials[1].count.text == "?/4", "unknown counts stay unknown, not zero")
reagents[1].countKnown = true

skill = nil
self.frame.detail = newDetail()
RenderDetail(self)
check(self.frame.detail.stat.text == "3", "unknown skill still uses the craft estimate without a route summary")

print("StepSimplification OK")
