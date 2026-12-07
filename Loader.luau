if getgenv().Abysall then
    return
end
getgenv().Abysall = {
    Legit = true
}

local BaseUrl = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/"

local function LoadPayload(Path)
    local Src
    local okHttp, httpErr = pcall(function()
        Src = game:HttpGet(BaseUrl .. Path)
    end)
    if not okHttp or type(Src) ~= "string" or #Src == 0 then
        warn("[BHUB] download error " .. Path .. ": " .. tostring(httpErr))
        return nil
    end
    local Fn, CompileErr = loadstring(Src, "BHUB_" .. Path)
    if not Fn then
        warn("[BHUB] compile error " .. Path .. ": " .. tostring(CompileErr))
        return nil
    end
    local ok, Res = pcall(Fn)
    if not ok then
        warn("[BHUB] payload error " .. Path .. ": " .. tostring(Res))
        return nil
    end
    return Res
end

local GameList = {
    [2440500124] = "Doors"
}

local Abysall = getgenv().Abysall
Abysall.Environment = LoadPayload("Components/Environment.luau")
Abysall.ESPLibrary = LoadPayload("Components/ESP.luau")

if not Abysall.Environment then
    warn("[BHUB] Environment failed to load - aborting")
    getgenv().Abysall = nil
    return
end

local function CloneReference(Object)
    if Abysall and Abysall.Environment and Abysall.Environment.cloneref then
        return Abysall.Environment.cloneref(Object)
    end
    return Object
end

local Services = setmetatable({}, {
    __index = function(self, Name)
        return CloneReference(game:GetService(Name))
    end
})

if Abysall.Environment.writefile and Abysall.Environment.readfile and Abysall.Environment.isfile then
    if not Abysall.Environment.isfile("BHUB/UserData.json") then
        Abysall.Environment.writefile("BHUB/UserData.json", Services.HttpService:JSONEncode({
            TotalExecutions = 0,
            UILibrary = "BHUB"
        }))
    end

    local ok, Decoded = pcall(function()
        return Services.HttpService:JSONDecode(Abysall.Environment.readfile("BHUB/UserData.json"))
    end)
    if ok and type(Decoded) == "table" then
        Decoded.TotalExecutions = (tonumber(Decoded.TotalExecutions) or 0) + 1
        Decoded.UILibrary = "BHUB"
        Abysall.TotalExecutions = Decoded.TotalExecutions
        Abysall.UILibrary = Decoded.UILibrary
        Abysall.Environment.writefile("BHUB/UserData.json", Services.HttpService:JSONEncode(Decoded))
    end
end

Abysall.Interface = LoadPayload("Components/Interface.luau")
if not Abysall.Interface then
    warn("[BHUB] Interface failed to load - aborting (check UI.luau)")
    getgenv().Abysall = nil
    return
end

local CurrentGame = GameList[game.GameId]
if CurrentGame then
    LoadPayload("Games/" .. CurrentGame .. "/Loader.luau")
else
    LoadPayload("Games/Universal/Loader.luau")
end
