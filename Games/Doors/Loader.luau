local BaseUrl = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/"
local Path = (game.PlaceId ~= 6516141723) and "Games/Doors/Main.luau" or "Games/Doors/Lobby.luau"
local Src = game:HttpGet(BaseUrl .. Path)
local Fn, CompileErr = loadstring(Src, "BHUB_" .. Path)
if not Fn then
    warn("[BHUB] compile error " .. Path .. ": " .. tostring(CompileErr))
    return
end
local ok, Err = pcall(Fn)
if not ok then
    warn("[BHUB] payload error " .. Path .. ": " .. tostring(Err))
end
