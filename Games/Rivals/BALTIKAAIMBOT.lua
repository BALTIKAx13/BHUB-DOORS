local function BHubInterface()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UIS = game:GetService("UserInputService")
    local TS = game:GetService("TweenService")
    local HttpService = game:GetService("HttpService")
    local LP = Players.LocalPlayer

    pcall(function()
        local G = (type(getgenv) == "function" and getgenv()) or _G
        if G.BHUBAIMBOT_UNLOAD then pcall(G.BHUBAIMBOT_UNLOAD) end
        G.BHUBAIMBOT_UNLOAD = nil
    end)

    local IS_MOBILE = false
    pcall(function() IS_MOBILE = UIS.TouchEnabled and (not UIS.KeyboardEnabled or not UIS.MouseEnabled) end)

    local HUB_TITLE = "BHUB AIMBOT"
    local TAG_LINE_1 = "BEST FREE AIMBOT SCRIPT"
    local TAG_LINE_2 = "BALTIKA HUB AIMBOT"
    local DISCORD_LINK = "https://discord.gg/dt5PhHhNX"
    local DISCORD_SHORT = ".gg/dt5PhHhNX"

    local COLORS = {
        bg = Color3.fromRGB(5, 5, 8),
        panel = Color3.fromRGB(12, 12, 15),
        row = Color3.fromRGB(18, 18, 22),
        row2 = Color3.fromRGB(30, 30, 35),
        stroke = Color3.fromRGB(200, 200, 210),
        strokeSoft = Color3.fromRGB(60, 60, 60),
        white = Color3.fromRGB(245, 245, 247),
        text = Color3.fromRGB(228, 228, 236),
        dim = Color3.fromRGB(170, 170, 180),
        accent = Color3.fromRGB(245, 245, 247),
        accentStrong = Color3.fromRGB(220, 230, 240),
        good = Color3.fromRGB(100, 220, 160),
        risky = Color3.fromRGB(255, 110, 120),
    }

    local THEMES = {
        { name = "BLUE", color = Color3.fromRGB(58, 128, 245) },
        { name = "PURPLE", color = Color3.fromRGB(170, 80, 255) },
        { name = "PINK", color = Color3.fromRGB(255, 90, 200) },
        { name = "YELLOW", color = Color3.fromRGB(255, 214, 0) },
        { name = "WHITE", color = Color3.fromRGB(245, 245, 247) },
    }
    local themeHooks = {}
    local function onTheme(fn) themeHooks[#themeHooks + 1] = fn end

    local CONFIG_PATH = "BHUB rework/Games/Universal/aimbot.json"
    pcall(function()
        if type(makefolder) == "function" and type(isfolder) == "function" then
            if not isfolder("BHUB rework") then makefolder("BHUB rework") end
            if not isfolder("BHUB rework/Games") then makefolder("BHUB rework/Games") end
            if not isfolder("BHUB rework/Games/Universal") then makefolder("BHUB rework/Games/Universal") end
        end
    end)

    local SavedData = {}
    pcall(function()
        if type(isfile) == "function" and isfile(CONFIG_PATH) then
            local d = HttpService:JSONDecode(readfile(CONFIG_PATH))
            if type(d) == "table" then SavedData = d end
        end
    end)

    local BG_IMAGES = {}

    local UISet = {
        themeName = "WHITE",
        bgI = 0.58,
        guiScale = 1,
        noIntro = false,
        headTag = true,
        locked = false,
        bgName = "",
    }
    do
        local su = SavedData.ui
        if type(su) == "table" then
            if type(su.themeName) == "string" then UISet.themeName = su.themeName end
            if type(su.bgI) == "number" then UISet.bgI = math.clamp(su.bgI, 0, 1) end
            if type(su.guiScale) == "number" then UISet.guiScale = math.clamp(su.guiScale, 0.6, 1.6) end
            if type(su.noIntro) == "boolean" then UISet.noIntro = su.noIntro end
            if type(su.headTag) == "boolean" then UISet.headTag = su.headTag end
            if type(su.locked) == "boolean" then UISet.locked = su.locked end
            if type(su.bgName) == "string" and BG_IMAGES[su.bgName] then UISet.bgName = su.bgName end
        end
    end
    local function themeColor()
        for _, t in ipairs(THEMES) do
            if t.name == UISet.themeName then return t.color end
        end
        return THEMES[#THEMES].color
    end
    local function applyTheme()
        local c = themeColor()
        COLORS.accent = c
        for _, fn in ipairs(themeHooks) do pcall(fn, c) end
    end

    local function dummyControl()
        local d = { Value = nil, Mode = "Toggle" }
        function d:OnChanged(_) end
        function d:SetValue(_) end
        function d:SetValueRGB(_) end
        function d:GetState() return false end
        function d:AddKeyPicker(_) return dummyControl() end
        function d:AddColorPicker(_) return dummyControl() end
        return d
    end
    local toggleDummies, optionDummies = {}, {}
    local safeToggles = setmetatable({}, { __index = function(_, k)
        if not toggleDummies[k] then
            toggleDummies[k] = dummyControl()
            toggleDummies[k].Value = false
        end
        return toggleDummies[k]
    end })
    local safeOptions = setmetatable({}, { __index = function(_, k)
        if not optionDummies[k] then optionDummies[k] = dummyControl() end
        return optionDummies[k]
    end })

    local Library = {
        _floorRows = {},
        Toggles = safeToggles,
        Options = safeOptions,
        IsMobile = IS_MOBILE,
        LiveNotifications = true,
        Scheme = {
            BackgroundColor = COLORS.bg,
            MainColor = COLORS.panel,
            AccentColor = themeColor(),
            OutlineColor = COLORS.stroke,
            FontColor = COLORS.text,
            Font = Enum.Font.GothamBold,
        },
        Unloaded = false,
    }
    onTheme(function(c) Library.Scheme.AccentColor = c end)
    applyTheme()

    UISet.lang = "EN"
    do
        local su = SavedData.ui
        if type(su) == "table" and su.lang == "RU" then UISet.lang = "RU" end
    end

    local LANG_RU = {}
    local LANG_REV = {}
    for k, v in pairs(LANG_RU) do LANG_REV[v] = k end
    local function tr(s)
        if UISet.lang == "RU" and type(s) == "string" then return LANG_RU[s] or s end
        return s
    end

    local main
    local miniBtn
    local saveQueued = false
    local function saveAll()
        if type(writefile) ~= "function" then return end
        if saveQueued then return end
        saveQueued = true
        task.delay(0.4, function()
            saveQueued = false
            pcall(function()
                local out = { toggles = {}, options = {}, ui = {
                    themeName = UISet.themeName,
                    bgI = UISet.bgI,
                    guiScale = UISet.guiScale,
                    noIntro = UISet.noIntro,
                    headTag = UISet.headTag,
                    locked = UISet.locked,
                    bgName = UISet.bgName,
                    lang = UISet.lang,
                } }
                if main then
                    out.ui.hx = main.Position.X.Offset
                    out.ui.hy = main.Position.Y.Offset
                    out.ui.hxs = main.Position.X.Scale
                    out.ui.hys = main.Position.Y.Scale
                end
                if miniBtn then
                    out.ui.mx = miniBtn.Position.X.Offset
                    out.ui.my = miniBtn.Position.Y.Offset
                    out.ui.mxs = miniBtn.Position.X.Scale
                    out.ui.mys = miniBtn.Position.Y.Scale
                end
                for k, t in pairs(Library.Toggles) do
                    out.toggles[k] = t.Value == true
                end
                for k, o in pairs(Library.Options) do
                    local v = o.Value
                    if o.Type == "KeyPicker" then
                        out.options[k] = { _kp = true, v = v, m = o.Mode }
                    elseif typeof(v) == "Color3" then
                        out.options[k] = { _c = true, r = v.R, g = v.G, b = v.B }
                    elseif type(v) == "table" then
                        local ok2, enc = pcall(function() return HttpService:JSONDecode(HttpService:JSONEncode(v)) end)
                        if ok2 then out.options[k] = enc end
                    elseif type(v) == "number" or type(v) == "string" or type(v) == "boolean" then
                        out.options[k] = v
                    end
                end
                local merged = { toggles = {}, options = {}, ui = out.ui }
                if type(isfile) == "function" and type(readfile) == "function" and isfile(CONFIG_PATH) then
                    local okR, prev = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_PATH)) end)
                    if okR and type(prev) == "table" then
                        if type(prev.toggles) == "table" then for k, v in pairs(prev.toggles) do merged.toggles[k] = v end end
                        if type(prev.options) == "table" then for k, v in pairs(prev.options) do merged.options[k] = v end end
                    end
                end
                for k, v in pairs(out.toggles) do merged.toggles[k] = v end
                for k, v in pairs(out.options) do merged.options[k] = v end
                writefile(CONFIG_PATH, HttpService:JSONEncode(merged))
            end)
        end)
    end

    local function savedToggle(idx)
        local s = SavedData.toggles
        if type(s) == "table" and s[idx] ~= nil then return s[idx] == true end
        return nil
    end
    local function savedOption(idx)
        local s = SavedData.options
        if type(s) == "table" and s[idx] ~= nil then
            local v = s[idx]
            if type(v) == "table" and v._c then return Color3.new(v.r, v.g, v.b) end
            return v
        end
        return nil
    end

    local GUI = Instance.new("ScreenGui")
    GUI.Name = "BHUBAIMBOT"
    GUI.ResetOnSpawn = false
    GUI.IgnoreGuiInset = true
    GUI.DisplayOrder = 999
    GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function()
        local parents = {}
        pcall(function() if type(gethui) == "function" then table.insert(parents, gethui()) end end)
        pcall(function() table.insert(parents, game:GetService("CoreGui")) end)
        pcall(function() table.insert(parents, LP:FindFirstChildOfClass("PlayerGui")) end)
        for _, par in ipairs(parents) do
            if par then
                for _, ch in ipairs(par:GetChildren()) do
                    if ch.Name == "BHUBAIMBOT" and ch ~= GUI then
                        pcall(function() ch:Destroy() end)
                    end
                end
            end
        end
    end)
    pcall(function()
        if type(gethui) == "function" then GUI.Parent = gethui() end
    end)
    if not GUI.Parent then
        pcall(function() GUI.Parent = game:GetService("CoreGui") end)
    end
    if not GUI.Parent then
        pcall(function() GUI.Parent = LP:WaitForChild("PlayerGui") end)
    end
    pcall(function()
        if type(protectgui) == "function" then protectgui(GUI) end
    end)

    local function applyLang()
        local toRU = UISet.lang == "RU"
        for _, el in ipairs(GUI:GetDescendants()) do
            if el:IsA("TextLabel") or el:IsA("TextButton") then
                local t = el.Text
                if toRU and LANG_RU[t] then
                    el.Text = LANG_RU[t]
                elseif (not toRU) and LANG_REV[t] then
                    el.Text = LANG_REV[t]
                end
            end
        end
    end

    local function corner(o, r)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, r)
        c.Parent = o
        return c
    end
    local function stroke(o, col, th, tr)
        local s = Instance.new("UIStroke")
        s.Color = col
        s.Thickness = th or 1
        s.Transparency = tr or 0.7
        s.Parent = o
        return s
    end
    local function mkText(parent, txt, size, color, bold)
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Text = tr(txt or "")
        l.TextColor3 = color or COLORS.text
        l.Font = bold and Enum.Font.GothamBold or Enum.Font.GothamMedium
        l.TextSize = size or 12
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextTruncate = Enum.TextTruncate.AtEnd
        l.ZIndex = 7
        l.Parent = parent
        return l
    end

    local notifHolder = Instance.new("Frame")
    notifHolder.Name = "Notifs"
    notifHolder.BackgroundTransparency = 1
    notifHolder.Size = UDim2.new(0, 260, 1, -70)
    notifHolder.Position = UDim2.new(1, -270, 0, 56)
    notifHolder.ZIndex = 50
    notifHolder.Parent = GUI
    local notifLayout = Instance.new("UIListLayout")
    notifLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    notifLayout.Padding = UDim.new(0, 6)
    notifLayout.Parent = notifHolder

    local UIBgImage = nil

    local function doNotify(title, desc, t, image)
        if Library.Unloaded then return end
        task.spawn(function()
            local f = Instance.new("Frame")
            f.BackgroundColor3 = COLORS.panel
            f.BorderSizePixel = 0
            f.Size = UDim2.new(1, 0, 0, 46)
            f.ZIndex = 51
            f.BackgroundTransparency = 1
            f.ClipsDescendants = true
            f.Parent = notifHolder
            corner(f, 10)
            local st = stroke(f, COLORS.accent, 1.4, 0.4)
            st.Transparency = 1
            local bar = Instance.new("Frame")
            bar.BackgroundColor3 = themeColor()
            bar.BorderSizePixel = 0
            bar.Size = UDim2.new(0, 3, 1, -12)
            bar.Position = UDim2.new(0, 5, 0, 6)
            bar.ZIndex = 52
            bar.BackgroundTransparency = 1
            bar.Parent = f
            corner(bar, 2)
            onTheme(function(c) if bar.Parent then bar.BackgroundColor3 = c end end)
            TS:Create(bar, TweenInfo.new(0.2), { BackgroundTransparency = 0 }):Play()
            local textX = 16
            local img, bgImg
            local bgSrc = (image and tostring(image)) or UIBgImage
            if bgSrc then
                bgImg = Instance.new("ImageLabel")
                bgImg.BackgroundTransparency = 1
                bgImg.Size = UDim2.new(1, 0, 1, 0)
                bgImg.Position = UDim2.new(0, 0, 0, 0)
                bgImg.ZIndex = 51
                bgImg.Image = bgSrc
                bgImg.ImageTransparency = 1
                bgImg.ScaleType = Enum.ScaleType.Crop
                bgImg.Parent = f
                corner(bgImg, 10)
                TS:Create(bgImg, TweenInfo.new(0.25), { ImageTransparency = image and 0.82 or 0.55 }):Play()
            end
            if image then
                img = Instance.new("ImageLabel")
                img.BackgroundTransparency = 1
                img.Size = UDim2.new(0, 32, 0, 32)
                img.Position = UDim2.new(0, 12, 0.5, -16)
                img.ZIndex = 52
                img.Image = tostring(image)
                img.ImageTransparency = 1
                img.Parent = f
                TS:Create(img, TweenInfo.new(0.2), { ImageTransparency = 0 }):Play()
                textX = 50
            end
            local tl = mkText(f, tostring(title or "BHUB"), 12, themeColor(), true)
            tl.Position = UDim2.new(0, textX, 0, 5)
            tl.Size = UDim2.new(1, -(textX + 28), 0, 16)
            tl.TextTransparency = 1
            local dl = mkText(f, tostring(desc or ""), 11, COLORS.dim, false)
            dl.Position = UDim2.new(0, textX, 0, 22)
            dl.Size = UDim2.new(1, -(textX + 28), 0, 16)
            dl.TextTransparency = 1
            local closeBtn = Instance.new("TextButton")
            closeBtn.Size = UDim2.new(0, 18, 0, 18)
            closeBtn.Position = UDim2.new(1, -22, 0, 4)
            closeBtn.BackgroundTransparency = 1
            closeBtn.Text = "x"
            closeBtn.TextColor3 = COLORS.dim
            closeBtn.Font = Enum.Font.GothamBold
            closeBtn.TextSize = 13
            closeBtn.ZIndex = 53
            closeBtn.TextTransparency = 1
            closeBtn.AutoButtonColor = false
            closeBtn.Parent = f
            TS:Create(f, TweenInfo.new(0.2), { BackgroundTransparency = 0.05 }):Play()
            TS:Create(st, TweenInfo.new(0.2), { Transparency = 0.4 }):Play()
            TS:Create(tl, TweenInfo.new(0.2), { TextTransparency = 0 }):Play()
            TS:Create(dl, TweenInfo.new(0.2), { TextTransparency = 0 }):Play()
            TS:Create(closeBtn, TweenInfo.new(0.2), { TextTransparency = 0 }):Play()
            local dismissed = false
            local function dismiss()
                if dismissed then return end
                dismissed = true
                TS:Create(f, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
                TS:Create(st, TweenInfo.new(0.25), { Transparency = 1 }):Play()
                TS:Create(bar, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
                TS:Create(tl, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
                TS:Create(dl, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
                TS:Create(closeBtn, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
                if img then TS:Create(img, TweenInfo.new(0.25), { ImageTransparency = 1 }):Play() end
                if bgImg then TS:Create(bgImg, TweenInfo.new(0.25), { ImageTransparency = 1 }):Play() end
                task.wait(0.3)
                f:Destroy()
            end
            closeBtn.Activated:Connect(function() dismiss() end)
            local dur = tonumber(t)
            if dur then
                local elapsed = 0
                while elapsed < dur and not dismissed do
                    task.wait(0.1)
                    elapsed = elapsed + 0.1
                end
            elseif t ~= nil then
                local elapsed = 0
                while not dismissed and elapsed < 120 do
                    local okP, hasParent = pcall(function() return t.Parent ~= nil end)
                    if not okP or not hasParent then break end
                    task.wait(0.25)
                    elapsed = elapsed + 0.25
                end
            else
                local elapsed = 0
                while elapsed < 4 and not dismissed do
                    task.wait(0.1)
                    elapsed = elapsed + 0.1
                end
            end
            dismiss()
        end)
    end

    function Library:Notify(a, b, c)
        if type(a) == "table" then
            doNotify(a.Title or a.Text or "BHUB", a.Description or a.Body or "", a.Time or a.Duration or 4, a.Image or a.Icon)
        else
            doNotify(a, b, c)
        end
    end
    Library.BHubToast = doNotify

    main = Instance.new("Frame")
    main.Name = "Main"
    main.Size = UDim2.new(0, 600, 0, 520)
    main.AnchorPoint = Vector2.new(1, 0.5)
    main.Position = UDim2.new(1, -8, 0.5, 0)
    do
        local su = SavedData.ui
        if type(su) == "table" and type(su.hx) == "number" then
            main.Position = UDim2.new(tonumber(su.hxs) or 1, su.hx, tonumber(su.hys) or 0.5, su.hy)
        end
    end
    main.BackgroundColor3 = COLORS.bg
    main.BorderSizePixel = 0
    main.Active = true
    main.ClipsDescendants = true
    main.ZIndex = 2
    main.Parent = GUI
    corner(main, 16)
    local mainStroke = stroke(main, themeColor(), 1.8, 0.2)
    task.spawn(function()
        local t0 = tick()
        while not Library.Unloaded and main.Parent do
            local t = tick() - t0
            local pulse = 0.5 + 0.5 * math.sin(t * 3.2)
            local boost = 0.12 * (0.5 + 0.5 * math.sin(t * 5.1 + 1.2))
            local col = themeColor()
            mainStroke.Color = Color3.new(math.clamp(col.R + boost, 0, 1), math.clamp(col.G + boost, 0, 1), math.clamp(col.B + boost, 0, 1))
            mainStroke.Thickness = 1.6 + pulse * 1.8
            mainStroke.Transparency = 0.08 + (1 - pulse) * 0.35
            task.wait(0.04)
        end
    end)

    local bgAsset = Instance.new("ImageLabel")
    bgAsset.Name = "BackgroundAsset"
    bgAsset.Size = UDim2.new(1, 0, 1, 0)
    bgAsset.BackgroundTransparency = 1
    bgAsset.ImageTransparency = 1
    bgAsset.ScaleType = Enum.ScaleType.Crop
    bgAsset.ZIndex = 0
    bgAsset.Parent = main
    corner(bgAsset, 14)
    local bgVeil = Instance.new("Frame")
    bgVeil.Name = "BackgroundVeil"
    bgVeil.Size = UDim2.new(1, 0, 1, 0)
    bgVeil.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
    bgVeil.BackgroundTransparency = 0.55
    bgVeil.BorderSizePixel = 0
    bgVeil.ZIndex = 1
    bgVeil.Parent = main
    corner(bgVeil, 14)
    local function applyBg()
        bgAsset.ImageTransparency = bgAsset.Image ~= "" and (1 - UISet.bgI) or 1
    end
    local miniBg = nil
    local function loadBg(name)
        if type(getcustomasset) ~= "function" then return end
        local url = BG_IMAGES[name]
        if not url then return end
        task.spawn(function()
            pcall(function()
                local path = "BALTIKAHUB/" .. name
                local have = type(isfile) == "function" and isfile(path)
                if not have and type(writefile) == "function" then
                    local data = game:HttpGet(url)
                    pcall(function()
                        if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("BALTIKAHUB") then makefolder("BALTIKAHUB") end
                        writefile(path, data)
                    end)
                end
                local img = getcustomasset(path)
                bgAsset.Image = img
                UIBgImage = img
                if miniBg then
                    miniBg.Image = img
                    miniBg.ImageTransparency = 0.12
                end
                applyBg()
            end)
        end)
    end
    loadBg(UISet.bgName)

    local uiScale = Instance.new("UIScale")
    uiScale.Parent = main
    local scaleTween = nil
    local function targetScale()
        local cam = workspace.CurrentCamera
        local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
        local fit = math.min((vp.X - 16) / 600, (vp.Y - 20) / 520)
        local scale
        if IS_MOBILE then
            scale = math.clamp(fit, 0.45, 1)
        else
            scale = math.clamp(fit, 0.7, 1.05)
        end
        return math.clamp(scale * UISet.guiScale, 0.3, 1.8)
    end
    local function updateScale()
        if scaleTween then pcall(function() scaleTween:Cancel() end) scaleTween = nil end
        uiScale.Scale = targetScale()
    end
    pcall(function()
        workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(updateScale)
        local cam = workspace.CurrentCamera
        if cam then cam:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale) end
    end)
    updateScale()

    local hubTitle = mkText(main, HUB_TITLE, 17, Color3.fromRGB(255, 0, 0), true)
    hubTitle.Font = Enum.Font.GothamBlack
    hubTitle.Position = UDim2.new(0, 14, 0, 10)
    hubTitle.Size = UDim2.new(1, -130, 0, 24)

    local statsLbl = mkText(main, "FPS -- · -- ms", 11, COLORS.dim, true)
    statsLbl.TextXAlignment = Enum.TextXAlignment.Right
    statsLbl.Position = UDim2.new(1, -150, 0, 12)
    statsLbl.Size = UDim2.new(0, 106, 0, 20)
    task.spawn(function()
        local frames, last, smooth = 0, tick(), 0
        local Stats = game:GetService("Stats")
        pcall(function()
            RunService.RenderStepped:Connect(function() frames = frames + 1 end)
        end)
        while not Library.Unloaded and main.Parent do
            task.wait(0.4)
            local now = tick()
            if now - last <= 0 then continue end
            local inst = frames / (now - last)
            smooth = (smooth == 0) and inst or (smooth * 0.6 + inst * 0.4)
            frames = 0
            last = now
            local fps = math.floor(smooth + 0.5)
            local ping = 0
            pcall(function()
                local item = Stats.Network.ServerStatsItem["Data Ping"]
                if item then ping = tonumber(tostring(item:GetValueString()):match("%d+") or "0") or 0 end
            end)
            if ping == 0 then pcall(function() ping = math.floor(LP:GetNetworkPing() * 1000 + 0.5) end) end
            statsLbl.Text = string.format("FPS %d · %d ms", fps, ping)
            if fps >= 55 and ping < 120 then
                statsLbl.TextColor3 = Color3.fromRGB(100, 220, 160)
            elseif fps < 30 or ping > 200 then
                statsLbl.TextColor3 = Color3.fromRGB(255, 110, 120)
            else
                statsLbl.TextColor3 = COLORS.dim
            end
        end
    end)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 26, 0, 26)
    closeBtn.Position = UDim2.new(1, -36, 0, 10)
    closeBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
    closeBtn.BackgroundTransparency = 0.15
    closeBtn.Text = "-"
    closeBtn.TextColor3 = themeColor()
    onTheme(function(c) closeBtn.TextColor3 = c end)
    closeBtn.Font = Enum.Font.GothamBlack
    closeBtn.TextSize = 16
    closeBtn.BorderSizePixel = 0
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 8
    closeBtn.Parent = main
    corner(closeBtn, 7)
    stroke(closeBtn, COLORS.strokeSoft, 1, 0.45)

    local profileCard = Instance.new("Frame")
    profileCard.Size = UDim2.new(1, -16, 0, 62)
    profileCard.Position = UDim2.new(0, 8, 0, 40)
    profileCard.BackgroundColor3 = COLORS.panel
    profileCard.BackgroundTransparency = 0.12
    profileCard.BorderSizePixel = 0
    profileCard.ZIndex = 5
    profileCard.Parent = main
    corner(profileCard, 12)
    stroke(profileCard, COLORS.strokeSoft, 1.2, 0.25)
    local avatarBg = Instance.new("Frame")
    avatarBg.Size = UDim2.new(0, 46, 0, 46)
    avatarBg.Position = UDim2.new(0, 8, 0.5, -23)
    avatarBg.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
    avatarBg.BorderSizePixel = 0
    avatarBg.ZIndex = 6
    avatarBg.Parent = profileCard
    corner(avatarBg, 10)
    local avatarStroke = stroke(avatarBg, themeColor(), 1.4, 0.25)
    onTheme(function(c) avatarStroke.Color = c end)
    local avatarImg = Instance.new("ImageLabel")
    avatarImg.Size = UDim2.new(1, -4, 1, -4)
    avatarImg.Position = UDim2.new(0, 2, 0, 2)
    avatarImg.BackgroundTransparency = 1
    avatarImg.ScaleType = Enum.ScaleType.Crop
    avatarImg.ZIndex = 7
    avatarImg.Parent = avatarBg
    corner(avatarImg, 8)
    task.spawn(function()
        local ok, thumb = pcall(function()
            return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        end)
        if ok and thumb and avatarImg.Parent then avatarImg.Image = thumb end
    end)
    local displayName = mkText(profileCard, tostring(LP.DisplayName or LP.Name), 14, COLORS.white, true)
    displayName.Position = UDim2.new(0, 64, 0, 11)
    displayName.Size = UDim2.new(1, -76, 0, 20)
    local userName = mkText(profileCard, "@" .. tostring(LP.Name), 11, COLORS.dim, false)
    userName.Position = UDim2.new(0, 64, 0, 32)
    userName.Size = UDim2.new(1, -76, 0, 16)

    local headerDiv = Instance.new("Frame")
    headerDiv.Size = UDim2.new(1, -32, 0, 1)
    headerDiv.Position = UDim2.new(0, 16, 0, 110)
    headerDiv.BackgroundColor3 = COLORS.stroke
    headerDiv.BackgroundTransparency = 0.55
    headerDiv.BorderSizePixel = 0
    headerDiv.ZIndex = 5
    headerDiv.Parent = main

    local pagesHolder = Instance.new("Frame")
    pagesHolder.Size = UDim2.new(1, -90, 1, -130)
    pagesHolder.Position = UDim2.new(0, 80, 0, 118)
    pagesHolder.BackgroundTransparency = 1
    pagesHolder.ZIndex = 3
    pagesHolder.ClipsDescendants = true
    pagesHolder.Parent = main

    local tabCol = Instance.new("Frame")
    tabCol.BackgroundTransparency = 1
    tabCol.Position = UDim2.new(0, 8, 0, 118)
    tabCol.Size = UDim2.new(0, 64, 1, -130)
    tabCol.ZIndex = 5
    tabCol.Parent = main
    local tabLayout = Instance.new("UIListLayout")
    tabLayout.Padding = UDim.new(0, 5)
    tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tabLayout.Parent = tabCol

    miniBtn = Instance.new("TextButton")
    miniBtn.Size = UDim2.new(0, 118, 0, 40)
    miniBtn.Position = UDim2.new(1, -128, 1, -50)
    do
        local su = SavedData.ui
        if type(su) == "table" and type(su.mx) == "number" then
            miniBtn.Position = UDim2.new(tonumber(su.mxs) or 1, su.mx, tonumber(su.mys) or 1, su.my)
        end
    end
    miniBtn.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
    miniBtn.Text = ""
    miniBtn.ZIndex = 60
    miniBtn.BorderSizePixel = 0
    miniBtn.AutoButtonColor = false
    miniBtn.Visible = false
    miniBtn.ClipsDescendants = true
    miniBtn.Parent = GUI
    corner(miniBtn, 12)
    local miniStroke = stroke(miniBtn, themeColor(), 1.4, 0.35)
    onTheme(function(c) miniStroke.Color = c end)
    miniBg = Instance.new("ImageLabel")
    miniBg.BackgroundTransparency = 1
    miniBg.Size = UDim2.new(1, 0, 1, 0)
    miniBg.ScaleType = Enum.ScaleType.Crop
    miniBg.ImageTransparency = 1
    miniBg.ZIndex = 61
    miniBg.Parent = miniBtn
    corner(miniBg, 12)
    local miniShade = Instance.new("Frame")
    miniShade.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    miniShade.BackgroundTransparency = 0.55
    miniShade.BorderSizePixel = 0
    miniShade.Size = UDim2.new(1, 0, 1, 0)
    miniShade.ZIndex = 62
    miniShade.Parent = miniBtn
    corner(miniShade, 12)
    local miniText = Instance.new("TextLabel")
    miniText.BackgroundTransparency = 1
    miniText.Size = UDim2.new(1, 0, 1, 0)
    miniText.Text = "BHUB"
    miniText.TextColor3 = Color3.fromRGB(255, 255, 255)
    miniText.Font = Enum.Font.GothamBlack
    miniText.TextSize = 24
    miniText.TextStrokeTransparency = 0.35
    miniText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    miniText.ZIndex = 63
    miniText.Parent = miniBtn
    if bgAsset.Image ~= "" then
        miniBg.Image = bgAsset.Image
        miniBg.ImageTransparency = 0.12
    end

    local uiVisible = true
    local showTok = 0
    local function setUiVisible(v)
        uiVisible = v == true
        showTok = showTok + 1
        local my = showTok
        if uiVisible then
            main.Visible = true
            if scaleTween then pcall(function() scaleTween:Cancel() end) scaleTween = nil end
            local target = targetScale()
            uiScale.Scale = target * 0.85
            scaleTween = TS:Create(uiScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = target })
            scaleTween:Play()
            miniBtn.Visible = false
        else
            if scaleTween then pcall(function() scaleTween:Cancel() end) scaleTween = nil end
            local target = targetScale()
            scaleTween = TS:Create(uiScale, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Scale = target * 0.85 })
            scaleTween:Play()
            task.delay(0.18, function()
                if my ~= showTok then return end
                main.Visible = false
                uiScale.Scale = target
                miniBtn.Visible = true
            end)
        end
        saveAll()
    end
    closeBtn.MouseButton1Click:Connect(function() setUiVisible(false) end)
    do
        local miniDrag, miniStart, miniPos0, miniMoved = false, nil, nil, false
        miniBtn.InputBegan:Connect(function(inp)
            if UISet.locked then return end
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                miniDrag = true
                miniMoved = false
                miniStart = inp.Position
                miniPos0 = miniBtn.Position
            end
        end)
        miniBtn.InputEnded:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                if miniDrag and miniMoved then saveAll() end
                miniDrag = false
            end
        end)
        UIS.InputChanged:Connect(function(inp)
            if miniDrag and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                local d = inp.Position - miniStart
                if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then miniMoved = true end
                if miniMoved then
                    miniBtn.Position = UDim2.new(miniPos0.X.Scale, miniPos0.X.Offset + d.X, miniPos0.Y.Scale, miniPos0.Y.Offset + d.Y)
                end
            end
        end)
        miniBtn.MouseButton1Click:Connect(function()
            if miniMoved then miniMoved = false return end
            setUiVisible(true)
        end)
    end

    local headTag = nil
    local function removeHeadTag()
        if headTag and headTag.bb then pcall(function() headTag.bb:Destroy() end) end
        headTag = nil
        pcall(function()
            local ch = LP.Character
            local head = ch and ch:FindFirstChild("Head")
            local old = head and head:FindFirstChild("BHubHeadIndicator")
            if old then old:Destroy() end
        end)
    end
    local function buildHeadTag(char)
        removeHeadTag()
        if not UISet.headTag then return end
        char = char or LP.Character
        local head = char and (char:FindFirstChild("Head") or char:WaitForChild("Head", 5))
        if not head or not UISet.headTag or Library.Unloaded then return end
        local accent = themeColor()
        local bb = Instance.new("BillboardGui")
        bb.Name = "BHubHeadIndicator"
        bb.Size = UDim2.new(0, 240, 0, 118)
        bb.StudsOffset = Vector3.new(0, 3.6, 0)
        bb.ClipsDescendants = false
        bb.LightInfluence = 0
        bb.AlwaysOnTop = true
        bb.MaxDistance = 600
        bb.Adornee = head
        bb.Parent = head
        local function line(lname, text, y, font)
            local l = Instance.new("TextLabel")
            l.Name = lname
            l.Size = UDim2.new(1, 0, 0, 20)
            l.AnchorPoint = Vector2.new(0.5, 0.5)
            l.Position = UDim2.new(0.5, 0, 0, y)
            l.BackgroundTransparency = 1
            l.Text = text
            l.TextColor3 = accent
            l.Font = font
            l.TextSize = (lname == "Discord" or lname == "Speed") and 17 or 16
            l.TextStrokeTransparency = 0
            l.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            l.Parent = bb
            return l
        end
        local best = line("BestFree", TAG_LINE_1, 12, Enum.Font.GothamBlack)
        local hname = line("HubName", TAG_LINE_2, 33, Enum.Font.GothamBlack)
        local discord = line("Discord", DISCORD_SHORT, 56, Enum.Font.GothamBold)
        local divider = Instance.new("Frame")
        divider.Name = "Divider"
        divider.Size = UDim2.new(0.62, 0, 0, 2)
        divider.AnchorPoint = Vector2.new(0.5, 0.5)
        divider.Position = UDim2.new(0.5, 0, 0, 75)
        divider.BackgroundColor3 = accent
        divider.BackgroundTransparency = 0.15
        divider.BorderSizePixel = 0
        divider.ZIndex = 2
        divider.Parent = bb
        corner(divider, 1).CornerRadius = UDim.new(1, 0)
        local speed = line("Speed", "Speed: 0.0", 94, Enum.Font.GothamBold)
        headTag = { bb = bb, labels = { best, hname, discord, speed }, divider = divider, speed = speed }
    end
    onTheme(function(c)
        if not headTag then return end
        for _, l in ipairs(headTag.labels) do
            if l and l.Parent then l.TextColor3 = c end
        end
        if headTag.divider and headTag.divider.Parent then headTag.divider.BackgroundColor3 = c end
    end)
    do
        local speedAcc, speedShown = 0, nil
        RunService.Heartbeat:Connect(function(dt)
            if Library.Unloaded then return end
            if not headTag or not headTag.speed or not headTag.speed.Parent then return end
            speedAcc = speedAcc + dt
            if speedAcc < 0.1 then return end
            speedAcc = 0
            local ch = LP.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            local v = 0
            if hrp then
                local vel = hrp.AssemblyLinearVelocity
                v = Vector3.new(vel.X, 0, vel.Z).Magnitude
            end
            local txt = string.format("Speed: %.1f", v)
            if txt ~= speedShown then
                speedShown = txt
                headTag.speed.Text = txt
            end
        end)
        LP.CharacterAdded:Connect(function(char)
            task.wait(0.5)
            if not Library.Unloaded and UISet.headTag then buildHeadTag(char) end
        end)
        if UISet.headTag then task.spawn(buildHeadTag) end
    end

    local function playIntro()
        local holder = Instance.new("Frame")
        holder.Name = "BHubIntro"
        holder.Size = UDim2.new(1, 0, 1, 0)
        holder.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        holder.BackgroundTransparency = 1
        holder.BorderSizePixel = 0
        holder.ZIndex = 500
        holder.Parent = GUI
        local accent = themeColor()
        local function lbl(text, y, size, font, col)
            local l = Instance.new("TextLabel")
            l.AnchorPoint = Vector2.new(0.5, 0.5)
            l.Position = UDim2.new(0.5, 0, 0.5, y)
            l.Size = UDim2.new(1, -40, 0, size + 10)
            l.BackgroundTransparency = 1
            l.Text = text
            l.TextColor3 = col
            l.Font = font
            l.TextSize = size
            l.TextTransparency = 1
            l.TextStrokeTransparency = 1
            l.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            l.ZIndex = 501
            l.Parent = holder
            return l
        end
        local labels = {
            lbl(TAG_LINE_1, -58, 22, Enum.Font.GothamBlack, accent),
            lbl(TAG_LINE_2, -24, 34, Enum.Font.GothamBlack, Color3.fromRGB(255, 0, 0)),
            lbl(DISCORD_LINK, 18, 18, Enum.Font.GothamBold, COLORS.white),
        }
        local fi = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        TS:Create(holder, fi, { BackgroundTransparency = 0.35 }):Play()
        for i, l in ipairs(labels) do
            task.delay(0.12 * i, function()
                TS:Create(l, fi, { TextTransparency = 0, TextStrokeTransparency = 0.4 }):Play()
            end)
        end
        task.wait(2.4)
        local fo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TS:Create(holder, fo, { BackgroundTransparency = 1 }):Play()
        for _, l in ipairs(labels) do TS:Create(l, fo, { TextTransparency = 1, TextStrokeTransparency = 1 }):Play() end
        task.wait(0.45)
        holder:Destroy()
    end
    if not UISet.noIntro then task.spawn(playIntro) end

    UIS.InputBegan:Connect(function(inp, gp)
        if gp then return end
        if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
        local mk = Library.Options.MenuKeybind
        local want = mk and mk.Value or "RightShift"
        local ok, kc = pcall(function() return Enum.KeyCode[want] end)
        if ok and kc and inp.KeyCode == kc then
            setUiVisible(not uiVisible)
        end
    end)

    do
        local drag, dragStart, startPos
        local function dragBegin(inp)
            if UISet.locked then return end
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                drag = true
                dragStart = inp.Position
                startPos = main.Position
            end
        end
        local function dragEnd(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                if drag then saveAll() end
                drag = false
            end
        end
        profileCard.InputBegan:Connect(dragBegin)
        profileCard.InputEnded:Connect(dragEnd)
        hubTitle.InputBegan:Connect(dragBegin)
        hubTitle.InputEnded:Connect(dragEnd)
        UIS.InputChanged:Connect(function(inp)
            if drag and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                local d = inp.Position - dragStart
                main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
            end
        end)
    end

    local allTabs = {}
    local activeTab = nil
    local anyListening = false

    local function fireCbs(obj, v)
        for _, cb in ipairs(obj._cbs) do
            task.spawn(function() pcall(cb, v) end)
        end
    end

    local popupClose = nil
    local function openPopup(height)
        if popupClose then pcall(popupClose) end
        local overlay = Instance.new("TextButton")
        overlay.Name = "PopupOverlay"
        overlay.Size = UDim2.new(1, 0, 1, 0)
        overlay.Position = UDim2.new(0, 0, 0, 0)
        overlay.BackgroundTransparency = 1
        overlay.Text = ""
        overlay.ZIndex = 69
        overlay.AutoButtonColor = false
        overlay.Parent = main
        local pop = Instance.new("Frame")
        pop.BackgroundColor3 = COLORS.panel
        pop.BorderSizePixel = 0
        pop.ZIndex = 70
        pop.Size = UDim2.new(0, 230, 0, height)
        pop.Position = UDim2.new(0.5, -115, 0.5, -height / 2)
        pop.Parent = main
        corner(pop, 10)
        stroke(pop, COLORS.accent, 1.4, 0.3)
        popupClose = function()
            if overlay.Parent then overlay:Destroy() end
            if pop.Parent then pop:Destroy() end
        end
        overlay.Activated:Connect(function()
            if popupClose then pcall(popupClose) end
            popupClose = nil
        end)
        return pop, popupClose
    end

    local function containerAdd(container, h)
        container._h = container._h + h + 4
        if container._sub then
            container._frame.Size = UDim2.new(1, 0, 0, container._h)
            if container._tabbox and container._tabbox._active == container then
                container._tabbox._frame.Size = UDim2.new(1, 0, 0, 34 + container._h + 6)
            end
        end
        if container._page then
            local sib = container._sib
            local other = (sib and sib._h) or 0
            container._page.CanvasSize = UDim2.new(0, 0, 0, math.max(container._h, other) + 18)
        end
    end

    local floorVisHidden = false
    local function floorVisSet(v)
        floorVisHidden = v == true
    end
    local function floorVisMatches(fl)
        local cur = "Hotel"
        pcall(function()
            local gdv = workspace:FindFirstChild("GameData")
            local f = gdv and gdv:FindFirstChild("Floor")
            if f and f.Value then cur = tostring(f.Value) end
        end)
        return cur == tostring(fl)
    end

    local function mkRow(container, h, floors)
        local row = Instance.new("Frame")
        if type(floors) == "table" and #floors > 0 then
            local function updFloor()
                row.Visible = (not floorVisHidden) or floorVisMatches(floors[1])
            end
            updFloor()
            Library._floorRows[#Library._floorRows + 1] = { row = row, floors = floors, upd = updFloor }
        end
        row.Size = UDim2.new(1, 0, 0, h or 34)
        row.BackgroundColor3 = COLORS.row
        row.BackgroundTransparency = 0.35
        row.BorderSizePixel = 0
        row.ZIndex = 4
        row.Parent = container._frame
        corner(row, 10)
        stroke(row, COLORS.stroke, 1, 0.82)
        row.MouseEnter:Connect(function()
            TS:Create(row, TweenInfo.new(0.12), { BackgroundTransparency = 0.08, BackgroundColor3 = COLORS.row2 }):Play()
        end)
        row.MouseLeave:Connect(function()
            local opt = row:GetAttribute("OptionActive")
            TS:Create(row, TweenInfo.new(0.12), {
                BackgroundTransparency = opt == true and 0.08 or (opt == false and 0.22 or 0.35),
                BackgroundColor3 = opt == true and COLORS.row:Lerp(themeColor(), 0.18) or COLORS.row,
            }):Play()
        end)
        containerAdd(container, h or 34)
        return row
    end

    local function rowLabel(row, txt)
        local l = mkText(row, txt, 12, COLORS.white, true)
        l.Position = UDim2.new(0, 12, 0, 0)
        l.Size = UDim2.new(0.52, 0, 1, 0)
        return l
    end

    local widgetMakers = {}

    local rowRight = setmetatable({}, { __mode = "k" })
    local function rowRightGet(row) return rowRight[row] or 8 end

    local PRESET_COLORS = {
        Color3.fromRGB(235, 45, 75), Color3.fromRGB(255, 120, 60), Color3.fromRGB(255, 205, 90), Color3.fromRGB(120, 255, 160),
        Color3.fromRGB(80, 220, 130), Color3.fromRGB(110, 180, 255), Color3.fromRGB(150, 110, 255), Color3.fromRGB(255, 130, 200),
        Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 150, 162), Color3.fromRGB(60, 200, 220), Color3.fromRGB(255, 75, 85),
    }

    local function addColorPickerTo(row, obj, idx, data)
        data = data or {}
        local o = { Value = data.Default or Color3.new(1, 1, 1), _cbs = {}, Type = "ColorPicker" }
        local saved = savedOption(idx)
        if typeof(saved) == "Color3" then o.Value = saved end
        function o:OnChanged(fn) table.insert(self._cbs, fn) end
        function o:SetValueRGB(c)
            self.Value = c
            self._swatch.BackgroundColor3 = c
            fireCbs(self, c)
            saveAll()
        end
        function o:SetValue(c) self:SetValueRGB(c) end
        local right = rowRightGet(row)
        local sw = Instance.new("TextButton")
        sw.Size = UDim2.new(0, 22, 0, 22)
        sw.Position = UDim2.new(1, -(right + 22), 0.5, -11)
        sw.BackgroundColor3 = o.Value
        sw.Text = ""
        sw.BorderSizePixel = 0
        sw.AutoButtonColor = false
        sw.ZIndex = 7
        sw.Parent = row
        corner(sw, 6)
        stroke(sw, COLORS.strokeSoft, 1, 0.4)
        rowRight[row] = right + 28
        o._swatch = sw
        sw.Activated:Connect(function()
            local cols = 6
            local rowsN = math.ceil(#PRESET_COLORS / cols)
            local pop, closePop = openPopup(16 + rowsN * 28)
            for i, c in ipairs(PRESET_COLORS) do
                local cx = (i - 1) % cols
                local cy = math.floor((i - 1) / cols)
                local b = Instance.new("TextButton")
                b.Size = UDim2.new(0, 24, 0, 24)
                b.Position = UDim2.new(0, 10 + cx * 32, 0, 8 + cy * 28)
                b.BackgroundColor3 = c
                b.Text = ""
                b.BorderSizePixel = 0
                b.ZIndex = 71
                b.Parent = pop
                corner(b, 6)
                b.Activated:Connect(function()
                    o:SetValueRGB(c)
                    closePop()
                end)
            end
        end)
        if idx then Library.Options[idx] = o end
        return o
    end

    local function addKeyPickerTo(row, parentToggle, idx, data)
        data = data or {}
        local o = { Value = data.Default or "None", Mode = data.Mode or "Toggle", _cbs = {}, _state = false, Type = "KeyPicker" }
        local saved = savedOption(idx)
        if type(saved) == "table" and saved._kp then
            o.Value = saved.v or "None"
            o.Mode = saved.m or o.Mode
        elseif type(saved) == "string" then o.Value = saved end
        function o:OnChanged(fn) table.insert(self._cbs, fn) end
        function o:GetState()
            if self.Mode == "Always" then return true end
            if self.Mode == "Hold" then
                if self.Value == "None" then return false end
                local ok, kc = pcall(function() return Enum.KeyCode[self.Value] end)
                return ok and kc and UIS:IsKeyDown(kc) or false
            end
            return self._state
        end
        function o:SetValue(t)
            if type(t) == "table" then
                self.Value = t[1] or "None"
                self.Mode = t[2] or self.Mode
            else
                self.Value = t
            end
            self._btn.Text = self.Value
            fireCbs(self, self.Value)
            saveAll()
        end
        local right = rowRightGet(row)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 46, 0, 22)
        btn.Position = UDim2.new(1, -(right + 46), 0.5, -11)
        btn.BackgroundColor3 = COLORS.row2
        btn.BackgroundTransparency = 0.3
        btn.Text = o.Value
        btn.TextColor3 = COLORS.white
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 10
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        btn.ZIndex = 7
        btn.Parent = row
        corner(btn, 7)
        stroke(btn, COLORS.strokeSoft, 1, 0.55)
        rowRight[row] = right + 52
        o._btn = btn
        btn.Activated:Connect(function()
            if anyListening then return end
            if not UIS.KeyboardEnabled then
                Library:Notify({ Title = tr("Keybind"), Description = tr("Keybinds need a keyboard"), Time = 3 })
                return
            end
            anyListening = true
            btn.Text = "..."
            task.delay(6, function()
                if anyListening and btn.Text == "..." then
                    anyListening = false
                    btn.Text = o.Value
                end
            end)
            local conn
            conn = UIS.InputBegan:Connect(function(inp, gp)
                if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
                conn:Disconnect()
                anyListening = false
                if inp.KeyCode == Enum.KeyCode.Escape then
                    o:SetValue("None")
                else
                    o:SetValue(inp.KeyCode.Name)
                end
                if parentToggle and data.SyncToggleState then
                    parentToggle:SetValue(true)
                end
            end)
        end)
        UIS.InputBegan:Connect(function(inp, gp)
            if gp or anyListening then return end
            if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
            if o.Value == "None" then return end
            local ok, kc = pcall(function() return Enum.KeyCode[o.Value] end)
            if ok and kc and inp.KeyCode == kc then
                o._state = not o._state
                if parentToggle and data.SyncToggleState then
                    parentToggle:SetValue(o._state)
                end
                fireCbs(o, o._state)
            end
        end)
        if idx then Library.Options[idx] = o end
        return o
    end

    function widgetMakers.AddToggle(box, container, idx, data)
        data = data or {}
        local t = { Value = false, _cbs = {}, Type = "Toggle" }
        local saved = savedToggle(idx)
        if saved ~= nil then t.Value = saved elseif data.Default then t.Value = true end
        local disabled = data.Disabled == true
        local row = mkRow(container, 34, data.Floors)
        local lbl = rowLabel(row, tostring(data.Text or idx))
        if disabled then lbl.TextColor3 = COLORS.dim end
        if data.Risky then lbl.TextColor3 = COLORS.risky end
        local track = Instance.new("Frame")
        track.Size = UDim2.new(0, 56, 0, 26)
        track.Position = UDim2.new(1, -(rowRightGet(row) + 56), 0.5, -13)
        track.BackgroundColor3 = Color3.fromRGB(58, 58, 62)
        track.BackgroundTransparency = 0.05
        track.BorderSizePixel = 0
        track.ZIndex = 7
        track.Parent = row
        corner(track, 7)
        stroke(track, COLORS.strokeSoft, 1, 0.55)
        local knob = Instance.new("Frame")
        knob.Size = UDim2.new(0, 20, 0, 20)
        knob.Position = UDim2.new(0, 3, 0.5, -10)
        knob.BackgroundColor3 = Color3.fromRGB(170, 170, 175)
        knob.BorderSizePixel = 0
        knob.ZIndex = 8
        knob.Parent = track
        corner(knob, 5)
        rowRight[row] = rowRightGet(row) + 62
        local rowStroke = row:FindFirstChildOfClass("UIStroke")
        local function vis()
            local on = t.Value == true
            TS:Create(knob, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = on and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10),
                BackgroundColor3 = on and Color3.fromRGB(245, 245, 245) or Color3.fromRGB(170, 170, 175),
            }):Play()
            track.BackgroundColor3 = on and themeColor() or Color3.fromRGB(58, 58, 62)
            row:SetAttribute("OptionActive", on)
            row.BackgroundColor3 = on and COLORS.row:Lerp(themeColor(), 0.18) or COLORS.row
            row.BackgroundTransparency = on and 0.08 or 0.22
            if rowStroke then
                rowStroke.Color = on and themeColor() or COLORS.stroke
                rowStroke.Transparency = on and 0.35 or 0.82
            end
        end
        onTheme(function() vis() end)
        function t:OnChanged(fn) table.insert(self._cbs, fn) end
        function t:SetValue(v, noSave)
            self.Value = v == true
            vis()
            fireCbs(self, self.Value)
            if not noSave then saveAll() end
        end
        function t:AddColorPicker(i2, d2) return addColorPickerTo(row, self, i2, d2) end
        function t:AddKeyPicker(i2, d2) return addKeyPickerTo(row, self, i2, d2) end
        if type(data.Callback) == "function" then t:OnChanged(data.Callback) end
        local clk = Instance.new("TextButton")
        clk.Size = UDim2.new(1, 0, 1, 0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.ZIndex = 6
        clk.Parent = row
        clk.Activated:Connect(function()
            if anyListening then return end
            if disabled then
                Library:Notify({ Title = tostring(data.Text or idx), Description = tostring(data.DisabledTooltip or "Disabled"), Time = 2 })
                return
            end
            t:SetValue(not t.Value)
        end)
        t._row = row
        Library.Toggles[idx] = t
        vis()
        if t.Value then task.defer(function() fireCbs(t, true) end) end
        return t
    end

    function widgetMakers.AddSlider(box, container, idx, data)
        data = data or {}
        local minV = data.Min or 0
        local maxV = data.Max or 100
        local rounding = data.Rounding or 0
        local step = 10 ^ -rounding
        if step > 1 then step = 1 end
        local suffix = data.Suffix or ""
        local o = { Value = data.Default or minV, _cbs = {}, Type = "Slider" }
        local saved = savedOption(idx)
        if type(saved) == "number" then o.Value = saved end
        local row = mkRow(container, 34, data.Floors)
        rowLabel(row, tostring(data.Text or idx))
        local function fmt(v)
            if rounding > 0 then return string.format("%." .. rounding .. "f", v) .. suffix end
            return tostring(math.floor(v + 0.5)) .. suffix
        end
        local valLbl = mkText(row, fmt(o.Value), 11, COLORS.white, true)
        valLbl.TextXAlignment = Enum.TextXAlignment.Center
        valLbl.Position = UDim2.new(1, -78, 0.5, -11)
        valLbl.Size = UDim2.new(0, 46, 0, 22)
        local function mkStepBtn(txt, xOff)
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(0, 24, 0, 22)
            b.Position = UDim2.new(1, -xOff, 0.5, -11)
            b.BackgroundColor3 = COLORS.row2
            b.Text = txt
            b.TextColor3 = COLORS.white
            b.Font = Enum.Font.GothamBold
            b.TextSize = 14
            b.BorderSizePixel = 0
            b.AutoButtonColor = false
            b.ZIndex = 7
            b.Parent = row
            corner(b, 7)
            stroke(b, COLORS.strokeSoft, 1, 0.75)
            return b
        end
        local minus = mkStepBtn("-", 106)
        local plus = mkStepBtn("+", 30)
        function o:OnChanged(fn) table.insert(self._cbs, fn) end
        function o:SetValue(v, noSave)
            v = tonumber(v) or minV
            v = math.clamp(v, minV, maxV)
            if rounding > 0 then
                v = math.floor(v / step + 0.5) * step
                v = tonumber(string.format("%." .. rounding .. "f", v))
            else
                v = math.floor(v + 0.5)
            end
            self.Value = v
            valLbl.Text = fmt(v)
            fireCbs(self, v)
            if not noSave then saveAll() end
        end
        local function holdBtn(btn, dir)
            btn.InputBegan:Connect(function(inp)
                if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
                o:SetValue(o.Value + dir * step)
                local stopped = false
                inp.Changed:Connect(function()
                    if inp.UserInputState == Enum.UserInputState.End then stopped = true end
                end)
                task.spawn(function()
                    task.wait(0.45)
                    while not stopped do
                        o:SetValue(o.Value + dir * step)
                        task.wait(0.06)
                    end
                end)
            end)
        end
        holdBtn(minus, -1)
        holdBtn(plus, 1)
        Library.Options[idx] = o
        valLbl.Text = fmt(o.Value)
        return o
    end

    function widgetMakers.AddDropdown(box, container, idx, data)
        data = data or {}
        local multi = data.Multi == true
        local allowNull = data.AllowNull == true
        local values = data.Values or {}
        local o = { Value = multi and {} or (data.Default ~= nil and values[data.Default] or data.Default or nil), _cbs = {}, Type = "Dropdown" }
        if multi and type(data.Default) == "table" then
            for _, v in ipairs(data.Default) do o.Value[v] = true end
        end
        local saved = savedOption(idx)
        if saved ~= nil then o.Value = saved end
        local row = mkRow(container, 34, data.Floors)
        rowLabel(row, tostring(data.Text or idx))
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 100, 0, 24)
        btn.Position = UDim2.new(1, -108, 0.5, -12)
        btn.BackgroundColor3 = COLORS.row2
        btn.BackgroundTransparency = 0.3
        btn.TextColor3 = COLORS.white
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 10
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        btn.ZIndex = 7
        btn.Parent = row
        corner(btn, 7)
        stroke(btn, COLORS.strokeSoft, 1, 0.55)
        local function label()
            if multi then
                local n = 0
                for _ in pairs(o.Value) do n = n + 1 end
                return tostring(n) .. " sel"
            end
            return o.Value ~= nil and tostring(o.Value) or "-"
        end
        local function refresh()
            btn.Text = label() .. "  v"
        end
        function o:OnChanged(fn) table.insert(self._cbs, fn) end
        function o:SetValue(v, noSave)
            if multi and type(v) == "table" and v[1] ~= nil then
                local d = {}
                for _, x in ipairs(v) do d[x] = true end
                v = d
            end
            self.Value = v
            refresh()
            fireCbs(self, v)
            if not noSave then saveAll() end
        end
        function o:SetValues(vals) values = vals or {} end
        btn.Activated:Connect(function()
            local showN = math.min(#values, 8)
            local pop, closePop = openPopup(12 + showN * 28)
            local sf = Instance.new("ScrollingFrame")
            sf.Size = UDim2.new(1, -12, 1, -12)
            sf.Position = UDim2.new(0, 6, 0, 6)
            sf.BackgroundTransparency = 1
            sf.BorderSizePixel = 0
            sf.ScrollBarThickness = 2
            sf.ScrollBarImageColor3 = COLORS.accent
            onTheme(function(c) sf.ScrollBarImageColor3 = c end)
            sf.CanvasSize = UDim2.new(0, 0, 0, #values * 28)
            sf.ZIndex = 71
            sf.Parent = pop
            local ll = Instance.new("UIListLayout")
            ll.Padding = UDim.new(0, 4)
            ll.Parent = sf
            for _, v in ipairs(values) do
                local sel = multi and o.Value[v] == true or (not multi and o.Value == v)
                local b = Instance.new("TextButton")
                b.Size = UDim2.new(1, -4, 0, 24)
                b.BackgroundColor3 = sel and COLORS.accent or COLORS.row2
                b.BackgroundTransparency = sel and 0.2 or 0.4
                b.Text = tostring(v)
                b.TextColor3 = COLORS.white
                b.Font = Enum.Font.GothamBold
                b.TextSize = 11
                b.BorderSizePixel = 0
                b.ZIndex = 72
                b.Parent = sf
                corner(b, 6)
                b.Activated:Connect(function()
                    if multi then
                        if o.Value[v] then
                            o.Value[v] = nil
                        else
                            o.Value[v] = true
                        end
                        b.BackgroundColor3 = o.Value[v] and COLORS.accent or COLORS.row2
                        b.BackgroundTransparency = o.Value[v] and 0.2 or 0.4
                        refresh()
                        fireCbs(o, o.Value)
                        saveAll()
                    else
                        if o.Value == v and allowNull then
                            o:SetValue(nil)
                        else
                            o:SetValue(v)
                        end
                        closePop()
                    end
                end)
            end
        end)
        refresh()
        if type(data.Callback) == "function" then o:OnChanged(data.Callback) end
        Library.Options[idx] = o
        return o
    end

    function widgetMakers.AddButton(box, container, a, b)
        local data = type(a) == "table" and a or { Text = a, Func = b }
        local row = mkRow(container, 34)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -4, 1, -4)
        btn.Position = UDim2.new(0, 2, 0, 2)
        btn.BackgroundColor3 = data.Risky and COLORS.accent or COLORS.row2
        btn.BackgroundTransparency = data.Risky and 0.5 or 0.3
        btn.Text = tr(tostring(data.Text or "Button"))
        btn.TextColor3 = data.Risky and COLORS.risky or COLORS.white
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        btn.ZIndex = 7
        btn.Parent = row
        corner(btn, 8)
        local lastClick = 0
        btn.Activated:Connect(function()
            if data.Disabled then
                Library:Notify({ Title = tostring(data.Text), Description = tostring(data.DisabledTooltip or "Disabled"), Time = 2 })
                return
            end
            if data.DoubleClick then
                local now = tick()
                if now - lastClick > 0.5 then
                    lastClick = now
                    btn.Text = tr(tostring(data.Text)) .. "  ?"
                    task.delay(0.6, function() btn.Text = tr(tostring(data.Text)) end)
                    return
                end
            end
            if data.Func then task.spawn(function() pcall(data.Func) end) end
        end)
        return btn
    end

    function widgetMakers.AddLabel(box, container, txt, wrap)
        local h = wrap and 30 or 18
        local l = mkText(container._frame, tostring(txt), 11, COLORS.dim, false)
        l.Size = UDim2.new(1, -8, 0, h)
        l.TextWrapped = wrap == true
        l.ZIndex = 4
        containerAdd(container, h)
        return l
    end

    function widgetMakers.AddDivider(box, container)
        local d = Instance.new("Frame")
        d.Size = UDim2.new(1, -16, 0, 1)
        d.BackgroundColor3 = COLORS.stroke
        d.BackgroundTransparency = 0.5
        d.BorderSizePixel = 0
        d.ZIndex = 4
        d.Parent = container._frame
        containerAdd(container, 5)
        return d
    end

    function widgetMakers.AddInput(box, container, idx, data)
        data = data or {}
        local o = { Value = data.Default or "", _cbs = {}, Type = "Input" }
        local saved = savedOption(idx)
        if type(saved) == "string" then o.Value = saved end
        local row = mkRow(container, 34, data.Floors)
        rowLabel(row, tostring(data.Text or idx))
        local box2 = Instance.new("TextBox")
        box2.Size = UDim2.new(0, 110, 0, 24)
        box2.Position = UDim2.new(1, -118, 0.5, -12)
        box2.BackgroundColor3 = COLORS.row2
        box2.BackgroundTransparency = 0.3
        box2.TextColor3 = COLORS.white
        box2.Font = Enum.Font.GothamBold
        box2.TextSize = 11
        box2.Text = tostring(o.Value)
        box2.PlaceholderText = tostring(data.Placeholder or "")
        box2.ClearTextOnFocus = false
        box2.BorderSizePixel = 0
        box2.ZIndex = 7
        box2.Parent = row
        corner(box2, 7)
        stroke(box2, COLORS.strokeSoft, 1, 0.55)
        function o:OnChanged(fn) table.insert(self._cbs, fn) end
        function o:SetValue(v)
            self.Value = tostring(v)
            box2.Text = self.Value
            fireCbs(self, self.Value)
            saveAll()
        end
        local function commit()
            local txt = box2.Text
            if data.Numeric then
                txt = tostring(tonumber(txt) or o.Value)
                box2.Text = txt
            end
            o.Value = txt
            fireCbs(o, txt)
            if data.Finished and data.Func then task.spawn(function() pcall(data.Func, txt) end) end
            saveAll()
        end
        box2.FocusLost:Connect(function() commit() end)
        Library.Options[idx] = o
        return o
    end

    local function newSection(container, name)
        local f = Instance.new("Frame")
        f.Size = UDim2.new(1, 0, 0, 22)
        f.BackgroundTransparency = 1
        f.ZIndex = 4
        f.Parent = container._frame
        local l = mkText(f, tr(tostring(name)):upper(), 11, COLORS.accentStrong, true)
        l.Font = Enum.Font.GothamBlack
        l.Position = UDim2.new(0, 4, 0, 0)
        l.Size = UDim2.new(1, -4, 1, 0)
        l.ZIndex = 4
        containerAdd(container, 22)
        return f
    end

    local function wrapContainer(frame, sub, tabbox)
        local c = { _frame = frame, _h = 0, _sub = sub, _tabbox = tabbox }
        for name, fn in pairs(widgetMakers) do
            c[name] = function(self, a, b2, c2)
                local ok, res = pcall(fn, self, c, a, b2, c2)
                if not ok then
                    warn("[BHUB] widget " .. tostring(name) .. " failed: " .. tostring(res))
                    if not Library._errNotified then
                        Library._errNotified = true
                        Library:Notify({ Title = "BHUB UI", Description = "Widget error: " .. tostring(name), Time = 6 })
                    end
                end
                return res
            end
        end
        return c
    end

    local function newGroupbox(pageContainer, name)
        newSection(pageContainer, name)
        return pageContainer
    end

    local function newTabbox(pageContainer, name)
        newSection(pageContainer, name)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, 0, 0, 40)
        frame.BackgroundColor3 = COLORS.panel
        frame.BackgroundTransparency = 0.3
        frame.BorderSizePixel = 0
        frame.ZIndex = 4
        frame.ClipsDescendants = true
        frame.Parent = pageContainer._frame
        corner(frame, 10)
        stroke(frame, COLORS.stroke, 1, 0.7)
        containerAdd(pageContainer, 40)
        local btnRow = Instance.new("Frame")
        btnRow.Size = UDim2.new(1, -8, 0, 26)
        btnRow.Position = UDim2.new(0, 4, 0, 4)
        btnRow.BackgroundTransparency = 1
        btnRow.ZIndex = 6
        btnRow.Parent = frame
        local btnLayout = Instance.new("UIListLayout")
        btnLayout.FillDirection = Enum.FillDirection.Horizontal
        btnLayout.Padding = UDim.new(0, 4)
        btnLayout.Parent = btnRow
        local tabbox = { _frame = frame, _subs = {}, _active = nil }
        function tabbox:AddTab(tabName)
            local sub = Instance.new("Frame")
            sub.Size = UDim2.new(1, -8, 0, 0)
            sub.Position = UDim2.new(0, 4, 0, 34)
            sub.BackgroundTransparency = 1
            sub.Visible = false
            sub.ZIndex = 5
            sub.Parent = frame
            local subLayout = Instance.new("UIListLayout")
            subLayout.SortOrder = Enum.SortOrder.LayoutOrder
            subLayout.Padding = UDim.new(0, 4)
            subLayout.Parent = sub
            local container = wrapContainer(sub, true, tabbox)
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(0, 70, 0, 24)
            btn.BackgroundColor3 = COLORS.row
            btn.BackgroundTransparency = 0.3
            btn.Text = tostring(tabName)
            btn.TextColor3 = COLORS.dim
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 10
            btn.BorderSizePixel = 0
            btn.AutoButtonColor = false
            btn.ZIndex = 7
            btn.Parent = btnRow
            corner(btn, 7)
            btn.Activated:Connect(function()
                for _, s2 in ipairs(tabbox._subs) do
                    s2._container._frame.Visible = false
                    s2._btn.TextColor3 = COLORS.dim
                    s2._btn.BackgroundColor3 = COLORS.row
                end
                sub.Visible = true
                btn.TextColor3 = COLORS.white
                btn.BackgroundColor3 = COLORS.accent
                tabbox._active = container
                frame.Size = UDim2.new(1, 0, 0, 34 + container._h + 6)
            end)
            local entry = { _container = container, _btn = btn }
            table.insert(tabbox._subs, entry)
            if #tabbox._subs == 1 then
                sub.Visible = true
                btn.TextColor3 = COLORS.white
                btn.BackgroundColor3 = COLORS.accent
                tabbox._active = container
            end
            return container
        end
        return tabbox
    end

    local TAB_MERGE = {
        ["General"] = "Main",
        ["Archives"] = "Floors",
        ["Stairwell"] = "Floors",
        ["New - Halloween"] = "Floors",
    }

    function Library:CreateWindow(info)
        info = info or {}
        local Window = {}
        function Window:AddTab(tabName, _icon)
            local dispName = TAB_MERGE[tostring(tabName)] or tostring(tabName)
            for _, existing in ipairs(allTabs) do
                if existing._name == dispName then
                    return existing
                end
            end
            local page = Instance.new("ScrollingFrame")
            page.Size = UDim2.new(1, 0, 1, 0)
            page.BackgroundTransparency = 1
            page.BorderSizePixel = 0
            page.ScrollBarThickness = 3
            page.ScrollBarImageColor3 = COLORS.accent
            onTheme(function(c) page.ScrollBarImageColor3 = c end)
            page.CanvasSize = UDim2.new(0, 0, 0, 0)
            page.Visible = false
            page.ZIndex = 3
            page.Parent = pagesHolder

            local function mkCol(xScale, xOff)
                local col = Instance.new("Frame")
                col.Size = UDim2.new(0.5, -7, 1, 0)
                col.Position = UDim2.new(xScale, xOff, 0, 2)
                col.BackgroundTransparency = 1
                col.ZIndex = 3
                col.Parent = page
                local ll = Instance.new("UIListLayout")
                ll.SortOrder = Enum.SortOrder.LayoutOrder
                ll.Padding = UDim.new(0, 4)
                ll.Parent = col
                return col
            end
            local colL = mkCol(0, 2)
            local colR = mkCol(0.5, 5)
            local contL = wrapContainer(colL, false, nil)
            local contR = wrapContainer(colR, false, nil)
            contL._page = page
            contR._page = page
            contL._sib = contR
            contR._sib = contL
            local container = contL

            local tb = Instance.new("TextButton")
            tb.Name = dispName
            tb.Size = UDim2.new(1, 0, 0, 38)
            tb.BackgroundColor3 = COLORS.row
            tb.BackgroundTransparency = 0.28
            tb.TextColor3 = COLORS.dim
            tb.Text = tr(dispName)
            tb.Font = Enum.Font.GothamBold
            tb.TextSize = 9
            tb.TextWrapped = true
            tb.BorderSizePixel = 0
            tb.AutoButtonColor = false
            tb.ZIndex = 6
            tb.Parent = tabCol
            corner(tb, 8)
            local tbStroke = stroke(tb, COLORS.strokeSoft, 1, 0.65)

            local tab = { _page = page, _container = container, _btn = tb, _name = dispName, _contL = contL, _contR = contR }
            function tab:AddLeftGroupbox(name) return newGroupbox(contL, name) end
            function tab:AddRightGroupbox(name) return newGroupbox(contR, name) end
            function tab:AddGroupbox(name)
                if contL._h <= contR._h then return newGroupbox(contL, name) end
                return newGroupbox(contR, name)
            end
            function tab:AddLeftTabbox(name) return newTabbox(contL, name) end
            function tab:AddRightTabbox(name) return newTabbox(contR, name) end
            local warnRef = nil
            function tab:UpdateWarningBox(opts)
                opts = opts or {}
                if opts.Visible == false then
                    if warnRef then warnRef.f:Destroy() warnRef = nil end
                    return
                end
                if not warnRef then
                    local wf = Instance.new("Frame")
                    wf.Size = UDim2.new(1, 0, 0, 38)
                    wf.BackgroundColor3 = COLORS.row
                    wf.BackgroundTransparency = 0.2
                    wf.BorderSizePixel = 0
                    wf.ZIndex = 4
                    wf.LayoutOrder = -1000
                    wf.Parent = colL
                    corner(wf, 8)
                    stroke(wf, COLORS.risky, 1.2, 0.4)
                    local wt = mkText(wf, "", 11, COLORS.risky, true)
                    wt.Position = UDim2.new(0, 8, 0, 4)
                    wt.Size = UDim2.new(1, -16, 0, 13)
                    local wx = mkText(wf, "", 10, COLORS.dim, false)
                    wx.TextWrapped = true
                    wx.Position = UDim2.new(0, 8, 0, 19)
                    wx.Size = UDim2.new(1, -16, 0, 15)
                    warnRef = { f = wf, t = wt, x = wx }
                end
                warnRef.t.Text = tostring(opts.Title or "")
                warnRef.x.Text = tostring(opts.Text or "")
                warnRef.f.Visible = true
            end
            tb.Activated:Connect(function()
                if popupClose then pcall(popupClose) popupClose = nil end
                for _, t2 in ipairs(allTabs) do
                    t2._page.Visible = false
                    t2._btn.TextColor3 = COLORS.dim
                    t2._btn.BackgroundColor3 = COLORS.row
                    t2._btn.BackgroundTransparency = 0.28
                end
                page.Visible = true
                tb.TextColor3 = COLORS.white
                tb.BackgroundColor3 = COLORS.row2
                tb.BackgroundTransparency = 0.05
                tbStroke.Color = COLORS.accent
                tbStroke.Transparency = 0.25
                for _, t2 in ipairs(allTabs) do
                    if t2 ~= tab then
                        local st = t2._btn:FindFirstChildOfClass("UIStroke")
                        if st then st.Color = COLORS.strokeSoft st.Transparency = 0.65 end
                    end
                end
                activeTab = tab
            end)
            table.insert(allTabs, tab)
            if #allTabs == 1 then
                page.Visible = true
                tb.TextColor3 = COLORS.white
                tb.BackgroundColor3 = COLORS.row2
                tb.BackgroundTransparency = 0.05
                tbStroke.Color = COLORS.accent
                tbStroke.Transparency = 0.25
                activeTab = tab
            end
            return tab
        end
        function Window:SetActiveTab(tabName)
            for _, t2 in ipairs(allTabs) do
                if t2._name == tostring(tabName) or t2._btn.Text == tostring(tabName) then
                    t2._btn.Activated:Fire()
                end
            end
        end
        return Window
    end

    local unloadCbs = {}
    function Library:OnUnload(cb)
        if type(cb) == "function" then table.insert(unloadCbs, cb) end
    end

    function Library:Unload()
        if self.Unloaded then return end
        self.Unloaded = true
        for _, cb in ipairs(unloadCbs) do task.spawn(function() pcall(cb) end) end
        saveAll()
        pcall(removeHeadTag)
        pcall(function() GUI:Destroy() end)
    end

    local SaveManager = {}
    function SaveManager:SetLibrary(_) end
    function SaveManager:SetFolder(_) end
    function SaveManager:SetSubFolder(_) end
    function SaveManager:IgnoreThemeSettings() end
    function SaveManager:SetIgnoreIndexes(_) end
    function SaveManager:BuildConfigSection(_) end
    function SaveManager:LoadAutoloadConfig() end
    function SaveManager:SaveConfig(_) saveAll() end

    local ThemeManager = {}
    function ThemeManager:SetLibrary(_) end
    function ThemeManager:SetFolder(_) end
    function ThemeManager:ApplyToTab(_) end
    function ThemeManager:ApplyTheme(_) return true end

    local Interface = {
        Library = Library,
        SaveManager = SaveManager,
        ThemeManager = ThemeManager,
    }

    function Interface.ApplyInfoTab(Window)
        local tab = Window:AddTab("Info", "info")
        local left = tab:AddLeftGroupbox("BHUB AIMBOT")
        widgetMakers.AddLabel(left, left, "BALTIKA HUB — AIMBOT", false)
        widgetMakers.AddLabel(left, left, "Made by BALTIKA HUB", false)
        widgetMakers.AddLabel(left, left, "Discord: " .. DISCORD_SHORT, false)
        local right = tab:AddRightGroupbox("Discord")
        widgetMakers.AddButton(right, right, { Text = "Copy Discord", Func = function()
            pcall(function() if type(setclipboard) == "function" then setclipboard(DISCORD_LINK) end end)
            Library:Notify({ Title = "BHUB", Description = DISCORD_LINK, Time = 2 })
        end })
    end

    function Interface.ApplySettingsTab(Window)
        local tab = Window:AddTab("Settings", "settings")
        local menu = tab:AddLeftGroupbox("Menu")
        local row = mkRow(menu, 34)
        rowLabel(row, "Menu Keybind")
        addKeyPickerTo(row, nil, "MenuKeybind", { Default = "RightShift", Mode = "Toggle" })
        widgetMakers.AddToggle(menu, menu, "UI_LockGUI", { Text = "Lock GUI", Default = UISet.locked, Callback = function(v)
            UISet.locked = v == true
            saveAll()
        end })
        widgetMakers.AddToggle(menu, menu, "UI_NoIntro", { Text = "No Intro", Default = UISet.noIntro, Callback = function(v)
            UISet.noIntro = v == true
            saveAll()
        end })
        widgetMakers.AddToggle(menu, menu, "UI_HeadTag", { Text = "Overhead Text", Default = UISet.headTag, Callback = function(v)
            UISet.headTag = v == true
            if UISet.headTag then task.spawn(buildHeadTag) else removeHeadTag() end
            saveAll()
        end })

        local app = tab:AddRightGroupbox("Appearance")
        widgetMakers.AddDropdown(app, app, "UI_Language", {
            Text = "Language", Values = { "English", "Русский" },
            Default = (UISet.lang == "RU") and "Русский" or "English",
        })
        Library.Options.UI_Language:OnChanged(function(v)
            UISet.lang = (v == "Русский") and "RU" or "EN"
            applyLang()
            saveAll()
            Library:Notify({ Title = "BHUB", Description = tr("Full translation after script restart"), Time = 4 })
        end)
        do
            local trow = mkRow(app, 34)
            rowLabel(trow, "Accent Color")
            local picker = Instance.new("Frame")
            picker.Size = UDim2.new(0, 130, 0, 22)
            picker.Position = UDim2.new(1, -138, 0.5, -11)
            picker.BackgroundTransparency = 1
            picker.ZIndex = 6
            picker.Parent = trow
            local lay = Instance.new("UIListLayout")
            lay.FillDirection = Enum.FillDirection.Horizontal
            lay.Padding = UDim.new(0, 5)
            lay.VerticalAlignment = Enum.VerticalAlignment.Center
            lay.HorizontalAlignment = Enum.HorizontalAlignment.Right
            lay.SortOrder = Enum.SortOrder.LayoutOrder
            lay.Parent = picker
            local dots = {}
            local function refreshDots()
                for name, d in pairs(dots) do
                    local sel = (name == UISet.themeName)
                    d.btn.Size = sel and UDim2.new(0, 18, 0, 18) or UDim2.new(0, 16, 0, 16)
                    d.st.Transparency = sel and 0 or 0.6
                    d.st.Thickness = sel and 2 or 1.2
                end
            end
            for idx, preset in ipairs(THEMES) do
                local b = Instance.new("TextButton")
                b.LayoutOrder = idx
                b.Size = UDim2.new(0, 16, 0, 16)
                b.BackgroundColor3 = preset.color
                b.BorderSizePixel = 0
                b.Text = ""
                b.AutoButtonColor = false
                b.ZIndex = 7
                b.Parent = picker
                corner(b, 1).CornerRadius = UDim.new(1, 0)
                local st = stroke(b, Color3.fromRGB(255, 255, 255), 1.2, 0.6)
                dots[preset.name] = { btn = b, st = st }
                b.Activated:Connect(function()
                    UISet.themeName = preset.name
                    applyTheme()
                    refreshDots()
                    saveAll()
                end)
            end
            refreshDots()
        end
        local bgSlider = widgetMakers.AddSlider(app, app, "UI_BgIntensity", { Text = "BG Intensity", Min = 0, Max = 100, Default = math.floor(UISet.bgI * 100 + 0.5), Suffix = "%" })
        bgSlider:OnChanged(function(v)
            UISet.bgI = math.clamp((tonumber(v) or 0) / 100, 0, 1)
            applyBg()
        end)
        widgetMakers.AddToggle(app, app, "UI_HideOtherFloors", { Text = "Hide Features of Other Floors", Default = false, Callback = function(v)
            floorVisSet(v)
            for _, e in ipairs(Library._floorRows) do
                if e.row and e.row.Parent then pcall(e.upd) end
            end
            saveAll()
        end })
        do
            local bgRow = mkRow(app, 66)
            rowLabel(bgRow, "Background")
            local gallery = Instance.new("Frame")
            gallery.Size = UDim2.new(0, 164, 1, -8)
            gallery.Position = UDim2.new(1, -168, 0, 4)
            gallery.BackgroundTransparency = 1
            gallery.ZIndex = 6
            gallery.Parent = bgRow
            local glay = Instance.new("UIListLayout")
            glay.FillDirection = Enum.FillDirection.Horizontal
            glay.Padding = UDim.new(0, 5)
            glay.VerticalAlignment = Enum.VerticalAlignment.Center
            glay.HorizontalAlignment = Enum.HorizontalAlignment.Right
            glay.SortOrder = Enum.SortOrder.LayoutOrder
            glay.Parent = gallery
            local bgDots = {}
            local function refreshBgSel()
                for name, parts in pairs(bgDots) do
                    local sel = (name == UISet.bgName)
                    parts.st.Color = sel and themeColor() or COLORS.stroke
                    parts.st.Transparency = sel and 0 or 0.55
                    parts.st.Thickness = sel and 1.6 or 1
                end
            end
            onTheme(refreshBgSel)
            local bgOrder = {}
            for bi, bname in ipairs(bgOrder) do
                local holder = Instance.new("TextButton")
                holder.LayoutOrder = bi
                holder.Size = UDim2.new(0, 76, 0, 48)
                holder.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
                holder.BorderSizePixel = 0
                holder.Text = ""
                holder.AutoButtonColor = false
                holder.ZIndex = 7
                holder.ClipsDescendants = true
                holder.Parent = gallery
                corner(holder, 8)
                local hst = stroke(holder, COLORS.stroke, 1, 0.55)
                local himg = Instance.new("ImageLabel")
                himg.Size = UDim2.new(1, 0, 1, 0)
                himg.BackgroundTransparency = 1
                himg.ScaleType = Enum.ScaleType.Crop
                himg.ZIndex = 8
                himg.Parent = holder
                corner(himg, 8)
                bgDots[bname] = { st = hst }
                holder.Activated:Connect(function()
                    UISet.bgName = bname
                    loadBg(bname)
                    refreshBgSel()
                    saveAll()
                end)
                task.spawn(function()
                    pcall(function()
                        if type(getcustomasset) ~= "function" then return end
                        local bpath = "BALTIKAHUB/" .. bname
                        local bhave = type(isfile) == "function" and isfile(bpath)
                        if not bhave and type(writefile) == "function" then
                            local bdata = game:HttpGet(BG_IMAGES[bname])
                            pcall(function()
                                if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("BALTIKAHUB") then makefolder("BALTIKAHUB") end
                                writefile(bpath, bdata)
                            end)
                        end
                        himg.Image = getcustomasset(bpath)
                    end)
                end)
            end
            refreshBgSel()
        end
        local scaleSlider = widgetMakers.AddSlider(app, app, "UI_GuiScale", { Text = "GUI Size", Min = 60, Max = 160, Default = math.floor(UISet.guiScale * 100 + 0.5), Suffix = "%" })
        scaleSlider:OnChanged(function(v)
            UISet.guiScale = math.clamp((tonumber(v) or 100) / 100, 0.6, 1.6)
            updateScale()
        end)

        local disc = tab:AddLeftGroupbox("Discord")
        widgetMakers.AddButton(disc, disc, { Text = "Copy Discord  " .. DISCORD_SHORT, Func = function()
            pcall(function() if type(setclipboard) == "function" then setclipboard(DISCORD_LINK) end end)
            Library:Notify({ Title = "BHUB", Description = DISCORD_LINK, Time = 2 })
        end })

        local cfg = tab:AddRightGroupbox("Config")
        widgetMakers.AddButton(cfg, cfg, { Text = "Save Config", Func = function()
            saveAll()
            Library:Notify({ Title = "BHUB", Description = "Config saved", Time = 2 })
        end })
        widgetMakers.AddButton(cfg, cfg, { Text = "Unload", Risky = true, DoubleClick = true, Func = function()
            Library:Unload()
        end })
    end

    pcall(function()
        local G = (type(getgenv) == "function" and getgenv()) or _G
        G.BHUBAIMBOT_UNLOAD = function()
            pcall(function() Library:Unload() end)
        end
    end)

    return Interface
end

local BHUB_INTERFACE = BHubInterface()

local Players = game:GetService("Players")
local RunS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer

getgenv().BHUB_AIMBOT_VERSION = "v8"

local Library = BHUB_INTERFACE.Library
local Toggles = Library.Toggles
local Options = Library.Options

local Window = Library:CreateWindow({
	Title = "BHUB AIMBOT",
	Footer = "discord.gg/dt5PhHhNX",
	NotifySide = "Right",
	ShowCustomCursor = false,
	AutoShow = true,
	Center = true,
	TabPadding = 3,
	MenuFadeTime = 0,
	CornerRadius = 6,
})

local function notify(t, d)
	pcall(function() Library:Notify(t, d, 3) end)
end

local function hookOption(id, fn)
	pcall(function() Options[id]:OnChanged(fn) end)
end

local function getChar() return LP.Character end
local function getHRP()
	local c = LP.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end
local function getHum()
	local c = LP.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end
local function getCam() return workspace.CurrentCamera end

local function hiddenParent()
	local parent = nil
	pcall(function() parent = (gethui and gethui()) or game:GetService("CoreGui") end)
	if not parent then parent = LP:FindFirstChildOfClass("PlayerGui") end
	return parent
end

local S = {
	Aimbot = false, FOV = 100, Smooth = 10, AimPart = "Head", Prediction = 0,
	WallCheck = false, TeamCheck = false, AliveCheck = true, ShowFOV = false,
	CameraLock = true, AimHold = false, ShowLine = true,
	Spin = false, SpinSpeed = 15,
	MobScale = 52, BtnsLocked = false,
	ESP = false, ESPChams = false, ESPBox = false, ESPTeam = false,
	TargetMode = false, TargetPlayer = nil,
	Blacklist = {},
	Fly = false, FlySpeed = 50,
	SpeedMode = "CFrame",
	Fullbright = false, CustomTime = false, ClockTime = 14,
	ACBypass = false,
}

local function inBlacklist(plr)
	for _, n in ipairs(S.Blacklist) do
		if n == plr.Name then return true end
	end
	return false
end

local aimTarget = nil
local stickyPart = nil

local camLockedByUs = false
local camTypeWas = nil
local function lockCam(cam)
	if not camLockedByUs then
		camTypeWas = cam.CameraType
		camLockedByUs = true
	end
	pcall(function() cam.CameraType = Enum.CameraType.Scriptable end)
end
local function unlockCam()
	if camLockedByUs then
		camLockedByUs = false
		pcall(function()
			local cam = getCam()
			if cam then cam.CameraType = camTypeWas or Enum.CameraType.Custom end
		end)
	end
end

local function isVisible(part)
	local cam = getCam()
	if not cam then return false end
	local char = getChar()
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { char, cam }
	local ok, res = pcall(function()
		return workspace:Raycast(cam.CFrame.Position, part.Position - cam.CFrame.Position, params)
	end)
	if not ok or not res then return true end
	return res.Instance:IsDescendantOf(part.Parent)
end

local function isAliveChar(char)
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	return hum.Health > 0
end

local function partFor(char)
	if S.AimPart == "Closest" then
		local cam = getCam()
		if not cam then return nil end
		local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
		local best, bd = nil, math.huge
		for _, name in ipairs({ "Head", "UpperTorso", "Torso", "HumanoidRootPart" }) do
			local p = char:FindFirstChild(name)
			if p then
				local sp, onScr = cam:WorldToScreenPoint(p.Position)
				if onScr then
					local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
					if d < bd then bd = d best = p end
				end
			end
		end
		return best
	end
	return char:FindFirstChild(S.AimPart)
		or char:FindFirstChild("Head")
		or char:FindFirstChild("HumanoidRootPart")
end

local function considerPlayer(plr, center, best, bestDist)
	if plr == LP then return best, bestDist end
	if inBlacklist(plr) then return best, bestDist end
	if S.TeamCheck and plr.Team ~= nil and plr.Team == LP.Team then return best, bestDist end
	local char = plr.Character
	if not char then return best, bestDist end
	if S.AliveCheck and not isAliveChar(char) then return best, bestDist end
	local part = partFor(char)
	if not part then return best, bestDist end
	local cam = getCam()
	local sp, onScreen = cam:WorldToScreenPoint(part.Position)
	if not onScreen then return best, bestDist end
	local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
	if d < bestDist then
		if S.WallCheck and not isVisible(part) then return best, bestDist end
		return part, d
	end
	return best, bestDist
end

local function pickTarget()
	local cam = getCam()
	if not cam then return nil end
	local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)

	if stickyPart then
		local char = stickyPart.Parent
		local plr = char and Players:GetPlayerFromCharacter(char)
		if char and plr and not inBlacklist(plr) then
			if not S.AliveCheck or isAliveChar(char) then
				local sp, onScreen = cam:WorldToScreenPoint(stickyPart.Position)
				if onScreen then
					local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
					if d < S.FOV * 1.5 then
						if not S.WallCheck or isVisible(stickyPart) then
							return stickyPart
						end
					end
				end
			end
		end
		stickyPart = nil
	end

	local best, bestDist = nil, S.FOV
	if S.TargetMode and S.TargetPlayer then
		best, bestDist = considerPlayer(S.TargetPlayer, center, best, bestDist)
	else
		for _, plr in ipairs(Players:GetPlayers()) do
			best, bestDist = considerPlayer(plr, center, best, bestDist)
		end
	end
	if best then stickyPart = best end
	return best
end

local fovCircle = nil
pcall(function()
	if Drawing and Drawing.new then
		fovCircle = Drawing.new("Circle")
		fovCircle.Thickness = 1.5
		fovCircle.NumSides = 64
		fovCircle.Filled = false
		fovCircle.Color = Color3.fromRGB(255, 215, 0)
		fovCircle.Transparency = 1
		fovCircle.Visible = false
	end
end)

local function aimHeld()
	if not S.AimHold then return true end
	local kb = Options.KB_AimbotHold
	if not kb or not kb.Value or kb.Value == "None" then return true end
	local ok, kc = pcall(function() return Enum.KeyCode[kb.Value] end)
	if not (ok and kc) then return true end
	return UIS:IsKeyDown(kc)
end

local AimbotLine = nil
local function updateAimLine()
	local show = S.Aimbot and aimTarget and S.ShowLine
	if not show then
		if AimbotLine then pcall(function() AimbotLine:Destroy() end) AimbotLine = nil end
		return
	end
	local hrp = getHRP()
	if not hrp then return end
	local ok, tpos = pcall(function() return aimTarget.Position end)
	if not ok or not tpos then return end
	if not AimbotLine then
		AimbotLine = Instance.new("Part")
		AimbotLine.Name = "BHUB_AimLine"
		AimbotLine.Anchored = true
		AimbotLine.CanCollide = false
		AimbotLine.CanQuery = false
		AimbotLine.CanTouch = false
		AimbotLine.Material = Enum.Material.Neon
		AimbotLine.Color = Color3.fromRGB(255, 0, 0)
		AimbotLine.Transparency = 0.35
		AimbotLine.Parent = workspace
	end
	local dist = (hrp.Position - tpos).Magnitude
	if dist < 0.5 then return end
	AimbotLine.Size = Vector3.new(0.12, 0.12, dist)
	AimbotLine.CFrame = CFrame.lookAt(hrp.Position, tpos) * CFrame.new(0, 0, -dist / 2)
end

pcall(function()
	RunS.RenderStepped:Connect(function(dt)
		local cam = getCam()
		if fovCircle then
			pcall(function()
				fovCircle.Visible = S.ShowFOV and S.Aimbot
				if cam then
					fovCircle.Position = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
					fovCircle.Radius = S.FOV
				end
			end)
		end

		if not S.Aimbot or not aimHeld() then
			aimTarget = nil
			stickyPart = nil
			updateAimLine()
			unlockCam()
			return
		end
		if not cam then return end
		local target = pickTarget()
		aimTarget = target
		updateAimLine()
		if not target then unlockCam() return end

		local tpos = target.Position
		if S.Prediction > 0 then
			local ok, vel = pcall(function() return target.AssemblyLinearVelocity end)
			if ok and vel then
				tpos = tpos + vel * (S.Prediction / 100)
			end
		end

		local hrp = getHRP()
		if hrp then
			local speed = math.clamp(S.Smooth, 1, 20) / 20
			hrp.CFrame = hrp.CFrame:Lerp(CFrame.new(hrp.Position, tpos), speed)
		end

		local camPos = cam.CFrame.Position
		if S.CameraLock then
			lockCam(cam)
			cam.CFrame = CFrame.lookAt(camPos, tpos)
		else
			unlockCam()
			local alpha = math.clamp(S.Smooth / 10, 0.35, 1)
			cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(camPos, tpos), alpha)
		end
	end)
end)

pcall(function()
	RunS.Heartbeat:Connect(function()
		if not S.Spin then return end
		local hrp = getHRP()
		if hrp then
			hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(S.SpinSpeed), 0)
		end
	end)
end)

local espReg = {}
local espColor = Color3.fromRGB(90, 170, 255)
local espFolder = nil

local function ensureEspFolder()
	if espFolder and espFolder.Parent then return true end
	local parent = hiddenParent()
	if not parent then return false end
	espFolder = Instance.new("Folder")
	espFolder.Name = "BHUB_AIM_ESP"
	espFolder.Parent = parent
	return true
end
ensureEspFolder()

local boxDrawings = {}

local function espClear()
	for inst, e in pairs(espReg) do
		pcall(function() e.bb:Destroy() end)
		if e.hl then pcall(function() e.hl:Destroy() end) end
		espReg[inst] = nil
	end
	for inst, sq in pairs(boxDrawings) do
		pcall(function() sq:Remove() end)
		boxDrawings[inst] = nil
	end
end

local function teamColor(plr)
	if plr.Team and LP.Team and plr.Team == LP.Team then
		return Color3.fromRGB(80, 200, 120)
	end
	return Color3.fromRGB(255, 90, 90)
end

task.spawn(function()
	while true do
		task.wait(0.3)
		if not S.ESP then
			if next(espReg) then espClear() end
			continue
		end
		if not ensureEspFolder() then continue end
		local hrp = getHRP()
		local myPos = hrp and hrp.Position or Vector3.zero
		local seen = {}
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LP and plr.Character then
				local char = plr.Character
				local part = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart")
				if part then
					seen[char] = true
					local bl = inBlacklist(plr)
					local col = bl and Color3.fromRGB(255, 60, 60)
						or (S.ESPTeam and teamColor(plr) or espColor)
					local e = espReg[char]
					if not e then
						local bb = Instance.new("BillboardGui")
						bb.Name = "BHUB_ESP"
						bb.AlwaysOnTop = true
						bb.Size = UDim2.new(0, 130, 0, 38)
						bb.StudsOffset = Vector3.new(0, 2.5, 0)
						local tl = Instance.new("TextLabel")
						tl.Size = UDim2.new(1, 0, 1, 0)
						tl.BackgroundTransparency = 1
						tl.TextStrokeTransparency = 0
						tl.Font = Enum.Font.GothamBold
						tl.TextScaled = true
						tl.Parent = bb
						bb.Parent = espFolder
						e = { bb = bb, tl = tl, hl = nil }
						espReg[char] = e
					end
					if e.bb.Parent ~= espFolder then e.bb.Parent = espFolder end
					e.bb.Adornee = part
					e.tl.TextColor3 = col
					local hum = char:FindFirstChildOfClass("Humanoid")
					local hp = hum and (" [" .. math.floor(hum.Health) .. "]") or ""
					local dist = math.floor((part.Position - myPos).Magnitude + 0.5)
					e.tl.Text = (bl and "🚫 " or "") .. plr.Name .. hp .. "\n[" .. dist .. "m]"
					if S.ESPChams and not e.hl then
						local hl = Instance.new("Highlight")
						hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						hl.FillTransparency = 0.5
						hl.OutlineTransparency = 0
						hl.Adornee = char
						hl.Parent = espFolder
						e.hl = hl
					end
					if e.hl then
						if e.hl.Parent ~= espFolder then e.hl.Parent = espFolder end
						if not S.ESPChams then pcall(function() e.hl:Destroy() end) e.hl = nil
						else e.hl.FillColor = col e.hl.OutlineColor = Color3.new(1, 1, 1) end
					end
				end
			end
		end
		for char in pairs(espReg) do
			if not seen[char] then
				pcall(function() espReg[char].bb:Destroy() end)
				if espReg[char].hl then pcall(function() espReg[char].hl:Destroy() end) end
				espReg[char] = nil
			end
		end
	end
end)

task.spawn(function()
	while true do
		task.wait(0.1)
		local hasDrawing = (Drawing and Drawing.new) ~= nil
		if not (S.ESP and S.ESPBox and hasDrawing) then
			if next(boxDrawings) then
				for inst, sq in pairs(boxDrawings) do
					pcall(function() sq.Visible = false end)
				end
			end
			continue
		end
		local cam = getCam()
		if not cam then continue end
		local seen = {}
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LP and plr.Character then
				local char = plr.Character
				local hrp2 = char:FindFirstChild("HumanoidRootPart")
				if hrp2 and isAliveChar(char) then
					seen[char] = true
					local sq = boxDrawings[char]
					if not sq then
						local ok, obj = pcall(function()
							local s = Drawing.new("Square")
							s.Thickness = 1.5
							s.Filled = false
							return s
						end)
						if ok and obj then boxDrawings[char] = obj sq = obj end
					end
					if sq then
						pcall(function()
							local cf = char:GetBoundingBox()
							local size = cf.Size or Vector3.new(4, 6, 2)
							local pos, onScr = cam:WorldToScreenPoint(cf.Position)
							if onScr then
								local topPos = cam:WorldToScreenPoint(cf.Position + Vector3.new(0, size.Y / 2, 0))
								local h = math.abs(pos.Y - topPos.Y) * 2
								local w = h * 0.6
								sq.Size = Vector2.new(w, h)
								sq.Position = Vector2.new(pos.X - w / 2, pos.Y - h / 2)
								sq.Color = inBlacklist(plr) and Color3.fromRGB(255, 60, 60)
									or (S.ESPTeam and teamColor(plr) or espColor)
								sq.Visible = true
							else
								sq.Visible = false
							end
						end)
					end
				end
			end
		end
		for char, sq in pairs(boxDrawings) do
			if not seen[char] then
				pcall(function() sq:Remove() end)
				boxDrawings[char] = nil
			end
		end
	end
end)

pcall(function()
	RunS.Heartbeat:Connect(function(dt)
		local hum = getHum()
		local hrp = getHRP()
		if not (hum and hrp) then return end

		if Toggles.SpeedBypass and Toggles.SpeedBypass.Value then
			local sv = Options.SpeedValue and Options.SpeedValue.Value or 30
			if S.SpeedMode == "WalkSpeed" then
				hum.WalkSpeed = sv
			else
				local dir = hum.MoveDirection
				if dir.Magnitude > 0.05 then
					hrp.CFrame = hrp.CFrame + dir * math.max(sv - 16, 0) * dt
				end
			end
		end

		if Toggles.JumpBypass and Toggles.JumpBypass.Value then
			local jv = Options.JumpValue and Options.JumpValue.Value or 90
			pcall(function() hum.JumpPower = jv end)
			pcall(function() hum.JumpHeight = jv / 10 end)
		end

		if S.Fly then
			
			local move = hum.MoveDirection
			if UIS:IsKeyDown(Enum.KeyCode.Space) then
				move = move + Vector3.new(0, 1, 0)
			end
			if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
				move = move + Vector3.new(0, -1, 0)
			end
			hrp.AssemblyLinearVelocity = Vector3.zero
			if move.Magnitude > 0.05 then
				hrp.CFrame = hrp.CFrame + move.Unit * (S.FlySpeed * dt)
			end
		end
	end)
end)

local noclipParts = {}
pcall(function()
	RunS.Stepped:Connect(function()
		if not (Toggles.Noclip and Toggles.Noclip.Value) then return end
		local c = getChar()
		if not c then return end
		for _, p in ipairs(c:GetDescendants()) do
			if p:IsA("BasePart") and p.CanCollide then
				noclipParts[p] = true
				p.CanCollide = false
			end
		end
	end)
end)

local function noclipOff()
	for p in pairs(noclipParts) do
		pcall(function()
			if p and p.Parent and p.Name ~= "HumanoidRootPart" then p.CanCollide = true end
		end)
		noclipParts[p] = nil
	end
end

pcall(function()
	UIS.JumpRequest:Connect(function()
		if Toggles.InfJump and Toggles.InfJump.Value then
			local hum = getHum()
			if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end) end
			local hrp = getHRP()
			if hrp then
				pcall(function()
					local v = hrp.AssemblyLinearVelocity
					hrp.AssemblyLinearVelocity = Vector3.new(v.X, 50, v.Z)
				end)
			end
		end
	end)
end)

local fbOrig = nil
local lightApplying = false
local function applyFullbright()
	if lightApplying then return end
	lightApplying = true
	pcall(function()
		Lighting.Brightness = 2
		Lighting.ClockTime = S.CustomTime and S.ClockTime or 14
		Lighting.FogStart = 0
		Lighting.FogEnd = 100000
		Lighting.GlobalShadows = false
		Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
		Lighting.Ambient = Color3.new(1, 1, 1)
	end)
	lightApplying = false
end
local function applyClock()
	if lightApplying then return end
	lightApplying = true
	pcall(function() Lighting.ClockTime = S.ClockTime end)
	lightApplying = false
end
local function removeFullbright()
	if not fbOrig then return end
	lightApplying = true
	pcall(function()
		for k, v in pairs(fbOrig) do
			Lighting[k] = v
		end
	end)
	lightApplying = false
	if S.CustomTime then applyClock() end
end
pcall(function()
	Lighting.Changed:Connect(function()
		if lightApplying then return end
		if S.Fullbright then applyFullbright()
		elseif S.CustomTime then applyClock() end
	end)
end)

local acHooked = false
local function enableACBypass()
	if acHooked then return true end
	if not (hookmetamethod and getnamecallmethod) then
		notify("AC Bypass", "hookmetamethod не поддерживается экзекьютором")
		return false
	end
	acHooked = true
	local old
	old = hookmetamethod(game, "__namecall", function(self, ...)
		if S.ACBypass then
			local ok, method = pcall(getnamecallmethod)
			if ok and method then
				if checkcaller and checkcaller() then
					return old(self, ...)
				end
				if method == "Kick" or method == "kick" then
					return nil
				end
				if method == "FireServer" or method == "InvokeServer" then
					local n = ""
					pcall(function() n = tostring(self.Name):lower() end)
					if n:find("kick") or n:find("ban") or n:find("anticheat") or n:find("flag") or n == "ac" or n:find("cheat") then
						return nil
					end
				end
			end
		end
		return old(self, ...)
	end)
	notify("AC Bypass", "Защита от киков активна. Для спида используй режим CFrame.")
	return true
end

local aimTab = Window:AddTab("Aimbot")
local aimGb = aimTab:AddLeftGroupbox("Aimbot")
local chkGb = aimTab:AddRightGroupbox("Проверки")
local tgGb = aimTab:AddRightGroupbox("Таргет")

aimGb:AddToggle("Aimbot", { Text = "Аимбот", Default = false, Callback = function(v) S.Aimbot = v end })
aimGb:AddSlider("AimSmooth", { Text = "Чувствительность (1-20)", Min = 1, Max = 20, Default = 10, Rounding = 0, Callback = function(v) S.Smooth = v end })
aimGb:AddToggle("CameraLock", { Text = "Блокировка камеры (лок)", Default = true, Callback = function(v) S.CameraLock = v end })
aimGb:AddSlider("AimFOV", { Text = "FOV", Min = 1, Max = 500, Default = 100, Rounding = 0, Callback = function(v) S.FOV = v end })
aimGb:AddDropdown("AimPart", { Text = "Часть тела", Values = { "Head", "UpperTorso", "Torso", "HumanoidRootPart", "Closest" }, Default = "Head", Callback = function(v) S.AimPart = v end })
aimGb:AddSlider("AimPrediction", { Text = "Предикт (упреждение)", Min = 0, Max = 50, Default = 0, Rounding = 0, Callback = function(v) S.Prediction = v end })
aimGb:AddToggle("ShowLine", { Text = "Красная линия до цели", Default = true, Callback = function(v) S.ShowLine = v end })
aimGb:AddToggle("AimHold", { Text = "Аим только с зажатым биндом", Default = false, Callback = function(v) S.AimHold = v end })
Toggles.AimHold:AddKeyPicker("KB_AimbotHold", { Text = "Клавиша аима", Default = "None", Mode = "Hold", SyncToggleState = false })

chkGb:AddToggle("ShowFOV", { Text = "Показать FOV-круг", Default = false, Callback = function(v) S.ShowFOV = v end })
chkGb:AddToggle("WallCheck", { Text = "Wallcheck (сквозь стены не бить)", Default = true, Callback = function(v) S.WallCheck = v end })
chkGb:AddToggle("TeamCheck", { Text = "Teamcheck (не бить своих)", Default = false, Callback = function(v) S.TeamCheck = v end })
chkGb:AddToggle("AliveCheck", { Text = "Только живые", Default = true, Callback = function(v) S.AliveCheck = v end })

local function playerNames()
	local t = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LP then t[#t + 1] = p.Name end
	end
	if #t == 0 then t[1] = "-" end
	return t
end

local selectedName = nil

tgGb:AddDropdown("TargetPlayer", { Text = "Игрок", Values = playerNames(), AllowNull = true, Callback = function(v)
	selectedName = v
	if v and v ~= "-" then
		S.TargetPlayer = Players:FindFirstChild(v)
		if S.TargetPlayer then notify("BHUB AIMBOT", "Таргет: " .. v) end
	end
end })
tgGb:AddButton({ Text = "Обновить список игроков", Func = function()
	pcall(function() Options.TargetPlayer:SetValues(playerNames()) end)
	notify("BHUB AIMBOT", "Список обновлён")
end })
tgGb:AddToggle("TargetMode", { Text = "Таргет-мод (аим только на цель)", Default = false, Callback = function(v)
	S.TargetMode = v
	if v and not S.TargetPlayer and selectedName and selectedName ~= "-" then
		S.TargetPlayer = Players:FindFirstChild(selectedName)
	end
end })

local espTab = Window:AddTab("ESP")
local espGb = espTab:AddLeftGroupbox("Players ESP")
espGb:AddToggle("ESPEnable", { Text = "ESP игроков", Default = false, Callback = function(v) S.ESP = v if not v then espClear() end end })
espGb:AddToggle("ESPChams", { Text = "Chams (подсветка)", Default = false, Callback = function(v) S.ESPChams = v end })
espGb:AddToggle("ESPBox", { Text = "Box ESP (квадраты)", Default = false, Callback = function(v) S.ESPBox = v end })
espGb:AddToggle("ESPTeamColor", { Text = "Цвет по команде", Default = false, Callback = function(v) S.ESPTeam = v end })
Toggles.ESPEnable:AddColorPicker("ESPColor", { Default = espColor, Callback = function(c) espColor = c end })

local lightGb = espTab:AddRightGroupbox("Освещение")
lightGb:AddToggle("Fullbright", { Text = "Фулбрайт", Default = false, Callback = function(v)
	S.Fullbright = v
	if v then
		if not fbOrig then
			fbOrig = {}
			pcall(function()
				fbOrig.Brightness = Lighting.Brightness
				fbOrig.ClockTime = Lighting.ClockTime
				fbOrig.FogStart = Lighting.FogStart
				fbOrig.FogEnd = Lighting.FogEnd
				fbOrig.GlobalShadows = Lighting.GlobalShadows
				fbOrig.OutdoorAmbient = Lighting.OutdoorAmbient
				fbOrig.Ambient = Lighting.Ambient
			end)
		end
		applyFullbright()
	else
		removeFullbright()
	end
end })
lightGb:AddToggle("CustomTime", { Text = "Своё время суток", Default = false, Callback = function(v)
	S.CustomTime = v
	if v then applyClock() elseif not S.Fullbright then pcall(function() if fbOrig and fbOrig.ClockTime then Lighting.ClockTime = fbOrig.ClockTime end end) end
end })
lightGb:AddSlider("ClockTime", { Text = "Время (0=ночь, 14=день)", Min = 0, Max = 24, Default = 14, Rounding = 1, Callback = function(v)
	S.ClockTime = v
	if S.CustomTime then applyClock() end
end })
espTab:AddRightGroupbox("Подсказка"):AddLabel("ЧС подсвечивается красным, аим на них не работает. Фулбрайт держится сам: если игра меняет свет — переприменяется.", true)

local plTab = Window:AddTab("Players")
local blGb = plTab:AddLeftGroupbox("Чёрный список (ЧС)")
local blInfoGb = plTab:AddRightGroupbox("ЧС — инфо")

local blLbl = blInfoGb:AddLabel("ЧС пуст", true)
local function refreshBlacklistLbl()
	blLbl.Text = (#S.Blacklist > 0) and ("ЧС: " .. table.concat(S.Blacklist, ", ")) or "ЧС пуст"
end
blGb:AddDropdown("BlacklistPlayer", { Text = "Игрок", Values = playerNames(), AllowNull = true, Callback = function(v)
	selectedName = v or selectedName
end })
blGb:AddButton({ Text = "Обновить список игроков", Func = function()
	pcall(function() Options.BlacklistPlayer:SetValues(playerNames()) end)
	notify("BHUB AIMBOT", "Список обновлён")
end })
blGb:AddButton({ Text = "Добавить в ЧС", Func = function()
	local name = selectedName
	if not name or name == "-" then notify("BHUB AIMBOT", "Выбери игрока в дропдауне") return end
	for _, n in ipairs(S.Blacklist) do if n == name then return end end
	S.Blacklist[#S.Blacklist + 1] = name
	refreshBlacklistLbl()
	notify("BHUB AIMBOT", name .. " в ЧС")
end })
blGb:AddButton({ Text = "Убрать из ЧС", Func = function()
	local name = selectedName
	for i, n in ipairs(S.Blacklist) do
		if n == name then
			table.remove(S.Blacklist, i)
			refreshBlacklistLbl()
			notify("BHUB AIMBOT", name .. " убран из ЧС")
			return
		end
	end
	notify("BHUB AIMBOT", "Не найден в ЧС")
end })
blInfoGb:AddLabel("Игроки из ЧС не берутся в аим и подсвечиваются красным в ESP.", true)

local tpTab = Window:AddTab("Teleport")
local tpGb = tpTab:AddLeftGroupbox("Телепорты к игрокам")

tpGb:AddDropdown("TPPlayer", { Text = "Игрок", Values = playerNames(), AllowNull = true, Callback = function(v)
	selectedName = v or selectedName
end })
tpGb:AddButton({ Text = "Обновить список", Func = function()
	pcall(function() Options.TPPlayer:SetValues(playerNames()) end)
	pcall(function() Options.BlacklistPlayer:SetValues(playerNames()) end)
end })

local function tpToPlayer(name, behind)
	local plr = name and Players:FindFirstChild(name)
	if not plr or not plr.Character then notify("BHUB AIMBOT", "Игрок не найден") return end
	local part = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChildWhichIsA("BasePart")
	local hrp = getHRP()
	if not (part and hrp) then return end
	if behind then
		hrp.CFrame = part.CFrame * CFrame.new(0, 0, 3)
	else
		hrp.CFrame = part.CFrame + Vector3.new(0, 3, 0)
	end
	notify("BHUB AIMBOT", "ТП к " .. plr.Name)
end

tpGb:AddButton({ Text = "Телепорт к выбранному", Func = function() tpToPlayer(selectedName, false) end })
tpGb:AddButton({ Text = "Телепорт за спину выбранному", Func = function() tpToPlayer(selectedName, true) end })
tpGb:AddButton({ Text = "ТП за спину ближайшему врагу", Func = function()
	local hrp = getHRP()
	if not hrp then return end
	local best, bd = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP and not inBlacklist(plr) and plr.Character then
			if S.TeamCheck and plr.Team ~= nil and plr.Team == LP.Team then continue end
			local part = plr.Character:FindFirstChild("HumanoidRootPart")
			if part then
				local d = (part.Position - hrp.Position).Magnitude
				if d < bd then bd = d best = plr end
			end
		end
	end
	if best then tpToPlayer(best.Name, true) else notify("BHUB AIMBOT", "Врагов нет") end
end })

local movTab = Window:AddTab("Movement")
local mvGb = movTab:AddLeftGroupbox("Movement")
local flyGb = movTab:AddRightGroupbox("Fly / Bypass")

mvGb:AddToggle("SpeedBypass", { Text = "Спид", Default = false })
mvGb:AddSlider("SpeedValue", { Text = "Скорость", Min = 16, Max = 150, Default = 30, Rounding = 0, Suffix = " ws" })
mvGb:AddDropdown("SpeedMode", { Text = "Режим спида", Values = { "CFrame", "WalkSpeed" }, Default = "CFrame", Callback = function(v) S.SpeedMode = v end })
mvGb:AddToggle("JumpBypass", { Text = "Сила прыжка", Default = false })
mvGb:AddSlider("JumpValue", { Text = "Прыжок", Min = 50, Max = 300, Default = 90, Rounding = 0, Suffix = " jp" })
mvGb:AddToggle("InfJump", { Text = "Бесконечный прыжок", Default = false })
mvGb:AddToggle("Noclip", { Text = "Ноуклип", Default = false, Callback = function(v)
	if not v then noclipOff() end
end })

flyGb:AddToggle("FlyToggle", { Text = "Полёт", Default = false, Callback = function(v)
	S.Fly = v
	if not v then
		local hrp = getHRP()
		if hrp then pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero end) end
	end
end })
flyGb:AddSlider("FlySpeed", { Text = "Скорость полёта", Min = 10, Max = 250, Default = 50, Rounding = 0, Callback = function(v) S.FlySpeed = v end })
flyGb:AddLabel("ПК: WASD + Space вверх + Shift вниз. Мобила: джойстик (летишь туда, куда идёшь).", true)
flyGb:AddToggle("ACBypass", { Text = "AC Bypass (НК Rivals)", Default = false, Callback = function(v)
	if v then
		S.ACBypass = enableACBypass()
		if not S.ACBypass then
			pcall(function() Toggles.ACBypass:SetValue(false) end)
		end
	else
		S.ACBypass = false
	end
end })

local miscTab = Window:AddTab("Misc")
local dfGb = miscTab:AddLeftGroupbox("Разное")
local uiGb = miscTab:AddRightGroupbox("UI")

dfGb:AddToggle("SpinBot", { Text = "Спин-бот (анти-аим)", Default = false, Callback = function(v) S.Spin = v end })
dfGb:AddSlider("SpinSpeed", { Text = "Скорость спина", Min = 1, Max = 60, Default = 15, Rounding = 0, Callback = function(v) S.SpinSpeed = v end })

dfGb:AddToggle("AntiRagdoll", { Text = "Анти-рагдолл", Default = false })
task.spawn(function()
	while true do
		task.wait(0.4)
		if Toggles.AntiRagdoll and Toggles.AntiRagdoll.Value then
			local hum = getHum()
			if hum then
				pcall(function()
					hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
					hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
					local st = hum:GetState()
					if st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then
						hum:ChangeState(Enum.HumanoidStateType.GettingUp)
					end
				end)
			end
		end
	end
end)

dfGb:AddToggle("MobileButtons", { Text = "Кнопки на экране (мобила)", Default = UIS.TouchEnabled })

local mobGb = miscTab:AddRightGroupbox("Мобильные кнопки")
mobGb:AddSlider("MobScale", { Text = "Размер кнопок", Min = 30, Max = 90, Default = 52, Rounding = 0, Suffix = " px", Callback = function(v) S.MobScale = v end })
mobGb:AddToggle("LockButtons", { Text = "Замок кнопок (не двигать)", Default = false, Callback = function(v) S.BtnsLocked = v end })
mobGb:AddLabel("Разблокируй замок и таскай каждую кнопку отдельно пальцем. Потом залочи, чтоб не сдвигались в бою.", true)

uiGb:AddLabel("Свернуть/развернуть меню: клавиша RightShift или плавающая кнопка BHUB (её можно таскать).", true)

hookOption("AimFOV", function(v) S.FOV = v end)
hookOption("AimSmooth", function(v) S.Smooth = v end)
hookOption("AimPrediction", function(v) S.Prediction = v end)
hookOption("SpinSpeed", function(v) S.SpinSpeed = v end)
hookOption("FlySpeed", function(v) S.FlySpeed = v end)
hookOption("ClockTime", function(v)
	S.ClockTime = v
	if S.CustomTime then applyClock() end
end)
hookOption("ESPColor", function(c) espColor = c end)

local BINDS = {
	Aimbot = "X",
	ESPEnable = "P",
	Noclip = "N",
	SpeedBypass = "V",
	FlyToggle = "F",
	Fullbright = "B",
	SpinBot = "H",
	TargetMode = "None",
	CameraLock = "None",
	InfJump = "None",
	JumpBypass = "None",
	AntiRagdoll = "None",
	ShowFOV = "None",
	WallCheck = "None",
	TeamCheck = "None",
	AliveCheck = "None",
	ESPChams = "None",
	ESPBox = "None",
	ESPTeamColor = "None",
	ShowLine = "None",
	CustomTime = "None",
	ACBypass = "None",
	MobileButtons = "None",
	LockButtons = "None",
}
for idx, defKey in pairs(BINDS) do
	pcall(function()
		Toggles[idx]:AddKeyPicker("KB_" .. idx, { Default = defKey, Mode = "Toggle", SyncToggleState = true })
	end)
end

local touchGui = Instance.new("ScreenGui")
touchGui.Name = "BHUB_AIM_TOUCH"
touchGui.ResetOnSpawn = false
touchGui.DisplayOrder = 999
do
	local parent = hiddenParent()
	if parent then touchGui.Parent = parent end
end

local MOB_BTNS = {
	{ "АИМ", "Aimbot" },
	{ "ESP", "ESPEnable" },
	{ "NC", "Noclip" },
	{ "СПИД", "SpeedBypass" },
	{ "ФЛАЙ", "FlyToggle" },
	{ "ФБ", "Fullbright" },
}

local BTN_PAD = 6
local mobBtnRefs = {}

local function applyBtnSize()
	local w = math.clamp(S.MobScale, 30, 90)
	local h = math.floor(w * 0.73)
	for _, b in pairs(mobBtnRefs) do
		b.Size = UDim2.new(0, w, 0, h)
		b.TextSize = math.max(8, math.floor(w / 5))
	end
end

local function clampBtn(b)
	local cam = getCam()
	if not cam then return end
	local vp = cam.ViewportSize
	if not vp or vp.X < 50 then return end
	local w = b.AbsoluteSize.X > 0 and b.AbsoluteSize.X or S.MobScale
	local h = b.AbsoluteSize.Y > 0 and b.AbsoluteSize.Y or 38
	local x = math.clamp(b.AbsolutePosition.X, 2, math.max(vp.X - w - 2, 2))
	local y = math.clamp(b.AbsolutePosition.Y, 2, math.max(vp.Y - h - 2, 2))
	b.Position = UDim2.new(0, x, 0, y)
end

for i, pair in ipairs(MOB_BTNS) do
	local b = Instance.new("TextButton")
	b.Name = "BHUB_MOB_" .. pair[2]
	b.BackgroundColor3 = Color3.fromRGB(60, 60, 72)
	b.BackgroundTransparency = 0.1
	b.Text = pair[1]
	b.TextColor3 = Color3.fromRGB(235, 235, 245)
	b.Font = Enum.Font.GothamBold
	b.BorderSizePixel = 0
	b.AutoButtonColor = false
	b.Active = true
	b.Parent = touchGui
	local bc = Instance.new("UICorner") bc.CornerRadius = UDim.new(0, 8) bc.Parent = b
	local bs = Instance.new("UIStroke") bs.Color = Color3.fromRGB(90, 90, 110) bs.Thickness = 1 bs.Parent = b
	mobBtnRefs[pair[2]] = b

	local movedFar = false
	b.Activated:Connect(function()
		if movedFar then movedFar = false return end
		local t = Toggles[pair[2]]
		if t and t.SetValue then t:SetValue(not t.Value) end
	end)

	do
		local dragging = false
		local dragStart, startPos = nil, nil
		b.InputBegan:Connect(function(input)
			if S.BtnsLocked then return end
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
				movedFar = false
				dragStart = input.Position
				startPos = b.Position
			end
		end)
		UIS.InputChanged:Connect(function(input)
			if not dragging then return end
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
				if dragStart and startPos then
					local delta = input.Position - dragStart
					if delta.Magnitude > 12 then movedFar = true end
					b.Position = UDim2.new(0, startPos.X.Offset + delta.X, 0, startPos.Y.Offset + delta.Y)
				end
			end
		end)
		UIS.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				if dragging then task.defer(function() clampBtn(b) end) end
				dragging = false
			end
		end)
	end
end

local function layoutDefault()
	local cam = getCam()
	local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
	local w = math.clamp(S.MobScale, 30, 90)
	local h = math.floor(w * 0.73)
	local total = #MOB_BTNS * w + (#MOB_BTNS - 1) * BTN_PAD
	local x = math.max(4, math.floor((vp.X - total) / 2))
	local y = math.max(4, vp.Y - h - 90)
	local i = 0
	for _, pair in ipairs(MOB_BTNS) do
		local b = mobBtnRefs[pair[2]]
		if b then b.Position = UDim2.new(0, x + i * (w + BTN_PAD), 0, y) end
		i = i + 1
	end
end
applyBtnSize()
task.defer(layoutDefault)

hookOption("MobScale", function(v)
	S.MobScale = v
	applyBtnSize()
end)

task.spawn(function()
	while true do
		task.wait(0.2)
		pcall(function()
			local vis = Toggles.MobileButtons and Toggles.MobileButtons.Value
			touchGui.Enabled = vis == true
			for idx, b in pairs(mobBtnRefs) do
				local t = Toggles[idx]
				local on = t and t.Value == true
				b.BackgroundColor3 = on and Color3.fromRGB(40, 170, 90) or Color3.fromRGB(60, 60, 72)
			end
		end)
	end
end)

notify("BHUB AIMBOT v8", "Бинды: X аим, F флай, B фулбрайт, N ноклип, V спид. Кнопки: Misc → замок/размер, таскаются по отдельности. RightShift — свернуть меню.")

pcall(function() BHUB_INTERFACE.ApplyInfoTab(Window) end)
pcall(function() BHUB_INTERFACE.ApplySettingsTab(Window) end)
