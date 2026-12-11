local BaseUrl = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/"
local Path = (game.PlaceId == 6516141723) and "Games/Doors/Lobby.luau" or "Games/Doors/Main.luau"

local Src
local ok, err = pcall(function()
    Src = game:HttpGet(BaseUrl .. Path)
end)

if not ok or type(Src) ~= "string" or #Src == 0 then
    warn("[BHUB] download error " .. Path .. ": " .. tostring(err))
    return
end

local Fn, compileErr = loadstring(Src, "BHUB_" .. Path)
if not Fn then
    warn("[BHUB] compile error " .. Path .. ": " .. tostring(compileErr))
    return
end

local ok2, res = pcall(Fn)
if not ok2 then
    warn("[BHUB] payload error " .. Path .. ": " .. tostring(res))
end
