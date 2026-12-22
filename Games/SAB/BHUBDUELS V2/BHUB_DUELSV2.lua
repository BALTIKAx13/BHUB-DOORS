-- BHUB: background helper (MayyBg3) -> botoes de atalho, interface e barra de auto steal
_G.__BHubBgB64 = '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'
do
local ST = { labels = {}, path = nil, init = false, override = nil }
_G.__BHubBg = ST
local function dec(data)
    local fns = {
        function() return crypt.base64decode(data) end,
        function() return crypt.base64.decode(data) end,
        function() return base64_decode(data) end,
        function() return base64decode(data) end,
        function() return syn.crypt.base64.decode(data) end,
        function()
            local b = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
            local lut = {} for i = 1, #b do lut[b:byte(i)] = i - 1 end
            data = (data:gsub('[^' .. b .. '=]', ''))
            local out, n = {}, 0
            for i = 1, #data, 4 do
                local c1, c2, c3, c4 = data:byte(i, i + 3)
                local v3 = c3 and lut[c3]; local v4 = c4 and lut[c4]
                local num = lut[c1] * 262144 + lut[c2] * 4096 + (v3 or 0) * 64 + (v4 or 0)
                n = n + 1; out[n] = string.char(math.floor(num / 65536) % 256)
                if v3 then n = n + 1; out[n] = string.char(math.floor(num / 256) % 256) end
                if v4 then n = n + 1; out[n] = string.char(num % 256) end
            end
            return table.concat(out)
        end,
    }
    for _, fn in ipairs(fns) do
        local ok, res = pcall(fn)
        if ok and type(res) == 'string' and #res > 0 then return res end
    end
    return nil
end
function ST.resolveDefault()
    if ST.init then return ST.path end
    ST.init = true
    pcall(function()
        local gca = getcustomasset or getsynasset
        local wf = writefile or (syn and syn.writefile)
        local rf = readfile or (syn and syn.readfile)
        local df = delfile or (syn and syn.delfile)
        if gca and wf then
            local fn = 'VersincBG_MayyBg3.jpg'
            local okc = false
            pcall(function()
                if isfile and isfile(fn) and rf then
                    local d = rf(fn)
                    if type(d) == 'string' and #d > 5000 then
                        local b1, b2, b3 = d:byte(1, 3)
                        if b1 == 0xFF and b2 == 0xD8 and b3 == 0xFF then okc = true end
                    end
                end
            end)
            if not okc then
                local bin = nil
                pcall(function() bin = dec(_G.__BHubBgB64) end)
                if type(bin) == 'string' and #bin > 5000 and bin:byte(1) == 0xFF and bin:byte(2) == 0xD8 then
                    pcall(function() if df and isfile and isfile(fn) then df(fn) end end)
                    pcall(function() wf(fn, bin) end)
                end
            end
            local p = gca(fn)
            if type(p) == 'string' and p ~= '' then ST.path = p end
        end
    end)
    return ST.path
end
function ST.register(img)
    table.insert(ST.labels, img)
    local p = ST.override
    if p == nil then p = ST.resolveDefault() end
    img.Image = p or ''
    img.Visible = (p ~= nil and p ~= '')
end
function ST.set(path)
    ST.override = path or ''
    for _, l in ipairs(ST.labels) do
        if l and l.Parent then l.Image = ST.override; l.Visible = (ST.override ~= '') end
    end
end
end
local function _w(t) t = t or 0.03 if task and type(task.wait) == "function" then task.wait(t) elseif type(wait) == "function" then wait(t) end end do local n = 0 while n < 200 do local ok, loaded = pcall(function() return game:IsLoaded() end) if ok and loaded then break end n = n + 1; _w(0.05) end end
_w(0.1); print("[BHUB DUELS] Starting..."); local Players = game:GetService("Players"); local RunService = game:GetService("RunService"); local UIS = game:GetService("UserInputService"); local TS = game:GetService("TweenService"); local Lighting = game:GetService("Lighting"); local HS = game:GetService("HttpService"); local LP = Players.LocalPlayer if not LP then local ok, plr = pcall(function() return Players:WaitForChild("LocalPlayer", 15) end) if ok then LP = plr end end if not LP then warn("[BHUB DUELS] LocalPlayer not found - abort") return end local _genv = _G pcall(function()
if type(getgenv) == "function" then local g = getgenv() if type(g) == "table" then _genv = g end end end) local function destroyOldGuis() local names = {"BHub", "PrimeVSHub", "CursedHub", "VersincMobileButtons", "VersicnIntro", "BHubInfoBar"}; local parents = {} pcall(function() table.insert(parents, game:GetService("CoreGui")) end) pcall(function() if LP then table.insert(parents, LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 2)) end end) pcall(function() if type(gethui) == "function" then table.insert(parents, gethui()) end end) for _, parent in ipairs(parents) do if parent then
for _, name in ipairs(names) do pcall(function() local o = parent:FindFirstChild(name) while o do o:Destroy(); o = parent:FindFirstChild(name) end end) end end end _G.VersincMobileButtonRefs = {} end if _genv.__BHubLoaded then pcall(destroyOldGuis); _genv.__BHubLoaded = false warn("[BHUB DUELS] Old instance cleaned - reloading...") end pcall(destroyOldGuis);
_G.__AntiTPBatEnabled = false
-- ANTI TP BAT / ANTI BAT removidos a pedido do usuario (stubs inertes)
local AntiTPBat = { runtime = nil }
function AntiTPBat.set(_) _G.__AntiTPBatEnabled = false; _G.__AntiBatFusionOn = false; return false end
function AntiTPBat.isOn() return false end
function AntiTPBat.toggle() return false end
function AntiTPBat.fusionStop() end
_G.InstaResetLoaded = false
_G._YoutInstaResetState = nil
 local getconnections = getconnections or get_signal_cons or getconnects or (syn and syn.get_signal_cons) or nil; local _IS_MOBILE = false pcall(function() _IS_MOBILE = UIS.TouchEnabled == true and UIS.KeyboardEnabled ~= true end) pcall(function() if UIS.TouchEnabled and not UIS.MouseEnabled then _IS_MOBILE = true end end) local function _perfEveryN(nMobile, nDesktop) local n = _IS_MOBILE and nMobile or nDesktop if n <= 1 then return true end local bucket = math.floor(os.clock() * 60)
return (bucket % n) == 0 end local function _perfDue(key, mobileSec, desktopSec) return _perfEveryN(math.max(1, math.floor((mobileSec or 0.1) * 60)), math.max(1, math.floor((desktopSec or 0.05) * 60))) end local S = { NS = 60, CS = 30, LAGGER_SPEED = 15, LAGGER_CARRY_SPEED = 24.5, speedMode = false, antiRagdollEnabled = false, antiRagdollMode = 1, aimbotMode = 1, antiBatBypassEnabled = false, laggerToggled = false, laggerPhase = 0, autoCarrySpeedEnabled = false, setAutoCarrySpeedVisual = nil, _autoCarryFromSteal = false, _autoCarryWaitingPickup = false,
_autoCarryGraceUntil = 0, _autoCarryPickupUntil = 0, _autoCarryReturnMode = nil, _stealAttrWasActive = false, medusaCounterEnabled = false, medusaResetEnabled = false, batCounterEnabled = false, unwalkEnabled = false, medusaDebounce = false, medusaLastUsed = 0, dropActive = false, autoLeftEnabled = false, autoRightEnabled = false, autoLeftSetVisual = nil, autoRightSetVisual = nil, speedLabel = nil, autoBatEnabled = false, autoSwingEnabled = true, autoBatSetVisual = nil, autoBatEquippedThisRun = false, _autoBatTarget = nil, _autoBatLastScan = 0, resetAutoBatMotion = nil,
AUTO_BAT_SPEED = 58, AUTO_BAT_VERT_SPEED = 52, AUTO_BAT_DIST = -2.8, AUTO_BAT_HEIGHT = 4.75, AUTO_BAT_V_OFF = 1, AUTO_BAT_TURN_SPEED = 285, AUTO_BAT_MAX_TURN_RATE = 28, setBatCounterVisual = nil, startBatCounter = nil, stopBatCounter = nil, enableAutoBat = nil, disableAutoBat = nil, antiLagEnabled = false, removeAccessoriesEnabled = false, antiDieEnabled = false, antiFlingShieldEnabled = false, antiLagDescConn = nil, stretchRezEnabled = false, stretchRezConn = nil, setStretchRezVisual = nil, unwalkSavedAnimate = nil,
_anyKeyListening = false, autoTPEnabled = false, autoTPHeight = 20, autoTPConn = nil, setAutoTPVisual = nil, autoSaveEnabled = true, savedBatSkin = nil, savedMedusaSkin = nil, savedBleedPack = "Off", savedVX7Outfit = 0, rainbowToolsEnabled = false, _lastSaveOk = false, _lastSaveAt = 0, cursedResetRemote = nil, CURSED_RESET_GUID = "f888ee6e-c86d-46e1-93d7-0639d6635d42", AntiRagdollConns = {}, noPlayerCollisionEnabled = false, safeModeEnabled = false, autoResetOnMedEnabled = false, showTracerEnabled = false, ragdollCountdownEnabled = false, guiLocked = false, hideMobileButtons = false, lockMobileButtons = false, allLockButtons = false, moveButtons = false, progressBarScale = 100, infJumpMode = "v1", lang = "ru", mobileBtnHidden = {},
mirrorTPDownEnabled = false, _bodyLockPausedByCombat = false, _bodyLockWanted = false, _bodyLockPausedByBrainrot = false, mobileButtonScale = 0.80, keyboardOverlayEnabled = false, } local VS, UI, F = {}, {}, {} local RU_STRINGS = {["AUTO CARRY"]="АВТО ПЕРЕНОС",["SPEED"]="СКОРОСТЬ",["AUTO PLAY"]="АВТО ИГРА",["TELEPORT"]="ТЕЛЕПОРТ",["BAT"]="БИТА",["STEAL"]="КРАЖА",["COMBAT"]="БОЙ",["ANTI DIE SYSTEM"]="АНТИ СМЕРТЬ",["VISUAL"]="ВИЗУАЛ",["EFFECTS"]="ЭФФЕКТЫ",["X-RAY"]="РЕНТГЕН",["ESP"]="ESP",["SKY & VISION"]="НЕБО И ЗРЕНИЕ",["CHARTER"]="ПЕРСОНАЖ",["ANIMATION PACK"]="ПАК АНИМАЦИЙ",["INTERFACE"]="ИНТЕРФЕЙС",["APPEARANCE"]="ВНЕШНИЙ ВИД",["STARTUP"]="ЗАПУСК",["MOBILE"]="МОБИЛЬНОЕ",["SPEED KEYBINDS"]="КЛАВИШИ СКОРОСТИ",["COMBAT KEYBINDS"]="КЛАВИШИ БОЯ",["MOVEMENT KEYBINDS"]="КЛАВИШИ ДВИЖЕНИЯ",["MEDUSA"]="МЕДУЗА",["COLOR"]="ЦВЕТ",["SKINS"]="СКИНЫ",["OUTFITS"]="НАРЯДЫ",["LANGUAGE"]="ЯЗЫК",["BUTTONS VISIBILITY"]="ВИДИМОСТЬ КНОПОК",["MAIN"]="ГЛАВН",["SYSTEM"]="СИСТ",["KEYBINDS"]="КЛАВИШИ",["Auto Carry"]="Авто перенос",["Auto Left"]="Авто влево",["Auto Right"]="Авто вправо",["Auto TP"]="Авто ТП",["Mirror TP Down"]="Зеркало ТП вниз",["Auto Swing"]="Авто удар",["Bat Counter"]="Контра бита",["Medusa Counter"]="Контра медуза",["Infinite Jump"]="Беск. прыжок",["Anti Ragdoll"]="Анти рагдолл",["Anti Die"]="Анти смерть",["Fling Shield"]="Флинг щит",["No Player Collision"]="Без коллизии игроков",["Safe Mode"]="Безопасный режим",["Anti Lag"]="Анти лаг",["Stretch Rez"]="Растянуть экран",["Unwalk"]="Анти ходьба",["Remove Accessories"]="Убрать аксессуары",["Tron Trail"]="Трон след",["Shiny Mode"]="Блеск",["Base X-Ray"]="Рентген базы",["Brainrot X-Ray"]="Рентген брейнротов",["Player ESP"]="ESP игроков",["Tracer ESP"]="Трейсеры",["Ragdoll Countdown"]="Таймер рагдолла",["Custom FOV"]="Свой FOV",["Headless"]="Безголовый",["Korblox"]="Корблокс",["Animation Pack Enabled"]="Пак анимаций вкл",["No Intro"]="Без интро",["Lock GUI"]="Блок GUI",["Auto Save"]="Авто сохранение",["Move Buttons"]="Двигать кнопки",["All Lock Buttons"]="Блок все кнопки",["Hide Mobile Buttons"]="Скрыть моб. кнопки",["Bat & Medusa Colorido"]="Цветные бита и медуза",["Normal Speed"]="Обычная скорость",["Carry Speed"]="Скорость переноса",["Lagger Normal"]="Лаггер обычный",["Lagger Carry"]="Лаггер перенос",["Mode"]="Режим",["Drop Brainrot"]="Выбросить брейнрот",["TP Down"]="ТП вниз",["Auto TP Height"]="Высота авто ТП",["Auto Bat"]="Авто бита",["Aimbot"]="Аимбот",["Aimbot Mode"]="Режим аимбота",["Bat V2"]="Бита V2",["Auto Steal"]="Авто кража",["Steal Mode"]="Режим кражи",["Steal Radius"]="Радиус кражи",["Steal Duration"]="Длит. кражи",["Stop Time"]="Стоп тайм",["Stop Time (s)"]="Стоп тайм (с)",["Delay Radius"]="Радиус задержки",["Instant Reset"]="Мгновенный сброс",["Jump Mode"]="Режим прыжка",["Ragdoll Mode"]="Режим рагдолла",["Sky Theme"]="Тема неба",["FOV"]="FOV",["Korblox Side"]="Сторона корблокс",["Select Pack"]="Выбор пака",["Current Pack"]="Текущий пак",["Hide UI"]="Скрыть UI",["Accent Color"]="Цвет акцента",["Background"]="Фон",["BG Intensity"]="Яркость фона",["GUI Size"]="Размер GUI",["Progress Bar Size"]="Размер полосы",["Mobile Buttons Size"]="Размер моб. кнопок",["Reset Mobile Buttons"]="Сброс моб. кнопок",["Save Config"]="Сохранить конфиг",["Reset All Configs"]="Сбросить всё",["Speed Key"]="Клавиша скорости",["Lagger Key"]="Клавиша лаггера",["Bat V2 Key"]="Клавиша биты V2",["Aimbot V2 Key"]="Клавиша аимбота V2",["Auto Bat Key"]="Клавиша авто биты",["TP Bat Key"]="Клавиша ТП биты",["Insta Reset Key"]="Клавиша сброса",["Auto Left Key"]="Клавиша авто влево",["Auto Right Key"]="Клавиша авто вправо",["Drop Key"]="Клавиша выброса",["TP Down Key"]="Клавиша ТП вниз",["Hide UI Key"]="Клавиша скрытия UI",["Language"]="Язык",["BTN Insta Reset"]="Кнопка: сброс",["BTN Drop"]="Кнопка: выброс",["BTN Auto Left"]="Кнопка: авто влево",["BTN Bat Aimbot"]="Кнопка: бита аимбот",["BTN Bat V2"]="Кнопка: бита V2",["BTN Auto Right"]="Кнопка: авто вправо",["BTN TP Down"]="Кнопка: ТП вниз",["BTN Carry"]="Кнопка: перенос",["BTN Lagger"]="Кнопка: лаггер",["BTN Lagger Carry"]="Кнопка: лаггер перенос",["INSTA\nRESET"]="ИНСТА\nСБРОС",["DROP\nBR"]="ВЫБРОС\nБР",["AUTO\nLEFT"]="АВТО\nВЛЕВО",["BAT\nAIMBOT"]="БИТА\nАИМБОТ",["BAT\nV2"]="БИТА\nV2",["AUTO\nRIGHT"]="АВТО\nВПРАВО",["TP\nDOWN"]="ТП\nВНИЗ",["CARRY\nSPD"]="ПЕРЕНОС\nСКОР",["LAGGER\nMODE"]="ЛАГГЕР\nРЕЖИМ",["LAGGER\nCARRY"]="ЛАГГЕР\nПЕРЕН"} local function TT(s) if type(s) ~= "string" then return s end if (S.lang or "ru") ~= "ru" then return s end return RU_STRINGS[s] or s end local NS, CS = S.NS, S.CS; local CONFIG_FOLDER = "BHUB rework/Games/SAB/DUELS" local CONFIG_FILE, CONFIG_FILE_LEGACY = CONFIG_FOLDER .. "/config.json", CONFIG_FOLDER .. "/config_backup.json" local LEGACY_FLAT_FILES = {"baltikahubduels.json", "baltikahubduels_backup.json"} local _isfile = isfile or (syn and syn.isfile) or function() return false end local _readfile = readfile or (syn and syn.readfile) or function() return nil end
local _writefile = writefile or (syn and syn.writefile) or (getgenv and getgenv().writefile) or nil; do local mkf = makefolder or (syn and syn.makefolder) if mkf then pcall(function() local acc = "" for part in string.gmatch(CONFIG_FOLDER, "[^/]+") do acc = (acc == "") and part or (acc .. "/" .. part) pcall(mkf, acc) end end) end if _isfile and _readfile and _writefile then local hasNew = false pcall(function() hasNew = _isfile(CONFIG_FILE) end) if not hasNew then for _, legacy in ipairs(LEGACY_FLAT_FILES) do local okOld, oldData = pcall(function() if _isfile(legacy) then return _readfile(legacy) end return nil end) if type(oldData) == "string" and oldData ~= "" then pcall(function() _writefile(CONFIG_FILE, oldData) end) break end end end end end local antiRagdollConn = nil; local antiRagdollModeActive = nil; local ragdollConnections = {}; local cachedCharData = {}; local isBoosting = false; local BOOST_SPEED = 400 local AR_DEFAULT_SPEED = 16 local function arGetNormalSpeed() return AR_DEFAULT_SPEED end local function arV2ResetCharacter(char) local hum = char and char:FindFirstChildOfClass("Humanoid"); local root = char and char:FindFirstChild("HumanoidRootPart") if not hum or not root or hum.Health <= 0 then return end pcall(function()
hum:ChangeState(Enum.HumanoidStateType.GettingUp); hum:ChangeState(Enum.HumanoidStateType.Running) root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero; root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero hum.PlatformStand = false; hum.Sit = false; hum.AutoRotate = true hum.JumpPower = hum.JumpPower > 0 and hum.JumpPower or 50 hum.WalkSpeed = hum.WalkSpeed > 0 and hum.WalkSpeed or AR_DEFAULT_SPEED for _, obj in ipairs(char:GetDescendants()) do if obj:IsA("Motor6D") then obj.Enabled = true
elseif obj:IsA("Constraint") or obj:IsA("BallSocketConstraint") or obj:IsA("HingeConstraint") then obj.Enabled = true elseif obj:IsA("BasePart") then obj.CanCollide = true; obj.AssemblyLinearVelocity = Vector3.zero; obj.AssemblyAngularVelocity = Vector3.zero end end if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = hum end local playerModule = LP:FindFirstChild("PlayerScripts") and LP.PlayerScripts:FindFirstChild("PlayerModule"); local controlModule = playerModule and playerModule:FindFirstChild("ControlModule") if controlModule then
local loaded, module = pcall(require, controlModule) if loaded and module and module.Enable then pcall(function() module:Enable() end) end end end) end local function arCacheCharacterData() local char = LP.Character if not char then return false end local hum = char:FindFirstChildOfClass("Humanoid"); local root = char:FindFirstChild("HumanoidRootPart") if not hum or not root then return false end cachedCharData = { character = char, humanoid = hum, root = root }; S._ragdollCache = cachedCharData return true end local function arDisconnectAll()
for _, conn in ipairs(ragdollConnections) do pcall(function() conn:Disconnect() end) end ragdollConnections = {} end local AR_STATES = { [Enum.HumanoidStateType.Physics] = true, [Enum.HumanoidStateType.Ragdoll] = true, [Enum.HumanoidStateType.FallingDown] = true } local function arIsRagdolled() if not cachedCharData.humanoid then return false end if AR_STATES[cachedCharData.humanoid:GetState()] then return true end local endTime = LP:GetAttribute("RagdollEndTime") return (endTime and (endTime - workspace:GetServerTimeNow()) > 0) or false end local function arForceExitRagdoll()
if not cachedCharData.humanoid or not cachedCharData.root then return end pcall(function() LP:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow()) end) for _, d in ipairs(cachedCharData.character:GetDescendants()) do if d:IsA("BallSocketConstraint") or (d:IsA("Attachment") and tostring(d.Name):find("RagdollAttachment")) then pcall(function() d:Destroy() end) end end if not isBoosting then isBoosting = true pcall(function() cachedCharData.humanoid.WalkSpeed = BOOST_SPEED end) end pcall(function()
if cachedCharData.humanoid.Health > 0 then cachedCharData.humanoid:ChangeState(Enum.HumanoidStateType.Running) end cachedCharData.root.Anchored = false end) end local function arHeartbeatLoop() while antiRagdollModeActive == "v1" do task.wait() local currentlyRagdolled = arIsRagdolled() if currentlyRagdolled then arForceExitRagdoll() elseif isBoosting and not currentlyRagdolled then isBoosting = false if cachedCharData.humanoid then pcall(function() cachedCharData.humanoid.WalkSpeed = AR_DEFAULT_SPEED end) end end end end function F.startAntiRagdoll()
local requestedMode = (S.antiRagdollMode == 2) and "v2" or "v1" if antiRagdollModeActive == requestedMode and (#S.AntiRagdollConns > 0 or antiRagdollConn) then return end F.stopAntiRagdoll() if not arCacheCharacterData() then return end antiRagdollModeActive = requestedMode if requestedMode == "v2" then antiRagdollConn = RunService.Heartbeat:Connect(function() if antiRagdollModeActive ~= "v2" or not S.antiRagdollEnabled then return end local char = LP.Character; local hum = char and char:FindFirstChildOfClass("Humanoid") if not hum then return end local state = hum:GetState()
if AR_STATES[state] or state == Enum.HumanoidStateType.Dead or hum.PlatformStand == true or hum.Sit == true then arV2ResetCharacter(char) end end) table.insert(S.AntiRagdollConns, antiRagdollConn) return end local camConn = RunService.RenderStepped:Connect(function() local cam = workspace.CurrentCamera if cam and cachedCharData.humanoid then cam.CameraSubject = cachedCharData.humanoid end end) table.insert(ragdollConnections, camConn); table.insert(S.AntiRagdollConns, camConn) local respawnConn = LP.CharacterAdded:Connect(function()
isBoosting = false; task.wait(0.5); arCacheCharacterData() end) table.insert(ragdollConnections, respawnConn); table.insert(S.AntiRagdollConns, respawnConn); task.spawn(arHeartbeatLoop) end function F.stopAntiRagdoll() antiRagdollModeActive = nil if antiRagdollConn then pcall(function() antiRagdollConn:Disconnect() end); antiRagdollConn = nil end if isBoosting and cachedCharData.humanoid then pcall(function() cachedCharData.humanoid.WalkSpeed = AR_DEFAULT_SPEED end) end isBoosting = false; arDisconnectAll() for _, conn in pairs(S.AntiRagdollConns) do pcall(function() conn:Disconnect() end) end
S.AntiRagdollConns = {}; cachedCharData = {}; S._ragdollCache = {} end local _adDeathConns = {}; local _adHeartConn = nil; local _adCharConn = nil; local _afsLoop = nil local _antiDie = { loop = nil, healthConn = nil, diedConn = nil, humanoid = nil, lastHealTime = 0, invincibleUntil = 0, config = { healthThreshold = 50, invincibilityFrames = 0.75, ragdollProtection = true, autoRevive = true }, } local function _adDisconnectHumanoid() if _antiDie.healthConn then pcall(function() _antiDie.healthConn:Disconnect() end); _antiDie.healthConn = nil end
if _antiDie.diedConn then pcall(function() _antiDie.diedConn:Disconnect() end); _antiDie.diedConn = nil end _antiDie.humanoid = nil end local function _adDisconnectAll() for _, c in ipairs(_adDeathConns) do pcall(function() c:Disconnect() end) end _adDeathConns = {} if _adHeartConn then pcall(function() _adHeartConn:Disconnect() end); _adHeartConn = nil end _adDisconnectHumanoid() end local function _adSuperHeal(hum) if not hum or not hum.Parent then return end local maxHealth = hum.MaxHealth or 100 if maxHealth <= 0 or maxHealth == math.huge then maxHealth = 100 end pcall(function()
hum.Health = maxHealth if hum.MaxHealth < maxHealth then hum.MaxHealth = maxHealth end end) _antiDie.invincibleUntil = tick() + (_antiDie.config.invincibilityFrames or 0.75) _antiDie.lastHealTime = tick() pcall(function() local char = hum.Parent if not char then return end for _, child in ipairs(char:GetChildren()) do if child:IsA("NumberValue") then local name = child.Name:lower() if name:find("health") or name:find("hp") or name:find("life") then child.Value = maxHealth end end if child:IsA("BoolValue") and child.Name:lower():find("dead") then child.Value = false end end end) end
local function _adPreventDamage(root, hum) if not hum then return end if hum.Health < (hum.MaxHealth or 100) then _adSuperHeal(hum) end if tick() < (_antiDie.invincibleUntil or 0) then if hum.Health < (hum.MaxHealth or 100) then pcall(function() hum.Health = hum.MaxHealth or 100 end) end end if _antiDie.config.ragdollProtection then local state = hum:GetState() if state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown or state == Enum.HumanoidStateType.Dead then pcall(function()
hum:ChangeState(Enum.HumanoidStateType.GettingUp) hum:ChangeState(Enum.HumanoidStateType.Running) end) _adSuperHeal(hum) if root then pcall(function() root.AssemblyAngularVelocity = Vector3.zero root.AssemblyLinearVelocity = Vector3.new( root.AssemblyLinearVelocity.X, math.max(root.AssemblyLinearVelocity.Y, -10), root.AssemblyLinearVelocity.Z ) end) end end end if hum.Health <= 0 then _adSuperHeal(hum) pcall(function() hum.PlatformStand = false hum.Sit = false hum:ChangeState(Enum.HumanoidStateType.GettingUp) end) end end function F.applyAntiReset()
pcall(function() game:GetService("StarterGui"):SetCore("ResetButtonCallback", false) end) end function F.restoreReset() pcall(function() game:GetService("StarterGui"):SetCore("ResetButtonCallback", true) end) end local function protectCharClean(char) if not S.antiDieEnabled then return end char = char or LP.Character if not char then return end local hum = char:FindFirstChildOfClass("Humanoid") if not hum then local ok, waited = pcall(function() return char:WaitForChild("Humanoid", 3) end) if ok and waited and waited:IsA("Humanoid") then hum = waited end end
if not hum or not S.antiDieEnabled then return end _adDisconnectHumanoid() _antiDie.humanoid = hum pcall(function() hum.BreakJointsOnDeath = false hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end) _adSuperHeal(hum) _antiDie.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function() if not S.antiDieEnabled or not hum.Parent then return end if hum.Health <= 0 or hum.Health < (_antiDie.config.healthThreshold or 50) then _adSuperHeal(hum) end end) table.insert(_adDeathConns, _antiDie.healthConn) _antiDie.diedConn = hum.Died:Connect(function()
if not S.antiDieEnabled or not char.Parent then return end task.wait() if not S.antiDieEnabled or not char.Parent then return end pcall(function() local newHum = Instance.new("Humanoid") newHum.Name = "ReplacedHumanoid" newHum.BreakJointsOnDeath = false newHum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) local maxH = (hum.MaxHealth and hum.MaxHealth > 0 and hum.MaxHealth ~= math.huge) and hum.MaxHealth or 100 newHum.MaxHealth = maxH newHum.Health = maxH newHum.Parent = char if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = newHum end
if hum.Parent then hum:Destroy() end end) if S.antiDieEnabled then protectCharClean(char) end end) table.insert(_adDeathConns, _antiDie.diedConn) end function F.startAntiDie() S.antiDieEnabled = true _adDisconnectAll() if _antiDie.loop then pcall(function() _antiDie.loop:Disconnect() end); _antiDie.loop = nil end if _adCharConn then pcall(function() _adCharConn:Disconnect() end); _adCharConn = nil end _antiDie.loop = RunService.Heartbeat:Connect(function() if not S.antiDieEnabled then return end local char = LP.Character if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid") local root = char:FindFirstChild("HumanoidRootPart") if not hum then return end _adPreventDamage(root, hum) end) _adHeartConn = _antiDie.loop _adCharConn = LP.CharacterAdded:Connect(function(c) if not S.antiDieEnabled then return end task.defer(function() protectCharClean(c) end) task.spawn(function() for _ = 1, 12 do if not S.antiDieEnabled then return end F.applyAntiReset() task.wait(0.25) end end) end) task.defer(function() protectCharClean(LP.Character) end) F.applyAntiReset() task.spawn(function() for _ = 1, 12 do
if not S.antiDieEnabled then return end F.applyAntiReset() task.wait(0.25) end end) end function F.stopAntiDie() S.antiDieEnabled = false if _antiDie.loop then pcall(function() _antiDie.loop:Disconnect() end); _antiDie.loop = nil end if _adCharConn then pcall(function() _adCharConn:Disconnect() end); _adCharConn = nil end local hum = _antiDie.humanoid _adDisconnectAll() if hum and hum.Parent then pcall(function() hum.BreakJointsOnDeath = true hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true) end) end local char = LP.Character; local chum = char and char:FindFirstChildOfClass("Humanoid")
if chum then pcall(function() chum:SetStateEnabled(Enum.HumanoidStateType.Dead, true) if chum.MaxHealth == math.huge then chum.MaxHealth = 100 end chum.Health = math.min(chum.Health, chum.MaxHealth) if chum.Health <= 0 then chum.Health = chum.MaxHealth end end) end F.restoreReset() end local ANTI_FLING_MAX_LIN = 160 local ANTI_FLING_MAX_ANG = 45 local ANTI_FLING_AIMBOT_LIN = 220 local ANTI_FLING_AIMBOT_ANG = 60 local function _antiFlingApply(root, char, maxLin, maxAng) if not root or not root.Parent then return end pcall(function() local v = root.AssemblyLinearVelocity
local horiz = Vector3.new(v.X, 0, v.Z) local hMag = horiz.Magnitude if hMag > maxLin then local scale = maxLin / hMag root.AssemblyLinearVelocity = Vector3.new(v.X * scale, v.Y, v.Z * scale) elseif v.Magnitude > maxLin * 1.35 then root.AssemblyLinearVelocity = v.Unit * maxLin end local av = root.AssemblyAngularVelocity if av.Magnitude > maxAng then root.AssemblyAngularVelocity = Vector3.zero end if char then for _, p in ipairs(char:GetChildren()) do if p:IsA("BasePart") and p ~= root then local pv = p.AssemblyLinearVelocity local ph = Vector3.new(pv.X, 0, pv.Z)
if ph.Magnitude > maxLin * 1.2 then local scale = (maxLin * 1.05) / ph.Magnitude p.AssemblyLinearVelocity = Vector3.new(pv.X * scale, pv.Y, pv.Z * scale) end if p.AssemblyAngularVelocity.Magnitude > maxAng then p.AssemblyAngularVelocity = Vector3.zero end end end end end) end function F.startAntiFlingShield() S.antiFlingShieldEnabled = true if _afsLoop then pcall(function() _afsLoop:Disconnect() end); _afsLoop = nil end _afsLoop = RunService.Heartbeat:Connect(function() if not S.antiFlingShieldEnabled then return end local char = LP.Character if not char then return end
local root = char:FindFirstChild("HumanoidRootPart") if not root then return end local aimOn = (S.autoBatEnabled == true) or (tpBatEnabled == true) or (S.antiBatBypassEnabled == true) local maxLin = aimOn and ANTI_FLING_AIMBOT_LIN or ANTI_FLING_MAX_LIN local maxAng = aimOn and ANTI_FLING_AIMBOT_ANG or ANTI_FLING_MAX_ANG _antiFlingApply(root, char, maxLin, maxAng) end) end function F.stopAntiFlingShield() S.antiFlingShieldEnabled = false if _afsLoop then pcall(function() _afsLoop:Disconnect() end); _afsLoop = nil end end
local removeAccConn = nil; local removeAccChildConn = nil; local removeAccActive = false local function isProtectedSkinAccessory(accessory) if not accessory then return false end if accessory:GetAttribute("VX7LocalOnly") or accessory:GetAttribute("ZurichSkinAssetId") or accessory:GetAttribute("PVSVisualSkin") then return true end local name = tostring(accessory.Name) return name:find("VX7_LocalOutfit_", 1, true) == 1 or name == "AuFfitAccessory" end local function isHatOrHairAccessory(accessory) if not accessory or not accessory:IsA("Accessory") or isProtectedSkinAccessory(accessory) then return false end local accessoryType = nil pcall(function() accessoryType = accessory.AccessoryType end) if accessoryType == Enum.AccessoryType.Hat or accessoryType == Enum.AccessoryType.Hair then return true end for _, item in ipairs(accessory:GetDescendants()) do if item:IsA("Attachment") and (item.Name == "HatAttachment" or item.Name == "HairAttachment") then return true end end
local lowerName = tostring(accessory.Name):lower() return lowerName:find("hair", 1, true) ~= nil or lowerName:find("hat", 1, true) ~= nil end local function removeCharAccessories(char) if not char then return end for _, child in ipairs(char:GetChildren()) do pcall(function() if child:IsA("Accessory") and isHatOrHairAccessory(child) then child:Destroy() end end) end end function F.startRemoveAccessories() removeAccActive = true; S.removeAccessoriesEnabled = true local function bindCharacter(char) if removeAccChildConn then removeAccChildConn:Disconnect(); removeAccChildConn = nil end
removeCharAccessories(char) if char then removeAccChildConn = char.ChildAdded:Connect(function(child) if not removeAccActive or not child:IsA("Accessory") then return end task.defer(function() if child.Parent == char then removeCharAccessories(char) end end) end) end end bindCharacter(LP.Character) if removeAccConn then removeAccConn:Disconnect() end removeAccConn = LP.CharacterAdded:Connect(function(char) task.wait(0.15) bindCharacter(char) end) end function F.stopRemoveAccessories() removeAccActive = false; S.removeAccessoriesEnabled = false
if removeAccConn then removeAccConn:Disconnect(); removeAccConn = nil end if removeAccChildConn then removeAccChildConn:Disconnect(); removeAccChildConn = nil end end local moveProxy = nil function F.ensureProxy() local c = LP.Character if not c then return nil end local root = c:FindFirstChild("HumanoidRootPart") if not root then return nil end if moveProxy and moveProxy.Parent == c then return moveProxy end if moveProxy then moveProxy:Destroy() end
moveProxy = Instance.new("Part"); moveProxy.Name = "CursedHub_MoveProxy"; moveProxy.Size = Vector3.new(1, 1, 1); moveProxy.Transparency = 1; moveProxy.CanCollide = false; moveProxy.Massless = true; moveProxy.Parent = c; local weld = Instance.new("WeldConstraint"); weld.Part0 = root; weld.Part1 = moveProxy; weld.Parent = moveProxy return moveProxy end function F.destroyProxy() if moveProxy then moveProxy:Destroy(); moveProxy = nil end end local infJumpEnabled = false; local holdInfJumpConn = nil; local infJumpInputConns = {}; local INF_JUMP_POWER = 55
local function applyJumpVel(root, y)
if not root or not root.Parent then return end pcall(function() local cv = root.AssemblyLinearVelocity root.AssemblyLinearVelocity = Vector3.new(cv.X, y, cv.Z) end) end
local function isJumpHeldDown(hum)
local held = false pcall(function() held = UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.ButtonA) or (hum and hum.Jump == true) end) return held end
local function startHoldInfJump() if holdInfJumpConn then return end holdInfJumpConn = RunService.Heartbeat:Connect(function()
if not infJumpEnabled then return end
local mode = S.infJumpMode or "v1"
local char = LP.Character if not char then return end
local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid") if not root or not hum then return end
local isJumpHeld = isJumpHeldDown(hum)
local cv = root.AssemblyLinearVelocity
if mode == "v2" then
if isJumpHeld and cv.Y < 30 then applyJumpVel(root, 50) end
cv = root.AssemblyLinearVelocity
if cv.Y < -40 then applyJumpVel(root, -40) end
else
if isJumpHeld and cv.Y < 35 then applyJumpVel(root, INF_JUMP_POWER) end
cv = root.AssemblyLinearVelocity
if cv.Y < -120 then applyJumpVel(root, -120) end
end end) end
local function stopHoldInfJump() if holdInfJumpConn then pcall(function() holdInfJumpConn:Disconnect() end) holdInfJumpConn = nil end end
local function v2TapBoost()
if not infJumpEnabled then return end if (S.infJumpMode or "v1") ~= "v2" then return end
local char = LP.Character if not char then return end
local root = char:FindFirstChild("HumanoidRootPart") if not root then return end
applyJumpVel(root, INF_JUMP_POWER)
task.delay(0.2, function()
if not infJumpEnabled or (S.infJumpMode or "v1") ~= "v2" then return end
local c2 = LP.Character local r2 = c2 and c2:FindFirstChild("HumanoidRootPart") local h2 = c2 and c2:FindFirstChildOfClass("Humanoid")
if r2 and isJumpHeldDown(h2) then applyJumpVel(r2, 50) end
end) end
function F.startInfJump() for _, c in ipairs(infJumpInputConns) do pcall(function() c:Disconnect() end) end infJumpInputConns = {}; stopHoldInfJump()
table.insert(infJumpInputConns, UIS.JumpRequest:Connect(function() if not infJumpEnabled then return end if (S.infJumpMode or "v1") == "v2" then v2TapBoost() end end))
table.insert(infJumpInputConns, UIS.InputBegan:Connect(function(input, gp) if gp or UIS:GetFocusedTextBox() then return end if not infJumpEnabled then return end if input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.ButtonA then if (S.infJumpMode or "v1") == "v2" then v2TapBoost() end end end))
startHoldInfJump() end
function F.stopInfJump() stopHoldInfJump() for _, c in ipairs(infJumpInputConns) do pcall(function() c:Disconnect() end) end infJumpInputConns = {} end
function F.setInfJumpMode(mode)
mode = (mode == "v2") and "v2" or "v1"; S.infJumpMode = mode if infJumpEnabled then F.startInfJump() else stopHoldInfJump() end end local mirrorTPPreviousY = {}; local mirrorTPLastTeleport = 0; local mirrorTPConn = nil local function mirrorTPAimbotActive() return (aimbotEnabled == true) or (tpBatEnabled == true) or (S.autoBatEnabled == true) or (_G.MirrorNormalAimbotOn == true) or (_G.MirrorAntiBypassAimbotOn == true) or (_G.MirrorAntiDesyncAimbotOn == true) or (F.isAimbotBatV2On and F.isAimbotBatV2On() == true) end local MIRROR_TP_DROP_THRESHOLD = 3; local MIRROR_TP_DOWN_Y = -7.00 local function mirrorTPTeleportDown()
local character = LP.Character; local root = character and character:FindFirstChild("HumanoidRootPart"); local humanoid = character and character:FindFirstChildOfClass("Humanoid") if not root or not humanoid or humanoid.Health <= 0 then return end local now = tick() if now - (mirrorTPLastTeleport or 0) < 0.08 then return end mirrorTPLastTeleport = now; local _, yaw = root.CFrame:ToEulerAnglesYXZ(); root.CFrame = CFrame.new(root.Position.X, MIRROR_TP_DOWN_Y, root.Position.Z) * CFrame.Angles(0, yaw, 0); root.Velocity = Vector3.zero
pcall(function() root.AssemblyLinearVelocity = Vector3.zero end) end function F.startMirrorTPDown() if mirrorTPConn then return end S.mirrorTPDownEnabled = true _G.MirrorSetTPDown = function(enabled) S.mirrorTPDownEnabled = enabled == true if not S.mirrorTPDownEnabled then mirrorTPPreviousY = {} end end mirrorTPConn = RunService.Heartbeat:Connect(function() if not S.mirrorTPDownEnabled then return end if not mirrorTPAimbotActive() then if next(mirrorTPPreviousY) then mirrorTPPreviousY = {} end return end for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then
local tr = plr.Character:FindFirstChild("HumanoidRootPart") if tr then local currentY = tr.Position.Y; local previousY = mirrorTPPreviousY[plr.UserId] if previousY and (previousY - currentY) >= MIRROR_TP_DROP_THRESHOLD then pcall(mirrorTPTeleportDown); mirrorTPPreviousY = {} return end mirrorTPPreviousY[plr.UserId] = currentY end end end end) end function F.stopMirrorTPDown() S.mirrorTPDownEnabled = false if mirrorTPConn then pcall(function() mirrorTPConn:Disconnect() end) mirrorTPConn = nil end mirrorTPPreviousY = {} end function F.startFloat() end function F.stopFloat() end
function F.setFloat(on) end function F.toggleFloat() end function F.getFloatSpeed() return 0 end function F.setFloatModeSpeed(v) end function F.cycleFloatMode() return "normal" end function F.setMirrorTPDown(on) if on then F.startMirrorTPDown() else F.stopMirrorTPDown() end if VS.setMirrorTPVisual then VS.setMirrorTPVisual(on == true) end end local aimbotEnabled = false; local tpBatEnabled = false; local tpBatMode = 1; local TP_BAT_KEY = Enum.KeyCode.V; local TP_BAT_CONTROLLER = Enum.KeyCode.ButtonY; local setTPBatVisual, tpBatUIState, tpBatModeLbl = nil, nil, nil
local setAimbotState, setTPBatState, getTPBatMode, findBatTool, getClosestAliveRoot local TP_BAT_MODES local startAimbot, stopAimbot, startTPBat, stopTPBat local function __initAimbotTPBat() 
-- ===== BAT V2 (portado da primeira source / Macho Hub) =====
local BV2 = {
    on = false,
    conn = nil,
    pingConn = nil,
    cd = false,
    speed = 55,
    lastSwing = 0,
    targetPlayer = nil,
    lastTargetPos = nil,
    targetVelocity = Vector3.zero,
    smoothedVelocity = Vector3.zero,
    velocityHistory = {},
    accelerationHistory = {},
    aerialVelocityHistory = {},
    previousDirection = nil,
    lastDirectionChangeTime = 0,
    airborneTime = 0,
    lastActivationTime = 0,
    currentPing = 0.1,
    realPingMs = 0,
}

local BV2CFG = {
    FOLLOW_SPEED = 55,
    ACTIVATE_DISTANCE = 13,
    MIN_FOLLOW_DISTANCE = 1,
    PREDICTION_TIME = 0.22,
    PREDICT_AHEAD = 3,
    MAX_VELOCITY_CHANGE = 150,
    VELOCITY_SMOOTHING = 0.2,
    MAX_HORIZONTAL_VELOCITY = 80,
    SERVER_TICKRATE = 1 / 60,
    MIN_PING_COMPENSATION = 0.03,
    MAX_PING_COMPENSATION = 0.25,
    ACCELERATION_PREDICTION_WEIGHT = 0.3,
    DIRECTION_CHANGE_DETECTION_TIME = 0.12,
    QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
    GRAVITY = 196.2,
    AIR_CONTROL_FACTOR = 0.8,
    MIN_AIRBORNE_TIME = 0.08,
}

local function batV2FindTool()
    local char = LP.Character
    if not char then return nil end

    local equipped = char:FindFirstChildOfClass("Tool")
    if equipped then
        local n = equipped.Name:lower()
        if n:find("bat", 1, true) or n:find("slap", 1, true) then return equipped end
    end

    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then
            return tool
        end
    end

    local backpack = LP:FindFirstChildOfClass("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then
                return tool
            end
        end
    end
    return nil
end

local function bv2Average(history)
    if #history == 0 then return Vector3.zero end
    local total = Vector3.zero
    for _, v in ipairs(history) do total += v end
    return total / #history
end

local function bv2Push(history, value, maximum)
    table.insert(history, value)
    if #history > maximum then table.remove(history, 1) end
end

local function bv2ResetTarget()
    BV2.targetPlayer = nil
    BV2.lastTargetPos = nil
    BV2.targetVelocity = Vector3.zero
    BV2.smoothedVelocity = Vector3.zero
    BV2.velocityHistory = {}
    BV2.accelerationHistory = {}
    BV2.aerialVelocityHistory = {}
    BV2.previousDirection = nil
    BV2.airborneTime = 0
end

local function batV2ClosestRoot()
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil, math.huge end
    local closest, closestDistance = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
            local targetHumanoid = player.Character:FindFirstChildOfClass("Humanoid")
            if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
                local distance = (targetRoot.Position - root.Position).Magnitude
                if distance < closestDistance then
                    closestDistance = distance
                    closest = targetRoot
                end
            end
        end
    end
    return closest, closestDistance
end

local function bv2ClosestPlayer(root)
    local closestDistance, closestPlayer = math.huge, nil
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local tRoot = player.Character:FindFirstChild("HumanoidRootPart")
            local tHum = player.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and tHum and tHum.Health > 0 then
                local d = (root.Position - tRoot.Position).Magnitude
                if d < closestDistance then
                    closestDistance = d
                    closestPlayer = player
                end
            end
        end
    end
    return closestPlayer
end

local function bv2ApplyAngularAim(root, direction)
    if direction.Magnitude < 0.01 then return end
    local crossVector = root.CFrame.LookVector:Cross(direction.Unit)
    local angle = math.asin(math.clamp(crossVector.Magnitude, -1, 1))
    root.AssemblyAngularVelocity = crossVector.Magnitude > 0.1 and crossVector.Unit * angle * 80 or Vector3.zero
end

local function bv2UpdatePing()
    local ok, value = pcall(function()
        return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if ok and type(value) == "number" then BV2.realPingMs = math.floor(value) end
    BV2.currentPing = math.clamp(BV2.realPingMs / 1000, BV2CFG.MIN_PING_COMPENSATION, BV2CFG.MAX_PING_COMPENSATION)
end

local function batV2Swing()
    local now = tick()
    if now - (BV2.lastSwing or 0) < 0.05 then return end
    if S.autoSwingEnabled == false then return end
    BV2.lastSwing = now
    pcall(function()
        local char = LP.Character
        local humanoid = char and char:FindFirstChildOfClass("Humanoid")
        local tool = batV2FindTool()
        if not tool then return end
        if tool.Parent ~= char and humanoid then
            pcall(function() humanoid:EquipTool(tool) end)
        end
        pcall(function() tool:Activate() end)
    end)
end

local function batV2Stop()
    BV2.on = false
    if BV2.conn then
        pcall(function() BV2.conn:Disconnect() end)
        BV2.conn = nil
    end
    BV2.pingConn = nil

    local char = LP.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if humanoid then pcall(function() humanoid.AutoRotate = true end) end
    if root then pcall(function() root.AssemblyAngularVelocity = Vector3.zero end) end
    bv2ResetTarget()
    BV2.lastActivationTime = 0
    BV2.cd = false
end

local function batV2Start()
    if BV2.conn then
        pcall(function() BV2.conn:Disconnect() end)
        BV2.conn = nil
    end

    pcall(function() if tpBatEnabled and stopTPBat then stopTPBat() end end)
    pcall(function() if F.stopAimbotV2 then F.stopAimbotV2() end end)
    pcall(function() if S.aimbotV2SetVisual then S.aimbotV2SetVisual(false) end end)
    pcall(function() if aimbotEnabled and stopAimbot then stopAimbot() end end)
    pcall(function() if S.autoBatEnabled and S.disableAutoBat then S.disableAutoBat() end end)

    local char = LP.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then return end

    bv2ResetTarget()
    BV2.on = true
    humanoid.AutoRotate = false

    local tool = batV2FindTool()
    if tool and tool.Parent ~= char then
        pcall(function() humanoid:EquipTool(tool) end)
    end

    if not BV2.pingConn then
        BV2.pingConn = true
        task.spawn(function()
            while BV2.pingConn do pcall(bv2UpdatePing); task.wait(0.5) end
        end)
    end

    BV2.conn = RunService.RenderStepped:Connect(function(deltaTime)
        if not BV2.on then batV2Stop(); return end

        BV2CFG.FOLLOW_SPEED = math.clamp(tonumber(BV2.speed) or 55, 1, 200)

        local cChar = LP.Character
        local cRoot = cChar and cChar:FindFirstChild("HumanoidRootPart")
        local cHum = cChar and cChar:FindFirstChildOfClass("Humanoid")
        if not cRoot or not cHum or cHum.Health <= 0 then return end
        cHum.AutoRotate = false
        root, humanoid = cRoot, cHum

        tool = cChar:FindFirstChildOfClass("Tool") or batV2FindTool()
        if tool and tool.Parent ~= cChar then
            pcall(function() cHum:EquipTool(tool) end)
        end

        BV2.targetPlayer = bv2ClosestPlayer(root)
        local tChar = BV2.targetPlayer and BV2.targetPlayer.Character
        local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
        local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
        if not tRoot or not tHum or tHum.Health <= 0 then bv2ResetTarget(); return end

        local targetPos = tRoot.Position
        local safeDt = math.max(deltaTime, 1 / 240)

        if BV2.lastTargetPos then
            local rawVelocity = (targetPos - BV2.lastTargetPos) / safeDt
            local velocityDelta = rawVelocity - BV2.targetVelocity
            if velocityDelta.Magnitude > BV2CFG.MAX_VELOCITY_CHANGE then
                rawVelocity = BV2.targetVelocity + velocityDelta.Unit * BV2CFG.MAX_VELOCITY_CHANGE
            end
            local horizontal = Vector3.new(rawVelocity.X, 0, rawVelocity.Z)
            if horizontal.Magnitude > BV2CFG.MAX_HORIZONTAL_VELOCITY then
                horizontal = horizontal.Unit * BV2CFG.MAX_HORIZONTAL_VELOCITY
                rawVelocity = Vector3.new(horizontal.X, rawVelocity.Y, horizontal.Z)
            end
            bv2Push(BV2.accelerationHistory, (rawVelocity - BV2.targetVelocity) / safeDt, 4)
            bv2Push(BV2.velocityHistory, rawVelocity, 8)
            BV2.targetVelocity = rawVelocity
            BV2.smoothedVelocity = BV2.smoothedVelocity:Lerp(rawVelocity, BV2CFG.VELOCITY_SMOOTHING)
        end
        BV2.lastTargetPos = targetPos

        local airborne = tHum.FloorMaterial == Enum.Material.Air
        BV2.airborneTime = airborne and (BV2.airborneTime + safeDt) or 0
        if airborne and BV2.airborneTime >= BV2CFG.MIN_AIRBORNE_TIME then
            bv2Push(BV2.aerialVelocityHistory, BV2.targetVelocity, 6)
        elseif not airborne then
            BV2.aerialVelocityHistory = {}
        end

        local predictionVelocity = BV2.smoothedVelocity
        if airborne and #BV2.aerialVelocityHistory > 0 then
            local aerial = bv2Average(BV2.aerialVelocityHistory)
            predictionVelocity = Vector3.new(aerial.X, BV2.targetVelocity.Y, aerial.Z) * BV2CFG.AIR_CONTROL_FACTOR
        end

        local quickTurn = false
        local horizontalVelocity = Vector3.new(BV2.targetVelocity.X, 0, BV2.targetVelocity.Z)
        if horizontalVelocity.Magnitude > 5 then
            local direction = horizontalVelocity.Unit
            if BV2.previousDirection and BV2.previousDirection:Dot(direction) < 0.5 then
                quickTurn = tick() - BV2.lastDirectionChangeTime < BV2CFG.DIRECTION_CHANGE_DETECTION_TIME
                BV2.lastDirectionChangeTime = tick()
            end
            BV2.previousDirection = direction
        end

        local serverDelay = BV2.currentPing + BV2CFG.SERVER_TICKRATE
        if quickTurn then serverDelay *= BV2CFG.QUICK_DIRECTION_CHANGE_MULTIPLIER end

        local predicted = targetPos + predictionVelocity * serverDelay
            + bv2Average(BV2.accelerationHistory) * BV2CFG.ACCELERATION_PREDICTION_WEIGHT * serverDelay * serverDelay * 0.5

        local leadTime = BV2CFG.PREDICTION_TIME * 1.1
        if airborne then
            predicted += predictionVelocity * leadTime + Vector3.new(0, -0.5 * BV2CFG.GRAVITY * leadTime * leadTime, 0)
        else
            predicted += predictionVelocity * leadTime
        end

        local flatPrediction = Vector3.new(predictionVelocity.X, 0, predictionVelocity.Z)
        if flatPrediction.Magnitude > 1 then
            predicted += flatPrediction.Unit * BV2CFG.PREDICT_AHEAD
        end

        local toTarget = predicted - root.Position
        bv2ApplyAngularAim(root, toTarget)

        if (targetPos - root.Position).Magnitude <= BV2CFG.ACTIVATE_DISTANCE
            and tick() - BV2.lastActivationTime >= 0.3 then
            if tool then pcall(function() tool:Activate() end) end
            BV2.lastActivationTime = tick()
        end

        if toTarget.Magnitude > BV2CFG.MIN_FOLLOW_DISTANCE then
            root.AssemblyLinearVelocity = toTarget.Unit * BV2CFG.FOLLOW_SPEED
        else
            root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.5, 0)
        end
    end)
end


-- ===== AIMBOT V2 (portado da segunda source / Eclipse Hub - Zurich predictive) =====
local AV2 = {
    on = false, conn = nil, pingConn = nil,
    targetPlayer = nil, lastTargetPos = nil,
    targetVelocity = Vector3.zero, smoothedVelocity = Vector3.zero,
    velocityHistory = {}, accelerationHistory = {}, aerialVelocityHistory = {}, verticalVelocityHistory = {},
    previousDirection = nil, lastDirectionChangeTime = 0,
    airborneTime = 0, lastYVelocity = 0, lastActivationTime = 0,
    currentPing = 0.1, realPingMs = 0,
}
local AV2CFG = {
    FOLLOW_SPEED = 55, ACTIVATE_DISTANCE = 13, MIN_FOLLOW_DISTANCE = 1,
    PREDICTION_TIME = 0.22, PREDICT_AHEAD = 3, MAX_VELOCITY_CHANGE = 150,
    VELOCITY_SMOOTHING = 0.2, MAX_HORIZONTAL_VELOCITY = 80, SERVER_TICKRATE = 1 / 60,
    MIN_PING_COMPENSATION = 0.03, MAX_PING_COMPENSATION = 0.25,
    ACCELERATION_PREDICTION_WEIGHT = 0.3, DIRECTION_CHANGE_DETECTION_TIME = 0.12,
    QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5, GRAVITY = 196.2, AIR_CONTROL_FACTOR = 0.8,
    MIN_AIRBORNE_TIME = 0.08,
}
local function av2Average(history)
    if #history == 0 then return Vector3.zero end
    local total = Vector3.zero
    for _, v in ipairs(history) do total += v end
    return total / #history
end
local function av2Push(history, value, maximum)
    table.insert(history, value)
    if #history > maximum then table.remove(history, 1) end
end
local function av2ResetTarget()
    AV2.targetPlayer = nil; AV2.lastTargetPos = nil
    AV2.targetVelocity = Vector3.zero; AV2.smoothedVelocity = Vector3.zero
    AV2.velocityHistory = {}; AV2.accelerationHistory = {}
    AV2.aerialVelocityHistory = {}; AV2.verticalVelocityHistory = {}
    AV2.previousDirection = nil; AV2.airborneTime = 0; AV2.lastYVelocity = 0
end
local function av2Nearest(root)
    local nearest, nearestDistance = nil, math.huge
    for _, candidate in ipairs(Players:GetPlayers()) do
        if candidate ~= LP and candidate.Character then
            local tRoot = candidate.Character:FindFirstChild("HumanoidRootPart")
            local tHum = candidate.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and tHum and tHum.Health > 0 then
                local d = (root.Position - tRoot.Position).Magnitude
                if d < nearestDistance then nearest, nearestDistance = candidate, d end
            end
        end
    end
    return nearest
end
local function av2Rotate(root, direction)
    if direction.Magnitude < 0.01 then return end
    local axis = root.CFrame.LookVector:Cross(direction.Unit)
    local angle = math.asin(math.clamp(axis.Magnitude, -1, 1))
    root.AssemblyAngularVelocity = axis.Magnitude > 0.01 and axis.Unit * angle * 80 or Vector3.zero
end
local function av2SamplePing()
    local ok, value = pcall(function()
        return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if ok and type(value) == "number" then AV2.realPingMs = math.floor(value) end
    AV2.currentPing = math.clamp(AV2.realPingMs / 1000, AV2CFG.MIN_PING_COMPENSATION, AV2CFG.MAX_PING_COMPENSATION)
end
local function av2Stop()
    AV2.on = false
    if AV2.conn then pcall(function() AV2.conn:Disconnect() end); AV2.conn = nil end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if hum then pcall(function() hum.AutoRotate = true end) end
    if root then pcall(function() root.AssemblyAngularVelocity = Vector3.zero end) end
    av2ResetTarget()
    AV2.lastActivationTime = 0
end
local function av2Start()
    if AV2.on then return end
    pcall(function() if F.stopAimbotBatV2 then F.stopAimbotBatV2() end end)
    pcall(function() if stopAimbot then stopAimbot() end end)
    pcall(function() if tpBatEnabled and setTPBatState then setTPBatState(false) end end)
    pcall(function() if VS and VS.setTPBatVisual then VS.setTPBatVisual(false) end end)
    pcall(function() if VS and VS.setAimbotVisual then VS.setAimbotVisual(false) end end)
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    av2Stop()
    AV2.on = true
    hum.AutoRotate = false
    local bat = batV2FindTool and batV2FindTool() or nil
    if bat and bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end
    if not AV2.pingConn then
        AV2.pingConn = true
        task.spawn(function()
            while AV2.pingConn do pcall(av2SamplePing); task.wait(0.5) end
        end)
    end
    AV2.conn = RunService.RenderStepped:Connect(function(dt)
        if not AV2.on then av2Stop(); return end
        local cChar = LP.Character
        local cRoot = cChar and cChar:FindFirstChild("HumanoidRootPart")
        local cHum = cChar and cChar:FindFirstChildOfClass("Humanoid")
        if not cRoot or not cHum or cHum.Health <= 0 then return end
        cHum.AutoRotate = false
        root, hum = cRoot, cHum
        bat = cChar:FindFirstChildOfClass("Tool") or (batV2FindTool and batV2FindTool() or nil)
        if bat and bat.Parent ~= cChar then pcall(function() cHum:EquipTool(bat) end) end

        AV2.targetPlayer = av2Nearest(root)
        local tChar = AV2.targetPlayer and AV2.targetPlayer.Character
        local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
        local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
        if not tRoot or not tHum or tHum.Health <= 0 then av2ResetTarget(); return end
        local targetPos = tRoot.Position
        local safeDt = math.max(dt, 1 / 240)
        if AV2.lastTargetPos then
            local rawVelocity = (targetPos - AV2.lastTargetPos) / safeDt
            local velocityDelta = rawVelocity - AV2.targetVelocity
            if velocityDelta.Magnitude > AV2CFG.MAX_VELOCITY_CHANGE then
                rawVelocity = AV2.targetVelocity + velocityDelta.Unit * AV2CFG.MAX_VELOCITY_CHANGE
            end
            local horizontal = Vector3.new(rawVelocity.X, 0, rawVelocity.Z)
            if horizontal.Magnitude > AV2CFG.MAX_HORIZONTAL_VELOCITY then
                horizontal = horizontal.Unit * AV2CFG.MAX_HORIZONTAL_VELOCITY
                rawVelocity = Vector3.new(horizontal.X, rawVelocity.Y, horizontal.Z)
            end
            av2Push(AV2.accelerationHistory, (rawVelocity - AV2.targetVelocity) / safeDt, 4)
            av2Push(AV2.velocityHistory, rawVelocity, 8)
            av2Push(AV2.verticalVelocityHistory, rawVelocity.Y, 5)
            AV2.targetVelocity = rawVelocity
            AV2.smoothedVelocity = AV2.smoothedVelocity:Lerp(rawVelocity, AV2CFG.VELOCITY_SMOOTHING)
        end
        AV2.lastTargetPos = targetPos

        local airborne = tHum.FloorMaterial == Enum.Material.Air
        AV2.airborneTime = airborne and (AV2.airborneTime + safeDt) or 0
        if airborne and AV2.airborneTime >= AV2CFG.MIN_AIRBORNE_TIME then
            av2Push(AV2.aerialVelocityHistory, AV2.targetVelocity, 6)
        elseif not airborne then
            AV2.aerialVelocityHistory = {}
        end
        local predictionVelocity = AV2.smoothedVelocity
        if airborne and #AV2.aerialVelocityHistory > 0 then
            local aerial = av2Average(AV2.aerialVelocityHistory)
            predictionVelocity = Vector3.new(aerial.X, AV2.targetVelocity.Y, aerial.Z) * AV2CFG.AIR_CONTROL_FACTOR
        end
        local quickTurn = false
        local horizontalVelocity = Vector3.new(AV2.targetVelocity.X, 0, AV2.targetVelocity.Z)
        if horizontalVelocity.Magnitude > 5 then
            local direction = horizontalVelocity.Unit
            if AV2.previousDirection and AV2.previousDirection:Dot(direction) < 0.5 then
                quickTurn = tick() - AV2.lastDirectionChangeTime < AV2CFG.DIRECTION_CHANGE_DETECTION_TIME
                AV2.lastDirectionChangeTime = tick()
            end
            AV2.previousDirection = direction
        end
        local serverDelay = AV2.currentPing + AV2CFG.SERVER_TICKRATE
        if quickTurn then serverDelay *= AV2CFG.QUICK_DIRECTION_CHANGE_MULTIPLIER end
        local predicted = targetPos + predictionVelocity * serverDelay
        local acceleration = av2Average(AV2.accelerationHistory)
        predicted += acceleration * AV2CFG.ACCELERATION_PREDICTION_WEIGHT * (serverDelay * serverDelay * 0.5)
        local predictionTime = AV2CFG.PREDICTION_TIME * 1.1
        if airborne then
            predicted += predictionVelocity * predictionTime
            predicted += Vector3.new(0, -0.5 * AV2CFG.GRAVITY * predictionTime * predictionTime, 0)
        else
            predicted += predictionVelocity * predictionTime
        end
        local flatPrediction = Vector3.new(predictionVelocity.X, 0, predictionVelocity.Z)
        if flatPrediction.Magnitude > 1 then predicted += flatPrediction.Unit * AV2CFG.PREDICT_AHEAD end
        local toTarget = predicted - root.Position
        av2Rotate(root, toTarget)
        if (targetPos - root.Position).Magnitude <= AV2CFG.ACTIVATE_DISTANCE and tick() - AV2.lastActivationTime >= 0.3 then
            if bat then pcall(function() bat:Activate() end) end
            AV2.lastActivationTime = tick()
        end
        if toTarget.Magnitude > AV2CFG.MIN_FOLLOW_DISTANCE then
            local speed = math.clamp(AV2CFG.FOLLOW_SPEED, 1, 120)
            root.AssemblyLinearVelocity = toTarget.Unit * speed
        else
            root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.5, 0)
        end
    end)
end
F.startAimbotV2 = av2Start
F.stopAimbotV2 = function() AV2.pingConn = nil; av2Stop() end
F.isAimbotV2On = function() return AV2.on == true end
F.setAimbotV2State = function(on)
    if on then
        S.aimbotMode = 2
        av2Start()
    else
        F.stopAimbotV2()
    end
    if S.aimbotV2SetVisual then pcall(function() S.aimbotV2SetVisual(AV2.on == true) end) end
    if VS.setAimbotVisual then pcall(function() VS.setAimbotVisual(AV2.on == true or aimbotEnabled == true) end) end
    if S.refreshAimbotMode then S.refreshAimbotMode() end
    if _G._VersincRefreshMobileStates then pcall(_G._VersincRefreshMobileStates) end
    if F.saveConfig then pcall(function() F.saveConfig() end) end
end
F.toggleAimbotV2 = function() F.setAimbotV2State(not AV2.on) end

F.startAimbotBatV2 = batV2Start
F.stopAimbotBatV2 = batV2Stop
F.isAimbotBatV2On = function() return BV2.on == true end
F.toggleAimbotBatV2 = function()
    if BV2.on then batV2Stop() else batV2Start() end
    if S.batV2SetVisual then pcall(function() S.batV2SetVisual(BV2.on == true) end) end
    if _G._VersincRefreshMobileStates then pcall(_G._VersincRefreshMobileStates) end
    if F.saveConfig then pcall(function() F.saveConfig() end) end
end
aimbotEnabled = false; local aimbotConn = nil; tpBatEnabled = false; local aimbotSwingCooldown = false; local AIMBOT_SPEED = 63; local AIMBOT_VERT_SPEED = 52; local AIMBOT_DISTANCE = -2.8; local AIMBOT_HEIGHT = 4.75; local AIMBOT_V_OFFSET = 1; local AIMBOT_MAX_TURN_RATE = 28; local AIMBOT_SWING_DIST = 5; local AIMBOT_SWING_CD = 0.3; local _aimbotLastSwing = 0 findBatTool = function()
local char = LP.Character if not char then return nil end for _, t in ipairs(char:GetChildren()) do if t:IsA("Tool") and (t.Name:lower():find("bat") or t.Name:lower():find("slap")) then return t end end local bp = LP:FindFirstChild("Backpack") or LP:FindFirstChildOfClass("Backpack") if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") and (t.Name:lower():find("bat") or t.Name:lower():find("slap")) then return t end end end return nil end local function swingBatTool() if aimbotSwingCooldown then return end aimbotSwingCooldown = true pcall(function() local bat = findBatTool()
local char = LP.Character if not bat or not char then return end local hum = char:FindFirstChildOfClass("Humanoid") if bat.Parent ~= char and hum then pcall(function() hum:EquipTool(bat) end) end local remote = bat:FindFirstChildOfClass("RemoteEvent") if remote then pcall(function() remote:FireServer() end) else pcall(function() bat:Activate() end) end end) task.delay(0.09, function() aimbotSwingCooldown = false end) end local _closestCache, _closestCacheAt = nil, 0 getClosestAliveRoot = function() local now = os.clock(); local ttl = _IS_MOBILE and 0.07 or 0.025
if _closestCache and (now - _closestCacheAt) < ttl then if _closestCache.Parent then return _closestCache end end local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not root then return nil end local closest, minDist = nil, math.huge for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then local tRoot = plr.Character:FindFirstChild("HumanoidRootPart"); local hum = plr.Character:FindFirstChildOfClass("Humanoid") if tRoot and hum and hum.Health > 0 then local d = (tRoot.Position - root.Position).Magnitude if d < minDist then
minDist = d; closest = tRoot end end end end _closestCache, _closestCacheAt = closest, now return closest end

-- ===== AIMBOT V1 (substituido pela logica da segunda source / adapt bat aimbot) =====
local BAT_AIMBOT_SPEED = 58
local _aimbotPrevAutoRotate = nil
startAimbot = function()
    if aimbotConn then return end
    if tpBatEnabled then return end
    pcall(function()
        if K7 and K7.bodyLockEnabled then
            S._bodyLockPausedByCombat = true
            if K7.stopBodyLock then K7.stopBodyLock() end
            if VS and VS.setBodyLockVisual then VS.setBodyLockVisual(false) end
        end
    end)

    local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum0 then
        if _aimbotPrevAutoRotate == nil then _aimbotPrevAutoRotate = hum0.AutoRotate end
        hum0.AutoRotate = false
    end
    aimbotEnabled = true

    aimbotConn = RunService.RenderStepped:Connect(function()
        if not aimbotEnabled then return end
        if tpBatEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end
        if hum.AutoRotate then hum.AutoRotate = false end

        if not char:FindFirstChildOfClass("Tool") then
            local bat = findBatTool and findBatTool() or nil
            if bat then pcall(function() hum:EquipTool(bat) end) end
        end

        local target = getClosestAliveRoot and getClosestAliveRoot() or nil
        if not target then return end

        local targetVelocity = target.AssemblyLinearVelocity
        local position = root.Position
        local targetPos = target.Position

        local lead = targetPos + targetVelocity * 0.14 + target.CFrame.LookVector * 0.3 - position
        local flat = Vector3.new(lead.X, 0, lead.Z)
        local unit = flat.Magnitude > 0 and flat.Unit or Vector3.zero

        local vertical = (targetPos.Y + 3.7 - position.Y) * 19.5 + targetVelocity.Y * 0.8
        if hum.FloorMaterial ~= Enum.Material.Air then
            vertical = math.max(vertical, 13)
        end

        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(
            Vector3.new(unit.X * BAT_AIMBOT_SPEED, math.clamp(vertical, -70, 110), unit.Z * BAT_AIMBOT_SPEED),
            0.2
        )

        local aimAt = targetPos + targetVelocity * math.clamp(targetVelocity.Magnitude / 150, 0.05, 0.2)
        if (aimAt - position).Magnitude > 0.1 then
            local goal = CFrame.lookAt(position, aimAt)
            local rx, ry, rz = (root.CFrame:Inverse() * goal):ToEulerAnglesXYZ()
            root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(
                math.clamp(rx, -2.5, 2.5) * 42,
                math.clamp(ry, -2.5, 2.5) * 42,
                math.clamp(rz, -2.5, 2.5) * 42
            ))
        end

        if (root.Position - targetPos).Magnitude <= 8 then
            if swingBatTool then pcall(swingBatTool) end
        end
    end)
end
stopAimbot = function()
    aimbotEnabled = false
    if aimbotConn then aimbotConn:Disconnect(); aimbotConn = nil end
    if not tpBatEnabled then
        local c = LP.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        local hum2 = c and c:FindFirstChildOfClass("Humanoid")
        if hum2 then
            hum2.AutoRotate = (_aimbotPrevAutoRotate == nil) and true or _aimbotPrevAutoRotate
            hum2.PlatformStand = false
            pcall(function() hum2:ChangeState(Enum.HumanoidStateType.Running) end)
        end
        if root then
            root.AssemblyLinearVelocity = Vector3.new(0, -0.1, 0)
            root.AssemblyAngularVelocity = Vector3.zero
        end
    end
    _aimbotPrevAutoRotate = nil
    aimbotSwingCooldown = false
    pcall(function()
        if S._bodyLockPausedByCombat and not tpBatEnabled and K7 and K7.startBodyLock then
            S._bodyLockPausedByCombat = false
            K7.startBodyLock()
            if VS and VS.setBodyLockVisual then VS.setBodyLockVisual(true) end
        end
    end)
end
setAimbotState = function(on)
 if on then
  pcall(function() if F.stopAimbotBatV2 then F.stopAimbotBatV2() end end)
  pcall(function() if F.stopAimbotBypassAntiBat then F.stopAimbotBypassAntiBat() end end)
  if (S.aimbotMode or 1) == 2 then
   pcall(function() if stopAimbot then stopAimbot() end end)
   av2Start()
  else
   if AV2.on then F.stopAimbotV2() end
   startAimbot()
  end
 else
  if AV2.on then F.stopAimbotV2() end
  pcall(function() if stopAimbot then stopAimbot() end end)
 end
 if VS.setAimbotVisual then VS.setAimbotVisual(aimbotEnabled or AV2.on) end
 if S.aimbotV2SetVisual then S.aimbotV2SetVisual(AV2.on) end
 if _G._VersincRefreshMobileStates then pcall(_G._VersincRefreshMobileStates) end
 if F.saveConfig then pcall(function() F.saveConfig(true) end) end
end
F.setAimbotMode = function(mode)
 mode = mode == 2 and 2 or 1
 if S.aimbotMode == mode then return end
 local wasOn = aimbotEnabled or AV2.on
 if wasOn then setAimbotState(false) end
 S.aimbotMode = mode
 if wasOn then setAimbotState(true) end
 if S.refreshAimbotMode then S.refreshAimbotMode() end
 if F.saveConfig then pcall(function() F.saveConfig() end) end
end
local function isAimbotAnyOn() return aimbotEnabled == true or AV2.on == true or (F.isAimbotBatV2On and F.isAimbotBatV2On() == true) end local tpBatConn, tpBatSwingCd, tpBatWasAimbot = nil, false, false TP_BAT_MODES = { [1] = { name = "V1", speed = 110, height = 1.1, hitDist = 15, doTP = true, sureHit = true }, }
tpBatMode = 1
 getTPBatMode = function() return TP_BAT_MODES[tpBatMode] or TP_BAT_MODES[1] end local function tpBatSwing() if tpBatSwingCd then return end if S.autoSwingEnabled == false then return end tpBatSwingCd = true task.delay(0.02, function() tpBatSwingCd = false end) pcall(function() local char = LP.Character if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid"); local bat = findBatTool and findBatTool() or nil if not bat then for _, t in ipairs(char:GetChildren()) do if t:IsA("Tool") then local n = t.Name:lower() if n:find("bat") or n:find("slap") or n:find("glove") then bat = t; break end end end end if not bat then local bp = LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack") if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then local n = t.Name:lower() if n:find("bat") or n:find("slap") or n:find("glove") then bat = t; break end end end end end
if not bat or not hum then return end if bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end for _ = 1, 3 do pcall(function() bat:Activate() end) local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildWhichIsA("RemoteEvent") if remote then pcall(function() remote:FireServer() end) end end local rf0 = bat:FindFirstChildWhichIsA("RemoteFunction") if rf0 then pcall(function() rf0:InvokeServer() end) end end) end local function tpBatAntiDie(char, hum) pcall(function() hum.MaxHealth = math.max(hum.MaxHealth, 100) hum.Health = hum.MaxHealth; hum.BreakJointsOnDeath = false; hum.RequiresNeck = false; hum.PlatformStand = false; hum.Sit = false pcall(function()
hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false); hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false); hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false) end) local st = hum:GetState() if st == Enum.HumanoidStateType.Dead or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then hum:ChangeState(Enum.HumanoidStateType.Running) end if not char:FindFirstChild("K7TPBatFF") then
local ff = Instance.new("ForceField"); ff.Name = "K7TPBatFF"; ff.Visible = false; ff.Parent = char end end) end local function tpBatAntiFling(char, root) pcall(function() local maxLin, maxAng = 85, 15 local v = root.AssemblyLinearVelocity if v.Magnitude > maxLin then root.AssemblyLinearVelocity = v.Unit * maxLin end if root.AssemblyAngularVelocity.Magnitude > maxAng then root.AssemblyAngularVelocity = Vector3.zero end for _, p in ipairs(char:GetChildren()) do if p:IsA("BasePart") and p ~= root then if p.AssemblyLinearVelocity.Magnitude > maxLin * 1.1 then
p.AssemblyLinearVelocity = p.AssemblyLinearVelocity.Unit * maxLin end if p.AssemblyAngularVelocity.Magnitude > maxAng then p.AssemblyAngularVelocity = Vector3.zero end end end end) end local function tpBatApplyBypass(root, targetRoot) if not root or not targetRoot then return end pcall(function() if sethiddenproperty then sethiddenproperty(root, "PhysicsRepRootPart", targetRoot) end end) pcall(function() local m = targetRoot.Parent local hum = m and m:FindFirstChildOfClass("Humanoid") if hum then hum:SetStateEnabled(Enum.HumanoidStateType.Physics, true) end end) end
local _tpBatBypassCD = false
local function tpBatBypassSwing() if _tpBatBypassCD then return end if S.autoSwingEnabled == false then return end _tpBatBypassCD = true task.delay(0.015, function() _tpBatBypassCD = false end) pcall(function() local char = LP.Character if not char then return end local hum = char:FindFirstChildOfClass("Humanoid") local bat = findBatTool and findBatTool() or nil if not bat or not hum then return end if bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end for _ = 1, 4 do pcall(function() bat:Activate() end) local ev = bat:FindFirstChildWhichIsA("RemoteEvent") if ev then pcall(function() ev:FireServer() end) end end local rf = bat:FindFirstChildWhichIsA("RemoteFunction") if rf then pcall(function() rf:InvokeServer() end) end end) end
local function tpBatLoopV1() return RunService.Heartbeat:Connect(function() if not tpBatEnabled then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid") if not root or not hum or hum.Health <= 0 then return end pcall(function() local bat = findBatTool and findBatTool() or nil
if bat and bat.Parent ~= char then hum:EquipTool(bat) end end) tpBatAntiDie(char, hum) local targetRoot = getClosestAliveRoot and getClosestAliveRoot() or nil if not targetRoot or not targetRoot.Parent then return end pcall(function() if sethiddenproperty then sethiddenproperty(root, "PhysicsRepRootPart", targetRoot) end end) local back = targetRoot.CFrame.LookVector
local flatBack = Vector3.new(back.X, 0, back.Z); local offset = (flatBack.Magnitude < 0.05) and Vector3.new(0, 1.1, 1.6) or (Vector3.new(0, 1.1, 0) - flatBack.Unit * 1.6); local targetPos = targetRoot.Position + offset; local dist = (root.Position - targetPos).Magnitude if dist > 3 then root.CFrame = CFrame.new(targetPos, targetRoot.Position); root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero elseif dist > 1.1 then local dir = targetPos - root.Position; local flatDir = Vector3.new(dir.X, 0, dir.Z) if flatDir.Magnitude > 0.05 then
root.AssemblyLinearVelocity = flatDir.Unit * math.min(130, dist * 18) + Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.2, 0) end local flat = Vector3.new(targetRoot.Position.X - root.Position.X, 0, targetRoot.Position.Z - root.Position.Z) if flat.Magnitude > 0.1 then root.CFrame = CFrame.new(root.Position, root.Position + flat.Unit) end else local flat = Vector3.new(targetRoot.Position.X - root.Position.X, 0, targetRoot.Position.Z - root.Position.Z) if flat.Magnitude > 0.1 then root.CFrame = CFrame.new(root.Position, root.Position + flat.Unit) end
local v = root.AssemblyLinearVelocity; root.AssemblyLinearVelocity = Vector3.new(v.X * 0.5, math.max(v.Y, -10), v.Z * 0.5) end pcall(function() local cam = workspace.CurrentCamera if cam then cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position) end end) tpBatApplyBypass(root, targetRoot) tpBatSwing() tpBatBypassSwing() tpBatSwing() tpBatAntiFling(char, root) end) end local _v2StickyTarget = nil
local function tpBatLoopV2()
-- ================= TP BAT V2 (motor Flow/Blod classic - portado e melhorado) =================
local _v2Token = 0
local function getClosestRootV2()
local char = LP.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
if not root then return nil, math.huge end
local closest, minDist = nil, math.huge
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LP and plr.Character then
local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
local hum = plr.Character:FindFirstChildOfClass("Humanoid")
if tRoot and hum and hum.Health > 0 then
local dist = (tRoot.Position - root.Position).Magnitude
if dist < minDist then minDist = dist; closest = tRoot end
end
end
end
return closest, minDist
end
pcall(function()
local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum0 then
hum0.AutoRotate = false
pcall(function()
hum0.BreakJointsOnDeath = false
hum0:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
end)
end
end)
-- loop de TP + camera + desync do rep root (roda em paralelo ao chase)
_v2Token = _v2Token + 1
local token = _v2Token
task.spawn(function()
while tpBatEnabled and tpBatMode == 2 and token == _v2Token do
task.wait(0.05)
if not tpBatEnabled or tpBatMode ~= 2 then break end
local ok = pcall(function()
local target = select(1, getClosestRootV2())
if not target then return end
local char = LP.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not hrp then return end
local targetPos = target.Position + Vector3.new(0, 0.9, 0)
if (hrp.Position - targetPos).Magnitude > 8 then
hrp.CFrame = CFrame.new(targetPos)
hrp.AssemblyAngularVelocity = Vector3.zero
end
local cam = workspace.CurrentCamera
if cam then cam.CFrame = CFrame.new(cam.CFrame.Position, target.Position) end
if sethiddenproperty then
pcall(function() sethiddenproperty(hrp, "PhysicsRepRootPart", target) end)
end
end)
if not ok then task.wait(0.05) end
end
end)
-- chase loop (RenderStepped): velocidade + altura + giro suave
return RunService.RenderStepped:Connect(function()
if not tpBatEnabled or tpBatMode ~= 2 then return end
local char = LP.Character
if not char then return end
local root = char:FindFirstChild("HumanoidRootPart")
local hum = char:FindFirstChildOfClass("Humanoid")
if not root or not hum or hum.Health <= 0 then return end
if tpBatAntiDie then tpBatAntiDie(char, hum) end
if not char:FindFirstChildOfClass("Tool") then
pcall(function()
local bat = findBatTool and findBatTool() or nil
if bat then hum:EquipTool(bat) end
end)
end
local target, targetDist = getClosestRootV2()
if not target then return end
tpBatApplyBypass(root, target)
local myPos = root.Position
local targetPos = target.Position
local direction = targetPos - myPos
local flatDir = Vector3.new(direction.X, 0, direction.Z)
if flatDir.Magnitude > 0 then flatDir = flatDir.Unit else flatDir = Vector3.zero end
local chaseSpeed = 58
local desiredHeight = targetPos.Y + 3.7
local yVel = (desiredHeight - myPos.Y) * 19.5
if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
yVel = math.clamp(yVel, -70, 110)
local desiredVel = Vector3.new(flatDir.X * chaseSpeed, yVel, flatDir.Z * chaseSpeed)
root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)
local toTarget = targetPos - myPos
if toTarget.Magnitude > 0.1 then
local goalCF = CFrame.lookAt(myPos, targetPos)
local diffCF = root.CFrame:Inverse() * goalCF
local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
rx = math.clamp(rx, -2.5, 2.5)
ry = math.clamp(ry, -2.5, 2.5)
rz = math.clamp(rz, -2.5, 2.5)
root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42))
end
if targetDist <= 13 then tpBatSwing() tpBatBypassSwing() end
end)
end
local function tpBatLoopV3() local sureCD = false local function sureHitSwing() if S.autoSwingEnabled == false then return end if sureCD then return end sureCD = true pcall(function() local bat = findBatTool and findBatTool() or nil local char = LP.Character if not bat or not char then return end local hum = char:FindFirstChildOfClass("Humanoid") if bat.Parent ~= char and hum then
pcall(function() hum:EquipTool(bat) end) end for _ = 1, 3 do pcall(function() bat:Activate() end) local ev = bat:FindFirstChildWhichIsA("RemoteEvent") if ev then pcall(function() ev:FireServer() end) end end local rf = bat:FindFirstChildWhichIsA("RemoteFunction") if rf then pcall(function() rf:InvokeServer() end) end end) task.delay(0.045, function() sureCD = false end) end local function camLookFlat() local cam = workspace.CurrentCamera local look if cam then look = cam.CFrame.LookVector else
local c = LP.Character; local r = c and c:FindFirstChild("HumanoidRootPart"); look = r and r.CFrame.LookVector or Vector3.new(0, 0, -1) end local flat = Vector3.new(look.X, 0, look.Z) if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) end return flat.Unit end return RunService.Heartbeat:Connect(function() if not tpBatEnabled then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid") if not root or not hum or hum.Health <= 0 then return end
if tpBatAntiDie then tpBatAntiDie(char, hum) end pcall(function() local bat = findBatTool and findBatTool() or nil if bat and bat.Parent ~= char then hum:EquipTool(bat) end end) local targetRoot = getClosestAliveRoot and getClosestAliveRoot() or nil if not targetRoot or not targetRoot.Parent then return end pcall(function() if sethiddenproperty then sethiddenproperty(root, "PhysicsRepRootPart", targetRoot) end end) local look = camLookFlat()
local tVel = targetRoot.AssemblyLinearVelocity or Vector3.zero; local pred = targetRoot.Position + Vector3.new(tVel.X, 0, tVel.Z) * 0.08; local standDist = 2.0; local standPos = pred - look * standDist + Vector3.new(0, 0.55, 0); local faceAt = Vector3.new(pred.X, standPos.Y, pred.Z); local goal = CFrame.lookAt(standPos, faceAt); root.CFrame = root.CFrame:Lerp(goal, 0.62); local v = root.AssemblyLinearVelocity; root.AssemblyLinearVelocity = Vector3.new(v.X * 0.35, v.Y, v.Z * 0.35) pcall(function() local cam = workspace.CurrentCamera if cam then
cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position + Vector3.new(0, 0.5, 0)) end end) tpBatApplyBypass(root, targetRoot) sureHitSwing() tpBatBypassSwing() if tpBatAntiFling then tpBatAntiFling(char, root) end end) end startTPBat = function() pcall(function() if F.stopAimbotBatV2 then F.stopAimbotBatV2() end end) if tpBatConn then pcall(function() tpBatConn:Disconnect() end) tpBatConn = nil end tpBatEnabled = true if tpBatMode ~= 1 and tpBatMode ~= 2 and tpBatMode ~= 3 then tpBatMode = 1 end pcall(function() if K7 and K7.bodyLockEnabled then S._bodyLockPausedByCombat = true if K7.stopBodyLock then K7.stopBodyLock() end end end) if aimbotEnabled or (S.antiBatBypassEnabled == true) then
tpBatWasAimbot = true pcall(function() if stopAimbot then stopAimbot() end end) pcall(function() if F.stopAimbotBypassAntiBat then F.stopAimbotBypassAntiBat() end end) else tpBatWasAimbot = false end if S.autoBatEnabled then pcall(function() if S.disableAutoBat then S.disableAutoBat() end end) end pcall(function() if F.destroyProxy then F.destroyProxy() end end) local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") if hum0 then hum0.AutoRotate = false pcall(function() hum0.BreakJointsOnDeath = false hum0:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end) end
tpBatMode = 1 tpBatConn = tpBatLoopV1() if tpBatUIState then tpBatUIState(true) end if VS and VS.setTPBatVisual then pcall(function() VS.setTPBatVisual(true) end) end end stopTPBat = function() tpBatEnabled = false if tpBatConn then pcall(function() tpBatConn:Disconnect() end) tpBatConn = nil end tpBatSwingCd = false; local c = LP.Character; local root = c and c:FindFirstChild("HumanoidRootPart") if root then root.AssemblyAngularVelocity = Vector3.zero pcall(function()
if sethiddenproperty then sethiddenproperty(root, "PhysicsRepRootPart", root) end end) end pcall(function() if c then local ff = c:FindFirstChild("K7TPBatFF") if ff then ff:Destroy() end end end) local hum2 = c and c:FindFirstChildOfClass("Humanoid") if hum2 then hum2.AutoRotate = true pcall(function() hum2.BreakJointsOnDeath = true hum2.RequiresNeck = true; hum2:SetStateEnabled(Enum.HumanoidStateType.Dead, true); hum2:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true); hum2:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true); hum2:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
end) end if tpBatWasAimbot then tpBatWasAimbot = false task.defer(function() if not tpBatEnabled and setAimbotState then setAimbotState(true) if VS and VS.setAimbotVisual then pcall(function() VS.setAimbotVisual(true) end) end end end) end if tpBatUIState then tpBatUIState(false) end if VS and VS.setTPBatVisual then pcall(function() VS.setTPBatVisual(false) end) end task.defer(function() pcall(function() if S._bodyLockPausedByCombat and not aimbotEnabled and not tpBatEnabled and K7 and K7.startBodyLock then S._bodyLockPausedByCombat = false; K7.startBodyLock()
if VS and VS.setBodyLockVisual then VS.setBodyLockVisual(true) end end end) end) end setTPBatState = function(on) if on then startTPBat() else stopTPBat() end end local antiBatBypassLockEnabled = false; local AceAntiBypassAimbot = { conn = nil, swingCooldown = false, prevAutoRotate = nil }; local AceAntiBypassAimbotSpeed = 58; local AceAntiBypassLaggerAimbotSpeed = 40 local function GetAntiBypassAimbotSpeed() if S.laggerToggled then return tonumber(AceAntiBypassLaggerAimbotSpeed) or 40 end return tonumber(AceAntiBypassAimbotSpeed) or 58 end local function AntiBypassGetClosest()
local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not root then return nil, math.huge end local closest, minDist = nil, math.huge for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then local tRoot = plr.Character:FindFirstChild("HumanoidRootPart"); local hum = plr.Character:FindFirstChildOfClass("Humanoid") if tRoot and hum and hum.Health > 0 then local dist = (tRoot.Position - root.Position).Magnitude if dist < minDist then minDist = dist; closest = tRoot end end end end return closest, minDist end local function AntiBypassFindBat()
if findBatTool then return findBatTool() end local char = LP.Character if not char then return nil end for _, tool in ipairs(char:GetChildren()) do if tool:IsA("Tool") then local n = tool.Name:lower() if n:find("bat") or n:find("slap") then return tool end end end local bp = LP:FindFirstChild("Backpack") if bp then for _, tool in ipairs(bp:GetChildren()) do if tool:IsA("Tool") then local n = tool.Name:lower() if n:find("bat") or n:find("slap") then return tool end end end end return nil end local function AntiBypassTrySwing() if AceAntiBypassAimbot.swingCooldown then return end
if S.autoSwingEnabled == false then return end AceAntiBypassAimbot.swingCooldown = true pcall(function() local char = LP.Character if not char then return end local bat = AntiBypassFindBat() if not bat then return end local hum = char:FindFirstChildOfClass("Humanoid") if bat.Parent ~= char and hum then pcall(function() hum:EquipTool(bat) end) end pcall(function() bat:Activate() end) local ev = bat:FindFirstChildWhichIsA("RemoteEvent") if ev then pcall(function() ev:FireServer() end) end end) task.delay(0.03, function() AceAntiBypassAimbot.swingCooldown = false end) end
function F.startAimbotBypassAntiBat() pcall(function() if tpBatEnabled and stopTPBat then stopTPBat() end end) pcall(function() if aimbotEnabled and stopAimbot then stopAimbot() end end) pcall(function() if S.autoBatEnabled and S.disableAutoBat then S.disableAutoBat() end end) if AceAntiBypassAimbot.conn then pcall(function() AceAntiBypassAimbot.conn:Disconnect() end) AceAntiBypassAimbot.conn = nil end antiBatBypassLockEnabled = true; S.antiBatBypassEnabled = true; local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") if hum0 then
AceAntiBypassAimbot.prevAutoRotate = hum0.AutoRotate; hum0.AutoRotate = false end pcall(function() F.destroyProxy() end) local bypassTick = 0; local _bpTarget, _bpDist, _bpLastScan = nil, math.huge, 0 AceAntiBypassAimbot.conn = RunService.Heartbeat:Connect(function() if not antiBatBypassLockEnabled then return end bypassTick = bypassTick + 1 if bypassTick % (_IS_MOBILE and 3 or 8) == 0 then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid")
if not root or not hum then return end if bypassTick % 5 == 0 then local bat = AntiBypassFindBat() if bat and bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end end local now = os.clock() if (now - _bpLastScan) >= (_IS_MOBILE and 0.08 or 0.03) then _bpLastScan = now; _bpTarget, _bpDist = AntiBypassGetClosest() end local target, targetDist = _bpTarget, _bpDist if not target then return end local myPos = root.Position; local targetPos = target.Position; local direction = targetPos - myPos; local flatDir = Vector3.new(direction.X, 0, direction.Z) if flatDir.Magnitude > 0 then
flatDir = flatDir.Unit else flatDir = Vector3.zero end local chaseSpeed = GetAntiBypassAimbotSpeed(); local desiredHeight = targetPos.Y + 3.7; local yVel = (desiredHeight - myPos.Y) * 19.5 if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end yVel = math.clamp(yVel, -70, 110); local desiredVel = Vector3.new(flatDir.X * chaseSpeed, yVel, flatDir.Z * chaseSpeed); root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8); local toTarget = targetPos - myPos if toTarget.Magnitude > 0.1 then
local goalCF = CFrame.lookAt(myPos, targetPos); local diffCF = root.CFrame:Inverse() * goalCF; local rx, ry, rz = diffCF:ToEulerAnglesXYZ(); rx = math.clamp(rx, -2.5, 2.5); ry = math.clamp(ry, -2.5, 2.5); rz = math.clamp(rz, -2.5, 2.5); root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42)) end if targetDist <= 8 then AntiBypassTrySwing() end end) if VS and VS.setAntiBatBypassVisual then pcall(function() VS.setAntiBatBypassVisual(true) end) end end function F.stopAimbotBypassAntiBat()
antiBatBypassLockEnabled = false; S.antiBatBypassEnabled = false if AceAntiBypassAimbot.conn then pcall(function() AceAntiBypassAimbot.conn:Disconnect() end) AceAntiBypassAimbot.conn = nil end AceAntiBypassAimbot.swingCooldown = false; local c = LP.Character; local root = c and c:FindFirstChild("HumanoidRootPart") if root then pcall(function() root.AssemblyAngularVelocity = Vector3.zero end) end local hum = c and c:FindFirstChildOfClass("Humanoid") if hum then local prev = AceAntiBypassAimbot.prevAutoRotate; hum.AutoRotate = (prev == nil) and true or prev end
AceAntiBypassAimbot.prevAutoRotate = nil if VS and VS.setAntiBatBypassVisual then pcall(function() VS.setAntiBatBypassVisual(false) end) end end end local cursedInstaReset local K7 = { fovEnabled = false, fovValue = 80, lineESPEnabled = false, speedESPEnabled = false, animPackEnabled = false, animPackName = "Tryhard", animPackIndex = 1, headlessEnabled = false, korbloxEnabled = false, bodyLockEnabled = false, bodyLockRadius = 60, medusaResetEnabled = false, currentSkyTheme = "Off", skyThemeIndex = 1, } K7.headIndicator = nil K7.headSpeedConn = nil function K7.updateHeadIndicatorTheme()
local indicator = K7.headIndicator if not indicator then return end local accent = S.themeColor or Color3.fromRGB(245, 245, 247) if indicator.discord then indicator.discord.TextColor3 = accent end if indicator.best then indicator.best.TextColor3 = accent end if indicator.hubName then indicator.hubName.TextColor3 = accent end if indicator.speed then indicator.speed.TextColor3 = accent end if indicator.divider then indicator.divider.BackgroundColor3 = accent end end function K7.setupHeadIndicator(char) char = char or LP.Character; local head = char and (char:FindFirstChild("Head") or char:WaitForChild("Head", 5)) if not head then return end local old = head:FindFirstChild("BHubHeadIndicator")
if old then old:Destroy() end
local bb = Instance.new("BillboardGui"); bb.Name = "BHubHeadIndicator"; bb.Size = UDim2.new(0, 240, 0, 118); bb.StudsOffset = Vector3.new(0, 3.6, 0); bb.ClipsDescendants = false; bb.LightInfluence = 0; bb.AlwaysOnTop = true; bb.MaxDistance = 600; bb.Adornee = head; bb.Parent = head; local accent = S.themeColor or Color3.fromRGB(245, 245, 247); local bestLbl = Instance.new("TextLabel"); bestLbl.Name = "BestFree"; bestLbl.Size = UDim2.new(1, 0, 0, 20); bestLbl.AnchorPoint = Vector2.new(0.5, 0.5); bestLbl.Position = UDim2.new(0.5, 0, 0, 12); bestLbl.BackgroundTransparency = 1; bestLbl.Text = "BEST FREE DUEL"; bestLbl.TextColor3 = accent; bestLbl.Font = Enum.Font.GothamBlack; bestLbl.TextSize = 16; bestLbl.TextStrokeTransparency = 0; bestLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); bestLbl.Parent = bb; local nameLbl = Instance.new("TextLabel"); nameLbl.Name = "HubName"; nameLbl.Size = UDim2.new(1, 0, 0, 20); nameLbl.AnchorPoint = Vector2.new(0.5, 0.5); nameLbl.Position = UDim2.new(0.5, 0, 0, 33); nameLbl.BackgroundTransparency = 1; nameLbl.Text = "BHUB DUELS"; nameLbl.TextColor3 = accent; nameLbl.Font = Enum.Font.GothamBlack; nameLbl.TextSize = 16; nameLbl.TextStrokeTransparency = 0; nameLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); nameLbl.Parent = bb; local discordLbl = Instance.new("TextLabel"); discordLbl.Name = "Discord"; discordLbl.Size = UDim2.new(1, 0, 0, 20); discordLbl.AnchorPoint = Vector2.new(0.5, 0.5); discordLbl.Position = UDim2.new(0.5, 0, 0, 56); discordLbl.TextXAlignment = Enum.TextXAlignment.Center; discordLbl.TextYAlignment = Enum.TextYAlignment.Center; discordLbl.TextScaled = false; discordLbl.TextWrapped = false; discordLbl.RichText = false; discordLbl.BackgroundTransparency = 1; discordLbl.Text = ".gg/RmFJ5x5rF"; discordLbl.TextColor3 = accent; discordLbl.Font = Enum.Font.GothamBold; discordLbl.TextScaled = false; discordLbl.TextSize = 17; discordLbl.TextStrokeTransparency = 0; discordLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); discordLbl.Parent = bb; local divider = Instance.new("Frame"); divider.Name = "Divider"; divider.Size = UDim2.new(0.62, 0, 0, 2); divider.AnchorPoint = Vector2.new(0.5, 0.5); divider.Position = UDim2.new(0.5, 0, 0, 75); divider.BackgroundColor3 = accent; divider.BackgroundTransparency = 0.15; divider.BorderSizePixel = 0; divider.ZIndex = 2; divider.Parent = bb; local dividerCorner = Instance.new("UICorner"); dividerCorner.CornerRadius = UDim.new(1, 0); dividerCorner.Parent = divider; local speedLbl = Instance.new("TextLabel"); speedLbl.Name = "Speed"; speedLbl.Size = UDim2.new(1, 0, 0, 20); speedLbl.AnchorPoint = Vector2.new(0.5, 0.5); speedLbl.Position = UDim2.new(0.5, 0, 0, 94); speedLbl.TextXAlignment = Enum.TextXAlignment.Center; speedLbl.TextYAlignment = Enum.TextYAlignment.Center; speedLbl.TextScaled = false; speedLbl.TextWrapped = false; speedLbl.BackgroundTransparency = 1; speedLbl.Text = "Velocidade: 0.0"; speedLbl.TextColor3 = accent; speedLbl.Font = Enum.Font.GothamBold; speedLbl.TextScaled = false; speedLbl.TextSize = 17; speedLbl.TextStrokeTransparency = 0; speedLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); speedLbl.Parent = bb; K7.headIndicator = { bb = bb, discord = discordLbl, speed = speedLbl, divider = divider, best = bestLbl, hubName = nameLbl }; K7.updateHeadIndicatorTheme()
end function K7.startHeadSpeedUpdates() if K7.headSpeedConn then K7.headSpeedConn:Disconnect() end K7.headSpeedConn = RunService.Heartbeat:Connect(function() local indicator = K7.headIndicator if not indicator or not indicator.bb or not indicator.bb.Parent then return end local char = LP.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart"); local displaySpeed = 0 if S and (S.autoLeftEnabled or S.autoRightEnabled) then local ok, value = pcall(function() return (F and F.getAutoPathSpeed and F.getAutoPathSpeed()) or nil end) if ok and type(value) == "number" then
displaySpeed = value elseif F and F.getActiveMoveSpeed then local ok2, v2 = pcall(F.getActiveMoveSpeed) if ok2 and type(v2) == "number" then displaySpeed = v2 end end elseif F and F.getActiveMoveSpeed then local ok, value = pcall(F.getActiveMoveSpeed) if ok and type(value) == "number" then displaySpeed = value end elseif hrp then local velocity = hrp.AssemblyLinearVelocity; displaySpeed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude end indicator.speed.Text = string.format("Velocidade: %.1f", displaySpeed) end) end local function bindHeadIndicator(char) task.spawn(function() task.wait(0.25)
K7.setupHeadIndicator(char); K7.startHeadSpeedUpdates() end) end bindHeadIndicator(LP.Character); LP.CharacterAdded:Connect(bindHeadIndicator) do local skyThemeTag = "CursedSkyTheme"; local currentSkyTheme = "Off"; local SkyOrder = {"Off","Night","Aurora","Sunset","Galaxy","Cyber","Sakura","Pink Night","Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave","Toxic","Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space","Lavender Dream","Inferno","Mint Sky"} local SkyPresets = { ["Off"]={kind="off"},
["Night"]={clock=22,brightness=2,ambient={110,100,130},outAmb={120,110,140},sky={stars=4000,moon=18,sun=0,moonTex=true},atm={dens=0.45,color={120,60,180},decay={60,20,100},glare=0.5,haze=1.2}}, ["Aurora"]={clock=14,brightness=3,ambient={150,120,150},outAmb={160,130,150},atm={dens=0.55,color={255,80,200},decay={255,20,150},glare=2.5,haze=3},clouds={cover=0.7,dens=0.7,color={255,240,250}}},
["Sunset"]={clock=17.2,brightness=2.5,ambient={170,120,100},outAmb={180,130,110},sky={stars=0,sun=25,moon=0},atm={dens=0.5,color={255,130,60},decay={255,80,30},glare=2,haze=2.5},clouds={cover=0.55,dens=0.55,color={255,200,140}}}, ["Galaxy"]={clock=0,brightness=1.5,ambient={70,60,100},outAmb={80,70,110},sky={stars=10000,moon=30,sun=0},atm={dens=0.15,color={40,20,80},decay={20,10,50},glare=0.3,haze=0.5}},
["Cyber"]={clock=21,brightness=2.2,ambient={90,130,170},outAmb={100,140,180},sky={stars=2000,moon=12},atm={dens=0.4,color={0,200,255},decay={150,0,255},glare=2,haze=2},clouds={cover=0.4,dens=0.6,color={100,200,255}}}, ["Sakura"]={clock=11,brightness=3.5,ambient={170,150,160},outAmb={180,160,170},sky={sun=8},atm={dens=0.3,color={255,200,220},decay={255,170,200},glare=1,haze=1.5},clouds={cover=0.6,dens=0.4,color={255,250,252}}},
["Pink Night"]={clock=23,brightness=2.2,ambient={120,60,110},outAmb={140,70,120},sky={stars=5000,moon=22,sun=0,moonTex=true},atm={dens=0.5,color={255,80,180},decay={140,30,100},glare=0.7,haze=1.4}}, ["Blood Moon"]={clock=22.5,brightness=1.6,ambient={130,40,40},outAmb={150,50,50},sky={stars=1500,moon=28,sun=0,moonTex=true},atm={dens=0.6,color={220,30,30},decay={120,10,10},glare=1.4,haze=2}}, ["Emerald Dawn"]={clock=6.5,brightness=2.8,ambient={130,170,140},outAmb={140,180,150},sky={sun=18},atm={dens=0.4,color={80,200,140},decay={40,150,90},glare=1.8,haze=2.2}},
["Volcanic"]={clock=19,brightness=2,ambient={180,80,40},outAmb={200,90,50},sky={stars=200,sun=12},atm={dens=0.75,color={255,60,0},decay={180,20,0},glare=3,haze=3.5}}, ["Arctic"]={clock=9,brightness=3.2,ambient={200,220,235},outAmb={210,230,245},sky={sun=10},atm={dens=0.3,color={180,220,255},decay={140,200,240},glare=1.5,haze=1.8}}, ["Midnight Ocean"]={clock=1.5,brightness=1.7,ambient={60,90,130},outAmb={70,100,140},sky={stars=6000,moon=24,sun=0,moonTex=true},atm={dens=0.5,color={20,60,140},decay={10,30,90},glare=0.6,haze=1.5}},
["Vaporwave"]={clock=19.5,brightness=2.4,ambient={180,120,200},outAmb={190,130,210},sky={stars=1000,moon=14},atm={dens=0.45,color={255,100,220},decay={120,60,255},glare=2.2,haze=2.4}}, ["Toxic"]={clock=13,brightness=2.5,ambient={140,180,80},outAmb={150,190,90},atm={dens=0.55,color={100,220,40},decay={60,150,20},glare=1.8,haze=2.6}}, ["Solar Eclipse"]={clock=12,brightness=0.9,ambient={50,40,60},outAmb={60,50,70},sky={stars=3500,sun=22},atm={dens=0.5,color={255,140,40},decay={30,20,40},glare=2.8,haze=1.8}},
["Hellscape"]={clock=18,brightness=1.8,ambient={200,60,30},outAmb={220,70,40},sky={stars=100,sun=30},atm={dens=0.85,color={255,30,0},decay={120,0,0},glare=3.5,haze=4}}, ["Heaven"]={clock=12,brightness=4,ambient={240,235,210},outAmb={250,245,220},sky={sun=16},atm={dens=0.25,color={255,250,220},decay={255,240,200},glare=3,haze=1.5}}, ["Storm"]={clock=15,brightness=1.4,ambient={90,90,110},outAmb={100,100,120},sky={sun=6},atm={dens=0.65,color={80,90,120},decay={40,50,80},glare=0.5,haze=3}},
["Sunrise"]={clock=6.2,brightness=2.8,ambient={220,180,130},outAmb={230,190,140},sky={sun=22},atm={dens=0.45,color={255,180,100},decay={255,140,80},glare=2.4,haze=2.2}}, ["Deep Space"]={clock=0,brightness=1,ambient={30,25,50},outAmb={40,35,60},sky={stars=15000,moon=0,sun=0},atm={dens=0.08,color={15,5,40},decay={5,0,20},glare=0.2,haze=0.3}}, ["Lavender Dream"]={clock=18.5,brightness=2.6,ambient={180,160,220},outAmb={190,170,230},sky={stars=800,moon=16},atm={dens=0.4,color={200,160,255},decay={160,120,220},glare=1.4,haze=1.8}},
["Inferno"]={clock=17.5,brightness=2.2,ambient={220,100,40},outAmb={235,110,50},sky={sun=26},atm={dens=0.6,color={255,90,20},decay={200,40,0},glare=3,haze=3.2}}, ["Mint Sky"]={clock=10,brightness=3.2,ambient={180,230,210},outAmb={190,240,220},sky={sun=10},atm={dens=0.32,color={150,255,210},decay={100,220,180},glare=1.6,haze=1.6}}, } local function skyRGB(t) return Color3.fromRGB(t[1],t[2],t[3]) end local function applySkyTheme(mode) currentSkyTheme = mode or "Off"; K7.currentSkyTheme = currentSkyTheme for _,child in ipairs(Lighting:GetChildren()) do
if child:GetAttribute(skyThemeTag) then pcall(function() child:Destroy() end) end end local terrain = workspace:FindFirstChildOfClass("Terrain") if terrain then for _,child in ipairs(terrain:GetChildren()) do if child:GetAttribute(skyThemeTag) then pcall(function() child:Destroy() end) end end end local preset = SkyPresets[mode] if not preset or preset.kind == "off" then Lighting.ClockTime = 14; Lighting.Brightness = 2; Lighting.OutdoorAmbient = Color3.fromRGB(127,127,127); Lighting.Ambient = Color3.fromRGB(127,127,127); Lighting.FogEnd = 100000; Lighting.GlobalShadows = true return end
Lighting.FogStart = 0; Lighting.FogEnd = 100000; Lighting.GlobalShadows = true; Lighting.ClockTime = preset.clock or 14; Lighting.Brightness = preset.brightness or 2 if preset.outAmb then Lighting.OutdoorAmbient = skyRGB(preset.outAmb) end if preset.ambient then Lighting.Ambient = skyRGB(preset.ambient) end if preset.sky then local skyInst = Instance.new("Sky"); skyInst:SetAttribute(skyThemeTag, true) if preset.sky.stars then skyInst.StarCount = preset.sky.stars end if preset.sky.moon then skyInst.MoonAngularSize = preset.sky.moon end
if preset.sky.sun then skyInst.SunAngularSize = preset.sky.sun end if preset.sky.moonTex then skyInst.MoonTextureId = "rbxasset://sky/moon.jpg" end skyInst.Parent = Lighting end if preset.atm then local atm = Instance.new("Atmosphere"); atm:SetAttribute(skyThemeTag, true); atm.Density = preset.atm.dens or 0.3; atm.Color = skyRGB(preset.atm.color); atm.Decay = skyRGB(preset.atm.decay); atm.Glare = preset.atm.glare or 1; atm.Haze = preset.atm.haze or 1; atm.Parent = Lighting end if preset.clouds and terrain then
local clouds = Instance.new("Clouds"); clouds:SetAttribute(skyThemeTag, true); clouds.Cover = preset.clouds.cover or 0.5; clouds.Density = preset.clouds.dens or 0.5; clouds.Color = skyRGB(preset.clouds.color); clouds.Parent = terrain end end local skyThemeIndex = 1 local function cycleSkyTheme(dir) skyThemeIndex = skyThemeIndex + (dir or 1) if skyThemeIndex < 1 then skyThemeIndex = #SkyOrder end if skyThemeIndex > #SkyOrder then skyThemeIndex = 1 end applySkyTheme(SkyOrder[skyThemeIndex]); K7.skyThemeIndex = skyThemeIndex return SkyOrder[skyThemeIndex] end
_G._VezyFOV = _G._VezyFOV or 70; local fovEnabled = false; local fovValue = 70; local fovConn = nil; local stretchRezEnabled = false; local stretchRezConn, stretchFovConn = nil, nil; local stretchFOV = 120; _G.State = _G.State or {}; State = _G.State; State.stretchedResEnabled = false; State.stretchFOV = 120 local function applyStretchFOV(val) local cam = workspace.CurrentCamera if cam then pcall(function() cam.FieldOfView = val end) end end local function enableStretchRez() S.stretchRezEnabled = true; State.stretchedResEnabled = true; local cam = workspace.CurrentCamera
if not cam then return end if S.stretchRezConn then S.stretchRezConn:Disconnect() end if stretchFovConn then stretchFovConn:Disconnect() end stretchFovConn = RunService.Heartbeat:Connect(function() if not S.stretchRezEnabled then return end if not _perfEveryN(4, 2) then return end applyStretchFOV(State.stretchFOV or stretchFOV) end) S.stretchRezConn = RunService.Heartbeat:Connect(function() if not S.stretchRezEnabled then if S.stretchRezConn then S.stretchRezConn:Disconnect(); S.stretchRezConn = nil end return end if _IS_MOBILE and not _perfEveryN(2, 1) then return end if cam then
cam.CFrame = cam.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0.7, 0, 0, 0, 1) end end) end local function disableStretchRez() S.stretchRezEnabled = false; State.stretchedResEnabled = false if S.stretchRezConn then S.stretchRezConn:Disconnect(); S.stretchRezConn = nil end if stretchFovConn then stretchFovConn:Disconnect(); stretchFovConn = nil end pcall(function() if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = _G._VezyFOV or 70 end end) end local function applyFOV() pcall(function() RunService:UnbindFromRenderStep("CursedFOV") end)
if fovConn then fovConn:Disconnect(); fovConn = nil end if not K7.fovEnabled then local target = _G._VezyFOV or 70 if workspace.CurrentCamera and not State.stretchedResEnabled then workspace.CurrentCamera.FieldOfView = target end return end local cam = workspace.CurrentCamera; local target = K7.fovValue or _G._VezyFOV or 70; _G._VezyFOV = target if cam and not State.stretchedResEnabled then cam.FieldOfView = target end pcall(function() RunService:BindToRenderStep("CursedFOV", Enum.RenderPriority.Camera.Value + 1, function() if not K7.fovEnabled then return end
if State.stretchedResEnabled then return end local c = workspace.CurrentCamera if c then c.FieldOfView = K7.fovValue or _G._VezyFOV or 70 end end) end) fovConn = RunService.Heartbeat:Connect(function() if not _perfEveryN(3, 1) then return end if not K7.fovEnabled then return end if State.stretchedResEnabled then return end local c = workspace.CurrentCamera if c then c.FieldOfView = K7.fovValue or _G._VezyFOV or 70 end end) end do local _VezyFOVPropConn = nil local function _attachFOVLock(cam) if not cam then return end
if _VezyFOVPropConn then pcall(function() _VezyFOVPropConn:Disconnect() end) end pcall(function() if not State.stretchedResEnabled then cam.FieldOfView = _G._VezyFOV or 70 end end) _VezyFOVPropConn = cam:GetPropertyChangedSignal("FieldOfView"):Connect(function() local target = _G._VezyFOV or 70 if not State.stretchedResEnabled and cam.FieldOfView ~= target then pcall(function() cam.FieldOfView = target end) end end) end pcall(function() if workspace.CurrentCamera then _attachFOVLock(workspace.CurrentCamera) end workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() task.wait()
pcall(function() _attachFOVLock(workspace.CurrentCamera) end) end) if LP then LP.CharacterAdded:Connect(function() task.wait(0.3) pcall(function() _attachFOVLock(workspace.CurrentCamera) end) end) end end) end local headlessEnabled, korbloxEnabled = false, false; local HEADLESS_MESH_ID = "rbxassetid://1095708" local function applyHeadless(char, enabled) if not char then return end local head = char:FindFirstChild("Head") if not head then return end if enabled then head.Transparency = 1; head.CanCollide = false; local face = head:FindFirstChild("face") if face then face:Destroy() end
for _, c in ipairs(head:GetChildren()) do if c:IsA("SpecialMesh") and c.Name == "HeadlessMesh" then c:Destroy() end end local mesh = Instance.new("SpecialMesh"); mesh.MeshType = Enum.MeshType.FileMesh; mesh.MeshId = HEADLESS_MESH_ID; mesh.Scale = Vector3.new(0.001, 0.001, 0.001); mesh.Name = "HeadlessMesh"; mesh.Parent = head else head.Transparency = 0; head.CanCollide = true for _, c in ipairs(head:GetChildren()) do if c:IsA("SpecialMesh") and c.Name == "HeadlessMesh" then c:Destroy() end end end end local KORBLOX_ASSETS = { ["Left Leg"] = { id = "rbxassetid://139607673",
targetBodyPart = "LeftUpperLeg", partsToHide = {"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "Left Leg"}, scale = Vector3.new(1, 1, 1), offset = CFrame.new(), }, ["Right Leg"] = { id = "rbxassetid://139607718", targetBodyPart = "RightUpperLeg", partsToHide = {"RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg"}, scale = Vector3.new(1, 1, 1), offset = CFrame.new(), }, } local korbloxSide = 1 local function clearKorbloxAttachments(char) if not char then return end for _, name in ipairs({"Korblox_LeftLeg", "Korblox_RightLeg", "Korblox_Left Leg", "Korblox_Right Leg"}) do
local old = char:FindFirstChild(name) if old then pcall(function() old:Destroy() end) end end for _, child in ipairs(char:GetChildren()) do if child.Name:find("^Korblox_") then pcall(function() child:Destroy() end) end end for _, partName in ipairs({ "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "Left Leg", "RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg", }) do local limb = char:FindFirstChild(partName) if limb and limb:IsA("BasePart") then limb.Transparency = 0 end end end local function attachKorbloxMesh(char, itemName, config) if not char then return false, "No character" end
local targetPart = char:FindFirstChild(config.targetBodyPart) if not targetPart then if itemName == "Left Leg" then targetPart = char:FindFirstChild("Left Leg") elseif itemName == "Right Leg" then targetPart = char:FindFirstChild("Right Leg") end end if not targetPart then return false, "Target part missing" end local safeName = "Korblox_" .. itemName:gsub("%s+", ""); local oldAsset = char:FindFirstChild(safeName) if oldAsset then pcall(function() oldAsset:Destroy() end) end for _, partName in ipairs(config.partsToHide) do local limb = char:FindFirstChild(partName)
if limb and limb:IsA("BasePart") then limb.Transparency = 1 end end local success, objects = pcall(function() return game:GetObjects(config.id) end) if not success or not objects or #objects == 0 then return false, "Asset fetch failed" end local assetModel = objects[1]; assetModel.Name = safeName; local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true) if not mainMesh then return false, "No MeshPart in asset" end pcall(function() mainMesh.Size = mainMesh.Size * (config.scale or Vector3.new(1,1,1))
mainMesh.CanCollide = false; mainMesh.Anchored = false; mainMesh.CFrame = targetPart.CFrame * (config.offset or CFrame.new()) end) local weld = Instance.new("WeldConstraint") weld.Part0 = targetPart; weld.Part1 = mainMesh; weld.Parent = mainMesh; assetModel.Parent = char return true end local function applyKorblox(char, enabled) if not char then return end clearKorbloxAttachments(char) if not enabled then return end local sides = {}; local side = korbloxSide or 1 if side == 2 then sides = {"Left Leg"} elseif side == 3 then sides = {"Left Leg", "Right Leg"} else sides = {"Right Leg"} end
for _, itemName in ipairs(sides) do local config = KORBLOX_ASSETS[itemName] if config then local ok, err = attachKorbloxMesh(char, itemName, config) if not ok then warn("[BHUB DUELS] Korblox equip failed (" .. itemName .. "): " .. tostring(err)) end end end end local bodyLockEnabled = false; local bodyLockRadius = 60; local bodyLockConn = nil local function getNearestBodyLockTarget() local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not root then return nil end local nearest, shortest = nil, math.huge for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LP and plr.Character then local tr = plr.Character:FindFirstChild("HumanoidRootPart"); local hum = plr.Character:FindFirstChildOfClass("Humanoid") if tr and hum and hum.Health > 0 then local d = (tr.Position - root.Position).Magnitude if d <= (K7.bodyLockRadius or bodyLockRadius or 60) and d < shortest then shortest = d; nearest = plr end end end end return nearest end local function isNearBrainrot(root, radius) if not root then return false end radius = radius or 5 local ok, parts = pcall(function() return workspace:GetPartBoundsInRadius(root.Position, radius) end)
if not ok or not parts then return false end for _, p in ipairs(parts) do if p and p:IsA("BasePart") then local model = p:FindFirstAncestorOfClass("Model") if model and model ~= LP.Character then if not Players:GetPlayerFromCharacter(model) then local n = string.lower(model.Name) if n:find("brainrot", 1, true) or n:find("animal", 1, true) or n:find("steal", 1, true) then return true end local par = model.Parent if par then local pn = string.lower(par.Name) if pn:find("brainrot", 1, true) or pn:find("animals", 1, true) then return true end end end end end end return false end
local function startBodyLock() if bodyLockConn then K7.bodyLockEnabled = true; bodyLockEnabled = true; S._bodyLockWanted = true return end K7.bodyLockEnabled = true; bodyLockEnabled = true; S._bodyLockWanted = true; S._bodyLockPausedByBrainrot = false; local _blCachedTarget = nil; local _blLastScan = 0; local _blLastBrain = 0; local _blNearBrain = false bodyLockConn = RunService.Heartbeat:Connect(function() if not K7.bodyLockEnabled then return end if aimbotEnabled or tpBatEnabled or antiBatBypassLockEnabled then return end
local char = LP.Character; local myRoot = char and char:FindFirstChild("HumanoidRootPart"); local humanoid = char and char:FindFirstChildOfClass("Humanoid") if not myRoot or not humanoid or humanoid.Health <= 0 then return end local now = os.clock(); local brainInterval = _IS_MOBILE and 0.18 or 0.08 if (now - _blLastBrain) >= brainInterval then _blLastBrain = now; local holding, near = false, false pcall(function() holding = F.isCarryingBrainrot and F.isCarryingBrainrot(char) == true end) pcall(function() near = isNearBrainrot and isNearBrainrot(myRoot, 5) == true end)
_blNearBrain = holding or near end if _blNearBrain then S._bodyLockPausedByBrainrot = true; humanoid.AutoRotate = true return end local scanInterval = _IS_MOBILE and 0.12 or 0.05 if (now - _blLastScan) >= scanInterval then _blLastScan = now; _blCachedTarget = getNearestBodyLockTarget() end local target = _blCachedTarget if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then local targetPos = target.Character.HumanoidRootPart.Position; local myPos = myRoot.Position; local offset = Vector3.new(targetPos.X, myPos.Y, targetPos.Z) - myPos
if offset.Magnitude > 0.1 then humanoid.AutoRotate = false; local lookDir = offset.Unit local currentDir = myRoot.CFrame.LookVector local cross = currentDir:Cross(lookDir); local currentVel = myRoot.AssemblyAngularVelocity; myRoot.AssemblyAngularVelocity = Vector3.new(currentVel.X, cross.Y * 40, currentVel.Z) end else humanoid.AutoRotate = true end end) end local function stopBodyLock(fromUser) K7.bodyLockEnabled = false; bodyLockEnabled = false if bodyLockConn then bodyLockConn:Disconnect(); bodyLockConn = nil end local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum then hum.AutoRotate = true end if fromUser == true then S._bodyLockWanted = false; S._bodyLockPausedByBrainrot = false end end if not S._bodyLockBrainrotWatcher then S._bodyLockBrainrotWatcher = true RunService.Heartbeat:Connect(function() if not S._bodyLockWanted then return end if S._bodyLockPausedByCombat then return end if aimbotEnabled or tpBatEnabled then return end local char = LP.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart") if not root then return end local holding, near = false, false
pcall(function() holding = F.isCarryingBrainrot and F.isCarryingBrainrot(char) == true end) pcall(function() near = isNearBrainrot and isNearBrainrot(root, 5) == true end) if holding or near then S._bodyLockPausedByBrainrot = true return end if S._bodyLockPausedByBrainrot or not bodyLockConn then S._bodyLockPausedByBrainrot = false if not bodyLockConn then pcall(startBodyLock) else K7.bodyLockEnabled = true; bodyLockEnabled = true end if VS and VS.setBodyLockVisual then pcall(function() VS.setBodyLockVisual(true) end) end end end) end
local medusaResetEnabled = false; local medusaResetConns = {}; local medusaResetDebounce = false local function onPartAnchoredForReset(part) return part:GetPropertyChangedSignal("Anchored"):Connect(function() if part.Anchored and part.Transparency == 1 and part.Name ~= "HumanoidRootPart" then if medusaResetDebounce or not K7.medusaResetEnabled then return end medusaResetDebounce = true task.spawn(function() if F.doInstaReset then F.doInstaReset() end task.wait(1.5); medusaResetDebounce = false end) end end) end local function startMedusaReset()
for _, c in pairs(medusaResetConns) do pcall(function() c:Disconnect() end) end medusaResetConns = {}; local char = LP.Character if not char then return end for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then table.insert(medusaResetConns, onPartAnchoredForReset(part)) end end table.insert(medusaResetConns, char.DescendantAdded:Connect(function(part) if part:IsA("BasePart") then table.insert(medusaResetConns, onPartAnchoredForReset(part)) end end)) end local function stopMedusaReset() for _, c in pairs(medusaResetConns) do pcall(function() c:Disconnect() end) end
medusaResetConns = {}; medusaResetDebounce = false end local lineESPEnabled = false; local speedESPEnabled = false; local PlayerESP = { enabled = false, conns = {}, playerData = {} }; local TracerESP = { drawings = {}, conn = nil, gui = nil } local function startPlayerESP() if PlayerESP.enabled then return end PlayerESP.enabled = true local function cleanup(plr) local d = PlayerESP.playerData[plr] if not d then return end pcall(function() if d.highlight then d.highlight:Destroy() end end) pcall(function() if d.billboard then d.billboard:Destroy() end end)
for _, c in ipairs(d.conns or {}) do pcall(function() c:Disconnect() end) end PlayerESP.playerData[plr] = nil end local function setupPlayer(plr, char) if not PlayerESP.enabled or plr == LP then return end cleanup(plr); char = char or plr.Character if not char then return end local hrp = char:FindFirstChild("HumanoidRootPart"); local head = char:FindFirstChild("Head") or hrp if not hrp then return end
local hl = Instance.new("Highlight"); hl.Name = "SevenUpPlayerESP"; hl.Adornee = char; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; local acc = (S and S.themeColor) or (COLORS and COLORS.accent) or Color3.fromRGB(230, 230, 235); hl.FillColor = acc; hl.FillTransparency = 0.72; hl.OutlineColor = acc; hl.OutlineTransparency = 0.08; hl.Parent = char; local bb = Instance.new("BillboardGui"); bb.Name = "SevenUpPlayerESP_BB"; bb.Adornee = head; bb.Size = UDim2.new(0, 120, 0, 28); bb.StudsOffset = Vector3.new(0, 2.8, 0); bb.AlwaysOnTop = true; bb.MaxDistance = 600; local lbl = Instance.new("TextLabel", bb); lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1; lbl.Text = plr.DisplayName or plr.Name; lbl.TextColor3 = (S and S.themeColor) or (COLORS and COLORS.accent) or Color3.fromRGB(230, 230, 235); lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 12; lbl.TextStrokeTransparency = 0.3
pcall(function() bb.Parent = game:GetService("CoreGui") end) if not bb.Parent then pcall(function() bb.Parent = LP:FindFirstChild("PlayerGui") end) end local lastEspUp = 0 local conn = RunService.Heartbeat:Connect(function() if not PlayerESP.enabled or not hrp.Parent then return end local now = os.clock(); local interval = _IS_MOBILE and 0.22 or 0.08 if (now - lastEspUp) < interval then return end lastEspUp = now; local v = hrp.AssemblyLinearVelocity; local spd = Vector3.new(v.X, 0, v.Z).Magnitude; lbl.Text = string.format("%s\n%.0f sps", plr.DisplayName or plr.Name, spd) end)
PlayerESP.playerData[plr] = { highlight = hl, billboard = bb, conns = { conn } } end for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP then table.insert(PlayerESP.conns, plr.CharacterAdded:Connect(function(c) task.defer(setupPlayer, plr, c) end)) if plr.Character then task.defer(setupPlayer, plr, plr.Character) end end end table.insert(PlayerESP.conns, Players.PlayerAdded:Connect(function(plr) table.insert(PlayerESP.conns, plr.CharacterAdded:Connect(function(c) task.defer(setupPlayer, plr, c) end)) end)) table.insert(PlayerESP.conns, Players.PlayerRemoving:Connect(cleanup)) end
local function stopPlayerESP() PlayerESP.enabled = false for _, c in ipairs(PlayerESP.conns or {}) do pcall(function() c:Disconnect() end) end PlayerESP.conns = {} for plr, d in pairs(PlayerESP.playerData) do pcall(function() if d.highlight then d.highlight:Destroy() end end) pcall(function() if d.billboard then d.billboard:Destroy() end end) for _, c in ipairs(d.conns or {}) do pcall(function() c:Disconnect() end) end end PlayerESP.playerData = {} end local function ensureTracerGui() if TracerESP.gui and TracerESP.gui.Parent then return TracerESP.gui end
local g = Instance.new("ScreenGui"); g.Name = "VersincTracerESP"; g.IgnoreGuiInset = true; g.DisplayOrder = 50; g.ResetOnSpawn = false pcall(function() g.Parent = game:GetService("CoreGui") end) if not g.Parent then pcall(function() g.Parent = LP:FindFirstChild("PlayerGui") end) end TracerESP.gui = g return g end local function tracerCleanup(plr) local d = TracerESP.drawings[plr] if d then pcall(function() if d.line then d.line:Destroy() end end) TracerESP.drawings[plr] = nil end end local function startTracerESP() if TracerESP.conn then pcall(function() TracerESP.conn:Disconnect() end)
TracerESP.conn = nil end for plr in pairs(TracerESP.drawings) do tracerCleanup(plr) end ensureTracerGui(); S.showTracerEnabled = true TracerESP.conn = RunService.Heartbeat:Connect(function() if not S.showTracerEnabled and not (K7 and K7.lineESPEnabled) then for plr in pairs(TracerESP.drawings) do tracerCleanup(plr) end return end if not _perfEveryN(3, 1) then return end if not TracerESP.gui or not TracerESP.gui.Parent then return end local myChar = LP.Character; local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart") if not myRoot then return end local cam = workspace.CurrentCamera
if not cam then return end local seen = {} for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then local tr = plr.Character:FindFirstChild("HumanoidRootPart") if tr then seen[plr] = true; local sp, son = cam:WorldToViewportPoint(myRoot.Position); local ep, eon = cam:WorldToViewportPoint(tr.Position) if son and eon then local line = TracerESP.drawings[plr] and TracerESP.drawings[plr].line if not line then
line = Instance.new("Frame"); line.Name = "Tracer_" .. plr.Name; line.AnchorPoint = Vector2.new(0.5, 0.5); line.BorderSizePixel = 0; line.BackgroundColor3 = (S and S.themeColor) or (COLORS and COLORS.accent) or Color3.fromRGB(230, 230, 235); line.BackgroundTransparency = 0.15; line.Parent = TracerESP.gui; TracerESP.drawings[plr] = { line = line } end
local dx, dy = ep.X - sp.X, ep.Y - sp.Y; local len = math.sqrt(dx * dx + dy * dy); line.Size = UDim2.fromOffset(math.max(1, len), 2); line.Position = UDim2.fromOffset((sp.X + ep.X) / 2, (sp.Y + ep.Y) / 2); line.Rotation = math.deg(math.atan2(dy, dx)); line.Visible = true else tracerCleanup(plr) end end end end for plr in pairs(TracerESP.drawings) do if not seen[plr] then tracerCleanup(plr) end end end) end local function stopTracerESP() S.showTracerEnabled = false if TracerESP.conn then TracerESP.conn:Disconnect(); TracerESP.conn = nil end
for plr in pairs(TracerESP.drawings) do tracerCleanup(plr) end if TracerESP.gui then pcall(function() TracerESP.gui:Destroy() end); TracerESP.gui = nil end end _G.__BHubStartTracerESP = startTracerESP; _G.__BHubStopTracerESP = stopTracerESP local function refreshESP() stopPlayerESP(); stopTracerESP() if not K7 then return end if K7.lineESPEnabled or K7.speedESPEnabled then startPlayerESP(); startTracerESP() end end if K7 then K7.refreshESP = refreshESP end local animPackEnabled = false; local animPackName = "Tryhard"; local savedAnimateClone = nil; local applyingAnim = false local ANIM_PACKS = { ["Tryhard"] = {
Animation1 = 133806214992291, Animation2 = 94970088341563, WalkAnim = 707897309, RunAnim = 707861613, JumpAnim = 116936326516985, FallAnim = 116936326516985, ClimbAnim = 116936326516985, Swim = 116936326516985, SwimIdle = 116936326516985, }, ["Crazy"] = { Animation1 = 133806214992291, Animation2 = 94970088341563, WalkAnim = 134824450619865, RunAnim = 134824450619865, JumpAnim = 121454505477205, FallAnim = 94788218468396, ClimbAnim = 121454505477205, Swim = 121454505477205, SwimIdle = 121454505477205, }, ["Adidas Sports"] = {
Animation1 = 18537376492, Animation2 = 18537371272, WalkAnim = 18537392113, RunAnim = 18537384940, JumpAnim = 18537380791, FallAnim = 18537367238, ClimbAnim = 18537363391, Swim = 18537389531, SwimIdle = 18537387180, }, ["Adidas Community"] = { Animation1 = 122257458498464, Animation2 = 102357151005774, WalkAnim = 122150855457006, RunAnim = 82598234841035, JumpAnim = 75290611992385, FallAnim = 98600215928904, ClimbAnim = 88763136693023, Swim = 133308483266208, SwimIdle = 109346520324160, }, ["Adidas Aura"] = {
Animation1 = 110211186840347, Animation2 = 114191137265065, WalkAnim = 83842218823011, RunAnim = 118320322718866, JumpAnim = 109996626521204, FallAnim = 95603166884636, ClimbAnim = 97824616490448, Swim = 134530128383903, SwimIdle = 94922130551805, }, ["Wicked Popular"] = { Animation1 = 118832222982049, Animation2 = 76049494037641, WalkAnim = 92072849924640, RunAnim = 72301599441680, JumpAnim = 104325245285198, FallAnim = 121152442762481, ClimbAnim = 131326830509784, Swim = 99384245425157, SwimIdle = 113199415118199, }, ["Elder"] = {
Animation1 = 10921101664, Animation2 = 10921102574, WalkAnim = 10921111375, RunAnim = 10921104374, JumpAnim = 10921107367, FallAnim = 10921105765, ClimbAnim = 10921100400, Swim = 10921108971, SwimIdle = 10921110137, }, ["Zombie"] = { Animation1 = 10921344533, Animation2 = 10921345376, WalkAnim = 10921355261, RunAnim = 616163682, JumpAnim = 10921351278, FallAnim = 10921350320, ClimbAnim = 10921343576, Swim = 10921352344, SwimIdle = 10921353442, }, ["Mage"] = {
Animation1 = 10921144709, Animation2 = 10921145797, WalkAnim = 10921152678, RunAnim = 10921148209, JumpAnim = 10921149743, FallAnim = 10921148939, ClimbAnim = 10921143404, Swim = 10921150788, SwimIdle = 10921151661, }, ["Catwalk Glam"] = { Animation1 = 133806214992291, Animation2 = 94970088341563, WalkAnim = 109168724482748, RunAnim = 81024476153754, JumpAnim = 116936326516985, FallAnim = 92294537340807, ClimbAnim = 119377220967554, Swim = 134591743181628, SwimIdle = 98854111361360, }, ["Astronaut"] = {
Animation1 = 10921034824, Animation2 = 10921036806, WalkAnim = 10921046031, RunAnim = 10921039308, JumpAnim = 10921042494, FallAnim = 10921040576, ClimbAnim = 10921032124, Swim = 10921044000, SwimIdle = 10921045006, }, ["Werewolf"] = { Animation1 = 10921330408, Animation2 = 10921333667, WalkAnim = 10921342074, RunAnim = 10921336997, JumpAnim = 10921337907, FallAnim = 10921337907, ClimbAnim = 10921329322, Swim = 10921340419, SwimIdle = 10921341319, }, ["Superhero"] = {
Animation1 = 10921288909, Animation2 = 10921290167, WalkAnim = 10921298616, RunAnim = 10921291831, JumpAnim = 10921294559, FallAnim = 10921293373, ClimbAnim = 10921286911, Swim = 10921295495, SwimIdle = 10921297391, }, ["Toy"] = { Animation1 = 10921301576, Animation2 = 10921301576, WalkAnim = 10921312010, RunAnim = 10921306285, JumpAnim = 10921308158, FallAnim = 10921307241, ClimbAnim = 10921300839, Swim = 10921309319, SwimIdle = 10921310341, }, ["No Boundaries"] = {
Animation1 = 18747067405, Animation2 = 18747063918, WalkAnim = 18747074203, RunAnim = 18747070484, JumpAnim = 18747069148, FallAnim = 18747062535, ClimbAnim = 18747060903, Swim = 18747073181, SwimIdle = 18747071682, }, ["NFL"] = { Animation1 = 92080889861410, Animation2 = 74451233229259, WalkAnim = 110358958299415, RunAnim = 117333533048078, JumpAnim = 119846112151352, FallAnim = 129773241321032, ClimbAnim = 134630013742019, Swim = 132697394189921, SwimIdle = 79090109939093, }, ["Vampire"] = {
Animation1 = 10921315373, Animation2 = 10921315373, WalkAnim = 10921326949, RunAnim = 10921320299, JumpAnim = 10921322186, FallAnim = 10921321317, ClimbAnim = 10921314188, Swim = 10921324408, SwimIdle = 10921325443, }, ["Ninja"] = { Animation1 = 656117400, Animation2 = 656118341, WalkAnim = 656121766, RunAnim = 656118852, JumpAnim = 656117878, FallAnim = 656115606, ClimbAnim = 656114359, Swim = 656119721, SwimIdle = 656121397, }, ["Robot"] = {
Animation1 = 616088211, Animation2 = 616089559, WalkAnim = 616095330, RunAnim = 616091570, JumpAnim = 616090535, FallAnim = 616087089, ClimbAnim = 616086039, Swim = 616092998, SwimIdle = 616094091, }, ["Levitation"] = { Animation1 = 616006778, Animation2 = 616008087, WalkAnim = 616013216, RunAnim = 616010382, JumpAnim = 616008936, FallAnim = 616005863, ClimbAnim = 616003713, Swim = 616011509, SwimIdle = 616012453, }, ["Stylish"] = {
Animation1 = 616136790, Animation2 = 616138447, WalkAnim = 616146177, RunAnim = 616140816, JumpAnim = 616139451, FallAnim = 616134815, ClimbAnim = 616133594, Swim = 616143378, SwimIdle = 616144772, }, ["Bubbly"] = { Animation1 = 910004836, Animation2 = 910009958, WalkAnim = 910034870, RunAnim = 910025107, JumpAnim = 910016857, FallAnim = 910001910, ClimbAnim = 909997997, Swim = 910028158, SwimIdle = 910030921, }, ["Cartoon"] = {
Animation1 = 742637544, Animation2 = 742638445, WalkAnim = 742640026, RunAnim = 742638842, JumpAnim = 742637942, FallAnim = 742637151, ClimbAnim = 742636889, Swim = 742639220, SwimIdle = 742639812, }, ["Wicked Dancing"] = { Animation1 = 92849173543269, Animation2 = 132238900951109, WalkAnim = 73718308412641, RunAnim = 135515454877967, JumpAnim = 78508480717326, FallAnim = 78147885297412, ClimbAnim = 129447497744818, Swim = 110657013921774, SwimIdle = 129183123083281, }, ["Normal"] = {
Animation1 = 507766388, Animation2 = 507766666, WalkAnim = 507777826, RunAnim = 507767714, JumpAnim = 507765000, FallAnim = 507767968, ClimbAnim = 507765644, Swim = 507784897, SwimIdle = 507784897, }, } local ANIM_PACK_LIST = {"Tryhard","Crazy","Adidas Sports","Adidas Community","Adidas Aura","Wicked Popular","Elder","Zombie","Mage","Catwalk Glam","Astronaut","Werewolf","Superhero","Toy","No Boundaries","NFL","Vampire","Ninja","Robot","Levitation","Stylish","Bubbly","Cartoon","Wicked Dancing","Normal"} local animPackIndex = 1 local function setAnimId(obj, id)
if not obj or not id then return end local idStr = type(id) == "number" and ("rbxassetid://" .. tostring(id)) or tostring(id) if not idStr:find("rbxassetid://") and tonumber(idStr) then idStr = "rbxassetid://" .. idStr end pcall(function() if obj:IsA("Animation") then obj.AnimationId = idStr elseif obj:IsA("StringValue") then obj.Value = idStr end end) end local function applyAnimPack(name) if not K7.animPackEnabled then return end if applyingAnim then return end name = name or K7.animPackName if not name or name == "" then applyingAnim = false; return end
K7.animPackName = name; applyingAnim = true; local pack = ANIM_PACKS[name] if not pack then applyingAnim = false; return end local char = LP.Character if not char then applyingAnim = false; return end local animate = char:FindFirstChild("Animate") if not animate then applyingAnim = false; return end if not savedAnimateClone then pcall(function() savedAnimateClone = animate:Clone() end) end local hum = char:FindFirstChildOfClass("Humanoid") if hum then for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end end local function ensure(folder, animName)
if not folder then return nil end local a = folder:FindFirstChild(animName) if not a then a = Instance.new("Animation"); a.Name = animName; a.Parent = folder end return a end local function setFolderAnim(folderName, animName, id) if not id then return end local folder = animate:FindFirstChild(folderName) if not folder then folder = Instance.new("Folder"); folder.Name = folderName; folder.Parent = animate end setAnimId(ensure(folder, animName), id) for _, ch in ipairs(folder:GetChildren()) do if ch:IsA("Animation") or ch:IsA("StringValue") then setAnimId(ch, id) end end end
setFolderAnim("walk", "WalkAnim", pack.WalkAnim); setFolderAnim("run", "RunAnim", pack.RunAnim); setFolderAnim("jump", "JumpAnim", pack.JumpAnim); setFolderAnim("fall", "FallAnim", pack.FallAnim); setFolderAnim("climb", "ClimbAnim", pack.ClimbAnim); setFolderAnim("swim", "Swim", pack.Swim); setFolderAnim("swimidle", "SwimIdle", pack.SwimIdle); local idle = animate:FindFirstChild("idle") if not idle then idle = Instance.new("Folder"); idle.Name = "idle"; idle.Parent = animate end if idle then
setAnimId(ensure(idle, "Animation1"), pack.Animation1); setAnimId(ensure(idle, "Animation2"), pack.Animation2 or pack.Animation1) for _, ch in ipairs(idle:GetChildren()) do if ch:IsA("Animation") or ch:IsA("StringValue") then if ch.Name:find("1") then setAnimId(ch, pack.Animation1) elseif ch.Name:find("2") then setAnimId(ch, pack.Animation2 or pack.Animation1) end end end end animate.Disabled = true; task.wait(0.05); animate.Disabled = false; animPackName = name; K7.animPackName = name; applyingAnim = false; print("[BHUB DUELS] Anim pack applied:", name) end local function resetAnimPack()
local char = LP.Character if not char then return end local animate = char:FindFirstChild("Animate") if animate then animate:Destroy() end if savedAnimateClone then local n = savedAnimateClone:Clone(); n.Parent = char; n.Disabled = true; task.wait(0.05); n.Disabled = false end end K7.applySkyTheme = applySkyTheme; K7.cycleSkyTheme = cycleSkyTheme; K7.applyFOV = applyFOV; K7.enableStretchRez = enableStretchRez; K7.disableStretchRez = disableStretchRez; K7.applyHeadless = applyHeadless; K7.applyKorblox = applyKorblox; K7.korbloxSide = korbloxSide
K7.setKorbloxSide = function(n) korbloxSide = n; K7.korbloxSide = n end K7.startBodyLock = startBodyLock; K7.stopBodyLock = stopBodyLock; K7.startMedusaReset = startMedusaReset; K7.stopMedusaReset = stopMedusaReset; K7.refreshESP = refreshESP; K7.applyAnimPack = applyAnimPack; K7.resetAnimPack = resetAnimPack; K7.ANIM_PACK_LIST = ANIM_PACK_LIST if K7.currentSkyTheme == nil then K7.currentSkyTheme = currentSkyTheme end if K7.skyThemeIndex == nil then K7.skyThemeIndex = skyThemeIndex end if K7.fovValue == nil then K7.fovValue = fovValue end
if K7.animPackName == nil then K7.animPackName = animPackName end if K7.animPackIndex == nil then K7.animPackIndex = animPackIndex end if K7.bodyLockRadius == nil then K7.bodyLockRadius = bodyLockRadius end print("[BHUB DUELS] K7 systems ready") end enableStretchRez = function(...) if K7 and K7.enableStretchRez then return K7.enableStretchRez(...) end end disableStretchRez = function(...) if K7 and K7.disableStretchRez then return K7.disableStretchRez(...) end end pcall(function() if type(hookfunction) ~= "function" then return end local wrap = newcclosure or function(f) return f end local probe = Instance.new("RemoteEvent") local oldFire oldFire = hookfunction(probe.FireServer, wrap(function(self, ...) if not S.cursedResetRemote and typeof(self) == "Instance" and self:IsA("RemoteEvent") then local n = self.Name if type(n) == "string" and n:sub(1, 3) == "RE/" then S.cursedResetRemote = self end end
return oldFire(self, ...) end)) pcall(function() probe:Destroy() end) end) task.spawn(function() task.wait(2) if S.cursedResetRemote then return end pcall(function() local rs = game:GetService("ReplicatedStorage") for _, desc in ipairs(rs:GetDescendants()) do if desc:IsA("RemoteEvent") and desc.Name:sub(1, 3) == "RE/" then S.cursedResetRemote = desc return end end end) end) local _resetCooldown = false local _resetThread = nil; local _resetChar = nil; local _resetStop = false; local RESET_TICK = 0.05; local RESET_MAX_ATTEMPTS = 40 local function _stopInstaResetSeq() _resetStop = true
if _resetThread then pcall(function() task.cancel(_resetThread) end) _resetThread = nil end _resetCooldown = false; local character = LP.Character if character then local humanoid = character:FindFirstChildOfClass("Humanoid") if humanoid then pcall(function() humanoid.HipHeight = 2 local root = character:FindFirstChild("HumanoidRootPart") if root then root.CanCollide = true end for _, part in ipairs(character:GetChildren()) do if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.CanCollide = true end end end) end end _resetChar = nil; _resetStop = false end
if not _G.__VersincInstaResetCharHook then _G.__VersincInstaResetCharHook = true LP.CharacterAdded:Connect(function() _stopInstaResetSeq() end) end cursedInstaReset = function() if _resetCooldown then return end _resetCooldown = true; _resetStop = false; local character = LP.Character if not character then _resetCooldown = false return end local humanoid = character:FindFirstChildOfClass("Humanoid") if not humanoid then _resetCooldown = false return end _resetChar = character; local originalHip = humanoid.HipHeight _resetThread = task.spawn(function() local attempts = 0 local okReset = false
while character and character.Parent and humanoid and humanoid.Health > 0 and not _resetStop do if LP.Character ~= character then okReset = true break end pcall(function() humanoid.HipHeight = 1e30 humanoid.AutoRotate = true; local root = character:FindFirstChild("HumanoidRootPart") if root then root.CanCollide = false end for _, part in ipairs(character:GetChildren()) do if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.CanCollide = false end end end) if not character.Parent or humanoid.Health <= 0 or LP.Character ~= character then okReset = true break end
attempts = attempts + 1 if attempts >= RESET_MAX_ATTEMPTS then break end task.wait(RESET_TICK) end if not okReset and character and character.Parent and humanoid and humanoid.Health > 0 then pcall(function() humanoid.Health = 0 end) task.wait(0.1) if not character.Parent or humanoid.Health <= 0 then okReset = true end end if not okReset and character and character.Parent and humanoid then pcall(function() humanoid.HipHeight = originalHip local root = character:FindFirstChild("HumanoidRootPart") if root then root.CanCollide = true end for _, part in ipairs(character:GetChildren()) do
if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.CanCollide = true end end end) end _resetCooldown = false; _resetThread = nil; _resetChar = nil; _resetStop = false end) end local KB = { DropBrainrot={kb=Enum.KeyCode.H,gp=nil}, AutoLeft    ={kb=Enum.KeyCode.Z,gp=nil}, AutoRight   ={kb=Enum.KeyCode.C,gp=nil}, AutoBat     ={kb=Enum.KeyCode.E,gp=nil}, TPBat       ={kb=Enum.KeyCode.V,gp=Enum.KeyCode.ButtonY}, TPFloor     ={kb=Enum.KeyCode.F,gp=nil}, InstaReset  ={kb=Enum.KeyCode.T,gp=nil}, GuiHide     ={kb=Enum.KeyCode.LeftControl,gp=nil},
SpeedToggle ={kb=Enum.KeyCode.Q,gp=nil}, LaggerToggle={kb=Enum.KeyCode.R,gp=nil}, BatV2={kb=Enum.KeyCode.B,gp=nil}, AimbotV2={kb=Enum.KeyCode.G,gp=nil}, } pcall(__initAimbotTPBat)
local AP_L1,AP_L2 = Vector3.new(-476.47,-6.28,92.73),Vector3.new(-483.12,-4.95,94.81); local AP_R1,AP_R2 = Vector3.new(-476.16,-6.52,25.62),Vector3.new(-483.06,-5.03,25.48); local isCurrentlyStealing = false; local autoStealConnection = nil; local barResetTween = nil; local stealGen = 0; local autoStealEnabled = false; local selectedStealMode = "V1"; local autoStealRadius = 20; local AceStealRadii = {Normal = 20, Semi = 20}; local autoGrabStopEnabled, autoGrabStopTime, autoGrabDelayRadius = true, 1.00, 8 local Steal = { AutoStealEnabled = false, StealRadius = 20, StealDuration = 1.3,
Data = {}, AutoGrabStopEnabled = true, AutoGrabStopTime = 1.00, AutoGrabDelayRadius = 8, } local progressRadLbl, progressFill, progressPct = nil, nil, nil local setupStealBarAPI, resetProgressBar, AceAutoStealSync, startAutoSteal, stopAutoSteal local stealsCount = 0; local function stealBarColor() return S.themeColor or COLORS.accent or Color3.fromRGB(245, 245, 247) end local function syncStealAliases()
Steal.AutoGrabStopEnabled = autoGrabStopEnabled == true; Steal.AutoGrabStopTime = tonumber(autoGrabStopTime) or 1.00; Steal.AutoGrabDelayRadius = tonumber(autoGrabDelayRadius) or 8; Steal.StealRadius = tonumber(autoStealRadius) or Steal.StealRadius or 20; Steal.AutoStealEnabled = autoStealEnabled == true end local function resetProgressVisuals() if progressPct then progressPct.Text = "0%" end if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0); progressFill.BackgroundColor3 = Color3.fromRGB(235, 235, 238) end end resetProgressBar = resetProgressVisuals setupStealBarAPI = function() end
local function getPromptWorldPos(prompt) if not prompt then return nil end local ok, pos = pcall(function() local p = prompt.Parent if p and p:IsA("Attachment") then return p.WorldPosition end if p and p:IsA("BasePart") then return p.Position end if p and p.Parent and p.Parent:IsA("BasePart") then return p.Parent.Position end local ad = prompt.Parent if ad and ad:IsA("Attachment") and ad.Parent and ad.Parent:IsA("BasePart") then return ad.Parent.Position end return nil end) return ok and pos or nil end function Steal.IsMyPlot(plotName) local plots = workspace:FindFirstChild("Plots")
if not plots then return false end local plot = plots:FindFirstChild(plotName) if not plot then return false end local sign = plot:FindFirstChild("PlotSign") if sign then local yourBase = sign:FindFirstChild("YourBase") if yourBase and yourBase:IsA("BillboardGui") then return yourBase.Enabled == true end end local ok, owned = pcall(function() local conf = plot:FindFirstChild("Configuration") or plot:FindFirstChild("Config") if conf then local owner = conf:FindFirstChild("Owner") or conf:FindFirstChild("Player") if owner then local v = owner.Value
if typeof(v) == "Instance" and v:IsA("Player") then return v == LP end if type(v) == "string" then return v == LP.Name or v == tostring(LP.UserId) end end end return false end) return ok and owned or false end local function isStealPrompt(prompt) if not prompt or not prompt:IsA("ProximityPrompt") then return false end local at = (prompt.ActionText or ""):lower(); local ot = (prompt.ObjectText or ""):lower() if at:find("steal", 1, true) or ot:find("steal", 1, true) then return true end return false end function Steal.FindNearestPrompt() local character = LP.Character
if not character then return nil, nil end local root = character:FindFirstChild("HumanoidRootPart") if not root then return nil, nil end local plots = workspace:FindFirstChild("Plots") if not plots then return nil, nil end local nearestPrompt, nearestDistance, nearestPodName = nil, math.huge, nil; local radius = tonumber(Steal.StealRadius) or tonumber(autoStealRadius) or 20 for _, plot in ipairs(plots:GetChildren()) do if plot:IsA("Model") and not Steal.IsMyPlot(plot.Name) then local pods = plot:FindFirstChild("AnimalPodiums") if pods then for _, pod in ipairs(pods:GetChildren()) do
pcall(function() local base = pod:FindFirstChild("Base") local spawnPart = base and base:FindFirstChild("Spawn") if spawnPart then local distance = (spawnPart.Position - root.Position).Magnitude if distance < nearestDistance and distance <= radius then local found = nil; local attachment = spawnPart:FindFirstChild("PromptAttachment") if attachment then for _, child in ipairs(attachment:GetChildren()) do if isStealPrompt(child) then found = child; break end end end if not found then for _, child in ipairs(spawnPart:GetDescendants()) do if isStealPrompt(child) then found = child; break end end
end if found then nearestPrompt = found; nearestDistance = distance; nearestPodName = pod.Name end end end end) end end end end return nearestPrompt, nearestPodName end Steal.updateProgress = function(elapsed, duration) if progressFill then local progress = math.clamp(elapsed / duration, 0, 1); progressFill.Size = UDim2.new(progress, 0, 1, 0); progressFill.BackgroundColor3 = Color3.fromRGB(235, 235, 238) end if progressPct then progressPct.Text = string.format("%d%%", math.floor(math.clamp(elapsed / duration, 0, 1) * 100)) end end Steal.checkCancelled = function(prompt)
local char = LP.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart") if not prompt or not prompt.Parent then return true end local pos = getPromptWorldPos(prompt) if not pos and prompt.Parent and prompt.Parent.Parent and prompt.Parent.Parent:IsA("BasePart") then pos = prompt.Parent.Parent.Position end if hrp and pos then local radius = tonumber(Steal.StealRadius) or 20 if (hrp.Position - pos).Magnitude > radius + 4 then return true end end return false end Steal.runPhase1 = function(data, prompt, duration, startTime)
local stopAt = tonumber(autoGrabStopTime) or tonumber(Steal.AutoGrabStopTime) or 1.00 while isCurrentlyStealing and autoStealEnabled do local elapsed = tick() - startTime if elapsed >= stopAt then break end Steal.updateProgress(elapsed, duration) if Steal.checkCancelled(prompt) then break end task.wait() end return math.clamp(stopAt / duration, 0, 1) end Steal.runPhase2 = function(data, prompt, stopProgress, duration, startTime)
local stopAt = tonumber(autoGrabStopTime) or 1.00; local delayR = tonumber(autoGrabDelayRadius) or tonumber(Steal.AutoGrabDelayRadius) or 8; local phase2Timeout = math.max(2.99 - stopAt - math.max(duration - stopAt, 0), 0.05); local phase2Start = tick() while isCurrentlyStealing and autoStealEnabled do if tick() - phase2Start >= phase2Timeout then return "restart" end if Steal.checkCancelled(prompt) then return "cancel" end local char = LP.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart"); local pos = getPromptWorldPos(prompt)
if not pos and prompt.Parent and prompt.Parent.Parent and prompt.Parent.Parent:IsA("BasePart") then pos = prompt.Parent.Parent.Position end if hrp and pos then local dist = (hrp.Position - pos).Magnitude if dist <= delayR then if progressPct then progressPct.Text = string.format("%d%%", math.floor(stopProgress * 100)) end break elseif dist > (tonumber(Steal.StealRadius) or 20) + 6 then return "cancel" end end task.wait() end return "continue" end Steal.finish = function(data, stopProgress, duration)
local stopAt = tonumber(autoGrabStopTime) or 1.00; local fillStart = tick(); local fillDuration = math.max(duration - stopAt, 0.05) while true do local fp = math.clamp((tick() - fillStart) / fillDuration, 0, 1); local totalProgress = stopProgress + fp * (1 - stopProgress) if progressFill then progressFill.Size = UDim2.new(totalProgress, 0, 1, 0); progressFill.BackgroundColor3 = Color3.fromRGB(235, 235, 238) end if progressPct then progressPct.Text = string.format("%d%%", math.floor(totalProgress * 100)) end if fp >= 1 then break end task.wait() end
for _, func in ipairs(data.TriggerConnections) do task.spawn(func) end stealsCount = stealsCount + 1 end Steal.resetAfter = function(data) if progressFill then pcall(function() barResetTween = TS:Create(progressFill, TweenInfo.new(0.3, Enum.EasingStyle.Quint), { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = stealBarColor(), }) barResetTween:Play() end) end resetProgressVisuals() if data then data.Ready = true end isCurrentlyStealing = false end function Steal.Execute(prompt, podName) if isCurrentlyStealing then return end if not autoStealEnabled then return end if not prompt then return end
if not Steal.Data[prompt] then Steal.Data[prompt] = { HoldConnections = {}, TriggerConnections = {}, Ready = true, } pcall(function() if getconnections then for _, conn in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do if conn.Function then table.insert(Steal.Data[prompt].HoldConnections, conn.Function) end end for _, conn in ipairs(getconnections(prompt.Triggered)) do if conn.Function then table.insert(Steal.Data[prompt].TriggerConnections, conn.Function) end end end end) end local data = Steal.Data[prompt] if not data.Ready then return end
data.Ready = false; isCurrentlyStealing = true; stealGen = stealGen + 1 if barResetTween then pcall(function() barResetTween:Cancel() end) barResetTween = nil end resetProgressVisuals() if progressFill then progressFill.BackgroundColor3 = Color3.fromRGB(235, 235, 238) end syncStealAliases(); local duration = tonumber(Steal.StealDuration) or 1.3 task.spawn(function() for _, func in ipairs(data.HoldConnections) do task.spawn(func) end local startTime = tick(); local stopProgress = Steal.runPhase1(data, prompt, duration, startTime) if progressFill then progressFill.Size = UDim2.new(stopProgress, 0, 1, 0) end
if progressPct then progressPct.Text = "Ready" end local phase2Result = Steal.runPhase2(data, prompt, stopProgress, duration, startTime) if phase2Result == "restart" then resetProgressVisuals(); data.Ready = true isCurrentlyStealing = false; task.wait() if autoStealEnabled then Steal.Execute(prompt, podName) end return elseif phase2Result == "cancel" then Steal.resetAfter(data) return end if isCurrentlyStealing and autoStealEnabled then Steal.finish(data, stopProgress, duration) end Steal.resetAfter(data) end) end startAutoSteal = function()
autoStealEnabled = true; Steal.AutoStealEnabled = true; autoGrabStopEnabled = true; syncStealAliases() if progressRadLbl then progressRadLbl.Text = string.format("Radius: %.0f", Steal.StealRadius) end if autoStealConnection then return end local _stealLastScan = 0 autoStealConnection = RunService.Heartbeat:Connect(function() if not autoStealEnabled or isCurrentlyStealing then return end local now = os.clock(); local interval = _IS_MOBILE and 0.16 or 0.07 if (now - _stealLastScan) < interval then return end _stealLastScan = now; local prompt, podName = Steal.FindNearestPrompt() if prompt then
pcall(Steal.Execute, prompt, podName) end end) end stopAutoSteal = function() autoStealEnabled = false; Steal.AutoStealEnabled = false; stealGen = stealGen + 1 if autoStealConnection then pcall(function() autoStealConnection:Disconnect() end) autoStealConnection = nil end task.spawn(function() local waitStart = tick() while isCurrentlyStealing and (tick() - waitStart) < 5 do task.wait(0.05) end isCurrentlyStealing = false; resetProgressVisuals() end) end AceAutoStealSync = function() syncStealAliases() if autoStealEnabled then startAutoSteal() else stopAutoSteal() end end
local Conns = {batCounter=nil,anchor={},progress=nil}; local MEDUSA_COOLDOWN,batCounterDebounce = 25,false; local lastMoveDir = Vector3.new(0,0,0) local MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true, [Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Right]=true,[Enum.KeyCode.Down]=true} function F.getActiveMoveSpeed() return S.laggerToggled and (S.laggerPhase==2 and S.LAGGER_CARRY_SPEED or S.LAGGER_SPEED) or (S.speedMode and CS or NS) end function F.getAutoPathSpeed() return NS end function F.isRagdollState(hum)
if not hum then return true end if S.antiRagdollEnabled then return false end local st = hum:GetState() return st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown or hum.PlatformStand == true end function F.isMyPlotByName(plotName) local plots=workspace:FindFirstChild("Plots") if not plots then return false end local plot=plots:FindFirstChild(plotName) if not plot then return false end local sign=plot:FindFirstChild("PlotSign") if sign then local yb=sign:FindFirstChild("YourBase") if yb and yb:IsA("BillboardGui") then
return yb.Enabled==true end end return false end local spoofedVelocity = Vector3.zero --[[ anti-drop removido ]] local function applyVelocitySpeed(speed)
local char = LP.Character; local hum = char and char:FindFirstChildOfClass("Humanoid"); local root = char and char:FindFirstChild("HumanoidRootPart") if not char or not hum or not root or hum.Health <= 0 then return end if F.isRagdollState(hum) then lastMoveDir = Vector3.new(0, 0, 0) return end if S.autoBatEnabled or S.autoLeftEnabled or S.autoRightEnabled or tpBatEnabled or aimbotEnabled then return end local dir = hum.MoveDirection; local spd = tonumber(speed) or F.getActiveMoveSpeed() or 16 if dir.Magnitude > 0.05 then lastMoveDir = dir pcall(function() if root.SetNetworkOwner then
root:SetNetworkOwner(LP) end end) local unit = dir.Unit local y = root.AssemblyLinearVelocity.Y; spoofedVelocity = Vector3.new(unit.X * 16, y, unit.Z * 16); root.AssemblyLinearVelocity = Vector3.new(unit.X * spd, y, unit.Z * spd) elseif S.antiRagdollEnabled and lastMoveDir.Magnitude > 0.05 then local anyHeld = false for key in pairs(MOVE_KEYS) do if UIS:IsKeyDown(key) then anyHeld = true break end end if anyHeld then pcall(function() if root.SetNetworkOwner then root:SetNetworkOwner(LP) end end) local unit = lastMoveDir.Unit
local y = root.AssemblyLinearVelocity.Y; spoofedVelocity = Vector3.new(unit.X * 16, y, unit.Z * 16); root.AssemblyLinearVelocity = Vector3.new(unit.X * spd, y, unit.Z * spd) else spoofedVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end else spoofedVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end if S.speedLabel then local real = root.AssemblyLinearVelocity; S.speedLabel.Text = string.format("Velocidade: %.1f", Vector3.new(real.X, 0, real.Z).Magnitude) end end RunService.PreSimulation:Connect(function() applyVelocitySpeed(F.getActiveMoveSpeed()) end)
local alConn,arConn=nil,nil local alPhase,arPhase=1,1 function F.stopAutoLeft() if alConn then alConn:Disconnect();alConn=nil end;alPhase=1 local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false) end end if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end F.destroyProxy() end function F.stopAutoRight() if arConn then arConn:Disconnect();arConn=nil end;arPhase=1 local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false) end end
if S.autoRightSetVisual then S.autoRightSetVisual(false) end F.destroyProxy() end function F.startAutoLeft() if alConn then alConn:Disconnect() end;alPhase=1 alConn=RunService.Heartbeat:Connect(function() if not S.autoLeftEnabled then return end local char=LP.Character;if not char then return end; local hrp=char:FindFirstChild("HumanoidRootPart"); local hum=char:FindFirstChildOfClass("Humanoid") if not hrp or not hum then return end if F.isRagdollState(hum) then hum:Move(Vector3.zero,false);return end local spd=F.getAutoPathSpeed(); local proxy = F.ensureProxy() if not proxy then return end
if alPhase==1 then local tgt=Vector3.new(AP_L1.X,hrp.Position.Y,AP_L1.Z) if (tgt-hrp.Position).Magnitude<1 then alPhase=2; local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) return end local d=AP_L1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) elseif alPhase==2 then local tgt=Vector3.new(AP_L2.X,hrp.Position.Y,AP_L2.Z) if (tgt-hrp.Position).Magnitude<1 then
hum:Move(Vector3.zero,false); proxy.AssemblyLinearVelocity=Vector3.zero S.autoLeftEnabled=false;if alConn then alConn:Disconnect();alConn=nil end; alPhase=1;if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end; F.destroyProxy() return end local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) end end) end function F.startAutoRight() if arConn then arConn:Disconnect() end;arPhase=1 arConn=RunService.Heartbeat:Connect(function() if not S.autoRightEnabled then return end
local char=LP.Character;if not char then return end; local hrp=char:FindFirstChild("HumanoidRootPart"); local hum=char:FindFirstChildOfClass("Humanoid") if not hrp or not hum then return end if F.isRagdollState(hum) then hum:Move(Vector3.zero,false);return end local spd=F.getAutoPathSpeed(); local proxy = F.ensureProxy() if not proxy then return end if arPhase==1 then local tgt=Vector3.new(AP_R1.X,hrp.Position.Y,AP_R1.Z) if (tgt-hrp.Position).Magnitude<1 then
arPhase=2; local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) return end local d=AP_R1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) elseif arPhase==2 then local tgt=Vector3.new(AP_R2.X,hrp.Position.Y,AP_R2.Z) if (tgt-hrp.Position).Magnitude<1 then hum:Move(Vector3.zero,false); proxy.AssemblyLinearVelocity=Vector3.zero
S.autoRightEnabled=false;if arConn then arConn:Disconnect();arConn=nil end; arPhase=1;if S.autoRightSetVisual then S.autoRightSetVisual(false) end; F.destroyProxy() return end local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit; hum:Move(mv,false); proxy.AssemblyLinearVelocity=Vector3.new(mv.X*spd, hrp.Velocity.Y, mv.Z*spd) end end) end function F.setupSpeedIndicator(char) S.speedLabel = nil pcall(function() local head = char and (char:FindFirstChild("Head") or char:WaitForChild("Head", 5)) if head then local oldBb = head:FindFirstChild("CursedSpeedBillboard") while oldBb do
oldBb:Destroy(); oldBb = head:FindFirstChild("CursedSpeedBillboard") end end end) end function F.startUnwalk() local c=LP.Character;if not c then return end; local hum=c:FindFirstChildOfClass("Humanoid") if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end end local anim=c:FindFirstChild("Animate") if anim then S.unwalkSavedAnimate=anim:Clone();anim:Destroy() end end function F.stopUnwalk() local c=LP.Character if c and S.unwalkSavedAnimate then S.unwalkSavedAnimate:Clone().Parent=c;S.unwalkSavedAnimate=nil end end
local dropActive = false; local DROP_ASCEND_DURATION = 0.25; local DROP_ASCEND_SPEED = 240; local _dropConn = nil local function _dropSetBtn(state) pcall(function() local entry = (_G.VersincMobileButtonRefs or {}).drop if entry and entry.setActive then entry.setActive(state and true or false) end end) end function F.dropTeleportToFloor(char, hum, root) if not root then return false end local ok = false pcall(function() local params = RaycastParams.new() params.FilterDescendantsInstances = { char } params.FilterType = Enum.RaycastFilterType.Exclude params.IgnoreWater = true
local origin = root.Position + Vector3.new(0, 5, 0) local result = workspace:Raycast(origin, Vector3.new(0, -2000, 0), params) if result and result.Position then local offset = ((hum and hum.HipHeight) or 2) + (root.Size.Y / 2) + 0.05 root.CFrame = CFrame.new(root.Position.X, result.Position.Y + offset, root.Position.Z) ok = true elseif root.Position.Y < -100 then root.CFrame = CFrame.new(root.Position.X, 5, root.Position.Z) end root.AssemblyLinearVelocity = Vector3.zero root.AssemblyAngularVelocity = Vector3.zero
if hum and hum.Health > 0 then hum:ChangeState(Enum.HumanoidStateType.Running) end end) return ok end function F.stopAutoTPForAction() if S.autoTPEnabled then pcall(function() if F.stopAutoTP then F.stopAutoTP() end end) S.autoTPEnabled = false pcall(function() if VS and VS.setAutoTPVisual then VS.setAutoTPVisual(false) end end) pcall(function() if F.saveConfig then F.saveConfig() end end) end end function F.runDrop() if dropActive or S.dropActive then return end F.stopAutoTPForAction() local char = LP.Character local hum  = char and char:FindFirstChildOfClass("Humanoid")
local root = char and char:FindFirstChild("HumanoidRootPart") if not char or not hum or not root or hum.Health <= 0 then return end dropActive = true; S.dropActive = true _dropSetBtn(true) local t0 = tick() local duration = tonumber(DROP_ASCEND_DURATION) or 0.25 local speed = tonumber(DROP_ASCEND_SPEED) or 240 if _dropConn then pcall(function() _dropConn:Disconnect() end); _dropConn = nil end local function finish() dropActive = false; S.dropActive = false _dropSetBtn(false) end _dropConn = RunService.Heartbeat:Connect(function() local currentChar = LP.Character
local r  = currentChar and currentChar:FindFirstChild("HumanoidRootPart") local ch = currentChar and currentChar:FindFirstChildOfClass("Humanoid") if not r or not ch or ch.Health <= 0 or not dropActive then if _dropConn then _dropConn:Disconnect(); _dropConn = nil end finish() return end if tick() - t0 >= duration then if _dropConn then _dropConn:Disconnect(); _dropConn = nil end r.AssemblyLinearVelocity = Vector3.zero r.AssemblyAngularVelocity = Vector3.zero F.dropTeleportToFloor(currentChar, ch, r) finish() return end
r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X, speed, r.AssemblyLinearVelocity.Z) end) end function F.stopDrop() dropActive = false; S.dropActive = false if _dropConn then pcall(function() _dropConn:Disconnect() end); _dropConn = nil end _dropSetBtn(false) end LP.CharacterRemoving:Connect(function() F.stopDrop() end) function F.doAutoTPDown(force) local char=LP.Character;if not char then return end; local hrp=char:FindFirstChild("HumanoidRootPart");if not hrp then return end; local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end if not force then
if hum2.FloorMaterial~=Enum.Material.Air then return end if hrp.Position.Y<S.autoTPHeight then return end end hrp.CFrame=CFrame.new(hrp.Position.X,-7.00,hrp.Position.Z) *CFrame.Angles(0,select(2,hrp.CFrame:ToEulerAnglesYXZ()),0) hrp.AssemblyLinearVelocity=Vector3.zero end function F.startAutoTP() if S.autoTPConn then task.cancel(S.autoTPConn);S.autoTPConn=nil end S.autoTPConn=task.spawn(function() while S.autoTPEnabled do task.wait(0.1) pcall(function() F.doAutoTPDown(false) end) end end) end function F.stopAutoTP() S.autoTPEnabled=false
if S.autoTPConn then task.cancel(S.autoTPConn);S.autoTPConn=nil end end function F.runTPFloor() pcall(function() F.doAutoTPDown(true) end) end function F.applyAntiLagDerender(obj) pcall(function() if obj:IsA("Beam") or obj:IsA("Attachment") or obj:IsA("Highlight") or obj:IsA("BillboardGui") then local n = (obj.Name or ""):lower() if n:find("versinc") or n:find("tracer") or n:find("lineesp") or n:find("sevenup") or n:find("playeresp") then return end local p = obj.Parent while p do local pn = (p.Name or ""):lower()
if pn:find("versinc") or pn:find("tracer") or pn == "versinctracers" or pn:find("esp") then return end p = p.Parent end end if obj:IsA("BasePart") then obj.Material = Enum.Material.Plastic; obj.Reflectance = 0; obj.CastShadow = false elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then obj.Enabled = false elseif obj:IsA("Decal") or obj:IsA("Texture") then
if not (obj.Name == "face" and obj.Parent and obj.Parent.Name == "Head") then pcall(function() obj:Destroy() end) end elseif obj:IsA("SurfaceAppearance") then pcall(function() obj:Destroy() end) elseif obj:IsA("Accessory") or obj:IsA("Hat") then for _, d in ipairs(obj:GetDescendants()) do if d:IsA("BasePart") then d.CastShadow = false; d.Material = Enum.Material.Plastic end end elseif obj:IsA("Animator") and obj.Parent and obj.Parent.Parent ~= LP.Character then pcall(function() obj:Destroy() end) end end) end function F.enableAntiLag() S.antiLagEnabled = true if type(enableAntiLag) == "function" then pcall(enableAntiLag) end end function F.disableAntiLag() S.antiLagEnabled = false if type(disableAntiLag) == "function" then pcall(disableAntiLag) end end local _kbOverlay = { screen = nil, conns = {}, buttons = {}, enabled = false, panel = nil, } local function _kbDisconnectAll() for _, c in ipairs(_kbOverlay.conns) do pcall(function() c:Disconnect() end) end
_kbOverlay.conns = {} end local function _kbTrack(conn) table.insert(_kbOverlay.conns, conn) return conn end function F.stopKeyboardOverlay() S.keyboardOverlayEnabled = false; _kbOverlay.enabled = false; _kbDisconnectAll() if _kbOverlay.screen then pcall(function() _kbOverlay.screen:Destroy() end) _kbOverlay.screen = nil end _kbOverlay.buttons = {}; _kbOverlay.panel = nil pcall(function() local env = (type(getgenv) == "function" and getgenv()) or _G if env.__VersincKeyboardOverlay then env.__VersincKeyboardOverlay = nil end end) end function F.startKeyboardOverlay()
if _kbOverlay.enabled and _kbOverlay.screen and _kbOverlay.screen.Parent then S.keyboardOverlayEnabled = true return end F.stopKeyboardOverlay(); S.keyboardOverlayEnabled = true _kbOverlay.enabled = true; local guiParent = nil pcall(function() if type(gethui) == "function" then guiParent = gethui() end end) if not guiParent then pcall(function() guiParent = game:GetService("CoreGui") end) end if not guiParent then guiParent = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 3) end if not guiParent then return end local CONFIG = { guiName = "VersincKeyboardOverlay", uiScale = 1.0,
keySize = 30, keyGap = 4, mouseWidth = 58, mouseHeight = 92, mouseGap = 16, trackSpeed = 1500, trackAttack = 0.65, trackRelease = 0.18, toggleKey = Enum.KeyCode.F8, hideWhileTyping = true, wheelFlash = 0.13, fadeIn = 0.03, fadeOut = 0.11, defaultPos = Vector2.new(0.025, 0.62), } local THEME = { panelFill = Color3.fromRGB(0, 0, 0), panelIdle = 0.40, keyFill = Color3.fromRGB(0, 0, 0), keyIdle = 0.05, pressFill = Color3.fromRGB(255, 255, 255), pressIdle = 0.00, line = Color3.fromRGB(255, 255, 255), lineIdle = 0.35, lineActive = 0.00, textIdle = Color3.fromRGB(255, 255, 255),
textActive = Color3.fromRGB(0, 0, 0), textStroke = 0.70, headerIdle = 0.30, headerLocked = 1.00, font = Enum.Font.GothamBold, fontCaption = Enum.Font.Gotham, } local KEYBOARD_ROWS = { { { id = "Escape", label = "ESC", w = 1.5 }, { id = "One", label = "1" }, { id = "Two", label = "2" }, { id = "Three", label = "3" }, { id = "Four", label = "4" }, { id = "Five", label = "5" }, }, { { id = "Tab", label = "TAB", w = 1.5 }, { id = "Q", label = "Q" }, { id = "W", label = "W" }, { id = "E", label = "E" }, { id = "R", label = "R" }, { id = "T", label = "T" }, }, {
{ id = "CapsLock", label = "CAPS", w = 1.75 }, { id = "A", label = "A" }, { id = "S", label = "S" }, { id = "D", label = "D" }, { id = "F", label = "F" }, { id = "G", label = "G" }, }, { { id = "LeftShift", label = "SHIFT", w = 2.25 }, { id = "Z", label = "Z" }, { id = "X", label = "X" }, { id = "C", label = "C" }, { id = "V", label = "V" }, { id = "B", label = "B" }, }, { { id = "LeftControl", label = "CTRL", w = 1.5 }, { id = "LeftAlt", label = "ALT", w = 1.25 }, { id = "Space", label = "SPACE", w = 3.5 }, }, } local function new(class, props, children) local inst = Instance.new(class)
for key, value in pairs(props or {}) do if key ~= "Parent" then inst[key] = value end end for _, child in ipairs(children or {}) do child.Parent = inst end if props and props.Parent then inst.Parent = props.Parent end return inst end local function kTween(inst, duration, props) TS:Create(inst, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play() end local Cell = {}; Cell.__index = Cell function Cell.new(fill, stroke, label) return setmetatable({ fill = fill, stroke = stroke, label = label, active = false }, Cell) end function Cell:setActive(on)
if self.active == on then return end self.active = on; local duration = on and CONFIG.fadeIn or CONFIG.fadeOut if self.frame then kTween(self.frame, duration, { BackgroundColor3 = on and THEME.pressFill or THEME.keyFill, BackgroundTransparency = on and THEME.pressIdle or THEME.keyIdle, }) end if self.fill and not self.analog then kTween(self.fill, duration, { BackgroundColor3 = THEME.pressFill, BackgroundTransparency = on and THEME.pressIdle or 1, }) end if self.stroke then kTween(self.stroke, duration, { Color = THEME.line, Transparency = on and THEME.lineActive or THEME.lineIdle, }) end
if self.label and not self.analog then kTween(self.label, duration, { TextColor3 = on and THEME.textActive or THEME.textIdle, TextStrokeTransparency = on and 1 or THEME.textStroke, }) end if self.dot then self.dot.BackgroundColor3 = on and Color3.new(0, 0, 0) or THEME.pressFill; self.dot.BackgroundTransparency = on and 0 or 0.15 end end function Cell:flash(duration) self.flashToken = (self.flashToken or 0) + 1; local token = self.flashToken; self:setActive(true) task.delay(duration or CONFIG.wheelFlash, function() if self.flashToken == token then self:setActive(false) end end) end
local function makeKey(parent, def, rect) local cornerR = def.circle and UDim.new(1, 0) or UDim.new(0, 5) local frame = new("Frame", { Name = def.id or "Key", BackgroundColor3 = THEME.keyFill, BackgroundTransparency = THEME.keyIdle, BorderSizePixel = 0, ClipsDescendants = true, Position = UDim2.fromOffset(rect.x, rect.y), Size = UDim2.fromOffset(rect.w, rect.h), Parent = parent, }, { new("UICorner", { CornerRadius = cornerR }) }) local stroke = new("UIStroke", { Color = THEME.line, Thickness = 1.4, Transparency = THEME.lineIdle, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = frame, })
local fill = new("Frame", { Name = "Fill", BackgroundColor3 = THEME.pressFill, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = frame, }, { new("UICorner", { CornerRadius = cornerR }) }) local label if def.label then label = new("TextLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Font = THEME.font, Text = def.label, TextColor3 = THEME.textIdle, TextScaled = true, TextStrokeColor3 = Color3.new(0, 0, 0), TextStrokeTransparency = THEME.textStroke, ZIndex = 3, Parent = frame, }, { new("UIPadding", {
PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2), }), new("UITextSizeConstraint", { MaxTextSize = math.max(9, math.floor(rect.h * 0.55)) }), }) end local cell = Cell.new(fill, stroke, label); cell.frame = frame return cell end pcall(function() local old = guiParent:FindFirstChild(CONFIG.guiName) if old then old:Destroy() end end) local screen = new("ScreenGui", { Name = CONFIG.guiName, ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 9999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = guiParent, })
_kbOverlay.screen = screen local HEADER_HEIGHT, PADDING = 18, 8; local unit = CONFIG.keySize + CONFIG.keyGap; local widestRow = 0 for _, row in ipairs(KEYBOARD_ROWS) do local total = 0 for _, def in ipairs(row) do total = total + (def.w or 1) end widestRow = math.max(widestRow, total) end local keysWidth = widestRow * unit - CONFIG.keyGap; local keysHeight = #KEYBOARD_ROWS * unit - CONFIG.keyGap local bodySize = Vector2.new( keysWidth + CONFIG.mouseGap + CONFIG.mouseWidth, math.max(keysHeight, CONFIG.mouseHeight) ) local root = new("Frame", { Name = "Panel", Active = false,
BackgroundColor3 = THEME.panelFill, BackgroundTransparency = THEME.panelIdle, BorderSizePixel = 0, Size = UDim2.fromOffset(bodySize.X + PADDING * 2, bodySize.Y + PADDING * 2 + HEADER_HEIGHT), Position = UDim2.fromScale(CONFIG.defaultPos.X, CONFIG.defaultPos.Y), Parent = screen, }, { new("UIScale", { Scale = CONFIG.uiScale }), new("UICorner", { CornerRadius = UDim.new(0, 10) }), }) new("UIStroke", { Color = THEME.line, Thickness = 1, Transparency = 0.85, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = root, }) local header = new("Frame", { Name = "Handle", Active = true,
BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = THEME.headerIdle, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, HEADER_HEIGHT), Parent = root, }, { new("UICorner", { CornerRadius = UDim.new(0, 8) }), new("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 5) }), }) new("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, -22, 1, 0), Font = THEME.fontCaption, Text = "KEYBOARD + MOUSE", TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = THEME.textIdle, TextTransparency = 0.25, Parent = header, }) local body = new("Frame", {
Name = "Body", Active = false, BackgroundTransparency = 1, Position = UDim2.fromOffset(PADDING, HEADER_HEIGHT + PADDING), Size = UDim2.fromOffset(bodySize.X, bodySize.Y), Parent = root, }) local Buttons = {} for rowIndex, row in ipairs(KEYBOARD_ROWS) do local x = 0; local y = (rowIndex - 1) * unit for _, def in ipairs(row) do local width = (def.w or 1) * unit - CONFIG.keyGap local cell = makeKey(body, def, { x = math.floor(x), y = y, w = math.floor(width), h = CONFIG.keySize, }) if def.id then Buttons[def.id] = cell end x = x + (def.w or 1) * unit end end
local originX = keysWidth + CONFIG.mouseGap; local originY = math.floor((bodySize.Y - CONFIG.mouseHeight) / 2); local width, height = CONFIG.mouseWidth, CONFIG.mouseHeight; local radius = math.floor(width * 0.42); local topPart = math.floor(height * 0.40); local wheelW = math.max(7, math.floor(width * 0.16)); local sideW = math.floor((width - wheelW - 4) / 2) local mouseBody = new("Frame", { Name = "Mouse", BackgroundColor3 = THEME.keyFill, BackgroundTransparency = THEME.keyIdle, BorderSizePixel = 0, ClipsDescendants = true, Position = UDim2.fromOffset(originX, originY),
Size = UDim2.fromOffset(width, height), Parent = body, }, { new("UICorner", { CornerRadius = UDim.new(0, radius) }) }) new("UIStroke", { Color = THEME.line, Thickness = 1.4, Transparency = THEME.lineIdle, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = mouseBody, }) local function makeMouseButton(name, clipX, fillX) local clip = new("Frame", { Name = name .. "Clip", BackgroundTransparency = 1, ClipsDescendants = true, Position = UDim2.fromOffset(clipX, 0), Size = UDim2.fromOffset(sideW, topPart), ZIndex = 2, Parent = mouseBody, }) local fill = new("Frame", {
Name = name, BackgroundColor3 = THEME.pressFill, BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(fillX, 0), Size = UDim2.fromOffset(sideW + radius, topPart + radius), Parent = clip, }, { new("UICorner", { CornerRadius = UDim.new(0, radius) }) }) local cell = Cell.new(fill, nil, nil) cell.frame = fill return cell end local mouseLeft = makeMouseButton("LeftButton", 0, 0); local mouseRight = makeMouseButton("RightButton", width - sideW, -radius); Buttons.Mouse1 = mouseLeft; Buttons.Mouse2 = mouseRight new("Frame", {
Name = "Split", BackgroundColor3 = THEME.line, BackgroundTransparency = 0.55, BorderSizePixel = 0, Position = UDim2.fromOffset(0, topPart), Size = UDim2.new(1, 0, 0, 1), ZIndex = 4, Parent = mouseBody, }) local wheelH = math.floor(topPart * 0.60) local wheel = new("Frame", { Name = "Wheel", BackgroundColor3 = THEME.keyFill, BackgroundTransparency = 0.1, BorderSizePixel = 0, ClipsDescendants = true, Position = UDim2.fromOffset(math.floor((width - wheelW) / 2), math.floor(topPart * 0.20)), Size = UDim2.fromOffset(wheelW, wheelH), ZIndex = 5, Parent = mouseBody,
}, { new("UICorner", { CornerRadius = UDim.new(0, math.floor(wheelW / 2)) }) }) local wheelStroke = new("UIStroke", { Color = THEME.line, Thickness = 1.2, Transparency = THEME.lineIdle, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = wheel, }) local wheelFill = new("Frame", { Name = "Fill", BackgroundColor3 = THEME.pressFill, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 6, Parent = wheel, }, { new("UICorner", { CornerRadius = UDim.new(0, math.floor(wheelW / 2)) }) }) local mouseWheel = Cell.new(wheelFill, wheelStroke, nil)
mouseWheel.frame = wheel; mouseWheel.basePosition = wheel.Position; Buttons.Mouse3 = mouseWheel; local zone = math.min(math.floor(width / 2) - 7, math.floor((height - topPart) / 2) - 6) local ring = new("Frame", { Name = "TrackZone", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(math.floor(width / 2), topPart + math.floor((height - topPart) / 2)), Size = UDim2.fromOffset(zone * 2, zone * 2), ZIndex = 3, Parent = mouseBody, }, { new("UICorner", { CornerRadius = UDim.new(1, 0) }) }) new("UIStroke", {
Color = THEME.line, Thickness = 1, Transparency = 0.8, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = ring, }) local trackerDot = new("Frame", { Name = "Pointer", BackgroundColor3 = THEME.pressFill, BackgroundTransparency = 0.2, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(8, 8), ZIndex = 4, Parent = ring, }, { new("UICorner", { CornerRadius = UDim.new(1, 0) }) }) local trackerRadius = zone - 4 _kbOverlay.buttons = Buttons local function isTyping()
return CONFIG.hideWhileTyping and UIS:GetFocusedTextBox() ~= nil end local function releaseAll() for _, cell in pairs(Buttons) do cell:setActive(false) end if mouseWheel.frame and mouseWheel.basePosition then mouseWheel.frame.Position = mouseWheel.basePosition end trackerDot.Position = UDim2.fromScale(0.5, 0.5) end local function resolveId(input) local kind = input.UserInputType if kind == Enum.UserInputType.Keyboard then return input.KeyCode.Name elseif kind == Enum.UserInputType.MouseButton1 then return "Mouse1" elseif kind == Enum.UserInputType.MouseButton2 then return "Mouse2"
elseif kind == Enum.UserInputType.MouseButton3 then return "Mouse3" end return nil end _kbTrack(UIS.InputBegan:Connect(function(input) if isTyping() then return end local id = resolveId(input); local cell = id and Buttons[id] if cell then cell:setActive(true) end end)) _kbTrack(UIS.InputEnded:Connect(function(input) local id = resolveId(input) local cell = id and Buttons[id] if cell then cell:setActive(false) end end)) _kbTrack(UIS.InputChanged:Connect(function(input) if input.UserInputType ~= Enum.UserInputType.MouseWheel or isTyping() then return end
local up = input.Position.Z > 0; mouseWheel:flash(CONFIG.wheelFlash); local base = mouseWheel.basePosition; mouseWheel.frame.Position = base + UDim2.fromOffset(0, up and -3 or 3) task.delay(CONFIG.wheelFlash, function() if mouseWheel.frame then kTween(mouseWheel.frame, 0.08, { Position = base }) end end) end)) local pointerAccum, pointerCurrent, pointerLast = Vector2.zero, Vector2.zero, nil _kbTrack(UIS.InputChanged:Connect(function(input) if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end local delta = Vector2.new(input.Delta.X, input.Delta.Y)
if delta.Magnitude < 0.001 then local position = Vector2.new(input.Position.X, input.Position.Y) if pointerLast then delta = position - pointerLast end pointerLast = position else pointerLast = nil end pointerAccum = pointerAccum + delta end)) _kbTrack(RunService.RenderStepped:Connect(function(step) local frame = math.clamp(step, 1 / 240, 1 / 15) local velocity = pointerAccum / frame; pointerAccum = Vector2.zero; local target = Vector2.zero; local speed = velocity.Magnitude if speed > 1 then
local amount = 1 - math.exp(-speed / CONFIG.trackSpeed); target = velocity.Unit * math.clamp(amount, 0, 1) end local rate = target.Magnitude > pointerCurrent.Magnitude and CONFIG.trackAttack or CONFIG.trackRelease; pointerCurrent = pointerCurrent + (target - pointerCurrent) * math.clamp(rate * frame * 60, 0, 1) if pointerCurrent.Magnitude < 0.004 then pointerCurrent = Vector2.zero end trackerDot.Position = UDim2.new( 0.5, pointerCurrent.X * trackerRadius, 0.5, pointerCurrent.Y * trackerRadius ) trackerDot.BackgroundTransparency = 0.2 - math.min(pointerCurrent.Magnitude, 1) * 0.2 end)) do
local dragInput, startMouse, startOffset _kbTrack(header.InputBegan:Connect(function(input) local kind = input.UserInputType if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then return end local view = screen.AbsoluteSize; dragInput = input; startMouse = Vector2.new(input.Position.X, input.Position.Y); startOffset = Vector2.new(root.Position.X.Scale * view.X, root.Position.Y.Scale * view.Y) end)) _kbTrack(UIS.InputChanged:Connect(function(input) if not dragInput then return end local moving if dragInput.UserInputType == Enum.UserInputType.Touch then
moving = (input == dragInput) else moving = (input.UserInputType == Enum.UserInputType.MouseMovement) end if not moving then return end local view = screen.AbsoluteSize; local target = startOffset + (Vector2.new(input.Position.X, input.Position.Y) - startMouse); root.Position = UDim2.fromScale(target.X / view.X, target.Y / view.Y) end)) _kbTrack(UIS.InputEnded:Connect(function(input) if dragInput and input == dragInput then dragInput = nil end end)) end _kbTrack(UIS.InputBegan:Connect(function(input) if input.KeyCode ~= CONFIG.toggleKey or isTyping() then return end
screen.Enabled = not screen.Enabled if not screen.Enabled then releaseAll() end end)) _kbTrack(UIS.WindowFocusReleased:Connect(releaseAll)) pcall(function() local env = (type(getgenv) == "function" and getgenv()) or _G env.__VersincKeyboardOverlay = { destroy = F.stopKeyboardOverlay, screen = screen } end) end function F.findMedusa() local c = LP.Character if not c then return nil end for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") then local n = t.Name:lower() if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end local bp = LP:FindFirstChild("Backpack")
if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then local n = t.Name:lower() if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end end return nil end function F.useMedusaCounter() if S.medusaDebounce then return end if MEDUSA_COOLDOWN > (tick() - S.medusaLastUsed) then return end local c = LP.Character if not c then return end S.medusaDebounce = true; local med = F.findMedusa() if not med then S.medusaDebounce = false; return end if med.Parent ~= c then local hum2 = c:FindFirstChildOfClass("Humanoid") if hum2 then hum2:EquipTool(med) end end
pcall(function() med:Activate() end) S.medusaLastUsed = tick(); S.medusaDebounce = false end function F.onAnchorChanged(part) return part:GetPropertyChangedSignal("Anchored"):Connect(function() if part.Anchored and part.Transparency == 1 then if S.medusaResetEnabled then if F.doInstaReset then F.doInstaReset() end elseif S.medusaCounterEnabled then F.useMedusaCounter() end end end) end function F.setupMedusa(char) for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end Conns.anchor = {} if not char then return end for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") then table.insert(Conns.anchor, F.onAnchorChanged(part)) end end table.insert(Conns.anchor, char.DescendantAdded:Connect(function(part) if part:IsA("BasePart") then table.insert(Conns.anchor, F.onAnchorChanged(part)) end end)) end function F.stopMedusaCounter() for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end Conns.anchor = {} end function F.refreshMedusaWatch() if S.medusaCounterEnabled or S.medusaResetEnabled then F.setupMedusa(LP.Character) else F.stopMedusaCounter() end end
local BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"} function F.findBatForCounter() local c=LP.Character;if not c then return nil end; local bp=LP:FindFirstChildOfClass("Backpack") for _,name in ipairs(BAT_COUNTER_SLAP_LIST) do local t=c:FindFirstChild(name) or (bp and bp:FindFirstChild(name));if t then return t end end for _,ch in ipairs(c:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end
if bp then for _,ch in ipairs(bp:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end end return nil end function F.swingBatForCounter(bat,char) local hum2=char:FindFirstChildOfClass("Humanoid") if bat.Parent~=char then if hum2 then pcall(function() hum2:EquipTool(bat) end) end;task.wait(0.05) end local remote=bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction") if remote and remote:IsA("RemoteEvent") then pcall(function() remote:FireServer() end);task.wait(0.15);pcall(function() remote:FireServer() end)
else pcall(function() bat:Activate() end);task.wait(0.15);pcall(function() bat:Activate() end) end end S.startBatCounter=function() if Conns.batCounter then return end Conns.batCounter=RunService.Heartbeat:Connect(function() if not S.batCounterEnabled then return end if batCounterDebounce then return end local char=LP.Character;if not char then return end; local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end; local st=hum2:GetState() if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown then
batCounterDebounce=true task.spawn(function() local bat=F.findBatForCounter() if bat then F.swingBatForCounter(bat,char) end task.wait(0.5);batCounterDebounce=false end) end end) end S.stopBatCounter=function() if Conns.batCounter then Conns.batCounter:Disconnect();Conns.batCounter=nil end batCounterDebounce=false end function F.getAutoBatTarget() local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not root then return nil end local now=tick() if now-S._autoBatLastScan<=0.1 and S._autoBatTarget and S._autoBatTarget.Parent then
local hum=S._autoBatTarget.Parent:FindFirstChildOfClass("Humanoid") if hum and hum.Health>0 then return S._autoBatTarget end end S._autoBatLastScan=now; S._autoBatTarget=nil; local closest,minDist=nil,math.huge for _,plr in ipairs(Players:GetPlayers()) do if plr~=LP and plr.Character then local tRoot=plr.Character:FindFirstChild("HumanoidRootPart"); local hum=plr.Character:FindFirstChildOfClass("Humanoid") if tRoot and hum and hum.Health>0 then local dist=(tRoot.Position-root.Position).Magnitude if dist<minDist then minDist=dist;closest=tRoot end end end end S._autoBatTarget=closest
return S._autoBatTarget end S.resetAutoBatMotion=function() local char=LP.Character; local hrp=char and char:FindFirstChild("HumanoidRootPart"); local hum=char and char:FindFirstChildOfClass("Humanoid") if hrp then hrp.AssemblyLinearVelocity=hrp.AssemblyLinearVelocity*0.3;hrp.AssemblyAngularVelocity=Vector3.zero end if hum then hum.AutoRotate=true end end local _autoTPWasEnabled=false S.enableAutoBat = function() if S.autoLeftEnabled then S.autoLeftEnabled=false;if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end;F.stopAutoLeft() end
if S.autoRightEnabled then S.autoRightEnabled=false;if S.autoRightSetVisual then S.autoRightSetVisual(false) end;F.stopAutoRight() end if S.autoTPEnabled then _autoTPWasEnabled=true;F.stopAutoTP();if VS.setAutoTPVisual then VS.setAutoTPVisual(false) end else _autoTPWasEnabled=false end S.autoBatEquippedThisRun=false; S.autoBatEnabled=true end S.disableAutoBat = function() S.autoBatEnabled=false; S.autoBatEquippedThisRun=false; local char=LP.Character if char then local hum2=char:FindFirstChildOfClass("Humanoid") if hum2 then hum2.AutoRotate=true end end
if S.resetAutoBatMotion then S.resetAutoBatMotion() end if _autoTPWasEnabled then _autoTPWasEnabled=false;S.autoTPEnabled=true if VS.setAutoTPVisual then VS.setAutoTPVisual(true) end;F.startAutoTP() end F.destroyProxy() end function F.queueAutoLeftStart() if not F.safeModeTryStart() then S.autoLeftEnabled=false; if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end; return end S.autoLeftEnabled=true if S.autoRightEnabled then S.autoRightEnabled=false;if S.autoRightSetVisual then S.autoRightSetVisual(false) end;F.stopAutoRight() end
if S.autoBatEnabled then S.disableAutoBat();if S.autoBatSetVisual then S.autoBatSetVisual(false) end end F.startAutoLeft() end function F.queueAutoRightStart() if not F.safeModeTryStart() then S.autoRightEnabled=false; if S.autoRightSetVisual then S.autoRightSetVisual(false) end; return end S.autoRightEnabled=true if S.autoLeftEnabled then S.autoLeftEnabled=false;if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end;F.stopAutoLeft() end if S.autoBatEnabled then S.disableAutoBat();if S.autoBatSetVisual then S.autoBatSetVisual(false) end end F.startAutoRight() end
function F.queueAutoBatStart() if not F.safeModeTryStart() then if S.autoBatSetVisual then S.autoBatSetVisual(false) end; return end if S.autoLeftEnabled then S.autoLeftEnabled=false;if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end;F.stopAutoLeft() end if S.autoRightEnabled then S.autoRightEnabled=false;if S.autoRightSetVisual then S.autoRightSetVisual(false) end;F.stopAutoRight() end S.enableAutoBat() end RunService.Heartbeat:Connect(function() if not S.autoBatEnabled then return end
local char=LP.Character; local hum=char and char:FindFirstChildOfClass("Humanoid"); local root=char and char:FindFirstChild("HumanoidRootPart") if not root or not hum then return end if not S.autoBatEquippedThisRun then S.autoBatEquippedThisRun=true if not char:FindFirstChildOfClass("Tool") then local bp=LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack"); local bpBat=bp and bp:FindFirstChild("Bat") if bpBat then pcall(function() hum:EquipTool(bpBat) end) end end end local target=F.getAutoBatTarget() if target then
local targetVel=target.AssemblyLinearVelocity; local aimTargetPos=target.Position+(targetVel*math.clamp(targetVel.Magnitude/130,0.05,0.15))+Vector3.new(0,S.AUTO_BAT_V_OFF,0); hum.AutoRotate=false; local look=aimTargetPos-root.Position; local flatLook=Vector3.new(look.X,0,look.Z) if look.Magnitude>0.01 and flatLook.Magnitude>0.01 then
local targetYaw=math.deg(math.atan2(-flatLook.X,-flatLook.Z)); local yawDelta=(targetYaw-root.Orientation.Y+180)%360-180; local targetPitch=math.deg(math.atan2(look.Y,flatLook.Magnitude)); local pitchDelta=(targetPitch-root.Orientation.X+180)%360-180; local yawRate=math.clamp(math.rad(yawDelta)*S.AUTO_BAT_TURN_SPEED,-S.AUTO_BAT_MAX_TURN_RATE,S.AUTO_BAT_MAX_TURN_RATE); local pitchRate=math.clamp(math.rad(pitchDelta)*S.AUTO_BAT_TURN_SPEED,-S.AUTO_BAT_MAX_TURN_RATE,S.AUTO_BAT_MAX_TURN_RATE); local yawRad=math.rad(root.Orientation.Y); local rightAxis=Vector3.new(math.cos(yawRad),0,-math.sin(yawRad)); root.AssemblyAngularVelocity=Vector3.new(0,yawRate,0)+(rightAxis*pitchRate)
else root.AssemblyAngularVelocity=Vector3.zero end local dir=look.Magnitude>0.01 and look.Unit or Vector3.zero; local standPos=aimTargetPos-(dir*S.AUTO_BAT_DIST)+Vector3.new(0,S.AUTO_BAT_HEIGHT,0); local moveDir=standPos-root.Position; local hDir=Vector3.new(moveDir.X,0,moveDir.Z); local hVel=hDir.Magnitude>0.1 and hDir.Unit*S.AUTO_BAT_SPEED or Vector3.zero; local vVel=math.abs(moveDir.Y)>0.1 and Vector3.new(0,math.sign(moveDir.Y)*S.AUTO_BAT_VERT_SPEED,0) or Vector3.new(0,-2,0); local proxy = F.ensureProxy() if proxy then proxy.AssemblyLinearVelocity = hVel + vVel end
if hDir.Magnitude>0.5 then hum:Move(hDir.Unit,false) end else hum.AutoRotate=true; root.AssemblyAngularVelocity=Vector3.zero end if S.autoSwingEnabled then local bat=char:FindFirstChild("Bat") if bat and bat:IsA("Tool") then bat:Activate() end end end) LP.CharacterAdded:Connect(function(char) F.destroyProxy() task.wait(0.5); F.setupSpeedIndicator(char) if S.medusaCounterEnabled or S.medusaResetEnabled then F.setupMedusa(char) end if S.batCounterEnabled then S.startBatCounter() end if S.unwalkEnabled then task.wait(0.5);F.startUnwalk() end if S.antiRagdollEnabled then
task.wait(0.3); F.startAntiRagdoll() end if infJumpEnabled then task.wait(0.2); F.startInfJump() end if aimbotEnabled then task.wait(0.3); startAimbot() end if tpBatEnabled then task.wait(0.3); startTPBat() end pcall(function() if K7.headlessEnabled then task.wait(0.2); K7.applyHeadless(char, true) end if K7.korbloxEnabled then task.wait(0.2); K7.applyKorblox(char, true) end if S.medusaResetEnabled or S.medusaCounterEnabled then task.wait(0.2); F.setupMedusa(char) end if K7.bodyLockEnabled then task.wait(0.2); K7.startBodyLock() end
if K7.animPackEnabled then task.wait(0.3); K7.applyAnimPack(K7.animPackName) end if K7.lineESPEnabled or K7.speedESPEnabled then task.wait(0.5); K7.refreshESP() end end) end) if LP.Character then F.setupSpeedIndicator(LP.Character) end _G.AceNoPlayerCollisionState = _G.AceNoPlayerCollisionState or {connections = {}, running = false} function F.setOtherPlayerCollision(state) for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then for _, part in ipairs(plr.Character:GetDescendants()) do if part:IsA("BasePart") then pcall(function() part.CanCollide = state end) end end
end end end function F.enableNoPlayerCollision() local st = _G.AceNoPlayerCollisionState if st.running then return end S.noPlayerCollisionEnabled = true; st.running = true for _, conn in ipairs(st.connections or {}) do pcall(function() conn:Disconnect() end) end st.connections = {}; F.setOtherPlayerCollision(false) table.insert(st.connections, LP.CharacterAdded:Connect(function() task.wait(0.5) if S.noPlayerCollisionEnabled then F.setOtherPlayerCollision(false) end end)) table.insert(st.connections, Players.PlayerAdded:Connect(function(plr) local c = plr.CharacterAdded:Connect(function()
task.wait(0.5) if S.noPlayerCollisionEnabled then F.setOtherPlayerCollision(false) end end) table.insert(st.connections, c) end)) local collisionScanElapsed = 0 table.insert(st.connections, RunService.Heartbeat:Connect(function(dt) if not S.noPlayerCollisionEnabled then return end collisionScanElapsed = collisionScanElapsed + (dt or 0) if collisionScanElapsed < 0.25 then return end collisionScanElapsed = 0 for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then for _, part in ipairs(plr.Character:GetDescendants()) do
if part:IsA("BasePart") and part.CanCollide == true then pcall(function() part.CanCollide = false end) end end end end end)) end function F.disableNoPlayerCollision() local st = _G.AceNoPlayerCollisionState; S.noPlayerCollisionEnabled = false if not st.running then return end st.running = false for _, conn in ipairs(st.connections or {}) do pcall(function() conn:Disconnect() end) end st.connections = {}; F.setOtherPlayerCollision(true) end function F.safeModeGetCountdownLabel() local ok, label = pcall(function() local pg = LP:FindFirstChild("PlayerGui") if not pg then return nil end
local a = pg:FindFirstChild("DuelsMachineTopFrame"); local b = a and a:FindFirstChild("DuelsMachineTopFrame"); local t = b and b:FindFirstChild("Timer") return t and t:FindFirstChild("Label") end) return (ok and label) or nil end function F.safeModeCountdownNumber(text) local t = tostring(text or ""):upper():gsub("^%s+", ""):gsub("%s+$", "") if t == "GO" or t == "START" or t == "READY" then return true end local n = tonumber(t) return n ~= nil and n >= 0 and n <= 10 end function F.safeModeInDuelCountdown() local label = F.safeModeGetCountdownLabel()
return label and F.safeModeCountdownNumber(label.Text) or false end function F.safeModeHoldingBrainrot() local ok, val = pcall(function() return LP:GetAttribute("Stealing") end) if ok and val == true then return true end local char = LP.Character if not char then return false end local ok3, val3 = pcall(function() return char:GetAttribute("Stealing") end) if ok3 and val3 == true then return true end if F.isCarryingBrainrot and F.isCarryingBrainrot(char) then return true end return false end function F.safeModeIsLocked() if not S.safeModeEnabled then return false end
return F.safeModeInDuelCountdown() or F.safeModeHoldingBrainrot() end function F.safeModeForceStop(reason) local stopped = false if tpBatEnabled and stopTPBat then pcall(function() stopTPBat() end) if VS.setTPBatVisual then pcall(VS.setTPBatVisual, false) end stopped = true end if (aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true)) and setAimbotState then pcall(function() setAimbotState(false) end) stopped = true end if S.autoBatEnabled then S.autoBatEnabled = false if S.disableAutoBat then pcall(S.disableAutoBat) end if S.autoBatSetVisual then pcall(S.autoBatSetVisual, false) end stopped = true end if S.autoLeftEnabled then
S.autoLeftEnabled = false if F.stopAutoLeft then F.stopAutoLeft() end if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end stopped = true end if S.autoRightEnabled then S.autoRightEnabled = false if F.stopAutoRight then F.stopAutoRight() end if S.autoRightSetVisual then S.autoRightSetVisual(false) end stopped = true end if stopped then print("[BHUB DUELS] Safe Mode:", reason or "SAFE MODE LOCK") end end function F.safeModeTryStart() if F.safeModeIsLocked() then F.safeModeForceStop("SAFE MODE LOCK") return false end return true end if not _G.__VersincSafeModeMonitor then
_G.__VersincSafeModeMonitor = true RunService.Heartbeat:Connect(function() if S.safeModeEnabled and F.safeModeIsLocked() then F.safeModeForceStop("SAFE MODE LOCK") end end) end function F.setupDeathReset() end _G.AceAutoResetOnMed = _G.AceAutoResetOnMed or { conns = {}, enabled = false, medTriggered = false, lastFire = 0, cooldown = 2.25 } function F.autoResetShouldFire(part) local state = _G.AceAutoResetOnMed if not state or not state.enabled then return false end if state.medTriggered then return false end if tick() - (state.lastFire or 0) < (state.cooldown or 2.25) then return false end
if not part or not part.Parent then return false end if part:FindFirstAncestorOfClass("Tool") or part:FindFirstAncestorOfClass("Accessory") then return false end return part.Anchored == true and part.Transparency == 1 end function F.autoResetFireOnce(part) if not F.autoResetShouldFire(part) then return end local state = _G.AceAutoResetOnMed; state.medTriggered = true; state.lastFire = tick() task.delay(2.3, function() if state.enabled and F.doInstaReset then pcall(F.doInstaReset) end end) end function F.stopAutoResetOnMed() local state = _G.AceAutoResetOnMed if not state then return end
for _, conn in ipairs(state.conns or {}) do pcall(function() conn:Disconnect() end) end state.conns = {}; state.medTriggered = false end function F.startAutoResetOnMed(char) local state = _G.AceAutoResetOnMed if not state then return end F.stopAutoResetOnMed(); state.medTriggered = false char = char or LP.Character if not char then return end for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then table.insert(state.conns, part:GetPropertyChangedSignal("Anchored"):Connect(function() F.autoResetFireOnce(part) end)) F.autoResetFireOnce(part) end end
table.insert(state.conns, char.DescendantAdded:Connect(function(part) if part:IsA("BasePart") then table.insert(state.conns, part:GetPropertyChangedSignal("Anchored"):Connect(function() F.autoResetFireOnce(part) end)) F.autoResetFireOnce(part) end end)) table.insert(state.conns, char.AncestryChanged:Connect(function(_, parent) if not parent then state.medTriggered = false end end)) end function F.setAutoResetOnMed(on) S.autoResetOnMedEnabled = on and true or false; _G.AceAutoResetOnMed.enabled = S.autoResetOnMedEnabled if S.autoResetOnMedEnabled then F.startAutoResetOnMed(LP.Character) else
F.stopAutoResetOnMed() end end if not _G.__VersincMedFlingCharConn then _G.__VersincMedFlingCharConn = true LP.CharacterAdded:Connect(function(char) if S.autoResetOnMedEnabled then task.wait(0.25); F.startAutoResetOnMed(char) end end) end S._tracerFolder = nil; S._tracerConn = nil function F.clearTracers() if S._tracerFolder then pcall(function() S._tracerFolder:Destroy() end) end S._tracerFolder = nil end function F.refreshTracers() if not S.showTracerEnabled then F.clearTracers(); return end local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
if not myRoot then return end local folder = S._tracerFolder if not folder or not folder.Parent then folder = Instance.new("Folder"); folder.Name = "VersincTracers"; folder.Parent = workspace; S._tracerFolder = folder end local att0 = myRoot:FindFirstChild("VersincTracerAtt") if not att0 or att0.Parent ~= myRoot then if att0 then pcall(function() att0:Destroy() end) end att0 = Instance.new("Attachment"); att0.Name = "VersincTracerAtt"; att0.Parent = myRoot end local alive = {} for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and plr.Character then
local root = plr.Character:FindFirstChild("HumanoidRootPart"); local hum = plr.Character:FindFirstChildOfClass("Humanoid") if root and hum and hum.Health > 0 then alive[plr.Name] = true; local beam = folder:FindFirstChild("TR_" .. plr.Name); local att1 = root:FindFirstChild("VersincTracerAtt") if not att1 or att1.Parent ~= root then if att1 then pcall(function() att1:Destroy() end) end att1 = Instance.new("Attachment"); att1.Name = "VersincTracerAtt"; att1.Parent = root end if not beam then
beam = Instance.new("Beam"); beam.Name = "TR_" .. plr.Name; beam.Width0 = 0.12; beam.Width1 = 0.08; beam.FaceCamera = true; beam.LightEmission = 0.65; beam.LightInfluence = 0; beam.Segments = 1; beam.Color = ColorSequence.new((S and S.themeColor) or (COLORS and COLORS.accent) or Color3.fromRGB(255, 255, 255)); beam.Transparency = NumberSequence.new(0.12); beam.Parent = folder end beam.Attachment0 = att0; beam.Attachment1 = att1 end end end for _, ch in ipairs(folder:GetChildren()) do if ch:IsA("Beam") then local name = ch.Name:match("^TR_(.+)$") if name and not alive[name] then
pcall(function() ch:Destroy() end) end end end end function F.setShowTracer(on) S.showTracerEnabled = on and true or false if S._tracerConn then pcall(function() S._tracerConn:Disconnect() end); S._tracerConn = nil end if S.showTracerEnabled then F.refreshTracers(); local acc = 0 S._tracerConn = RunService.Heartbeat:Connect(function(dt) acc = acc + (dt or 0) if acc < 0.2 then return end acc = 0; F.refreshTracers() if S._tracerFolder then for _, ch in ipairs(S._tracerFolder:GetDescendants()) do if ch:IsA("Beam") then ch.Enabled = true end end end end) else F.clearTracers() end end
S._ragdollCdConn = nil; S._ragdollCdCharConn = nil; S._ragdollCdEnd = 0; S._ragdollCdLabel = nil; local RAGDOLL_CD_SECONDS = 2.6 function F.stopRagdollCountdown() if S._ragdollCdConn then S._ragdollCdConn:Disconnect(); S._ragdollCdConn = nil end if S._ragdollCdCharConn then S._ragdollCdCharConn:Disconnect(); S._ragdollCdCharConn = nil end if S._ragdollCdLabel then S._ragdollCdLabel.Visible = false; S._ragdollCdLabel.Text = "" end if S._ragdollCdBillboard then pcall(function() S._ragdollCdBillboard:Destroy() end) S._ragdollCdBillboard = nil; S._ragdollCdLabel = nil end end
function F.ensureRagdollCdLabel(char) char = char or LP.Character; local head = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")) if not head then return nil end pcall(function() local pg = LP:FindFirstChild("PlayerGui") local old = pg and pg:FindFirstChild("VersincRagdollCD") if old then old:Destroy() end end) if S._ragdollCdBillboard then pcall(function() S._ragdollCdBillboard:Destroy() end) S._ragdollCdBillboard = nil; S._ragdollCdLabel = nil end
local bb = Instance.new("BillboardGui"); bb.Name = "VersincRagdollCD"; bb.Adornee = head; bb.Size = UDim2.new(0, 90, 0, 40); bb.StudsOffset = Vector3.new(0, 5.8, 0); bb.AlwaysOnTop = true; bb.MaxDistance = 200; bb.Enabled = false; bb.Parent = head; S._ragdollCdBillboard = bb; local bg = Instance.new("Frame"); bg.Name = "BG"; bg.Size = UDim2.new(1, 0, 1, 0); bg.BackgroundColor3 = Color3.fromRGB(12, 12, 14); bg.BackgroundTransparency = 0.15; bg.BorderSizePixel = 0; bg.Visible = false; bg.Parent = bb; local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 10); c.Parent = bg; local st = Instance.new("UIStroke"); st.Color = Color3.fromRGB(180, 180, 185); st.Thickness = 1; st.Transparency = 0.4; st.Parent = bg; local lbl = Instance.new("TextLabel"); lbl.Name = "CD"; lbl.Size = UDim2.new(1, -6, 1, -4); lbl.Position = UDim2.new(0, 3, 0, 2); lbl.BackgroundTransparency = 1; lbl.Text = ""; lbl.TextColor3 = Color3.fromRGB(245, 245, 247); lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 18; lbl.TextStrokeTransparency = 0.35; lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); lbl.Visible = false; lbl.Parent = bg; S._ragdollCdLabel = lbl
return lbl end function F.hookRagdollCountdown(char) F.stopRagdollCountdown() if not S.ragdollCountdownEnabled then return end char = char or LP.Character if not char then return end local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 4) if not hum then return end F.ensureRagdollCdLabel(char); S._ragdollCdEnd = 0 local function showCd(on) local bb = S._ragdollCdBillboard; local lbl = S._ragdollCdLabel if bb then bb.Enabled = on and true or false end if lbl then lbl.Visible = on and true or false if lbl.Parent then lbl.Parent.Visible = on and true or false end
if not on then lbl.Text = "" end end end local function beginCountdown() S._ragdollCdEnd = tick() + RAGDOLL_CD_SECONDS; showCd(true) end local function isRag() local st = hum:GetState() return hum.PlatformStand or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown end S._ragdollCdCharConn = hum.StateChanged:Connect(function(_, newState) if newState == Enum.HumanoidStateType.Physics or newState == Enum.HumanoidStateType.Ragdoll or newState == Enum.HumanoidStateType.FallingDown then beginCountdown() end end)
S._ragdollCdConn = RunService.RenderStepped:Connect(function() if not S.ragdollCountdownEnabled then F.stopRagdollCountdown(); return end local lbl = S._ragdollCdLabel if not lbl or not lbl.Parent then F.ensureRagdollCdLabel(LP.Character); lbl = S._ragdollCdLabel if not lbl then return end showCd(false) end if isRag() and S._ragdollCdEnd <= tick() then beginCountdown() end local left = math.max(0, S._ragdollCdEnd - tick()) if left > 0 then showCd(true); lbl.Text = string.format("%.1fs", left) if left <= 0.8 then lbl.TextColor3 = Color3.fromRGB(255, 255, 255) elseif left <= 1.5 then
lbl.TextColor3 = Color3.fromRGB(210, 210, 215) else lbl.TextColor3 = Color3.fromRGB(180, 180, 185) end else showCd(false) end end) showCd(false) end function F.setRagdollCountdown(on) S.ragdollCountdownEnabled = on and true or false if S.ragdollCountdownEnabled then F.hookRagdollCountdown(LP.Character) else F.stopRagdollCountdown() end end if not _G.__VersincRagdollCdChar then _G.__VersincRagdollCdChar = true LP.CharacterAdded:Connect(function(char) if S.ragdollCountdownEnabled then task.wait(0.3); F.hookRagdollCountdown(char) end end) end
_G.VersincMobileButtonRefs = _G.VersincMobileButtonRefs or {}; _G.VersincMobileButtonPositions = _G.VersincMobileButtonPositions or {} function F.saveMobileButtonPositions() _G.VersincMobileButtonPositions = _G.VersincMobileButtonPositions or {} for k, entry in pairs(_G.VersincMobileButtonRefs or {}) do local h = entry and entry.holder if h and h.Parent then local p = h.Position _G.VersincMobileButtonPositions[k] = { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset, } end end pcall(function() if F.saveConfig then F.saveConfig(true) end end) end
function F.applyMobileBtnVis() S.mobileBtnHidden = S.mobileBtnHidden or {} for k, entry in pairs(_G.VersincMobileButtonRefs or {}) do local h = entry and entry.holder if h then pcall(function() h.Visible = not (S.mobileBtnHidden[k] == true) end) end end end function F.applyMobileButtonsHidden() local function setEn(g) if g then g.Enabled = not (S.hideMobileButtons == true) end end pcall(function() if gethui then setEn(gethui():FindFirstChild("VersincMobileButtons")) end end) pcall(function() setEn(game:GetService("CoreGui"):FindFirstChild("VersincMobileButtons")) end) local pg = LP:FindFirstChild("PlayerGui") if pg then setEn(pg:FindFirstChild("VersincMobileButtons")) end end function F.applyMobileButtonSize() S.mobileButtonScale = math.clamp(tonumber(S.mobileButtonScale) or 0.80, 0.30, 1.35) for _, entry in pairs(_G.VersincMobileButtonRefs) do
local holder = entry and entry.holder if holder then local sc = holder:FindFirstChild("MobileButtonScale") or Instance.new("UIScale"); sc.Name = "MobileButtonScale"; sc.Scale = S.mobileButtonScale; sc.Parent = holder end end end function F.resetMobileButtons() S.mobileButtonScale = 0.80; S.hideMobileButtons = false; _G.VersincMobileButtonPositions = {}; F.buildMobileButtons(); F.applyMobileButtonSize(); F.applyMobileButtonsHidden(); F.applyMobileBtnVis() pcall(function() if F.saveConfig then F.saveConfig() end end) end function F.buildMobileButtons() if _G.__VersincBuildingMobile then return end
_G.__VersincBuildingMobile = true if type(_G.__VersincMobileInputConns) == "table" then for _, c in ipairs(_G.__VersincMobileInputConns) do pcall(function() c:Disconnect() end) end end _G.__VersincMobileInputConns = {}; local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 8) if not pg then _G.__VersincBuildingMobile = false; return end pcall(function() local function wipe(parent) if not parent then return end for _, ch in ipairs(parent:GetChildren()) do if ch.Name == "VersincMobileButtons" then pcall(function() ch:Destroy() end) end end end wipe(pg)
pcall(function() wipe(game:GetService("CoreGui")) end) pcall(function() if type(gethui) == "function" then wipe(gethui()) end end) end) _G.VersincMobileButtonRefs = {} _G.VersincMobileButtonPositions = _G.VersincMobileButtonPositions or {}; local isMobile = false pcall(function() if UIS.TouchEnabled then isMobile = true end end) local cam = workspace.CurrentCamera local vp = cam and cam.ViewportSize or Vector2.new(1280, 720) if vp.X < 900 or vp.Y < 600 then isMobile = true end pcall(function() if UIS.MouseEnabled and UIS.KeyboardEnabled and not UIS.TouchEnabled then isMobile = false end end)
S._isMobileLayout = isMobile local mobileGui = Instance.new("ScreenGui"); mobileGui.Name = "VersincMobileButtons"; mobileGui.ResetOnSpawn = false; mobileGui.IgnoreGuiInset = true; mobileGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; mobileGui.DisplayOrder = 9999; mobileGui.Enabled = true; local parented = false pcall(function() if gethui then mobileGui.Parent = gethui(); parented = mobileGui.Parent ~= nil end end) if not parented then pcall(function() mobileGui.Parent = game:GetService("CoreGui"); parented = mobileGui.Parent ~= nil end) end if not parented then mobileGui.Parent = pg end
if S.hideMobileButtons ~= true then mobileGui.Enabled = true else mobileGui.Enabled = false end local mobileButtons = _G.VersincMobileButtonRefs local function udimFromSaved(key, default) local store = _G.VersincMobileButtonPositions or {}; local s = store[key] if type(s) ~= "table" then return default end local xs = tonumber(s.xs); local ys = tonumber(s.ys) if xs == nil or ys == nil then return default end local xo = tonumber(s.xo) or 0; local yo = tonumber(s.yo) or 0 return UDim2.new(xs, xo, ys, yo) end local function savePos(key, holder) if not holder then return end
local p = holder.Position; _G.VersincMobileButtonPositions = _G.VersincMobileButtonPositions or {} _G.VersincMobileButtonPositions[key] = { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset, } for k, entry in pairs(_G.VersincMobileButtonRefs or {}) do local h = entry and entry.holder if h and h.Parent then local hp = h.Position _G.VersincMobileButtonPositions[k] = { xs = hp.X.Scale, xo = hp.X.Offset, ys = hp.Y.Scale, yo = hp.Y.Offset, } end end end local function persistMobilePositions() pcall(function() if F.saveConfig then F.saveConfig(true) end end) end
local function getTheme() return S.themeColor or Color3.fromRGB(245, 245, 247) end local FP_INACTIVE_BG   = Color3.fromRGB(0, 0, 0); local FP_INACTIVE_TEXT = Color3.fromRGB(255, 255, 255); local FP_STROKE        = Color3.fromRGB(255, 255, 255); local FP_ACTIVE_BG     = Color3.fromRGB(255, 255, 255); local FP_ACTIVE_TEXT   = Color3.fromRGB(0, 0, 0) local function setActive(btn, state) if not btn or not btn.Parent then return end state = state == true; local visual = state and "on" or "off"
btn:SetAttribute("VisualState", visual); local lbl = btn:FindFirstChild("MBLabel"); local st = btn:FindFirstChildOfClass("UIStroke"); local dot = btn:FindFirstChild("MBStatusDot"); local crown = btn:FindFirstChild("MBCrown"); local theme = getTheme()
if state then
btn.BackgroundColor3 = Color3.fromRGB(245, 245, 248); btn.BackgroundTransparency = 0.28; btn.TextColor3 = Color3.fromRGB(255, 255, 255) local _bgi = btn:FindFirstChild("MBBg") if _bgi then _bgi.ImageTransparency = 0.75 end
if lbl then lbl.TextColor3 = Color3.fromRGB(255, 255, 255) end
if dot then dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255); dot.BackgroundTransparency = 0 end
if crown then crown.Visible = true end
if st then st.Color = Color3.fromRGB(255, 255, 255); st.Transparency = 0.12 end
else
btn.BackgroundColor3 = Color3.fromRGB(34, 34, 38); btn.BackgroundTransparency = 0.16; btn.TextColor3 = Color3.fromRGB(245, 245, 248) local _bgi = btn:FindFirstChild("MBBg") if _bgi then _bgi.ImageTransparency = 0.35 end
if lbl then lbl.TextColor3 = Color3.fromRGB(245, 245, 248) end
if dot then dot.BackgroundColor3 = Color3.fromRGB(145, 145, 150); dot.BackgroundTransparency = 0.05 end
if crown then crown.Visible = false end
if st then st.Color = Color3.fromRGB(175, 175, 182); st.Transparency = 0.48 end
end end _G._VersincApplyMobileTheme = function(col) S.themeColor = col for _, entry in pairs(mobileButtons) do local btn = entry and entry.btn if btn and btn.Parent then local st = btn:GetAttribute("VisualState"); btn:SetAttribute("VisualState", nil); setActive(btn, st == "on") end end end local function refreshAllMobileStates() for key, entry in pairs(mobileButtons) do local btn = entry and entry.btn if btn then local keep = false if key == "autoLeft" then keep = S.autoLeftEnabled == true
elseif key == "autoRight" then keep = S.autoRightEnabled == true elseif key == "autoBat" then keep = aimbotEnabled == true or (F.isAimbotV2On and F.isAimbotV2On() == true) == true elseif key == "batV2" then keep = F.isAimbotBatV2On and F.isAimbotBatV2On() == true elseif key == "carry" then keep = S.speedMode == true and not S.laggerToggled elseif key == "lagger" then keep = S.laggerToggled == true and S.laggerPhase == 1 elseif key == "laggerCarry" then keep = S.laggerToggled == true and S.laggerPhase == 2 elseif key == "instaReset" then keep = false end setActive(btn, keep) end end end
_G._VersincRefreshMobileButtons = refreshAllMobileStates; _G._VersincRefreshMobileStates = refreshAllMobileStates local function pulse(btn) if not btn then return end btn:SetAttribute("Pressed", true); setActive(btn, true) task.delay(0.15, function() if btn and btn.Parent then btn:SetAttribute("Pressed", false); refreshAllMobileStates() end end) end local btnW, btnH = 60, 60 local function makeButton(key, label, pos, onPress)
local holder = Instance.new("Frame"); holder.Name = "MBH_" .. key; holder.Size = UDim2.new(0, btnW, 0, btnH); holder.Position = udimFromSaved(key, pos); holder.BackgroundTransparency = 1; holder.ZIndex = 1000; holder.Active = true; holder.Parent = mobileGui; local btn = Instance.new("TextButton"); btn.Name = "MB_" .. key; btn.Size = UDim2.new(1, 0, 1, 0); btn.BackgroundColor3 = FP_INACTIVE_BG; btn.BackgroundTransparency = 0; btn.BorderSizePixel = 0; btn.Text = ""; btn.TextColor3 = FP_INACTIVE_TEXT; btn.Font = Enum.Font.GothamBold; btn.TextSize = 10; btn.TextWrapped = true; btn.AutoButtonColor = false; btn.ZIndex = 1002; btn.Active = true; btn.Selectable = true; btn:SetAttribute("ThemeMobile", true); btn.Parent = holder; Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12); local stroke = Instance.new("UIStroke", btn); stroke.Color = Color3.fromRGB(175, 175, 182); stroke.Thickness = 1.2; stroke.Transparency = 0.48 pcall(function() if _G.__BHubBg then local bgi = Instance.new("ImageLabel"); bgi.Name = "MBBg"; bgi.BackgroundTransparency = 1; bgi.BorderSizePixel = 0; bgi.Size = UDim2.new(1, 0, 1, 0); bgi.ScaleType = Enum.ScaleType.Crop; bgi.ImageTransparency = 0.35; bgi.ZIndex = 1002; bgi.Parent = btn; Instance.new("UICorner", bgi).CornerRadius = UDim.new(0, 12); _G.__BHubBg.register(bgi) end end)
local dot = Instance.new("Frame"); dot.Name = "MBStatusDot"; dot.Size = UDim2.new(0, 8, 0, 8); dot.AnchorPoint = Vector2.new(1, 0); dot.Position = UDim2.new(1, -7, 0, 7); dot.BackgroundColor3 = Color3.fromRGB(145, 145, 150); dot.BackgroundTransparency = 0.05; dot.BorderSizePixel = 0; dot.ZIndex = 1005; dot.Parent = btn; Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
local crown = Instance.new("TextLabel"); crown.Name = "MBCrown"; crown.Size = UDim2.new(0, 18, 0, 16); crown.Position = UDim2.new(0, 5, 0, 3); crown.BackgroundTransparency = 1; crown.Text = "👑"; crown.TextSize = 12; crown.Font = Enum.Font.GothamBold; crown.Visible = false; crown.ZIndex = 1006; crown.Parent = btn
local blabel = Instance.new("TextLabel", btn); blabel.Name = "MBLabel"; blabel.Size = UDim2.new(1, -6, 1, -8); blabel.Position = UDim2.new(0, 3, 0, 4); blabel.BackgroundTransparency = 1; blabel.Text = TT(label); blabel.TextColor3 = Color3.fromRGB(245, 245, 248); blabel.Font = Enum.Font.GothamBold; blabel.TextSize = 10; blabel.TextWrapped = true; blabel.ZIndex = 1003; local pressing, dragging = false, false; local pressPos, holderStart = nil, nil; local fired = false
local function fireAction() if fired then return end fired = true pcall(function() if onPress then onPress(btn) end end) task.defer(refreshAllMobileStates) task.delay(0.25, function() fired = false end) end local function beginPress(input) pressing = true; dragging = false; fired = false; pressPos = input.Position; holderStart = holder.Position; btn:SetAttribute("Pressed", true) end local function endPress() if not pressing then return end if pressing and not dragging then fireAction() end if dragging then savePos(key, holder); persistMobilePositions() end
pressing = false; dragging = false; btn:SetAttribute("Pressed", false); task.delay(0.05, refreshAllMobileStates) end btn.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then beginPress(input) end end) local function track(conn) if conn then _G.__VersincMobileInputConns = _G.__VersincMobileInputConns or {}; table.insert(_G.__VersincMobileInputConns, conn) end return conn end track(UIS.InputEnded:Connect(function(input) if not pressing then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then endPress() end end)) local groupStart = nil track(UIS.InputChanged:Connect(function(input) if not pressing then groupStart = nil; return end if S.allLockButtons == true or S.moveButtons ~= true then dragging = false; return end if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end if not pressPos then return end local delta = input.Position - pressPos; local thresh = isMobile and 18 or 8
if not dragging and (math.abs(delta.X) > thresh or math.abs(delta.Y) > thresh) then dragging = true if S.allLockButtons == true then groupStart = {} for k, entry in pairs(_G.VersincMobileButtonRefs or {}) do local h = entry and entry.holder if h and h.Parent then groupStart[k] = h.Position end end end end if dragging then if S.allLockButtons == true and groupStart then for k, startPos in pairs(groupStart) do local entry = (_G.VersincMobileButtonRefs or {})[k] local h = entry and entry.holder if h and h.Parent then h.Position = UDim2.new( startPos.X.Scale, startPos.X.Offset + delta.X,
startPos.Y.Scale, startPos.Y.Offset + delta.Y ) end end elseif holderStart then holder.Position = UDim2.new( holderStart.X.Scale, holderStart.X.Offset + delta.X, holderStart.Y.Scale, holderStart.Y.Offset + delta.Y ) end end end)) btn.Activated:Connect(function() if dragging then return end if pressing then endPress() else fireAction() end end) mobileButtons[key] = {holder = holder, btn = btn, setActive = function(state) setActive(btn, state) end} setActive(btn, false) return btn end local defaults do
local GAP_X, GAP_Y = 8, 14; local MARGIN_R = isMobile and 12 or 18; local totalW = btnW * 3 + GAP_X * 2 local col = { -(totalW + MARGIN_R), -(totalW + MARGIN_R) + (btnW + GAP_X), -(totalW + MARGIN_R) + 2 * (btnW + GAP_X), } local ROWS = 4 local function slot(c, r) return UDim2.new(1, col[c], 0.5, -((ROWS * (btnH + GAP_Y)) / 2) + (r - 1) * (btnH + GAP_Y)) end defaults = { antitp      = slot(1, 1), drop        = slot(2, 1), autoLeft    = slot(3, 1), aimMain = slot(1, 4), autoBat     = slot(2, 2), autoRight   = slot(3, 2), batV2       = slot(1, 2), tp          = slot(2, 3), carry       = slot(3, 3),
laggerCarry = slot(2, 4), lagger      = slot(3, 4), } end makeButton("instaReset", "INSTA\nRESET", defaults.antitp, function(btn) if _G.InstaReset and _G.InstaReset.Trigger then _G.InstaReset.Trigger() elseif F.doInstaReset then F.doInstaReset() end pulse(btn) end) makeButton("drop", "DROP\nBR", defaults.drop, function(btn) if F.runDrop then F.runDrop() end pulse(btn) end) makeButton("autoLeft", "AUTO\nLEFT", defaults.autoLeft, function() if S.autoLeftEnabled then S.autoLeftEnabled = false if F.stopAutoLeft then F.stopAutoLeft() end if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end else if F.queueAutoLeftStart then F.queueAutoLeftStart() end
if S.autoLeftSetVisual then S.autoLeftSetVisual(S.autoLeftEnabled) end end end) makeButton("autoBat", "BAT\nAIMBOT", defaults.autoBat, function() if F.safeModeTryStart and not F.safeModeTryStart() then return end if setAimbotState then setAimbotState(not (aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true))) end if F.saveConfig then F.saveConfig() end end) makeButton("batV2", "BAT\nV2", defaults.batV2, function() if F.safeModeTryStart and not F.safeModeTryStart() then return end if F.toggleAimbotBatV2 then F.toggleAimbotBatV2() end end) makeButton("autoRight", "AUTO\nRIGHT", defaults.autoRight, function() if S.autoRightEnabled then S.autoRightEnabled = false if F.stopAutoRight then F.stopAutoRight() end if S.autoRightSetVisual then S.autoRightSetVisual(false) end else if F.queueAutoRightStart then F.queueAutoRightStart() end if S.autoRightSetVisual then S.autoRightSetVisual(S.autoRightEnabled) end end end) makeButton("tp", "TP\nDOWN", defaults.tp, function(btn) if F.runTPFloor then F.runTPFloor() end
pulse(btn) end) makeButton("carry", "CARRY\nSPD", defaults.carry, function() if F.toggleCarryMode then F.toggleCarryMode() end if F.refreshSpeedModeLabel then F.refreshSpeedModeLabel() end end) makeButton("lagger", "LAGGER\nMODE", defaults.lagger, function() if S.laggerToggled and S.laggerPhase == 1 then S.laggerToggled = false; S.laggerPhase = 0 else S.speedMode = false; S.laggerToggled = true; S.laggerPhase = 1 end if F.refreshSpeedModeLabel then F.refreshSpeedModeLabel() end end) makeButton("laggerCarry", "LAGGER\nCARRY", defaults.laggerCarry, function()
if S.laggerToggled and S.laggerPhase == 2 then S.laggerToggled = false; S.laggerPhase = 0 else S.speedMode = false; S.laggerToggled = true; S.laggerPhase = 2 end if F.refreshSpeedModeLabel then F.refreshSpeedModeLabel() end end) if isMobile and (not S.mobileButtonScale or S.mobileButtonScale == 0.80) then S.mobileButtonScale = 1.05 end F.applyMobileButtonSize(); F.applyMobileButtonsHidden() task.defer(function() refreshAllMobileStates() if S.themeColor and _G._VersincApplyMobileTheme then pcall(function() _G._VersincApplyMobileTheme(S.themeColor) end) end end)
-- [FIX] Sync visual state dos botoes (Auto Left / Auto Right e afins) quando a funcao para sozinha
local function _fpStateSig() return tostring(S.autoLeftEnabled == true) .. tostring(S.autoRightEnabled == true) .. tostring(S.autoBatEnabled == true) .. tostring(tpBatEnabled == true) .. tostring(F.isAimbotBatV2On and F.isAimbotBatV2On() == true) .. tostring(_G.__AntiTPBatEnabled == true) .. tostring(S.speedMode == true) .. tostring(S.laggerToggled == true) .. tostring(S.laggerPhase) end
if _G.__VersincVisualSyncLoop then _G.__VersincVisualSyncLoop = false end
_G.__VersincVisualSyncLoop = true
_G.__VersincRefreshMobileStates = refreshAllMobileStates
task.spawn(function()
  local last = nil
  while _G.__VersincVisualSyncLoop do
    local ok, sig = pcall(_fpStateSig)
    if ok and sig ~= last then
      last = sig
      pcall(refreshAllMobileStates)
      pcall(function()
        if S.autoLeftSetVisual then S.autoLeftSetVisual(S.autoLeftEnabled == true) end
        if S.autoRightSetVisual then S.autoRightSetVisual(S.autoRightEnabled == true) end
        if S.autoBatSetVisual then S.autoBatSetVisual(S.autoBatEnabled == true) end
      end)
    end
    task.wait(0.1)
  end
end)
_G.__VersincBuildingMobile = false end
-- ===== BHUB DUELS ADDONS: Ant Crasher / No Intro =====
S.tronTrailEnabled = S.tronTrailEnabled == true
S.noIntroEnabled = S.noIntroEnabled == true

do
    local function themeCol() return S.themeColor or Color3.fromRGB(245, 245, 247) end
    local function darken(c, f) f = f or 0.22 return Color3.new(c.R * f, c.G * f, c.B * f) end
    local function lighten(c, f) f = f or 0.35 return Color3.new(c.R + (1 - c.R) * f, c.G + (1 - c.G) * f, c.B + (1 - c.B) * f) end

    -- ============ ANT CRASHER ============
    local AC = { on = false, conns = {}, destroyed = {}, killed = 0, charConn = nil }
    local AC_PATTERNS = {
        "websocket", "ws_", "_ws", "wss", "socket",
        "zl", "ace", "realtime", "bridge",
        "gateway", "tunnel", "relay", "handshake",
        "protocol", "wschannel", "socketio", "socket_io",
    }

    local function acMatch(name)
        local l = string.lower(tostring(name))
        for _, p in ipairs(AC_PATTERNS) do
            if string.find(l, p, 1, true) then return true end
        end
        return false
    end

    local function acKill(obj)
        if AC.destroyed[obj] then return end
        AC.destroyed[obj] = true
        AC.killed = AC.killed + 1
        pcall(function() obj:Destroy() end)
        if UI and UI.antCrasherLbl then
            pcall(function() UI.antCrasherLbl.Text = "Blocked: " .. tostring(AC.killed) end)
        end
    end

    local function acIsRemote(obj)
        return obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction")
            or obj:IsA("BindableEvent") or obj:IsA("BindableFunction")
    end

    local function acScan(root)
        if not root then return end
        for _, obj in ipairs(root:GetDescendants()) do
            if acIsRemote(obj) and acMatch(obj.Name) then acKill(obj) end
        end
    end

    local function acWatch(root)
        if not root then return end
        local c = root.DescendantAdded:Connect(function(obj)
            if not AC.on then return end
            if acIsRemote(obj) and acMatch(obj.Name) then
                task.defer(function() acKill(obj) end)
            end
        end)
        table.insert(AC.conns, c)
    end

    local function acTag()
        local char = LP.Character
        local head = char and char:FindFirstChild("Head")
        if not head then return end
        if head:FindFirstChild("BHubProtectTag") then return end
        local bb = Instance.new("BillboardGui")
        bb.Name = "BHubProtectTag"
        bb.Size = UDim2.new(0, 230, 0, 46)
        bb.StudsOffset = Vector3.new(0, 3.5, 0)
        bb.AlwaysOnTop = true
        bb.ResetOnSpawn = false
        bb.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        bb.Parent = head
        local lbl = Instance.new("TextLabel", bb)
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "bhub duels · protected"
        lbl.TextColor3 = themeCol()
        lbl.Font = Enum.Font.GothamBlack
        lbl.TextScaled = true
        lbl.TextStrokeTransparency = 0.3
        lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        task.spawn(function()
            while bb.Parent and AC.on do
                pcall(function() lbl.TextColor3 = themeCol() end)
                task.wait(0.1)
            end
            if bb and bb.Parent and not AC.on then pcall(function() bb:Destroy() end) end
        end)
    end

    local function acRemoveTag()
        pcall(function()
            local char = LP.Character
            local head = char and char:FindFirstChild("Head")
            local t = head and head:FindFirstChild("BHubProtectTag")
            if t then t:Destroy() end
        end)
    end

    function F.startPrimeAntCrasher()
        if AC.on then return end
        AC.on = true
        S.primeAntCrasherEnabled = true
        pcall(function() acScan(game:GetService("ReplicatedStorage")) end)
        pcall(function() acScan(game:GetService("ReplicatedFirst")) end)
        pcall(function() acScan(workspace) end)
        pcall(function() acWatch(game:GetService("ReplicatedStorage")) end)
        pcall(function() acWatch(game:GetService("ReplicatedFirst")) end)
        pcall(function() acWatch(workspace) end)
        acTag()
        if not AC.charConn then
            AC.charConn = LP.CharacterAdded:Connect(function()
                task.wait(0.5)
                if AC.on then acTag() end
            end)
        end
        if UI and UI.antCrasherLbl then
            pcall(function()
                UI.antCrasherLbl.Text = "Active · blocked: " .. tostring(AC.killed)
            end)
        end
    end

    function F.stopPrimeAntCrasher()
        AC.on = false
        S.primeAntCrasherEnabled = false
        for _, c in ipairs(AC.conns) do pcall(function() c:Disconnect() end) end
        AC.conns = {}
        acRemoveTag()
        if UI and UI.antCrasherLbl then
            pcall(function() UI.antCrasherLbl.Text = "Inactive" end)
        end
    end

    function F.setPrimeAntCrasher(on)
        if on then F.startPrimeAntCrasher() else F.stopPrimeAntCrasher() end
    end
end

-- ===== TRON TRAIL (from Bless) =====
do
    local trail = {objects = {}, trails = {}, moving = false}
    local heartbeat
    local function accentCol() return S.themeColor or Color3.fromRGB(85, 255, 255) end
    local function clearTrail()
        trail.root, trail.humanoid, trail.position, trail.color = nil, nil, nil, nil
        trail.moving = false
        for _, object in ipairs(trail.objects) do pcall(function() object:Destroy() end) end
        trail.objects, trail.trails = {}, {}
    end
    local function buildTrail(root, humanoid)
        clearTrail()
        trail.root, trail.humanoid, trail.position = root, humanoid, root.Position
        for _, object in ipairs(root:GetChildren()) do
            if object:GetAttribute("BHubTronEffect") == true then object:Destroy() end
        end
        local layers = {
            {name = "Aurora", top = 0.90, bottom = -1.10, alpha = 0.68, lifetime = 0.50},
            {name = "Blade", top = 0.12, bottom = -0.12, alpha = 0.05, lifetime = 0.44},
            {name = "Edge", top = 0.045, bottom = -0.045, alpha = 0, lifetime = 0.36},
        }
        for index, layer in ipairs(layers) do
            local attachments = {}
            for i, height in ipairs({layer.top, layer.bottom}) do
                local attachment = Instance.new("Attachment")
                attachment.Name = "BHubTron" .. layer.name .. i
                attachment.Position = Vector3.new(0, height, root.Size.Z * 0.5 + 0.35)
                attachment:SetAttribute("BHubTronEffect", true)
                attachment.Parent = root
                attachments[i] = attachment
                trail.objects[#trail.objects + 1] = attachment
            end
            local object = Instance.new("Trail")
            trail.objects[#trail.objects + 1] = object
            object.Name = "BHubTron" .. layer.name
            object:SetAttribute("BHubTronEffect", true)
            object.Attachment0, object.Attachment1 = attachments[1], attachments[2]
            object.Enabled = false
            object.FaceCamera = true
            object.Lifetime = layer.lifetime
            object.MinLength = 0.03
            object.MaxLength = 28
            object.LightEmission = 1
            object.LightInfluence = 0
            object.WidthScale = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.35, 0.9),
                NumberSequenceKeypoint.new(0.80, 0.32),
                NumberSequenceKeypoint.new(1, 0),
            })
            object.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, layer.alpha),
                NumberSequenceKeypoint.new(0.45, math.min(0.95, layer.alpha + 0.13)),
                NumberSequenceKeypoint.new(0.8, 0.83),
                NumberSequenceKeypoint.new(1, 1),
            })
            object.Parent = root
            trail.trails[index] = object
        end
    end
    local function refreshTrailColor()
        local accent = accentCol()
        if accent == trail.color then return end
        trail.color = accent
        for index, object in ipairs(trail.trails) do
            local light = accent:Lerp(Color3.new(1, 1, 1), index == 3 and 0.68 or 0.24)
            object.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, light),
                ColorSequenceKeypoint.new(0.28, accent),
                ColorSequenceKeypoint.new(1, accent:Lerp(Color3.new(0, 0, 0), 0.22)),
            })
        end
    end
    local function stepTrail(dt)
        if not S.tronTrailEnabled then return end
        local character = LP.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid or humanoid.Health <= 0 then
            if trail.root then clearTrail() end
            return
        end
        if trail.root ~= root or not trail.trails[1] or not trail.trails[1].Parent then
            buildTrail(root, humanoid)
        end
        refreshTrailColor()
        local position = root.Position
        local delta = position - (trail.position or position)
        trail.position = position
        local distance = Vector3.new(delta.X, 0, delta.Z).Magnitude
        local teleported = dt <= 0 or dt > 0.25 or delta.Magnitude > math.max(24, dt * 600)
        local moving = not teleported and distance / math.max(dt, 0.001) > 2.5 and not humanoid.Sit
        if teleported then
            for _, object in ipairs(trail.trails) do object:Clear() end
        end
        if trail.moving ~= moving then
            trail.moving = moving
            for _, object in ipairs(trail.trails) do
                if moving then object:Clear() end
                object.Enabled = moving
            end
        end
    end
    function F.setTronTrail(on, shouldSave)
        S.tronTrailEnabled = on == true
        if S.tronTrailEnabled then
            if not heartbeat then heartbeat = RunService.Heartbeat:Connect(stepTrail) end
        else
            if heartbeat then heartbeat:Disconnect(); heartbeat = nil end
            clearTrail()
        end
        if shouldSave ~= false and F.saveConfig then pcall(F.saveConfig) end
    end
    LP.CharacterRemoving:Connect(clearTrail)
end

-- ===== SHINY MODE + BASE X-RAY + BRAINROT X-RAY (from Bless) =====
do
    local LightingService = game:GetService("Lighting")
    local RS_Storage = game:GetService("ReplicatedStorage")
    S.shinyEnabled = S.shinyEnabled == true
    S.baseXRayEnabled = S.baseXRayEnabled == true
    S.brainrotXRayEnabled = S.brainrotXRayEnabled == true

    -- ---------- SHINY MODE ----------
    local shiny = {running = false, originals = setmetatable({}, {__mode = "k"}), connections = {}}
    local shinyEffectNames = {"BHubShinyBloom", "BHubShinySunRays", "BHubShinyColorCorrection"}
    local function shinyDisconnect()
        for _, c in ipairs(shiny.connections) do pcall(function() c:Disconnect() end) end
        shiny.connections = {}
    end
    local function shinePart(object)
        if not (object and object:IsA("BasePart")) then return end
        if shiny.originals[object] == nil then
            shiny.originals[object] = {Material = object.Material, Reflectance = object.Reflectance, CastShadow = object.CastShadow}
        end
        object.Material = Enum.Material.SmoothPlastic
        object.Reflectance = 0.75
        object.CastShadow = false
    end
    local function getEffect(className, name)
        local effect = LightingService:FindFirstChild(name)
        if effect and not effect:IsA(className) then pcall(function() effect:Destroy() end) effect = nil end
        if not effect then
            effect = Instance.new(className)
            effect.Name = name
            effect.Parent = LightingService
        end
        return effect
    end
    local function applyShinyEffects()
        local bloom = getEffect("BloomEffect", "BHubShinyBloom")
        bloom.Intensity = 1.6 bloom.Size = 52 bloom.Threshold = 0.75 bloom.Enabled = true
        local rays = getEffect("SunRaysEffect", "BHubShinySunRays")
        rays.Intensity = 0.55 rays.Spread = 1 rays.Enabled = true
        local cc = getEffect("ColorCorrectionEffect", "BHubShinyColorCorrection")
        cc.Saturation = 0.9 cc.Contrast = 0.22 cc.Brightness = 0.07 cc.Enabled = true
    end
    local function startShiny()
        S.shinyEnabled = true
        if shiny.running then pcall(applyShinyEffects) return end
        shiny.running = true
        for _, object in ipairs(workspace:GetDescendants()) do pcall(shinePart, object) end
        shinyDisconnect()
        shiny.connections[#shiny.connections + 1] = workspace.DescendantAdded:Connect(function(object)
            if S.shinyEnabled == true then pcall(shinePart, object) end
        end)
        pcall(applyShinyEffects)
    end
    local function stopShiny()
        S.shinyEnabled = false
        shiny.running = false
        shinyDisconnect()
        for object, saved in pairs(shiny.originals) do
            pcall(function()
                if object and object.Parent then
                    object.Material = saved.Material
                    object.Reflectance = saved.Reflectance
                    object.CastShadow = saved.CastShadow
                end
            end)
        end
        shiny.originals = setmetatable({}, {__mode = "k"})
        for _, name in ipairs(shinyEffectNames) do
            local effect = LightingService:FindFirstChild(name)
            if effect then pcall(function() effect:Destroy() end) end
        end
    end
    function F.setShinyMode(on, shouldSave)
        if on then startShiny() else stopShiny() end
        if shouldSave ~= false and F.saveConfig then pcall(F.saveConfig) end
    end

    -- ---------- BASE X-RAY ----------
    local baseTargets = {Base = true, PlotSign = true, FriendPanel = true, Cash = true, Laser = true, Decorations = true, Skin = true, Unlock = true, Purchases = true}
    local baseOriginal = setmetatable({}, {__mode = "k"})
    local baseConn = nil
    local function belongsBase(d)
        local p = d
        while p and p ~= workspace do
            if baseTargets[p.Name] then return true end
            p = p.Parent
        end
        return false
    end
    local function baseApply(d)
        if not (d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture")) or not belongsBase(d) then return end
        if baseOriginal[d] == nil then baseOriginal[d] = d.Transparency end
        pcall(function() d.Transparency = math.max(baseOriginal[d] or 0, 0.5) end)
    end
    function F.setBaseXRay(on, shouldSave)
        S.baseXRayEnabled = on == true
        if baseConn then baseConn:Disconnect() baseConn = nil end
        if S.baseXRayEnabled then
            for _, d in ipairs(workspace:GetDescendants()) do baseApply(d) end
            baseConn = workspace.DescendantAdded:Connect(function(d)
                task.defer(function() if S.baseXRayEnabled then baseApply(d) end end)
            end)
        else
            for d, v in pairs(baseOriginal) do
                if d and d.Parent then pcall(function() d.Transparency = v end) end
            end
            table.clear(baseOriginal)
        end
        if shouldSave ~= false and F.saveConfig then pcall(F.saveConfig) end
    end

    -- ---------- BRAINROT X-RAY ----------
    local animalNames = {}
    local animalOriginal = setmetatable({}, {__mode = "k"})
    local animalConn = nil
    local function loadAnimalNames()
        table.clear(animalNames)
        pcall(function()
            local datas = RS_Storage:FindFirstChild("Datas")
            local mod = datas and datas:FindFirstChild("Animals")
            local t = mod and require(mod)
            if type(t) == "table" then
                for name in pairs(t) do animalNames[tostring(name)] = true end
            end
        end)
    end
    local function isAnimalVisual(d)
        local p = d
        while p and p ~= workspace do
            if animalNames[p.Name] then return true end
            p = p.Parent
        end
        return false
    end
    local function animalApply(d)
        if not (d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture")) or not isAnimalVisual(d) then return end
        if animalOriginal[d] == nil then animalOriginal[d] = d.Transparency end
        pcall(function() d.Transparency = math.max(animalOriginal[d] or 0, 0.5) end)
    end
    function F.setBrainrotXRay(on, shouldSave)
        S.brainrotXRayEnabled = on == true
        if animalConn then animalConn:Disconnect() animalConn = nil end
        if S.brainrotXRayEnabled then
            loadAnimalNames()
            for _, d in ipairs(workspace:GetDescendants()) do animalApply(d) end
            animalConn = workspace.DescendantAdded:Connect(function(d)
                task.defer(function() if S.brainrotXRayEnabled then animalApply(d) end end)
            end)
        else
            for d, v in pairs(animalOriginal) do
                if d and d.Parent then pcall(function() d.Transparency = v end) end
            end
            table.clear(animalOriginal)
        end
        if shouldSave ~= false and F.saveConfig then pcall(F.saveConfig) end
    end
end

function F.saveConfig(force) if not S._cfgReady then return false end if not _writefile then S._lastSaveOk = false if UI and UI.saveStatusLbl then UI.saveStatusLbl.Text = "Save: no writefile"; UI.saveStatusLbl.TextColor3 = Color3.fromRGB(255, 120, 120) end return false end local ok, err = pcall(function() local function ks(e) if type(e) ~= "table" then return {kb=nil,gp=nil} end return {kb = e.kb and e.kb.Name or nil, gp = e.gp and e.gp.Name or nil} end local function numFromBox(box, fallback) if box and box.Text then local n = tonumber(box.Text) if n then return n end end return fallback end
if UI then local v v = numFromBox(UI.radInput, nil) if v and v > 0 then autoStealRadius = v; Steal.StealRadius = v end v = numFromBox(UI.stealDurInput, nil) if v and v >= 0.1 then Steal.StealDuration = v end v = numFromBox(UI.stopTimeInput, nil) if v and v > 0 then autoGrabStopTime = v; Steal.AutoGrabStopTime = v end v = numFromBox(UI.delayRadInput, nil) if v and v > 0 then autoGrabDelayRadius = v; Steal.AutoGrabDelayRadius = v end v = numFromBox(UI.normalBox, nil) if v and v > 0 then NS = v end v = numFromBox(UI.carryBox, nil) if v and v > 0 then CS = v end v = numFromBox(UI.laggerBox, nil)
if v and v > 0 then S.LAGGER_SPEED = v end v = numFromBox(UI.laggerCarryBox, nil) if v and v > 0 then S.LAGGER_CARRY_SPEED = v end v = numFromBox(UI.autoTPHeightBox, nil) if v then S.autoTPHeight = v end end
local stealRad = tonumber(autoStealRadius) or (Steal and Steal.StealRadius) or 20; local stealDur = (Steal and tonumber(Steal.StealDuration)) or 1.3; local stopT = tonumber(autoGrabStopTime) or (Steal and tonumber(Steal.AutoGrabStopTime)) or 1.00; local delayR = tonumber(autoGrabDelayRadius) or (Steal and tonumber(Steal.AutoGrabDelayRadius)) or 8; autoGrabStopTime = stopT; autoGrabDelayRadius = delayR if Steal then
Steal.StealRadius = stealRad; Steal.StealDuration = stealDur; Steal.AutoGrabStopTime = stopT; Steal.AutoGrabDelayRadius = delayR; Steal.AutoGrabStopEnabled = autoGrabStopEnabled == true end local cfg = { normalSpeed = NS, carrySpeed = CS, dropBrainrotKey = ks(KB.DropBrainrot), autoLeftKey = ks(KB.AutoLeft), autoRightKey = ks(KB.AutoRight), autoBatKey = ks(KB.AutoBat), tpBatKey = ks(KB.TPBat), batV2Key = ks(KB.BatV2), aimbotV2Key = ks(KB.AimbotV2), laggerToggleKey = ks(KB.LaggerToggle), tpFloorKey = ks(KB.TPFloor), instaResetKey = ks(KB.InstaReset), guiHideKey = ks(KB.GuiHide), speedToggleKey = ks(KB.SpeedToggle),
grabRadius = stealRad, stealDuration = stealDur, selectedStealMode = selectedStealMode, youtAntiBat = (YoutIsAntiBatOn and YoutIsAntiBatOn()) or false, youtOutfitIndex = (YoutGetOutfitIndex and YoutGetOutfitIndex()) or 1, aceStealRadii = AceStealRadii and { Normal = AceStealRadii.Normal, Semi = AceStealRadii.Semi } or nil, autoGrabStopEnabled = autoGrabStopEnabled == true, autoGrabStopTime = stopT, autoGrabDelayRadius = delayR, antiRagdollMode = S.antiRagdollMode or 1, aimbotMode = S.aimbotMode or 1, antiRagdoll = S.antiRagdollEnabled, antiDieEnabled = S.antiDieEnabled, antiFlingShieldEnabled = S.antiFlingShieldEnabled, removeAccessories = S.removeAccessoriesEnabled, autoStealEnabled = autoStealEnabled,
medusaCounter = S.medusaCounterEnabled, medusaReset = S.medusaResetEnabled, batCounter = S.batCounterEnabled, infJump = infJumpEnabled, aimbot = aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true), aimbotV1 = aimbotEnabled == true, aimbotV2 = (F.isAimbotV2On and F.isAimbotV2On() == true) or false, batV2 = (F.isAimbotBatV2On and F.isAimbotBatV2On()) or false, tpBat = tpBatEnabled, antiBatBypass = S.antiBatBypassEnabled == true or antiBatBypassLockEnabled == true, aimbotSpeed = AIMBOT_SPEED or 63, autoLeft = S.autoLeftEnabled == true, autoRight = S.autoRightEnabled == true, tpBatMode = tpBatMode, tpBatLegacyKey = (TP_BAT_KEY and TP_BAT_KEY.Name) or "V", carryMode = S.speedMode, laggerMode = S.laggerToggled, laggerCarryMode = S.laggerPhase == 2, autoCarrySpeedEnabled = S.autoCarrySpeedEnabled,
noPlayerCollisionEnabled = S.noPlayerCollisionEnabled, safeModeEnabled = S.safeModeEnabled, autoResetOnMedEnabled = S.autoResetOnMedEnabled, laggerSpeed = S.LAGGER_SPEED, laggerCarrySpeed = S.LAGGER_CARRY_SPEED, autoBat = S.autoBatEnabled, autoSwing = S.autoSwingEnabled, unwalkEnabled = S.unwalkEnabled, antiLag = S.antiLagEnabled, keyboardOverlay = S.keyboardOverlayEnabled == true, stretchRez = S.stretchRezEnabled, autoTPEnabled = S.autoTPEnabled, autoTPHeight = S.autoTPHeight, skyTheme = K7 and K7.currentSkyTheme or nil, fovEnabled = K7 and K7.fovEnabled or false,
fovValue = (K7 and K7.fovValue) or (_G._VezyFOV) or 70, headless = K7 and K7.headlessEnabled or false, korbloxSide = korbloxSide or (K7 and K7.korbloxSide) or 1, korblox = K7 and K7.korbloxEnabled or false, bodyLock = K7 and K7.bodyLockEnabled or false, bodyLockRadius = K7 and K7.bodyLockRadius or 60, lineESP = K7 and K7.lineESPEnabled or false, speedESP = K7 and K7.speedESPEnabled or false, animPackEnabled = K7 and K7.animPackEnabled or false, animPack = K7 and K7.animPackName or nil, animPackIndex = K7 and K7.animPackIndex or 1,
guiScale = (_G._VersincGetGuiScale and _G._VersincGetGuiScale()) or 1, themeName = S.currentThemeName or currentThemeName or "WHITE", bgId = S.currentBgId or "", bgIntensity = S.bgIntensity or 0.58, autoSaveEnabled = S.autoSaveEnabled, showTracerEnabled = S.showTracerEnabled, ragdollCountdownEnabled = S.ragdollCountdownEnabled, guiLocked = S.guiLocked, hubPos = S.hubPos, miniPos = S.miniPos, hideMobileButtons = S.hideMobileButtons, lockMobileButtons = S.lockMobileButtons == true, allLockButtons = S.allLockButtons == true, moveButtons = S.moveButtons == true,
progressBarScale = S.progressBarScale or 100, stealBarPos = S.stealBarPos, keyboardOverlay = S.keyboardOverlayEnabled == true, mobileButtonScale = S.mobileButtonScale, infJumpMode = S.infJumpMode or "v1", mirrorTPDown = S.mirrorTPDownEnabled == true, mobileButtonPositions = _G.VersincMobileButtonPositions, batSkinId = S.savedBatSkin, medusaSkinId = S.savedMedusaSkin, bleedPack = S.savedBleedPack or "Off", vx7Outfit = S.savedVX7Outfit or 0, rainbowTools = S.rainbowToolsEnabled == true, tronTrail = S.tronTrailEnabled == true, shinyMode = S.shinyEnabled == true, baseXRay = S.baseXRayEnabled == true, brainrotXRay = S.brainrotXRayEnabled == true, noIntro = S.noIntroEnabled == true, lang = S.lang or "ru", mobileBtnHidden = S.mobileBtnHidden or {}, } local encoded = HS:JSONEncode(cfg) _writefile(CONFIG_FILE, encoded) pcall(function() _writefile(CONFIG_FILE_LEGACY, encoded) end) end) S._lastSaveOk = ok and true or false S._lastSaveAt = tick() if UI and UI.saveStatusLbl then if ok then
UI.saveStatusLbl.Text = "Saved OK"; UI.saveStatusLbl.TextColor3 = Color3.fromRGB(100, 220, 160) else UI.saveStatusLbl.Text = "Save failed"; UI.saveStatusLbl.TextColor3 = Color3.fromRGB(255, 120, 120); warn("[BHUB DUELS] F.saveConfig error:", err) end end return ok end task.spawn(function() while true do task.wait(5) if S.autoSaveEnabled ~= false then pcall(function() F.saveConfig(true) end) end end end) local CONFIG_EXPORT_FILE = CONFIG_FOLDER .. "/export.json"
local CONFIG_IMPORT_FILE = CONFIG_FOLDER .. "/import.json"; local _setclipboard = setclipboard or toclipboard or (syn and syn.write_clipboard); local _getclipboard = getclipboard or (syn and syn.read_clipboard) function F.saveMobileButtonsOnly() if not _writefile then return false end local ok = pcall(function() local raw = nil if _isfile(CONFIG_FILE) then pcall(function() raw = _readfile(CONFIG_FILE) end) end local cfg = {} if raw and raw ~= "" then pcall(function() cfg = HS:JSONDecode(raw) or {} end) end if type(cfg) ~= "table" then cfg = {} end
cfg.mobileButtonPositions = _G.VersincMobileButtonPositions or cfg.mobileButtonPositions; cfg.mobileButtonScale = S.mobileButtonScale; cfg.hideMobileButtons = S.hideMobileButtons == true; cfg.lockMobileButtons = S.lockMobileButtons == true; cfg.allLockButtons = S.allLockButtons == true; cfg.moveButtons = S.moveButtons == true; cfg.progressBarScale = S.progressBarScale or 100; _writefile(CONFIG_FILE, HS:JSONEncode(cfg)) end) return ok == true end function F.exportConfig() local okSnap = pcall(function() if F.saveConfig then F.saveConfig(true) end end) local raw = nil
if _isfile(CONFIG_FILE) then pcall(function() raw = _readfile(CONFIG_FILE) end) end if not raw or raw == "" then return false, "no_config" end pcall(function() _writefile(CONFIG_EXPORT_FILE, raw) end) local copied = false if _setclipboard then copied = pcall(_setclipboard, raw) end return true, copied and "copied_and_exported" or "exported_to_file" end function F.importConfig(pastedText) local raw = tostring(pastedText or ""):match("^%s*(.-)%s*$") or "" if raw == "" and _getclipboard then local clipOk, clip = pcall(_getclipboard)
if clipOk and type(clip) == "string" then raw = clip:match("^%s*(.-)%s*$") or "" end end if raw == "" and _isfile(CONFIG_IMPORT_FILE) then pcall(function() raw = tostring(_readfile(CONFIG_IMPORT_FILE) or ""):match("^%s*(.-)%s*$") or "" end) end if raw == "" then return false, "empty" end local valid, decoded = pcall(function() return HS:JSONDecode(raw) end) if not valid or type(decoded) ~= "table" then return false, "invalid_json" end local encodedOk, normalized = pcall(function() return HS:JSONEncode(decoded) end) if not encodedOk then return false, "encode_failed" end
pcall(function() _writefile(CONFIG_FILE, normalized) end) _savedCfg = decoded pcall(function() if F.loadConfigKeys then F.loadConfigKeys() end if F.loadConfigState then F.loadConfigState() end end) return true, "imported" end function F.resetAllConfig() pcall(function() if S.antiRagdollEnabled then S.antiRagdollEnabled=false; F.stopAntiRagdoll() end end) pcall(function() if infJumpEnabled then infJumpEnabled=false; F.stopInfJump() end end) pcall(function() if tpBatEnabled and setTPBatState then setTPBatState(false) end end)
pcall(function() if (aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true)) and setAimbotState then setAimbotState(false) end end) pcall(function() if F.stopAimbotBatV2 then F.stopAimbotBatV2() end end) pcall(function() if S.autoBatEnabled and S.disableAutoBat then S.autoBatEnabled=false; S.disableAutoBat() end end) pcall(function() if S.laggerToggled then S.laggerToggled=false; S.laggerPhase=0 end end) pcall(function() if S.speedMode then S.speedMode=false end end) pcall(function() if S.autoTPEnabled and F.stopAutoTP then F.stopAutoTP() end end) pcall(function() if S.unwalkEnabled and F.stopUnwalk then S.unwalkEnabled=false; F.stopUnwalk() end end)
pcall(function() if S.antiLagEnabled and F.disableAntiLag then F.disableAntiLag() end end) pcall(function() if F.stopKeyboardOverlay then F.stopKeyboardOverlay() end end) pcall(function() if S.stretchRezEnabled and disableStretchRez then disableStretchRez() end end) pcall(function() if S.showTracerEnabled and F.setShowTracer then F.setShowTracer(false) end end) pcall(function() if S.ragdollCountdownEnabled and F.setRagdollCountdown then F.setRagdollCountdown(false) end end) pcall(function() if S.noPlayerCollisionEnabled and F.disableNoPlayerCollision then F.disableNoPlayerCollision() end end)
pcall(function() if autoStealEnabled and stopAutoSteal then stopAutoSteal() end end) pcall(function() if S.batCounterEnabled and S.stopBatCounter then S.batCounterEnabled=false; S.stopBatCounter() end end) pcall(function() if S.medusaCounterEnabled or S.medusaResetEnabled then S.medusaCounterEnabled=false; S.medusaResetEnabled=false end end) pcall(function() if S.autoResetOnMedEnabled and F.setAutoResetOnMed then F.setAutoResetOnMed(false) end end)
NS, CS = 60, 30; S.NS, S.CS = 60, 30; S.LAGGER_SPEED, S.LAGGER_CARRY_SPEED = 15, 24.5; S.autoTPHeight = 20; S.autoCarrySpeedEnabled = false; S.safeModeEnabled = false; S.autoSwingEnabled = true; S.guiLocked = false; S.lockMobileButtons = false; S.moveButtons = false; S.progressBarScale = 100; S.hideMobileButtons = false; S.mobileButtonScale = 0.80; S.autoSaveEnabled = true; S.autoLeftEnabled = false; S.autoRightEnabled = false; S.dropActive = false; S.noPlayerCollisionEnabled = false; S.showTracerEnabled = false; S.ragdollCountdownEnabled = false; S.autoResetOnMedEnabled = false; S.medusaCounterEnabled = false; S.medusaResetEnabled = false; S.batCounterEnabled = false; S.unwalkEnabled = false; S.antiLagEnabled = false; S.stretchRezEnabled = false; S.antiRagdollEnabled = false; S.autoTPEnabled = false; S.autoBatEnabled = false; S.aimbotMode = 1; if S.refreshAimbotMode then S.refreshAimbotMode() end; S.speedMode = false; S.laggerToggled = false; S.laggerPhase = 0; KB.DropBrainrot = {kb=Enum.KeyCode.H, gp=nil}; KB.AutoLeft = {kb=Enum.KeyCode.Z, gp=nil}; KB.AutoRight = {kb=Enum.KeyCode.C, gp=nil}; KB.AutoBat = {kb=Enum.KeyCode.E, gp=nil}; KB.TPBat = {kb=Enum.KeyCode.V, gp=Enum.KeyCode.ButtonY}; KB.TPFloor = {kb=Enum.KeyCode.F, gp=nil}; KB.InstaReset = {kb=Enum.KeyCode.T, gp=nil}; KB.GuiHide = {kb=Enum.KeyCode.LeftControl, gp=nil}; KB.SpeedToggle = {kb=Enum.KeyCode.Q, gp=nil}; KB.LaggerToggle = {kb=Enum.KeyCode.R, gp=nil}; TP_BAT_KEY = Enum.KeyCode.V; TP_BAT_CONTROLLER = Enum.KeyCode.ButtonY; tpBatMode = 1
pcall(function() selectedStealMode = "Normal" AceStealRadii = AceStealRadii or {Normal=55, Semi=20}; AceStealRadii.Normal = 55; AceStealRadii.Semi = 20; autoStealRadius = 55 if Steal then Steal.StealRadius = 55; Steal.StealDuration = 1.3 end autoGrabStopEnabled = false end) pcall(function() if K7 then K7.lineESPEnabled = false; K7.speedESPEnabled = false; K7.fovEnabled = false; K7.bodyLockEnabled = false; K7.bodyLockRadius = 60; K7.headlessEnabled = false; K7.korbloxEnabled = false; K7.animPackEnabled = false if K7.refreshESP then K7.refreshESP() end end end)
_G.VersincMobileButtonPositions = {} pcall(function() if F.resetMobileButtons then F.resetMobileButtons() end end) pcall(function() if F.applyMobileButtonsHidden then F.applyMobileButtonsHidden() end if F.applyMobileBtnVis then F.applyMobileBtnVis() end end) pcall(function() if _G._VersincApplyGuiScale then _G._VersincApplyGuiScale(1) end end) pcall(function() local df = delfile or (syn and syn.delfile) if df then if _isfile(CONFIG_FILE) then df(CONFIG_FILE) end if _isfile(CONFIG_FILE_LEGACY) then df(CONFIG_FILE_LEGACY) end elseif _writefile then _writefile(CONFIG_FILE, "{}"); _writefile(CONFIG_FILE_LEGACY, "{}") end end) _savedCfg = nil
pcall(function() if UI.normalBox then UI.normalBox.Text = "60" end if UI.carryBox then UI.carryBox.Text = "30" end if UI.laggerBox then UI.laggerBox.Text = "15" end if UI.laggerCarryBox then UI.laggerCarryBox.Text = "24.5" end if UI.autoTPHeightBox then UI.autoTPHeightBox.Text = "20" end if UI.radInput then UI.radInput.Text = "55" end if UI.stealModeLbl then UI.stealModeLbl.Text = "Normal" end if UI.mobileSizeLbl then UI.mobileSizeLbl.Text = "0.80" end if F.refreshSpeedModeLabel then F.refreshSpeedModeLabel() end end) local visualOff = {
"setAntiRagVisual","setInfJumpVisual","setTPBatVisual","setAutoTPVisual","setUnwalkVisual", "setAntiLagVisual","setStretchRezVisual","setShowTracerVisual","setRagdollCdVisual", "setNoPlayerCollisionVisual","setSafeModeVisual","setMedusaVisual","setMedusaResetVisual", "setAutoResetOnMedVisual","setBatCounterVisual", "setAutoSwingVisual","setLockGuiVisual","setHideMobileVisual","setLineESPVisual", "setSpeedESPVisual","setBodyLockVisual","setHeadlessVisual","setKorbloxVisual","setAnimPackVisual", "setFOVVisual", } for _, name in ipairs(visualOff) do
pcall(function() if VS[name] then VS[name](false) end end) end pcall(function() if S.setAutoCarrySpeedVisual then S.setAutoCarrySpeedVisual(false) end end) pcall(function() if S.autoBatSetVisual then S.autoBatSetVisual(false) end end) pcall(function() if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end end) pcall(function() if S.autoRightSetVisual then S.autoRightSetVisual(false) end end) pcall(function() if UI.saveStatusLbl then UI.saveStatusLbl.Text = "Config reset" end end) local ok = F.saveConfig(true) if UI and UI.saveStatusLbl then
UI.saveStatusLbl.Text = ok and "Config reset OK" or "Reset done (save fail)"; UI.saveStatusLbl.TextColor3 = ok and Color3.fromRGB(100, 220, 160) or Color3.fromRGB(255, 200, 100) end print("[BHUB DUELS] All configs reset to defaults") return ok end VS = VS or {}; UI = UI or {} function F.refreshSpeedModeLabel() if modeValLbl then modeValLbl.Text=S.laggerToggled and (S.laggerPhase==2 and "Lagger Carry" or "Lagger Normal") or (S.speedMode and "Carry" or "Normal") end end function F.getSpeedModeName() if S.laggerToggled then return (S.laggerPhase == 2) and "Lagger Carry" or "Lagger"
elseif S.speedMode then return "Carry" end return "Normal" end function F.setSpeedModeName(mode) if mode == "Lagger Carry" then S.laggerToggled = true; S.speedMode = false; S.laggerPhase = 2 elseif mode == "Lagger" then S.laggerToggled = true; S.speedMode = false; S.laggerPhase = 1 elseif mode == "Carry" then S.laggerToggled = false; S.speedMode = true; S.laggerPhase = 0 else S.laggerToggled = false; S.speedMode = false; S.laggerPhase = 0 end F.refreshSpeedModeLabel() end function F.isCarryName(name) local n = tostring(name or ""):lower()
return n:find("brainrot") or n:find("animal") or n:find("carry") or n:find("grab") or n:find("steal") or n:find("hold") end function F.isIgnoredCarryTool(name) local n = tostring(name or ""):lower() return n:find("bat") or n:find("slap") or n:find("medusa") or n:find("head") or n:find("stone") end function F.isCarryingBrainrot(char) if not char then return false end for _, name in ipairs({"Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab"}) do local v = char:FindFirstChild(name, true) if v then if v:IsA("BoolValue") and v.Value then return true end
if v:IsA("ObjectValue") and v.Value then return true end if v:IsA("StringValue") and v.Value ~= "" then return true end end end for _, child in ipairs(char:GetChildren()) do if child:IsA("Model") and child:FindFirstChildWhichIsA("BasePart", true) then if child:FindFirstChildOfClass("Humanoid") and child:FindFirstChild("HumanoidRootPart") then return true end if F.isCarryName(child.Name) then return true end elseif child:IsA("Tool") and not F.isIgnoredCarryTool(child.Name) then return true end end return false end function F.enableCarrySpeedForSteal()
S._autoCarryWaitingPickup = false; S._autoCarryPickupUntil = 0 if not S._autoCarryFromSteal then S._autoCarryReturnMode = F.getSpeedModeName() end S._autoCarryFromSteal = true; S._autoCarryGraceUntil = tick() + 0.75 local wasLagger = (S._autoCarryReturnMode == "Lagger" or S._autoCarryReturnMode == "Lagger Carry" or F.getSpeedModeName() == "Lagger" or F.getSpeedModeName() == "Lagger Carry") if wasLagger then F.setSpeedModeName("Lagger Carry") else F.setSpeedModeName("Carry") end pcall(function() if F.saveConfig then F.saveConfig() end end) end function F.disableAutoCarrySpeed()
if not S._autoCarryFromSteal and not S._autoCarryWaitingPickup then return end local wasAutoApplied = S._autoCarryFromSteal == true; local returnMode = S._autoCarryReturnMode; S._autoCarryFromSteal = false; S._autoCarryWaitingPickup = false; S._autoCarryGraceUntil = 0; S._autoCarryPickupUntil = 0; S._autoCarryReturnMode = nil if not wasAutoApplied then return end if returnMode == "Lagger" or returnMode == "Lagger Carry" then F.setSpeedModeName("Lagger") elseif returnMode == "Carry" then F.setSpeedModeName("Carry") else F.setSpeedModeName("Normal") end
pcall(function() if F.saveConfig then F.saveConfig() end end) end function F.startAutoCarryPickupWatch(seconds) if S.autoCarrySpeedEnabled ~= true then return end S._autoCarryWaitingPickup = true; S._autoCarryPickupUntil = tick() + (seconds or 1.25) end RunService.RenderStepped:Connect(function() if S.autoCarrySpeedEnabled ~= true then if S._autoCarryFromSteal or S._autoCarryWaitingPickup then F.disableAutoCarrySpeed() end return end local char = LP.Character; local hum = char and char:FindFirstChildOfClass("Humanoid"); local root = char and char:FindFirstChild("HumanoidRootPart")
if not char or not hum or not root then F.disableAutoCarrySpeed(); S._stealAttrWasActive = false return end local st = hum:GetState(); local gotHit = st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown local stealingAttr = false pcall(function() stealingAttr = (LP:GetAttribute("Stealing") == true) end) local carryingBrainrot = F.isCarryingBrainrot(char) if stealingAttr and not S._stealAttrWasActive then S._stealAttrWasActive = true; F.enableCarrySpeedForSteal() elseif not stealingAttr then S._stealAttrWasActive = false end
if S._autoCarryWaitingPickup then if gotHit or tick() > (S._autoCarryPickupUntil or 0) then S._autoCarryWaitingPickup = false; S._autoCarryPickupUntil = 0 elseif carryingBrainrot then F.enableCarrySpeedForSteal() end end if carryingBrainrot and not S._autoCarryFromSteal then F.enableCarrySpeedForSteal() end if S._autoCarryFromSteal then local graceDone = tick() > (S._autoCarryGraceUntil or 0) if gotHit or (graceDone and not carryingBrainrot and not stealingAttr) then F.disableAutoCarrySpeed() end end end) function F.toggleCarryMode() if S.laggerToggled then
S.laggerToggled=false; S.laggerPhase=0; S.speedMode=true else S.speedMode=not S.speedMode end F.refreshSpeedModeLabel() end function F.toggleLaggerMode() if not S.laggerToggled then S.speedMode=false; S.laggerToggled=true; S.laggerPhase=2 elseif S.laggerPhase==2 then S.laggerPhase=1 else S.laggerPhase=2 end F.refreshSpeedModeLabel() end -- CLEAN-STYLE VISUAL PORT: BHUB DUELS remains the runtime/control/configuration base. All BHUB DUELS callbacks, settings, save/load code, keybinds and auxiliary systems are retained.
function F.buildGui() local COLORS = { bg = Color3.fromRGB(5, 5, 8), row = Color3.fromRGB(18, 18, 22), row2 = Color3.fromRGB(30, 30, 35), stroke = Color3.fromRGB(200, 200, 210), strokeSoft = Color3.fromRGB(60, 60, 60), white = Color3.fromRGB(245, 245, 247),
textDim = Color3.fromRGB(170, 170, 180), toggleBg = Color3.fromRGB(25, 25, 30), knob = Color3.fromRGB(245, 245, 247), accent = Color3.fromRGB(85, 255, 255), accentStrong = Color3.fromRGB(220, 230, 240), on = Color3.fromRGB(85, 255, 255), off = Color3.fromRGB(40, 40, 44), } local THEME_PRESETS = { { name = "BLUE",   color = Color3.fromRGB(58, 128, 245) }, { name = "PURPLE", color = Color3.fromRGB(170, 80, 255) }, { name = "PINK",   color = Color3.fromRGB(255, 90, 200) }, { name = "YELLOW", color = Color3.fromRGB(255, 214, 0) }, { name = "WHITE",  color = Color3.fromRGB(245, 245, 247) },
{ name = "GREEN",  color = Color3.fromRGB(60, 200, 120) }, { name = "RED",    color = Color3.fromRGB(232, 52, 68) }, { name = "CYAN",   color = Color3.fromRGB(80, 220, 255) }, } local BG_EMBED = { MayyBg3 = _G.__BHubBgB64 }
local BG_RESOLVED = { None = "" } local function b64decode(data) local decoders = { function() return crypt.base64decode(data) end, function() return crypt.base64.decode(data) end, function() return base64_decode(data) end, function() return syn.crypt.base64.decode(data) end, function() local b='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'; data = data:gsub('[^'..b..'=]','') return (data:gsub('.', function(x) if x=='=' then return '' end local r,f='', (b:find(x)-1) for i=6,1,-1 do r=r..(f%2^i - f%2^(i-1) > 0 and '1' or '0') end return r
end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x) if #x~=8 then return '' end local c=0 for i=1,8 do c=c + (x:sub(i,i)=='1' and 2^(8-i) or 0) end return string.char(c) end)) end, } for _, fn in ipairs(decoders) do local ok, res = pcall(fn) if ok and type(res)=='string' and #res > 0 then return res end end return nil end local function ensureBgAssets() local gca = getcustomasset or getsynasset or nil; local wf = writefile or (syn and syn.writefile) or nil if not gca or not wf then return end for name, b64 in pairs(BG_EMBED) do local fileName = "VersincBG_" .. name .. ".jpg"
local okWrite = pcall(function() local bin = b64decode(b64) if not bin then return end wf(fileName, bin) end) if okWrite then local okPath, path = pcall(gca, fileName) if okPath and type(path)=='string' then BG_RESOLVED[name] = path end end end end pcall(ensureBgAssets) local BG_URLS = {
{ id = "VegasWP", file = "VersincBG_VegasWP.jpg", url = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/refs/heads/main/vegas_custom_wallpaper.jpg" },
{ id = "NewYear1", file = "VersincBG_NewYear1.jpg", url = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/refs/heads/main/new_yearPng1.jpg" },
{ id = "NewYear2", file = "VersincBG_NewYear2.jpg", url = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/refs/heads/main/new_yearPng2.jpg" },
{ id = "NewYear3", file = "VersincBG_NewYear3.jpg", url = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/refs/heads/main/new_yearPng3.jpg" },
}
task.spawn(function()
local gca = getcustomasset or getsynasset or nil
local wf = writefile or (syn and syn.writefile) or nil
if not gca or not wf then return end
local function dl(url)
local response
pcall(function() if request then response = request({Url=url, Method="GET"}) end end)
if not response then pcall(function() if http_request then response = http_request({Url=url, Method="GET"}) end end) end
if not response then pcall(function() if syn and syn.request then response = syn.request({Url=url, Method="GET"}) end end) end
local body = type(response) == "table" and (response.Body or response.body) or nil
if type(body) == "string" and #body > 5000 and body:byte(1) == 0xFF and body:byte(2) == 0xD8 then return body end
return nil
end
for _, e in ipairs(BG_URLS) do
local okc = false
pcall(function()
if isfile and isfile(e.file) and readfile then
local d = readfile(e.file)
if type(d) == "string" and #d > 5000 and d:byte(1) == 0xFF and d:byte(2) == 0xD8 then okc = true end
end
end)
if not okc then
local body = dl(e.url)
if body then pcall(wf, e.file, body) end
end
local okPath, path = pcall(gca, e.file)
if okPath and type(path) == "string" and path ~= "" then
BG_RESOLVED[e.id] = path
pcall(function() if _G._VersincRefreshBgGallery then _G._VersincRefreshBgGallery() end end)
end
task.wait(0.05)
end
end)
local BG_PRESETS = {
    { name = "None", id = "" },
    { name = "Bg 1", id = "MayyBg3" },
    { name = "Vegas", id = "VegasWP" },
    { name = "NY 1", id = "NewYear1" },
    { name = "NY 2", id = "NewYear2" },
    { name = "NY 3", id = "NewYear3" },
}

-- ================= YOUT MERGE (outfits + auto steal V1/V2 + anti bat + insta reset) =================
do
local Workspace = workspace
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local _tick = tick
local _clamp = math.clamp
local _floor = math.floor
local _abs = math.abs
local _huge = math.huge
local _sqrt = math.sqrt
local _V3new = Vector3.new
local _V3zero = Vector3.zero
local _CFnew = CFrame.new
local antiBatEnabled = false
local antiDieEnabled = false
local _antiDieEnabled = false
local _antiDieSetEnabled = nil
local AntiDieModule = nil
local YoutStealCFG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 61 }
local selectedStealMode = "V1"

local HOMERO_CFG = {
    body = { 10725826963, 86500008, 86500054, 86500036, 86500064, 86500078 },
    aplicarCuerpo = true,
    items = {
        { id = 103227869700418, offset = _CFnew(0,0,0) },
        { id = 84952305140948,   offset = _CFnew(0,0,0) },
        { id = 122465238537030,  offset = _CFnew(0,0,0) },
    },
    shirt = nil,
    pants = "rbxassetid://78591690208112",
    skinColor = Color3.fromRGB(234,184,146),
    headColor = Color3.fromRGB(0,0,0),
}

local TAG = "LocalOutfit_"

local function loadObjects(id)
    local ok, res = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(id))
    end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function()
        return game:GetService("InsertService"):LoadAsset(id)
    end)
    if ok and res then return { res } end
    return nil
end

local function collectParts(objs)
    local out = {}
    for _, o in ipairs(objs) do
        if o:IsA("BasePart") then out[#out + 1] = o end
        for _, d in ipairs(o:GetDescendants()) do
            if d:IsA("BasePart") then out[#out + 1] = d end
        end
    end
    return out
end

local function findAtt(char, name)
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("Attachment") and p.Name == name and p.Parent:IsA("BasePart") then
            return p
        end
    end
end

local function applyBody(char)
    local total = 0
    for _, id in ipairs(HOMERO_CFG.body) do
        local objs = loadObjects(id)
        if objs then
            for _, mp in ipairs(collectParts(objs)) do
                local orig = char:FindFirstChild(mp.Name)
                if orig and orig:IsA("BasePart") then
                    local c = mp:Clone()
                    c.Name = TAG .. "body_" .. mp.Name
                    c.CanCollide = false
                    c.Anchored = false
                    c.Massless = true
                    c.Size = orig.Size
                    c.CFrame = orig.CFrame
                    c.Parent = char
                    local w = Instance.new("WeldConstraint")
                    w.Part0 = orig
                    w.Part1 = c
                    w.Parent = c
                    if orig:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                        orig:SetAttribute("YoutOutfitOriginalTransparency", orig.Transparency)
                    end
                    orig.Transparency = 1
                    total = total + 1
                end
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end
    return total
end

local function attachItem(char, entry)
    local objs = loadObjects(entry.id)
    if not objs then return false end

    local handle
    for _, p in ipairs(collectParts(objs)) do
        if p.Name == "Handle" then handle = p; break end
        if not handle then handle = p end
    end
    if not handle then
        for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        return false
    end

    local H = handle:Clone()
    for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end

    H.Name = TAG .. "item_" .. tostring(entry.id)
    H.CanCollide = false
    H.Anchored = false
    H.Massless = true

    local wrap = H:FindFirstChildWhichIsA("WrapLayer")
    local target, c0, c1

    if wrap then
        target = char:FindFirstChild("UpperTorso")
              or char:FindFirstChild("Torso")
              or char:FindFirstChild("HumanoidRootPart")
        c0 = entry.offset or _CFnew()
        c1 = _CFnew()
    else
        local hAtt = H:FindFirstChildOfClass("Attachment")
        local bAtt = hAtt and findAtt(char, hAtt.Name)
        if bAtt then
            target = bAtt.Parent
            c0 = bAtt.CFrame * (entry.offset or _CFnew())
            c1 = hAtt.CFrame
        else
            target = char:FindFirstChild("Head")
            c0 = entry.offset or _CFnew(0, 1.4, 0)
            c1 = _CFnew()
        end
    end

    if not target then H:Destroy(); return false end

    H.CFrame = target.CFrame * c0 * c1:Inverse()
    H.Parent = char

    local w = Instance.new("Weld")
    w.Part0 = target
    w.Part1 = H
    w.C0 = c0
    w.C1 = c1
    w.Parent = H
    return true
end

function applyHomeroOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    char:WaitForChild("Humanoid", 10)
    char:WaitForChild("Head", 10)
    task.wait(0.4)

    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
    end

    if HOMERO_CFG.skinColor then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        bc.HeadColor3 = HOMERO_CFG.headColor or HOMERO_CFG.skinColor
        bc.TorsoColor3 = HOMERO_CFG.skinColor
        bc.LeftArmColor3, bc.RightArmColor3 = HOMERO_CFG.skinColor, HOMERO_CFG.skinColor
        bc.LeftLegColor3, bc.RightLegColor3 = HOMERO_CFG.skinColor, HOMERO_CFG.skinColor
        bc.Parent = char
    end

    for _, a in ipairs(char:GetChildren()) do
        if a:IsA("Accessory") then
            local h = a:FindFirstChild("Handle")
            if h then h.Transparency = 1 end
        end
    end

    if HOMERO_CFG.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"
        s.ShirtTemplate = HOMERO_CFG.shirt
        s.Parent = char
    end
    if HOMERO_CFG.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"
        p.PantsTemplate = HOMERO_CFG.pants
        p.Parent = char
    end
    if HOMERO_CFG.aplicarCuerpo then applyBody(char) end
    for _, e in ipairs(HOMERO_CFG.items) do attachItem(char, e) end
end

local _originalAppearance = nil

local function captureOriginalAppearance(char)
    if not char or _originalAppearance then return end
    local data = {
        bodyColors = nil,
        shirt = nil,
        pants = nil,
        headMesh = nil,
        headTexture = nil,
    }
    local bc = char:FindFirstChildWhichIsA("BodyColors")
    if bc then
        data.bodyColors = {
            head = bc.HeadColor3,
            torso = bc.TorsoColor3,
            leftArm = bc.LeftArmColor3,
            rightArm = bc.RightArmColor3,
            leftLeg = bc.LeftLegColor3,
            rightLeg = bc.RightLegColor3,
        }
    end
    local sh = char:FindFirstChildWhichIsA("Shirt")
    if sh then data.shirt = sh.ShirtTemplate end
    local pa = char:FindFirstChildWhichIsA("Pants")
    if pa then data.pants = pa.PantsTemplate end
    local head = char:FindFirstChild("Head")
    if head then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm and sm.MeshType == Enum.MeshType.FileMesh then
            data.headMesh = sm.MeshId
            data.headTexture = sm.TextureId
        end
    end
    _originalAppearance = data
end

local function clearPreviousOutfitAssets(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child.Name:sub(1, #TAG) == TAG
        or child.Name == "AuFfitAccessory"
        or child.Name == "Korblox_RightLeg" then
            pcall(function() child:Destroy() end)
        elseif child:IsA("CharacterMesh") and child.BodyPart == Enum.BodyPart.Head then
            pcall(function() child:Destroy() end)
        end
    end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            local originalTransparency = part:GetAttribute("YoutOutfitOriginalTransparency")
            if originalTransparency ~= nil then
                part.Transparency = originalTransparency
                part:SetAttribute("YoutOutfitOriginalTransparency", nil)
            end
            local originalLocalTransparency = part:GetAttribute("YoutOutfitOriginalLocalTransparency")
            if originalLocalTransparency ~= nil then
                part.LocalTransparencyModifier = originalLocalTransparency
                part:SetAttribute("YoutOutfitOriginalLocalTransparency", nil)
            end
        end
    end
    if _originalAppearance and _originalAppearance.bodyColors then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        local o = _originalAppearance.bodyColors
        bc.HeadColor3, bc.TorsoColor3 = o.head, o.torso
        bc.LeftArmColor3, bc.RightArmColor3 = o.leftArm, o.rightArm
        bc.LeftLegColor3, bc.RightLegColor3 = o.leftLeg, o.rightLeg
        bc.Parent = char
    end
    local head = char:FindFirstChild("Head")
    if head and head:IsA("MeshPart") and head:GetAttribute("YoutOutfitModifiedMeshPart") then
        pcall(function()
            head.MeshId = head:GetAttribute("YoutOutfitOriginalMeshId") or ""
            head.TextureID = head:GetAttribute("YoutOutfitOriginalTextureId") or ""
        end)
        head:SetAttribute("YoutOutfitModifiedMeshPart", nil)
        head:SetAttribute("YoutOutfitOriginalMeshId", nil)
        head:SetAttribute("YoutOutfitOriginalTextureId", nil)
    elseif head then
        local specialMesh = head:FindFirstChildWhichIsA("SpecialMesh")
        if specialMesh and specialMesh:GetAttribute("YoutOutfitCreatedMesh") then
            specialMesh:Destroy()
        elseif specialMesh and specialMesh:GetAttribute("YoutOutfitModifiedMesh") then
            specialMesh.MeshId = specialMesh:GetAttribute("YoutOutfitOriginalMeshId") or ""
            specialMesh.TextureId = specialMesh:GetAttribute("YoutOutfitOriginalTextureId") or ""
            specialMesh:SetAttribute("YoutOutfitModifiedMesh", nil)
            specialMesh:SetAttribute("YoutOutfitOriginalMeshId", nil)
            specialMesh:SetAttribute("YoutOutfitOriginalTextureId", nil)
        end
    end
end

local function applyNoOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
    end
    local oldAcc = char:FindFirstChild("AuFfitAccessory")
    if oldAcc then pcall(function() oldAcc:Destroy() end) end
    local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
    if oldKorblox then pcall(function() oldKorblox:Destroy() end) end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 0
        head.CanCollide = true
        head.LocalTransparencyModifier = 0
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 0 end
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm then
            if _originalAppearance and _originalAppearance.headMesh then
                sm.MeshId = _originalAppearance.headMesh
                sm.TextureId = _originalAppearance.headTexture or ""
            else
                pcall(function() sm:Destroy() end)
            end
        end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = true end
    end)
    for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
        local limb = char:FindFirstChild(partName)
        if limb then limb.Transparency = 0 end
    end
    if _originalAppearance and _originalAppearance.bodyColors then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        local o = _originalAppearance.bodyColors
        bc.HeadColor3 = o.head
        bc.TorsoColor3 = o.torso
        bc.LeftArmColor3 = o.leftArm
        bc.RightArmColor3 = o.rightArm
        bc.LeftLegColor3 = o.leftLeg
        bc.RightLegColor3 = o.rightLeg
        bc.Parent = char
    end
    if _originalAppearance and _originalAppearance.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.ShirtTemplate = _originalAppearance.shirt
        s.Parent = char
    end
    if _originalAppearance and _originalAppearance.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.PantsTemplate = _originalAppearance.pants
        p.Parent = char
    end
    for _, a in ipairs(char:GetChildren()) do
        if a:IsA("Accessory") then
            local h = a:FindFirstChild("Handle")
            if h then h.Transparency = 0 end
        end
    end
end

local OUTFITS = {
    { label = "OFF", customApply = applyNoOutfit },
    { accessory = 10159600649, offset = _V3new(0, 1, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 1", headlessKorblox = true },
    { accessory = 8349240186, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=11926549070", pants = "http://www.roblox.com/asset/?id=13189494471", headMesh = "https://assetdelivery.roblox.com/v1/asset/?id=16673245747", headTexture = nil, korblox = "none", label = "Outfit 3", headlessKorblox = true },
    { accessory = 121097973925756, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=123181702116947", pants = "http://www.roblox.com/asset/?id=93330291631062", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 4", headlessKorblox = true },
    { label = "Homero Chino", customApply = applyHomeroOutfit },
}
local currentOutfitIndex = 1
local outfitSelectorLabel = nil

local function loadObjectsStd(id)
    local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if ok and res then return {res} end
    return nil
end

local function applyHeadlessKorblox(char)
    if not char then return end
    pcall(function() LP.CharacterAvatarType = Enum.AvatarType.R6 end)
    local head = char:FindFirstChild("Head")
    if head then
        if head:GetAttribute("YoutOutfitOriginalTransparency") == nil then
            head:SetAttribute("YoutOutfitOriginalTransparency", head.Transparency)
            head:SetAttribute("YoutOutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
        end
        head.Transparency = 1
        head.CanCollide = false
        head.LocalTransparencyModifier = 1
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 1 end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = false end
    end)
    for _, v in pairs(char:GetChildren()) do
        if v:IsA("Accessory") then
            local w = v:FindFirstChildWhichIsA("Weld") or v:FindFirstChildWhichIsA("WeldConstraint") or v:FindFirstChildWhichIsA("Motor6D")
            if w then
                local p0, p1 = w.Part0, w.Part1
                if (p0 and p0.Name == "Head") or (p1 and p1.Name == "Head") then
                    for _, part in ipairs(v:GetDescendants()) do
                        if part:IsA("BasePart") then
                            if part:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                                part:SetAttribute("YoutOutfitOriginalTransparency", part.Transparency)
                                part:SetAttribute("YoutOutfitOriginalLocalTransparency", part.LocalTransparencyModifier)
                            end
                            part.Transparency = 1
                            part.LocalTransparencyModifier = 1
                        end
                    end
                end
            end
        end
    end
    local rightLegConfig = { id = "rbxassetid://139607718", targetBodyPart = "RightUpperLeg", partsToHide = {"RightUpperLeg", "RightLowerLeg", "RightFoot"}, scale = _V3new(1, 1, 1), offset = _CFnew(0, 0, 0) }
    local targetPart = char:FindFirstChild(rightLegConfig.targetBodyPart)
    if targetPart then
        local oldAsset = char:FindFirstChild("Korblox_RightLeg")
        if oldAsset then oldAsset:Destroy() end
        for _, partName in ipairs(rightLegConfig.partsToHide) do
            local limb = char:FindFirstChild(partName)
            if limb and limb:IsA("BasePart") then
                if limb:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                    limb:SetAttribute("YoutOutfitOriginalTransparency", limb.Transparency)
                end
                limb.Transparency = 1
            end
        end
        local success, objects = pcall(function() return game:GetObjects(rightLegConfig.id) end)
        if success and objects and #objects > 0 then
            local assetModel = objects[1]
            assetModel.Name = "Korblox_RightLeg"
            local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true)
            if mainMesh then
                mainMesh.Size = mainMesh.Size * rightLegConfig.scale
                mainMesh.CanCollide = false
                mainMesh.CFrame = targetPart.CFrame * rightLegConfig.offset
                local weld = Instance.new("WeldConstraint")
                weld.Part0 = targetPart
                weld.Part1 = mainMesh
                weld.Parent = mainMesh
                assetModel.Parent = char
            end
        end
    end
end

function applyOutfitByIndex(index)
    local cfg = OUTFITS[index]
    if not cfg then return end
    local char = LP.Character
    if not char then return end
    clearPreviousOutfitAssets(char)
    if cfg.customApply then
        cfg.customApply(char)
        if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
        return
    end
    char:WaitForChild("Head", 5)
    local head = char:FindFirstChild("Head")
    if not head then return end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local done = false
    if head:IsA("MeshPart") then
        done = pcall(function()
            if not head:GetAttribute("YoutOutfitModifiedMeshPart") then
                head:SetAttribute("YoutOutfitOriginalMeshId", head.MeshId)
                head:SetAttribute("YoutOutfitOriginalTextureId", head.TextureID)
                head:SetAttribute("YoutOutfitModifiedMeshPart", true)
            end
            head.MeshId = cfg.headMesh
            head.TextureID = cfg.headTexture or ""
        end)
    end
    if not done then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if not sm then
            sm = Instance.new("SpecialMesh")
            sm:SetAttribute("YoutOutfitCreatedMesh", true)
        elseif not sm:GetAttribute("YoutOutfitModifiedMesh") then
            sm:SetAttribute("YoutOutfitOriginalMeshId", sm.MeshId)
            sm:SetAttribute("YoutOutfitOriginalTextureId", sm.TextureId)
            sm:SetAttribute("YoutOutfitModifiedMesh", true)
        end
        sm.Parent = head
        sm.MeshType = Enum.MeshType.FileMesh
        sm.MeshId = cfg.headMesh
        sm.TextureId = cfg.headTexture or ""
    end
    if cfg.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"
        s.ShirtTemplate = cfg.shirt
        s.Parent = char
    end
    if cfg.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"
        p.PantsTemplate = cfg.pants
        p.Parent = char
    end
    local old = char:FindFirstChild("AuFfitAccessory")
    if old then old:Destroy() end
    if cfg.accessory and head then
        local objs = loadObjectsStd(cfg.accessory)
        if objs then
            local handle
            for _, o in ipairs(objs) do
                if o:IsA("BasePart") then handle = o; break end
                local f = o:FindFirstChildWhichIsA("BasePart", true)
                if f then handle = f; break end
            end
            if handle then
                local h = handle:Clone()
                h.Name = "AuFfitAccessory"
                h.CanCollide = false
                h.Anchored = false
                h.Massless = true
                h.Parent = char
                local weld = Instance.new("Weld")
                weld.Part0 = head
                weld.Part1 = h
                weld.C0 = _CFnew(cfg.offset)
                weld.Parent = h
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end
    if cfg.headlessKorblox then
        applyHeadlessKorblox(char)
    else
        if char then
            local head2 = char:FindFirstChild("Head")
            if head2 then
                head2.Transparency = 0
                head2.CanCollide = true
                head2.LocalTransparencyModifier = 0
                local face2 = head2:FindFirstChild("face")
                if face2 then face2.Transparency = 0 end
            end
            pcall(function()
                local neck = char:FindFirstChild("Neck")
                if neck then neck.Enabled = true end
            end)
            for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
                local limb = char:FindFirstChild(partName)
                if limb then limb.Transparency = 0 end
            end
            local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
            if oldKorblox then oldKorblox:Destroy() end
        end
    end
    if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
end

YoutStealCFG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 61 }

local stealConnection = nil

local Steal = { AutoStealEnabled = false, StealRadius = YoutStealCFG.STEAL_RANGE, StealDuration = 1.3, StealDelay = 0.25, Data = {} }

local isStealing = false
local autoGrabSetDelayRadius = 9
local autoGrabStopTime = 0.96
local autoGrabStopEnabled = true

local _plotsCache = nil
local _plotsCacheTime = 0
local function getPlotsRoot()
    local now = _tick()
    if _plotsCache and now - _plotsCacheTime < 2 and _plotsCache.Parent then
        return _plotsCache
    end
    _plotsCache = workspace:FindFirstChild("Plots")
    _plotsCacheTime = now
    return _plotsCache
end

local function isMyPlotByName(plotName)
    local plotsRoot = getPlotsRoot()
    if not plotsRoot then return false end
    local plot = plotsRoot:FindFirstChild(plotName)
    if not plot then return false end
    local sign = plot:FindFirstChild("PlotSign")
    if sign then
        local yb = sign:FindFirstChild("YourBase")
        if yb and yb:IsA("BillboardGui") then
            return yb.Enabled == true
        end
    end
    return false
end

local function findNearestPrompt()
    local char = LP.Character
    if not char then return nil, nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil, nil end
    local plotsRoot = getPlotsRoot()
    if not plotsRoot then return nil, nil end
    local nearestPrompt, nearestDist, nearestName = nil, _huge, nil
    local rpos = root.Position
    for _, plot in ipairs(plotsRoot:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local pods = plot:FindFirstChild("AnimalPodiums")
        if not pods then continue end
        for _, pod in ipairs(pods:GetChildren()) do
            pcall(function()
                local base = pod:FindFirstChild("Base")
                local spawn = base and base:FindFirstChild("Spawn")
                if spawn then
                    local sp = spawn.Position
                    local dx = sp.X - rpos.X
                    local dy = sp.Y - rpos.Y
                    local dz = sp.Z - rpos.Z
                    local dist = _sqrt(dx*dx + dy*dy + dz*dz)
                    if dist < nearestDist and dist <= Steal.StealRadius then
                        local att = spawn:FindFirstChild("PromptAttachment")
                        if att then
                            for _, child in ipairs(att:GetChildren()) do
                                if child:IsA("ProximityPrompt") and child.ActionText and child.ActionText:find("Steal") then
                                    nearestPrompt = child
                                    nearestDist = dist
                                    nearestName = pod.Name
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
    return nearestPrompt, nearestName
end

local function executeSteal(prompt, podName)
    if isStealing then return end
    if math.random(30) == 1 then
        for p in pairs(Steal.Data) do
            if not p.Parent then Steal.Data[p] = nil end
        end
    end
    if not Steal.Data[prompt] then
        Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
        pcall(function()
            if getconnections then
                for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
                end
                for _, c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
                end
            end
        end)
    end
    local data = Steal.Data[prompt]
    if not data.ready then return end
    data.ready = false
    isStealing = true

    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
    if progressPct then progressPct.Text = "0%" end

    task.spawn(function()
        for _, f in ipairs(data.hold) do task.spawn(f) end

        local startTime = _tick()
        local duration = Steal.StealDuration
        local promptFired = false

        if autoGrabStopEnabled then
            while isStealing and Steal.AutoStealEnabled do
                local elapsed = _tick() - startTime
                if elapsed >= autoGrabStopTime then break end
                local progress = _clamp(elapsed / duration, 0, 1)
                if progressFill then progressFill.Size = UDim2.new(progress, 0, 1, 0) end
                if progressPct then progressPct.Text = _floor(progress * 100) .. "%" end
                if not prompt.Parent or not prompt.Parent.Parent then break end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
                    break
                end
                task.wait()
            end

            local stopProgress = _clamp(autoGrabStopTime / duration, 0, 1)
            if progressFill then progressFill.Size = UDim2.new(stopProgress, 0, 1, 0) end
            if progressPct then progressPct.Text = _floor(stopProgress * 100) .. "%" end

            local phase2Timeout = math.max(2.99 - autoGrabStopTime - math.max(duration - autoGrabStopTime, 0), 0.05)
            local phase2Start = _tick()

            while isStealing and Steal.AutoStealEnabled do
                if _tick() - phase2Start >= phase2Timeout then
                    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                    if progressPct then progressPct.Text = "0%" end
                    data.ready = true
                    isStealing = false
                    task.wait()
                    local newPrompt, newName = findNearestPrompt()
                    if newPrompt then executeSteal(newPrompt, newName) end
                    return
                end
                if not prompt.Parent or not prompt.Parent.Parent then
                    isStealing = false
                    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                    if progressPct then progressPct.Text = "0%" end
                    data.ready = true
                    return
                end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local dist = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
                    if dist <= autoGrabSetDelayRadius then
                        break
                    elseif dist > Steal.StealRadius then
                        isStealing = false
                        if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
                        if progressPct then progressPct.Text = "0%" end
                        data.ready = true
                        return
                    end
                end
                task.wait()
            end

            if isStealing and Steal.AutoStealEnabled then
                local fillStart = _tick()
                local fillDuration = math.max(duration - autoGrabStopTime, 0.05)
                while true do
                    local fp = _clamp((_tick() - fillStart) / fillDuration, 0, 1)
                    local totalProgress = stopProgress + fp * (1 - stopProgress)
                    if progressFill then progressFill.Size = UDim2.new(totalProgress, 0, 1, 0) end
                    if progressPct then progressPct.Text = _floor(totalProgress * 100) .. "%" end
                    if fp >= 1 and not promptFired then
                        promptFired = true
                        pcall(function()
                            if #data.trigger > 0 then
                                for _, f in ipairs(data.trigger) do task.spawn(f) end
                            else
                                local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
                                if remote and podName then remote:FireServer(podName) end
                            end
                        end)
                        break
                    end
                    task.wait()
                end
            end
        else
            while isStealing and Steal.AutoStealEnabled do
                local elapsed = _tick() - startTime
                local progress = _clamp(elapsed / duration, 0, 1)
                if progressFill then progressFill.Size = UDim2.new(progress, 0, 1, 0) end
                if progressPct then progressPct.Text = _floor(progress * 100) .. "%" end
                if not prompt.Parent or not prompt.Parent.Parent then break end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then break end
                if elapsed >= duration and not promptFired then
                    promptFired = true
                    pcall(function()
                        if #data.trigger > 0 then
                            for _, f in ipairs(data.trigger) do task.spawn(f) end
                        else
                            local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
                            if remote and podName then remote:FireServer(podName) end
                        end
                    end)
                    break
                end
                task.wait()
            end
        end

        if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
        if progressPct then progressPct.Text = "0%" end
        data.ready = true
        isStealing = false
    end)
end

-- =====================================================================
-- AUTO STEAL V2
-- =====================================================================
_G.YoutV2Steal = _G.YoutV2Steal or {
    enabled = false, radius = 10, primeRange = 80, holdMin = 1.3, holdMax = 2.6,
    entryDelay = 0.25, cooldown = 0.05,
    animals = {}, promptCache = {}, internalCache = {},
    state = {active = false, startTime = 0, phase = "idle", label = "", lastResult = "", lastResultTime = 0},
    plotSync = {caches = {}, connections = {}}, plots = nil, syncReady = false,
    scanThread = nil, conn = nil, lastScan = 0,
    animalsData = nil, channelFolder = nil, routeRemote = nil, requestData = nil
}

local function _yv2Root()
    local c = LP.Character
    return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")) or nil
end

local function _yv2SplitPath(path)
    if typeof(path) == "table" then return path end
    local out = {}
    for p in string.gmatch(tostring(path), "[^%.]+") do table.insert(out, tonumber(p) or p) end
    return out
end

local function _yv2ResolvePath(path, root)
    local cur, par, key = root, nil, nil
    for _, p in ipairs(_yv2SplitPath(path)) do
        par = cur; key = p; cur = cur and cur[p] or nil
    end
    return cur, par, key
end

local function _yv2ApplyDiff(channelName, packet)
    local cache = _G.YoutV2Steal.plotSync.caches[channelName]
    if typeof(cache) ~= "table" then return end
    local path, action, a, b = packet[1], packet[2], packet[3], packet[4]
    local cur, par, key = _yv2ResolvePath(path, cache)
    if action == "Changed" then
        if par then par[key] = a end
    elseif action == "ArrayInsert" then
        if cur then table.insert(cur, b, a) end
    elseif action == "ArrayRemoved" then
        if cur then table.remove(cur, b) end
    elseif action == "DictionaryInsert" then
        if cur then cur[b] = a end
    elseif action == "DictionaryRemoved" then
        if cur then cur[b] = nil end
    end
end

local function _yv2AttachChannel(remote, plots, requestData)
    local A = _G.YoutV2Steal
    if A.plotSync.connections[remote] then return end
    local channelName = tostring(remote.Name)
    if not plots:FindFirstChild(channelName) then return end
    if requestData and A.plotSync.caches[channelName] == nil then
        local ok, data = pcall(function() return requestData:InvokeServer(channelName) end)
        A.plotSync.caches[channelName] = (ok and typeof(data) == "table") and data or {}
    elseif A.plotSync.caches[channelName] == nil then
        A.plotSync.caches[channelName] = {}
    end
    A.plotSync.connections[remote] = remote.OnClientEvent:Connect(function(queue)
        for _, packet in ipairs(queue) do _yv2ApplyDiff(channelName, packet) end
    end)
end

local function _yv2EnsureSync()
    local A = _G.YoutV2Steal
    if A.syncReady then return true end
    local ok = pcall(function()
        A.plots = workspace:WaitForChild("Plots", 8)
        local rs = game:GetService("ReplicatedStorage")
        local pkgs = rs:FindFirstChild("Packages")
        local datas = rs:FindFirstChild("Datas")
        if not (pkgs and datas and A.plots) then return end
        A.animalsData = require(datas:WaitForChild("Animals", 10))
        local sync = pkgs:FindFirstChild("Synchronizer") or pkgs:WaitForChild("Synchronizer", 10)
        if not sync then return end
        A.channelFolder = sync:FindFirstChild("Channel") or sync:WaitForChild("Channel", 10)
        A.routeRemote = sync:FindFirstChild("CommunicationRoute") or sync:WaitForChild("CommunicationRoute", 10)
        A.requestData = sync:FindFirstChild("RequestData")
        if A.channelFolder then
            for _, child in ipairs(A.channelFolder:GetChildren()) do
                if child:IsA("RemoteEvent") then _yv2AttachChannel(child, A.plots, A.requestData) end
            end
            A.channelFolder.ChildAdded:Connect(function(child)
                if child:IsA("RemoteEvent") then _yv2AttachChannel(child, A.plots, A.requestData) end
            end)
        end
        if A.routeRemote then
            A.routeRemote.OnClientEvent:Connect(function(actions)
                for _, action in ipairs(actions) do
                    local kind, cn = action[1], tostring(action[2])
                    if A.plots and A.plots:FindFirstChild(cn) then
                        if kind == "ListenerAdded" then
                            local r = A.channelFolder and A.channelFolder:FindFirstChild(cn)
                            if r and r:IsA("RemoteEvent") then _yv2AttachChannel(r, A.plots, A.requestData) end
                        elseif kind == "ListenerRemoved" then
                            for remote, conn in pairs(A.plotSync.connections) do
                                if tostring(remote.Name) == cn then
                                    pcall(function() conn:Disconnect() end)
                                    A.plotSync.connections[remote] = nil
                                    A.plotSync.caches[cn] = nil
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
        A.syncReady = true
    end)
    return ok and A.syncReady == true
end

local function _yv2PlotOwner(plot)
    local sign = plot and plot:FindFirstChild("PlotSign")
    local frame = sign and sign:FindFirstChild("SurfaceGui") and sign.SurfaceGui:FindFirstChild("Frame")
    local label = frame and frame:FindFirstChild("TextLabel")
    if not label or label.Text == "Empty Base" then return nil end
    return label.Text:gsub("'s [Bb]ase$", ""):gsub("%s+$", "")
end

local function _yv2IsMyBase(animalData)
    local A = _G.YoutV2Steal
    if not animalData or not animalData.plot or not A.plots then return false end
    local plot = A.plots:FindFirstChild(animalData.plot)
    if not plot then return false end
    local owner = _yv2PlotOwner(plot)
    return owner == LP.DisplayName or owner == LP.Name
end

local function _yv2PodiumFor(animalData)
    local A = _G.YoutV2Steal
    local plot = A.plots and A.plots:FindFirstChild(animalData.plot)
    local pds = plot and plot:FindFirstChild("AnimalPodiums")
    return pds and pds:FindFirstChild(animalData.slot) or nil
end

local function _yv2AnimalPos(animalData)
    local pod = _yv2PodiumFor(animalData)
    return pod and pod:GetPivot().Position or nil
end

local function _yv2DistToAnimal(animalData)
    local root = _yv2Root()
    local pos = _yv2AnimalPos(animalData)
    return root and pos and (root.Position - pos).Magnitude or math.huge
end

local function _yv2FindPrompt(animalData)
    local A = _G.YoutV2Steal
    if not animalData then return nil end
    local cached = A.promptCache[animalData.uid]
    if cached and cached.Parent then return cached end
    local pod = _yv2PodiumFor(animalData)
    if not pod then return nil end
    for _, p in ipairs(pod:GetDescendants()) do
        if p:IsA("ProximityPrompt") then A.promptCache[animalData.uid] = p return p end
    end
    return nil
end

local function _yv2BuildCallbacks(prompt)
    local A = _G.YoutV2Steal
    if A.internalCache[prompt] then return end
    local data = {holdCallbacks = {}, triggerCallbacks = {}, ready = true}
    pcall(function()
        if getconnections then
            local holds = getconnections(prompt.PromptButtonHoldBegan) or getconnections(prompt.HoldBegan) or {}
            for _, c in ipairs(holds) do
                if type(c.Function) == "function" then table.insert(data.holdCallbacks, c.Function) end
            end
            local triggers = getconnections(prompt.Triggered) or {}
            for _, c in ipairs(triggers) do
                if type(c.Function) == "function" then table.insert(data.triggerCallbacks, c.Function) end
            end
        end
    end)
    A.internalCache[prompt] = data
end

local function _yv2SetBar(p)
    if progressFill then progressFill.Size = UDim2.new(math.clamp(p, 0, 1), 0, 1, 0) end
    if progressPct then progressPct.Text = _floor(math.clamp(p, 0, 1) * 100) .. "%" end
end

local function _yv2ResetBar()
    if progressFill then progressFill.Size = UDim2.new(0, 0, 1, 0) end
    if progressPct then progressPct.Text = "0%" end
end

local function _yv2Execute(prompt, animalData)
    local A = _G.YoutV2Steal
    if not prompt or not prompt.Parent or not animalData then return false end
    if A.state.active then return false end
    if _tick() - (A.state.lastResultTime or 0) < (A.cooldown or 0.05) then return false end
    _yv2BuildCallbacks(prompt)
    local data = A.internalCache[prompt]
    if not data or not data.ready then return false end
    data.ready = false
    A.state.active = true
    A.state.startTime = _tick()
    A.state.phase = "holding"
    A.state.label = animalData.name or "Animal"
    task.spawn(function()
        local t0 = A.state.startTime
        local stops = {0.70, 0.75, 0.80, 0.85, 0.90}
        local SEMI_STOP = stops[math.random(1, #stops)]
        if #data.holdCallbacks > 0 then
            for _, fn in ipairs(data.holdCallbacks) do task.spawn(function() pcall(fn) end) end
        else
            pcall(function() if prompt.InputHoldBegin then prompt:InputHoldBegin() end end)
        end
        while A.enabled and selectedStealMode == "V2" and YoutStealCFG.AUTO_STEAL_ENABLED and _tick() - t0 < (A.holdMin or 1.3) do
            local rawP = (_tick() - t0) / (A.holdMax or 2.6)
            _yv2SetBar(math.min(rawP, SEMI_STOP))
            task.wait()
        end
        A.state.phase = "waitingRange"
        local alreadyInRange = _yv2DistToAnimal(animalData) <= (tonumber(A.radius) or 10)
        local fired = false
        while A.enabled and selectedStealMode == "V2" and YoutStealCFG.AUTO_STEAL_ENABLED and prompt.Parent do
            local elapsed = _tick() - t0
            if elapsed > (A.holdMax or 2.6) then break end
            local rawP2 = elapsed / (A.holdMax or 2.6)
            _yv2SetBar(math.min(rawP2, SEMI_STOP))
            if _yv2DistToAnimal(animalData) <= (tonumber(A.radius) or 10) then
                if not alreadyInRange then task.wait(A.entryDelay or 0.25) end
                if A.enabled and selectedStealMode == "V2" and YoutStealCFG.AUTO_STEAL_ENABLED then
                    if #data.triggerCallbacks > 0 then
                        for _, fn in ipairs(data.triggerCallbacks) do task.spawn(function() pcall(fn) end) end
                    else
                        pcall(function() if prompt.InputHoldEnd then prompt:InputHoldEnd() end end)
                    end
                    fired = true
                end
                break
            end
            task.wait()
        end
        A.state.lastResult = fired and ("Stole " .. tostring(A.state.label)) or "Missed"
        A.state.active = false
        A.state.phase = "idle"
        A.state.lastResultTime = _tick()
        if fired then _yv2SetBar(1) end
        task.wait(A.cooldown or 0.05)
        data.ready = true
        _yv2ResetBar()
    end)
    return true
end

local function _yv2ScanAllPlots()
    local A = _G.YoutV2Steal
    if not _yv2EnsureSync() then return 0 end
    local newCache = {}
    for _, plot in ipairs(A.plots:GetChildren()) do
        local cache = A.plotSync.caches[plot.Name]
        local animalList = cache and cache.AnimalList
        if typeof(animalList) == "table" then
            for slot, animalData in pairs(animalList) do
                if type(animalData) == "table" then
                    local animalName = animalData.Index
                    local info = A.animalsData and A.animalsData[animalName]
                    if info then
                        table.insert(newCache, {
                            name = info.DisplayName or animalName,
                            plot = plot.Name,
                            slot = tostring(slot),
                            uid = plot.Name .. "_" .. tostring(slot)
                        })
                    end
                end
            end
        end
    end
    A.animals = newCache
    return #newCache
end

local function _yv2PickClosest()
    local A = _G.YoutV2Steal
    local root = _yv2Root()
    if not root then return nil end
    local best, bestDist = nil, math.huge
    for _, data in ipairs(A.animals) do
        if not _yv2IsMyBase(data) then
            local pos = _yv2AnimalPos(data)
            local dist = pos and (root.Position - pos).Magnitude or math.huge
            if dist <= (A.primeRange or 80) and dist < bestDist then
                best, bestDist = data, dist
            end
        end
    end
    return best
end

local function _yv2EnsureScanThread()
    local A = _G.YoutV2Steal
    if A.scanThread then return end
    A.scanThread = task.spawn(function()
        while _G.YoutV2Steal do
            if A.enabled or selectedStealMode == "V2" then pcall(_yv2ScanAllPlots) end
            task.wait(5)
        end
    end)
end

function stopAutoStealV2()
    local A = _G.YoutV2Steal
    A.enabled = false
    if A.conn then A.conn:Disconnect() A.conn = nil end
    A.state.active = false
    A.state.phase = "idle"
    _yv2ResetBar()
end

function startAutoStealV2()
    local A = _G.YoutV2Steal
    A.radius = 10
    A.enabled = true
    pcall(_yv2EnsureSync)
    _yv2EnsureScanThread()
    pcall(_yv2ScanAllPlots)
    if A.conn then A.conn:Disconnect() A.conn = nil end
    A.conn = RunService.Heartbeat:Connect(function()
        if not A.enabled or not YoutStealCFG.AUTO_STEAL_ENABLED or selectedStealMode ~= "V2" or A.state.active then return end
        local target = _yv2PickClosest()
        if not target then
            if _tick() - (A.lastScan or 0) > 1.2 then
                A.lastScan = _tick()
                pcall(_yv2ScanAllPlots)
            end
            return
        end
        local prompt = _yv2FindPrompt(target)
        if prompt then _yv2Execute(prompt, target) end
    end)
end

local function _startAutoStealV1()
    if stealConnection then
        local connected = false
        pcall(function() connected = stealConnection.Connected == true end)
        if connected then
            Steal.StealRadius = YoutStealCFG.STEAL_RANGE
            Steal.AutoStealEnabled = true
            return true
        end
        pcall(function() stealConnection:Disconnect() end)
        stealConnection = nil
    end
    Steal.StealRadius = YoutStealCFG.STEAL_RANGE
    Steal.AutoStealEnabled = true
    stealConnection = RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or isStealing then return end
        if selectedStealMode ~= "V1" then return end
        local p, n = findNearestPrompt()
        if p then executeSteal(p, n) end
    end)
    return true
end

local function _stopAutoStealV1()
    if stealConnection then
        stealConnection:Disconnect()
        stealConnection = nil
    end
    isStealing = false
    Steal.AutoStealEnabled = false
    if progressFill then
        TS:Create(progressFill, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 1, 0) }):Play()
    end
    if progressPct then progressPct.Text = "0%" end
end

function YoutStartAutoSteal()
    _stopAutoStealV1()
    stopAutoStealV2()
    YoutStealCFG.AUTO_STEAL_ENABLED = true
    if selectedStealMode == "V2" then
        startAutoStealV2()
    else
        _startAutoStealV1()
    end
    return true
end

function YoutStopAutoSteal()
    _stopAutoStealV1()
    stopAutoStealV2()
    YoutStealCFG.AUTO_STEAL_ENABLED = false
    if progressFill then
        TS:Create(progressFill, TweenInfo.new(0.2), { Size = UDim2.new(0, 0, 1, 0) }):Play()
    end
    if progressPct then progressPct.Text = "0%" end
end

local AntiBat = { Connection = nil }

function stopAntiBat()
    antiBatEnabled = false
    if AntiBat.Connection then
        pcall(function() AntiBat.Connection:Disconnect() end)
        AntiBat.Connection = nil
    end
    if VS and VS.setYoutAntiBatVisual then pcall(VS.setYoutAntiBatVisual, false) end
end

function startAntiBat()
    stopAntiBat()
    antiBatEnabled = true

    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    AntiBat.Connection = RunService.Heartbeat:Connect(function()
        if not antiBatEnabled then return end
        if not root or not root.Parent then
            root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if not root then return end
        end
        local vel  = root.AssemblyLinearVelocity
        local flat = Vector3.new(vel.X, 0, vel.Z)
        root.AssemblyLinearVelocity = Vector3.new(500, vel.Y, 500)
        RunService.RenderStepped:Wait()
        if root and root.Parent then
            local y2 = root.AssemblyLinearVelocity.Y
            root.AssemblyLinearVelocity = Vector3.new(flat.X, y2, flat.Z)
        end
    end)
    if VS and VS.setYoutAntiBatVisual then pcall(VS.setYoutAntiBatVisual, true) end
end

pcall(function()
    LP.CharacterAdded:Connect(function()
        task.wait(0.3)
        if antiBatEnabled then startAntiBat() end
    end)
end)

-- [FIX INSTA RESET VIOLETTE]
do
    if not _G.InstaResetLoaded then
        _G.InstaResetLoaded = true

        local state = _G._YoutInstaResetState
        if type(state) ~= "table" then
            state = {
                busy = false, busyAt = 0,
                token = 0,
                cameraConn = nil, cameraHeld = false, cameraHeldAt = 0,
                speed = 1000000,
                wantAntiDie = nil,
                wantAntiBat = nil,
                wantTpBatDie = nil,
            }
            _G._YoutInstaResetState = state
        end

        local HOLD_TIME   = 1.5
        local FALLBACK    = 1.2
        local WAIT_RESPAWN = 8

        local function suspendGuards()
            if _antiDieEnabled then
                state.wantAntiDie = true
                pcall(function() _antiDieSetEnabled(false) end)
            end
            if AntiDieModule and AntiDieModule.enabled then
                state.wantAntiDie = true
                pcall(function() AntiDieModule.stop() end)
            end
            if antiBatEnabled then
                state.wantAntiBat = true
                pcall(stopAntiBat)
            end
            if _G._AdaptTpBatAntiDie and _G._VynxTPBatOn then
                state.wantTpBatDie = true
                pcall(_G._AdaptTpBatAntiDie.stop)
            end
        end

        local function restoreGuards()
            if state.wantAntiDie then
                state.wantAntiDie = nil
                pcall(function()
                    antiDieEnabled = true
                    if AntiDieModule then AntiDieModule.start() end
                    if _antiDieSetEnabled then _antiDieSetEnabled(true) end
                end)
            end
            if state.wantAntiBat then
                state.wantAntiBat = nil
                pcall(function() if antiBatEnabled then startAntiBat() end end)
            end
            if state.wantTpBatDie and _G._AdaptTpBatAntiDie and _G._VynxTPBatOn then
                state.wantTpBatDie = nil
                pcall(_G._AdaptTpBatAntiDie.start)
            end
        end

        local function holdCamera(oldChar)
            local cam = workspace.CurrentCamera
            if not cam then return end
            if state.cameraHeld and (os.clock() - (state.cameraHeldAt or 0)) < 5 then return end
            state.cameraHeld = true
            state.cameraHeldAt = os.clock()
            local heldCFrame, heldFocus = cam.CFrame, cam.Focus

            pcall(function()
                cam.CameraType = Enum.CameraType.Scriptable
                cam.CFrame = heldCFrame
                cam.Focus = heldFocus
            end)

            state.cameraConn = RunService.RenderStepped:Connect(function()
                if workspace.CurrentCamera ~= cam then return end
                cam.CameraType = Enum.CameraType.Scriptable
                cam.CFrame = heldCFrame
                cam.Focus = heldFocus
            end)

            task.spawn(function()
                local elapsed = 0
                while LP.Character == oldChar and elapsed < 3 do
                    elapsed = elapsed + task.wait()
                end
                if state.cameraConn then
                    pcall(function() state.cameraConn:Disconnect() end)
                    state.cameraConn = nil
                end
                state.cameraHeld = false
                local newCam = workspace.CurrentCamera or cam
                if newCam then
                    pcall(function()
                        newCam.CameraType = Enum.CameraType.Custom
                        local newChar = LP.Character
                        local hum = newChar and newChar:FindFirstChildOfClass("Humanoid")
                        if hum then newCam.CameraSubject = hum end
                    end)
                end
            end)
        end

        local function flingUp(character)
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not (root and root:IsA("BasePart")) then return false end
            local hum = character:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function()
                    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                    hum.BreakJointsOnDeath = true
                    hum.PlatformStand = true
                    hum:ChangeState(Enum.HumanoidStateType.Freefall)
                end)
            end
            local vel = Vector3.new(0, math.clamp(state.speed, 1000, 10000000), 0)
            local function pulse()
                if not root.Parent then return false end
                return pcall(function()
                    root.AssemblyAngularVelocity = Vector3.zero
                    root.AssemblyLinearVelocity = vel
                end)
            end
            if not pulse() then return false end
            task.spawn(function()
                local elapsed = 0
                while elapsed < HOLD_TIME do
                    elapsed = elapsed + RunService.Heartbeat:Wait()
                    if not root.Parent then return end
                    if LP.Character ~= character then return end
                    pulse()
                end
            end)
            return true
        end

        local function hardKill(character)
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            pcall(function()
                hum.PlatformStand = false
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                hum.BreakJointsOnDeath = true
                if hum.MaxHealth == math.huge or hum.MaxHealth <= 0 then hum.MaxHealth = 100 end
                hum.Health = 0
            end)
            pcall(function() character:BreakJoints() end)
        end

        local function doReset()
            local character = LP.Character
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not (character and hum and root and root:IsA("BasePart")) then
                return
            end
            if state.busy and (os.clock() - (state.busyAt or 0)) < 5 then return end

            state.busy = true
            state.busyAt = os.clock()
            state.token = (state.token or 0) + 1
            local myToken = state.token

            suspendGuards()

            task.spawn(function()
                holdCamera(character)

                if not flingUp(character) then
                    hardKill(character)
                end

                local elapsed = 0
                while LP.Character == character and elapsed < FALLBACK do
                    elapsed = elapsed + task.wait()
                end
                if LP.Character == character then
                    local hum2 = character:FindFirstChildOfClass("Humanoid")
                    if hum2 and hum2.Health > 0 then
                        hardKill(character)
                    end
                end

                local waited = 0
                while LP.Character == character and waited < WAIT_RESPAWN do
                    waited = waited + task.wait()
                end

                if state.token ~= myToken then return end
                state.busy = false
                restoreGuards()
            end)
        end

        RunService.Heartbeat:Connect(function()
            if not state.wantAntiDie then return end
            if state.busy and (os.clock() - (state.busyAt or 0)) < 10 then
                if _antiDieEnabled then pcall(function() _antiDieSetEnabled(false) end) end
                if AntiDieModule and AntiDieModule.enabled then pcall(function() AntiDieModule.stop() end) end
                return
            end
            if (os.clock() - (state.busyAt or 0)) >= 10 then
                state.busy = false
                restoreGuards()
            end
        end)

        LP.CharacterAdded:Connect(function()
            state.cameraHeld = false
            if state.cameraConn then
                pcall(function() state.cameraConn:Disconnect() end)
                state.cameraConn = nil
            end
        end)

        local _lastRequest = 0
        _G.InstaReset = {
            Trigger = function()
                local now = os.clock()
                if now - _lastRequest < 0.15 then return end
                _lastRequest = now
                doReset()
            end,
        }
        _G.VynxDoInstaReset = _G.InstaReset.Trigger
    end
end

F.doInstaReset = function()
    if _G.InstaReset and type(_G.InstaReset.Trigger) == "function" then
        return _G.InstaReset.Trigger()
    end
    if type(_G.VynxDoInstaReset) == "function" then
        return _G.VynxDoInstaReset()
    end
    if cursedInstaReset then return cursedInstaReset() end
end

-- ---------- exports used by the hub GUI ----------
function YoutGetStealMode() return selectedStealMode end
function YoutSetStealMode(m)
    if m ~= "V1" and m ~= "V2" then m = "V1" end
    selectedStealMode = m
    if m == "V2" then
        YoutStealCFG.STEAL_RANGE = 60
        Steal.StealRadius = 60
    end
end
function YoutSetStealRadius(v)
    v = tonumber(v)
    if not v or v <= 0 then return end
    YoutStealCFG.STEAL_RANGE = v
    Steal.StealRadius = v
end
function YoutSetStealDuration(v)
    v = tonumber(v)
    if not v or v < 0.1 then return end
    Steal.StealDuration = v
end
function YoutIsAntiBatOn() return antiBatEnabled == true end
YoutOUTFITS = OUTFITS
function YoutGetOutfitCount() return #OUTFITS end
function YoutGetOutfitIndex() return currentOutfitIndex end
function YoutSetOutfitIndex(i)
    if type(i) ~= "number" then return end
    if i < 1 then i = #OUTFITS elseif i > #OUTFITS then i = 1 end
    currentOutfitIndex = i
    pcall(applyOutfitByIndex, i)
end
function YoutGetOutfitLabel(i)
    local cfg = OUTFITS[i or currentOutfitIndex]
    return cfg and cfg.label or "OFF"
end
function YoutBindOutfitLabel(lbl) outfitSelectorLabel = lbl end
end
-- route the hub's Auto Steal toggle at the ported V1/V2 engine
startAutoSteal = function()
    autoStealEnabled = true
    if Steal then Steal.AutoStealEnabled = true end
    YoutStartAutoSteal()
end
stopAutoSteal = function()
    autoStealEnabled = false
    if Steal then Steal.AutoStealEnabled = false end
    YoutStopAutoSteal()
end
AceAutoStealSync = function() if autoStealEnabled then startAutoSteal() else stopAutoSteal() end end
-- ================= END YOUT MERGE =================

local function resolveBgId(key)
    if not key or key == "" or key == "None" then return "" end
    if BG_RESOLVED[key] and BG_RESOLVED[key] ~= "" then return BG_RESOLVED[key] end
    if type(key) == "string" then
        if key:find("rbxasset", 1, true) or key:find("rbxthumb", 1, true) then
            return key
        end
        if key:find("http", 1, true) then
            local gca = getcustomasset or getsynasset or nil
            local wf = writefile or (syn and syn.writefile) or nil
            local rf = isfile or (syn and syn.isfile) or nil
            local hg = (game and game.HttpGet and function(u) return game:HttpGet(u) end) or httpget or nil
            if gca and wf then
                local hash = key:match("([^/]+)$") or "bg_custom.png"
                local fileName = "PrimeVS_" .. hash
                local exists = false
                if rf then pcall(function() exists = rf(fileName) end) end
                if not exists and hg then
                    pcall(function()
                        local data = hg(key)
                        if data and #data > 0 then
                            wf(fileName, data)
                            exists = true
                        end
                    end)
                end
                local ok, asset = pcall(gca, fileName)
                if ok and asset then
                    BG_RESOLVED[key] = asset
                    return asset
                end
            end
            return key
        end
    end
    return BG_RESOLVED[key] or ""
end local currentThemeName = "WHITE"; S.currentThemeName = currentThemeName; S.themeColor = Color3.fromRGB(245, 245, 247); local currentBgId = "MayyBg3"; S.currentBgId = currentBgId; S.bgIntensity = S.bgIntensity or 0.85 local bgAsset, bgVeil local themeAccentStrokes = {}; local themeAccentFrames = {} local function applyBackground(imageId, skipSave)
if type(imageId) == "string" and imageId:find("kastor-box", 1, true) then imageId = "MayyBg3" end currentBgId = imageId or ""; S.currentBgId = currentBgId; local resolved = resolveBgId(currentBgId) pcall(function() if _G.__BHubBg then _G.__BHubBg.set(resolved) end end) if bgAsset then if resolved == "" then bgAsset.Image = ""; bgAsset.ImageTransparency = 1 if bgVeil then bgVeil.BackgroundTransparency = 0.55 end else bgAsset.Image = resolved; bgAsset.ImageTransparency = 1 - (S.bgIntensity or 0.58); bgAsset.ImageColor3 = Color3.new(1, 1, 1) if bgVeil then bgVeil.BackgroundTransparency = 0.32 end end bgAsset.ZIndex = 0; bgAsset.Visible = true end if not skipSave then pcall(function() if F and F.saveConfig then F.saveConfig() end end) end end
_G._VersincApplyBackground = function(imageId, skipSave) applyBackground(imageId, skipSave) end local function applyThemeColor(col, name) if name then currentThemeName = name; S.currentThemeName = name end S.themeColor = col pcall(function() if K7 and K7.updateHeadIndicatorTheme then K7.updateHeadIndicatorTheme() end end) COLORS.stroke = col COLORS.accent = col; COLORS.on = col; COLORS.accentStrong = col; COLORS.strokeSoft = Color3.new(col.R * 0.45 + 0.12, col.G * 0.45 + 0.12, col.B * 0.45 + 0.12) for _, s in ipairs(themeAccentStrokes) do
if s and s.Parent then pcall(function() s.Color = col end) end end if S._mainTryhardBorder and S._mainTryhardBorder.Parent then pcall(function() S._mainTryhardBorder.Color = col end) end if main then for _, d in ipairs(main:GetDescendants()) do if d:IsA("UIStroke") then if d:GetAttribute("ThemeAccent") or d:GetAttribute("ThemeStroke") then d.Color = col end elseif d:IsA("TextLabel") then if d.Name == "ActiveCheck" then d.TextColor3 = col end elseif d:IsA("TextButton") then local isHubBtn = d:GetAttribute("ThemeButton") or d.Name == "KeybindButton" or d.Name:find("Btn") or d.Name:find("Button") or d.Name == "PickerPrev" or d.Name == "PickerNext" or d.Name == "PickerValue"
if isHubBtn and d.BackgroundTransparency < 1 then d.BackgroundColor3 = col; d.BackgroundTransparency = math.max(d.BackgroundTransparency, 0.5); local st = d:FindFirstChildOfClass("UIStroke") if st then st.Color = col end end elseif d:IsA("TextBox") then if d.BackgroundTransparency < 1 then local st = d:FindFirstChildOfClass("UIStroke") if st then st.Color = col end end elseif d:IsA("Frame") then if d:GetAttribute("ThemePillOn") then d.BackgroundColor3 = col; d.BackgroundTransparency = 0.22 elseif d:GetAttribute("OptionActive") then d.BackgroundColor3 = COLORS.row:Lerp(col, 0.48); d.BackgroundTransparency = 0.04; local st = d:FindFirstChildOfClass("UIStroke"); if st then st.Color = col end elseif d.Name == "ActiveMarker" then d.BackgroundColor3 = col end end end end pcall(function() if _G._VersincApplyMobileTheme then _G._VersincApplyMobileTheme(col) end
end) pcall(function() if PlayerESP and PlayerESP.playerData then for _, d in pairs(PlayerESP.playerData) do if d.highlight then d.highlight.FillColor = col; d.highlight.OutlineColor = col end if d.billboard then local lbl = d.billboard:FindFirstChildWhichIsA("TextLabel") if lbl then lbl.TextColor3 = col end end end end if TracerESP and TracerESP.drawings then for _, d in pairs(TracerESP.drawings) do if d.line then d.line.BackgroundColor3 = col end end end local legacy = workspace:FindFirstChild("VersincTracers") if legacy then for _, ch in ipairs(legacy:GetDescendants()) do
if ch:IsA("Beam") then ch.Color = ColorSequence.new(col) end end end end) if progressFill and progressFill.Parent then progressFill.BackgroundColor3 = col end if S.refreshAimbotMode then S.refreshAimbotMode() end end _G._VersincApplyTheme = function(themeName) for _, preset in ipairs(THEME_PRESETS) do if preset.name == themeName then applyThemeColor(preset.color, preset.name) return end end end local function corner(parent, radius) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, radius or 8); c.Parent = parent return c end local function stroke(parent, color, thickness, transparency)
local s = Instance.new("UIStroke"); s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Color = color or COLORS.stroke; s.Thickness = thickness or 1; s.Transparency = transparency or 0.55; s.Parent = parent if color == nil or color == COLORS.stroke or color == COLORS.accent then s:SetAttribute("ThemeAccent", true); table.insert(themeAccentStrokes, s) end return s end for _,name in ipairs({"BHub","PrimeVSHub","CursedHub"}) do local old = game:GetService("CoreGui"):FindFirstChild(name) if old then old:Destroy() end local pg = LP:FindFirstChild("PlayerGui")
if pg then local o = pg:FindFirstChild(name); if o then o:Destroy() end end end local gui = Instance.new("ScreenGui"); gui.Name = "BHub"; gui.ResetOnSpawn = false; gui.DisplayOrder = 10; gui.IgnoreGuiInset = true; gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling pcall(function() if type(syn) == "table" and type(syn.protect_gui) == "function" then syn.protect_gui(gui) elseif type(protect_gui) == "function" then protect_gui(gui) elseif type(protectgui) == "function" then protectgui(gui) end end) local parented = false pcall(function() if type(gethui) == "function" then
gui.Parent = gethui(); parented = gui.Parent ~= nil end end) if not parented then pcall(function() local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 8) if pg then gui.Parent = pg; parented = gui.Parent ~= nil end end) end if not parented then pcall(function() gui.Parent = game:GetService("CoreGui") parented = gui.Parent ~= nil end) end if not parented then warn("[BHUB DUELS] Failed to parent ScreenGui") end
local FULL_SIZE = UDim2.new(0, 330, 0, 500); local MOBILE_MODE = false; pcall(function() MOBILE_MODE = UIS.TouchEnabled and not UIS.KeyboardEnabled end); local cam = workspace.CurrentCamera; local vp = cam and cam.ViewportSize or Vector2.new(1280, 720); if vp.X < 700 or vp.Y < 500 then MOBILE_MODE = true end; local main = Instance.new("Frame"); main.Name = "Main"; main.AnchorPoint = Vector2.new(0, 0); main.Size = FULL_SIZE; main.Position = UDim2.new(0, 8, 0, 8) do if MOBILE_MODE then
main.AnchorPoint = Vector2.new(0, 0); main.Position = UDim2.new(0, 8, 0, 8); local sc = Instance.new("UIScale"); sc.Name = "MobileHubScale"; sc.Scale = 1; sc.Parent = main end end main.BackgroundColor3 = COLORS.bg; main.BackgroundTransparency = 0; main.BorderSizePixel = 0; main.Active = true; main.ClipsDescendants = true; main.Parent = gui; corner(main, 18); local mainBorder = stroke(main, COLORS.stroke, 2.2, 0.15); mainBorder.Name = "TryhardBorder"; mainBorder:SetAttribute("ThemeAccent", true)
mainBorder:SetAttribute("TryhardBorder", true); S._mainTryhardBorder = mainBorder task.spawn(function() local t0 = tick() while main and main.Parent and mainBorder and mainBorder.Parent do local t = tick() - t0; local pulse = 0.5 + 0.5 * math.sin(t * 3.2); local pulse2 = 0.5 + 0.5 * math.sin(t * 5.1 + 1.2); local col = S.themeColor or COLORS.stroke; local boost = 0.12 * pulse2 pcall(function() mainBorder.Color = Color3.new( math.clamp(col.R + boost, 0, 1), math.clamp(col.G + boost, 0, 1), math.clamp(col.B + boost, 0, 1) ) mainBorder.Thickness = 1.6 + pulse * 1.8
mainBorder.Transparency = 0.08 + (1 - pulse) * 0.35 end) task.wait(0.03) end end) bgAsset = Instance.new("ImageLabel")
bgAsset.Name = "BackgroundAsset"; bgAsset.Size = UDim2.new(1, 0, 1, 0); bgAsset.BackgroundTransparency = 1; bgAsset.Image = ""; bgAsset.ImageTransparency = 1; bgAsset.ScaleType = Enum.ScaleType.Crop; bgAsset.ZIndex = 0; bgAsset.Parent = main; corner(bgAsset, 16); bgVeil = Instance.new("Frame"); bgVeil.Name = "BackgroundVeil"; bgVeil.Size = UDim2.new(1, 0, 1, 0); bgVeil.BackgroundColor3 = Color3.fromRGB(8, 8, 10); bgVeil.BackgroundTransparency = 0.55; bgVeil.BorderSizePixel = 0; bgVeil.ZIndex = 1; bgVeil.Parent = main; corner(bgVeil, 16); local guiScale = math.clamp((tonumber(S.uiScaleValue) or 100) / 100, 0.6, 1.6); local uiScaleObj = Instance.new("UIScale"); uiScaleObj.Scale = guiScale; uiScaleObj.Parent = main
local function applyProgressBarScale(n) S.progressBarScale = math.clamp(math.floor((tonumber(n) or 100) + 0.5), 50, 200); local pb = _G.__VersincProgressBarScaleObj if pb then pb.Scale = (S.progressBarScale / 100) end if _G.__VersincProgressBarSizeLbl then _G.__VersincProgressBarSizeLbl.Text = tostring(S.progressBarScale) .. "%" end end _G._VersincApplyProgressBarScale = applyProgressBarScale local function applyGuiScale(v) v = math.clamp(tonumber(v) or 1, 0.6, 1.6); guiScale = math.floor(v * 100 + 0.5) / 100; uiScaleObj.Scale = guiScale; S.uiScaleValue = math.floor(guiScale * 100 + 0.5)
pcall(function() if _G._VersincApplyProgressBarScale then _G._VersincApplyProgressBarScale(S.progressBarScale or 100) end end) if UI.guiScaleLbl then UI.guiScaleLbl.Text = string.format("%.0f%%", guiScale * 100) end pcall(F.saveConfig) return guiScale end _G._VersincApplyGuiScale = applyGuiScale _G._VersincGetGuiScale = function() return guiScale end local function _packPos(p) return { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset } end local function _unpackPos(t) if type(t) ~= "table" then return nil end
return UDim2.new(tonumber(t.xs) or 0, tonumber(t.xo) or 0, tonumber(t.ys) or 0, tonumber(t.yo) or 0) end _G._VersincSetHubPos = function(hub, mini) if main then if MOBILE_MODE then main.AnchorPoint = Vector2.new(0, 0); main.Position = UDim2.new(0, 8, 0, 8) else local a = _unpackPos(hub); if a then main.Position = a end end end local b = _unpackPos(mini); if b and _G.__VersincMiniBtn then _G.__VersincMiniBtn.Position = b end end do local dn, ds, sp, di = false main.InputBegan:Connect(function(i) if S.guiLocked == true then return end if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dn = true; ds = i.Position; sp = main.Position
i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then if dn then dn = false; S.hubPos = _packPos(main.Position) pcall(function() F.saveConfig(true) end) end end end) end end) main.InputChanged:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end end) UIS.InputChanged:Connect(function(i) if i == di and dn then if S.guiLocked == true then dn = false; return end main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + (i.Position.X - ds.X), sp.Y.Scale, sp.Y.Offset + (i.Position.Y - ds.Y))
end end) end local miniBtn = Instance.new("TextButton"); miniBtn.Name = "BHUBMini"; miniBtn.AutoButtonColor = false; miniBtn.Size = UDim2.new(0, 118, 0, 40); miniBtn.Position = UDim2.new(0, 20, 0, 70); miniBtn.BackgroundColor3 = Color3.fromRGB(8, 8, 12); miniBtn.BackgroundTransparency = 0; miniBtn.BorderSizePixel = 0; miniBtn.Text = ""; miniBtn.Visible = false; miniBtn.ZIndex = 20; miniBtn.ClipsDescendants = true; miniBtn.Parent = gui; corner(miniBtn, 12)
local miniBg = Instance.new("ImageLabel"); miniBg.Name = "MiniBg"; miniBg.BackgroundTransparency = 1; miniBg.BorderSizePixel = 0; miniBg.Size = UDim2.new(1, 0, 1, 0); miniBg.ScaleType = Enum.ScaleType.Crop; miniBg.ImageTransparency = 0.12; miniBg.ZIndex = 21; miniBg.Parent = miniBtn; corner(miniBg, 12)
pcall(function() if _G.__BHubBg then _G.__BHubBg.register(miniBg) end end)
local miniShade = Instance.new("Frame"); miniShade.Name = "MiniShade"; miniShade.BackgroundColor3 = Color3.fromRGB(0, 0, 0); miniShade.BackgroundTransparency = 0.55; miniShade.BorderSizePixel = 0; miniShade.Size = UDim2.new(1, 0, 1, 0); miniShade.ZIndex = 22; miniShade.Parent = miniBtn; corner(miniShade, 12)
local miniText = Instance.new("TextLabel"); miniText.Name = "MiniText"; miniText.BackgroundTransparency = 1; miniText.Size = UDim2.new(1, 0, 1, 0); miniText.Text = "BHUB DUELS"; miniText.TextScaled = true; miniText.TextColor3 = Color3.fromRGB(255, 255, 255); miniText.Font = Enum.Font.GothamBlack; miniText.TextSize = 24; miniText.TextXAlignment = Enum.TextXAlignment.Center; miniText.TextYAlignment = Enum.TextYAlignment.Center; miniText.TextStrokeTransparency = 0.35; miniText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); miniText.ZIndex = 23; miniText.Parent = miniBtn
local miniScale = Instance.new("UIScale", miniBtn); miniScale.Name = "MiniScale"; local miniHover = false
miniBtn.MouseEnter:Connect(function() miniHover = true TS:Create(miniScale, TweenInfo.new(0.16, Enum.EasingStyle.Quart), { Scale = 1.06 }):Play() end) miniBtn.MouseLeave:Connect(function() miniHover = false TS:Create(miniScale, TweenInfo.new(0.16, Enum.EasingStyle.Quart), { Scale = 1 }):Play() end) miniBtn.MouseButton1Down:Connect(function() TS:Create(miniScale, TweenInfo.new(0.07), { Scale = 0.94 }):Play() end) miniBtn.MouseButton1Up:Connect(function() TS:Create(miniScale, TweenInfo.new(0.14, Enum.EasingStyle.Back), { Scale = miniHover and 1.06 or 1 }):Play() end) _G.__VersincMiniBtn = miniBtn if type(S.miniPos) == "table" then pcall(function() miniBtn.Position = _unpackPos(S.miniPos) or miniBtn.Position end) end do local dn, ds, sp = false miniBtn.InputBegan:Connect(function(i) if S.guiLocked == true then return end
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dn = true; ds = i.Position; sp = miniBtn.Position i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End and dn then dn = false; S.miniPos = _packPos(miniBtn.Position) pcall(function() F.saveConfig(true) end) end end) end end) UIS.InputChanged:Connect(function(i) if dn and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then if S.guiLocked == true then dn = false; return end
miniBtn.Position = UDim2.new(sp.X.Scale, sp.X.Offset + (i.Position.X - ds.X), sp.Y.Scale, sp.Y.Offset + (i.Position.Y - ds.Y)) end end) end local mainUIScale = main:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", main) local function _targetScale() local v = (_G._VersincGetGuiScale and _G._VersincGetGuiScale()) or ((tonumber(S.uiScaleValue) or 100) / 100) return math.clamp(tonumber(v) or 1, 0.5, 1.5) end local _miniTok = 0 local function showGui() if not main then return end
main.Visible = true; main.BackgroundTransparency = 0; mainUIScale.Scale = _targetScale(); _miniTok = _miniTok + 1; local _tk = _miniTok TS:Create(miniScale, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.7 }):Play() task.delay(0.12, function() if _tk == _miniTok then miniBtn.Visible = false end end) pcall(function() local pg = LP:FindFirstChild("PlayerGui") local g = pg and pg:FindFirstChild("VersincMobileButtons") if g then g.Enabled = not (S.hideMobileButtons == true) end end) end local function hideGui() if not main then return end TS:Create(mainUIScale, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Scale = 0.85 }):Play()
_miniTok = _miniTok + 1; local _hk = _miniTok task.delay(0.2, function() if _hk ~= _miniTok then return end if main then main.Visible = false end if miniBtn then miniScale.Scale = 0.7; miniBtn.Visible = true TS:Create(miniScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play() end end) pcall(function() if F.applyMobileButtonsHidden then F.applyMobileButtonsHidden() end if F.applyMobileBtnVis then F.applyMobileBtnVis() end end) end miniBtn.MouseButton1Click:Connect(showGui); local hubTitle = Instance.new("TextLabel"); hubTitle.Name = "BHubTitle"; hubTitle.BackgroundTransparency = 1; hubTitle.Size = UDim2.new(1, -130, 0, 26); hubTitle.Position = UDim2.new(0, 14, 0, 12); hubTitle.Text = "BHUB DUELS"; hubTitle.TextColor3 = Color3.fromRGB(255, 0, 0); hubTitle.Font = Enum.Font.GothamBlack; hubTitle.TextSize = 15; hubTitle.TextXAlignment = Enum.TextXAlignment.Left; hubTitle.ZIndex = 7; hubTitle.Parent = main
local profileCard = Instance.new("Frame"); profileCard.Name = "UserProfileCard"; profileCard.Size = UDim2.new(1, -16, 0, 72); profileCard.Position = UDim2.new(0, 8, 0, 46); profileCard.BackgroundColor3 = Color3.fromRGB(12, 12, 15); profileCard.BackgroundTransparency = 0.12; profileCard.BorderSizePixel = 0; profileCard.ZIndex = 5; profileCard.Parent = main; corner(profileCard, 12); stroke(profileCard, COLORS.strokeSoft, 1.2, 0.25)
local avatarBg = Instance.new("Frame"); avatarBg.Name = "UserAvatarFrame"; avatarBg.Size = UDim2.new(0, 54, 0, 54); avatarBg.Position = UDim2.new(0, 10, 0.5, -27); avatarBg.BackgroundColor3 = Color3.fromRGB(22, 22, 24); avatarBg.BorderSizePixel = 0; avatarBg.ZIndex = 6; avatarBg.Parent = profileCard; corner(avatarBg, 10); stroke(avatarBg, COLORS.stroke, 1.4, 0.25)
local avatarImg = Instance.new("ImageLabel"); avatarImg.Name = "UserAvatar"; avatarImg.Size = UDim2.new(1, -4, 1, -4); avatarImg.Position = UDim2.new(0, 2, 0, 2); avatarImg.BackgroundTransparency = 1; avatarImg.Image = ""; avatarImg.ScaleType = Enum.ScaleType.Crop; avatarImg.ZIndex = 7; avatarImg.Parent = avatarBg; corner(avatarImg, 8)
task.spawn(function() local ok, thumb = pcall(function() return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end); if ok and thumb and avatarImg.Parent then avatarImg.Image = thumb end end)
LP.CharacterAdded:Connect(function() task.spawn(function() local ok, thumb = pcall(function() return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end); if ok and thumb and avatarImg.Parent then avatarImg.Image = thumb end end) end)
local displayName = Instance.new("TextLabel"); displayName.Name = "UserDisplayName"; displayName.BackgroundTransparency = 1; displayName.Size = UDim2.new(1, -88, 0, 25); displayName.Position = UDim2.new(0, 78, 0, 15); displayName.Text = tostring(LP.DisplayName or LP.Name); displayName.TextColor3 = COLORS.white; displayName.Font = Enum.Font.GothamBold; displayName.TextSize = 15; displayName.TextXAlignment = Enum.TextXAlignment.Left; displayName.TextTruncate = Enum.TextTruncate.AtEnd; displayName.ZIndex = 7; displayName.Parent = profileCard
local userName = Instance.new("TextLabel"); userName.Name = "UserName"; userName.BackgroundTransparency = 1; userName.Size = UDim2.new(1, -88, 0, 20); userName.Position = UDim2.new(0, 78, 0, 39); userName.Text = "@" .. tostring(LP.Name); userName.TextColor3 = COLORS.textDim; userName.Font = Enum.Font.GothamMedium; userName.TextSize = 12; userName.TextXAlignment = Enum.TextXAlignment.Left; userName.TextTruncate = Enum.TextTruncate.AtEnd; userName.ZIndex = 7; userName.Parent = profileCard
local statsLbl = Instance.new("TextLabel"); statsLbl.Name = "FpsPingStats"; statsLbl.BackgroundTransparency = 1; statsLbl.Size = UDim2.new(0, 108, 0, 24); statsLbl.Position = UDim2.new(1, -196, 0, 12)
statsLbl.Text = "FPS --  ·  -- ms" statsLbl.TextColor3 = COLORS.textDim; statsLbl.Font = Enum.Font.GothamBold; statsLbl.TextSize = 11; statsLbl.TextXAlignment = Enum.TextXAlignment.Right; statsLbl.ZIndex = 7; statsLbl.Parent = main; UI.statsLbl = statsLbl task.spawn(function() local frames, last, smoothFps = 0, tick(), 0 local Stats = game:GetService("Stats") RunService.RenderStepped:Connect(function() frames = frames + 1 local now = tick() if now - last >= 0.35 then
local inst = frames / (now - last); smoothFps = (smoothFps == 0) and inst or (smoothFps * 0.6 + inst * 0.4); frames = 0; last = now; local fpsN = math.floor(smoothFps + 0.5); local pingN = 0 pcall(function() local item = Stats.Network.ServerStatsItem["Data Ping"] if item then local s = item:GetValueString(); pingN = tonumber((tostring(s):match("%d+") or "0")) or 0 end end) if pingN == 0 then pcall(function() pingN = math.floor((Stats.Network:FindFirstChild("ServerStatsItem") and 0) or 0) end) end if pingN == 0 then pcall(function() if LP.GetNetworkPing then
pingN = math.floor(LP:GetNetworkPing() * 1000 + 0.5) end end) end local fpsCol = fpsN >= 55 and "g" or (fpsN >= 30 and "w" or "r") if statsLbl and statsLbl.Parent then statsLbl.Text = string.format("FPS %d  ·  %d ms", fpsN, pingN) if fpsN >= 55 and pingN < 120 then statsLbl.TextColor3 = Color3.fromRGB(100, 220, 160) elseif fpsN < 30 or pingN > 200 then statsLbl.TextColor3 = Color3.fromRGB(255, 110, 120) else statsLbl.TextColor3 = COLORS.textDim end end end end) end) local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 26, 0, 26); closeBtn.Position = UDim2.new(1, -38, 0, 18); closeBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 24); closeBtn.BackgroundTransparency = 0.15; closeBtn.Text = "-"; closeBtn.TextColor3 = COLORS.accent; closeBtn.Font = Enum.Font.GothamBlack; closeBtn.TextSize = 16; closeBtn.BorderSizePixel = 0; closeBtn.ZIndex = 8; closeBtn.Parent = main; corner(closeBtn, 7)
stroke(closeBtn, COLORS.strokeSoft, 1, 0.45); closeBtn.MouseButton1Click:Connect(hideGui); local headerDiv = Instance.new("Frame"); headerDiv.Size = UDim2.new(1, -32, 0, 1); headerDiv.Position = UDim2.new(0, 16, 0, 124); headerDiv.BackgroundColor3 = COLORS.stroke
headerDiv.BackgroundTransparency = 0.55; headerDiv.BorderSizePixel = 0; headerDiv.ZIndex = 5; headerDiv.Parent = main; local pages = {}; local pageHolder = Instance.new("Frame"); pageHolder.Size = UDim2.new(1, -82, 1, -192); pageHolder.Position = UDim2.new(0, 74, 0, 176); pageHolder.BackgroundTransparency = 1; pageHolder.ClipsDescendants = true; pageHolder.ZIndex = 3; pageHolder.Parent = main local function makePage(name)
local sf = Instance.new("ScrollingFrame"); sf.Name = name; sf.Size = UDim2.new(1, 0, 1, 0); sf.BackgroundTransparency = 1; sf.BorderSizePixel = 0; sf.ScrollBarThickness = 3; sf.ScrollBarImageColor3 = COLORS.accent; sf.CanvasSize = UDim2.new(0, 0, 0, 0); sf.AutomaticCanvasSize = Enum.AutomaticSize.Y; sf.Visible = false; sf.ZIndex = 3; sf.Parent = pageHolder; local ll = Instance.new("UIListLayout", sf); ll.SortOrder = Enum.SortOrder.LayoutOrder; ll.Padding = UDim.new(0, 4); local pad = Instance.new("UIPadding", sf); pad.PaddingTop = UDim.new(0, 4); pad.PaddingBottom = UDim.new(0, 10); pad.PaddingLeft = UDim.new(0, 2); pad.PaddingRight = UDim.new(0, 6); pages[name] = sf
return sf end
local pageMOVE = makePage("MOVEMENT"); local pageTOOLS = makePage("COMBAT"); local pageVIEW = makePage("VISUALS"); local pageSYS = makePage("SETTINGS"); local pageKEYS = makePage("KEYBINDS"); local pageSKINS = makePage("SKINS"); local Tabs = Instance.new("Frame"); Tabs.Name = "Tabs"; Tabs.BackgroundTransparency = 1; Tabs.BorderSizePixel = 0; Tabs.AnchorPoint = Vector2.new(0, 0); Tabs.Position = UDim2.new(0, 8, 0, 132); Tabs.Size = UDim2.new(0, 60, 1, -144); Tabs.ZIndex = 5; Tabs.Parent = main
local tabPad = Instance.new("UIPadding"); tabPad.PaddingTop = UDim.new(0, 3); tabPad.PaddingBottom = UDim.new(0, 3); tabPad.PaddingLeft = UDim.new(0, 1); tabPad.PaddingRight = UDim.new(0, 1); tabPad.Parent = Tabs
local TabLayout = Instance.new("UIListLayout"); TabLayout.FillDirection = Enum.FillDirection.Vertical; TabLayout.Padding = UDim.new(0, 5); TabLayout.SortOrder = Enum.SortOrder.LayoutOrder; TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center; TabLayout.VerticalAlignment = Enum.VerticalAlignment.Top; TabLayout.Parent = Tabs
local tabNames = {"MOVEMENT", "COMBAT", "VISUALS", "SKINS", "SETTINGS", "KEYBINDS"}; local tabDisplay = {MOVEMENT = "MAIN", COMBAT = "COMBAT", VISUALS = "VISUAL", SETTINGS = "SYSTEM", KEYBINDS = "KEYBINDS", SKINS = "SKINS"} for k, v in pairs(tabDisplay) do tabDisplay[k] = TT(v) end; local tabButtons = {}; local activeTab = "MOVEMENT"
local function setTab(name) activeTab = name for n, pg in pairs(pages) do pg.Visible = (n == name) end for n, btn in pairs(tabButtons) do local on = (n == name); btn.BackgroundColor3 = on and COLORS.row2 or COLORS.row; btn.BackgroundTransparency = on and 0.05 or 0.28; btn.TextColor3 = on and COLORS.white or COLORS.textDim; local st = btn:FindFirstChildOfClass("UIStroke") if st then st.Color = on and COLORS.strokeSoft or COLORS.strokeSoft; st.Transparency = on and 0.25 or 0.65 end end end
for i, name in ipairs(tabNames) do
 local btn = Instance.new("TextButton"); btn.Name = name; btn.Size = UDim2.new(1, 0, 0, 38); btn.BackgroundColor3 = COLORS.row; btn.BackgroundTransparency = 0.28; btn.BorderSizePixel = 0; btn.Text = tabDisplay[name]; btn.TextColor3 = COLORS.textDim; btn.Font = Enum.Font.GothamBold; btn.TextSize = 9; btn.AutoButtonColor = false; btn.LayoutOrder = i; btn.ZIndex = 6; btn.Parent = Tabs; corner(btn, 8); stroke(btn, COLORS.strokeSoft, 1, 0.65); btn.MouseButton1Click:Connect(function() setTab(name) end); tabButtons[name] = btn
end
setTab("MOVEMENT"); local lo = 0
local function LO() lo = lo + 1; return lo end local function section(parent, text) local f = Instance.new("Frame", parent); f.Size = UDim2.new(1, 0, 0, 22); f.BackgroundTransparency = 1; f.LayoutOrder = LO(); local l = Instance.new("TextLabel", f); l.Size = UDim2.new(1, -4, 1, 0); l.Position = UDim2.new(0, 4, 0, 0); l.BackgroundTransparency = 1; l.Text = TT(text:upper()); l.TextColor3 = COLORS.accentStrong; l.Font = Enum.Font.GothamBlack; l.TextSize = 11; l.TextXAlignment = Enum.TextXAlignment.Left return f end local function mkRow(parent, h)
local f = Instance.new("Frame", parent); f.Size = UDim2.new(1, 0, 0, h or 34); f.BackgroundColor3 = COLORS.row; f.BackgroundTransparency = 0.35; f.BorderSizePixel = 0; f.LayoutOrder = LO(); corner(f, 10); stroke(f, COLORS.stroke, 1, 0.82) f.MouseEnter:Connect(function() TS:Create(f, TweenInfo.new(0.12), {BackgroundTransparency = 0.08, BackgroundColor3 = COLORS.row2}):Play() end) f.MouseLeave:Connect(function() TS:Create(f, TweenInfo.new(0.12), {BackgroundTransparency = f:GetAttribute("OptionActive") and 0.04 or 0.22, BackgroundColor3 = f:GetAttribute("OptionActive") and COLORS.row:Lerp(S.themeColor or COLORS.accentStrong, 0.48) or COLORS.row}):Play() end) return f end local function mkLabel(row, txt)
local l = Instance.new("TextLabel", row); l.Size = UDim2.new(0.58, 0, 1, 0); l.Position = UDim2.new(0, 12, 0, 0); l.BackgroundTransparency = 1; l.Text = TT(txt); l.TextColor3 = COLORS.white; l.Font = Enum.Font.GothamBold; l.TextSize = 12; l.TextXAlignment = Enum.TextXAlignment.Left return l end local function mkPill(row, offset)
 local track = Instance.new("Frame", row); track.Name = "ToggleTrack"; track.Size = UDim2.new(0, 62, 0, 28); track.Position = UDim2.new(1, -70, 0.5, -14); track.BackgroundColor3 = Color3.fromRGB(58, 58, 62); track.BackgroundTransparency = 0.05; track.BorderSizePixel = 0; track.ZIndex = 7; corner(track, 7); stroke(track, COLORS.strokeSoft, 1, 0.55)
 local knob = Instance.new("Frame", track); knob.Name = "ToggleKnob"; knob.Size = UDim2.new(0, 22, 0, 22); knob.Position = UDim2.new(0, 3, 0.5, -11); knob.BackgroundColor3 = Color3.fromRGB(170, 170, 175); knob.BorderSizePixel = 0; knob.ZIndex = 8; corner(knob, 5)
 return track, knob
end
local function animPill(track, knob, on)
 if not track or not track.Parent or not knob then return end
 local targetPos = on and UDim2.new(1, -25, 0.5, -11) or UDim2.new(0, 3, 0.5, -11)
 TS:Create(knob, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = targetPos, BackgroundColor3 = on and Color3.fromRGB(245, 245, 245) or Color3.fromRGB(170, 170, 175)}):Play()
 track.BackgroundColor3 = on and (S.themeColor or COLORS.accentStrong) or Color3.fromRGB(58, 58, 62)
 local row = track.Parent
 if row then
  row:SetAttribute("OptionActive", on == true)
  row.BackgroundColor3 = on and COLORS.row:Lerp(S.themeColor or COLORS.accentStrong, 0.18) or COLORS.row
  row.BackgroundTransparency = on and 0.08 or 0.22
  local border = row:FindFirstChildOfClass("UIStroke")
  if border then border.Color = on and (S.themeColor or COLORS.accentStrong) or COLORS.stroke; border.Transparency = on and 0.35 or 0.82 end
 end
end local function mkToggle(parent, txt, cb) local row = mkRow(parent, 34); mkLabel(row, txt); local pill, dot = mkPill(row, 52); local on = false local function sv(s) on = s; animPill(pill, dot, s) end
local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 6 clk.Activated:Connect(function() if S._anyKeyListening then return end on = not on; sv(on); if cb then cb(on) end pcall(F.saveConfig) end) return sv end local function mkBox(parent, default, w, xOff, cb)
local tb = Instance.new("TextBox", parent); tb.Size = UDim2.new(0, w or 54, 0, 24); tb.Position = UDim2.new(1, -(xOff or 62), 0.5, -12); tb.BackgroundColor3 = Color3.fromRGB(18, 18, 20); tb.BackgroundTransparency = 0.15; tb.BorderSizePixel = 0; tb.Text = tostring(default); tb.TextColor3 = COLORS.white; tb.Font = Enum.Font.GothamBold; tb.TextSize = 12; tb.ClearTextOnFocus = false; tb.ZIndex = 7; corner(tb, 8); local bs = stroke(tb, COLORS.stroke, 1, 0.78) tb.Focused:Connect(function() TS:Create(bs, TweenInfo.new(0.12), {Color = COLORS.accent}):Play() end) tb.FocusLost:Connect(function()
TS:Create(bs, TweenInfo.new(0.12), {Color = COLORS.strokeSoft}):Play() if cb then local n = tonumber(tb.Text); if n then cb(n) else tb.Text = tostring(default) end end pcall(F.saveConfig) end) return tb end local GAMEPAD_KEYS = { [Enum.KeyCode.ButtonA]=true,[Enum.KeyCode.ButtonB]=true,[Enum.KeyCode.ButtonX]=true,[Enum.KeyCode.ButtonY]=true, [Enum.KeyCode.ButtonL1]=true,[Enum.KeyCode.ButtonR1]=true,[Enum.KeyCode.ButtonL2]=true,[Enum.KeyCode.ButtonR2]=true, [Enum.KeyCode.ButtonL3]=true,[Enum.KeyCode.ButtonR3]=true,[Enum.KeyCode.ButtonStart]=true,[Enum.KeyCode.ButtonSelect]=true,
[Enum.KeyCode.DPadUp]=true,[Enum.KeyCode.DPadDown]=true,[Enum.KeyCode.DPadLeft]=true,[Enum.KeyCode.DPadRight]=true } local function isGamepadInput(inp) return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad") ~= nil end local function isBindableInput(inp) if not inp or inp.KeyCode == Enum.KeyCode.Unknown then return false end if inp.UserInputType == Enum.UserInputType.Keyboard then return true end return isGamepadInput(inp) and GAMEPAD_KEYS[inp.KeyCode] == true end local function kbMatch(entry, kc) return kc and (kc == entry.kb or (entry.gp and kc == entry.gp)) end
local function mkKB(parent, kbEntry, cb) local btn = Instance.new("TextButton", parent); btn.Size = UDim2.new(0, 52, 0, 24); btn.Position = UDim2.new(1, -60, 0.5, -12); btn.BackgroundColor3 = S.themeColor or COLORS.accent or Color3.fromRGB(18, 18, 20); btn.BackgroundTransparency = 0.55; btn.BorderSizePixel = 0; btn:SetAttribute("ThemeButton", true) local function getLabel() return (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None" end
btn.Text = getLabel(); btn.TextColor3 = COLORS.white; btn.Font = Enum.Font.GothamBold; btn.TextSize = 10; btn.ZIndex = 7; corner(btn, 8) stroke(btn, S.themeColor or COLORS.stroke, 1, 0.55); local li, lc, pv, listenStart, cancelAt = false, nil, btn.Text, 0, 0 local function stopListen(restore) if not li then return end li = false; if lc then pcall(function() lc:Disconnect() end); lc = nil end; if restore then btn.Text = pv end; btn.TextColor3 = COLORS.white; if S._kbActiveStop == stopListen then S._kbActiveStop = nil end; S._anyKeyListening = false end btn.Activated:Connect(function() if li then stopListen(true); return end if tick() - cancelAt < 0.6 then return end if S._kbActiveStop then pcall(S._kbActiveStop, true) end pv = btn.Text; li = true; S._anyKeyListening = true; S._kbActiveStop = stopListen; listenStart = tick(); local myStart = listenStart; btn.Text = "..."; btn.TextColor3 = COLORS.accent task.delay(6, function() if li and listenStart == myStart then stopListen(true) end end) lc = UIS.InputBegan:Connect(function(inp)
if not li then return end if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.MouseButton2 or inp.UserInputType == Enum.UserInputType.Touch then if tick() - listenStart < 0.15 then return end cancelAt = tick(); stopListen(true); return end if inp.KeyCode == Enum.KeyCode.Escape then stopListen(true); return end local isGp = isGamepadInput(inp) if isGp and tick() - listenStart < 0.15 then return end if not isBindableInput(inp) then return end pv = inp.KeyCode.Name; btn.Text = pv; stopListen(false) if cb then cb(inp.KeyCode, isGp) end end) end) return btn end
local function mkToggleKB(parent, txt, kbEntry, onToggle, onKB) local row = mkRow(parent, 34); mkLabel(row, txt) if kbEntry then mkKB(row, kbEntry, function(k, isGp) if isGp then kbEntry.gp = k; kbEntry.kb = nil else kbEntry.kb = k; kbEntry.gp = nil end if onKB then onKB(k, isGp) end end) end local pill, dot = mkPill(row, kbEntry and 118 or 52); local on = false local function sv(s) on = s; animPill(pill, dot, s) end local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 6 clk.Activated:Connect(function()
if S._anyKeyListening then return end on = not on; sv(on); if onToggle then onToggle(on) end pcall(F.saveConfig) end) return sv end lo = 0; section(pageMOVE, "Auto Carry") do S.setAutoCarrySpeedVisual = mkToggle(pageMOVE, "Auto Carry", function(on) S.autoCarrySpeedEnabled = on if not on then pcall(F.disableAutoCarrySpeed) end F.saveConfig() end) end section(pageMOVE, "Speed") do local row = mkRow(pageMOVE, 34); mkLabel(row, "Normal Speed"); UI.normalBox = mkBox(row, NS, 54, 62, function(v) if v > 0 and v <= 500 then NS = v end; F.saveConfig() end) end
do local row = mkRow(pageMOVE, 34); mkLabel(row, "Carry Speed"); UI.carryBox = mkBox(row, CS, 54, 62, function(v) if v > 0 and v <= 500 then CS = v end; F.saveConfig() end) end do local row = mkRow(pageMOVE, 34); mkLabel(row, "Lagger Normal"); UI.laggerBox = mkBox(row, S.LAGGER_SPEED, 54, 62, function(v) if v > 0 and v <= 500 then S.LAGGER_SPEED = v end; F.saveConfig() end) end do local row = mkRow(pageMOVE, 34); mkLabel(row, "Lagger Carry"); UI.laggerCarryBox = mkBox(row, S.LAGGER_CARRY_SPEED, 54, 62, function(v) if v > 0 and v <= 500 then S.LAGGER_CARRY_SPEED = v end; F.saveConfig() end) end
do local row = mkRow(pageMOVE, 34); mkLabel(row, "Mode"); modeValLbl = Instance.new("TextLabel", row); modeValLbl.Size = UDim2.new(0, 100, 1, 0); modeValLbl.Position = UDim2.new(1, -110, 0, 0); modeValLbl.BackgroundTransparency = 1; modeValLbl.Text = "Normal"; modeValLbl.TextColor3 = COLORS.accentStrong; modeValLbl.Font = Enum.Font.GothamBlack; modeValLbl.TextSize = 12; modeValLbl.TextXAlignment = Enum.TextXAlignment.Right; local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 2
clk.Activated:Connect(function() if S._anyKeyListening then return end F.toggleCarryMode(); F.saveConfig() end) end section(pageMOVE, "Auto Play") do local sv = mkToggleKB(pageMOVE, "Auto Left", KB.AutoLeft, function(on) S.autoLeftEnabled = on if on then F.queueAutoLeftStart() else F.stopAutoLeft() end end, function(k, isGp) if isGp then KB.AutoLeft.gp = k; KB.AutoLeft.kb = nil else KB.AutoLeft.kb = k; KB.AutoLeft.gp = nil end; F.saveConfig() end) S.autoLeftSetVisual = sv end do local sv = mkToggleKB(pageMOVE, "Auto Right", KB.AutoRight, function(on) S.autoRightEnabled = on
if on then F.queueAutoRightStart() else F.stopAutoRight() end end, function(k, isGp) if isGp then KB.AutoRight.gp = k; KB.AutoRight.kb = nil else KB.AutoRight.kb = k; KB.AutoRight.gp = nil end; F.saveConfig() end) S.autoRightSetVisual = sv end section(pageMOVE, "Teleport") do local row = mkRow(pageMOVE, 34); mkLabel(row, "Drop Brainrot") mkKB(row, KB.DropBrainrot, function(k, isGp) if isGp then KB.DropBrainrot.gp = k; KB.DropBrainrot.kb = nil else KB.DropBrainrot.kb = k; KB.DropBrainrot.gp = nil end; F.saveConfig() end)
local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(0.55, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 2 clk.Activated:Connect(function() F.runDrop() end) end do local row = mkRow(pageMOVE, 34); mkLabel(row, "TP Down") mkKB(row, KB.TPFloor, function(k, isGp) if isGp then KB.TPFloor.gp = k; KB.TPFloor.kb = nil else KB.TPFloor.kb = k; KB.TPFloor.gp = nil end; F.saveConfig() end) local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(0.55, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 2
clk.Activated:Connect(function() F.runTPFloor() end) end do VS.setAutoTPVisual = mkToggle(pageMOVE, "Auto TP", function(on) S.autoTPEnabled = on if on then F.startAutoTP() else F.stopAutoTP() end F.saveConfig() end) end do local row = mkRow(pageMOVE, 34); mkLabel(row, "Auto TP Height") UI.autoTPHeightBox = mkBox(row, S.autoTPHeight, 54, 62, function(v) if v >= 0 and v <= 500 then S.autoTPHeight = v elseif UI.autoTPHeightBox then UI.autoTPHeightBox.Text = tostring(S.autoTPHeight) end F.saveConfig() end) end lo = 0; section(pageTOOLS, "Bat") do
local abRow = mkRow(pageTOOLS, 34); mkLabel(abRow, "Auto Bat") mkKB(abRow, KB.AutoBat, function(k, isGp) if isGp then KB.AutoBat.gp = k; KB.AutoBat.kb = nil else KB.AutoBat.kb = k; KB.AutoBat.gp = nil end F.saveConfig() end) local abPill, abDot = mkPill(abRow, 118) local abOn = false local function svAutoBat(s) abOn = s; animPill(abPill, abDot, s) end S.autoBatSetVisual = svAutoBat; local abClk = Instance.new("TextButton", abRow); abClk.Size = UDim2.new(1, 0, 1, 0); abClk.BackgroundTransparency = 1; abClk.Text = ""; abClk.ZIndex = 6 abClk.Activated:Connect(function()
if S._anyKeyListening then return end abOn = not abOn; svAutoBat(abOn) if abOn then F.queueAutoBatStart() else S.autoBatEnabled = false; S.disableAutoBat() end F.saveConfig() end) end VS.setMirrorTPVisual = mkToggle(pageTOOLS, "Mirror TP Down", function(on) F.setMirrorTPDown(on) F.saveConfig() end) do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Aimbot"); local marker, check = mkPill(row, 52); local abOn = false
local function svAim(on) abOn = on == true; animPill(marker, check, abOn) end
VS.setAimbotVisual = svAim; VS.setAimbotV2Visual = svAim; VS.setAntiBatBypassVisual = function() end
local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 6
clk.Activated:Connect(function() if S._anyKeyListening then return end; setAimbotState(not (aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true))); F.saveConfig() end)
local modeRow = mkRow(pageTOOLS, 34); mkLabel(modeRow, "Aimbot Mode")
local choices = {}
for mode = 1, 2 do
 local choice = Instance.new("TextButton", modeRow); choice.Name = "AimbotModeV" .. mode; choice.Size = UDim2.new(0, 46, 0, 24); choice.Position = UDim2.new(1, mode == 1 and -102 or -50, 0.5, -12); choice.BackgroundColor3 = COLORS.row; choice.BorderSizePixel = 0; choice.Text = "V" .. mode; choice.TextSize = 11; choice.Font = Enum.Font.GothamBold; choice.ZIndex = 7; corner(choice, 5)
 choices[mode] = choice
 choice.Activated:Connect(function() if F.setAimbotMode then F.setAimbotMode(mode) end end)
end
S.refreshAimbotMode = function()
 for mode, choice in ipairs(choices) do
  local selected = (S.aimbotMode or 1) == mode
  choice.BackgroundColor3 = selected and (S.themeColor or COLORS.accentStrong) or COLORS.row
  choice.TextColor3 = selected and COLORS.off or COLORS.white
  choice.Text = selected and ("✓ V" .. mode) or ("V" .. mode)
 end
end
S.aimbotV2SetVisual = function(on) svAim(on or aimbotEnabled) end
S.refreshAimbotMode()
end do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Bat V2") mkKB(row, KB.BatV2, function(k, isGp) if isGp then KB.BatV2.gp = k; KB.BatV2.kb = nil else KB.BatV2.kb = k; KB.BatV2.gp = nil end F.saveConfig() end) local pill, dot = mkPill(row, 118) local bv2On = false local function svBatV2(s) bv2On = s; animPill(pill, dot, s) end S.batV2SetVisual = svBatV2; local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, -66, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 6 clk.Activated:Connect(function() if S._anyKeyListening then return end
if F.safeModeTryStart and not F.safeModeTryStart() then return end if F.toggleAimbotBatV2 then F.toggleAimbotBatV2() end if F.isAimbotBatV2On then bv2On = F.isAimbotBatV2On(); svBatV2(bv2On) end end) end VS.setAutoSwingVisual = mkToggle(pageTOOLS, "Auto Swing", function(on) S.autoSwingEnabled = on F.saveConfig() end) if VS.setAutoSwingVisual then VS.setAutoSwingVisual(S.autoSwingEnabled) end do
VS.setBatCounterVisual = mkToggle(pageTOOLS, "Bat Counter", function(on) S.batCounterEnabled = on if on then S.startBatCounter() else S.stopBatCounter() end F.saveConfig() end) end do
local expanded = false; local headerH, bodyH = 34, 76; local wrap = Instance.new("Frame", pageTOOLS); wrap.Size = UDim2.new(1, 0, 0, headerH); wrap.BackgroundTransparency = 1; wrap.ClipsDescendants = true; wrap.LayoutOrder = LO(); local header = Instance.new("Frame", wrap); header.Size = UDim2.new(1, 0, 0, headerH); header.BackgroundColor3 = COLORS.row; header.BorderSizePixel = 0; corner(header, 9); stroke(header, COLORS.strokeSoft, 1, 0.55) header.MouseEnter:Connect(function() TS:Create(header, TweenInfo.new(0.1), {BackgroundColor3 = COLORS.row2}):Play() end)
header.MouseLeave:Connect(function() TS:Create(header, TweenInfo.new(0.1), {BackgroundColor3 = COLORS.row}):Play() end) local arrow = Instance.new("TextLabel", header)
arrow.Size = UDim2.new(0, 22, 1, 0); arrow.Position = UDim2.new(0, 8, 0, 0); arrow.BackgroundTransparency = 1; arrow.Text = "▶"; arrow.TextColor3 = COLORS.accentStrong; arrow.Font = Enum.Font.GothamBold; arrow.TextSize = 11; arrow.TextXAlignment = Enum.TextXAlignment.Left; local titleLbl = Instance.new("TextLabel", header); titleLbl.Size = UDim2.new(0.5, 0, 1, 0); titleLbl.Position = UDim2.new(0, 28, 0, 0); titleLbl.BackgroundTransparency = 1; titleLbl.Text = "TP Bat"; titleLbl.TextColor3 = COLORS.white; titleLbl.Font = Enum.Font.GothamBold; titleLbl.TextSize = 12; titleLbl.TextXAlignment = Enum.TextXAlignment.Left; local modeHint = Instance.new("TextLabel", header); modeHint.Size = UDim2.new(0, 48, 0, 18); modeHint.Position = UDim2.new(1, -110, 0.5, -9); modeHint.BackgroundColor3 = Color3.fromRGB(18, 18, 20); modeHint.Text = ""; modeHint.Visible = false; modeHint.TextColor3 = COLORS.accentStrong; modeHint.Font = Enum.Font.GothamBold; modeHint.TextSize = 10; modeHint.BorderSizePixel = 0; corner(modeHint, 5); local pill, dot = mkPill(header, 52); local tpOn = false
local function svTP(s) tpOn = s; animPill(pill, dot, s) end VS.setTPBatVisual = svTP; local pillClk = Instance.new("TextButton", pill); pillClk.Size = UDim2.new(1, 0, 1, 0); pillClk.BackgroundTransparency = 1; pillClk.Text = ""; pillClk.ZIndex = 6 pillClk.Activated:Connect(function() if S._anyKeyListening then return end tpOn = not tpOn; svTP(tpOn); setTPBatState(tpOn); F.saveConfig() end) local body = Instance.new("Frame", wrap)
body.Size = UDim2.new(1, 0, 0, bodyH); body.Position = UDim2.new(0, 0, 0, headerH); body.BackgroundTransparency = 1; body.Visible = false; local kbRow = Instance.new("Frame", body); kbRow.Size = UDim2.new(1, 0, 0, 32); kbRow.Position = UDim2.new(0, 0, 0, 4); kbRow.BackgroundColor3 = COLORS.row2; kbRow.BorderSizePixel = 0; corner(kbRow, 8); stroke(kbRow, COLORS.strokeSoft, 1, 0.6); local kbLbl = Instance.new("TextLabel", kbRow); kbLbl.Size = UDim2.new(0.5, 0, 1, 0); kbLbl.Position = UDim2.new(0, 12, 0, 0); kbLbl.BackgroundTransparency = 1; kbLbl.Text = "Keybind"; kbLbl.TextColor3 = COLORS.textDim; kbLbl.Font = Enum.Font.GothamBold; kbLbl.TextSize = 11; kbLbl.TextXAlignment = Enum.TextXAlignment.Left
mkKB(kbRow, KB.TPBat, function(k, isGp) if isGp then KB.TPBat.gp = k; KB.TPBat.kb = nil; TP_BAT_CONTROLLER = k else KB.TPBat.kb = k; KB.TPBat.gp = nil; TP_BAT_KEY = k end F.saveConfig() end) local modeRow = Instance.new("Frame", body)
modeRow.Size = UDim2.new(1, 0, 0, 32); modeRow.Position = UDim2.new(0, 0, 0, 38); modeRow.BackgroundColor3 = COLORS.row2; modeRow.BorderSizePixel = 0; corner(modeRow, 8); stroke(modeRow, COLORS.strokeSoft, 1, 0.6); local modeTitle = Instance.new("TextLabel", modeRow); modeTitle.Size = UDim2.new(0.4, 0, 1, 0); modeTitle.Position = UDim2.new(0, 12, 0, 0); modeTitle.BackgroundTransparency = 1; modeTitle.Text = "Mode"; modeTitle.TextColor3 = COLORS.textDim; modeTitle.Font = Enum.Font.GothamBold; modeTitle.TextSize = 11; modeTitle.TextXAlignment = Enum.TextXAlignment.Left; tpBatModeLbl = Instance.new("TextButton", modeRow); tpBatModeLbl.Size = UDim2.new(0, 78, 0, 22); tpBatModeLbl.Position = UDim2.new(1, -90, 0.5, -11); tpBatModeLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 20); tpBatModeLbl.BorderSizePixel = 0; tpBatModeLbl.Text = "V1"; tpBatModeLbl.TextColor3 = COLORS.white; tpBatModeLbl.Font = Enum.Font.GothamBold; tpBatModeLbl.TextSize = 11; tpBatModeLbl.ZIndex = 6; tpBatModeLbl.AutoButtonColor = true; corner(tpBatModeLbl, 7); stroke(tpBatModeLbl, COLORS.stroke, 1, 0.55)
tpBatModeLbl.MouseButton1Click:Connect(function() tpBatMode = 1 tpBatModeLbl.Text = "V1" if modeHint then modeHint.Text = "V1"; modeHint.Visible = true end end) modeRow.Visible = true if modeHint then modeHint.Text = tpBatModeLbl.Text; modeHint.Visible = true end bodyH = 76 local function setExpanded(on) expanded = on; arrow.Text = on and "▼" or "▶"; body.Visible = on
TS:Create(wrap, TweenInfo.new(0.18, Enum.EasingStyle.Quad), { Size = UDim2.new(1, 0, 0, on and (headerH + bodyH + 2) or headerH) }):Play() end local expandBtn = Instance.new("TextButton", header); expandBtn.Size = UDim2.new(1, -56, 1, 0); expandBtn.Position = UDim2.new(0, 0, 0, 0); expandBtn.BackgroundTransparency = 1; expandBtn.Text = ""; expandBtn.ZIndex = 2 expandBtn.Activated:Connect(function() if S._anyKeyListening then return end setExpanded(not expanded) end) end section(pageTOOLS, "Steal") do
local stealRow = mkRow(pageTOOLS, 34); mkLabel(stealRow, "Auto Steal"); local pill, dot = mkPill(stealRow, 52) local function applyStealVis(on) TS:Create(pill, TweenInfo.new(0.15), {BackgroundColor3 = on and COLORS.accent or COLORS.off}):Play() TS:Create(dot, TweenInfo.new(0.15), { Position = on and UDim2.new(1, -22, 0.5, -8) or UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = on and COLORS.white or COLORS.textDim }):Play() end VS.setInstaGrab = applyStealVis stealRow.InputBegan:Connect(function(inp)
if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end if S._anyKeyListening then return end local on = not autoStealEnabled if on then startAutoSteal() else stopAutoSteal() end applyStealVis(on); F.saveConfig() end) end do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Steal Mode"); local modeLbl = Instance.new("TextButton", row); modeLbl.Size = UDim2.new(0, 90, 0, 24); modeLbl.Position = UDim2.new(1, -100, 0.5, -12); modeLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 20); modeLbl.BorderSizePixel = 0; modeLbl.Text = tostring(selectedStealMode or "V1"); modeLbl.TextColor3 = COLORS.white; modeLbl.Font = Enum.Font.GothamBold; modeLbl.TextSize = 11; modeLbl.ZIndex = 5; corner(modeLbl, 8); UI.stealModeLbl = modeLbl; local modes = {"V1", "V2"} modeLbl.MouseButton1Click:Connect(function() local cur = selectedStealMode or "V1" local idx = 1 for i, m in ipairs(modes) do if m == cur then idx = i break end end idx = (idx % #modes) + 1; selectedStealMode = modes[idx]; modeLbl.Text = selectedStealMode if YoutSetStealMode then pcall(YoutSetStealMode, selectedStealMode) end if selectedStealMode == "V2" then autoStealRadius = 60; Steal.StealRadius = 60; if UI.radInput then UI.radInput.Text = "60" end end if autoStealEnabled then pcall(stopAutoSteal); pcall(startAutoSteal) end F.saveConfig() end) end do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Steal Radius") UI.radInput = mkBox(row, Steal.StealRadius, 54, 62, function(v) v = tonumber(v) if v and v > 0 then autoStealRadius = v; Steal.StealRadius = v; AceStealRadii.Normal = v if YoutSetStealRadius then pcall(YoutSetStealRadius, v) end if progressRadLbl then progressRadLbl.Text = string.format("Radius: %.0f", v) end F.saveConfig() end end) end do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Steal Duration")


UI.stealDurInput = mkBox(row, Steal.StealDuration, 54, 62, function(v) v = tonumber(v) if v and v >= 0.1 then Steal.StealDuration = v; if YoutSetStealDuration then pcall(YoutSetStealDuration, v) end F.saveConfig() end end) end do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Stop Time"); local pill, dot = mkPill(row, 52) local function vis(on) TS:Create(pill, TweenInfo.new(0.15), {BackgroundColor3 = on and COLORS.accent or COLORS.off}):Play() TS:Create(dot, TweenInfo.new(0.15), { Position = on and UDim2.new(1, -22, 0.5, -8) or UDim2.new(0, 2, 0.5, -8) }):Play() end VS.setAutoGrabStopVisual = vis row.InputBegan:Connect(function(inp)
if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end Steal.AutoGrabStopEnabled = not Steal.AutoGrabStopEnabled; autoGrabStopEnabled = Steal.AutoGrabStopEnabled; vis(Steal.AutoGrabStopEnabled); F.saveConfig() end) end do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Stop Time (s)") UI.stopTimeInput = mkBox(row, Steal.AutoGrabStopTime, 54, 62, function(v) v = tonumber(v) if v and v > 0 then Steal.AutoGrabStopTime = v; autoGrabStopTime = v; F.saveConfig() end end) end do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Delay Radius") UI.delayRadInput = mkBox(row, Steal.AutoGrabDelayRadius, 54, 62, function(v) v = tonumber(v) if v and v > 0 then Steal.AutoGrabDelayRadius = v; autoGrabDelayRadius = v; F.saveConfig() end end) end section(pageTOOLS, "Combat") VS.setMedusaVisual = mkToggle(pageTOOLS, "Medusa Counter", function(on) S.medusaCounterEnabled = on F.refreshMedusaWatch(); F.saveConfig() end) do local row = mkRow(pageTOOLS, 34); mkLabel(row, "Instant Reset")
mkKB(row, KB.InstaReset, function(k, isGp) if isGp then KB.InstaReset.gp = k; KB.InstaReset.kb = nil else KB.InstaReset.kb = k; KB.InstaReset.gp = nil end; F.saveConfig() end) local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(0.55, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 2 clk.Activated:Connect(function() if F.doInstaReset then F.doInstaReset() end end) end VS.setInfJumpVisual = mkToggle(pageTOOLS, "Infinite Jump", function(on) infJumpEnabled = on if on then F.startInfJump() else F.stopInfJump() end F.saveConfig() end) do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Jump Mode"); local btn = Instance.new("TextButton", row); btn.Size = UDim2.new(0, 72, 0, 24); btn.Position = UDim2.new(1, -80, 0.5, -12); btn.BackgroundColor3 = COLORS.row2; btn.BorderSizePixel = 0; btn.Text = ((S.infJumpMode or "v1") == "v2") and "V2" or "V1"; btn.TextColor3 = COLORS.white; btn.Font = Enum.Font.GothamBold; btn.TextSize = 11; btn.ZIndex = 5 corner(btn, 8); stroke(btn, COLORS.stroke, 1, 0.6); UI.infJumpModeBtn = btn btn.MouseButton1Click:Connect(function()
local nextMode = ((S.infJumpMode or "v1") == "v2") and "v1" or "v2" F.setInfJumpMode(nextMode); btn.Text = (nextMode == "v2") and "V2" or "V1" F.saveConfig() end) end VS.setAntiRagVisual = mkToggle(pageTOOLS, "Anti Ragdoll", function(on) S.antiRagdollEnabled = on if on then F.startAntiRagdoll() else F.stopAntiRagdoll() end F.saveConfig() end) do
local row = mkRow(pageTOOLS, 34); mkLabel(row, "Ragdoll Mode"); local btn = Instance.new("TextButton", row); btn.Size = UDim2.new(0, 72, 0, 24); btn.Position = UDim2.new(1, -80, 0.5, -12); btn.BackgroundColor3 = COLORS.row2; btn.BorderSizePixel = 0; btn.Text = (S.antiRagdollMode == 2) and "V2" or "V1"; btn.TextColor3 = COLORS.white; btn.Font = Enum.Font.GothamBold; btn.TextSize = 11; btn.ZIndex = 5; corner(btn, 8); stroke(btn, COLORS.stroke, 1, 0.6) btn.MouseButton1Click:Connect(function() S.antiRagdollMode = (S.antiRagdollMode == 2) and 1 or 2
btn.Text = (S.antiRagdollMode == 2) and "V2" or "V1" if S.antiRagdollEnabled then F.stopAntiRagdoll(); F.startAntiRagdoll() end F.saveConfig() end) end do
section(pageTOOLS, "Anti Die System") VS.setAntiDieVisual = mkToggle(pageTOOLS, "Anti Die", function(on) if on then F.startAntiDie() else F.stopAntiDie() end F.saveConfig() end) VS.setAntiFlingVisual = mkToggle(pageTOOLS, "Fling Shield", function(on) if on then F.startAntiFlingShield() else F.stopAntiFlingShield() end F.saveConfig() end) VS.setYoutAntiBatVisual = function() end; VS.setAntiBatVisual = function() end end VS.setNoPlayerCollisionVisual = mkToggle(pageTOOLS, "No Player Collision", function(on)
if on then F.enableNoPlayerCollision() else F.disableNoPlayerCollision() end F.saveConfig() end) VS.setSafeModeVisual = mkToggle(pageTOOLS, "Safe Mode", function(on) S.safeModeEnabled = on F.saveConfig() end) lo = 0; section(pageVIEW, "Visual")
VS.setAntiLagVisual = mkToggle(pageVIEW, "Anti Lag", function(on) if on then F.enableAntiLag() else F.disableAntiLag() end F.saveConfig() end) VS.setStretchRezVisual = mkToggle(pageVIEW, "Stretch Rez", function(on) if on then enableStretchRez() else disableStretchRez() end F.saveConfig() end) VS.setUnwalkVisual = mkToggle(pageVIEW, "Unwalk", function(on) S.unwalkEnabled = on if on then F.startUnwalk() else F.stopUnwalk() end end) VS.setRemoveAccVisual = mkToggle(pageVIEW, "Remove Accessories", function(on) if on then F.startRemoveAccessories() else F.stopRemoveAccessories() end
end) section(pageVIEW, "Effects") VS.setTronTrailVisual = mkToggle(pageVIEW, "Tron Trail", function(on) F.setTronTrail(on) end) VS.setShinyModeVisual = mkToggle(pageVIEW, "Shiny Mode", function(on) F.setShinyMode(on) end) section(pageVIEW, "X-Ray") VS.setBaseXRayVisual = mkToggle(pageVIEW, "Base X-Ray", function(on) F.setBaseXRay(on) end) VS.setBrainrotXRayVisual = mkToggle(pageVIEW, "Brainrot X-Ray", function(on) F.setBrainrotXRay(on) end) section(pageVIEW, "ESP") VS.setLineESPVisual = mkToggle(pageVIEW, "Player ESP", function(on) K7.lineESPEnabled = on K7.speedESPEnabled = on; K7.refreshESP(); F.saveConfig() end) VS.setShowTrackerVisual = mkToggle(pageVIEW, "Tracer ESP", function(on) S.showTracerEnabled = on if on then if _G.__BHubStartTracerESP then _G.__BHubStartTracerESP() end else if _G.__BHubStopTracerESP then _G.__BHubStopTracerESP() end end pcall(function() if F.setShowTracer then F.setShowTracer(false) end end)
pcall(function() if F.clearTracers then F.clearTracers() end end) S.showTracerEnabled = on; F.saveConfig() end) VS.setShowTracerVisual = VS.setShowTrackerVisual F._startTracerESP = _G.__BHubStartTracerESP VS.setSpeedESPVisual = function(on) if VS.setLineESPVisual then VS.setLineESPVisual(on) end end VS.setRagdollCdVisual = mkToggle(pageVIEW, "Ragdoll Countdown", function(on) F.setRagdollCountdown(on) F.saveConfig() end) section(pageVIEW, "Sky & Vision") do
local row = mkRow(pageVIEW, 34); mkLabel(row, "Sky Theme"); local skyLbl = Instance.new("TextLabel", row); skyLbl.Size = UDim2.new(0, 90, 0, 24); skyLbl.Position = UDim2.new(1, -100, 0.5, -12); skyLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 20); skyLbl.Text = K7.currentSkyTheme; skyLbl.TextColor3 = COLORS.white; skyLbl.Font = Enum.Font.GothamBold; skyLbl.TextSize = 11; Instance.new("UICorner", skyLbl).CornerRadius = UDim.new(0, 6); local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 3
clk.Activated:Connect(function() local name = K7.cycleSkyTheme(1) skyLbl.Text = name; F.saveConfig() end) end do local row = mkRow(pageVIEW, 34); mkLabel(row, "FOV") local fovBox = mkBox(row, K7.fovValue or _G._VezyFOV or 70, 54, 62, function(v) if v >= 30 and v <= 180 then K7.fovValue = v; _G._VezyFOV = v if K7.fovEnabled then K7.applyFOV() end local cam = workspace.CurrentCamera if cam and not (State and State.stretchedResEnabled) then pcall(function() cam.FieldOfView = v end) end end F.saveConfig() end) end VS.setFOVVisual = mkToggle(pageVIEW, "Custom FOV", function(on) K7.fovEnabled = on
K7.applyFOV(); F.saveConfig() end) lo = 0 section(pageSYS, "Charter") VS.setHeadlessVisual = mkToggle(pageSYS, "Headless", function(on) K7.headlessEnabled = on K7.applyHeadless(LP.Character, on); F.saveConfig() end) VS.setKorbloxVisual = mkToggle(pageSYS, "Korblox", function(on) K7.korbloxEnabled = on K7.applyKorblox(LP.Character, on); F.saveConfig() end) do
local sideNames = {[1] = "Right", [2] = "Left", [3] = "Both"}; local row = mkRow(pageSYS, 34); mkLabel(row, "Korblox Side"); local btn = Instance.new("TextButton", row); btn.Size = UDim2.new(0, 72, 0, 24); btn.Position = UDim2.new(1, -80, 0.5, -12); btn.BackgroundColor3 = COLORS.row2; btn.BorderSizePixel = 0; btn.Text = sideNames[korbloxSide] or "Right"; btn.TextColor3 = COLORS.white; btn.Font = Enum.Font.GothamBold; btn.TextSize = 11; btn.ZIndex = 5; corner(btn, 8); stroke(btn, COLORS.stroke, 1, 0.6) btn.MouseButton1Click:Connect(function() korbloxSide = (korbloxSide % 3) + 1
K7.korbloxSide = korbloxSide; btn.Text = sideNames[korbloxSide] or "Right" if K7.korbloxEnabled then K7.applyKorblox(LP.Character, true) end F.saveConfig() end) end section(pageSYS, "Animation Pack") VS.setAnimPackVisual = mkToggle(pageSYS, "Animation Pack Enabled", function(on) K7.animPackEnabled = on if on then K7.applyAnimPack(K7.animPackName) else K7.resetAnimPack() end F.saveConfig() end) do
local row = mkRow(pageSYS, 34); mkLabel(row, "Select Pack"); local packLbl = Instance.new("TextLabel", row); packLbl.Size = UDim2.new(0, 100, 0, 24); packLbl.Position = UDim2.new(1, -110, 0.5, -12); packLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 20); packLbl.Text = K7.animPackName; UI.animPackLbl = packLbl; packLbl.TextColor3 = COLORS.white; packLbl.Font = Enum.Font.GothamBold; packLbl.TextSize = 10; Instance.new("UICorner", packLbl).CornerRadius = UDim.new(0, 6); local clk = Instance.new("TextButton", row); clk.Size = UDim2.new(1, 0, 1, 0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 3
clk.Activated:Connect(function() K7.animPackIndex = K7.animPackIndex % #K7.ANIM_PACK_LIST + 1 K7.animPackName = K7.ANIM_PACK_LIST[K7.animPackIndex]; packLbl.Text = K7.animPackName if K7.animPackEnabled then K7.applyAnimPack(K7.animPackName) end F.saveConfig() end) end do
local row = mkRow(pageSYS, 34); mkLabel(row, "Current Pack"); local applyBtn = Instance.new("TextButton", row); applyBtn.Size = UDim2.new(0, 60, 0, 24); applyBtn.Position = UDim2.new(1, -70, 0.5, -12); applyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 44); applyBtn.Text = "APPLY"; applyBtn.TextColor3 = COLORS.white; applyBtn.Font = Enum.Font.GothamBold; applyBtn.TextSize = 11; applyBtn.BorderSizePixel = 0; Instance.new("UICorner", applyBtn).CornerRadius = UDim.new(0, 6) applyBtn.Activated:Connect(function() if K7.animPackEnabled then K7.applyAnimPack(K7.animPackName) end F.saveConfig() end)
end section(pageSYS, "Interface") do local row = mkRow(pageSYS, 34); mkLabel(row, "Hide UI") mkKB(row, KB.GuiHide, function(k, isGp) if isGp then KB.GuiHide.gp = k; KB.GuiHide.kb = nil else KB.GuiHide.kb = k; KB.GuiHide.gp = nil end; F.saveConfig() end) end section(pageSYS, "Appearance") do
local row = mkRow(pageSYS, 42); mkLabel(row, "Accent Color"); local picker = Instance.new("Frame"); picker.Name = "ColorThemePicker"; picker.Size = UDim2.new(0, 176, 0, 22); picker.Position = UDim2.new(1, -184, 0.5, -11); picker.BackgroundTransparency = 1; picker.ZIndex = 6; picker.Parent = row; local lay = Instance.new("UIListLayout"); lay.FillDirection = Enum.FillDirection.Horizontal; lay.Padding = UDim.new(0, 5); lay.VerticalAlignment = Enum.VerticalAlignment.Center; lay.HorizontalAlignment = Enum.HorizontalAlignment.Right; lay.SortOrder = Enum.SortOrder.LayoutOrder; lay.Parent = picker; local selectedPill = nil
for idx, preset in ipairs(THEME_PRESETS) do local btn = Instance.new("TextButton"); btn.Name = preset.name; btn.LayoutOrder = idx; btn.Size = UDim2.new(0, 16, 0, 16) btn.BackgroundColor3 = preset.color btn.BorderSizePixel = 0; btn.Text = ""; btn.AutoButtonColor = false; btn.ZIndex = 7; btn.Parent = picker; local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(1, 0); c.Parent = btn; local st = Instance.new("UIStroke"); st.Color = Color3.fromRGB(255, 255, 255); st.Thickness = 1.2; st.Transparency = 0.6; st.Parent = btn btn.MouseButton1Click:Connect(function() if selectedPill then
local os = selectedPill:FindFirstChildOfClass("UIStroke") if os then os.Transparency = 0.6; os.Thickness = 1.2 end TS:Create(selectedPill, TweenInfo.new(0.12), {Size = UDim2.new(0, 16, 0, 16)}):Play() end selectedPill = btn; st.Transparency = 0; st.Thickness = 2; TS:Create(btn, TweenInfo.new(0.12, Enum.EasingStyle.Back), {Size = UDim2.new(0, 18, 0, 18)}):Play(); applyThemeColor(preset.color, preset.name) if bgAsset and bgAsset.Image ~= "" then bgAsset.ImageColor3 = Color3.new( 0.75 + preset.color.R * 0.25, 0.75 + preset.color.G * 0.25, 0.75 + preset.color.B * 0.25 ) end
pcall(function() F.saveConfig() end) end) if preset.name == (S.currentThemeName or currentThemeName) then selectedPill = btn; st.Transparency = 0; st.Thickness = 2; btn.Size = UDim2.new(0, 18, 0, 18) end end end do pcall(ensureBgAssets); local row = mkRow(pageSYS, 72); row.ClipsDescendants = false; mkLabel(row, "Background"); local gallery = Instance.new("ScrollingFrame"); gallery.Name = "BgGallery"
gallery.Size = UDim2.new(1, -110, 0, 52); gallery.Position = UDim2.new(0, 100, 0.5, -26); gallery.BackgroundColor3 = Color3.fromRGB(14, 14, 16); gallery.BackgroundTransparency = 0.25; gallery.BorderSizePixel = 0; gallery.ScrollBarThickness = 2; gallery.ScrollBarImageColor3 = COLORS.stroke; gallery.ScrollingDirection = Enum.ScrollingDirection.X; gallery.CanvasSize = UDim2.new(0, 0, 0, 0); gallery.AutomaticCanvasSize = Enum.AutomaticSize.X; gallery.ZIndex = 6; gallery.Parent = row
corner(gallery, 10); stroke(gallery, COLORS.stroke, 1, 0.7); local list = Instance.new("UIListLayout"); list.FillDirection = Enum.FillDirection.Horizontal; list.Padding = UDim.new(0, 6); list.VerticalAlignment = Enum.VerticalAlignment.Center list.SortOrder = Enum.SortOrder.LayoutOrder; list.Parent = gallery; local pad = Instance.new("UIPadding"); pad.PaddingLeft = UDim.new(0, 6); pad.PaddingRight = UDim.new(0, 6); pad.Parent = gallery; local selectedBg = nil for idx, preset in ipairs(BG_PRESETS) do
local thumb = Instance.new("ImageButton"); thumb.Name = "Bg_" .. preset.name; thumb.LayoutOrder = idx; thumb.Size = UDim2.new(0, 44, 0, 40); thumb.BackgroundColor3 = Color3.fromRGB(18, 18, 20); thumb.BorderSizePixel = 0; local resolvedThumb = resolveBgId(preset.id); thumb.Image = resolvedThumb; _G.__BgThumbRefs = _G.__BgThumbRefs or {}; _G.__BgThumbRefs[preset.id] = _G.__BgThumbRefs[preset.id] or {}; table.insert(_G.__BgThumbRefs[preset.id], thumb) thumb.ImageTransparency = (resolvedThumb == "" and 1) or 0.1; thumb.ScaleType = Enum.ScaleType.Crop; thumb.ScaleType = Enum.ScaleType.Crop; thumb.AutoButtonColor = false; thumb.ZIndex = 7; thumb.Parent = gallery; corner(thumb, 8); local st = Instance.new("UIStroke"); st.Color = COLORS.stroke; st.Thickness = 1.2; st.Transparency = 0.45; st.Parent = thumb; st:SetAttribute("ThemeAccent", true); table.insert(themeAccentStrokes, st)
if preset.id == "" then local none = Instance.new("TextLabel"); none.Size = UDim2.new(1, 0, 1, 0); none.BackgroundTransparency = 1; none.Text = "NONE"; none.TextColor3 = COLORS.textDim; none.Font = Enum.Font.GothamBold; none.TextSize = 9; none.ZIndex = 8; none.Parent = thumb end thumb.MouseButton1Click:Connect(function() if selectedBg then local os = selectedBg:FindFirstChildOfClass("UIStroke") if os then os.Transparency = 0.45; os.Thickness = 1.2 end end selectedBg = thumb; st.Transparency = 0; st.Thickness = 2; applyBackground(preset.id) end)
if (S.currentBgId or currentBgId or "") == preset.id then selectedBg = thumb; st.Transparency = 0; st.Thickness = 2 end end end _G._VersincRefreshBgGallery = function()
for id, refs in pairs(_G.__BgThumbRefs or {}) do
local p = resolveBgId(id)
for _, t in ipairs(refs) do pcall(function() t.Image = p; t.ImageTransparency = (p == "" and 1) or 0.1 end) end
end
end
do local row = mkRow(pageSYS, 34); mkLabel(row, "BG Intensity"); local minusBtn = Instance.new("TextButton", row); minusBtn.Size = UDim2.new(0, 28, 0, 24); minusBtn.Position = UDim2.new(1, -112, 0.5, -12); minusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); minusBtn.BorderSizePixel = 0; minusBtn.Text = "−"; minusBtn.TextColor3 = COLORS.white; minusBtn.Font = Enum.Font.GothamBold; minusBtn.TextSize = 16; minusBtn.ZIndex = 5; corner(minusBtn, 8); stroke(minusBtn, COLORS.stroke, 1, 0.75); local valLbl = Instance.new("TextLabel", row); valLbl.Size = UDim2.new(0, 44, 0, 24); valLbl.Position = UDim2.new(1, -80, 0.5, -12); valLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 20); valLbl.BackgroundTransparency = 0.15; valLbl.BorderSizePixel = 0; valLbl.Text = "58%"; valLbl.TextColor3 = COLORS.white; valLbl.Font = Enum.Font.GothamBold; valLbl.TextSize = 11; valLbl.ZIndex = 5; corner(valLbl, 8); local plusBtn = Instance.new("TextButton", row); plusBtn.Size = UDim2.new(0, 28, 0, 24); plusBtn.Position = UDim2.new(1, -32, 0.5, -12); plusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); plusBtn.BorderSizePixel = 0; plusBtn.Text = "+"; plusBtn.TextColor3 = COLORS.white; plusBtn.Font = Enum.Font.GothamBold; plusBtn.TextSize = 16; plusBtn.ZIndex = 5
corner(plusBtn, 8); stroke(plusBtn, COLORS.stroke, 1, 0.75); S.bgIntensity = S.bgIntensity or 0.58 local function setIntensity(v) S.bgIntensity = math.clamp(v, 0.15, 0.9); valLbl.Text = string.format("%d%%", math.floor(S.bgIntensity * 100 + 0.5)) if bgAsset and bgAsset.Image ~= "" then bgAsset.ImageTransparency = 1 - S.bgIntensity end pcall(function() F.saveConfig() end) end minusBtn.MouseButton1Click:Connect(function() setIntensity(S.bgIntensity - 0.08) end) plusBtn.MouseButton1Click:Connect(function() setIntensity(S.bgIntensity + 0.08) end) setIntensity(S.bgIntensity) end do
local row = mkRow(pageSYS, 34); mkLabel(row, "GUI Size"); local minusBtn = Instance.new("TextButton", row); minusBtn.Size = UDim2.new(0, 28, 0, 24); minusBtn.Position = UDim2.new(1, -112, 0.5, -12); minusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); minusBtn.BackgroundTransparency = 0.1; minusBtn.BorderSizePixel = 0; minusBtn.Text = "−"; minusBtn.TextColor3 = COLORS.white; minusBtn.Font = Enum.Font.GothamBold; minusBtn.TextSize = 16; minusBtn.ZIndex = 5; corner(minusBtn, 8); stroke(minusBtn, COLORS.stroke, 1, 0.75); local scaleLbl = Instance.new("TextLabel", row); scaleLbl.Size = UDim2.new(0, 44, 0, 24); scaleLbl.Position = UDim2.new(1, -80, 0.5, -12); scaleLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 20); scaleLbl.BackgroundTransparency = 0.15; scaleLbl.BorderSizePixel = 0; scaleLbl.Text = "100%"; scaleLbl.TextColor3 = COLORS.white; scaleLbl.Font = Enum.Font.GothamBold; scaleLbl.TextSize = 11; scaleLbl.ZIndex = 5
corner(scaleLbl, 8); UI.guiScaleLbl = scaleLbl local plusBtn = Instance.new("TextButton", row); plusBtn.Size = UDim2.new(0, 28, 0, 24); plusBtn.Position = UDim2.new(1, -32, 0.5, -12); plusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); plusBtn.BackgroundTransparency = 0.1; plusBtn.BorderSizePixel = 0; plusBtn.Text = "+"; plusBtn.TextColor3 = COLORS.white; plusBtn.Font = Enum.Font.GothamBold; plusBtn.TextSize = 16; plusBtn.ZIndex = 5; corner(plusBtn, 8); stroke(plusBtn, COLORS.stroke, 1, 0.75) minusBtn.Activated:Connect(function() if S._anyKeyListening then return end
if _G._VersincApplyGuiScale then _G._VersincApplyGuiScale((_G._VersincGetGuiScale and _G._VersincGetGuiScale() or 1) - 0.1) end end) plusBtn.Activated:Connect(function() if S._anyKeyListening then return end if _G._VersincApplyGuiScale then _G._VersincApplyGuiScale((_G._VersincGetGuiScale and _G._VersincGetGuiScale() or 1) + 0.1) end end) end do
local row = mkRow(pageSYS, 34); mkLabel(row, "Progress Bar Size"); local minusBtn = Instance.new("TextButton", row); minusBtn.Size = UDim2.new(0, 28, 0, 24); minusBtn.Position = UDim2.new(1, -112, 0.5, -12); minusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); minusBtn.BackgroundTransparency = 0.1; minusBtn.BorderSizePixel = 0; minusBtn.Text = "-"; minusBtn.TextColor3 = COLORS.white; minusBtn.Font = Enum.Font.GothamBold; minusBtn.TextSize = 16; minusBtn.ZIndex = 5; corner(minusBtn, 8); stroke(minusBtn, COLORS.stroke, 1, 0.75); local pbLbl = Instance.new("TextLabel", row); pbLbl.Size = UDim2.new(0, 44, 0, 24); pbLbl.Position = UDim2.new(1, -80, 0.5, -12); pbLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 20); pbLbl.BackgroundTransparency = 0.15; pbLbl.BorderSizePixel = 0; pbLbl.Text = tostring(S.progressBarScale or 100) .. "%"; pbLbl.TextColor3 = COLORS.white; pbLbl.Font = Enum.Font.GothamBold; pbLbl.TextSize = 11; pbLbl.ZIndex = 5
corner(pbLbl, 8); _G.__VersincProgressBarSizeLbl = pbLbl local plusBtn = Instance.new("TextButton", row); plusBtn.Size = UDim2.new(0, 28, 0, 24); plusBtn.Position = UDim2.new(1, -32, 0.5, -12); plusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); plusBtn.BackgroundTransparency = 0.1; plusBtn.BorderSizePixel = 0; plusBtn.Text = "+"; plusBtn.TextColor3 = COLORS.white; plusBtn.Font = Enum.Font.GothamBold; plusBtn.TextSize = 16; plusBtn.ZIndex = 5; corner(plusBtn, 8); stroke(plusBtn, COLORS.stroke, 1, 0.75) local function bump(d) if S._anyKeyListening then return end
local n = math.clamp((tonumber(S.progressBarScale) or 100) + d, 50, 200) if _G._VersincApplyProgressBarScale then _G._VersincApplyProgressBarScale(n) end pbLbl.Text = tostring(S.progressBarScale or n) .. "%"; F.saveConfig() end minusBtn.Activated:Connect(function() bump(-10) end) plusBtn.Activated:Connect(function() bump(10) end) end section(pageSYS, "Startup") VS.setNoIntroVisual = mkToggle(pageSYS, "No Intro", function(on) S.noIntroEnabled = on and true or false if S.noIntroEnabled then S.introEnabled = false pcall(function() local pg = LP:FindFirstChild("PlayerGui") local old = pg and pg:FindFirstChild("VersicnIntro") if old then old:Destroy() end end) else S.introEnabled = true end F.saveConfig(true) end) task.defer(function() if VS.setNoIntroVisual then VS.setNoIntroVisual(S.noIntroEnabled == true) end end) VS.setLockGuiVisual = mkToggle(pageSYS, "Lock GUI", function(on) S.guiLocked = on and true or false F.saveConfig() end) if S.autoSaveEnabled == nil then S.autoSaveEnabled = true end VS.setAutoSaveVisual = mkToggle(pageSYS, "Auto Save", function(on)
S.autoSaveEnabled = on and true or false if UI and UI.saveStatusLbl then UI.saveStatusLbl.Text = S.autoSaveEnabled and "Auto save: on" or "Auto save: off" end F.saveConfig(true) end) do local row = mkRow(pageSYS, 28); local st = Instance.new("TextLabel", row); st.Size = UDim2.new(1, -12, 1, 0); st.Position = UDim2.new(0, 10, 0, 0); st.BackgroundTransparency = 1; st.Text = "Save: ready"; st.TextColor3 = COLORS.textDim; st.Font = Enum.Font.GothamMedium; st.TextSize = 11; st.TextXAlignment = Enum.TextXAlignment.Left; st.ZIndex = 5; UI.saveStatusLbl = st end task.defer(function() if VS.setAutoSaveVisual then VS.setAutoSaveVisual(S.autoSaveEnabled) end
if VS.setLockGuiVisual then VS.setLockGuiVisual(S.guiLocked) end end) section(pageSYS, "Language") do
local row = mkRow(pageSYS, 34); mkLabel(row, "Language")
local function mkLangBtn(txt, xoff, code)
local b = Instance.new("TextButton", row); b.Size = UDim2.new(0, 46, 0, 24); b.Position = UDim2.new(1, xoff, 0.5, -12); b.BackgroundColor3 = ((S.lang or "ru") == code) and COLORS.accent or COLORS.row2; b.BorderSizePixel = 0; b.Text = txt; b.TextColor3 = COLORS.white; b.Font = Enum.Font.GothamBold; b.TextSize = 11; b.ZIndex = 5; corner(b, 8); stroke(b, COLORS.stroke, 1, 0.6)
b.MouseButton1Click:Connect(function()
if (S.lang or "ru") == code then return end
S.lang = code; F.saveConfig()
task.defer(function()
local ps = {}
pcall(function() if gethui then table.insert(ps, gethui()) end end)
pcall(function() table.insert(ps, game:GetService("CoreGui")) end)
pcall(function() local pg = LP:FindFirstChild("PlayerGui") if pg then table.insert(ps, pg) end end)
for _, p in ipairs(ps) do
pcall(function() local g = p:FindFirstChild("BHub") if g then g:Destroy() end end)
pcall(function() local g2 = p:FindFirstChild("BHubInfoBar") if g2 then g2:Destroy() end end)
end
task.wait(0.1)
pcall(F.buildGui)
pcall(F.loadConfigKeys)
pcall(F.loadConfigState)
pcall(function() F.buildMobileButtons() if F.applyMobileButtonSize then F.applyMobileButtonSize() end if F.applyMobileButtonsHidden then F.applyMobileButtonsHidden() end if F.applyMobileBtnVis then F.applyMobileBtnVis() end end)
end)
end)
end
mkLangBtn("EN", -118, "en"); mkLangBtn("RU", -64, "ru")
end
section(pageSYS, "Buttons Visibility")
do
local btnVisDefs = {
{"BTN Insta Reset", "instaReset"}, {"BTN Drop", "drop"}, {"BTN Auto Left", "autoLeft"},
{"BTN Bat Aimbot", "autoBat"}, {"BTN Bat V2", "batV2"}, {"BTN Auto Right", "autoRight"},
{"BTN TP Down", "tp"}, {"BTN Carry", "carry"}, {"BTN Lagger", "lagger"}, {"BTN Lagger Carry", "laggerCarry"},
}
for _, def in ipairs(btnVisDefs) do
local key = def[2]
local sv = mkToggle(pageSYS, def[1], function(on)
S.mobileBtnHidden = S.mobileBtnHidden or {}
S.mobileBtnHidden[key] = not on
if F.applyMobileBtnVis then F.applyMobileBtnVis() end
F.saveConfig()
end)
task.defer(function() sv(not (S.mobileBtnHidden and S.mobileBtnHidden[key] == true)) end)
end
end
section(pageSYS, "Mobile") VS.setMoveButtonsVisual = mkToggle(pageSYS, "Move Buttons", function(on) S.moveButtons = on and true or false S.lockMobileButtons = not S.moveButtons if S.moveButtons and S.allLockButtons then S.allLockButtons = false if VS.setAllLockVisual then pcall(function() VS.setAllLockVisual(false) end) end end F.saveConfig() end) VS.setLockMobileButtonsVisual = VS.setMoveButtonsVisual VS.setAllLockVisual = mkToggle(pageSYS, "All Lock Buttons", function(on) S.allLockButtons = on and true or false if S.allLockButtons then S.moveButtons = false; S.lockMobileButtons = true if VS.setMoveButtonsVisual then pcall(function() VS.setMoveButtonsVisual(false) end) end
end F.saveConfig() end) S.setAllLockVisual = VS.setAllLockVisual task.defer(function() if VS.setMoveButtonsVisual then VS.setMoveButtonsVisual(S.moveButtons == true) end if VS.setAllLockVisual then VS.setAllLockVisual(S.allLockButtons == true) end end) VS.setHideMobileVisual = mkToggle(pageSYS, "Hide Mobile Buttons", function(on) S.hideMobileButtons = on and true or false F.applyMobileButtonsHidden(); F.saveConfig() end) do
local row = mkRow(pageSYS, 34); mkLabel(row, "Mobile Buttons Size"); local minusBtn = Instance.new("TextButton", row); minusBtn.Size = UDim2.new(0, 28, 0, 24); minusBtn.Position = UDim2.new(1, -112, 0.5, -12); minusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); minusBtn.BorderSizePixel = 0; minusBtn.Text = "−"; minusBtn.TextColor3 = COLORS.white; minusBtn.Font = Enum.Font.GothamBold; minusBtn.TextSize = 16; minusBtn.ZIndex = 5
corner(minusBtn, 8); local sizeLbl = Instance.new("TextLabel", row); sizeLbl.Size = UDim2.new(0, 44, 0, 24); sizeLbl.Position = UDim2.new(1, -80, 0.5, -12); sizeLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 20); sizeLbl.BorderSizePixel = 0
sizeLbl.Text = string.format("%.2f", S.mobileButtonScale or 0.80); sizeLbl.TextColor3 = COLORS.white; sizeLbl.Font = Enum.Font.GothamBold; sizeLbl.TextSize = 11; sizeLbl.ZIndex = 5; corner(sizeLbl, 8); UI.mobileSizeLbl = sizeLbl; local plusBtn = Instance.new("TextButton", row); plusBtn.Size = UDim2.new(0, 28, 0, 24); plusBtn.Position = UDim2.new(1, -32, 0.5, -12); plusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); plusBtn.BorderSizePixel = 0; plusBtn.Text = "+"; plusBtn.TextColor3 = COLORS.white; plusBtn.Font = Enum.Font.GothamBold; plusBtn.TextSize = 16; plusBtn.ZIndex = 5; corner(plusBtn, 8)
local function refreshSizeLbl() if UI.mobileSizeLbl then UI.mobileSizeLbl.Text = string.format("%.2f", S.mobileButtonScale or 0.80) end end minusBtn.Activated:Connect(function() S.mobileButtonScale = math.clamp((S.mobileButtonScale or 0.80) - 0.05, 0.30, 1.35) F.applyMobileButtonSize(); refreshSizeLbl(); F.saveConfig() end) plusBtn.Activated:Connect(function() S.mobileButtonScale = math.clamp((S.mobileButtonScale or 0.80) + 0.05, 0.30, 1.35) F.applyMobileButtonSize(); refreshSizeLbl(); F.saveConfig() end) end do
local row = mkRow(pageSYS, 34); mkLabel(row, "Reset Mobile Buttons"); local resetBtn = Instance.new("TextButton", row); resetBtn.Size = UDim2.new(0, 72, 0, 24); resetBtn.Position = UDim2.new(1, -82, 0.5, -12); resetBtn.BackgroundColor3 = Color3.fromRGB(238, 238, 238); resetBtn.BorderSizePixel = 0; resetBtn.Text = "RESET"; resetBtn.TextColor3 = Color3.fromRGB(0, 0, 0); resetBtn.Font = Enum.Font.GothamBold; resetBtn.TextSize = 11; resetBtn.ZIndex = 5; corner(resetBtn, 8) resetBtn.Activated:Connect(function() F.resetMobileButtons()
if UI.mobileSizeLbl then UI.mobileSizeLbl.Text = string.format("%.2f", S.mobileButtonScale or 0.80) end if VS.setHideMobileVisual then VS.setHideMobileVisual(false) end end) end do
local row = mkRow(pageSYS, 34); mkLabel(row, "Save Config"); local saveBtn = Instance.new("TextButton", row); saveBtn.Size = UDim2.new(0, 72, 0, 24); saveBtn.Position = UDim2.new(1, -82, 0.5, -12); saveBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20); saveBtn.BackgroundTransparency = 0.1; saveBtn.BorderSizePixel = 0; saveBtn.Text = "SAVE"; saveBtn.TextColor3 = COLORS.white; saveBtn.Font = Enum.Font.GothamBold; saveBtn.TextSize = 11; saveBtn.ZIndex = 5; corner(saveBtn, 8); stroke(saveBtn, COLORS.stroke, 1, 0.75) saveBtn.Activated:Connect(function() if S._anyKeyListening then return end
saveBtn.Text = "..."; local ok = F.saveConfig(true) pcall(function() if F.saveMobileButtonsOnly then F.saveMobileButtonsOnly() end end) saveBtn.Text = ok and "SAVED" or "FAIL" if UI.saveStatusLbl then UI.saveStatusLbl.Text = ok and ("Saved " .. os.date("%H:%M:%S")) or "Save failed"; UI.saveStatusLbl.TextColor3 = ok and Color3.fromRGB(100, 220, 160) or Color3.fromRGB(255, 120, 120) end task.delay(1.4, function() if saveBtn and saveBtn.Parent then saveBtn.Text = "SAVE" end end) end) end do
local row = mkRow(pageSYS, 34); mkLabel(row, "Reset All Configs"); local resetCfgBtn = Instance.new("TextButton", row); resetCfgBtn.Size = UDim2.new(0, 72, 0, 24); resetCfgBtn.Position = UDim2.new(1, -82, 0.5, -12); resetCfgBtn.BackgroundColor3 = Color3.fromRGB(238, 80, 80); resetCfgBtn.BackgroundTransparency = 0.05; resetCfgBtn.BorderSizePixel = 0; resetCfgBtn.Text = "RESET"; resetCfgBtn.TextColor3 = Color3.fromRGB(255, 255, 255); resetCfgBtn.Font = Enum.Font.GothamBold; resetCfgBtn.TextSize = 11; resetCfgBtn.ZIndex = 5; corner(resetCfgBtn, 8); stroke(resetCfgBtn, Color3.fromRGB(255, 140, 140), 1, 0.45)
resetCfgBtn.Activated:Connect(function() if S._anyKeyListening then return end resetCfgBtn.Text = "..."; local ok = F.resetAllConfig(); resetCfgBtn.Text = ok and "DONE" or "OK" task.delay(1.5, function() if resetCfgBtn and resetCfgBtn.Parent then resetCfgBtn.Text = "RESET" end end) end) end do
local row = mkRow(pageSYS, 28); local st = Instance.new("TextLabel", row); st.Size = UDim2.new(1, -12, 1, 0); st.Position = UDim2.new(0, 10, 0, 0); st.BackgroundTransparency = 1; st.Text = "Save: ready"; st.TextColor3 = COLORS.textDim; st.Font = Enum.Font.GothamMedium; st.TextSize = 11; st.TextXAlignment = Enum.TextXAlignment.Left; st.ZIndex = 5; UI.saveStatusLbl = st end task.defer(function() if UI.saveStatusLbl then UI.saveStatusLbl.Text = (S.autoSaveEnabled ~= false) and "Auto save: on" or "Auto save: off"; UI.saveStatusLbl.TextColor3 = COLORS.textDim end end) lo = 0 section(pageKEYS, "Speed Keybinds")
do local row = mkRow(pageKEYS, 34); mkLabel(row, "Speed Key"); mkKB(row, KB.SpeedToggle, function(k, isGp) if isGp then KB.SpeedToggle.gp = k; KB.SpeedToggle.kb = nil else KB.SpeedToggle.kb = k; KB.SpeedToggle.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Lagger Key"); mkKB(row, KB.LaggerToggle, function(k, isGp) if isGp then KB.LaggerToggle.gp = k; KB.LaggerToggle.kb = nil else KB.LaggerToggle.kb = k; KB.LaggerToggle.gp = nil end; F.saveConfig() end) end section(pageKEYS, "Combat Keybinds")
do local row = mkRow(pageKEYS, 34); mkLabel(row, "Bat V2 Key"); mkKB(row, KB.BatV2, function(k, isGp) if isGp then KB.BatV2.gp = k; KB.BatV2.kb = nil else KB.BatV2.kb = k; KB.BatV2.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Aimbot V2 Key"); mkKB(row, KB.AimbotV2, function(k, isGp) if isGp then KB.AimbotV2.gp = k; KB.AimbotV2.kb = nil else KB.AimbotV2.kb = k; KB.AimbotV2.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Auto Bat Key"); mkKB(row, KB.AutoBat, function(k, isGp) if isGp then KB.AutoBat.gp = k; KB.AutoBat.kb = nil else KB.AutoBat.kb = k; KB.AutoBat.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "TP Bat Key"); mkKB(row, KB.TPBat, function(k, isGp) if isGp then KB.TPBat.gp = k; KB.TPBat.kb = nil; TP_BAT_CONTROLLER = k else KB.TPBat.kb = k; KB.TPBat.gp = nil; TP_BAT_KEY = k end F.saveConfig() end) end
do local row = mkRow(pageKEYS, 34); mkLabel(row, "Insta Reset Key"); mkKB(row, KB.InstaReset, function(k, isGp) if isGp then KB.InstaReset.gp = k; KB.InstaReset.kb = nil else KB.InstaReset.kb = k; KB.InstaReset.gp = nil end; F.saveConfig() end) end section(pageKEYS, "Movement Keybinds") do local row = mkRow(pageKEYS, 34); mkLabel(row, "Auto Left Key"); mkKB(row, KB.AutoLeft, function(k, isGp) if isGp then KB.AutoLeft.gp = k; KB.AutoLeft.kb = nil else KB.AutoLeft.kb = k; KB.AutoLeft.gp = nil end; F.saveConfig() end) end
do local row = mkRow(pageKEYS, 34); mkLabel(row, "Auto Right Key"); mkKB(row, KB.AutoRight, function(k, isGp) if isGp then KB.AutoRight.gp = k; KB.AutoRight.kb = nil else KB.AutoRight.kb = k; KB.AutoRight.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Drop Key"); mkKB(row, KB.DropBrainrot, function(k, isGp) if isGp then KB.DropBrainrot.gp = k; KB.DropBrainrot.kb = nil else KB.DropBrainrot.kb = k; KB.DropBrainrot.gp = nil end; F.saveConfig() end) end
do local row = mkRow(pageKEYS, 34); mkLabel(row, "TP Down Key"); mkKB(row, KB.TPFloor, function(k, isGp) if isGp then KB.TPFloor.gp = k; KB.TPFloor.kb = nil else KB.TPFloor.kb = k; KB.TPFloor.gp = nil end; F.saveConfig() end) end do local row = mkRow(pageKEYS, 34); mkLabel(row, "Hide UI Key"); mkKB(row, KB.GuiHide, function(k, isGp) if isGp then KB.GuiHide.gp = k; KB.GuiHide.kb = nil else KB.GuiHide.kb = k; KB.GuiHide.gp = nil end; F.saveConfig() end) end 
-- ===== SKINS PAGE =====
do
local InsertService = game:GetService("InsertService")

-- ===================== RAINBOW TOOLS (Bat / Medusa coloridos) =====================
local RainbowTools = {}
do
    local SPEED, SPREAD, STEP = 0.35, 0.035, 1 / 40
    local enabled = false
    local tracked = setmetatable({}, { __mode = "k" })
    local watchers = setmetatable({}, { __mode = "k" })
    local unregister

    local function matchItem(inst)
        if not (inst:IsA("Tool") or inst:IsA("Model") or inst:IsA("Accessory") or inst:IsA("BasePart")) then return false end
        local n = tostring(inst.Name):lower()
        return (n:find("bat") ~= nil) or (n:find("slap") ~= nil) or (n:find("medusa") ~= nil)
    end

    local function classify(d)
        if d:IsA("MeshPart") then
            return { obj = d, kind = "part", props = { "Color", "Material", "TextureID" }, clearTexture = "TextureID" }
        elseif d:IsA("BasePart") then
            return { obj = d, kind = "part", props = { "Color", "Material" } }
        elseif d:IsA("SurfaceAppearance") then
            return { obj = d, kind = "surface", props = { "Parent" } }
        elseif d:IsA("Decal") or d:IsA("Texture") then
            return { obj = d, kind = "decal", props = { "Transparency" } }
        elseif d:IsA("SpecialMesh") then
            return { obj = d, kind = "vector", prop = "VertexColor", props = { "VertexColor", "TextureId" }, clearTexture = "TextureId" }
        elseif d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") then
            return { obj = d, kind = "sequence", prop = "Color", props = { "Color" } }
        elseif d:IsA("PointLight") or d:IsA("SpotLight") or d:IsA("SurfaceLight") then
            return { obj = d, kind = "color", prop = "Color", props = { "Color" } }
        elseif d:IsA("Highlight") then
            return { obj = d, kind = "color", prop = "FillColor", props = { "FillColor" } }
        end
        return nil
    end

    local function snapshot(node)
        node.original = {}
        for _, prop in ipairs(node.props) do
            local ok, val = pcall(function() return node.obj[prop] end)
            if ok then node.original[prop] = val end
        end
    end

    local function restoreNode(node)
        if not node.original then return end
        for prop, val in pairs(node.original) do
            pcall(function() node.obj[prop] = val end)
        end
    end

    local function applyOnce(node)
        if node.kind == "surface" then
            pcall(function() node.obj.Parent = nil end)
        elseif node.kind == "decal" then
            pcall(function() node.obj.Transparency = 1 end)
        elseif node.clearTexture then
            pcall(function() node.obj[node.clearTexture] = "" end)
        end
    end

    local function addNode(entry, d)
        local node = classify(d)
        if not node then return end
        snapshot(node)
        applyOnce(node)
        if node.kind == "part" then
            table.insert(entry.parts, node)
        elseif node.kind == "surface" or node.kind == "decal" then
            table.insert(entry.statics, node)
        else
            table.insert(entry.effects, node)
        end
    end

    local function register(root)
        if tracked[root] then return end
        local entry = { parts = {}, effects = {}, statics = {}, conns = {} }
        tracked[root] = entry
        for _, d in ipairs(root:GetDescendants()) do addNode(entry, d) end
        if root:IsA("BasePart") then addNode(entry, root) end
        table.insert(entry.conns, root.DescendantAdded:Connect(function(d) addNode(entry, d) end))
        table.insert(entry.conns, root.AncestryChanged:Connect(function(_, parent)
            if not parent then unregister(root, false) end
        end))
    end

    function unregister(root, doRestore)
        local entry = tracked[root]
        if not entry then return end
        for _, conn in ipairs(entry.conns) do pcall(function() conn:Disconnect() end) end
        if doRestore then
            for _, node in ipairs(entry.parts)   do restoreNode(node) end
            for _, node in ipairs(entry.effects) do restoreNode(node) end
            for _, node in ipairs(entry.statics) do restoreNode(node) end
        end
        tracked[root] = nil
    end

    local function tryRegister(inst)
        if not enabled then return end
        if matchItem(inst) then register(inst) end
    end

    local function unwatch(container)
        local conns = watchers[container]
        if not conns then return end
        for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
        watchers[container] = nil
    end

    local function watch(container)
        if not container or watchers[container] then return end
        watchers[container] = { container.ChildAdded:Connect(tryRegister) }
        for _, child in ipairs(container:GetChildren()) do tryRegister(child) end
    end

    local function watchAll()
        watch(LP:FindFirstChildOfClass("Backpack"))
        watch(LP.Character)
    end

    LP.ChildAdded:Connect(function(child)
        if enabled and child:IsA("Backpack") then watch(child) end
    end)

    LP.CharacterAdded:Connect(function(char)
        for root in pairs(tracked) do unregister(root, false) end
        for container in pairs(watchers) do unwatch(container) end
        if not enabled then return end
        watch(char)
        task.defer(function() if enabled then watchAll() end end)
    end)

    local acc = 0
    RunService.Heartbeat:Connect(function(dt)
        if not enabled then return end
        if next(tracked) == nil then return end
        acc = acc + dt
        if acc < STEP then return end
        acc = 0
        local baseHue = (tick() * SPEED) % 1
        for _, entry in pairs(tracked) do
            for i, node in ipairs(entry.parts) do
                local part = node.obj
                if part.Parent then
                    pcall(function() part.Color = Color3.fromHSV((baseHue + (i - 1) * SPREAD) % 1, 1, 1) end)
                end
            end
            for i, node in ipairs(entry.effects) do
                if node.obj.Parent then
                    local col = Color3.fromHSV((baseHue + (i - 1) * SPREAD) % 1, 1, 1)
                    if node.kind == "sequence" then
                        pcall(function() node.obj[node.prop] = ColorSequence.new(col) end)
                    elseif node.kind == "vector" then
                        pcall(function() node.obj[node.prop] = Vector3.new(col.R, col.G, col.B) end)
                    else
                        pcall(function() node.obj[node.prop] = col end)
                    end
                end
            end
        end
    end)

    task.spawn(function()
        while true do
            task.wait(10)
            for root in pairs(tracked) do if not root.Parent then unregister(root, false) end end
            for container in pairs(watchers) do if not container.Parent then unwatch(container) end end
        end
    end)

    function RainbowTools.setEnabled(on)
        on = on and true or false
        enabled = on
        S.rainbowToolsEnabled = on
        if on then
            watchAll()
        else
            for root in pairs(tracked) do unregister(root, true) end
            for container in pairs(watchers) do unwatch(container) end
        end
    end
    function RainbowTools.isEnabled() return enabled end
    _G.__PVSRainbowTools = RainbowTools
end

local SKIN_MEDUSA = {
{id=11563251, name="Medusa 1"},
}
local SKIN_BAT = {
{id=14052995337, name="Epic Katana", soundId="rbxassetid://111808555599832", c0=CFrame.new()},
{id=126653333198410, name="Bloody Katana", soundId="rbxassetid://111808555599832", c0=CFrame.new()},
}
local SKIN_BAT_BY_ID = {}
for _, skin in ipairs(SKIN_BAT) do SKIN_BAT_BY_ID[tostring(skin.id)] = skin end
local batSkinSoundConnections = setmetatable({}, {__mode = "k"})
local function getBatSkinConfig(assetId)
return SKIN_BAT_BY_ID[tostring(tonumber(tostring(assetId):match("%d+")) or assetId)]
end
local function setBatSkinSound(tool, assetId)
if not tool then return end
local config = getBatSkinConfig(assetId)
local desired = config and config.soundId or nil
tool:SetAttribute("PVSCurrentBatSkinId", desired and tostring(config.id) or nil)
for _, sound in ipairs(tool:GetDescendants()) do
if sound:IsA("Sound") and sound.Name == "Slash" then
local original = sound:GetAttribute("PVSOriginalSlashSound")
if desired then
if original == nil then sound:SetAttribute("PVSOriginalSlashSound", sound.SoundId) end
sound.SoundId = desired
elseif original ~= nil then
sound.SoundId = original
sound:SetAttribute("PVSOriginalSlashSound", nil)
end
end
end
if not batSkinSoundConnections[tool] then
batSkinSoundConnections[tool] = tool.DescendantAdded:Connect(function(object)
if not object:IsA("Sound") or object.Name ~= "Slash" then return end
local activeId = tool:GetAttribute("PVSCurrentBatSkinId")
if activeId then task.defer(setBatSkinSound, tool, activeId) end
end)
end
end
local function loadAssetObjects(assetId)
assetId = tonumber(tostring(assetId):match("%d+"))
if not assetId then return nil end
local ok, res = pcall(function()
return game:GetObjects("rbxassetid://" .. tostring(assetId))
end)
if ok and type(res) == "table" and #res > 0 then return res end
ok, res = pcall(function() return InsertService:LoadAsset(tonumber(assetId)) end)
if ok and res then
if res:IsA("Model") then
local children = res:GetChildren()
if #children > 0 then return children end
return { res }
end
return { res }
end
return nil
end
local function getCharModel()
return workspace:FindFirstChild(LP.Name) or LP.Character
end
local function getBatTool()
local model = getCharModel()
if model then
local bat = model:FindFirstChild("Bat")
if bat then return bat end
end
local bp = LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
if bp then
local bat = bp:FindFirstChild("Bat")
if bat then return bat end
end
return nil
end
local function getMedusaTool()
local model = getCharModel()
if model then
local med = model:FindFirstChild("Medusa's Head")
if med then return med end
end
local bp = LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
if bp then
local med = bp:FindFirstChild("Medusa's Head")
if med then return med end
end
return nil
end
local function clearGearVisual(tool)
if not tool then return end
pcall(function()
local folder = tool:FindFirstChild("Hub073GearVisual")
if folder then folder:Destroy() end
local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart")
if handle then
for _, ch in ipairs(handle:GetChildren()) do
if ch.Name == "Hub073GearMesh" or (ch:IsA("SpecialMesh") and ch:GetAttribute("Hub073")) then
ch:Destroy()
end
end
local orig = tool:GetAttribute("Hub073OrigHandleTrans")
if orig ~= nil then
handle.Transparency = orig
elseif handle.Transparency >= 0.99 then
handle.Transparency = 0
end
end
end)
end
local function applyAssetToTool(tool, assetId)
if not tool or not assetId then return false end
if tool:GetAttribute("Hub073Applying") then return false end
tool:SetAttribute("Hub073Applying", true)
assetId = tonumber(tostring(assetId):match("%d+")) or assetId
local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart")
if not handle then
tool:SetAttribute("Hub073Applying", nil)
return false
end
local success = false
pcall(function()
clearGearVisual(tool)
if tool:GetAttribute("Hub073OrigHandleTrans") == nil then
tool:SetAttribute("Hub073OrigHandleTrans", handle.Transparency)
end
local objs = loadAssetObjects(assetId)
if not objs or #objs == 0 then return end
local folder = Instance.new("Folder")
folder.Name = "Hub073GearVisual"
folder.Parent = tool
local srcTool, srcHandle
for _, o in ipairs(objs) do
if o:IsA("Tool") then
srcTool = o
srcHandle = o:FindFirstChild("Handle") or o:FindFirstChildWhichIsA("BasePart")
break
end
local t = o:FindFirstChildOfClass("Tool") or o:FindFirstChildWhichIsA("Tool", true)
if t then
srcTool = t
srcHandle = t:FindFirstChild("Handle") or t:FindFirstChildWhichIsA("BasePart")
break
end
end
if not srcHandle then
for _, o in ipairs(objs) do
if o:IsA("BasePart") then srcHandle = o; break end
local p = o:FindFirstChildWhichIsA("BasePart", true)
if p then srcHandle = p; break end
end
end
local skinConfig = tool.Name == "Bat" and getBatSkinConfig(assetId) or nil
local orientFix = skinConfig and skinConfig.c0 or CFrame.new()
local parts = {}
local root = srcTool or objs[1]
if root then
if root:IsA("BasePart") then table.insert(parts, root) end
if root:IsA("Accessory") then
local ah = root:FindFirstChild("Handle")
if ah then table.insert(parts, ah) end
end
for _, d in ipairs(root:GetDescendants()) do
if d:IsA("BasePart") then table.insert(parts, d) end
end
end
if #parts == 0 and srcHandle then
table.insert(parts, srcHandle)
end
local seen = {}
local unique = {}
for _, p in ipairs(parts) do
if not seen[p] then
seen[p] = true
table.insert(unique, p)
end
end
parts = unique
if #parts > 0 then
handle.Transparency = 1
local pivot = srcHandle or parts[1]
for _, src in ipairs(parts) do
local okc, clone = pcall(function() return src:Clone() end)
if okc and clone then
clone.Name = "GV_" .. tostring(src.Name)
clone.Anchored = false
clone.CanCollide = false
clone.Massless = true
pcall(function()
clone.CanQuery = false
clone.CanTouch = false
end)
local rel = pivot.CFrame:ToObjectSpace(src.CFrame)
clone.CFrame = handle.CFrame * orientFix * rel
clone.Parent = folder
local w = Instance.new("Weld")
w.Name = "Hub073GearWeld"
w.Part0 = handle
w.Part1 = clone
w.C0 = orientFix * rel
w.C1 = CFrame.new()
w.Parent = clone
success = true
end
end
elseif srcHandle then
local mesh = srcHandle:FindFirstChildOfClass("SpecialMesh")
if mesh then
local m = mesh:Clone()
m.Name = "Hub073GearMesh"
m:SetAttribute("Hub073", true)
m.Parent = handle
success = true
end
for _, d in ipairs(srcHandle:GetChildren()) do
if d:IsA("Decal") or d:IsA("Texture") then
pcall(function() d:Clone().Parent = handle end)
end
end
pcall(function()
handle.Color = srcHandle.Color
handle.Material = srcHandle.Material
handle.Reflectance = srcHandle.Reflectance
end)
end
for _, o in ipairs(objs) do
pcall(function() o:Destroy() end)
end
end)
tool:SetAttribute("Hub073Applying", nil)
if success and tool.Name == "Bat" then setBatSkinSound(tool, assetId) end
return success
end
local function makeSkinBtn(parent, item, category)
local row = mkRow(parent, 34)
local lbl = Instance.new("TextLabel", row)
lbl.Size = UDim2.new(1, -90, 1, 0)
lbl.Position = UDim2.new(0, 12, 0, 0)
lbl.BackgroundTransparency = 1
lbl.Text = item.name
lbl.TextColor3 = COLORS.white
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 11
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.ZIndex = 5
local applyBtn = Instance.new("TextButton", row)
applyBtn.Size = UDim2.new(0, 70, 0, 24)
applyBtn.Position = UDim2.new(1, -80, 0.5, -12)
applyBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
applyBtn.BorderSizePixel = 0
applyBtn.Text = "APPLY"
applyBtn.TextColor3 = (COLORS.accentStrong or COLORS.white)
applyBtn.Font = Enum.Font.GothamBold
applyBtn.TextSize = 11
applyBtn.ZIndex = 6
applyBtn.AutoButtonColor = true
corner(applyBtn, 7)
stroke(applyBtn, COLORS.stroke, 1, 0.55)
applyBtn.MouseButton1Click:Connect(function()
if S._anyKeyListening then return end
applyBtn.Text = "..."
local ok = false
pcall(function()
local tool = nil
if category == "medusa" then
tool = getMedusaTool()
else
tool = getBatTool()
end
if tool then
ok = applyAssetToTool(tool, item.id)
end
end)
if ok then
if category == "medusa" then S.savedMedusaSkin = item.id else S.savedBatSkin = item.id end
pcall(function() if F.saveConfig then F.saveConfig(true) end end)
end
applyBtn.Text = ok and "OK" or "FAIL"
task.delay(1.2, function()
if applyBtn and applyBtn.Parent then applyBtn.Text = "APPLY" end
end)
end)
return row
end
lo = 0
section(pageSKINS, "Medusa")
for _, item in ipairs(SKIN_MEDUSA) do
makeSkinBtn(pageSKINS, item, "medusa")
end
section(pageSKINS, "Bat")
for _, item in ipairs(SKIN_BAT) do
makeSkinBtn(pageSKINS, item, "bat")
end
section(pageSKINS, "Color")
VS.setRainbowToolsVisual = mkToggle(pageSKINS, "Bat & Medusa Colorido", function(on)
    S.rainbowToolsEnabled = on
    pcall(function() RainbowTools.setEnabled(on) end)
    pcall(function() if F.saveConfig then F.saveConfig(true) end end)
end)
if S.rainbowToolsEnabled then
    pcall(function() VS.setRainbowToolsVisual(true) end)
    pcall(function() RainbowTools.setEnabled(true) end)
end


-- =====================================================================
-- ANTI LAG ULTRA
-- =====================================================================
local _alSaved = setmetatable({}, { __mode = "k" })
local _alDetached = {}
local _alAnimators = setmetatable({}, { __mode = "k" })
local _alStoppedTracks = setmetatable({}, { __mode = "k" })
local _alGeneration = 0
local _alScanCancel = nil
local _alConns = {}
local _alLightOrig = nil
local _alRunning = false

local AL_LOW_FLAGS = {
    {"DFIntClusterSenderMaxJoinBandwidthBps", "2100000000"},
    {"DFIntClusterSenderMaxUpdateBandwidthBps", "2100000000"},
    {"DFIntServerFramesBetweenJoins", "1"},
    {"DFIntRaknetBandwidthInfluxHundredthsPercentageV2", "10000"},
    {"DFIntConnectionMTUSize", "1400"},
    {"FIntRakNetResendBufferArrayLength", "1024"},
    {"DFIntRakNetNakResendDelayMsMax", "1"},
    {"DFIntWaitOnUpdateNetworkLoopEndedMS", "100"},
    {"DFIntWaitOnRecvFromLoopEndedMS", "100"},
    {"DFIntLargePacketQueueSizeCutoffMB", "1000"},
    {"DFIntSendRakNetStatsInterval", "2147483647"},
    {"DFIntRakNetLoopMs", "1"},
    {"DFIntRakNetSelectTimeoutMs", "1"},
    {"DFIntNetworkClusterPacketCacheNumParallelTasks", "8"},
    {"DFIntReplicationDataCacheNumParallelTasks", "8"},
    {"DFIntMegaReplicatorNumParallelTasks", "16"},
    {"DFIntMaxProcessPacketsStepsPerCyclic", "512"},
    {"DFIntMaxProcessPacketsStepsAccumulated", "0"},
    {"DFIntMaxProcessPacketsJobScaling", "1000"},
    {"DFIntClientPacketMaxFrameMicroseconds", "200000"},
    {"DFIntClientPacketExcessMicroseconds", "10000"},
    {"DFIntClientPacketMinMicroseconds", "1"},
    {"DFIntClientPacketMaxDelayMs", "1"},
    {"DFIntMaxWaitTimeBeforeForcePacketProcessMS", "1"},
    {"DFIntMaxFrameBufferSize", "4"},
    {"DFIntBufferCompressionThreshold", "100"},
    {"DFIntOverrideISRReplicatorStepBandwidthBytes", "131072"},
    {"DFIntTaskSchedulerJobInitThreads", "8"},
    {"DFIntTaskSchedulerJobInGameThreads", "8"},
    {"FIntTaskSchedulerAutoThreadLimit", "16"},
    {"FIntTaskSchedulerAsyncTasksMinimumThreadCount", "4"},
    {"DFIntRuntimeConcurrency", "16"},
    {"FIntSimWorldTaskQueueParallelTasks", "20"},
    {"DFIntHttpBatchLimit", "256"},
    {"FIntHttpBatchLimit", "256"},
    {"DFIntHttpCurlConnectionCacheSize", "512"},
    {"FIntDefaultMeshCacheSizeMB", "512"},
    {"DFIntMemCacheMaxCapacityMB", "256"},
    {"DFIntNumAssetsMaxToPreload", "1"},
    {"DFFlagEnableSoundPreloading", "false"},
    {"FFlagSlimContentProvider", "true"},
    {"DFFlagDebugSkipMeshVoxelizer", "true"},
    {"DFFlagTextureQualityOverrideEnabled", "true"},
    {"DFIntTextureQualityOverride", "0"},
    {"FIntDebugTextureManagerSkipMips", "7"},
    {"DFIntDebugLimitMinTextureResolutionWhenSkipMips", "8"},
    {"FFlagTM2SkipMipsForUnstreamable2", "true"},
    {"DFFlagDoNotSkipMipsBasedOnSystemMemoryPS", "true"},
    {"FFlagRenderUseTextureManager224", "false"},
    {"DFIntDebugFRMQualityLevelOverride", "1"},
    {"DFFlagDebugPauseVoxelizer", "true"},
    {"FFlagFastGPULightCulling3", "true"},
    {"FIntRenderLocalLightFadeInMs", "0"},
    {"FIntRenderLocalLightUpdatesMax", "1"},
    {"FIntRenderShadowmapBias", "0"},
    {"FIntSSAOMipLevels", "0"},
    {"FIntDebugForceMSAASamples", "1"},
    {"FIntDebugFRMOptionalMSAALevelOverride", "0"},
    {"FIntRobloxGuiBlurIntensity", "0"},
    {"FIntFRMMinGrassDistance", "0"},
    {"FIntFRMMaxGrassDistance", "0"},
    {"DFFlagCoreScriptTelemetry2", "false"},
    {"DFFlagBrowserTrackerIdTelemetryEnabled", "false"},
    {"FFlagPerfDataOnTelemetryV2", "false"},
    {"FFlagSendRenderFidelityTelemetry2", "false"},
    {"FFlagEnableTelemetryServiceMemoryCPUInfo", "false"},
    {"DFIntTelemetryProfilerHundredthsPercentage", "0"},
    {"FIntTelemetryProfilerFrequency", "0"},
    {"FIntPerformanceTelemetryQueueProcessLimit", "0"},
    {"DFIntContentProviderPreloadHangTelemetryHundredthsPercentage", "0"},
}

local function _alApplyLowFlags()
    local env = (getgenv and getgenv()) or _G
    local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
    local getter = rawget(env, "getfflag") or rawget(_G, "get_fflag")
    if type(setter) ~= "function" then return end
    for _, flag in ipairs(AL_LOW_FLAGS) do
        local canSet = true
        if type(getter) == "function" then
            local ok, current = pcall(getter, flag[1])
            canSet = ok and current ~= nil
        end
        if canSet then pcall(setter, flag[1], tostring(flag[2])) end
    end
end

local function _alSaveLighting()
    if _alLightOrig then return end
    _alLightOrig = {
        Brightness = Lighting.Brightness,
        ClockTime = Lighting.ClockTime,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        Ambient = Lighting.Ambient,
        GlobalShadows = Lighting.GlobalShadows,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        FogStart = Lighting.FogStart,
        FogEnd = Lighting.FogEnd,
    }
end

local function _alApplyLowPermanentSettings()
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    pcall(function()
        UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.FogStart = 0
        Lighting.FogEnd = 1e10
    end)
    pcall(function()
        local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
        if atmosphere then
            atmosphere.Density = 0
            atmosphere.Glare = 0
            atmosphere.Haze = 0
        end
    end)
    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.Decoration = false
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then clouds.Enabled = false end
        end
    end)
end

local function _alChange(object, property, value)
    pcall(function()
        local original = object[property]
        if original == value then return end
        object[property] = value
        local bucket = _alSaved[object]
        if not bucket then bucket = {}; _alSaved[object] = bucket end
        if not bucket[property] then bucket[property] = { value = original } end
    end)
end

local function _alIsProtectedVisual(object)
    local char = LP.Character
    if char and (object == char or object:IsDescendantOf(char)) then return true end
    local parent = object
    while parent and parent ~= workspace do
        if parent:IsA("LayerCollector") or parent:IsA("GuiObject") or parent:IsA("GuiBase2d") then
            return true
        end
        local name = parent.Name or ""
        if name:match("^Crystal") or name:match("^Eclipse") or name:match("^ESP_")
            or name:match("^BloodHounds") or name:match("^Yout") then
            return true
        end
        parent = parent.Parent
    end
    return false
end

function applyAntiLagDerender(obj)
    pcall(function()
        if not _alRunning then return end
        if _alIsProtectedVisual(obj) then return end

        if obj:IsA("Terrain") then
            _alChange(obj, "Decoration", false)
            _alChange(obj, "WaterWaveSize", 0)
            _alChange(obj, "WaterWaveSpeed", 0)
            _alChange(obj, "WaterReflectance", 0)
            _alChange(obj, "WaterTransparency", 1)
        end
        if obj:IsA("BasePart") then
            _alChange(obj, "Material", Enum.Material.Plastic)
            _alChange(obj, "MaterialVariant", "")
            _alChange(obj, "Reflectance", 0)
            _alChange(obj, "CastShadow", false)
            if obj:IsA("MeshPart") then
                _alChange(obj, "TextureID", "")
                _alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
                _alChange(obj, "DoubleSided", false)
            elseif obj:IsA("PartOperation") then
                _alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
            end
        elseif obj:IsA("SpecialMesh") then
            _alChange(obj, "TextureId", "")
        elseif obj:IsA("SurfaceAppearance") then
            _alDetached[obj] = true
            _alChange(obj, "Parent", nil)
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            _alChange(obj, "Transparency", 1)
            _alChange(obj, "Texture", "")
        elseif obj:IsA("ParticleEmitter") then
            _alChange(obj, "Enabled", false)
            _alChange(obj, "Rate", 0)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Trail") then
            _alChange(obj, "Enabled", false)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke")
            or obj:IsA("Sparkles") or obj:IsA("Light") or obj:IsA("PostEffect")
            or obj:IsA("Clouds") then
            _alChange(obj, "Enabled", false)
        elseif obj:IsA("Atmosphere") then
            _alChange(obj, "Density", 0)
            _alChange(obj, "Haze", 0)
            _alChange(obj, "Glare", 0)
        elseif obj:IsA("Sky") then
            for _, face in ipairs({"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp","SunTextureId","MoonTextureId"}) do
                _alChange(obj, face, "")
            end
            _alChange(obj, "StarCount", 0)
            _alChange(obj, "CelestialBodiesShown", false)
        elseif obj:IsA("Shirt") then
            _alChange(obj, "ShirtTemplate", "")
        elseif obj:IsA("Pants") then
            _alChange(obj, "PantsTemplate", "")
        elseif obj:IsA("ShirtGraphic") then
            _alChange(obj, "Graphic", "")
        elseif obj:IsA("Animator") then
            if not _alAnimators[obj] then
                local char = LP.Character
                if not (char and obj:IsDescendantOf(char)) then
                    _alAnimators[obj] = true
                    local token = _alGeneration
                    local ok, conn = pcall(function()
                        return obj.AnimationPlayed:Connect(function(track)
                            if not _alRunning or _alGeneration ~= token then return end
                            task.defer(function()
                                if _alRunning and _alGeneration == token then
                                    pcall(function() track:Stop(0) end)
                                end
                            end)
                        end)
                    end)
                    if ok then table.insert(_alConns, conn) end
                    pcall(function()
                        for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
                            if track.IsPlaying then
                                _alStoppedTracks[track] = {
                                    animator = obj,
                                    time = track.TimePosition,
                                    speed = track.Speed,
                                }
                                track:Stop(0)
                            end
                        end
                    end)
                end
            end
        end
    end)
end

function enableAntiLag()
    if _alRunning then return end
    _alRunning = true
    antiLagEnabled = true
    _alGeneration = _alGeneration + 1
    local token = _alGeneration

    _alSaveLighting()
    _alApplyLowFlags()
    _alApplyLowPermanentSettings()

    for _, delaySeconds in ipairs({2, 6, 12, 20}) do
        task.delay(delaySeconds, function()
            if _alRunning and _alGeneration == token then
                _alApplyLowFlags()
            end
        end)
    end

    pcall(function() game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen() end)

    table.insert(_alConns, workspace.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))
    table.insert(_alConns, Lighting.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))

    local function walkBatched(roots, apply, shouldContinue)
        task.spawn(function()
            local pending = {}
            for _, root in ipairs(roots) do
                if root then
                    local ok, children = pcall(function() return root:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                end
            end
            while #pending > 0 and _alRunning and _alGeneration == token and shouldContinue() do
                local deadline = os.clock() + 0.0008
                while #pending > 0 and os.clock() < deadline do
                    local obj = table.remove(pending)
                    pcall(apply, obj)
                    local ok, children = pcall(function() return obj:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                end
                RunService.Heartbeat:Wait()
            end
        end)
    end

    walkBatched({workspace, Lighting}, applyAntiLagDerender, function()
        return _alRunning and _alGeneration == token
    end)
end

function disableAntiLag()
    if not _alRunning then
        antiLagEnabled = false
        return
    end
    _alRunning = false
    antiLagEnabled = false
    _alGeneration = _alGeneration + 1

    if _alScanCancel then pcall(_alScanCancel); _alScanCancel = nil end

    for _, conn in ipairs(_alConns) do pcall(function() conn:Disconnect() end) end
    _alConns = {}

    for object, properties in pairs(_alSaved) do
        for property, original in pairs(properties) do
            pcall(function() object[property] = original.value end)
        end
    end
    _alSaved = setmetatable({}, { __mode = "k" })
    _alDetached = {}
    _alAnimators = setmetatable({}, { __mode = "k" })

    for track, state in pairs(_alStoppedTracks) do
        pcall(function()
            if state.animator.Parent and not track.IsPlaying then
                track:Play(0, 1, state.speed)
                track.TimePosition = state.time
            end
        end)
    end
    _alStoppedTracks = setmetatable({}, { __mode = "k" })

    if _alLightOrig then
        pcall(function()
            Lighting.Brightness = _alLightOrig.Brightness
            Lighting.ClockTime = _alLightOrig.ClockTime
            Lighting.OutdoorAmbient = _alLightOrig.OutdoorAmbient
            Lighting.Ambient = _alLightOrig.Ambient
            Lighting.GlobalShadows = _alLightOrig.GlobalShadows
            Lighting.EnvironmentDiffuseScale = _alLightOrig.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = _alLightOrig.EnvironmentSpecularScale
            Lighting.FogStart = _alLightOrig.FogStart
            Lighting.FogEnd = _alLightOrig.FogEnd
        end)
    end
end


-- ===================== BLEED SKINS (073 SYSTEM) =====================
local BLEED_PACKS = {
    ["Bleed 1"] = {
        accessory = 306969564,
        offset = Vector3.new(0, 0.3, 0),
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        shirt = "http://www.roblox.com/asset/?id=10632503795",
        pants = "http://www.roblox.com/asset/?id=123161592384863",
        korblox = "right",
        thumbId = 306969564,
    },
    ["Bleed 2"] = {
        accessory = 1744060292,
        offset = Vector3.new(0, 1.4, -0.2),
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        shirt = "http://www.roblox.com/asset/?id=11526718530",
        pants = "http://www.roblox.com/asset/?id=93710523210027",
        korblox = "right",
        thumbId = 1744060292,
    },
    ["Bleed 3"] = {
        accessory = 112564966849233,
        offset = Vector3.new(0, 0.6, 0),
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        shirt = "http://www.roblox.com/asset/?id=11849088376",
        pants = "http://www.roblox.com/asset/?id=16534673928",
        korblox = "right",
        thumbId = 112564966849233,
    },
    ["Bleed 4"] = {
        accessory = 10159600649,
        offset = Vector3.new(0, 1, -0.2),
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        shirt = "http://www.roblox.com/asset/?id=9683332638",
        pants = "http://www.roblox.com/asset/?id=93182020184041",
        thumbId = 10159600649,
    },
    ["Bleed 5"] = {
        accessory = 8349240186,
        offset = Vector3.new(0, 0.9, 0),
        headMesh = "https://assetdelivery.roblox.com/v1/asset/?id=16673245747",
        shirt = "http://www.roblox.com/asset/?id=11926549070",
        pants = "http://www.roblox.com/asset/?id=13189494471",
        thumbId = 8349240186,
    },
    ["Bleed 6"] = {
        accessory = 121097973925756,
        offset = Vector3.new(0, 0.9, 0),
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        shirt = "http://www.roblox.com/asset/?id=123181702116947",
        pants = "http://www.roblox.com/asset/?id=93330291631062",
        thumbId = 121097973925756,
    },
    ["Bleed 7"] = {
        custom = "homero",
        thumbId = 103227869700418,
    },
}

local _accOriginalOutfit = { shirt = nil, pants = nil }
local _accOriginalAccessories = {}
local activeBleedPack = "Off"

local function saveOriginalOutfit(char)
    if not char then return end
    local shirt = char:FindFirstChildWhichIsA("Shirt")
    local pants = char:FindFirstChildWhichIsA("Pants")
    _accOriginalOutfit.shirt = shirt and shirt.ShirtTemplate or nil
    _accOriginalOutfit.pants = pants and pants.PantsTemplate or nil
end

local function restoreOriginalOutfit(char)
    if not char then return end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Shirt") or obj:IsA("Pants") then obj:Destroy() end
    end
    if _accOriginalOutfit.shirt then
        local s = Instance.new("Shirt"); s.ShirtTemplate = _accOriginalOutfit.shirt; s.Parent = char
    end
    if _accOriginalOutfit.pants then
        local p = Instance.new("Pants"); p.PantsTemplate = _accOriginalOutfit.pants; p.Parent = char
    end
end

local function saveOriginalAccessories(char)
    _accOriginalAccessories = {}
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Hat") then
            table.insert(_accOriginalAccessories, child:Clone())
        end
    end
end

local function restoreOriginalAccessories(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Hat") or child.Name == "073Accessory" then
            child:Destroy()
        end
    end
    for _, clone in ipairs(_accOriginalAccessories) do
        if clone and clone.Parent == nil then
            local newAcc = clone:Clone()
            newAcc.Parent = char
        end
    end
end

local function clearAllPack(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Hat") or child.Name == "073Accessory" then
            child:Destroy()
        end
        if tostring(child.Name):find("Korblox_") or tostring(child.Name):find("Headless_") then
            child:Destroy()
        end
    end
    for _, partName in ipairs({"Head","LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"}) do
        local part = char:FindFirstChild(partName)
        if part and part:IsA("BasePart") then part.Transparency = 0 end
    end
end

local function applyBleed(packName)
    local config = BLEED_PACKS[packName]
    if not config then return false end
    local char = LP.Character
    if not char then return false end
    if config.custom == "homero" then
        local ok = pcall(function() applyHomeroOutfit(char) end)
        return ok
    end
    local head = char:FindFirstChild("Head") or char:WaitForChild("Head", 8)
    if not head then return false end

    if config.headMesh then
        local done = false
        if head:IsA("MeshPart") then
            done = pcall(function()
                head.MeshId = config.headMesh
                if config.headTexture then head.TextureID = config.headTexture end
            end)
        end
        if not done then
            local sm = head:FindFirstChildWhichIsA("SpecialMesh") or Instance.new("SpecialMesh")
            sm.Parent = head
            sm.MeshType = Enum.MeshType.FileMesh
            sm.MeshId = config.headMesh
            sm.TextureId = config.headTexture or ""
        end
    end

    if config.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"; s.ShirtTemplate = config.shirt; s.Parent = char
    end
    if config.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"; p.PantsTemplate = config.pants; p.Parent = char
    end

    if config.accessory and head then
        local old = char:FindFirstChild("073Accessory")
        if old then old:Destroy() end
        local objs = loadAssetObjects(config.accessory)
        if objs then
            local handle
            for _, o in ipairs(objs) do
                if o:IsA("BasePart") then handle = o; break end
                local f = o:FindFirstChildWhichIsA("BasePart", true)
                if f then handle = f; break end
            end
            if handle then
                local h = handle:Clone()
                h.Name = "073Accessory"
                h.CanCollide = false; h.Anchored = false; h.Massless = true
                h.Parent = char
                local weld = Instance.new("Weld")
                weld.Part0 = head; weld.Part1 = h
                weld.C0 = CFrame.new(config.offset or Vector3.zero)
                weld.Parent = h
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end

    if config.korblox == "right" or config.korblox == "left" then
        local side = config.korblox
        local ids = { left = 139607673, right = 139607718 }
        local targets = { left = "LeftUpperLeg", right = "RightUpperLeg" }
        local hides = {
            left = {"LeftUpperLeg","LeftLowerLeg","LeftFoot"},
            right = {"RightUpperLeg","RightLowerLeg","RightFoot"},
        }
        local targetPart = char:FindFirstChild(targets[side])
        if targetPart then
            for _, partName in ipairs(hides[side]) do
                local limb = char:FindFirstChild(partName)
                if limb and limb:IsA("BasePart") then limb.Transparency = 1 end
            end
            local objects = loadAssetObjects(ids[side])
            if objects and #objects > 0 then
                local assetModel = objects[1]
                local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true)
                if mainMesh then
                    mainMesh.Name = "Korblox_" .. side
                    mainMesh.CanCollide = false; mainMesh.Massless = true
                    mainMesh.CFrame = targetPart.CFrame
                    local weld = Instance.new("WeldConstraint")
                    weld.Part0 = targetPart; weld.Part1 = mainMesh; weld.Parent = mainMesh
                    assetModel.Parent = char
                end
            end
        end
    end
    return true
end

local function applyPack(packName)
    local char = LP.Character
    if not char then return end
    if packName == "Off" or not packName then
        if activeBleedPack == "Bleed 7" then
            pcall(function() if YoutSetOutfitIndex then YoutSetOutfitIndex(1) end end)
        end
        clearAllPack(char)
        restoreOriginalOutfit(char)
        restoreOriginalAccessories(char)
        activeBleedPack = "Off"
        return
    end
    if not _accOriginalOutfit.shirt and not _accOriginalOutfit.pants then
        saveOriginalOutfit(char)
    end
    if #_accOriginalAccessories == 0 then
        saveOriginalAccessories(char)
    end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Shirt") or obj:IsA("Pants") then obj:Destroy() end
    end
    clearAllPack(char)
    if applyBleed(packName) then
        activeBleedPack = packName
    end
end

local stopVX7OutfitForBleed
local function togglePack(packName)
    if stopVX7OutfitForBleed then stopVX7OutfitForBleed() end
    if activeBleedPack == packName then
        applyPack("Off")
    else
        applyPack(packName)
    end
    S.savedBleedPack = activeBleedPack
    pcall(function() if F.saveConfig then F.saveConfig(true) end end)
end

-- Reaplicar skin apos respawn
LP.CharacterAdded:Connect(function(char)
    task.wait(0.7)
    if activeBleedPack and activeBleedPack ~= "Off" then
        applyPack(activeBleedPack)
    end
end)


-- VX7 outfit engine (the outfit entries only; Katana and Custom are excluded)
local function createVX7OutfitEngine()
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local InsertService = game:GetService("InsertService")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")
local huiOk, huiResult = pcall(function() return gethui and gethui() end)
local CoreGui = huiOk and huiResult or game:GetService("CoreGui")
local LP = Players.LocalPlayer
local OUTFITS = {
{
id = 10997283529,
label = "ALIEN",
hideOriginal = false,
hideOriginalHead = true,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
items = {10997283529, 125085889448130},
},
{
label = "OUTFIT",
hideOriginal = false,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
items = {125157548394108, 123231522991173, 74827642361405},
},
{
label = "OUTFIT 2",
hideOriginal = false,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
scales = {HeightScale = 1, WidthScale = 0.85, DepthScale = 0.88, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.85},
face = 86109936998865,
faceMode = "decal",
items = {136644276218918, 132022106987543, 131740907052260},
},
{
label = "OUTFIT 3",
hideOriginal = false,
headless = true,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
scales = {HeightScale = 1, WidthScale = 0.82, DepthScale = 0.85, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.9},
layeredPuffiness = 0,
items = {119331031817124, 84952305140948},
},
{
label = "OUTFIT 4",
hideOriginal = false,
headless = true,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
scales = {HeightScale = 1, WidthScale = 0.82, DepthScale = 0.85, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.9},
layeredPuffiness = 0,
items = {18902416696, 17739456422, 116750288839357, 12842417046, 122223069519702},
},
{
label = "OUTFIT 5",
hideOriginal = false,
clearOriginalWearables = true,
items = {13935333090, 16110951997, 10632503818},
},
{
label = "OUTFIT 6",
hideOriginal = false,
headless = true,
clearOriginalWearables = true,
items = {74891470, 4390891467, 91274263831244, 128424248603010, 91151766440767, 17044638424},
},
{
label = "VX7",
hideOriginal = false,
headless = true,
hideRightLeg = true,
localOnly = true,
clearOriginalWearables = true,
items = {76479271580913, 1402432199, 140627490971265, 128912609563885, 17449551560, 5796531729, 139607718},
},
{
label = "NEW SKIN",
localOnly = true,
preserveRig = true,
hideOriginal = false,
hideLeftLeg = true,
hideRightLeg = true,
clearOriginalWearables = true,
items = {70414871864071,14863917259,133498027006138,82277826177074},
accessorySlots = {[70414871864071]=Enum.AccessoryType.Waist,[14863917259]=Enum.AccessoryType.Neck,
[133498027006138]=Enum.AccessoryType.Shoulder,[82277826177074]=Enum.AccessoryType.Sweater},
},
-- Skin Changer catalog imported from Zurich; these entries remain local-only.
{label = "ZURICH THEME", skinChanger = true, shirtId = 9733132546, pantsId = 101481154733615,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {111149505826763}},
{label = "BLACK / BLUE", skinChanger = true, shirtId = 9733132546, pantsId = 101481154733615,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {111149505826763}},
{label = "BLACK / RED", skinChanger = true, shirtId = 10796276786, pantsId = 101481154733615,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {111149505826763}},
{label = "BLACK / WHITE", skinChanger = true, shirtId = 8844377623, pantsId = 101481154733615,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {111149505826763}},
{label = "WHITE / BLUE", skinChanger = true, shirtId = 16107371158, pantsId = 101481154733615,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {111149505826763}},
{label = "WHITE / RED", skinChanger = true, shirtId = 15970848598, pantsId = 101481154733615,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {111149505826763}},
{label = "WHITE / BLACK", skinChanger = true, shirtId = 8844377623, pantsId = 101481154733615,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {111149505826763}},
{label = "GATO MEME", skinChanger = true, shirtId = 130666125397672, pantsId = 91321960147976,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {111553288808103, 17274218093, 17387240647}},
{label = "BATMAN", skinChanger = true, shirtId = 77038549270215, pantsId = 16717004839,
 torsoMeshId = "http://www.roblox.com/asset/?id=1660648364", skinAccessories = {127788745429250, 143803235928952}},
{label = "MONSTER KORBLOX", skinChanger = true, shirtId = 7884186381, pantsId = 13063157758,
 headless = true, korblox = true, skinAccessories = {8261840689}},
{label = "HORNED KORBLOX", skinChanger = true, shirtId = 9683332649, pantsId = 13063157758,
 headless = true, korblox = true, skinAccessories = {91950080535908, 96954292222783, 17309352545, 132404403424262}},
}
local BODY_PART_NAMES = {
Head = true, UpperTorso = true, LowerTorso = true, Torso = true,
LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
RightUpperArm = true, RightLowerArm = true, RightHand = true,
LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
["Left Arm"] = true, ["Right Arm"] = true,
["Left Leg"] = true, ["Right Leg"] = true,
}
local PART_NAME_ALIASES = {
["Korblox-Deathspeaker-Right-Leg"] = "RightUpperLeg",
}
local state = {
enabled = false,
selected = 1,
visuals = {},
hidden = {},
wearableConn = nil,
headlessConn = nil,
headlessLoop = nil,
statsLoop = nil,
savedWalkSpeed = nil,
savedJumpPower = nil,
originalDescription = nil,
descriptionCharacter = nil,
connections = {},
}
local function currentCharacter()
local character = LP.Character or LP.CharacterAdded:Wait()
local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 8)
local root = character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart", 8)
return character, humanoid, root
end
local function restoreOriginalBody()
for object, saved in pairs(state.hidden) do
if object and object.Parent then
pcall(function()
if type(saved) == "table" and saved.basePart then
object.LocalTransparencyModifier = saved.localTransparency
object.Transparency = saved.transparency
elseif type(saved) == "table" and saved.properties then
for property, value in pairs(saved.properties) do object[property] = value end
elseif type(saved) == "table" and saved.property then
object[saved.property] = saved.value
elseif object:IsA("BasePart") then
object.LocalTransparencyModifier = saved
elseif object:IsA("Decal") or object:IsA("Texture") then
object.Transparency = saved
end
end)
end
end
state.hidden = {}
end
local stopHeadless
local enforceHeadless
local function clearVisuals()
stopHeadless()
if state.wearableConn then
state.wearableConn:Disconnect()
state.wearableConn = nil
end
for _, object in ipairs(state.visuals) do
if object and object.Parent then pcall(function() object:Destroy() end) end
end
state.visuals = {}
restoreOriginalBody()
end
local function belongsToLocalVisual(object)
for _, visual in ipairs(state.visuals) do
if object == visual or object:IsDescendantOf(visual) then return true end
end
return false
end
local function hideOriginalBody(character)
restoreOriginalBody()
for _, object in ipairs(character:GetDescendants()) do
if not belongsToLocalVisual(object) then
if object:IsA("BasePart") then
state.hidden[object] = object.LocalTransparencyModifier
object.LocalTransparencyModifier = 1
elseif object:IsA("Decal") or object:IsA("Texture") then
state.hidden[object] = object.Transparency
object.Transparency = 1
end
end
end
end
local function hideOriginalHead(character)
local head = character:FindFirstChild("Head")
if not head or not head:IsA("BasePart") then return end
if state.hidden[head] == nil then
state.hidden[head] = {
basePart = true,
localTransparency = head.LocalTransparencyModifier,
transparency = head.Transparency,
}
elseif type(state.hidden[head]) ~= "table" then
state.hidden[head] = {
basePart = true,
localTransparency = state.hidden[head],
transparency = head.Transparency,
}
end
head.LocalTransparencyModifier = 1
head.Transparency = 1
for _, object in ipairs(head:GetDescendants()) do
if (object:IsA("Decal") or object:IsA("Texture")) and state.hidden[object] == nil then
state.hidden[object] = object.Transparency
object.Transparency = 1
end
end
end
local function hideLegSide(character, side)
local names = {side .. "UpperLeg", side .. "LowerLeg", side .. "Foot", side .. " Leg", side .. "Toe"}
for _, name in ipairs(names) do
local part = character:FindFirstChild(name)
if part and part:IsA("BasePart") then
if state.hidden[part] == nil then
state.hidden[part] = {
basePart = true,
localTransparency = part.LocalTransparencyModifier,
transparency = part.Transparency,
}
elseif type(state.hidden[part]) ~= "table" then
state.hidden[part] = {
basePart = true,
localTransparency = state.hidden[part],
transparency = part.Transparency,
}
end
part.LocalTransparencyModifier = 1
part.Transparency = 1
end
end
end
local function hideLeftLeg(character)
hideLegSide(character, "Left")
end
local function hideRightLeg(character)
hideLegSide(character, "Right")
end
stopHeadless = function()
if state.headlessConn then
pcall(state.headlessConn.Disconnect, state.headlessConn)
state.headlessConn = nil
end
if state.headlessLoop then
pcall(task.cancel, state.headlessLoop)
state.headlessLoop = nil
end
if state.statsLoop then
pcall(task.cancel, state.statsLoop)
state.statsLoop = nil
end
end
enforceHeadless = function(character, option)
stopHeadless()
if not option or not character or not (option.headless or option.hideLeftLeg or option.hideRightLeg) then return end
if option.headless then hideOriginalHead(character) end
if option.hideLeftLeg then hideLeftLeg(character) end
if option.hideRightLeg then hideRightLeg(character) end
state.headlessConn = character.ChildAdded:Connect(function(child)
if child:IsA("BasePart") and (option.hideLeftLeg or option.hideRightLeg) then
task.defer(function()
if state.enabled and LP.Character==character then
local active=OUTFITS[state.selected]
if active.hideLeftLeg then hideLeftLeg(character) end
if active.hideRightLeg then hideRightLeg(character) end end end) end
if child.Name == "Head" and child:IsA("BasePart") and OUTFITS[state.selected].headless then
task.defer(function()
if state.enabled and LP.Character == character and OUTFITS[state.selected].headless then
pcall(hideOriginalHead, character)
end
end)
end
end)
state.headlessLoop = task.spawn(function()
while state.enabled and LP.Character == character do
local opt = OUTFITS[state.selected]
if opt and opt.headless then
local head = character:FindFirstChild("Head")
if head and head:IsA("BasePart") and head.LocalTransparencyModifier < 1 then
pcall(hideOriginalHead, character)
end
end
if opt and opt.hideLeftLeg then
pcall(hideLeftLeg, character)
end
if opt and opt.hideRightLeg then
pcall(hideRightLeg, character)
end
task.wait(0.6)
end
end)
end
enforceStats = function(character)
if state.statsLoop then
pcall(task.cancel, state.statsLoop)
state.statsLoop = nil
end
state.statsLoop = task.spawn(function()
while state.enabled and LP.Character == character do
local humanoid = character:FindFirstChildOfClass("Humanoid")
if humanoid then
if state.savedWalkSpeed ~= nil and humanoid.WalkSpeed ~= state.savedWalkSpeed then
humanoid.WalkSpeed = state.savedWalkSpeed
end
if state.savedJumpPower ~= nil and humanoid.JumpPower ~= state.savedJumpPower then
humanoid.JumpPower = state.savedJumpPower
end
end
task.wait(0.4)
end
end)
end
local function hideOriginalWearables(character, watchForNew)
for _, child in ipairs(character:GetChildren()) do
if child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
if not child:GetAttribute("VX7LocalOnly") and state.hidden[child] == nil then
local property = child:IsA("Shirt") and "ShirtTemplate"
or child:IsA("Pants") and "PantsTemplate"
or "Graphic"
state.hidden[child] = {property = property, value = child[property]}
child[property] = ""
end
end
end
for _, child in ipairs(character:GetDescendants()) do
if (child:IsA("Accessory") or child:IsA("Accoutrement")) and not child:GetAttribute("VX7LocalOnly") then
local objects = child:GetDescendants()
if child:IsA("BasePart") then table.insert(objects, child) end
for _, object in ipairs(objects) do
if object:IsA("BasePart") then
local saved = state.hidden[object]
if saved == nil then
state.hidden[object] = {
basePart = true,
localTransparency = object.LocalTransparencyModifier,
transparency = object.Transparency,
}
elseif type(saved) ~= "table" then
state.hidden[object] = {
basePart = true,
localTransparency = saved,
transparency = object.Transparency,
}
end
object.LocalTransparencyModifier = 1
object.Transparency = 1
elseif (object:IsA("Decal") or object:IsA("Texture")) and state.hidden[object] == nil then
state.hidden[object] = object.Transparency
object.Transparency = 1
elseif (object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")) and state.hidden[object] == nil then
state.hidden[object] = {property = "Enabled", value = object.Enabled}
object.Enabled = false
end
end
end
end
if watchForNew and not state.wearableConn then
state.wearableConn = character.DescendantAdded:Connect(function(object)
if not state.enabled or not OUTFITS[state.selected].clearOriginalWearables then return end
if object:IsA("Accessory") or object:IsA("Accoutrement")
or object:FindFirstAncestorWhichIsA("Accessory")
or object:FindFirstAncestorWhichIsA("Accoutrement") then
task.defer(function()
if state.enabled and character.Parent then hideOriginalWearables(character, false) end
end)
end
end)
end
end
local function loadAssetObjects(assetId)
local insertOk, inserted = pcall(function() return InsertService:LoadAsset(assetId) end)
if insertOk and inserted then return {inserted}, "InsertService" end
local objectOk, objects = pcall(function() return game:GetObjects("rbxassetid://" .. assetId) end)
if objectOk and objects and #objects > 0 then return objects, "GetObjects" end
return nil, tostring(inserted or objects or "unknown loading error")
end
local faceTextureCache = {}
local function resolveFaceTexture(faceId)
if faceTextureCache[faceId] then return faceTextureCache[faceId] end
local objects = loadAssetObjects(faceId)
if objects then
local texture
for _, root in ipairs(objects) do
local candidates = {root}
for _, object in ipairs(root:GetDescendants()) do table.insert(candidates, object) end
for _, object in ipairs(candidates) do
if object:IsA("Decal") or object:IsA("Texture") then
texture = object.Texture
if texture and texture ~= "" then break end
end
end
pcall(function() root:Destroy() end)
if texture and texture ~= "" then break end
end
if texture and texture ~= "" then
faceTextureCache[faceId] = texture
return texture
end
end
return "rbxassetid://" .. tostring(faceId)
end
local function applyLocalFace(character, faceId)
local head = character:FindFirstChild("Head")
if not head then return false end
local face = head:FindFirstChild("face") or head:FindFirstChildWhichIsA("Decal")
if face and not face:IsA("Decal") then face = nil end
if face then
if state.hidden[face] == nil then
state.hidden[face] = {
properties = {Texture = face.Texture, Transparency = face.Transparency},
}
end
else
face = Instance.new("Decal")
face.Name = "face"
face.Face = Enum.NormalId.Front
face:SetAttribute("VX7LocalOnly", true)
face.Parent = head
table.insert(state.visuals, face)
end
face.Texture = resolveFaceTexture(faceId)
face.Transparency = 0
return true
end
local function applyLocalFaceStable(character, faceId)
pcall(applyLocalFace, character, faceId)
for _, delayTime in ipairs({0.2, 0.8}) do
task.delay(delayTime, function()
local option = OUTFITS[state.selected]
if state.enabled and LP.Character == character and option and option.face == faceId then
pcall(applyLocalFace, character, faceId)
end
end)
end
end
local function findCharacterAttachment(character, name)
for _, object in ipairs(character:GetDescendants()) do
if object:IsA("Attachment") and object.Name == name and not object:FindFirstAncestorWhichIsA("Accessory") then
return object
end
end
end
local function sanitizeVisual(container)
local objects = container:GetDescendants()
if container:IsA("BasePart") then table.insert(objects, container) end
for _, object in ipairs(objects) do
if object:IsA("LuaSourceContainer") then
object:Destroy()
elseif object:IsA("BasePart") then
object.Anchored = false
object.CanCollide = false
object.CanTouch = false
object.CanQuery = false
object.Massless = true
object.CastShadow = false
elseif object:IsA("JointInstance") and object.Name == "AccessoryWeld" then
object:Destroy()
end
end
end
local function weldPart(part, target)
local weld = Instance.new("WeldConstraint")
weld.Name = "VX7LocalVisualWeld"
weld.Part0 = target
weld.Part1 = part
weld.Parent = part
end
local function countStackedAccessories(character, attachmentName)
local count = 0
for _, visual in ipairs(state.visuals) do
if visual:IsA("Accessory") then
local h = visual:FindFirstChild("Handle") or visual:FindFirstChildWhichIsA("BasePart", true)
if h then
for _, child in ipairs(h:GetChildren()) do
if child:IsA("Attachment") and child.Name == attachmentName then
count = count + 1
break
end
end
end
end
end
return count
end
local function attachAccessoryLocal(accessory, character, rootPart, assetId)
local handle = accessory:FindFirstChild("Handle") or accessory:FindFirstChildWhichIsA("BasePart", true)
if not handle then return false end
sanitizeVisual(accessory)
accessory.Name = "VX7_LocalOutfit_" .. tostring(assetId)
accessory:SetAttribute("VX7AssetId", assetId)
accessory:SetAttribute("VX7LocalOnly", true)
local option=OUTFITS[state.selected]
local slot=option and option.accessorySlots and option.accessorySlots[assetId]
if slot then pcall(function() accessory.AccessoryType=slot end) end
accessory.Parent = character
local sourceAttachment
for _, child in ipairs(handle:GetChildren()) do
if child:IsA("Attachment") and findCharacterAttachment(character, child.Name) then
sourceAttachment = child
break
end
end
local targetAttachment = sourceAttachment and findCharacterAttachment(character, sourceAttachment.Name)
local targetPart = targetAttachment and targetAttachment.Parent
local originalHandleFrame = handle.CFrame
if targetAttachment and targetPart and targetPart:IsA("BasePart") then
local stacked = countStackedAccessories(character, sourceAttachment.Name)
handle.CFrame = targetAttachment.WorldCFrame * sourceAttachment.CFrame:Inverse()
if stacked > 0 then
handle.CFrame = handle.CFrame * CFrame.new(0, stacked * 0.15, 0)
end
else
targetPart = character:FindFirstChild("LowerTorso")
or character:FindFirstChild("Torso")
or rootPart
if not targetPart then accessory:Destroy(); return false end
handle.CFrame = targetPart.CFrame
end
-- Loaded multi-part accessories can start far from their handles. Moving only
-- the handle makes their internal joints fight the character weld and shake.
local move = handle.CFrame * originalHandleFrame:Inverse()
for _, part in ipairs(accessory:GetDescendants()) do
if part:IsA("BasePart") and part ~= handle then
part.CFrame = move * part.CFrame
end
end
weldPart(handle, targetPart)
table.insert(state.visuals, accessory)
return true
end
local function attachLooseVisual(rootObject, character, rootPart, assetId, textureId, targetPart)
local clone = rootObject:Clone()
sanitizeVisual(clone)
clone.Name = "VX7_LocalOutfit_" .. tostring(assetId)
clone:SetAttribute("VX7AssetId", assetId)
clone.Parent = character
local parts = {}
if clone:IsA("BasePart") then table.insert(parts, clone) end
for _, object in ipairs(clone:GetDescendants()) do
if object:IsA("BasePart") then table.insert(parts, object) end
end
if #parts == 0 then clone:Destroy(); return false end
local anchor = targetPart or rootPart
if textureId then
for _, part in ipairs(parts) do
if part:IsA("MeshPart") then
pcall(function() part.TextureID = "rbxassetid://" .. tostring(textureId) end)
end
end
end
local pivot = clone:IsA("Model") and clone:GetPivot() or parts[1].CFrame
for _, part in ipairs(parts) do
local offset = pivot:ToObjectSpace(part.CFrame)
part.CFrame = anchor.CFrame * offset
weldPart(part, anchor)
end
table.insert(state.visuals, clone)
return true
end
local function attachClassicClothingLocal(rootObject, character, assetId)
local candidates = {}
if rootObject:IsA("Shirt") or rootObject:IsA("Pants") or rootObject:IsA("ShirtGraphic") then
table.insert(candidates, rootObject)
end
for _, object in ipairs(rootObject:GetDescendants()) do
if object:IsA("Shirt") or object:IsA("Pants") or object:IsA("ShirtGraphic") then
table.insert(candidates, object)
end
end
local added = 0
for _, source in ipairs(candidates) do
for _, existing in ipairs(character:GetChildren()) do
if existing.ClassName == source.ClassName and not existing:GetAttribute("VX7LocalOnly") then
local property = existing:IsA("Shirt") and "ShirtTemplate"
or existing:IsA("Pants") and "PantsTemplate"
or "Graphic"
state.hidden[existing] = {property = property, value = existing[property]}
existing[property] = ""
end
end
local clone = source:Clone()
clone.Name = "VX7_LocalClothing_" .. tostring(assetId)
clone:SetAttribute("VX7AssetId", assetId)
clone:SetAttribute("VX7LocalOnly", true)
clone.Parent = character
table.insert(state.visuals, clone)
added = added + 1
end
return added
end
local function attachBodyPartsLocal(rootObject, character, assetId, textureId)
local holder = Instance.new("Model")
holder.Name = "VX7_LocalBody_" .. tostring(assetId)
holder:SetAttribute("VX7AssetId", assetId)
holder:SetAttribute("VX7LocalOnly", true)
holder.Parent = character
local bodyColors = rootObject:FindFirstChildOfClass("BodyColors")
local colorProperties = {
Head = "HeadColor", UpperTorso = "TorsoColor", LowerTorso = "TorsoColor", Torso = "TorsoColor",
LeftUpperArm = "LeftArmColor", LeftLowerArm = "LeftArmColor", LeftHand = "LeftArmColor", ["Left Arm"] = "LeftArmColor",
RightUpperArm = "RightArmColor", RightLowerArm = "RightArmColor", RightHand = "RightArmColor", ["Right Arm"] = "RightArmColor",
LeftUpperLeg = "LeftLegColor", LeftLowerLeg = "LeftLegColor", LeftFoot = "LeftLegColor", ["Left Leg"] = "LeftLegColor",
RightUpperLeg = "RightLegColor", RightLowerLeg = "RightLegColor", RightFoot = "RightLegColor", ["Right Leg"] = "RightLegColor",
}
local added = 0
local candidates = {}
if rootObject:IsA("BasePart") then table.insert(candidates, rootObject) end
for _, object in ipairs(rootObject:GetDescendants()) do
if object:IsA("BasePart") and not object:FindFirstAncestorWhichIsA("Accessory") then
table.insert(candidates, object)
end
end
for _, source in ipairs(candidates) do
local partName = source.Name
if BODY_PART_NAMES[partName] then
local target = character:FindFirstChild(partName)
if not target then
local alias = PART_NAME_ALIASES[partName]
if alias then target = character:FindFirstChild(alias) end
end
if target and target:IsA("BasePart") then
local clone = source:Clone()
for _, child in ipairs(clone:GetDescendants()) do
if child:IsA("JointInstance") or child:IsA("Constraint") or child:IsA("LuaSourceContainer") then
child:Destroy()
end
end
sanitizeVisual(clone)
clone.Name = source.Name
if clone:IsA("MeshPart") and textureId then
pcall(function() clone.TextureID = "rbxassetid://" .. tostring(textureId) end)
end
if bodyColors and colorProperties[source.Name] then
pcall(function() clone.Color = bodyColors[colorProperties[source.Name]].Color end)
end
clone.CFrame = target.CFrame
clone.Parent = holder
weldPart(clone, target)
added = added + 1
end
end
end
if added == 0 then holder:Destroy(); return 0 end
table.insert(state.visuals, holder)
return added
end
local assetInfoCache = {}
local ASSET_INFO_CACHE_FILE="vx7/Vx7SkinPreviewAssets.json"
pcall(function()
if isfile and readfile and isfile(ASSET_INFO_CACHE_FILE) then
local decoded=HttpService:JSONDecode(readfile(ASSET_INFO_CACHE_FILE))
if type(decoded)=="table" then for id,assetType in pairs(decoded) do
local numericId=tonumber(id);local numericType=tonumber(assetType)
if numericId and numericType then assetInfoCache[numericId]=numericType end end end end end)
local assetInfoSaveQueued=false
local function saveAssetInfoCache()
if assetInfoSaveQueued or not writefile then return end
assetInfoSaveQueued=true;task.delay(.4,function()
assetInfoSaveQueued=false;pcall(function()
local encoded={};for id,assetType in pairs(assetInfoCache) do encoded[tostring(id)]=assetType end
writefile(ASSET_INFO_CACHE_FILE,HttpService:JSONEncode(encoded)) end) end) end
local bodyPropertyByType = {
[17] = "Head", [27] = "Torso", [28] = "RightArm",
[29] = "LeftArm", [30] = "LeftLeg", [31] = "RightLeg", [79] = "Head",
}
local bodyPartAnchorNames = {
[17] = {"Head"}, [79] = {"Head"},
[27] = {"UpperTorso", "Torso"},
[28] = {"RightUpperArm", "Right Arm"},
[29] = {"LeftUpperArm", "Left Arm"},
[30] = {"LeftUpperLeg", "Left Leg"},
[31] = {"RightUpperLeg", "Right Leg"},
}
local accessoryTypeByAssetType = {
[8] = Enum.AccessoryType.Hat,
[41] = Enum.AccessoryType.Hair,
[42] = Enum.AccessoryType.Face,
[43] = Enum.AccessoryType.Neck,
[44] = Enum.AccessoryType.Shoulder,
[45] = Enum.AccessoryType.Front,
[46] = Enum.AccessoryType.Back,
[47] = Enum.AccessoryType.Waist,
[64] = Enum.AccessoryType.TShirt,
[65] = Enum.AccessoryType.Shirt,
[66] = Enum.AccessoryType.Pants,
[67] = Enum.AccessoryType.Jacket,
[68] = Enum.AccessoryType.Sweater,
[69] = Enum.AccessoryType.Shorts,
[70] = Enum.AccessoryType.LeftShoe,
[71] = Enum.AccessoryType.RightShoe,
[72] = Enum.AccessoryType.DressSkirt,
[76] = Enum.AccessoryType.Eyebrow,
[77] = Enum.AccessoryType.Eyelash,
}
local function getAssetTypeId(assetId)
if assetInfoCache[assetId] then return assetInfoCache[assetId] end
local ok, info = pcall(MarketplaceService.GetProductInfo, MarketplaceService, assetId, Enum.InfoType.Asset)
if ok and info and info.AssetTypeId then
assetInfoCache[assetId] = info.AssetTypeId
saveAssetInfoCache()
return info.AssetTypeId
end
end
local accessoryDescriptionProperties = {
"BackAccessory", "FaceAccessory", "FrontAccessory", "HairAccessory",
"HatAccessory", "NeckAccessory", "ShouldersAccessory", "WaistAccessory",
"TShirtAccessory", "ShirtAccessory", "PantsAccessory", "JacketAccessory",
"SweaterAccessory", "ShortsAccessory", "DressSkirtAccessory",
"EyebrowAccessory", "EyelashAccessory",
}
local function createDirectDescription(option, humanoid)
local directOutfitId = option.outfitId
local completeOutfitDescription
if directOutfitId then
local ok, outfitDescription = pcall(
Players.GetHumanoidDescriptionFromOutfitId,
Players,
directOutfitId
)
if not ok or not outfitDescription then return nil end
completeOutfitDescription = outfitDescription
if not option.items and not option.face and not option.head then return outfitDescription end
end
local source = completeOutfitDescription or state.originalDescription
if not source then
local ok, applied = pcall(function() return humanoid:GetAppliedDescription() end)
if not ok or not applied then return nil end
source = applied
end
local description = source:Clone()
if completeOutfitDescription then completeOutfitDescription:Destroy() end
if not directOutfitId then
description.Shirt = 0
description.Pants = 0
description.GraphicTShirt = 0
for _, property in ipairs(accessoryDescriptionProperties) do
pcall(function() description[property] = "" end)
end
pcall(function() description:SetAccessories({}, true) end)
end
local accessories = {}
if directOutfitId then
pcall(function() accessories = description:GetAccessories(true) end)
end
local allItems = {}
for _, id in ipairs(option.bodyItems or {}) do table.insert(allItems, id) end
for _, id in ipairs(option.items or {}) do table.insert(allItems, id) end
for _, id in ipairs(allItems) do
local assetTypeId = getAssetTypeId(id)
if not assetTypeId then description:Destroy(); return nil end
local bodyProperty = bodyPropertyByType[assetTypeId]
local accessoryType = accessoryTypeByAssetType[assetTypeId]
if bodyProperty then
description[bodyProperty] = id
elseif assetTypeId == 11 then
description.Shirt = id
elseif assetTypeId == 12 then
description.Pants = id
elseif assetTypeId == 1 then
description.GraphicTShirt = id
elseif assetTypeId == 18 then
description.Face = id
elseif accessoryType then
local accessory = {
AssetId = id,
AccessoryType = accessoryType,
Order = #accessories + 1,
}
if assetTypeId >= 64 and assetTypeId <= 72 then
accessory.IsLayered = true
accessory.Puffiness = option.layeredPuffiness or 0
end
table.insert(accessories, accessory)
else
description:Destroy()
return nil
end
end
if option.face then
local faceTypeId = getAssetTypeId(option.face)
local faceBodyProperty = faceTypeId and bodyPropertyByType[faceTypeId]
local faceAccessoryType = faceTypeId and accessoryTypeByAssetType[faceTypeId]
if option.faceMode == "decal" then
if faceTypeId == 18 then description.Face = option.face end
elseif faceBodyProperty then
description[faceBodyProperty] = option.face
elseif faceAccessoryType then
table.insert(accessories, {
AssetId = option.face,
AccessoryType = faceAccessoryType,
Order = #accessories + 1,
})
elseif faceTypeId == 18 then
description.Face = option.face
end
end
if option.head then description.Head = option.head end
for property, value in pairs(option.scales or {}) do
pcall(function() description[property] = value end)
end
if option.skinColor then
for _, property in ipairs({"HeadColor", "LeftArmColor", "RightArmColor", "LeftLegColor", "RightLegColor", "TorsoColor"}) do
description[property] = option.skinColor
end
end
if #accessories > 0 then
local ok = pcall(function() description:SetAccessories(accessories, true) end)
if not ok then description:Destroy(); return nil end
end
return description
end
local statusText
local function setStatus(text, good)
if not statusText or not statusText.Parent then return end
statusText.Text = text
statusText.TextColor3 = good and Color3.fromRGB(215, 255, 222) or Color3.fromRGB(190, 190, 198)
end
local skinTemplateCache = {}
local function resolveSkinTemplate(assetId, className, propertyName)
local key = className .. ":" .. tostring(assetId)
if skinTemplateCache[key] then return skinTemplateCache[key] end
local template = "rbxassetid://" .. tostring(assetId)
local roots = loadAssetObjects(assetId)
if roots then
for _, root in ipairs(roots) do
local clothing = root:IsA(className) and root or root:FindFirstChildWhichIsA(className, true)
if clothing and clothing[propertyName] ~= "" then template = clothing[propertyName] end
pcall(function() root:Destroy() end)
end
end
skinTemplateCache[key] = template
return template
end
local function applySkinChangerOption(character, humanoid, rootPart, option)
-- Do not call ApplyDescription for skins: changing the live rig while it moves
-- conflicts with character physics and makes the visuals visibly tremble.
local loaded = 0
for _, pair in ipairs({{"Shirt", "ShirtTemplate", option.shirtId}, {"Pants", "PantsTemplate", option.pantsId}}) do
local garment = Instance.new(pair[1])
garment.Name = "VX7_LocalSkin_" .. pair[1]
garment:SetAttribute("VX7LocalOnly", true)
garment[pair[2]] = resolveSkinTemplate(pair[3], pair[1], pair[2])
garment.Parent = character
table.insert(state.visuals, garment)
end
for _, assetId in ipairs(option.skinAccessories or {}) do
local roots = loadAssetObjects(assetId)
if roots then
for _, root in ipairs(roots) do
local accessory = root:IsA("Accessory") and root or root:FindFirstChildWhichIsA("Accessory", true)
if accessory then
local clone = accessory:Clone()
local ok, attached = pcall(attachAccessoryLocal, clone, character, rootPart, assetId)
if ok and attached then loaded = loaded + 1 else clone:Destroy() end
end
pcall(function() root:Destroy() end)
end
end
end
if option.torsoMeshId and humanoid.RigType == Enum.HumanoidRigType.R6 then
local torso = character:FindFirstChild("Torso")
if torso then
local mesh = Instance.new("SpecialMesh")
mesh.Name = "VX7_LocalTorsoMesh"
mesh.MeshType = Enum.MeshType.FileMesh
mesh.MeshId = option.torsoMeshId
mesh.Parent = torso
table.insert(state.visuals, mesh)
end
end
if option.korblox then
local leg = character:FindFirstChild("RightUpperLeg") or character:FindFirstChild("Right Leg")
if leg and leg:IsA("BasePart") then
local visual = Instance.new("Part")
visual.Name = "VX7_LocalKorbloxLeg"
visual:SetAttribute("VX7LocalOnly", true)
visual.Size = Vector3.new(1, 2, 1)
visual.CanCollide = false
visual.CanTouch = false
visual.CanQuery = false
visual.Massless = true
visual.CFrame = leg.CFrame * CFrame.new(0, -0.8, 0)
local mesh = Instance.new("SpecialMesh")
mesh.MeshType = Enum.MeshType.FileMesh
mesh.MeshId = "rbxassetid://101851696"
mesh.TextureId = "rbxassetid://101851254"
mesh.Parent = visual
visual.Parent = character
weldPart(visual, leg)
table.insert(state.visuals, visual)
end
end
state.enabled = true
hideOriginalWearables(character, true)
if option.headless or option.korblox then
-- Hide only the matching limb; leave the actual rig and its joints untouched.
enforceHeadless(character, {headless = option.headless, hideRightLeg = option.korblox})
end
setStatus(option.label .. " applied - " .. tostring(loaded) .. " accessories", true)
return true
end
local function applyOutfit()
state.enabled = false
local character, humanoid, rootPart = currentCharacter()
if not character or not humanoid or not rootPart then setStatus("Character not found", false); return false end
if state.descriptionCharacter ~= character or not state.originalDescription then
state.descriptionCharacter = character
state.originalDescription = nil
local ok, applied = pcall(function() return humanoid:GetAppliedDescription() end)
if ok and applied then state.originalDescription = applied:Clone() end
end
clearVisuals()
setStatus("Loading local visual...", false)
local option = OUTFITS[state.selected]
-- If the previous outfit changed the actual avatar, restore its original rig
-- before putting a local-only skin on top of it.
if option.skinChanger and state.originalDescription and state.descriptionCharacter == character
and not state.skipDescriptionRestore then
local original = state.originalDescription:Clone()
pcall(function() humanoid:ApplyDescription(original) end)
original:Destroy()
end
local assetId = option.id or option.outfitId
state.skipDescriptionRestore=option.preserveRig==true or option.skinChanger==true
if option.skinChanger then
return applySkinChangerOption(character, humanoid, rootPart, option)
end
if option.forceBodyParts or option.localOnly then
setStatus("Local visual only (no rig change)...", false)
end
if (option.bodyItems or option.items or option.outfitId) and not option.forceBodyParts and not option.localOnly then
setStatus(option.outfitId and "Loading complete outfit..." or "Applying outfit and complexion...", false)
local description = createDirectDescription(option, humanoid)
if description then
local savedHead = character:FindFirstChild("Head")
local savedHealth = humanoid.Health
state.savedWalkSpeed = humanoid.WalkSpeed
state.savedJumpPower = humanoid.JumpPower
local savedCFrame = rootPart.CFrame
local savedVelocity = rootPart.AssemblyLinearVelocity
local ok = pcall(function() humanoid:ApplyDescription(description) end)
if not ok then ok = pcall(function() humanoid:ApplyDescriptionReset(description) end) end
description:Destroy()
if ok then
local currentHumanoid = character:FindFirstChildOfClass("Humanoid")
local currentRoot = character:FindFirstChild("HumanoidRootPart")
if currentHumanoid and savedHealth > 0 then
currentHumanoid.Health = math.min(savedHealth, currentHumanoid.MaxHealth)
end
if currentRoot then
currentRoot.CFrame = savedCFrame
currentRoot.AssemblyLinearVelocity = savedVelocity
currentRoot.AssemblyAngularVelocity = Vector3.zero
end
if option.face then
local faceTypeId = getAssetTypeId(option.face)
if option.faceMode == "decal" or not faceTypeId or faceTypeId == 18 then
applyLocalFaceStable(character, option.face)
end
end
state.enabled = true
enforceStats(character)
enforceHeadless(character, option)
if option.hideLeftLeg then hideLeftLeg(character) end
if option.hideRightLeg then hideRightLeg(character) end
if option.head and character:FindFirstChild("Head") == savedHead then
hideOriginalHead(character)
end
setStatus(option.label .. " applied - native avatar method", true)
return true
end
end
setStatus("Native apply failed; using visual fallback...", false)
end
local assetIds = {}
for _, id in ipairs(option.items or {}) do table.insert(assetIds, id) end
if option.head then table.insert(assetIds, option.head) end
if #assetIds == 0 and assetId and not option.outfitId then table.insert(assetIds, assetId) end
local fallbackFaceType = option.face and getAssetTypeId(option.face)
local faceIsAccessory = option.faceMode ~= "decal"
and fallbackFaceType
and accessoryTypeByAssetType[fallbackFaceType] ~= nil
if faceIsAccessory then table.insert(assetIds, option.face) end
local attached, expected = 0, 0
local lastError
expected = expected + (option.face and not faceIsAccessory and 1 or 0)
for _, currentAssetId in ipairs(assetIds) do
local objects, method = loadAssetObjects(currentAssetId)
if objects then
for _, loadedRoot in ipairs(objects) do
local rootAttached = false
local bodyPartsAttached = false
local classics = {}
if loadedRoot:IsA("Shirt") or loadedRoot:IsA("Pants") or loadedRoot:IsA("ShirtGraphic") then
table.insert(classics, loadedRoot)
end
for _, object in ipairs(loadedRoot:GetDescendants()) do
if object:IsA("Shirt") or object:IsA("Pants") or object:IsA("ShirtGraphic") then
table.insert(classics, object)
end
end
local accessories = {}
if loadedRoot:IsA("Accessory") then
table.insert(accessories, loadedRoot)
else
for _, object in ipairs(loadedRoot:GetDescendants()) do
if object:IsA("Accessory") then table.insert(accessories, object:Clone()) end
end
end
local assetTypeId = getAssetTypeId(currentAssetId)
local isBodyPartAsset = assetTypeId ~= nil and bodyPropertyByType[assetTypeId] ~= nil
local bodyCandidates = 0
local wantsBodyParts = not loadedRoot:IsA("Accessory")
and (option.hideOriginal or option.hideOriginalHead or currentAssetId == option.head or (option.forceBodyParts and isBodyPartAsset))
if wantsBodyParts then
local candidates = {}
if loadedRoot:IsA("BasePart") then table.insert(candidates, loadedRoot) end
for _, object in ipairs(loadedRoot:GetDescendants()) do
if object:IsA("BasePart") and not object:FindFirstAncestorWhichIsA("Accessory") then
table.insert(candidates, object)
end
end
for _, object in ipairs(candidates) do
if BODY_PART_NAMES[object.Name] or PART_NAME_ALIASES[object.Name] then bodyCandidates = bodyCandidates + 1 end
end
end
expected = expected + #classics + #accessories + bodyCandidates
if #accessories == 0 and #classics == 0 and bodyCandidates == 0 then expected = expected + 1 end
if #classics > 0 then
local ok, result = pcall(attachClassicClothingLocal, loadedRoot, character, currentAssetId)
if ok and result and result > 0 then attached = attached + result; rootAttached = true end
end
if wantsBodyParts and bodyCandidates > 0 then
local ok, result = pcall(attachBodyPartsLocal, loadedRoot, character, currentAssetId, option.headTexture)
if ok and result and result > 0 then
attached = attached + result
rootAttached = true
bodyPartsAttached = true
end
end
for _, accessory in ipairs(accessories) do
local ok, result = pcall(attachAccessoryLocal, accessory, character, rootPart, currentAssetId)
if ok and result then
attached = attached + 1
rootAttached = true
else
pcall(function() accessory:Destroy() end)
end
end
if not rootAttached and not bodyPartsAttached and #accessories == 0 and #classics == 0 then
local headAnchor = character:FindFirstChild("Head")
local anchor = rootPart
if currentAssetId == option.head then
anchor = headAnchor
elseif isBodyPartAsset then
local anchorNames = bodyPartAnchorNames[assetTypeId]
if anchorNames then
for _, name in ipairs(anchorNames) do
local target = character:FindFirstChild(name)
if target and target:IsA("BasePart") then anchor = target; break end
end
end
end
local ok, result = pcall(attachLooseVisual, loadedRoot, character, rootPart, currentAssetId, option.headTexture, anchor)
if ok and result then attached = attached + 1 end
end
if loadedRoot.Parent == nil and not table.find(state.visuals, loadedRoot) then
pcall(function() loadedRoot:Destroy() end)
end
end
else
lastError = method
end
end
local faceApplied = false
if option.face and not faceIsAccessory then
local ok, result = pcall(applyLocalFace, character, option.face)
faceApplied = ok and result == true
end
local headlessApplied = false
if option.headless then
enforceHeadless(character, option)
headlessApplied = true
end
local legApplied = false
if option.hideLeftLeg then
hideLeftLeg(character)
legApplied = true
end
if option.hideRightLeg then
hideRightLeg(character)
legApplied = true
end
local totalItems = expected
local loadedItems = attached + (faceApplied and 1 or 0)
state.enabled = attached > 0 or faceApplied or headlessApplied or legApplied
if state.enabled then
if option.preserveRig and (option.hideLeftLeg or option.hideRightLeg) then enforceHeadless(character,option) end
if option.hideOriginal then hideOriginalBody(character) end
if option.hideOriginalHead then hideOriginalHead(character) end
if option.head then hideOriginalHead(character) end
if option.clearOriginalWearables then hideOriginalWearables(character, true) end
setStatus(string.format("%s fallback - %d/%d items", option.label, loadedItems, totalItems), loadedItems == totalItems)
else
setStatus("Could not attach outfit - " .. tostring(lastError or "no 3D parts"), false)
end
return state.enabled
end
local function restoreOriginalDescription()
local description = state.originalDescription
local character = LP.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if description and humanoid and character == state.descriptionCharacter and not state.skipDescriptionRestore then
local clone = description:Clone()
local ok = pcall(function() humanoid:ApplyDescription(clone) end)
if not ok then pcall(function() humanoid:ApplyDescriptionReset(clone) end) end
clone:Destroy()
end
if state.originalDescription then state.originalDescription:Destroy() end
state.originalDescription = nil
state.descriptionCharacter = nil
state.skipDescriptionRestore=false
end
local function removeOutfit()
state.enabled = false
clearVisuals()
restoreOriginalDescription()
setStatus("Local visual removed", true)
end
return {
outfits = OUTFITS,
apply = function(index)
state.selected = math.clamp(math.floor(tonumber(index) or 1), 1, #OUTFITS)
return applyOutfit()
end,
remove = removeOutfit,
description = function(index)
local character = LP.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
local option = OUTFITS[math.clamp(math.floor(tonumber(index) or 1), 1, #OUTFITS)]
if not humanoid or not option then return nil end
local strict = createDirectDescription(option, humanoid)
if strict then return strict end
local ok, applied = pcall(function() return humanoid:GetAppliedDescription() end)
if not ok or not applied then return nil end
local description = applied:Clone(); applied:Destroy()
description.Shirt=0; description.Pants=0; description.GraphicTShirt=0
for _,property in ipairs(accessoryDescriptionProperties) do pcall(function() description[property]="" end) end
pcall(function() description:SetAccessories({},true) end)
local accessories={}; local all={}
for _,id in ipairs(option.bodyItems or {}) do table.insert(all,id) end
for _,id in ipairs(option.items or {}) do table.insert(all,id) end
for _,id in ipairs(all) do
local assetTypeId=getAssetTypeId(id); local bodyProperty=assetTypeId and bodyPropertyByType[assetTypeId]; local accessoryType=assetTypeId and accessoryTypeByAssetType[assetTypeId]
if bodyProperty then description[bodyProperty]=id elseif assetTypeId==11 then description.Shirt=id elseif assetTypeId==12 then description.Pants=id elseif assetTypeId==1 then description.GraphicTShirt=id elseif assetTypeId==18 then description.Face=id elseif accessoryType then
table.insert(accessories,{AssetId=id,AccessoryType=accessoryType,Order=#accessories+1,IsLayered=assetTypeId>=64 and assetTypeId<=72,Puffiness=option.layeredPuffiness or 0}) end
end
if option.face then local faceType=getAssetTypeId(option.face); if faceType==18 then description.Face=option.face elseif faceType and bodyPropertyByType[faceType] then description[bodyPropertyByType[faceType]]=option.face elseif faceType and accessoryTypeByAssetType[faceType] then table.insert(accessories,{AssetId=option.face,AccessoryType=accessoryTypeByAssetType[faceType],Order=#accessories+1}) end end
if option.head then description.Head=option.head end
for property,value in pairs(option.scales or {}) do pcall(function() description[property]=value end) end
if #accessories>0 then pcall(function() description:SetAccessories(accessories,true) end) end
return description
end,
previewModel = function(index)
local option=OUTFITS[math.clamp(math.floor(tonumber(index) or 1),1,#OUTFITS)]; local character=LP.Character
if not option or not character then return nil end
local oldArchivable=character.Archivable; character.Archivable=true; local ok,clone=pcall(function() return character:Clone() end); character.Archivable=oldArchivable
if not ok or not clone then return nil end
for _,child in ipairs(clone:GetChildren()) do
if child:IsA("Accessory") or child:IsA("Accoutrement") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") or child:IsA("CharacterMesh") or child:IsA("Tool") then child:Destroy() end
end
for _,object in ipairs(clone:GetDescendants()) do if object:IsA("LuaSourceContainer") then object:Destroy() elseif object:IsA("BasePart") then object.Transparency=object.Name=="HumanoidRootPart" and 1 or 0; object.LocalTransparencyModifier=0 end end
local root=clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("LowerTorso") or clone:FindFirstChild("Torso")
if not root then clone:Destroy(); return nil end
local savedVisuals,savedHidden,savedWearable=state.visuals,state.hidden,state.wearableConn; state.visuals={}; state.hidden={}; state.wearableConn=nil
local ids={}; for _,id in ipairs(option.bodyItems or {}) do table.insert(ids,id) end; for _,id in ipairs(option.items or {}) do table.insert(ids,id) end
if option.head then table.insert(ids,option.head) end; if option.face and option.faceMode~="decal" then table.insert(ids,option.face) end
for _,id in ipairs(ids) do
local objects=loadAssetObjects(id)
if objects then for _,loadedRoot in ipairs(objects) do
pcall(attachClassicClothingLocal,loadedRoot,clone,id)
local accessories={}; if loadedRoot:IsA("Accessory") then table.insert(accessories,loadedRoot) else for _,object in ipairs(loadedRoot:GetDescendants()) do if object:IsA("Accessory") then table.insert(accessories,object:Clone()) end end end
for _,accessory in ipairs(accessories) do pcall(attachAccessoryLocal,accessory,clone,root,id) end
local isBody=table.find(option.bodyItems or {},id)~=nil or id==option.head
if isBody then pcall(attachBodyPartsLocal,loadedRoot,clone,id,option.headTexture) end
if loadedRoot.Parent and not table.find(state.visuals,loadedRoot) then pcall(function() loadedRoot:Destroy() end) end
end end
end
state.visuals,state.hidden,state.wearableConn=savedVisuals,savedHidden,savedWearable
if option.face and option.faceMode=="decal" then local head=clone:FindFirstChild("Head"); if head then local face=head:FindFirstChild("face") or head:FindFirstChildWhichIsA("Decal"); if not face then face=Instance.new("Decal"); face.Name="face"; face.Face=Enum.NormalId.Front; face.Parent=head end; face.Texture=resolveFaceTexture(option.face); face.Transparency=0 end end
if option.headless or option.hideOriginalHead then local head=clone:FindFirstChild("Head"); if head then head.Transparency=1; for _,v in ipairs(head:GetDescendants()) do if v:IsA("Decal") or v:IsA("Texture") then v.Transparency=1 end end end end
if option.hideRightLeg then for _,name in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg"}) do local part=clone:FindFirstChild(name); if part then part.Transparency=1 end end end
return clone
end,
cleanup = function()
state.enabled = false
clearVisuals()
restoreOriginalDescription()
end,
}

end
local vx7OutfitEngine = createVX7OutfitEngine()
local activeVX7Outfit = 0

-- UI dos cards de SKINS (Bleed 1..7)
section(pageSKINS, "Skins")

local bleedContainer = mkRow(pageSKINS, 176)
bleedContainer.BackgroundTransparency = 1

local bleedPacks = {
    { name = "BLEED 1", pack = "Bleed 1", id = 306969564 },
    { name = "BLEED 2", pack = "Bleed 2", id = 1744060292 },
    { name = "BLEED 3", pack = "Bleed 3", id = 112564966849233 },
    { name = "BLEED 4", pack = "Bleed 4", id = 10159600649 },
    { name = "BLEED 5", pack = "Bleed 5", id = 8349240186 },
    { name = "BLEED 7", pack = "Bleed 7", id = 103227869700418 },
}

local bleedButtons = {}
local function refreshBleedCards()
    for _, b in ipairs(bleedButtons) do
        local on = (activeBleedPack == b.pack)
        if b.st then
            b.st.Color = on and (COLORS.accentStrong or Color3.fromRGB(120, 20, 220)) or COLORS.stroke
            b.st.Transparency = on and 0.1 or 0.6
        end
        b.btn.BackgroundColor3 = on and Color3.fromRGB(28, 28, 34) or Color3.fromRGB(16, 16, 18)
    end
end

for i, info in ipairs(bleedPacks) do
    local col = (i - 1) % 4
    local rowIdx = math.floor((i - 1) / 4)
    local card = Instance.new("TextButton", bleedContainer)
    card.Size = UDim2.new(0, 80, 0, 76)
    card.Position = UDim2.new(0, 10 + col * 88, 0, 4 + rowIdx * 84)
    card.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
    card.BorderSizePixel = 0
    card.Text = ""
    card.ZIndex = 6
    corner(card, 8)
    local st = stroke(card, COLORS.stroke, 1, 0.6)

    local img = Instance.new("ImageLabel", card)
    img.Size = UDim2.new(1, -8, 0, 48)
    img.Position = UDim2.new(0, 4, 0, 4)
    img.BackgroundTransparency = 1
    img.Image = "rbxthumb://type=Asset&id=" .. tostring(info.id) .. "&w=150&h=150"
    img.ScaleType = Enum.ScaleType.Fit
    img.ZIndex = 7

    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1, -4, 0, 16)
    lbl.Position = UDim2.new(0, 2, 1, -18)
    lbl.BackgroundTransparency = 1
    lbl.Text = info.name
    lbl.TextColor3 = COLORS.white
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 10
    lbl.ZIndex = 7

    card.MouseButton1Click:Connect(function()
        if S._anyKeyListening then return end
        togglePack(info.pack)
        refreshBleedCards()
    end)

    table.insert(bleedButtons, { btn = card, st = st, pack = info.pack })
end

refreshBleedCards()

-- Outfits from source 2: first two choices (Katana and Custom) intentionally omitted.
section(pageSKINS, "Outfits")
local vx7OutfitCards = {
    {name = "ALIEN", id = 10997283529},
    {name = "OUTFIT 1", id = 125157548394108},
    {name = "OUTFIT 2", id = 136644276218918},
    {name = "OUTFIT 3", id = 119331031817124},
    {name = "OUTFIT 4", id = 18902416696},
    {name = "OUTFIT 5", id = 13935333090},
    {name = "OUTFIT 6", id = 91274263831244},
    {name = "VX7", id = 76479271580913},
    {name = "NEW SKIN", id = 82277826177074},
}
local skinChangerCards = {
    {name = "ZURICH THEME", id = 9733132546},
    {name = "BLACK / BLUE", id = 9733132546},
    {name = "BLACK / RED", id = 10796276786},
    {name = "BLACK / WHITE", id = 8844377623},
    {name = "WHITE / BLUE", id = 16107371158},
    {name = "WHITE / RED", id = 15970848598},
    {name = "WHITE / BLACK", id = 8844377623},
    {name = "GATO MEME", id = 130666125397672},
    {name = "BATMAN", id = 77038549270215},
    {name = "MONSTER KORBLOX", id = 8261840689},
    {name = "HORNED KORBLOX", id = 91950080535908},
}
for _, entry in ipairs(skinChangerCards) do table.insert(vx7OutfitCards, entry) end
local vx7OutfitContainer = mkRow(pageSKINS, 500)
vx7OutfitContainer.BackgroundTransparency = 1
local vx7OutfitButtons = {}
local function refreshVX7OutfitCards()
    for _, entry in ipairs(vx7OutfitButtons) do
        local selected = activeVX7Outfit == entry.index
        entry.stroke.Color = selected and COLORS.accentStrong or COLORS.stroke
        entry.stroke.Transparency = selected and 0.1 or 0.6
        entry.button.BackgroundColor3 = selected and COLORS.row2 or COLORS.row
    end
end
local function selectVX7Outfit(index)
    if activeVX7Outfit == index then
        vx7OutfitEngine.remove()
        activeVX7Outfit = 0
    else
        -- Both outfit systems alter the character; restore the existing one first.
        if activeBleedPack ~= "Off" then
            applyPack("Off")
            S.savedBleedPack = "Off"
            refreshBleedCards()
        end
        local ok, applied = pcall(vx7OutfitEngine.apply, index)
        if not ok or not applied then return end
        activeVX7Outfit = index
    end
    S.savedVX7Outfit = activeVX7Outfit
    refreshVX7OutfitCards()
    pcall(function() F.saveConfig(true) end)
end
for i, info in ipairs(vx7OutfitCards) do
    local col = (i - 1) % 4
    local rowIndex = math.floor((i - 1) / 4)
    local card = Instance.new("TextButton", vx7OutfitContainer)
    card.Size = UDim2.new(0, 80, 0, 76)
    card.Position = UDim2.new(0, 10 + col * 88, 0, 4 + rowIndex * 84)
    card.BackgroundColor3 = COLORS.row
    card.BorderSizePixel = 0
    card.Text = ""
    card.ZIndex = 6
    corner(card, 8)
    local outline = stroke(card, COLORS.stroke, 1, 0.6)
    local image = Instance.new("ImageLabel", card)
    image.Size = UDim2.new(1, -8, 0, 48)
    image.Position = UDim2.new(0, 4, 0, 4)
    image.BackgroundTransparency = 1
    image.Image = "rbxthumb://type=Asset&id=" .. tostring(info.id) .. "&w=150&h=150"
    image.ScaleType = Enum.ScaleType.Fit
    image.ZIndex = 7
    local label = Instance.new("TextLabel", card)
    label.Size = UDim2.new(1, -4, 0, 16)
    label.Position = UDim2.new(0, 2, 1, -18)
    label.BackgroundTransparency = 1
    label.Text = info.name
    label.TextColor3 = COLORS.white
    label.Font = Enum.Font.GothamBold
    label.TextSize = 10
    label.ZIndex = 7
    card.Activated:Connect(function()
        if S._anyKeyListening then return end
        selectVX7Outfit(i)
    end)
    table.insert(vx7OutfitButtons, {button = card, stroke = outline, index = i})
end
refreshVX7OutfitCards()
stopVX7OutfitForBleed = function()
    if activeVX7Outfit == 0 then return end
    vx7OutfitEngine.remove()
    activeVX7Outfit = 0
    S.savedVX7Outfit = 0
    refreshVX7OutfitCards()
end
LP.CharacterAdded:Connect(function(character)
    if activeVX7Outfit == 0 then return end
    task.spawn(function()
        character:WaitForChild("Humanoid", 8)
        task.wait(0.8)
        if activeVX7Outfit > 0 and LP.Character == character then
            pcall(vx7OutfitEngine.apply, activeVX7Outfit)
        end
    end)
end)

-- ===================== AUTO SAVE / AUTO APPLY SKINS =====================
local _skinRestoreRunning = false
local function applySavedSkins()
    if _skinRestoreRunning then return end
    _skinRestoreRunning = true
    task.spawn(function()
        local deadline = os.clock() + 30
        local batDone = (S.savedBatSkin == nil)
        local medDone = (S.savedMedusaSkin == nil)
        while os.clock() < deadline and not (batDone and medDone) do
            if not batDone then
                local t = getBatTool()
                if t then batDone = applyAssetToTool(t, S.savedBatSkin) == true end
            end
            if not medDone then
                local t = getMedusaTool()
                if t then medDone = applyAssetToTool(t, S.savedMedusaSkin) == true end
            end
            task.wait(0.6)
        end
        _skinRestoreRunning = false
    end)
    if activeVX7Outfit == 0 and tonumber(S.savedVX7Outfit) and tonumber(S.savedVX7Outfit) > 0 then
        local index = math.floor(tonumber(S.savedVX7Outfit))
        if index >= 1 and index <= #vx7OutfitCards then
            task.spawn(function()
                task.wait(0.8)
                if activeVX7Outfit == 0 then
                    local ok, applied = pcall(vx7OutfitEngine.apply, index)
                    if ok and applied then activeVX7Outfit = index; refreshVX7OutfitCards() end
                end
            end)
        end
    end
    if S.savedBleedPack == "Bleed 6" then S.savedBleedPack = "Off" end
    if S.savedBleedPack and S.savedBleedPack ~= "Off" and (S.savedVX7Outfit or 0) == 0 then
        task.spawn(function()
            task.wait(0.8)
            pcall(function()
                applyPack(S.savedBleedPack)
                refreshBleedCards()
            end)
        end)
    end
end
_G.__PVSApplySavedSkins = applySavedSkins
task.spawn(function()
    task.wait(2.5)
    applySavedSkins()
end)
LP.CharacterAdded:Connect(function()
    task.wait(1.4)
    applySavedSkins()
end)
end
UIS.InputBegan:Connect(function(input, gpe) if S._anyKeyListening then return end if input.UserInputType == Enum.UserInputType.Keyboard then
if gpe or UIS:GetFocusedTextBox() then return end elseif not isGamepadInput(input) then return end if not isBindableInput(input) then return end local kc = input.KeyCode if kbMatch(KB.LaggerToggle, kc) then F.toggleLaggerMode(); F.saveConfig() elseif kbMatch(KB.SpeedToggle, kc) then F.toggleCarryMode(); F.saveConfig() elseif kbMatch(KB.DropBrainrot, kc) then F.runDrop() elseif kbMatch(KB.TPFloor, kc) then F.runTPFloor() elseif kbMatch(KB.InstaReset, kc) then if F.doInstaReset then F.doInstaReset() end elseif kbMatch(KB.AutoLeft, kc) then S.autoLeftEnabled = not S.autoLeftEnabled
if S.autoLeftEnabled then F.queueAutoLeftStart() else F.stopAutoLeft() end if S.autoLeftSetVisual then S.autoLeftSetVisual(S.autoLeftEnabled) end elseif kbMatch(KB.AutoRight, kc) then S.autoRightEnabled = not S.autoRightEnabled if S.autoRightEnabled then F.queueAutoRightStart() else F.stopAutoRight() end if S.autoRightSetVisual then S.autoRightSetVisual(S.autoRightEnabled) end elseif kbMatch(KB.AutoBat, kc) then if not S.autoBatEnabled then F.queueAutoBatStart() if S.autoBatSetVisual then S.autoBatSetVisual(true) end else S.autoBatEnabled = false; S.disableAutoBat()
if S.autoBatSetVisual then S.autoBatSetVisual(false) end end elseif kbMatch(KB.BatV2, kc) then if F.toggleAimbotBatV2 then F.toggleAimbotBatV2() end elseif kbMatch(KB.AimbotV2, kc) then if F.toggleAimbotV2 then F.toggleAimbotV2() end elseif kbMatch(KB.TPBat, kc) then setTPBatState(not tpBatEnabled) elseif kbMatch(KB.GuiHide, kc) then if main.Visible then hideGui() else showGui() end end end) do local ibGui = Instance.new("ScreenGui"); ibGui.Name = "BHubInfoBar"; ibGui.ResetOnSpawn = false; ibGui.IgnoreGuiInset = true; ibGui.DisplayOrder = 12 local okp = pcall(function() if gethui then ibGui.Parent = gethui() end end) if not ibGui.Parent then pcall(function() ibGui.Parent = game:GetService("CoreGui") end) end
if not ibGui.Parent then ibGui.Parent = LP:WaitForChild("PlayerGui") end local IB_BG     = Color3.fromRGB(8, 8, 10); local IB_BORDER = Color3.fromRGB(110, 110, 116); local IB_VAL    = Color3.fromRGB(245, 245, 245); local IB_TRACK  = Color3.fromRGB(38, 38, 42); local infoBar = Instance.new("Frame", ibGui); infoBar.Name = "StealBar"; infoBar.Size = UDim2.new(0, 372, 0, 54); infoBar.Position = UDim2.new(0.5, -186, 1, -68) do local sp = S.stealBarPos if type(sp) == "table" and tonumber(sp.xs) and tonumber(sp.ys) then infoBar.Position = UDim2.new(tonumber(sp.xs), tonumber(sp.xo) or 0, tonumber(sp.ys), tonumber(sp.yo) or 0) end
end infoBar.BackgroundColor3 = IB_BG; infoBar.BackgroundTransparency = 0.18; infoBar.BorderSizePixel = 0; infoBar.Active = true; infoBar.Visible = false; corner(infoBar, 10); stroke(infoBar, IB_BORDER, 1, 0.25) pcall(function() if _G.__BHubBg then local sbg = Instance.new("ImageLabel"); sbg.Name = "StealBarBg"; sbg.BackgroundTransparency = 1; sbg.BorderSizePixel = 0; sbg.Size = UDim2.new(1, 0, 1, 0); sbg.ScaleType = Enum.ScaleType.Crop; sbg.ImageTransparency = 0.45; sbg.ZIndex = 1; sbg.Parent = infoBar; corner(sbg, 10); _G.__BHubBg.register(sbg) end end)
do local pbScale = Instance.new("UIScale", infoBar); pbScale.Name = "PBScale"; _G.__VersincProgressBarScaleObj = pbScale if _G._VersincApplyProgressBarScale then _G._VersincApplyProgressBarScale(S.progressBarScale or 100) else pbScale.Scale = ((tonumber(S.progressBarScale) or 100) / 100) end end do
local avRing = Instance.new("Frame", infoBar); avRing.Name = "AvatarRing"; avRing.Size = UDim2.new(0, 36, 0, 36); avRing.Position = UDim2.new(0, 8, 0.5, -18); avRing.BackgroundColor3 = IB_BORDER; avRing.BorderSizePixel = 0; avRing.ZIndex = 3; corner(avRing, 18); local av = Instance.new("ImageLabel", avRing); av.Size = UDim2.new(1, -2, 1, -2); av.Position = UDim2.new(0, 1, 0, 1); av.BackgroundColor3 = IB_BG; av.BorderSizePixel = 0; av.ScaleType = Enum.ScaleType.Crop; av.ZIndex = 4; corner(av, 17) pcall(function()
av.Image = Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end) end do local acc = Instance.new("Frame", infoBar); acc.Size = UDim2.new(0, 2, 0.55, 0); acc.Position = UDim2.new(0, 0, 0.225, 0); acc.BackgroundColor3 = IB_VAL; acc.BackgroundTransparency = 0.2; acc.BorderSizePixel = 0; corner(acc, 2) end local function _pingMs() local ms = 0 pcall(function() local Stats = game:GetService("Stats") local item = Stats.Network.ServerStatsItem:FindFirstChild("Data Ping") if item then local v = item:GetValue()
if type(v) == "number" then ms = math.floor(v + 0.5) elseif type(v) == "string" then ms = math.floor(tonumber((v:match("[%d%.]+")) or 0) + 0.5) end end end) if ms <= 0 then pcall(function() ms = math.floor(((LP:GetNetworkPing() or 0) * 1000) + 0.5) end) end return math.max(0, ms) end local function _clock() local t = os.date("*t"); local h, ampm = t.hour, "AM" if h >= 12 then ampm = "PM"; if h > 12 then h = h - 12 end end if h == 0 then h = 12 end return string.format("%d:%02d %s", h, t.min, ampm) end local _execName = nil local function _executor() if _execName then return _execName end
local name pcall(function() if identifyexecutor then local a, b = identifyexecutor(); name = a or b end end) if not name or name == "" then pcall(function() if getexecutorname then name = getexecutorname() end end) end if type(name) ~= "string" or name == "" then name = "Unknown" end name = tostring(name):gsub("^%s+", ""):gsub("%s+$", "") if #name > 12 then name = name:sub(1, 12) end _execName = name return name end local function _infoText() return "RAD: " .. tostring(Steal.StealRadius) .. "  DUR: " .. tostring(Steal.StealDuration) .. "s  |  "
.. tostring(_pingMs()) .. "ms  |  " .. _clock() .. "  |  " .. _executor() end
progressRadLbl = Instance.new("TextLabel", infoBar); progressRadLbl.Size = UDim2.new(0, 70, 0, 16); progressRadLbl.Position = UDim2.new(0, 14, 0, 7); progressRadLbl.BackgroundTransparency = 1; progressRadLbl.Text = "STEAL"; progressRadLbl.TextColor3 = IB_VAL; progressRadLbl.Font = Enum.Font.GothamBold; progressRadLbl.TextSize = 9; progressRadLbl.TextXAlignment = Enum.TextXAlignment.Left; progressRadLbl.ZIndex = 3; progressPct = Instance.new("TextLabel", infoBar); progressPct.Size = UDim2.new(0, 70, 0, 22); progressPct.Position = UDim2.new(0, 14, 0, 24); progressPct.BackgroundTransparency = 1; progressPct.Text = "0%"; progressPct.TextColor3 = Color3.fromRGB(250, 250, 250); progressPct.Font = Enum.Font.GothamBold; progressPct.TextSize = 15; progressPct.TextXAlignment = Enum.TextXAlignment.Left; progressPct.ZIndex = 3
do local div = Instance.new("Frame", infoBar); div.Size = UDim2.new(0, 1, 0, 34); div.Position = UDim2.new(0, 88, 0, 10); div.BackgroundColor3 = Color3.fromRGB(170, 170, 176); div.BackgroundTransparency = 0.55; div.BorderSizePixel = 0; div.ZIndex = 3; local pTrack = Instance.new("Frame", infoBar); pTrack.Size = UDim2.new(1, -116, 0, 15); pTrack.Position = UDim2.new(0, 101, 0, 19); pTrack.BackgroundColor3 = IB_TRACK; pTrack.BackgroundTransparency = 0.12; pTrack.BorderSizePixel = 0; pTrack.ZIndex = 2; pTrack.ClipsDescendants = true; corner(pTrack, 8); progressFill = Instance.new("Frame", pTrack); progressFill.Size = UDim2.new(0, 0, 1, 0); progressFill.BackgroundColor3 = Color3.fromRGB(235, 235, 238); progressFill.BackgroundTransparency = 0.08; progressFill.BorderSizePixel = 0; progressFill.ZIndex = 3; corner(progressFill, 8) end do local dn, ds, sp, moved = false, nil, nil, false local function persistStealBar()
local p = infoBar.Position; S.stealBarPos = { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset } pcall(function() if F.saveConfig then F.saveConfig(true) end end) end infoBar.InputBegan:Connect(function(inp) if S.guiLocked == true then return end if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dn = true; moved = false; ds = inp.Position; sp = infoBar.Position inp.Changed:Connect(function() if inp.UserInputState == Enum.UserInputState.End then dn = false if moved then persistStealBar() end end end) end end)
UIS.InputChanged:Connect(function(inp) if dn and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then if S.guiLocked == true then dn = false; return end local d = inp.Position - ds; moved = true; infoBar.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y) end end) end task.spawn(function() while infoBar and infoBar.Parent do task.wait(0.25) pcall(function() infoBar.Visible = autoStealEnabled == true progressRadLbl.Text = _infoText() end) end end) end end function F.loadConfigKeys() local raw = nil
if _isfile(CONFIG_FILE) then raw = _readfile(CONFIG_FILE) elseif _isfile(CONFIG_FILE_LEGACY) then raw = _readfile(CONFIG_FILE_LEGACY) end if not raw or raw == "" then return end local ok,cfg=pcall(function() return HS:JSONDecode(raw) end) if not ok or not cfg then return end _savedCfg=cfg if type(cfg.lang) == "string" then S.lang = cfg.lang end if type(cfg.mobileBtnHidden) == "table" then S.mobileBtnHidden = cfg.mobileBtnHidden end if type(cfg.guiScale) == "number" then S.uiScaleValue = math.floor(math.clamp(cfg.guiScale, 0.6, 1.6) * 100 + 0.5) end S.savedVX7Outfit = tonumber(cfg.vx7Outfit) or 0 local function lk(e,d) if type(d)~="table" then return end;if d.kb and Enum.KeyCode[d.kb] then e.kb=Enum.KeyCode[d.kb] end;if d.gp and Enum.KeyCode[d.gp] then e.gp=Enum.KeyCode[d.gp] end end
lk(KB.DropBrainrot,cfg.dropBrainrotKey);lk(KB.AutoLeft,cfg.autoLeftKey);lk(KB.AutoRight,cfg.autoRightKey); lk(KB.AutoBat,cfg.autoBatKey);lk(KB.TPBat,cfg.tpBatKey);lk(KB.BatV2,cfg.batV2Key);lk(KB.AimbotV2,cfg.aimbotV2Key);lk(KB.LaggerToggle,cfg.laggerToggleKey); lk(KB.TPFloor,cfg.tpFloorKey);lk(KB.InstaReset,cfg.instaResetKey);lk(KB.GuiHide,cfg.guiHideKey);lk(KB.SpeedToggle,cfg.speedToggleKey) if cfg.normalSpeed then NS=cfg.normalSpeed end if cfg.carrySpeed then CS=cfg.carrySpeed end if cfg.selectedStealMode == "V1" or cfg.selectedStealMode == "V2" then selectedStealMode = cfg.selectedStealMode else selectedStealMode = "V1" end if YoutSetStealMode then pcall(YoutSetStealMode, selectedStealMode) end if UI and UI.stealModeLbl then UI.stealModeLbl.Text = selectedStealMode end if cfg.youtAntiBat == true and startAntiBat then pcall(startAntiBat) if VS.setYoutAntiBatVisual then pcall(VS.setYoutAntiBatVisual, true) end end if type(cfg.youtOutfitIndex) == "number" and YoutSetOutfitIndex then pcall(YoutSetOutfitIndex, cfg.youtOutfitIndex) if UI and UI.outfitLbl and YoutGetOutfitLabel then UI.outfitLbl.Text = YoutGetOutfitLabel() end end if type(cfg.aceStealRadii)=="table" then
AceStealRadii.Normal = tonumber(cfg.aceStealRadii.Normal) or AceStealRadii.Normal; AceStealRadii.Semi = tonumber(cfg.aceStealRadii.Semi) or AceStealRadii.Semi end if cfg.grabRadius and type(cfg.grabRadius)=="number" then autoStealRadius=cfg.grabRadius; Steal.StealRadius=cfg.grabRadius elseif selectedStealMode=="Semi" then autoStealRadius=AceStealRadii.Semi; Steal.StealRadius=autoStealRadius else autoStealRadius=AceStealRadii.Normal; Steal.StealRadius=autoStealRadius end if cfg.stealDuration and type(cfg.stealDuration)=="number" and cfg.stealDuration >= 0.1 then
Steal.StealDuration = cfg.stealDuration end if cfg.autoGrabStopEnabled ~= nil then autoGrabStopEnabled = cfg.autoGrabStopEnabled == true; Steal.AutoGrabStopEnabled = autoGrabStopEnabled end if cfg.autoGrabStopTime and type(cfg.autoGrabStopTime)=="number" and cfg.autoGrabStopTime > 0 then autoGrabStopTime = cfg.autoGrabStopTime; Steal.AutoGrabStopTime = cfg.autoGrabStopTime end if cfg.autoGrabDelayRadius and type(cfg.autoGrabDelayRadius)=="number" and cfg.autoGrabDelayRadius > 0 then autoGrabDelayRadius = cfg.autoGrabDelayRadius; Steal.AutoGrabDelayRadius = cfg.autoGrabDelayRadius end
Steal.StealRadius = tonumber(autoStealRadius) or Steal.StealRadius or 20 if cfg.laggerSpeed and type(cfg.laggerSpeed)=="number" then S.LAGGER_SPEED=cfg.laggerSpeed end if cfg.laggerCarrySpeed and type(cfg.laggerCarrySpeed)=="number" then S.LAGGER_CARRY_SPEED=cfg.laggerCarrySpeed end if cfg.autoTPHeight and type(cfg.autoTPHeight)=="number" then S.autoTPHeight=cfg.autoTPHeight end if cfg.autoSwing~=nil then S.autoSwingEnabled=cfg.autoSwing==true end if cfg.guiScale and type(cfg.guiScale)=="number" then task.defer(function()
if _G._VersincApplyGuiScale then _G._VersincApplyGuiScale(cfg.guiScale) end end) end if cfg.autoSaveEnabled ~= nil then S.autoSaveEnabled = cfg.autoSaveEnabled == true else S.autoSaveEnabled = true end if cfg.aimbotSpeed and type(cfg.aimbotSpeed) == "number" and cfg.aimbotSpeed > 0 then AIMBOT_SPEED = cfg.aimbotSpeed end tpBatMode = 1 if KB.TPBat.kb then TP_BAT_KEY = KB.TPBat.kb end if KB.TPBat.gp then TP_BAT_CONTROLLER = KB.TPBat.gp end
if cfg.tpBatLegacyKey and Enum.KeyCode[cfg.tpBatLegacyKey] and not (cfg.tpBatKey and type(cfg.tpBatKey)=="table") then TP_BAT_KEY = Enum.KeyCode[cfg.tpBatLegacyKey]; KB.TPBat.kb = TP_BAT_KEY end if type(cfg.mobileButtonPositions) == "table" then _G.VersincMobileButtonPositions = cfg.mobileButtonPositions end if cfg.mobileButtonScale and type(cfg.mobileButtonScale) == "number" then S.mobileButtonScale = cfg.mobileButtonScale end if cfg.hideMobileButtons ~= nil then S.hideMobileButtons = cfg.hideMobileButtons == true end if cfg.allLockButtons ~= nil then
S.allLockButtons = cfg.allLockButtons == true pcall(function() if VS and VS.setAllLockVisual then VS.setAllLockVisual(S.allLockButtons) end end) end if cfg.lockMobileButtons ~= nil then S.lockMobileButtons = cfg.lockMobileButtons == true end if cfg.moveButtons ~= nil then S.moveButtons = cfg.moveButtons == true end if S.allLockButtons == true then S.moveButtons = false; S.lockMobileButtons = true end if type(cfg.stealBarPos) == "table" then S.stealBarPos = cfg.stealBarPos end if cfg.progressBarScale ~= nil then S.progressBarScale = math.clamp(tonumber(cfg.progressBarScale) or 100, 50, 200)
pcall(function() if _G._VersincApplyProgressBarScale then _G._VersincApplyProgressBarScale(S.progressBarScale) end end) end end function F.loadConfigState() local cfg=_savedCfg;if not cfg then return end if cfg.bgId ~= nil then S.currentBgId = cfg.bgId or "" task.defer(function() if _G._VersincApplyBackground then _G._VersincApplyBackground(S.currentBgId, true) end end) end if type(cfg.bgIntensity)=="number" then S.bgIntensity = cfg.bgIntensity end if cfg.themeName and type(cfg.themeName)=="string" then S.currentThemeName = cfg.themeName task.defer(function()
if _G._VersincApplyTheme then _G._VersincApplyTheme(cfg.themeName) end end) end if UI.normalBox then UI.normalBox.Text=tostring(NS) end if UI.carryBox then UI.carryBox.Text=tostring(CS) end if UI.radInput then UI.radInput.Text = tostring(autoStealRadius or Steal.StealRadius or 20) end if UI.stealDurInput then UI.stealDurInput.Text = tostring(Steal.StealDuration or 1.3) end if UI.stopTimeInput then UI.stopTimeInput.Text = tostring(autoGrabStopTime or Steal.AutoGrabStopTime or 1.00) end
if UI.delayRadInput then UI.delayRadInput.Text = tostring(autoGrabDelayRadius or Steal.AutoGrabDelayRadius or 8) end if progressRadLbl then progressRadLbl.Text = string.format("Radius: %.0f", autoStealRadius or Steal.StealRadius or 20) end if UI.laggerBox then UI.laggerBox.Text=tostring(S.LAGGER_SPEED) end if UI.laggerCarryBox then UI.laggerCarryBox.Text=tostring(S.LAGGER_CARRY_SPEED) end if UI.autoTPHeightBox then UI.autoTPHeightBox.Text=tostring(S.autoTPHeight) end if VS.setAutoGrabStopVisual then pcall(function() VS.setAutoGrabStopVisual(autoGrabStopEnabled == true) end) end
task.spawn(function() task.wait(0.2) if cfg.antiRagdollMode and type(cfg.antiRagdollMode)=="number" then S.antiRagdollMode = (cfg.antiRagdollMode == 2) and 2 or 1 end if cfg.aimbotMode and type(cfg.aimbotMode)=="number" then S.aimbotMode = (cfg.aimbotMode == 2) and 2 or 1 end pcall(function() if S.refreshAimbotMode then S.refreshAimbotMode() end end) if cfg.youtAntiBat == true then task.spawn(function() task.wait(0.8) pcall(function() if startAntiBat then startAntiBat() end end) pcall(function() if VS and VS.setAntiBatVisual then VS.setAntiBatVisual(true) end end) end) end if cfg.antiRagdoll then S.antiRagdollEnabled=true if VS.setAntiRagVisual then VS.setAntiRagVisual(true) end task.wait(0.3); F.startAntiRagdoll() end if cfg.antiDieEnabled then S.antiDieEnabled = true if VS.setAntiDieVisual then VS.setAntiDieVisual(true) end F.startAntiDie() end if cfg.antiFlingShieldEnabled then
S.antiFlingShieldEnabled = true if VS.setAntiFlingVisual then VS.setAntiFlingVisual(true) end F.startAntiFlingShield() end if cfg.removeAccessories then S.removeAccessoriesEnabled = true if VS.setRemoveAccVisual then VS.setRemoveAccVisual(true) end F.startRemoveAccessories() end if cfg.infJumpMode then S.infJumpMode = (cfg.infJumpMode == "v2") and "v2" or "v1" if UI.infJumpModeBtn then UI.infJumpModeBtn.Text = (S.infJumpMode == "v2") and "V2" or "V1" end end if cfg.infJump then infJumpEnabled = true if VS.setInfJumpVisual then VS.setInfJumpVisual(true) end
F.startInfJump() end if cfg.mirrorTPDown then F.setMirrorTPDown(true) if VS.setMirrorTPVisual then VS.setMirrorTPVisual(true) end end if cfg.aimbotSpeed and type(cfg.aimbotSpeed) == "number" and cfg.aimbotSpeed > 0 then AIMBOT_SPEED = cfg.aimbotSpeed if UI.aimbotSpeedBox then UI.aimbotSpeedBox.Text = tostring(AIMBOT_SPEED) end end if cfg.aimbotV1 == true then S.aimbotMode = 1; if setAimbotState then setAimbotState(true) end elseif cfg.aimbotV2 == true then S.aimbotMode = 2; if setAimbotState then setAimbotState(true) end elseif cfg.aimbot then if setAimbotState then setAimbotState(true) end end if VS.setAimbotVisual then VS.setAimbotVisual(aimbotEnabled or (F.isAimbotV2On and F.isAimbotV2On() == true)) end if cfg.batV2 and F.startAimbotBatV2 then F.startAimbotBatV2() end if false and cfg.antiBatBypass then S.antiBatBypassEnabled = true if F.startAimbotBypassAntiBat then pcall(F.startAimbotBypassAntiBat)
elseif setAimbotState and (S.aimbotMode or 1) == 2 then setAimbotState(true) end if VS.setAntiBatBypassVisual then VS.setAntiBatBypassVisual(true) end if VS.setAimbotVisual and (S.aimbotMode or 1) == 2 then VS.setAimbotVisual(true) end end if cfg.tpBat then if VS.setTPBatVisual then VS.setTPBatVisual(true) end if setTPBatState then setTPBatState(true) end end if tpBatModeLbl then tpBatModeLbl.Text = "V1" end if cfg.autoLeft then task.defer(function() task.wait(0.4)
if F.queueAutoLeftStart then F.queueAutoLeftStart() end if S.autoLeftSetVisual then S.autoLeftSetVisual(true) end end) end if cfg.autoRight then task.defer(function() task.wait(0.45) if F.queueAutoRightStart then F.queueAutoRightStart() end if S.autoRightSetVisual then S.autoRightSetVisual(true) end end) end if cfg.autoStealEnabled then if VS.setInstaGrab then VS.setInstaGrab(true) end pcall(startAutoSteal) end if cfg.medusaCounter then S.medusaCounterEnabled=true;if VS.setMedusaVisual then VS.setMedusaVisual(true) end end  if S.medusaCounterEnabled or S.medusaResetEnabled then F.setupMedusa(LP.Character) end if cfg.batCounter then S.batCounterEnabled=true;if VS.setBatCounterVisual then VS.setBatCounterVisual(true) end;S.startBatCounter() end if cfg.laggerMode then S.laggerToggled=true;S.speedMode=false;S.laggerPhase=cfg.laggerCarryMode and 2 or 1;F.refreshSpeedModeLabel() elseif cfg.carryMode then S.speedMode=false;F.toggleCarryMode() end if cfg.autoCarrySpeedEnabled then
S.autoCarrySpeedEnabled = true if S.setAutoCarrySpeedVisual then S.setAutoCarrySpeedVisual(true) end end if cfg.noPlayerCollisionEnabled then F.enableNoPlayerCollision() if VS.setNoPlayerCollisionVisual then VS.setNoPlayerCollisionVisual(true) end end if cfg.safeModeEnabled then S.safeModeEnabled = true if VS.setSafeModeVisual then VS.setSafeModeVisual(true) end end if cfg.autoResetOnMedEnabled and F.setAutoResetOnMed then pcall(F.setAutoResetOnMed, true) if VS.setAutoResetOnMedVisual then pcall(VS.setAutoResetOnMedVisual, true) end end if cfg.autoTPEnabled then S.autoTPEnabled=true;if VS.setAutoTPVisual then VS.setAutoTPVisual(true) end;F.startAutoTP() end if VS.setAutoSwingVisual then VS.setAutoSwingVisual(S.autoSwingEnabled) end
if cfg.autoBat then S.autoBatEnabled=true;if S.autoBatSetVisual then S.autoBatSetVisual(true) end;F.queueAutoBatStart() end if cfg.unwalkEnabled then S.unwalkEnabled=true;if VS.setUnwalkVisual then VS.setUnwalkVisual(true) end;task.spawn(function() task.wait(0.5);F.startUnwalk() end) end if cfg.keyboardOverlay then S.keyboardOverlayEnabled = true if VS.setKeyboardOverlayVisual then VS.setKeyboardOverlayVisual(true) end pcall(function() F.startKeyboardOverlay() end) end if cfg.antiLag then F.enableAntiLag();if VS.setAntiLagVisual then VS.setAntiLagVisual(true) end end
if cfg.stretchRez then enableStretchRez();if VS.setStretchRezVisual then VS.setStretchRezVisual(true) end end if cfg.showTracerEnabled then S.showTracerEnabled = true pcall(function() if F._startTracerESP then F._startTracerESP() end end) if VS.setShowTracerVisual then VS.setShowTracerVisual(true) end end if cfg.ragdollCountdownEnabled then F.setRagdollCountdown(true) if VS.setRagdollCdVisual then VS.setRagdollCdVisual(true) end end S.guiLocked = cfg.guiLocked and true or false if VS.setLockGuiVisual then VS.setLockGuiVisual(S.guiLocked) end if type(cfg.hubPos) == "table" then S.hubPos = cfg.hubPos end
if type(cfg.miniPos) == "table" then S.miniPos = cfg.miniPos end if (S.hubPos or S.miniPos) and _G._VersincSetHubPos then pcall(function() _G._VersincSetHubPos(S.hubPos, S.miniPos) end) task.defer(function() pcall(function() _G._VersincSetHubPos(S.hubPos, S.miniPos) end) end) end if VS.setMoveButtonsVisual then pcall(function() VS.setMoveButtonsVisual(S.moveButtons == true) end) end if VS.setAllLockVisual then pcall(function() VS.setAllLockVisual(S.allLockButtons == true) end) end if cfg.hideMobileButtons then S.hideMobileButtons = true if VS.setHideMobileVisual then VS.setHideMobileVisual(true) end end if cfg.mobileButtonScale then
S.mobileButtonScale = tonumber(cfg.mobileButtonScale) or 0.80 end if type(cfg.mobileButtonPositions) == "table" then _G.VersincMobileButtonPositions = cfg.mobileButtonPositions end if cfg.lineESP or cfg.speedESP then if K7 then K7.lineESPEnabled = true; K7.speedESPEnabled = true end if VS.setLineESPVisual then VS.setLineESPVisual(true) end pcall(function() if K7 and K7.refreshESP then K7.refreshESP() end end) end if cfg.fovEnabled and K7 then
K7.fovEnabled = true if cfg.fovValue then K7.fovValue = tonumber(cfg.fovValue) or K7.fovValue end if VS.setFOVVisual then VS.setFOVVisual(true) end pcall(function() if K7.applyFOV then K7.applyFOV() end end) end if cfg.korbloxSide and type(cfg.korbloxSide)=="number" then korbloxSide = math.clamp(math.floor(cfg.korbloxSide), 1, 3) if K7 then K7.korbloxSide = korbloxSide end end if cfg.headless and K7 then K7.headlessEnabled = true if VS.setHeadlessVisual then VS.setHeadlessVisual(true) end task.spawn(function() local function applyH() local char = LP.Character if char and K7.applyHeadless then
pcall(K7.applyHeadless, char, true) end end task.wait(0.4); applyH(); task.wait(1.0); applyH() end) end if cfg.korblox and K7 then K7.korbloxEnabled = true if VS.setKorbloxVisual then VS.setKorbloxVisual(true) end task.spawn(function() local function applyK() local char = LP.Character if char and K7.applyKorblox then pcall(K7.applyKorblox, char, true) end end task.wait(0.5); applyK(); task.wait(1.2); applyK() end) end if cfg.bodyLock and K7 then K7.bodyLockEnabled = true if cfg.bodyLockRadius then K7.bodyLockRadius = tonumber(cfg.bodyLockRadius) or K7.bodyLockRadius end
if VS.setBodyLockVisual then VS.setBodyLockVisual(true) end pcall(function() if K7.startBodyLock then K7.startBodyLock() end end) end if K7 and cfg.animPack and type(cfg.animPack) == "string" then K7.animPackName = cfg.animPack if K7.ANIM_PACK_LIST then for i, n in ipairs(K7.ANIM_PACK_LIST) do if n == cfg.animPack then K7.animPackIndex = i break end end end if UI.animPackLbl then pcall(function() UI.animPackLbl.Text = K7.animPackName end) end end if cfg.animPackEnabled and K7 then K7.animPackEnabled = true if VS.setAnimPackVisual then VS.setAnimPackVisual(true) end task.spawn(function()
task.wait(0.6) pcall(function() if K7.applyAnimPack then K7.applyAnimPack(K7.animPackName) end end) task.wait(1.2) pcall(function() if K7.animPackEnabled and K7.applyAnimPack then K7.applyAnimPack(K7.animPackName) end end) end) end if cfg.vx7Outfit then S.savedVX7Outfit = tonumber(cfg.vx7Outfit) or 0; if _G.__PVSApplySavedSkins then _G.__PVSApplySavedSkins() end end if cfg.batSkinId then S.savedBatSkin = tonumber(cfg.batSkinId) or cfg.batSkinId end if cfg.medusaSkinId then S.savedMedusaSkin = tonumber(cfg.medusaSkinId) or cfg.medusaSkinId end if type(cfg.bleedPack) == "string" and cfg.bleedPack ~= "Off" and cfg.bleedPack ~= "Bleed 6" then S.savedBleedPack = cfg.bleedPack end if cfg.rainbowTools ~= nil then S.rainbowToolsEnabled = cfg.rainbowTools == true if S.rainbowToolsEnabled then task.spawn(function() task.wait(1.0) pcall(function() if VS and VS.setRainbowToolsVisual then VS.setRainbowToolsVisual(true) end end) pcall(function() if _G.__PVSRainbowTools then _G.__PVSRainbowTools.setEnabled(true) end end) end) end end if S.savedBatSkin or S.savedMedusaSkin or S.savedBleedPack then task.spawn(function() task.wait(0.5) pcall(function() if _G.__PVSApplySavedSkins then _G.__PVSApplySavedSkins() end end) end) end if cfg.noIntro ~= nil then S.noIntroEnabled = cfg.noIntro == true if S.noIntroEnabled then S.introEnabled = false end if VS.setNoIntroVisual then pcall(function() VS.setNoIntroVisual(S.noIntroEnabled) end) end end if cfg.tronTrail ~= nil then pcall(function() F.setTronTrail(cfg.tronTrail == true, false) end) if VS.setTronTrailVisual then pcall(function() VS.setTronTrailVisual(cfg.tronTrail == true) end) end end if cfg.shinyMode ~= nil then pcall(function() F.setShinyMode(cfg.shinyMode == true, false) end) if VS.setShinyModeVisual then pcall(function() VS.setShinyModeVisual(cfg.shinyMode == true) end) end end if cfg.baseXRay ~= nil then pcall(function() F.setBaseXRay(cfg.baseXRay == true, false) end) if VS.setBaseXRayVisual then pcall(function() VS.setBaseXRayVisual(cfg.baseXRay == true) end) end end if cfg.brainrotXRay ~= nil then pcall(function() F.setBrainrotXRay(cfg.brainrotXRay == true, false) end) if VS.setBrainrotXRayVisual then pcall(function() VS.setBrainrotXRayVisual(cfg.brainrotXRay == true) end) end end if cfg.skyTheme and K7 and K7.applySkyTheme then pcall(function() K7.applySkyTheme(cfg.skyTheme) end) end task.delay(1.5, function() S._cfgReady = true; pcall(F.saveConfig, true) end) end) end S.introEnabled = S.introEnabled ~= false if S.noIntroEnabled or (_savedCfg and _savedCfg.noIntro == true) then S.noIntroEnabled = true; S.introEnabled = false end function F.playVersicnIntro()
if S.introEnabled == false or S.noIntroEnabled == true or (_savedCfg and _savedCfg.noIntro == true) then return end
local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 5)
if not pg then return end
local old = pg:FindFirstChild("VersicnIntro")
if old then old:Destroy() end
local INTRO_B64 = [[SUQzBAAAAAAJMlRYWFgAAAASAAADbWFqb3JfYnJhbmQAaXNvbQBUWFhYAAAAEwAAA21pbm9yX3ZlcnNpb24ANTEyAFRYWFgAAAAkAAADY29tcGF0aWJsZV9icmFuZHMAaXNvbWlzbzJhdmMxbXA0MQBUWFhYAAAABgAAA0h3ADEAVFhYWAAABn8AAANMdk1ldGFJbmZvAHsiZGF0YSI6eyJhZHNUZW1wbGF0ZUlkIjoiIiwiYXBwVmVyc2lvbiI6IjIwLjYuMCIsImJ1c2luZXNzQ29tcG9uZW50SWQiOiIiLCJidXNpbmVzc1RlbXBsYXRlSWQiOiIiLCJjYXBhYmlsaXR5TmFtZSI6IiIsImNvbW1lcmNpYWxfcGFyYW1zIjp7fSwiZHJhZnRJbmZvIjp7InZpZGVvTWF0ZXJpYWxJZCI6IjEwMDAxNDM3ODcifSwiZWRpdFNvdXJjZSI6IiIsImVkaXRUeXBlIjoiZWRpdCIsImVudGVyRnJvbSI6Im5ldyIsImV4cG9ydFR5cGUiOiJleHBvcnQiLCJleHRlbmRUZW1wbGF0ZUlkIjoiIiwiZXh0ZW5kVGVtcGxhdGVUeXBlIjowLCJmaWx0ZXJJZCI6IiIsImdyZWVuc2NyZWVuTGF5b3V0VHlwZSI6IiIsImluZm9TdGlja2VySWQiOiIiLCJsYXVuY2hNb2RlIjoibGF1bmNoIiwibGF1bmNoX2VudGVyX2Zyb20iOiJlbnRlcl9sYXVuY2giLCJsb2NrX2NudF9saXN0IjoiIiwibW92aWUzZFRleHRUZW1wbGF0ZUlkIjoiIiwib3JpZ2luYWxfdm9sdW1lIjoyMDksIm9zIjoiYW5kcm9pZCIsInByb2R1Y3QiOiJ2aWN1dCIsInJlZ2lvbiI6IlJVIiwic2xvd01vdGlvbiI6Im5vbmUiLCJzb3VyY2VfcGxhdGZvcm0iOiJtb2JpbGVfMiIsInN0aWNrZXJJZCI6IiIsInRlbXBsYXRlSWQiOiIiLCJ0ZXh0U3BlY2lhbEVmZmVjdCI6IiIsInRoZW1lX3BhcmFtcyI6IltdIiwidHJhbnNmZXJNZXRob2QiOiIiLCJ0cmFuc2l0aW9ucyI6IiIsInVzZWRfdWdjX3RpbWJyZV9pbmZvIjoie1widGV4dF90b19zcGVlY2hcIjpbXSxcInZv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KVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQY/wEACAAyAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uQZEEP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVUxBTUU0LjEgKGFscGhhIDApVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVf/7kmRAj/AAAGkAAAAIAAANIAAAAQAAAaQAAAAgAAA0gAAABFVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVMQU1FNC4xIChhbHBoYSAwKVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVX/+5JkQI/wAABpAAAACAAADSAAAAEAAAGkAAAAIAAANIAAAARVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVTEFNRTQuMSAoYWxwaGEgMClVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV//uSZECP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAEVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVQ==]]
local INTRO_URL = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/INTRO_MUZIK.mp3"
local INTRO_PATH = CONFIG_FOLDER .. "/INTRO_MUZIK.mp3"
local function b64dec(data)
local b = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
data = (tostring(data):gsub('[^' .. b .. '=]', ''))
return (data:gsub('.', function(x)
if x == '=' then return '' end
local r, f = '', (b:find(x, 1, true) - 1)
for i = 6, 1, -1 do r = r .. (f % 2^i - f % 2^(i - 1) > 0 and '1' or '0') end
return r
end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x)
if #x ~= 8 then return '' end
return string.char(tonumber(x, 2))
end))
end
local function getIntroSoundId()
local wf = _writefile or writefile
local gca = getcustomasset or getsynasset
if not (wf and gca) then return nil end
local have = false
pcall(function()
if _isfile and _isfile(INTRO_PATH) then
local d = _readfile(INTRO_PATH)
if type(d) == "string" and #d > 10000 and (d:sub(1, 3) == "ID3" or d:byte(1) == 0xFF) then have = true end
end
end)
if not have then
local body = nil
pcall(function() body = b64dec(INTRO_B64) end)
if type(body) ~= "string" or #body < 10000 then body = nil end
if not body then
local response
pcall(function() if request then response = request({Url=INTRO_URL, Method="GET"}) end end)
if not response then pcall(function() if http_request then response = http_request({Url=INTRO_URL, Method="GET"}) end end) end
if not response then pcall(function() if syn and syn.request then response = syn.request({Url=INTRO_URL, Method="GET"}) end end) end
body = type(response) == "table" and (response.Body or response.body) or nil
if type(body) ~= "string" or #body < 10000 then body = nil end
end
if not body then return nil end
pcall(wf, INTRO_PATH, body)
end
local ok, asset = pcall(gca, INTRO_PATH)
if ok and type(asset) == "string" and asset ~= "" then return asset end
return nil
end
task.spawn(function()
local accent = S.themeColor or Color3.fromRGB(85, 255, 255)
local igui = Instance.new("ScreenGui")
igui.Name = "VersicnIntro"; igui.ResetOnSpawn = false; igui.IgnoreGuiInset = true
igui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; igui.DisplayOrder = 9999
igui.Parent = pg
local holder = Instance.new("Frame", igui)
holder.Name = "BHubIntro"; holder.Size = UDim2.fromScale(1, 1); holder.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
holder.BackgroundTransparency = 1; holder.BorderSizePixel = 0; holder.Active = true; holder.ZIndex = 900
local LOGO_PATH = CONFIG_FOLDER .. "/BHUB_LOGO.jpg"
local LOGO_URL = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/refs/heads/main/BHUB_LOGO.jpg"
local logoPath = nil
do
local wf = _writefile or writefile
local gca = getcustomasset or getsynasset
if wf and gca then
local okc = false
pcall(function()
if _isfile and _isfile(LOGO_PATH) then
local d = _readfile(LOGO_PATH)
if type(d) == "string" and #d > 5000 and d:byte(1) == 0xFF and d:byte(2) == 0xD8 then okc = true end
end
end)
if not okc then
local response
pcall(function() if request then response = request({Url=LOGO_URL, Method="GET"}) end end)
if not response then pcall(function() if http_request then response = http_request({Url=LOGO_URL, Method="GET"}) end end) end
if not response then pcall(function() if syn and syn.request then response = syn.request({Url=LOGO_URL, Method="GET"}) end end) end
local body = type(response) == "table" and (response.Body or response.body) or nil
if type(body) == "string" and #body > 5000 and body:byte(1) == 0xFF and body:byte(2) == 0xD8 then pcall(wf, LOGO_PATH, body) end
end
local okA, asset = pcall(gca, LOGO_PATH)
if okA and type(asset) == "string" and asset ~= "" then logoPath = asset end
end
end
if not logoPath then pcall(function() if _G.__BHubBg and _G.__BHubBg.resolveDefault then logoPath = _G.__BHubBg.resolveDefault() end end) end
local logo = Instance.new("ImageLabel", holder)
logo.AnchorPoint = Vector2.new(0.5, 0.5); logo.Position = UDim2.new(0.5, 0, 0.5, -70)
logo.Size = UDim2.fromOffset(120, 120); logo.BackgroundTransparency = 1
logo.Image = logoPath or ""; logo.ImageTransparency = 1; logo.ScaleType = Enum.ScaleType.Crop; logo.ZIndex = 901
local lc = Instance.new("UICorner", logo); lc.CornerRadius = UDim.new(0, 20)
local logoStroke = Instance.new("UIStroke", logo); logoStroke.Color = accent; logoStroke.Thickness = 2; logoStroke.Transparency = 1
local logoScale = Instance.new("UIScale", logo); logoScale.Scale = 0.7
local function lbl(text, y, size, font, col)
local l = Instance.new("TextLabel", holder)
l.AnchorPoint = Vector2.new(0.5, 0.5); l.Position = UDim2.new(0.5, 0, 0.5, y)
l.Size = UDim2.new(1, -40, 0, size + 10); l.BackgroundTransparency = 1
l.Text = text; l.TextColor3 = col; l.Font = font; l.TextSize = size
l.TextTransparency = 1; l.TextStrokeTransparency = 1; l.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
l.ZIndex = 901
return l
end
local t1 = lbl("BHUB DUELS", 40, 28, Enum.Font.GothamBlack, accent)
local t2 = lbl("BEST FREE DUEL SCRIPT!", 76, 20, Enum.Font.GothamBold, Color3.fromRGB(245, 245, 247))
local t3 = lbl(".gg/RmFJ5x5rF", 106, 13, Enum.Font.GothamMedium, Color3.fromRGB(170, 170, 180))
local t4 = lbl(((S.lang or "ru") == "ru") and "нажми, чтобы пропустить" or "tap to skip", 150, 11, Enum.Font.Gotham, Color3.fromRGB(170, 170, 180))
t4.TextTransparency = 0.45
local introSound = nil
local function stopMusic() pcall(function() if introSound then introSound:Stop(); introSound:Destroy(); introSound = nil end end) end
task.spawn(function()
local soundId = getIntroSoundId() or "rbxassetid://76650356472656"
if not soundId then return end
pcall(function()
introSound = Instance.new("Sound")
introSound.Name = "BHubMayIntroMusic"
introSound.SoundId = soundId
introSound.Volume = 0.8
introSound.Looped = false
introSound.Parent = game:GetService("SoundService")
introSound:Play()
if not introSound.IsLoaded then
task.spawn(function()
local t0s = os.clock()
while introSound and introSound.Parent and not introSound.IsLoaded and os.clock() - t0s < 3 do task.wait(0.05) end
pcall(function() if introSound and introSound.Parent and not introSound.IsPlaying then introSound:Play() end end)
end)
end
end)
end)
local skipped = false
holder.InputBegan:Connect(function() skipped = true end)
local fi = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
TS:Create(holder, fi, {BackgroundTransparency = 0.25}):Play()
TS:Create(logoScale, TweenInfo.new(0.6, Enum.EasingStyle.Back), {Scale = 1}):Play()
TS:Create(logo, fi, {ImageTransparency = 0}):Play()
TS:Create(logoStroke, fi, {Transparency = 0.3}):Play()
for i, l in ipairs({t1, t2, t3}) do
task.delay(0.15 * i, function()
if not skipped then TS:Create(l, fi, {TextTransparency = 0, TextStrokeTransparency = 0.4}):Play() end
end)
end
local t0 = os.clock()
while os.clock() - t0 < 8 and not skipped do task.wait(0.05) end
local fo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
TS:Create(holder, fo, {BackgroundTransparency = 1}):Play()
TS:Create(logo, fo, {ImageTransparency = 1}):Play()
TS:Create(logoStroke, fo, {Transparency = 1}):Play()
for _, l in ipairs({t1, t2, t3, t4}) do TS:Create(l, fo, {TextTransparency = 1, TextStrokeTransparency = 1}):Play() end
if introSound then pcall(function() TS:Create(introSound, fo, {Volume = 0}):Play() end) end
if skipped then S.introEnabled = false end
task.wait(0.45)
stopMusic()
pcall(function() igui:Destroy() end)
end)
end
local okKeys, errKeys = pcall(F.loadConfigKeys) if not okKeys then warn("[BHUB DUELS] F.loadConfigKeys error:", tostring(errKeys)) end
local okGui, errGui = pcall(F.buildGui) if not okGui then warn("[BHUB DUELS] GUI error:", tostring(errGui)); print("[BHUB DUELS] GUI FAILED:", tostring(errGui)) else _genv.__BHubLoaded = true; print("[BHUB DUELS] GUI built OK") task.defer(function() task.wait(0.15) pcall(function() F.playVersicnIntro() end) end) end local okState, errState = pcall(F.loadConfigState) if not okState then warn("[BHUB DUELS] F.loadConfigState error:", tostring(errState)) end if not _savedCfg then S._cfgReady = true end task.delay(6, function() S._cfgReady = true end) pcall(function() F.buildMobileButtons() if F.applyMobileButtonSize then F.applyMobileButtonSize() end
if F.applyMobileButtonsHidden then F.applyMobileButtonsHidden() end if F.applyMobileBtnVis then F.applyMobileBtnVis() end end) print("[BHUB DUELS] Loaded (Delta-compatible build)" .. (_IS_MOBILE and " [MOBILE PERF]" or " [PC]"))
pcall(function()
local mt = getrawmetatable(game)
if not mt then return end
local oldIdx = mt.__index
local oldNewIdx = mt.__newindex
local spoofedVelocity = Vector3.zero
local function _adIndex(self, key)
if not checkcaller() and (key == "AssemblyLinearVelocity" or key == "Velocity") then
if typeof(self) == "Instance" and self:IsA("BasePart") and self.Name == "HumanoidRootPart" then
local ch = LP.Character
if ch and self:IsDescendantOf(ch) then
return spoofedVelocity
end
end
end
return oldIdx(self, key)
end
local function _adNewIndex(self, key, value)
if not checkcaller() and (key == "AssemblyLinearVelocity" or key == "Velocity") then
if typeof(self) == "Instance" and self:IsA("BasePart") and self.Name == "HumanoidRootPart" then
local ch = LP.Character
if ch and self:IsDescendantOf(ch) then
spoofedVelocity = value
return
end
end
end
return oldNewIdx(self, key, value)
end
setreadonly(mt, false)
if newcclosure then
mt.__index = newcclosure(_adIndex)
mt.__newindex = newcclosure(_adNewIndex)
else
mt.__index = _adIndex
mt.__newindex = _adNewIndex
end
setreadonly(mt, true)
end)
 task.defer(function() task.wait(1.2) pcall(function() F.saveConfig(true) end) end)
