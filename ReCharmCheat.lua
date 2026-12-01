script_name('ReCharm Cheat')
script_author('MonetError')
script_version('1.1')
script_description('ReCharm Cheat на Arizona RP Mobile. Активация по нажатию на водяной знак или командой /recharm')

local imgui    = require 'mimgui'
local ffi      = require 'ffi'
local encoding = require 'encoding'
encoding.default = 'CP1251'
local u8 = encoding.UTF8
local okIni, inicfg = pcall(require, 'inicfg')
OX = OX or {}
OX.WME = { active = false, x = 0, y = 0 }
do local okMem, m = pcall(require, 'memory'); OX.mem = okMem and m or nil end

local CFG_FILE = 'ReCharm-Menu.ini'
local DEFAULTS = {

    scale = 100, textScale = 100, rounding = 14, bgAlpha = 97,

    accR = 255, accG = 255, accB = 255,
    rainbow = false, rainbowSpeed = 30,

    wmShow = true,
    wmName = 'ReCharm', wmUser = '@MonetError', wmGame = 'Arizona Mobile',
    wmCorner = 0, wmMargin = 4, wmScale = 100, wmAlpha = 90,
    wmFps = false, wmTime = false, wmVersion = true,
    wmGlow = true, wmShine = true, wmPulse = true,

    fxAnim = true, fxGlow = true, fxLine = true, fxBorder = true,
}
for _, k in ipairs({ 'speedhack', 'jumphack', 'airbrake', 'silentaim', 'rapid', 'blockWeather', 'metkatp',
    'antimask', 'antifreeze', 'anticaptcha', 'espPBox', 'espPSkel', 'espPNick', 'espPTrace', 'espPDist',
    'espCBox', 'espCDist', 'espCStatus', 'espCName', 'light', 'twOn', 'spammer', 'carGod', 'carFuel',
    'carFastExit', 'carFly', 'carNoBike', 'carFastBrake', 'carSpeedhack', 'wmPing', 'spamInf',
    'cameraFov', 'cameraZoom', 'freeCam', 'camHideHud', 'camHideNicks', 'camBubbles', 'attachTrailer', 'renderRuda', 'renderDeer', 'renderGift',
    'noCJ', 'customRun', 'infRun', 'autoRun', 'clickWarp', 'renderTrash', 'renderStash', 'renderHighTree', 'renderApple', 'renderPlum', 'renderCoconut', 'renderGraffiti' }) do DEFAULTS[k] = false end
DEFAULTS.spamText = 'Hello'
for _, k in ipairs({ 'aimbot', 'wallbang', 'abWallCheck', 'abAlways', 'abHead' }) do DEFAULTS[k] = false end
DEFAULTS.abWallCheck, DEFAULTS.abHead = true, true
DEFAULTS.antiCol, DEFAULTS.fxTabAnim = false, true
DEFAULTS.cwConfirm = false
DEFAULTS.abPHead, DEFAULTS.abPChest, DEFAULTS.abPStomach, DEFAULTS.abPArms, DEFAULTS.abPLegs = true, false, false, false, false
DEFAULTS.saWallCheck, DEFAULTS.saCircle, DEFAULTS.saHead = true, true, true
OX = OX or {}
for _, k in ipairs({ 'wmBattery', 'wmIcons', 'wmColors', 'autoPlusC', 'autoScroll', 'noReload', 'antiFall', 'fakeSkills',
    'animCancel', 'antiCarskill', 'carAutoFlip', 'saFpsCircle', 'saPrintString', 'saMisses', 'saRemoveAmmo', 'saDouble', 'saTriple',
    'saIgnoreCars', 'saIgnoreObj' }) do DEFAULTS[k] = false end
for _, k in ipairs({ 'saLine', 'saUseWeaponDist' }) do DEFAULTS[k] = true end
for k, v in pairs({ saDistance = 500, saMissRatio = 3, saOffX = 0, saOffY = 0, asAmmo = 1, asDelay = 200 }) do DEFAULTS[k] = v end
for k, v in pairs({ saChance = 100, abFov = 30, abRange = 100, abSmooth = 40, wbRange = 100 }) do DEFAULTS[k] = v end
for k, v in pairs({ speedVal = 10, jumpVal = 10, gameTime = 12, gameWeather = 1, skinId = 0,
    saFov = 30, saRange = 100, rapidSpeed = 50, carSpeed = 200, carAccel = 50, spamDelay = 1000, spamCount = 10,
    cameraFovValue = 101, cameraZoomValue = 55, trailerRadius = 150, freeCamSpeed = 20, runSet = 1, camSens = 15, camSmooth = 50 }) do DEFAULTS[k] = v end
for _, k in ipairs({ 'bulletTracer', 'infOxygen', 'carTurn180', 'infNitro', 'waterRide' }) do DEFAULTS[k] = false end
for k, v in pairs({ btTime = 3, btWidth = 2, turnX = -1, turnY = -1,
    bulletTracerR = 255, bulletTracerG = 200, bulletTracerB = 60 }) do DEFAULTS[k] = v end
for k, c in pairs({ espPBox = { 255, 72, 72 }, espPSkel = { 255, 255, 255 }, espPNick = { 255, 255, 255 },
    espPTrace = { 60, 212, 255 }, espPDist = { 255, 222, 60 }, espCBox = { 72, 230, 120 }, espCDist = { 255, 222, 60 }, espCName = { 255, 255, 255 } }) do
    DEFAULTS[k .. 'R'], DEFAULTS[k .. 'G'], DEFAULTS[k .. 'B'] = c[1], c[2], c[3]
end
for _, k in ipairs({ 'gmWheels', 'streamChat', 'autoDrugs', 'autoLock', 'autoFill', 'autoDomkrat',
    'cjRun', 'armyLS', 'armySF', 'armyKPP', 'armyLamp', 'armyRoad' }) do DEFAULTS[k] = false end
DEFAULTS.scDist = true
DEFAULTS.scBold, DEFAULTS.scItalic, DEFAULTS.scBorder, DEFAULTS.scShadow = true, false, true, false
DEFAULTS.lowBatNotify = false
DEFAULTS.defaultWH, DEFAULTS.animSpeed = false, false
DEFAULTS.tabPos, DEFAULTS.subPos, DEFAULTS.fxOutline = 1, 3, true
for k, v in pairs({ whDist = 20000, whSize = 56, animSpeedVal = 2, airSpeedVal = 30 }) do DEFAULTS[k] = v end
for k, v in pairs({ scFontIdx = 1, scSpacing = 2, scAlpha = 100, lowBatLevel = 20 }) do DEFAULTS[k] = v end
for k, v in pairs({ scX = 62, scY = 48, scW = 340, scLines = 8, scFont = 10 }) do DEFAULTS[k] = v end
DEFAULTS.drugsCount = 3
DEFAULTS.fillTo = 100
DEFAULTS.notifHp, DEFAULTS.notifArmor, DEFAULTS.notifHunger, DEFAULTS.notifPayday = false, false, false, false
for k, v in pairs({ hpLevel = 30, armorLevel = 20, hungerCd = 60, paydayCd = 30 }) do DEFAULTS[k] = v end
for k, v in pairs({ fxBarStyle = 1, wmX = 40, wmY = 40 }) do DEFAULTS[k] = v end
for k, v in pairs({ atrX = -1, atrY = -1, cwX = -1, cwY = -1, abX = -1, abY = -1, flyX = -1, flyY = -1, sbX = -1, sbY = -1 }) do DEFAULTS[k] = v end
DEFAULTS.atrBox, DEFAULTS.wmSeconds = true, false
DEFAULTS.fxGearOutline = true
DEFAULTS.tabBar = 1
DEFAULTS.whSize = 56
local STR_KEYS = { wmName = true, wmUser = true, wmGame = true, spamText = true }

local function copy(t) local r = {} for k, v in pairs(t) do r[k] = v end return r end

local ini = { main = copy(DEFAULTS) }
if okIni then
    local ok, res = pcall(inicfg.load, { main = copy(DEFAULTS) }, CFG_FILE)
    if ok and res then ini = res end
end

local T = {}
for k, v in pairs(DEFAULTS) do
    local cur = ini.main and ini.main[k]
    if cur == nil then cur = v end
    if type(v) == 'boolean' then
        T[k] = imgui.new.bool(cur == true or cur == 'true')
    elseif type(v) == 'string' then
        T[k] = imgui.new.char[64](tostring(cur):sub(1, 60))
    else
        T[k] = imgui.new.int(tonumber(cur) or v)
    end
end

for _, k in ipairs({ 'wmName', 'wmUser', 'wmGame' }) do
    ffi.fill(T[k], 64)
    ffi.copy(T[k], DEFAULTS[k])
end

local function collect()
    local t = {}
    for k, v in pairs(T) do
        if STR_KEYS[k] then
            t[k] = (ffi.string(v):gsub('[;=\r\n]', ''))
        else
            t[k] = v[0]
        end
    end
    return t
end
local function serialize(t)
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = k end
    table.sort(keys)
    local p = {}
    for _, k in ipairs(keys) do p[#p + 1] = k .. '=' .. tostring(t[k]) end
    return table.concat(p, ';')
end
local lastSnap = serialize(collect())
local function saveCfg(force)
    if not okIni then return end
    local t = collect()
    local s = serialize(t)
    if force or s ~= lastSnap then
        ini.main = t
        pcall(inicfg.save, ini, CFG_FILE)
        lastSnap = s
    end
end
local function resetAll()
    for k, v in pairs(DEFAULTS) do
        if STR_KEYS[k] then
            ffi.fill(T[k], 64)
            ffi.copy(T[k], v)
        else
            T[k][0] = v
        end
    end
end

local V2, V4 = imgui.ImVec2, imgui.ImVec4
local WinState = imgui.new.bool(false)
local MP = {}
local K = 1.0
local UI = 1.0
local WS = 1.0
local GA = 1.0
local menuA = 0.0
local LIGHT = false

local function P(v) return v * UI end
local function clamp(x, a, b) return math.max(a, math.min(b, x)) end
local function lerp(a, b, t) return a + (b - a) * t end

local function msg(text)
    if sampAddChatMessage then
        sampAddChatMessage(u8:decode('{FFFFFF}[ReCharm] ' .. text), -1)
    end
end

local function hsv2rgb(h, s, v)
    local i = math.floor(h * 6)
    local f = h * 6 - i
    local p, q, t = v * (1 - s), v * (1 - f * s), v * (1 - (1 - f) * s)
    i = i % 6
    if i == 0 then return v, t, p
    elseif i == 1 then return q, v, p
    elseif i == 2 then return p, v, t
    elseif i == 3 then return p, q, v
    elseif i == 4 then return t, p, v
    else return v, p, q end
end

local ACC = { r = 1, g = 1, b = 1, lum = 1, on = { 0.04, 0.04, 0.05 } }
local function updateAccent()
    local r, g, b
    if T.rainbow[0] then
        r, g, b = hsv2rgb((os.clock() * T.rainbowSpeed[0] / 200) % 1, 0.75, 1)
    else
        r, g, b = T.accR[0] / 255, T.accG[0] / 255, T.accB[0] / 255
    end
    ACC.r, ACC.g, ACC.b = r, g, b
    ACC.lum = 0.299 * r + 0.587 * g + 0.114 * b
    ACC.on = ACC.lum > 0.55 and { 0.04, 0.04, 0.05 } or { 1, 1, 1 }
end

local function RAW(r, g, b, a)
    return imgui.ColorConvertFloat4ToU32(V4(r, g, b, (a or 1) * GA))
end
local function G(v) return LIGHT and (1 - v) or v end
local function U32(r, g, b, a)
    if LIGHT then r, g, b = 1 - r, 1 - g, 1 - b end
    return RAW(r, g, b, a)
end
local function AC(a) return RAW(ACC.r, ACC.g, ACC.b, a or 1) end
local function ONC(a) return RAW(ACC.on[1], ACC.on[2], ACC.on[3], a or 1) end

local function glow(dl, x1, y1, x2, y2, rounding, spread, strength)
    local steps = 9
    for i = steps, 1, -1 do
        local e = spread * i / steps
        dl:AddRectFilled(V2(x1 - e, y1 - e), V2(x2 + e, y2 + e), AC(strength), rounding + e)
    end
end

local function drawIcon(dl, cx, cy, r, pulse)
    local t = os.clock()
    dl:AddCircleFilled(V2(cx, cy), r, U32(0.02, 0.02, 0.025, 1), 40)
    local rot = pulse and (t * 1.2) or 0
    local n, steps = 12, 14
    local col = U32(1, 1, 1, 1)
    for i = 0, n - 1 do
        local base = rot + i * (2 * math.pi / n)
        local px, py
        for j = 0, steps do
            local u = j / steps
            local rad = r * (0.18 + 0.72 * u)
            local ang = base + u * 1.15
            local x, y = cx + math.cos(ang) * rad, cy + math.sin(ang) * rad
            if not px then dl:AddCircleFilled(V2(x, y), math.max(0.5, r * 0.025), col, 8) end
            if px then
                local w = r * (0.05 + 0.1 * math.sin(math.min(1, u * 1.1) * math.pi * 0.5))
                dl:AddLine(V2(px, py), V2(x, y), col, math.max(1, w))
                dl:AddCircleFilled(V2(x, y), math.max(0.5, w / 2), col, 10)
            end
            px, py = x, y
        end
    end
end

imgui.OnInitialize(function()
    local io = imgui.GetIO()
    io.IniFilename = nil
    local _, sh = getScreenResolution()
    K = clamp(sh / 800, 0.9, 2.0)

    local ranges = io.Fonts:GetGlyphRangesCyrillic()
    local cands = {}
    pcall(function() cands[#cands + 1] = getFolderPath(0x14) .. '\\segoeui.ttf' end)
    pcall(function() cands[#cands + 1] = getFolderPath(0x14) .. '\\arial.ttf' end)
    pcall(function() cands[#cands + 1] = getWorkingDirectory() .. '/resource/fonts/arial.ttf' end)
    pcall(function() cands[#cands + 1] = getWorkingDirectory() .. '/resource/fonts/trebucbd.ttf' end)
    cands[#cands + 1] = '/system/fonts/Roboto-Regular.ttf'
    cands[#cands + 1] = '/system/fonts/NotoSans-Regular.ttf'
    cands[#cands + 1] = '/system/fonts/DroidSans.ttf'

    local loaded = false
    for _, p in ipairs(cands) do
        local okF, exists = pcall(doesFileExist, p)
        if okF and exists then
            local ok = pcall(function() io.Fonts:AddFontFromFileTTF(p, 16 * K, nil, ranges) end)
            if ok then loaded = true break end
        end
    end
    if not loaded then io.Fonts:AddFontDefault() end
end)

local HV = {}
local function hoverAnim(id, hovered)
    HV[id] = HV[id] or 0
    HV[id] = lerp(HV[id], hovered and 1 or 0, math.min(1, imgui.GetIO().DeltaTime * 14))
    return HV[id]
end

local drawTabIcon
local SCROLLED, SLIDER_ACT = false, false
local function Tap() return imgui.IsItemDeactivated() and not SCROLLED end
local ROW_BG = { 0.085, 0.085, 0.092 }

function OX.lower(t)
    t = tostring(t)
    t = t:gsub('\208([\144-\159])', function(c) return '\208' .. string.char(c:byte() + 32) end)
    t = t:gsub('\208([\160-\175])', function(c) return '\209' .. string.char(c:byte() - 32) end)
    t = t:gsub('\208\129', '\209\145')
    return t:lower()
end
OX.sb = imgui.new.char[64]()
function OX.match(t) return (not OX.sq) or OX.lower(t):find(OX.sq, 1, true) ~= nil end

function OX.star(dl, cx, cy, r, col)
    local n = r * 0.26
    dl:AddQuadFilled(V2(cx, cy - r), V2(cx + n, cy), V2(cx, cy + r), V2(cx - n, cy), col)
    dl:AddQuadFilled(V2(cx - r, cy), V2(cx, cy - n), V2(cx + r, cy), V2(cx, cy + n), col)
end

function OX.bookmark(dl, cx, cy, r, col)
    local w, h = r * 1.1, r * 2.2
    local x0, y0 = cx - w / 2, cy - h / 2
    local pts = {
        V2(x0, y0), V2(x0 + w, y0), V2(x0 + w, y0 + h),
        V2(cx, y0 + h - w * 0.65), V2(x0, y0 + h),
    }
    dl:AddConvexPolyFilled(pts, #pts, col)
end

local function Section(text)
    if OX.sq then return end
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local th = imgui.GetTextLineHeight()
    local w = imgui.GetContentRegionAvail().x
    OX.star(dl, pos.x + P(9), pos.y + th / 2, th * 0.5, AC(1))
    dl:AddText(V2(pos.x + P(24), pos.y), U32(1, 1, 1, 1), text)
    local ts = imgui.CalcTextSize(text)
    local lx = pos.x + P(34) + ts.x
    if lx < pos.x + w then
        dl:AddRectFilledMultiColor(V2(lx, pos.y + th / 2), V2(pos.x + w, pos.y + th / 2 + 1), AC(0.5), AC(0), AC(0), AC(0.5))
    end
    imgui.Dummy(V2(1, th + P(6)))
end

local function Toggle(id, title, gear, dim)
    if not OX.match(title) then return end
    local v = T[id]
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local h = th + P(38)

    local gw = gear and P(64) or 0
    imgui.InvisibleButton('##tg' .. id, V2(w - gw, h))
    if Tap() and not dim then v[0] = not v[0] end
    local hov = hoverAnim('tg' .. id, imgui.IsItemHovered() and not dim)

    local target = v[0] and 1 or 0
    HV['on' .. id] = HV['on' .. id] or target
    HV['on' .. id] = lerp(HV['on' .. id], target, math.min(1, imgui.GetIO().DeltaTime * 16))
    local t = HV['on' .. id]

    local g = ROW_BG[1] + 0.04 * hov
    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + h), U32(g, g, g + 0.007, 1), P(10))
    if T.fxOutline[0] and not OX.inSettings then
        dl:AddRect(pos, V2(pos.x + w, pos.y + h),
            RAW(lerp(0.95, 0.18, t), lerp(0.22, 0.85, t), lerp(0.22, 0.38, t), 0.95), P(10), 0, P(2))
    else
        dl:AddRect(pos, V2(pos.x + w, pos.y + h), U32(1, 1, 1, 0.05 + 0.05 * hov), P(10), 0, 1)
    end
    local bs, txo = T.fxBarStyle[0], P(18)
    if bs == 1 then
        dl:AddRectFilled(V2(pos.x + P(3), pos.y + h * 0.28), V2(pos.x + P(6), pos.y + h * 0.72), AC(t), P(2))
    elseif bs == 2 then
        dl:AddRectFilled(V2(pos.x + P(3), pos.y + h * 0.16), V2(pos.x + P(8), pos.y + h * 0.84), AC(t), P(3))
    elseif bs == 3 then
        dl:AddCircleFilled(V2(pos.x + P(15), pos.y + h / 2), P(3) + P(3) * t, AC(0.25 + 0.75 * t), 16)
        txo = P(30)
    elseif bs == 4 then
        OX.star(dl, pos.x + P(15), pos.y + h / 2, P(4) + P(5) * t, AC(0.25 + 0.75 * t))
        txo = P(30)
    elseif bs == 5 then
        dl:AddRectFilled(V2(pos.x + P(14), pos.y + h - P(6)), V2(pos.x + P(14) + (w - P(28)) * t, pos.y + h - P(3.5)), AC(t), P(2))
    elseif bs == 6 then
        dl:AddRectFilled(pos, V2(pos.x + w, pos.y + h), AC(0.14 * t), P(10))
    end
    dl:AddText(V2(pos.x + txo, pos.y + (h - th) / 2), U32(0.96, 0.96, 0.96, 1), title)

    local sh = th + P(12)
    local sw = sh * 1.85
    local sx, sy = pos.x + w - gw - sw - P(14), pos.y + (h - sh) / 2
    local off = 0.26
    dl:AddRectFilled(V2(sx, sy), V2(sx + sw, sy + sh),
        RAW(lerp(G(off), ACC.r, t), lerp(G(off), ACC.g, t), lerp(G(off), ACC.b, t), 1), sh / 2)
    local kr = sh / 2 - P(3)
    local kcx = sx + sh / 2 + (sw - sh) * t
    local k = lerp(G(0.95), ACC.on[1], t)
    local k2 = lerp(G(0.95), ACC.on[2], t)
    local k3 = lerp(G(0.95), ACC.on[3], t)
    dl:AddCircleFilled(V2(kcx, sy + sh / 2), kr, RAW(k, k2, k3, 1), 24)
    if dim then
        dl:AddRectFilled(pos, V2(pos.x + w, pos.y + h), U32(0.06, 0.06, 0.07, 0.6), P(10))
    end

    if gear then
        local gx = pos.x + w - gw
        imgui.SetCursorScreenPos(V2(gx, pos.y))
        imgui.InvisibleButton('##gr' .. id, V2(gw, h))
        if Tap() then imgui.OpenPopup(gear) end
        local gh = hoverAnim('gr' .. id, imgui.IsItemHovered())
        local c = lerp(0.6, 1, gh)
        drawTabIcon(dl, 5, gx + gw / 2 - P(4), pos.y + h / 2, P(14), U32(c, c, c, 1))
        imgui.SetCursorScreenPos(pos)
        imgui.Dummy(V2(w, h))
    end
end

local function GearRow(title, popup)
    if not OX.match(title) then return end
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local h = th + P(38)
    imgui.InvisibleButton('##gw' .. popup, V2(w, h))
    if Tap() then imgui.OpenPopup(popup) end
    local hov = hoverAnim('gw' .. popup, imgui.IsItemHovered())
    local g = ROW_BG[1] + 0.04 * hov
    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + h), U32(g, g, g + 0.007, 1), P(10))
    if T.fxOutline[0] and not OX.inSettings then
        dl:AddRect(pos, V2(pos.x + w, pos.y + h), RAW(1, 0.82, 0.16, 0.95), P(10), 0, P(2))
    end
    dl:AddText(V2(pos.x + P(16), pos.y + (h - th) / 2), U32(0.96, 0.96, 0.96, 1), title)
    local c = lerp(0.6, 1, hov)
    drawTabIcon(dl, 5, pos.x + w - P(34), pos.y + h / 2, P(14), U32(c, c, c, 1))
end

local function SliderRow(id, label, mn, mx, fmt, grab, dim)
    if not OX.match(label) then return end
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local fh = imgui.GetFrameHeight()
    local h = P(12) + th + P(8) + fh + P(12)

    local oldGA = GA
    if dim then GA = GA * 0.4 end
    imgui.PushStyleVarFloat(imgui.StyleVar.Alpha, GA)

    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + h), U32(ROW_BG[1], ROW_BG[2], ROW_BG[3], 1), P(12))
    dl:AddRect(pos, V2(pos.x + w, pos.y + h), U32(1, 1, 1, 0.05), P(12), 0, 1)
    dl:AddText(V2(pos.x + P(16), pos.y + P(12)), U32(0.96, 0.96, 0.96, 1), label)

    local val = T[id][0]
    local okf, vtxt = pcall(string.format, fmt or '%d', val)
    if not okf then vtxt = tostring(val) end
    local vs = imgui.CalcTextSize(vtxt)
    local cx2 = pos.x + w - P(14)
    local c1, c2 = V2(cx2 - vs.x - P(18), pos.y + P(8)), V2(cx2, pos.y + P(12) + th + P(4))
    dl:AddRectFilled(c1, c2, AC(0.16), P(8))
    dl:AddRect(c1, c2, AC(0.55), P(8), 0, 1)
    dl:AddText(V2(c1.x + P(9), pos.y + P(10)), AC(1), vtxt)
    imgui.SetCursorScreenPos(c1)
    imgui.InvisibleButton('##vb' .. id, V2(c2.x - c1.x, c2.y - c1.y))
    if Tap() then
        OX.nb = OX.nb or {}
        OX.nb[id] = imgui.new.int(T[id][0])
        OX.nfocus = true
        imgui.OpenPopup('##nv' .. id)
    end
    imgui.SetNextWindowSize(V2(P(240), 0), imgui.Cond.Always)
    if imgui.BeginPopup('##nv' .. id) then
        imgui.SetWindowFontScale(WS)
        imgui.TextDisabled(label)
        if OX.nfocus then imgui.SetKeyboardFocusHere(); OX.nfocus = false end
        imgui.PushItemWidth(P(216))
        local buf = OX.nb and OX.nb[id]
        if buf then
            if imgui.InputInt('##nvi' .. id, buf, 0, 0) then T[id][0] = clamp(buf[0], mn, mx) end
        end
        imgui.PopItemWidth()
        if imgui.Button('OK', V2(P(216), imgui.GetTextLineHeight() + P(14))) then
            if buf then T[id][0] = clamp(buf[0], mn, mx) end
            imgui.CloseCurrentPopup()
        end
        imgui.EndPopup()
    end

    local ty = pos.y + P(12) + th + P(8)
    local fx, fw = pos.x + P(12), w - P(24)
    imgui.SetCursorScreenPos(V2(fx, ty))
    imgui.PushItemWidth(fw)
    imgui.PushStyleColor(imgui.Col.FrameBg, V4(0, 0, 0, 0))
    imgui.PushStyleColor(imgui.Col.FrameBgHovered, V4(0, 0, 0, 0))
    imgui.PushStyleColor(imgui.Col.FrameBgActive, V4(0, 0, 0, 0))
    imgui.PushStyleColor(imgui.Col.SliderGrab, V4(0, 0, 0, 0))
    imgui.PushStyleColor(imgui.Col.SliderGrabActive, V4(0, 0, 0, 0))
    imgui.PushStyleColor(imgui.Col.Text, V4(0, 0, 0, 0))
    imgui.SliderInt('##sl' .. id, T[id], mn, mx, fmt)
    local act = imgui.IsItemActive()
    if act then SLIDER_ACT = true end
    imgui.PopStyleColor(6)
    imgui.PopItemWidth()
    imgui.PopStyleVar()
    GA = oldGA
    if dim then GA = oldGA end

    local a = dim and 0.4 or 1
    local ratio = clamp((T[id][0] - mn) / math.max(1, (mx - mn)), 0, 1)
    local pad = P(13)
    local x1, x2 = fx + pad, fx + fw - pad
    local cy = ty + fh / 2
    local kx = lerp(x1, x2, ratio)
    local trh = P(8)
    dl:AddRectFilled(V2(fx + P(4), cy - trh / 2), V2(fx + fw - P(4), cy + trh / 2), U32(0.22, 0.22, 0.25, a), trh / 2)
    dl:AddRectFilled(V2(fx + P(4), cy - trh / 2), V2(kx, cy + trh / 2), RAW(ACC.r, ACC.g, ACC.b, a), trh / 2)
    local kr = P(act and 13 or 11)
    if act then dl:AddCircleFilled(V2(kx, cy), kr + P(6), RAW(ACC.r, ACC.g, ACC.b, 0.2 * a), 28) end
    dl:AddCircleFilled(V2(kx, cy), kr, RAW(ACC.r, ACC.g, ACC.b, a), 28)
    dl:AddCircleFilled(V2(kx, cy), kr - P(4), RAW(ACC.on[1], ACC.on[2], ACC.on[3], a), 28)

    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, h))
end

local function InputRow(id, label)
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local fh = imgui.GetFrameHeight()
    local h = P(10) + th + P(6) + fh + P(10)

    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + h), U32(ROW_BG[1], ROW_BG[2], ROW_BG[3], 1), P(10))
    dl:AddText(V2(pos.x + P(16), pos.y + P(10)), U32(0.96, 0.96, 0.96, 1), label)
    imgui.SetCursorScreenPos(V2(pos.x + P(12), pos.y + P(10) + th + P(6)))
    imgui.PushItemWidth(w - P(24))
    imgui.InputText('##in' .. id, T[id], ffi.sizeof(T[id]))
    if imgui.IsItemActive() then SLIDER_ACT = true end
    imgui.PopItemWidth()
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, h))
end

local function IntRow(id, label, mn, mx)
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local h = P(10) + th + P(6) + imgui.GetFrameHeight() + P(10)
    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + h), U32(ROW_BG[1], ROW_BG[2], ROW_BG[3], 1), P(10))
    dl:AddText(V2(pos.x + P(16), pos.y + P(10)), U32(0.96, 0.96, 0.96, 1), label)
    imgui.SetCursorScreenPos(V2(pos.x + P(12), pos.y + P(10) + th + P(6)))
    imgui.PushItemWidth(w - P(24))
    imgui.InputInt('##ii' .. id, T[id], 0, 0)
    if imgui.IsItemActive() then SLIDER_ACT = true end
    imgui.PopItemWidth()
    T[id][0] = clamp(T[id][0], mn, mx)
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, h))
end

function OX.icon(dl, k, cx, cy, r, col)
    local t = math.max(1.5, r * 0.22)
    local function ln(x1, y1, x2, y2) dl:AddLine(V2(cx + x1 * r, cy + y1 * r), V2(cx + x2 * r, cy + y2 * r), col, t) end
    if k == 'pin' then
        dl:AddCircle(V2(cx, cy - r * 0.25), r * 0.55, col, 16, t)
        ln(-0.45, 0.15, 0, 1); ln(0.45, 0.15, 0, 1)
    elseif k == 'refresh' then
        local px, py
        for i = 0, 12 do
            local a = math.rad(40 + i * 24)
            local x, y = cx + math.cos(a) * r * 0.8, cy + math.sin(a) * r * 0.8
            if px then dl:AddLine(V2(px, py), V2(x, y), col, t) end
            px, py = x, y
        end
        ln(0.75, -0.15, 0.8, -0.8); ln(0.75, -0.15, 0.1, -0.2)
    elseif k == 'up' then ln(0, 0.9, 0, -0.9); ln(0, -0.9, -0.6, -0.3); ln(0, -0.9, 0.6, -0.3)
    elseif k == 'down' then ln(0, -0.9, 0, 0.9); ln(0, 0.9, -0.6, 0.3); ln(0, 0.9, 0.6, 0.3)
    elseif k == 'plug' then
        ln(-0.9, 0, -0.3, 0); ln(0.3, 0, 0.9, 0)
        dl:AddCircle(V2(cx, cy), r * 0.3, col, 12, t)
    elseif k == 'trash' then
        ln(-0.7, -0.5, 0.7, -0.5); ln(-0.55, -0.5, -0.45, 0.9); ln(0.55, -0.5, 0.45, 0.9); ln(-0.45, 0.9, 0.45, 0.9)
        ln(-0.25, -0.8, 0.25, -0.8)
    elseif k == 'wrench' then
        ln(-0.8, 0.8, 0.35, -0.35)
        dl:AddCircle(V2(cx + r * 0.5, cy - r * 0.5), r * 0.45, col, 12, t)
    elseif k == 'wheel' then
        dl:AddCircle(V2(cx, cy), r * 0.9, col, 20, t)
        dl:AddCircle(V2(cx, cy), r * 0.3, col, 12, t)
        ln(0, -0.9, 0, -0.3); ln(0, 0.3, 0, 0.9); ln(-0.9, 0, -0.3, 0); ln(0.3, 0, 0.9, 0)
    elseif k == 'power' then
        local px, py
        for i = 0, 11 do
            local a = math.rad(-60 + i * 30)
            local x, y = cx + math.cos(a) * r * 0.8, cy + math.sin(a) * r * 0.8
            if px then dl:AddLine(V2(px, py), V2(x, y), col, t) end
            px, py = x, y
        end
        ln(0, -1, 0, -0.1)
    elseif k == 'close' then ln(-0.7, -0.7, 0.7, 0.7); ln(-0.7, 0.7, 0.7, -0.7)
    end
end

local function ButtonGrid(id, labels, cols, isSel, onClick, icons)
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local gap = P(8)
    local cw = (w - gap * (cols - 1)) / cols
    local ch = th + P(20)
    local rows = math.ceil(#labels / cols)
    for i, label in ipairs(labels) do
        local cx = pos.x + ((i - 1) % cols) * (cw + gap)
        local cy = pos.y + math.floor((i - 1) / cols) * (ch + gap)
        imgui.SetCursorScreenPos(V2(cx, cy))
        imgui.InvisibleButton('##bg' .. id .. i, V2(cw, ch))
        local hov = imgui.IsItemHovered()
        if Tap() then onClick(i) end
        local sel = isSel(i)
        local bgc
        if sel then bgc = AC(1)
        elseif hov then bgc = U32(0.16, 0.16, 0.17, 1)
        else bgc = U32(0.10, 0.10, 0.11, 1) end
        dl:AddRectFilled(V2(cx, cy), V2(cx + cw, cy + ch), bgc, P(10))
        if not sel then
            dl:AddRect(V2(cx, cy), V2(cx + cw, cy + ch), hov and AC(0.8) or U32(1, 1, 1, 0.07), P(10))
        end
        local ts = imgui.CalcTextSize(label)
        dl:AddText(V2(cx + (cw - ts.x) / 2, cy + (ch - ts.y) / 2),
            sel and ONC(1) or U32(0.95, 0.95, 0.95, 1), label)
        if icons and icons[i] then OX.icon(dl, icons[i], cx + cw - P(22), cy + ch / 2, P(8), sel and ONC(1) or AC(1)) end
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, rows * ch + (rows - 1) * gap))
end

local SWATCH = {
    { 255, 255, 255 }, { 200, 200, 205 }, { 255, 72, 72 }, { 255, 105, 97 }, { 255, 150, 40 }, { 255, 190, 60 },
    { 255, 222, 60 }, { 190, 230, 60 }, { 72, 230, 120 }, { 40, 200, 150 }, { 60, 212, 255 }, { 70, 170, 255 },
    { 84, 124, 255 }, { 110, 100, 255 }, { 172, 92, 255 }, { 210, 100, 255 }, { 255, 92, 204 }, { 255, 110, 150 },
    { 255, 96, 64 }, { 180, 120, 70 }, { 120, 200, 200 }, { 150, 255, 190 }, { 255, 170, 210 }, { 90, 90, 100 },
}
local function Swatches()
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local gap = P(8)
    local sz = P(40)
    local per = math.max(1, math.floor((w + gap) / (sz + gap)))
    sz = (w - gap * (per - 1)) / per
    local rows = math.ceil(#SWATCH / per)
    for i, c in ipairs(SWATCH) do
        local x = pos.x + ((i - 1) % per) * (sz + gap)
        local y = pos.y + math.floor((i - 1) / per) * (sz + gap)
        imgui.SetCursorScreenPos(V2(x, y))
        imgui.InvisibleButton('##sw' .. i, V2(sz, sz))
        local hov = imgui.IsItemHovered()
        if Tap() then
            T.rainbow[0] = false
            T.accR[0], T.accG[0], T.accB[0] = c[1], c[2], c[3]
        end
        local sel = (not T.rainbow[0]) and T.accR[0] == c[1] and T.accG[0] == c[2] and T.accB[0] == c[3]
        local m = hov and 0 or P(1.5)
        dl:AddRectFilled(V2(x + m, y + m), V2(x + sz - m, y + sz - m), RAW(c[1] / 255, c[2] / 255, c[3] / 255, 1), P(10))
        if sel then
            dl:AddRect(V2(x - P(2), y - P(2)), V2(x + sz + P(2), y + sz + P(2)), RAW(1, 1, 1, 1), P(12), 0, P(2))
            local lum = 0.299 * c[1] + 0.587 * c[2] + 0.114 * c[3]
            local ck = lum > 140 and RAW(0.05, 0.05, 0.06, 1) or RAW(1, 1, 1, 1)
            local mx, my = x + sz / 2, y + sz / 2
            dl:AddLine(V2(mx - sz * 0.18, my), V2(mx - sz * 0.04, my + sz * 0.14), ck, P(2.5))
            dl:AddLine(V2(mx - sz * 0.04, my + sz * 0.14), V2(mx + sz * 0.2, my - sz * 0.14), ck, P(2.5))
        end
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, rows * sz + (rows - 1) * gap + P(6)))
end

local function ColorPreview()
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local th = imgui.GetTextLineHeight()
    dl:AddRectFilled(V2(pos.x, pos.y + th * 0.1), V2(pos.x + P(4), pos.y + th * 0.9), AC(1), P(2))
    dl:AddText(V2(pos.x + P(12), pos.y), U32(0.96, 0.96, 0.96, 1), 'Готовые цвета:')
    imgui.Dummy(V2(1, th + P(8)))
end

local function CloseButton(id, size)
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    imgui.InvisibleButton(id, V2(size, size))
    local clicked = imgui.IsItemClicked(0)
    local t = hoverAnim(id, imgui.IsItemHovered() or imgui.IsItemActive())
    local cx, cy = pos.x + size / 2, pos.y + size / 2

    if t > 0.01 then glow(dl, cx - size / 2, cy - size / 2, cx + size / 2, cy + size / 2, size / 2, P(8), 0.03 * t) end
    local base = G(0.13)
    dl:AddCircleFilled(V2(cx, cy), size / 2,
        RAW(lerp(base, 0.90, t), lerp(base, 0.15, t), lerp(base, 0.15, t), 1), 36)
    dl:AddCircle(V2(cx, cy), size / 2, AC(lerp(0.45, 0.0, t)), 36, P(1.5))

    local d = size * 0.19
    local ang = t * math.pi / 2
    local cr = lerp(G(0.95), 1, t)
    local cg = lerp(G(0.95), 1, t)
    local cb = lerp(G(0.95), 1, t)
    local col = RAW(cr, cg, cb, 1)
    for _, base_a in ipairs({ math.pi / 4, -math.pi / 4 }) do
        local a = base_a + ang
        local dx, dy = math.cos(a) * d, math.sin(a) * d
        dl:AddLine(V2(cx - dx, cy - dy), V2(cx + dx, cy + dy), col, P(2.4))
    end
    return clicked
end

local LOGFILE = (function()
    local ok, d = pcall(getWorkingDirectory)
    return (ok and d or '.') .. '/config/ReCharm-Chat-log.ini'
end)()
local LOG, LOGVER = {}, 0
local SKIN_LIST = {
{0,'Carl "CJ" Johnson (Main Character)'},
{1,'The Truth'},
{2,'Maccer'},
{3,'Andre'},
{4,'Barry "Big Bear" Thorne [Thin]'},
{5,'Barry "Big Bear" Thorne [Big]'},
{6,'Emmet'},
{7,'Taxi Driver/Train Driver'},
{8,'Janitor'},
{9,'Normal Ped'},
{10,'Old Woman'},
{11,'Casino croupier'},
{12,'Rich Woman'},
{13,'Street Girl'},
{14,'Normal Ped'},
{15,'Mr.Whittaker (RS Haul Owner)'},
{16,'Airport Ground Worker'},
{17,'Businessman'},
{18,'Beach Visitor'},
{19,'DJ'},
{20,'Rich Guy (Madd Dogg\'s Manager)'},
{21,'Normal Ped'},
{22,'Normal Ped'},
{23,'BMXer'},
{24,'Madd Dogg Bodyguard'},
{25,'Madd Dogg Bodyguard'},
{26,'Backpacker'},
{27,'Construction Worker'},
{28,'Drug Dealer'},
{29,'Drug Dealer'},
{30,'Drug Dealer'},
{31,'Farm-Town inhabitant'},
{32,'Farm-Town inhabitant'},
{33,'Farm-Town inhabitant'},
{34,'Farm-Town inhabitant'},
{35,'Gardener'},
{36,'Golfer'},
{37,'Golfer'},
{38,'Normal Ped'},
{39,'Normal Ped'},
{40,'Normal Ped'},
{41,'Normal Ped'},
{42,'Jethro'},
{43,'Normal Ped'},
{44,'Normal Ped'},
{45,'Beach Visitor'},
{46,'Normal Ped'},
{47,'Normal Ped'},
{48,'Normal Ped'},
{49,'Snakehead (Da Nang)'},
{50,'Mechanic'},
{51,'Mountain Biker'},
{52,'Mountain Biker'},
{53,'Unknown'},
{54,'Normal Ped'},
{55,'Normal Ped'},
{56,'Normal Ped'},
{57,'Oriental Ped'},
{58,'Oriental Ped'},
{59,'Normal Ped'},
{60,'Normal Ped'},
{61,'Pilot'},
{62,'Colonel Fuhrberger'},
{63,'Prostitute'},
{64,'Prostitute'},
{65,'Kendl Johnson'},
{66,'Pool Player'},
{67,'Pool Player'},
{68,'Priest/Preacher'},
{69,'Normal Ped'},
{70,'Scientist'},
{71,'Security Guard'},
{72,'Hippy'},
{73,'Hippy'},
{74,'-'},
{75,'Prostitute'},
{76,'Stewardess'},
{77,'Homeless'},
{78,'Homeless'},
{79,'Homeless'},
{80,'Boxer'},
{81,'Boxer'},
{82,'Black Elvis'},
{83,'White Elvis'},
{84,'Blue Elvis'},
{85,'Prostitute'},
{86,'Ryder with robbery mask'},
{87,'Stripper'},
{88,'Normal Ped'},
{89,'Normal Ped'},
{90,'Jogger'},
{91,'Rich Woman'},
{92,'Rollerskater'},
{93,'Normal Ped'},
{94,'Normal Ped'},
{95,'Normal Ped, Works at Dillimore Gas Station'},
{96,'Jogger'},
{97,'Lifeguard'},
{98,'Normal Ped'},
{99,'Rollerskater'},
{100,'Biker'},
{101,'Normal Ped'},
{102,'Balla'},
{103,'Balla'},
{104,'Balla'},
{105,'Grove Street Families'},
{106,'Grove Street Families'},
{107,'Grove Street Families'},
{108,'Los Santos Vagos'},
{109,'Los Santos Vagos'},
{110,'Los Santos Vagos'},
{111,'The Russian Mafia'},
{112,'The Russian Mafia'},
{113,'The Russian Mafia'},
{114,'Varios Los Aztecas'},
{115,'Varios Los Aztecas'},
{116,'Varios Los Aztecas'},
{117,'Triad'},
{118,'Triad'},
{119,'Johhny Sindacco'},
{120,'Triad Boss'},
{121,'Da Nang Boy'},
{122,'Da Nang Boy'},
{123,'Da Nang Boy'},
{124,'The Mafia'},
{125,'The Mafia'},
{126,'The Mafia'},
{127,'The Mafia'},
{128,'Farm Inhabitant'},
{129,'Farm Inhabitant'},
{130,'Farm Inhabitant'},
{131,'Farm Inhabitant'},
{132,'Farm Inhabitant'},
{133,'Farm Inhabitant'},
{134,'Homeless'},
{135,'Homeless'},
{136,'Normal Ped'},
{137,'Homeless'},
{138,'Beach Visitor'},
{139,'Beach Visitor'},
{140,'Beach Visitor'},
{141,'Businesswoman'},
{142,'Taxi Driver'},
{143,'Crack Maker'},
{144,'Crack Maker'},
{145,'Crack Maker'},
{146,'Crack Maker'},
{147,'Businessman'},
{148,'Businesswoman'},
{149,'Big Smoke Armored'},
{150,'Businesswoman'},
{151,'Normal Ped'},
{152,'Prostitute'},
{153,'Construction Worker'},
{154,'Beach Visitor'},
{155,'Well Stacked Pizza Worker'},
{156,'Barber'},
{157,'Hillbilly'},
{158,'Farmer'},
{159,'Hillbilly'},
{160,'Hillbilly'},
{161,'Farmer'},
{162,'Hillbilly'},
{163,'Black Bouncer'},
{164,'White Bouncer'},
{165,'White MIB agent'},
{166,'Black MIB agent'},
{167,'Cluckin\' Bell Worker'},
{168,'Hotdog/Chilli Dog Vendor'},
{169,'Normal Ped'},
{170,'Normal Ped'},
{171,'Blackjack Dealer'},
{172,'Casino croupier'},
{173,'San Fierro Rifa'},
{174,'San Fierro Rifa'},
{175,'San Fierro Rifa'},
{176,'Barber'},
{177,'Barber'},
{178,'Whore'},
{179,'Ammunation Salesman'},
{180,'Tattoo Artist'},
{181,'Punk'},
{182,'Cab Driver'},
{183,'Normal Ped'},
{184,'Normal Ped'},
{185,'Normal Ped'},
{186,'Normal Ped'},
{187,'Businessman'},
{188,'Normal Ped'},
{189,'Valet'},
{190,'Barbara Schternvart'},
{191,'Helena Wankstein'},
{192,'Michelle Cannes'},
{193,'Katie Zhan'},
{194,'Millie Perkins'},
{195,'Denise Robinson'},
{196,'Farm-Town inhabitant'},
{197,'Hillbilly'},
{198,'Farm-Town inhabitant'},
{199,'Farm-Town inhabitant'},
{200,'Hillbilly'},
{201,'Farmer'},
{202,'Farmer'},
{203,'Karate Teacher'},
{204,'Karate Teacher'},
{205,'Burger Shot Cashier'},
{206,'Cab Driver'},
{207,'Prostitute'},
{208,'Su Xi Mu (Suzie)'},
{209,'Oriental Noodle stand vendor'},
{210,'Oriental Boating School Instructor'},
{211,'Clothes shop staff'},
{212,'Homeless'},
{213,'Weird old man'},
{214,'Waitress (Maria Latore)'},
{215,'Normal Ped'},
{216,'Normal Ped'},
{217,'Clothes shop staff'},
{218,'Normal Ped'},
{219,'Rich Woman'},
{220,'Cab Driver'},
{221,'Normal Ped'},
{222,'Normal Ped'},
{223,'Normal Ped'},
{224,'Normal Ped'},
{225,'Normal Ped'},
{226,'Normal Ped'},
{227,'Oriental Businessman'},
{228,'Oriental Ped'},
{229,'Oriental Ped'},
{230,'Homeless'},
{231,'Normal Ped'},
{232,'Normal Ped'},
{233,'Normal Ped'},
{234,'Cab Driver'},
{235,'Normal Ped'},
{236,'Normal Ped'},
{237,'Prostitute'},
{238,'Prostitute'},
{239,'Homeless'},
{240,'The D.A'},
{241,'Afro-American'},
{242,'Mexican'},
{243,'Prostitute'},
{244,'Stripper'},
{245,'Prostitute'},
{246,'Stripper'},
{247,'Biker'},
{248,'Biker'},
{249,'Pimp'},
{250,'Normal Ped'},
{251,'Lifeguard'},
{252,'Naked Valet'},
{253,'Bus Driver'},
{254,'Biker Drug Dealer'},
{255,'Chauffeur (Limo Driver)'},
{256,'Stripper'},
{257,'Stripper'},
{258,'Heckler'},
{259,'Heckler'},
{260,'Construction Worker'},
{261,'Cab driver'},
{262,'Cab driver'},
{263,'Normal Ped'},
{264,'Clown (Ice-cream Van Driver)'},
{265,'Officer Frank Tenpenny (Corrupt Cop)'},
{266,'Officer Eddie Pulaski (Corrupt Cop)'},
{267,'Officer Jimmy Hernandez'},
{268,'Dwaine/Dwayne'},
{269,'Melvin "Big Smoke" Harris (Mission)'},
{270,'Sean \'Sweet\' Johnson'},
{271,'Lance \'Ryder\' Wilson'},
{272,'Mafia Boss'},
{273,'T-Bone Mendez'},
{274,'Paramedic (Emergency Medical Technician)'},
{275,'Paramedic (Emergency Medical Technician)'},
{276,'Paramedic (Emergency Medical Technician)'},
{277,'Firefighter'},
{278,'Firefighter'},
{279,'Firefighter'},
{280,'Los Santos Police Officer'},
{281,'San Fierro Police Officer'},
{282,'Las Venturas Police Officer'},
{283,'County Sheriff'},
{284,'LSPD Motorbike Cop'},
{285,'S.W.A.T Special Forces'},
{286,'Federal Agent'},
{287,'San Andreas Army'},
{288,'Desert Sheriff'},
{289,'Zero'},
{290,'Ken Rosenberg'},
{291,'Kent Paul'},
{292,'Cesar Vialpando'},
{293,'Jeffery "OG Loc" Martin/Cross'},
{294,'Wu Zi Mu (Woozie)'},
{295,'Michael Toreno'},
{296,'Jizzy B.'},
{297,'Madd Dogg'},
{298,'Catalina'},
{299,'Claude Speed'},
{300,'Los Santos Police Officer (Without gun holster)'},
{301,'San Fierro Police Officer (Without gun holster)'},
{302,'Las Venturas Police Officer (Without gun holster)'},
{303,'Los Santos Police Officer (Without uniform)'},
{304,'Los Santos Police Officer (Without uniform)'},
{305,'Las Venturas Police Officer (Without uniform)'},
{306,'Los Santos Police Officer'},
{307,'San Fierro Police Officer'},
{308,'San Fierro Paramedic (Emergency Medical Technician)'},
{309,'Las Venturas Police Officer'},
{310,'Country Sheriff (Without hat)'},
{311,'Desert Sheriff (Without hat)'},
{312,'albert'},
{313,'amiran'},
{314,'bathory'},
{315,'brulov'},
{316,'creed'},
{317,'delorenzy'},
{318,'edvardbil'},
{319,'lj'},
{329,'evaelfie'},
{332,'feduk'},
{340,'kovalevsky'},
{382,'litvin'},
{383,'maras'},
{398,'morgershtern'},
{399,'nurmagamedov'},
{795,'oxymiron'},
{796,'dante'},
{797,'ravyazan'},
{798,'romeru'},
{799,'sammason'},
{907,'shurigina'},
{908,'valik'},
{999,'umpa_lump'},
{1206,'basta'},
{1326,'byzova'},
{1573,'dzyuba'},
{1699,'urgant'},
{2883,'khovanksy'},
{2884,'lukashenko'},
{3136,'maddyson'},
{3137,'noize'},
{3138,'technic'},
{3139,'restorator'},
{3140,'richi'},
{3141,'sashagrey'},
{3142,'yurydud'},
{3143,'snowman'},
{3144,'elf'},
{3145,'farmernewyear'},
{3146,'dedmoroz'},
{3147,'yoda'},
{3148,'leshiy'},
{3149,'newshuba'},
{3150,'deer'},
{3151,'penguin'},
{3152,'snegurochka'},
{3153,'footba'},
{3154,'elfa'},
{3159,'gentelman1'},
{3160,'gentelman2'},
{3161,'gentelman3'},
{3162,'gentelman4'},
{3163,'gentelman5'},
{3164,'gentelman6'},
{3165,'minecraft1'},
{3166,'minecraft2'},
{3176,'minecraft3'},
{3177,'minecraft4'},
{3179,'minecraft5'},
{3180,'minecraft6'},
{3181,'minecraft7'},
{3182,'minecraft8'},
{3183,'minecraft9'},
{3184,'minecraft10'},
{3185,'navalny'},
{3186,'putin'},
{3188,'ironman'},
{3189,'spiderman'},
{3190,'venom'},
{3191,'captainamerica'},
{3192,'batman'},
{3225,'anonimys'},
{3226,'rabbit1'},
{3227,'rabbit2'},
{3228,'rabbit3'},
{3229,'rabbit4'},
{3230,'rabbit5'},
{3231,'rabbitfarmer'},
{3349,'alpachino'},
{3416,'bradpitt'},
{3429,'dikaprio'},
{3610,'disel'},
{3611,'kianu'},
{3784,'imask'},
{3870,'robertjr'},
{3871,'shwarz'},
{3883,'statham'},
{3889,'tarantino'},
{4549,'stalone'},
{4763,'murphy'},
{4764,'hardy'},
{4765,'tyson'},
{4766,'kanye'},
{4767,'mcgregor'},
{4768,'travolta'},
{4769,'cluni'},
{4770,'markcyker'},
{4771,'dwaynej'},
{4772,'kage'},
{4773,'will'},
{4804,'aaron'},
{4805,'cooper'},
{5085,'defo'},
{5090,'evans'},
{5091,'ryan'},
{5092,'hannem'},
{5093,'hbirth1'},
{5094,'hbirth2'},
{5095,'hbirth3'},
{5096,'hbirth4'},
{5097,'hbirth5'},
{5098,'hbirth6'},
{5099,'hbirth7'},
{5100,'hbirth8'},
{5101,'hbirth9'},
{5102,'hbirth10'},
{5103,'jackiechan'},
{5104,'maccon'},
{5376,'matt'},
{5377,'morgan'},
{5378,'tatum'},
{5379,'polyok'},
{5380,'wood'},
{5381,'beth'},
{5382,'big_g'},
{5383,'gnom'},
{5384,'goblin1'},
{5385,'goblin2'},
{5386,'goblin3'},
{5387,'grinchjim'},
{5388,'lmike'},
{5389,'morty'},
{5683,'olen'},
{5684,'osel'},
{5685,'rick'},
{5686,'rofls'},
{5687,'yeti'},
{5688,'fiona'},
{5689,'fionah'},
{5690,'shrek'},
{5691,'shrek2'},
{5692,'wolf'},
{6014,'hall0'},
{6015,'hall1'},
{6016,'hall2'},
{6017,'hall4'},
{6018,'hall5'},
{6019,'hall6'},
{6020,'hall7'},
{6021,'hasbik'},
{6022,'hellmem'},
{6023,'pubgmaskgirl'},
{6024,'pubgmaskman'},
{6025,'pubggirl1'},
{6026,'pubgman1'},
{6027,'pubggirl2'},
{6028,'pubgman2'},
{6029,'pubggirl3'},
{6030,'pubgman3'},
{6031,'pubggirl4'},
{6032,'pubgman4'},
{6545,'adidas'},
{6546,'farquad'},
{6547,'gwendolyn'},
{6548,'jizzly'},
{6549,'marat'},
{6550,'palto'},
{6551,'ptich'},
{6552,'summer'},
{6557,'aura'},
{6558,'aza'},
{6559,'crack1'},
{6560,'fishscale'},
{6561,'gojo'},
{6562,'midas'},
{6563,'nalog1'},
{6583,'nalog2'},
{6584,'ninja'},
{6585,'yen'},
{6586,'twinl'},
{6587,'twinr'},
{6588,'taker'},
{6589,'jrc'},
{6590,'peely'},
{6591,'huntert'},
{6592,'hogan'},
{6593,'hbk'},
{6594,'egg'},
{6595,'cena'},
{6596,'stonegolem'},
{6597,'wildcat'},
{6598,'cat1'},
{6599,'braun'},
{6627,'irina'},
{6661,'ak'},
{6662,'bandit'},
{6663,'degtyarev'},
{6664,'dolgovec'},
{6665,'karl'},
{6666,'me4eniy'},
{6667,'natasha'},
{6668,'penek'},
{6669,'sidorovich'},
{6670,'vova'},
{6671,'wanderer'},
{6672,'wolter'},
{6689,'girl1'},
{6690,'girl2'},
{6691,'men1'},
{6692,'dmen4'},
{6701,'billie'},
{6703,'belleniko'},
{6704,'dit'},
{6705,'dvoreckov'},
{6706,'ernesto'},
{6707,'gorshok'},
{6708,'noro'},
{6791,'zomfat'},
{6792,'zomskin'},
{6793,'davydj'},
{6794,'pir3'},
{6795,'pirat'},
{6796,'pirm1'},
{6797,'pirw2'},
{6798,'fpirat'},
{9202,'5ka'},
{11786,'shock'},
{11787,'sclaus'},
{11789,'barrel'},
{11790,'lock'},
{11791,'jackx'},
{11792,'jackskel'},
{11793,'sally'},
{11795,'antim'},
{11796,'facevoid'},
{11797,'phantoml'},
{11798,'pudge'},
{11799,'ringm'},
{11801,'voker'},
{11802,'wking'},
{11803,'amf'},
{11804,'lanaya'},
{11805,'marci'},
{11807,'rilai'},
{11808,'joke'},
{11809,'supa'},
{11812,'traxa'},
{11813,'mummy_boi'},
{11814,'ogboogie'},
{12032,'devilboss'},
{12033,'icec'},
{12034,'biggi'},
{12035,'tupak'},
{12036,'locd'},
{12037,'arocky'},
{12038,'corleone'},
{12039,'alt'},
{12040,'lfam1'},
{12041,'llsv1'},
{12042,'xtentacion'},
{12043,'treho'},
{12044,'snoop'},
{12045,'diedn'},
{12046,'yoland'},
{12047,'skuf'},
{12061,'behemoth'},
{12062,'cursekid'},
{12063,'xmsmayor'},
{12151,'invisible'},
{12152,'hika1'},
{12153,'hika2'},
{12154,'hika3'},
{12155,'hika4'},
{12156,'hika5'},
{12157,'babka1'},
{12158,'babka2'},
{12159,'depo'},
{12160,'diva'},
{12161,'dtrump'},
{12162,'face'},
{12163,'grib1'},
{12164,'grib2'},
{12165,'molly'},
{12166,'nagiev'},
{12167,'nvasil'},
{12168,'rabitgrl'},
{12169,'slavik'},
{12171,'harly'},
{12176,'rab_m'},
{12177,'rab_w'},
{12178,'farmer'},
{12182,'pharaoh'},
{12183,'mercy'},
{12184,'fox2'},
{12185,'judy2'},
{12186,'schlg'},
{12187,'schlm'},
{12188,'larin'},
{12392,'armyponch'},
{12395,'ghrid'},
{12415,'10pencivil'},
{12491,'zomb1_n'},
{12492,'zombie2_n'},
{12493,'zomb3_n'},
{12494,'skeleton'},
{12592,'b_lich'},
{12593,'b_lich1'},
{12594,'dcfranz'},
{12595,'drak'},
{12596,'frank1'},
{12597,'helsing'},
{12608,'lich'},
{12609,'rooster'},
{12610,'jan'},
{12612,'sabrina2'},
{12617,'vdra'},
{12629,'ellie'},
{12641,'toph'},
{12642,'aang'},
{12643,'zuko'},
{12644,'pubgf'},
{12645,'pubgm1'},
{12646,'pubg1'},
{12647,'pubg2'},
{12648,'asuka'},
{12649,'rei'},
{12650,'mell'},
{12654,'baiden'},
{12655,'bumbl'},
{12656,'demorog'},
{12658,'optimus'},
{12660,'acuddle'},
{12661,'vi'},
{12662,'castor'},
{12663,'crazy8'},
{12664,'doggo'},
{12665,'fallenl'},
{12667,'sanboy'},
{12672,'bunny1'},
{12673,'bunny2'},
{12674,'bunny3'},
{12675,'shagg'},
{12676,'alien'},
{12700,'chistmasbomj1'},
{12701,'chistmasbomj2'},
{12702,'chistmasbomj3'},
{12703,'chistmasbomj4'},
{12704,'chistmasbomj5'},
{12705,'elf2021'},
{12706,'grinch'},
{12707,'littlebill'},
{12708,'santa'},
{12709,'yearroliki1'},
{12710,'yearroliki2'},
{12711,'yearroliki3'},
{12712,'yearroliki4'},
{12778,'yoda1'},
{12779,'warh1'},
{12780,'stray'},
{12781,'spcfarm'},
{12782,'grut'},
{12784,'doom'},
{12785,'cosmom'},
{12786,'chik'},
{12787,'bomjr'},
{12788,'bomjb'},
{13945,'footbal'},
{13946,'minefarmer'},
{13947,'villager'},
{13956,'minechiken'},
{13979,'tramp1'},
{13980,'tramp2'},
{14003,'minechiken_big'},
{14006,'fox1'},
{14008,'judy1'},
{14009,'dora2'},
{14043,'bob1'},
{14048,'rollerm'},
{14049,'rollerw'},
{14050,'prcatg'},
{14051,'pkiberg'},
{14052,'pscm'},
{14053,'ppanam'},
{14054,'ppunk'},
{14055,'pbiker'},
{14056,'photdog'},
{14057,'pcat'},
{14082,'ksam'},
{14083,'panm'},
{14084,'rbcat'},
{14085,'robo_chicken'},
{14088,'moroz'},
{14089,'moroz2'},
{14114,'chicken2'},
{14146,'quincy'},
{14147,'seagers'},
{14148,'eb'},
{14169,'artur'},
{14192,'bbt'},
{14266,'a4'},
{14267,'acad'},
{14268,'beast'},
{14269,'brian'},
{14270,'dvid'},
{14271,'fil'},
{14272,'ghoul'},
{14273,'homeland'},
{14274,'kosmos'},
{14275,'malfoy'},
{14276,'marshm'},
{14277,'meow'},
{14278,'pchela'},
{14279,'roger'},
{14280,'lucif'},
{14337,'belik'},
{14339,'hran'},
{14341,'bratok'},
{14342,'conor'},
{14343,'daeneris'},
{14344,'eilish'},
{14345,'graims'},
{14346,'joel'},
{14347,'kratos'},
{14348,'levi'},
{14349,'merser'},
{14350,'mia'},
{14351,'reizor'},
{14352,'silver'},
{14353,'snoy'},
{14354,'tris'},
{14358,'kolabaka'},
{14925,'canae'},
{14926,'stark'},
{14938,'kalkin'},
{14939,'roblox'},
{14986,'friren'},
{14987,'itpedia'},
{15010,'bestavto'},
{15011,'bestavtobar'},
{15012,'bestclad'},
{15013,'bestcliver'},
{15014,'bestcr'},
{15015,'bestshaxt'},
{15016,'mortaljax'},
{15017,'mortalliu'},
{15018,'mortalnoob'},
{15019,'mortalsony'},
{15020,'shut'},
{15021,'mortaltsung'},
{15022,'mortraiden'},
{15023,'mortscorpion'},
{15024,'mortsub'},
{15065,'new1'},
{15066,'new2'},
{15067,'new3'},
{15068,'new4'},
{15069,'new5'},
{15070,'new6'},
{15071,'new7'},
{15072,'new8'},
{15073,'new9'},
{15074,'new10'},
{15075,'new11'},
{15076,'new12'},
{15077,'new13'},
{15078,'new14'},
{15079,'new15'},
{15080,'new16'},
{15081,'new17'},
{15082,'new18'},
{15083,'new19'},
{15084,'new20'},
{15086,'03bestcar'},
{15087,'03besthouse'},
{15088,'03bomj'},
{15089,'03bomj1'},
{15090,'03bomj2'},
{15091,'03brayant'},
{15092,'03chiken'},
{15093,'03cristiano'},
{15094,'03messi'},
{15095,'03ovechkin'},
{15096,'03usyk'},
{15097,'03zelenskiy'},
{15128,'fol1'},
{15129,'fol2'},
{15130,'fol3'},
{15131,'glent2'},
{15164,'armybomj1'},
{15165,'armybomj2'},
{15166,'bsty'},
{15176,'sahur'},
{15177,'shpio'},
{15179,'golem'},
{15194,'boatkid'},
{15224,'tron'},
{15225,'wolf1'},
{15226,'raragorn'},
{15227,'gats'},
{15228,'gimli'},
{15229,'galadriel'},
{15230,'frodo'},
{15231,'gandelf'},
{15232,'golum'},
{15267,'frank_big'},
{15268,'lich_big'},
{15269,'zomb1_n1'},
{15288,'zomb2_n2'},
{15289,'zomb3_n3'},
{15290,'ghos'},
{15296,'family1'},
{15297,'family2'},
{15298,'family3'},
{15299,'family4'},
{15300,'family5'},
{15301,'family6'},
{15302,'family7'},
{15303,'family8'},
{15304,'family9'},
{15305,'family10'},
{15306,'family11'},
{15307,'family12'},
{15308,'family13'},
{15309,'family14'},
{15310,'family15'},
{15311,'family16'},
{15312,'family17'},
{15313,'family18'},
{15314,'family19'},
{15315,'family20'},
{15316,'family21'},
{15317,'family22'},
{15318,'family23'},
{15319,'family24'},
{15320,'family25'},
{15321,'family26'},
{15322,'family27'},
{15323,'family28'},
{15324,'family29'},
{15325,'family30'},
{15400,'arab1'},
{15401,'arab2'},
{15402,'bomj1'},
{15403,'bomj3'},
{15404,'maneken'},
{15405,'bukin'},
{15406,'fenni'},
{15408,'frankg'},
{15409,'ghost'},
{15410,'iza'},
{15411,'katsu'},
{15412,'maysonv'},
{15413,'michael'},
{15440,'velma'},
{15441,'pcon'},
{15448,'hika'},
{15450,'phil'},
{15458,'vc_skin1'},
{15459,'vc_skin2'},
{15460,'vc_skin3'},
{15461,'vc_skin4'},
{15462,'vc_skin5'},
{15463,'vc_skin6'},
{15464,'vc_skin7'},
{15465,'vc_skin8'},
{15466,'vc_skin9'},
{15467,'vc_skin10'},
{15468,'vc_skin11'},
{15469,'vc_skin12'},
{15470,'vc_skin13'},
{15471,'vc_skin14'},
{15472,'vc_skin15'},
{15473,'vc_skin16'},
{15474,'vc_skin17'},
{15475,'vc_skin18'},
{15476,'vc_skin19'},
{15477,'vc_skin20'},
{15478,'vc_skin21'},
{15479,'vc_skin22'},
{15480,'vc_skin23'},
{15481,'vc_skin24'},
{15482,'vc_skin25'},
{15483,'vc_skin26'},
{15484,'vc_skin27'},
{15516,'carti'},
{15530,'ant'},
{15531,'antxs'},
{15532,'mary'},
{15533,'prbos'},
{15534,'prish'},
{15535,'raiden'},
{15536,'sidni'},
{15537,'spcfarmxs'},
{15538,'ham2'},
{15557,'vercetti'},
{15567,'zomb_big'},
{15570,'scooby'},
{15571,'scooby_hallowen'},
{15573,'werewolf'},
{15577,'antoha'},
{15578,'aqua'},
{15579,'beetlej'},
{15588,'csgo'},
{15589,'csparrow'},
{15593,'denji'},
{15596,'dpool'},
{15598,'dvoreck'},
{15600,'edit'},
{15601,'fester'},
{15603,'ghost_bomj'},
{15604,'ghost_cj'},
{15606,'ghost_ponchik'},
{15611,'ghost_stantz'},
{15612,'hyde'},
{15613,'jewish'},
{15614,'kolyan'},
{15615,'krug'},
{15616,'kult'},
{15617,'larisa'},
{15624,'arab3'},
{15625,'lego'},
{15633,'polyok2'},
{15644,'leps'},
{15645,'kirkov'},
{15696,'bomj001'},
{15697,'bomj002'},
{15698,'bomj003'},
{15699,'bomj004'},
{15700,'bomjclassic1'},
{15701,'bomjclassic2'},
{15702,'bomjclassic3'},
{15703,'bomjclassic4'},
{15704,'bomjclassic5'},
{15705,'bomjg001'},
{15706,'bomjg002'},
{15707,'leshen'},
{15709,'makima'},
{15712,'nsparrow'},
{15714,'durov'},
{15715,'hitok'},
{15716,'judge'},
{15717,'power'},
{15718,'sndk'},
{15719,'sherf'},
{15726,'slender2'},
{15727,'bigbomj1'},
{15728,'bigbomj2'},
{15729,'bigbomj3'},
{15732,'swensd'},
{15774,'sfpd1'},
{15775,'verka'},
{15789,'bojack'},
{15790,'viking'},
{15803,'bomjy'},
{15804,'spacehik'},
{15823,'antxl'},
{15825,'spedf'},
{15826,'spedm'},
{15827,'man_wolf'},
{15828,'bladev'},
{15867,'vovan'},
{15868,'wolvr'},
{15884,'zombie_man3'},
{15890,'blog1'},
{15891,'blog2'},
{15892,'blog3'},
{15893,'blog4'},
{15894,'blog5'},
{15895,'pcon2'},
{15896,'blog7'},
{15899,'tidex1'},
{15900,'tidex2'},
{15901,'tidex3'},
{15945,'bomjg1'},
{15947,'bomjg2'},
{15948,'bomjm'},
{15949,'bomz3'},
{15958,'reedus'},
{15966,'hnina'},
{15967,'hzombie1'},
{15968,'hzombie2'},
{15969,'hzombie3'},
{15970,'hzombie4'},
{15971,'hzombie5'},
{15972,'hzombie6'},
{15973,'hzombie7'},
{15974,'hzombie8'},
{15975,'hzombie9'},
{15976,'ork'},
{15977,'szombie1'},
{15978,'szombie2'},
{15979,'szombie3'},
{15980,'szombie5'},
{15981,'szombie4'},
{15982,'szombie6'},
{15983,'szombie7'},
{15984,'szombie8'},
{15985,'bigfoot_man'},
{15986,'clown_man'},
{15987,'fredi_street'},
{15988,'jayson_friday13'},
{15989,'mymia_man'},
{15990,'zombie_girl1'},
{15991,'zombie_man1'},
{15992,'zombie_man2'},
{15994,'zombie_man4'},
{16810,'bomz4'},
{16815,'gimpy_diffuse'},
{16816,'leatherface'},
{16817,'nlo'},
{16818,'piggsy'},
{16819,'yasher'},
{16820,'zombieevil'},
{16830,'snowman3'},
{16831,'cyberpunk_lucy'},
{16832,'cyberpunk_rebecca'},
{16833,'cyberpunk_david'},
{16834,'dora'},
{16835,'maybe_baby'},
{16836,'witch'},
{16837,'addams'},
{16838,'harly_queen'},
{16839,'scream'},
{16840,'alice_madness'},
{16841,'geralt_witcher'},
{16843,'trevor'},
{16844,'dark_elf'},
{16845,'leshiy_new'},
{16846,'light_elf'},
{16847,'chiken'},
{16848,'snowman1'},
{16849,'snowman2'},
{16850,'ciri_witcher'},
{16851,'albert_mironov'},
{16852,'valentin'},
{16853,'dsher'},
{16854,'usatiycop'},
{16891,'mayson'},
{16901,'jinx'},
{16902,'ortega'},
{16905,'svat'},
{16960,'admingirl1'},
{16961,'admingirl2'},
{16962,'adminman1'},
{16963,'adminman3'},
{16965,'adminman4'},
{16966,'adminman5'},
{16967,'adminman6'},
{16968,'adminman7'},
{16997,'security1'},
{16998,'security2'},
{16999,'security3'},
{17475,'security4'},
{17476,'willi'},
{17477,'tan'},
{17478,'snape'},
{17479,'ron'},
{17480,'luci'},
{17481,'hermiona'},
{17482,'harry'},
{17483,'hagrid'},
{17484,'draco'},
{18131,'aragon'},
{18132,'cbale'},
{18133,'gandalf'},
{18134,'gordon'},
{18135,'hansel'},
{18136,'johny'},
{18137,'kupidon'},
{18138,'legolas'},
{18139,'rblue'},
{18140,'rred'},
{18141,'rwhite'},
{18142,'stalin'},
{18143,'stiller'},
{18144,'tylerd'},
{18145,'beliy'},
{18146,'bodrov'},
{18147,'letov'},
{18148,'mavrodi'},
{18149,'bomj2'},
{18150,'drockw'},
{18151,'tsoy'},
{18162,'mehanika69'},
{18163,'kenobi'},
{18168,'vader'}
}
local SKIN_APPLY, SKIN_RESET, SKIN_ID, SKIN_ORIG, SKIN_CHECK = false, false, nil, nil, 0
function SKIN_SET(id)
    local ok, res, myId = pcall(sampGetPlayerIdByCharHandle, PLAYER_PED)
    if not ok or not res then return end
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt32(bs, myId)
    raknetBitStreamWriteInt32(bs, id)
    raknetEmulRpcReceiveBitStream(153, bs)
    raknetDeleteBitStream(bs)
end
pcall(function()
    local f = io.open(LOGFILE, 'r')
    if f then for l in f:lines() do LOG[#LOG + 1] = l end f:close() end
    while #LOG > 300 do table.remove(LOG, 1) end
end)
local function logAdd(line)
    LOG[#LOG + 1] = line
    if #LOG > 500 then table.remove(LOG, 1) end
    LOGVER = LOGVER + 1
    pcall(function()
        local f = io.open(LOGFILE, 'a')
        if f then f:write(line, '\n') f:close() end
    end)
end
local function logRaw(prefix, text)
    local ok, t = pcall(u8, tostring(text))
    if not ok then t = tostring(text) end
    t = t:gsub('{%x%x%x%x%x%x}', '')
    logAdd(os.date('[%H:%M:%S] ') .. prefix .. t)
end
local airSpeed = 0.3
FLY = { on = false, speed = 0 }
local airActive, airFistPrev = false, false
local okSE, sampev = pcall(require, 'samp.events')
if okSE and sampev then
    function sampev.onServerMessage(color, text) logRaw('', text) end
    function sampev.onSendChat(message) logRaw('> ', message) end
    function sampev.onSendCommand(cmd) logRaw('> ', cmd) end
    function sampev.onSetWeather(w) if T.blockWeather[0] or T.twOn[0] then return false end end
    function sampev.onSetPlayerTime(h, m) if T.twOn[0] then return false end end
    function sampev.onSetWorldTime(h) if T.twOn[0] then return false end end

    function sampev.onSendPlayerSync(data)
        if airActive and data and data.moveSpeed then
            local heading = math.rad(getCharHeading(PLAYER_PED))
            local amount = math.min(airSpeed, 1.0)
            data.moveSpeed.x = math.sin(-heading) * amount
            data.moveSpeed.y = math.cos(-heading) * amount
        end
    end
    function sampev.onSendVehicleSync(data)
        if not (data and data.moveSpeed) then return end
        if OX.braking and data.moveSpeed then data.moveSpeed.x, data.moveSpeed.y, data.moveSpeed.z = 0, 0, 0 end
        if T.carGod[0] then data.vehicleHealth = 1000.0 end
        if T.carSpeedhack[0] and not FLY.on then
            local ms = data.moveSpeed
            local mag = math.sqrt(ms.x * ms.x + ms.y * ms.y + ms.z * ms.z)
            local cap = 1.6
            if mag > cap then
                local k = cap / mag
                ms.x, ms.y, ms.z = ms.x * k, ms.y * k, ms.z * k
            end
        end
    end
    function sampev.onSendVehicleDamaged()
        if T.carGod[0] then return false end
    end
end

local LOGBUF = imgui.new.char[65536]()
local logShown = -1
local function logText()
    local parts, size = {}, 0
    for i = #LOG, 1, -1 do
        size = size + #LOG[i] + 1
        if size > 64000 then break end
        table.insert(parts, 1, LOG[i])
    end
    return table.concat(parts, '\n')
end
local function LogBody()
    if imgui.IsMouseClicked(0) then SCROLLED = false end
    imgui.BeginChild('##logl', V2(imgui.GetContentRegionAvail().x, P(420)), false)
    imgui.SetWindowFontScale(WS)
    local bw = imgui.CalcTextSize('Копировать').x + P(24)
    if #LOG == 0 then imgui.TextDisabled('Лог пуст') end
    for i = #LOG, math.max(1, #LOG - 150), -1 do
        local line = LOG[i]
        if imgui.Button('Копировать##lg' .. i, V2(bw, 0)) and not SCROLLED then
            imgui.SetClipboardText(line)
            msg('Сообщение скопировано')
        end
        imgui.SameLine(0, P(10))
        imgui.TextWrapped(line)
        imgui.Dummy(V2(1, P(2)))
    end
    if imgui.IsWindowHovered() and imgui.IsMouseDragging(0, 8) then
        SCROLLED = true
        imgui.SetScrollY(imgui.GetScrollY() - imgui.GetIO().MouseDelta.y)
    end
    imgui.EndChild()
    local w = (imgui.GetContentRegionAvail().x - P(8)) / 2
    if imgui.Button('Скопировать всё', V2(w, 0)) then
        imgui.SetClipboardText(logText())
        msg('Лог скопирован')
    end
    imgui.SameLine(0, P(8))
    if imgui.Button('Очистить', V2(w, 0)) then
        LOG = {}
        LOGVER = LOGVER + 1
        pcall(function() local f = io.open(LOGFILE, 'w') if f then f:close() end end)
    end
end

local widgetsOK, widgets = pcall(require, 'widgets')
local airWasInCar, airLastCar = false, nil
local airLastEnabled = false
local flySpeed = 0
local flyWasOn = false
local flyLastCar = nil
local playerFont = nil
pcall(function() playerFont = renderCreateFont('Arial', 18, 1 + 4) end)
local gtaESP = nil

pcall(function() gtaESP = ffi.load('GTASA') end)
pcall(function()
    ffi.cdef[[
        typedef struct OsirisRwV3d { float x; float y; float z; } OsirisRwV3d;
        void _ZN4CPed15GetBonePositionER5RwV3djb(void* thiz, OsirisRwV3d* posn, unsigned int bone, bool calledFromCam);
    ]]
end)
OX.skelDiag = false
if not gtaESP then pcall(function() gtaESP = ffi.load('libGTASA.so') end) end
local function getBonePosition(char, bone)
    assert(gtaESP and type(getCharPointer) == 'function', 'bone API unavailable')
    local pedptr = ffi.cast('void*', getCharPointer(char))
    local pos = ffi.new('OsirisRwV3d[1]')
    local fn
    pcall(function() fn = gtaESP and gtaESP._ZN4CPed15GetBonePositionER5RwV3djb end)
    if not fn then pcall(function() fn = ffi.C._ZN4CPed15GetBonePositionER5RwV3djb end) end
    if not fn then
        pcall(function() local l = ffi.load('GTASA'); fn = l._ZN4CPed15GetBonePositionER5RwV3djb end)
    end
    assert(fn, 'GetBonePosition symbol not found')
    fn(pedptr, pos, bone, false)
    return pos[0].x, pos[0].y, pos[0].z
end

local function rgbU32(key, alpha)
    local r = (T[key .. 'R'] and T[key .. 'R'][0] or 255) / 255
    local g = (T[key .. 'G'] and T[key .. 'G'][0] or 255) / 255
    local b = (T[key .. 'B'] and T[key .. 'B'][0] or 255) / 255
    return imgui.ColorConvertFloat4ToU32(V4(r, g, b, alpha or 1))
end

local function safeCall(fn, ...)
    if type(fn) ~= 'function' then return false end
    local ok, a, b, c, d = pcall(fn, ...)
    if not ok then return false end
    return true, a, b, c, d
end

local function getScreenPoint(x, y, z)
    if type(convert3DCoordsToScreenEx) == 'function' then
        local ok, visible, sx, sy = pcall(convert3DCoordsToScreenEx, x, y, z)
        if ok then
            if type(visible) == 'boolean' then return visible, sx, sy end
            if type(visible) == 'number' and type(sx) == 'number' then return true, visible, sx end
        end
    end
    if type(convert3DCoordsToScreen) == 'function' then
        local ok, sx, sy = pcall(convert3DCoordsToScreen, x, y, z)
        if ok and type(sx) == 'number' and type(sy) == 'number' then return true, sx, sy end
    end
    return false, 0, 0
end

local function worldPosForChar(char)
    if type(getOffsetFromCharInWorldCoords) == 'function' then
        local ok, x, y, z = pcall(getOffsetFromCharInWorldCoords, char, 0, 0, 0)
        if ok then return x, y, z end
    end
    if type(getCharCoordinates) == 'function' then
        local ok, x, y, z = pcall(getCharCoordinates, char)
        if ok then return x, y, z end
    end
end

local SKEL_PAIRS = {

    {3, 4}, {4, 5}, {5, 6}, {51, 52}, {52, 53}, {41, 42}, {42, 43},
    {31, 32}, {32, 33}, {33, 34}, {21, 22}, {22, 23}, {23, 24}, {2, 3},
    {2, 41}, {2, 51},
}

local SKEL_OFF = {
    [2] = {0, 0, 0.0}, [3] = {0, 0, 0.2}, [4] = {0, 0, 0.45}, [5] = {0, 0, 0.6}, [6] = {0, 0, 0.75},
    [21] = {-0.2, 0, 0.5}, [22] = {-0.3, 0, 0.5}, [23] = {-0.35, 0, 0.2}, [24] = {-0.35, 0, -0.05},
    [31] = {0.2, 0, 0.5}, [32] = {0.3, 0, 0.5}, [33] = {0.35, 0, 0.2}, [34] = {0.35, 0, -0.05},
    [41] = {0.12, 0, -0.05}, [42] = {0.12, 0, -0.5}, [43] = {0.12, 0, -0.9}, [44] = {0.12, 0.1, -1.0},
    [51] = {-0.12, 0, -0.05}, [52] = {-0.12, 0, -0.5}, [53] = {-0.12, 0, -0.9}, [54] = {-0.12, 0.1, -1.0},
}
local skelErr, skelNext = 0, 0
local function skelBone(char, bone)
    if not gtaESP and not OX.skelDiag then OX.skelDiag = true; msg('Skeleton: GTASA FFI not loaded, using fallback') end

    if gtaESP and (skelErr < 20 or os.clock() > skelNext) then
        local ok, x, y, z = pcall(getBonePosition, char, bone)
        if ok and type(x) == 'number' and x == x and y == y and z == z and (x ~= 0 or y ~= 0 or z ~= 0)
            and math.abs(x) < 20000 and math.abs(y) < 20000 then
            skelErr = 0
            return x, y, z
        end
        if not ok then
            if not OX.skelDiag then OX.skelDiag = true; msg('Skeleton bone error: ' .. tostring(x)) end
            skelErr = skelErr + 1
            if skelErr >= 20 then skelNext = os.clock() + 5 end
        end
    end
    local o = SKEL_OFF[bone]
    if not o then return end
    local ok, x, y, z = pcall(getOffsetFromCharInWorldCoords, char, o[1], o[2], o[3])
    if ok and type(x) == 'number' then return x, y, z end
end
local function drawSkeleton(char, draw)
    local pts = {}
    for _, p in ipairs(SKEL_PAIRS) do
        for _, bid in ipairs(p) do
            if pts[bid] == nil then
                local x, y, z = skelBone(char, bid)
                if x then
                    local vis, sx, sy = getScreenPoint(x, y, z)
                    pts[bid] = vis and { sx, sy } or false
                else
                    pts[bid] = false
                end
            end
        end
    end
    local col = rgbU32('espPSkel')
    for _, p in ipairs(SKEL_PAIRS) do
        local a, b = pts[p[1]], pts[p[2]]
        if a and b then draw:AddLine(V2(a[1], a[2]), V2(b[1], b[2]), col, 2.0) end
    end

    local h, n = pts[6], pts[5]
    if h and n then
        local r = math.max(3, math.sqrt((h[1] - n[1]) ^ 2 + (h[2] - n[2]) ^ 2) * 0.9)
        draw:AddCircle(V2(h[1], h[2]), r, col, 16, 2.0)
    end
end

PH_CACHE = {}
function PH_get(char, id)

    local hp, ap
    pcall(function() hp = tonumber(sampGetPlayerHealth(id)) end)
    pcall(function() ap = tonumber(sampGetPlayerArmor(id)) end)
    if not hp or hp ~= hp then pcall(function() hp = tonumber(getCharHealth(char)) end) end
    if not ap or ap ~= ap then pcall(function() ap = tonumber(getCharArmour(char)) end) end
    local c = PH_CACHE[id]
    if c and os.clock() - c.t < 0.5 then
        if not hp or hp ~= hp then hp = c.hp end
        if not ap or ap ~= ap then ap = c.ap end
    end
    hp, ap = hp or 0, ap or 0
    return math.max(0, math.min(100, hp)), math.max(0, math.min(100, ap))
end

local function drawPlayerESP()
    if not (T.espPBox[0] or T.espPNick[0] or T.espPDist[0] or T.espPTrace[0] or T.espPSkel[0]) then return end
    if type(getAllChars) ~= 'function' or type(sampGetPlayerIdByCharHandle) ~= 'function'
        or type(convert3DCoordsToScreenEx) ~= 'function' then return end

    local okDraw, draw = pcall(function() return imgui.GetBackgroundDrawList() end)
    if not okDraw or not draw then return end
    local okRes, sw, sh = pcall(getScreenResolution)
    if not okRes or type(sw) ~= 'number' or type(sh) ~= 'number' then return end

    local px, py, pz = 0, 0, 0
    pcall(function() px, py, pz = getCharCoordinates(PLAYER_PED) end)

    local okChars, chars = pcall(getAllChars)
    if not okChars or type(chars) ~= 'table' then return end

    for _, char in ipairs(chars) do
        pcall(function()
            if char == PLAYER_PED then return end
            if type(doesCharExist) == 'function' and not doesCharExist(char) then return end
            if type(isCharOnScreen) == 'function' and not isCharOnScreen(char) then return end

            local okId, found, id = pcall(sampGetPlayerIdByCharHandle, char)
            if not okId or not found or id == nil then return end

            local x, y, z
            if type(getOffsetFromCharInWorldCoords) == 'function' then
                local okPos
                okPos, x, y, z = pcall(getOffsetFromCharInWorldCoords, char, 0.0, 0.0, 0.0)
                if not okPos then x, y, z = nil, nil, nil end
            end
            if type(x) ~= 'number' or type(y) ~= 'number' or type(z) ~= 'number' then
                if type(getCharCoordinates) ~= 'function' then return end
                local okPos
                okPos, x, y, z = pcall(getCharCoordinates, char)
                if not okPos then return end
            end
            if type(x) ~= 'number' or type(y) ~= 'number' or type(z) ~= 'number' then return end

            local okHead, hv, hx, hy = pcall(convert3DCoordsToScreenEx, x, y, z + 1.0)
            local okFoot, fv, fx, fy = pcall(convert3DCoordsToScreenEx, x, y, z - 1.0)
            if not okHead or not okFoot or not hv or not fv
                or type(hx) ~= 'number' or type(hy) ~= 'number'
                or type(fx) ~= 'number' or type(fy) ~= 'number' then return end

            local top, bottom = math.min(hy, fy), math.max(hy, fy)
            local height = math.max(5, bottom - top)
            local width = math.max(3, height * 0.25)
            local left, right = hx - width, hx + width
            local boxCol, nickCol = rgbU32('espPBox'), rgbU32('espPNick')
            local hp, armour = PH_get(char, id)

            if T.espPBox[0] or T.espPNick[0] then
                if type(renderDrawBoxWithBorder) ~= 'function' then
                    draw:AddRect(V2(left, top), V2(right, bottom), boxCol, 0, 0, 1.5)
                end
                draw:AddRectFilled(V2(left - 5, top), V2(left - 2, bottom), imgui.ColorConvertFloat4ToU32(V4(0.12, 0.12, 0.12, 0.9)))
                if hp > 0 then
                    draw:AddRectFilled(V2(left - 5, bottom - height * hp / 100), V2(left - 2, bottom), imgui.ColorConvertFloat4ToU32(V4(0.2, 0.9, 0.25, 1)))
                end
                draw:AddRectFilled(V2(right + 2, top), V2(right + 5, bottom), imgui.ColorConvertFloat4ToU32(V4(0.12, 0.12, 0.12, 0.9)))
                if armour > 0 then
                    draw:AddRectFilled(V2(right + 2, bottom - height * armour / 100), V2(right + 5, bottom), imgui.ColorConvertFloat4ToU32(V4(0.25, 0.65, 1, 1)))
                end
            end

        end)
    end
end

imgui.OnFrame(function()
    return not (type(isGamePaused) == 'function' and isGamePaused())
end, function()
    pcall(drawPlayerESP)
end)

function OX.setPedPos(char, x, y, z)
    local okM = pcall(function()
        local ptr = getCharPointer(char)
        local mp = readMemory(ptr + 0x14, 4, false)
        local pp = mp + 0x30
        writeMemory(pp, 4, representFloatAsInt(x), false)
        writeMemory(pp + 4, 4, representFloatAsInt(y), false)
        writeMemory(pp + 8, 4, representFloatAsInt(z), false)
    end)
    if not okM then setCharCoordinatesNoOffset(char, x, y, z) end
end

function OX.movePed(x, y, z, offset)
    pcall(OX.setPedPos, PLAYER_PED, x, y, z)
    local ok, cx, cy, cz = pcall(getCharCoordinates, PLAYER_PED)
    if not ok or getDistanceBetweenCoords3d(cx, cy, cz, x, y, z) > 0.6 then
        if offset then setCharCoordinates(PLAYER_PED, x, y, z) else setCharCoordinatesNoOffset(PLAYER_PED, x, y, z) end
    end
end
OX.onFootAt, OX.inCarAt = 0, 0
if okSE and sampev then
    local pPS, pVS, pPAS = sampev.onSendPlayerSync, sampev.onSendVehicleSync, sampev.onSendPassengerSync
    function sampev.onSendPlayerSync(...) OX.onFootAt = os.clock(); if pPS then return pPS(...) end end
    function sampev.onSendVehicleSync(...) OX.inCarAt = os.clock(); if pVS then return pVS(...) end end
    function sampev.onSendPassengerSync(...) OX.inCarAt = os.clock(); if pPAS then return pPAS(...) end end
end
function OX.inCar()
    local ok, r = pcall(isCharInAnyCar, PLAYER_PED)
    if not (ok and r) then return false end
    if type(isCharOnFoot) == 'function' then
        local o, f = pcall(isCharOnFoot, PLAYER_PED)
        if o and f then return false end
    end
    if OX.onFootAt > OX.inCarAt then return false end
    return true
end

OX.sbBlock = 0
if okSE and sampev then
    local pAA = sampev.onApplyPlayerAnimation
    function sampev.onApplyPlayerAnimation(pid, ...)
        if os.clock() < OX.sbBlock then
            local ok, res, myId = pcall(sampGetPlayerIdByCharHandle, PLAYER_PED)
            if ok and res and myId == pid then return false end
        end
        if pAA then return pAA(pid, ...) end
    end
end
function OX.sbiv()
    OX.sbBlock = os.clock() + 1.2
    if OX.sbBusy then return end
    OX.sbBusy = true
    lua_thread.create(function()
        for _ = 1, 6 do
            pcall(OX.sbivOnce)
            wait(60)
        end
        OX.sbBusy = false
    end)
end

function OX.holdCar(car, sec)
    if not (car and doesVehicleExist(car)) then return end
    pcall(freezeCarPosition, car, true)
    pcall(setCarCollision, car, false)
    lua_thread.create(function()
        wait(math.floor(sec * 1000))
        pcall(function()
            if doesVehicleExist(car) then freezeCarPosition(car, false); setCarCollision(car, true) end
        end)
    end)
end

local function restoreAirBrake()
    OX.airVX, OX.airVY = 0, 0
    pcall(function()
        if airLastCar and type(doesVehicleExist) == 'function' and doesVehicleExist(airLastCar) and airWasInCar then
            freezeCarPosition(airLastCar, false)
            setCarCollision(airLastCar, true)
        end
        if not airWasInCar then
            freezeCharPosition(PLAYER_PED, false)
            setCharCollision(PLAYER_PED, true)
            if type(setCharVelocity) == 'function' then setCharVelocity(PLAYER_PED, 0.0, 0.0, 0.0) end
        end
    end)
    airWasInCar, airLastCar = false, nil
end

local function processSpecialWidgets()
    local delta = 0
    if OX.abUp then delta = delta + airSpeed / 2 end
    if OX.abDown then delta = delta - airSpeed / 2 end
    if WIDGET_ZOOM_IN and isWidgetPressed(WIDGET_ZOOM_IN) then delta = delta + airSpeed / 2 end
    if WIDGET_ZOOM_OUT and isWidgetPressed(WIDGET_ZOOM_OUT) then delta = delta - airSpeed / 2 end
    if WIDGET_VIDEO_POKER_ADD_COIN and isWidgetPressed(WIDGET_VIDEO_POKER_ADD_COIN) then
        airSpeed = math.min(3.5, airSpeed + 0.01)
        if type(printStringNow) == 'function' then printStringNow('Speed: ' .. string.format('%.2f', airSpeed), 500) end
    end
    if WIDGET_VIDEO_POKER_REMOVE_COIN and isWidgetPressed(WIDGET_VIDEO_POKER_REMOVE_COIN) then
        airSpeed = math.max(0.1, airSpeed - 0.01)
        if type(printStringNow) == 'function' then printStringNow('Speed: ' .. string.format('%.2f', airSpeed), 500) end
    end
    return delta
end

local function processAirBrake()
    if not widgetsOK or type(isWidgetPressedEx) ~= 'function' then return end
    local x1, y1, z1 = getActiveCameraCoordinates()
    local x, y, z = getActiveCameraPointAt()
    local angle = -math.rad(getHeadingFromVector2d(x - x1, y - y1))
    if isCharInAnyCar(PLAYER_PED) then
        local car = storeCarCharIsInNoSave(PLAYER_PED)
        if not OX.abInCar then
            OX.abSettleUntil = os.clock() + 0.5
        end
        OX.abInCar = true
        if OX.airFrozen then
            OX.airFrozen = false
            pcall(freezeCharPosition, PLAYER_PED, false)
            pcall(setCharCollision, PLAYER_PED, true)
        end
        if car and doesVehicleExist(car) and OX.abSettleUntil and os.clock() < OX.abSettleUntil then
            pcall(setCarRotationVelocity, car, 0, 0, 0)
            pcall(setCarVelocity, car, 0, 0, 0)
        end
        return
    else
        if OX.abInCar then
            OX.abInCar, OX.airFrozen = false, false
            pcall(clearCharTasksImmediately, PLAYER_PED)
            pcall(setPlayerControl, PLAYER_HANDLE, true)
            pcall(freezeCharPosition, PLAYER_PED, false)
            pcall(setCharCollision, PLAYER_PED, true)
            if type(restoreCameraJumpcut) == 'function' then pcall(restoreCameraJumpcut) end
            OX.abResume = os.clock() + 0.25
            return
        end
        if os.clock() < (OX.abResume or 0) then return end
        pcall(setPlayerControl, PLAYER_HANDLE, true)
        OX.airFrozen = true
        freezeCharPosition(PLAYER_PED, true)
        setCharCollision(PLAYER_PED, false)
        local result, ax, ay = isWidgetPressedEx(WIDGET_PED_MOVE, 0)
        if not result then ax, ay = 0, 0 end
        ax, ay = tonumber(ax) or 0, tonumber(ay) or 0
        if (ax or 0) == 0 and (ay or 0) == 0 and WIDGET_VEHICLE_STEER_ANALOG then
            local r2, bx, by = isWidgetPressedEx(WIDGET_VEHICLE_STEER_ANALOG, 0)
            if r2 and tonumber(bx) and tonumber(by) then ax, ay = bx, by end
        end
        local ix, iy = ax / 127, ay / 127
        local cx, cy, cz = getCharCoordinates(PLAYER_PED)
        local ox0, oy0 = cx, cy
        cx = cx - math.sin(angle) * airSpeed * iy + math.cos(angle) * airSpeed * ix
        cy = cy - math.cos(angle) * airSpeed * iy - math.sin(angle) * airSpeed * ix
        cz = cz + processSpecialWidgets()
        OX.airVX, OX.airVY = cx - ox0, cy - oy0
        setCharCoordinatesNoOffset(PLAYER_PED, cx, cy, cz)
        setCharHeading(PLAYER_PED, math.deg(-angle))
        if type(setCharVelocity) == 'function' then setCharVelocity(PLAYER_PED, 0.0, 0.0, 0.0) end
        if ix ~= 0 and type(restoreCameraJumpcut) == 'function' then restoreCameraJumpcut() end
    end
end

OX.MB = { edit = nil, ex = 0, ey = 0 }
OX.MBDim = { atr = { 260, 56 }, cw = { 260, 56 }, ab = { 260, 108 }, fly = { 96, 96 }, sb = { 96, 96 }, turn = { 96, 96 } }
OX.MBBody = {}
OX.MBF = bit.bor(imgui.WindowFlags.NoTitleBar, imgui.WindowFlags.NoResize, imgui.WindowFlags.NoMove,
    imgui.WindowFlags.NoScrollbar, imgui.WindowFlags.NoScrollWithMouse, imgui.WindowFlags.NoBackground,
    imgui.WindowFlags.NoSavedSettings, imgui.WindowFlags.NoFocusOnAppearing, imgui.WindowFlags.NoNav)
OX.MBF2 = bit.bor(OX.MBF, imgui.WindowFlags.NoBringToFrontOnFocus or 0)

function OX.MBpos(id)
    local sw, sh = getScreenResolution()
    local w, h = OX.MBDim[id][1] * K, OX.MBDim[id][2] * K
    local x, y
    if OX.MB.edit == id then
        x, y = OX.MB.ex, OX.MB.ey
    elseif T[id .. 'X'][0] >= 0 and T[id .. 'Y'][0] >= 0 then
        x, y = T[id .. 'X'][0], T[id .. 'Y'][0]
    else
        x = (sw - w) / 2
        if id == 'atr' then y = sh - 24 * K - h
        elseif id == 'cw' then y = sh - 96 * K - h
        elseif id == 'fly' then x, y = sw * 0.80, sh * 0.42
        elseif id == 'sb' then x, y = sw * 0.80, sh * 0.62
        elseif id == 'turn' then x, y = sw * 0.80, sh * 0.22
        else y = sh - 16 * K - h end
    end
    return clamp(x, 0, math.max(0, sw - w)), clamp(y, 0, math.max(0, sh - h))
end

function OX.MBtnAt(dl, id, x, y, w, h, label, on, editing)
    local clicked, held, hv = false, false, 0
    if not editing then
        imgui.SetCursorScreenPos(V2(x, y))
        imgui.InvisibleButton('##mb' .. id, V2(w, h))
        clicked = imgui.IsItemClicked(0)
        held = imgui.IsItemActive()
        hv = hoverAnim('mb' .. id, imgui.IsItemHovered() or held)
    end
    local a, b = V2(x, y), V2(x + w, y + h)
    local rr = h / 2
    glow(dl, x, y, x + w, y + h, rr, 9 * K, 0.04 + 0.05 * hv + (on and 0.05 or 0))
    if on then
        dl:AddRectFilled(a, b, AC(0.88 + 0.12 * hv), rr)
        dl:AddRectFilled(V2(x + rr * 0.6, y + 2 * K), V2(x + w - rr * 0.6, y + h * 0.45), U32(1, 1, 1, 0.10), rr)
    else
        dl:AddRectFilled(a, b, U32(0.035, 0.035, 0.04, 0.94), rr)
        dl:AddRectFilled(V2(x + rr * 0.6, y + 2 * K), V2(x + w - rr * 0.6, y + h * 0.45), U32(1, 1, 1, 0.04), rr)
        dl:AddRect(a, b, AC(0.55 + 0.45 * hv), rr, 0, 1.6 * K)
    end
    if held then dl:AddRectFilled(a, b, U32(0, 0, 0, 0.22), rr) end
    local col = on and ONC(1) or U32(0.96, 0.96, 0.96, 1)
    local cx, cy = x + w / 2, y + h / 2
    if label == '__up' or label == '__dn' then
        local s = h * 0.17
        local d = (label == '__up') and -1 or 1
        dl:AddTriangleFilled(V2(cx - s * 1.3, cy - d * s * 0.7), V2(cx + s * 1.3, cy - d * s * 0.7), V2(cx, cy + d * s * 0.9), col)
    else
        local ts = imgui.CalcTextSize(label)
        dl:AddText(V2(cx - ts.x / 2, cy - ts.y / 2), col, label)
    end
    return clicked, held
end

function OX.MWin(id, body)
    local w, h = OX.MBDim[id][1] * K, OX.MBDim[id][2] * K
    local x, y = OX.MBpos(id)
    local pad = 14 * K
    imgui.SetNextWindowPos(V2(x - pad, y - pad), imgui.Cond.Always)
    imgui.SetNextWindowSize(V2(w + pad * 2, h + pad * 2), imgui.Cond.Always)
    imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V2(pad, pad))
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, 0)
    imgui.Begin('##mbw_' .. id, nil, OX.MBF2)
    imgui.SetWindowFontScale(K)
    local dl = imgui.GetWindowDrawList()
    local p = imgui.GetCursorScreenPos()
    local ed = OX.MB.edit == id
    local okB, errB = pcall(body, dl, p.x, p.y, ed)
    if not okB and errB ~= OX.MBerr then OX.MBerr = errB; msg('Кнопки: ' .. tostring(errB)) end
    if ed then
        imgui.SetCursorScreenPos(p)
        imgui.InvisibleButton('##mbd' .. id, V2(w, h))
        if imgui.IsItemActive() and imgui.IsMouseDragging(0, 0) then
            local m = imgui.GetIO().MouseDelta
            local sw, sh = getScreenResolution()
            OX.MB.ex = clamp(OX.MB.ex + m.x, 0, math.max(0, sw - w))
            OX.MB.ey = clamp(OX.MB.ey + m.y, 0, math.max(0, sh - h))
        end
        dl:AddRect(V2(p.x - 5 * K, p.y - 5 * K), V2(p.x + w + 5 * K, p.y + h + 5 * K), AC(0.9), 18 * K, 0, 2 * K)
    end
    imgui.End()
    imgui.PopStyleVar(2)
end

function OX.MBSettings(id)
    Section('Положение кнопки')
    local w = imgui.GetContentRegionAvail().x
    if OX.Btn('Задать положение', w, true) then
        OX.MB.ex, OX.MB.ey = OX.MBpos(id)
        OX.MB.edit = id
        OX.MB.focused = false
        WinState[0] = false
    end
    imgui.Dummy(V2(1, P(4)))
    if OX.Btn('Сбросить положение', w, false) then
        T[id .. 'X'][0], T[id .. 'Y'][0] = -1, -1
    end
    imgui.Dummy(V2(1, P(4)))
end

function OX.MBCircle(dl, id, x, y, d, label, on, editing)
    local clicked, hv = false, 0
    if not editing then
        imgui.SetCursorScreenPos(V2(x, y))
        imgui.InvisibleButton('##mb' .. id, V2(d, d))
        clicked = imgui.IsItemClicked(0)
        hv = hoverAnim('mb' .. id, imgui.IsItemHovered() or imgui.IsItemActive())
    end
    local c, r = V2(x + d / 2, y + d / 2), d * 0.36
    local pulse = 0.5 + 0.5 * math.sin(os.clock() * 2.2)
    for i = 6, 1, -1 do dl:AddCircleFilled(c, r + 10 * K * i / 6, AC((on and 0.07 or 0.04) + 0.03 * hv), 48) end
    if on then
        dl:AddCircleFilled(c, r, AC(0.9 + 0.1 * hv), 48)
        dl:AddCircle(c, r + 4 * K + 2 * K * pulse, AC(0.5), 48, 2 * K)
    else
        dl:AddCircleFilled(c, r, U32(0.035, 0.035, 0.04, 0.94), 48)
        dl:AddCircle(c, r, AC(0.55 + 0.45 * hv), 48, 1.8 * K)
    end
    local ts = imgui.CalcTextSize(label)
    dl:AddText(V2(c.x - ts.x / 2, c.y - ts.y / 2), on and ONC(1) or U32(0.96, 0.96, 0.96, 1), label)
    return clicked
end

imgui.OnFrame(function() return OX.MB.edit ~= nil end, function(self)
    self.HideCursor = false
    LIGHT = false
    updateAccent()
    GA = 1
    local eid = OX.MB.edit
    if eid and OX.MBBody[eid] then OX.MWin(eid, OX.MBBody[eid]) end
    local sw, sh = getScreenResolution()
    local bw, bh, gp, pad = 190 * K, 52 * K, 14 * K, 12 * K
    imgui.SetNextWindowPos(V2(sw / 2 - (bw * 2 + gp + pad * 2) / 2, 20 * K), imgui.Cond.Always)
    imgui.SetNextWindowSize(V2(bw * 2 + gp + pad * 2, bh + pad * 2), imgui.Cond.Always)
    imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V2(pad, pad))
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, 0)
    if not OX.MB.focused then
        OX.MB.focused = true
        if imgui.SetNextWindowFocus then imgui.SetNextWindowFocus() end
    end
    imgui.Begin('##mb_edit', nil, OX.MBF)
    imgui.SetWindowFontScale(K)
    local dl = imgui.GetWindowDrawList()
    local p = imgui.GetCursorScreenPos()
    local okE, c, s = pcall(function()
        local s1 = OX.MBtnAt(dl, 'e_s', p.x, p.y, bw, bh, 'Сохранить', true, false)
        local c1 = OX.MBtnAt(dl, 'e_c', p.x + bw + gp, p.y, bw, bh, 'Отмена', false, false)
        return c1, s1
    end)
    if not okE then c, s = true, false end
    if s and eid then
        T[eid .. 'X'][0], T[eid .. 'Y'][0] = math.floor(OX.MB.ex), math.floor(OX.MB.ey)
    end
    if c or s then
        OX.MB.edit = nil
        OX.MB.focused = false
        WinState[0] = true
    end
    imgui.End()
    imgui.PopStyleVar(2)
end)

OX.abMsg = { t = -10, on = false }
function OX.abToast(on) OX.abMsg.t = os.clock(); OX.abMsg.on = on and true or false end
function OX.abToastDraw()
    local m = OX.abMsg
    local el = os.clock() - m.t
    if el > 1.0 or OX.paused() then return end
    if OX.abFont == nil then
        OX.abFont = false
        pcall(function() OX.abFont = renderCreateFont('Arial', 16, 1 + 4) end)
    end
    if not OX.abFont then return end
    local sw, sh = getScreenResolution()
    local txt = m.on and 'On' or 'Off'
    local len = renderGetFontDrawTextLength(OX.abFont, txt)
    local al = el > 0.7 and math.floor(255 * (1 - (el - 0.7) / 0.3)) or 255
    renderFontDrawText(OX.abFont, txt, (sw - len) / 2, sh * 0.62, al * 0x1000000 + (m.on and 0x59FF73 or 0xFF6666))
end

OX.MBBody.ab = function(dl, x, y, ed)
    local W, bh, g = 260 * K, 52 * K, 8 * K
    local y1 = y
    local lbl = 'AirBrake  x' .. string.format('%.1f', airSpeed)
    if OX.MBtnAt(dl, 'ab_t', x, y1, W, bh, lbl, airActive, ed) then
        airActive = not airActive
        OX.abToast(airActive)
    end
    local sw2, y2, bh2 = (W - g * 3) / 4, y1 + bh + g, 48 * K
    if OX.MBtnAt(dl, 'ab_m', x, y2, sw2, bh2, '-', false, ed) then airSpeed = math.max(0.1, airSpeed - 0.1) end
    local _, hu = OX.MBtnAt(dl, 'ab_u', x + (sw2 + g), y2, sw2, bh2, '__up', false, ed)
    local _, hd = OX.MBtnAt(dl, 'ab_d', x + (sw2 + g) * 2, y2, sw2, bh2, '__dn', false, ed)
    if OX.MBtnAt(dl, 'ab_p', x + (sw2 + g) * 3, y2, sw2, bh2, '+', false, ed) then airSpeed = math.min(3.5, airSpeed + 0.1) end
    if airActive and not ed then OX.abUp, OX.abDown = hu, hd end
end

imgui.OnFrame(function()
    return OX.MB.edit ~= 'ab' and T.airbrake[0] and widgetsOK and not WinState[0] and not (type(isGamePaused) == 'function' and isGamePaused())
end, function(self)
    self.HideCursor = true
    LIGHT = false
    updateAccent()
    GA = 1
    OX.abUp, OX.abDown = false, false
    OX.MWin('ab', OX.MBBody.ab)
end)

local function processFlyCar()
    if not widgetsOK or not isCharInAnyCar(PLAYER_PED) then FLY.speed = 0; return end
    local car = storeCarCharIsInNoSave(PLAYER_PED)
    local speed = getCarSpeed(car)
    local result, v1, v2 = isWidgetPressedEx(WIDGET_VEHICLE_STEER_ANALOG, 0)
    if result then setCarRotationVelocity(car, v2 / 64.0, 0.0, v1 / -64.0) end
    if isWidgetPressed(WIDGET_ACCELERATE) and speed <= 200.0 then FLY.speed = FLY.speed + 0.4 end
    if isWidgetPressed(WIDGET_BRAKE) then
        FLY.speed = FLY.speed - 0.3
        if FLY.speed < 0 then FLY.speed = 0 end
    end
    if isWidgetPressed(WIDGET_HANDBRAKE) then
        FLY.speed = 0
        setCarRotationVelocity(car, 0.0, 0.0, 0.0)
        setCarRoll(car, 0.0)
    end
    setCarForwardSpeed(car, FLY.speed)
end

local renderModels = {
    renderGift = { [19054] = 'Подарок', [19055] = 'Подарок', [19056] = 'Подарок', [19057] = 'Подарок', [19058] = 'Подарок' },
    renderTrash = { [2670] = 'Мусор', [2673] = 'Мусор', [2674] = 'Мусор', [2677] = 'Мусор' },
    renderStash = { [2680] = 'Клад', [16317] = 'Клад', [1271] = 'Клад', [16302] = 'Клад' },
    renderHighTree = { [729] = 'Дерево высшего качества' },
    renderApple = { [19576] = 'Яблоко/слива', [895] = 'Яблочное дерево' },
    renderPlum = { [19576] = 'Яблоко/слива', [883] = 'Сливовое дерево' },
    renderCoconut = { [19344] = 'Кокос', [674] = 'Кокосовое дерево' },
    renderGraffiti = { [1490] = 'Граффити', [1524] = 'Граффити', [1525] = 'Граффити', [1526] = 'Граффити', [1527] = 'Граффити', [1528] = 'Граффити', [1529] = 'Граффити', [1530] = 'Граффити', [1531] = 'Граффити', [14840] = 'Граффити', [17969] = 'Граффити', [18659] = 'Граффити', [18660] = 'Граффити', [18661] = 'Граффити', [18662] = 'Граффити', [18663] = 'Граффити', [18664] = 'Граффити', [18665] = 'Граффити', [18666] = 'Граффити', [18667] = 'Граффити' },
}
local function renderAnyEnabled()
    for key in pairs(renderModels) do if T[key] and T[key][0] then return true end end
    return false
end
local function renderLabelForModel(model)
    for key, models in pairs(renderModels) do
        if T[key] and T[key][0] and models[model] then return models[model] end
    end
end
local renderFont = nil
pcall(function() renderFont = renderCreateFont('Arial', 20, 1 + 4) end)
local function ensureFonts()
    if not playerFont then pcall(function() playerFont = renderCreateFont('Arial', 18, 1 + 4) end) end
    if not renderFont then pcall(function() renderFont = renderCreateFont('Arial', 20, 1 + 4) end) end
end

local cam = { active = false, x = 0, y = 0, z = 0, angZ = 0, angY = 0, hudHidden = false, nicksHidden = false }
local cameraOverrideWasActive = false
local trailerTarget = nil
local trailerButtonWasPressed = false

local function camSpeed() return math.max(0.01, math.min(2.0, T.freeCamSpeed[0] / 100)) end
local function camApply() setFixedCameraPosition(cam.x, cam.y, cam.z, 0.0, 0.0, 0.0) end
local function camUpdate()
    local rz, ry = math.rad(cam.angZ), math.rad(cam.angY)
    local cy = math.cos(ry)
    pointCameraAtPoint(cam.x + math.sin(rz) * cy, cam.y + math.cos(rz) * cy, cam.z + math.sin(ry), 2)
end

local function camStep(dz, pitch)
    local sp = camSpeed()
    local rz = math.rad(cam.angZ + dz)
    local k = pitch and math.cos(math.rad(cam.angY)) or 1.0
    cam.x = cam.x + math.sin(rz) * k * sp
    cam.y = cam.y + math.cos(rz) * k * sp
    if pitch then cam.z = cam.z + math.sin(math.rad(cam.angY)) * pitch * sp end
    camApply()
end
local function camForward() camStep(0, 1) end
local function camBack() camStep(180, -1) end
local function camLeft() camStep(-90) end
local function camRight() camStep(90) end
local function camLeftForward() camStep(-45, 1) end
local function camRightForward() camStep(45, 1) end
local function camLeftBack() camStep(-135, -1) end
local function camRightBack() camStep(135, -1) end
local function camUp() cam.z = cam.z + camSpeed(); camApply() end
local function camDown() cam.z = cam.z - camSpeed(); camApply() end
local function camAngle(dir)
    cam.angZ = (cam.angZ + dir * (1 + camSpeed() / 10)) % 360.0
    camUpdate()
end
local function camSpeedAdd(d)
    T.freeCamSpeed[0] = math.max(1, math.min(200, T.freeCamSpeed[0] + d))
    if type(printStringNow) == 'function' then
        pcall(printStringNow, '[FreeCam] Speed: ' .. string.format('%.2f', camSpeed()), 300)
    end
end
local function camJoystick(x, y)
    local nx, ny = x / 127.0, y / 127.0
    local sp = camSpeed()
    local rz = math.rad(cam.angZ)
    local ry = math.rad(cam.angY)
    local f = -ny
    local k = math.cos(ry)
    cam.x = cam.x + (math.sin(rz) * k * f + math.cos(rz) * nx) * sp
    cam.y = cam.y + (math.cos(rz) * k * f - math.sin(rz) * nx) * sp
    cam.z = cam.z + math.sin(ry) * f * sp
    camApply()
    camUpdate()
end

local function camHideNicks(hide)
    if type(getAllChars) ~= 'function' or type(raknetNewBitStream) ~= 'function' then return end
    for _, ch in ipairs(getAllChars()) do
        local ok, id = sampGetPlayerIdByCharHandle(ch)
        if ok then
            local bs = raknetNewBitStream()
            raknetBitStreamWriteInt16(bs, tonumber(id))
            raknetBitStreamWriteInt8(bs, hide and 0 or 1)
            raknetEmulRpcReceiveBitStream(80, bs)
            raknetDeleteBitStream(bs)
        end
    end
end

local function camOn()
    cam.x, cam.y, cam.z = getCharCoordinates(PLAYER_PED)
    cam.angZ = -getCharHeading(PLAYER_PED)
    cam.angY = 0.0
    cam.tZ, cam.tY = cam.angZ, cam.angY
    camApply()
    cam.active = true
    pcall(freezeCharPosition, PLAYER_PED, true)
    if T.camHideNicks[0] then pcall(camHideNicks, true); cam.nicksHidden = true end
end

local function camOff()
    cam.active = false
    pcall(freezeCharPosition, PLAYER_PED, false)
    pcall(restoreCameraJumpcut)
    pcall(setCameraBehindPlayer)
    if cam.hudHidden then
        pcall(displayRadar, true); pcall(displayHud, true)
        cam.hudHidden = false
    end
    if cam.nicksHidden then pcall(camHideNicks, false); cam.nicksHidden = false end
end

local function processFreeCam()
    if T.freeCam[0] and not cam.active then
        local ok = pcall(camOn)
        if not ok then cam.active = false; T.freeCam[0] = false end
        return
    elseif not T.freeCam[0] then
        if cam.active then camOff() end
        return
    end

    do
        local k = 1 - math.min(95, T.camSmooth[0]) / 100
        cam.tZ, cam.tY = cam.tZ or cam.angZ, cam.tY or cam.angY
        cam.angZ = cam.angZ + (cam.tZ - cam.angZ) * k
        cam.angY = cam.angY + (cam.tY - cam.angY) * k
    end
    camUpdate()

    if T.camHideHud[0] and not cam.hudHidden then
        pcall(displayRadar, false); pcall(displayHud, false); cam.hudHidden = true
    elseif not T.camHideHud[0] and cam.hudHidden then
        pcall(displayRadar, true); pcall(displayHud, true); cam.hudHidden = false
    end

    if T.camHideNicks[0] and not cam.nicksHidden then
        pcall(camHideNicks, true); cam.nicksHidden = true
    elseif not T.camHideNicks[0] and cam.nicksHidden then
        pcall(camHideNicks, false); cam.nicksHidden = false
    end

    if not widgetsOK then return end
    if WIDGET_ZOOM_IN and isWidgetPressed(WIDGET_ZOOM_IN) then camSpeedAdd(1) end
    if WIDGET_ZOOM_OUT and isWidgetPressed(WIDGET_ZOOM_OUT) then camSpeedAdd(-1) end
    if WIDGET_CRANE_UP and isWidgetPressed(WIDGET_CRANE_UP) then camUp() end
    if WIDGET_CRANE_DOWN and isWidgetPressed(WIDGET_CRANE_DOWN) then camDown() end
    if WIDGET_RACE_LEFT and isWidgetPressed(WIDGET_RACE_LEFT) then camAngle(-1) end
    if WIDGET_RACE_RIGHT and isWidgetPressed(WIDGET_RACE_RIGHT) then camAngle(1) end
    if WIDGET_PED_MOVE then
        local ok, pressed, ax, ay = pcall(isWidgetPressedEx, WIDGET_PED_MOVE, 0)
        if not (ok and pressed and ax and ay and (ax ~= 0 or ay ~= 0)) and WIDGET_VEHICLE_STEER_ANALOG then
            ok, pressed, ax, ay = pcall(isWidgetPressedEx, WIDGET_VEHICLE_STEER_ANALOG, 0)
        end
        if ok and pressed and ax and ay and (ax ~= 0 or ay ~= 0) then camJoystick(ax, ay) end
    end
    if WIDGET_MISSION_CANCEL and isWidgetPressed(WIDGET_MISSION_CANCEL) then
        T.freeCam[0] = false
        camOff()
    end
end

if okSE and sampev then
    local prevAim = sampev.onSendAimSync
    function sampev.onSendAimSync(data, ...)
        if cam.active then return false end
        pcall(function()
            local t = OX.abT
            if T.aimbot[0] and t and os.clock() - t.t < 0.25 and data and data.camPos and data.camFront then
                local dx, dy, dz = t.x - data.camPos.x, t.y - data.camPos.y, t.z - data.camPos.z
                local len = math.sqrt(dx * dx + dy * dy + dz * dz)
                if len > 0.01 then
                    data.camFront.x, data.camFront.y, data.camFront.z = dx / len, dy / len, dz / len
                    local x1, y1, z1 = data.camPos.x, data.camPos.y, data.camPos.z
                    local d2 = math.sqrt(dx * dx + dy * dy)
                    local targetH = math.rad(getHeadingFromVector2d(dx, dy) - 90)
                    local targetV = -math.atan2(dz, d2)
                end
            end
        end)
        if prevAim then return prevAim(data, ...) end
    end
    local prevBubble = sampev.onPlayerChatBubble
    function sampev.onPlayerChatBubble(pid, color, distance, duration, message)
        if cam.active and T.camBubbles[0] then return { pid, color, 9999, duration, message } end
        if prevBubble then return prevBubble(pid, color, distance, duration, message) end
    end
end

local function processCamera()
    local cameraOverride = T.cameraFov[0] or T.cameraZoom[0]
    if cameraOverride then
        cameraOverrideWasActive = true
        local fov = T.cameraZoom[0] and T.cameraZoomValue[0] or T.cameraFovValue[0]
        if type(cameraSetLerpFov) == 'function' then pcall(cameraSetLerpFov, fov, fov, 100, true) end
    elseif cameraOverrideWasActive then
        cameraOverrideWasActive = false
        if type(restoreCameraJumpcut) == 'function' then pcall(restoreCameraJumpcut) end
    end

    processFreeCam()
end

ATR_CLICK = false
ATR_SHOW = false
OX.trailerModels = { [435] = true, [450] = true, [591] = true, [606] = true, [607] = true, [608] = true, [610] = true, [611] = true, [584] = true }
local function processTrailer()
    local click = ATR_CLICK
    ATR_CLICK = false
    ATR_SHOW = false
    if not T.attachTrailer[0] then trailerTarget = nil return end
    if isCharInAnyCar(PLAYER_PED) and getDriverOfCar(getCarCharIsUsing(PLAYER_PED)) == PLAYER_PED then
        ATR_SHOW = true
        local cab = getCarCharIsUsing(PLAYER_PED)
        local rad = T.trailerRadius[0]
        local sw, sh = getScreenResolution()
        local x, y = sw / 2 - rad / 2, sh / 3.3 - rad / 2
        if T.atrBox[0] then
            renderDrawLine(x, y, x + rad, y, 3, -1)
            renderDrawLine(x, y, x, y + rad + 3, 3, -1)
            renderDrawLine(x, y + rad, x + rad, y + rad, 3, -1)
            renderDrawLine(x + rad, y, x + rad, y + rad, 3, -1)
        end
        local clear = true
        local px, py, pz = getCharCoordinates(PLAYER_PED)
        for _, veh in ipairs(getAllVehicles()) do
            if veh ~= cab then
                local xx, yy, zz = getCarCoordinates(veh)
                local sx, sy = convert3DCoordsToScreen(xx, yy, zz)
                if sx and sy and sx >= x and sx <= x + rad and sy >= y and sy <= y + rad and isCarOnScreen(veh)
                    and getDistanceBetweenCoords3d(px, py, pz, xx, yy, zz) <= 20 then
                    if T.atrBox[0] then renderDrawLine(sx, sy, x + rad / 2, y + rad / 2, 3, -1) end
                    trailerTarget = veh
                    clear = false
                    break
                end
            end
        end
        if clear then trailerTarget = nil end
        local okp, pressed = pcall(isWidgetPressed, WIDGET_ARCADE_RESET)
        pressed = okp and pressed or false
        if (pressed and not OX.atrWas) or click then
            local t = trailerTarget
            if t and doesVehicleExist(t) then
                if isTrailerAttachedToCab(t, cab) then
                    detachTrailerFromCab(t, cab)
                else
                    lua_thread.create(function()
                        pcall(function()
                            local bx, by, bz = getOffsetFromCarInWorldCoords(cab, 0.0, -7.0, 0.0)
                            setCarHeading(t, getCarHeading(cab))
                            setCarCoordinates(t, bx, by, bz)
                            for _ = 1, 8 do
                                wait(60)
                                if not (doesVehicleExist(t) and doesVehicleExist(cab)) then break end
                                local rx, ry, rz = getOffsetFromCarInWorldCoords(cab, 0.0, -7.0, 0.0)
                                if not isTrailerAttachedToCab(t, cab) then
                                    setCarHeading(t, getCarHeading(cab))
                                    setCarCoordinates(t, rx, ry, rz)
                                    attachTrailerToCab(t, cab)
                                end
                            end
                        end)
                    end)
                end
            end
        end
        OX.atrWas = pressed
    else
        trailerTarget = nil
    end
end

local function processRender()
    if OX.paused() then return end
    if renderFont and T.renderRuda[0] and type(sampIs3dTextDefined) == 'function' and type(sampGet3dTextInfoById) == 'function' then
        for id = 0, 2048 do
            pcall(function()
                if sampIs3dTextDefined(id) then
                    local text, _, x, y, z = sampGet3dTextInfoById(id)
                    if type(text) == 'string' and text:find(u8:decode('ресурсов'), 1, true) and isPointOnScreen(x,y,z,3.0) then
                        local px,py,pz = getCharCoordinates(PLAYER_PED)
                        local sx,sy = convert3DCoordsToScreen(x,y,z); local pxs,pys = convert3DCoordsToScreen(px,py,pz)
                        local dist = math.floor(getDistanceBetweenCoords3d(x,y,z,px,py,pz))
                        renderDrawLine(sx,sy,pxs,pys,2,0xB8B8FCFF)
                        renderFontDrawText(renderFont, u8:decode('Руда\nDIST: '..dist..'m'), sx,sy,-1)
                    end
                end
            end)
        end
    end
    if renderFont and T.renderDeer[0] and type(getAllChars) == 'function' then
        pcall(function()
            local px,py,pz = getCharCoordinates(PLAYER_PED)
            local sx,sy = convert3DCoordsToScreen(px,py,pz)
            for _, ch in ipairs(getAllChars()) do
                if ch ~= PLAYER_PED and getCharModel(ch) == 3150 then
                    local x,y,z = getCharCoordinates(ch)
                    if isPointOnScreen(x,y,z,0) then
                        local tx,ty = convert3DCoordsToScreen(x,y,z)
                        local d = math.floor(getDistanceBetweenCoords3d(px,py,pz,x,y,z))
                        renderDrawLine(sx,sy,tx,ty,1,0xB8B8FCFF)
                        renderFontDrawText(renderFont, u8:decode('Олень\nDIST: '..d..'m'), tx,ty,-1)
                    end
                end
            end
        end)
    end
    if renderFont and renderAnyEnabled() and type(getAllObjects) == 'function' then
        pcall(function()
            local px,py,pz = getCharCoordinates(PLAYER_PED)
            local sx,sy = convert3DCoordsToScreen(px,py,pz)
            for _, obj in pairs(getAllObjects()) do
                pcall(function()
                    if (type(isObjectOnScreen) ~= 'function' or isObjectOnScreen(obj)) then
                        local label = renderLabelForModel(getObjectModel(obj))
                        if label then
                            local resObj, x, y, z = getObjectCoordinates(obj)
                            if resObj and type(x) == 'number' and type(y) == 'number' and type(z) == 'number' then
                                local dist = math.floor(getDistanceBetweenCoords3d(px,py,pz,x,y,z))
                                local tx,ty = convert3DCoordsToScreen(x,y,z)
                                renderDrawLine(sx,sy,tx,ty,1,0xB8B8FCFF)
                                renderFontDrawText(renderFont, u8:decode(label..'\nDIST: '..dist..'m'), tx,ty,-1)
                            end
                        end
                    end
                end)
            end
        end)
    end
end

local MKX = {
    targetId = -1, targetPed = nil, bikeWas = false, lastBlip = nil,
    weapons = {
        [22] = { dmg = 8.25,  distance = 35 },  [23] = { dmg = 13.2,  distance = 35 },
        [24] = { dmg = 46.2,  distance = 35 },  [25] = { dmg = 3.3,   distance = 40 },
        [26] = { dmg = 3.3,   distance = 35 },  [27] = { dmg = 4.95,  distance = 40 },
        [28] = { dmg = 6.6,   distance = 35 },  [29] = { dmg = 8.25,  distance = 45 },
        [30] = { dmg = 9.9,   distance = 70 },  [31] = { dmg = 9.9,   distance = 90 },
        [32] = { dmg = 6.6,   distance = 35 },  [33] = { dmg = 24.75, distance = 100 },
        [34] = { dmg = 41.25, distance = 320 }, [38] = { dmg = 46.2,  distance = 75 },
    },
    rapidAnims = { 'PYTHON_CROUCHFIRE', 'PYTHON_FIRE', 'PYTHON_FIRE_POOR', 'PYTHON_CROUCHRELOAD',
        'RIFLE_CROUCHFIRE', 'RIFLE_CROUCHLOAD', 'RIFLE_FIRE', 'RIFLE_FIRE_POOR', 'RIFLE_LOAD',
        'SHOTGUN_CROUCHFIRE', 'SHOTGUN_FIRE', 'SHOTGUN_FIRE_POOR', 'SILENCED_CROUCH_RELOAD',
        'SILENCED_CROUCH_FIRE', 'SILENCED_FIRE', 'SILENCED_RELOAD', 'TEC_crouchfire', 'TEC_crouchreload',
        'TEC_fire', 'TEC_reload', 'UZI_crouchfire', 'UZI_crouchreload', 'UZI_fire', 'UZI_fire_poor',
        'UZI_reload', 'idle_rocket', 'Rocket_Fire', 'run_rocket', 'walk_rocket', 'WALK_start_rocket',
        'WEAPON_sniper',
        'colt_crouchfire', 'colt_fire', 'colt_reload', 'deagle_crouchfire', 'deagle_fire', 'deagle_reload',
        'M4_crouchfire', 'M4_fire', 'M4_reload', 'AK_crouchfire', 'AK_fire', 'AK_reload',
        'MP5_crouchfire', 'MP5_fire', 'MP5_reload', 'SPAS12_crouchfire', 'SPAS12_fire', 'SPAS12_reload' },
}

function MKX.rand() return math.random(-50, 50) / 100 end

function MKX.radiusPx()
    local w = select(1, getScreenResolution())
    local fov = getCameraFov()
    if not fov or fov <= 0 then fov = 70 end
    return ((w / 2) / fov) * T.saFov[0]
end

function MKX.rgbaSplit(c)
    return bit.band(bit.rshift(c, 24), 0xFF), bit.band(bit.rshift(c, 16), 0xFF),
        bit.band(bit.rshift(c, 8), 0xFF), bit.band(c, 0xFF)
end
function MKX.rgbaJoin(r, g, b, a)
    return bit.bor(a, bit.lshift(b, 8), bit.lshift(g, 16), bit.lshift(r, 24))
end

function MKX.frontendClick(interfaceid, id, subid, json)
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 63)
    raknetBitStreamWriteInt8(bs, interfaceid)
    raknetBitStreamWriteInt32(bs, id)
    raknetBitStreamWriteInt32(bs, subid)
    raknetBitStreamWriteInt32(bs, #json)
    raknetBitStreamWriteString(bs, json)
    raknetSendBitStreamEx(bs, 1, 10, 1)
    raknetDeleteBitStream(bs)
end
function MKX.interfaceLoaded(interfaceid, flag)
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 66)
    raknetBitStreamWriteInt8(bs, interfaceid)
    raknetBitStreamWriteBool(bs, flag)
    raknetSendBitStreamEx(bs, 1, 10, 1)
    raknetDeleteBitStream(bs)
end

pcall(function()
    addEventHandler('onReceivePacket', function(id, bs)
        if not T.anticaptcha[0] or id ~= 220 then return end
        raknetBitStreamIgnoreBits(bs, 8)
        local ptype = raknetBitStreamReadInt8(bs)
        if ptype == 84 then
            local interfaceid = raknetBitStreamReadInt8(bs)
            raknetBitStreamReadInt8(bs)
            if interfaceid == 81 then
                lua_thread.create(function()
                    wait(100)
                    MKX.frontendClick(81, 0, 0, '')
                end)
                return false
            end
        elseif ptype == 62 then
            local interfaceid = raknetBitStreamReadInt8(bs)
            local toggle = raknetBitStreamReadBool(bs)
            if interfaceid == 81 then
                MKX.interfaceLoaded(81, toggle)
                return false
            end
        end
    end)
end)

if okSE and sampev then

    function sampev.onTogglePlayerControllable(controllable)
        if T.antifreeze[0] or (os.clock() < (OX.sbBlock or 0) and not controllable) then return false end
    end

    function sampev.onSetVehicleParamsEx(vehicleId, params, doors, windows)
        if T.carFuel[0] and type(params) == 'table' then
            local ok, h = pcall(sampGetCarHandleBySampVehicleId, vehicleId)
            if ok and h and isCharInCar(PLAYER_PED, h) then
                params.engine = 1
                return { vehicleId, params, doors, windows }
            end
        end
    end

    function sampev.onSetVehicleHealth(vehicleId, health)
        if T.carGod[0] then
            local ok, h = pcall(sampGetCarHandleBySampVehicleId, vehicleId)
            if ok and h and isCharInCar(PLAYER_PED, h) then return false end
        end
    end

    function sampev.onSetCheckpoint(position, radius)
        if position then OX.mark = { x = position.x, y = position.y, z = position.z } end
    end
    function sampev.onSetRaceCheckpoint(type, position, nextPosition, size)
        if position then OX.mark = { x = position.x, y = position.y, z = position.z } end
    end
    function sampev.onSetMapIcon(iconId, position, type, color, style)
        if position and iconId ~= 0 then OX.mark = { x = position.x, y = position.y, z = position.z } end
    end
    function sampev.onCreateObject(objectId, data)
        if OX.blockFn and data and OX.blockFn(data.modelId) then return false end
    end
    function sampev.onSendTakeDamage(playerId, damage, weapon, bodypart)
        if T.antiFall[0] and weapon == 54 then return false end
        if T.antiCarskill[0] and (weapon == 49 or weapon == 50) then return false end
    end

    function sampev.onPlayerStreamIn(id, team, model, position, rotation, color, fight)
        if T.antiCol[0] then
            lua_thread.create(function()
                wait(0)
                pcall(function()
                    local ok, ch = sampGetCharHandleBySampPlayerId(id)
                    if ok and doesCharExist(ch) then setCharCollision(ch, false) end
                end)
            end)
        end
        if T.antimask[0] then
            local r, g, b, a = MKX.rgbaSplit(color)
            if a >= 0 and a <= 4 then
                return { id, team, model, position, rotation, MKX.rgbaJoin(0, 0, 0, 0xAA), fight }
            end
        end
    end
    function sampev.onSetPlayerColor(id, color)
        if T.antimask[0] then
            local r, g, b, a = MKX.rgbaSplit(color)
            if a >= 0 and a <= 4 then
                local bs = raknetNewBitStream()
                raknetBitStreamWriteInt16(bs, id)
                raknetBitStreamWriteInt32(bs, MKX.rgbaJoin(0, 0, 0, 0xAA))
                raknetEmulRpcReceiveBitStream(72, bs)
                raknetDeleteBitStream(bs)
                return false
            end
        end
    end

    function sampev.onPlayerSync(playerId, data)
        if data and data.health then PH_CACHE[playerId] = { hp = data.health, ap = data.armor or 0, t = os.clock() } end
        if T.antiCol[0] then
            pcall(function()
                local ok, ch = sampGetCharHandleBySampPlayerId(playerId)
                if ok and doesCharExist(ch) then setCharCollision(ch, false) end
            end)
        end
    end
    function sampev.onVehicleSync(playerId, vehicleId, data)
        if data and data.playerHealth then PH_CACHE[playerId] = { hp = data.playerHealth, ap = data.armor or 0, t = os.clock() } end
        if T.antiCol[0] then
            pcall(function()
                local ok, car = sampGetCarHandleBySampVehicleId(vehicleId)
                if ok and doesVehicleExist(car) then setCarCollision(car, false) end
            end)
        end
    end

    function sampev.onSetPlayerSkillLevel(playerId, skill, level)
        if T.fakeSkills[0] then return false end
    end

    function sampev.onSendBulletSync(sync)
        pcall(function()
            if not (T.silentaim[0] or T.wallbang[0]) then return end
            if sync.targetType == 1 then return end
            local wid = getCurrentCharWeapon(PLAYER_PED)
            local weapon = MKX.weapons[wid]
            if not weapon then return end
            local mx, my, mz = getCharCoordinates(PLAYER_PED)
            local tgt, wall = nil, false
            if T.silentaim[0] and (GUN.sa.id < 0 or not GUN.sa.ped) then
                local t = GUN.find(T.saFov[0], T.saUseWeaponDist[0] and weapon.distance or T.saDistance[0], T.saWallCheck[0], true)
                if t then GUN.sa = t end
            end

            if T.wallbang[0] and GUN.wb.id >= 0 and GUN.wb.ped and doesCharExist(GUN.wb.ped) then
                local x, y, z = getCharCoordinates(GUN.wb.ped)
                if not isLineOfSightClear(mx, my, mz, x, y, z, true, true, false, true, false) then
                    tgt, wall = GUN.wb, true
                end
            end
            if not tgt and T.silentaim[0] and GUN.sa.id >= 0 and GUN.sa.ped and doesCharExist(GUN.sa.ped) then
                if T.saChance[0] < 100 and math.random(1, 100) > T.saChance[0] then return end
                local x, y, z = getCharCoordinates(GUN.sa.ped)
                if T.saWallCheck[0] and not GUN.los(mx, my, mz, x, y, z, true) then return end
                tgt = GUN.sa
            end
            if not tgt then return end
            local x, y, z = getCharCoordinates(tgt.ped)
            if T.saHead[0] and not wall then z = z + 0.6 end
            sync.targetType = 1
            sync.targetId = tgt.id
            sync.center = { x = MKX.rand(), y = MKX.rand(), z = MKX.rand() }
            sync.target = { x = x + MKX.rand(), y = y + MKX.rand(), z = z + MKX.rand() }
            local sa = (tgt == GUN.sa)
            local miss = sa and T.saMisses[0] and math.random(1, 100) <= T.saMissRatio[0]
            if sa and T.saRemoveAmmo[0] then pcall(addAmmoToChar, PLAYER_PED, wid, -1) end
            local part = T.saHead[0] and 9 or 3
            if not miss then
                OX.giveDamage(tgt.id, weapon.dmg, wid, part)
                if sa and T.saDouble[0] then
                    OX.giveDamage(tgt.id, weapon.dmg, wid, part)
                    if T.saTriple[0] then OX.giveDamage(tgt.id, weapon.dmg, wid, part) end
                end
            end
            if sa and T.saPrintString[0] then
                pcall(printStringNow, miss and 'Shot missed' or string.format('Player ~r~%d ~w~damaged', tgt.id), 500)
            end
        end)
    end
end

function OX.giveDamage(id, dmg, wid, part)
    if type(sampSendGiveDamage) == 'function' and pcall(sampSendGiveDamage, id, dmg, wid, part) then return end
    pcall(function()
        local bs = raknetNewBitStream()
        raknetBitStreamWriteBool(bs, true)
        raknetBitStreamWriteInt16(bs, id)
        raknetBitStreamWriteFloat(bs, dmg)
        raknetBitStreamWriteInt32(bs, wid)
        raknetBitStreamWriteInt32(bs, part)
        raknetSendRpc(115, bs)
        raknetDeleteBitStream(bs)
    end)
end

GUN = { sa = { id = -1 }, wb = { id = -1 }, ab = { id = -1 } }
function GUN.los(x1, y1, z1, x2, y2, z2, sa)
    if sa then
        return isLineOfSightClear(x1, y1, z1, x2, y2, z2, not T.saIgnoreObj[0], not T.saIgnoreCars[0], false, not T.saIgnoreObj[0], false)
    end
    return isLineOfSightClear(x1, y1, z1, x2, y2, z2, true, true, false, true, false)
end
function GUN.find(fovDeg, range, needLos, sa)
    local xw, yw = getScreenResolution()
    local cx, cy = xw / 2, yw / 2.5
    if sa then cx, cy = cx + T.saOffX[0], cy + T.saOffY[0] end
    local fov = getCameraFov()
    if not fov or fov <= 0 then fov = 70 end
    local rad = ((xw / 2) / fov) * fovDeg
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    local best, bd = nil, math.huge
    for _, ch in ipairs(getAllChars()) do
        if ch ~= PLAYER_PED and doesCharExist(ch) and isCharOnScreen(ch) then
            local okId, id = sampGetPlayerIdByCharHandle(ch)
            if okId and not isCharDead(ch) then
                local x, y, z = getCharCoordinates(ch)
                local sx, sy = convert3DCoordsToScreen(x, y, z)
                if sx then
                    local d2 = math.sqrt((sx - cx) ^ 2 + (sy - cy) ^ 2)
                    if d2 <= rad and d2 < bd and getDistanceBetweenCoords3d(px, py, pz, x, y, z) <= range
                        and (not needLos or GUN.los(px, py, pz, x, y, z, sa)) then
                        best, bd = { ped = ch, id = id, sx = sx, sy = sy, x = x, y = y, z = z }, d2
                    end
                end
            end
        end
    end
    return best
end

imgui.OnFrame(function()
    return (T.silentaim[0] or T.wallbang[0] or T.aimbot[0]) and not OX.paused()
end, function(self)
    self.HideCursor = true
    pcall(function()
        local xw, yw = getScreenResolution()
        local cx, cy = xw / 2, yw / 2.5
        local dl = imgui.GetBackgroundDrawList()
        local c = imgui.ColorConvertFloat4ToU32
        GUN.sa, GUN.wb, GUN.ab = { id = -1 }, { id = -1 }, { id = -1 }
        MKX.targetId, MKX.targetPed = -1, nil
        if not isCharOnFoot(PLAYER_PED) then return end
        local wid = getCurrentCharWeapon(PLAYER_PED)
        local weapon = MKX.weapons[wid]
        local sx0, sy0 = cx + T.saOffX[0], cy + T.saOffY[0]
        if T.silentaim[0] and T.saCircle[0] then
            local rad = MKX.radiusPx()
            if T.saFpsCircle[0] then
                dl:AddCircle(V2(sx0, sy0), rad, c(V4(1, 1, 1, 0.7)), 48, 2)
            else
                dl:AddCircleFilled(V2(sx0, sy0), 3, c(V4(1, 1, 1, 1)), 32)
                dl:AddCircleFilled(V2(sx0, sy0), rad, c(V4(1, 1, 1, 0.12)), 96)
                dl:AddCircle(V2(sx0, sy0), rad, c(V4(1, 1, 1, 0.7)), 96, 2)
            end
        end
        if not weapon and not T.aimbot[0] then return end
        local function line(t)
            dl:AddLine(V2(sx0, sy0), V2(t.sx, t.sy), c(V4(1, 1, 1, 1)), 2)
            dl:AddCircleFilled(V2(t.sx, t.sy), 3, c(V4(1, 1, 1, 1)), 16)
        end
        if weapon and T.silentaim[0] then
            local t = GUN.find(T.saFov[0], T.saUseWeaponDist[0] and weapon.distance or T.saDistance[0], T.saWallCheck[0], true)
            if t then GUN.sa = t; MKX.targetId, MKX.targetPed = t.id, t.ped; if T.saLine[0] then line(t) end end
        end
        if weapon and T.wallbang[0] then
            local t = GUN.find(T.saFov[0], math.min(T.wbRange[0], weapon.distance), false)
            if t then GUN.wb = t end
        end
        if T.aimbot[0] then
            local t = GUN.find(T.abFov[0], math.min(T.abRange[0], weapon and weapon.distance or 100), T.abWallCheck[0])
            if t then GUN.ab = t end
        end
    end)
end)

function GUN.aimTick()
    if not T.aimbot[0] or not isCharOnFoot(PLAYER_PED) then return end
    local weapon = MKX.weapons[getCurrentCharWeapon(PLAYER_PED)]
    -- наводится сам, если прицел уже смотрит на игрока или рядом с ним (в радиусе abFov)
    local tg = GUN.find(T.abFov[0], math.min(T.abRange[0], weapon and weapon.distance or 100), T.abWallCheck[0])
    if not tg then return end
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    local x, y, z = tg.x, tg.y, tg.z
    local parts = {}
    if T.abPHead[0] then parts[#parts + 1] = { 8, 0.6 } end
    if T.abPChest[0] then parts[#parts + 1] = { 3, 0.3 } end
    if T.abPStomach[0] then parts[#parts + 1] = { 2, 0.0 } end
    if T.abPArms[0] then parts[#parts + 1] = { 24, 0.2 }; parts[#parts + 1] = { 34, 0.2 } end
    if T.abPLegs[0] then parts[#parts + 1] = { 43, -0.5 }; parts[#parts + 1] = { 53, -0.5 } end
    if #parts > 0 then
        local xw, yw = getScreenResolution()
        local cx, cy = xw / 2, yw / 2.5
        local bd, bx, by, bz = math.huge
        for _, pt in ipairs(parts) do
            local ok, ux, uy, uz = pcall(getBonePosition, tg.ped, pt[1])
            if not (ok and type(ux) == 'number' and (ux ~= 0 or uy ~= 0 or uz ~= 0)) then ux, uy, uz = x, y, z + pt[2] end
            local sx, sy = convert3DCoordsToScreen(ux, uy, uz)
            if sx then
                local d = (sx - cx) ^ 2 + (sy - cy) ^ 2
                if d < bd then bd, bx, by, bz = d, ux, uy, uz end
            end
        end
        if bx then x, y, z = bx, by, bz end
    end
    local x1, y1, z1 = getActiveCameraCoordinates()
    local dx, dy, dz = x - x1, y - y1, z - z1
    OX.abT = { x = x, y = y, z = z, t = os.clock() }
    local d2 = math.sqrt(dx * dx + dy * dy)
    local targetH = math.rad(getHeadingFromVector2d(dx, dy) - 90)
    local targetV = -math.atan2(dz, d2)
    local ax, ay, az = getActiveCameraPointAt()
    local function norm(a) while a > math.pi do a = a - 2 * math.pi end while a < -math.pi do a = a + 2 * math.pi end return a end
    local curH = math.rad(getHeadingFromVector2d(ax - x1, ay - y1) - 90)
    local curV = -math.atan2(az - z1, math.sqrt((ax - x1) ^ 2 + (ay - y1) ^ 2))
    local k = 1 - math.max(0, math.min(95, T.abSmooth[0])) / 100
    setCameraPositionUnfixed(curV + (targetV - curV) * k, norm(curH + norm(targetH - curH) * k))
end

local function hex6(key)
    return string.format('{%02X%02X%02X}', T[key .. 'R'][0], T[key .. 'G'][0], T[key .. 'B'][0])
end
local function argb(key)
    return 0xFF000000 + T[key .. 'R'][0] * 65536 + T[key .. 'G'][0] * 256 + T[key .. 'B'][0]
end

function OX.drawWH()
    local dl = imgui.GetBackgroundDrawList()
    local font = imgui.GetFont()
    local fs = imgui.GetFontSize()
    local u32 = imgui.ColorConvertFloat4ToU32
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    local maxD, base = T.whDist[0], T.whSize[0]
    for _, ch in ipairs(getAllChars()) do
        pcall(function()
            if ch == PLAYER_PED or not doesCharExist(ch) or not isCharOnScreen(ch) then return end
            local ok, id = sampGetPlayerIdByCharHandle(ch)
            if not ok then return end
            local x, y, z = getCharCoordinates(ch)
            local d = getDistanceBetweenCoords3d(px, py, pz, x, y, z)
            if d > maxD then return end
            local sx, sy = convert3DCoordsToScreen(x, y, z + 1.05)
            if not sx then return end
            local hp, ap = PH_get(ch, id)
            local sz = base * math.max(0.8, math.min(1.3, 1.35 - d / 250))
            local k = sz / fs
            local nick = sampGetPlayerNickname(id) or ''
            local idt = tostring(id)
            local nw = imgui.CalcTextSize(nick).x * k
            local iw = imgui.CalcTextSize(idt).x * k + sz * 0.7
            local gap = sz * 0.35
            local total = nw + gap + iw
            local x0 = sx - total / 2
            local y0 = sy - sz * 2.5
            dl:AddTextFontPtr(font, sz, V2(x0 + 1, y0 + 1), u32(V4(0, 0, 0, 0.9)), nick)
            dl:AddTextFontPtr(font, sz, V2(x0, y0), u32(V4(1, 1, 1, 1)), nick)
            do
                local tags = {}
                local okp, paused = pcall(sampIsPlayerPaused, id)
                if okp and paused then tags[#tags + 1] = { 'AFK', 0.92, 0.2, 0.2 } end
                if OX.zz and OX.zz[id] then tags[#tags + 1] = { 'ЗЗ', 0.2, 0.8, 0.3 } end
                if #tags > 0 then
                    local ts2, widths, tot = sz * 0.85, {}, 0
                    for i2, tg in ipairs(tags) do
                        widths[i2] = imgui.CalcTextSize(tg[1]).x * (ts2 / fs) + ts2 * 0.9
                        tot = tot + widths[i2] + (i2 > 1 and sz * 0.3 or 0)
                    end
                    local tx2, ty2 = sx - tot / 2, y0 - sz * 1.45
                    for i2, tg in ipairs(tags) do
                        dl:AddRectFilled(V2(tx2, ty2), V2(tx2 + widths[i2], ty2 + ts2 * 1.25), u32(V4(tg[2], tg[3], tg[4], 0.95)), ts2 * 0.35)
                        dl:AddTextFontPtr(font, ts2, V2(tx2 + ts2 * 0.45, ty2 + ts2 * 0.1), u32(V4(1, 1, 1, 1)), tg[1])
                        tx2 = tx2 + widths[i2] + sz * 0.3
                    end
                end
            end
            local bx = x0 + nw + gap
            dl:AddRectFilled(V2(bx, y0 - sz * 0.05), V2(bx + iw, y0 + sz * 1.1), u32(V4(0.98, 0.78, 0.1, 1)), sz * 0.3)
            dl:AddTextFontPtr(font, sz, V2(bx + sz * 0.35, y0), u32(V4(0.08, 0.08, 0.08, 1)), idt)
            local bw = math.max(total, sz * 5)
            local bh = sz * 0.75
            local bxx = sx - bw / 2
            local by = y0 + sz * 1.4
            dl:AddRectFilled(V2(bxx, by), V2(bxx + bw, by + bh), u32(V4(0.35, 0.05, 0.05, 0.95)), bh / 2)
            if hp > 0 then dl:AddRectFilled(V2(bxx, by), V2(bxx + bw * hp / 100, by + bh), u32(V4(0.88, 0.16, 0.16, 1)), bh / 2) end
            local ht = string.format('%d', hp)
            local hw = imgui.CalcTextSize(ht).x * (sz * 0.7 / fs)
            dl:AddTextFontPtr(font, sz * 0.7, V2(sx - hw / 2, by + bh * 0.08), u32(V4(1, 1, 1, 1)), ht)
            if ap > 0 then
                dl:AddCircleFilled(V2(bxx - bh * 0.2, by + bh / 2), bh * 0.62, u32(V4(0.2, 0.8, 0.3, 1)), 14)
            end
        end)
    end
end

OX.zz, OX.zzLabels = {}, {}
if sampev then
    local prevC, prevR, prevO = sampev.onCreate3DText, sampev.onRemove3DTextLabel, sampev.onPlayerStreamOut
    local function isZZ(text)
        local t = u8:encode(OSA and OSA.strip and OSA.strip(text) or tostring(text))
        return t:find('ЗЗ', 1, true) or t:find('зз', 1, true) or t:find('Зелен', 1, true) or t:find('зелен', 1, true)
    end
    function sampev.onCreate3DText(id, color, pos, dist, los, pid, vid, text)
        pcall(function()
            if pid and pid ~= 65535 and text then
                if isZZ(text) then OX.zz[pid] = true; OX.zzLabels[id] = pid
                elseif OX.zzLabels[id] then OX.zz[OX.zzLabels[id]] = nil; OX.zzLabels[id] = nil end
            end
        end)
        if prevC then return prevC(id, color, pos, dist, los, pid, vid, text) end
    end
    function sampev.onRemove3DTextLabel(id)
        pcall(function()
            local p = OX.zzLabels[id]
            if p then OX.zz[p] = nil; OX.zzLabels[id] = nil end
        end)
        if prevR then return prevR(id) end
    end
    function sampev.onPlayerStreamOut(pid)
        OX.zz[pid] = nil
        if prevO then return prevO(pid) end
    end
end
function MKX.boxes()
    local wantP = T.espPBox[0] or T.espPNick[0] or T.espPDist[0] or T.espPTrace[0]
    local wantC = T.espCBox[0] or T.espCName[0] or T.espCDist[0] or T.espCStatus[0]
    if not (wantP or wantC) then return end
    if type(renderDrawBoxWithBorder) ~= 'function' or type(getAllChars) ~= 'function' then return end
    local sw, sh = getScreenResolution()
    local font = playerFont
    local fh = (font and renderGetFontDrawHeight(font)) or 14
    local px, py, pz = getCharCoordinates(PLAYER_PED)

    if wantP then
        for _, char in ipairs(getAllChars()) do
            pcall(function()
                if char == PLAYER_PED or not isCharOnScreen(char) then return end
                local result, id = sampGetPlayerIdByCharHandle(char)
                if not result then return end
                local x, y, z = getOffsetFromCharInWorldCoords(char, 0, 0, 0)
                local headx, heady = convert3DCoordsToScreen(x, y, z + 1.0)
                local footx, footy = convert3DCoordsToScreen(x, y, z - 1.0)
                local width = math.abs((heady - footy) * 0.25)

                if T.espPTrace[0] and type(renderDrawLine) == 'function' then
                    renderDrawLine(sw / 2, sh, footx, footy, 2, argb('espPTrace'))
                end
                if T.espPBox[0] then
                    renderDrawBoxWithBorder(headx - width, heady, math.abs(2 * width), math.abs(footy - heady), 0, sh * 0.005, argb('espPBox'))
                end
                if font and T.espPNick[0] then
                    local nick = sampGetPlayerNickname(id) or ('ID' .. id)
                    local hp, ap = PH_get(char, id)
                    local tag = string.format('%s%s [%d] - {FF0000}%.0fhp {BBBBBB}%.0fap', hex6('espPNick'), nick, id, hp, ap)
                    local len = renderGetFontDrawTextLength(font, tag)
                    renderFontDrawText(font, tag, headx - len / 2, heady - fh * 1.2, argb('espPNick'))
                end
                if font and T.espPDist[0] then
                    local d = getDistanceBetweenCoords3d(px, py, pz, x, y, z)
                    local txt = string.format('%.0fm', d)
                    local len = renderGetFontDrawTextLength(font, txt)
                    renderFontDrawText(font, txt, footx - len / 2, footy + 2, argb('espPDist'))
                end
            end)
        end
    end

    if wantC and type(getAllVehicles) == 'function' then
        local myCar = nil
        if isCharInAnyCar(PLAYER_PED) then myCar = storeCarCharIsInNoSave(PLAYER_PED) end
        for _, car in ipairs(getAllVehicles()) do
            pcall(function()
                if car == myCar or not doesVehicleExist(car) or not isCarOnScreen(car) then return end
                local x, y, z = getCarCoordinates(car)
                local topx, topy = convert3DCoordsToScreen(x, y, z + 1.1)
                local botx, boty = convert3DCoordsToScreen(x, y, z - 0.7)
                local h = math.abs(boty - topy)
                local w = h * 0.55
                local top = math.min(topy, boty)
                if T.espCBox[0] then
                    renderDrawBoxWithBorder(topx - w, top, w * 2, h, 0, sh * 0.004, argb('espCBox'))
                end
                if not font then return end
                local lines = {}
                if T.espCName[0] then
                    local name
                    if type(getNameOfVehicleModel) == 'function' then
                        local okN, n = pcall(getNameOfVehicleModel, getCarModel(car))
                        if okN and n and n ~= '' then name = n end
                    end
                    name = name or ('Model ' .. tostring(getCarModel(car)))
                    local okV, found, vid = pcall(sampGetVehicleIdByCarHandle, car)
                    if okV and found then name = name .. ' [' .. vid .. ']' end
                    lines[#lines + 1] = { hex6('espCName') .. name, argb('espCName') }
                end
                if T.espCStatus[0] then
                    local okL, st = pcall(getCarDoorLockStatus, car)
                    local unlocked = (not okL) or st == 0 or st == 1
                    lines[#lines + 1] = { unlocked and '{40FF40}Unlocked' or '{FF4040}Locked', 0xFFFFFFFF }
                end
                if T.espCDist[0] then
                    local d = getDistanceBetweenCoords3d(px, py, pz, x, y, z)
                    lines[#lines + 1] = { string.format('%.0fm', d), argb('espCDist') }
                end

                for i = #lines, 1, -1 do
                    local txt = lines[i][1]
                    local len = renderGetFontDrawTextLength(font, txt)
                    renderFontDrawText(font, txt, topx - len / 2, top - fh * (#lines - i + 1) - 2, lines[i][2])
                end
            end)
        end
    end
end

function MKX.tick()
    pcall(MKX.boxes)
    pcall(GUN.aimTick)
    if T.rapid[0] and isCharShooting(PLAYER_PED) then
        local sp = math.max(1, T.rapidSpeed[0] / 10)
        for _, anim in ipairs(MKX.rapidAnims) do
            if isCharPlayingAnim(PLAYER_PED, anim) then setCharAnimSpeed(PLAYER_PED, anim, sp) end
        end
    end

    if T.carNoBike[0] then
        MKX.bikeWas = true
        if isCharInAnyCar(PLAYER_PED) then
            local car = storeCarCharIsInNoSave(PLAYER_PED)
            setCharCanBeKnockedOffBike(PLAYER_PED, not isCarInWater(car))
        end
    elseif MKX.bikeWas then
        MKX.bikeWas = false
        setCharCanBeKnockedOffBike(PLAYER_PED, false)
    end

    if T.metkatp[0] then
        local has, x, y, z = getTargetBlipCoordinates()
        if not has and OX.mark then has, x, y, z = true, OX.mark.x, OX.mark.y, OX.mark.z end
        if has then
            local key = ('%.1f:%.1f'):format(x, y)
            if key ~= MKX.lastBlip then
                MKX.lastBlip = key
                pcall(requestCollision, x, y)
                pcall(loadScene, x, y, z)
                local okg, g1, g2 = pcall(getGroundZFor3dCoord, x, y, 1000.0)
                local gz = (type(g1) == 'boolean' and g2) or (okg and type(g1) == 'number' and g1) or z
                if not gz or gz == 0 then gz = z end
                CW.teleport(x, y, gz + 1.0)
            end
        else
            MKX.lastBlip = nil
        end
    else
        MKX.lastBlip = nil
    end
end
function getTargetBlipCoordinatesFixed()
    local ok, x, y, z = getTargetBlipCoordinates()
    if not ok then return false end
    requestCollision(x, y)
    loadScene(x, y, z)
    return getTargetBlipCoordinates()
end

RUN = { sets = {
    { 'Дефолт', 'man', nil }, { 'CJ', 'PLAYER', nil }, { 'Берсерк', 'berserk', 'berserk' },
    { 'Фрирен', 'friren1', 'friren1' }, { 'Друид', 'druid', 'druid' }, { 'Личь', 'lich1', 'lich1' },
    { 'Викинг', 'viking1', 'viking1' }, { 'Обратень', 'werewolf1', 'werewolf1' },
    { 'Ведьма', 'witch1', 'witch1' }, { 'Роллер', 'skatef', 'skatef' } },
    key = nil, tired = nil, wasInCar = false }
function RUN.apply(on)
    pcall(function()
        if on then
            setAnimGroupForChar(PLAYER_PED, 'PLAYER')
        else
            setAnimGroupForChar(PLAYER_PED, isCharMale(PLAYER_PED) and 'MAN' or 'WOMAN')
        end
    end)
end
function RUN.tick()
    local master = T.customRun[0]
    local cj = master and true or false
    if cj ~= RUN.cj then
        local first = RUN.cj == nil
        RUN.cj = cj
        if cj or not first then RUN.apply(cj) end
        RUN.lastApply = os.clock()
    end

    if cj then
        local okM, mdl = pcall(getCharModel, PLAYER_PED)
        if okM and mdl ~= RUN.model then
            RUN.model = mdl
            lua_thread.create(function() wait(200); RUN.apply(true) end)
        end
        if os.clock() - (RUN.lastApply or 0) > 0.4 then
            RUN.lastApply = os.clock()
            RUN.apply(true)
        end
        pcall(function()
            if OX.inCar() then return end
            local vx, vy, vz = getCharVelocity(PLAYER_PED)
            local mag = math.sqrt(vx * vx + vy * vy)
            if mag > 0.02 and math.abs(vz) < 0.3 then
                local target = 0.5
                if mag < target then
                    local k = target / mag
                    setCharVelocity(PLAYER_PED, vx * k, vy * k, vz)
                end
            end
            for _, a in ipairs(OX.runAnims or { 'RUN_PLAYER', 'SPRINT_PLAYER', 'WALK_PLAYER' }) do setCharAnimSpeed(PLAYER_PED, a, 1.3) end
        end)
    end
    if master and T.autoRun[0] and widgetsOK and WIDGET_SPRINT and not OX.inCar() then
        local okp, pr = pcall(isWidgetPressed, WIDGET_SPRINT)
        pr = okp and pr or false
        if pr and not RUN.spPrev then RUN.latch = true end
        RUN.spPrev = pr
        if RUN.latch then
            local vx, vy = getCharVelocity(PLAYER_PED)
            local mag = math.sqrt(vx * vx + vy * vy)
            if mag < 0.005 then
                RUN.stopT = (RUN.stopT or os.clock())
                if os.clock() - RUN.stopT > 0.3 then RUN.latch = false end
            else
                RUN.stopT = nil
            end
        end
    else
        RUN.latch, RUN.spPrev, RUN.stopT = false, false, nil
    end
    if RUN.latch and not OX.inCar() then
        pcall(setGameKeyState, 1, -128)
        pcall(setGameKeyState, 16, 255)
    end
    if T.infRun[0] ~= RUN.inf then
        RUN.inf = T.infRun[0]
        pcall(setPlayerNeverGetsTired, PLAYER_HANDLE, RUN.inf and true or false)
    end
    if RUN.inf then pcall(setPlayerNeverGetsTired, PLAYER_HANDLE, true) end
    local inCar = OX.inCar()
    if RUN.wasInCar and not inCar and cj then
        lua_thread.create(function() wait(150); RUN.apply(true) end)
    end
    RUN.wasInCar = inCar
end

CW = { active = false, marker = nil, info = nil, was = false, font = nil, car = nil, t0 = 0, menuT = 0, names = {} }
function CW.clear()
    if CW.marker then pcall(removeUser3dMarker, CW.marker); CW.marker = nil end
end
function OX.realCar()
    if not OX.inCar() then return nil end
    local car = storeCarCharIsInNoSave(PLAYER_PED)
    if not (car and doesVehicleExist(car)) then return nil end
    if type(isCharSittingInAnyCar) == 'function' and not isCharSittingInAnyCar(PLAYER_PED) then return nil end
    if type(isCharOnFoot) == 'function' and isCharOnFoot(PLAYER_PED) then return nil end
    if type(isCharInCar) == 'function' and not isCharInCar(PLAYER_PED, car) then return nil end
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    local cx, cy, cz = getCarCoordinates(car)
    if getDistanceBetweenCoords3d(px, py, pz, cx, cy, cz) > 6 then return nil end
    return car
end
function CW.teleport(x, y, z)
    pcall(requestCollision, x, y)
    pcall(loadScene, x, y, z)
    local car = OX.realCar()
    if car then
        local driver = getDriverOfCar(car) == PLAYER_PED
        setCarCoordinates(car, x, y, z)
        lua_thread.create(function()
            wait(150)
            pcall(function()
                if doesVehicleExist(car) and not isCharInCar(PLAYER_PED, car) then
                    if driver then warpCharIntoCar(PLAYER_PED, car)
                    else
                        local seat = CW.freeSeat(car)
                        if seat and seat > 0 then warpCharIntoCarAsPassenger(PLAYER_PED, car, seat - 1)
                        else setCharCoordinates(PLAYER_PED, x, y, z) end
                    end
                    restoreCameraJumpcut()
                end
            end)
        end)
    else
        local lc = OX.lastCar
        if lc and doesVehicleExist(lc) then
            OX.holdCar(lc, 1.5)
            pcall(warpCharFromCarToCoord, PLAYER_PED, x, y, z)
        end
        pcall(clearCharTasksImmediately, PLAYER_PED)
        OX.movePed(x, y, z, true)
    end
end
function CW.freeSeat(car)
    if doesCharExist(getDriverOfCar(car)) then
        for i = 0, getMaximumNumberOfPassengers(car) do
            if isCarPassengerSeatFree(car, i) then return i + 1 end
        end
        return nil
    end
    return 0
end
function CW.jump(car)
    local seat = CW.freeSeat(car)
    if not seat then return false end
    if seat == 0 then warpCharIntoCar(PLAYER_PED, car) else warpCharIntoCarAsPassenger(PLAYER_PED, car, seat - 1) end
    restoreCameraJumpcut()
    return true
end
function CW.doTP(tx, ty, tz, tcar)
    if not (tcar and doesVehicleExist(tcar) and CW.jump(tcar)) then CW.teleport(tx, ty, tz) end
end
imgui.OnFrame(function() return CW.pending ~= nil and T.clickWarp[0] end, function(self)
    self.HideCursor = false
    local sw, sh = getScreenResolution()
    local w, h = 360 * K, 110 * K
    imgui.SetNextWindowPos(V2((sw - w) / 2, sh - h - 24 * K), imgui.Cond.Always)
    imgui.SetNextWindowSize(V2(w, h), imgui.Cond.Always)
    imgui.Begin('##cwconfirm', nil, bit.bor(imgui.WindowFlags.NoTitleBar, imgui.WindowFlags.NoResize, imgui.WindowFlags.NoMove,
        imgui.WindowFlags.NoScrollbar, imgui.WindowFlags.NoSavedSettings, imgui.WindowFlags.NoCollapse))
    imgui.SetWindowFontScale(K)
    imgui.Text('Точно телепортироваться туда?')
    local bw = (w - 36 * K) / 2
    if OX.Btn('Да', bw, true) then
        local pnd = CW.pending
        CW.pending = nil
        pcall(CW.doTP, pnd[1], pnd[2], pnd[3], pnd[4])
        CW.clear()
    end
    imgui.SameLine()
    if OX.Btn('Нет', bw, false) then
        CW.pending = nil
        CW.clear()
    end
    imgui.End()
end)
function CW.touch(evt, id, sx, sy)
    if evt == 1 and CW.tx then
        local tx, ty, tz, tcar = CW.tx, CW.ty, CW.tz, CW.car
        CW.tx, CW.ty, CW.tz = nil, nil, nil
        if T.cwConfirm[0] then
            CW.pending = { tx, ty, tz, tcar }
            CW.info, CW.active, CW.car = nil, false, nil
            return
        end
        CW.doTP(tx, ty, tz, tcar)
        CW.clear()
        CW.info, CW.active, CW.car = nil, false, nil
        return
    end
    do
        local sw0, sh0 = getScreenResolution()
        if sx < sw0 * 0.3 and sy > sh0 * 0.45 then return end
    end
    if WinState[0] or menuA > 0.01 or os.clock() - CW.menuT < 0.6 then return end
    local sw, sh = getScreenResolution()
    if sy > sh - 170 * K then return end
    if not (sx >= 0 and sy >= 0 and sx < sw and sy < sh) then return end
    local px, py, pz = convertScreenCoordsToWorld3D(sx, sy, 700.0)
    local cx, cy, cz = getActiveCameraCoordinates()
    local res, cp = processLineOfSight(cx, cy, cz, px, py, pz, true, true, false, true, false, false, false)
    if not (res and cp.entity ~= 0) then return end
    local n = cp.normal
    local x, y, z = cp.pos[1] - n[1] * 0.1, cp.pos[2] - n[2] * 0.1, cp.pos[3] - n[3] * 0.1
    local zo = (n[3] >= 0.5) and 1 or 300
    local res2, cp2 = processLineOfSight(x, y, z + zo, x, y, z - 0.3, true, true, false, true, false, false, false)
    if not res2 then return end
    x, y, z = cp2.pos[1], cp2.pos[2], cp2.pos[3] + 1
    local gz = cp2.pos[3]
    local mx, my, mz = getCharCoordinates(PLAYER_PED)
    CW.info = { x = sx - 2, y = sy - 2, dist = getDistanceBetweenCoords3d(mx, my, mz, x, y, z), car = nil, color = 0xAAFFFFFF }
    CW.car = nil
    if cp.entityType == 2 then
        local car = getVehiclePointerHandle(cp.entity)
        if doesVehicleExist(car) and (not isCharInAnyCar(PLAYER_PED) or storeCarCharIsInNoSave(PLAYER_PED) ~= car) then
            CW.car = car
            CW.info.car, CW.info.color = car, 0xFFFFFFFF
        end
    end
    CW.clear()
    CW.marker = createUser3dMarker(x, y, gz + 0.1, 4)
    CW.tx, CW.ty, CW.tz = x, y, z
end
function onTouch(evt, id, x, y)

    if cam.active and T.freeCam[0] and not (WinState[0] or menuA > 0.01) then
        local sw = getScreenResolution()
        local now = os.clock()
        local ft = OX.ft
        local _, shh = getScreenResolution()
        local inSlider = y > shh - 120 * K and x > sw * 0.2 and x < sw * 0.8
        if x > sw * 0.35 and not inSlider then
            if ft and ft.id == id and now - ft.t < 0.4 then
                local dx, dy = x - ft.x, y - ft.y
                if math.abs(dx) < 160 and math.abs(dy) < 160 then
                    local f = 0.01 * T.camSens[0]
                    cam.tZ = (cam.tZ or cam.angZ) + dx * f
                    cam.tY = math.max(-89.0, math.min(89.0, (cam.tY or cam.angY) - dy * f))
                end
            end
            OX.ft = { id = id, x = x, y = y, t = now }
        end
    end
    if T.clickWarp[0] and CW.active then
        local ok, err = pcall(CW.touch, evt, id, x, y)
        if not ok and err ~= CW.lastErr then CW.lastErr = err; msg('ClickWarp: ' .. tostring(err)) end
    end
end
function CW.toggle()
    if CW.active then CW.clear(); CW.info = nil; CW.tx = nil else CW.t0 = os.clock() end
    CW.active = not CW.active
    printStringNow(CW.active and 'Choose position' or 'You canceled choice', 3000)
end
function CW.tick()
    if WinState[0] or menuA > 0.01 then CW.menuT = os.clock() end
    if not T.clickWarp[0] then
        if CW.pending then CW.pending = nil; CW.clear() end
        if CW.active then CW.active = false; CW.clear(); CW.info = nil end
        CW.was, CW.on = false, false
        return
    end
    local pressed = false
    if WIDGET_KISS then pcall(function() pressed = isWidgetPressed(WIDGET_KISS) end) end
    if pressed and not CW.was then CW.toggle() end
    CW.was = pressed
    if CW.active and CW.marker and CW.info then
        if not CW.font then CW.font = renderCreateFont('Arial', 17, 4) end
        local h = renderGetFontDrawHeight(CW.font)
        local i = CW.info
        renderFontDrawText(CW.font, 'Left your finger from the screen to teleport', i.x, i.y - h * 3 - 150, i.color)
        renderFontDrawText(CW.font, string.format('%0.2fm', i.dist), i.x, i.y - h * 2 - 150, 0xEEEEEEEE)
        if i.car then
            local nm = tostring(getCarModel(i.car))
            pcall(function() nm = getNameOfVehicleModel(getCarModel(i.car)) or nm end)
            renderFontDrawText(CW.font, nm, i.x, i.y - h - 150, 0xEEEEEEEE)
        end
    end
end

local twWas, lastSpam, spamSent, spamWas = false, 0, 0, false
local cjLast, cjWas = 0, false
godWas, carSpdLast, cjInit = false, 0, false
CJ_DO = false
OSA = { chat = {}, gas = {}, flipT = nil, flipped = false }
function OSA.cp(s) return u8:decode(s) end

function OSA.strip(t) return (tostring(t):gsub('{%x%x%x%x%x%x}', '')) end
function OSA.addChat(pid, color, text)
    pcall(function()
        local nick = sampGetPlayerNickname(pid) or ('ID' .. pid)
        local pc = string.sub(bit.tohex(sampGetPlayerColor(pid) or 0xFFFFFF, 8), 3, 8)
        local mc = string.sub(bit.tohex(color or 0xFFFFFF, 8), 3, 8)
        if color == nil or color == 0 then mc = 'FFFFFF' end
        local dist
        local okc, ch = sampGetCharHandleBySampPlayerId(pid)
        if okc and doesCharExist(ch) then
            local x, y, z = getCharCoordinates(ch)
            local mx, my, mz = getCharCoordinates(PLAYER_PED)
            dist = getDistanceBetweenCoords3d(mx, my, mz, x, y, z)
        end
        local last = OSA.chat[#OSA.chat]
        if last and last.pid == pid and last.raw == text and os.clock() - last.t < 0.5 then return end
        table.insert(OSA.chat, { pid = pid, name = nick, nc = pc, mc = mc, raw = text, text = text, dist = dist, t = os.clock() })
        while #OSA.chat > 60 do table.remove(OSA.chat, 1) end
    end)
end
OSA.FONTS = { 'Arial', 'Tahoma', 'Verdana', 'Courier New' }
function OSA.tickChat()
    if not T.streamChat[0] then return end
    local size = math.max(8, math.min(40, T.scFont[0]))
    local fname = (OSA.FONTS[T.scFontIdx[0]] or 'Arial')
    local flags = (T.scBold[0] and 1 or 0) + (T.scItalic[0] and 2 or 0) + (T.scBorder[0] and 4 or 0) + (T.scShadow[0] and 8 or 0)
    local fkey = fname .. size .. ':' .. flags
    if not OSA.font or OSA.fontKey ~= fkey then
        OSA.fontKey = fkey
        OSA.font = renderCreateFont(fname, size, flags)
    end
    local sw, sh = getScreenResolution()
    local x, y0 = sw * T.scX[0] / 100, sh * T.scY[0] / 100
    local maxW = math.max(120, T.scW[0])
    local maxLines = math.max(2, math.min(30, T.scLines[0]))
    local fh = renderGetFontDrawHeight(OSA.font)
    local lh = fh + T.scSpacing[0]

    local rows = {}
    for i = #OSA.chat, 1, -1 do
        local e = OSA.chat[i]
        local head = '{' .. e.nc .. '}' .. e.name .. ' [' .. e.pid .. ']'
        if T.scDist[0] and e.dist then head = head .. string.format(' {AAAAAA}[%.0f%s]', e.dist, OSA.cp('м')) end
        head = head .. '{FFFFFF}: '
        local col = '{' .. e.mc .. '}'
        local lines, cur = {}, head .. col
        for word in (tostring(e.text) .. ' '):gmatch('(%S*)%s') do
            local try = (cur == head .. col or cur == col) and (cur .. word) or (cur .. ' ' .. word)
            if renderGetFontDrawTextLength(OSA.font, OSA.strip(try)) > maxW and cur ~= head .. col and cur ~= col then
                lines[#lines + 1] = cur
                cur = col .. word
            else
                cur = try
            end
        end
        lines[#lines + 1] = cur
        for k = #lines, 1, -1 do
            rows[#rows + 1] = lines[k]
            if #rows >= maxLines then break end
        end
        if #rows >= maxLines then break end
    end
    local boxH = maxLines * lh + 6
    if #rows == 0 then
        if WinState[0] then renderFontDrawText(OSA.font, OSA.cp('Stream Chat'), x, y0, 0xAAFFFFFF) end
        return
    end
    for k = 1, #rows do
        local y = y0 + boxH - 3 - k * lh
        renderFontDrawText(OSA.font, rows[k], x, y, bit.lshift(math.floor(255 * T.scAlpha[0] / 100), 24) + 0xFFFFFF)
    end
end

local function qmul(a, b, c, d, w, x, y, z)
    return a * w - b * x - c * y - d * z, a * x + b * w + c * z - d * y,
           a * y - b * z + c * w + d * x, a * z + b * y - c * x + d * w
end
local function qrot(x, y, z, a, b, c, d)
    local a1, b1, c1, d1 = qmul(a, b, c, d, 0, x, y, z)
    local _, b2, c2, d2 = qmul(a1, b1, c1, d1, a, -b, -c, -d)
    return b2, c2, d2
end
function OSA.tickFlip()
    local upside = false
    if T.autoDomkrat[0] and isCharInAnyCar(PLAYER_PED) then
        local car = storeCarCharIsInNoSave(PLAYER_PED)
        local ok, res = pcall(function()
            local x, y, z, w = getVehicleQuaternion(car)
            if x and y and z and w then
                local _, _, vz = qrot(0, 0, 1, w, x, y, z)
                return vz < 0
            end
            return isCarUpsidedown(car)
        end)
        upside = ok and res == true
    end
    if upside then
        if not OSA.flipT then OSA.flipT = os.clock() end
        if not OSA.flipped and os.clock() - OSA.flipT >= 0.75 then
            OSA.flipped = true
            sampSendChat('/domkrat')
        end
    else
        OSA.flipT, OSA.flipped = nil, false
    end
end

local GAS_ID, HUD_ID = 48, 8
function OSA.click(iid, id, subid, json)
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 63)
    raknetBitStreamWriteInt8(bs, iid)
    raknetBitStreamWriteInt32(bs, id)
    raknetBitStreamWriteInt32(bs, subid)
    raknetBitStreamWriteInt16(bs, #json)
    raknetBitStreamWriteString(bs, json)
    raknetSendBitStreamEx(bs, 1, 10, 1)
    raknetDeleteBitStream(bs)
end
function OSA.ifaceState(iid, state)
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 66)
    raknetBitStreamWriteInt8(bs, iid)
    raknetBitStreamWriteBool(bs, state)
    raknetSendBitStreamEx(bs, 1, 10, 1)
    raknetDeleteBitStream(bs)
end
function OSA.interact()
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 63)
    raknetBitStreamWriteInt8(bs, 8)
    raknetBitStreamWriteInt32(bs, 7)
    raknetBitStreamWriteInt32(bs, -1)
    raknetBitStreamWriteInt16(bs, 0)
    raknetBitStreamWriteString(bs, '')
    raknetSendBitStreamEx(bs, 1, 7, 1)
    raknetDeleteBitStream(bs)
end
function OSA.fill()
    local g = OSA.gas
    if not g.typ or not g.max or not g.cur then OSA.gas = {} return end
    local target = math.min(g.max, T.fillTo[0])
    local amount = target - g.cur
    if amount > 0 then
        msg(string.format('[AutoFill] Заправка: %s, %d л', tostring(g.typ.title), amount))
        OSA.click(GAS_ID, -1, 0, string.format('%d,%d', g.typ.id, amount))
    end
    OSA.gas = {}
end
function OSA.onFrontend(iid, subid, json)
    if iid == GAS_ID then
        if subid == 0 then
            local arr = decodeJson(json) or {}
            for _, gt in ipairs(arr) do
                if gt.available == 1 then OSA.gas.typ = gt break end
            end
        elseif subid == 2 then
            OSA.gas.max = tonumber(json)
        elseif subid == 3 then
            OSA.gas.cur = tonumber(json)
            lua_thread.create(function() wait(100) OSA.fill() end)
        end
        return false
    elseif iid == HUD_ID and subid == 15 then
        local t = decodeJson(json)
        if t and type(t.title) == 'string' and t.title:find(OSA.cp('Заправиться'), 1, true) then
            lua_thread.create(function() wait(50) OSA.interact() end)
        end
    end
end

pcall(function()
    addEventHandler('onReceivePacket', function(id, bs)
        if id ~= 220 or not T.autoFill[0] then return end
        if raknetBitStreamResetReadPointer then raknetBitStreamResetReadPointer(bs) end
        raknetBitStreamIgnoreBits(bs, 8)
        local ptype = raknetBitStreamReadInt8(bs)
        if ptype == 84 then
            local iid = raknetBitStreamReadInt8(bs)
            local subid = raknetBitStreamReadInt8(bs)
            local len = raknetBitStreamReadInt16(bs)
            local enc = raknetBitStreamReadInt8(bs)
            local json = (enc ~= 0) and raknetBitStreamDecodeString(bs, len + enc) or raknetBitStreamReadString(bs, len)
            return OSA.onFrontend(iid, subid, json)
        elseif ptype == 62 then
            local iid = raknetBitStreamReadInt8(bs)
            local toggle = raknetBitStreamReadBool(bs)
            if iid == GAS_ID then
                OSA.ifaceState(iid, toggle)
                return false
            end
        end
    end)
end)

if okSE and sampev then
    local prevMsg = sampev.onServerMessage
    function sampev.onServerMessage(color, text)
        if T.autoDrugs[0] and type(text) == 'string' and
            (text:find(OSA.cp('У вас началась сильная ломка'), 1, true) or
             text:find(OSA.cp('Вашему персонажу нужно принять'), 1, true)) then
            sampSendChat('/usedrugs ' .. tostring(T.drugsCount[0]))
        end
        if prevMsg then return prevMsg(color, text) end
    end

    local prevBubble = sampev.onPlayerChatBubble
    function sampev.onPlayerChatBubble(pid, color, dist, duration, text)
        if T.streamChat[0] and type(text) == 'string' then OSA.addChat(pid, color, text) end
        if prevBubble then return prevBubble(pid, color, dist, duration, text) end
    end

    local prevChatMsg = sampev.onChatMessage
    function sampev.onChatMessage(pid, text)
        if T.streamChat[0] and type(text) == 'string' then OSA.addChat(pid, 0xFFFFFF, text) end
        if prevChatMsg then return prevChatMsg(pid, text) end
    end

    local prevEnter = sampev.onSendEnterVehicle
    function sampev.onSendEnterVehicle(id, pass)
        if T.autoLock[0] then
            lua_thread.create(function()
                while not isCharInAnyCar(PLAYER_PED) do wait(0) end
                wait(250) sampSendChat('/lock')
                wait(500) sampSendChat('/key')
                wait(500) sampSendChat('/engine')
            end)
        end
        if prevEnter then return prevEnter(id, pass) end
    end

    local prevExit = sampev.onSendExitVehicle
    function sampev.onSendExitVehicle(id)
        if T.autoLock[0] then
            lua_thread.create(function()
                local ok, car = sampGetCarHandleBySampVehicleId(id)
                if ok and getCarDoorLockStatus(car) == 0 then sampSendChat('/lock') end
                wait(500)
                if isCharInAnyCar(PLAYER_PED) then sampSendChat('/key') end
            end)
        end
        if prevExit then return prevExit(id) end
    end
end

function OSA.tick()
    OSA.tickChat()
    OSA.tickFlip()
end

OX.animList = { 'RUN_CIVI', 'RUN_1ARMED', 'RUN_ARMED', 'RUN_CSAW', 'RUN_FAT', 'RUN_FATOLD', 'RUN_GANG1', 'RUN_LEFT', 'RUN_OLD', 'RUN_PLAYER', 'RUN_RIGHT', 'RUN_ROCKET', 'RUN_WUZI', 'RUN_STOP', 'RUN_STOPR', 'IDLE_STANCE', 'XPRESSSCRATCH', 'ROADCROSS', 'ROADCROSS_FEMALE', 'ROADCROSS_GANG', 'ROADCROSS_OLD', 'IDLE_HBHB', 'IDLE_GANG1', 'IDLE_ARMED', 'IDLESTANCE_OLD', 'IDLESTANCE_FAT', 'FIGHTIDLE', 'FIGHTA_M', 'FIGHTA_1' }
OX.fallAnims = { 'KO_SKID_BACK', 'FALL_COLLAPSE', 'KO_SKID_FRONT', 'FALL_LAND', 'FALL_BACK', 'FALL_FRONT' }
OX.exitAnims = { 'CAR_GETOUT_LHS', 'CAR_GETOUT_RHS', 'CAR_CLOSE_LHS', 'CAR_CLOSE_RHS', 'CAR_ALIGN_LHS', 'CAR_ALIGN_RHS',
    'CAR_PULLOUT_LHS', 'CAR_PULLOUT_RHS', 'CAR_OPEN_LHS', 'CAR_OPEN_RHS', 'CAR_GETOUT_LOW_LHS', 'CAR_GETOUT_LOW_RHS',
    'CAR_CLOSE_LOW_LHS', 'CAR_CLOSE_LOW_RHS', 'CAR_ALIGN_LOW_LHS', 'CAR_ALIGN_LOW_RHS', 'BIKE_GETOFF_LHS', 'BIKE_GETOFF_RHS',
    'BIKE_PULLUP_LHS', 'BIKE_PULLUP_RHS', 'VAN_GETOUT_L', 'VAN_GETOUT_R', 'VAN_CLOSE_L', 'VAN_CLOSE_R' }
OX.runAnims = { 'RUN_CIVI', 'SPRINT_CIVI', 'WALK_CIVI', 'RUN_PLAYER', 'SPRINT_PLAYER', 'WALK_PLAYER', 'RUN_1ARMED', 'RUN_ARMED', 'RUN_FAT', 'RUN_GANG1',
    'RUN_OLD', 'RUN_WUZI', 'RUN_CSAW', 'RUN_ROCKET', 'WOMAN_RUN', 'WOMAN_WALK', 'WOMAN_RUNFAT', 'WOMAN_RUNBUSY', 'SPRINT_PANIC', 'WALK_ARMED', 'WALK_GANG1' }
OX.fx = {
    function()
        if T.animCancel[0] and widgetsOK and WIDGET_SWAP_WEAPONS and not OX.inCar() then
            if isWidgetPressed(WIDGET_SWAP_WEAPONS) then OX.sbiv() end
        end
    end,
    function()
        if T.carFastExit[0] then
            OX.feOn = true
            for _, a in ipairs(OX.exitAnims) do setCharAnimSpeed(PLAYER_PED, a, 4.0) end
        elseif OX.feOn then
            OX.feOn = false
            for _, a in ipairs(OX.exitAnims) do setCharAnimSpeed(PLAYER_PED, a, 1.0) end
        end
    end,
    function()
        if T.speedhack[0] and not isCharInAnyCar(PLAYER_PED) then
            OX.shOn = true
            local v = 1.0 + math.max(0, math.min(100, T.speedVal[0])) / 40
            for _, a in ipairs(OX.runAnims) do setCharAnimSpeed(PLAYER_PED, a, v) end
            pcall(function()
                local vx, vy, vz = getCharVelocity(PLAYER_PED)
                local mag = math.sqrt(vx * vx + vy * vy)
                if mag > 0.02 and isCharOnFoot(PLAYER_PED) and not isCharInAir(PLAYER_PED) then
                    local cap = 0.15 + math.max(0, math.min(100, T.speedVal[0])) / 100 * 0.45
                    local nm = math.min(mag * v, cap)
                    if nm > mag then setCharVelocity(PLAYER_PED, vx / mag * nm, vy / mag * nm, vz) end
                end
            end)
        elseif OX.shOn then
            OX.shOn = false
            for _, a in ipairs(OX.runAnims) do setCharAnimSpeed(PLAYER_PED, a, 1.0) end
        end
    end,
    function()
        local car = isCharInAnyCar(PLAYER_PED) and storeCarCharIsInNoSave(PLAYER_PED) or nil
        if T.carAutoFlip[0] and car and getDriverOfCar(car) == PLAYER_PED then
            local m = readMemory(getCarPointer(car) + 0x14, 4, false)
            local upz = representIntAsFloat(readMemory(m + 0x28, 4, false))
            if upz < 0.25 and getCarSpeed(car) < 8 then
                OX.flipT = OX.flipT or os.clock()
                if os.clock() - OX.flipT >= 0.6 then
                    local x, y, z = getCarCoordinates(car)
                    setCarCoordinates(car, x, y, z + 0.8)
                    setCarHeading(car, getCarHeading(car))
                    OX.flipT = nil
                end
            else
                OX.flipT = nil
            end
        else
            OX.flipT = nil
        end
    end,
    function()
        if T.antiCarskill[0] then
            OX.csOn = true
            setCharProofs(PLAYER_PED, false, false, false, true, false)
        elseif OX.csOn then
            OX.csOn = false
            setCharProofs(PLAYER_PED, false, false, false, false, false)
        end
    end,
    function()
        local sv = T.airSpeedVal[0]
        if OX.airSl ~= sv then airSpeed = math.max(0.1, math.min(3.5, sv / 100)); OX.airSl = sv end
        local cur = math.floor(airSpeed * 100 + 0.5)
        if cur ~= sv then T.airSpeedVal[0] = cur; OX.airSl = cur end
    end,
    function()
        if T.antiFall[0] and not isCharInAnyCar(PLAYER_PED) then
            local hp = getCharHealth(PLAYER_PED)
            local _, _, vz = getCharVelocity(PLAYER_PED)
            if vz < -0.25 then OX.fallT = os.clock() end
            for _, a in ipairs(OX.fallAnims) do
                if isCharPlayingAnim(PLAYER_PED, a) then
                    clearCharTasksImmediately(PLAYER_PED)
                    OX.fallT = os.clock()
                    break
                end
            end
            if OX.fallHp and hp < OX.fallHp and os.clock() - (OX.fallT or -9) < 1.0 then
                setCharHealth(PLAYER_PED, OX.fallHp)
                hp = OX.fallHp
            end
            OX.fallHp = hp
        else
            OX.fallHp = nil
        end
    end,
    function()
        local car = isCharInAnyCar(PLAYER_PED) and storeCarCharIsInNoSave(PLAYER_PED) or nil
        if OX.gmCar and (not T.carGod[0] or OX.gmCar ~= car) then
            if doesVehicleExist(OX.gmCar) and not T.carFly[0] then setCarProofs(OX.gmCar, false, false, false, false, false) end
            OX.gmCar = nil
        end
        if T.carGod[0] and car then
            OX.gmCar = car
            setCarProofs(car, true, true, true, true, true)
            if getCarHealth(car) < 1000 then setCarHealth(car, 1000) end
        end
        if T.gmWheels[0] and car then
            pcall(setCarTyresVulnerability, car, false)
            for i = 0, 3 do pcall(fixCarTyre, car, i) end
        end
    end,
    function()
        if T.animSpeed[0] then
            OX.animOn = true
            local v = T.animSpeedVal[0] + 0.0
            for _, a in ipairs(OX.animList) do setCharAnimSpeed(PLAYER_PED, a, v) end
        elseif OX.animOn then
            OX.animOn = false
            for _, a in ipairs(OX.animList) do setCharAnimSpeed(PLAYER_PED, a, 1.0) end
        end
    end,
    function()
        if T.antifreeze[0] and not airActive and not cam.active then
            freezeCharPosition(PLAYER_PED, false)
            setPlayerControl(PLAYER_HANDLE, true)
        end
    end,
}
function OX.extra()
    for _, f in ipairs(OX.fx) do pcall(f) end
end

function OX.paused()
    local p1 = type(isGamePaused) == 'function' and isGamePaused()
    local p2 = type(isPauseMenuActive) == 'function' and isPauseMenuActive()
    return p1 or p2
end

imgui.OnFrame(function()
    if not T.defaultWH[0] then return false end
    return not OX.paused()
end, function(self)
    self.HideCursor = true
    pcall(OX.drawWH)
end)

function OX.sbivOnce()
    pcall(function()
        local ok, res, myId = pcall(sampGetPlayerIdByCharHandle, PLAYER_PED)
        if not (ok and res) then return end
        local bs = raknetNewBitStream()
        raknetBitStreamWriteInt16(bs, myId)
        raknetEmulRpcReceiveBitStream(87, bs)
        raknetDeleteBitStream(bs)
    end)
    pcall(clearCharTasksImmediately, PLAYER_PED)
    pcall(clearCharTasks, PLAYER_PED)
    pcall(setPlayerControl, PLAYER_HANDLE, true)
    pcall(freezeCharPosition, PLAYER_PED, false)
    pcall(restoreCameraJumpcut)
    pcall(sampSetSpecialAction, 0)
end

local function tick()
    ensureFonts()
    pcall(processCamera)
    pcall(processTrailer)
    pcall(function()
        if not widgetsOK then return end
        if T.animCancel[0] and not OX.inCar() and isWidgetPressed(WIDGET_SWAP_WEAPONS)
            and os.clock() - (OX.sbLast or 0) > 0.15 then
            OX.sbLast = os.clock()
            OX.sbiv()
            lua_thread.create(function() wait(0); OX.sbiv() end)
        end
    end)
    pcall(processRender)
    pcall(OX.abToastDraw)
    pcall(RUN.tick)
    pcall(CW.tick)
    pcall(MKX.tick)
    pcall(OSA.tick)
    pcall(OX.skeleton)
    pcall(OX.tick)
    pcall(OX.extra)
    pcall(function()
        do
            local okAC = pcall(function()
                if T.antiCol[0] then
                    antiColOn = true
                    do
                        local px, py, pz = getCharCoordinates(PLAYER_PED)
                        local myCar = isCharInAnyCar(PLAYER_PED) and storeCarCharIsInNoSave(PLAYER_PED) or nil
                        for _, v in ipairs(getAllChars()) do
                            if v ~= PLAYER_PED then
                                pcall(function()
                                    if doesCharExist(v) then
                                        local cx, cy, cz = getCharCoordinates(v)
                                        if getDistanceBetweenCoords3d(px, py, pz, cx, cy, cz) <= 60 then
                                            setCharCollision(v, false)
                                        end
                                    end
                                end)
                            end
                        end
                        for _, v in ipairs(getAllVehicles()) do
                            if v ~= myCar then
                                pcall(function()
                                    if doesVehicleExist(v) then
                                        local vx, vy, vz = getCarCoordinates(v)
                                        if getDistanceBetweenCoords3d(px, py, pz, vx, vy, vz) <= 60 then
                                            setCarCollision(v, false)
                                            local pp = getCarPointer(v)
                                            writeMemory(pp + 0x1C, 1, bit.band(readMemory(pp + 0x1C, 1, false), 0xFE), false)
                                        end
                                    end
                                end)
                            end
                        end
                    end
                elseif antiColOn then
                    antiColOn = false
                    for _, v in ipairs(getAllChars()) do
                        if v ~= PLAYER_PED then
                            pcall(function() if doesCharExist(v) then setCharCollision(v, true) end end)
                        end
                    end
                    for _, v in ipairs(getAllVehicles()) do
                        pcall(function() if doesVehicleExist(v) then setCarCollision(v, true) end end)
                    end
                end
            end)
        end
    end)

    pcall(function()
        do
            local fist = false
            if OX.inCar() then
                OX.abInCar = true
                pcall(function() OX.lastCar = storeCarCharIsInNoSave(PLAYER_PED) end)
            end
            if T.airbrake[0] and widgetsOK and WIDGET_PLAYER_INFO and type(isWidgetDoubletapped) == 'function' then
                local okF, pr = pcall(isWidgetDoubletapped, WIDGET_PLAYER_INFO)
                fist = okF and pr or false
            end
            if fist and not airFistPrev then
                airActive = not airActive
                OX.abToast(airActive)
            end
            airFistPrev = fist
            if not T.airbrake[0] or not widgetsOK then airActive = false end
            if airActive then
                airLastEnabled = true
                local airOk = pcall(processAirBrake)
                if not airOk then
                    pcall(restoreAirBrake)
                    airActive, airLastEnabled = false, false
                    msg('AirBrake отключён: ошибка управления')
                end
            elseif airLastEnabled then
                airLastEnabled = false
                OX.abInCar, OX.airFrozen, OX.abResume = false, false, 0
                restoreAirBrake()
            end
        end
    end)

    pcall(function()
        if T.carFly[0] and FLY.on then
            pcall(processFlyCar)
        else
            FLY.speed = 0
            if not T.carFly[0] then FLY.on = false end
        end
    end)

    pcall(function()
        if isCharInAnyCar and isCharInAnyCar(PLAYER_PED) then
            local car = storeCarCharIsInNoSave(PLAYER_PED)
            if T.carGod[0] then
                godWas = true
                pcall(setCarProofs, car, true, true, true, true, true)
            elseif godWas and not T.carFly[0] then
                godWas = false
                pcall(setCarProofs, car, false, false, false, false, false)
            end
            if T.carFuel[0] then
                pcall(switchCarEngine, car, true)
                pcall(function() if type(setCarEngineOn) == 'function' then setCarEngineOn(car, true) end end)
            end
            local function btn(w, gp)
                if widgetsOK and w then
                    local okW, pr = pcall(isWidgetPressed, w)
                    if okW and pr then return true end
                end
                if gp and type(isButtonPressed) == 'function' then
                    local okB, pr = pcall(isButtonPressed, PLAYER_HANDLE, gp)
                    if okB and pr then return true end
                end
                return false
            end
            OX.braking = T.carFastBrake[0] and (btn(WIDGET_HANDBRAKE, 11) or btn(WIDGET_HORN, nil))
            if OX.braking then
                pcall(function()
                    setCarForwardSpeed(car, 0)
                    if type(setCarRotationVelocity) == 'function' then setCarRotationVelocity(car, 0, 0, 0) end
                end)
            end
            local gas = false
            if widgetsOK and WIDGET_ACCELERATE then
                local okW, pr = pcall(isWidgetPressed, WIDGET_ACCELERATE)
                gas = okW and pr or false
            end
            if gas and widgetsOK and WIDGET_BRAKE then
                local okW, pr = pcall(isWidgetPressed, WIDGET_BRAKE)
                if okW and pr then gas = false end
            end
            if T.carSpeedhack[0] and not T.carFly[0] and gas and getDriverOfCar(car) == PLAYER_PED then
                if os.clock() - carSpdLast >= 0.02 then
                    carSpdLast = os.clock()
                    pcall(function()
                        local limit = math.max(1, math.min(600, T.carSpeed[0])) / 3.6
                        local mult = 1 + math.max(1, math.min(100, T.carAccel[0])) / 250
                        local vx, vy = getCarSpeedVector(car)
                        local h = math.rad(getCarHeading(car))
                        local fwd = vx * -math.sin(h) + vy * math.cos(h)
                        if fwd < 5 then return end
                        local target = math.min(fwd * mult, limit)
                        if target > fwd then setCarForwardSpeed(car, target) end
                    end)
                end
            end
        end
    end)

    pcall(function()
        if T.infOxygen[0] then
            if isCharInWater(PLAYER_PED) then
                local hp = getCharHealth(PLAYER_PED)
                if OX.o2Hp and hp < OX.o2Hp then setCharHealth(PLAYER_PED, OX.o2Hp) else OX.o2Hp = hp end
            else OX.o2Hp = nil end
        end
        if isCharInAnyCar(PLAYER_PED) then
            local car = storeCarCharIsInNoSave(PLAYER_PED)
            if T.infNitro[0] and os.clock() - (OX.nitroT or 0) > 3 then
                OX.nitroT = os.clock()
                if type(removeVehicleMod) == 'function' then pcall(removeVehicleMod, car, 1010) end
                if type(addVehicleMod) == 'function' then pcall(addVehicleMod, car, 1010) end
            end
            if T.waterRide[0] and getDriverOfCar(car) == PLAYER_PED and type(isCarInWater) == 'function' and isCarInWater(car) then
                local x, y, z = getCarCoordinates(car)
                if z < 1.2 then
                    local sp = getCarSpeed(car)
                    setCarCoordinates(car, x, y, 0.8)
                    setCarForwardSpeed(car, sp)
                end
            end
        end
    end)

    pcall(function()
        if T.jumphack[0] then
            pcall(function()
                local pressed = false
                if widgetsOK and WIDGET_JUMP and isWidgetPressed(WIDGET_JUMP) then pressed = true end
                if not pressed and type(isButtonPressed) == 'function' and isButtonPressed(PLAYER_HANDLE, 14) then pressed = true end
                if pressed and not OX.jhWas and not isCharInAnyCar(PLAYER_PED) then OX.jhUntil = os.clock() + 0.35 end
                OX.jhWas = pressed
                if OX.jhUntil and os.clock() < OX.jhUntil and not isCharInAnyCar(PLAYER_PED) then
                    local vx, vy, vz = getCharVelocity(PLAYER_PED)
                    local up = 0.25 + T.jumpVal[0] / 100 * 1.0
                    if vz < up then setCharVelocity(PLAYER_PED, vx, vy, up) end
                end
            end)
        end
    end)
    pcall(function()
        if T.twOn[0] then
            twWas = true
            if setTimeOfDay then setTimeOfDay(T.gameTime[0], 0) end
            if forceWeatherNow then forceWeatherNow(T.gameWeather[0]) end
        elseif twWas then
            twWas = false
            if releaseWeather then releaseWeather() end
        end
    end)

    pcall(function()
        if SKIN_APPLY then
            SKIN_APPLY = false
            if not SKIN_ORIG then pcall(function() SKIN_ORIG = getCharModel(PLAYER_PED) end) end
            SKIN_ID = T.skinId[0]
            SKIN_CHECK = 0
        end
    end)
    pcall(function()
        if SKIN_ID and os.clock() - SKIN_CHECK >= 0.5 then
            SKIN_CHECK = os.clock()
            pcall(function()
                if getCharModel(PLAYER_PED) ~= SKIN_ID then SKIN_SET(SKIN_ID) end
            end)
        end
    end)
    pcall(function()
        if SKIN_RESET then
            SKIN_RESET = false
            local o = SKIN_ORIG
            SKIN_ID = nil
            if o then pcall(SKIN_SET, o) end
        end
    end)
    pcall(function()
        if T.spammer[0] then
            if not spamWas then spamWas, spamSent, lastSpam = true, 0, 0 end
            if os.clock() - lastSpam >= T.spamDelay[0] / 1000 then
                lastSpam = os.clock()
                local txt = ffi.string(T.spamText)
                if txt ~= '' then sampSendChat(u8:decode(txt)) end
                spamSent = spamSent + 1
                if not T.spamInf[0] and spamSent >= T.spamCount[0] then T.spammer[0] = false end
            end
        else
            spamWas = false
        end
    end)
end

local function Popup(id, title, body, wd)
    imgui.SetNextWindowSize(V2(P(wd or 360), 0), imgui.Cond.Always)
    if imgui.BeginPopup(id) then
        imgui.SetWindowFontScale(WS)
        pcall(Section, title)
        local sqOld = OX.sq; OX.sq = nil
    local okB, errB = pcall(body)
    OX.sq = sqOld
        if not okB and errB ~= POP_ERR then POP_ERR = errB; msg('Popup: ' .. tostring(errB)) end
        imgui.EndPopup()
    end
end

local CP = imgui.new.float[3]()
local function ColorPick(key)
    local kr, kg, kb = key .. 'R', key .. 'G', key .. 'B'
    local function r8(x) return math.floor(x * 255 + 0.5) end
    if r8(CP[0]) ~= T[kr][0] or r8(CP[1]) ~= T[kg][0] or r8(CP[2]) ~= T[kb][0] then
        CP[0], CP[1], CP[2] = T[kr][0] / 255, T[kg][0] / 255, T[kb][0] / 255
    end
    imgui.PushItemWidth(P(280))
    if imgui.ColorPicker3('##cp' .. key, CP, 0) then
        T[kr][0], T[kg][0], T[kb][0] = r8(CP[0]), r8(CP[1]), r8(CP[2])
        if key == 'acc' then T.rainbow[0] = false end
    end
    imgui.PopItemWidth()
end

OX.RECCMD = '/recconect'
function OX.rec()
    local cmd = OX.RECCMD
    if type(sampProcessChatInput) == 'function' then
        if pcall(sampProcessChatInput, cmd) then return end
    end
    sampSendChat(cmd)
end

local function doReconnect()
    pcall(function()
        sampDisconnectWithReason(false)
    end)
    msg('Переподключение...')
end

local UPD = {
    VERSION = '1.1',
    VERSION_URL = 'https://raw.githubusercontent.com/MemphisCem/ReCharm-Cheat/refs/heads/main/version.txt',
    SCRIPT_URL  = 'https://raw.githubusercontent.com/MemphisCem/ReCharm-Cheat/refs/heads/main/ReCharmCheat.lua',
    state = 'idle',
    overlay = false,
    available = false,
    ver = '', date = '', changes = {},
    err = '',
    startT = 0,
    res = nil,
    rect = { x = 0, y = 0, w = 0, h = 0, r = 0 },
}

UPD.jobs = {}
UPD.keep = {}
UPD.q = {}

function UPD.tmpName(prefix)
    UPD.seq = (UPD.seq or 0) + 1
    return getWorkingDirectory() .. '/' .. prefix .. os.time() .. '_' .. UPD.seq .. '.tmp'
end

function UPD.dl(url, tmp, cb)
    local okM, ml = pcall(require, 'moonloader')
    if not okM or not downloadUrlToFile then UPD.why = 'нет downloadUrlToFile' cb(false) return end
    local st = ml.download_status
    local job = { tmp = tmp, cb = cb, t = os.clock(), done = false }
    local fn = function(id, status)
        if (st.STATUSEX_ENDDOWNLOAD and status == st.STATUSEX_ENDDOWNLOAD) or (st.STATUS_ENDDOWNLOADDATA and status == st.STATUS_ENDDOWNLOADDATA) then job.done = true end
    end
    UPD.keep[#UPD.keep + 1] = fn
    local okD = pcall(downloadUrlToFile, url, tmp, fn)
    if not okD then UPD.why = 'ошибка вызова загрузки' cb(false) return end
    UPD.jobs[#UPD.jobs + 1] = job
end

function UPD.pct()
    if not UPD.oldSize then
        local f = io.open(thisScript().path, 'rb')
        if f then UPD.oldSize = f:seek('end') f:close() end
    end
    local j = UPD.jobs[1]
    local size = j and j.lastSize or 0
    if (UPD.oldSize or 0) <= 0 then return math.min(0.9, (os.clock() - (UPD.dlT or os.clock())) / 6) end
    return math.min(0.97, size / UPD.oldSize)
end

function UPD.pump()
    if UPD.state == 'checking' and UPD.res and os.clock() - UPD.startT > 1.2 then UPD.apply(false) end
    while #UPD.q > 0 do
        local f = table.remove(UPD.q, 1)
        pcall(f)
    end
    if UPD.reloadAt and os.clock() >= UPD.reloadAt then
        UPD.reloadAt = nil
        thisScript():reload()
        return
    end
    for n = #UPD.jobs, 1, -1 do
        local job = UPD.jobs[n]
        local now = os.clock()
        local el = now - job.t

        if not job.done and el > 0.5 and now - (job.poll or 0) > 0.25 then
            job.poll = now
            local f = io.open(job.tmp, 'rb')
            if f then
                local size = f:seek('end') or 0
                f:close()
                if size > 0 and size == job.lastSize then
                    if now - (job.sizeT or now) > 1.0 then job.done = true end
                else
                    job.lastSize = size
                    job.sizeT = now
                end
            end
        end
        if job.done and el > 0.3 then
            table.remove(UPD.jobs, n)
            local okc, e = pcall(job.cb, true)
            if not okc then UPD.state = 'error' UPD.err = tostring(e) end
        elseif el > 90 then
            table.remove(UPD.jobs, n)
            UPD.why = 'таймаут ' .. (job.lastSize or 0) .. ' байт'
            local okc, e = pcall(job.cb, false)
            if not okc then UPD.state = 'error' UPD.err = tostring(e) end
        end
    end
end

function UPD.parse(path)
    local f = io.open(path, 'r')
    if not f then return nil end
    local txt = f:read('*a')
    f:close()
    os.remove(path)
    local lines = {}
    for l in txt:gsub('\r', ''):gmatch('[^\n]+') do
        l = l:match('^%s*(.-)%s*$')
        if l ~= '' then lines[#lines + 1] = l end
    end
    if #lines == 0 then return nil end
    lines[1] = lines[1]:gsub('^\239\187\191', '')
    local info = { ver = lines[1], date = lines[2] or '', changes = {} }
    for k = 3, #lines do
        local c = lines[k]:gsub('^[%-%*]%s*', ''):gsub('^%d+[%)%.]%s*', '')
        info.changes[#info.changes + 1] = c
    end
    return info
end

function UPD.apply(silent)
    local r = UPD.res
    UPD.res = nil
    if not r or not r.ok then
        UPD.state = silent and 'idle' or 'error'
        UPD.err = 'Не удалось проверить обновления'
        return
    end
    local i = r.info
    UPD.ver, UPD.date, UPD.changes = i.ver, i.date, i.changes
    if i.ver ~= UPD.VERSION then
        UPD.available = true
        UPD.state = 'found'
        if silent then msg('Доступно обновление v' .. i.ver .. ': Setting - Обновления') end
    else
        UPD.available = false
        UPD.state = 'none'
    end
end

function UPD.check(silent)
    if UPD.state == 'checking' or UPD.state == 'downloading' or UPD.state == 'done' or UPD.queued then return end
    if not silent then
        UPD.state = 'checking'
        UPD.startT = os.clock()
    end
    UPD.res = nil
    UPD.queued = true
    UPD.q[#UPD.q + 1] = function()
        UPD.queued = false
        local tmp = UPD.tmpName('recharm_v_')
        UPD.dl(UPD.VERSION_URL, tmp, function(ok)
            local info = ok and UPD.parse(tmp) or nil
            UPD.res = { ok = info ~= nil and info.ver ~= '', info = info }
            if silent then UPD.apply(true) end
        end)
    end
end

function UPD.start()
    UPD.state = 'downloading'
    UPD.dlT = os.clock()
    UPD.q[#UPD.q + 1] = function()
    local tmp = UPD.tmpName('recharm_n_')
    UPD.dl(UPD.SCRIPT_URL, tmp, function(ok)
        local data
        if ok then
            local f = io.open(tmp, 'rb')
            if f then data = f:read('*a') f:close() end
            os.remove(tmp)
        end
        if not data then
            UPD.state = 'error'
            UPD.err = 'Файл не скачан' .. (UPD.why and (': ' .. UPD.why) or '')
            return
        end
        if not data:find('script_name') then
            UPD.state = 'error'
            UPD.err = 'В файле ' .. #data .. ' байт, нет script_name'
            return
        end
        local out = io.open(thisScript().path, 'wb')
        if not out then
            UPD.state = 'error'
            UPD.err = 'Нет записи: ' .. tostring(thisScript().path)
            return
        end
        out:write(data)
        out:close()
        UPD.state = 'done'
        UPD.reloadAt = os.clock() + 2
    end)
    end
end

function UPD.sec()
    local dl = imgui.GetWindowDrawList()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local st = UPD.state
    local checking, downloading, done = st == 'checking', st == 'downloading', st == 'done'
    local busy = checking or downloading or done
    if OX.updPrev == 'checking' and st ~= 'checking' then OX.updLast = os.date('%d.%m.%Y %H:%M') end
    OX.updPrev = st
    local pos = imgui.GetCursorScreenPos()
    local h = P(112) + th
    local p2 = V2(pos.x + w, pos.y + h)
    dl:AddRectFilled(pos, p2, U32(ROW_BG[1], ROW_BG[2], ROW_BG[3], 1), P(14))
    dl:AddRect(pos, p2, AC(0.35), P(14), 0, 1)
    local cx, cy = pos.x + P(48), pos.y + P(46)
    OX.iconCloud(dl, cx, cy, P(24), busy and AC(1) or U32(0.7, 0.7, 0.72, 1), P(2.4))
    local tx = pos.x + P(96)
    dl:AddText(V2(tx, pos.y + P(18)), U32(0.96, 0.96, 0.96, 1), 'Версия: v' .. tostring(UPD.VERSION))
    local txt, col = 'Проверка не выполнялась', U32(0.65, 0.65, 0.7, 1)
    if checking then txt, col = 'Проверка обновлений...', AC(1)
    elseif downloading then txt, col = 'Загрузка обновления...', AC(1)
    elseif done then txt, col = 'Перезапуск...', RAW(0.4, 0.9, 0.4, 1)
    elseif UPD.available then txt, col = 'Доступна новая версия: v' .. tostring(UPD.ver), AC(1)
    elseif st == 'none' then txt, col = 'Вы на последней версии', RAW(0.4, 0.9, 0.4, 1)
    elseif st == 'error' then txt, col = (UPD.err ~= '' and UPD.err or 'Не удалось подключиться к серверу'):sub(1, 60), RAW(1, 0.5, 0.3, 1) end
    dl:AddText(V2(tx, pos.y + P(22) + th), col, txt)
    dl:AddText(V2(tx, pos.y + P(26) + th * 2), U32(0.65, 0.65, 0.7, 1), 'Последняя проверка: ' .. (OX.updLast or '-'))
    if checking or downloading or done or UPD.available then
        local bx, by, bww = pos.x + P(16), pos.y + h - P(24), w - P(32)
        dl:AddRectFilled(V2(bx, by), V2(bx + bww, by + P(6)), U32(0.22, 0.22, 0.25, 1), P(3))
        if checking then
            local p = (os.clock() * 0.6) % 1.25
            local x0 = bx + bww * clamp(p - 0.25, 0, 1)
            local x1 = bx + bww * clamp(p, 0, 1)
            if x1 > x0 then dl:AddRectFilled(V2(x0, by), V2(x1, by + P(6)), AC(1), P(3)) end
        elseif downloading or done then
            local pc = done and 1 or UPD.pct()
            dl:AddRectFilled(V2(bx, by), V2(bx + bww * pc, by + P(6)), AC(1), P(3))
            local label = string.format('%d%%', math.floor(pc * 100 + 0.5))
            local ts = imgui.CalcTextSize(label)
            dl:AddText(V2(bx + bww - ts.x, by - ts.y - P(4)), U32(0.9, 0.9, 0.92, 1), label)
        else
            dl:AddRectFilled(V2(bx, by), V2(bx + bww, by + P(6)), AC(0.6), P(3))
        end
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, h))
    imgui.Dummy(V2(1, P(6)))
    if downloading or done then return end
    local p3 = imgui.GetCursorScreenPos()
    if UPD.available then
        local bw = (w - P(10)) / 2
        if OX.Btn('Обновить', bw, true, checking) then UPD.start() end
        imgui.SetCursorScreenPos(V2(p3.x + bw + P(10), p3.y))
        if OX.Btn('Перепроверить', bw, false, checking) then UPD.check(false) end
    else
        if OX.Btn('Перепроверить', w, true, checking) then UPD.check(false) end
    end
    imgui.Dummy(V2(1, P(6)))
end

local TABS = { 'Main', 'ESP', 'Car', 'Helper', 'Button', 'Auto', 'Chat', 'Setting' }
local ICONS = { 1, 2, 3, 4, 9, 8, 7, 5 }
local curTab = 1
local SIZES = { 80, 100, 125, 150 }
local CORNERS = { 'Слева сверху', 'Справа сверху', 'Слева снизу', 'Справа снизу' }

function OX.PageHeader(kind, title, sub)
    if OX.sq then return end
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local h = th * 2 + P(34)
    local p2 = V2(pos.x + w, pos.y + h)
    dl:AddRectFilled(pos, p2, AC(0.09), P(14))
    dl:AddRect(pos, p2, AC(0.35), P(14), 0, 1)
    local cx, cy = pos.x + P(36), pos.y + h / 2
    dl:AddCircleFilled(V2(cx, cy), P(22), AC(0.18), 28)
    dl:AddCircle(V2(cx, cy), P(22), AC(0.7), 28, 1.5)
    if kind == 'cloud' then OX.iconCloud(dl, cx, cy, P(13), AC(1), P(2))
    else drawTabIcon(dl, kind, cx, cy, P(11), AC(1)) end
    dl:AddText(V2(pos.x + P(74), pos.y + P(14)), U32(1, 1, 1, 1), title)
    dl:AddText(V2(pos.x + P(74), pos.y + P(18) + th), U32(0.65, 0.65, 0.7, 1), sub)
    imgui.Dummy(V2(w, h))
    imgui.Dummy(V2(1, P(6)))
end

function OX.iconCloud(dl, cx, cy, r, col, th)
    dl:AddCircle(V2(cx - r * 0.45, cy + r * 0.1), r * 0.42, col, 20, th)
    dl:AddCircle(V2(cx + r * 0.1, cy - r * 0.18), r * 0.58, col, 24, th)
    dl:AddCircle(V2(cx + r * 0.62, cy + r * 0.18), r * 0.36, col, 20, th)
end

function OX.Btn(label, w, accent, disabled, icon)
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local th = imgui.GetTextLineHeight()
    local h = th + P(26)
    imgui.InvisibleButton('##ob' .. label, V2(w, h))
    local pressed = (not disabled) and Tap()
    local hv = hoverAnim('ob' .. label, imgui.IsItemHovered() and not disabled)
    local a = disabled and 0.4 or 1
    local p2 = V2(pos.x + w, pos.y + h)
    if accent then dl:AddRectFilled(pos, p2, AC(a * (0.85 + 0.15 * hv)), P(12))
    else
        local g = 0.14 + 0.05 * hv
        dl:AddRectFilled(pos, p2, U32(g, g, g + 0.01, a), P(12))
        dl:AddRect(pos, p2, U32(1, 1, 1, 0.08 * a), P(12), 0, 1)
    end
    local ts = imgui.CalcTextSize(label)
    dl:AddText(V2(pos.x + (w - ts.x) / 2, pos.y + (h - ts.y) / 2), accent and ONC(a) or U32(0.95, 0.95, 0.95, a), label)
    if icon then OX.icon(dl, icon, pos.x + w - P(26), pos.y + h / 2, P(9), accent and ONC(a) or AC(a)) end
    return pressed
end

function OX.ThemeCards()
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local gap = P(12)
    local cw = (w - gap) / 2
    local th = imgui.GetTextLineHeight()
    local chh = P(96) + th + P(22)
    for i = 1, 2 do
        local isLight = (i == 2)
        local x = pos.x + (cw + gap) * (i - 1)
        imgui.SetCursorScreenPos(V2(x, pos.y))
        imgui.InvisibleButton('##th' .. i, V2(cw, chh))
        if Tap() then
            T.light[0] = isLight
            if isLight and T.accR[0] + T.accG[0] + T.accB[0] > 600 then
                T.rainbow[0] = false
                T.accR[0], T.accG[0], T.accB[0] = 84, 124, 255
            end
        end
        local sel = (T.light[0] == isLight)
        local hv = hoverAnim('th' .. i, imgui.IsItemHovered())
        dl:AddRectFilled(V2(x, pos.y), V2(x + cw, pos.y + chh), U32(ROW_BG[1], ROW_BG[2], ROW_BG[3], 1), P(14))
        dl:AddRect(V2(x, pos.y), V2(x + cw, pos.y + chh), sel and AC(1) or U32(1, 1, 1, 0.07 + 0.1 * hv), P(14), 0, sel and P(2.5) or 1)
        local pw, ph = cw - P(28), P(96)
        local px, py = x + P(14), pos.y + P(14)
        local bg = isLight and { 0.945, 0.945, 0.96 } or { 0.055, 0.055, 0.068 }
        local sd = isLight and { 0.885, 0.89, 0.915 } or { 0.08, 0.08, 0.098 }
        local rw = isLight and { 1, 1, 1 } or { 0.15, 0.15, 0.175 }
        dl:AddRectFilled(V2(px, py), V2(px + pw, py + ph - P(14)), RAW(bg[1], bg[2], bg[3], 1), P(8))
        dl:AddRectFilled(V2(px + P(4), py + P(4)), V2(px + pw * 0.28, py + ph - P(18)), RAW(sd[1], sd[2], sd[3], 1), P(6))
        for r = 0, 2 do
            dl:AddRectFilled(V2(px + pw * 0.32, py + P(6) + r * P(17)), V2(px + pw - P(6), py + P(18) + r * P(17)), RAW(rw[1], rw[2], rw[3], 1), P(5))
        end
        dl:AddRectFilled(V2(px + pw * 0.32, py + P(6)), V2(px + pw * 0.32 + P(14), py + P(18)), AC(1), P(5))
        local name = isLight and 'Светлая' or 'Тёмная'
        local tw = imgui.CalcTextSize(name).x
        dl:AddText(V2(x + (cw - tw) / 2, pos.y + P(96) + P(12)), sel and AC(1) or U32(0.95, 0.95, 0.95, 1), name)
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, chh))
    imgui.Dummy(V2(1, P(8)))
end

OX.POSN = { 'Слева', 'Справа', 'Сверху', 'Снизу' }
function OX.PosCards(id, key)
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local gap = P(10)
    local cw = (w - gap * 3) / 4
    local pvh = P(70)
    local chh = P(10) + pvh + P(10) + th + P(12)
    for i = 1, 4 do
        local x = pos.x + (cw + gap) * (i - 1)
        imgui.SetCursorScreenPos(V2(x, pos.y))
        imgui.InvisibleButton('##pc' .. id .. i, V2(cw, chh))
        if Tap() then T[key][0] = i end
        local sel = T[key][0] == i
        local hv = hoverAnim('pc' .. id .. i, imgui.IsItemHovered())
        dl:AddRectFilled(V2(x, pos.y), V2(x + cw, pos.y + chh), U32(ROW_BG[1] + 0.04 * hv, ROW_BG[2] + 0.04 * hv, ROW_BG[3] + 0.04 * hv, 1), P(12))
        dl:AddRect(V2(x, pos.y), V2(x + cw, pos.y + chh), sel and AC(1) or U32(1, 1, 1, 0.07 + 0.1 * hv), P(12), 0, sel and P(2) or 1)
        local px, py, pw, ph = x + P(10), pos.y + P(10), cw - P(20), pvh
        dl:AddRectFilled(V2(px, py), V2(px + pw, py + ph), U32(0.16, 0.16, 0.18, 1), P(6))
        local m = P(3)
        local bt = (i <= 2) and pw * 0.26 or ph * 0.26
        local bc, cc = AC(sel and 0.9 or 0.4), U32(0.26, 0.26, 0.29, 1)
        local b1, b2, c1, c2
        if i == 1 then b1, b2, c1, c2 = V2(px + m, py + m), V2(px + bt, py + ph - m), V2(px + bt + m, py + m), V2(px + pw - m, py + ph - m)
        elseif i == 2 then b1, b2, c1, c2 = V2(px + pw - bt, py + m), V2(px + pw - m, py + ph - m), V2(px + m, py + m), V2(px + pw - bt - m, py + ph - m)
        elseif i == 3 then b1, b2, c1, c2 = V2(px + m, py + m), V2(px + pw - m, py + bt), V2(px + m, py + bt + m), V2(px + pw - m, py + ph - m)
        else b1, b2, c1, c2 = V2(px + m, py + ph - bt), V2(px + pw - m, py + ph - m), V2(px + m, py + m), V2(px + pw - m, py + ph - bt - m) end
        dl:AddRectFilled(c1, c2, cc, P(4))
        dl:AddRectFilled(b1, b2, bc, P(4))
        local nm = OX.POSN[i]
        local tw = imgui.CalcTextSize(nm).x
        dl:AddText(V2(x + (cw - tw) / 2, pos.y + P(10) + pvh + P(10)), sel and AC(1) or U32(0.95, 0.95, 0.95, 1), nm)
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, chh))
    imgui.Dummy(V2(1, P(6)))
end

function OX.CornerPicker()
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local sw, sh = getScreenResolution()
    local gap = P(8)
    local cw = (w - gap * 3) / 4
    local names = { [0] = 'Слева сверху', 'Справа сверху', 'Слева снизу', 'Справа снизу', 'Своё положение' }
    local function card(i, x, y, cwid, pvh)
        local chh = P(8) + pvh + P(6) + th + P(10)
        imgui.SetCursorScreenPos(V2(x, y))
        imgui.InvisibleButton('##cp' .. i, V2(cwid, chh))
        if Tap() then T.wmCorner[0] = i end
        local sel = T.wmCorner[0] == i
        local hv = hoverAnim('cpk' .. i, imgui.IsItemHovered())
        dl:AddRectFilled(V2(x, y), V2(x + cwid, y + chh), U32(ROW_BG[1] + 0.04 * hv, ROW_BG[2] + 0.04 * hv, ROW_BG[3] + 0.04 * hv, 1), P(10))
        dl:AddRect(V2(x, y), V2(x + cwid, y + chh), sel and AC(1) or U32(1, 1, 1, 0.07 + 0.1 * hv), P(10), 0, sel and P(2) or 1)
        local px, py, pw, ph = x + P(8), y + P(8), cwid - P(16), pvh
        dl:AddRectFilled(V2(px, py), V2(px + pw, py + ph), U32(0.16, 0.16, 0.18, 1), P(5))
        local bw = math.min(pw * 0.34, P(40))
        local bh = math.min(ph * 0.22, P(10))
        local m = P(4)
        local bx, by
        if i == 0 then bx, by = px + m, py + m
        elseif i == 1 then bx, by = px + pw - bw - m, py + m
        elseif i == 2 then bx, by = px + m, py + ph - bh - m
        elseif i == 3 then bx, by = px + pw - bw - m, py + ph - bh - m
        else
            local fx = clamp(T.wmX[0] / math.max(1, sw), 0, 1)
            local fy = clamp(T.wmY[0] / math.max(1, sh), 0, 1)
            bx, by = px + (pw - bw) * fx, py + (ph - bh) * fy
        end
        dl:AddRectFilled(V2(bx, by), V2(bx + bw, by + bh), sel and AC(0.95) or U32(0.32, 0.32, 0.36, 1), bh / 2)
        dl:AddCircleFilled(V2(bx + bh / 2, by + bh / 2), bh * 0.28, sel and ONC(1) or U32(0.6, 0.6, 0.65, 1), 12)
        local nm = names[i]
        local tw = imgui.CalcTextSize(nm).x
        dl:AddText(V2(x + (cwid - tw) / 2, y + P(8) + pvh + P(6)), sel and AC(1) or U32(0.95, 0.95, 0.95, 1), nm)
        return chh
    end
    local pv = cw * 0.5
    local chh = P(8) + pv + P(6) + th + P(10)
    for i = 0, 3 do card(i, pos.x + i * (cw + gap), pos.y, cw, pv) end
    local ch2 = card(4, pos.x, pos.y + chh + gap, w, P(34))
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, chh + gap + ch2))
    imgui.Dummy(V2(1, P(8)))
    if T.wmCorner[0] == 4 then
        if OX.Btn('Задать положение', w, true) then
            OX.WME.x, OX.WME.y = (sw - (OX.WME.pw or P(300))) / 2, (sh - (OX.WME.ph or P(40))) / 2
            OX.WME.active = true
            WinState[0] = false
        end
        imgui.Dummy(V2(1, P(4)))
    end
end

function OX.BodyPicker()
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local H = P(244)
    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + H), U32(ROW_BG[1], ROW_BG[2], ROW_BG[3], 1), P(12))
    dl:AddRect(pos, V2(pos.x + w, pos.y + H), U32(1, 1, 1, 0.06), P(12), 0, 1)
    local cx, y0 = pos.x + P(84), pos.y + P(8)
    local function zone(id, key, x1, y1, x2, y2, rr, circle)
        imgui.SetCursorScreenPos(V2(x1, y1))
        imgui.InvisibleButton('##bz' .. id, V2(x2 - x1, y2 - y1))
        if Tap() then T[key][0] = not T[key][0] end
        local hv = hoverAnim('bz' .. id, imgui.IsItemHovered())
        local on = T[key][0]
        local g = 0.2 + 0.07 * hv
        local fill = on and AC(0.95) or U32(g, g, g + 0.02, 1)
        local line = on and AC(1) or U32(1, 1, 1, 0.12)
        if circle then
            local c, r = V2((x1 + x2) / 2, (y1 + y2) / 2), (x2 - x1) / 2
            dl:AddCircleFilled(c, r, fill, 28)
            dl:AddCircle(c, r, line, 28, 1.5)
        else
            dl:AddRectFilled(V2(x1, y1), V2(x2, y2), fill, rr)
            dl:AddRect(V2(x1, y1), V2(x2, y2), line, rr, 0, 1.5)
        end
    end
    zone(1, 'abPHead', cx - P(20), y0, cx + P(20), y0 + P(40), 0, true)
    zone(2, 'abPChest', cx - P(36), y0 + P(46), cx + P(36), y0 + P(100), P(10))
    zone(3, 'abPStomach', cx - P(30), y0 + P(104), cx + P(30), y0 + P(146), P(10))
    zone(4, 'abPArms', cx - P(68), y0 + P(46), cx - P(40), y0 + P(140), P(10))
    zone(5, 'abPArms', cx + P(40), y0 + P(46), cx + P(68), y0 + P(140), P(10))
    zone(6, 'abPLegs', cx - P(30), y0 + P(150), cx - P(3), y0 + P(232), P(10))
    zone(7, 'abPLegs', cx + P(3), y0 + P(150), cx + P(30), y0 + P(232), P(10))
    local items = { { 'Голова', 'abPHead' }, { 'Грудь', 'abPChest' }, { 'Живот', 'abPStomach' }, { 'Руки', 'abPArms' }, { 'Ноги', 'abPLegs' } }
    local rh, rg = P(38), P(6)
    local lx = pos.x + P(164)
    local lw = pos.x + w - P(10) - lx
    local ly = pos.y + (H - (rh * 5 + rg * 4)) / 2
    local th = imgui.GetTextLineHeight()
    for i, it in ipairs(items) do
        local y = ly + (i - 1) * (rh + rg)
        imgui.SetCursorScreenPos(V2(lx, y))
        imgui.InvisibleButton('##bl' .. i, V2(lw, rh))
        if Tap() then T[it[2]][0] = not T[it[2]][0] end
        local hv = hoverAnim('bl' .. i, imgui.IsItemHovered())
        local on = T[it[2]][0]
        dl:AddRectFilled(V2(lx, y), V2(lx + lw, y + rh), on and AC(0.16) or U32(0.12 + 0.05 * hv, 0.12 + 0.05 * hv, 0.13 + 0.05 * hv, 1), P(10))
        dl:AddRect(V2(lx, y), V2(lx + lw, y + rh), on and AC(0.8) or U32(1, 1, 1, 0.07), P(10), 0, 1)
        local bx, by = lx + P(10), y + (rh - P(18)) / 2
        dl:AddRectFilled(V2(bx, by), V2(bx + P(18), by + P(18)), on and AC(1) or U32(0.25, 0.25, 0.28, 1), P(5))
        if on then
            dl:AddLine(V2(bx + P(4), by + P(9)), V2(bx + P(8), by + P(13)), ONC(1), P(2))
            dl:AddLine(V2(bx + P(8), by + P(13)), V2(bx + P(14), by + P(5)), ONC(1), P(2))
        end
        dl:AddText(V2(bx + P(28), y + (rh - th) / 2), U32(0.96, 0.96, 0.96, 1), it[1])
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, H))
    imgui.Dummy(V2(1, P(4)))
end

OX.SK = { q = imgui.new.char[64](), tab = 1, favs = {}, loaded = false, fv = 0 }
function OX.SK.path() return (LOGFILE:gsub('[^/\\]+$', '')) .. 'ReCharm skin favs.txt' end
function OX.SK.load()
    OX.SK.loaded = true
    OX.SK.names = {}
    for _, sk in ipairs(SKIN_LIST) do OX.SK.names[sk[1]] = sk[2]; sk.l = tostring(sk[2]):lower() end
    pcall(function()
        local f = io.open(OX.SK.path(), 'r')
        if f then
            local t = f:read('*a'); f:close()
            for n in t:gmatch('%d+') do OX.SK.favs[tonumber(n)] = true end
        end
    end)
end
function OX.SK.save()
    pcall(function()
        local t = {}
        for id in pairs(OX.SK.favs) do t[#t + 1] = id end
        table.sort(t)
        local f = io.open(OX.SK.path(), 'w')
        if f then f:write(table.concat(t, ',')); f:close() end
    end)
end
function OX.SK.filter(q, tab)
    local r, found = {}, false
    local ql = q:lower():match('^%s*(.-)%s*$') or ''
    local num = tonumber(ql)
    for _, sk in ipairs(SKIN_LIST) do
        local hit = ql == '' or sk.l:find(ql, 1, true) or tostring(sk[1]):find(ql, 1, true)
        if hit and (tab == 1 or OX.SK.favs[sk[1]]) then r[#r + 1] = sk end
        if num and sk[1] == num then found = true end
    end
    if num and not found and num >= 0 and num <= 30000 and tab == 1 then table.insert(r, 1, { num, 'Свой ID' }) end
    return r
end

function OX.SkinUI()
    local SK = OX.SK
    if not SK.loaded then SK.load() end
    if imgui.IsMouseClicked(0) then SCROLLED = false end
    local dl = imgui.GetWindowDrawList()
    local th = imgui.GetTextLineHeight()
    local fh = imgui.GetFrameHeight()
    local w = imgui.GetContentRegionAvail().x

    local pos = imgui.GetCursorScreenPos()
    local h = th * 2 + P(26)
    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + h), AC(0.09), P(14))
    dl:AddRect(pos, V2(pos.x + w, pos.y + h), AC(0.4), P(14), 0, 1)
    local cx, cy = pos.x + P(34), pos.y + h / 2
    dl:AddCircleFilled(V2(cx, cy), P(20), AC(0.18), 28)
    dl:AddCircle(V2(cx, cy), P(20), AC(0.8), 28, 1.5)
    dl:AddCircleFilled(V2(cx, cy - P(5)), P(5.5), AC(1), 16)
    dl:AddRectFilled(V2(cx - P(9), cy + P(2)), V2(cx + P(9), cy + P(11)), AC(1), P(5))
    local on = SKIN_ID ~= nil
    dl:AddText(V2(pos.x + P(66), pos.y + P(12)), U32(1, 1, 1, 1), on and ('Скин #' .. tostring(SKIN_ID)) or 'Скин не выбран')
    local nm = on and (SK.names[SKIN_ID] or 'Свой ID') or 'Выберите скин из списка ниже'
    local maxw = w - P(66) - P(110)
    local nw = imgui.CalcTextSize(nm).x
    if nw > maxw then nm = nm:sub(1, math.max(4, math.floor(#nm * maxw / nw) - 2)) .. '..' end
    dl:AddText(V2(pos.x + P(66), pos.y + P(16) + th), U32(0.65, 0.65, 0.7, 1), nm)
    local chip = on and 'АКТИВЕН' or 'ВЫКЛ'
    local cs = imgui.CalcTextSize(chip)
    local c1, c2 = V2(pos.x + w - cs.x - P(30), pos.y + h / 2 - th / 2 - P(5)), V2(pos.x + w - P(12), pos.y + h / 2 + th / 2 + P(5))
    dl:AddRectFilled(c1, c2, on and RAW(0.2, 0.75, 0.38, 0.2) or U32(0.3, 0.3, 0.33, 0.6), P(10))
    dl:AddRect(c1, c2, on and RAW(0.25, 0.85, 0.45, 0.9) or U32(1, 1, 1, 0.1), P(10), 0, 1)
    dl:AddText(V2(c1.x + P(9), c1.y + P(5)), on and RAW(0.4, 0.95, 0.55, 1) or U32(0.7, 0.7, 0.74, 1), chip)
    imgui.Dummy(V2(w, h))
    imgui.Dummy(V2(1, P(2)))

    pos = imgui.GetCursorScreenPos()
    local sh = fh + P(12)
    local q = ffi.string(SK.q)
    local clearW = (q ~= '') and P(44) or 0
    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + sh), U32(ROW_BG[1], ROW_BG[2], ROW_BG[3], 1), P(12))
    local mx, my = pos.x + P(20), pos.y + sh / 2 - P(2)
    dl:AddCircle(V2(mx, my), P(6.5), U32(0.7, 0.7, 0.74, 1), 18, P(1.8))
    dl:AddLine(V2(mx + P(4.5), my + P(4.5)), V2(mx + P(10), my + P(10)), U32(0.7, 0.7, 0.74, 1), P(2))
    imgui.SetCursorScreenPos(V2(pos.x + P(38), pos.y + P(6)))
    imgui.PushItemWidth(w - P(46) - clearW)
    imgui.PushStyleColor(imgui.Col.FrameBg, V4(0, 0, 0, 0))
    imgui.PushStyleColor(imgui.Col.FrameBgHovered, V4(0, 0, 0, 0))
    imgui.PushStyleColor(imgui.Col.FrameBgActive, V4(0, 0, 0, 0))
    imgui.InputText('##sksearch', SK.q, 64)
    local act = imgui.IsItemActive()
    imgui.PopStyleColor(3)
    imgui.PopItemWidth()
    if q == '' and not act then dl:AddText(V2(pos.x + P(46), pos.y + (sh - th) / 2), U32(0.5, 0.5, 0.55, 1), 'Поиск: ID или название') end
    if act then dl:AddRect(pos, V2(pos.x + w, pos.y + sh), AC(0.6), P(12), 0, 1.5) end
    if clearW > 0 then
        imgui.SetCursorScreenPos(V2(pos.x + w - clearW, pos.y))
        imgui.InvisibleButton('##skclr', V2(clearW, sh))
        if Tap() then ffi.fill(SK.q, 64); q = '' end
        local ccx, ccy, r = pos.x + w - clearW / 2, pos.y + sh / 2, P(5)
        dl:AddLine(V2(ccx - r, ccy - r), V2(ccx + r, ccy + r), U32(0.8, 0.8, 0.84, 1), P(2))
        dl:AddLine(V2(ccx - r, ccy + r), V2(ccx + r, ccy - r), U32(0.8, 0.8, 0.84, 1), P(2))
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, sh))
    imgui.Dummy(V2(1, P(2)))

    pos = imgui.GetCursorScreenPos()
    local favN = 0
    for _ in pairs(SK.favs) do favN = favN + 1 end
    local th2 = th + P(18)
    dl:AddRectFilled(pos, V2(pos.x + w, pos.y + th2), U32(ROW_BG[1], ROW_BG[2], ROW_BG[3], 1), P(12))
    local tabs = { 'Все (' .. #SKIN_LIST .. ')', 'Избранное (' .. favN .. ')' }
    local tw2 = (w - P(8)) / 2
    for i = 1, 2 do
        local x = pos.x + P(4) + (i - 1) * tw2
        imgui.SetCursorScreenPos(V2(x, pos.y + P(4)))
        imgui.InvisibleButton('##sktab' .. i, V2(tw2, th2 - P(8)))
        if Tap() then SK.tab = i end
        local sel = SK.tab == i
        if sel then dl:AddRectFilled(V2(x, pos.y + P(4)), V2(x + tw2, pos.y + th2 - P(4)), AC(1), P(9)) end
        local ts = imgui.CalcTextSize(tabs[i])
        dl:AddText(V2(x + (tw2 - ts.x) / 2, pos.y + (th2 - ts.y) / 2), sel and ONC(1) or U32(0.85, 0.85, 0.88, 1), tabs[i])
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, th2))
    imgui.Dummy(V2(1, P(2)))

    if SK.cq ~= q or SK.ct ~= SK.tab or SK.cfv ~= SK.fv then
        SK.cache, SK.cq, SK.ct, SK.cfv = SK.filter(q, SK.tab), q, SK.tab, SK.fv
    end
    local list = SK.cache
    local ROW = th + P(20)
    imgui.BeginChild('##skl', V2(0, P(290)), false)
    imgui.SetWindowFontScale(WS)
    local cdl = imgui.GetWindowDrawList()
    local p0 = imgui.GetCursorScreenPos()
    local cw = imgui.GetContentRegionAvail().x
    local viewH = imgui.GetWindowHeight()
    local sc = imgui.GetScrollY()
    local first = math.max(1, math.floor(sc / ROW))
    local last = math.min(#list, math.ceil((sc + viewH) / ROW) + 1)
    for i = first, last do
        local sk = list[i]
        local y = p0.y + (i - 1) * ROW
        local sel = SKIN_ID == sk[1]
        local fav = SK.favs[sk[1]] == true
        imgui.SetCursorScreenPos(V2(p0.x, y))
        imgui.InvisibleButton('##skr' .. i, V2(cw - P(48), ROW - P(4)))
        if Tap() then T.skinId[0] = sk[1]; SKIN_APPLY = true end
        local hv = hoverAnim('skr' .. (i % 40), imgui.IsItemHovered())
        local a, b = V2(p0.x, y), V2(p0.x + cw, y + ROW - P(4))
        if sel then
            cdl:AddRectFilled(a, b, AC(0.16), P(10)); cdl:AddRect(a, b, AC(0.85), P(10), 0, 1.5)
        else
            cdl:AddRectFilled(a, b, U32(ROW_BG[1] + 0.03 * hv, ROW_BG[2] + 0.03 * hv, ROW_BG[3] + 0.03 * hv, 1), P(10))
        end
        local ids = tostring(sk[1])
        local pw = P(58)
        cdl:AddRectFilled(V2(p0.x + P(8), y + P(5)), V2(p0.x + P(8) + pw, y + ROW - P(9)), sel and AC(1) or U32(0.2, 0.2, 0.23, 1), P(7))
        local its = imgui.CalcTextSize(ids)
        cdl:AddText(V2(p0.x + P(8) + (pw - its.x) / 2, y + (ROW - P(4) - th) / 2), sel and ONC(1) or U32(0.78, 0.78, 0.82, 1), ids)
        local name = tostring(sk[2])
        local mw = cw - P(8) - pw - P(14) - P(52)
        local nw2 = imgui.CalcTextSize(name).x
        if nw2 > mw then name = name:sub(1, math.max(3, math.floor(#name * mw / nw2) - 2)) .. '..' end
        cdl:AddText(V2(p0.x + P(8) + pw + P(12), y + (ROW - P(4) - th) / 2), sel and U32(1, 1, 1, 1) or U32(0.92, 0.92, 0.94, 1), name)
        imgui.SetCursorScreenPos(V2(p0.x + cw - P(48), y))
        imgui.InvisibleButton('##skf' .. i, V2(P(48), ROW - P(4)))
        if Tap() then
            if fav then SK.favs[sk[1]] = nil else SK.favs[sk[1]] = true end
            SK.fv = SK.fv + 1
            SK.save()
        end
        OX.bookmark(cdl, p0.x + cw - P(24), y + (ROW - P(4)) / 2, P(9), fav and AC(1) or U32(0.4, 0.4, 0.44, 1))
    end
    if #list == 0 then
        local m = (SK.tab == 2) and 'В избранном пока пусто' or 'Ничего не найдено'
        local ts = imgui.CalcTextSize(m)
        cdl:AddText(V2(p0.x + (cw - ts.x) / 2, p0.y + P(40)), U32(0.55, 0.55, 0.6, 1), m)
    end
    imgui.SetCursorScreenPos(p0)
    imgui.Dummy(V2(cw, math.max(1, #list * ROW)))
    if imgui.IsWindowHovered() and imgui.IsMouseDragging(0, 8) then
        SCROLLED = true
        imgui.SetScrollY(imgui.GetScrollY() - imgui.GetIO().MouseDelta.y)
    end
    imgui.EndChild()
    imgui.Dummy(V2(1, P(2)))

    local bw = (w - P(10)) / 2
    local p3 = imgui.GetCursorScreenPos()
    if OX.Btn('Случайный', bw, false) and #list > 0 then
        local sk = list[math.random(1, #list)]
        T.skinId[0] = sk[1]; SKIN_APPLY = true
    end
    imgui.SetCursorScreenPos(V2(p3.x + bw + P(10), p3.y))
    if OX.Btn('Сбросить', bw, false) then SKIN_RESET = true end
    imgui.Dummy(V2(1, P(4)))
end

local function secAppearance()
    OX.PageHeader(2, 'Внешний вид', 'Размер и стиль окна меню')
    Section('Размер меню')
    ButtonGrid('size', { 'Малый', 'Средний', 'Большой', 'Огромный' }, 4,
        function(i) return T.scale[0] == SIZES[i] end,
        function(i) T.scale[0] = SIZES[i] end)
    imgui.Dummy(V2(0, P(4)))
    SliderRow('scale', 'Размер меню', 60, 200, '%d%%')
    SliderRow('textScale', 'Размер текста', 80, 140, '%d%%')
    Section('Стиль окна')
    SliderRow('rounding', 'Скругление углов', 0, 30, '%d')
    SliderRow('bgAlpha', 'Непрозрачность фона', 40, 100, '%d%%')
    imgui.Dummy(V2(0, P(6)))
end

local function secAccent()
    OX.PageHeader(9, 'Цвет', 'Акцент и тема оформления')
    Section('Цвет акцента')
    ColorPreview()
    Swatches()
    Section('Свой цвет')
    if imgui.Button('Выбрать любой цвет', V2(imgui.GetContentRegionAvail().x, imgui.GetTextLineHeight() + P(18))) then
        imgui.OpenPopup('p_acc')
    end
    Popup('p_acc', 'Выбор цвета', function() ColorPick('acc') end)
    imgui.Dummy(V2(0, P(6)))
    Section('Тема')
    OX.ThemeCards()
    Toggle('rainbow', 'Радужный акцент')
    SliderRow('rainbowSpeed', 'Скорость смены цвета', 5, 100, '%d%%', nil, not T.rainbow[0])
    imgui.Dummy(V2(0, P(6)))
end

OX.BARN = { 'Линия', 'Широкая', 'Точка', 'Звезда', 'Снизу', 'Заливка', 'Нет' }
function OX.BarCards()
    local dl = imgui.GetWindowDrawList()
    local pos = imgui.GetCursorScreenPos()
    local w = imgui.GetContentRegionAvail().x
    local th = imgui.GetTextLineHeight()
    local gap = P(10)
    local cols = 3
    local cw = (w - gap * (cols - 1)) / cols
    local pvh = P(44)
    local chh = P(10) + pvh + P(8) + th + P(12)
    for i = 1, 7 do
        local x = pos.x + ((i - 1) % cols) * (cw + gap)
        local y = pos.y + math.floor((i - 1) / cols) * (chh + gap)
        imgui.SetCursorScreenPos(V2(x, y))
        imgui.InvisibleButton('##bc' .. i, V2(cw, chh))
        if Tap() then T.fxBarStyle[0] = i end
        local sel = T.fxBarStyle[0] == i
        local hv = hoverAnim('bc' .. i, imgui.IsItemHovered())
        dl:AddRectFilled(V2(x, y), V2(x + cw, y + chh), U32(ROW_BG[1] + 0.04 * hv, ROW_BG[2] + 0.04 * hv, ROW_BG[3] + 0.04 * hv, 1), P(12))
        dl:AddRect(V2(x, y), V2(x + cw, y + chh), sel and AC(1) or U32(1, 1, 1, 0.07 + 0.1 * hv), P(12), 0, sel and P(2) or 1)
        local px, py, pw, ph = x + P(10), y + P(10), cw - P(20), pvh
        dl:AddRectFilled(V2(px, py), V2(px + pw, py + ph), U32(0.13, 0.13, 0.145, 1), P(8))
        if i == 1 then dl:AddRectFilled(V2(px + P(3), py + ph * 0.28), V2(px + P(6), py + ph * 0.72), AC(1), P(2))
        elseif i == 2 then dl:AddRectFilled(V2(px + P(3), py + ph * 0.16), V2(px + P(8), py + ph * 0.84), AC(1), P(3))
        elseif i == 3 then dl:AddCircleFilled(V2(px + P(13), py + ph / 2), P(5.5), AC(1), 14)
        elseif i == 4 then OX.star(dl, px + P(13), py + ph / 2, P(8), AC(1))
        elseif i == 5 then dl:AddRectFilled(V2(px + P(8), py + ph - P(7)), V2(px + pw - P(8), py + ph - P(4)), AC(1), P(2))
        elseif i == 6 then dl:AddRectFilled(V2(px, py), V2(px + pw, py + ph), AC(0.16), P(8)) end
        dl:AddRectFilled(V2(px + P((i == 3 or i == 4) and 26 or 14), py + ph * 0.38), V2(px + pw * 0.55, py + ph * 0.62), U32(0.4, 0.4, 0.44, 1), P(3))
        local sw2, sh2 = P(26), P(14)
        dl:AddRectFilled(V2(px + pw - sw2 - P(8), py + ph / 2 - sh2 / 2), V2(px + pw - P(8), py + ph / 2 + sh2 / 2), AC(1), sh2 / 2)
        dl:AddCircleFilled(V2(px + pw - P(8) - sh2 / 2, py + ph / 2), sh2 / 2 - P(2), ONC(1), 12)
        local nm = OX.BARN[i]
        local tw = imgui.CalcTextSize(nm).x
        dl:AddText(V2(x + (cw - tw) / 2, y + P(10) + pvh + P(8)), sel and AC(1) or U32(0.95, 0.95, 0.95, 1), nm)
    end
    imgui.SetCursorScreenPos(pos)
    imgui.Dummy(V2(w, chh * 3 + gap * 2))
    imgui.Dummy(V2(1, P(6)))
end

function OX.secTabs()
    OX.PageHeader(1, 'Вкладки', 'Вкладки меню и стиль функций')
    Section('Основные вкладки')
    OX.PosCards('main', 'tabPos')
    Section('Под-вкладки')
    OX.PosCards('sub', 'subPos')
    Section('Индикатор выбранной вкладки')
    ButtonGrid('tabbar', { 'Только обводка', 'Линия', 'Звезда' }, 3,
        function(i) return T.tabBar[0] == i end, function(i) T.tabBar[0] = i end)
    imgui.Dummy(V2(0, P(6)))
    Section('Индикатор включённой функции')
    OX.BarCards()
    Section('Обводка функций')
    Toggle('fxOutline', 'Текущая работа')
    imgui.Dummy(V2(0, P(6)))
end

local function secWatermark()
    if T.wmScale[0] < 1 then T.wmScale[0] = 1 end
    if T.wmScale[0] > 100 then T.wmScale[0] = 100 end
    OX.PageHeader(7, 'Ватермарка', 'Водяной знак на экране, нажатие открывает меню')
    Toggle('wmShow', 'Показывать ватермарку')
    Section('Расположение')
    OX.CornerPicker()
    SliderRow('wmMargin', 'Отступ от края', 0, 120, '%d', nil, T.wmCorner[0] == 4)
    Section('Размер и вид')
    SliderRow('wmScale', 'Размер ватермарки', 1, 100, '%d%%')
    SliderRow('wmAlpha', 'Непрозрачность', 20, 100, '%d%%')
    Section('Что показывать')
    Toggle('wmFps', 'Показывать FPS')
    Toggle('wmPing', 'Показывать пинг')
    Toggle('wmTime', 'Показывать время')
    Toggle('wmSeconds', 'Показывать секунды', nil, not T.wmTime[0])
    Toggle('wmVersion', 'Показывать версию')
    Toggle('wmBattery', 'Показывать заряд устройства')
    Section('Оформление')
    Toggle('wmIcons', 'Иконки в ватермарке')
    Toggle('wmColors', 'Цвета в ватермарке')
    imgui.Dummy(V2(0, P(6)))
end

local function secEffects()
    OX.PageHeader(8, 'Эффекты', 'Анимации, свечение и обводка')
    Section('Меню')
    Toggle('fxAnim', 'Анимация открытия меню')
    Toggle('fxGlow', 'Свечение меню')
    Toggle('fxTabAnim', 'Анимационное переключение вкладок')
    Toggle('fxBorder', 'Обводка меню')
    Section('Ватермарка')
    Toggle('wmGlow', 'Свечение ватермарки')
    Toggle('wmShine', 'Блик на ватермарке')
    Toggle('wmPulse', 'Пульсация иконки')
    imgui.Dummy(V2(0, P(6)))
end

local SUBS = {
    { 'Character', 'Camera', 'Gun' },
    { 'Main', 'Car', 'Render' },
    { 'Main', 'Attach Trailer' },
    { 'Тюрьма', 'Уборка' },
    {},
    {},
    {},
    { 'Внешний вид', 'Цвет', 'Вкладки', 'Ватермарка', 'Эффекты', 'Оповещения', 'Обновления', 'Быстрый доступ' },
}
local subTab = { 1, 1, 1, 1, 1, 1, 1, 1 }

function drawTabIcon(dl, kind, cx, cy, r, col)
    local th = math.max(1.5, r * 0.18)
    if kind == 1 then
        dl:AddLine(V2(cx - r, cy - r * 0.05), V2(cx, cy - r), col, th)
        dl:AddLine(V2(cx, cy - r), V2(cx + r, cy - r * 0.05), col, th)
        dl:AddRect(V2(cx - r * 0.68, cy - r * 0.05), V2(cx + r * 0.68, cy + r * 0.9), col, r * 0.12, 0, th)
        dl:AddRectFilled(V2(cx - r * 0.18, cy + r * 0.3), V2(cx + r * 0.18, cy + r * 0.9), col, r * 0.06)
    elseif kind == 2 then
        local n = 16
        local px, pu, pl
        for i = 0, n do
            local x = cx - r + 2 * r * i / n
            local k = math.sin(math.pi * i / n) * r * 0.62
            local cu, cl = V2(x, cy - k), V2(x, cy + k)
            if pu then
                dl:AddLine(pu, cu, col, th)
                dl:AddLine(pl, cl, col, th)
            end
            pu, pl = cu, cl
        end
        dl:AddCircleFilled(V2(cx, cy), r * 0.3, col, 20)
    elseif kind == 3 then
        dl:AddRect(V2(cx - r, cy - r * 0.1), V2(cx + r, cy + r * 0.55), col, r * 0.2, 0, th)
        dl:AddLine(V2(cx - r * 0.6, cy - r * 0.1), V2(cx - r * 0.35, cy - r * 0.62), col, th)
        dl:AddLine(V2(cx - r * 0.35, cy - r * 0.62), V2(cx + r * 0.35, cy - r * 0.62), col, th)
        dl:AddLine(V2(cx + r * 0.35, cy - r * 0.62), V2(cx + r * 0.6, cy - r * 0.1), col, th)
        dl:AddCircleFilled(V2(cx - r * 0.5, cy + r * 0.58), r * 0.24, col, 16)
        dl:AddCircleFilled(V2(cx + r * 0.5, cy + r * 0.58), r * 0.24, col, 16)
    elseif kind == 4 then
        dl:AddRect(V2(cx - r * 0.85, cy - r * 0.4), V2(cx + r * 0.85, cy + r * 0.85), col, r * 0.25, 0, th)
        dl:AddLine(V2(cx, cy - r * 0.4), V2(cx, cy - r * 0.85), col, th)
        dl:AddCircleFilled(V2(cx, cy - r * 0.92), r * 0.14, col, 12)
        dl:AddCircleFilled(V2(cx - r * 0.38, cy + r * 0.2), r * 0.17, col, 14)
        dl:AddCircleFilled(V2(cx + r * 0.38, cy + r * 0.2), r * 0.17, col, 14)
    elseif kind == 8 then
        dl:AddLine(V2(cx + r * 0.18, cy - r), V2(cx - r * 0.42, cy + r * 0.08), col, th * 1.35)
        dl:AddLine(V2(cx - r * 0.42, cy + r * 0.08), V2(cx + r * 0.02, cy + r * 0.08), col, th * 1.35)
        dl:AddLine(V2(cx + r * 0.02, cy + r * 0.08), V2(cx - r * 0.18, cy + r), col, th * 1.35)
        dl:AddLine(V2(cx - r * 0.18, cy + r), V2(cx + r * 0.42, cy - r * 0.12), col, th * 1.35)
        dl:AddLine(V2(cx + r * 0.42, cy - r * 0.12), V2(cx + r * 0.02, cy - r * 0.12), col, th * 1.35)
        dl:AddLine(V2(cx + r * 0.02, cy - r * 0.12), V2(cx + r * 0.18, cy - r), col, th * 1.35)
    elseif kind == 9 then
        local s = r * 0.8
        dl:AddRect(V2(cx - r, cy - r), V2(cx - r * 0.1, cy - r * 0.1), col, r * 0.15, 0, th)
        dl:AddRect(V2(cx + r * 0.1, cy - r), V2(cx + r, cy - r * 0.1), col, r * 0.15, 0, th)
        dl:AddRect(V2(cx - r, cy + r * 0.1), V2(cx - r * 0.1, cy + r), col, r * 0.15, 0, th)
        dl:AddRectFilled(V2(cx + r * 0.1, cy + r * 0.1), V2(cx + r, cy + r), col, r * 0.15)
    elseif kind == 10 then
        local pts = { { 0, -1 }, { 0.85, -0.55 }, { 0.85, 0.1 }, { 0, 1 }, { -0.85, 0.1 }, { -0.85, -0.55 } }
        for i = 1, 6 do
            local a, b = pts[i], pts[i % 6 + 1]
            dl:AddLine(V2(cx + a[1] * r, cy + a[2] * r), V2(cx + b[1] * r, cy + b[2] * r), col, th * 1.2)
        end
        dl:AddLine(V2(cx - r * 0.35, cy + r * 0.05), V2(cx - r * 0.08, cy + r * 0.35), col, th * 1.2)
        dl:AddLine(V2(cx - r * 0.08, cy + r * 0.35), V2(cx + r * 0.4, cy - r * 0.3), col, th * 1.2)
    elseif kind == 7 then
        dl:AddRect(V2(cx - r, cy - r * 0.8), V2(cx + r, cy + r * 0.4), col, r * 0.3, 0, th)
        dl:AddLine(V2(cx - r * 0.45, cy + r * 0.4), V2(cx - r * 0.6, cy + r * 0.95), col, th)
        dl:AddLine(V2(cx - r * 0.6, cy + r * 0.95), V2(cx + r * 0.05, cy + r * 0.4), col, th)
        for i = -1, 1 do dl:AddCircleFilled(V2(cx + i * r * 0.45, cy - r * 0.2), r * 0.13, col, 10) end
    else
        for i = 0, 7 do
            local a = i * math.pi / 4
            local ca, sa = math.cos(a), math.sin(a)
            dl:AddLine(V2(cx + ca * r * 0.62, cy + sa * r * 0.62), V2(cx + ca * r, cy + sa * r), col, th * 1.6)
        end
        dl:AddCircle(V2(cx, cy), r * 0.62, col, 24, th)
        dl:AddCircleFilled(V2(cx, cy), r * 0.2, col, 14)
    end
end

OX.navsc = false
function OX.NavList(id, list, icons, cur, setCur, vertical, big)
    local dl = imgui.GetWindowDrawList()
    local th = imgui.GetTextLineHeight()
    local start = imgui.GetCursorScreenPos()
    local aw = imgui.GetContentRegionAvail().x
    local hH = th + (big and P(26) or P(16))
    local vH = th + (big and P(38) or P(24))
    local x, y = start.x, start.y
    if imgui.IsMouseClicked(0) then OX.navsc = false end
    local hasIcon = icons ~= nil and big
    for i, name in ipairs(list) do
        local ts = imgui.CalcTextSize(name)
        local w = vertical and aw or (ts.x + P(34) + (hasIcon and P(30) or 0))
        local h = vertical and vH or hH
        local key = id .. '_' .. i
        imgui.SetCursorScreenPos(V2(x, y))
        imgui.InvisibleButton('##nv' .. key, V2(w, h))
        if imgui.IsItemDeactivated() and not OX.navsc then setCur(i) end
        local hov = hoverAnim('nh' .. key, imgui.IsItemHovered())
        local sel = (cur == i) and 1 or 0
        HV['ns' .. key] = lerp(HV['ns' .. key] or sel, sel, math.min(1, imgui.GetIO().DeltaTime * 14))
        local t = HV['ns' .. key]
        local p1, p2 = V2(x, y), V2(x + w, y + h)
        local rr = vertical and P(12) or h / 2
        dl:AddRectFilled(p1, p2, U32(1, 1, 1, 0.05 * hov * (1 - t)), rr)
        local tcol, icol
        if vertical then
            if t > 0.01 then
                dl:AddRectFilled(p1, p2, AC(0.14 * t), rr)
                dl:AddRect(p1, p2, AC(0.9 * t), rr)
                local tb = T.tabBar[0]
                if tb == 2 then
                    local bh = (h - P(16)) * t
                    dl:AddRectFilled(V2(x + P(5), y + h / 2 - bh / 2), V2(x + P(8), y + h / 2 + bh / 2), AC(t), P(2))
                elseif tb == 3 then
                    OX.star(dl, x + P(12), y + h / 2, P(6.5) * t + 0.01, AC(t))
                end
            end
            local tg = lerp(0.78, 1, t)
            tcol = U32(tg, tg, tg, 1)
            local g = G(0.68)
            icol = RAW(lerp(g, ACC.r, t), lerp(g, ACC.g, t), lerp(g, ACC.b, t), 1)
        else
            local base = G(0.10) + (LIGHT and -0.05 or 0.05) * hov
            dl:AddRectFilled(p1, p2, RAW(lerp(base, ACC.r, t), lerp(base, ACC.g, t), lerp(base, ACC.b, t), 1), rr)
            if t < 0.98 then dl:AddRect(p1, p2, U32(1, 1, 1, (0.07 + 0.12 * hov) * (1 - t)), rr) end
            local c0 = G(0.92)
            tcol = RAW(lerp(c0, ACC.on[1], t), lerp(c0, ACC.on[2], t), lerp(c0, ACC.on[3], t), 1)
            icol = tcol
        end
        local tx
        if hasIcon then
            drawTabIcon(dl, icons[i], x + (vertical and P(36) or P(26)), y + h / 2, vertical and P(14) or P(11), icol)
            tx = x + (vertical and P(64) or P(46))
        else
            tx = vertical and (x + P(20)) or (x + (w - ts.x) / 2)
        end
        dl:AddText(V2(tx, y + (h - ts.y) / 2), tcol, name)
        if vertical then y = y + h + P(6) else x = x + w + P(8) end
    end
    imgui.SetCursorScreenPos(start)
    if vertical then imgui.Dummy(V2(aw, math.max(1, y - start.y)))
    else imgui.Dummy(V2(math.max(aw, x - start.x), hH)) end
end

function OX.NavBarH(id, list, icons, cur, setCur, big, hgt)
    imgui.BeginChild('##nb' .. id, V2(0, hgt), false, imgui.WindowFlags.HorizontalScrollbar)
    imgui.SetWindowFontScale(WS)
    OX.NavList(id, list, icons, cur, setCur, false, big)
    if imgui.IsWindowHovered() and imgui.IsMouseDragging(0, 8) and not SLIDER_ACT then
        OX.navsc = true
        imgui.SetScrollX(imgui.GetScrollX() - imgui.GetIO().MouseDelta.x)
    end
    imgui.EndChild()
end

local function secMain()
    Toggle('silentaim', 'SilentAim', 'p_sa')
    Popup('p_sa', 'SilentAim', function()
        SliderRow('saFov', 'FOV', 1, 180, '%d')
        SliderRow('saRange', 'Дальность', 10, 300, '%d')
    end)
    Toggle('rapid', 'Rapid', 'p_rapid')
    Popup('p_rapid', 'Rapid', function() SliderRow('rapidSpeed', 'Скорость', 1, 100, '%d') end)
    Toggle('blockWeather', 'Block Server Weather')
    Toggle('metkatp', 'MetkaTP')
    Toggle('antimask', 'Anti-Mask')
    Toggle('antifreeze', 'Anti-Freeze')
    Toggle('anticaptcha', 'Anti-Captcha')
    imgui.PushStyleColor(imgui.Col.Button, V4(ACC.r, ACC.g, ACC.b, 1))
    imgui.PushStyleColor(imgui.Col.ButtonHovered, V4(ACC.r, ACC.g, ACC.b, 0.85))
    imgui.PushStyleColor(imgui.Col.ButtonActive, V4(ACC.r, ACC.g, ACC.b, 0.65))
    imgui.PushStyleColor(imgui.Col.Text, V4(ACC.on[1], ACC.on[2], ACC.on[3], 1))
    if imgui.Button('Reconnect', V2(imgui.GetContentRegionAvail().x, imgui.GetTextLineHeight() + P(18))) then pcall(OX.rec) end
    imgui.PopStyleColor(4)
    imgui.Dummy(V2(0, P(6)))
end

function OX.scrollBody(id, h, fn)
    imgui.BeginChild(id, V2(0, P(h)), false)
    pcall(fn)
    if imgui.IsWindowHovered() and imgui.IsMouseDragging(0, 8) and not SLIDER_ACT then
        imgui.SetScrollY(imgui.GetScrollY() - imgui.GetIO().MouseDelta.y)
    end
    imgui.EndChild()
end

local function secGun()
    Toggle('bulletTracer', 'Bullet Tracer', 'p_bt')
    Popup('p_bt', 'Bullet Tracer', function()
        ColorPick('bulletTracer')
        SliderRow('btTime', 'Время жизни, с', 1, 10, '%d')
        SliderRow('btWidth', 'Толщина', 1, 8, '%d')
    end)
    Toggle('silentaim', 'SilentAim', 'p_sa')
    Popup('p_sa', 'SilentAim', function()
        OX.scrollBody('##sapop', 430, function()
            SliderRow('saFov', 'Радиус круга (FOV)', 1, 180, '%d')
            Toggle('saUseWeaponDist', 'Дистанция по оружию')
            if not T.saUseWeaponDist[0] then SliderRow('saDistance', 'Дистанция до цели', 1, 1000, '%d') end
            SliderRow('saOffX', 'Смещение FOV по X', -200, 200, '%d')
            SliderRow('saOffY', 'Смещение FOV по Y', -200, 200, '%d')
            SliderRow('saChance', 'Шанс попадания, %', 1, 100, '%d')
            Toggle('saWallCheck', 'Не стрелять через стены')
            Toggle('saIgnoreCars', 'Игнорировать автомобили')
            Toggle('saIgnoreObj', 'Игнорировать объекты')
            Toggle('saHead', 'Целиться в голову')
            Toggle('saLine', 'Показывать линию до цели')
            Toggle('saCircle', 'Показывать круг FOV')
            if T.saCircle[0] then Toggle('saFpsCircle', 'Лёгкий круг (меньше нагрузка)') end
            Toggle('saPrintString', 'Текст при выстреле')
            Toggle('saMisses', 'Промахи')
            if T.saMisses[0] then SliderRow('saMissRatio', 'Шанс промаха, %', 1, 100, '%d') end
            Toggle('saRemoveAmmo', 'Убирать патрон при выстреле')
            Toggle('saDouble', 'Двойной урон')
            if T.saDouble[0] then Toggle('saTriple', 'Тройной урон') end
        end)
    end)
    Toggle('aimbot', 'AimBot', 'p_ab')
    Popup('p_ab', 'AimBot', function()
        SliderRow('abFov', 'FOV', 1, 180, '%d')
        SliderRow('abRange', 'Дальность', 10, 300, '%d')
        SliderRow('abSmooth', 'Плавность', 0, 95, '%d')
        Toggle('abWallCheck', 'Не наводиться через стены')
        local names = {}
        if T.abPHead[0] then names[#names + 1] = 'Голова' end
        if T.abPChest[0] then names[#names + 1] = 'Грудь' end
        if T.abPStomach[0] then names[#names + 1] = 'Живот' end
        if T.abPArms[0] then names[#names + 1] = 'Руки' end
        if T.abPLegs[0] then names[#names + 1] = 'Ноги' end
        Section('Части тела')
        OX.BodyPicker()
        imgui.TextDisabled('Выбрано: ' .. (#names > 0 and table.concat(names, ', ') or 'ничего'))
        Toggle('abAlways', 'Всегда (без удержания атаки)')
        imgui.TextDisabled('По умолчанию работает при зажатой кнопке атаки')
    end)
    Toggle('wallbang', 'Wallbang', 'p_wb')
    Popup('p_wb', 'Wallbang', function()
        SliderRow('wbRange', 'Дальность', 10, 300, '%d')
        imgui.TextDisabled('Цель берётся в круге FOV SilentAim. Если между вами стена — урон засчитывается игроку, на которого наведён прицел.')
    end)
    Toggle('rapid', 'Rapid', 'p_rapid')
    Popup('p_rapid', 'Rapid', function() SliderRow('rapidSpeed', 'Скорость', 1, 100, '%d') end)
    Toggle('autoPlusC', 'Auto +C')
    Toggle('autoScroll', 'AutoScroll', 'p_ascroll')
    Popup('p_ascroll', 'AutoScroll', function()
        SliderRow('asAmmo', 'Патронов в обойме для скролла', 1, 100, '%d')
        SliderRow('asDelay', 'Задержка скролла, мс', 1, 1000, '%d')
    end)
    Toggle('noReload', 'No Reload')
    Toggle('antiFall', 'Anti-Fall')
    Toggle('fakeSkills', 'Fake Skills')
    imgui.Dummy(V2(0, P(6)))
end

local function secCamera()
    Toggle('cameraFov', 'FOV', 'p_camera_fov')
    Popup('p_camera_fov', 'FOV settings', function()
        SliderRow('cameraFovValue', 'Camera FOV', 50, 130, '%d')
    end)
    Toggle('freeCam', 'Free Cam', 'p_freecam')
    Popup('p_freecam', 'Free Cam settings', function()
        SliderRow('freeCamSpeed', 'Скорость камеры', 1, 200, '%d%%')
        SliderRow('camSens', 'Чувствительность поворота', 1, 60, '%d')
        SliderRow('camSmooth', 'Плавность поворота', 0, 95, '%d%%')
        imgui.TextDisabled('Свайп пальцем по правой части экрана — поворот камеры')
        Toggle('camHideHud', 'Скрывать HUD в режиме камеры')
        Toggle('camHideNicks', 'Скрывать ники в режиме камеры')
        Toggle('camBubbles', 'Видеть текст над головой (дальность)')
        imgui.TextDisabled('Джойстик — движение (плавное), стрелки up/down — высота')
        imgui.TextDisabled('Стрелки по бокам — поворот, + / - — скорость')
        imgui.TextDisabled('Кнопка X (отмена) — выход из камеры')
    end)
    imgui.Dummy(V2(0, P(6)))
end

OSA.sec = function()
    Toggle('autoDrugs', 'Auto Drugs', 'p_adrugs')
    Popup('p_adrugs', 'Auto Drugs', function() SliderRow('drugsCount', 'Количество', 1, 30, '%d') end)
    Toggle('autoLock', 'Auto Lock Car')
    Toggle('autoFill', 'Auto Fill', 'p_afill')
    Popup('p_afill', 'Auto Fill', function() SliderRow('fillTo', 'Заправлять до (л)', 1, 200, '%d') end)
end

local function secCharacter()
    Toggle('speedhack', 'Fast Walk', 'p_speed')
    Popup('p_speed', 'Fast Walk', function() SliderRow('speedVal', 'Скорость', 1, 100, '%d') end)
    Toggle('jumphack', 'Mega Jump', 'p_jump')
    Popup('p_jump', 'Mega Jump', function() SliderRow('jumpVal', 'Высота прыжка', 1, 100, '%d') end)
    Toggle('infOxygen', 'Infinite Oxygen')
    Toggle('airbrake', 'AirBrake', 'p_air')
    Popup('p_air', 'AirBrake', function()
        SliderRow('airSpeedVal', 'Скорость (x0.01)', 10, 350, '%d')
        imgui.TextDisabled('Кнопки внизу экрана: ВКЛ/ВЫКЛ, скорость -/+, подъём/спуск')
        OX.MBSettings('ab')
    end)
    Toggle('antiCol', 'Anti-Collision')
    Toggle('animCancel', 'Виджет сбива', 'p_sb')
    Popup('p_sb', 'Виджет сбива', function() OX.MBSettings('sb') end)
    Toggle('animSpeed', 'Скорость анимаций', 'p_animspeed')
    Popup('p_animspeed', 'Скорость анимаций', function() SliderRow('animSpeedVal', 'Множитель', 1, 10, '%d') end)
    GearRow('Время и погода', 'p_tw')
    Popup('p_tw', 'Время и погода', function()
        Toggle('twOn', 'Применять время и погоду')
        SliderRow('gameTime', 'Время (час)', 0, 23, '%d')
        SliderRow('gameWeather', 'ID погоды', 0, 45, '%d')
    end)
    GearRow('Skinchanger', 'p_skin')
    Popup('p_skin', 'Skinchanger', function() OX.SkinUI() end, 520)

    Toggle('blockWeather', 'Block Server Weather')
    Toggle('metkatp', 'MetkaTP')
    Toggle('antimask', 'Anti-Mask')
    Toggle('antifreeze', 'Anti-Freeze')
    Toggle('anticaptcha', 'Anti-Captcha')
    Toggle('clickWarp', 'ClickWarp', 'p_cw')
    Popup('p_cw', 'ClickWarp', function()
        Toggle('cwConfirm', 'Подтверждение телепорта')
        OX.MBSettings('cw')
    end)
    Toggle('customRun', 'Бег', 'p_customrun')
    Popup('p_customrun', 'Бег', function()
        Toggle('autoRun', 'Автобег')
        Toggle('infRun', 'Бесконечный бег')
    end)
    imgui.PushStyleColor(imgui.Col.Button, V4(ACC.r, ACC.g, ACC.b, 1))
    imgui.PushStyleColor(imgui.Col.ButtonHovered, V4(ACC.r, ACC.g, ACC.b, 0.85))
    imgui.PushStyleColor(imgui.Col.ButtonActive, V4(ACC.r, ACC.g, ACC.b, 0.65))
    imgui.PushStyleColor(imgui.Col.Text, V4(ACC.on[1], ACC.on[2], ACC.on[3], 1))
    if imgui.Button('Reconnect', V2(imgui.GetContentRegionAvail().x, imgui.GetTextLineHeight() + P(18))) then pcall(OX.rec) end
    imgui.PopStyleColor(4)
    imgui.Dummy(V2(0, P(6)))
end

local function colorToggle(id, title)
    Toggle(id, title, 'p_' .. id)
    Popup('p_' .. id, title .. ' — цвет', function() ColorPick(id) end)
end

local function secEspPlayers()
    colorToggle('espPBox', 'Box')
    colorToggle('espPSkel', 'Skeleton')
    colorToggle('espPNick', 'Nick & HP/Armour')
    colorToggle('espPTrace', 'Tracers')
    colorToggle('espPDist', 'Distance')
    Toggle('defaultWH', 'Default WH', 'p_dwh')
    Popup('p_dwh', 'Default WH', function()
        SliderRow('whDist', 'Дальность прорисовки ников', 50, 20000, '%d')
        SliderRow('whSize', 'Размер ников', 8, 140, '%d')
    end)
    imgui.Dummy(V2(0, P(6)))
end

local function secEspCars()
    colorToggle('espCBox', 'Box')
    colorToggle('espCDist', 'Distance')
    Toggle('espCStatus', 'Status (Lock / Unlock)')
    colorToggle('espCName', 'Name Car')
    imgui.Dummy(V2(0, P(6)))
end

local function secCar()
    Toggle('carGod', 'GM Car')
    Toggle('gmWheels', 'GM Wheels')
    Toggle('carFuel', 'Drive Without Fuel / Engine Off')
    Toggle('carFastExit', 'Fast Exit')
    Toggle('carTurn180', '180 Degree Turn', 'p_turn')
    Popup('p_turn', '180 Degree Turn', function() OX.MBSettings('turn') end)
    Toggle('infNitro', 'Infinity Nitro')
    Toggle('waterRide', 'Riding on Water')
    Toggle('carFly', 'CarFly', 'p_fly')
    Popup('p_fly', 'CarFly', function() OX.MBSettings('fly') end)
    Toggle('carNoBike', 'NoBike')
    Toggle('carFastBrake', 'Fast Brake')
    Toggle('antiCarskill', 'Anti-Carskill')
    Toggle('carAutoFlip', 'Auto Flip')
    Toggle('carSpeedhack', 'SpeedHack', 'p_carspeed')
    Popup('p_carspeed', 'Car SpeedHack', function()
        SliderRow('carSpeed', 'Скорость', 1, 600, '%d')
        SliderRow('carAccel', 'Ускорение', 1, 100, '%d')
    end)
    imgui.Dummy(V2(0, P(6)))
end

local function secCarTrailer()
    Toggle('attachTrailer', 'Attach Trailer')
    SliderRow('trailerRadius', 'Радиус выбора', 40, 500, '%d')
    Toggle('atrBox', 'Показывать рамку')
    imgui.TextDisabled('Наведите рамку на прицеп и нажмите кнопку «Прицепить / Отцепить» внизу экрана.')
    OX.MBSettings('atr')
    imgui.Dummy(V2(0, P(6)))
end

local function secEspRender()
    Toggle('renderRuda', 'Руда')
    Toggle('renderDeer', 'Олень')
    Toggle('renderHighTree', 'Дерево высшего качества')
    Toggle('renderGift', 'Подарки')
    Toggle('renderStash', 'Клад')
    Toggle('renderApple', 'Яблочные деревья')
    Toggle('renderPlum', 'Сливовые деревья')
    Toggle('renderCoconut', 'Кокосы')
    Toggle('renderTrash', 'Мусор')
    Toggle('renderGraffiti', 'Граффити')
    imgui.Dummy(V2(0, P(6)))
end

local function secChat()
    Toggle('streamChat', 'Stream Chat', 'p_sc')
    Popup('p_sc', 'Stream Chat', function()
        OX.scrollBody('##scpop', 430, function()
            Toggle('scDist', 'Показывать дистанцию')
            SliderRow('scX', 'Позиция X', 0, 95, '%d%%')
            SliderRow('scY', 'Позиция Y', 0, 95, '%d%%')
            SliderRow('scW', 'Ширина', 150, 900, '%d')
            SliderRow('scLines', 'Длина (строк)', 2, 30, '%d')
            SliderRow('scFont', 'Размер текста', 8, 40, '%d')
            SliderRow('scSpacing', 'Межстрочный интервал', 0, 20, '%d')
            SliderRow('scAlpha', 'Непрозрачность текста', 10, 100, '%d%%')
            imgui.TextDisabled('Шрифт:')
            ButtonGrid('scfont', OSA.FONTS, 2, function(i) return T.scFontIdx[0] == i end, function(i) T.scFontIdx[0] = i end)
            Toggle('scBold', 'Жирный')
            Toggle('scItalic', 'Курсив')
            Toggle('scBorder', 'Обводка текста')
            Toggle('scShadow', 'Тень текста')
        end)
    end)
    Toggle('spammer', 'Spammer', 'p_spam')
    Popup('p_spam', 'Spammer', function()
        InputRow('spamText', 'Текст сообщения')
        SliderRow('spamDelay', 'Задержка (мс)', 200, 10000, '%d')
        Toggle('spamInf', 'Бесконечно')
        IntRow('spamCount', 'Сколько раз отправить (цифрами)', 1, 100000)
        imgui.TextDisabled(('Отправлено: %d'):format(spamSent))
    end)
    local w = imgui.GetContentRegionAvail().x
    if imgui.Button('Logger — открыть лог чата', V2(w, imgui.GetTextLineHeight() + P(20))) then
        imgui.OpenPopup('p_log')
    end
    Popup('p_log', 'Logger', LogBody, 760)
    imgui.Dummy(V2(0, P(6)))
end

local secBotMine, secBotFarm, secBotLih, secBotBus, secBotTsr, secBotZavod

local function __botSection()
local BOT = { cur = 1, rt = nil, ore = {}, arr = {}, jumpAt = 0, ore_busy = false,
              hay = 0, mv = false, tx = 0, ty = 0, tz = 0, farmOn = false }
for _, k in ipairs({ 'botMine', 'botMineNoCol', 'botMineEsp', 'botMineStopDlg', 'botFarm', 'botFarmCaptcha', 'botFarmEsp' }) do
    T[k] = imgui.new.bool(false)
end
BOT.routeA = {
{478.113,875.681,-30.237},{479.266,875.782,-30.353},{480.428,875.651,-30.453},{481.136,874.713,-30.490},{481.659,873.663,-30.507},{482.198,872.558,-30.525},
{482.740,871.487,-30.543},{483.294,870.437,-30.564},{483.886,869.352,-30.598},{484.461,868.316,-30.713},{485.053,867.260,-30.645},{485.636,866.230,-30.494},
{486.236,865.193,-30.343},{486.858,864.142,-30.191},{487.481,863.120,-30.081},{488.111,862.112,-30.051},{488.813,861.068,-30.019},{489.895,860.597,-29.994},
{490.893,859.942,-29.966},{491.696,859.105,-29.937},{492.367,858.134,-29.907},{493.045,857.054,-29.874},{493.824,856.171,-29.844},{494.613,855.292,-29.815},
{495.378,854.406,-29.818},{496.112,853.498,-29.837},{496.533,852.363,-29.862},{496.953,851.310,-29.885},{497.482,850.281,-29.908},{498.062,849.219,-29.792},
{498.762,848.294,-29.653},{499.771,847.704,-29.585},{500.822,847.079,-29.512},{501.699,846.261,-29.424},{502.544,845.381,-29.358},{503.365,844.497,-29.290},
{504.110,843.694,-29.228},{504.993,842.741,-29.155},{505.784,841.815,-28.919},{506.481,840.812,-28.627},{507.165,839.860,-28.352},{507.986,838.898,-28.086},
{508.748,837.878,-27.743},{509.263,836.975,-27.297},{509.865,835.966,-26.911},{510.613,834.932,-26.622},{511.444,833.973,-26.359},{512.333,833.085,-26.118},
{513.341,832.348,-25.927},{514.388,831.631,-25.801},{515.413,830.834,-25.758},{516.173,829.871,-25.655},{516.864,828.758,-25.565},{517.366,827.608,-25.508},
{517.332,826.356,-25.379},{517.303,825.044,-25.244},{517.867,823.891,-25.194},{518.486,822.757,-25.152},{519.009,821.649,-25.102},{518.933,820.385,-24.967},
{518.652,819.186,-24.814},{518.455,817.932,-24.666},{517.796,816.872,-24.483},{516.879,816.111,-24.274},{515.882,815.230,-24.102},{515.120,814.207,-24.012},
{514.473,813.295,-23.548},{513.792,812.270,-23.338},{513.315,811.188,-23.172},{512.772,810.040,-22.992},{512.004,809.035,-22.806},{511.140,808.142,-22.628},
{510.110,807.427,-22.449},{509.117,806.820,-22.283},{508.082,806.090,-22.102},{507.144,805.348,-21.945},{506.160,804.659,-21.945},{505.079,803.973,-21.945},
{504.438,802.972,-21.945},{504.763,801.757,-21.945},{505.443,800.788,-21.945},{506.182,799.820,-21.945},{507.202,799.013,-21.945},{508.334,798.664,-21.945},
{509.567,798.405,-21.945},{510.843,798.544,-21.945},{512.083,798.660,-21.945},{513.336,798.654,-21.992},{514.493,798.299,-22.084},{515.311,797.439,-21.895},
{516.261,796.724,-21.846},{517.461,796.426,-21.805},{518.681,796.556,-21.779},{519.849,796.387,-21.744},{520.962,796.059,-21.705},{522.160,795.736,-21.649},
{523.317,795.410,-21.545},{524.483,795.052,-21.432},{525.446,794.477,-21.277},{526.302,793.653,-21.069},{527.224,792.845,-20.906},{528.186,792.120,-20.860},
{529.128,791.435,-20.814},{530.163,790.707,-20.762},{531.169,790.032,-20.666},{532.233,789.341,-20.538},{533.250,788.714,-20.412},{534.310,788.115,-20.281},
{535.429,787.499,-20.144},{536.489,786.953,-20.016},{537.582,786.466,-19.885},{538.703,785.940,-19.751},{539.756,785.378,-19.623},{540.807,784.814,-19.494},
{541.833,784.300,-19.370},{543.044,784.345,-19.244},{544.272,784.502,-19.118},{545.282,785.198,-19.033},{545.539,786.389,-19.042},{545.460,787.650,-19.088},
{545.096,788.840,-19.300},{544.706,789.982,-19.586},{544.575,791.197,-19.880},{544.887,792.494,-20.130},{545.221,793.658,-20.338},{545.167,794.518,-21.311},
{545.332,795.234,-22.456},{546.117,795.790,-23.552},{547.208,796.141,-24.124},{548.318,796.402,-24.524},{549.567,796.609,-24.954},{550.734,796.756,-25.345},
{551.869,796.872,-25.719},{553.140,796.960,-26.128},{554.288,797.019,-26.492},{555.547,797.071,-26.833},{556.765,797.111,-27.142},{557.978,797.148,-27.450},
{559.283,797.232,-27.782},{560.465,797.732,-28.088},{561.744,798.013,-28.094},{562.959,797.842,-28.056},{564.145,797.545,-28.154},{565.369,797.223,-28.255},
{566.601,796.920,-28.357},{567.944,796.676,-28.465},{569.201,796.494,-28.566},{570.478,796.302,-28.668},{571.812,796.093,-28.775},{573.023,796.412,-28.859},
{574.223,796.718,-28.942},{575.412,796.808,-29.030},{576.726,796.857,-29.129},{578.061,796.883,-29.283},{579.249,796.880,-29.442},{580.533,796.855,-29.615},
{581.708,796.729,-29.777},{582.993,796.412,-29.962},{584.197,796.114,-30.122},{585.427,795.832,-30.265},{586.716,795.537,-30.416},{587.934,795.252,-30.559},
{589.153,794.923,-30.702},{590.367,794.535,-30.845},{591.540,794.159,-30.982},{592.769,793.789,-31.127},{593.925,793.444,-31.263},{595.105,793.080,-31.401},
{596.357,792.657,-31.549},{597.474,792.262,-31.680},{598.728,791.804,-31.828},{599.871,791.385,-31.963},{600.980,790.971,-32.071},{602.144,790.491,-32.072},
{603.275,790.065,-32.073},{604.531,789.678,-32.073},{605.741,789.312,-32.074},{606.893,788.963,-32.074},{608.155,788.581,-32.074},{609.286,788.239,-32.074},
{610.464,787.882,-32.073},{611.618,787.542,-32.073},{612.779,787.220,-32.072},{613.987,786.888,-32.072},{615.125,786.576,-32.071},{616.370,786.234,-32.070},
{617.598,785.886,-32.070},{618.800,785.508,-32.069},{620.042,785.256,-32.008},{621.243,785.138,-31.903},{622.433,785.030,-31.800},{623.652,784.919,-31.694},
{624.861,784.810,-31.589},{626.142,784.694,-31.477},{627.387,784.532,-31.369},{628.539,784.256,-31.273},{629.761,784.011,-31.183},{630.963,783.925,-31.093},
{632.208,783.901,-30.998},{633.374,783.884,-30.910},{634.567,783.702,-30.822},{635.691,783.118,-30.745},{636.797,782.671,-30.668},{637.973,782.403,-30.582},
{639.189,782.189,-30.493},{640.469,782.034,-30.398},{641.704,781.933,-30.305},{642.880,781.859,-30.226},{644.081,782.036,-30.226},{645.213,782.446,-30.225},
{646.378,782.689,-30.224},{647.600,782.898,-30.223},{648.858,783.111,-30.223},{650.137,783.336,-30.223},{651.398,783.578,-30.223},{652.658,783.776,-30.223},
{653.977,783.830,-30.223},{655.206,784.036,-30.223},{656.468,784.302,-30.223},{657.634,784.549,-30.222},{658.839,784.821,-30.222},{660.107,785.186,-30.222},
{661.314,785.556,-30.222},{662.554,785.957,-30.221},{663.709,786.253,-30.221},{664.917,786.312,-30.223},{666.224,786.382,-30.224},{667.482,786.495,-30.225},
{668.759,786.662,-30.226},{669.954,786.871,-30.227},{670.952,787.106,-30.228},{672.225,787.456,-30.228},{673.442,787.802,-30.230},{674.630,788.169,-30.233},
{675.841,788.619,-30.235},{676.983,789.082,-30.235},{678.145,789.581,-30.234},{679.282,790.110,-30.234},{680.386,790.676,-30.233},{681.484,791.322,-30.233},
{682.517,791.983,-30.232},{683.601,792.700,-30.231},{684.622,793.380,-30.230},{685.747,793.826,-30.230},{687.007,794.208,-30.232},{688.080,794.631,-30.234},
{689.132,795.229,-30.235},{690.159,795.851,-30.235},{691.184,796.497,-30.234},{692.082,797.337,-30.234},{692.666,798.354,-30.232},{693.194,799.378,-30.230},
{693.788,800.522,-30.228},{694.374,801.588,-30.226},{695.013,802.727,-30.144},{695.623,803.797,-29.898},{696.257,804.862,-29.849},{696.829,806.032,-29.831},
{697.407,807.006,-29.821},{698.173,808.063,-29.819},{698.918,809.104,-29.816},{699.566,810.113,-29.808},{700.213,811.211,-29.794},{700.898,812.243,-29.787},
{701.614,813.265,-29.783},{702.271,814.252,-29.777},{702.918,815.319,-29.951},{703.542,816.365,-30.222},{704.175,817.394,-30.222},{704.809,818.451,-30.223},
{705.370,819.580,-30.223},{705.944,820.692,-30.224},{706.640,821.797,-30.225},{707.318,822.826,-30.226},{708.003,823.861,-30.227},{708.676,824.907,-30.228},
{709.309,826.004,-30.229},{709.930,827.146,-30.229},{710.557,828.211,-30.230},{711.338,829.198,-30.231},{712.064,830.124,-30.232},{712.749,831.124,-30.233},
{713.352,832.177,-30.234},{713.862,833.230,-30.234},{714.361,834.326,-30.235},{714.848,835.462,-30.235},{715.265,836.554,-30.235},{715.448,837.754,-30.235},
{715.652,838.914,-30.234},{715.957,840.063,-30.235},{716.296,841.263,-30.235},{716.540,842.392,-30.236},{716.603,843.585,-30.236},{716.613,844.801,-30.236},
{716.619,845.992,-30.235},{716.616,847.219,-30.234},{716.586,848.408,-30.234},{716.539,849.568,-30.233},{716.488,850.803,-30.231},{716.465,851.970,-30.231},
{716.464,853.160,-30.230},{716.517,854.360,-30.229},{716.689,855.529,-30.229},{716.714,856.769,-30.228},{716.427,857.925,-30.083},{716.134,859.046,-29.870},
{715.867,860.221,-29.645},{715.649,861.358,-29.426},{715.465,862.525,-29.199},{715.327,863.666,-28.975},{715.296,864.799,-28.749},{715.308,866.022,-28.503},
{715.321,867.175,-28.270},{715.332,868.321,-28.040},{715.319,869.496,-27.804},{715.288,870.663,-27.774},{715.253,871.920,-27.749},{715.221,873.082,-27.727},
{715.162,874.283,-27.708},{715.048,875.499,-27.696},{714.901,876.691,-27.676},{714.733,877.827,-27.658},{714.513,879.024,-27.531},{714.215,880.157,-27.400},
{713.869,881.312,-27.272},{713.813,882.468,-27.184},{713.858,883.622,-27.165},{713.883,884.851,-27.147},{713.823,886.030,-27.140},{713.643,887.210,-27.147},
{713.340,888.385,-27.170},{712.908,889.517,-27.210},{712.361,890.624,-27.271},{711.770,891.689,-27.353},{711.214,892.701,-27.433},{710.611,893.860,-27.541},
{710.042,894.964,-27.655},{709.464,896.085,-27.947},{708.928,897.126,-28.218},{708.391,898.167,-28.490},{707.804,899.305,-28.786},{707.270,900.342,-29.141},
{706.715,901.426,-29.527},{706.361,902.514,-29.906},{706.046,903.628,-30.292},{705.645,904.810,-30.615},{705.197,905.908,-30.575},{704.618,907.057,-30.538},
{704.013,908.167,-30.508},{703.432,909.288,-30.496},{702.892,910.458,-30.481},{702.396,911.554,-30.466},{701.812,912.683,-30.454},{701.164,913.691,-30.451},
{700.482,914.690,-30.458},{699.779,915.758,-30.438},{699.152,916.761,-30.400},{698.522,917.796,-30.361},{697.876,918.895,-30.319},{697.251,919.947,-30.280},
{696.551,921.023,-30.240},{695.891,922.012,-30.217},{695.334,923.069,-30.215},{694.874,924.239,-30.214},{694.359,925.338,-30.212},{693.800,926.414,-30.211},
{693.206,927.415,-30.212},{692.456,928.416,-30.212},{691.550,929.362,-30.210},{690.683,930.183,-30.209},{689.755,931.006,-30.207},{688.815,931.733,-30.205},
{687.805,932.447,-30.202},{686.767,933.057,-30.199},{685.666,933.451,-30.195},{684.620,933.935,-30.191},{683.525,934.557,-30.189},{682.461,935.183,-30.191},
{681.443,935.818,-30.193},{680.406,936.471,-30.195},{679.353,937.134,-30.197},{678.287,937.805,-30.200},{677.265,938.444,-30.202},{676.162,939.120,-30.204},
{675.159,939.720,-30.335},{674.139,940.317,-30.668},{673.076,940.917,-31.007},{671.995,941.455,-31.330},{670.853,941.889,-31.628},{669.739,942.269,-31.905},
{668.569,942.695,-32.205},{667.373,943.158,-32.602},{666.279,943.561,-32.969},{665.103,943.909,-33.314},{663.866,944.233,-33.676},{662.626,944.536,-34.040},
{661.421,944.982,-34.394},{660.416,945.547,-34.690},{659.244,946.145,-34.992},{658.150,946.524,-34.982},{656.899,946.785,-34.985},{655.561,947.043,-34.990},
{654.380,947.271,-34.995},{653.087,947.560,-34.997},{651.963,947.997,-34.983},{650.806,948.491,-34.940},{649.547,948.898,-34.903},{648.268,949.021,-34.888},
{646.957,949.142,-34.874},{645.764,949.291,-34.857},{644.544,949.484,-34.836},{643.249,949.804,-34.804},{642.035,950.035,-34.827},{640.738,950.194,-34.881},
{639.484,950.311,-34.932},{638.173,950.425,-34.974},{636.892,950.667,-34.994},{635.752,951.151,-34.988},{634.685,951.847,-34.961},{633.465,952.147,-34.973},
{632.356,951.734,-35.035},{631.269,951.157,-35.119},{630.184,950.608,-35.200},{629.027,950.116,-35.273},{627.864,949.722,-35.333},{626.656,949.512,-35.369},
{625.266,949.718,-35.350},{623.994,949.985,-35.287},{622.760,950.128,-35.058},{621.543,950.218,-34.841},{620.320,950.283,-34.626},{618.979,950.286,-34.401},
{617.762,950.266,-34.201},{616.507,950.238,-33.995},{615.303,950.069,-33.820},{614.066,949.791,-33.657},{612.791,949.441,-33.498},{611.532,949.088,-33.342},
{610.253,948.658,-33.195},{609.136,948.287,-33.109},{607.913,948.187,-33.060},{606.731,948.179,-33.015},{605.560,948.186,-32.972},{604.303,948.200,-32.926},
{603.165,948.222,-32.884},{601.936,948.250,-32.839},{600.645,948.245,-32.687},{599.402,948.167,-32.523},{598.116,948.072,-32.354},{596.863,947.980,-32.189},
{595.680,947.893,-32.033},{594.433,947.843,-31.870},{593.249,947.874,-31.726},{592.004,947.944,-31.590},{590.752,947.963,-31.450},{589.505,947.904,-31.306},
{588.213,947.787,-31.154},{586.948,947.725,-31.008},{585.628,947.691,-30.857},{584.356,947.660,-30.810},{583.086,947.619,-30.786},{581.815,947.431,-30.757},
{580.618,947.198,-30.727},{579.395,946.948,-30.696},{578.198,946.667,-30.665},{576.885,946.363,-30.619},{575.632,946.156,-30.573},{574.380,946.157,-30.531},
{573.092,946.235,-30.491},{571.841,946.314,-30.451},{570.567,946.393,-30.411},{569.321,946.466,-30.371},{568.104,946.497,-30.332},{566.854,946.389,-30.288},
{565.571,946.254,-30.242},{564.384,946.119,-30.035},{563.169,945.979,-29.764},{561.982,945.859,-29.502},{560.776,945.785,-29.240},{559.571,945.727,-28.980},
{558.392,945.606,-28.719},{557.176,945.366,-28.438},{556.005,945.094,-28.153},{554.774,944.806,-27.854},{553.674,944.549,-27.587},{552.513,944.287,-27.306},
{551.296,944.032,-27.013},{550.115,943.788,-26.729},{548.941,943.572,-26.449},{547.762,943.450,-26.177},{546.540,943.322,-25.895},{545.378,943.131,-25.620},
{544.227,942.880,-25.343},{543.117,942.536,-25.065},{541.950,942.168,-24.772},{540.800,941.888,-24.492},{539.604,941.937,-24.232},{538.439,942.206,-24.052},
{537.191,942.311,-24.057},{535.938,942.062,-24.124},{534.757,941.649,-24.223},{533.448,941.507,-24.347},{532.225,941.780,-24.480},{531.207,942.435,-24.610},
{530.703,943.358,-24.011},{530.346,944.238,-23.282},{529.931,945.281,-22.869},{529.527,946.410,-22.843},{529.251,947.600,-22.783},{529.257,948.827,-22.660},
{529.305,949.999,-22.534},{529.382,951.240,-22.480},{529.508,952.443,-22.434},{529.666,953.711,-22.381},{529.289,954.918,-22.424},{528.495,955.838,-22.546},
{527.723,956.798,-22.664},{527.532,957.980,-22.674},{527.030,958.991,-22.743},{525.856,959.325,-22.944},{524.647,959.126,-23.161},{523.565,958.657,-23.362},
{522.971,957.576,-23.488},{522.558,956.417,-23.584},{522.133,955.374,-23.678},{521.606,954.235,-23.789},{521.065,953.204,-23.954},{520.302,952.224,-24.212},
{519.550,951.361,-24.456},{518.888,950.387,-24.692},{518.388,949.328,-24.902},{517.925,948.235,-25.100},{517.476,947.152,-25.285},{516.940,946.132,-25.480},
{516.346,945.175,-25.681},{515.559,944.261,-25.913},{514.752,943.489,-26.135},{513.924,942.654,-26.368},{513.216,941.729,-26.586},{512.587,940.770,-26.793},
{511.981,939.678,-27.008},{511.417,938.623,-27.184},{510.863,937.612,-27.309},{510.283,936.556,-27.440},{509.720,935.531,-27.567},{509.140,934.474,-27.773},
{508.603,933.496,-27.983},{507.984,932.484,-28.214},{507.136,931.661,-28.478},{506.293,930.913,-28.733},{505.539,930.060,-28.979},{504.853,929.041,-29.225},
{504.363,927.977,-29.433},{503.965,926.858,-29.432},{503.556,925.771,-29.428},{502.866,924.752,-29.402},{501.947,923.974,-29.353},{500.989,923.292,-29.299},
{500.050,922.616,-29.245},{499.093,921.827,-29.426},{498.411,920.949,-29.697},{497.943,919.832,-29.990},{497.588,918.707,-30.153},{497.185,917.583,-30.312},
{496.665,916.460,-30.463},{496.118,915.441,-30.594},{495.517,914.429,-30.720},{494.868,913.453,-30.836},{494.205,912.515,-30.846},{493.521,911.494,-30.792},
{492.945,910.447,-30.753},{492.448,909.357,-30.725},{491.993,908.214,-30.705},{491.594,907.121,-30.690},{491.241,905.961,-30.697},{490.957,904.816,-30.736},
{490.660,903.606,-30.777},{490.207,902.383,-30.805},{489.620,901.297,-30.813},{488.984,900.153,-30.820},{488.553,898.954,-30.848},{488.255,897.779,-30.888},
{487.949,896.505,-30.932},{487.645,895.351,-30.934},{487.392,894.111,-30.895},{487.322,892.831,-30.867},{487.160,891.536,-30.833},{486.909,890.270,-30.820},
{486.567,889.081,-30.804},{486.129,887.953,-30.782},{485.645,886.794,-30.757},{485.198,885.729,-30.734},
}
BOT.routeB = {
{477.345,877.502,-30.208},{478.474,877.664,-30.335},{479.478,878.326,-30.442},{480.163,879.274,-30.517},{480.821,880.302,-30.479},{481.436,881.321,-30.488},
{481.997,882.383,-30.536},{482.518,883.514,-30.581},{482.984,884.572,-30.606},{483.457,885.693,-30.630},{483.910,886.813,-30.653},{484.337,887.918,-30.675},
{484.761,889.080,-30.696},{485.164,890.206,-30.716},{485.556,891.321,-30.735},{485.914,892.520,-30.775},{486.033,893.706,-30.804},{485.871,894.907,-30.817},
{485.752,896.044,-30.759},{485.983,897.211,-30.715},{486.916,897.957,-30.757},{487.940,898.562,-30.815},{488.813,899.351,-30.850},{489.664,900.207,-30.878},
{490.461,901.074,-30.901},{491.238,901.989,-30.920},{491.990,902.923,-30.935},{492.708,903.865,-30.947},{493.407,904.839,-30.999},{494.035,905.814,-31.048},
{494.634,906.866,-31.089},{495.227,907.956,-31.129},{495.793,908.951,-31.168},{496.421,909.994,-31.214},{497.043,911.008,-31.260},{497.653,911.987,-31.285},
{498.283,912.999,-31.161},{498.911,913.973,-31.043},{499.650,914.881,-30.944},{500.393,915.771,-30.713},{501.102,916.692,-30.430},{501.765,917.690,-30.133},
{502.329,918.717,-29.839},{502.875,919.728,-29.550},{503.567,920.742,-29.553},{504.238,921.678,-29.580},{504.854,922.716,-29.600},{505.445,923.755,-29.592},
{506.031,924.762,-29.369},{506.775,925.768,-29.111},{507.479,926.717,-28.867},{508.156,927.665,-28.629},{508.858,928.653,-28.382},{509.544,929.617,-28.141},
{510.244,930.601,-27.895},{510.872,931.583,-27.664},{511.447,932.596,-27.443},{512.050,933.707,-27.206},{512.626,934.692,-27.046},{513.330,935.731,-26.892},
{513.981,936.699,-26.750},{514.589,937.717,-26.615},{515.031,938.891,-26.506},{515.456,940.063,-26.327},{515.830,941.177,-26.153},{516.207,942.331,-25.974},
{516.616,943.429,-25.795},{517.067,944.560,-25.605},{517.514,945.649,-25.419},{518.142,946.661,-25.208},{518.805,947.703,-24.975},{519.339,948.683,-24.765},
{519.806,949.772,-24.559},{520.214,950.847,-24.366},{520.576,951.993,-24.177},{520.906,953.152,-23.992},{521.644,953.988,-23.786},{522.793,954.216,-23.582},
{523.994,954.030,-23.375},{525.107,953.662,-23.187},{526.129,952.914,-23.021},{526.873,951.995,-22.906},{527.460,950.945,-22.829},{528.020,949.772,-22.828},
{528.575,948.601,-22.827},{529.154,947.440,-22.820},{529.716,946.342,-22.810},{530.345,945.226,-22.788},{531.174,944.449,-23.256},{532.090,943.920,-23.808},
{533.137,943.389,-24.383},{534.221,942.950,-24.333},{535.385,942.589,-24.201},{536.565,942.316,-24.072},{537.705,942.109,-24.054},{538.873,941.912,-24.068},
{540.095,941.724,-24.320},{541.222,941.606,-24.558},{542.476,941.525,-24.827},{543.636,941.516,-25.082},{544.785,941.553,-25.339},{546.087,941.450,-25.617},
{547.310,941.302,-25.872},{548.622,941.154,-26.148},{549.742,941.057,-26.386},{550.897,940.974,-26.633},{552.070,940.897,-26.884},{553.292,941.044,-27.159},
{554.432,941.198,-27.415},{555.580,941.005,-27.636},{556.759,940.792,-27.861},{557.953,940.798,-28.113},{559.090,940.893,-28.363},{560.255,940.674,-28.584},
{561.445,940.480,-28.814},{562.628,940.536,-29.069},{563.850,940.604,-29.333},{565.082,940.523,-29.584},{566.262,940.487,-29.828},{567.525,940.558,-30.102},
{568.680,940.801,-30.218},{569.893,941.270,-30.269},{571.029,941.499,-30.312},{572.235,941.640,-30.355},{573.387,942.137,-30.405},{574.383,942.754,-30.450},
{575.453,943.316,-30.490},{576.560,943.788,-30.527},{577.639,944.261,-30.564},{578.795,944.746,-30.603},{579.937,944.975,-30.631},{581.104,945.174,-30.659},
{582.311,945.242,-30.683},{583.534,945.217,-30.703},{584.771,945.185,-30.724},{585.981,945.227,-30.746},{587.160,945.334,-30.885},{588.362,945.378,-31.023},
{589.553,945.331,-31.155},{590.711,945.257,-31.302},{591.940,945.481,-31.468},{593.034,945.815,-31.621},{594.250,945.946,-31.783},{595.433,945.770,-31.930},
{596.576,945.722,-32.076},{597.836,945.730,-32.239},{599.009,945.805,-32.393},{600.196,946.044,-32.555},{601.349,946.330,-32.714},{602.524,946.579,-32.805},
{603.733,946.833,-32.858},{604.883,947.080,-32.909},{606.040,947.267,-32.959},{607.280,947.424,-33.010},{608.464,947.440,-33.086},{609.618,947.440,-33.279},
{610.784,947.503,-33.464},{611.959,947.563,-33.651},{613.176,947.582,-33.852},{614.364,947.547,-34.056},{615.541,947.460,-34.267},{616.763,947.600,-34.449},
{617.724,948.299,-34.501},{618.742,949.011,-34.560},{619.779,949.514,-34.655},{620.960,949.739,-34.818},{622.233,949.886,-35.008},{623.423,949.919,-35.202},
{624.648,949.865,-35.334},{625.835,949.922,-35.319},{626.983,950.021,-35.299},{628.182,950.347,-35.247},{629.339,950.654,-35.199},{630.474,950.866,-35.163},
{631.682,950.735,-35.157},{632.780,950.373,-35.153},{633.979,949.973,-35.150},{635.163,949.838,-35.123},{636.409,949.762,-35.089},{637.654,949.972,-35.030},
{638.822,949.888,-34.997},{639.973,949.541,-34.966},{641.108,949.144,-34.937},{642.260,948.738,-34.907},{643.556,948.781,-34.885},{644.720,948.910,-34.881},
{645.889,948.912,-34.886},{647.111,948.845,-34.898},{648.265,948.718,-34.912},{649.448,948.464,-34.937},{650.624,948.254,-34.958},{651.811,948.268,-34.962},
{653.081,948.339,-34.934},{654.266,948.366,-34.909},{655.457,948.275,-34.893},{656.636,948.093,-34.885},{657.795,947.814,-34.887},{658.994,947.498,-34.896},
{660.158,947.483,-34.847},{661.307,947.460,-34.669},{662.489,947.235,-34.464},{663.535,946.758,-34.133},{664.577,946.228,-33.795},{665.625,945.807,-33.474},
{666.731,945.547,-33.168},{667.871,945.232,-32.844},{668.924,944.745,-32.553},{669.785,943.961,-32.377},{670.746,943.176,-32.051},{671.714,942.580,-31.726},
{672.781,942.007,-31.394},{673.820,941.488,-31.084},{674.895,941.026,-30.786},{675.904,940.424,-30.453},{676.794,939.655,-30.265},{677.545,938.784,-30.205},
{678.433,937.954,-30.201},{679.380,937.237,-30.198},{680.401,936.521,-30.195},{681.292,935.813,-30.192},{682.135,935.006,-30.188},{683.018,934.111,-30.184},
{683.847,933.266,-30.184},{684.734,932.464,-30.186},{685.659,931.670,-30.188},{686.479,930.783,-30.189},{687.305,929.809,-30.189},{688.032,928.868,-30.190},
{688.695,927.841,-30.189},{689.177,926.704,-30.187},{689.674,925.628,-30.186},{690.361,924.561,-30.186},{691.120,923.627,-30.194},{691.970,922.770,-30.230},
{692.802,921.859,-30.260},{693.397,920.887,-30.297},{693.943,919.816,-30.339},{694.470,918.780,-30.380},{695.090,917.798,-30.416},{695.779,916.743,-30.455},
{696.277,915.703,-30.497},{696.718,914.637,-30.540},{697.132,913.450,-30.590},{697.632,912.370,-30.618},{698.206,911.267,-30.637},{698.712,910.170,-30.674},
{699.364,909.181,-30.697},{700.201,908.309,-30.703},{700.901,907.315,-30.724},{701.545,906.314,-30.748},{702.149,905.227,-30.779},{702.681,904.214,-30.631},
{703.403,903.233,-30.272},{704.013,902.238,-29.939},{704.404,901.160,-29.686},{704.969,900.057,-29.399},{705.560,899.056,-29.125},{706.167,898.034,-28.845},
{706.697,896.998,-28.576},{707.035,895.908,-28.330},{707.283,894.732,-28.084},{707.611,893.629,-27.990},{707.985,892.553,-27.918},{708.384,891.371,-27.840},
{708.757,890.269,-27.767},{709.246,889.108,-27.680},{709.677,887.976,-27.626},{710.060,886.798,-27.593},{710.475,885.595,-27.557},{710.872,884.504,-27.522},
{710.981,883.303,-27.592},{711.037,882.113,-27.670},{711.258,880.890,-27.722},{711.539,879.684,-27.865},{711.849,878.523,-27.999},{712.130,877.413,-28.066},
{712.412,876.207,-28.070},{712.675,875.062,-28.059},{712.943,873.895,-28.047},{713.198,872.779,-28.035},{713.399,871.594,-28.033},{713.438,870.359,-28.056},
{713.784,869.218,-28.031},{714.326,868.165,-28.113},{714.556,867.052,-28.327},{714.396,865.921,-28.561},{714.063,864.731,-28.814},{714.049,863.613,-29.039},
{714.183,862.480,-29.262},{714.126,861.261,-29.509},{713.951,860.102,-29.749},{713.879,858.908,-29.992},{713.974,857.742,-30.217},{714.227,856.583,-30.219},
{714.388,855.352,-30.220},{714.483,854.164,-30.221},{714.564,852.978,-30.223},{714.590,851.757,-30.224},{714.419,850.604,-30.224},{714.283,849.367,-30.224},
{714.315,848.151,-30.225},{714.292,847.056,-30.226},{714.051,845.820,-30.226},{713.757,844.621,-30.225},{713.817,843.391,-30.226},{714.020,842.202,-30.228},
{714.068,840.994,-30.229},{713.853,839.736,-30.229},{713.565,838.559,-30.229},{713.406,837.358,-30.230},{713.188,836.149,-30.230},{712.851,835.043,-30.230},
{712.288,833.876,-30.230},{711.718,832.840,-30.229},{711.338,831.719,-30.229},{711.097,830.494,-30.230},{711.099,829.285,-30.231},{710.960,828.112,-30.231},
{710.615,826.955,-30.231},{710.111,825.835,-30.231},{709.490,824.784,-30.230},{708.825,823.862,-30.229},{708.257,822.864,-30.229},{707.659,821.796,-30.228},
{707.208,820.714,-30.228},{706.849,819.550,-30.228},{706.431,818.424,-30.227},{705.922,817.327,-30.227},{705.365,816.210,-30.226},{704.828,815.076,-30.227},
{703.969,814.333,-29.903},{702.941,813.652,-29.863},{702.002,812.894,-29.835},{701.068,812.078,-29.810},{700.168,811.370,-29.781},{699.148,810.634,-29.745},
{698.364,809.634,-29.743},{697.595,808.791,-29.732},{696.601,808.022,-29.696},{695.479,807.594,-29.624},{694.355,807.096,-29.600},{693.331,806.390,-29.853},
{692.513,805.579,-30.091},{691.612,804.751,-30.216},{690.683,803.931,-30.216},{689.907,803.078,-30.217},{688.976,802.256,-30.218},{688.060,801.549,-30.219},
{687.088,800.931,-30.219},{685.944,800.556,-30.218},{684.939,799.894,-30.217},{683.869,799.154,-30.216},{682.828,798.590,-30.214},{681.675,798.180,-30.213},
{680.509,797.891,-30.213},{679.406,797.476,-30.213},{678.227,797.114,-30.213},{677.026,796.810,-30.212},{675.837,796.553,-30.212},{674.642,796.282,-30.211},
{673.471,795.975,-30.209},{672.349,795.661,-30.207},{671.130,795.365,-30.204},{669.979,795.113,-30.201},{668.755,794.781,-30.198},{667.641,794.392,-30.198},
{666.532,793.898,-30.199},{665.377,793.530,-30.198},{664.255,793.289,-30.198},{663.165,792.797,-30.198},{662.127,792.206,-30.200},{661.140,791.580,-30.201},
{659.977,791.059,-30.202},{658.803,790.863,-30.202},{657.563,790.663,-30.202},{656.361,790.332,-30.202},{655.203,789.985,-30.202},{653.977,789.776,-30.203},
{652.836,789.654,-30.202},{651.661,789.522,-30.202},{650.503,789.052,-30.203},{649.412,788.573,-30.205},{648.320,788.196,-30.206},{647.094,788.039,-30.206},
{645.944,787.994,-30.206},{644.744,788.097,-30.205},{643.597,788.101,-30.205},{642.295,787.963,-30.205},{641.055,787.776,-30.264},{639.815,787.580,-30.362},
{638.611,787.245,-30.459},{637.490,786.929,-30.549},{636.321,786.686,-30.642},{635.125,786.704,-30.733},{633.859,786.819,-30.827},{632.669,786.782,-30.919},
{631.428,786.620,-31.016},{630.272,786.513,-31.105},{628.965,786.433,-31.217},{627.823,786.195,-31.319},{626.620,786.143,-31.425},{625.354,786.154,-31.536},
{624.144,786.117,-31.642},{622.903,786.051,-31.751},{621.740,786.072,-31.853},{620.557,786.118,-31.956},{619.291,786.197,-32.066},{618.122,786.350,-32.068},
{616.987,786.538,-32.069},{615.827,786.757,-32.069},{614.620,786.971,-32.070},{613.400,787.012,-32.072},{612.217,786.954,-32.074},{610.992,786.962,-32.075},
{609.790,787.030,-32.077},{608.710,787.182,-32.078},{607.512,787.466,-32.079},{606.365,787.772,-32.079},{605.172,788.097,-32.079},{603.946,788.452,-32.078},
{602.806,788.802,-32.078},{601.665,789.208,-32.077},{600.499,789.648,-32.047},{599.399,790.056,-31.917},{598.243,790.371,-31.781},{597.118,790.747,-31.649},
{596.015,791.166,-31.519},{594.889,791.605,-31.386},{593.850,792.051,-31.263},{592.767,792.543,-31.135},{591.652,793.055,-31.003},{590.577,793.529,-30.875},
{589.450,794.004,-30.742},{588.383,794.399,-30.616},{587.290,794.754,-30.488},{586.090,795.159,-30.347},{585.028,795.564,-30.221},{583.885,795.961,-30.087},
{582.733,796.260,-29.933},{581.588,796.625,-29.765},{580.460,797.027,-29.598},{579.337,797.419,-29.431},{578.214,797.771,-29.267},{577.064,798.114,-29.122},
{575.943,798.288,-29.032},{574.729,798.420,-28.936},{573.618,798.688,-28.845},{572.446,799.006,-28.747},{571.170,799.113,-28.648},{570.017,799.048,-28.562},
{568.863,798.971,-28.476},{567.644,798.896,-28.385},{566.465,798.797,-28.298},{565.322,798.438,-28.220},{564.175,798.129,-28.141},{562.973,797.958,-28.061},
{561.717,797.798,-28.069},{560.582,797.692,-28.081},{559.450,797.679,-27.836},{558.273,797.752,-27.540},{557.160,797.896,-27.263},{556.046,798.257,-26.991},
{554.950,798.748,-26.727},{553.881,799.250,-26.470},{552.829,799.810,-26.219},{551.810,800.271,-25.974},{550.764,800.553,-25.717},{549.638,800.725,-25.437},
{548.519,800.462,-25.147},{547.447,800.026,-24.865},{546.354,799.721,-24.580},{545.192,799.967,-24.293},{544.021,800.339,-24.007},{542.931,800.678,-23.931},
{541.770,800.548,-23.847},{540.957,799.815,-23.387},{540.338,798.938,-22.911},{540.180,797.823,-22.389},{540.261,796.690,-22.136},{540.478,795.664,-21.567},
{541.151,794.775,-20.825},{541.961,793.937,-20.606},{542.824,793.091,-20.383},{543.663,792.286,-20.168},{544.527,791.492,-19.952},{545.437,790.682,-19.725},
{546.300,789.916,-19.509},{547.048,789.014,-19.266},{547.821,788.061,-19.010},{548.791,787.388,-18.813},{549.815,786.742,-18.620},{550.819,786.065,-18.473},
{551.771,785.359,-18.351},{552.747,784.569,-18.241},{553.654,783.893,-18.154},{554.686,783.247,-18.057},{555.694,782.622,-17.962},{556.538,781.809,-17.883},
{557.040,780.682,-17.835},{557.549,779.616,-17.787},{558.257,778.699,-17.720},{558.746,777.628,-17.673},{557.896,776.963,-17.752},{556.668,777.143,-17.867},
{555.561,777.530,-17.971},{554.512,778.079,-18.069},{553.409,778.683,-18.173},{552.419,779.231,-18.266},{551.338,779.758,-18.367},{550.219,780.274,-18.472},
{549.181,780.820,-18.575},{548.080,781.416,-18.688},{547.065,781.923,-18.791},{545.976,782.409,-18.901},{544.810,782.857,-19.019},{543.718,783.312,-19.141},
{542.612,783.847,-19.274},{541.490,784.060,-19.399},{540.298,784.068,-19.526},{539.113,784.196,-19.655},{537.983,784.536,-19.785},{536.929,784.996,-19.910},
{535.862,785.514,-20.038},{534.846,786.112,-20.164},{533.746,786.665,-20.297},{532.714,787.140,-20.421},{531.829,788.006,-20.540},{531.346,789.170,-20.627},
{531.217,790.351,-20.667},{530.807,791.408,-20.700},{529.798,792.158,-20.749},{528.752,792.627,-20.808},{527.630,793.151,-20.920},{526.532,793.393,-21.005},
{525.304,793.490,-21.060},{524.086,793.562,-21.109},{522.886,793.615,-21.182},{521.655,793.649,-21.265},{520.421,793.662,-21.349},{519.159,793.604,-21.436},
{517.844,793.662,-21.524},{516.631,793.618,-21.608},{515.350,793.562,-21.697},{514.142,793.611,-21.778},{512.956,793.654,-21.858},{511.610,793.518,-21.953},
{510.427,793.364,-22.007},{509.214,793.309,-22.005},{507.933,793.552,-21.994},{506.744,793.532,-21.995},{505.479,793.584,-21.996},{504.435,794.243,-21.984},
{503.820,795.241,-21.964},{503.230,796.408,-21.959},{503.309,797.590,-21.956},{503.655,798.786,-21.953},{504.526,799.671,-21.949},{505.658,800.302,-21.945},
{506.938,800.395,-21.945},{508.083,800.731,-21.945},{508.853,801.689,-21.945},{509.542,802.714,-21.950},{510.597,803.253,-22.116},{511.842,803.467,-22.273},
{513.029,803.664,-22.422},{514.215,804.012,-22.584},{515.342,804.372,-22.741},{516.512,804.644,-22.895},{517.766,804.838,-23.051},{518.919,804.581,-23.154},
{520.089,804.205,-23.248},{521.237,804.125,-23.367},{522.257,804.707,-23.533},{522.836,805.772,-23.695},{523.149,806.859,-23.837},{523.499,807.833,-24.313},
{523.852,808.874,-24.841},{523.438,809.948,-25.101},{522.835,811.020,-25.018},{522.322,812.029,-24.946},{521.838,813.173,-24.904},{521.195,814.269,-24.843},
{520.468,815.261,-24.764},{519.906,816.458,-24.718},{519.571,817.555,-24.758},{519.337,818.709,-24.846},{518.822,819.862,-24.902},{518.267,820.699,-24.921},
{517.636,821.651,-24.943},{517.084,822.817,-24.996},{516.583,823.857,-25.042},{515.924,824.899,-25.070},{515.187,825.836,-25.078},{514.392,826.725,-25.075},
{513.635,827.675,-25.082},{512.944,828.647,-25.099},{512.459,829.737,-25.235},{512.018,830.859,-25.435},{511.531,831.875,-25.727},{510.925,832.874,-26.010},
{510.202,833.816,-26.272},{509.480,834.708,-26.519},{508.681,835.621,-26.770},{507.915,836.471,-27.054},{507.137,837.285,-27.440},{506.444,838.267,-27.725},
{505.862,839.217,-28.008},{505.166,840.190,-28.289},{504.462,841.059,-28.533},{503.743,841.936,-28.778},{503.037,842.879,-29.048},{502.420,843.896,-29.149},
{501.792,844.953,-29.252},{501.206,845.947,-29.350},{500.648,846.970,-29.486},{500.087,848.049,-29.658},{499.283,848.854,-29.772},{498.250,849.375,-29.827},
{497.181,850.009,-29.901},{496.309,850.742,-29.898},{495.478,851.646,-29.879},{494.730,852.543,-29.860},{494.027,853.464,-29.840},{493.440,854.584,-29.817},
{492.926,855.674,-29.847},{492.187,856.654,-29.878},{491.368,857.605,-29.910},{490.565,858.504,-29.940},{489.907,859.506,-29.971},{489.106,860.319,-29.999},
{488.173,861.097,-30.029},{487.190,861.842,-30.058},{486.423,862.712,-30.088},{486.336,863.927,-30.114},{486.524,865.057,-30.344},{486.497,866.252,-30.582},
{486.102,867.425,-30.781},{485.916,868.440,-30.903},{485.750,869.637,-30.837},{485.268,870.797,-30.748},{484.715,871.841,-30.728},{484.142,872.910,-30.707},
{483.588,873.942,-30.686},{483.018,875.005,-30.664},{482.433,876.096,-30.642},
}
BOT.oreTex = { cs_rockdetail2 = 1, ab_flakeywall = 2, metalic128 = 3, Strip_Gold = 4, gold128 = 5 }
BOT.font = nil
pcall(function() BOT.font = renderCreateFont('Arial', 10, 5) end)
local function d8(s) return u8:decode(s) end
local S_ORE   = d8('Месторождение ресурсов')
local S_BUSH  = d8('Куст на ферме')
local S_BUSY  = d8('Собирает сено')
local S_STORE = d8('%[ Сдать сено %]')

if sampev then
    local prevMat = sampev.onSetObjectMaterial
    function sampev.onSetObjectMaterial(id, data)
        pcall(function()
            local o = sampGetObjectHandleBySampId(id)
            if doesObjectExist(o) and getObjectModel(o) == 3930 and BOT.oreTex[data.textureName] then
                BOT.ore[id] = BOT.oreTex[data.textureName]
            end
        end)
        if prevMat then return prevMat(id, data) end
    end
    local prevDel = sampev.onDestroyObject
    function sampev.onDestroyObject(id)
        BOT.ore[id] = nil
        if prevDel then return prevDel(id) end
    end
    local prevDlg = sampev.onShowDialog
    function sampev.onShowDialog(id, style, title, b1, b2, text)
        if T.botMineStopDlg[0] and T.botMine[0] and id == 15039 then
            T.botMine[0] = false
            msg('Шахта: бот остановлен (открыт диалог)')
        end
        if prevDlg then return prevDlg(id, style, title, b1, b2, text) end
    end
end

local function sendFrontendClick(interfaceid, id, subid, json)
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 63)
    raknetBitStreamWriteInt8(bs, interfaceid)
    raknetBitStreamWriteInt32(bs, id)
    raknetBitStreamWriteInt32(bs, subid)
    raknetBitStreamWriteInt32(bs, #json)
    raknetBitStreamWriteString(bs, json)
    raknetSendBitStreamEx(bs, 1, 10, 1)
    raknetDeleteBitStream(bs)
end

local function sendInterfaceLoaded(interfaceid, bool)
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 66)
    raknetBitStreamWriteInt8(bs, interfaceid)
    raknetBitStreamWriteBool(bs, bool)
    raknetSendBitStreamEx(bs, 1, 10, 1)
    raknetDeleteBitStream(bs)
end

local function mineCollect()
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 63)
    raknetBitStreamWriteInt8(bs, 8)
    raknetBitStreamWriteInt32(bs, 7)
    raknetBitStreamWriteInt32(bs, -1)
    raknetBitStreamWriteInt32(bs, 0)
    raknetBitStreamWriteString(bs, '')
    raknetSendBitStreamEx(bs, 1, 7, 1)
    raknetDeleteBitStream(bs)
end

local function setAllCollision(state)
    for _, v in ipairs(getAllChars()) do
        if doesCharExist(v) and v ~= PLAYER_PED then setCharCollision(v, state) end
    end
    for _, v in ipairs(getAllVehicles()) do
        if doesVehicleExist(v) then setCarCollision(v, state) end
    end
    for _, v in ipairs(getAllObjects()) do
        if doesObjectExist(v) then setObjectCollision(v, state) end
    end
end

local function normAng(a)
    while a > math.pi do a = a - 2 * math.pi end
    while a < -math.pi do a = a + 2 * math.pi end
    return a
end
local lastCam = 0.0
local function smoothCam(target)
    target = normAng(target)
    local diff = normAng(target - lastCam)
    if math.abs(diff) > 0.01745 then
        local step = diff * 0.1
        if math.abs(step) < 0.008726 then step = diff > 0 and 0.008726 or -0.008726 end
        lastCam = normAng(lastCam + step)
    else
        lastCam = target
    end
    setCameraPositionUnfixed(0, lastCam)
end

local function circle3d(x, y, z, radius, color)
    local ox, oy
    for rot = 0, 360, 6 do
        local r = math.rad(rot)
        local lx, ly = radius * math.cos(r) + x, radius * math.sin(r) + y
        local sx, sy = convert3DCoordsToScreen(lx, ly, z)
        if sx and ox and isPointOnScreen(lx, ly, z, 1) then renderDrawLine(sx, sy, ox, oy, 3, color) end
        ox, oy = sx, sy
    end
end

local function playerNear(x, y, z, radius)
    for i = 0, sampGetMaxPlayerId() do
        if sampIsPlayerConnected(i) then
            local ok, ped = sampGetCharHandleBySampPlayerId(i)
            if ok and ped ~= PLAYER_PED then
                local px, py, pz = getCharCoordinates(ped)
                if getDistanceBetweenCoords3d(px, py, pz, x, y, z) <= radius then return true end
            end
        end
    end
    return false
end

local function scanOre()
    BOT.arr = {}
    local mx, my, mz = getCharCoordinates(PLAYER_PED)
    for i = 0, 2048 do
        if sampIs3dTextDefined(i) then
            local text, _, x, y, z = sampGet3dTextInfoById(i)
            if text and text:find(S_ORE) then
                local dist = getDistanceBetweenCoords3d(mx, my, mz, x, y, z)
                if dist <= 50 then table.insert(BOT.arr, { p = { x, y, z }, d = dist }) end
            end
        end
    end
    table.sort(BOT.arr, function(a, b) return a.d < b.d end)
end

local function mineWaypoint()
    local rt = BOT.rt
    if not rt or #rt == 0 then return end
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    local wp = rt[BOT.wp or 1]
    local dist = getDistanceBetweenCoords3d(px, py, pz, wp[1], wp[2], wp[3])
    circle3d(wp[1], wp[2], wp[3] - 0.1, 1.5, 0xFF66CCFF)
    smoothCam(math.rad(getHeadingFromVector2d(wp[1] - px, wp[2] - py) - 90))
    setGameKeyState(1, -255)
    if dist <= 7 then
        BOT.wp = (BOT.wp or 1) + 1
        if BOT.wp > #rt then BOT.wp = 1 end
    end
end

local function mineGoOre(pos, dist)
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    circle3d(pos[1], pos[2], pos[3] - 0.1, 1.5, 0xFF00FF00)
    smoothCam(math.rad(getHeadingFromVector2d(pos[1] - px, pos[2] - py) - 90))
    setGameKeyState(1, -255)
    if dist <= 3.0 then
        mineCollect()
        wait(1000)
        mineCollect()
    end
end

local function mineStep()
    setGameKeyState(16, 255)
    if os.clock() >= BOT.jumpAt then
        BOT.jumpAt = os.clock() + math.random(2, 5)
        setGameKeyState(14, 255)
    end
    scanOre()
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    for _, ore in ipairs(BOT.arr) do
        local p = ore.p
        if not playerNear(p[1], p[2], p[3], 3) then
            mineGoOre(p, getDistanceBetweenCoords3d(px, py, pz, p[1], p[2], p[3]))
            return
        end
    end
    mineWaypoint()
end

local mineWasOn, mineColPrev = false, false
lua_thread.create(function()
    while true do
        wait(0)
        pcall(function()
            if T.botMine[0] then
                if not mineWasOn then
                    mineWasOn = true
                    BOT.rt = (math.random(0, 1) == 1) and BOT.routeA or BOT.routeB
                    BOT.wp = 1
                    msg('Шахта: бот включён, маршрут ' .. ((BOT.rt == BOT.routeA) and 'A' or 'B'))
                end
                mineStep()
            elseif mineWasOn then
                mineWasOn = false
                setGameKeyState(1, 0)
                setGameKeyState(16, 0)
                msg('Шахта: бот выключен')
            end
            if T.botMineNoCol[0] ~= mineColPrev then
                mineColPrev = T.botMineNoCol[0]
                setAllCollision(not mineColPrev)
            end
        end)
    end
end)

local function hasHay()
    if os.clock() < BOT.hay then return false end
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    for _, obj in pairs(getAllObjects()) do
        if getObjectModel(obj) == 2901 then
            local res, ox, oy, oz = getObjectCoordinates(obj)
            if res and getDistanceBetweenCoords3d(px, py, pz, ox, oy, oz) <= 0.5 then return true end
        end
    end
    return false
end

local function find3d(pattern, notPattern)
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    local best, bx, by, bz = math.huge, 0, 0, 0
    for i = 0, 2048 do
        if sampIs3dTextDefined(i) then
            local text, _, x, y, z = sampGet3dTextInfoById(i)
            if text and text:find(pattern) and not (notPattern and text:find(notPattern)) then
                local d = getDistanceBetweenCoords3d(px, py, pz, x, y, z)
                if d < best then best, bx, by, bz = d, x, y, z end
            end
        end
    end
    return best ~= math.huge, bx, by, bz
end

local function targetIs(pattern, notPattern)
    for i = 0, 2048 do
        if sampIs3dTextDefined(i) then
            local text, _, x, y, z = sampGet3dTextInfoById(i)
            if text and getDistanceBetweenCoords3d(x, y, z, BOT.tx, BOT.ty, BOT.tz) < 1.0 then
                if text:find(pattern) and not (notPattern and text:find(notPattern)) then return true end
            end
        end
    end
    return false
end

local function farmStep()
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    local toStore = hasHay()
    if toStore then
        if not BOT.mv or not targetIs(S_STORE) then
            local f, x, y, z = find3d(S_STORE)
            if f then BOT.tx, BOT.ty, BOT.tz, BOT.mv = x, y, z, true end
        end
    else
        if not BOT.mv or not targetIs(S_BUSH, S_BUSY) then
            local f, x, y, z = find3d(S_BUSH, S_BUSY)
            if f then BOT.tx, BOT.ty, BOT.tz, BOT.mv = x, y, z, true end
        end
    end
    if BOT.mv then
        local dist = getDistanceBetweenCoords2d(px, py, BOT.tx, BOT.ty)
        if dist > 1.0 then
            smoothCam(math.rad(getHeadingFromVector2d(BOT.tx - px, BOT.ty - py) - 90))
            setGameKeyState(1, -255)
            setGameKeyState(16, 255)
        else
            setGameKeyState(1, 0)
            setGameKeyState(16, 0)
            BOT.mv = false
            wait(500)
            if targetIs(S_STORE) then BOT.hay = os.clock() + 5 end
        end
    end
end

local farmWasOn = false
lua_thread.create(function()
    while true do
        wait(5)
        pcall(function()
            if T.botFarm[0] then
                if not farmWasOn then
                    farmWasOn = true
                    BOT.mv = false
                    msg('НФерма: бот включён')
                end
                farmStep()
            elseif farmWasOn then
                farmWasOn = false
                BOT.mv = false
                setGameKeyState(1, 0)
                setGameKeyState(16, 0)
                msg('НФерма: бот выключен')
            end
        end)
    end
end)

local BESP = { at = 0, ore = {}, bush = {}, store = {} }
local function besp_scan()
    BESP.ore, BESP.bush, BESP.store = {}, {}, {}
    local needOre, needFarm = T.botMineEsp[0], T.botFarmEsp[0]
    if needOre then
        pcall(function()
            for _, o in pairs(getAllObjects()) do
                if getObjectModel(o) == 854 then
                    local ok, x, y, z = getObjectCoordinates(o)
                    if ok then table.insert(BESP.ore, { x, y, z }) end
                end
            end
        end)
    end
    for i = 0, 2048 do
        if sampIs3dTextDefined(i) then
            local ok, text, _, x, y, z = pcall(sampGet3dTextInfoById, i)
            if ok and text then
                if needOre and text:find(S_ORE) then table.insert(BESP.ore, { x, y, z })
                elseif needFarm and text:find(S_BUSH) and not text:find(S_BUSY) then table.insert(BESP.bush, { x, y, z })
                elseif needFarm and text:find(S_STORE) then table.insert(BESP.store, { x, y, z }) end
            end
        end
    end
end
local function besp_draw(list, label, col, tcol)
    local dl = imgui.GetBackgroundDrawList()
    local xw, yw = getScreenResolution()
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    local c1, c2 = convert3DCoordsToScreen(px, py, pz)
    for _, p in ipairs(list) do
        local sx, sy = convert3DCoordsToScreen(p[1], p[2], p[3] + 0.3)
        if sx and sx > -50 and sx < xw + 50 and sy > -50 and sy < yw + 50 then
            local d = math.floor(getDistanceBetweenCoords3d(px, py, pz, p[1], p[2], p[3]))
            if c1 then dl:AddLine(V2(c1, c2), V2(sx, sy), col, 1.5) end
            dl:AddCircleFilled(V2(sx, sy), 4, col, 12)
            dl:AddText(V2(sx + 6, sy - 8), tcol, label .. ' ' .. d .. 'm')
        end
    end
end
imgui.OnFrame(function()
    return (T.botMineEsp[0] or T.botFarmEsp[0]) and not OX.paused()
end, function(self)
    self.HideCursor = true
    pcall(function()
        if os.clock() - BESP.at > 0.4 then BESP.at = os.clock(); besp_scan() end
        local f4 = imgui.ColorConvertFloat4ToU32
        if T.botMineEsp[0] then besp_draw(BESP.ore, 'Руда', f4(V4(0, 1, 0, 1)), f4(V4(0.92, 1, 0, 1))) end
        if T.botFarmEsp[0] then
            besp_draw(BESP.bush, 'СЕНО', f4(V4(0, 0.75, 1, 1)), f4(V4(1, 1, 1, 1)))
            besp_draw(BESP.store, 'СДАЧА', f4(V4(1, 0.7, 0, 1)), f4(V4(1, 1, 1, 1)))
        end
    end)
end)

pcall(addEventHandler, 'onReceivePacket', function(id, bs)
    if not (T.botFarm[0] and T.botFarmCaptcha[0]) then return end
    if id == 220 then
        raknetBitStreamIgnoreBits(bs, 8)
        local ptype = raknetBitStreamReadInt8(bs)
        if ptype == 84 then
            local interfaceid = raknetBitStreamReadInt8(bs)
            raknetBitStreamReadInt8(bs)
            if interfaceid == 81 then
                lua_thread.create(function()
                    local delay = math.random(1000, 2200)
                    wait(delay)
                    sendFrontendClick(81, 0, 0, '')
                    msg(string.format('[АвтоКапча] Ввёл капчу за %.2f сек', delay / 1000))
                end)
                return false
            end
        elseif ptype == 62 then
            local interfaceid = raknetBitStreamReadInt8(bs)
            local toggle = raknetBitStreamReadBool(bs)
            if interfaceid == 81 then
                sendInterfaceLoaded(81, toggle)
                return false
            end
        end
    end
end)

T.botLih = imgui.new.bool(false)
BOT.lihFlax = true
local S_CAN, S_FLAX, S_COTTON = d8('Можно собрать'), d8('Лён'), d8('Хлопок')

local function lihFind()
    local mx, my, mz = getCharCoordinates(PLAYER_PED)
    local best, bp = math.huge, nil
    for i = 0, 2048 do
        if sampIs3dTextDefined(i) then
            local text, _, x, y, z = sampGet3dTextInfoById(i)
            if text and text:find(S_CAN) and text:find('10') and text:find(BOT.lihFlax and S_FLAX or S_COTTON) then
                local d = getDistanceBetweenCoords3d(mx, my, mz, x, y, z)
                if d < best then best, bp = d, { x, y, z } end
            end
        end
    end
    return bp
end

local function lihValid(p)
    for i = 0, 2048 do
        if sampIs3dTextDefined(i) then
            local text, _, x, y, z = sampGet3dTextInfoById(i)
            if text and getDistanceBetweenCoords3d(p[1], p[2], p[3], x, y, z) < 2.0 and text:find(S_CAN) then return true end
        end
    end
    return false
end

local function lihStep()
    local p = lihFind()
    if not p then return end
    if not lihValid(p) then wait(200) return end
    local px, py, pz = getCharCoordinates(PLAYER_PED)
    if getDistanceBetweenCoords3d(px, py, pz, p[1], p[2], p[3]) > 2 then
        local kind = BOT.lihFlax
        while T.botLih[0] and kind == BOT.lihFlax and getDistanceBetweenCoords2d(px, py, p[1], p[2]) > 1.5 do
            circle3d(p[1], p[2], p[3] - 0.1, 3, 0xFFFFFF00)
            setGameKeyState(1, -255)
            wait(1)
            px, py, pz = getCharCoordinates(PLAYER_PED)
            setCameraPositionUnfixed(0, math.rad(getHeadingFromVector2d(p[1] - px, p[2] - py) - 90))
        end
    else
        mineCollect()
        wait(200)
    end
end

local lihWasOn = false
lua_thread.create(function()
    while true do
        wait(0)
        pcall(function()
            if T.botLih[0] then
                if not lihWasOn then lihWasOn = true msg('Ферма лён/хлопок: бот включён') end
                lihStep()
            elseif lihWasOn then
                lihWasOn = false
                setGameKeyState(1, 0)
                msg('Ферма лён/хлопок: бот выключен')
            end
        end)
    end
end)

function secBotLih()
    Section('Бот на ферму лён / хлопок')
    Toggle('botLih', 'Включить бота фермы')
    Section('Что собирать')
    ButtonGrid('lihKind', { 'Лён', 'Хлопок' }, 2,
        function(i) return BOT.lihFlax == (i == 1) end,
        function(i) BOT.lihFlax = (i == 1) end)
    imgui.Dummy(V2(0, P(6)))
end

T.botBus = imgui.new.bool(false)
T.botBusInvis = imgui.new.bool(false)
if sampev then
    local prevRC = sampev.onSetRaceCheckpoint
    function sampev.onSetRaceCheckpoint(ctype, position, nextPosition, size)
        if T.botBus[0] and position then
            pcall(function()
                if isCharInAnyCar(PLAYER_PED) then
                    setCarCoordinates(storeCarCharIsInNoSave(PLAYER_PED), position.x, position.y, position.z)
                else
                    setCharCoordinates(PLAYER_PED, position.x, position.y, position.z)
                end
            end)
        end
        if prevRC then return prevRC(ctype, position, nextPosition, size) end
    end
    local prevPS = sampev.onSendPlayerSync
    function sampev.onSendPlayerSync(data)
        if T.botBusInvis[0] and data and data.position then data.position.z = data.position.z - 4 end
        if prevPS then return prevPS(data) end
    end
end

function secBotBus()
    Section('Бот на автобусника')
    Toggle('botBus', 'Включить бота (ТП на чекпоинт)')
    Toggle('botBusInvis', 'Инвиз')
    imgui.Dummy(V2(0, P(6)))
end

for _, k in ipairs({ 'botTsrBox', 'botTsrCell', 'botTsrDoor', 'botTsrFence' }) do T[k] = imgui.new.bool(false) end
T.botTsrWait = imgui.new.int(1200)
BOT.boxStep, BOT.box = 0, 0

local function tsrDelete(models)
    local okAll, objs = pcall(getAllObjects)
    if not okAll or type(objs) ~= 'table' then return end
    for _, obj in pairs(objs) do
        local ok, m = pcall(getObjectModel, obj)
        if ok and models[m] then
            local done = false
            if type(sampGetObjectSampIdByHandle) == 'function' then
                local okI, okId, id = pcall(sampGetObjectSampIdByHandle, obj)
                if okI then
                    if type(okId) == 'number' then id = okId end
                    if type(id) == 'number' and id >= 0 and id < 1000 then
                        local bs = raknetNewBitStream()
                        raknetBitStreamWriteInt16(bs, id)
                        raknetEmulRpcReceiveBitStream(47, bs)
                        raknetDeleteBitStream(bs)
                        done = true
                    end
                end
            end
            if not done then
                pcall(setObjectCoordinates, obj, 0.0, 0.0, -500.0)
                pcall(deleteObject, obj)
            end
        end
    end
end
local M_CELL, M_DOOR, M_FENCE = { [19303] = true }, { [19857] = true }, { [19912] = true, [19913] = true }
local function tsrTp(x, y, z)
    pcall(requestCollision, x, y)
    setCharCoordinates(PLAYER_PED, x, y, z)
end

lua_thread.create(function()
    while true do
        wait(100)
        pcall(function()
            if T.botTsrCell[0] then tsrDelete(M_CELL) end
            if T.botTsrDoor[0] then tsrDelete(M_DOOR) end
            if T.botTsrFence[0] then tsrDelete(M_FENCE) end
        end)
    end
end)

local boxWasOn = false
lua_thread.create(function()
    while true do
        wait(0)
        pcall(function()
            if not T.botTsrBox[0] then boxWasOn = false return end
            if not boxWasOn then boxWasOn = true BOT.boxStep = 0 end
            local w = T.botTsrWait[0]
            if BOT.boxStep == 0 then
                tsrTp(257.86, 2012.86, 16.64)
                wait(500)
                mineCollect()
                BOT.boxStep = 1
            elseif BOT.boxStep == 1 then
                wait(w)
                tsrTp(244.37, 2015.84, 17.66)
                wait(100)
                tsrTp(239.16, 2026.78, 16.68)
                wait(500)
                mineCollect()
                BOT.boxStep = 2
            else
                wait(w)
                tsrTp(244.37, 2015.84, 17.66)
                wait(100)
                BOT.boxStep = 0
                BOT.box = BOT.box + 1
                printStringNow('Box: ' .. BOT.box, 500)
            end
        end)
    end
end)

local TSR_CELLS = {
    { '1', 1393.4752, 1353.7609, 10 }, { '2', 1393.4773, 1355.6962, 10 }, { '3', 1393.4667, 1357.8531, 10 },
    { '4', 1400.3271, 1353.6957, 10 }, { '5', 1400.3285, 1355.6793, 10 }, { '6', 1400.3372, 1357.8384, 10 },
    { 'Грязная одежда', 1396.1380, 1354.9414, 10 }, { 'Чистая одежда', 1397.8023, 1357.9216, 10.9390 },
}
local TSR_LOAD = {
    { 'Старт', 257.86, 2012.86, 16.64 }, { 'Середина', 244.3774, 2015.8484, 17.6670 },
    { 'Конец', 239.1630, 2026.7818, 16.6870 },
}
local function tpGrid(id, list, cols)
    local labels = {}
    for i, v in ipairs(list) do labels[i] = v[1] end
    ButtonGrid(id, labels, cols, function() return false end, function(i)
        local v = list[i]
        tsrTp(v[2], v[3], v[4])
    end)
end

function secBotTsr()
    Section('Очистка тюрьмы')
    Toggle('botTsrCell', 'Авто-удаление решёток')
    Toggle('botTsrDoor', 'Авто-удаление дверей')
    Toggle('botTsrFence', 'Авто-удаление заборов')
    ButtonGrid('tsrDel', { 'Удалить решётки', 'Удалить двери', 'Удалить заборы' }, 3,
        function() return false end,
        function(i) tsrDelete(i == 1 and M_CELL or i == 2 and M_DOOR or M_FENCE) end)
    Section('Склад')
    Toggle('botTsrBox', 'Авто-ящики')
    SliderRow('botTsrWait', 'Задержка (мс)', 100, 5000, '%d')
    tpGrid('tsrLoad', TSR_LOAD, 3)
    Section('Телепорты по тюрьме')
    tpGrid('tsrCells', TSR_CELLS, 3)
    imgui.Dummy(V2(0, P(6)))
end

ARMY = {
    { key = 'armyLS',   name = 'Ворота базы LS',   models = { [975] = true } },
    { key = 'armySF',   name = 'Ворота базы SF',   models = { [988] = true } },
    { key = 'armyKPP',  name = 'Шлагбаумы КПП',   models = { [968] = true } },
    { key = 'armyLamp', name = 'Уличные фонари',   models = { [1297] = true, [1283] = true, [1226] = true, [1294] = true } },
    { key = 'armyRoad', name = 'Дорожные работы',  models = { [1422] = true, [3865] = true, [19353] = true, [19445] = true, [1459] = true, [3864] = true, [16305] = true } },
}
OX.blockFn = function(m)
    if (T.botTsrCell[0] and M_CELL[m]) or (T.botTsrDoor[0] and M_DOOR[m]) or (T.botTsrFence[0] and M_FENCE[m]) then return true end
    for _, a in ipairs(ARMY) do
        if T[a.key][0] and a.models[m] then return true end
    end
    return false
end
lua_thread.create(function()
    while true do
        wait(100)
        pcall(function()
            for _, a in ipairs(ARMY) do
                if T[a.key][0] then tsrDelete(a.models) end
            end
        end)
    end
end)
function secArmy()
    Section('Очистка территории')
    for _, a in ipairs(ARMY) do
        Toggle(a.key, 'Авто: ' .. a.name)
    end
    local labels = {}
    for i, a in ipairs(ARMY) do labels[i] = a.name end
    ButtonGrid('armyDel', labels, 2, function() return false end, function(i) tsrDelete(ARMY[i].models) end)
    imgui.Dummy(V2(0, P(6)))
end

function secBotMine()
    Section('Бот на шахту')
    Toggle('botMine', 'Включить бота шахты')
    Toggle('botMineStopDlg', 'Стоп при диалоге админа')
    Section('Дополнительно')
    Toggle('botMineNoCol', 'Отключить коллизию')
    Toggle('botMineEsp', 'ESP руды')
    imgui.Dummy(V2(0, P(6)))
end

function secBotFarm()
    Section('Бот на начальную ферму')
    Toggle('botFarm', 'Включить бота фермы')
    Toggle('botFarmCaptcha', 'Авто-капча')
    Toggle('botFarmEsp', 'ESP куста с сеном')
    imgui.Dummy(V2(0, P(6)))
end

T.botZavod = imgui.new.bool(false)
T.zavCaptcha = imgui.new.int(5000)
T.zavTake = imgui.new.int(2000)
T.zavPut = imgui.new.int(2000)
local ZAV = { state = 'waiting', ops = 0, paused = false,
    pts = { { 1972.12, 1356.50, 1181.89 }, { 1967.01, 1352.72, 1181.89 }, { 1984.21, 1354.51, 1181.89 } },
    ans = { '/b тут', '/b я тут', '/b тут я, что?', '/b я тут, что такое?', '/b я тут, что?' },
    kw = { 'тут', 'здесь', 'за компьютером', 'бот', 'ответ в чат', 'ответ в /b', 'ответ в /n', 'на месте', 'афк' } }

local function zavOn() return T.botZavod[0] and not ZAV.paused end

local function zavTP(i)
    local p = ZAV.pts[i]
    local x, y, z = getCharCoordinates(PLAYER_PED)
    local dist = getDistanceBetweenCoords3d(x, y, z, p[1], p[2], p[3])
    if dist <= 10 then setCharCoordinates(PLAYER_PED, p[1], p[2], p[3]) return end
    local steps = math.ceil(dist / 10)
    for s = 1, steps do
        if not T.botZavod[0] then break end
        if s == steps then
            setCharCoordinates(PLAYER_PED, p[1], p[2], p[3])
        else
            setCharCoordinates(PLAYER_PED, x + (p[1] - x) / steps * s, y + (p[2] - y) / steps * s, z + (p[3] - z) / steps * s)
            wait(1000)
        end
    end
end

local function zavGoTake()
    ZAV.state = 'taking'
    zavTP(1)
    wait(T.zavTake[0])
end

local function zavClick(interfaceid, id, subid, json)
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, 220)
    raknetBitStreamWriteInt8(bs, 63)
    raknetBitStreamWriteInt8(bs, interfaceid)
    raknetBitStreamWriteInt32(bs, id)
    raknetBitStreamWriteInt32(bs, subid)
    raknetBitStreamWriteInt16(bs, #json)
    raknetBitStreamWriteString(bs, json)
    raknetSendBitStreamEx(bs, 1, 10, 1)
    raknetDeleteBitStream(bs)
end

local function zavAdminReply()
    if ZAV.paused then return end
    ZAV.paused = true
    lua_thread.create(function()
        wait(math.random(500, 900))
        sampSendChat(d8(ZAV.ans[math.random(1, #ZAV.ans)]))
        wait(math.random(500, 900))
        ZAV.paused = false
    end)
end

lua_thread.create(function()
    local prev = false
    while true do
        wait(200)
        local cur = T.botZavod[0]
        if cur ~= prev then
            prev = cur
            if cur then
                ZAV.ops = 0
                msg('Завод: бот включён, иду к точке взятия')
                pcall(zavGoTake)
            else
                ZAV.state = 'waiting'
                msg('Завод: бот выключен')
            end
        end
    end
end)

if sampev then
    local prevAtt = sampev.onSetPlayerAttachedObject
    function sampev.onSetPlayerAttachedObject(plID, index, create, obj)
        if zavOn() and ZAV.state == 'taking' and obj and obj.bone == 6 and obj.modelId == 3082 then
            local okId, myId = pcall(sampGetPlayerIdByCharHandle, PLAYER_PED)
            if not okId or plID == myId then
                ZAV.state = 'assembly'
                lua_thread.create(function() pcall(zavTP, 2) end)
                msg('Завод: предмет взят, иду на сборку')
            end
        end
        if prevAtt then return prevAtt(plID, index, create, obj) end
    end

    local prevMsg = sampev.onServerMessage
    function sampev.onServerMessage(color, text)
        if zavOn() and text then
            local clean = text:gsub('{%x%x%x%x%x%x}', '')
            if clean:find(d8('%[Завод%] Вы получили')) then
                ZAV.state = 'taking'
                ZAV.ops = ZAV.ops + 1
                lua_thread.create(function()
                    wait(2000)
                    if T.botZavod[0] then pcall(zavGoTake) end
                end)
                msg('Завод: предмет получен, цикл ' .. ZAV.ops)
            elseif text:find(d8('Администратор')) or text:find(d8('ответил вам:')) then
                for _, k in ipairs(ZAV.kw) do
                    if text:find(d8(k), 1, true) then zavAdminReply() break end
                end
            end
        end
        if prevMsg then return prevMsg(color, text) end
    end

    local prevDlgZ = sampev.onShowDialog
    function sampev.onShowDialog(id, style, title, b1, b2, text)
        if T.botZavod[0] then
            title, text = tostring(title or ''), tostring(text or '')
            if title:find('A:', 1, true) or title:find(d8('А:'), 1, true) or text:find('A:', 1, true) or text:find(d8('А:'), 1, true) then
                zavAdminReply()
            end
            if id == 27636 then
                if text:find(d8('Начать работу')) then sampSendDialogResponse(id, 1, 1, d8('Начать работу')) end
                return false
            elseif id == 27638 then
                if zavOn() and text:find('%[1%].*' .. d8('Стандартный')) then
                    sampSendDialogResponse(id, 1, 0, d8('[1] Стандартный'))
                end
                return false
            end
        end
        if prevDlgZ then return prevDlgZ(id, style, title, b1, b2, text) end
    end
end

pcall(addEventHandler, 'onReceivePacket', function(id, bs)
    if not zavOn() or id ~= 220 then return end
    pcall(raknetBitStreamResetReadPointer, bs)
    raknetBitStreamIgnoreBits(bs, 8)
    local ptype = raknetBitStreamReadInt8(bs)
    local function captcha()
        lua_thread.create(function()
            wait(T.zavCaptcha[0])
            if zavOn() then zavClick(98, 1, -1, '{}') end
        end)
    end
    if ptype == 84 then
        local interfaceid = raknetBitStreamReadInt8(bs)
        if interfaceid == 98 and ZAV.state == 'assembly' then captcha() end
    elseif ptype == 62 then
        local interfaceid = raknetBitStreamReadInt8(bs)
        local toggle = raknetBitStreamReadBool(bs)
        if interfaceid == 98 and ZAV.state == 'assembly' then captcha() end
        if interfaceid == 46 and toggle == false and ZAV.state == 'assembly' then
            ZAV.state = 'putitem'
            lua_thread.create(function()
                wait(T.zavPut[0])
                if T.botZavod[0] then pcall(zavTP, 3) end
            end)
            msg('Завод: сборка завершена, иду сдавать')
        end
    end
end)

function secBotZavod()
    Section('Бот на завод')
    Toggle('botZavod', 'Включить бота завода')
    SliderRow('zavCaptcha', 'Капча (мс)', 1000, 10000, '%d')
    SliderRow('zavTake', 'После взятия (мс)', 500, 5000, '%d')
    SliderRow('zavPut', 'Перед сдачей (мс)', 500, 5000, '%d')
    imgui.TextWrapped('Состояние: ' .. ZAV.state .. (ZAV.paused and ' (ответ админу)' or '') .. '  |  Циклов: ' .. ZAV.ops)
    imgui.Dummy(V2(0, P(6)))
end
end
__botSection()

local tabAnimKey, tabAnimT = '', 1

OX = OX or {}
OX.sevCol = { { 0.30, 0.85, 0.40 }, { 1.0, 0.82, 0.20 }, { 1.0, 0.30, 0.30 } }
OX.batVal, OX.batT = -1, -100

function OX.skeleton()
    if not T.espPSkel[0] or type(getAllChars) ~= 'function' then return end
    if not gtaESP then pcall(function() gtaESP = ffi.load('GTASA') end) end
    local col = 0xFF000000 + T.espPSkelR[0] * 65536 + T.espPSkelG[0] * 256 + T.espPSkelB[0]
    local bones = { 3, 4, 5, 51, 52, 41, 42, 31, 32, 33, 21, 22, 23, 2 }
    for _, char in ipairs(getAllChars()) do
        if char ~= PLAYER_PED then
            local okp, err = pcall(function()
                local res = sampGetPlayerIdByCharHandle(char)
                if not (res and isCharOnScreen(char)) then return end
                local function seg(b1, b2)
                    local x1, y1, z1 = skelBone(char, b1)
                    local x2, y2, z2 = skelBone(char, b2)
                    if not (x1 and x2) then return end
                    local r1, sx1, sy1 = convert3DCoordsToScreenEx(x1, y1, z1)
                    local r2, sx2, sy2 = convert3DCoordsToScreenEx(x2, y2, z2)
                    if r1 and r2 then renderDrawLine(sx1, sy1, sx2, sy2, 3, col) end
                end
                for _, b in ipairs(bones) do seg(b, b + 1) end
                seg(2, 41)
                seg(2, 51)
            end)
            if not okp and not OX.skErr then OX.skErr = true; msg('Skeleton: ' .. tostring(err)) end
        end
    end
end

function OX.battery()
    local now = os.clock()
    if now - OX.batT < 5 then return OX.batVal end
    OX.batT = now
    local val = -1
    pcall(function()
        local okJ, jniUtil = pcall(require, 'android.jnienv-util')
        local okE, env = pcall(require, 'android.jnienv')
        if okJ and okE and jniUtil and env then
            if not OX.looper then OX.looper = true; pcall(jniUtil.LooperPrepare) end
            local bm = jniUtil.GetSystemService(jniUtil.SystemService.BATTERY_SERVICE)
            if bm ~= nil then
                local ok, res = pcall(jniUtil.CallIntMethod, bm, 'getIntProperty', '(I)I', ffi.new('jint', 4))
                if ok and tonumber(res) then val = tonumber(res) end
                pcall(env.DeleteLocalRef, bm)
            end
        end
    end)
    if val < 0 or val > 100 then
        pcall(function()
            for _, p in ipairs({ '/sys/class/power_supply/battery/capacity', '/sys/class/power_supply/Battery/capacity' }) do
                local f = io.open(p, 'r')
                if f then
                    local n = tonumber(f:read('*l'))
                    f:close()
                    if n then val = n break end
                end
            end
        end)
    end
    OX.batVal = (val >= 0 and val <= 100) and val or -1
    return OX.batVal
end

function OX.wmIcon(dl, kind, x, cy, s, col, lvl)
    local th = math.max(1, s * 0.12)
    local cx, r = x + s / 2, s / 2
    if kind == 'fps' then
        dl:AddRect(V2(x, cy - r * 0.62), V2(x + s, cy + r * 0.35), col, s * 0.12, 0, th)
        dl:AddLine(V2(cx, cy + r * 0.35), V2(cx, cy + r * 0.75), col, th)
        dl:AddLine(V2(cx - r * 0.45, cy + r * 0.78), V2(cx + r * 0.45, cy + r * 0.78), col, th)
    elseif kind == 'ping' then
        for i = 0, 3 do
            local bh = s * (0.25 + 0.2 * i)
            local bx = x + i * s * 0.27
            dl:AddRectFilled(V2(bx, cy + r - bh), V2(bx + s * 0.18, cy + r), col)
        end
    elseif kind == 'bat' then
        local lv = (lvl and lvl >= 0) and lvl / 100 or 0
        dl:AddRect(V2(x, cy - r * 0.5), V2(x + s * 0.88, cy + r * 0.5), col, s * 0.1, 0, th)
        dl:AddRectFilled(V2(x + s * 0.88, cy - r * 0.2), V2(x + s, cy + r * 0.2), col)
        if lv > 0 then
            local m = th * 1.6
            dl:AddRectFilled(V2(x + m, cy - r * 0.5 + m), V2(x + m + (s * 0.88 - m * 2) * lv, cy + r * 0.5 - m), col)
        end
    elseif kind == 'ver' then
        dl:AddLine(V2(cx - r * 0.25, cy - r * 0.6), V2(cx - r * 0.75, cy), col, th)
        dl:AddLine(V2(cx - r * 0.75, cy), V2(cx - r * 0.25, cy + r * 0.6), col, th)
        dl:AddLine(V2(cx + r * 0.25, cy - r * 0.6), V2(cx + r * 0.75, cy), col, th)
        dl:AddLine(V2(cx + r * 0.75, cy), V2(cx + r * 0.25, cy + r * 0.6), col, th)
    elseif kind == 'time' then
        dl:AddCircle(V2(cx, cy), r * 0.85, col, 20, th)
        dl:AddLine(V2(cx, cy), V2(cx, cy - r * 0.5), col, th)
        dl:AddLine(V2(cx, cy), V2(cx + r * 0.38, cy + r * 0.15), col, th)
    end
end

function OX.ammoClip()
    if type(getAmmoInClip) == 'function' then
        local ok, v = pcall(getAmmoInClip)
        if ok and type(v) == 'number' then return v end
    end
    local ok, v = pcall(function()
        local ptr = getCharPointer(PLAYER_PED)
        local slot = readMemory(ptr + 0x718, 1, false)
        return readMemory(ptr + 0x5A0 + slot * 0x1C + 8, 4, false)
    end)
    if ok and type(v) == 'number' then return v end
end

function OX.tick()
    local now = os.clock()

    if T.lowBatNotify[0] then
        local b = OX.battery()
        if b >= 0 and b <= T.lowBatLevel[0] then
            if not OX.batWarned then
                OX.batWarned = true
                local txt = 'Низкий заряд батареи: ' .. b .. '%'
                local okT = pcall(function()
                    local j = require('android.jnienv-util')
                    j.Toast(txt, j.ToastFlag.LENGTH_LONG):show()
                end)
                if not okT then msg(txt) end
            end
        else
            OX.batWarned = false
        end
    end
    pcall(OX.statNotify)

    if T.antiFall[0] then
        if isCharPlayingAnim(PLAYER_PED, 'KO_SKID_BACK') or isCharPlayingAnim(PLAYER_PED, 'FALL_COLLAPSE') then
            pcall(clearCharTasksImmediately, PLAYER_PED)
        end
    end

    if T.autoPlusC[0] then
        if not OX.pcOn then OX.pcOn = true; pcall(taskSetIgnoreWeaponRangeFlag, PLAYER_PED, false) end
        local w = getCurrentCharWeapon(PLAYER_PED)
        local shooting = isCharShooting(PLAYER_PED)
        if (w == 24 or w == 25) and shooting and not OX.pcWasShoot then
            pcall(clearCharTasksImmediately, PLAYER_PED)
            pcall(sampSetSpecialAction, 0)
            pcall(setCharWeapon, PLAYER_PED, w)
        end
        OX.pcWasShoot = shooting
    elseif OX.pcOn then
        OX.pcOn = false
        OX.pcWasShoot = false
        pcall(taskSetIgnoreWeaponRangeFlag, PLAYER_PED, true)
    end

    if T.autoScroll[0] and not OX.scrolling then
        local w = getCurrentCharWeapon(PLAYER_PED)
        if w and w > 0 then
            local clip = OX.ammoClip()
            if clip and clip == T.asAmmo[0] and OX.lastClip ~= clip then
                OX.scrolling = true
                lua_thread.create(function()
                    pcall(function()
                        local ow = getCurrentCharWeapon(PLAYER_PED)
                        setCurrentCharWeapon(PLAYER_PED, 0)
                        wait(T.asDelay[0] + math.random(0, 30))
                        setCurrentCharWeapon(PLAYER_PED, ow)
                    end)
                    OX.scrolling = false
                end)
            end
            OX.lastClip = clip
        else
            OX.lastClip = nil
        end
    end

    if T.noReload[0] and now - (OX.nrT or 0) > 0.05 then
        OX.nrT = now
        local weap = getCurrentCharWeapon(PLAYER_PED)
        if weap and weap > 0 then
            local bs = raknetNewBitStream()
            raknetBitStreamWriteInt32(bs, weap)
            raknetBitStreamWriteInt32(bs, 0)
            raknetEmulRpcReceiveBitStream(22, bs)
            raknetDeleteBitStream(bs)
        end
    end

    if T.fakeSkills[0] and now - (OX.fsT or 0) > 1 then
        OX.fsT = now
        local okId, myId = sampGetPlayerIdByCharHandle(PLAYER_PED)
        if okId then
            for i = 0, 10 do
                local bs = raknetNewBitStream()
                raknetBitStreamWriteInt16(bs, myId)
                raknetBitStreamWriteInt32(bs, i)
                raknetBitStreamWriteInt16(bs, 999)
                raknetEmulRpcReceiveBitStream(34, bs)
                raknetDeleteBitStream(bs)
            end
        end
    end
end

function OX.spawn()
    lua_thread.create(function()
        pcall(clearCharTasksImmediately, PLAYER_PED)
        pcall(setCharHealth, PLAYER_PED, 0)
        pcall(sampSendDeathByPlayer, 65535, 51)
        pcall(sampRequestClass, getCharModel(PLAYER_PED))
    end)
end

function OX.reconnect2()
    msg('Reconnecting...')
    local okS, sf = pcall(require, 'sampfuncs')
    if not okS or not sf then doReconnect() return end
    local bs = raknetNewBitStream()
    raknetBitStreamWriteInt8(bs, sf.PACKET_DISCONNECTION_NOTIFICATION)
    raknetSendBitStreamEx(bs, sf.SYSTEM_PRIORITY, sf.RELIABLE, 0)
    raknetDeleteBitStream(bs)
    bs = raknetNewBitStream()
    raknetEmulPacketReceiveBitStream(sf.PACKET_CONNECTION_LOST, bs)
    raknetDeleteBitStream(bs)
end

function OX.notify(txt)
    local okT = pcall(function()
        local j = require('android.jnienv-util')
        j.Toast(txt, j.ToastFlag.LENGTH_LONG):show()
    end)
    if not okT then msg(txt) end
end
OX.nt = {}
function OX.chatNotify(text)
    if type(text) ~= 'string' then return end
    local now = os.clock()
    if T.notifPayday[0] and (text:lower():find('payday', 1, true) or text:find(u8:decode('Банковский чек'), 1, true)) and now - (OX.nt.pd or -100) > T.paydayCd[0] then
        OX.nt.pd = now
        OX.notify('PayDay!')
    end
    if T.notifHunger[0] and text:find(u8:decode('олод'), 1, true) and now - (OX.nt.hg or -100) > T.hungerCd[0] then
        OX.nt.hg = now
        OX.notify('Персонаж голоден')
    end
end
function OX.statNotify()
    local ok, hp = pcall(getCharHealth, PLAYER_PED)
    local ok2, ar = pcall(getCharArmour, PLAYER_PED)
    if T.notifHp[0] and ok and hp > 0 and hp <= T.hpLevel[0] then
        if not OX.nt.hpW then OX.nt.hpW = true; OX.notify('Низкое HP: ' .. hp) end
    else OX.nt.hpW = false end
    if T.notifArmor[0] and ok2 and ar > 0 and ar <= T.armorLevel[0] then
        if not OX.nt.arW then OX.nt.arW = true; OX.notify('Низкая броня: ' .. ar) end
    elseif not (ok2 and ar > 0 and ar <= T.armorLevel[0]) then OX.nt.arW = false end
end

local function secQuickAccess()
    OX.PageHeader('cloud', 'Быстрый доступ', 'Управление самим скриптом')
    Section('Скрипт')
    if OX.Btn('Выгрузить скрипт', imgui.GetContentRegionAvail().x, false, false, 'power') then
        lua_thread.create(function() wait(200); pcall(function() thisScript():unload() end) end)
    end
    imgui.Dummy(V2(1, P(6)))
    if OX.Btn('Перезагрузить скрипт', imgui.GetContentRegionAvail().x, true, false, 'refresh') then
        lua_thread.create(function() wait(200); pcall(function() thisScript():reload() end) end)
    end
    imgui.Dummy(V2(1, P(6)))
    if OX.Btn('Удалить скрипт', imgui.GetContentRegionAvail().x, false, false, 'trash') then
        lua_thread.create(function()
            wait(200)
            pcall(function()
                local path = thisScript().path
                os.remove(path)
                thisScript():unload()
            end)
        end)
    end
    imgui.Dummy(V2(1, P(10)))
    Section('Настройки')
    if OX.Btn('Сбросить настройки', imgui.GetContentRegionAvail().x, false, false, 'refresh') then
        resetAll()
        saveCfg(true)
        msg('Настройки сброшены до стандартных')
    end
    imgui.Dummy(V2(1, P(6)))
end

function OX.secBattery()
    OX.PageHeader(5, 'Оповещения', 'Заряд, персонаж и PayDay')
    Section('Устройство')
    Toggle('lowBatNotify', 'Оповещение о низком заряде')
    SliderRow('lowBatLevel', 'Оповещать при заряде ниже, %', 1, 100, '%d')
    local b = OX.battery()
    imgui.TextDisabled('Текущий заряд: ' .. (b >= 0 and (b .. '%') or 'недоступен'))
    Section('Персонаж')
    Toggle('notifHp', 'Оповещение о низком HP')
    SliderRow('hpLevel', 'Оповещать при HP ниже', 1, 100, '%d', nil, not T.notifHp[0])
    Toggle('notifArmor', 'Оповещение о низкой броне')
    SliderRow('armorLevel', 'Оповещать при броне ниже', 1, 100, '%d', nil, not T.notifArmor[0])
    Toggle('notifHunger', 'Оповещение о голоде')
    SliderRow('hungerCd', 'Повтор голода не чаще, сек', 5, 600, '%d', nil, not T.notifHunger[0])
    Section('PayDay')
    Toggle('notifPayday', 'Оповещение о PayDay')
    SliderRow('paydayCd', 'Повтор PayDay не чаще, сек', 5, 600, '%d', nil, not T.notifPayday[0])
    imgui.Dummy(V2(0, P(6)))
end

function OX.secButtons()
    local function slap(dz)
        local x, y, z = getCharCoordinates(PLAYER_PED)
        setCharCoordinates(PLAYER_PED, x, y, z + dz)
    end
    local acts = {
        { 'TP to marker', function()
            local ok, x, y, z = getTargetBlipCoordinatesFixed()
            if ok then setCharCoordinates(PLAYER_PED, x, y, z) else msg('Marker not found') end
        end },
        { 'Respawn', OX.spawn },
        { 'Slap Up', function() slap(5) end },
        { 'Slap Down', function() slap(-5) end },
        { 'Реконнект v2', OX.reconnect2 },
        { 'Clear chat', function() for _ = 1, 90 do sampAddChatMessage('', -1) end end },
        { 'Починить авто', function()
            if not isCharInAnyCar(PLAYER_PED) then msg('Вы не в транспорте'); return end
            fixCar(storeCarCharIsInNoSave(PLAYER_PED))
        end },
        { 'Починить колёса', function()
            if not isCharInAnyCar(PLAYER_PED) then msg('Вы не в транспорте'); return end
            local car = storeCarCharIsInNoSave(PLAYER_PED)
            for i = 0, 3 do pcall(fixCarTire, car, i) end
        end },
        { 'Закрыть соединение', function() sampDisconnectWithReason(false) end },
    }
    local icons = { 'pin', 'refresh', 'up', 'down', 'plug', 'trash', 'wrench', 'wheel', 'close' }
    local labels = {}
    for i, a in ipairs(acts) do labels[i] = a[1] end
    ButtonGrid('btnact', labels, 2, function() return false end, function(i)
        local ok, err = pcall(acts[i][2])
        if not ok then msg('Button: ' .. tostring(err)) end
    end, icons)
    imgui.Dummy(V2(0, P(6)))
end

local function TabContent()
    imgui.SetWindowFontScale(WS)
    do
        local key = curTab .. ':' .. (subTab[curTab] or 1)
        if key ~= tabAnimKey then tabAnimKey, tabAnimT = key, 0 end
        if T.fxTabAnim[0] then
            tabAnimT = math.min(1, tabAnimT + imgui.GetIO().DeltaTime * 4.5)
            local e = 1 - (1 - tabAnimT) ^ 3
            imgui.PushStyleVarFloat(imgui.StyleVar.Alpha, math.max(0.02, e) * (GA or 1))
            imgui.SetCursorPosY(imgui.GetCursorPosY() + (1 - e) * P(26))
            TAB_ANIM_PUSHED = true
        else
            tabAnimT = 1
        end
    end
    if imgui.IsMouseClicked(0) then SCROLLED = false end
    SLIDER_ACT = false
    OX.inSettings = (curTab == 8)
    local qs = ffi.string(OX.sb):match('^%s*(.-)%s*$') or ''
    OX.sq = (qs ~= '') and OX.lower(qs) or nil
    local okTab, errTab = pcall(function()
    if OX.sq then
        OX.inSettings = false
        for _, fn in ipairs({ secCharacter, secCamera, secGun, secEspPlayers, secEspCars, secEspRender, secCar,
            secCarTrailer, secBotTsr, secArmy, OX.secButtons, OSA.sec, secChat }) do pcall(fn) end
    elseif curTab == 1 then
        if subTab[1] == 1 then secCharacter()
        elseif subTab[1] == 2 then secCamera()
        else secGun() end
    elseif curTab == 2 then
        if subTab[2] == 1 then secEspPlayers()
        elseif subTab[2] == 2 then secEspCars()
        else secEspRender() end
    elseif curTab == 3 then
        if subTab[3] == 1 then secCar() else secCarTrailer() end
    elseif curTab == 4 then
        if subTab[4] == 1 then secBotTsr()
        else secArmy() end
    elseif curTab == 5 then
        OX.secButtons()
    elseif curTab == 6 then
        OSA.sec()
    elseif curTab == 7 then
        secChat()
    elseif curTab == 8 then
        local st = subTab[8]
        if st == 1 then secAppearance()
        elseif st == 2 then secAccent()
        elseif st == 3 then OX.secTabs()
        elseif st == 4 then secWatermark()
        elseif st == 5 then secEffects()
        elseif st == 6 then OX.secBattery()
        elseif st == 7 then UPD.sec()
        else secQuickAccess() end
    end
    end)
    if not okTab and errTab ~= TAB_ERR then TAB_ERR = errTab; msg('Menu: ' .. tostring(errTab)) end
    OX.sq = nil
    if TAB_ANIM_PUSHED then imgui.PopStyleVar(); TAB_ANIM_PUSHED = false end

    if imgui.IsWindowHovered() and imgui.IsMouseDragging(0, 8) and not SLIDER_ACT
        and imgui.GetIO().MousePos.x < imgui.GetWindowPos().x + imgui.GetWindowWidth() - P(34) then
        SCROLLED = true
        imgui.SetScrollY(imgui.GetScrollY() - imgui.GetIO().MouseDelta.y)
    end
end

function OX.mainLayout(th)
    local availAll = imgui.GetContentRegionAvail()
    local tp = clamp(T.tabPos[0], 1, 4)
    local gapS = P(14)
    local sideW = P(230)
    local barH = th + P(26) + P(8) + P(12)
    local function nav(vertical, wpx, hpx)
        local setM = function(i) curTab = i end
        if vertical then
            imgui.BeginChild('##side', V2(wpx, hpx), false)
            imgui.SetWindowFontScale(WS)
            OX.NavList('m', TABS, ICONS, curTab, setM, true, true)
            imgui.EndChild()
        else
            OX.NavBarH('m', TABS, ICONS, curTab, setM, true, barH)
        end
    end
    local function right(wpx, hpx)
        imgui.BeginChild('##right', V2(wpx, hpx), false)
        imgui.SetWindowFontScale(WS)
        OX.rightPane()
        imgui.EndChild()
    end
    if tp == 1 then
        nav(true, sideW, availAll.y); imgui.SameLine(0, gapS); right(availAll.x - sideW - gapS, availAll.y)
    elseif tp == 2 then
        right(availAll.x - sideW - gapS, availAll.y); imgui.SameLine(0, gapS); nav(true, sideW, availAll.y)
    elseif tp == 3 then
        nav(false, availAll.x, barH); right(availAll.x, availAll.y - barH - P(8))
    else
        right(availAll.x, availAll.y - barH - P(8)); nav(false, availAll.x, barH)
    end
end

function OX.rightPane()
    local th = imgui.GetTextLineHeight()
    local list = SUBS[curTab]
    local av = imgui.GetContentRegionAvail()
    local function content(wpx, hpx)
        imgui.BeginChild('##content', V2(wpx, hpx), false)
        TabContent()
        imgui.EndChild()
    end
    if #list == 0 then content(av.x, av.y); return end
    if subTab[curTab] > #list then subTab[curTab] = 1 end
    local sp = clamp(T.subPos[0], 1, 4)
    local gapS = P(12)
    local subW = P(190)
    local subH = th + P(16) + P(8) + P(12)
    local id = 's' .. curTab
    local setS = function(i) subTab[curTab] = i end
    local function sub(vertical, wpx, hpx)
        if vertical then
            imgui.BeginChild('##subv', V2(wpx, hpx), false)
            imgui.SetWindowFontScale(WS)
            OX.NavList(id, list, nil, subTab[curTab], setS, true, false)
            imgui.EndChild()
        else
            OX.NavBarH(id, list, nil, subTab[curTab], setS, false, subH)
        end
    end
    if sp == 1 then
        sub(true, subW, av.y); imgui.SameLine(0, gapS); content(av.x - subW - gapS, av.y)
    elseif sp == 2 then
        content(av.x - subW - gapS, av.y); imgui.SameLine(0, gapS); sub(true, subW, av.y)
    elseif sp == 3 then
        sub(false, av.x, subH); content(av.x, av.y - subH - P(8))
    else
        content(av.x, av.y - subH - P(8)); sub(false, av.x, subH)
    end
end

local function pushTheme()
    local c = imgui.Col
    local r, g, b = ACC.r, ACC.g, ACC.b
    local list = {
        { c.WindowBg,         V4(G(0.035), G(0.035), G(0.04), T.bgAlpha[0] / 100) },
        { c.ChildBg,          V4(0, 0, 0, 0) },
        { c.PopupBg,          V4(G(0.05), G(0.05), G(0.06), 0.98) },
        { c.Border,           V4(r, g, b, T.fxBorder[0] and 0.85 or 0.0) },
        { c.Text,             V4(G(0.96), G(0.96), G(0.96), 1) },
        { c.FrameBg,          V4(G(0.13), G(0.13), G(0.14), 1) },
        { c.FrameBgHovered,   V4(G(0.17), G(0.17), G(0.18), 1) },
        { c.FrameBgActive,    V4(G(0.21), G(0.21), G(0.22), 1) },
        { c.SliderGrab,       V4(r, g, b, 1) },
        { c.SliderGrabActive, V4(math.min(1, r + 0.18), math.min(1, g + 0.18), math.min(1, b + 0.18), 1) },
        { c.Button,           V4(G(0.14), G(0.14), G(0.15), 1) },
        { c.ButtonHovered,    V4(r, g, b, 0.35) },
        { c.ButtonActive,     V4(r, g, b, 0.70) },
        { c.ScrollbarBg,      V4(G(1), G(1), G(1), 0.07) },
        { c.ScrollbarGrab,    V4(r, g, b, 0.85) },
        { c.ScrollbarGrabHovered, V4(r, g, b, 0.80) },
        { c.ScrollbarGrabActive,  V4(r, g, b, 1.00) },
        { c.TextSelectedBg,   V4(r, g, b, 0.35) },
    }
    for _, it in ipairs(list) do imgui.PushStyleColor(it[1], it[2]) end
    return #list
end

imgui.OnFrame(function() return WinState[0] or menuA > 0.01 end, function(self)
    LIGHT = T.light[0]
    updateAccent()
    local sw, sh = getScreenResolution()
    local dt = imgui.GetIO().DeltaTime

    local target = WinState[0] and 1 or 0
    if T.fxAnim[0] then
        menuA = lerp(menuA, target, math.min(1, dt * 14))
        if math.abs(target - menuA) < 0.01 then menuA = target end
    else
        menuA = target
    end
    GA = menuA

    UI = K * T.scale[0] / 100
    WS = (T.scale[0] / 100) * (T.textScale[0] / 100)

    local k = T.fxAnim[0] and (0.94 + 0.06 * menuA) or 1
    local W = math.min(P(1100), sw * 0.97) * k
    local H = math.min(P(700), sh * 0.94) * k
    local Wf, Hf = W / k, H / k
    if not MP.x then MP.x, MP.y = (sw - Wf) / 2, (sh - Hf) / 2 end
    local ox, oy = MP.x + (Wf - W) / 2, MP.y + (Hf - H) / 2
    local R = P(T.rounding[0])
    UPD.rect.x, UPD.rect.y, UPD.rect.w, UPD.rect.h, UPD.rect.r = ox, oy, W, H, R

    if T.fxGlow[0] then
        local bg = imgui.GetBackgroundDrawList()
        glow(bg, ox, oy, ox + W, oy + H, R, P(28), 0.04)
    end

    imgui.SetNextWindowPos(V2(ox, oy), imgui.Cond.Always)
    imgui.SetNextWindowSize(V2(W, H), imgui.Cond.Always)

    local nc = pushTheme()
    imgui.PushStyleVarFloat(imgui.StyleVar.Alpha, menuA)
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowRounding, R)
    imgui.PushStyleVarFloat(imgui.StyleVar.ChildRounding, P(10))
    imgui.PushStyleVarFloat(imgui.StyleVar.FrameRounding, P(8))
    imgui.PushStyleVarFloat(imgui.StyleVar.GrabRounding, P(8))
    imgui.PushStyleVarFloat(imgui.StyleVar.ScrollbarRounding, P(8))
    imgui.PushStyleVarFloat(imgui.StyleVar.ScrollbarSize, P(26))
    imgui.PushStyleVarFloat(imgui.StyleVar.GrabMinSize, P(26))
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, P(1.5))
    imgui.PushStyleVarFloat(imgui.StyleVar.ChildBorderSize, 0)
    imgui.PushStyleVarFloat(imgui.StyleVar.FrameBorderSize, 0)
    imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V2(P(20), P(16)))
    imgui.PushStyleVarVec2(imgui.StyleVar.FramePadding, V2(P(10), P(7)))
    imgui.PushStyleVarVec2(imgui.StyleVar.ItemSpacing, V2(P(10), P(8)))
    local nv = 14

    imgui.Begin('##mir_main', nil,
        imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoCollapse +
        imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.NoScrollWithMouse + imgui.WindowFlags.NoMove)
    imgui.SetWindowFontScale(WS)

    local dl = imgui.GetWindowDrawList()
    local wp, wsz = imgui.GetWindowPos(), imgui.GetWindowSize()
    local th = imgui.GetTextLineHeight()

    local cur = imgui.GetCursorScreenPos()
    local ih = P(88)
    drawIcon(dl, cur.x + ih / 2, cur.y + ih / 2, ih / 2 - P(2), T.wmPulse[0])

    local title = 'ReCharm Cheat'
    local base = imgui.GetFontSize()
    local target = ih * 0.66
    do
        local availW = wsz.x - P(40) - ih - P(16) - P(56) - P(24) - P(84) - math.min(P(300), (wsz.x - P(40)) * 0.3) - P(20)
        local wAt = imgui.CalcTextSize(title).x * (target / base)
        if wAt > availW and availW > 0 then target = target * availW / wAt end
    end
    local ratio = target / base
    local tsz = imgui.CalcTextSize(title)
    local tx = cur.x + ih + P(16)
    local bySize = P(19)
    local gap = P(9)
    local blockH = target + gap + bySize
    local ty = cur.y + (ih - blockH) / 2
    local drawn = pcall(function()
        dl:AddTextFontPtr(imgui.GetFont(), target, V2(tx, ty), U32(1, 1, 1, 1), title)
    end)
    if not drawn then
        imgui.SetWindowFontScale(WS * ratio)
        imgui.SetCursorScreenPos(V2(tx, ty))
        imgui.TextUnformatted(title)
        imgui.SetWindowFontScale(WS)
    end
    do
        local tw2 = tsz.x * ratio
        local ver = 'v' .. tostring(UPD.VERSION)
        local vs = bySize * 0.95
        local vw = imgui.CalcTextSize(ver).x * (vs / base)
        local bh0 = vs * 1.6
        local bx0, by0 = tx + tw2 + P(12), ty + target * 0.55 - bh0 / 2
        local bw0 = vw + P(20)
        dl:AddRectFilled(V2(bx0, by0), V2(bx0 + bw0, by0 + bh0), AC(0.18), bh0 / 2)
        dl:AddRect(V2(bx0, by0), V2(bx0 + bw0, by0 + bh0), AC(0.9), bh0 / 2, 0, P(1.5))
        local okv = pcall(function() dl:AddTextFontPtr(imgui.GetFont(), vs, V2(bx0 + P(10), by0 + (bh0 - vs) / 2), AC(1), ver) end)
        if not okv then dl:AddText(V2(bx0 + P(10), by0 + P(4)), AC(1), ver) end
    end
    local byY = ty + target + gap
    local byDrawn = pcall(function()
        dl:AddTextFontPtr(imgui.GetFont(), bySize, V2(tx, byY), U32(0.82, 0.82, 0.86, 1.0), 'by MonetError')
    end)
    if not byDrawn then
        imgui.SetCursorScreenPos(V2(tx, byY))
        imgui.SetWindowFontScale(WS * (bySize / base))
        imgui.TextColored(V4(0.82, 0.82, 0.86, 1.0), 'by MonetError')
        imgui.SetWindowFontScale(WS)
    end

    local contentW = wsz.x - P(40)
    local closeSz = P(56)
    local sW = math.min(P(300), contentW * 0.3)
    local sx = cur.x + contentW - closeSz - P(18) - sW
    imgui.SetCursorScreenPos(cur)
    imgui.InvisibleButton('##drag', V2(math.max(1, sx - cur.x - P(8)), ih))
    if imgui.IsItemActive() and imgui.IsMouseDragging(0, 0) then
        local d = imgui.GetIO().MouseDelta
        MP.x = clamp(MP.x + d.x, -Wf + P(120), sw - P(120))
        MP.y = clamp(MP.y + d.y, 0, sh - P(60))
    end
    do
        local fh = imgui.GetFrameHeight()
        local sh2 = fh + P(14)
        local sp = V2(sx, cur.y + (ih - sh2) / 2)
        local q = ffi.string(OX.sb)
        dl:AddRectFilled(sp, V2(sp.x + sW, sp.y + sh2), U32(0.09, 0.09, 0.1, 1), sh2 / 2)
        dl:AddRect(sp, V2(sp.x + sW, sp.y + sh2), OX.sbAct and AC(0.9) or U32(1, 1, 1, 0.12), sh2 / 2, 0, OX.sbAct and P(1.5) or 1)
        local mx0, my0 = sp.x + P(20), sp.y + sh2 / 2 - P(2)
        dl:AddCircle(V2(mx0, my0), P(6), AC(0.9), 18, P(1.8))
        dl:AddLine(V2(mx0 + P(4.2), my0 + P(4.2)), V2(mx0 + P(9), my0 + P(9)), AC(0.9), P(2))
        local clr = (q ~= '') and P(38) or P(10)
        imgui.SetCursorScreenPos(V2(sp.x + P(36), sp.y + (sh2 - fh) / 2))
        imgui.PushItemWidth(sW - P(36) - clr)
        imgui.PushStyleColor(imgui.Col.FrameBg, V4(0, 0, 0, 0))
        imgui.PushStyleColor(imgui.Col.FrameBgHovered, V4(0, 0, 0, 0))
        imgui.PushStyleColor(imgui.Col.FrameBgActive, V4(0, 0, 0, 0))
        imgui.InputText('##msearch', OX.sb, 64)
        OX.sbAct = imgui.IsItemActive()
        imgui.PopStyleColor(3)
        imgui.PopItemWidth()
        if q == '' and not OX.sbAct then
            dl:AddText(V2(sp.x + P(38), sp.y + (sh2 - th) / 2), U32(0.5, 0.5, 0.55, 1), 'Поиск функций')
        end
        if q ~= '' then
            imgui.SetCursorScreenPos(V2(sp.x + sW - P(38), sp.y))
            imgui.InvisibleButton('##msclr', V2(P(38), sh2))
            if imgui.IsItemDeactivated() then ffi.fill(OX.sb, 64) end
            local ccx, ccy, r = sp.x + sW - P(19), sp.y + sh2 / 2, P(5)
            dl:AddLine(V2(ccx - r, ccy - r), V2(ccx + r, ccy + r), U32(0.8, 0.8, 0.84, 1), P(2))
            dl:AddLine(V2(ccx - r, ccy + r), V2(ccx + r, ccy - r), U32(0.8, 0.8, 0.84, 1), P(2))
        end
    end
    imgui.SetCursorScreenPos(V2(wp.x + wsz.x - closeSz - P(10), wp.y + P(10)))
    if CloseButton('##close', closeSz) then WinState[0] = false end

    imgui.SetCursorScreenPos(cur)
    imgui.Dummy(V2(1, ih))

    do
        local ly = cur.y + ih + P(3)
        local mid = cur.x + contentW / 2
        dl:AddRectFilledMultiColor(V2(cur.x, ly), V2(mid, ly + P(2)), AC(0), AC(0.9), AC(0.9), AC(0))
        dl:AddRectFilledMultiColor(V2(mid, ly), V2(cur.x + contentW, ly + P(2)), AC(0.9), AC(0), AC(0), AC(0.9))
    end
    imgui.Dummy(V2(1, P(12)))
    OX.mainLayout(th)

    imgui.End()
    imgui.PopStyleVar(nv)
    imgui.PopStyleColor(nc)
end)

local WMFPS = { frames = 0, t = os.clock(), val = 0 }

imgui.OnFrame(function() return OX.WME.active end, function(self)
    self.HideCursor = false
    LIGHT = false
    updateAccent()
    GA = 1
    local sw, sh = getScreenResolution()
    local bw, bh, gp = 210 * K, 58 * K, 18 * K
    imgui.SetNextWindowPos(V2(sw / 2, sh - 34 * K), imgui.Cond.Always, V2(0.5, 1))
    imgui.SetNextWindowSize(V2(bw * 2 + gp + 24 * K, bh + 24 * K), imgui.Cond.Always)
    imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V2(12 * K, 12 * K))
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, 0)
    imgui.Begin('##wm_edit', nil, imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoMove +
        imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.NoBackground + imgui.WindowFlags.NoSavedSettings + imgui.WindowFlags.NoNav)
    imgui.SetWindowFontScale(K * 1.05)
    local dl = imgui.GetWindowDrawList()
    local p0 = imgui.GetCursorScreenPos()
    local th = imgui.GetTextLineHeight()
    local function btn(id, x, label, primary)
        imgui.SetCursorScreenPos(V2(x, p0.y))
        imgui.InvisibleButton('##we' .. id, V2(bw, bh))
        local clicked = imgui.IsItemDeactivated() and imgui.IsItemHovered()
        local hv = hoverAnim('we' .. id, imgui.IsItemHovered() or imgui.IsItemActive())
        local a, b = V2(x, p0.y), V2(x + bw, p0.y + bh)
        local rr = bh / 2
        if primary then
            glow(dl, a.x, a.y, b.x, b.y, rr, 10 * K, 0.06 + 0.04 * hv)
            dl:AddRectFilled(a, b, AC(0.88 + 0.12 * hv), rr)
        else
            dl:AddRectFilled(a, b, U32(0.07 + 0.04 * hv, 0.07, 0.08, 0.96), rr)
            dl:AddRect(a, b, RAW(1, 0.35, 0.35, 0.7 + 0.3 * hv), rr, 0, 2 * K)
        end
        local ts = imgui.CalcTextSize(label)
        local ix = x + bw / 2 - (ts.x + 30 * K) / 2
        local cy = p0.y + bh / 2
        local ic = primary and ONC(1) or RAW(1, 0.45, 0.45, 1)
        local r = 8 * K
        if primary then
            dl:AddLine(V2(ix, cy), V2(ix + r * 0.8, cy + r * 0.8), ic, 2.6 * K)
            dl:AddLine(V2(ix + r * 0.8, cy + r * 0.8), V2(ix + r * 2, cy - r * 0.9), ic, 2.6 * K)
        else
            dl:AddLine(V2(ix, cy - r * 0.8), V2(ix + r * 1.6, cy + r * 0.8), ic, 2.6 * K)
            dl:AddLine(V2(ix, cy + r * 0.8), V2(ix + r * 1.6, cy - r * 0.8), ic, 2.6 * K)
        end
        dl:AddText(V2(ix + 30 * K, cy - th / 2), primary and ONC(1) or U32(0.96, 0.96, 0.96, 1), label)
        return clicked
    end
    if btn('c', p0.x, 'Отменить', false) then
        OX.WME.active = false
        WinState[0] = true
    end
    if btn('s', p0.x + bw + gp, 'Сохранить', true) then
        T.wmX[0], T.wmY[0] = math.floor(OX.WME.x), math.floor(OX.WME.y)
        T.wmCorner[0] = 4
        OX.WME.active = false
        WinState[0] = true
    end
    imgui.End()
    imgui.PopStyleVar(2)
end)

imgui.OnFrame(function() return T.wmShow[0] or OX.WME.active end, function(self)
    self.HideCursor = true
    LIGHT = false
    updateAccent()

    WMFPS.frames = WMFPS.frames + 1
    local nowT = os.clock()
    local dtF = nowT - WMFPS.t
    if dtF >= 0.5 then
        local f = WMFPS.frames / dtF
        WMFPS.val = (WMFPS.val == 0) and f or (WMFPS.val * 0.5 + f * 0.5)
        WMFPS.frames = 0
        WMFPS.t = nowT
    end
    GA = 1
    local sw, sh = getScreenResolution()
    T.wmScale[0] = math.max(1, math.min(100, T.wmScale[0]))
    local u = K * (T.wmScale[0] * 3) / 100
    local a = T.wmAlpha[0] / 100
    local G = 14 * u
    local m = T.wmMargin[0] * K
    local corner = T.wmCorner[0]
    local right = (corner == 1 or corner == 3)
    local bottom = (corner == 2 or corner == 3)

    local px = right and (sw - m + G) or (m - G)
    local py = bottom and (sh - m + G) or (m - G)
    local WME = OX.WME
    if corner == 4 or WME.active then
        local cx, cy = T.wmX[0], T.wmY[0]
        if WME.active then cx, cy = WME.x, WME.y end
        cx = clamp(cx, 0, math.max(0, sw - (WMFPS.pw or 0)))
        cy = clamp(cy, 0, math.max(0, sh - (WMFPS.ph or 0)))
        if WME.active then WME.x, WME.y = cx, cy end
        px, py, right, bottom = cx - G, cy - G, false, false
    end
    imgui.SetNextWindowPos(V2(px, py), imgui.Cond.Always, V2(right and 1 or 0, bottom and 1 or 0))

    imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V2(0, 0))
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, 0)

    imgui.SetNextWindowSize(V2(WMFPS.w or sw, WMFPS.h or (260 * K)), imgui.Cond.Always)
    imgui.Begin('##mir_wm', nil,
        imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoMove +
        imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.NoScrollWithMouse + imgui.WindowFlags.NoBackground +
        imgui.WindowFlags.NoSavedSettings +
        imgui.WindowFlags.NoFocusOnAppearing + imgui.WindowFlags.NoNav)
    imgui.SetWindowFontScale(0.92 * (T.wmScale[0] * 3) / 100)

    local dl = imgui.GetWindowDrawList()
    local th = imgui.GetTextLineHeight()

    local parts = {}
    local function add(txt, r, g, b, ex, fixedFps, icon, sev)
        if txt and txt ~= '' then parts[#parts + 1] = { t = txt, c = { r, g, b }, ex = ex, fps = fixedFps, icon = icon, sev = sev } end
    end
    add(ffi.string(T.wmName), 1, 1, 1)
    add(ffi.string(T.wmUser), 0.72, 0.72, 0.76)
    add(ffi.string(T.wmGame), ACC.r, ACC.g, ACC.b)
    if T.wmFps[0] then
        local fv = clamp(math.floor(WMFPS.val + 0.5), 0, 999)
        add(tostring(fv) .. ' FPS', 0.72, 0.72, 0.76, false, true, 'fps', fv >= 50 and 1 or (fv >= 30 and 2 or 3))
    end
    if T.wmPing[0] then
        local ping = 0
        pcall(function()
            local okp, id = sampGetPlayerIdByCharHandle(PLAYER_PED)
            if okp then ping = sampGetPlayerPing(id) end
        end)
        local pv = math.floor(tonumber(ping) or 0)
        add(tostring(pv) .. ' ms', 0.72, 0.72, 0.76, true, false, 'ping', pv <= 80 and 1 or (pv <= 150 and 2 or 3))
    end
    if T.wmTime[0] then
        local okt, ts = pcall(os.date, T.wmSeconds[0] and '%H:%M:%S' or '%H:%M')
        add(okt and ts or '--:--', 0.72, 0.72, 0.76, false, false, 'time')
    end
    if T.wmVersion[0] then add('v' .. tostring(UPD.VERSION), 0.72, 0.72, 0.76, false, false, 'ver') end
    local batLvl = -1
    if T.wmBattery[0] then
        batLvl = OX.battery()
        if batLvl >= 0 then
            add(tostring(batLvl) .. '%', 0.72, 0.72, 0.76, true, false, 'bat', batLvl >= 50 and 1 or (batLvl >= 20 and 2 or 3))
        else
            add('--%', 0.72, 0.72, 0.76, true, false, 'bat')
        end
    end
    if T.wmColors[0] then
        for _, p in ipairs(parts) do
            if p.sev then p.c = OX.sevCol[p.sev] end
        end
    end

    local padV, padH = 8 * u, 14 * u
    local pillH = th + padV * 2
    local iconD = pillH - 8 * u
    local gapI = 10 * u
    local sepGap = 10 * u
    local tw = 0
    for _, p in ipairs(parts) do

        if p.fps then

            p.w = imgui.CalcTextSize('000 FPS').x + 4 * u
        else
            p.w = imgui.CalcTextSize(p.t).x + (p.ex and 14 * u or 0)
        end
        if T.wmIcons[0] and p.icon then
            p.iw = th * 0.95 + 5 * u
            p.w = p.w + p.iw
        else
            p.iw = 0
        end
        tw = tw + p.w
    end
    local seps = math.max(0, #parts - 1)
    local pillW = 4 * u + iconD + gapI + tw + seps * (sepGap * 2 + 1) + padH

    local base = imgui.GetCursorScreenPos()
    local p1 = V2(base.x + G, base.y + G)
    local p2 = V2(p1.x + pillW, p1.y + pillH)

    imgui.SetCursorScreenPos(p1)
    imgui.InvisibleButton('##wm_btn', V2(pillW, pillH))
    if OX.WME.active then
        if imgui.IsItemActive() and imgui.IsMouseDragging(0, 0) then
            local d = imgui.GetIO().MouseDelta
            OX.WME.x, OX.WME.y = OX.WME.x + d.x, OX.WME.y + d.y
        end
    elseif imgui.IsItemClicked(0) then WinState[0] = not WinState[0] end
    local hv = hoverAnim('wm', imgui.IsItemHovered() or imgui.IsItemActive())

    GA = a
    if T.wmGlow[0] then
        local pulse = 0.5 + 0.5 * math.sin(os.clock() * 2.2)
        glow(dl, p1.x, p1.y, p2.x, p2.y, pillH / 2, G * (0.75 + 0.25 * pulse), 0.05 + 0.03 * hv)
    end
    dl:AddRectFilled(p1, p2, U32(0.035, 0.035, 0.04, 0.92), pillH / 2)
    dl:AddRect(p1, p2, AC(0.65 + 0.35 * hv), pillH / 2)
    dl:AddRect(V2(p1.x + 1, p1.y + 1), V2(p2.x - 1, p2.y - 1), AC(0.25 + 0.2 * hv), pillH / 2)

    if T.wmShine[0] then
        local frac = ((os.clock() * 0.45) % 2.4) / 1.0
        if frac < 1 then
            local cx1, cx2 = p1.x + pillH * 0.5, p2.x - pillH * 0.5
            local x = lerp(cx1, cx2, frac)
            local bw = pillH * 1.5
            local c0, c1 = U32(1, 1, 1, 0), U32(1, 1, 1, 0.16)
            dl:PushClipRect(V2(cx1, p1.y), V2(cx2, p2.y), true)
            dl:AddRectFilledMultiColor(V2(x - bw / 2, p1.y), V2(x, p2.y), c0, c1, c1, c0)
            dl:AddRectFilledMultiColor(V2(x, p1.y), V2(x + bw / 2, p2.y), c1, c0, c0, c1)
            dl:PopClipRect()
        end
    end

    drawIcon(dl, p1.x + 4 * u + iconD / 2, p1.y + pillH / 2, iconD / 2, T.wmPulse[0])

    local x = p1.x + 4 * u + iconD + gapI
    local ty = p1.y + (pillH - th) / 2
    for i, p in ipairs(parts) do
        if p.iw > 0 then
            OX.wmIcon(dl, p.icon, x, p1.y + pillH / 2, th * 0.95, U32(p.c[1], p.c[2], p.c[3], 1), batLvl)
        end
        dl:AddText(V2(x + p.iw, ty), U32(p.c[1], p.c[2], p.c[3], 1), p.t)
        x = x + p.w
        if i < #parts then
            local lx = x + sepGap
            dl:AddLine(V2(lx, p1.y + pillH * 0.28), V2(lx, p2.y - pillH * 0.28), U32(1, 1, 1, 0.28), math.max(1, u))
            x = x + sepGap * 2 + 1
        end
    end
    GA = 1

    imgui.SetCursorScreenPos(base)
    imgui.Dummy(V2(pillW + G * 2, pillH + G * 2))
    WMFPS.w, WMFPS.h = pillW + G * 2 + 24 * u, pillH + G * 2 + 8 * u
    WMFPS.pw, WMFPS.ph = pillW, pillH
    OX.WME.pw, OX.WME.ph = pillW, pillH

    imgui.End()
    imgui.PopStyleVar(2)
end)

OX.MBBody.fly = function(dl, x, y, ed)
    if OX.MBCircle(dl, 'fly', x, y, 96 * K, 'FlyCar', FLY.on, ed) then
        FLY.on = not FLY.on
        FLY.speed = 0
        if type(printStringNow) == 'function' then printStringNow(FLY.on and 'FlyCar ~g~activated' or 'FlyCar ~r~deactivated', 300) end
    end
end
imgui.OnFrame(function()
    return OX.MB.edit ~= 'fly' and T.carFly[0] and not (type(isGamePaused) == 'function' and isGamePaused()) and isCharInAnyCar(PLAYER_PED)
end, function(self)
    self.HideCursor = true
    LIGHT = false
    updateAccent()
    GA = 1
    OX.MWin('fly', OX.MBBody.fly)
end)

OX.MBBody.turn = function(dl, x, y, ed)
    if OX.MBCircle(dl, 'turn', x, y, 96 * K, '180', false, ed) then
        pcall(function()
            if not isCharInAnyCar(PLAYER_PED) then return end
            local car = storeCarCharIsInNoSave(PLAYER_PED)
            local sp = getCarSpeed(car)
            setCarHeading(car, getCarHeading(car) + 180.0)
            setCarForwardSpeed(car, sp)
        end)
    end
end
imgui.OnFrame(function()
    return OX.MB.edit ~= 'turn' and T.carTurn180[0] and not (type(isGamePaused) == 'function' and isGamePaused()) and isCharInAnyCar(PLAYER_PED)
end, function(self)
    self.HideCursor = true
    LIGHT = false
    updateAccent()
    GA = 1
    OX.MWin('turn', OX.MBBody.turn)
end)

OX.MBBody.sb = function(dl, x, y, ed)
    if OX.MBCircle(dl, 'sb', x, y, 96 * K, 'Сбив', false, ed) then
        OX.sbiv()
        lua_thread.create(function() wait(0); OX.sbiv() end)
    end
end
imgui.OnFrame(function()
    return OX.MB.edit ~= 'sb' and T.animCancel[0] and not (type(isGamePaused) == 'function' and isGamePaused()) and not OX.inCar()
end, function(self)
    self.HideCursor = true
    LIGHT = false
    updateAccent()
    GA = 1
    OX.MWin('sb', OX.MBBody.sb)
end)

OX.MBBody.atr = function(dl, x, y, ed)
    if OX.MBtnAt(dl, 'atr', x, y, 260 * K, 56 * K, 'Прицепить / Отцепить', false, ed) then ATR_CLICK = true end
end
imgui.OnFrame(function() return T.attachTrailer[0] and ATR_SHOW and OX.MB.edit ~= 'atr' end, function(self)
    self.HideCursor = true
    LIGHT = false
    updateAccent()
    GA = 1
    OX.MWin('atr', OX.MBBody.atr)
end)

imgui.OnFrame(function() return T.freeCam[0] and cam.active end, function(self)
    self.HideCursor = false
    LIGHT = false
    updateAccent()
    GA = 1
    local sw, sh = getScreenResolution()
    local W, H, pad = math.min(sw * 0.62, 560 * K), 118 * K, 14 * K
    imgui.SetNextWindowPos(V2(sw / 2 - (W + pad * 2) / 2, sh - 16 * K - H - pad * 2), imgui.Cond.Always)
    imgui.SetNextWindowSize(V2(W + pad * 2, H + pad * 2), imgui.Cond.Always)
    imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V2(pad, pad))
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, 0)
    imgui.Begin('##fc_speed', nil, OX.MBF2)
    imgui.SetWindowFontScale(K)
    local dl = imgui.GetWindowDrawList()
    local p = imgui.GetCursorScreenPos()
    local okB, errB = pcall(function()
        local ip, rr = 12 * K, 22 * K
        glow(dl, p.x, p.y, p.x + W, p.y + H, rr, 12 * K, 0.07)
        dl:AddRectFilled(V2(p.x, p.y), V2(p.x + W, p.y + H), U32(0.035, 0.035, 0.04, 0.94), rr)
        dl:AddRect(V2(p.x, p.y), V2(p.x + W, p.y + H), AC(0.45), rr, 0, 1.5 * K)
        local val = T.freeCamSpeed[0]
        local bw, bh, g = 46 * K, 44 * K, 10 * K
        local y1 = p.y + ip
        if OX.MBtnAt(dl, 'fc_m', p.x + ip, y1, bw, bh, '-', false, false) then
            T.freeCamSpeed[0] = math.max(1, val - 5)
        end
        if OX.MBtnAt(dl, 'fc_p', p.x + W - ip - bw, y1, bw, bh, '+', false, false) then
            T.freeCamSpeed[0] = math.min(200, val + 5)
        end
        local tx1, tx2 = p.x + ip + bw + g + 8 * K, p.x + W - ip - bw - g - 8 * K
        local ty = y1 + bh / 2
        imgui.SetCursorScreenPos(V2(tx1 - 8 * K, y1))
        imgui.InvisibleButton('##fcs', V2(tx2 - tx1 + 16 * K, bh))
        if imgui.IsItemActive() then
            local mx = imgui.GetIO().MousePos.x
            T.freeCamSpeed[0] = math.floor(clamp((mx - tx1) / (tx2 - tx1), 0, 1) * 199 + 1.5)
        end
        val = T.freeCamSpeed[0]
        local f = (val - 1) / 199
        local th = 8 * K
        dl:AddRectFilled(V2(tx1, ty - th / 2), V2(tx2, ty + th / 2), U32(1, 1, 1, 0.12), th / 2)
        dl:AddRectFilled(V2(tx1, ty - th / 2), V2(tx1 + (tx2 - tx1) * f, ty + th / 2), AC(1), th / 2)
        dl:AddCircleFilled(V2(tx1 + (tx2 - tx1) * f, ty), 11 * K, AC(1), 24)
        dl:AddCircle(V2(tx1 + (tx2 - tx1) * f, ty), 11 * K, U32(1, 1, 1, 0.9), 24, 2 * K)
        local y2 = y1 + bh + 10 * K
        local lbl = 'Скорость камеры: ' .. val .. '%'
        local ts = imgui.CalcTextSize(lbl)
        dl:AddText(V2(p.x + ip + 4 * K, y2 + (38 * K - ts.y) / 2), U32(0.96, 0.96, 0.96, 1), lbl)
        if OX.MBtnAt(dl, 'fc_off', p.x + W - ip - 170 * K, y2, 170 * K, 38 * K, 'Выключить', true, false) then
            T.freeCam[0] = false
            camOff()
        end
    end)
    if not okB and errB ~= OX.MBerr then OX.MBerr = errB; msg('FreeCam UI: ' .. tostring(errB)) end
    imgui.End()
    imgui.PopStyleVar(2)
end)

OX.MBBody.cw = function(dl, x, y, ed)
    if OX.MBtnAt(dl, 'cw', x, y, 260 * K, 56 * K, CW.active and 'ClickWarp: отмена' or 'ClickWarp: выбрать точку', CW.active, ed) then CW.toggle() end
end
imgui.OnFrame(function() return T.clickWarp[0] and OX.MB.edit ~= 'cw' end, function(self)
    self.HideCursor = true
    LIGHT = false
    updateAccent()
    GA = 1
    OX.MWin('cw', OX.MBBody.cw)
end)

imgui.OnFrame(function() return false end, function(self)
    LIGHT = T.light[0]
    GA = 1
    local R0 = UPD.rect
    local nc = pushTheme()
    imgui.PushStyleColor(imgui.Col.WindowBg, V4(0, 0, 0, 0.68))
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowRounding, R0.r)
    imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize, 0)
    imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding, V2(0, 0))
    imgui.PushStyleVarFloat(imgui.StyleVar.FrameRounding, P(10))
    imgui.SetNextWindowPos(V2(R0.x, R0.y), imgui.Cond.Always)
    imgui.SetNextWindowSize(V2(R0.w, R0.h), imgui.Cond.Always)
    if imgui.SetNextWindowFocus then imgui.SetNextWindowFocus() end
    imgui.Begin('##upd_ov', nil,
        imgui.WindowFlags.NoTitleBar + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoMove +
        imgui.WindowFlags.NoScrollbar + imgui.WindowFlags.NoScrollWithMouse +
        imgui.WindowFlags.NoSavedSettings + imgui.WindowFlags.NoCollapse)
    imgui.SetWindowFontScale(WS)

    local dl = imgui.GetWindowDrawList()
    local wp = imgui.GetWindowPos()
    local W, H = R0.w, R0.h

    if UPD.state == 'checking' then
        local el = os.clock() - UPD.startT
        if UPD.res and el >= 1.3 then
            UPD.apply(false)
        elseif el > 20 then
            UPD.state = 'error'
            UPD.err = 'Время ожидания истекло'
        end
    end
    local st = UPD.state

    local pw = math.min(P(520), W * 0.9)
    local ph = P(210)
    if st == 'none' or st == 'error' then ph = P(250) end
    if st == 'found' then ph = math.min(P(480), H * 0.92) end
    local px, py = wp.x + (W - pw) / 2, wp.y + (H - ph) / 2

    glow(dl, px, py, px + pw, py + ph, P(16), P(22), 0.05)
    dl:AddRectFilled(V2(px, py), V2(px + pw, py + ph), U32(0.06, 0.06, 0.07, 1), P(16))
    dl:AddRect(V2(px, py), V2(px + pw, py + ph), AC(0.9), P(16), 0, P(1.5))

    local function ctext(txt, y, col)
        local ts = imgui.CalcTextSize(txt)
        dl:AddText(V2(px + (pw - ts.x) / 2, y), col, txt)
    end
    local function big(txt, y, col, size)

        local base = imgui.GetFontSize()
        if not base or base <= 0 then ctext(txt, y, col) return end
        imgui.SetWindowFontScale(WS * size / base)
        local ts = imgui.CalcTextSize(txt)
        dl:AddText(V2(px + (pw - ts.x) / 2, y), col, txt)
        imgui.SetWindowFontScale(WS)
    end
    local function spinner(cx, cy, r)
        local t = os.clock()
        for i = 0, 11 do
            local a = i * math.pi / 6
            local al = 1 - ((t * 1.6 - i / 12) % 1)
            dl:AddCircleFilled(V2(cx + math.cos(a) * r, cy + math.sin(a) * r),
                r * 0.17 * (0.6 + 0.4 * al), AC(0.15 + 0.85 * al), 10)
        end
    end
    local function button(id, label, x, y, w, h, primary)
        imgui.SetCursorScreenPos(V2(x, y))
        imgui.InvisibleButton('##ub' .. id, V2(w, h))
        local clicked = imgui.IsItemClicked(0)
        local hov = hoverAnim('ub' .. id, imgui.IsItemHovered())
        local p1, p2 = V2(x, y), V2(x + w, y + h)
        local ts = imgui.CalcTextSize(label)
        local tp = V2(x + (w - ts.x) / 2, y + (h - ts.y) / 2)
        if primary then
            dl:AddRectFilled(p1, p2, AC(0.85 + 0.15 * hov), P(10))
            dl:AddText(tp, ONC(1), label)
        else
            dl:AddRectFilled(p1, p2, U32(0.14, 0.14, 0.15, 1), P(10))
            dl:AddRect(p1, p2, AC(0.35 + 0.4 * hov), P(10))
            dl:AddText(tp, U32(0.95, 0.95, 0.95, 1), label)
        end
        return clicked
    end

    local white = U32(0.96, 0.96, 0.96, 1)
    local grey = U32(0.7, 0.7, 0.72, 1)
    local bx, bw = px + P(30), pw - P(60)

    if st == 'checking' or st == 'downloading' or st == 'done' then
        spinner(px + pw / 2, py + P(66), P(26))
        local line1, line2 = 'Подождите, пожалуйста', 'Проверка обновлений...'
        if st == 'downloading' then line2 = 'Скачивание обновления...' end
        if st == 'done' then line1, line2 = 'Готово!', 'Скрипт перезагружается...' end
        big(line1, py + P(120), white, P(26))
        ctext(line2, py + P(158), grey)
    elseif st == 'none' then
        big('Обновлений не найдено!', py + P(36), AC(1), P(26))
        ctext('Вы на последней версии :)', py + P(88), white)
        ctext('Версия: v' .. UPD.VERSION, py + P(120), grey)
        if button('close', 'Закрыть', bx, py + ph - P(74), bw, P(50), true) then UPD.overlay = false end
    elseif st == 'error' then
        big('Ошибка', py + P(36), U32(1, 0.35, 0.35, 1), P(26))
        ctext(UPD.err, py + P(92), white)
        ctext('Попробуйте позже', py + P(122), grey)
        if button('close', 'Закрыть', bx, py + ph - P(74), bw, P(50), true) then UPD.overlay = false end
    elseif st == 'found' then
        big('Обновление найдено!', py + P(24), AC(1), P(26))
        ctext('Версия ' .. UPD.ver, py + P(70), white)
        local y = py + P(98)
        if UPD.date ~= '' then
            ctext('Выход обновления: ' .. UPD.date, y, grey)
            y = y + P(30)
        end
        dl:AddText(V2(bx, y + P(6)), white, 'Что изменилось?')
        local listY = y + P(36)
        local listH = py + ph - P(84) - listY
        imgui.SetCursorScreenPos(V2(bx, listY))
        imgui.BeginChild('##upd_changes', V2(bw, listH), false)
        imgui.SetWindowFontScale(WS)
        if #UPD.changes == 0 then
            imgui.TextColored(V4(G(0.7), G(0.7), G(0.7), 1), 'Список изменений не указан')
        else
            for i, c in ipairs(UPD.changes) do
                imgui.TextWrapped(i .. ') ' .. c)
            end
        end
        if imgui.IsWindowHovered() and imgui.IsMouseDragging(0, 8) then
            imgui.SetScrollY(imgui.GetScrollY() - imgui.GetIO().MouseDelta.y)
        end
        imgui.EndChild()
        local hw = (bw - P(12)) / 2
        local by = py + ph - P(70)
        if button('later', 'Позже', bx, by, hw, P(50), false) then UPD.overlay = false end
        if button('upd', 'Обновить', bx + hw + P(12), by, hw, P(50), true) then UPD.start() end
    end

    imgui.SetCursorScreenPos(wp)
    imgui.Dummy(V2(1, 1))
    imgui.End()
    imgui.PopStyleVar(4)
    imgui.PopStyleColor(nc + 1)
end)

if okSE and sampev then
    local prevNotif = sampev.onServerMessage
    function sampev.onServerMessage(color, text)
        pcall(OX.chatNotify, text)
        if prevNotif then return prevNotif(color, text) end
    end
end

OX.BT = {}
if okSE and sampev then
    local prevBS = sampev.onSendBulletSync
    function sampev.onSendBulletSync(data)
        if T.bulletTracer[0] and data and data.origin and data.target then
            local l = OX.BT
            l[#l + 1] = { ox = data.origin.x, oy = data.origin.y, oz = data.origin.z,
                tx = data.target.x, ty = data.target.y, tz = data.target.z, t = os.clock() }
            if #l > 40 then table.remove(l, 1) end
        end
        if prevBS then return prevBS(data) end
    end
end
imgui.OnFrame(function() return T.bulletTracer[0] and #OX.BT > 0 end, function(self)
    self.HideCursor = true
    GA = 1
    local dl = imgui.GetBackgroundDrawList()
    local now, life = os.clock(), T.btTime[0]
    local r, g, b = T.bulletTracerR[0] / 255, T.bulletTracerG[0] / 255, T.bulletTracerB[0] / 255
    local l = OX.BT
    for i = #l, 1, -1 do
        local bt = l[i]
        local age = now - bt.t
        if age > life then table.remove(l, i)
        else
            local ok1, x1, y1 = convert3DCoordsToScreenEx(bt.ox, bt.oy, bt.oz)
            local ok2, x2, y2 = convert3DCoordsToScreenEx(bt.tx, bt.ty, bt.tz)
            if ok1 and ok2 then
                local col = U32(r, g, b, 1 - age / life)
                dl:AddLine(V2(x1, y1), V2(x2, y2), col, T.btWidth[0])
                dl:AddCircleFilled(V2(x2, y2), T.btWidth[0] + 1, col, 12)
            end
        end
    end
end)

function main()
    while isSampAvailable and not isSampAvailable() do wait(0) end

    sampRegisterChatCommand('recharm', function() WinState[0] = not WinState[0] end)
    sampRegisterChatCommand('espprof', function()
        if OX.prof then OX.prof = nil; msg('ESPprof: выкл')
        else OX.prof = { n = 0, tot = 0, sk = 0, at = os.clock() }; msg('ESPprof: вкл, результат раз в 3 секунды') end
    end)
    msg('Меню: {FFFFFF}/recharm{FFFFFF} или нажми на ватермарку')

    local lastSave = os.clock()
    while true do
        wait(0)
        if os.clock() - lastSave > 1 then
            saveCfg(false)
            lastSave = os.clock()
        end
        local okT, errT = pcall(tick)
        if not okT and errT ~= OX.tickErr then OX.tickErr = errT; msg('Tick: ' .. tostring(errT)) end
        pcall(UPD.pump)
    end
end

function onScriptTerminate(scr, quitGame)
    if scr == thisScript() then
        pcall(restoreAirBrake)
        if cam and cam.active then pcall(camOff) end
        if flyLastCar and doesVehicleExist and doesVehicleExist(flyLastCar) then
            pcall(setCarProofs, flyLastCar, false, false, false, false, false)
            pcall(setCharCanBeKnockedOffBike, flyLastCar, true)
        end
        saveCfg(true)
    end
end


