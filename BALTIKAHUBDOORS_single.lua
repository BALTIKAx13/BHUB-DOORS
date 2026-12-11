local function BHUB_REPORT(err)
	err = tostring(err)
	warn("[BHUB] " .. err)
	pcall(function() if type(setclipboard) == "function" then setclipboard(err) end end)
	pcall(function()
		local parent
		pcall(function() if type(gethui) == "function" then parent = gethui() end end)
		if not parent then pcall(function() parent = game:GetService("CoreGui") end) end
		if not parent then pcall(function() parent = game:GetService("Players").LocalPlayer.PlayerGui end) end
		if not parent then return end
		local gui = Instance.new("ScreenGui")
		gui.Name = "BHUB_Error"
		gui.ResetOnSpawn = false
		local f = Instance.new("Frame")
		f.Size = UDim2.new(0, 470, 0, 230)
		f.Position = UDim2.new(0.5, -235, 0.25, 0)
		f.BackgroundColor3 = Color3.fromRGB(18, 10, 12)
		f.Active = true
		f.Draggable = true
		f.Parent = gui
		local t = Instance.new("TextLabel")
		t.Size = UDim2.new(1, -16, 0, 26)
		t.Position = UDim2.new(0, 8, 0, 6)
		t.BackgroundTransparency = 1
		t.TextColor3 = Color3.fromRGB(255, 90, 90)
		t.Font = Enum.Font.GothamBold
		t.TextSize = 14
		t.TextXAlignment = Enum.TextXAlignment.Left
		t.Text = "BHUB: ошибка — текст скопирован, кинь разрабу"
		t.Parent = f
		local b = Instance.new("TextBox")
		b.Size = UDim2.new(1, -16, 1, -44)
		b.Position = UDim2.new(0, 8, 0, 38)
		b.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
		b.TextColor3 = Color3.fromRGB(230, 230, 230)
		b.Font = Enum.Font.Code
		b.TextSize = 12
		b.MultiLine = true
		b.ClearTextOnFocus = false
		b.TextEditable = true
		b.TextXAlignment = Enum.TextXAlignment.Left
		b.TextYAlignment = Enum.TextYAlignment.Top
		b.Text = err
		b.Parent = f
		gui.Parent = parent
	end)
end

getgenv().BHUB_VERSION = "v33"
local function BHUB_MAIN()
if shared.Hastelepasta then
	warn("[BHUB] already running - reloading")
	pcall(function()
		local A = getgenv().Abysall
		if A and A.Interface and A.Interface.Library then A.Interface.Library:Unload() end
	end)
	shared.Hastelepasta = false
	task.wait(0.35)
end
getgenv().BHUB_VARIANT = (game.PlaceId == 6516141723) and "LOBBY" or "GAME"
local BHUB_PX = "\137\80\78\71\13\10\26\10\0\0\0\13\73\72\68\82\0\0\0\1\0\0\0\1\8\6\0\0\0\31\21\196\137\0\0\0\13\73\68\65\84\120\156\98\96\0\1\0\0\5\0\1\165\246\69\64\0\0\0\0\73\69\78\68\174\66\96\130"

local BHUB_ENV = (function()
local Environment = {}
local Log = {}
local Tested = 0
local Failed = 0
local Passed = 0

local BrokenFeatures = {
	["Volcano"] = {"run_on_actor", "oth"},
	["Opiumware"] = {"gethiddenproperty"},
	["Solara"] = {"require"},
	["Xeno"] = {"require"},
	["Velocity"] = {"writefile", "readfile", "isfile", "makefolder", "isfolder", "listfolder", "appendfile", "loadfile", "delfile", "delfolder"},
	["Real"] = {"run_on_actor"},
}

local function GetBrokenList(ExecutorName)
	local Name = tostring(ExecutorName or ""):lower()
	for Key, List in pairs(BrokenFeatures) do
		if Name:find(Key:lower(), 1, true) then return List end
	end
	return nil
end

local RootEnv = getfenv(0)

local function GetGlobal(Path)
	local Value = RootEnv
	while Value ~= nil and Path ~= "" do
		local Name, NextPath = string.match(Path, "^([^.]+)%.?(.*)$")
		Value = Value[Name]
		Path = NextPath
	end
	return Value
end

local Global = setmetatable({}, {
	__index = function(Self, Name)
		return GetGlobal(Name)
	end,
})

local Services = setmetatable({}, {
	__index = function(Self, Name)
		return game:GetService(Name)
	end,
})

local Results = {}

local function AddResult(Name, Text, DidPass)
	table.insert(Results, Text)
	Log[Name] = {
		Passed = DidPass,
		Reason = Text,
	}
end

Environment.Results = Results
Environment.PrintResults = function()
	local Executor = Environment.identifyexecutor and Environment.identifyexecutor() or "Unknown"
	print("Test Result")
	for _, Result in ipairs(Results) do
		print(Result)
		task.wait()
	end
	print("Executor - " .. Executor)
	print("Tests Passed: " .. Passed .. "/" .. Tested)
	print("Test Score: " .. math.floor((Passed / Tested) * 100 + 0.5) .. "%")
end

local function RunTest(Name, Test, InternalName)
	local TimedOut = false
	Tested = Tested + 1

	local ExecutorName = Global.identifyexecutor and Global.identifyexecutor() or "Unknown"
	local BrokenList = GetBrokenList(ExecutorName)
	if BrokenList and table.find(BrokenList, Name) then
		AddResult(Name, "❌ " .. Name .. " failed: test has been skipped", false)
		Failed = Failed + 1
		return
	end

	local TargetGlobal = Global[Name]
	if not TargetGlobal then
		AddResult(Name, "❌ " .. Name .. " failed: function is nil", false)
		Failed = Failed + 1
		return
	end

	local Time = 0
	local Finished = false

	task.spawn(function()
		local Success, Result = pcall(Test)
		if not TimedOut then
			if Success then
				local Key = InternalName or Name
				Environment[Key] = TargetGlobal
				AddResult(Name, "✅ " .. Name, true)
				Passed = Passed + 1
			else
				AddResult(Name, "❌ " .. Name .. " failed: " .. tostring(Result), false)
				Failed = Failed + 1
			end
		end
		Finished = true
	end)

	while not Finished do
		Time = Time + 1
		if Time > 100 then
			AddResult(Name, "❌ " .. Name .. " failed: test timed out", false)
			Failed = Failed + 1
			TimedOut = true
			break
		end
		task.wait(0.1)
	end
end

RunTest("getgenv", function()
	assert(typeof(Global.getgenv()) == "table", "Did not return a table")
	Global.getgenv().Example = "Test"
	assert(Example == "Test", "Failed to set a global variable")
	Global.getgenv().Example = nil
end)

RunTest("getrenv", function()
	assert(Environment.getgenv, "getgenv is required to test")
	local Env = Global.getrenv()
	assert(typeof(Env) == "table", "Did not return a table")
	assert(typeof(Env.print) == "function", "Did not return an environment table")
	assert(Global.getrenv ~= Global.getgenv, "getrenv is an alias of getgenv")
	assert(Global.getgenv() ~= Global.getrenv(), "Returned executor environment")
	local Success = pcall(function()
		return Env.loadstring([[return 10]])()
	end)
	assert(Success == false, "Should error when calling loadstring from roblox environment")
end)

RunTest("getgc", function()
	local TestFunction = function()
		return 10
	end
	local TestTable = { Value = 10 }
	local YesTables = Global.getgc(true)
	local NoTables = Global.getgc(false)
	assert(table.find(YesTables, TestTable), "Failed to find a table")
	assert(table.find(YesTables, TestFunction), "Failed to find a function")
	assert(not table.find(NoTables, TestTable), "Should not return a table when called with false")
	assert(table.find(NoTables, TestFunction), "Failed to find a function")
end)

RunTest("identifyexecutor", function()
	assert(typeof(Global.identifyexecutor()) == "string", "Did not return a string")
end)

RunTest("request", function()
	assert(typeof(Global.request) == "function", "request is nil")
end)

RunTest("cloneref", function()
	local TestPart = Instance.new("Part")
	local Clone = Global.cloneref(TestPart)
	assert(typeof(Clone) == "Instance", "Should return an Instance")
	assert(TestPart ~= Clone, "Clone should not be equal to original")
	TestPart.Name = "Test"
	assert(Clone.Name == "Test", "Changing the original did not change the clone")
	TestPart:Destroy()
end)

RunTest("gethui", function()
	local Hui = Global.gethui()
	assert(typeof(Hui) == "Instance", "Should return an instance")
	local ValidClasses = { "ScreenGui", "Folder", "BasePlayerGui", "CoreGui" }
	if not Hui:IsDescendantOf(Services.CoreGui) and Hui.ClassName ~= "CoreGui" or not table.find(ValidClasses, Hui.ClassName) then
		error("Did not return a valid gui container")
	end
end)

RunTest("getcallbackvalue", function()
	local TestBindable = Instance.new("BindableFunction")
	TestBindable.OnInvoke = function(Value)
		return Value * 10
	end
	local Callback = Global.getcallbackvalue(TestBindable, "OnInvoke")
	local Success, Result = pcall(function()
		assert(typeof(Callback) == "function", "Did not return a function")
		assert(Callback(5) == 50, "Did not return the callback value")
	end)
	TestBindable:Destroy()
	assert(Success, Result)
end)

RunTest("getinstances", function()
	local TestPart1 = Instance.new("Part")
	local TestPart2 = Instance.new("Part", Services.Workspace)
	local InstanceList = Global.getinstances()
	local Found1 = table.find(InstanceList, TestPart1)
	local Found2 = table.find(InstanceList, TestPart2)
	TestPart1:Destroy()
	TestPart2:Destroy()
	assert(Found2, "Did not return an instance")
	assert(Found1, "Did not return an instance parented to nil")
end)

RunTest("getnilinstances", function()
	local TestPart1 = Instance.new("Part")
	local TestPart2 = Instance.new("Part", Services.Workspace)
	local InstanceList = Global.getnilinstances()
	local FoundNil = table.find(InstanceList, TestPart1)
	local FoundParented = table.find(InstanceList, TestPart2)
	TestPart1:Destroy()
	TestPart2:Destroy()
	assert(not FoundParented, "Returned an instance not parented to nil")
	assert(FoundNil, "Did not return an instance parented to nil")
end)

RunTest("fireproximityprompt", function()
	local TestPart = Instance.new("Part", Services.Workspace)
	local TestPrompt = Instance.new("ProximityPrompt", TestPart)
	local Fired = false
	local Connection = TestPrompt.Triggered:Connect(function()
		Fired = true
	end)
	Global.fireproximityprompt(TestPrompt)
	local Tries = 0
	while not Fired and Tries < 10 do
		Tries = Tries + 1
		task.wait(0.1)
	end
	Connection:Disconnect()
	TestPart:Destroy()
	assert(Fired == true, "Failed to fire a proximity prompt")
end)

RunTest("fireclickdetector", function()
	local TestPart = Instance.new("Part", Services.Workspace)
	local TestClick = Instance.new("ClickDetector", TestPart)
	local Fired = false
	local Connection = TestClick.MouseClick:Connect(function()
		Fired = true
	end)
	Global.fireclickdetector(TestClick)
	local Tries = 0
	while not Fired and Tries < 10 do
		Tries = Tries + 1
		task.wait(0.1)
	end
	Connection:Disconnect()
	TestPart:Destroy()
	assert(Fired == true, "Failed to fire a click detector")
end)

RunTest("firetouchinterest", function()
	local TestPart1 = Instance.new("Part", Services.Workspace)
	TestPart1.Position = Vector3.new(0, 1000, 0)
	local TestPart2 = Instance.new("Part", Services.Workspace)
	TestPart2.Position = Vector3.new(0, 1000, 0)
	local Fired = false
	local Connection = TestPart1.Touched:Connect(function(Child)
		if Child == TestPart2 then
			Fired = true
		end
	end)
	Global.firetouchinterest(TestPart1, TestPart2, 0)
	task.wait()
	Global.firetouchinterest(TestPart1, TestPart2, 1)
	local Tries = 0
	while not Fired and Tries < 10 do
		Tries = Tries + 1
		task.wait(0.1)
	end
	Connection:Disconnect()
	TestPart1:Destroy()
	TestPart2:Destroy()
	assert(Fired == true, "Failed to fire a touch interest")
end)

RunTest("clonefunction", function()
	local TestFunction = function()
		return 10
	end
	local TestClone = Global.clonefunction(TestFunction)
	assert(TestFunction ~= TestClone, "Returned the original function")
	assert(TestFunction() == TestClone(), "Clone did not return the same as the original")
end)

RunTest("newcclosure", function()
	local TestFunction = function()
		return 10
	end
	local TestC = Global.newcclosure(TestFunction)
	assert(TestFunction ~= TestC, "Returned the original function")
	assert(TestFunction() == TestC(), "Did not return the same value as the original")
	assert(TestC() == 10, "Did not return the correct value")
	assert(debug.info(TestC, "s") == "[C]", "Did not return a C function")
end)

RunTest("hookfunction", function()
	local TestFunction = function()
		return 10
	end
	local TestC = Global.newcclosure(function()
		return 25
	end)
	local TestHook = function()
		return 100
	end
	local Old = Global.hookfunction(TestFunction, TestHook)
	local OldC = Global.hookfunction(TestC, TestHook)
	assert(TestFunction ~= TestHook, "Original and hook are the same function")
	assert(debug.info(TestC, "s") == "[C]", "Hooked C function is no longer in C")
	assert(TestFunction() == 100, "Did not change the return value")
	assert(Old() == 10, "Did not return the original function")
	assert(OldC() == 25, "Did not return the original C function")
end)

RunTest("restorefunction", function()
	assert(Environment.hookfunction, "hookfunction is required to test")
	local TestFunction = function()
		return 10
	end
	local TestHook = function()
		return 100
	end
	Global.hookfunction(TestFunction, TestHook)
	Global.restorefunction(TestFunction)
	assert(TestFunction() == 10, "Failed to unhook a function")
end)

RunTest("isfunctionhooked", function()
	assert(Environment.hookfunction, "hookfunction is required to test")
	assert(Environment.restorefunction, "restorefunction is required to test")
	local TestFunction = function()
		return 10
	end
	local TestHook = function()
		return 100
	end
	Global.hookfunction(TestFunction, TestHook)
	assert(Global.isfunctionhooked(TestFunction) == true, "Did not return true for a hooked function")
	Global.restorefunction(TestFunction)
	assert(Global.isfunctionhooked(TestFunction) == false, "Did not return false for an unhooked function")
end)

RunTest("isexecutorclosure", function()
	assert(Environment.newcclosure, "newcclosure is required to test")
	local TestFunction = function()
		return 10
	end
	local TestC = Global.newcclosure(TestFunction)
	assert(Global.isexecutorclosure(TestFunction) == true, "Did not return true for an executor function")
	assert(Global.isexecutorclosure(Global.newcclosure) == true, "Did not return true for an executor global")
	assert(Global.isexecutorclosure(warn) == false, "Did not return false for a Roblox global")
	assert(Global.isexecutorclosure(TestC) == true, "Did not return true for an executor C function")
end)

RunTest("getnamecallmethod", function()
	pcall(function()
		game:ExampleNamecall()
	end)
	assert(typeof(Global.getnamecallmethod()) == "string", "Did not return a string")
	assert(Global.getnamecallmethod() == "ExampleNamecall", "Did not return the correct method")
end)

RunTest("hookmetamethod", function()
	assert(Environment.getnamecallmethod, "getnamecallmethod is required to test")
	assert(Environment.newcclosure, "newcclosure is required to test")
	local TestTable = setmetatable({}, {
		__index = Global.newcclosure(function()
			return "normal"
		end),
	})
	Global.hookmetamethod(TestTable, "__index", Global.newcclosure(function()
		return "hooked"
	end))
	assert(TestTable.Example == "hooked", "Failed to hook a metamethod")
end)

RunTest("getrawmetatable", function()
	local TestTable = { __metatable = "Locked!" }
	local TestObject = setmetatable({}, TestTable)
	assert(Global.getrawmetatable(TestObject) == TestTable, "Did not return the metatable")
end)

RunTest("setrawmetatable", function()
	assert(Environment.getrawmetatable, "getrawmetatable is required to test")
	local TestTable = { __metatable = "Locked!" }
	local TestObject = setmetatable({}, TestTable)
	Global.setrawmetatable(TestObject, {
		__index = function()
			return "Edited!"
		end,
	})
	assert(TestObject.Example == "Edited!", "Failed to set the metatable")
end)

RunTest("isreadonly", function()
	local TestTable = {}
	local FrozenTable = table.freeze({})
	assert(Global.isreadonly(TestTable) == false, "Did not return false for a writeable table")
	assert(Global.isreadonly(FrozenTable) == true, "Did not return true for a readonly table")
end)

RunTest("setreadonly", function()
	assert(Environment.isreadonly, "isreadonly is required to test")
	local TestTable = { Value = 10 }
	table.freeze(TestTable)
	Global.setreadonly(TestTable, false)
	TestTable.Value = 100
	assert(Global.isreadonly(TestTable) == false, "Failed to set readonly")
end)

RunTest("Drawing.new", function()
	assert(typeof(Global.Drawing.new) == "function", "Drawing.new is not a function")
	local NewShape = Global.Drawing.new("Circle")
	NewShape.Visible = false
	NewShape.Radius = 10
	NewShape.Thickness = 1
	NewShape.Filled = false
	NewShape.NumSides = 10
	NewShape:Remove()
end, "Drawing_New")

RunTest("Drawing.Fonts", function()
	assert(typeof(Global.Drawing.Fonts) == "table", "Drawing.Fonts is not a table")
end, "Drawing_Fonts")

RunTest("writefile", function()
	Global.writefile("Abysall_Test_File", "example")
	assert(Global.isfile("Abysall_Test_File") == true, "Failed to create a file")
	assert(Global.readfile("Abysall_Test_File") == "example", "File does not contain expected data")
end)

RunTest("isfile", function()
	assert(Global.isfile("Abysall_Test_File") == true, "Did not return true for a valid file")
end)

RunTest("readfile", function()
	assert(Global.readfile("Abysall_Test_File") == "example", "Did not return the expected data")
end)

RunTest("appendfile", function()
	Global.appendfile("Abysall_Test_File", "_appended")
	assert(Global.readfile("Abysall_Test_File") == "example_appended", "Failed to append content to a file")
end)

RunTest("loadfile", function()
	Global.writefile("Abysall_Test_Load", [[return 25]])
	assert(Global.loadfile("Abysall_Test_Load")() == 25, "Failed to load and execute a file")
end)

RunTest("delfile", function()
	Global.delfile("Abysall_Test_File")
	Global.delfile("Abysall_Test_Load")
	assert(Global.isfile("Abysall_Test_File") == false, "Failed to delete a file")
end)

RunTest("makefolder", function()
	Global.makefolder("Abysall_Test_Folder")
	assert(Global.isfolder("Abysall_Test_Folder") == true, "Failed to create a folder")
end)

RunTest("delfolder", function()
	Global.delfolder("Abysall_Test_Folder")
	assert(Global.isfolder("Abysall_Test_Folder") == false, "Failed to delete a folder")
end)

RunTest("listfiles", function()
	Global.makefolder("Abysall_ListFiles_Test")
	Global.writefile("Abysall_ListFiles_Test/Test1", "test 1")
	Global.writefile("Abysall_ListFiles_Test/Test2", "test 2")
	local FilesList = Global.listfiles("Abysall_ListFiles_Test")
	local Found1 = false
	local Found2 = false
	assert(#FilesList == 2, "Did not return the correct number of files")
	for _, File in ipairs(FilesList) do
		local Content = Global.readfile(File)
		if Content == "test 1" then
			Found1 = true
		elseif Content == "test 2" then
			Found2 = true
		end
	end
	Global.delfolder("Abysall_ListFiles_Test")
	assert(Found1 == true, "Did not return the first file")
	assert(Found2 == true, "Did not return the second file")
end)

RunTest("getcustomasset", function()
	assert(Environment.writefile, "writefile is required to test")
	local Content = BHUB_PX
	Global.writefile("Abysall_Test_Image", Content)
	local Asset = Global.getcustomasset("Abysall_Test_Image")
	local TestImage = Instance.new("ImageLabel", Services.CoreGui.RobloxGui)
	TestImage.Image = Asset
	local Tries = 0
	while not TestImage.IsLoaded and Tries < 10 do
		Tries = Tries + 1
		task.wait(0.1)
	end
	local IsLoaded = TestImage.IsLoaded
	TestImage:Destroy()
	Global.delfile("Abysall_Test_Image")
	assert(string.find(Asset, "rbxasset://"), "Should return an rbxasset id")
	assert(IsLoaded == true, "Failed to load a PNG image")
end)

RunTest("gethiddenproperty", function()
	local TestPart = Instance.new("Part")
	local Value = Global.gethiddenproperty(TestPart, "NetworkIsSleeping")
	TestPart:Destroy()
	assert(Value == false, "Did not return the correct property value")
end)

RunTest("sethiddenproperty", function()
	assert(Environment.gethiddenproperty, "gethiddenproperty is required to test")
	local TestPart = Instance.new("Part")
	Global.sethiddenproperty(TestPart, "NetworkIsSleeping", true)
	local Value = Global.gethiddenproperty(TestPart, "NetworkIsSleeping")
	TestPart:Destroy()
	assert(Value == true, "Failed to set a hidden property")
end)

RunTest("getthreadidentity", function()
	local Identity = Global.getthreadidentity()
	assert(typeof(Identity) == "number", "Did not return a number")
	assert(Identity > 0, "Returned an invalid identity")
	assert(Identity < 9, "Returned an invalid identity")
end)

RunTest("setthreadidentity", function()
	assert(Environment.getthreadidentity, "getthreadidentity is needed to test")
	local Old = Global.getthreadidentity()
	Global.setthreadidentity(2)
	assert(Services.CoreGui == nil, "Capabilities do not match set identity")
	Global.setthreadidentity(Old)
end)

RunTest("isnetworkowner", function()
	local Test = Instance.new("Part", Services.Workspace)
	local RootPart = Services.Players.LocalPlayer.Character.HumanoidRootPart
	local TestPart

	for _, Part in ipairs(Services.Workspace:GetDescendants()) do
		if Part:IsA("BasePart") and Part.Anchored then
			TestPart = Part
			break
		end
	end

	RootPart.Anchored = true
	local IsOwned = Global.isnetworkowner(RootPart)
	RootPart.Anchored = false

	local IsClientOwned = Global.isnetworkowner(Test)
	local IsNotOwned = TestPart and Global.isnetworkowner(TestPart)
	Test:Destroy()

	assert(TestPart ~= nil, "Skipped, no anchored part to test with")
	assert(IsClientOwned == true, "Did not return true for a client owned part")
	assert(IsNotOwned == false, "Did not return false for a non client owned part")
	assert(IsOwned == true, "Did not return true for a client owned anchored part")
end)

RunTest("firesignal", function()
	local TestEvent = Instance.new("RemoteEvent")
	local Fired = false
	local Value1, Value2, Value3
	local Connection = TestEvent.OnClientEvent:Connect(function(Arg1, Arg2, Arg3)
		Fired = true
		Value1 = Arg1
		Value2 = Arg2
		Value3 = Arg3
	end)
	Global.firesignal(TestEvent.OnClientEvent, "Example", 10, true)
	local Tries = 0
	while not Fired and Tries < 10 do
		Tries = Tries + 1
		task.wait(0.1)
	end
	Connection:Disconnect()
	TestEvent:Destroy()
	assert(Fired == true, "Failed to fire a signal")
	assert(Value1 == "Example", "Fired signal with incorrect data")
	assert(Value2 == 10, "Fired signal with incorrect data")
	assert(Value3 == true, "Fired signal with incorrect data")
end)

RunTest("replicatesignal", function()
	local TestButton = Instance.new("Frame")
	Global.replicatesignal(TestButton.MouseWheelForward, 69, 420)
	local Success = pcall(function()
		Global.replicatesignal(TestButton.MouseWheelForward)
		Global.replicatesignal(TestButton.MouseWheelForward, 69)
	end)
	TestButton:Destroy()
	assert(Success == false, "Did not throw an error with invalid arguments")
end)

RunTest("getconnections", function()
	local Fired = false
	local Connection = game.ChildAdded:Connect(function(Child)
		if Child == "Example" then
			Fired = true
		end
	end)
	for _, Conn in ipairs(getconnections(game.ChildAdded)) do
		Conn:Fire("Example")
	end
	local Tries = 0
	while not Fired and Tries < 10 do
		Tries = Tries + 1
		task.wait(0.1)
	end
	Connection:Disconnect()
	assert(Fired == true, "Failed to fire a connection's signals")
end)

RunTest("require", function()
	local TestScript = Global.require(Services.Players.LocalPlayer.PlayerScripts.PlayerModule)
	assert(typeof(TestScript) == "table", "Did not return a table")
	assert(typeof(TestScript.GetControls) == "function", "Did not return the expected data")
	local Original = TestScript.GetControls
	TestScript.GetControls = function()
		return "test"
	end
	assert(TestScript.GetControls() == "test", "Unable to change module values")
	TestScript.GetControls = Original
	TestScript = nil
end)

return Environment

end)()

local BHUB_ESP = (function()
local Library = {
	Font = Enum.Font.RobotoCondensed,
	Rainbow = false,
	Tracers = false,
	Unloaded = false,
	ShowDistance = false,
	MatchColors = true,
	Arrows = false,
	TextTransparency = 0,
	TracerOrigin = "Bottom",
	FillTransparency = 0.75,
	OutlineTransparency = 0,
	TextOutlineTransparency = 0,
	FadeTime = 0,
	RenderLimit = 240,
	TracerSize = 0.5,
	ArrowRadius = 200,
	TextSize = 20,
	DistanceSizeRatio = 1,
	OutlineColor = Color3.fromRGB(255, 255, 255),
	RainbowColor = Color3.fromRGB(255, 255, 255),

	ElementsEnabled = {},
	Tracers = false,
	Arrows = false,
	TransparencyEnabled = {},
	Highlights = {},
	Labels = {},
	Frames = {},
	Lines = {},
	ArrowsTable = {},
	ColorTable = {},
	TextTable = {},
	ConnectionsTable = {},
	Objects = {},
	TotalObjects = {},
}

local RainbowState = {
	HueSetup = 0,
	Hue = 0,
	Step = 0,
	Color = Color3.new(),
}

local CloneReference = cloneref or function(O) return O end
local Players = CloneReference(game:GetService("Players"))
local CoreGui = getgenv and CloneReference(game:GetService("CoreGui")) or Players.LocalPlayer.PlayerGui
local Workspace = CloneReference(workspace)
local RunService = CloneReference(game:GetService("RunService"))
local TweenService = CloneReference(game:GetService("TweenService"))
local UserInputService = CloneReference(game:GetService("UserInputService"))
local Debris = CloneReference(game:GetService("Debris"))
local LocalPlayer = Players.LocalPlayer

local function GetHiddenUI()
	if gethui then return gethui() end
	local Folder = Instance.new("Folder", CoreGui)
	Folder.Name = ("%032x"):format(math.random(0, 1073741823))
	return Folder
end

function Library:GenerateRandomString()
	local Chars = {}
	local Pool = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local PoolLen = #Pool
	for I = 1, 24 do
		local Idx = math.random(1, PoolLen)
		Chars[I] = Pool:sub(Idx, Idx)
	end
	return table.concat(Chars)
end

local HiddenUI = GetHiddenUI()
local function RefreshHiddenUI()
	if not HiddenUI or not HiddenUI.Parent then
		HiddenUI = GetHiddenUI()
	end
	return HiddenUI
end
local Camera = Workspace.CurrentCamera

local ScreenGui, HighlightsFolder, BillboardsFolder, TracersFrame, ArrowsFrame
local function BuildESPGui()
	ScreenGui = Instance.new("ScreenGui")
	Library.ScreenGui = ScreenGui
	ScreenGui.ResetOnSpawn = false
	ScreenGui.IgnoreGuiInset = true
	ScreenGui.Name = Library:GenerateRandomString()
	ScreenGui.Parent = RefreshHiddenUI()

	HighlightsFolder = Instance.new("Folder")
	HighlightsFolder.Name = Library:GenerateRandomString()
	HighlightsFolder.Parent = ScreenGui

	BillboardsFolder = Instance.new("Folder")
	BillboardsFolder.Name = Library:GenerateRandomString()
	BillboardsFolder.Parent = ScreenGui

	TracersFrame = Instance.new("Frame")
	TracersFrame.Size = UDim2.new(1, 0, 1, 0)
	TracersFrame.BackgroundTransparency = 1
	TracersFrame.Visible = Library.Tracers == true
	TracersFrame.Name = Library:GenerateRandomString()
	TracersFrame.Parent = ScreenGui

	ArrowsFrame = Instance.new("Frame")
	ArrowsFrame.Size = UDim2.new(1, 0, 1, 0)
	ArrowsFrame.BackgroundTransparency = 1
	ArrowsFrame.Visible = Library.Arrows == true
	ArrowsFrame.Name = Library:GenerateRandomString()
	ArrowsFrame.Parent = ScreenGui

	for Object, Hl in pairs(Library.Highlights) do
		if Hl and Hl.Parent == nil then pcall(function() Hl.Parent = HighlightsFolder end) end
	end
	for Object, Fr in pairs(Library.Frames) do
		if Fr and Fr.Parent == nil then pcall(function() Fr.Parent = BillboardsFolder end) end
	end
	for Object, Tr in pairs(Library.Lines) do
		if Tr and Tr.Parent == nil then pcall(function() Tr.Parent = TracersFrame end) end
	end
	for Object, Ar in pairs(Library.ArrowsTable) do
		if Ar and Ar.Parent == nil then pcall(function() Ar.Parent = ArrowsFrame end) end
	end
end
BuildESPGui()

local ArrowTemplate = Instance.new("ImageLabel")
ArrowTemplate.Image = "rbxassetid://16368985219"
ArrowTemplate.Size = UDim2.new(0, 50, 0, 50)
ArrowTemplate.AnchorPoint = Vector2.new(0.5, 0.5)
ArrowTemplate.BackgroundTransparency = 1
ArrowTemplate.ImageTransparency = 1
local ArrowConstraint = Instance.new("UIAspectRatioConstraint")
ArrowConstraint.AspectRatio = 1
ArrowConstraint.Name = Library:GenerateRandomString()
ArrowConstraint.Parent = ArrowTemplate

local TweenInfoQuad = TweenInfo.new(0, Enum.EasingStyle.Quad)
local function MakeTween(Instance_, Props)
	local Info = TweenInfo.new(Library.FadeTime, Enum.EasingStyle.Quad)
	return TweenService:Create(Instance_, Info, Props)
end

local function PlayTween(Instance_, Props)
	MakeTween(Instance_, Props):Play()
end

local function DestroyObjectData(Object)
	local Highlight = Library.Highlights[Object]
	if Highlight then
		Highlight:Destroy()
		Library.Highlights[Object] = nil
	end

	local Frame = Library.Frames[Object]
	if Frame then
		Frame:Destroy()
		Library.Frames[Object] = nil
	end

	local LineData = Library.Lines[Object]
	if LineData then
		if LineData[1] then LineData[1]:Destroy() end
		Library.Lines[Object] = nil
	end

	local Arrow = Library.ArrowsTable[Object]
	if Arrow then
		Arrow:Destroy()
		Library.ArrowsTable[Object] = nil
	end

	local Conns = Library.ConnectionsTable[Object]
	if Conns then
		for _, Conn in ipairs(Conns) do
			Conn:Disconnect()
		end
		Library.ConnectionsTable[Object] = nil
	end

	Library.Labels[Object] = nil
	Library.ColorTable[Object] = nil
	Library.TextTable[Object] = nil
	Library.ElementsEnabled[Object] = nil
	Library.TransparencyEnabled[Object] = nil
	Library.Objects[Object] = nil

	for Idx = #Library.TotalObjects, 1, -1 do
		if Library.TotalObjects[Idx] == Object then
			table.remove(Library.TotalObjects, Idx)
			break
		end
	end
end

function Library:AddESP(Parameters)
	local Object = Parameters.Object
	if Library.ElementsEnabled[Object] == true or Library.Unloaded == true then return end
	if not Object:IsA("BasePart") and not Object:IsA("Model") then return end

	Library.ElementsEnabled[Object] = true
	Library.TransparencyEnabled[Object] = false
	Library.ConnectionsTable[Object] = Library.ConnectionsTable[Object] or {}

	if Library.Highlights[Object] then
		Library.Highlights[Object]:Destroy()
		Library.Highlights[Object] = nil
	end

	local Highlight = Instance.new("Highlight")
	Highlight.FillTransparency = 1
	Highlight.OutlineTransparency = 1
	Highlight.Name = Library:GenerateRandomString()
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	Highlight.Adornee = Object
	Highlight.Parent = HighlightsFolder
	Library.Highlights[Object] = Highlight

	local TextFrame = Instance.new("Frame")
	TextFrame.Visible = false
	TextFrame.Name = Library:GenerateRandomString()
	TextFrame.Size = UDim2.fromScale(1, 1)
	TextFrame.BackgroundTransparency = 1
	TextFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	TextFrame.Parent = BillboardsFolder

	local TextLabel = Instance.new("TextLabel")
	TextLabel.Name = Library:GenerateRandomString()
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = Parameters.Text
	TextLabel.TextTransparency = 1
	TextLabel.TextStrokeTransparency = Library.TextOutlineTransparency
	TextLabel.Size = UDim2.new(1, 0, 1, 0)
	TextLabel.Font = Library.Font
	TextLabel.TextSize = Library.TextSize
	TextLabel.RichText = true
	TextLabel.TextColor3 = Parameters.Color
	TextLabel.Parent = TextFrame

	Library.Frames[Object] = TextFrame
	Library.Labels[Object] = TextLabel
	Library.ColorTable[Object] = Parameters.Color
	Library.TextTable[Object] = Parameters.Text
	Library.Objects[Object] = Object
	table.insert(Library.TotalObjects, Object)

	PlayTween(Highlight, { FillTransparency = Library.FillTransparency })
	PlayTween(Highlight, { OutlineTransparency = Library.OutlineTransparency })

	local TextFadeIn = MakeTween(TextLabel, { TextTransparency = Library.TextTransparency })
	TextFadeIn.Completed:Once(function()
		Library.TransparencyEnabled[Object] = true
	end)
	TextFadeIn:Play()
	PlayTween(TextLabel, { TextStrokeTransparency = Library.TextOutlineTransparency })

	local LineFrame = Instance.new("Frame")
	LineFrame.Size = UDim2.new(0, 0, 0, 0)
	LineFrame.BackgroundTransparency = 1
	LineFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	LineFrame.Name = Library:GenerateRandomString()
	LineFrame.Parent = TracersFrame

	local Stroke = Instance.new("UIStroke")
	Stroke.Thickness = Library.TracerSize
	Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	Stroke.Transparency = 1
	Stroke.Name = Library:GenerateRandomString()
	Stroke.Parent = LineFrame

	PlayTween(LineFrame, { BackgroundTransparency = 0 })
	PlayTween(Stroke, { Transparency = 0 })
	Library.Lines[Object] = { LineFrame, Stroke }

	task.spawn(function()
		local Last = 0
		local MinInterval = 1 / Library.RenderLimit

		local function Render()
			if not Object or not Object:IsDescendantOf(game) then
				Library:RemoveESP(Object)
				return
			end

			local FreshCam = Workspace.CurrentCamera
			if FreshCam then Camera = FreshCam end
			if not Camera then return end

			if not (ScreenGui and ScreenGui.Parent) then
				pcall(BuildESPGui)
				if not (ScreenGui and ScreenGui.Parent) then return end
			end

			local ObjectPos = Object:GetPivot().Position
			local ScreenPoint, OnScreen = Camera:WorldToViewportPoint(ObjectPos)

			local Frame = Library.Frames[Object]
			local Label = Library.Labels[Object]
			local CachedHighlight = Library.Highlights[Object]
			local LineData = Library.Lines[Object]

			if LineData and LineData[1] then
				LineData[1].Visible = OnScreen
			end

			if Frame then
				Frame.Visible = OnScreen
				if OnScreen then
					Frame.Position = UDim2.new(0, ScreenPoint.X, 0, ScreenPoint.Y)
				end
			end

			if not OnScreen then
				if CachedHighlight then
					CachedHighlight:Destroy()
					Library.Highlights[Object] = nil
					CachedHighlight = nil
				end
			elseif Library.ElementsEnabled[Object] == true and not CachedHighlight then
				CachedHighlight = Instance.new("Highlight")
				CachedHighlight.FillTransparency = 1
				CachedHighlight.OutlineTransparency = 1
				CachedHighlight.Name = Library:GenerateRandomString()
				CachedHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				CachedHighlight.Adornee = Object
				CachedHighlight.Parent = HighlightsFolder
				Library.Highlights[Object] = CachedHighlight
			end

			local ActiveColor = Library.Rainbow and RainbowState.Color or Library.ColorTable[Object] or Color3.fromRGB(255, 255, 255)

			if Label then
				Label.TextColor3 = ActiveColor
			end

			if CachedHighlight then
				local Distance = math.floor((Camera.CFrame.Position - ObjectPos).Magnitude)
				local DistanceText = Library.ShowDistance
					and ("\n" .. '<font size="' .. math.round(Library.TextSize * Library.DistanceSizeRatio) .. '">[' .. Distance .. ']</font>')
					or ""
				if Label then
					Label.Text = tostring(Library.TextTable[Object] or "") .. DistanceText
				end

				CachedHighlight.Enabled = true
				CachedHighlight.FillColor = ActiveColor
				CachedHighlight.OutlineColor = Library.MatchColors and ActiveColor or Library.OutlineColor

				if Library.TransparencyEnabled[Object] == true then
					CachedHighlight.FillTransparency = Library.FillTransparency
					CachedHighlight.OutlineTransparency = Library.OutlineTransparency
					if Label then
						Label.TextTransparency = Library.TextTransparency
						Label.TextStrokeTransparency = Library.TextOutlineTransparency
					end
				end
			end

			if LineData and CachedHighlight and Library.Tracers == true and OnScreen then
				local ScreenSize = Camera.ViewportSize
				local Origin

				if Library.TracerOrigin == "Center" then
					Origin = Vector2.new(ScreenSize.X / 2, ScreenSize.Y / 2)
				elseif Library.TracerOrigin == "Top" then
					Origin = Vector2.new(ScreenSize.X / 2, 0)
				elseif Library.TracerOrigin == "Mouse" then
					local MouseLoc = UserInputService:GetMouseLocation()
					Origin = Vector2.new(LocalPlayer:GetMouse().X, MouseLoc.Y)
				else
					Origin = Vector2.new(ScreenSize.X / 2, ScreenSize.Y)
				end

				local Destination = Vector2.new(ScreenPoint.X, ScreenPoint.Y)
				local MidPoint = (Origin + Destination) / 2
				local Rotation = math.deg(math.atan2(Destination.Y - Origin.Y, Destination.X - Origin.X))
				local Length = (Origin - Destination).Magnitude
				local LF = LineData[1]
				local SK = LineData[2]

				LF.Position = UDim2.new(0, MidPoint.X, 0, MidPoint.Y)
				LF.Size = UDim2.new(0, Length, 0, 1)
				LF.Rotation = Rotation
				LF.BackgroundColor3 = ActiveColor
				LF.BorderSizePixel = 0
				LF.Visible = true
				SK.Color = ActiveColor
				SK.Thickness = Library.TracerSize
			end

			if Library.Arrows == true then
				local Arrow = Library.ArrowsTable[Object]
				if Arrow == nil and Library.ElementsEnabled[Object] == true then
					Arrow = ArrowTemplate:Clone()
					Arrow.Name = Library:GenerateRandomString()
					Arrow:FindFirstChild(ArrowConstraint.Name)
					Arrow.Parent = ArrowsFrame
					Library.ArrowsTable[Object] = Arrow
					PlayTween(Arrow, { ImageTransparency = 0 })
				elseif Arrow and Library.ElementsEnabled[Object] == true then
					if OnScreen and ScreenPoint.Z > 0 then
						Arrow.Visible = false
					else
						local ScreenSize = Camera.ViewportSize
						local ScreenCenter = Vector2.new(ScreenSize.X / 2, ScreenSize.Y / 2)
						local ToObj = (ObjectPos - Camera.CFrame.Position).Unit
						local Dir = Vector2.new(ScreenPoint.X, ScreenPoint.Y) - ScreenCenter
						if Camera.CFrame.LookVector:Dot(ToObj) < 0 then
							Dir = -Dir
						end
						local Angle = math.atan2(Dir.Y, Dir.X)
						local Radius = math.min(ScreenSize.X, ScreenSize.Y) / 2 - (400 - Library.ArrowRadius)
						local ArrowPos = ScreenCenter + Dir.Unit * Radius

						Arrow.Position = UDim2.new(0, ArrowPos.X, 0, ArrowPos.Y)
						Arrow.Rotation = math.deg(Angle) - 90
						Arrow.Visible = true
						Arrow.ImageColor3 = Library.Rainbow and Library.RainbowColor or Library.ColorTable[Object]
					end
				end
			end
		end

		local Connection
		Connection = RunService.Heartbeat:Connect(function(Delta)
			Last = Last + Delta
			if Last >= 1 / Library.RenderLimit then
				Last = 0
				if Library.ElementsEnabled[Object] ~= true then
					Connection:Disconnect()
					return
				end
				pcall(Render)
			end
		end)
		table.insert(Library.ConnectionsTable[Object], Connection)
	end)
end

function Library:RemoveESP(Object)
	if Library.Unloaded == true or Library.ElementsEnabled[Object] ~= true then return end
	Library.ElementsEnabled[Object] = false
	Library.TransparencyEnabled[Object] = false

	local Label = Library.Labels[Object]
	if Label then
		PlayTween(Label, { TextTransparency = 1 })
	end

	local LineData = Library.Lines[Object]
	if LineData then
		if LineData[1] then PlayTween(LineData[1], { BackgroundTransparency = 1 }) end
		if LineData[2] then PlayTween(LineData[2], { Transparency = 1 }) end
	end

	local Highlight = Library.Highlights[Object]
	if Highlight then
		PlayTween(Highlight, { FillTransparency = 1 })
		PlayTween(Highlight, { OutlineTransparency = 1 })
	end

	local Arrow = Library.ArrowsTable[Object]
	if Arrow then
		PlayTween(Arrow, { ImageTransparency = 1 })
	end

	local FadeTime = Library.FadeTime

	if not Object.Parent then
		task.delay(FadeTime + 0.05, function()
			if Library.ElementsEnabled[Object] == false then
				DestroyObjectData(Object)
			end
		end)
	else
		task.delay(FadeTime + 0.05, function()
			if Library.ElementsEnabled[Object] == false then
				DestroyObjectData(Object)
			else
				local ReHighlight = Library.Highlights[Object]
				if ReHighlight then
					PlayTween(ReHighlight, { FillTransparency = Library.FillTransparency })
					PlayTween(ReHighlight, { OutlineTransparency = Library.OutlineTransparency })
				end
			end
		end)
	end
end

function Library:UpdateObjectText(Object, Text)
	if Library.TextTable[Object] ~= nil then
		Library.TextTable[Object] = Text
	end
end

function Library:UpdateObjectColor(Object, Color)
	Library.ColorTable[Object] = Color
	if Library.Labels[Object] and Library.Rainbow ~= true then
		Library.Labels[Object].TextColor3 = Color
	end
end

function Library:SetColorTable(Name, Color)
	Library.ColorTable[Name] = Color
end

function Library:SetFadeTime(Number)
	Library.FadeTime = Number
end

function Library:SetRenderLimit(Number)
	Library.RenderLimit = Number
end

function Library:SetTextTransparency(Number)
	Library.TextTransparency = Number
	for _, Label in pairs(Library.Labels) do
		Label.TextTransparency = Number
	end
end

function Library:SetFillTransparency(Number)
	Library.FillTransparency = Number
	for _, Highlight in pairs(Library.Highlights) do
		if Highlight:IsA("Highlight") then
			Highlight.FillTransparency = Number
		end
	end
end

function Library:SetOutlineTransparency(Number)
	Library.OutlineTransparency = Number
	for _, Highlight in pairs(Library.Highlights) do
		if Highlight:IsA("Highlight") then
			Highlight.OutlineTransparency = Number
		end
	end
end

function Library:SetTextSize(Number)
	Library.TextSize = Number
	for _, Label in pairs(Library.Labels) do
		Label.TextSize = Number
	end
end

function Library:SetTextOutlineTransparency(Number)
	Library.TextOutlineTransparency = Number
	for _, Label in pairs(Library.Labels) do
		Label.TextStrokeTransparency = Number
	end
end

function Library:SetFont(Font)
	Library.Font = Font
	for _, Label in pairs(Library.Labels) do
		Label.Font = Font
	end
end

function Library:SetOutlineColor(Color)
	Library.OutlineColor = Color
end

function Library:SetRainbow(Value)
	Library.Rainbow = Value
end

function Library:SetShowDistance(Value)
	Library.ShowDistance = Value
end

function Library:SetMatchColors(Value)
	Library.MatchColors = Value
end

function Library:SetTracers(Value)
	Library.Tracers = Value
	TracersFrame.Visible = Value
end

function Library:SetArrows(Value)
	Library.Arrows = Value
	ArrowsFrame.Visible = Value
end

function Library:SetArrowRadius(Value)
	Library.ArrowRadius = Value
end

function Library:SetTracerOrigin(Value)
	Library.TracerOrigin = Value
end

function Library:SetDistanceSizeRatio(Value)
	Library.DistanceSizeRatio = Value
end

function Library:SetTracerSize(Value)
	Library.TracerSize = 0.5 * Value
end

function Library:Unload()
	if Library.Unloaded then return end
	Library.Unloaded = true
	for _, Object in pairs(Library.Objects) do
		Library:RemoveESP(Object)
	end
	for _, Conns in pairs(Library.ConnectionsTable) do
		for _, Conn in ipairs(Conns) do
			Conn:Disconnect()
		end
	end
	RainbowConnection:Disconnect()
	CameraConnection:Disconnect()
	ScreenGui.Enabled = false
end

RainbowConnection = RunService.RenderStepped:Connect(function(Delta)
	if not Library.Unloaded and (not ScreenGui or not ScreenGui.Parent) then
		local ok, err = pcall(BuildESPGui)
		if not ok then warn("[BHUB] ESP rebuild failed: " .. tostring(err)) end
	end
	RainbowState.Step = RainbowState.Step + Delta
	if RainbowState.Step >= (1 / 60) then
		RainbowState.Step = 0
		RainbowState.HueSetup = RainbowState.HueSetup + (1 / 400)
		if RainbowState.HueSetup > 1 then RainbowState.HueSetup = 0 end
		RainbowState.Hue = RainbowState.HueSetup
		RainbowState.Color = Color3.fromHSV(RainbowState.Hue, 0.8, 1)
		Library.RainbowColor = RainbowState.Color
	end
end)

CameraConnection = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	Camera = Workspace.CurrentCamera
end)

if getgenv then
	getgenv().ESPLibrary = Library
end

return Library

end)()

local BHUB_STX = (function()

local GUI = game:GetService("CoreGui"):FindFirstChild("STX_Nofitication")
if not GUI then
    local STX_Nofitication = Instance.new("ScreenGui")
    local STX_NofiticationUIListLayout = Instance.new("UIListLayout")
    STX_Nofitication.Name = "STX_Nofitication"
    STX_Nofitication.Parent = game.CoreGui
    STX_Nofitication.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    STX_Nofitication.ResetOnSpawn = false
    
    STX_NofiticationUIListLayout.Name = "STX_NofiticationUIListLayout"
    STX_NofiticationUIListLayout.Parent = STX_Nofitication
    STX_NofiticationUIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    STX_NofiticationUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    STX_NofiticationUIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
else
end

local Nofitication = {}

local GUI = game:GetService("CoreGui"):FindFirstChild("STX_Nofitication")
function Nofitication:Notify(nofdebug, middledebug, all)
    local SelectedType = string.lower(tostring(middledebug.Type))
    local ambientShadow = Instance.new("ImageLabel")
    local Window = Instance.new("Frame")
    local Outline_A = Instance.new("Frame")
    local WindowTitle = Instance.new("TextLabel")
    local WindowDescription = Instance.new("TextLabel")
    
    ambientShadow.Name = "ambientShadow"
    ambientShadow.Parent = GUI
    ambientShadow.AnchorPoint = Vector2.new(0.5, 0.5)
    ambientShadow.BackgroundTransparency = 1.000
    ambientShadow.BorderSizePixel = 0
    ambientShadow.Position = UDim2.new(0.91525954, 0, 0.936809778, 0)
    ambientShadow.Size = UDim2.new(0, 0, 0, 0)
    ambientShadow.Image = "rbxassetid://1316045217"
    ambientShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    ambientShadow.ImageTransparency = 0.400
    ambientShadow.ScaleType = Enum.ScaleType.Slice
    ambientShadow.SliceCenter = Rect.new(10, 10, 118, 118)
    
    Window.Name = "Window"
    Window.Parent = ambientShadow
    Window.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Window.BorderSizePixel = 0
    Window.Position = UDim2.new(0, 5, 0, 5)
    Window.Size = UDim2.new(0, 230, 0, 80)
    Window.ZIndex = 2
    
    Outline_A.Name = "Outline_A"
    Outline_A.Parent = Window
    Outline_A.BackgroundColor3 = middledebug.OutlineColor
    Outline_A.BorderSizePixel = 0
    Outline_A.Position = UDim2.new(0, 0, 0, 25)
    Outline_A.Size = UDim2.new(0, 230, 0, 2)
    Outline_A.ZIndex = 5
    
    WindowTitle.Name = "WindowTitle"
    WindowTitle.Parent = Window
    WindowTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    WindowTitle.BackgroundTransparency = 1.000
    WindowTitle.BorderColor3 = Color3.fromRGB(27, 42, 53)
    WindowTitle.BorderSizePixel = 0
    WindowTitle.Position = UDim2.new(0, 8, 0, 2)
    WindowTitle.Size = UDim2.new(0, 222, 0, 22)
    WindowTitle.ZIndex = 4
    WindowTitle.Font = Enum.Font.GothamSemibold
    WindowTitle.Text = nofdebug.Title
    WindowTitle.TextColor3 = Color3.fromRGB(220, 220, 220)
    WindowTitle.TextSize = 12.000
    WindowTitle.TextXAlignment = Enum.TextXAlignment.Left
    
    WindowDescription.Name = "WindowDescription"
    WindowDescription.Parent = Window
    WindowDescription.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    WindowDescription.BackgroundTransparency = 1.000
    WindowDescription.BorderColor3 = Color3.fromRGB(27, 42, 53)
    WindowDescription.BorderSizePixel = 0
    WindowDescription.Position = UDim2.new(0, 8, 0, 34)
    WindowDescription.Size = UDim2.new(0, 216, 0, 40)
    WindowDescription.ZIndex = 4
    WindowDescription.Font = Enum.Font.GothamSemibold
    WindowDescription.Text = nofdebug.Description
    WindowDescription.TextColor3 = Color3.fromRGB(180, 180, 180)
    WindowDescription.TextSize = 12.000
    WindowDescription.TextWrapped = true
    WindowDescription.TextXAlignment = Enum.TextXAlignment.Left
    WindowDescription.TextYAlignment = Enum.TextYAlignment.Top

    if SelectedType == "default" then
        local function ORBHB_fake_script()
            local script = Instance.new('LocalScript', ambientShadow)
        
            ambientShadow:TweenSize(UDim2.new(0, 240, 0, 90), "Out", "Linear", 0.2)
            Window.Size = UDim2.new(0, 230, 0, 80)
            if typeof(middledebug.Time) == "Instance" then
                middledebug.Time.Destroying:Wait()
            else
                Outline_A:TweenSize(UDim2.new(0, 0, 0, 2), "Out", "Linear", middledebug.Time)
                wait(middledebug.Time)
            end
        
            ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
            
            wait(0.2)
            ambientShadow:Destroy()
        end
        coroutine.wrap(ORBHB_fake_script)()
    elseif SelectedType == "image" then
        ambientShadow:TweenSize(UDim2.new(0, 240, 0, 90), "Out", "Linear", 0.2)
        Window.Size = UDim2.new(0, 230, 0, 80)
        WindowTitle.Position = UDim2.new(0, 24, 0, 2)
        local ImageButton = Instance.new("ImageButton")
        ImageButton.Parent = Window
        ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ImageButton.BackgroundTransparency = 1.000
        ImageButton.BorderSizePixel = 0
        ImageButton.Position = UDim2.new(0, 4, 0, 4)
        ImageButton.Size = UDim2.new(0, 18, 0, 18)
        ImageButton.ZIndex = 5
        ImageButton.AutoButtonColor = false
        ImageButton.Image = all.Image
        ImageButton.ImageColor3 = all.ImageColor

        local function ORBHB_fake_script()
            local script = Instance.new('LocalScript', ambientShadow)

            if typeof(middledebug.Time) == "Instance" then
                middledebug.Time.Destroying:Wait()
            else
                Outline_A:TweenSize(UDim2.new(0, 0, 0, 2), "Out", "Linear", middledebug.Time)
                wait(middledebug.Time)
            end
        
            ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
            
            wait(0.2)
            ambientShadow:Destroy()
        end
        coroutine.wrap(ORBHB_fake_script)()
    elseif SelectedType == "option" then
        ambientShadow:TweenSize(UDim2.new(0, 240, 0, 110), "Out", "Linear", 0.2)
        Window.Size = UDim2.new(0, 230, 0, 100)
        local Uncheck = Instance.new("ImageButton")
        local Check = Instance.new("ImageButton")
        
        Uncheck.Name = "Uncheck"
        Uncheck.Parent = Window
        Uncheck.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Uncheck.BackgroundTransparency = 1.000
        Uncheck.BorderSizePixel = 0
        Uncheck.Position = UDim2.new(0, 7, 0, 76)
        Uncheck.Size = UDim2.new(0, 18, 0, 18)
        Uncheck.ZIndex = 5
        Uncheck.AutoButtonColor = false
        Uncheck.Image = "http://www.roblox.com/asset/?id=6031094678"
        Uncheck.ImageColor3 = Color3.fromRGB(255, 84, 84)
        
        Check.Name = "Check"
        Check.Parent = Window
        Check.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Check.BackgroundTransparency = 1.000
        Check.BorderSizePixel = 0
        Check.Position = UDim2.new(0, 28, 0, 76)
        Check.Size = UDim2.new(0, 18, 0, 18)
        Check.ZIndex = 5
        Check.AutoButtonColor = false
        Check.Image = "http://www.roblox.com/asset/?id=6031094667"
        Check.ImageColor3 = Color3.fromRGB(83, 230, 50)

        local function ORBHB_fake_script()
            local script = Instance.new('LocalScript', ambientShadow)
        
            local Stilthere = true
            local function Unchecked()
                pcall(function()
                    all.Callback(false)
                end)
                ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
                
                wait(0.2)
                ambientShadow:Destroy()
                Stilthere = false
            end
            local function Checked()
                pcall(function()
                    all.Callback(true)
                end)
                ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
                
                wait(0.2)
                ambientShadow:Destroy()
                Stilthere = false
            end
            Uncheck.MouseButton1Click:Connect(Unchecked)
            Check.MouseButton1Click:Connect(Checked)
            
            Outline_A:TweenSize(UDim2.new(0, 0, 0, 2), "Out", "Linear", middledebug.Time)
    
            wait(middledebug.Time)

            if Stilthere == true then
        
                ambientShadow:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Linear", 0.2)
                
                wait(0.2)
                ambientShadow:Destroy()
            end
        end
        coroutine.wrap(ORBHB_fake_script)()
    end
end

return Nofitication

end)()

local BHUB_VERITY_SRC = [==[loadstring(game:HttpGet("https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/VerityFarm.lua"))()]==]

local BHUB_DEATHFARM_SRC = [==[loadstring(game:HttpGet("https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/DeathFarm.lua"))()]==]

local function BHUB_FATAL(err)
	err = tostring(err)
	warn("[BHUB] FATAL: " .. err)
	pcall(function() if type(setclipboard) == "function" then setclipboard(err) end end)
	pcall(function()
		local parent = nil
		pcall(function() if type(gethui) == "function" then parent = gethui() end end)
		if not parent then pcall(function() parent = game:GetService("CoreGui") end) end
		if not parent then parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui", 9e9) end
		local gui = Instance.new("ScreenGui")
		gui.Name = "BHUB_Error"
		gui.ResetOnSpawn = false
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(0, 460, 0, 220)
		frame.Position = UDim2.new(0.5, -230, 0.5, -110)
		frame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
		frame.BorderSizePixel = 0
		frame.Active = true
		frame.Draggable = true
		frame.Parent = gui
		local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 10) corner.Parent = frame
		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -20, 0, 30)
		title.Position = UDim2.new(0, 10, 0, 6)
		title.BackgroundTransparency = 1
		title.TextColor3 = Color3.fromRGB(255, 80, 80)
		title.Font = Enum.Font.GothamBold
		title.TextSize = 15
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Text = "BHUB: ошибка загрузки — текст скопирован, кинь разрабу"
		title.Parent = frame
		local box = Instance.new("TextBox")
		box.Size = UDim2.new(1, -20, 1, -52)
		box.Position = UDim2.new(0, 10, 0, 40)
		box.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
		box.TextColor3 = Color3.fromRGB(220, 220, 220)
		box.Font = Enum.Font.Code
		box.TextSize = 12
		box.TextXAlignment = Enum.TextXAlignment.Left
		box.TextYAlignment = Enum.TextYAlignment.Top
		box.MultiLine = true
		box.ClearTextOnFocus = false
		box.TextEditable = true
		box.Text = err
		box.Parent = frame
		local corner2 = Instance.new("UICorner") corner2.CornerRadius = UDim.new(0, 8) corner2.Parent = box
		gui.Parent = parent
	end)
end
getgenv().BHUB_FATAL = BHUB_FATAL
local function BHubInterface()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UIS = game:GetService("UserInputService")
    local TS = game:GetService("TweenService")
    local HttpService = game:GetService("HttpService")
    local LP = Players.LocalPlayer

    pcall(function()
        local G = (type(getgenv) == "function" and getgenv()) or _G
        if G.BHUBDOORS_UNLOAD then pcall(G.BHUBDOORS_UNLOAD) end
        G.BHUBDOORS_UNLOAD = nil
    end)

    local IS_MOBILE = false
    pcall(function() IS_MOBILE = UIS.TouchEnabled and (not UIS.KeyboardEnabled or not UIS.MouseEnabled) end)

    local HUB_TITLE = "BHUB DOORS"
    local TAG_LINE_1 = "BEST FREE DOORS SCRIPT"
    local TAG_LINE_2 = "BALTIKA HUB DOORS"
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

    local CONFIG_PATH = "BHUB rework/Games/Doors/BHUBDOORS.json"
    pcall(function()
        if type(makefolder) == "function" and type(isfolder) == "function" then
            if not isfolder("BHUB rework") then makefolder("BHUB rework") end
            if not isfolder("BHUB rework/Games") then makefolder("BHUB rework/Games") end
            if not isfolder("BHUB rework/Games/Doors") then makefolder("BHUB rework/Games/Doors") end
        end
    end)

    local SavedData = {}
    pcall(function()
        if type(isfile) == "function" and isfile(CONFIG_PATH) then
            local d = HttpService:JSONDecode(readfile(CONFIG_PATH))
            if type(d) == "table" then SavedData = d end
        end
    end)

    local BG_IMAGES = {
        ["new_yearPng1.jpg"] = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/new_yearPng1.jpg",
        ["new_yearPng2.jpg"] = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/new_yearPng2.jpg",
        ["new_yearPng3.jpg"] = "https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/new_yearPng3.jpg",
    }

    local UISet = {
        themeName = "WHITE",
        bgI = 0.58,
        guiScale = 1,
        noIntro = false,
        headTag = true,
        locked = false,
        bgName = "new_yearPng1.jpg",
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

    local LANG_RU = {
        ["Aggression "] = "Агрессия ", ["Ambient"] = "Фон", ["Anchor ["] = "Якорь [",
        ["Anti Closet Trash"] = "Анти мусор в шкафу", ["Anti Noise"] = "Анти шум", ["Anti Ransom"] = "Анти выкуп",
        ["Anticheat Bypass"] = "Обход античита", ["Appearance"] = "Внешний вид", ["Archives"] = "Архивы",
        ["Arrow Radius"] = "Радиус стрелок", ["Audio"] = "Звук", ["Auto"] = "Авто",
        ["Auto Breaker Box"] = "Авто щиток", ["Auto Breaker Room"] = "Авто комната щитка", ["Auto Closet"] = "Авто шкаф",
        ["Auto Complete Cringle"] = "Авто Cringle", ["Auto Complete Dam Seek"] = "Авто дамба (Сик)",
        ["Auto Heartbeat Minigame"] = "Авто сердцебиение", ["Auto Hotel"] = "Авто Отель",
        ["Auto Interact"] = "Авто взаимодействие", ["Auto Join Elevator"] = "Авто вход в лифт",
        ["Auto Library"] = "Авто библиотека", ["Auto Rooms"] = "Авто Комнаты",
        ["Auto Solve Anchors"] = "Авто якоря", ["Auto Steer Minecart"] = "Авто вагонетка",
        ["Auto Tp Next Door"] = "Авто ТП к след. двери", ["Auto Unlock Padlock"] = "Авто взлом замка",
        ["Automation"] = "Автоматизация", ["BG Intensity"] = "Яркость фона",
        ["Battle Mode"] = "Боевой режим", ["Bramble"] = "Брамбл",
        ["Bring Dropped Candy"] = "Принести выпавшие конфеты", ["Bring Dropped Items"] = "Принести выпавшие предметы",
        ["Bug Out Creak (Requires ≥5 Cart)"] = "Выбить Крика (нужно ≥5 тележек)",
        ["Bypass"] = "Обход", ["Bypass / Solve"] = "Обход / Решение", ["Bypass Alma"] = "Обход Альмы",
        ["Bypass Banana"] = "Обход банана", ["Bypass Drones"] = "Обход дронов", ["Bypass Dupe"] = "Обход Дюпа",
        ["Bypass Electric Water"] = "Обход электро-воды", ["Bypass Eyes"] = "Обход Глаз",
        ["Bypass Giggle"] = "Обход Гиггла", ["Bypass Gloombat Eggs"] = "Обход яиц Глумбата",
        ["Bypass Jeff"] = "Обход Джеффа", ["Bypass Killbricks"] = "Обход киллбриков",
        ["Bypass Lookman"] = "Обход Лукмана", ["Bypass Scribbles"] = "Обход Скрибблс",
        ["Bypass Seek Obstructions"] = "Обход препятствий Сика", ["Bypass Seeking Wall"] = "Обход стены Сика",
        ["Bypass Snare"] = "Обход Снейра", ["Bypass Vacuum"] = "Обход вакуума", ["Bypasses"] = "Обходы",
        ["Camera"] = "Камера", ["Camera / Effects"] = "Камера / Эффекты", ["Candy Farm"] = "Фарм конфет",
        ["Candy Magic"] = "Магия конфет", ["Cellar"] = "Погреб", ["Character"] = "Персонаж",
        ["Chests"] = "Сундуки", ["Completion"] = "Прохождение", ["Config"] = "Конфиг",
        ["Copy Death Farm Loadstring"] = "Копировать фарм смертей", ["Copy Discord"] = "Копировать Discord",
        ["Copy Discord  "] = "Копировать Discord  ",
        ["Correct Box ESP/Auto Interact"] = "ESP верного ящика/авто",
        ["Creak Aggression Meter"] = "Шкала агрессии Крика", ["Crouch Distance"] = "Дистанция красться",
        ["Crouch Spoof"] = "Подмена приседа", ["Currency"] = "Валюта", ["Custom FOV"] = "Свой FOV",
        ["Custom Fov"] = "Свой FOV", ["Cycle Achievements"] = "Прокрутка достижений", ["Cycle Delay"] = "Задержка цикла",
        ["Death"] = "Смерть", ["Debug"] = "Отладка", ["Delete Crushers"] = "Удалить дробилки",
        ["Delete Figure"] = "Удалить Фигуру", ["Delete Seek Trigger"] = "Удалить триггер Сика",
        ["Died to BHUB"] = "Умер от BHUB", ["Died to Verity"] = "Умер от Verity",
        ["Disable Crushers"] = "Отключить дробилки", ["Disable Entity Jumpscares"] = "Отключить скримеры энтити",
        ["Disable Firedamp Effect"] = "Отключить эффект газа", ["Disable Glitch Jumpscare"] = "Отключить скример Глитча",
        ["Disable Hide Vignette"] = "Отключить виньетку Хайда", ["Disable Idle Kick"] = "Отключить кик за АФК",
        ["Disable Timothy Jumpscare"] = "Отключить скример Тимоти", ["Disable Void Jumpscare"] = "Отключить скример Войда",
        ["Distance"] = "Дистанция", ["Door "] = "Дверь ", ["Door Key"] = "Ключ от двери",
        ["Door Reach"] = "Досягаемость дверей", ["Doors"] = "Двери", ["Dupe"] = "Дюп",
        ["ESP Settings"] = "Настройки ESP", ["Effects"] = "Эффекты", ["Electrical Key"] = "Электро ключ",
        ["Enable Arrows"] = "Включить стрелки", ["Enable Interval"] = "Включить интервал",
        ["Enable Jumping"] = "Включить прыжки", ["Enable Sliding"] = "Включить скольжение",
        ["Enable Speed Boost"] = "Включить ускорение", ["Enable Tracers"] = "Включить трасеры",
        ["Entities"] = "Энтити", ["Entities / Settings / Entity Nodes"] = "Энтити / Настройки / Ноды",
        ["Entity List"] = "Список энтити", ["Exit Closet"] = "Выход из шкафа", ["Experimental"] = "Экспериментально",
        ["Exploits"] = "Эксплойты", ["Exploits / Anti"] = "Эксплойты / Анти",
        ["Exploits / Anti / Misc"] = "Эксплойты / Анти / Разное", ["Eyestalk Path"] = "Путь айстока",
        ["Fade Time"] = "Время затухания", ["Farming"] = "Фарм",
        ["Features highlighted in red are risky / dont work in the current floor."] = "Красное — рискованно / не работает на этом этаже.",
        ["Features highlighted in red are risky."] = "Красным выделены рискованные функции.",
        ["Field of View"] = "Поле зрения", ["Figure"] = "Фигура", ["Figure Godmode"] = "Годмод от Фигуры",
        ["Fih Tank"] = "Аквариум", ["Fill Transparency"] = "Прозрачность заливки", ["Fire Alarm"] = "Пожарная тревога",
        ["Floors"] = "Этажи", ["Fly"] = "Полёт", ["Fly Speed"] = "Скорость полёта",
        ["Forget Me Not Skipper"] = "Скип Forget Me Not", ["Fuse Breaker"] = "Предохранитель",
        ["GUI Size"] = "Размер GUI", ["Garage Door"] = "Гаражная дверь", ["Gate Button"] = "Кнопка ворот",
        ["Gate Lever"] = "Рычаг ворот", ["General"] = "Главная", ["Generator"] = "Генератор",
        ["Generator Fuse"] = "Предохранитель генератора", ["Get Current Floor"] = "Текущий этаж",
        ["Get Current Room"] = "Текущая комната", ["Giggle"] = "Гиггл", ["Gloombat Eggs"] = "Яйца Глумбата",
        ["Gold Pile ["] = "Золото [", ["Green Herb"] = "Зелёная трава", ["Groundskeeper"] = "Смотритель",
        ["Grumble"] = "Грамбл", ["Guess Library Code"] = "Угадать код библиотеки", ["Halloween"] = "Хэллоуин",
        ["Height"] = "Высота", ["Hiding Spots"] = "Укрытия", ["Hint Book"] = "Книга-подсказка",
        ["Hint Paper"] = "Записка-подсказка", ["Hotel-"] = "Отель-", ["Ignore A-60"] = "Игнор А-60",
        ["Ignore Entities"] = "Игнорировать энтити", ["Ignore List"] = "Список игнора",
        ["Infinite Crucifix"] = "Бесконечное распятие", ["Infinite Items"] = "Бесконечные предметы",
        ["Infinite Jumps"] = "Бесконечные прыжки", ["Infinite Revives"] = "Бесконечные возрождения",
        ["Info"] = "Инфо", ["Instant Prompts"] = "Мгновенные промпты", ["Interval"] = "Интервал",
        ["Item List"] = "Список предметов", ["Item Number"] = "Номер предмета", ["Items"] = "Предметы",
        ["Items: "] = "Предметы: ", ["Keep Notifications"] = "Не скрывать уведомления",
        ["Kill All (Requires ≥1 Cart)"] = "Убить всех (нужна ≥1 тележка)", ["Knob Farm"] = "Фарм ручек",
        ["Ladder"] = "Лестница", ["Ladder Softlock Fix"] = "Фикс софтлока лестницы", ["Ladders"] = "Лестницы",
        ["Auto Open Doors"] = "Авто-открытие дверей", ["Auto Doors"] = "Авто-двери",
        ["Line Thickness"] = "Толщина линии", ["Line Transparency"] = "Прозрачность линии",
        ["Lock GUI"] = "Заблокировать GUI", ["Locked Item Locker"] = "Закрытый шкафчик", ["Main"] = "Главная",
        ["Mandrake Hole"] = "Нора мандрагоры", ["Manipulation Method"] = "Метод манипуляции", ["Menu"] = "Меню",
        ["Message"] = "Сообщение", ["Mirror"] = "Зеркало", ["Misc"] = "Разное", ["Miscellaneous"] = "Разное",
        ["Mouse"] = "Мышь", ["New - Halloween"] = "Новое - Хэллоуин", ["No A-90 Damage"] = "Без урона А-90",
        ["No Halt Damage"] = "Без урона Халта", ["No Intro"] = "Без интро", ["No Screech Damage"] = "Без урона Скрича", ["Background"] = "Фон", ["Hide Features of Other Floors"] = "Скрыть функции других этажей",
        ["No Surge Damage"] = "Без урона Сёрджа", ["Noclip"] = "Ноклип", ["Node Transparency"] = "Прозрачность нод",
        ["Noise Tv Breaker"] = "Шум: ТВ-щиток", ["Notify Chat"] = "Уведомления в чат",
        ["Notify Entities"] = "Уведомлять об энтити", ["Notify Haste Time"] = "Время Хейста",
        ["Notify Items"] = "Уведомлять о предметах", ["Notify Library Code"] = "Код библиотеки",
        ["Notify Oxygen Level"] = "Уровень кислорода", ["Notify Style"] = "Стиль уведомлений",
        ["Objectives"] = "Цели", ["Orbit Dropped Items"] = "Орбита выпавших предметов",
        ["Outline Transparency"] = "Прозрачность контура", ["Overhead Text"] = "Текст над головой",
        ["Package Deposit"] = "Сдача посылки", ["Path"] = "Путь", ["Pathfind Timeout"] = "Таймаут поиска пути",
        ["Play Again"] = "Играть снова", ["Play Sound"] = "Проиграть звук", ["Players"] = "Игроки",
        ["Players / Monsters"] = "Игроки / Монстры", ["Position Spoof"] = "Подмена позиции", ["Present"] = "Подарок",
        ["Prompt Clip"] = "Промпт сквозь стены", ["Prompt Reach Multiplier"] = "Дальность промпта",
        ["Quick Play"] = "Быстрая игра", ["Rainbow Effect"] = "Радужный эффект", ["Remove"] = "Удаление",
        ["Remove A-90"] = "Удалить А-90", ["Remove Acceleration"] = "Убрать ускорение",
        ["Remove Basement Gate"] = "Убрать решётку подвала", ["Remove Camera Bobbing"] = "Убрать качание камеры",
        ["Remove Camera Shake"] = "Убрать тряску камеры", ["Remove Closet Delay"] = "Убрать задержку шкафа",
        ["Remove Cutscenes"] = "Убрать катсцены", ["Remove Dread"] = "Убрать Дреда",
        ["Remove Extra Fog"] = "Убрать лишний туман", ["Remove Fog"] = "Убрать туман",
        ["Remove Footstep Sounds"] = "Убрать звуки шагов", ["Remove Halt"] = "Убрать Халта",
        ["Remove Interacting Sounds"] = "Убрать звуки взаимодействия", ["Remove Jammin Music"] = "Убрать музыку Jammin",
        ["Remove Meld"] = "Убрать Мелда", ["Remove Paintings Door"] = "Убрать дверь с картинами",
        ["Remove Screech"] = "Убрать Скрича", ["Remove Skeleton Door"] = "Убрать дверь-скелет",
        ["Remove Surge"] = "Убрать Сёрджа", ["Render Limit"] = "Лимит рендера", ["Reset Character"] = "Сбросить персонажа",
        ["Retro Mode"] = "Ретро режим", ["Return to Lobby"] = "Вернуться в лобби", ["Revive"] = "Возродиться",
        ["Rush Mode"] = "Режим Раша", ["Save Config"] = "Сохранить конфиг", ["Scrapper"] = "Скраппер",
        ["Seek Path"] = "Путь Сика", ["Self"] = "Персонаж", ["Settings"] = "Настройки",
        ["Shopping Cart"] = "Тележка", ["Shopping Cart Target"] = "Цель тележки", ["Show Distance"] = "Показ дистанции",
        ["Show Entity Path"] = "Показ пути энтити", ["Show Eyestalk Path"] = "Показ пути айстока",
        ["Show Path"] = "Показывать путь", ["Show Seek Path"] = "Показ пути Сика", ["Skip Cutsenes"] = "Пропуск катсцен",
        ["Skip Seek (Hotel)"] = "Скип Сика (Отель)", ["Skip Seek (Mines)"] = "Скип Сика (Шахты)", ["Snare"] = "Снейр",
        ["Sound Volume"] = "Громкость звука", ["Spectate Entity"] = "Наблюдать за энтити", ["Speed"] = "Скорость",
        ["Speed Boost"] = "Ускорение", ["Spoof Footsteps"] = "Подмена шагов", ["Stairwell"] = "Лестничная клетка",
        ["Stardust Pile"] = "Куча звёздной пыли", ["Start Death Farm"] = "Старт фарма смертей",
        ["Start Knob Farm"] = "Старт фарма ручек", ["Stop Time/Anti Stampede"] = "Стоп время/Анти давка",
        ["Super Hard Mode"] = "Супер-сложный режим", ["TP All Drops to Nearest Grinder"] = "ТП дропов к дробилке",
        ["TP to trash and drop trash."] = "ТП к мусору и выбросить.", ["Target"] = "Цель",
        ["Test Notification"] = "Тест уведомления", ["Text Font"] = "Шрифт текста",
        ["Text Outline Transparency"] = "Контур текста", ["Text Size"] = "Размер текста",
        ["Text Transparency"] = "Прозрачность текста", ["The Backdoor"] = "Задняя дверь", ["The Hotel"] = "Отель",
        ["The Mines"] = "Шахты", ["The Outdoors"] = "Улица",
        ["The Outdoors [Free, No Progress]"] = "Улица [бесплатно, без прогресса]", ["The Rooms"] = "Комнаты",
        ["The Rooms [Free, No Progress]"] = "Комнаты [бесплатно, без прогресса]", ["Third Person"] = "Третье лицо",
        ["Time Lever [+"] = "Рычаг времени [+", ["Time Shower"] = "Душ времени", ["Toolshed"] = "Сарай",
        ["Tp Next Door"] = "ТП к след. двери", ["Tracer Origin"] = "Источник трасеров",
        ["Tracer Thickness"] = "Толщина трасеров", ["Transparency"] = "Прозрачность",
        ["Transparent Hiding Spots"] = "Прозрачные укрытия", ["Turn Distance"] = "Дистанция поворота",
        ["Unload"] = "Выгрузить", ["Unlock Distance"] = "Дистанция разблокировки",
        ["Velocity Manipulation"] = "Манипуляция скоростью", ["Viewmodel Offset"] = "Смещение модели",
        ["Vine Chest"] = "Сундук с лозами", ["Vine Lever"] = "Рычаг с лозами", ["Visuals"] = "Визуалы",
        ["Void"] = "Войд", ["Wall Check"] = "Проверка стен", ["Water Pump"] = "Водяной насос",
        ["X Offset"] = "Смещение X", ["Y Offset"] = "Смещение Y", ["Z Offset"] = "Смещение Z",
        ["Menu Keybind"] = "Клавиша меню", ["Accent Color"] = "Цвет акцента", ["Language"] = "Язык",
        ["Config saved"] = "Конфиг сохранён", ["Keybind"] = "Клавиша",
        ["Keybinds need a keyboard"] = "На этом устройстве нет клавиатуры",
        ["Full translation after script restart"] = "Полный перевод — после перезапуска скрипта",
        ["Widget error: "] = "Ошибка виджета: ",
        ["Notifications"] = "Уведомления", ["Fullbright"] = "Фулбрайт", ["Base"] = "Основное",
    }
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
    GUI.Name = "BHUBDOORS"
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
                    if ch.Name == "BHUBDOORS" and ch ~= GUI then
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
    Library.SetUiVisible = setUiVisible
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
    Library._allTabs = allTabs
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
        local left = tab:AddLeftGroupbox("BHUB DOORS")
        widgetMakers.AddLabel(left, left, "BALTIKA HUB — DOORS", false)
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
            local bgOrder = { "new_yearPng1.jpg", "new_yearPng2.jpg", "new_yearPng3.jpg" }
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

        if HUB_TITLE == "BHUB DOORS" then
            local qc = tab:AddLeftGroupbox("Quick Configs")
            widgetMakers.AddButton(qc, qc, { Text = "Best Mobile & PC config", Func = function()
                if type(Interface.ApplyQuickConfig) == "function" then
                    Interface.ApplyQuickConfig("best_mobile_pc")
                end
            end })
            widgetMakers.AddLabel(qc, qc, "More Config's soon!", false)
        end
    end

    pcall(function()
        local G = (type(getgenv) == "function" and getgenv()) or _G
        G.BHUBDOORS_UNLOAD = function()
            pcall(function() Library:Unload() end)
        end
    end)

    return Interface
end

local BHUB_INTERFACE = BHubInterface()

--	Functions.Notify({Title = "Used For Notifications."})
-- 	Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage
-- 	Risky = Floor ~= "Mines" (Means it only works on mines)

local LoadStart = tick()


if shared.Hastelepasta then
    return 
end

if getgenv().BHUB_VERSION == nil then
	getgenv().BHUB_VERSION = "v33"
end
local BHUB_BUILD_VARIANT = getgenv().BHUB_VARIANT or "GAME"
local _PrevAbysall = getgenv().Abysall
getgenv().Abysall = {
    Environment = BHUB_ENV or (_PrevAbysall and _PrevAbysall.Environment),
    ESPLibrary = BHUB_ESP or (_PrevAbysall and _PrevAbysall.ESPLibrary),
    Interface = BHUB_INTERFACE or (_PrevAbysall and _PrevAbysall.Interface),
    Legit = true
}


shared.Runningnofine = false

shared.Hastelepasta = true

local Abysall = getgenv().Abysall
local function CloneReference(Object)
    if Abysall and Abysall.Environment and Abysall.Environment.cloneref then
        return Abysall.Environment.cloneref(Object)
    end
    return Object
end

local Services = setmetatable({}, {
    __index = function(Self, Name)
        return CloneReference(game:GetService(Name))
    end
})

Abysall.TotalExecutions = 0
Abysall.UILibrary = "BHUB"

if BHUB_INTERFACE then
Abysall.Interface = BHUB_INTERFACE
end

Abysall.Analytics = {}



Abysall.SavePath = "Doors/Game"

local Library = Abysall.Interface.Library
local SaveManager = Abysall.Interface.SaveManager
local ThemeManager = Abysall.Interface.ThemeManager

local Toggles = Library.Toggles
local Options = Library.Options

local function CloneReference(Object)
	if Abysall and Abysall.Environment and Abysall.Environment.cloneref then
		return Abysall.Environment.cloneref(Object)
	end
	return Object
end

local Services = setmetatable({}, {
	__index = function(Self, Name)
		return CloneReference(game:GetService(Name))
	end
})



-- archives and stairwell locals
local TimeShowerSourceLabel
local TimeShowerToken = 0
local TimeShowerConnection
local BypassDronesStampedeConnection
local HonchoCorrectBoxConnection
local HonchoAutoDepositConnection
local HonchoESPObjects = {}
local HonchoProcessedRooms = {}
local HonchoDepositCache = {}
local AntiClosetTrash_Connection
local AntiRansom_Connection
local ForgetMeNotConnection
local ForgetMeNotRunning = false
local ForgetMeNotProcessing = {}
local ForgetMeNotNotified = {}
local WaterBypassConnection
local WaterParts = {}
local AlmaConnection
local AntiScribbles_Connection
local DroneConnection
local DroneWalkedIntoParents = {}
local OrbitDroppedItemsConnection
local OrbitDroppedItemsAngle = 0
local OrbitDroppedItemsLastTeleport = 0
local OrbitDroppedItemsPauseUntil = 0
local droppedItemsIntervalRunning = false
local Connections = {}



local Globals = {}
local Connections = {}
local ESPConnections = {}
local Groupboxes = {}
local FakePrompts = {}
local Functions = {}
local PartProperties = {}

local Objects = {
	Prompts = {},
	Objectives = {},
	Doors = {},
	HidingSpots = {},
	Entities = {},
	SeekObstructions = {},
	Items = {},
	Chests = {},
	Currency = {},
	Ladders = {},
	Misc = {},
	Obstructions = {},
	EventTriggers = {},
	JumpscareModules = {},
	SeekHighlights = {},
	EyestalkHighlights = {},
	SeekNodes = {},
	SeekDuckBoards = {},
	SeekBridges = {},
	PathLights = {}
}

Globals.IncompatibleMessage = "Your executor doesn't support this feature."

Functions.CheckCompatability = function(Array)
	for _, Name in Array do
		if not Abysall.Environment or not Abysall.Environment[Name] then
			return false
		end
	end
	return true
end


-- DontGroup
local LocalPlayer = Services.Players.LocalPlayer


local PortraitName = "MirrorRig_Portrait_" .. LocalPlayer.Name


local Entities = {
	["Weaveling"] = {
		Alias = "Weaveling",
		NotifyMessage = { Title = "Weaveling has spawned", Body = "Try to grab it" }
	},
	["Creak-HALLOWEEN26"] = {
		Alias = "CreakHalloween",
		NotifyMessage = { Title = "Sir Abraham Creakstopher II spawned", Body = "He scary"}
	},
	["TV_Stand"] = {
		Alias = "Noise_TV",
		NotifyMessage = { Title = "Noise tv spawned.", Body = "Dont get near it" }
	},
	[PortraitName] = {
		Alias = "Portrait",
		NotifyMessage = { Title = "Portrait' has spawned.", Body = "Use him to duplicate items." }
	},
	["StemsEntity"] = {
	    Alias = 'Balls',
		NotifyMessage = { Title = "Balls", Body = "Balls."}
	},
	["NoiseModel"] = {
		Alias = 'Noise',
		NotifyMessage = { Title = "Entity 'Noise' has spawned.", Body = "Dont let it touch you." }
	},
	["Creak"] = {
		Alias = "Creak",
		NotifyMessage = { Title = "Entity 'Creak' has spawned.", Body = "Dont touch him." }
	},
	["DronesStampede"] = {
		Alias = "DronesStampede",
		NotifyMessage = { Title = "Entity 'Drones Stampede' has spawned.", Body = "Find a hiding spot." }
	},
	["TellerRig"] = {
		Alias = "Teller",
		NotifyMessage = { Title = "Entity 'Teller' has spawned.", Body = "Dont worry, hes only annoying." }
	},
	["Scribbles"] = {
		Alias = "Scribbles",
		NotifyMessage = { Title = "Entity 'Scribbles' has spawned.", Body = "Find a hiding spot." }
	},
	["BashMoving"] = {
		Alias = "Bash",
		NotifyMessage = { Title = "Entity 'Bash' has spawned.", Body = "Find a hiding spot."}
	},
	["RushMoving"] = {
		Alias = "Rush",
		NotifyMessage = { Title = "Entity 'Rush' has spawned.", Body = "Find a hiding spot." }
	},
	["AmbushMoving"] = {
		Alias = "Ambush",
		NotifyMessage = { Title = "Entity 'Ambush' has spawned.", Body = "Find a hiding spot." }
	},
	["Eyes"] = {
		Alias = "Eyes",
		NotifyMessage = { Title = "Entity 'Eyes' has spawned.", Body = "Avoid looking at it." }
	},
	["Lookman"] = {
		Alias = "Eyes",
		NotifyMessage = { Title = "Entity 'Eyes' has spawned.", Body = "Avoid looking at it." }
	},
	["BackdoorRush"] = {
		Alias = "Blitz",
		NotifyMessage = { Title = "Entity 'Blitz' has spawned.", Body = "Find a hiding spot." }
	},
	["BackdoorLookman"] = {
		Alias = "Lookman",
		NotifyMessage = { Title = "Entity 'Lookman' has spawned.", Body = "Avoid looking at its eyes." }
	},
	["Groundskeeper"] = {
		Alias = "Groundskeeper",
		NotifyMessage = { Title = "Entity 'Groundskeeper' has spawned.", Body = "Avoid stepping on the grass." }
	},
	["A60"] = {
		Alias = "A-60",
		NotifyMessage = { Title = "Entity 'A-60' has spawned.", Body = "Find a hiding spot." }
	},
	["A120"] = {
		Alias = "A-120",
		NotifyMessage = { Title = "Entity 'A-120' has spawned.", Body = "Find a hiding spot." }
	},
	["GloombatSwarm"] = {
		Alias = "Gloombat Swarm",
		NotifyMessage = { Title = "Entity 'Gloombat Swarm' has spawned.", Body = "Keep all light sources turned off." }
	},
	["GlitchRush"] = {
		Alias = "RNIUSHCG==",
		NotifyMessage = { Title = "Entity 'RNIUSHCG==' has spawned.", Body = "Find a hiding spot." }
	},
	["GlitchAmbush"] = {
		Alias = "AR0xMBUSH",
		NotifyMessage = { Title = "Entity 'AR0xMBUSH' has spawned.", Body = "Find a hiding spot." }
	},
	["MonumentEntity"] = {
		Alias = "Monument",
		NotifyMessage = { Title = "Entity 'Monument' has spawned.", Body = "It can't move while you are looking at it." }
	},
	["JeffTheKiller"] = {
		Alias = "Jeff the Killer",
		NotifyMessage = { Title = "Entity 'Jeff the Killer' has spawned.", Body = "Avoid touching him." }
	},
	["CustomEntity"] = {
		Alias = "Custom Entity",
		NotifyMessage = { Title = "Entity 'Custom Entity' has spawned.", Body = "Find a hiding spot." }
	},
	["FrozenAmbush"] = {
		Alias = "Frozen Ambush",
		NotifyMessage = { Title = "Entity 'Frozen Ambush' has spawned.", Body = "Find a hiding spot." }
	},
	["SallyMoving"] = {
		Alias = "Sally",
		NotifyMessage = { Title = "Entity 'Sally' has spawned.", Body = "Find her horse and rop it." }
	}
}

local EntityIcons = {
	["RushMoving"]      = "rbxassetid://10716032262",
	["AmbushMoving"]    = "rbxassetid://10110576663",
	["A60"]             = "rbxassetid://12571092295",
	["A120"]            = "rbxassetid://12711591665",
	["BackdoorRush"]    = "rbxassetid://16602023490",
	["Eyes"]            = "rbxassetid://10183704772",
	["Lookman"]         = "rbxassetid://10183704772",
	["BackdoorLookman"] = "rbxassetid://16764872677",
	["GloombatSwarm"]   = "rbxassetid://79221203116470",
	["Halt"]            = "rbxassetid://11331795398",
	["JeffTheKiller"]   = "rbxassetid://94479432156278",
	["GlitchRush"]      = "rbxassetid://73859273102919",
	["GlitchAmbush"]    = "rbxassetid://88369678433359",
	["SallyMoving"]     = "rbxassetid://10840888070",
	["MonumentEntity"]  = "rbxassetid://88933556873017",
	["Groundskeeper"]   = "rbxassetid://114991380115557"
}

local ItemNames = {
    ["AbrahamHat"]       = "Hat",
    ["LargeScrew"]       = "Screw",
    ["KeyJewelry"]       = "Jewerly Key",
    ["Leftovers"]        = "Lunch Box",
    ["Haybale"]          = "Haybale",
    ["WizardHat"]        = "Wizard Hat",
    ["CandyBasket"]      = "Candy Basket",
    ["BrokenHeadstone"]  = "Broken Headstone",
    ["GiantGummyworm"]   = "Giant Gummyworm",
    ["ChocolateCrate"]   = "Crate of Chocolate",
    ["CandyBucket"]      = "Candy Bucket",
    ["LargeCandyBag"]    = "Large Candy Bag",
    ["SmallCauldron"]    = "Small Cauldron",
    ["ObjectScanner"]    = "Scanner",
    ["Drive"]            = "Drive",
	["DinkyLamp"]         = "Lamp",
	["BottleCrate"]       = "18+ Bottles",
	["GweenSodaPack"]     = "Gween Soda Pack",
	["BrokenMonitor"]     = "Broken Monitor",
	["JerryCan"]          = "Jerry Can",
 	["SallyToyObtain"]    = "Sally Toy",
	["Leftovers"]         = "Lunch Box",
	["HoneyPot"]          = "Honey Pot",
	["FihFlakes"]         = "Fih Food",
	["SecretCD"]          = "CD Disc",
	["Pizza"]             = "Pizza",
	["PaperPlanePickup"]  = "Paper Plane",
	["Lighter"]           = "Lighter",
	["Flashlight"]        = "Flashlight",
	["Lockpick"]          = "Lockpicks",
	["Vitamins"]          = "Vitamins",
	["Bandage"]           = "Bandage",
	["StarVial"]          = "Starlight Vial",
	["StarBottle"]        = "Starlight Bottle",
	["StarJug"]           = "Starlight Barrel",
	["Shakelight"]        = "Gummy Flashlight",
	["Straplight"]        = "Straplight",
	["Bulklight"]         = "Spotlight",
	["Battery"]           = "Battery",
	["Candle"]            = "Candle",
	["Crucifix"]          = "Crucifix",
	["CrucifixWall"]      = "Crucifix",
	["Glowsticks"]        = "Glowstick",
	["SkeletonKey"]       = "Skeleton Key",
	["Candy"]             = "Candy",
	["ShieldMini"]        = "Mini Shield Potion",
	["ShieldBig"]         = "Big Shield Potion",
	["BandagePack"]       = "Bandage Pack",
	["BatteryPack"]       = "Battery Pack",
	["RiftCandle"]        = "Moonlight Candle",
	["LaserPointer"]      = "Laser Pointer",
	["HolyGrenade"]       = "Holy Hand Grenade",
	["Shears"]            = "Shears",
	["Smoothie"]          = "Smoothie",
	["Cheese"]            = "Cheese",
	["Bread"]             = "Bread",
	["AlarmClock"]        = "Alarm Clock",
	["RiftSmoothie"]      = "Moonlight Smoothie",
	["GweenSoda"]         = "Gween Soda",
	["GlitchCube"]        = "Glitch Fragment",
	["Scanner"]           = "Tablet",
	["Bomb"]              = "Bomb",
	["Knockbomb"]         = "Knockbomb",
	["Nanner"]            = "Nanner",
	["BigBomb"]           = "Big Bomb",
	["SnakeBox"]          = "Hiding Box",
	["GoldGun"]           = "Golden Gun",
	["StopSign"]          = "Stop Sign",
	["TipJar"]            = "Tip Jar",
	["Lantern"]           = "Lantern",
	["IronKey"]           = "Iron Key",
	["LotusPetal"]        = "Lotus Petal",
	["Compass"]           = "Compass",
	["LotusPetalPickup"]  = "Lotus Petal",
	["LanternLitItem"]    = "Lantern",
	["KeyIron"]           = "Iron Key",
	["IronKeyForCrypt"]   = "Iron Key",
	["LotusHolder"]       = "Lotus Petal",
	["Multitool"]         = "Multitool",
	["RiftJar"]           = "Rift Jar",
	["AloeVera"]          = "Aloe Vera",
	["Donut"]             = "Donut",
	["Lotus"]             = "Lotus",
	["BoxingGloves"]      = "Boxing Gloves"
}

local CutsceneNames = {
    "Figure",
    "FigureEnd",
    "FigureHotelEnd",
    "FigureHotelFire",
    "SeekIntroFools",
    "SeekIntroHotel",
    "SeekIntroMines",
    "SeekIntroMines2",
    "SerewSeekDrain",
    "SewerSeekLower",
    "GrumbleNestEnd",
    "EyestalkIntro",
}

local Character
local Humanoid
local RootPart

local Collision
local CollisionClone
local CollisionPart
local CollisionPartClone

local Camera = workspace:FindFirstChild("Camera")

local RemotesFolder   = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
local LiveModifiers   = Services.ReplicatedStorage:FindFirstChild("LiveModifiers")
local FloorReplicated = Services.ReplicatedStorage:FindFirstChild("FloorReplicated")

local Workspace       = Services.Workspace
local CurrentRooms    = Services.Workspace:FindFirstChild("CurrentRooms")

local Drops           = Services.Workspace:FindFirstChild("Drops")
local GameData        = Services.ReplicatedStorage:WaitForChild("GameData", 15)
local FloorDataValue  = GameData and GameData:WaitForChild("Floor", 5)
local Floor           = (FloorDataValue and FloorDataValue.Value) or "Hotel"

-- refresh "hide other floors" visibility when the floor changes
if FloorDataValue then
	FloorDataValue.Changed:Connect(function()
		task.defer(function()
			pcall(function()
				for _, e in ipairs(Library._floorRows or {}) do
					if e.row and e.row.Parent and e.upd then e.upd() end
				end
			end)
		end)
	end)
end
local LatestRoom      = GameData and GameData:WaitForChild("LatestRoom", 5)
local FinishedLoadingRoom = GameData:FindFirstChild("FinishedLoadingRoom")
local RunService = game:GetService("RunService")

if FinishedLoadingRoom then
	FinishedLoadingRoom:Destroy()
end

local function GetHiddenContainer()
	if Functions.CheckCompatability({"gethui"}) then
		return Abysall.Environment.gethui()
	end
	return Services.CoreGui
end

local NotificationLibrary = {
	LiveNotifications = 0,
	Notifications = 1
}

function NotificationLibrary:Notify(TitleText, Desc, Delay)
	if Library.BHubToast then
		Library.BHubToast(TitleText, Desc, Delay)
	end
end

Globals.DoorsNotify = function(NotifyOptions)
	local function PlaySound(Parent, SoundId, Volume)
		local Sound = Instance.new("Sound")
		Sound.SoundId = SoundId
		Sound.Volume = Volume or 1
		Sound.Parent = Parent
		task.spawn(function()
			task.wait(0.1)
			Sound:Play()
			Sound.Ended:Wait()
			Sound:Destroy()
		end)
	end

	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
	local UIContainer = PlayerGui:FindFirstChild("GlobalUI") or PlayerGui:FindFirstChild("MainUI")
	if not UIContainer then return end

	local AchievementsHolder = UIContainer:FindFirstChild("AchievementsHolder")
	if not AchievementsHolder then return end

	local Achievement = AchievementsHolder.Achievement:Clone()
	Achievement.Size = UDim2.new(0, 0, 0, 0)
	Achievement.Frame.Position = UDim2.new(1.1, 0, 0, 0)
	Achievement.Name = "LiveAchievement"
	Achievement.Visible = true

	Achievement.Frame.TextLabel.Text = NotifyOptions.Style or "NOTIFICATION"
	Achievement.Frame.Details.Title.Text = NotifyOptions.Title or "Sem Título"
	Achievement.Frame.Details.Desc.Text = NotifyOptions.Description or "Sem Descrição"
	Achievement.Frame.Details.Reason.Text = NotifyOptions.Reason or ""
	Achievement.Frame.ImageLabel.Image = (NotifyOptions.Image ~= "" and NotifyOptions.Image) or "rbxassetid://6023426923"

	local Color = NotifyOptions.Color or Color3.new(1, 1, 1)
	Achievement.Frame.TextLabel.TextColor3 = Color
	Achievement.Frame.UIStroke.Color = Color
	Achievement.Frame.Glow.ImageColor3 = Color
	Achievement.Parent = AchievementsHolder

	PlaySound(AchievementsHolder, "rbxassetid://10469938989", 1)

	task.spawn(function()
		Achievement:TweenSize(UDim2.new(1, 0, 0.2, 0), "In", "Quad", 0.8, true)
		task.wait(0.8)
		Achievement.Frame:TweenPosition(UDim2.new(0, 0, 0, 0), "Out", "Quad", 0.5, true)
		Services.TweenService:Create(
			Achievement.Frame.Glow,
			TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
			{ ImageTransparency = 1 }
		):Play()

		if typeof(NotifyOptions.Time) == "Instance" then
			NotifyOptions.Time.Destroying:Wait()
		else
			task.wait(NotifyOptions.Time or 5)
		end

		Achievement.Frame:TweenPosition(UDim2.new(1.1, 0, 0, 0), "In", "Quad", 0.5, true)
		task.wait(0.5)
		Achievement:TweenSize(UDim2.new(1, 0, -0.1, 0), "InOut", "Quad", 0.5, true)
		task.wait(0.5)
		Achievement:Destroy()
	end)
end

Functions.Notify = function(Settings)
	if not Settings.Body then
		Settings.Body = "..."
	end
	pcall(function()
		local Sound = Instance.new("Sound", GetHiddenContainer())
		Sound.SoundId = "rbxassetid://" .. tostring(Settings.SoundId or 2502368191)
		Sound.Volume = (Toggles.NotifyPlaySound and Toggles.NotifyPlaySound.Value and Options.NotifySoundVolume.Value) or 3
		Sound.PlayOnRemove = true
		Sound:Destroy()
	end)
	local OldNotify = rawget(Library, "OldNotify") or Library.OldNotify
	if OldNotify then
		OldNotify(Library, { Title = tostring(Settings.Title or "BHUB"), Description = tostring(Settings.Body), Time = Settings.Time or 5, Image = Settings.Image })
	end
end

Functions.Caption = function(Text, PlaySound)
	if typeof(PlaySound) ~= "boolean" then
		PlaySound = true
	end
	local CaptionValue = Instance.new("NumberValue")
	local Caption = Globals.MainUI:WaitForChild("MainFrame"):WaitForChild("Caption"):Clone()
	local CaptionSound = Globals.MainUI:WaitForChild("Initiator"):WaitForChild("Main_Game"):WaitForChild("Reminder"):WaitForChild("Caption")
	local CaptionSoundClone = CaptionSound:Clone()
	CaptionSoundClone.Parent = CaptionSound.Parent
	CaptionSoundClone.Volume = 0.1

	Caption.Destroying:Connect(function()
		CaptionValue:Destroy()
	end)

	for _, Child in Globals.MainUI:GetChildren() do
		if Child.Name == "LiveCaption" then
			Child:Destroy()
		end
	end

	Caption.Parent = Globals.MainUI
	Caption.Visible = true
	Caption.Name = "LiveCaption"
	Caption.Text = Text

	if PlaySound then
		CaptionSoundClone:Play()
	end

	Services.Debris:AddItem(CaptionSoundClone, 5)

	local HolderTween = Services.TweenService:Create(CaptionValue, TweenInfo.new(3), { Value = 100 })
	HolderTween:Play()
	HolderTween.Completed:Connect(function()
		CaptionValue:Destroy()
		Services.TweenService:Create(Caption, TweenInfo.new(4, Enum.EasingStyle.Linear), { TextTransparency = 1 }):Play()
		Services.TweenService:Create(Caption, TweenInfo.new(4, Enum.EasingStyle.Linear), { TextStrokeTransparency = 1 }):Play()
	end)
end

Functions.GetHasteTime = function()
	local TimeRemaining = FloorReplicated.DigitalTimer.Value
	local Minutes = math.floor(TimeRemaining / 60)
	local Seconds = TimeRemaining - (Minutes * 60)
	local MinutesText = Minutes < 10 and ("0" .. tostring(Minutes)) or tostring(Minutes)
	local SecondsText = Seconds < 10 and ("0" .. tostring(Seconds)) or tostring(Seconds)
	return MinutesText .. ":" .. SecondsText
end

Library.OldNotify = Library.Notify
Library.Notify = function(Data, Body, Time)
	if type(Data) == "table" then
		Functions.Notify(Data)
	else
		Functions.Notify({ Title = Body, Time = Time or 5 })
	end
end

if BHUB_BUILD_VARIANT ~= "LOBBY" and (not LocalPlayer.Character or not CurrentRooms or not CurrentRooms:FindFirstChildOfClass("Model")) then
	Functions.Notify({ Title = "Waiting for the game to load..." })
	task.spawn(function()
		local _bhWait = 0
		while (not LocalPlayer.Character or not CurrentRooms or not CurrentRooms:FindFirstChildOfClass("Model")) and _bhWait < 300 do
			task.wait(1)
			_bhWait = _bhWait + 1
			if not CurrentRooms then CurrentRooms = Services.Workspace:FindFirstChild("CurrentRooms") end
		end
	end)
end

if not RemotesFolder then
	if Services.ReplicatedStorage:FindFirstChild("EntityInfo") then
		RemotesFolder = Services.ReplicatedStorage:FindFirstChild("EntityInfo")
	elseif Services.ReplicatedStorage:FindFirstChild("Bricks") then
		RemotesFolder = Services.ReplicatedStorage:FindFirstChild("Bricks")
	end
end

if Floor == "Hotel" and RemotesFolder and RemotesFolder.Name == "Bricks" then
	Floor = "OldHotel"
end

if not LiveModifiers then
	LiveModifiers = Instance.new("Folder")
end

if not FloorReplicated then
	FloorReplicated = Instance.new("Folder")
end

local FakeEvents = {
	Screech = Instance.new("RemoteEvent"),
	Shade   = Instance.new("RemoteEvent"),
	A90     = Instance.new("RemoteEvent"),
	Surge   = Instance.new("RemoteEvent"),
}

FakeEvents.Screech.Name  = "Screech"
FakeEvents.Shade.Name    = "ShadeResult"
FakeEvents.A90.Name      = "A90"
FakeEvents.Surge.Name    = "SurgeRemote"

local function BHUB_FindRemote(name)
	if not RemotesFolder then return nil end
	return RemotesFolder:FindFirstChild(name)
end
FakeEvents.Screech_Real = BHUB_FindRemote("Screech")
FakeEvents.Shade_Real   = BHUB_FindRemote("ShadeResult")
FakeEvents.A90_Real     = BHUB_FindRemote("A90")
FakeEvents.Surge_Real   = BHUB_FindRemote("SurgeRemote")

if RemotesFolder:FindFirstChild("FootstepRemoteThatWeNeed") then
    local RealRemote = RemotesFolder:FindFirstChild("FootstepRemoteThatWeNeed")
    RealRemote:Destroy()

    local FakeRemote = Instance.new("RemoteEvent", RemotesFolder)
    FakeRemote.Name = "FootstepRemoteThatWeNeed"
end

Globals.FogInstances = {}
Globals.OldFog = Services.Lighting.FogEnd

for _, Object in Services.Lighting:GetChildren() do
	if Object:IsA("Atmosphere") then
		Object:SetAttribute("Density_Old", Object.Density)

		local AtmoConnection = Object:GetPropertyChangedSignal("Density"):Connect(function()
			if Object.Density ~= 0 then
				Object:SetAttribute("Density_Old", Object.Density)
			end
			if Toggles.RemoveCameraFog.Value then
				Object.Density = 0
			end
		end)

		Object.Destroying:Once(function()
			AtmoConnection:Disconnect()
		end)

		table.insert(Connections, AtmoConnection)
		table.insert(Globals.FogInstances, Object)
	end
end

Globals.SeekNodesFolder = Instance.new("Folder", Services.Workspace)
Globals.SeekNodesFolder.Name = Abysall.ESPLibrary:GenerateRandomString()

Globals.RoomsNodesFolder = Instance.new("Folder", Services.Workspace)
Globals.RoomsNodesFolder.Name = Abysall.ESPLibrary:GenerateRandomString()

Functions.SendChat = function(Message)
	local Folder = Services.ReplicatedStorage:FindFirstChild("DefaultChatSystemEvents") or Instance.new("Folder")
	local Event = Folder:FindFirstChild("SayMessageRequest") or Instance.new("RemoteEvent")
	Event:FireServer(Message, "All")
	local Channel = (Services.TextChatService:FindFirstChild("TextChannels") and Services.TextChatService.TextChannels:FindFirstChild("RBXGeneral")) or Instance.new("TextChannel")
	Channel:SendAsync(Message)
end

Functions.IsCrouching = function()
	if Floor == "Fools" or Floor == "OldHotel" then
		return Character:GetAttribute("Crouching")
	end
	return CollisionPart.CollisionGroup == "PlayerCrouching"
end

Functions.GetInjuriesSpeed = function()
	return 0.075 * (Humanoid.MaxHealth - Humanoid.Health)
end

Functions.GetCurrentSpeed = function()
	local Speed = 15
	Speed += Character:GetAttribute("SpeedBoost") or 0
	Speed += Character:GetAttribute("SpeedBoostBehind") or 0
	Speed += Character:GetAttribute("SpeedBoostExtra") or 0
	Speed += (Floor == "Party" and 10 or 0)
	Speed += (LiveModifiers:FindFirstChild("PlayerFast") and 3 or 0)
	Speed += (LiveModifiers:FindFirstChild("PlayerFaster") and 6 or 0)
	Speed += (LiveModifiers:FindFirstChild("PlayerFastest") and 20 or 0)
	Speed -= (LiveModifiers:FindFirstChild("PlayerSlow") and 3 or 0)
	Speed -= (LiveModifiers:FindFirstChild("PlayerSlowHealth") and Functions.GetInjuriesSpeed() or 0)
	if Functions.IsCrouching() then
		if LiveModifiers:FindFirstChild("PlayerCrouchSlow") then
			Speed -= 8
		elseif LiveModifiers:FindFirstChild("PlayerSlow") then
			Speed -= 8
		else
			Speed -= 5
		end
	end
	return Speed
end

Functions.GetMousePosition = function()
	if Library.IsMobile then
		return Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
	end
	local MouseLocation = Services.UserInputService:GetMouseLocation()
	return Vector2.new(MouseLocation.X, MouseLocation.Y)
end

Functions.FormatOxygen = function(Oxygen)
	return "Oxygen: " .. (math.floor(Oxygen * 10) / 10) .. "%"
end

Functions.IsHidePersistent = function()
	return Floor == "Mines"
		or Floor == "Ripple"
		or Floor == "Party"
		or LiveModifiers:FindFirstChild("HideLevel2") ~= nil
end

Functions.GetPlayerFromMouse = function(TargetPart, MaxDistance)
	local Closest
	local ClosestDistance = math.huge

	for _, Player in Services.Players:GetPlayers() do
		local Char = Player.Character
		if Char then
			local Target = Char:FindFirstChild(TargetPart)
			if Target then
				local Result = Camera:WorldToViewportPoint(Target.Position)
				local ScreenPos = Vector2.new(Result.X, Result.Y)
				local Distance = (Functions.GetMousePosition() - ScreenPos).Magnitude
				if Player.Name ~= LocalPlayer.Name and Distance < ClosestDistance and Distance < MaxDistance then
					Closest = Target
					ClosestDistance = Distance
				end
			end
		end
	end
	return Closest
end

local EntityDistances = {
	["RushMoving"]    = 85,
	["Scribbles"]	  = 100,
	["BashMoving"]    = 150,
	["DronesStampede"] = 100,
	["AmbushMoving"]  = 150,
	["A60"]           = 125,
	["A120"]          = 85,
	["GlitchRush"]    = 90,
	["GlitchAmbush"]  = 175,
	["BackdoorRush"]  = 85,
	["CustomEntity"]  = 85,
}

Functions.GetNearestEntity = function(CheckDisabled, List, UseRaycasting)
	local Nearest = { Distance = math.huge, Object = nil }

	for _, Entity in Objects.Entities do
		if not Entity or not Entity:IsA("Model") or not Entity:IsDescendantOf(Services.Workspace) then continue end
		if not EntityDistances[Entity.Name] or not Entity.PrimaryPart then continue end

		local EntityData = Entities[Entity.Name]
		if not EntityData then continue end
		if List and List[EntityData.Alias] then continue end

		local Distance = LocalPlayer:DistanceFromCharacter(Entity.PrimaryPart.Position)
		if Distance < EntityDistances[Entity.Name] and Distance < Nearest.Distance then
			if not CheckDisabled or Entity:GetAttribute("Inactive") ~= true then
				Nearest.Distance = Distance
				Nearest.Object = Entity
			end
		end
	end
	return Nearest.Object
end

Functions.GetNearestFigure = function()
	local Nearest = { Distance = math.huge, Object = nil }
	local FigureNames = { FigureRig = true, FigureRagdoll = true, Figure = true }

	for _, Object in Objects.Entities do
		if Object:IsA("Model") and Object.PrimaryPart and FigureNames[Object.Name] then
			local Distance = LocalPlayer:DistanceFromCharacter(Object.PrimaryPart.Position)
			if Distance < Nearest.Distance and Distance < 25 then
				Nearest.Distance = Distance
				Nearest.Object = Object
			end
		end
	end
	return Nearest.Object
end

Functions.GetNearestHidingSpot = function()
	local Nearest = { Distance = math.huge, Object = nil }
	local LastHideSpot = Character:FindFirstChild("LastHideSpot")

	local function IsHidingSpotName(Name)
		if typeof(Name) ~= "string" then return false end
		return string.find(string.lower(Name), "hidingspot") or string.find(string.lower(Name), "hiding_spot")
	end

	local function GetHidePrompt(Object)
	if not Object then return nil end

	local Prompt = Object:FindFirstChild("HidePrompt") or Object:FindFirstChild("HidingPrompt")
	if Prompt then return Prompt end

	for _, Child in Object:GetDescendants() do
		if (Child:IsA("ProximityPrompt") or Child:IsA("InteractPrompt"))
			and (Child.Name == "HidePrompt" or Child.Name == "HidingPrompt" or IsHidingSpotName(Child.Name))
		then
			return Child
		end
	end

	if IsHidingSpotName(Object.Name) or IsHidingSpotName(Object.Parent and Object.Parent.Name) then
		return Object:FindFirstChild("HidePrompt") or Object:FindFirstChild("HidingPrompt")
	end

	return nil
	end

	local function TryObject(Object)
		if not Object or not Object:IsDescendantOf(Services.Workspace) then return end
		if not Object.PrimaryPart and not Object:FindFirstChildOfClass("BasePart") then return end
		local Prompt = GetHidePrompt(Object)
		if not Prompt then return end
		local PrimaryPart = Object.PrimaryPart or Object:FindFirstChildOfClass("BasePart")
		if not PrimaryPart then return end
		local Distance = LocalPlayer:DistanceFromCharacter(PrimaryPart.Position)
		if Distance < Prompt.MaxActivationDistance and Distance < Nearest.Distance then
			local Persistent = Functions.IsHidePersistent()
			if not Persistent or (LastHideSpot and LastHideSpot.Value ~= Object) or not LastHideSpot then
				Nearest.Distance = Distance
				Nearest.Object = Object
			end
		end
	end

	for _, Object in Objects.HidingSpots do
		TryObject(Object)
	end

	return Nearest.Object
end

Functions.GetNearestTurnNode = function()
	local Nearest = { Distance = math.huge, Object = nil }

	for _, Node in Objects.SeekNodes do
		local Distance = LocalPlayer:DistanceFromCharacter(Node.Position)
		if Distance < Options.AutoSteerMinecartTurnDistance.Value and Distance < Nearest.Distance then
			Nearest.Distance = Distance
			Nearest.Object = Node
		end
	end
	return Nearest.Object
end

Functions.GetNearestDuckBoard = function()
	local Nearest = { Distance = math.huge, Object = nil }

	for _, Board in Objects.SeekDuckBoards do
		if Board.PrimaryPart then
			local Distance = LocalPlayer:DistanceFromCharacter(Board.PrimaryPart.Position)
			if Distance < Options.AutoSteerMinecartDuckDistance.Value and Distance < Nearest.Distance then
				Nearest.Distance = Distance
				Nearest.Object = Board
			end
		end
	end
	return Nearest.Object
end

Functions.GetCurrentAnchor = function()
	local AnchorCode = Globals.MainUI.AnchorHintFrame.AnchorCode.Text
	for _, Anchor in Objects.Objectives do
		if Anchor.Name == "MinesAnchor" and Anchor:FindFirstChild("Sign") then
			if Anchor.Sign.TextLabel.Text == AnchorCode then
				return Anchor
			end
		end
	end
end

Functions.GetMinecart = function()
	return Camera:FindFirstChild("MinecartRig") ~= nil
end

Functions.HasItem = function(Name, OnlyCharacter)
	if not OnlyCharacter and LocalPlayer.Backpack:FindFirstChild(Name) then
		return LocalPlayer.Backpack:FindFirstChild(Name)
	elseif Character:FindFirstChild(Name) then
		return Character:FindFirstChild(Name)
	end
end

Functions.GetFlyVelocity = function()
	if Humanoid.MoveDirection == Vector3.zero then
		return Humanoid.MoveDirection
	end
	local LookFlat = Vector3.new(Camera.CFrame.LookVector.X, 0, Camera.CFrame.LookVector.Z)
	local FlatFrame = CFrame.new(Camera.CFrame.Position, Camera.CFrame.Position + LookFlat)
	local Velocity = (Camera.CFrame * CFrame.new(FlatFrame:VectorToObjectSpace(Humanoid.MoveDirection))).Position - Camera.CFrame.Position
	if Velocity == Vector3.zero then
		return Velocity
	end
	return Velocity.Unit
end

Globals.PromptContainer = Instance.new("Folder")
Globals.PromptContainer.Name = "PromptContainer"
Globals.PromptContainer.Parent = GetHiddenContainer()

local ESPBlacklist = {}

local function AddESPImpl(ESPOptions, RoomBased)
	local Object = ESPOptions.Object

	if table.find(ESPBlacklist, Object) then
		return
	end

	if RoomBased then
		local function UpdateRoomESP()
			if not Object.Parent then return end
			if Abysall.ESPLibrary.ColorTable[Object] then
				ESPOptions.Color = Abysall.ESPLibrary.ColorTable[Object]
			end

			local NewCurrentRoom = tonumber(LocalPlayer:GetAttribute("CurrentRoom"))
			local ObjRoom = tonumber(Object:GetAttribute("ParentRoom"))

			if NewCurrentRoom == nil then return end

			local Range = (Options.ESPRoomRange and tonumber(Options.ESPRoomRange.Value)) or 3
			if ObjRoom == nil or math.abs(ObjRoom - NewCurrentRoom) <= Range then
				Abysall.ESPLibrary:AddESP(ESPOptions)
			else
				Abysall.ESPLibrary:RemoveESP(Object)
			end
		end

		UpdateRoomESP()

		local RoomConnection = LocalPlayer:GetAttributeChangedSignal("CurrentRoom"):Connect(UpdateRoomESP)
		local ObjRoomConnection = Object:GetAttributeChangedSignal("ParentRoom"):Connect(UpdateRoomESP)

		table.insert(Connections, RoomConnection)
		table.insert(Connections, ObjRoomConnection)
		ESPConnections[Object] = { RoomConnection, ObjRoomConnection }

		Object.Destroying:Once(function()
			RoomConnection:Disconnect()
			ObjRoomConnection:Disconnect()
			if Abysall then
				Abysall.ESPLibrary:RemoveESP(Object)
			end
			for _, C in { RoomConnection, ObjRoomConnection } do
				local Pos = table.find(Connections, C)
				if Pos then table.remove(Connections, Pos) end
			end
		end)
	else
		Abysall.ESPLibrary:AddESP(ESPOptions)
	end
end

Functions.AddESP = function(ESPOptions, RoomBased)
	pcall(AddESPImpl, ESPOptions, RoomBased)
end

local function RemoveESPImpl(Object)
	local Conn = ESPConnections[Object]
	if Conn then
		ESPConnections[Object] = nil
		local ConnList = (type(Conn) == "table" and Conn.Disconnect == nil) and Conn or { Conn }
		for _, C in ConnList do
			pcall(function() C:Disconnect() end)
			local Pos = table.find(Connections, C)
			if Pos then table.remove(Connections, Pos) end
		end
	end
	Abysall.ESPLibrary:RemoveESP(Object)
end

Functions.RemoveESP = function(Object)
	pcall(RemoveESPImpl, Object)
end

Functions.BlacklistESP = function(Object)
	table.insert(ESPBlacklist, Object)
end

Functions.GetDoorNumber = function(Object)
	local DoorNumber = tonumber(Object.Parent.Name) or tonumber(Object.Parent.Parent.Name)
	if DoorNumber then
		DoorNumber = DoorNumber + 1
	end
	if Floor == "Mines" then
		DoorNumber = DoorNumber + 100
	end
	if Floor == "Backdoor" then
		DoorNumber = DoorNumber - 50
	end

	return tostring(DoorNumber)
end

Functions.GetLibraryCode = function()
	local Paper = Character:FindFirstChild("LibraryHintPaper")
		or Character:FindFirstChild("LibraryHintPaperHard")
		or LocalPlayer.Backpack:FindFirstChild("LibraryHintPaper")
		or LocalPlayer.Backpack:FindFirstChild("LibraryHintPaperHard")

	if Paper and Paper:FindFirstChild("UI") then
		local Code = {}
		local CodeLength = Floor == "Fools" and 10 or 5
		for I = 1, CodeLength do Code[I] = "_" end

		local HintChildren = LocalPlayer.PlayerGui.PermUI.Hints:GetChildren()
		local UIChildren = Paper.UI:GetChildren()

		for _, Hint in HintChildren do
			for _, UIChild in UIChildren do
				if Hint:IsA("ImageLabel") and UIChild:IsA("ImageLabel")
					and Hint.ImageRectOffset == UIChild.ImageRectOffset
					and Code[tonumber(UIChild.Name)]
				then
					Code[tonumber(UIChild.Name)] = Hint.TextLabel.Text
				end
			end
		end
		return table.concat(Code)
	end
	return Floor == "Fools" and "__________" or "_____"
end

Globals.UsedRandomCodes = {}
Functions.GetRandomCode = function()
    local CodeTemplate = Functions.GetLibraryCode()
    if not CodeTemplate then
        return nil
    end

    local NewCode
    local Tries = 0
    repeat
        NewCode = CodeTemplate:gsub("_", function()
            return tostring(math.random(0, 9))
        end)
        Tries = Tries + 1
    until not Globals.UsedRandomCodes[NewCode] or Tries >= 10

    Globals.UsedRandomCodes[NewCode] = true
    return NewCode
end

local Window = Library:CreateWindow({
	Title = "BHUB DOORS",
	Footer = "discord.gg/dt5PhHhNX",
	NotifySide = "Right",
	ShowCustomCursor = false,
	AutoShow = true,
	Center = true,
	TabPadding = 3,
	MenuFadeTime = 0,
	CornerRadius = 6,
})



Abysall.Interface.ApplyInfoTab(Window)

local Tabs = {
	General = Window:AddTab("Main", "house"),
	Auto = Window:AddTab("Auto", "earth"),
	ESP = Window:AddTab("ESP", "eye"),
	Exploits = Window:AddTab("Exploits", "shield"),
	Visuals = Window:AddTab("Visuals", "eye"),
	Floors = Window:AddTab("Floors", "earth"),
	Archives = Window:AddTab("Archives", "rbxassetid://104508835882225"),
	Stairwell = Window:AddTab("Stairwell", "rbxassetid://80017304328364"),
	Halloween = Window:AddTab("New - Halloween", "rbxassetid://101034055693026"),
	Notify = Window:AddTab("Notifications", "earth"),
}

Groupboxes.ESP_Base = Tabs.ESP:AddLeftGroupbox("Base")
Groupboxes.Notify_Main = Tabs.Notify:AddLeftGroupbox("Notifications")
Groupboxes.Notify_Settings = Tabs.Notify:AddRightGroupbox("Settings")

Toggles.Fullbright = Groupboxes.ESP_Base:AddToggle("Fullbright", { Text = "Fullbright", Default = false, Tooltip = "Makes the map fully bright." })
do
	local Lighting = game:GetService("Lighting")
	local fbSaved, fbConn, fbApplying = nil, nil, false
	local function ApplyFB()
		if fbApplying then return end
		if Lighting.Brightness == 2 and Lighting.GlobalShadows == false and Lighting.FogStart == 0 and Lighting.FogEnd == 100000 then return end
		fbApplying = true
		Lighting.Brightness = 2
		Lighting.Ambient = Color3.new(1, 1, 1)
		Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
		Lighting.GlobalShadows = false
		Lighting.FogStart = 0
		Lighting.FogEnd = 100000
		fbApplying = false
	end
	Toggles.Fullbright:OnChanged(function(Value)
		if Value then
			fbSaved = { Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, GlobalShadows = Lighting.GlobalShadows, FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart }
			ApplyFB()
			if fbConn then fbConn:Disconnect() end
			fbConn = Lighting.Changed:Connect(ApplyFB)
		else
			if fbConn then fbConn:Disconnect() fbConn = nil end
			if fbSaved then
				for k, v in pairs(fbSaved) do pcall(function() Lighting[k] = v end) end
			end
		end
	end)
end

Groupboxes.General_Character = Tabs.General:AddLeftGroupbox("Character")
Groupboxes.General_Character:AddSlider("SpeedBoostSlider", {
	Text = "Speed Boost", Min = 0, Max = 100, Default = 0, Rounding = 0, Compact = true
})
Groupboxes.General_Character:AddToggle("SpeedBoostToggle", {
	Text = "Enable Speed Boost", Default = false, Tooltip = "Increases your walkspeed by the specified amount."
})
Groupboxes.General_Character:AddToggle("FlyToggle", {
	Text = "Fly", Default = false, Tooltip = "Allows you to freely fly around the map."
})
Toggles.FlyToggle:AddKeyPicker("FlyKeybind", {
	Text = "Fly", Default = "F", Mode = "Toggle", SyncToggleState = true
})
Groupboxes.General_Character:AddSlider("FlySpeed", {
	Text = "Fly Speed", Min = 0, Max = 115, Default = 20, Rounding = 0, Compact = true
})
Groupboxes.General_Character:AddDivider()
Groupboxes.General_Character:AddToggle("NoclipToggle", {
	Text = "Noclip", Default = false, Tooltip = "Pass through solid objects. If the server pushes you back: hold V (Velocity Manipulation) or enable Anticheat Bypass and climb a ladder once."
})
Groupboxes.General_Character:AddToggle("RemoveClosetDelay", {
	Text = "Remove Closet Delay", Default = false,
	Tooltip = "Removes the short window where you can't exit out of a closet after the animation finishes."
})

do
	local wasHiding = false
	local function RestoreCamera()
		local char = LocalPlayer.Character
		local cam = workspace.CurrentCamera
		if cam then pcall(function() cam.CameraType = Enum.CameraType.Custom end) end
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if cam and hum then pcall(function() cam.CameraSubject = hum end) end
	end
	local lastHidingEnd = 0
	RunService.Heartbeat:Connect(function()
		if not (Toggles.RemoveClosetDelay and Toggles.RemoveClosetDelay.Value) then wasHiding = false return end
		local char = LocalPlayer.Character
		if not char then wasHiding = false return end
		local hiding = char:GetAttribute("Hiding") == true
		if hiding then
			wasHiding = true
			return
		end
		if wasHiding then
			wasHiding = false
			lastHidingEnd = tick()
			RestoreCamera()
			task.delay(0.25, RestoreCamera)
			task.delay(0.6, RestoreCamera)
		end
		if tick() - lastHidingEnd < 3 then
			local cam = workspace.CurrentCamera
			local hum = char:FindFirstChildOfClass("Humanoid")
			if cam and (cam.CameraType ~= Enum.CameraType.Custom or (hum and cam.CameraSubject ~= hum)) then
				RestoreCamera()
			end
			if char:GetAttribute("AnimatingClient") == true then
				pcall(function() char:SetAttribute("AnimatingClient", false) end)
			end
		end
	end)
end
Groupboxes.General_Character:AddToggle("RemoveAcceleration", {
	Text = "Remove Acceleration", Default = false, Tooltip = "Prevents your character from sliding while moving."
})

local CustomPhysics

Options.SpeedBoostSlider:OnChanged(function(Value)
	if RemotesFolder:FindFirstChild("Crouch") then
		RemotesFolder.Crouch:FireServer(Value and true or Functions.IsCrouching(), true)
	end
	if Toggles.SpeedBoostToggle.Value and Character then
		Character:SetAttribute("SpeedBoost", Value)
		if Humanoid then Humanoid.WalkSpeed = Functions.GetCurrentSpeed() + Value end
	end
end)

Toggles.NoclipToggle:AddKeyPicker("NoclipKeybind", {
	Text = "Noclip", Default = "N", Mode = "Toggle", SyncToggleState = true
})
Toggles.RemoveAcceleration:OnChanged(function(Value)
	for Index, Old in PartProperties do
		Index.CustomPhysicalProperties = Value and CustomPhysics or Old
	end
end)

Groupboxes.General_Character:AddDivider()
Groupboxes.General_Character:AddToggle("EnableCharacterJump", {
	Text = "Enable Jumping", Default = false, Tooltip = "Allows your character to jump."
})
Groupboxes.General_Character:AddToggle("EnableCharacterSlide", {
	Text = "Enable Sliding", Default = false, Tooltip = "Allows your character to slide."
})
Groupboxes.General_Character:AddToggle("InfiniteJumps", {
	Text = "Infinite Jumps", Default = false, Tooltip = "Allows you to jump while in the air."
})

local OldJump = false
local OldSlide = false

Toggles.SpeedBoostToggle:OnChanged(function(Value)
	if Character then
		Character:SetAttribute("SpeedBoost", Value and Options.SpeedBoostSlider.Value or 0)
	end
	if Humanoid then
		Humanoid.WalkSpeed = Functions.GetCurrentSpeed() + (Value and Options.SpeedBoostSlider.Value or 0)
	end
end)
Toggles.EnableCharacterJump:OnChanged(function(Value)
	if Character then
		Character:SetAttribute("CanJump", Value and true or OldJump)
	end
end)
Toggles.EnableCharacterSlide:OnChanged(function(Value)
	if Character then
		Character:SetAttribute("CanSlide", Value and true or OldSlide)
	end
end)

Groupboxes.General_Self = Tabs.General:AddLeftGroupbox("Self")
Groupboxes.General_Self:AddToggle("DoorReachToggle", {
	Text = "Door Reach", Default = false, Tooltip = "Allows you to open doors from further away."
})
Groupboxes.General_Self:AddToggle("DisableIdleKick", {
	Text = "Disable Idle Kick", Default = false, Tooltip = "Prevents the kick from being idle for 20 minutes."
})
Toggles.DisableIdleKick:OnChanged(function(Value)
	if Functions.CheckCompatability({"getconnections"}) then
		for _, Conn in Abysall.Environment.getconnections(LocalPlayer.Idled) do
			if Value then Conn:Disable() else Conn:Enable() end
		end
	end
end)
LocalPlayer.Idled:Connect(function()
	if Toggles.DisableIdleKick.Value then
		Services.VirtualUser:CaptureController()
		Services.VirtualUser:ClickButton2(Vector2.new())
	end
end)

Groupboxes.General_Self:AddDivider()
Groupboxes.General_Self:AddSlider("PromptReachSlider", {
	Text = "Prompt Reach Multiplier", Min = 1, Max = 2, Default = 1, Rounding = 1, Compact = true
})
Groupboxes.General_Self:AddToggle("InstantPrompts", {
	Text = "Instant Prompts", Default = false, Tooltip = "Allows you to trigger all prompts instantly."
})
Groupboxes.General_Self:AddToggle("PromptClip", {
	Text = "Prompt Clip", Default = false, Tooltip = "Allows you to interact with prompts through walls."
})

Options.PromptReachSlider:OnChanged(function(Value)
	for _, Prompt in Objects.Prompts do
		Prompt.MaxActivationDistance = Prompt:GetAttribute("MaxActivationDistance_Old") * Value
	end
end)
Toggles.InstantPrompts:OnChanged(function(Value)
	for _, Prompt in Objects.Prompts do
		Prompt.HoldDuration = Value and 0 or Prompt:GetAttribute("HoldDuration_Old")
	end
end)
Toggles.PromptClip:OnChanged(function(Value)
	for _, Prompt in Objects.Prompts do
		Prompt.RequiresLineOfSight = Value and false or Prompt:GetAttribute("RequiresLineOfSight_Old")
	end
end)

Groupboxes.Self_Automation = Tabs.Auto:AddLeftGroupbox("Automation")
Groupboxes.Self_Interactions = Tabs.Auto:AddRightGroupbox("Interactions")
Groupboxes.Self_Automation:AddToggle("AutoBreakerBox", {
	Text = "Auto Breaker Box", Default = false, Tooltip = "Automatically solves the breaker box."
})
Groupboxes.Self_Automation:AddToggle("AutoSolveAnchors", {
	Text = "Auto Solve Anchors", Default = false,
	Tooltip = "Automatically enters the correct code into anchors when you are near them."
})
Toggles.AutoBreakerBox:OnChanged(function(Value)
	if Value and CurrentRooms:FindFirstChild("ElevatorBreaker", true) then
		if not Globals.BreakerBoxInteracted then
			if not Globals.BreakerBoxNotified then
				Functions.Notify({ Title = "Interact with the breaker box.", Body = "It will be automatically solved." })
				Globals.BreakerBoxInteracted = true
			end
		else
			RemotesFolder.EBF:FireServer()
		end
	end
end)

Groupboxes.Self_Automation:AddToggle("AutoHeartbeatMinigame", { Text = "Auto Heartbeat Minigame", Default = false, Tooltip = "Prevents the 'Figure' minigame from ever failing.", Disabled = not Functions.CheckCompatability({"hookmetamethod", "newcclosure", "getnamecallmethod"}), DisabledTooltip = Globals.IncompatibleMessage })
Groupboxes.Self_Automation:AddDivider()
Groupboxes.Self_Interactions:AddToggle("AutoUnlockPadlockToggle", {
	Text = "Auto Unlock Padlock", Default = false, Tooltip = "Automatically enters the code into the library padlock."
})
Groupboxes.Self_Interactions:AddSlider("AutoUnlockPadlockSlider", {
	Text = "Unlock Distance", Min = 1, Max = 50, Default = 10, Rounding = 0, Compact = true
})
Groupboxes.Self_Automation:AddToggle("AutoLibraryGuessCode", {
	Text = "Guess Library Code", Default = false,
	Tooltip = "Attempts to guess the library code, but collecting some books is also necessary.",
	Floors = { "Hotel" }
})
Groupboxes.Self_Automation:AddDivider()
Groupboxes.Self_Automation:AddToggle("AutoLibrary", {
	Text = "Auto Library", Default = false, Risky = true,
	Tooltip = "Automatically gets books and paper. RISKY: can be detected."
})
Groupboxes.Self_Automation:AddToggle("SkipSeekHotel", {
	Text = "Skip Seek (Hotel)",
	Risky = true,
	Floors = { "Hotel" },
	Default = false,
	Tooltip = "Skips the entire Seek sections.",
})
Groupboxes.Self_Automation:AddToggle("AutoBreakerRoom", {
	Text = "Auto Breaker Room",
	Default = false,
	Tooltip = "Automatically completes the breaker sequence in Hotel Room 100.",
})
Groupboxes.Self_Automation:AddDivider()
Toggles.AutoHotel = Groupboxes.Self_Automation:AddToggle("AutoHotel", {
	Text = "Auto Hotel",
	Tooltip = "Automatically progresses through the hotel floor.",
	Risky = Floor ~= "Ballz",
	Default = false
})
Toggles.AutoHotelIgnoreEntities = Groupboxes.Self_Automation:AddToggle("AutoHotelIgnoreEntities", {
	Text = "Ignore Entities",
	Tooltip = "Skip all entity waits and pauses.",
	Default = false
})
Groupboxes.Self_Automation:AddDivider()
Groupboxes.Self_Interactions:AddToggle("AutoInteractToggle", {
	Text = "Auto Interact", Default = false, Tooltip = "Automatically triggers nearby prompts."
})
Toggles.AutoInteractToggle:AddKeyPicker("AutoInteractKeybind", {
    Text = "Auto Interact",
    Default = "R",
    Mode = "Toggle",
    SyncToggleState = true
})
Groupboxes.Self_Interactions:AddToggle("AutoDoorsToggle", {
	Text = "Auto Open Doors", Default = false, Tooltip = "Automatically opens nearby unlocked doors (ManualOpenPrompt)."
})
Toggles.AutoDoorsToggle:AddKeyPicker("AutoDoorsKeybind", {
	Text = "Auto Doors", Default = "J", Mode = "Toggle", SyncToggleState = true
})
Groupboxes.Self_Interactions:AddDropdown("AutoInteractIgnoreList", {
	Text = "Ignore List",
	Values = { "Glitch Fragments", "Jeff Items", "Dropped Items", "Currency", "Minecarts", "Locks" },
	Default = { "Glitch Fragments", "Jeff Items", "Dropped Items" },
	Multi = true, AllowNull = true
})
Groupboxes.Self_Automation:AddDivider()
Groupboxes.Self_Interactions:AddToggle("AutoClosetToggle", {
	Text = "Auto Closet", Default = false,
	Tooltip = "Automatically hides in a nearby closet when an entity is near."
})
Toggles.AutoClosetToggle:AddKeyPicker("AutoClosetKeybind", {
	Text = "Auto Closet", Default = "Q", Mode = "Toggle", SyncToggleState = true
})
Groupboxes.Self_Interactions:AddDropdown("AutoClosetEntityList", {
	Text = "Ignore List",
	Values = { "Rush", "Ambush", "Blitz", "DronesStampede", "Scribbles", "A-60", "A-120", "AR0xMBUSH", "RNIUSHCG==" },
	Multi = true, AllowNull = true
})
Groupboxes.Self_Interactions:AddToggle("SpectateEntityToggle", {
	Text = "Spectate Entity",
	Default = false,
	Tooltip = "Spectates the entity while auto hiding."
})
Groupboxes.Self_Interactions:AddDropdown("SpecateEntityMode", {
	Values = {"Player to Entity", "Entity to Player"},
	Default = 1,
	AllowNull = true
})

Groupboxes.Self_Misc = Tabs.General:AddRightGroupbox("Miscellaneous")
Groupboxes.Self_Misc:AddButton({
	Text = "Play Again", Tooltip = "Makes you join a new run, click again to cancel.", DoubleClick = true,
	Func = function() RemotesFolder.PlayAgain:FireServer() end
})
Groupboxes.Self_Misc:AddButton({
	Text = "Return to Lobby", Tooltip = "Makes you teleport back to the lobby.", DoubleClick = true,
	Func = function() RemotesFolder.Lobby:FireServer() end
})
Groupboxes.Self_Misc:AddButton({
	Text = "Revive",
	Tooltip = "Makes you revive, if you have a revive and haven't already revived in this run.",
	DoubleClick = true,
	Func = function() RemotesFolder.Revive:FireServer() end
})
Groupboxes.Self_Misc:AddButton({
	Text = "Reset Character",
	Tooltip = "Kills your character on the server. (takes around 20 seconds if replicatesignal isn't supported)",
	DoubleClick = true,
	Func = function()
		Globals.SelfKilled = true
		if Functions.CheckCompatability({"replicatesignal"}) then
			Abysall.Environment.replicatesignal(LocalPlayer.Kill)
		else
			if RemotesFolder:FindFirstChild("Underwater") then
				RemotesFolder.Underwater:FireServer(true)
			else
				Humanoid.Health = 0
			end
		end
	end
})


Tabs.General:UpdateWarningBox({
	Visible = true,
	Title = "Risk Warning",
	Text = "Features highlighted in red are risky.",
})


Toggles.SkipSeekHotel:OnChanged(function(Value)
	if not Value then return end
	if Floor ~= "Hotel" then return end

	task.spawn(function()
		print("started")

		local currentRooms

		repeat
			if not Toggles.SkipSeekHotel.Value or Floor ~= "Hotel" then
				return
			end
			currentRooms = workspace:FindFirstChild("CurrentRooms")
			task.wait()
		until currentRooms

		print("got currentrooms")

		local lastTriggerRoom = nil

		while Toggles.SkipSeekHotel.Value and Floor == "Hotel" do
			local triggerRoom = nil

			print("waiting for trigger")

			repeat
				if not Toggles.SkipSeekHotel.Value or Floor ~= "Hotel" then
					return
				end

				currentRooms = workspace:FindFirstChild("CurrentRooms")
				local currentRoomNum = tonumber(LocalPlayer:GetAttribute("CurrentRoom"))

				if currentRoomNum and currentRoomNum ~= lastTriggerRoom then
					local room = currentRooms and currentRooms:FindFirstChild(tostring(currentRoomNum))
					if room then
						local trigger = room:WaitForChild("TriggerEventCollision", 0.5)
						if trigger then
							triggerRoom = currentRoomNum
							print("found trigger in", triggerRoom)
						end
					end
				end

				task.wait()
			until triggerRoom

			lastTriggerRoom = triggerRoom

			local roomNum = triggerRoom

			while Toggles.SkipSeekHotel.Value and Floor == "Hotel" do
				roomNum += 1
				print("looking for room", roomNum)

				local room
				repeat
					if not Toggles.SkipSeekHotel.Value or Floor ~= "Hotel" then
						return
					end
					currentRooms = workspace:FindFirstChild("CurrentRooms")
					room = currentRooms and currentRooms:FindFirstChild(tostring(roomNum))
					task.wait()
				until room

				print("found room", roomNum)

				local hasSeekArm = false
				local assets = room:FindFirstChild("Assets")
				if assets then
					for _, child in ipairs(assets:GetChildren()) do
						if child.Name == "Seek_Arm" then
							hasSeekArm = true
							print("found seek arm")
							break
						end
					end
				end

				local door
				repeat
					if not Toggles.SkipSeekHotel.Value or Floor ~= "Hotel" then
						return
					end
					door = room:FindFirstChild("Door", true)
					task.wait()
				until door

				print("found door, teleporting")

				repeat
					if not Toggles.SkipSeekHotel.Value or Floor ~= "Hotel" then
						return
					end
					if Character then
						Character:PivotTo(door:GetPivot())
					end
					task.wait()
				until door:GetAttribute("Opened") == true

				print("door opened")

				if hasSeekArm then
					if not Character then
						return
					end

					print("voiding")

					local voidCFrame = Character:GetPivot() + Vector3.new(0, -2500, 0)

					task.wait(0.25)

					for _ = 1, 20 do
						Character:PivotTo(voidCFrame)
						task.wait()
					end

					task.wait(0.3)

					for _ = 1, 15 do
						Character:PivotTo(voidCFrame)
						task.wait()
					end

					task.wait(0.2)

					for _ = 1, 10 do
						Character:PivotTo(voidCFrame)
						task.wait()
					end

					print("done voiding")
					break
				end
			end
		end
	end)
end)

Toggles.AutoLibrary:OnChanged(function(AutoLibraryEnabled)
	if AutoLibraryConnection then
		task.cancel(AutoLibraryConnection)
		AutoLibraryConnection = nil
	end

	if AutoLibraryRoomConnection then
		AutoLibraryRoomConnection:Disconnect()
		AutoLibraryRoomConnection = nil
	end

	if not AutoLibraryEnabled then
		return
	end

	AutoLibraryConnection = task.spawn(function()
		local AutoLibraryPlayers = game:GetService("Players")
		local AutoLibraryLocalPlayer = AutoLibraryPlayers.LocalPlayer
		local AutoLibraryCharacter = AutoLibraryLocalPlayer.Character or AutoLibraryLocalPlayer.CharacterAdded:Wait()
		local AutoLibraryHumanoidRootPart = AutoLibraryCharacter:WaitForChild("HumanoidRootPart")

		local AutoLibraryCurrentRooms = workspace:WaitForChild("CurrentRooms")
		local AutoLibraryRoom50 = AutoLibraryCurrentRooms:WaitForChild("50")
		local AutoLibraryLiveHintBooks = {}
		local AutoLibraryHintPaperObtained = false

		local function AutoLibraryIsInRoom50(AutoLibraryObject)
			return AutoLibraryObject
				and AutoLibraryObject:IsDescendantOf(AutoLibraryRoom50)
				and AutoLibraryObject:IsDescendantOf(AutoLibraryCurrentRooms)
				and AutoLibraryObject:IsDescendantOf(workspace)
		end

		local function AutoLibraryIsActuallyInRoom50()
			return tonumber(AutoLibraryLocalPlayer:GetAttribute("CurrentRoom")) == 50
		end

		while AutoLibraryEnabled and not AutoLibraryIsActuallyInRoom50() do
			task.wait(0.05)
		end

		if not AutoLibraryEnabled then
			return
		end

		local function AutoLibraryHasHintPaper()
			AutoLibraryCharacter = AutoLibraryLocalPlayer.Character

			if not AutoLibraryCharacter then
				return false
			end

			local AutoLibraryBackpackPaper = AutoLibraryLocalPlayer.Backpack:FindFirstChild("LibraryHintPaper", true)
			local AutoLibraryCharacterPaper = AutoLibraryCharacter:FindFirstChild("LibraryHintPaper", true)

			return AutoLibraryBackpackPaper ~= nil or AutoLibraryCharacterPaper ~= nil
		end

		local function AutoLibraryGetObjectCFrame(AutoLibraryObject)
			if not AutoLibraryIsActuallyInRoom50() then
				return nil
			end

			if not AutoLibraryIsInRoom50(AutoLibraryObject) then
				return nil
			end

			if AutoLibraryObject:IsA("Model") then
				return AutoLibraryObject:GetPivot()
			elseif AutoLibraryObject:IsA("BasePart") then
				return AutoLibraryObject.CFrame
			end

			local AutoLibraryObjectPart = AutoLibraryObject:FindFirstChildWhichIsA("BasePart", true)

			if AutoLibraryObjectPart then
				return AutoLibraryObjectPart.CFrame
			end

			return nil
		end

		local function AutoLibraryFindBooks(AutoLibraryObject)
			if not AutoLibraryIsActuallyInRoom50() then
				return
			end

			if not AutoLibraryIsInRoom50(AutoLibraryObject) then
				return
			end

			if AutoLibraryObject.Name == "LiveHintBook" then
				if not table.find(AutoLibraryLiveHintBooks, AutoLibraryObject) then
					table.insert(AutoLibraryLiveHintBooks, AutoLibraryObject)
				end
			end

			for _, AutoLibraryDescendant in ipairs(AutoLibraryObject:GetDescendants()) do
				if AutoLibraryDescendant.Name == "LiveHintBook"
					and AutoLibraryIsInRoom50(AutoLibraryDescendant) then

					if not table.find(AutoLibraryLiveHintBooks, AutoLibraryDescendant) then
						table.insert(AutoLibraryLiveHintBooks, AutoLibraryDescendant)
					end
				end
			end
		end

		for _, AutoLibraryDescendant in ipairs(AutoLibraryRoom50:GetDescendants()) do
			if not AutoLibraryEnabled or not AutoLibraryIsActuallyInRoom50() then
				return
			end

			if AutoLibraryDescendant.Name == "LiveHintBook"
				and AutoLibraryIsInRoom50(AutoLibraryDescendant) then

				if not table.find(AutoLibraryLiveHintBooks, AutoLibraryDescendant) then
					table.insert(AutoLibraryLiveHintBooks, AutoLibraryDescendant)
				end
			end
		end

		AutoLibraryRoomConnection = AutoLibraryRoom50.DescendantAdded:Connect(function(AutoLibraryAddedObject)
			if not AutoLibraryEnabled then
				return
			end

			if not AutoLibraryIsActuallyInRoom50() then
				return
			end

			if not AutoLibraryIsInRoom50(AutoLibraryAddedObject) then
				return
			end

			AutoLibraryFindBooks(AutoLibraryAddedObject)
		end)

		while AutoLibraryEnabled
			and AutoLibraryIsActuallyInRoom50()
			and #AutoLibraryLiveHintBooks < 3 do

			for _, AutoLibraryDescendant in ipairs(AutoLibraryRoom50:GetDescendants()) do
				if not AutoLibraryEnabled or not AutoLibraryIsActuallyInRoom50() then
					return
				end

				if AutoLibraryDescendant.Name == "LiveHintBook"
					and AutoLibraryIsInRoom50(AutoLibraryDescendant)
					and not table.find(AutoLibraryLiveHintBooks, AutoLibraryDescendant) then

					table.insert(AutoLibraryLiveHintBooks, AutoLibraryDescendant)
				end
			end

			if #AutoLibraryLiveHintBooks >= 3 then
				break
			end

			task.wait(0.05)
		end

		while AutoLibraryEnabled
			and AutoLibraryIsActuallyInRoom50()
			and not AutoLibraryHintPaperObtained do

			if AutoLibraryHasHintPaper() then
				AutoLibraryHintPaperObtained = true
				break
			end

			for AutoLibraryIndex = #AutoLibraryLiveHintBooks, 1, -1 do
				if not AutoLibraryIsActuallyInRoom50() then
					return
				end

				local AutoLibraryLiveHintBook = AutoLibraryLiveHintBooks[AutoLibraryIndex]

				if not AutoLibraryIsInRoom50(AutoLibraryLiveHintBook) then
					table.remove(AutoLibraryLiveHintBooks, AutoLibraryIndex)
					continue
				end

				while AutoLibraryEnabled
					and AutoLibraryIsActuallyInRoom50()
					and not AutoLibraryHintPaperObtained
					and AutoLibraryLiveHintBook.Parent
					and AutoLibraryIsInRoom50(AutoLibraryLiveHintBook) do

					if AutoLibraryHasHintPaper() then
						AutoLibraryHintPaperObtained = true
						break
					end

					AutoLibraryCharacter = AutoLibraryLocalPlayer.Character or AutoLibraryLocalPlayer.CharacterAdded:Wait()
					AutoLibraryHumanoidRootPart = AutoLibraryCharacter:FindFirstChild("HumanoidRootPart")

					if not AutoLibraryHumanoidRootPart then
						task.wait()
						continue
					end

					local AutoLibraryBookCFrame = AutoLibraryGetObjectCFrame(AutoLibraryLiveHintBook)

					if AutoLibraryBookCFrame
						and AutoLibraryIsActuallyInRoom50()
						and AutoLibraryIsInRoom50(AutoLibraryLiveHintBook) then

						AutoLibraryHumanoidRootPart.CFrame = AutoLibraryBookCFrame
					end

					for _, AutoLibraryPromptDescendant in ipairs(AutoLibraryLiveHintBook:GetDescendants()) do
						if AutoLibraryPromptDescendant:IsA("ProximityPrompt")
							and AutoLibraryIsInRoom50(AutoLibraryPromptDescendant)
							and AutoLibraryIsActuallyInRoom50() then

							fireproximityprompt(AutoLibraryPromptDescendant)
						end
					end

					task.wait(0.05)
				end

				if AutoLibraryHintPaperObtained then
					break
				end
			end

			if AutoLibraryHasHintPaper() then
				AutoLibraryHintPaperObtained = true
				break
			end

			local AutoLibraryHintPaper = AutoLibraryRoom50:FindFirstChild("LibraryHintPaper", true)

			if AutoLibraryHintPaper
				and AutoLibraryIsInRoom50(AutoLibraryHintPaper)
				and AutoLibraryIsActuallyInRoom50() then

				while AutoLibraryEnabled
					and AutoLibraryIsActuallyInRoom50()
					and not AutoLibraryHintPaperObtained
					and AutoLibraryHintPaper.Parent
					and AutoLibraryIsInRoom50(AutoLibraryHintPaper) do

					if AutoLibraryHasHintPaper() then
						AutoLibraryHintPaperObtained = true
						break
					end

					AutoLibraryCharacter = AutoLibraryLocalPlayer.Character or AutoLibraryLocalPlayer.CharacterAdded:Wait()
					AutoLibraryHumanoidRootPart = AutoLibraryCharacter:FindFirstChild("HumanoidRootPart")

					if not AutoLibraryHumanoidRootPart then
						task.wait()
						continue
					end

					local AutoLibraryPaperCFrame = AutoLibraryGetObjectCFrame(AutoLibraryHintPaper)

					if AutoLibraryPaperCFrame
						and AutoLibraryIsActuallyInRoom50()
						and AutoLibraryIsInRoom50(AutoLibraryHintPaper) then

						AutoLibraryHumanoidRootPart.CFrame = AutoLibraryPaperCFrame * CFrame.new(0, 5, 0)
					end

					for _, AutoLibraryPromptDescendant in ipairs(AutoLibraryHintPaper:GetDescendants()) do
						if AutoLibraryPromptDescendant:IsA("ProximityPrompt")
							and AutoLibraryIsInRoom50(AutoLibraryPromptDescendant)
							and AutoLibraryIsActuallyInRoom50() then

							fireproximityprompt(AutoLibraryPromptDescendant)
						end
					end

					task.wait(0.05)
				end
			end

			task.wait(0.05)
		end
	end)
end)

Toggles.AutoBreakerRoom:OnChanged(function(AutoBreakerRoomEnabled)
	if AutoBreakerRoomConnection then
		task.cancel(AutoBreakerRoomConnection)
		AutoBreakerRoomConnection = nil
	end

	if AutoBreakerRoomRoomConnection then
		AutoBreakerRoomRoomConnection:Disconnect()
		AutoBreakerRoomRoomConnection = nil
	end

	if not AutoBreakerRoomEnabled then
		return
	end

	local AutoBreakerRoomGateFireTime = 5
	local AutoBreakerRoomWaitAfterLever = 5
	local AutoBreakerRoomBreakerSecondTime = 10
	local AutoBreakerRoomWaitBeforeWeb = 4
	local AutoBreakerRoomWebDuration = 20

	AutoBreakerRoomConnection = task.spawn(function()
		local AutoBreakerRoomPlayers = game:GetService("Players")
		local AutoBreakerRoomCurrentRooms = workspace:WaitForChild("CurrentRooms")
		local AutoBreakerRoom100 = AutoBreakerRoomCurrentRooms:WaitForChild("100")

		local function AutoBreakerRoomIsActuallyInRoom100()
			return tonumber(AutoBreakerRoomPlayers.LocalPlayer:GetAttribute("CurrentRoom")) == 100
		end

		local function AutoBreakerRoomIsInRoom100(AutoBreakerRoomObject)
			return AutoBreakerRoomObject
				and AutoBreakerRoomObject.Parent
				and AutoBreakerRoomObject:IsDescendantOf(AutoBreakerRoom100)
				and AutoBreakerRoomObject:IsDescendantOf(AutoBreakerRoomCurrentRooms)
		end

		local function AutoBreakerRoomGetObjectCFrame(AutoBreakerRoomObject)
			if not AutoBreakerRoomIsActuallyInRoom100() or not AutoBreakerRoomIsInRoom100(AutoBreakerRoomObject) then
				return nil
			end

			if AutoBreakerRoomObject:IsA("Model") then
				return AutoBreakerRoomObject:GetPivot()
			elseif AutoBreakerRoomObject:IsA("BasePart") then
				return AutoBreakerRoomObject.CFrame
			end

			local AutoBreakerRoomPart = AutoBreakerRoomObject:FindFirstChildWhichIsA("BasePart", true)
			return AutoBreakerRoomPart and AutoBreakerRoomPart.CFrame
		end

		local function AutoBreakerRoomGetHRP()
			local AutoBreakerRoomCharacter = AutoBreakerRoomPlayers.LocalPlayer.Character
			return AutoBreakerRoomCharacter and AutoBreakerRoomCharacter:FindFirstChild("HumanoidRootPart")
		end

		local function AutoBreakerRoomActivate(AutoBreakerRoomObject)
			if not AutoBreakerRoomObject then
				return
			end

			if AutoBreakerRoomObject:IsA("ProximityPrompt") then
				fireproximityprompt(AutoBreakerRoomObject)
				return
			end

			for _, AutoBreakerRoomDescendant in ipairs(AutoBreakerRoomObject:GetDescendants()) do
				if AutoBreakerRoomDescendant:IsA("ProximityPrompt") then
					fireproximityprompt(AutoBreakerRoomDescendant)
				end
			end
		end

		local function AutoBreakerRoomConstantTPAndActivate(AutoBreakerRoomTarget, AutoBreakerRoomDuration, AutoBreakerRoomInterval, AutoBreakerRoomOffset)
			AutoBreakerRoomInterval = AutoBreakerRoomInterval or 0.04
			AutoBreakerRoomOffset = AutoBreakerRoomOffset or CFrame.new()
			local AutoBreakerRoomEndTime = os.clock() + (AutoBreakerRoomDuration or 3)

			while AutoBreakerRoomEnabled
				and AutoBreakerRoomIsActuallyInRoom100()
				and AutoBreakerRoomIsInRoom100(AutoBreakerRoomTarget)
				and os.clock() < AutoBreakerRoomEndTime do

				local AutoBreakerRoomHRP = AutoBreakerRoomGetHRP()
				local AutoBreakerRoomCF = AutoBreakerRoomGetObjectCFrame(AutoBreakerRoomTarget)

				if AutoBreakerRoomHRP and AutoBreakerRoomCF then
					AutoBreakerRoomHRP.CFrame = AutoBreakerRoomCF * AutoBreakerRoomOffset
				end

				AutoBreakerRoomActivate(AutoBreakerRoomTarget)
				task.wait(AutoBreakerRoomInterval)
			end
		end

		while AutoBreakerRoomEnabled do
			while AutoBreakerRoomEnabled and not AutoBreakerRoomIsActuallyInRoom100() do
				task.wait(0.1)
			end

			if not AutoBreakerRoomEnabled then
				return
			end

			local AutoBreakerRoomPoles = {}

			while AutoBreakerRoomEnabled and AutoBreakerRoomIsActuallyInRoom100() do
				AutoBreakerRoomPoles = {}

				for _, AutoBreakerRoomDescendant in ipairs(AutoBreakerRoom100:GetDescendants()) do
					if AutoBreakerRoomDescendant.Name == "LiveBreakerPolePickup" and AutoBreakerRoomIsInRoom100(AutoBreakerRoomDescendant) then
						if not table.find(AutoBreakerRoomPoles, AutoBreakerRoomDescendant) then
							table.insert(AutoBreakerRoomPoles, AutoBreakerRoomDescendant)
						end
					end
				end

				if #AutoBreakerRoomPoles == 0 then
					break
				end

				for _, AutoBreakerRoomPole in ipairs(AutoBreakerRoomPoles) do
					if not AutoBreakerRoomEnabled or not AutoBreakerRoomIsActuallyInRoom100() then
						break
					end

					if AutoBreakerRoomIsInRoom100(AutoBreakerRoomPole) then
						AutoBreakerRoomConstantTPAndActivate(AutoBreakerRoomPole, 2.8, 0.03)
						task.wait(0.12)
					end
				end

				task.wait(0.05)
			end

			if not AutoBreakerRoomEnabled or not AutoBreakerRoomIsActuallyInRoom100() then
				continue
			end

			local AutoBreakerRoomIndustrialGate = AutoBreakerRoom100:FindFirstChild("IndustrialGate")
			local AutoBreakerRoomBox = AutoBreakerRoomIndustrialGate and AutoBreakerRoomIndustrialGate:FindFirstChild("Box")
			local AutoBreakerRoomLever = AutoBreakerRoomBox and AutoBreakerRoomBox:FindFirstChild("Lever")
			local AutoBreakerRoomActivateEventPrompt = AutoBreakerRoomBox and AutoBreakerRoomBox:FindFirstChild("ActivateEventPrompt")

			if AutoBreakerRoomActivateEventPrompt and AutoBreakerRoomLever then
				local function AutoBreakerRoomGetLeverCFrame()
					if AutoBreakerRoomLever:IsA("Model") then
						return AutoBreakerRoomLever:GetPivot()
					elseif AutoBreakerRoomLever:IsA("BasePart") then
						return AutoBreakerRoomLever.CFrame
					end
					local AutoBreakerRoomPart = AutoBreakerRoomLever:FindFirstChildWhichIsA("BasePart", true)
					return AutoBreakerRoomPart and AutoBreakerRoomPart.CFrame
				end

				local AutoBreakerRoomInitialLeverCFrame = AutoBreakerRoomGetLeverCFrame()
				local AutoBreakerRoomLeverEndTime = os.clock() + 10

				while AutoBreakerRoomEnabled
					and AutoBreakerRoomIsActuallyInRoom100()
					and AutoBreakerRoomIsInRoom100(AutoBreakerRoomLever)
					and os.clock() < AutoBreakerRoomLeverEndTime do

					local AutoBreakerRoomCurrentLeverCFrame = AutoBreakerRoomGetLeverCFrame()

					if AutoBreakerRoomCurrentLeverCFrame and AutoBreakerRoomInitialLeverCFrame
						and AutoBreakerRoomCurrentLeverCFrame ~= AutoBreakerRoomInitialLeverCFrame then
						break
					end

					local AutoBreakerRoomHRP = AutoBreakerRoomGetHRP()
					local AutoBreakerRoomCF = AutoBreakerRoomGetObjectCFrame(AutoBreakerRoomBox)

					if AutoBreakerRoomHRP and AutoBreakerRoomCF then
						AutoBreakerRoomHRP.CFrame = AutoBreakerRoomCF
					end

					AutoBreakerRoomActivate(AutoBreakerRoomActivateEventPrompt)
					task.wait(0.04)
				end
			end

			if not AutoBreakerRoomEnabled or not AutoBreakerRoomIsActuallyInRoom100() then
				continue
			end

			task.wait(AutoBreakerRoomWaitAfterLever)

			if not AutoBreakerRoomEnabled or not AutoBreakerRoomIsActuallyInRoom100() then
				continue
			end

			local AutoBreakerRoomElevatorBreakerEmpty = AutoBreakerRoom100:FindFirstChild("ElevatorBreakerEmpty")
			if not AutoBreakerRoomElevatorBreakerEmpty then
				continue
			end

			local AutoBreakerRoomBreakerPrompt = AutoBreakerRoomElevatorBreakerEmpty:FindFirstChild("Prompt")
			if not AutoBreakerRoomBreakerPrompt then
				continue
			end

			local AutoBreakerRoomBreakerOffset = CFrame.new(0, -1.8, 0)

			while AutoBreakerRoomEnabled and AutoBreakerRoomIsActuallyInRoom100() do
				if AutoBreakerRoomElevatorBreakerEmpty:FindFirstChild("BreakerSwitchInBox") then
					break
				end

				local AutoBreakerRoomHRP = AutoBreakerRoomGetHRP()
				local AutoBreakerRoomCF = AutoBreakerRoomGetObjectCFrame(AutoBreakerRoomElevatorBreakerEmpty)

				if AutoBreakerRoomHRP and AutoBreakerRoomCF then
					AutoBreakerRoomHRP.CFrame = AutoBreakerRoomCF * AutoBreakerRoomBreakerOffset
				end

				AutoBreakerRoomActivate(AutoBreakerRoomBreakerPrompt)
				task.wait(0.04)
			end

			if not AutoBreakerRoomEnabled or not AutoBreakerRoomIsActuallyInRoom100() then
				continue
			end

			task.wait(10)

			AutoBreakerRoomConstantTPAndActivate(
				AutoBreakerRoomElevatorBreakerEmpty,
				AutoBreakerRoomBreakerSecondTime,
				0.04,
				AutoBreakerRoomBreakerOffset
			)

			task.wait(AutoBreakerRoomWaitBeforeWeb)

			if not AutoBreakerRoomEnabled or not AutoBreakerRoomIsActuallyInRoom100() then
				continue
			end

			local AutoBreakerRoomElevatorCar = AutoBreakerRoom100:FindFirstChild("ElevatorCar")
			local AutoBreakerRoomWeb = AutoBreakerRoomElevatorCar and AutoBreakerRoomElevatorCar:FindFirstChild("Web", true)

			if AutoBreakerRoomWeb then
				local AutoBreakerRoomEndTime = os.clock() + AutoBreakerRoomWebDuration

				while AutoBreakerRoomEnabled and AutoBreakerRoomIsActuallyInRoom100() and os.clock() < AutoBreakerRoomEndTime do
					local AutoBreakerRoomHRP = AutoBreakerRoomGetHRP()
					local AutoBreakerRoomCF = AutoBreakerRoomGetObjectCFrame(AutoBreakerRoomWeb)

					if AutoBreakerRoomHRP and AutoBreakerRoomCF then
						AutoBreakerRoomHRP.CFrame = AutoBreakerRoomCF
					end

					task.wait(0.04)
				end
			end

			while AutoBreakerRoomEnabled and AutoBreakerRoomIsActuallyInRoom100() do
				task.wait(0.5)
			end
		end
	end)
end)



local AutoHotelConnection
local AutoHotelLibraryConnection
local AutoHotelLibraryRoomConnection
local AutoHotelSeekConnection
local AutoHotelEntityPause = false
local AutoHotelRoomProcessTime = 0.5
local AutoHotelProcessedRooms = {}

local AutoHotelEntityNames = {
	["RushMoving"] = true,
	["Scribbles"] = true,
	["BashMoving"] = true,
	["DronesStampede"] = true,
	["AmbushMoving"] = true,
	["A60"] = true,
	["A120"] = true,
	["GlitchRush"] = true,
	["GlitchAmbush"] = true,
	["BackdoorRush"] = true,
	["CustomEntity"] = true,
}

local function AutoHotelIsEntityPresent()
	if Toggles.AutoHotelIgnoreEntities and Toggles.AutoHotelIgnoreEntities.Value then
		return false
	end
	for _, AutoHotelChild in ipairs(workspace:GetChildren()) do
		if AutoHotelEntityNames[AutoHotelChild.Name] then
			return true
		end
	end
	return false
end

local function AutoHotelWaitForEntities(AutoHotelSeconds)
	if Toggles.AutoHotelIgnoreEntities and Toggles.AutoHotelIgnoreEntities.Value then
		return
	end

	task.wait(AutoHotelSeconds or 5)

	while AutoHotelIsEntityPresent() do
		task.wait(0.15)
	end
end

local function AutoHotelGetNextClosedDoor()
	if not Character then return nil, nil end

	local AutoHotelGameData = game:GetService("ReplicatedStorage"):FindFirstChild("GameData")
	if not AutoHotelGameData then return nil, nil end

	local AutoHotelLatestRoom = AutoHotelGameData:FindFirstChild("LatestRoom")
	if not AutoHotelLatestRoom then return nil, nil end

	local AutoHotelStartRoom = AutoHotelLatestRoom.Value
	local AutoHotelBestDoor, AutoHotelBestNumber = nil, math.huge
	local AutoHotelCurrentRooms = workspace:FindFirstChild("CurrentRooms")

	if AutoHotelCurrentRooms then
		for _, AutoHotelRoom in ipairs(AutoHotelCurrentRooms:GetChildren()) do
			local AutoHotelRoomNum = tonumber(AutoHotelRoom.Name)
			if AutoHotelRoomNum and AutoHotelRoomNum ~= 100 and AutoHotelRoomNum >= AutoHotelStartRoom and AutoHotelRoomNum < AutoHotelBestNumber then
				local AutoHotelDoor = AutoHotelRoom:FindFirstChild("Door")
				if AutoHotelDoor and AutoHotelDoor:IsA("Model") then
					local AutoHotelOpenAttr = AutoHotelDoor:GetAttribute("Open")
					if AutoHotelOpenAttr == false or AutoHotelOpenAttr == nil then
						AutoHotelBestNumber = AutoHotelRoomNum
						AutoHotelBestDoor = AutoHotelDoor
					end
				end
			end
		end
	end

	return AutoHotelBestDoor, AutoHotelBestNumber
end

local function AutoHotelFindKeyObtain(AutoHotelRoom)
	local AutoHotelFound = nil
	local function AutoHotelScan(AutoHotelParent)
		if AutoHotelFound then return end
		for _, AutoHotelChild in ipairs(AutoHotelParent:GetChildren()) do
			if AutoHotelChild.Name == "KeyObtain" then
				AutoHotelFound = AutoHotelChild
				return
			end
			AutoHotelScan(AutoHotelChild)
			if AutoHotelFound then return end
		end
	end
	AutoHotelScan(AutoHotelRoom)
	return AutoHotelFound
end

local function AutoHotelHandleKey(AutoHotelRoomNum)
	local AutoHotelCurrentRooms = workspace:FindFirstChild("CurrentRooms")
	if not AutoHotelCurrentRooms then return false end

	local AutoHotelRoom = AutoHotelCurrentRooms:FindFirstChild(tostring(AutoHotelRoomNum))
	if not AutoHotelRoom then return false end

	local AutoHotelDoor = AutoHotelRoom:FindFirstChild("Door")
	if not AutoHotelDoor or not AutoHotelDoor:FindFirstChild("Lock") then
		return false
	end

	local AutoHotelKeyObtain = AutoHotelFindKeyObtain(AutoHotelRoom)
	if not AutoHotelKeyObtain then return false end

	local AutoHotelStart = tick()
	while tick() - AutoHotelStart < 12 do
		if LocalPlayer.Backpack:FindFirstChild("Key") or (Character and Character:FindFirstChild("Key")) then
			return true
		end

		if Character then
			Character:PivotTo(AutoHotelKeyObtain:GetPivot())
		end

		for _, AutoHotelDesc in ipairs(AutoHotelKeyObtain:GetDescendants()) do
			if AutoHotelDesc:IsA("ProximityPrompt") then
				fireproximityprompt(AutoHotelDesc)
			end
		end

		task.wait(0.12)
	end
	return false
end

local function AutoHotelProcessRoom(AutoHotelRoomNum)
	if AutoHotelProcessedRooms[AutoHotelRoomNum] then
		return
	end
	task.wait(AutoHotelRoomProcessTime)
	AutoHotelProcessedRooms[AutoHotelRoomNum] = true
end

local function AutoHotelRunLibrary()
	local AutoHotelCurrentRooms = workspace:WaitForChild("CurrentRooms")
	local AutoHotelRoom50 = AutoHotelCurrentRooms:WaitForChild("50")
	local AutoHotelLiveHintBooks = {}
	local AutoHotelHintPaperObtained = false

	local function AutoHotelIsInRoom50(AutoHotelObj)
		return AutoHotelObj and AutoHotelObj:IsDescendantOf(AutoHotelRoom50)
	end

	local function AutoHotelIsActuallyInRoom50()
		return tonumber(LocalPlayer:GetAttribute("CurrentRoom")) == 50
	end

	while Toggles.AutoHotel.Value and not AutoHotelIsActuallyInRoom50() do
		task.wait(0.1)
	end
	if not Toggles.AutoHotel.Value then return end

	AutoHotelWaitForEntities(5)

	local function AutoHotelHasHintPaper()
		local AutoHotelChar = LocalPlayer.Character
		if not AutoHotelChar then return false end
		return LocalPlayer.Backpack:FindFirstChild("LibraryHintPaper", true) or AutoHotelChar:FindFirstChild("LibraryHintPaper", true)
	end

	local function AutoHotelGetCFrame(AutoHotelObj)
		if not AutoHotelIsActuallyInRoom50() or not AutoHotelIsInRoom50(AutoHotelObj) then return nil end
		if AutoHotelObj:IsA("Model") then return AutoHotelObj:GetPivot() end
		if AutoHotelObj:IsA("BasePart") then return AutoHotelObj.CFrame end
		local AutoHotelPart = AutoHotelObj:FindFirstChildWhichIsA("BasePart", true)
		return AutoHotelPart and AutoHotelPart.CFrame
	end

	local function AutoHotelCollectBooks()
		for _, AutoHotelDesc in ipairs(AutoHotelRoom50:GetDescendants()) do
			if AutoHotelDesc.Name == "LiveHintBook" and AutoHotelIsInRoom50(AutoHotelDesc) and not table.find(AutoHotelLiveHintBooks, AutoHotelDesc) then
				table.insert(AutoHotelLiveHintBooks, AutoHotelDesc)
			end
		end
	end

	AutoHotelCollectBooks()

	AutoHotelLibraryRoomConnection = AutoHotelRoom50.DescendantAdded:Connect(function(AutoHotelAdded)
		if Toggles.AutoHotel.Value and AutoHotelIsActuallyInRoom50() and AutoHotelIsInRoom50(AutoHotelAdded) then
			if AutoHotelAdded.Name == "LiveHintBook" and not table.find(AutoHotelLiveHintBooks, AutoHotelAdded) then
				table.insert(AutoHotelLiveHintBooks, AutoHotelAdded)
			end
		end
	end)

	while Toggles.AutoHotel.Value and AutoHotelIsActuallyInRoom50() and #AutoHotelLiveHintBooks < 3 do
		AutoHotelCollectBooks()
		if #AutoHotelLiveHintBooks >= 3 then break end
		task.wait(0.1)
	end

	while Toggles.AutoHotel.Value and AutoHotelIsActuallyInRoom50() and not AutoHotelHintPaperObtained do
		if AutoHotelHasHintPaper() then
			AutoHotelHintPaperObtained = true
			break
		end

		for AutoHotelIndex = #AutoHotelLiveHintBooks, 1, -1 do
			local AutoHotelBook = AutoHotelLiveHintBooks[AutoHotelIndex]
			if not AutoHotelIsInRoom50(AutoHotelBook) then
				table.remove(AutoHotelLiveHintBooks, AutoHotelIndex)
				continue
			end

			while Toggles.AutoHotel.Value and AutoHotelIsActuallyInRoom50() and not AutoHotelHintPaperObtained and AutoHotelBook.Parent and AutoHotelIsInRoom50(AutoHotelBook) do
				if AutoHotelHasHintPaper() then
					AutoHotelHintPaperObtained = true
					break
				end

				local AutoHotelChar = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
				local AutoHotelHRP = AutoHotelChar:FindFirstChild("HumanoidRootPart")
				if not AutoHotelHRP then
					task.wait()
					continue
				end

				local AutoHotelCF = AutoHotelGetCFrame(AutoHotelBook)
				if AutoHotelCF then
					AutoHotelHRP.CFrame = AutoHotelCF
				end

				for _, AutoHotelPrompt in ipairs(AutoHotelBook:GetDescendants()) do
					if AutoHotelPrompt:IsA("ProximityPrompt") then
						fireproximityprompt(AutoHotelPrompt)
					end
				end
				task.wait(0.08)
			end
			if AutoHotelHintPaperObtained then break end
		end

		if AutoHotelHasHintPaper() then
			AutoHotelHintPaperObtained = true
			break
		end

		local AutoHotelPaper = AutoHotelRoom50:FindFirstChild("LibraryHintPaper", true)
		if AutoHotelPaper and AutoHotelIsInRoom50(AutoHotelPaper) then
			while Toggles.AutoHotel.Value and AutoHotelIsActuallyInRoom50() and not AutoHotelHintPaperObtained and AutoHotelPaper.Parent do
				if AutoHotelHasHintPaper() then
					AutoHotelHintPaperObtained = true
					break
				end

				local AutoHotelChar = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
				local AutoHotelHRP = AutoHotelChar:FindFirstChild("HumanoidRootPart")
				if AutoHotelHRP then
					local AutoHotelCF = AutoHotelGetCFrame(AutoHotelPaper)
					if AutoHotelCF then
						AutoHotelHRP.CFrame = AutoHotelCF * CFrame.new(0, 5, 0)
					end
				end

				for _, AutoHotelPrompt in ipairs(AutoHotelPaper:GetDescendants()) do
					if AutoHotelPrompt:IsA("ProximityPrompt") then
						fireproximityprompt(AutoHotelPrompt)
					end
				end
				task.wait(0.08)
			end
		end
		task.wait(0.1)
	end
end

local function AutoHotelHandleSeek()
	local AutoHotelLastTriggerRoom = nil

	while Toggles.AutoHotel.Value do
		local AutoHotelCurrentRooms = workspace:FindFirstChild("CurrentRooms")
		if not AutoHotelCurrentRooms then
			task.wait(0.2)
			continue
		end

		local TriggerRoomNum = nil

		for _, Room in ipairs(AutoHotelCurrentRooms:GetChildren()) do
			local Num = tonumber(Room.Name)
			if Num and Num ~= AutoHotelLastTriggerRoom then
				local Trigger = Room:FindFirstChild("TriggerEventCollision")
					or Room:FindFirstChild("TriggerEventCollision", true)

				if Trigger then
					TriggerRoomNum = Num
					break
				end
			end
		end

		if not TriggerRoomNum then
			task.wait(0.15)
			continue
		end

		AutoHotelLastTriggerRoom = TriggerRoomNum

		AutoHotelEntityPause = true
		AutoHotelWaitForEntities(10)
		AutoHotelEntityPause = false
	end
end

Toggles.AutoHotel:OnChanged(function(AutoHotelEnabled)
	if AutoHotelConnection then
		task.cancel(AutoHotelConnection)
		AutoHotelConnection = nil
	end
	if AutoHotelLibraryConnection then
		task.cancel(AutoHotelLibraryConnection)
		AutoHotelLibraryConnection = nil
	end
	if AutoHotelLibraryRoomConnection then
		AutoHotelLibraryRoomConnection:Disconnect()
		AutoHotelLibraryRoomConnection = nil
	end
	if AutoHotelSeekConnection then
		task.cancel(AutoHotelSeekConnection)
		AutoHotelSeekConnection = nil
	end

	AutoHotelEntityPause = false
	table.clear(AutoHotelProcessedRooms)

	if not AutoHotelEnabled then return end

	if Options.AutoHotelRoomProcess then
		AutoHotelRoomProcessTime = Options.AutoHotelRoomProcess.Value
		Options.AutoHotelRoomProcess:OnChanged(function(Value)
			AutoHotelRoomProcessTime = Value
		end)
	end

	local AutoHotelCurrentRooms = workspace:FindFirstChild("CurrentRooms")
	if AutoHotelCurrentRooms then
		AutoHotelCurrentRooms.ChildAdded:Connect(function(AutoHotelChild)
			local AutoHotelNum = tonumber(AutoHotelChild.Name)
			if AutoHotelNum then
				AutoHotelProcessRoom(AutoHotelNum)
			end
		end)
	end

	AutoHotelSeekConnection = task.spawn(AutoHotelHandleSeek)

	task.spawn(function()
		while Toggles.AutoHotel.Value do
			if AutoHotelIsEntityPresent() then
				AutoHotelEntityPause = true
				while AutoHotelIsEntityPresent() and Toggles.AutoHotel.Value do
					task.wait(0.15)
				end
				AutoHotelEntityPause = false
			end
			task.wait(0.2)
		end
	end)

	AutoHotelConnection = task.spawn(function()
		while Toggles.AutoHotel.Value do
			if AutoHotelEntityPause then
				task.wait(0.1)
				continue
			end

			local AutoHotelDoor, AutoHotelRoomNum = AutoHotelGetNextClosedDoor()

			if AutoHotelDoor and AutoHotelRoomNum and Character then
				if AutoHotelRoomNum == 50 then
					if not AutoHotelLibraryConnection then
						AutoHotelLibraryConnection = task.spawn(function()
							AutoHotelRunLibrary()
							AutoHotelLibraryConnection = nil
						end)
					end
					task.wait(0.4)
				else
					AutoHotelProcessRoom(AutoHotelRoomNum)
					AutoHotelHandleKey(AutoHotelRoomNum)
					if Character and not AutoHotelEntityPause then
						Character:PivotTo(AutoHotelDoor:GetPivot() * CFrame.new(0, -1, 0))
					end
				end
			end
			task.wait(0.15)
		end
	end)
end)


Groupboxes.Debug = Tabs.General:AddRightGroupbox("Debug")
Groupboxes.Debug:AddButton({
	Text = "Ladder Softlock Fix",
	Tooltip = "Ladder Softlock Fix.",
	Func = function()
   		LocalPlayer:SetAttribute("Climbing", false)
	end
})
Groupboxes.Debug:AddButton({
	Text = "Get Current Floor",
	Tooltip = "Shows the current floor.",
	Func = function()
		local floorV = nil
		pcall(function()
			local gd = Services.ReplicatedStorage:FindFirstChild("GameData")
			local f = gd and gd:FindFirstChild("Floor")
			floorV = f and f.Value
		end)
		Functions.Notify({ Title = "Current Floor", Body = tostring(floorV or "unknown (lobby?)"), Time = 5 })
	end
})
Groupboxes.Debug:AddButton({
	Text = "Get Current Room",
	Tooltip = "Shows the current room number.",
	Func = function()
		local room = nil
		pcall(function() room = LocalPlayer:GetAttribute("CurrentRoom") end)
		if room == nil then pcall(function()
			local gd = Services.ReplicatedStorage:FindFirstChild("GameData")
			local lr = gd and gd:FindFirstChild("LatestRoom")
			room = lr and lr.Value
		end) end
		Functions.Notify({ Title = "Current Room", Body = "Door: " .. tostring(room or "unknown"), Time = 5 })
	end
})
Groupboxes.Debug:AddButton({
	Text = "Void",
	Tooltip = "Teleports your character into the void.",
	Func = function()
		task.spawn(function()
			local char = LocalPlayer.Character
			if not char or not char:FindFirstChild("HumanoidRootPart") then
				Functions.Notify({ Title = "Void", Body = "No character / not in game.", Time = 4 })
				return
			end
			for _ = 1, 20 do
				pcall(function()
					local p = char:GetPivot()
					char:PivotTo(p + Vector3.new(0, -120 - p.Position.Y, 0))
				end)
				task.wait(0.1)
			end
			Functions.Notify({ Title = "Void", Body = "Teleported to the void.", Time = 4 })
		end)
	end
})
Groupboxes.Debug:AddButton({
	Text = "Death",
	Tooltip = "Death",
	Func = function()
		pcall(function()
			Globals.Deathing = true
			local char = LocalPlayer.Character
			if char and char:FindFirstChildOfClass("Humanoid") then
				char:FindFirstChildOfClass("Humanoid").Health = 0
			end
		end)
	end
})
Groupboxes.Debug:AddButton({
	Text = "Exit Closet",
	Tooltip = "Exits the current closet.",
	Func = function()
		pcall(function()
			if RemotesFolder and RemotesFolder:FindFirstChild("CamLock") then
				RemotesFolder.CamLock:FireServer()
			end
		end)
	end
})
local TpNextDoorConnection

local function getNextClosedDoor()
	if not Character then return nil end

	local GameData = game:GetService("ReplicatedStorage"):FindFirstChild("GameData")
	if not GameData then return nil end

	local LatestRoom = GameData:FindFirstChild("LatestRoom")
	if not LatestRoom then return nil end

	local startRoom = LatestRoom.Value
	local bestDoor = nil
	local bestNumber = math.huge

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj.Name == "Door" and obj:IsA("Model") then
			local openAttr = obj:GetAttribute("Open")
			if openAttr == false or openAttr == nil then
				local roomModel = obj.Parent
				local roomNum = tonumber(roomModel and roomModel.Name)

				if roomNum and roomNum >= startRoom and roomNum < bestNumber then
					bestNumber = roomNum
					bestDoor = obj
				end
			end
		end
	end

	return bestDoor
end

Groupboxes.Debug:AddButton({
	Text = "Tp Next Door",
	Tooltip = "Teleports you to the next sequential unopened door.",
	Func = function()
		local door = getNextClosedDoor()
		if door then
			Character:PivotTo(door:GetPivot() * CFrame.new(0, -1, 0))
		end
	end
})

Toggles.TpNextDoor = Groupboxes.Debug:AddToggle("TpNextDoor", {
	Text = "Auto Tp Next Door",
	Tooltip = "Continuously teleports you to the next sequential unopened door.",
	Default = false
})

Toggles.TpNextDoor:OnChanged(function(TpNextDoorEnabled)
	if TpNextDoorConnection then
		task.cancel(TpNextDoorConnection)
		TpNextDoorConnection = nil
	end

	if not TpNextDoorEnabled then
		return
	end

	TpNextDoorConnection = task.spawn(function()
		while Toggles.TpNextDoor.Value do
			local door = getNextClosedDoor()
			if door and Character then
				Character:PivotTo(door:GetPivot() * CFrame.new(0, -1, 0))
			end
			task.wait(0.15)
		end
		TpNextDoorConnection = nil
	end)
end)


Groupboxes.Exploits_Bypass = Tabs.Exploits:AddLeftGroupbox("Bypass / Solve")

Groupboxes.Exploits_Bypass:AddToggle("BypassGiggle",         { Text = "Bypass Giggle",           Default = false, Tooltip = "Prevents 'Giggle' from attacking you." })
Groupboxes.Exploits_Bypass:AddToggle("BypassDupe",           { Text = "Bypass Dupe",             Default = false, Tooltip = "Prevents you from open 'Dupe' fake doors." })
Groupboxes.Exploits_Bypass:AddToggle("BypassEyes",           { Text = "Bypass Eyes",             Default = false, Tooltip = "Prevents 'Eyes' from hurting you." })
Groupboxes.Exploits_Bypass:AddToggle("BypassLookman",        { Text = "Bypass Lookman",          Default = false, Tooltip = "Prevents 'Lookman' from hurting you." })
Groupboxes.Exploits_Bypass:AddToggle("BypassGloombatEggs",   { Text = "Bypass Gloombat Eggs",    Default = false, Tooltip = "Prevents taking damage from stepping on 'Gloombat' eggs." })
Groupboxes.Exploits_Bypass:AddToggle("BypassSeekObstructions", { Text = "Bypass Seek Obstructions", Default = false, Tooltip = "Prevents obstacles in the 'Seek' chase from harming you." })
Groupboxes.Exploits_Bypass:AddToggle("BypassVacuum",         { Text = "Bypass Vacuum",           Default = false, Tooltip = "Prevents you from falling into 'Vacuum' fake doors." })
Groupboxes.Exploits_Bypass:AddToggle("BypassKillbricks",     { Text = "Bypass Killbricks",       Default = false, Tooltip = "Prevents 'Lava' from hurting you." })
Groupboxes.Exploits_Bypass:AddToggle("BypassSeekingWall",    { Text = "Bypass Seeking Wall",     Default = false, Tooltip = "Prevents 'ScaryWall' from hurting you." })
Groupboxes.Exploits_Bypass:AddToggle("BypassSnare",          { Text = "Bypass Snare",            Default = false, Tooltip = "Prevents 'Snare' from trapping you." })
Groupboxes.Exploits_Bypass:AddToggle("BypassBanana",         { Text = "Bypass Banana",           Default = false, Tooltip = "Prevents 'Banana Peel' from slipping you up (sometimes doesn't work)." })
Groupboxes.Exploits_Bypass:AddToggle("BypassJeff",           { Text = "Bypass Jeff",             Default = false, Tooltip = "Prevents 'Jeff the Killer' from stabbing you (sometimes doesn't work)." })


Toggles.BypassGiggle:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		if Object.Name == "GiggleCeiling" then
			Object:WaitForChild("Hitbox").CanTouch = not Value
		end
	end
end)
Toggles.BypassDupe:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		if Object.Name == "DoorFake" or Object.Name == "FakeDoor" then
			local Hidden = Object:FindFirstChild("Hidden")
			if Hidden then Hidden.CanTouch = not Value end
			if Object:FindFirstChild("Lock") then
				Object.Lock.UnlockPrompt.Enabled = not Value
			end
		end
	end
end)
Toggles.BypassEyes:OnChanged(function(Value)
	if Value and Globals.IsEyes then
		if Floor == "Fools" or Floor == "OldHotel" then
			RemotesFolder.MotorReplication:FireServer(0, (Globals.SpoofOffset == 200 and 65 or -65), 0, false)
		else
			RemotesFolder.MotorReplication:FireServer(-650)
		end
	end
end)
Toggles.BypassLookman:OnChanged(function(Value)
	if Value and Globals.IsLookman then
		if Floor == "Fools" or Floor == "OldHotel" then
			RemotesFolder.MotorReplication:FireServer(0, (Globals.SpoofOffset == 200 and 65 or -65), 0, false)
		else
			RemotesFolder.MotorReplication:FireServer(-650)
		end
	end
end)
Toggles.BypassGloombatEggs:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		for _, Part in Object:GetDescendants() do
			if Part:IsA("BasePart") then
				Part.CanTouch = not Value
			end
		end
	end
end)
Toggles.BypassSeekObstructions:OnChanged(function(Value)
	for _, Object in Objects.SeekObstructions do
		Object.CanTouch = not Value
		if Object.Name == "SeekFloodline" then
			Object.CanCollide = Value
		end
	end
	for _, Object in Objects.SeekBridges do
		Object.CanCollide = Value
		Object.Transparency = Value and 0 or 1
	end
end)
Toggles.BypassVacuum:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		if Object.Name == "SideroomSpace" then
			Object:WaitForChild("Collision").CanCollide = Value
			Object:WaitForChild("Collision").CanTouch = not Value
		end
	end
end)
Toggles.BypassKillbricks:OnChanged(function(Value)
	for _, Object in Objects.Obstructions do
		if Object.Name == "Lava" then Object.CanTouch = not Value end
	end
end)
Toggles.BypassSeekingWall:OnChanged(function(Value)
	for _, Object in Objects.Obstructions do
		if Object.Name == "ScaryWall" then
			for _, Part in Object:GetDescendants() do
				if Part:IsA("BasePart") then
					Part.CanTouch = not Value
					Part.CanCollide = not Value
				end
			end
		end
	end
end)
Toggles.BypassSnare:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		if Object.Name == "Snare" then
			for _, Part in Object:GetDescendants() do
				if Part:IsA("BasePart") then Part.CanTouch = not Value end
			end
		end
	end
end)
Toggles.BypassBanana:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		if Object.Name == "BananaPeel" then Object.CanTouch = not Value end
	end
end)
Toggles.BypassJeff:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		if Object.Name == "JeffTheKiller" then
			for _, Part in Object:GetDescendants() do
				if Part:IsA("BasePart") then
					Part.CanCollide = not Value
					Part.CanTouch = not Value
				end
			end
			Object:WaitForChild("Humanoid").Health = 0
		end
	end
end)







-- Archives

Groupboxes.Archives_Misc = Tabs.Archives:AddRightGroupbox("Exploits / Anti")
Groupboxes.Archives_Misc:AddToggle("AntiRansom", { Text = "Anti Ransom", Default = false, Tooltip = "Prevents 'Ransom' from attacking you." })
Groupboxes.Archives_Misc:AddToggle("AntiClosetTrash", { Text = "Anti Closet Trash", Default = false, Tooltip = "Prevents 'Closet Trash' from spawning." })
Groupboxes.Archives_Misc:AddToggle("ForgetMeNotSolver", { Text = "Forget Me Not Skipper", Default = false, Tooltip = "Automatically Skippes Forget Me Not doors." })
Groupboxes.Archives_Misc:AddToggle("TimeShower", { Text = "Time Shower", Default = false, Tooltip = "Shows the Archives clock time." })
Groupboxes.Archives_Misc:AddToggle("BypassDronesStampede", { Text = "Stop Time/Anti Stampede", Default = false, Tooltip = "Prevents 'The Drones Stampede' from attacking you." })
Groupboxes.Archives_Misc:AddToggle("HonchoCorrectBoxESP", { Text = "Correct Box ESP/Auto Interact", Default = false, Tooltip = "ESP correct Archives boxes in the Honcho sequence and automatically interact with the correct deposit." })

TimeShowerLabel = Instance.new("TextLabel")
TimeShowerLabel.Name = "TimeShower"
TimeShowerLabel.AnchorPoint = Vector2.new(0, 1)
TimeShowerLabel.Position = UDim2.new(0, 12, 1, -12)
TimeShowerLabel.Size = UDim2.new(0, 180, 0, 32)
TimeShowerLabel.BackgroundTransparency = 1
TimeShowerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TimeShowerLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
TimeShowerLabel.TextStrokeTransparency = 0.35
TimeShowerLabel.Font = Enum.Font.GothamBold
TimeShowerLabel.TextSize = 18
TimeShowerLabel.TextXAlignment = Enum.TextXAlignment.Left
TimeShowerLabel.Text = "Time: --:--"
TimeShowerLabel.Visible = false
TimeShowerLabel.Parent = Container



local function GetArchivesClockLabel(Room)
	local Assets = Room and Room:FindFirstChild("Assets", true)
	local Clock = Assets and Assets:FindFirstChild("ArchivesClock", true)
	local Time = Clock and Clock:FindFirstChild("Time", true)
	local TextLabel = Time and Time:FindFirstChild("TextLabel")
	return (TextLabel and TextLabel:IsA("TextLabel")) and TextLabel or nil
end

local function ResolveClockLabel()
	if TimeShowerSourceLabel and TimeShowerSourceLabel.Parent and TimeShowerSourceLabel:IsDescendantOf(game) then
		return TimeShowerSourceLabel
	end
	local currentRooms = workspace:FindFirstChild("CurrentRooms")
	if not currentRooms then return nil end
	local rooms = {}
	for _, room in ipairs(currentRooms:GetChildren()) do
		local num = tonumber(room.Name)
		if num then
			rooms[#rooms + 1] = { room = room, num = num }
		end
	end
	table.sort(rooms, function(a, b) return a.num > b.num end)
	for i = 1, math.min(6, #rooms) do
		local label = GetArchivesClockLabel(rooms[i].room)
		if label then
			TimeShowerSourceLabel = label
			return label
		end
	end
	return nil
end

local function ResolveClockRemote()
	local label = ResolveClockLabel()
	if not label then return nil end
	local clock = label:FindFirstAncestor("ArchivesClock")
	if not clock then return nil end
	local remote = clock:FindFirstChild("LookedAtRemote", true)
	return (remote and remote:IsA("RemoteEvent")) and remote or nil
end

task.spawn(function()
	local lastCheckedRoomCount = 0
	while game:IsLoaded() do
		local currentRooms = workspace:FindFirstChild("CurrentRooms")
		if currentRooms then
			local roomCount = 0
			for _, child in ipairs(currentRooms:GetChildren()) do
				if tonumber(child.Name) then
					roomCount += 1
				end
			end
			if roomCount > 0 and (lastCheckedRoomCount == 0 or roomCount - lastCheckedRoomCount >= 10) then
				ResolveClockLabel()
				lastCheckedRoomCount = roomCount
			end
		end
		task.wait(0.5)
	end
end)

local function StopTimeShower()
	TimeShowerToken += 1
	if TimeShowerConnection then
		TimeShowerConnection:Disconnect()
		TimeShowerConnection = nil
	end
	if TimeShowerLabel then
		TimeShowerLabel.Visible = false
		TimeShowerLabel.Text = "Time: --:--"
	end
end

Toggles.TimeShower:OnChanged(function(Value)
	StopTimeShower()
	if not Value then return end
	local Token = TimeShowerToken
	TimeShowerLabel.Visible = true
	TimeShowerConnection = Services.RunService.Heartbeat:Connect(function()
		if Token ~= TimeShowerToken then return end
		local TextLabel = ResolveClockLabel()
		TimeShowerLabel.Text = TextLabel and ("Time: " .. TextLabel.Text) or "Time: --:--"
	end)
end)

Toggles.BypassDronesStampede:OnChanged(function(enabled)
	if BypassDronesStampedeConnection then
		task.cancel(BypassDronesStampedeConnection)
		BypassDronesStampedeConnection = nil
	end
	if not enabled then return end
	BypassDronesStampedeConnection = task.spawn(function()
		while Toggles.BypassDronesStampede.Value do
			local remote = ResolveClockRemote()
			if remote then
				remote:FireServer()
				task.wait(0.5)
			else
				task.wait(0.25)
			end
		end
	end)
end)

local function ClearHonchoESP()
	if HonchoCorrectBoxConnection then
		HonchoCorrectBoxConnection:Disconnect()
		HonchoCorrectBoxConnection = nil
	end
	if HonchoAutoDepositConnection then
		HonchoAutoDepositConnection:Disconnect()
		HonchoAutoDepositConnection = nil
	end
	for _, Object in pairs(HonchoESPObjects) do
		if Object and Object.Parent then
			Functions.RemoveESP(Object)
		end
	end
	table.clear(HonchoESPObjects)
	table.clear(HonchoProcessedRooms)
	table.clear(HonchoDepositCache)
end

Toggles.HonchoCorrectBoxESP:OnChanged(function(Value)
	ClearHonchoESP()
	if not Value then return end
	-- DontGroup
	local CurrentRooms = workspace:FindFirstChild("CurrentRooms")
	if not CurrentRooms then return end

	local function GetESPColor()
		return (Options.ObjectiveESPColor and Options.ObjectiveESPColor.Value) or Color3.fromRGB(0, 255, 0)
	end

	local function AddHonchoESP(Object, Text)
		Functions.AddESP({ Object = Object, Text = Text, Color = GetESPColor() }, true)
		HonchoESPObjects[#HonchoESPObjects + 1] = Object
		Object.Destroying:Once(function()
			Functions.RemoveESP(Object)
			local pos = table.find(HonchoESPObjects, Object)
			if pos then table.remove(HonchoESPObjects, pos) end
		end)
	end

	local function ProcessHonchoRoom(Room)
		if not tonumber(Room.Name) or not Room.Parent or HonchoProcessedRooms[Room] then return end
		HonchoProcessedRooms[Room] = true
		task.wait(3)
		if not Toggles.HonchoCorrectBoxESP.Value or not Room.Parent then
			HonchoProcessedRooms[Room] = nil
			return
		end
		local HonchoRoom = Room:FindFirstChild("ArchivesHonchoRoom", true)
		if not HonchoRoom then
			HonchoProcessedRooms[Room] = nil
			return
		end
		local BoxIDs = {}
		local RoomNumber = tonumber(Room.Name)
		for _, Desc in ipairs(Room:GetDescendants()) do
			local name = Desc.Name
			if name == "ArchivesPackageDeposit" or name:match("^ArchivesPackageDeposit") then
				local id = Desc:GetAttribute("BoxID")
				if id ~= nil then
					local idStr = tostring(id)
					BoxIDs[idStr] = true
					HonchoDepositCache[idStr] = Desc
					AddHonchoESP(Desc, "Deposit (" .. idStr .. ")")
					Desc.Destroying:Once(function()
						if HonchoDepositCache[idStr] == Desc then
							HonchoDepositCache[idStr] = nil
						end
					end)
				end
			end
		end
		if not next(BoxIDs) then
			HonchoProcessedRooms[Room] = nil
			return
		end
		for _, Child in ipairs(HonchoRoom:GetDescendants()) do
			if Child.Name == "ArchivesStorageBox" then
				local ToolBoxID = Child:GetAttribute("Tool_BoxID")
				if ToolBoxID ~= nil and BoxIDs[tostring(ToolBoxID)] then
					if not Child:GetAttribute("ParentRoom") then
						Child:SetAttribute("ParentRoom", RoomNumber)
					end
					Child.Name = "ArchivesStorageBoxCorrect"
					AddHonchoESP(Child, "Correct Box (" .. tostring(ToolBoxID) .. ")")
				end
			end
		end
	end

	for _, Room in ipairs(CurrentRooms:GetChildren()) do
		task.spawn(ProcessHonchoRoom, Room)
	end

	HonchoCorrectBoxConnection = CurrentRooms.ChildAdded:Connect(function(Room)
		task.spawn(ProcessHonchoRoom, Room)
	end)

	local lastCheck = 0
	HonchoAutoDepositConnection = game:GetService("RunService").Heartbeat:Connect(function()
		if not Toggles.HonchoCorrectBoxESP.Value then return end
		local now = os.clock()
		if now - lastCheck < 0.1 then return end
		lastCheck = now
		local Character = LocalPlayer and LocalPlayer.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
		if not Character or not HumanoidRootPart then return end
		local BoxCandidates = {}
		for _, Object in ipairs(Character:GetChildren()) do
			if (Object:IsA("Tool") or Object:IsA("Model")) and (Object.Name == "ArchivesStorageBox" or Object.Name == "ArchivesStorageBoxCorrect") then
				BoxCandidates[#BoxCandidates + 1] = Object
			end
		end
		local Drops = workspace:FindFirstChild("Drops")
		if Drops then
			for _, Object in ipairs(Drops:GetChildren()) do
				if Object.Name == "ArchivesStorageBox" or Object.Name == "ArchivesStorageBoxCorrect" then
					BoxCandidates[#BoxCandidates + 1] = Object
				end
			end
		end
		for _, Box in ipairs(BoxCandidates) do
			if not (Box and Box.Parent) then continue end
			local BoxID = Box:GetAttribute("Tool_BoxID") or Box:GetAttribute("BoxID")
			if BoxID == nil then continue end
			local Deposit = HonchoDepositCache[tostring(BoxID)]
			if not Deposit or not Deposit.Parent then continue end
			if Box.Parent == Drops and not Box:GetAttribute("HonchoCorrectESP") then
				Box:SetAttribute("HonchoCorrectESP", true)
				AddHonchoESP(Box, "Correct Box (" .. tostring(BoxID) .. ")")
			end
			if Box.Parent == Character then
				local DepositPart = Deposit:IsA("BasePart") and Deposit or Deposit:FindFirstChildWhichIsA("BasePart", true)
				if DepositPart and (HumanoidRootPart.Position - DepositPart.Position).Magnitude <= 10 then
					local Prompt = Deposit:FindFirstChildWhichIsA("ProximityPrompt", true)
					if Prompt then
						fireproximityprompt(Prompt)
					end
				end
			end
		end
	end)
end)


Groupboxes.Archives_Bypasses = Tabs.Archives:AddLeftGroupbox("Bypasses")
Groupboxes.Archives_Bypasses:AddToggle("BypassWater", { Text = "Bypass Electric Water", Default = false, Tooltip = "Prevents electric water from hurting you." })
Groupboxes.Archives_Bypasses:AddToggle("BypassAlma", { Text = "Bypass Alma", Default = false, Tooltip = "Prevents 'Alma' from spawning." })
Groupboxes.Archives_Bypasses:AddToggle("BypassDrones", { Text = "Bypass Drones", Default = false, Tooltip = "Prevents 'Drones' from attacking you." })
Groupboxes.Archives_Bypasses:AddToggle("AntiScribbles", { Text = "Bypass Scribbles", Default = false, Tooltip = "Prevents 'Scribbles' from attacking you." })

Groupboxes.Archives_Experimental = Tabs.Archives:AddLeftGroupbox("Experimental")

Toggles.AntiClosetTrash:OnChanged(function(Value)
	if AntiClosetTrash_Connection then
		AntiClosetTrash_Connection:Disconnect()
		AntiClosetTrash_Connection = nil
	end
	if not Value then return end
	AntiClosetTrash_Connection = workspace.ChildAdded:Connect(function(Child)
		if not Toggles.AntiClosetTrash.Value then return end
		local Name = Child.Name
		if Name:sub(1, 6) == "Binder" or Name:sub(1, 4) == "Shoe" or Name:sub(1, 5) == "Shelf" then
			Child:Destroy()
		end
	end)
end)

Toggles.AntiRansom:OnChanged(function(Value)
	if AntiRansom_Connection then
		AntiRansom_Connection:Disconnect()
		AntiRansom_Connection = nil
	end
	if not Value then return end
	AntiRansom_Connection = workspace.ChildAdded:Connect(function(Child)
		if Child.Name == "Ransom" and Toggles.AntiRansom.Value then
			Child:Destroy()
			print("Ransom gone hehehehehehehehe")
		end
	end)
end)

Toggles.ForgetMeNotSolver:OnChanged(function(Value)
	if ForgetMeNotConnection then
		ForgetMeNotConnection:Disconnect()
		ForgetMeNotConnection = nil
	end
	ForgetMeNotRunning = false
	table.clear(ForgetMeNotProcessing)
	table.clear(ForgetMeNotNotified)
	if not Value then return end
	ForgetMeNotRunning = true

	local function GetCharacter()
		return game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()
	end

	local function GetNextRoom(Number)
		while ForgetMeNotRunning do
			for RoomNumber = Number + 1, Number + 5 do
				local NextRoom = workspace.CurrentRooms:FindFirstChild(tostring(RoomNumber))
				if NextRoom then return NextRoom end
			end
			task.wait(0.1)
		end
		return nil
	end

	local function FireLookAts(Room)
		for i = 1, 6 do
			local Obj = Room:FindFirstChild(tostring(i))
			if Obj then
				local LookAt = Obj:FindFirstChild("LookAt")
				if LookAt then
					pcall(function() LookAt:FireServer() end)
				end
			end
		end
	end

	local function VoidCharacter()
		local Character = GetCharacter()
		if not Character then return end

		local voidCF = CFrame.new(0, -120, 0)
		local start = tick()
		while ForgetMeNotRunning and tick() - start < 2 do
			Character:PivotTo(voidCF)
			task.wait(0.1)
		end
	end

	local function Run(Room)
		local RoomNumber = tonumber(Room.Name)
		if not RoomNumber or not ForgetMeNotRunning or ForgetMeNotProcessing[RoomNumber] then return end

		if not Room:FindFirstChild("ForgetMeNotVineDoors", true) then
			return
		end

		ForgetMeNotProcessing[RoomNumber] = true

		while ForgetMeNotRunning and Room.Parent do
			FireLookAts(Room)

			local NextRoom = GetNextRoom(RoomNumber)
			if not NextRoom then
				task.wait(0.4)
				continue
			end

			local Door = NextRoom:FindFirstChild("Door")

			if not Door then
				local Character = GetCharacter()
				if Character then
					local Target = NextRoom:FindFirstChildWhichIsA("BasePart") or NextRoom
					if Target:IsA("BasePart") then
						Character:PivotTo(Target.CFrame + Vector3.new(0, 3, 0))
					elseif Target:IsA("Model") then
						Character:PivotTo(Target:GetPivot() + Vector3.new(0, 3, 0))
					else
						Character:PivotTo(CFrame.new(NextRoom:GetPivot().Position + Vector3.new(0, 5, 0)))
					end
				end
				break
			end

			if Door:GetAttribute("Opened") == true then
				VoidCharacter()
				break
			end

			local Hidden = Door:FindFirstChild("Hidden") or Door:WaitForChild("Hidden", 2)
			if not Hidden then
				task.wait(0.3)
				continue
			end

			while ForgetMeNotRunning and Room.Parent and NextRoom.Parent and Door.Parent and Door:GetAttribute("Opened") ~= true do
				local Character = GetCharacter()
				if Character then
					if Hidden:IsA("BasePart") then
						Character:PivotTo(Hidden.CFrame)
					elseif Hidden:IsA("Model") then
						Character:PivotTo(Hidden:GetPivot())
					end
				end
				pcall(function() Door.ClientOpen:Fire() end)
				pcall(function() Door.ClientOpen:FireServer() end)
				task.wait()
			end

			if ForgetMeNotRunning and Door.Parent and Door:GetAttribute("Opened") == true then
				VoidCharacter()
			end

			break
		end

		ForgetMeNotProcessing[RoomNumber] = nil
	end

	local function CheckRooms()
		local LatestRoomNumber = tonumber(LatestRoom.Value) or 0
		local FirstRoomNumber = math.max(0, LatestRoomNumber - 3)
		for RoomNumber = FirstRoomNumber, LatestRoomNumber do
			if not ForgetMeNotRunning then return end
			local Room = workspace.CurrentRooms:FindFirstChild(tostring(RoomNumber))
			if Room and not ForgetMeNotProcessing[RoomNumber] then
				task.spawn(Run, Room)
			end
		end
	end

	ForgetMeNotConnection = workspace.CurrentRooms.ChildAdded:Connect(function(Room)
		if not tonumber(Room.Name) then return end
		task.spawn(function()
			task.wait(1)
			if ForgetMeNotRunning and Room.Parent then
				task.spawn(Run, Room)
			end
		end)
	end)

	task.spawn(function()
		while ForgetMeNotRunning do
			CheckRooms()
			task.wait(1)
		end
	end)

	CheckRooms()
end)

Toggles.BypassWater:OnChanged(function(Value)
	if BHUB_BUILD_VARIANT ~= "LOBBY" then Functions.Notify({ Title = "PositionSpoof Will Break This!." }) end

	if WaterBypassConnection then
		WaterBypassConnection:Disconnect()
		WaterBypassConnection = nil
	end

	if not Value then
		for _, WaterBypassPart in pairs(WaterParts) do
			if WaterBypassPart then
				WaterBypassPart:Destroy()
			end
		end
		table.clear(WaterParts)
		return
	end
	-- DontGroup
	local CurrentRooms = workspace.CurrentRooms

	local function ProcessWaterBypassRoom(WaterBypassRoom)
		if not tonumber(WaterBypassRoom.Name) then return end

		task.wait(3)

		local WaterBypassWater = WaterBypassRoom:FindFirstChild("Water")
		if not WaterBypassWater or WaterParts[WaterBypassWater] then return end

		local WaterBypassPart = Instance.new("Part")
		WaterBypassPart.Name = "WaterBypass"
		WaterBypassPart.Anchored = true
		WaterBypassPart.CanCollide = true
		WaterBypassPart.CanTouch = false
		WaterBypassPart.CanQuery = false
		WaterBypassPart.Transparency = 0.25
		WaterBypassPart.Color = Color3.fromRGB(0, 150, 255)
		WaterBypassPart.Material = Enum.Material.ForceField

		local WaterBypassSize, WaterBypassCFrame
		if WaterBypassWater:IsA("BasePart") then
			WaterBypassSize = WaterBypassWater.Size
			WaterBypassCFrame = WaterBypassWater.CFrame
		elseif WaterBypassWater:IsA("Model") then
			WaterBypassCFrame, WaterBypassSize = WaterBypassWater:GetBoundingBox()
		else
			WaterBypassSize = Vector3.new(10, 1.5, 10)
			WaterBypassCFrame = WaterBypassWater:GetPivot()
		end

		WaterBypassPart.Size = WaterBypassSize + Vector3.new(0, 0.5, 0)
		WaterBypassPart.CFrame = WaterBypassCFrame * CFrame.new(0, 0.25, 0)

		if WaterBypassPart.Size.Y > 3 then
			WaterBypassPart:Destroy()
			Functions.Notify({ Title = "Water Bypass removed: Softlock." })
			return
		end

		WaterBypassPart.Parent = WaterBypassRoom
		WaterParts[WaterBypassWater] = WaterBypassPart
	end

	local WaterBypassLatestRoomNumber = tonumber(LatestRoom.Value) or 0
	for WaterBypassRoomNumber = math.max(0, WaterBypassLatestRoomNumber - 4), WaterBypassLatestRoomNumber do
		local WaterBypassRoom = CurrentRooms:FindFirstChild(tostring(WaterBypassRoomNumber))
		if WaterBypassRoom then
			task.spawn(ProcessWaterBypassRoom, WaterBypassRoom)
		end
	end

	WaterBypassConnection = CurrentRooms.ChildAdded:Connect(function(WaterBypassRoom)
		task.spawn(ProcessWaterBypassRoom, WaterBypassRoom)
	end)
end)

Toggles.BypassAlma:OnChanged(function(Value)
	if AlmaConnection then
		AlmaConnection:Disconnect()
		AlmaConnection = nil
	end
	if Value then
		for _, child in ipairs(workspace:GetChildren()) do
			if child.Name == "Alma" then child:Destroy() end
		end
		AlmaConnection = workspace.ChildAdded:Connect(function(child)
			if child.Name == "Alma" then child:Destroy() end
		end)
	end
end)

Toggles.AntiScribbles:OnChanged(function(Value)
	if AntiScribbles_Connection then
		AntiScribbles_Connection:Disconnect()
		AntiScribbles_Connection = nil
	end
	if not Value then return end
	AntiScribbles_Connection = workspace.ChildAdded:Connect(function(Child)
		if Child.Name == "Scribbles" and Toggles.AntiScribbles.Value then
			local ExploitSribbleWarning = Child:FindFirstChild("IfYoureExploitingDeleteThis")
			if ExploitSribbleWarning then ExploitSribbleWarning:Destroy() end
		end
	end)
end)

Toggles.BypassDrones:OnChanged(function(Value)
	local RS = game:GetService("ReplicatedStorage")
	local function ProcessDrones(drones)
		local WalkedInto = drones:FindFirstChild("WalkedInto") or drones:WaitForChild("WalkedInto", 3)
		if WalkedInto and not DroneWalkedIntoParents[WalkedInto] then
			DroneWalkedIntoParents[WalkedInto] = drones
			WalkedInto.Parent = RS
		end
	end
	if Value then
		for _, child in ipairs(workspace:GetChildren()) do
			if child.Name == "Drones" then ProcessDrones(child) end
		end
		if DroneConnection then DroneConnection:Disconnect() end
		DroneConnection = workspace.ChildAdded:Connect(function(child)
			if child.Name == "Drones" then ProcessDrones(child) end
		end)
	else
		for WalkedInto, originalParent in pairs(DroneWalkedIntoParents) do
			if WalkedInto and WalkedInto.Parent and originalParent and originalParent.Parent then
				WalkedInto.Parent = originalParent
			end
		end
		table.clear(DroneWalkedIntoParents)
		if DroneConnection then
			DroneConnection:Disconnect()
			DroneConnection = nil
		end
	end
end)

Groupboxes.Stairwell_Misc = Tabs.Stairwell:AddLeftGroupbox("Exploits / Anti / Misc")



Groupboxes.Stairwell_Misc:AddDivider()
Groupboxes.Stairwell_Misc:AddToggle("BypassNoise", { Text = "Noise Tv Breaker", Default = false, Tooltip = "Breaks the tv of noise while holding it." })
Groupboxes.Stairwell_Misc:AddToggle("AntiNoise", { Text = "Anti Noise", Default = false, Tooltip = "Prevents the game from making noise when moving (Visual studio auto ai lmfao ✌)." })


Groupboxes.Stairwell_Misc:AddToggle("DroppedItemValue", { Text = "Item Number", Default = false, Tooltip = "Shows the number of dropped items." })

Groupboxes.Stairwell_Misc:AddToggle("KillAllWithCart", {
	Text = "Kill All (Requires ≥1 Cart)",
	Default = false,
})
Groupboxes.Stairwell_Misc:AddToggle("FlingCreak", {
	Text = "Bug Out Creak (Requires ≥5 Cart)",
	Default = false,
	ToolTip = "DONT TOUCH THE CARTS URSELF, U WILL DIE"
})
Groupboxes.Stairwell_Misc:AddToggle("CreakAggressionMeter", {
    Text = "Creak Aggression Meter",
    Default = false,
    Tooltip = "Shows Creak's aggression above its head."
})

local CreakAggressionMetersTable = {}
local CreakAggressionCamera = Workspace.CurrentCamera
local CreakAggressionChildAddedConnection = nil

local function CleanupCreakAggressionMeter(CreakModel)
    local CreakMeterData = CreakAggressionMetersTable[CreakModel]
    if not CreakMeterData then return end

    CreakAggressionMetersTable[CreakModel] = nil

    if CreakMeterData.RenderConnection then
        CreakMeterData.RenderConnection:Disconnect()
    end
    if CreakMeterData.DestroyConnection then
        CreakMeterData.DestroyConnection:Disconnect()
    end

    for _, CreakDrawingObject in ipairs(CreakMeterData.Drawings) do
        pcall(function() CreakDrawingObject:Remove() end)
    end
end

local function GetCreakAggressionValue(CreakModel)
    local CreakAnimator = CreakModel:FindFirstChildOfClass("Animator")
        or (CreakModel:FindFirstChild("AnimationController") and CreakModel.AnimationController:FindFirstChildOfClass("Animator"))
        or CreakModel:FindFirstChildOfClass("AnimationController")

    if not CreakAnimator then return nil end

    for _, CreakAnimationTrack in ipairs(CreakAnimator:GetPlayingAnimationTracks()) do
        if CreakAnimationTrack.Name == "CreakGraph" or (CreakAnimationTrack.Animation and CreakAnimationTrack.Animation.Name == "CreakGraph") then
            local CreakSuccess, CreakAggressionValue = pcall(CreakAnimationTrack.GetParameter, CreakAnimationTrack, "Aggression")
            if CreakSuccess and typeof(CreakAggressionValue) == "number" then
                return math.clamp(CreakAggressionValue, 0, 1)
            end
        end
    end
    return nil
end

local function CreateCreakAggressionDrawings()
    local CreakDrawingList = {}

    local function CreateCreakDrawing(CreakDrawingType)
        local CreakNewDrawing = Drawing.new(CreakDrawingType)
        table.insert(CreakDrawingList, CreakNewDrawing)
        return CreakNewDrawing
    end

    local CreakTitleText = CreateCreakDrawing("Text")
    CreakTitleText.Text = "Aggression --%"
    CreakTitleText.Size = 16
    CreakTitleText.Font = Drawing.Fonts.Plex
    CreakTitleText.Color = Color3.fromRGB(255, 255, 255)
    CreakTitleText.Center = true
    CreakTitleText.Outline = true
    CreakTitleText.Visible = false

    local CreakBarBackground = CreateCreakDrawing("Square")
    CreakBarBackground.Size = Vector2.new(112, 6)
    CreakBarBackground.Filled = true
    CreakBarBackground.Color = Color3.fromRGB(58, 58, 64)
    CreakBarBackground.Transparency = 0.15
    CreakBarBackground.Visible = false

    local CreakBarFill = CreateCreakDrawing("Square")
    CreakBarFill.Size = Vector2.new(0, 6)
    CreakBarFill.Filled = true
    CreakBarFill.Visible = false

    return {
        Drawings = CreakDrawingList,
        TitleText = CreakTitleText,
        BarBackground = CreakBarBackground,
        BarFill = CreakBarFill
    }
end

local function AddCreakAggressionMeter(CreakModel)
    if not Toggles.CreakAggressionMeter.Value or CreakModel.Name ~= "Creak" or CreakAggressionMetersTable[CreakModel] then
        return
    end

    local CreakHeadPart = CreakModel:FindFirstChild("Head")
    if not CreakHeadPart or not CreakHeadPart:IsA("BasePart") then return end

    local CreakMeterData = CreateCreakAggressionDrawings()
    CreakAggressionMetersTable[CreakModel] = CreakMeterData

    CreakMeterData.RenderConnection = RunService.RenderStepped:Connect(function()
        if not Toggles.CreakAggressionMeter.Value or not CreakModel.Parent or not CreakHeadPart.Parent then
            CleanupCreakAggressionMeter(CreakModel)
            return
        end

        if not CreakAggressionCamera or not CreakAggressionCamera.Parent then
            CreakAggressionCamera = Workspace.CurrentCamera
            if not CreakAggressionCamera then return end
        end

        local CreakScreenPosition, CreakIsOnScreen = CreakAggressionCamera:WorldToViewportPoint(CreakHeadPart.Position + Vector3.new(0, 1.85, 0))
        if not (CreakIsOnScreen and CreakScreenPosition.Z > 0) then
            CreakMeterData.TitleText.Visible = false
            CreakMeterData.BarBackground.Visible = false
            CreakMeterData.BarFill.Visible = false
            return
        end

        CreakMeterData.TitleText.Position = Vector2.new(CreakScreenPosition.X, CreakScreenPosition.Y - 28)
        CreakMeterData.BarBackground.Position = Vector2.new(CreakScreenPosition.X - 56, CreakScreenPosition.Y - 6)
        CreakMeterData.BarFill.Position = CreakMeterData.BarBackground.Position

        local CreakAggressionValue = GetCreakAggressionValue(CreakModel)

        if not CreakAggressionValue then
            CreakMeterData.TitleText.Text = "Aggression --%"
            CreakMeterData.TitleText.Color = Color3.fromRGB(200, 200, 200)
            CreakMeterData.BarFill.Size = Vector2.new(0, 6)
            CreakMeterData.TitleText.Visible = true
            CreakMeterData.BarBackground.Visible = true
            CreakMeterData.BarFill.Visible = false
            return
        end

        CreakMeterData.TitleText.Text = "Aggression " .. math.floor(CreakAggressionValue * 100 + 0.5) .. "%"
        CreakMeterData.TitleText.Color = Color3.fromRGB(255, 255, 255)
        CreakMeterData.BarFill.Size = Vector2.new(112 * CreakAggressionValue, 6)
        CreakMeterData.BarFill.Color = Color3.fromRGB(70, 220, 100):Lerp(Color3.fromRGB(255, 55, 55), CreakAggressionValue)
        CreakMeterData.TitleText.Visible = true
        CreakMeterData.BarBackground.Visible = true
        CreakMeterData.BarFill.Visible = true
    end)

    CreakMeterData.DestroyConnection = CreakModel.Destroying:Connect(function()
        CleanupCreakAggressionMeter(CreakModel)
    end)
end

local function StartCreakAggressionListener()
    if CreakAggressionChildAddedConnection then return end

    local CreakLiveEntitiesFolder = Workspace:FindFirstChild("LiveEntities")
    if not CreakLiveEntitiesFolder then return end

    CreakAggressionChildAddedConnection = CreakLiveEntitiesFolder.ChildAdded:Connect(function(CreakNewChild)
        if CreakNewChild.Name == "Creak" then
            AddCreakAggressionMeter(CreakNewChild)
        end
    end)
end

local function StopCreakAggressionListener()
    if CreakAggressionChildAddedConnection then
        CreakAggressionChildAddedConnection:Disconnect()
        CreakAggressionChildAddedConnection = nil
    end
end

Toggles.CreakAggressionMeter:OnChanged(function(CreakToggleEnabled)
    if CreakToggleEnabled then
        for _, CreakEntityModel in ipairs(Objects.Entities or {}) do
            AddCreakAggressionMeter(CreakEntityModel)
        end

        local CreakLiveEntitiesFolder = Workspace:FindFirstChild("LiveEntities")
        local CreakExistingModel = CreakLiveEntitiesFolder and CreakLiveEntitiesFolder:FindFirstChild("Creak")
        if CreakExistingModel then
            AddCreakAggressionMeter(CreakExistingModel)
        end

        StartCreakAggressionListener()
    else
        StopCreakAggressionListener()

        for CreakEntityModel in pairs(CreakAggressionMetersTable) do
            CleanupCreakAggressionMeter(CreakEntityModel)
        end
    end
end)

Toggles.KillAllWithCart:OnChanged(function(KillAllWithCartState)
	if not KillAllWithCartState then return end

	local KillAllWithCartIndex = 1

	task.spawn(function()
		while Toggles.KillAllWithCart.Value do
			local KillAllWithCartCarts = {}
			for _, KillAllWithCartModel in ipairs(workspace.Misc:GetChildren()) do
				if KillAllWithCartModel.Name == "ShoppingCart" and KillAllWithCartModel:IsA("Model") then
					KillAllWithCartCarts[#KillAllWithCartCarts + 1] = KillAllWithCartModel
				end
			end

			local KillAllWithCartAlivePlayers = {}
			for _, KillAllWithCartPlayer in ipairs(game.Players:GetPlayers()) do
				if KillAllWithCartPlayer ~= game.Players.LocalPlayer and KillAllWithCartPlayer.Character then
					local KillAllWithCartHumanoid = KillAllWithCartPlayer.Character:FindFirstChildOfClass("Humanoid")
					if KillAllWithCartHumanoid and KillAllWithCartHumanoid.Health > 0 then
						KillAllWithCartAlivePlayers[#KillAllWithCartAlivePlayers + 1] = KillAllWithCartPlayer
					end
				end
			end

			if #KillAllWithCartCarts > 0 and #KillAllWithCartAlivePlayers > 0 then
				if KillAllWithCartIndex > #KillAllWithCartAlivePlayers then
					KillAllWithCartIndex = 1
				end
				local KillAllWithCartTarget = KillAllWithCartAlivePlayers[KillAllWithCartIndex]
				local KillAllWithCartTargetCFrame = KillAllWithCartTarget.Character:GetPivot()
				for KillAllWithCartCartIndex = 1, #KillAllWithCartCarts do
					KillAllWithCartCarts[KillAllWithCartCartIndex]:PivotTo(KillAllWithCartTargetCFrame)
				end
				KillAllWithCartIndex = KillAllWithCartIndex + 1
			end
			task.wait(0)
		end
	end)
end)

Toggles.FlingCreak:OnChanged(function(FlingCreakState)
	if not FlingCreakState then return end

	task.spawn(function()
		while Toggles.FlingCreak.Value do
			local creak = workspace:FindFirstChild("LiveEntities") and workspace.LiveEntities:FindFirstChild("Creak")
			if creak then
				local targetCFrame = creak:GetPivot()
				for _, model in ipairs(workspace.Misc:GetChildren()) do
					if model.Name == "ShoppingCart" and model:IsA("Model") then
						model:PivotTo(targetCFrame)
					end
				end
			end
			task.wait(0.10)
		end
	end)
end)




Groupboxes.Stairwell_Misc:AddDivider()


Groupboxes.Stairwell_Misc:AddToggle("DisableStairwellCrusherCollision", {
	Text = "Disable Crushers",
	Default = false,
})
Groupboxes.Stairwell_Misc:AddToggle("DeleteStairwellCrusherExceptBasicWall", {
	Text = "Delete Crushers",
	Default = false,
})
Groupboxes.Stairwell_Misc:AddToggle("MeldRemover", {
	Text = "Remove Meld",
	Default = false,
})

Groupboxes.Stairwell_Misc:AddToggle("StairwellLandingSpam", {
	Text = "TP to trash and drop trash.",
	Tooltip = "Combine with orbit, or bring all dropped items.",
	Default = false,
})

Toggles.DisableStairwellCrusherCollision:OnChanged(function(DisableStairwellCrusherCollisionState)
	if not DisableStairwellCrusherCollisionState then return end

	task.spawn(function()
		while Toggles.DisableStairwellCrusherCollision.Value do
			for _, DisableStairwellCrusherRoom in ipairs(workspace.CurrentRooms:GetChildren()) do
				local DisableStairwellCrusherAssets = DisableStairwellCrusherRoom:FindFirstChild("Assets")
				if DisableStairwellCrusherAssets then
					for _, DisableStairwellCrusherContainer in ipairs(DisableStairwellCrusherAssets:GetChildren()) do
						if DisableStairwellCrusherContainer.Name == "StairwellCrusherContainer1" then
							for _, DisableStairwellCrusherDescendant in ipairs(DisableStairwellCrusherContainer:GetDescendants()) do
								if DisableStairwellCrusherDescendant:IsA("BasePart") and DisableStairwellCrusherDescendant.CanCollide then
									local DisableStairwellCrusherUnderBasicWall = false
									local DisableStairwellCrusherParent = DisableStairwellCrusherDescendant.Parent
									while DisableStairwellCrusherParent and DisableStairwellCrusherParent ~= DisableStairwellCrusherContainer do
										if DisableStairwellCrusherParent.Name == "BasicWall" then
											DisableStairwellCrusherUnderBasicWall = true
											break
										end
										DisableStairwellCrusherParent = DisableStairwellCrusherParent.Parent
									end
									if not DisableStairwellCrusherUnderBasicWall then
										DisableStairwellCrusherDescendant.CanCollide = false
									end
								end
							end
						end

						local DisableStairwellCrusher = DisableStairwellCrusherContainer:FindFirstChild("StairwellCrusher")
						if DisableStairwellCrusher then
							local DisableStairwellCrusherOuterTrigger = DisableStairwellCrusher:FindFirstChild("OuterTrigger")
							local DisableStairwellCrusherCoreTrigger = DisableStairwellCrusher:FindFirstChild("CoreTrigger")
							if DisableStairwellCrusherOuterTrigger then
								DisableStairwellCrusherOuterTrigger:Destroy()
							end
							if DisableStairwellCrusherCoreTrigger then
								DisableStairwellCrusherCoreTrigger:Destroy()
							end
						end
					end
				end
			end
			task.wait(0.5)
		end
	end)
end)
Toggles.DeleteStairwellCrusherExceptBasicWall:OnChanged(function(DeleteStairwellCrusherExceptBasicWallState)
	if not DeleteStairwellCrusherExceptBasicWallState then return end

	task.spawn(function()
		while Toggles.DeleteStairwellCrusherExceptBasicWall.Value do
			for _, DeleteStairwellCrusherRoom in ipairs(workspace.CurrentRooms:GetChildren()) do
				local DeleteStairwellCrusherAssets = DeleteStairwellCrusherRoom:FindFirstChild("Assets")
				if DeleteStairwellCrusherAssets then
					for _, DeleteStairwellCrusherContainer in ipairs(DeleteStairwellCrusherAssets:GetChildren()) do
						if DeleteStairwellCrusherContainer.Name == "StairwellCrusherContainer1" then
							local DeleteStairwellCrusherToDestroy = {}
							for _, DeleteStairwellCrusherDescendant in ipairs(DeleteStairwellCrusherContainer:GetDescendants()) do
								local DeleteStairwellCrusherUnderBasicWall = false
								local DeleteStairwellCrusherParent = DeleteStairwellCrusherDescendant.Parent
								while DeleteStairwellCrusherParent and DeleteStairwellCrusherParent ~= DeleteStairwellCrusherContainer do
									if DeleteStairwellCrusherParent.Name == "BasicWall" then
										DeleteStairwellCrusherUnderBasicWall = true
										break
									end
									DeleteStairwellCrusherParent = DeleteStairwellCrusherParent.Parent
								end
								if not DeleteStairwellCrusherUnderBasicWall and DeleteStairwellCrusherDescendant.Name ~= "BasicWall" then
									DeleteStairwellCrusherToDestroy[#DeleteStairwellCrusherToDestroy + 1] = DeleteStairwellCrusherDescendant
								end
							end
							for _, DeleteStairwellCrusherInstance in ipairs(DeleteStairwellCrusherToDestroy) do
								if DeleteStairwellCrusherInstance and DeleteStairwellCrusherInstance.Parent then
									DeleteStairwellCrusherInstance:Destroy()
								end
							end
						end
					end
				end
			end
			task.wait(0.5)
		end
	end)
end)

Toggles.MeldRemover:OnChanged(function(State)
	if not State then return end
	task.spawn(function()
		while Toggles.MeldRemover.Value do
			for _, room in pairs(workspace.CurrentRooms:GetChildren()) do
				for _, folderName in ipairs({"Assets", "Parts"}) do
					local folder = room:FindFirstChild(folderName)
					if folder then
						for _, child in ipairs(folder:GetChildren()) do
							if child.Name == "MeldWall"
								or child.Name == "Boleahghth29tdgfhy2thuy2htuu259uhh3u" -- no qeustions asked
							then
								child:Destroy()
							end
						end
					end
				end
				for _, name in ipairs({"MeldData", "MeldPads", "Meldview", "Meld"}) do
					local obj = room:FindFirstChild(name)
					if obj and obj:IsA("Folder") then
						obj:Destroy()
					end
				end
			end
			task.wait(0.5)
		end
	end)
end)




local StairwellLandingToken = 0

Toggles.StairwellLandingSpam:OnChanged(function(Value)
	StairwellLandingToken += 1

	if not Value then
		return
	end

	local CurrentToken = StairwellLandingToken

	task.spawn(function()
		-- DontGroup
		local CurrentRooms = workspace.CurrentRooms
		local LocalPlayer = Services.Players.LocalPlayer

		while Toggles.StairwellLandingSpam.Value and CurrentToken == StairwellLandingToken do
			local StairwellModels = {}

			for _, Room in ipairs(CurrentRooms:GetChildren()) do
				local StairwellLandingLogic = Room:FindFirstChild("StairwellLandingLogic")

				if StairwellLandingLogic then
					for _, Model in ipairs(StairwellLandingLogic:GetChildren()) do
						if Model:IsA("Model") then
							local Prompts = {}

							for _, Object in ipairs(Model:GetDescendants()) do
								if Object:IsA("ProximityPrompt") then
									Prompts[#Prompts + 1] = Object
								end
							end

							if #Prompts > 0 then
								StairwellModels[#StairwellModels + 1] = {
									Model = Model,
									Prompts = Prompts,
								}
							end
						end
					end
				end
			end

			table.sort(StairwellModels, function(First, Second)
				local FirstRoom = First.Model.Parent and First.Model.Parent.Parent
				local SecondRoom = Second.Model.Parent and Second.Model.Parent.Parent

				return (tonumber(FirstRoom and FirstRoom.Name) or math.huge) <
					(tonumber(SecondRoom and SecondRoom.Name) or math.huge)
			end)

			for _, Data in ipairs(StairwellModels) do
				if not Toggles.StairwellLandingSpam.Value or CurrentToken ~= StairwellLandingToken then
					break
				end

				local Model = Data.Model

				while Model.Parent
					and Model:IsDescendantOf(workspace)
					and Toggles.StairwellLandingSpam.Value
					and CurrentToken == StairwellLandingToken do

					local Character = LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						HumanoidRootPart.CFrame = Model:GetPivot() + Vector3.new(0, 5, 0)

						for Index = 1, #Data.Prompts do
							local Prompt = Data.Prompts[Index]

							if Prompt.Parent and Prompt.Enabled and fireproximityprompt then
								fireproximityprompt(Prompt)
							end
						end

						if keypress and keyrelease then
							keypress(0x58)
							task.wait(0.03)
							keyrelease(0x58)
						elseif Abysall
							and Abysall.Environment
							and Abysall.Environment.keypress
							and Abysall.Environment.keyrelease then

							Abysall.Environment.keypress(0x58)
							task.wait(0.03)
							Abysall.Environment.keyrelease(0x58)
						end
					end

					Services.RunService.Heartbeat:Wait()
				end
			end

			Services.RunService.Heartbeat:Wait()
		end
	end)
end)


Groupboxes.Stairwell_Misc:AddDivider()

Groupboxes.Stairwell_Misc:AddButton("TP Shopping Carts To Player", function()
	local ShoppingCartTargetName = Options.ShoppingCartTarget.Value
	local ShoppingCartTargetPlayer = game.Players:FindFirstChild(ShoppingCartTargetName)
	if not ShoppingCartTargetPlayer or not ShoppingCartTargetPlayer.Character then return end
	local ShoppingCartTargetCFrame = ShoppingCartTargetPlayer.Character:GetPivot()
	for _, ShoppingCartModel in ipairs(workspace.Misc:GetChildren()) do
		if ShoppingCartModel.Name == "ShoppingCart" and ShoppingCartModel:IsA("Model") then
			ShoppingCartModel:PivotTo(ShoppingCartTargetCFrame)
		end
	end
end)

Groupboxes.Stairwell_Misc:AddDropdown("ShoppingCartTarget", {
	Text = "Shopping Cart Target",
	Values = (function()
		local ShoppingCartPlayerNames = {}
		for _, ShoppingCartPlayer in ipairs(game.Players:GetPlayers()) do
			ShoppingCartPlayerNames[#ShoppingCartPlayerNames + 1] = ShoppingCartPlayer.Name
		end
		return ShoppingCartPlayerNames
	end)(),
	Default = game.Players.LocalPlayer.Name,
})

Groupboxes.Stairwell_Misc:AddButton("Refresh Players", function()
	local ShoppingCartPlayerNames = {}
	for _, ShoppingCartPlayer in ipairs(game.Players:GetPlayers()) do
		ShoppingCartPlayerNames[#ShoppingCartPlayerNames + 1] = ShoppingCartPlayer.Name
	end
	Options.ShoppingCartTarget:SetValues(ShoppingCartPlayerNames)
end)

Groupboxes.Stairwell_Experimental = Tabs.Stairwell:AddRightGroupbox("Experimental")


local function TPDropsToNearestGrinder()
    local TPDropsToNearestGrinderDropsFolder =
        workspace:FindFirstChild("Drops")

    local TPDropsToNearestGrinderRootPart =
        Character and Character:FindFirstChild("HumanoidRootPart")

    if not TPDropsToNearestGrinderDropsFolder
        or not TPDropsToNearestGrinderRootPart
        or not CurrentRooms then
        return
    end

    local TPDropsToNearestGrinderPlayerPosition =
        TPDropsToNearestGrinderRootPart.Position

    local TPDropsToNearestGrinderNearestGrinder = nil
    local TPDropsToNearestGrinderNearestDistance = math.huge

    for _, TPDropsToNearestGrinderRoom in
        ipairs(CurrentRooms:GetChildren()) do

        local TPDropsToNearestGrinderScrapper =
            TPDropsToNearestGrinderRoom:FindFirstChild(
                "StairwellScrapper",
                true
            )

        if TPDropsToNearestGrinderScrapper then
            for _, TPDropsToNearestGrinderObject in
                ipairs(TPDropsToNearestGrinderScrapper:GetDescendants()) do

                if TPDropsToNearestGrinderObject.Name == "Grinder1"
                    and (
                        TPDropsToNearestGrinderObject:IsA("Model")
                        or TPDropsToNearestGrinderObject:IsA("BasePart")
                    ) then

                    local TPDropsToNearestGrinderPosition =
                        TPDropsToNearestGrinderObject:GetPivot().Position

                    local TPDropsToNearestGrinderDistance =
                        (
                            TPDropsToNearestGrinderPlayerPosition
                            - TPDropsToNearestGrinderPosition
                        ).Magnitude

                    if TPDropsToNearestGrinderDistance
                        < TPDropsToNearestGrinderNearestDistance then

                        TPDropsToNearestGrinderNearestDistance =
                            TPDropsToNearestGrinderDistance

                        TPDropsToNearestGrinderNearestGrinder =
                            TPDropsToNearestGrinderObject
                    end
                end
            end
        end
    end

    if not TPDropsToNearestGrinderNearestGrinder then
        return
    end

    local TPDropsToNearestGrinderCFrame =
        TPDropsToNearestGrinderNearestGrinder:GetPivot()

    for _, TPDropsToNearestGrinderDropItem in
        ipairs(TPDropsToNearestGrinderDropsFolder:GetChildren()) do

        if TPDropsToNearestGrinderDropItem:IsA("Model")
            or TPDropsToNearestGrinderDropItem:IsA("BasePart") then

            TPDropsToNearestGrinderDropItem:PivotTo(
                TPDropsToNearestGrinderCFrame
            )
        end
    end
end

Groupboxes.Stairwell_Experimental:AddButton({
    Text = "TP All Drops to Nearest Grinder",
    Func = TPDropsToNearestGrinder,
    DoubleClick = false,
    Tooltip = "Teleports every dropped item to the grinder closest to you",
})

local function BringDroppedItems()
	local workspaceDropsFolder = workspace:FindFirstChild("Drops")
	if LocalPlayer and LocalPlayer.Character then
		local playerHumanoidRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if playerHumanoidRootPart and workspaceDropsFolder then
			for _, itemToBring in ipairs(workspaceDropsFolder:GetChildren()) do
				if itemToBring:IsA("Model") then
					itemToBring:PivotTo(playerHumanoidRootPart.CFrame)
				elseif itemToBring:IsA("BasePart") then
					itemToBring.CFrame = playerHumanoidRootPart.CFrame
				end
			end
		end
	end
end

Groupboxes.Stairwell_Experimental:AddButton({
	Text = "Bring Dropped Items",
	Func = function() BringDroppedItems() end,
	DoubleClick = false,
	Tooltip = "Brings all dropped items."
})

Groupboxes.Stairwell_Experimental:AddToggle("EnableDroppedItemsInterval", {
	Text = "Enable Interval",
	Default = false,
	Tooltip = "Automatically brings dropped items at the selected interval."
})

Groupboxes.Stairwell_Experimental:AddSlider("DroppedItemsInterval", {
	Text = "Interval",
	Default = 1,
	Min = 0,
	Max = 60,
	Rounding = 1,
	Compact = false,
	Tooltip = "How often dropped items are brought."
})

Toggles.EnableDroppedItemsInterval:OnChanged(function(enabled)
	if enabled then
		if droppedItemsIntervalRunning then return end
		droppedItemsIntervalRunning = true
		task.spawn(function()
			while Toggles.EnableDroppedItemsInterval.Value do
				BringDroppedItems()
				local interval = Options.DroppedItemsInterval.Value
				if interval <= 0 then
					task.wait()
				else
					task.wait(interval)
				end
			end
			droppedItemsIntervalRunning = false
		end)
	end
end)

Groupboxes.Stairwell_Experimental:AddDivider()

Groupboxes.Stairwell_Experimental:AddToggle("OrbitDroppedItems", {
	Text = "Orbit Dropped Items",
	Default = false,
	Tooltip = "Orbits dropped items around you. Teleports them to you every 10s to prevent despawn."
})

Groupboxes.Stairwell_Experimental:AddSlider("OrbitDroppedItemsHeight", {
	Text = "Height",
	Default = 2,
	Min = -20,
	Max = 20,
	Rounding = 1,
	Compact = false,
	Tooltip = "The height of the orbit."
})

Groupboxes.Stairwell_Experimental:AddSlider("OrbitDroppedItemsDistance", {
	Text = "Distance",
	Default = 5,
	Min = 0,
	Max = 50,
	Rounding = 1,
	Compact = false,
	Tooltip = "The distance of the orbit."
})

Groupboxes.Stairwell_Experimental:AddSlider("OrbitDroppedItemsSpeed", {
	Text = "Speed",
	Default = 2,
	Min = 0,
	Max = 20,
	Rounding = 1,
	Compact = false,
	Tooltip = "The speed of the orbit."
})

Toggles.OrbitDroppedItems:OnChanged(function(OrbitDroppedItemsEnabled)
	if OrbitDroppedItemsConnection then
		OrbitDroppedItemsConnection:Disconnect()
		OrbitDroppedItemsConnection = nil
	end
	if not OrbitDroppedItemsEnabled then return end
	OrbitDroppedItemsAngle = 0
	OrbitDroppedItemsLastTeleport = tick()
	OrbitDroppedItemsPauseUntil = 0
	OrbitDroppedItemsConnection = RunService.Heartbeat:Connect(function(OrbitDroppedItemsDeltaTime)
		if not LocalPlayer or not LocalPlayer.Character then return end
		local OrbitDroppedItemsHumanoidRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local OrbitDroppedItemsDropsFolder = workspace:FindFirstChild("Drops")
		if not OrbitDroppedItemsHumanoidRootPart or not OrbitDroppedItemsDropsFolder then return end
		local OrbitDroppedItemsHeightValue = Options.OrbitDroppedItemsHeight.Value
		local OrbitDroppedItemsDistanceValue = Options.OrbitDroppedItemsDistance.Value
		local OrbitDroppedItemsSpeedValue = Options.OrbitDroppedItemsSpeed.Value
		local OrbitDroppedItemsCurrentTime = tick()
		local OrbitDroppedItemsList = {}
		for _, OrbitDroppedItemsObject in ipairs(OrbitDroppedItemsDropsFolder:GetChildren()) do
			if OrbitDroppedItemsObject:IsA("Model") or OrbitDroppedItemsObject:IsA("BasePart") then
				OrbitDroppedItemsList[#OrbitDroppedItemsList + 1] = OrbitDroppedItemsObject
			end
		end
		local OrbitDroppedItemsCount = #OrbitDroppedItemsList
		if OrbitDroppedItemsCount == 0 then return end
		if OrbitDroppedItemsCurrentTime - OrbitDroppedItemsLastTeleport >= 10 then
			OrbitDroppedItemsLastTeleport = OrbitDroppedItemsCurrentTime
			OrbitDroppedItemsPauseUntil = OrbitDroppedItemsCurrentTime + 2
			local OrbitDroppedItemsCenterPosition = OrbitDroppedItemsHumanoidRootPart.Position
			for _, OrbitDroppedItemsObject in ipairs(OrbitDroppedItemsList) do
				if OrbitDroppedItemsObject:IsA("Model") then
					OrbitDroppedItemsObject:PivotTo(CFrame.new(OrbitDroppedItemsCenterPosition))
				else
					OrbitDroppedItemsObject.CFrame = CFrame.new(OrbitDroppedItemsCenterPosition)
				end
			end
		end
		if OrbitDroppedItemsCurrentTime < OrbitDroppedItemsPauseUntil then return end
		OrbitDroppedItemsAngle += OrbitDroppedItemsDeltaTime * OrbitDroppedItemsSpeedValue
		for OrbitDroppedItemsIndex, OrbitDroppedItemsObject in ipairs(OrbitDroppedItemsList) do
			local OrbitDroppedItemsObjectAngle = OrbitDroppedItemsAngle + ((OrbitDroppedItemsIndex - 1) / OrbitDroppedItemsCount) * math.pi * 2
			local OrbitDroppedItemsOffset = Vector3.new(
				math.cos(OrbitDroppedItemsObjectAngle) * OrbitDroppedItemsDistanceValue,
				OrbitDroppedItemsHeightValue,
				math.sin(OrbitDroppedItemsObjectAngle) * OrbitDroppedItemsDistanceValue
			)
			local OrbitDroppedItemsPosition = OrbitDroppedItemsHumanoidRootPart.Position + OrbitDroppedItemsOffset
			if OrbitDroppedItemsObject:IsA("Model") then
				OrbitDroppedItemsObject:PivotTo(CFrame.new(OrbitDroppedItemsPosition))
			else
				OrbitDroppedItemsObject.CFrame = CFrame.new(OrbitDroppedItemsPosition)
			end
		end
	end)
end)

Toggles.AntiNoise:OnChanged(function(value)
	for i = #Connections, 1, -1 do
		local conn = Connections[i]
		if conn and conn.Disconnect then
			conn:Disconnect()
		end
		table.remove(Connections, i)
	end
	if not value then return end
	local antiNoiseConn = RunService.PreSimulation:Connect(function(dt)
		if not value then return end
		if not LocalPlayer:GetAttribute("Alive") then return end
		local character = LocalPlayer.Character
		if not character then return end
		local rootPart = character:FindFirstChild("HumanoidRootPart")
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local camera = workspace.CurrentCamera
		if not rootPart or not humanoid or not camera then return end
		if humanoid.Health <= 0 then return end
		if rootPart.Anchored then return end
		local state = humanoid:GetState()
		if state == Enum.HumanoidStateType.Dead
			or state == Enum.HumanoidStateType.Ragdoll
			or state == Enum.HumanoidStateType.Climbing
			or state == Enum.HumanoidStateType.Swimming then
			return
		end
		humanoid.AutoRotate = false
		humanoid:Move(Vector3.zero, false)
		local inputVector = Controls:GetMoveVector()
		local inputMagnitude = inputVector.Magnitude
		if inputMagnitude <= 0 then
			rootPart.AssemblyLinearVelocity = Vector3.zero
			return
		end
		local cameraCFrame = camera.CFrame
		local cameraForward = Vector3.new(cameraCFrame.LookVector.X, 0, cameraCFrame.LookVector.Z)
		local cameraRight = Vector3.new(cameraCFrame.RightVector.X, 0, cameraCFrame.RightVector.Z)
		if cameraForward.Magnitude < 0.001 or cameraRight.Magnitude < 0.001 then return end
		cameraForward = cameraForward.Unit
		cameraRight = cameraRight.Unit
		local worldDirection = (cameraRight * inputVector.X) + (cameraForward * -inputVector.Z)
		if worldDirection.Magnitude <= 0 then return end
		worldDirection = worldDirection.Unit
		local finalSpeed = humanoid.WalkSpeed * math.clamp(inputMagnitude, 0, 1)
		local clampedDt = math.clamp(dt, 0, 1 / 30)
		rootPart.AssemblyLinearVelocity = Vector3.zero
		rootPart.CFrame = rootPart.CFrame + (worldDirection * finalSpeed * clampedDt)
		rootPart.CFrame = CFrame.new(rootPart.Position, rootPart.Position + worldDirection)
	end)
	Connections[#Connections + 1] = antiNoiseConn
end)

Toggles.BypassNoise:OnChanged(function(value)
	for i = #Connections, 1, -1 do
		local existingConnection = Connections[i]
		if existingConnection and existingConnection.Disconnect then
			existingConnection:Disconnect()
		end
		table.remove(Connections, i)
	end

	if not value then return end

	local function checkBypassNoiseTvStand(targetTvStand)
		if not targetTvStand:IsA("Model") then return end
		if targetTvStand.Name ~= "TV_Stand" then return end

		local tvStandCurrentCFrame = targetTvStand:GetPivot()

		if tvStandCurrentCFrame.Position.Y > -119 then
			targetTvStand:PivotTo(CFrame.new(
				tvStandCurrentCFrame.Position.X,
				-120,
				tvStandCurrentCFrame.Position.Z
			))
		end
	end

	local bypassNoiseMiscFolder = workspace:FindFirstChild("Misc")
	if not bypassNoiseMiscFolder then return end

	local bypassNoiseMiscChildAddedConnection = bypassNoiseMiscFolder.ChildAdded:Connect(function(bypassNoiseNewChild)
		checkBypassNoiseTvStand(bypassNoiseNewChild)
	end)

	Connections[#Connections + 1] = bypassNoiseMiscChildAddedConnection

	for _, bypassNoiseMiscChild in ipairs(bypassNoiseMiscFolder:GetChildren()) do
		checkBypassNoiseTvStand(bypassNoiseMiscChild)
	end
end)

Toggles.DroppedItemValue:OnChanged(function(DroppedItemValue)
	local DroppedItemValueScreenGui = game:GetService("CoreGui"):FindFirstChild("DropsCoinCounter")
	if not DroppedItemValue then
		if DroppedItemValueScreenGui then DroppedItemValueScreenGui:Destroy() end
		return
	end
	local DroppedItemValueWorkspaceDrops = workspace:WaitForChild("Drops")
	if DroppedItemValueScreenGui then DroppedItemValueScreenGui:Destroy() end
	DroppedItemValueScreenGui = Instance.new("ScreenGui")
	DroppedItemValueScreenGui.Name = "DropsCoinCounter"
	DroppedItemValueScreenGui.ResetOnSpawn = false
	DroppedItemValueScreenGui.Parent = game:GetService("CoreGui")
	local DroppedItemValueCoinText = Instance.new("TextLabel")
	DroppedItemValueCoinText.Name = "CoinText"
	DroppedItemValueCoinText.AnchorPoint = Vector2.new(0.5, 0)
	DroppedItemValueCoinText.Position = UDim2.new(0.5, 0, 0.02, 0)
	DroppedItemValueCoinText.Size = UDim2.new(0, 250, 0, 40)
	DroppedItemValueCoinText.BackgroundTransparency = 1
	DroppedItemValueCoinText.Text = "Items: 0"
	DroppedItemValueCoinText.TextSize = 24
	DroppedItemValueCoinText.Font = Enum.Font.GothamBold
	DroppedItemValueCoinText.TextColor3 = Color3.fromRGB(255, 255, 255)
	DroppedItemValueCoinText.TextStrokeTransparency = 0.5
	DroppedItemValueCoinText.Parent = DroppedItemValueScreenGui
	local DroppedItemValueCountedDrops = {}
	task.spawn(function()
		while Toggles.DroppedItemValue.Value do
			for _, DroppedItemValueDrop in ipairs(DroppedItemValueWorkspaceDrops:GetChildren()) do
				if DroppedItemValueDrop:IsA("Model") and not DroppedItemValueCountedDrops[DroppedItemValueDrop] then
					DroppedItemValueDrop:SetAttribute("CoinsChecked", true)
					DroppedItemValueCountedDrops[DroppedItemValueDrop] = true
				end
			end
			for DroppedItemValueDrop in pairs(DroppedItemValueCountedDrops) do
				if not DroppedItemValueDrop.Parent or DroppedItemValueDrop.Parent ~= DroppedItemValueWorkspaceDrops then
					DroppedItemValueCountedDrops[DroppedItemValueDrop] = nil
				end
			end
			local DroppedItemValueTotalItems = 0
			for DroppedItemValueDrop in pairs(DroppedItemValueCountedDrops) do
				if DroppedItemValueDrop.Parent == DroppedItemValueWorkspaceDrops then
					DroppedItemValueTotalItems += 1
				end
			end
			DroppedItemValueCoinText.Text = "Items: " .. DroppedItemValueTotalItems
			task.wait(1)
		end
		if DroppedItemValueScreenGui and DroppedItemValueScreenGui.Parent then
			DroppedItemValueScreenGui:Destroy()
		end
	end)
end)

-- Halloween
Groupboxes.Halloween_Misc = Tabs.Halloween:AddLeftGroupbox("Exploits / Anti")
--[[
 Groupboxes.Halloween_Misc:AddButton({
	Text = "Candy Farm",
	Func = function() loadstring(BHUB_VERITY_SRC)() end,
	DoubleClick = false,
	Tooltip = "By Indexell."
}) 
--]]
Groupboxes.Halloween_Misc:AddToggle("SkipCutsenesHalloween", {
	Text = "Skip Cutsenes", Default = false,
	Tooltip = "Skip cutsenes."
})
Groupboxes.Halloween_Misc:AddToggle("RemoveFogHalloween", {
    Text = "Remove Extra Fog",
    Default = false,
    Tooltip = "Removes The extra fog."
})
Groupboxes.Halloween_Misc:AddButton({
	Text = "Bring Dropped Candy",
	Func = function() BringDroppedItems() end,
	DoubleClick = false,
	Tooltip = "Brings all dropped Candy (use for the depot)."
})

Groupboxes.Halloween_Misc:AddToggle("EnableDroppedItemsIntervalHalloween", {
	Text = "Enable Interval",
	Default = false,
	Tooltip = "Automatically brings candy items at the selected interval."
})

Groupboxes.Halloween_Misc:AddSlider("DroppedItemsIntervalHalloween", {
	Text = "Interval",
	Default = 1,
	Min = 0,
	Max = 60,
	Rounding = 1,
	Compact = false,
	Tooltip = "How often dropped items are brought."
})

Toggles.EnableDroppedItemsIntervalHalloween:OnChanged(function(enabled)
	if enabled then
		if droppedItemsIntervalRunning then return end
		droppedItemsIntervalRunning = true
		task.spawn(function()
			while Toggles.EnableDroppedItemsIntervalHalloween.Value do
				BringDroppedItems()
				local interval = Options.DroppedItemsIntervalHalloween.Value
				if interval <= 0 then
					task.wait()
				else
					task.wait(interval)
				end
			end
			droppedItemsIntervalRunning = false
		end)
	end
end)

Toggles.SkipCutsenesHalloween:OnChanged(function(Value)
    if Value then
        task.spawn(function()
            local Event = game:GetService("ReplicatedStorage").FloorReplicated.ClientRemote.SkipCutscene.Remote

            while Toggles.SkipCutsenesHalloween.Value do
                Event:FireServer(1, true)
                Event:FireServer(2, true)


                task.wait(0.5)
            end
        end)
    end
end)
Toggles.RemoveFogHalloween:OnChanged(function(Value)
    if Value then
        task.spawn(function()
            while Toggles.RemoveFogHalloween.Value do
                for _, v in ipairs(workspace:GetDescendants()) do
                    if v.Name == "FogScout" or v.Name == "FogHolder" then
                        v:Destroy()
                    end
                end

                task.wait(0.5)
            end
        end)
    end
end)
-- hi

Groupboxes.Exploits_BypassRight = Tabs.Exploits:AddRightGroupbox("Bypass")
Groupboxes.Exploits_BypassRight:AddToggle("DisableAnticheat", {
	Text = "Anticheat Bypass", Default = false,
	Tooltip = "Completely disables the anticheat, after interacting with a ladder."
})
Groupboxes.Exploits_BypassRight:AddToggle("VelocityManipulationToggle", {
	Text = "Velocity Manipulation", Default = false,
	Tooltip = "Moves your character forward slowly, mitigating the game's anti-noclip."
})
Toggles.DisableAnticheat:OnChanged(function(Value)
	if Globals.AnticheatDisabled == true and not Value then
		RemotesFolder.ClimbLadder:FireServer()
		Globals.AnticheatDisabled = false
	end
end)
Toggles.VelocityManipulationToggle:AddKeyPicker("VelocityManipulationKeybind", {
	Text = "Velocity Manipulation", Default = "V",
	Mode = Library.IsMobile and "Toggle" or "Hold", SyncToggleState = true
})
Groupboxes.Exploits_BypassRight:AddDropdown("VelocityManipulationMode", {
	Values = {"Velocity", "Pivot"}, Text = "Manipulation Method",
	Default = 1,
})

Groupboxes.Exploits_BypassRight:AddDivider()
Groupboxes.Exploits_BypassRight:AddToggle("InfiniteItemsToggle", {
	Text = "Infinite Items", Default = false,
	Tooltip = "Allows certain items to be used without draining their uses.",
	Disabled = not Functions.CheckCompatability({"fireproximityprompt"}),
	DisabledTooltip = Globals.IncompatibleMessage
})
Groupboxes.Exploits_BypassRight:AddDropdown("InfiniteItemsList", {
	Text = "Item List",
	Values = { "Lockpicks", "Skeleton Key", "Shears", "Multitool" },
	Multi = true, AllowNull = true,
	Disabled = not Functions.CheckCompatability({"fireproximityprompt"}),
	DisabledTooltip = Globals.IncompatibleMessage
})

Groupboxes.Exploits_BypassRight:AddToggle("InfCrucifix", {
	Text = "Infinite Crucifix",
	Default = false,
	Tooltip = "Risky! You can die or lose the Crucifix. Recommended to have low ping and stable fps.",
	Risky = Floor ~= "Ballz",
})


local InfCrucifixDropTable = {
	RushMoving   = 54,
	AmbushMoving = 67,
	A60          = 70,
	GlitchRush   = 120,
	GlitchAmbush = 155,
	A120         = 75,

}



Toggles.InfCrucifix:OnChanged(function(Value)
	print("i allive")
	local InfCrucifixRaycastParams = RaycastParams.new()
	InfCrucifixRaycastParams.FilterType = Enum.RaycastFilterType.Blacklist

	local InfCrucifixConnection
	InfCrucifixConnection = RunService.RenderStepped:Connect(function()
		if not Toggles.InfCrucifix.Value then
			if InfCrucifixConnection then
				InfCrucifixConnection:Disconnect()
			end
			return
		end

		local InfCrucifixCharacter = game.Players.LocalPlayer
		if not InfCrucifixCharacter then
			return
		end

		local InfCrucifixCollision = InfCrucifixCharacter:FindFirstChild("CollisionPart")
		if not InfCrucifixCollision then
			return
		end

		InfCrucifixRaycastParams.FilterDescendantsInstances = {InfCrucifixCharacter}

		for _, InfCrucifixEntity in ipairs(Workspace:GetChildren()) do
			local InfCrucifixMaxDistance = InfCrucifixDropTable[InfCrucifixEntity.Name]
			if not InfCrucifixMaxDistance or not InfCrucifixEntity.PrimaryPart then
				continue
			end

			InfCrucifixEntity.PrimaryPart.CanCollide = true
			InfCrucifixEntity.PrimaryPart.CanQuery = true

			local InfCrucifixOrigin = InfCrucifixCollision.Position
			local InfCrucifixDirection = InfCrucifixEntity.PrimaryPart.Position - InfCrucifixOrigin
			local InfCrucifixRayResult = Workspace:Raycast(InfCrucifixOrigin, InfCrucifixDirection, InfCrucifixRaycastParams)

			if not InfCrucifixRayResult or not InfCrucifixRayResult.Instance:IsDescendantOf(InfCrucifixEntity) then
				continue
			end

			local InfCrucifixDistance = (InfCrucifixCollision.Position - InfCrucifixEntity.PrimaryPart.Position).Magnitude
			if InfCrucifixDistance >= InfCrucifixMaxDistance then
				continue
			end

			local InfCrucifixTool = InfCrucifixCharacter:FindFirstChildOfClass("Tool")
			if not InfCrucifixTool or InfCrucifixTool.Name ~= "Crucifix" then
				continue
			end

			task.spawn(function()
				ReplicatedStorage.RemotesFolder.DropItem:FireServer(InfCrucifixTool)
				task.wait(0.54)
				print("hi")
				local InfCrucifixDrops = Workspace:FindFirstChild("Drops")
				if not InfCrucifixDrops then
					return
				end

				local InfCrucifixDropped = InfCrucifixDrops:FindFirstChild("Crucifix")
				if not InfCrucifixDropped then
					return
				end

				local InfCrucifixPrompt = InfCrucifixDropped:FindFirstChildOfClass("ProximityPrompt")
				if InfCrucifixPrompt then
					fireproximityprompt(InfCrucifixPrompt)
				end
			end)
			print ("hi")
			task.wait(0.6)
		end
	end)
end)


Groupboxes.Exploits_BypassRight:AddDivider()
Groupboxes.Exploits_BypassRight:AddToggle("PositionSpoof", {
	Text = "Position Spoof", Default = false,
	Tooltip = "Makes your character appear underground on the server, protecting you from rush-like entities."
})
Groupboxes.Exploits_BypassRight:AddToggle("CrouchSpoof", {
	Text = "Crouch Spoof", Default = false, Tooltip = "Makes the game think you are always crouching."
})
Toggles.PositionSpoof:OnChanged(function(Value)
	if Floor ~= "Fools" and Floor ~= "OldHotel" then
		if Value then
			RootPart.CFrame = RootPart.CFrame * CFrame.new(0, -2.346, 0)
			Humanoid.HipHeight = 0.05
			RemotesFolder.Crouch:FireServer(true, true)
		else
			RootPart.CFrame = RootPart.CFrame * CFrame.new(0, 2.346, 0)
			Humanoid.HipHeight = 2.396
		end
	end
end)
Toggles.PositionSpoof:AddKeyPicker("PositionSpoof", {
	Text = "Position Spoof", Default = "B", Mode = "Toggle", SyncToggleState = true
})
Toggles.CrouchSpoof:OnChanged(function(Value)
	if RemotesFolder:FindFirstChild("Crouch") then
		RemotesFolder.Crouch:FireServer(Value and true or Functions.IsCrouching(), true)
	end
end)

Groupboxes.Exploits_Remove = Tabs.Exploits:AddRightGroupbox("Remove")
Groupboxes.Exploits_Remove:AddToggle("RemoveScreech", { Text = "Remove Screech",  Default = false, Tooltip = "Prevents 'Screech' from spawning." })
Groupboxes.Exploits_Remove:AddToggle("RemoveHalt",    { Text = "Remove Halt",     Default = false, Tooltip = "Prevents 'Halt' from spawning." })
Groupboxes.Exploits_Remove:AddToggle("RemoveA90",     { Text = "Remove A-90",     Default = false, Tooltip = "Prevents 'A-90' from spawning." })
Groupboxes.Exploits_Remove:AddToggle("RemoveDread",   { Text = "Remove Dread",    Default = false, Tooltip = "Prevents 'Dread' from spawning." })
Groupboxes.Exploits_Remove:AddToggle("RemoveSurge", { Text = "Remove Surge", Default = false, Tooltip = "Prevents 'Surge' from spawning."})
Groupboxes.Exploits_Remove:AddDivider()
Groupboxes.Exploits_Remove:AddToggle("NoScreechDamage", { Text = "No Screech Damage", Default = false, Tooltip = "Prevents 'Screech' from hurting you." })
Groupboxes.Exploits_Remove:AddToggle("NoHaltDamage",    { Text = "No Halt Damage",    Default = false, Tooltip = "Prevents 'Halt' from hurting you." })
Groupboxes.Exploits_Remove:AddToggle("NoA90Damage",     { Text = "No A-90 Damage",    Default = false, Tooltip = "Prevents 'A-90' from hurting you." })
Groupboxes.Exploits_Remove:AddToggle("NoSurgeDamage",   { Text = "No Surge Damage",   Default = false, Tooltip = "Prevents 'Surge' from hurting you." })

Toggles.NoScreechDamage:OnChanged(function(Value)
	if Value then
		FakeEvents.Screech.Parent = RemotesFolder
		FakeEvents.Screech_Real = FakeEvents.Screech_Real or BHUB_FindRemote("Screech")
		if FakeEvents.Screech_Real then FakeEvents.Screech_Real.Parent = nil end
	else
		FakeEvents.Screech_Real = FakeEvents.Screech_Real or BHUB_FindRemote("Screech")
		if FakeEvents.Screech_Real then FakeEvents.Screech_Real.Parent = RemotesFolder end
		FakeEvents.Screech.Parent = nil
	end
end)
Toggles.NoHaltDamage:OnChanged(function(Value)
	if Value then
		FakeEvents.Shade.Parent = RemotesFolder
		FakeEvents.Shade_Real = FakeEvents.Shade_Real or BHUB_FindRemote("ShadeResult")
		if FakeEvents.Shade_Real then FakeEvents.Shade_Real.Parent = nil end
	else
		FakeEvents.Shade_Real = FakeEvents.Shade_Real or BHUB_FindRemote("ShadeResult")
		if FakeEvents.Shade_Real then FakeEvents.Shade_Real.Parent = RemotesFolder end
		FakeEvents.Shade.Parent = nil
	end
end)
Toggles.NoA90Damage:OnChanged(function(Value)
	if RemotesFolder:FindFirstChild("A90") then
		if Value then
			FakeEvents.A90.Parent = RemotesFolder
			FakeEvents.A90_Real = FakeEvents.A90_Real or BHUB_FindRemote("A90")
			if FakeEvents.A90_Real then FakeEvents.A90_Real.Parent = nil end
		else
			FakeEvents.A90_Real = FakeEvents.A90_Real or BHUB_FindRemote("A90")
			if FakeEvents.A90_Real then FakeEvents.A90_Real.Parent = RemotesFolder end
			FakeEvents.A90.Parent = nil
		end
	end
end)
Toggles.NoSurgeDamage:OnChanged(function(Value)
	if RemotesFolder:FindFirstChild("SurgeRemote") then
		if Value then
			FakeEvents.Surge.Parent = RemotesFolder
			FakeEvents.Surge_Real = FakeEvents.Surge_Real or BHUB_FindRemote("SurgeRemote")
			if FakeEvents.Surge_Real then FakeEvents.Surge_Real.Parent = nil end
		else
			FakeEvents.Surge_Real = FakeEvents.Surge_Real or BHUB_FindRemote("SurgeRemote")
			if FakeEvents.Surge_Real then FakeEvents.Surge_Real.Parent = RemotesFolder end
			FakeEvents.Surge.Parent = nil
		end
	end
end)

local Modules = {}

Toggles.RemoveScreech:OnChanged(function(Value)
	if Value then
		task.spawn(function()
			while Toggles.RemoveScreech.Value do
				local Camera = workspace:FindFirstChild("Camera")

				if Camera then
					local Screech = Camera:FindFirstChild("Screech")

					if Screech then
						Screech:Destroy()
					end
				end

				task.wait()
			end
		end)
	end
end)
Toggles.RemoveHalt:OnChanged(function(Value)
	if Modules.Shade then Modules.Shade.Name = Value and "Shade_Disabled" or "Shade" end
end)
Toggles.RemoveA90:OnChanged(function(Value)
	if Modules.A90 then
		Modules.A90.Name = Value and "A90_Disabled" or "A90"
	end
end)
Toggles.RemoveDread:OnChanged(function(Value)
	if Modules.Dread then
		Modules.Dread.Name = Value and "Dread_Disabled" or "Dread"
	end
end)
Toggles.RemoveSurge:OnChanged(function(Value)
	if Globals.SurgeFrame then
		Globals.SurgeFrame.Name = (Value and "SurgeVignette_Disabled" or "SurgeVignette")
	end
end)

Groupboxes.Exploits_Audio = Tabs.Exploits:AddLeftGroupbox("Audio")
Globals.JamMuffle = (Services.SoundService:WaitForChild("Main", 10) or Instance.new("Folder")):FindFirstChild("Jamming") or Instance.new("EqualizerSoundEffect")

Groupboxes.Exploits_Audio:AddToggle("RemoveFootstepSounds",    { Text = "Remove Footstep Sounds",    Default = false, Tooltip = "Removes the sounds when walking." })
Groupboxes.Exploits_Audio:AddToggle("RemoveJamminMusic",       { Text = "Remove Jammin Music",       Default = false, Tooltip = "Removes the music and muffle effect from the 'Jammin' modifier." })
Groupboxes.Exploits_Audio:AddToggle("RemoveInteractingSounds", { Text = "Remove Interacting Sounds", Default = false, Tooltip = "Removes the sounds when interacting with proximity prompts." })

Toggles.RemoveJamminMusic:OnChanged(function(Value)
	local Jam = Globals.MainUI.Initiator.Main_Game.Health:FindFirstChild("Jam")
	if Jam then
		Jam.Volume = Value and 0 or 0.45
		Globals.JamMuffle.Enabled = LiveModifiers:FindFirstChild("Jammin") and not Value or false
	end
end)
Toggles.RemoveInteractingSounds:OnChanged(function(Value)
	pcall(function()
		local MainGameMod = Globals.MainUI.Initiator:FindFirstChild("Main_Game")
		local PS = MainGameMod and MainGameMod:FindFirstChild("PromptService")
		if PS then
			if PS:FindFirstChild("Triggered") then PS.Triggered.Volume = Value and 0 or 0.04 end
			if PS:FindFirstChild("Holding") then PS.Holding.Volume = Value and 0 or 0.1 end
			if PS:FindFirstChild("Notification") then PS.Notification.Volume = Value and 0 or 0.03 end
		end
		local ReminderMod = MainGameMod and MainGameMod:FindFirstChild("Reminder")
		if ReminderMod and ReminderMod:FindFirstChild("Caption") then ReminderMod.Caption.Volume = Value and 0 or 0.1 end
	end)
end)

Groupboxes.Visuals_LeftTab = Tabs.Visuals:AddLeftTabbox("Camera / Effects")
Groupboxes.Visuals_Camera = Groupboxes.Visuals_LeftTab:AddTab("Camera")
Groupboxes.Visuals_Viewmodel = Groupboxes.Visuals_LeftTab:AddTab("Viewmodel")
Groupboxes.ESP_Base:AddToggle("AmbientToggle", { Text = "Ambient", Default = false, Tooltip = "Changes the lighting color to the specified value." })
Groupboxes.ESP_Base:AddSlider("FieldOfView", { Text = "Field of View", Min = 1, Max = 120, Default = 70, Rounding = 0 })
Groupboxes.ESP_Base:AddToggle("FOVToggle", {    Text = "Custom FOV",    Default = false,    Tooltip = "Only applies the Field of View slider when enabled." })
Toggles.FOVToggle:AddKeyPicker("FovToggle", {Text = "Custom Fov", Default = "O", Mode = "Toggle", SyncToggleState = true})
Groupboxes.Visuals_Camera:AddDivider()
Groupboxes.Visuals_Camera:AddToggle("RemoveCameraShake", {
	Text = "Remove Camera Shake", Default = false, Tooltip = "Prevents the camera from shaking.",
	Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage
})
Groupboxes.Visuals_Camera:AddToggle("RemoveCameraBobbing", {
	Text = "Remove Camera Bobbing", Default = false, Tooltip = "Prevents the camera from bobbing when moving.",
	Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage
})
Groupboxes.Visuals_Camera:AddToggle("RemoveCutscenes", { Text = "Remove Cutscenes", Default = false, Tooltip = "Removes all non-necessary cutscenes." })
Groupboxes.Visuals_Camera:AddToggle("RemoveCameraFog", { Text = "Remove Fog", Default = false, Tooltip = "Removes all fog effects from the camera." })
Groupboxes.Visuals_Camera:AddDivider()
Groupboxes.Visuals_Camera:AddToggle("ThirdPersonToggle", { Text = "Third Person", Default = false, Tooltip = "Zooms out your camera, allowing you to see your character from behind." })
Toggles.ThirdPersonToggle:AddKeyPicker("ThirdPersonKeybind", { Text = "Third Person", Default = "T", Mode = "Toggle", SyncToggleState = true })
Groupboxes.Visuals_Camera:AddSlider("ThirdPersonOffsetX", { Text = "X Offset", Min = -10, Max = 10, Default = 1.5, Rounding = 1, Compact = true })
Groupboxes.Visuals_Camera:AddSlider("ThirdPersonOffsetY", { Text = "Y Offset", Min = -10, Max = 10, Default = 1,   Rounding = 1, Compact = true })
Groupboxes.Visuals_Camera:AddSlider("ThirdPersonOffsetZ", { Text = "Z Offset", Min = -10, Max = 10, Default = 5,   Rounding = 1, Compact = true })
Groupboxes.Visuals_Camera:AddToggle("ThirdPersonWallCheck", { Text = "Wall Check", Default = false, Tooltip = "Prevents third person from going through walls." })
Groupboxes.Visuals_Camera:AddDivider()
Groupboxes.Visuals_Viewmodel:AddToggle("ViewmodelOffsetToggle", {
	Text = "Viewmodel Offset", Default = false, Tooltip = "Changes the offset of your viewmodel while holding an item.",
	Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage
})
Groupboxes.Visuals_Viewmodel:AddSlider("ViewmodelOffsetX", { Text = "X Offset", Min = -10, Max = 10, Default = 0, Rounding = 1, Compact = true, Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage })
Groupboxes.Visuals_Viewmodel:AddSlider("ViewmodelOffsetY", { Text = "Y Offset", Min = -10, Max = 10, Default = 0, Rounding = 1, Compact = true, Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage })
Groupboxes.Visuals_Viewmodel:AddSlider("ViewmodelOffsetZ", { Text = "Z Offset", Min = -10, Max = 10, Default = 0, Rounding = 1, Compact = true, Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage })

Toggles.AmbientToggle:AddColorPicker("AmbientColor", { Text = "Ambient", Default = Color3.fromRGB(255, 255, 255), Transparency = 0 })
Toggles.AmbientToggle:OnChanged(function(Value)
	local OldAmbient = CurrentRooms:FindFirstChild(tostring(LocalPlayer:GetAttribute("CurrentRoom"))):GetAttribute("Ambient")
	Services.TweenService:Create(Services.Lighting, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
		Ambient = Value and Options.AmbientColor.Value or OldAmbient
	}):Play()
end)

local Main_Game
local ClientModules

Toggles.RemoveCameraBobbing:OnChanged(function(Value)
	if Main_Game then Main_Game.spring.Speed = Value and 9e9 or 8 end
end)
Toggles.RemoveCameraFog:OnChanged(function(Value)
	Services.Lighting.FogEnd = Value and 10000000 or Globals.OldFog
	for _, Object in Globals.FogInstances do
		Object.Density = Value and 0 or Object:GetAttribute("Density_Old")
	end
end)
Toggles.RemoveCutscenes:OnChanged(function(Value)
    local Cutscenes = Globals.MainUI.Initiator.Main_Game.RemoteListener.Cutscenes
    for _, Object in pairs(Cutscenes:GetChildren()) do
        if table.find(CutsceneNames, Object.Name) and Object:IsA("ModuleScript") or table.find(CutsceneNames, Object:GetAttribute("OriginalName")) and Object:IsA("ModuleScript") then
            Object.Name = (Value and Object.Name .. "_Disabled" or Object:GetAttribute("OriginalName"))
        end
    end
    for _, Object in pairs(FloorReplicated:GetChildren()) do
        if table.find(CutsceneNames, Object.Name) and Object:IsA("ModuleScript") or table.find(CutsceneNames, Object:GetAttribute("OriginalName")) and Object:IsA("ModuleScript") then
            Object.Name = (Value and Object.Name .. "_Disabled" or Object:GetAttribute("OriginalName"))
        end
    end
end)

Groupboxes.Visuals_Effects = Groupboxes.Visuals_LeftTab:AddTab("Effects")
Groupboxes.Visuals_Effects:AddToggle("TransparentHidingSpotsToggle", { Text = "Transparent Hiding Spots", Default = false, Tooltip = "Makes a hiding spot transparent when you enter it." })
Groupboxes.Visuals_Effects:AddSlider("TransparentHidingSpotsSlider", { Text = "Transparency", Min = 0, Max = 1, Default = 0.5, Rounding = 2, Compact = true })

local function ApplyHidingTransparency(Value, SliderValue)
	for _, Object in Objects.HidingSpots do
		local IsHiding = false
		for _, Child in Object:GetDescendants() do
			if Child.Name == "HiddenPlayer" and Child.Value == Character then
				IsHiding = true
				break
			end
		end
		for _, Part in Object:GetDescendants() do
			if Part:IsA("BasePart") and Part:GetAttribute("Transparency_Old") then
				Services.TweenService:Create(Part, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
					Transparency = (Value and IsHiding) and SliderValue or Part:GetAttribute("Transparency_Old")
				}):Play()
			end
		end
	end
end

Toggles.TransparentHidingSpotsToggle:OnChanged(function(Value)
	ApplyHidingTransparency(Value, Options.TransparentHidingSpotsSlider.Value)
end)
Options.TransparentHidingSpotsSlider:OnChanged(function(Value)
	ApplyHidingTransparency(Toggles.TransparentHidingSpotsToggle.Value, Value)
end)

Groupboxes.Visuals_Effects:AddDivider()
Groupboxes.Visuals_Effects:AddToggle("DisableGlitchJumpscare",   { Text = "Disable Glitch Jumpscare",   Default = false, Tooltip = "Disables the jumpscare from 'Glitch'" })
Groupboxes.Visuals_Effects:AddToggle("DisableTimothyJumpscare",  { Text = "Disable Timothy Jumpscare",  Default = false, Tooltip = "Disables the jumpscare from 'Timothy'" })
Groupboxes.Visuals_Effects:AddToggle("DisableVoidJumpscare",     { Text = "Disable Void Jumpscare",     Default = false, Tooltip = "Disables the jumpscare from 'Void'" })
Groupboxes.Visuals_Effects:AddDivider()
Groupboxes.Visuals_Effects:AddToggle("DisableHideVignette",      { Text = "Disable Hide Vignette",      Default = false, Tooltip = "Disables the hiding screen effect." })
Groupboxes.Visuals_Effects:AddToggle("DisableFiredampEffect",    { Text = "Disable Firedamp Effect",    Default = false, Tooltip = "Disables the firedamp screen effect." })
Groupboxes.Visuals_Effects:AddToggle("DisableEntityJumpscares",  { Text = "Disable Entity Jumpscares",  Default = false, Tooltip = "Disables jumpscares from entities like Rush and Ambush." })

Toggles.DisableGlitchJumpscare:OnChanged(function(Value)
	pcall(function()
		local m = Modules.Glitch
		if not m then
			local emf = ClientModules and ClientModules:FindFirstChild("EntityModules")
			m = emf and (emf:FindFirstChild("Glitch") or emf:FindFirstChild("Glitch_Disabled"))
			if m then Modules.Glitch = m end
		end
		if m then m.Name = Value and "Glitch_Disabled" or "Glitch" end
	end)
end)
Toggles.DisableTimothyJumpscare:OnChanged(function(Value)
	Modules.SpiderJumpscare.Name = Value and "SpiderJumpscare_Disabled" or "SpiderJumpscare"
end)
Toggles.DisableVoidJumpscare:OnChanged(function(Value)
	if Modules.Void then Modules.Void.Name = Value and "Void_Disabled" or "Void" end
end)
Toggles.DisableHideVignette:OnChanged(function(Value)
	local Vignette = Globals.MainUI:FindFirstChild("HideVignette") or Globals.MainUI.MainFrame:FindFirstChild("HideVignette")
	if Vignette then Vignette.Image = Value and "Disabled" or "rbxassetid://6100076320" end
end)
Toggles.DisableFiredampEffect:OnChanged(function(Value)
	for _, Object in CurrentRooms:GetChildren() do
		if Value then
			Object:SetAttribute("Firedamp", false)
			for _, FiredampObj in Camera:GetChildren() do
				if FiredampObj.Name == "LiveFiredamp" then FiredampObj:Destroy() end
			end
		else
			Object:SetAttribute("Firedamp", Object:GetAttribute("Firedamp_Old"))
		end
	end
	local Old = LocalPlayer:GetAttribute("CurrentRoom")
	LocalPlayer:SetAttribute("CurrentRoom", 0)
	task.wait()
	LocalPlayer:SetAttribute("CurrentRoom", Old)
end)
Toggles.DisableEntityJumpscares:OnChanged(function(Value)
	local Jumpscares = Globals.MainUI.Initiator.Main_Game.RemoteListener:FindFirstChild("Jumpscares")
		or Globals.MainUI.Initiator.Main_Game.RemoteListener:FindFirstChild("Jumpscares_Disabled")
	if Jumpscares then
		Jumpscares.Name = Value and "Jumpscares_Disabled" or "Jumpscares"
		for _, Object in Objects.JumpscareModules do
			Object.Name = Value and (Object:GetAttribute("OriginalName") .. "_Disabled") or Object:GetAttribute("OriginalName")
		end
	end
end)

Groupboxes.Visuals_RightTab     = Tabs.Visuals:AddRightTabbox("Entities / Settings / Entity Nodes")
Groupboxes.Visuals_Entities     = Groupboxes.Visuals_RightTab:AddTab("Entities")
Groupboxes.Visuals_EntitySettings = Groupboxes.Visuals_RightTab:AddTab("Settings")

Groupboxes.Visuals_Entities:AddDropdown("EntityList", {
	Text = "Entity List",
	Values = { "Rush","Bash","Scribbles","Teller","DronesStampede","Creak","Noise","Noise_TV","Balls","Portrait","CreakHalloween","Weaveling","Ambush","Eyes","Halt","Blitz","Lookman","Gloombat Swarm","A-60","A-120","Sally","Jeff the Killer","Groundskeeper","Monument","AR0xMBUSH","RNIUSHCG==" },
	Default = { "Rush","Bash","Scribbles","Teller","DronesStampede","Creak","Noise","Noise_TV","Balls","Portrait","CreakHalloween","Weaveling","Ambush","Eyes","Halt","Blitz","Lookman","Gloombat Swarm","A-60","A-120","Sally","Jeff the Killer","Groundskeeper","Monument","AR0xMBUSH","RNIUSHCG==" },
	Multi = true, AllowNull = true
})
Groupboxes.Notify_Main:AddToggle("NotifyEntities",    { Text = "Notify Entities",    Default = false, Tooltip = "Sends a notification when an entity spawns." })
Groupboxes.Visuals_Entities:AddDivider()
Groupboxes.Visuals_Entities:AddToggle("ShowEntityPath", {
    Text = "Show Entity Path",
    Default = false,
    Tooltip = "Shows the path of entitys."
})


Groupboxes.Visuals_Entities:AddSlider("ShowEntityPathNodeTransparency", {
    Text = "Node Transparency",
    Default = 0,
    Min = 0,
    Max = 1,
    Rounding = 2,
    Compact = false,
    Tooltip = "Transparency of the path nodes when shown"
})

Groupboxes.Visuals_Entities:AddSlider("ShowEntityPathLineTransparency", {
    Text = "Line Transparency",
    Default = 0.15,
    Min = 0,
    Max = 1,
    Rounding = 2,
    Compact = false,
    Tooltip = "Transparency of the path lines"
})

Groupboxes.Visuals_Entities:AddSlider("ShowEntityPathLineThickness", {
    Text = "Line Thickness",
    Default = 0.3,
    Min = 0.08,
    Max = 1.2,
    Rounding = 2
})

local ShowEntityPathLines = {}

local function ShowEntityPathClearAllLines()
    for _, ShowEntityPathRoomLines in pairs(ShowEntityPathLines) do
        for _, ShowEntityPathLine in ipairs(ShowEntityPathRoomLines) do
            if ShowEntityPathLine and ShowEntityPathLine.Parent then
                ShowEntityPathLine:Destroy()
            end
        end
    end
    table.clear(ShowEntityPathLines)
end

local function ShowEntityPathCreateLine(ShowEntityPathPoint1, ShowEntityPathPoint2, ShowEntityPathTransparency, ShowEntityPathThickness, ShowEntityPathParent)
    local ShowEntityPathDistance = (ShowEntityPathPoint1 - ShowEntityPathPoint2).Magnitude
    if ShowEntityPathDistance < 0.05 then
        return nil
    end

    local ShowEntityPathLinePart = Instance.new("Part")
    ShowEntityPathLinePart.Name = "PathLine"
    ShowEntityPathLinePart.Anchored = true
    ShowEntityPathLinePart.CanCollide = false
    ShowEntityPathLinePart.CanQuery = false
    ShowEntityPathLinePart.CanTouch = false
    ShowEntityPathLinePart.CastShadow = false
    ShowEntityPathLinePart.Material = Enum.Material.ForceField
    ShowEntityPathLinePart.Color = Color3.fromRGB(0, 255, 210)
    ShowEntityPathLinePart.Transparency = ShowEntityPathTransparency
    ShowEntityPathLinePart.Size = Vector3.new(ShowEntityPathThickness, ShowEntityPathThickness, ShowEntityPathDistance)
    ShowEntityPathLinePart.CFrame = CFrame.lookAt(ShowEntityPathPoint1, ShowEntityPathPoint2) * CFrame.new(0, 0, -ShowEntityPathDistance / 2)
    ShowEntityPathLinePart.Parent = ShowEntityPathParent
    return ShowEntityPathLinePart
end

local function ShowEntityPathGetSortedNodes(ShowEntityPathNodes)
    local ShowEntityPathSortedNodes = {}
    for _, ShowEntityPathNode in ipairs(ShowEntityPathNodes:GetChildren()) do
        if ShowEntityPathNode:IsA("BasePart") then
            local ShowEntityPathNodeNumber = tonumber(ShowEntityPathNode.Name)
            if ShowEntityPathNodeNumber then
                table.insert(ShowEntityPathSortedNodes, {
                    Part = ShowEntityPathNode,
                    Number = ShowEntityPathNodeNumber
                })
            end
        end
    end
    table.sort(ShowEntityPathSortedNodes, function(a, b)
        return a.Number < b.Number
    end)
    return ShowEntityPathSortedNodes
end

local function ShowEntityPathSetNodeTransparency(ShowEntityPathTransparency)
    for _, ShowEntityPathRoom in ipairs(workspace.CurrentRooms:GetChildren()) do
        local ShowEntityPathNodes = ShowEntityPathRoom:FindFirstChild("PathfindNodes")
        if ShowEntityPathNodes then
            for _, ShowEntityPathNode in ipairs(ShowEntityPathNodes:GetChildren()) do
                if ShowEntityPathNode:IsA("BasePart") then
                    ShowEntityPathNode.Transparency = ShowEntityPathTransparency
                end
            end
        end
    end
end

local function ShowEntityPathSetLineTransparency(ShowEntityPathTransparency)
    for _, ShowEntityPathRoomLines in pairs(ShowEntityPathLines) do
        for _, ShowEntityPathLine in ipairs(ShowEntityPathRoomLines) do
            if ShowEntityPathLine and ShowEntityPathLine.Parent then
                ShowEntityPathLine.Transparency = ShowEntityPathTransparency
            end
        end
    end
end

local function ShowEntityPathUpdateAll()
    local ShowEntityPathShow = Toggles.ShowEntityPath.Value
    local ShowEntityPathNodeTransparency = ShowEntityPathShow and Options.ShowEntityPathNodeTransparency.Value or 1
    local ShowEntityPathLineTransparency = Options.ShowEntityPathLineTransparency.Value
    local ShowEntityPathLineThickness = Options.ShowEntityPathLineThickness.Value

    ShowEntityPathClearAllLines()

    if not ShowEntityPathShow then
        ShowEntityPathSetNodeTransparency(1)
        return
    end

    ShowEntityPathSetNodeTransparency(ShowEntityPathNodeTransparency)

    local ShowEntityPathValidRooms = {}
    for _, ShowEntityPathRoom in ipairs(workspace.CurrentRooms:GetChildren()) do
        if ShowEntityPathRoom:FindFirstChild("PathfindNodes") then
            table.insert(ShowEntityPathValidRooms, ShowEntityPathRoom)
        end
    end

    table.sort(ShowEntityPathValidRooms, function(a, b)
        return (tonumber(a.Name) or 0) < (tonumber(b.Name) or 0)
    end)

    for _, ShowEntityPathRoom in ipairs(ShowEntityPathValidRooms) do
        local ShowEntityPathNodes = ShowEntityPathRoom.PathfindNodes
        local ShowEntityPathSortedNodes = ShowEntityPathGetSortedNodes(ShowEntityPathNodes)

        if #ShowEntityPathSortedNodes > 0 then
            local ShowEntityPathRoomLines = {}

            for i = 1, #ShowEntityPathSortedNodes - 1 do
                local ShowEntityPathFrom = ShowEntityPathSortedNodes[i].Part
                local ShowEntityPathTo = ShowEntityPathSortedNodes[i + 1].Part

                local ShowEntityPathLine = ShowEntityPathCreateLine(
                    ShowEntityPathFrom.Position,
                    ShowEntityPathTo.Position,
                    ShowEntityPathLineTransparency,
                    ShowEntityPathLineThickness,
                    ShowEntityPathRoom
                )
                if ShowEntityPathLine then
                    table.insert(ShowEntityPathRoomLines, ShowEntityPathLine)
                end
            end

            if #ShowEntityPathRoomLines > 0 then
                ShowEntityPathLines[ShowEntityPathRoom] = ShowEntityPathRoomLines
            end
        end
    end
end

Toggles.ShowEntityPath:OnChanged(function()
    if ShowEntityPathChildAddedConnection then
        ShowEntityPathChildAddedConnection:Disconnect()
        ShowEntityPathChildAddedConnection = nil
    end

    ShowEntityPathUpdateAll()

    if Toggles.ShowEntityPath.Value then
        ShowEntityPathChildAddedConnection = workspace.CurrentRooms.ChildAdded:Connect(function(ShowEntityPathRoom)
            if ShowEntityPathRoom:WaitForChild("PathfindNodes", 5) then
                task.wait(0.1)
                ShowEntityPathUpdateAll()
            end
        end)
    end
end)

Options.ShowEntityPathNodeTransparency:OnChanged(function()
    if Toggles.ShowEntityPath.Value then
        ShowEntityPathSetNodeTransparency(Options.ShowEntityPathNodeTransparency.Value)
    end
end)

Options.ShowEntityPathLineTransparency:OnChanged(function()
    if Toggles.ShowEntityPath.Value then
        ShowEntityPathSetLineTransparency(Options.ShowEntityPathLineTransparency.Value)
    end
end)

Options.ShowEntityPathLineThickness:OnChanged(function()
    if Toggles.ShowEntityPath.Value then
        ShowEntityPathUpdateAll()
    end
end)


Groupboxes.Visuals_Entities:AddDivider()

local ItemsToNotify = {}
for Index, Name in pairs(ItemNames) do
	if not table.find(ItemsToNotify, Name) then
		table.insert(ItemsToNotify, Name)
	end
end
table.sort(ItemsToNotify)

Groupboxes.Visuals_Entities:AddDropdown("NotifyItemList", {
	Text = "Item List",
	Values = ItemsToNotify,
	Default = ItemsToNotify,
	Multi = true, AllowNull = true
})
Groupboxes.Notify_Main:AddToggle("NotifyItemsToggle",    { Text = "Notify Items",    Default = false, Tooltip = "Sends a notification when an item spawns." })
Groupboxes.Notify_Main:AddToggle("NotifyItemsShowDistance",    { Text = "Show Distance",    Default = false, Tooltip = "Shows how far away the item is in the notification." })
Groupboxes.Visuals_Entities:AddDivider()
Groupboxes.Notify_Main:AddToggle("NotifyLibraryCode", { Text = "Notify Library Code", Default = false, Tooltip = "Automatically solves the code for the library padlock." })
Groupboxes.Notify_Main:AddToggle("NotifyOxygen",      { Text = "Notify Oxygen Level", Default = false, Tooltip = "Shows how much oxygen you have remaining." })
Groupboxes.Notify_Main:AddToggle("NotifyHasteTime",   { Text = "Notify Haste Time",   Default = false, Tooltip = "Shows how much time you have remaining before 'Haste' spawns." })

Globals.LibraryCodeFound = false
Toggles.NotifyLibraryCode:OnChanged(function(Value)
	if Value then
		local Code = Functions.GetLibraryCode()
		if Code and not Code:find("_") and not Globals.LibraryCodeFound and CurrentRooms:FindFirstChild("50") then
			local Lock = Services.Workspace:FindFirstChild("Padlock", true)
			Functions.Notify({ Title = "Padlock code found!", Body = "The code is: '" .. Code .. "'", Time = Toggles.NotifyKeepNotifications.Value and Lock or 15 })
			Globals.LibraryCodeFound = true
		end
	end
end)

Groupboxes.Visuals_EntitySettings:AddToggle("EntityChatToggle", { Text = "Notify Chat", Default = false, Tooltip = "Sends a message in the chat when an entity spawns." })
Groupboxes.Visuals_EntitySettings:AddInput("EntityChatMessage", { Text = "Message", Default = "spawned!", Numeric = false, Placeholder = "Message" })
Groupboxes.Visuals_EntitySettings:AddDivider()
Groupboxes.Notify_Settings:AddSlider("NotifySoundVolume", { Text = "Sound Volume", Min = 0, Max = 10, Default = 3, Rounding = 1 })
Groupboxes.Notify_Settings:AddToggle("NotifyPlaySound", { Text = "Play Sound", Default = true, Tooltip = "Makes notifications play an alert sound." })
Groupboxes.Notify_Settings:AddToggle("NotifyKeepNotifications", { Text = "Keep Notifications", Default = false, Tooltip = "Certain notifications will stay on screen until they are no longer needed." })
Groupboxes.Notify_Settings:AddButton({ Text = "Test Notification", DoubleClick = false, Tooltip = "Sends a test notifcation, so you can see how your settings look.", Func = function()
	Functions.Notify({Title = "This is a test."})
end})

Groupboxes.Visuals_ESP_Items    = Tabs.ESP:AddLeftGroupbox("Items")
Groupboxes.Visuals_ESP_Players  = Tabs.ESP:AddRightGroupbox("Players / Monsters")
Groupboxes.Visuals_ESP_Settings = Tabs.ESP:AddLeftGroupbox("ESP Settings")
Groupboxes.Visuals_ESP_Transparency = Tabs.ESP:AddLeftGroupbox("ESP Transparency")
do
	local espRoute = {
		PlayerESPToggle = "P", EntityESPToggle = "P",
		ESPTracersToggle = "S", ESPArrowsToggle = "S", ESPShowDistance = "S", ESPRainbow = "S",
	}
	Groupboxes.Visuals_ESP_Toggles = setmetatable({}, { __index = function(_, method)
		return function(_, a, b)
			local target = Groupboxes.Visuals_ESP_Items
			local r = espRoute[tostring(a)]
			if r == "P" then target = Groupboxes.Visuals_ESP_Players
			elseif r == "S" then target = Groupboxes.Visuals_ESP_Settings end
			return target[method](target, a, b)
		end
	end })
end

local function MakeESPToggle(ToggleKey, ColorKey, Text, Tooltip, ObjectsTable, LabelFunc, RoomBased)
	Groupboxes.Visuals_ESP_Toggles:AddToggle(ToggleKey, { Text = Text, Default = false, Tooltip = Tooltip })
	Toggles[ToggleKey]:AddColorPicker(ColorKey, { Text = Text, Default = Options[ColorKey] and Options[ColorKey].Value or Color3.new(1,1,1), Transparency = 0 })
	Toggles[ToggleKey]:OnChanged(function(Value)
		for _, Object in ObjectsTable do
			if Value then
				local Label, UseRoom = LabelFunc(Object)
				if Label then
					Functions.AddESP({ Object = Object, Text = Label, Color = Options[ColorKey].Value }, UseRoom ~= nil and UseRoom or RoomBased)
				end
			else
				Functions.RemoveESP(Object)
			end
		end
	end)
	Options[ColorKey]:OnChanged(function(Value)
		for _, Object in ObjectsTable do
			Abysall.ESPLibrary:UpdateObjectColor(Object, Value)
		end
	end)
end

Groupboxes.Visuals_ESP_Toggles:AddToggle("ObjectiveESPToggle", { Text = "Objectives", Default = false, Tooltip = "Highlights all objects required to progress." })
Toggles.ObjectiveESPToggle:AddColorPicker("ObjectiveESPColor", { Text = "Objectives", Default = Color3.fromRGB(0, 255, 0), Transparency = 0 })

local ObjectiveLabels = {
	["DepotHalloween"] 		   = "Candy Magic",
	["StairwellLockpickDoor"]  = "Garage Door",
	["Mirror"]				   = "Mirror",
	["ShoppingCart"]		   = "Shopping Cart",
	["StairwellFireAlarm"]     = "Fire Alarm",
	["StairwellScrapper"]	   = "Scrapper",
	["ArchivesPackageDeposit"] = "BoxDeposit",
	["Cellar"] 				   = "Cellar",
	["ArchivesFihTank"]        = "Fih Tank",
	["KeyObtain"]              = "Door Key",
	["ElectricalKeyObtain"]    = "Electrical Key",
	["MinesGenerator"]         = "Generator",
	["FuseObtain"]             = "Generator Fuse",
	["LiveHintBook"]           = "Hint Book",
	["LiveBreakerPolePickup"]  = "Fuse Breaker",
	["LibraryHintPaper"]       = "Hint Paper",
	["PickupItem"]             = "Hint Paper",
	["CringlePresent"]         = "Present",
	["LeverForGate"]           = "Gate Lever",
	["MinesGateButton"]        = "Gate Button",
	["GardenGateButton"]       = "Gate Button",
}

Toggles.ObjectiveESPToggle:OnChanged(function(Value)
	for _, Object in Objects.Objectives do
		if Value then
			local Label = ObjectiveLabels[Object.Name]
			if Object.Name == "TimerLever" then
				Label = "Time Lever [+" .. Object:GetAttribute("AddTime") .. "s]"
			elseif Object.Name == "MinesAnchor" then
				Label = "Anchor [" .. Object:WaitForChild("Sign").TextLabel.Text .. "]"
			elseif Object.Name == "WaterPump" then
				Functions.AddESP({ Object = Object.Wheel, Text = "Water Pump", Color = Options.ObjectiveESPColor.Value }, true)
			elseif Object.Name == "VineGuillotine" then
				Functions.AddESP({ Object = Object.Lever, Text = "Vine Lever", Color = Options.ObjectiveESPColor.Value }, true)
			end
			if Label then
				Functions.AddESP({ Object = Object, Text = Label, Color = Options.ObjectiveESPColor.Value }, true)
			end
		else
			Functions.RemoveESP(Object)
		end
	end
end)
Options.ObjectiveESPColor:OnChanged(function(Value)
	for _, Object in Objects.Objectives do
		Abysall.ESPLibrary:UpdateObjectColor(Object, Value)
	end
end)

Groupboxes.Visuals_ESP_Toggles:AddToggle("DoorESPToggle",       { Text = "Doors",        Default = false, Tooltip = "Highlights the next door." })
Groupboxes.Visuals_ESP_Toggles:AddToggle("HidingSpotESPToggle", { Text = "Hiding Spots", Default = false, Tooltip = "Highlights places where you can hide from entities" })
Groupboxes.Visuals_ESP_Toggles:AddToggle("PlayerESPToggle",     { Text = "Players",      Default = false, Tooltip = "Highlights other players." })
Groupboxes.Visuals_ESP_Toggles:AddToggle("ChestESPToggle",      { Text = "Chests",       Default = false, Tooltip = "Highlights objects that can contain loot." })
Groupboxes.Visuals_ESP_Toggles:AddToggle("ItemESPToggle",       { Text = "Items",        Default = false, Tooltip = "Highlights all collectable items/consumables." })
Groupboxes.Visuals_ESP_Toggles:AddToggle("CurrencyESPToggle",   { Text = "Currency",     Default = false, Tooltip = "Highlights all currency that spawns." })
Groupboxes.Visuals_ESP_Toggles:AddToggle("LadderESPToggle",     { Text = "Ladders",      Default = false, Tooltip = "Highlights ladders that can be used to disable the anticheat." })
Groupboxes.Visuals_ESP_Toggles:AddToggle("MiscESPToggle",       { Text = "Misc",         Default = false, Tooltip = "Highlights miscellaneous objects that can be used to disable the anticheat." })
Groupboxes.Visuals_ESP_Toggles:AddDivider()
Groupboxes.Visuals_ESP_Toggles:AddDropdown("EntityESPOptions",     { 
	Text = "Entity List",
	Values = { "Rush","Bash","Scribbles","Teller","DronesStampede","Creak","Noise","Noise_TV","Balls","Portrait","CreakHalloween","Weaveling","Ambush","Eyes","Dupe","Figure","Blitz","Lookman","Snare","Giggle","Gloombat Eggs","Grumble","A-60","A-120","Sally","Jeff the Killer","Groundskeeper","Mandrake Hole","Monument","Bramble","AR0xMBUSH","RNIUSHCG==" },
	Default = { "Rush","Bash","Scribbles","Teller","DronesStampede","Creak","Noise","Noise_TV","Balls","Portrait","CreakHalloween","Weaveling","Ambush","Eyes","Dupe","Figure","Blitz","Lookman","Snare","Giggle","Gloombat Eggs","Grumble","A-60","A-120","Sally","Jeff the Killer","Groundskeeper","Mandrake Hole","Monument","Bramble","AR0xMBUSH","RNIUSHCG==" },
	Multi = true,
	AllowNull = true
})
Groupboxes.Visuals_ESP_Toggles:AddToggle("EntityESPToggle",     { Text = "Entities",      Default = false, Tooltip = "Highlights all entities that spawn." })

Toggles.DoorESPToggle:AddColorPicker("DoorESPColor",           { Text = "Doors",        Default = Color3.fromRGB(0, 200, 255),  Transparency = 0 })
Toggles.HidingSpotESPToggle:AddColorPicker("HidingSpotESPColor", { Text = "Hiding Spots", Default = Color3.fromRGB(255, 170, 0),  Transparency = 0 })
Toggles.PlayerESPToggle:AddColorPicker("PlayerESPColor",       { Text = "Players",      Default = Color3.fromRGB(255, 255, 255), Transparency = 0 })
Toggles.ChestESPToggle:AddColorPicker("ChestESPColor",         { Text = "Chests",       Default = Color3.fromRGB(255, 255, 0),   Transparency = 0 })
Toggles.ItemESPToggle:AddColorPicker("ItemESPColor",           { Text = "Items",        Default = Color3.fromRGB(170, 0, 255),   Transparency = 0 })
Toggles.CurrencyESPToggle:AddColorPicker("CurrencyESPColor",   { Text = "Currency",     Default = Color3.fromRGB(255, 255, 0),   Transparency = 0 })
Toggles.LadderESPToggle:AddColorPicker("LadderESPColor",       { Text = "Ladders",      Default = Color3.fromRGB(3, 67, 71), Transparency = 0 })
Toggles.MiscESPToggle:AddColorPicker("MiscESPColor",           { Text = "Misc",         Default = Color3.fromRGB(255, 255, 255), Transparency = 0 })
Toggles.EntityESPToggle:AddColorPicker("EntityESPColor",       { Text = "Entities",     Default = Color3.fromRGB(255, 0, 0),     Transparency = 0 })

local HidingSpotLabels = {
	Wardrobe = "Closet", ["Backdoor_Wardrobe"] = "Closet", Toolshed = "Closet",
	RetroWardrobe = "Closet", ["Wardrobe-FOOLS26"] = "Closet",
	Locker_Large = "Locker", Rooms_Locker = "Hiding_Spot", Rooms_Locker_Fridge = "Locker",
	Bed = "Bed", Double_Bed = "Double Bed", CircularVent = "Vent", Dumpster = "Dumpster"
}
local ChestLabels = {
	ChestBox = true, ChestBoxLocked = true, Toolbox = true, Toolbox_Locked = true,
	Chest_Vine = "Vine Chest", Toolshed_Small = "Toolshed", Locker_Small_Locked = "Locked Item Locker", MouseHole = "Mouse"
}
local function ListAllows(List, Key)
	if type(List) ~= "table" then return true end
	if next(List) == nil then return true end
	return List[Key] == true
end

local EntityESPLabels = {
	JeffTheKiller = "Jeff the Killer", GiggleCeiling = "Giggle",
	Snare = "Snare", GrumbleRig = "Grumble",
	Drakobloxxer = "Drakobloxxer", Hole = "Mandrake Hole", Groundskeeper = "Groundskeeper",
	LiveEntityBramble = "Bramble", Figure = "Figure", FigureRig = "Figure", FigureRagdoll = "Figure",
	FakeDoor = "Dupe", DoorFake = "Dupe"
}

local NodeEntities = {
	Rush = true, Bash = true, Scribbles = true, DronesStampede = true, Ambush = true, Eyes = true, Blitz = true, Lookman = true, ["A-60"] = true, ["A-120"] = true, Sally = true, ["Jeff The Killer"] = true, Monument = true, ["AR0xMBUSH"] = true, ["RNIUSHCG=="] = true
}

Toggles.DoorESPToggle:OnChanged(function(Value)
	for _, Object in Objects.Doors do
		if Value then Functions.AddESP({ Object = Object, Text = "Door " .. Functions.GetDoorNumber(Object), Color = Options.DoorESPColor.Value }, true)
		else Functions.RemoveESP(Object) end
	end
end)
Options.DoorESPColor:OnChanged(function(Value)
	for _, Object in Objects.Doors do Abysall.ESPLibrary:UpdateObjectColor(Object, Value) end
end)

Toggles.HidingSpotESPToggle:OnChanged(function(Value)
	for _, Object in Objects.HidingSpots do
		local Label = HidingSpotLabels[Object.Name]
		if Value and Label then Functions.AddESP({ Object = Object, Text = Label, Color = Options.HidingSpotESPColor.Value }, true)
		elseif not Value then Functions.RemoveESP(Object) end
	end
end)
Options.HidingSpotESPColor:OnChanged(function(Value)
	for _, Object in Objects.HidingSpots do Abysall.ESPLibrary:UpdateObjectColor(Object, Value) end
end)

Toggles.PlayerESPToggle:OnChanged(function(Value)
	task.wait()
	for _, Player in Services.Players:GetPlayers() do
		if Player.Character and Player ~= LocalPlayer then
			if Value and Player:GetAttribute("Alive") == true then
				Functions.AddESP({ Object = Player.Character, Text = Player.Name, Color = Options.PlayerESPColor.Value })
			else
				Functions.RemoveESP(Player.Character)
			end
		end
	end
end)
Options.PlayerESPColor:OnChanged(function(Value)
	for _, Player in Services.Players:GetPlayers() do
		if Player.Character and Player ~= LocalPlayer then
			Abysall.ESPLibrary:UpdateObjectColor(Player.Character, Value)
		end
	end
end)

Toggles.ChestESPToggle:OnChanged(function(Value)
	for _, Object in Objects.Chests do
		if Value then
			local Label
			if Object.Name == "ChestBox" or Object.Name == "ChestBoxLocked" then
				Label = Object:GetAttribute("Locked") and "Locked Chest" or "Chest"
			elseif Object.Name == "Toolbox" or Object.Name == "Toolbox_Locked" then
				Label = Object:GetAttribute("Locked") and "Locked Toolbox" or "Toolbox"
			elseif ChestLabels[Object.Name] and ChestLabels[Object.Name] ~= true then
				Label = ChestLabels[Object.Name]
			end
			if Label then Functions.AddESP({ Object = Object, Text = Label, Color = Options.ChestESPColor.Value }, true) end
		else
			Functions.RemoveESP(Object)
		end
	end
end)

Options.ChestESPColor:OnChanged(function(Value)
	for _, Object in Objects.Chests do Abysall.ESPLibrary:UpdateObjectColor(Object, Value) end
end)

Toggles.ItemESPToggle:OnChanged(function(Value)
	for _, Object in Objects.Items do
		if Value then
			local Label = ItemNames[Object.Name] or (Object.Name == "Green_Herb" and "Green Herb")
			if Label then
				Functions.AddESP({ Object = Object, Text = Label, Color = Options.ItemESPColor.Value }, Object:GetAttribute("ParentRoom") ~= nil)
			end
		else
			Functions.RemoveESP(Object)
		end
	end
end)
Options.ItemESPColor:OnChanged(function(Value)
	for _, Object in Objects.Items do Abysall.ESPLibrary:UpdateObjectColor(Object, Value) end
end)

Toggles.CurrencyESPToggle:OnChanged(function(Value)
	for _, Object in Objects.Currency do
		if Value then
			local Label
			if Object.Name == "GoldPile" and Object:GetAttribute("GoldValue") then
				Label = "Gold Pile [" .. Object:GetAttribute("GoldValue") .. "]"
			elseif Object.Name == "StardustPickup" then
				Label = "Stardust Pile"
			end
			if Label then Functions.AddESP({ Object = Object, Text = Label, Color = Options.CurrencyESPColor.Value }, true) end
		else
			Functions.RemoveESP(Object)
		end
	end
end)
Options.CurrencyESPColor:OnChanged(function(Value)
	for _, Object in Objects.Currency do Abysall.ESPLibrary:UpdateObjectColor(Object, Value) end
end)

Toggles.EntityESPToggle:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		if Value then
			local Label = EntityESPLabels[Object.Name]
			if not Label and Entities[Object.Name] then Label = Entities[Object.Name].Alias end
			if Label and ListAllows(Options.EntityESPOptions.Value, Label) then
				Functions.AddESP({ Object = Object, Text = Label, Color = Options.EntityESPColor.Value }, NodeEntities[Label] ~= true)
			else
				Functions.RemoveESP(Object)
			end
		else
			Functions.RemoveESP(Object)
		end
	end
end)

Options.EntityESPOptions:OnChanged(function(Value)
	for _, Object in Objects.Entities do
		if Toggles.EntityESPToggle.Value then
			local Label = EntityESPLabels[Object.Name]
			if not Label and Entities[Object.Name] then Label = Entities[Object.Name].Alias end
			if Label and ListAllows(Options.EntityESPOptions.Value, Label) then
				Functions.AddESP({ Object = Object, Text = Label, Color = Options.EntityESPColor.Value }, NodeEntities[Label] ~= true)
			else
				Functions.RemoveESP(Object)
			end
		else
			Functions.RemoveESP(Object)
		end
	end
end)

Options.EntityESPColor:OnChanged(function(Value)
	for _, Object in Objects.Entities do Abysall.ESPLibrary:UpdateObjectColor(Object, Value) end
end)

Toggles.LadderESPToggle:OnChanged(function(Value)
	for _, Object in Objects.Ladders do
		if Value then Functions.AddESP({ Object = Object, Text = "Ladder", Color = Options.LadderESPColor.Value }, true)
		else Functions.RemoveESP(Object) end
	end
end)
Options.LadderESPColor:OnChanged(function(Value)
	for _, Object in Objects.Ladders do Abysall.ESPLibrary:UpdateObjectColor(Object, Value) end
end)

Toggles.MiscESPToggle:OnChanged(function(Value)
	for _, Object in Objects.Misc do
		if Value then
			local Label = Object.Name
			if Object.Name == "StairwellLockpickDoor" or Object.Name == "StiarwellLockpickDoor" then
				Label = "Garage Door"
			elseif Object.Name == "StairwellFireAlarm" then
				Label = "Fire Alarm"
			elseif Object.Name == "ShoppingCart" then
				Label = "Shopping Cart"
			elseif Object.Name == "ArchivesFihTank" or Object.Name == "ArchivesFishTank" then
				Label = "Fish Tank"
			end
			Functions.AddESP({ Object = Object, Text = Label, Color = Options.MiscESPColor.Value }, true)
		else
			Functions.RemoveESP(Object)
		end
	end
end)
Options.MiscESPColor:OnChanged(function(Value)
	for _, Object in Objects.Misc do Abysall.ESPLibrary:UpdateObjectColor(Object, Value) end
end)

Groupboxes.Visuals_ESP_Settings:AddToggle("ESPRainbow",     { Text = "Rainbow Effect", Default = false, Tooltip = "Makes the esp objects change colour like a rainbow." })
Groupboxes.Visuals_ESP_Settings:AddToggle("ESPShowDistance",{ Text = "Show Distance",  Default = true,  Tooltip = "Shows how far away your character is from the object." })
Groupboxes.Visuals_ESP_Settings:AddDivider()
Groupboxes.Visuals_ESP_Transparency:AddSlider("ESPFillTransparency",        { Text = "Fill Transparency",         Min = 0, Max = 1, Default = 0.75, Rounding = 2, Compact = true })
Groupboxes.Visuals_ESP_Transparency:AddSlider("ESPOutlineTransparency",     { Text = "Outline Transparency",      Min = 0, Max = 1, Default = 0,    Rounding = 2, Compact = true })
Groupboxes.Visuals_ESP_Transparency:AddSlider("ESPTextTransparency",        { Text = "Text Transparency",         Min = 0, Max = 1, Default = 0,    Rounding = 2, Compact = true })
Groupboxes.Visuals_ESP_Transparency:AddSlider("ESPTextOutlineTransparency", { Text = "Text Outline Transparency", Min = 0, Max = 1, Default = 0,    Rounding = 2, Compact = true })
Groupboxes.Visuals_ESP_Transparency:AddSlider("ESPFadeTime",                { Text = "Fade Time",                 Min = 0, Max = 1, Default = 0.25, Rounding = 2, Compact = true })
Groupboxes.Visuals_ESP_Settings:AddSlider("ESPRoomRange",               { Text = "Room Range",                Min = 1, Max = 10, Default = 3, Rounding = 0, Compact = true })
Groupboxes.Visuals_ESP_Settings:AddSlider("ESPRenderLimit",             { Text = "Render Limit",              Min = 30, Max = 240, Default = 240, Rounding = 0, Compact = true })
Groupboxes.Visuals_ESP_Settings:AddSlider("ESPTextSize",                { Text = "Text Size",                 Min = 12, Max = 24, Default = 20, Rounding = 0, Compact = true })
Groupboxes.Visuals_ESP_Settings:AddDropdown("ESPTextFont", {
	Text = "Text Font",
	Values = { "Legacy","Arial","ArialBold","SourceSans","SourceSansBold","SourceSansLight","SourceSansItalic","Bodoni","Garamond","Cartoon","Code","Highway","SciFi","Arcade","Fantasy","Antique","SourceSansSemibold","Gotham","GothamMedium","GothamBold","GothamBlack","AmaticSC","Bangers","Creepster","DenkOne","Fondamento","FredokaOne","GrenzeGotisch","IndieFlower","JosefinSans","Jura","Kalam","LuckiestGuy","Merriweather","Michroma","Nunito","Oswald","PatrickHand","PermanentMarker","Roboto","RobotoCondensed","RobotoMono","Sarpanch","SpecialElite","TitilliumWeb","Ubuntu","BuilderSans","BuilderSansMedium","BuilderSansBold","BuilderSansExtraBold","Arimo","ArimoBold" },
	Default = 12
})
Groupboxes.Visuals_ESP_Settings:AddDivider()
Groupboxes.Visuals_ESP_Settings:AddDropdown("ESPTracersOrigin",  { Text = "Tracer Origin", Values = { "Bottom","Center","Top","Mouse" }, Default = 1 })
Groupboxes.Visuals_ESP_Settings:AddSlider("ESPTracerThickness",  { Text = "Tracer Thickness", Min = 0.5, Max = 2, Default = 0.75, Rounding = 2, Compact = true })
Groupboxes.Visuals_ESP_Settings:AddToggle("ESPTracersToggle",    { Text = "Enable Tracers", Default = false, Tooltip = "Draws a line to highlighted objects." })
Groupboxes.Visuals_ESP_Settings:AddDivider()
Groupboxes.Visuals_ESP_Settings:AddSlider("ESPArrowsRadius",     { Text = "Arrow Radius", Min = 100, Max = 500, Default = 250, Rounding = 0, Compact = true })
Groupboxes.Visuals_ESP_Settings:AddToggle("ESPArrowsToggle",     { Text = "Enable Arrows", Default = false, Tooltip = "Shows arrow that point to off-screen objects." })

Abysall.ESPLibrary:SetRainbow(false)
Abysall.ESPLibrary:SetShowDistance(true)
Abysall.ESPLibrary:SetFillTransparency(0.75)
Abysall.ESPLibrary:SetOutlineTransparency(0)
Abysall.ESPLibrary:SetTextTransparency(0)
Abysall.ESPLibrary:SetTextOutlineTransparency(0)
Abysall.ESPLibrary:SetRenderLimit(240)
Abysall.ESPLibrary:SetFadeTime(0.25)
Abysall.ESPLibrary:SetTextSize(20)
Abysall.ESPLibrary:SetFont(Enum.Font.Highway)
Abysall.ESPLibrary:SetTracers(false)
Abysall.ESPLibrary:SetTracerSize(0.75)
Abysall.ESPLibrary:SetTracerOrigin("Bottom")
Abysall.ESPLibrary:SetArrows(false)
Abysall.ESPLibrary:SetArrowRadius(250)
Abysall.ESPLibrary:SetDistanceSizeRatio(0.8)

Toggles.ESPRainbow:OnChanged(function(V)        Abysall.ESPLibrary:SetRainbow(V) end)
Toggles.ESPShowDistance:OnChanged(function(V)   Abysall.ESPLibrary:SetShowDistance(V) end)
Options.ESPFillTransparency:OnChanged(function(V)        Abysall.ESPLibrary:SetFillTransparency(V) end)
Options.ESPOutlineTransparency:OnChanged(function(V)     Abysall.ESPLibrary:SetOutlineTransparency(V) end)
Options.ESPTextTransparency:OnChanged(function(V)        Abysall.ESPLibrary:SetTextTransparency(V) end)
Options.ESPTextOutlineTransparency:OnChanged(function(V) Abysall.ESPLibrary:SetTextOutlineTransparency(V) end)
Options.ESPFadeTime:OnChanged(function(V)        Abysall.ESPLibrary:SetFadeTime(V) end)
Options.ESPRenderLimit:OnChanged(function(V)     Abysall.ESPLibrary:SetRenderLimit(V) end)
Options.ESPTextSize:OnChanged(function(V)        Abysall.ESPLibrary:SetTextSize(V) end)
Options.ESPTextFont:OnChanged(function(V)        Abysall.ESPLibrary:SetFont(Enum.Font[V]) end)
Toggles.ESPTracersToggle:OnChanged(function(V)   Abysall.ESPLibrary:SetTracers(V) end)
Options.ESPTracersOrigin:OnChanged(function(V)   Abysall.ESPLibrary:SetTracerOrigin(V) end)
Options.ESPTracerThickness:OnChanged(function(V) Abysall.ESPLibrary:SetTracerSize(V) end)
Toggles.ESPArrowsToggle:OnChanged(function(V)    Abysall.ESPLibrary:SetArrows(V) end)
Options.ESPArrowsRadius:OnChanged(function(V)    Abysall.ESPLibrary:SetArrowRadius(V) end)

Tabs.Floors:UpdateWarningBox({
	Visible = true,
	Title = "Compatability/Risk Warning",
	Text = "Features highlighted in red are risky. Enable 'Hide Features of Other Floors' in Settings to hide features that dont work in the current floor.",
})
Groupboxes.Floors_Automation = Tabs.Auto:AddRightGroupbox("Automation")
local MinesFloors = { "Mines" }
Groupboxes.Floors_Automation._floorList = MinesFloors


Groupboxes.Floors_Automation:AddToggle("SkipSeekMines", {
	Text = "Skip Seek (Mines)",
	Risky = true,
	Default = false,
	Tooltip = "Skips the entire Seek sections.",
	Floors = MinesFloors
})

Toggles.SkipSeekMines:OnChanged(function(Value)
	if Value then
		if Floor ~= "Mines" then
			return
		end
		task.spawn(function()
			local MinesSkipSeekCurrentRooms

			repeat
				if not Toggles.SkipSeekMines.Value then
					return
				end

				MinesSkipSeekCurrentRooms = workspace:FindFirstChild("CurrentRooms")
				task.wait()
			until MinesSkipSeekCurrentRooms

			local MinesSkipSeekStartRoom

			repeat
				if not Toggles.SkipSeekMines.Value then
					return
				end

				MinesSkipSeekCurrentRooms = workspace:FindFirstChild("CurrentRooms")

				if MinesSkipSeekCurrentRooms then
					MinesSkipSeekStartRoom = MinesSkipSeekCurrentRooms:FindFirstChild("42")
				end

				task.wait()
			until MinesSkipSeekStartRoom

			local MinesSkipSeekStartDoor

			repeat
				if not Toggles.SkipSeekMines.Value then
					return
				end

				MinesSkipSeekStartDoor = MinesSkipSeekStartRoom:FindFirstChild("Door", true)
				task.wait()
			until MinesSkipSeekStartDoor

			repeat
				if not Toggles.SkipSeekMines.Value then
					return
				end

				task.wait()
			until MinesSkipSeekStartDoor:GetAttribute("Opened") == true

			if Character and Character:GetAttribute("Minecarting") == true then
				Character:SetAttribute("Minecarting", false)
			end

			for _, MinesSkipSeekRoomNumber in ipairs({
				43, 44, 45, 46, 47, 48, 49,
				78, 79, 80, 81, 82, 83
			}) do
				if not Toggles.SkipSeekMines.Value then
					return
				end

				local MinesSkipSeekRoom

				repeat
					if not Toggles.SkipSeekMines.Value then
						return
					end

					MinesSkipSeekCurrentRooms = workspace:FindFirstChild("CurrentRooms")

					if MinesSkipSeekCurrentRooms then
						MinesSkipSeekRoom = MinesSkipSeekCurrentRooms:FindFirstChild(
							tostring(MinesSkipSeekRoomNumber)
						)
					end

					task.wait()
				until MinesSkipSeekRoom

				local MinesSkipSeekDoor

				repeat
					if not Toggles.SkipSeekMines.Value then
						return
					end

					MinesSkipSeekDoor = MinesSkipSeekRoom:FindFirstChild("Door", true)
					task.wait()
				until MinesSkipSeekDoor

				repeat
					if not Toggles.SkipSeekMines.Value then
						return
					end

					if Character then
						Character:PivotTo(MinesSkipSeekDoor:GetPivot())
					end

					task.wait()
				until MinesSkipSeekDoor:GetAttribute("Opened") == true

				if MinesSkipSeekRoomNumber == 49 or MinesSkipSeekRoomNumber == 83 then
					if not Character then
						return
					end

					local MinesSkipSeekVoidPivot = Character:GetPivot()
					MinesSkipSeekVoidPivot = MinesSkipSeekVoidPivot + Vector3.new(0, -1000, 0)

					task.wait(0.3)

					for MinesSkipSeekVoidCount = 1, 12 do
						Character:PivotTo(MinesSkipSeekVoidPivot)
					end

					for MinesSkipSeekVoidCount = 1, 12 do
						Character:PivotTo(MinesSkipSeekVoidPivot)
					end

					for MinesSkipSeekVoidCount = 1, 12 do
						Character:PivotTo(MinesSkipSeekVoidPivot)
					end

					task.wait(0.3)

					for MinesSkipSeekVoidCount = 1, 6 do
						Character:PivotTo(MinesSkipSeekVoidPivot)
					end
				end

				if MinesSkipSeekRoomNumber == 83 then
					return
				end
			end
		end)
	end
end)

Groupboxes.Floors_Automation:AddToggle("AutoSteerMinecart", {
	Text = "Auto Steer Minecart", Risky = true, Default = false, Tooltip = "RISKY: can look blatant and kill you in the minecart chase.",
	Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage,
	Floors = MinesFloors
})
Groupboxes.Floors_Automation:AddSlider("AutoSteerMinecartTurnDistance", {
	Text = "Turn Distance", Min = 20, Max = 40, Default = 30, Rounding = 0,
	Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage,
	Floors = MinesFloors
})
Groupboxes.Floors_Automation:AddSlider("AutoSteerMinecartDuckDistance", {
	Text = "Crouch Distance", Min = 20, Max = 40, Default = 30, Rounding = 0,
	Disabled = not Functions.CheckCompatability({"require"}), DisabledTooltip = Globals.IncompatibleMessage
})
Groupboxes.Floors_Automation:AddDivider()
Groupboxes.Floors_Automation:AddToggle("RoomsAutoWalk",             { Text = "Auto Rooms",       Default = false, Tooltip = "Automatically moves and hides from entities in The Rooms." })
Groupboxes.Floors_Automation:AddSlider("RoomsAutoWalkPathfindTimeout", { Text = "Pathfind Timeout", Min = 0.5, Max = 3, Default = 1, Rounding = 1 })
Groupboxes.Floors_Automation:AddToggle("RoomsAutoWalkIgnoreA60",    { Text = "Ignore A-60",      Default = false, Tooltip = "Continues to walk if entity 'A-60' is present, enables position spoof automatically." })
Groupboxes.Floors_Automation:AddToggle("RoomsAutoWalkShowPathToggle", { Text = "Show Path",       Default = false, Tooltip = "Shows the current path of rooms auto-walk." })
Groupboxes.Floors_Automation:AddToggle("RoomsAutoWalkSpoofFootsteps", {
    Text = "Spoof Footsteps", Default = false, Tooltip = "Makes it appear as if your character is walking normally.",
    Disabled = not Functions.CheckCompatability({"hookmetamethod", "newcclosure", "getnamecallmethod"}), DisabledTooltip = Globals.IncompatibleMessage
})

Toggles.RoomsAutoWalk:OnChanged(function()
	for _, Object in Globals.RoomsNodesFolder:GetChildren() do
		if Object.Name == "PathNode" then Object:Destroy() end
	end
end)
Toggles.RoomsAutoWalkShowPathToggle:AddColorPicker("RoomsAutoWalkShowPathColor", { Text = "Path", Default = Color3.fromRGB(0, 255, 0), Transparency = 0 })
Toggles.RoomsAutoWalkShowPathToggle:OnChanged(function(Value)
	for _, Object in Globals.RoomsNodesFolder:GetChildren() do
		if Object.Name == "PathNode" then Object.Transparency = Value and 0.5 or 1 end
	end
end)
Options.RoomsAutoWalkShowPathColor:OnChanged(function(Value)
	for _, Object in Globals.RoomsNodesFolder:GetChildren() do
		if Object.Name == "PathNode" then Object.Color = Value end
	end
end)

Functions.RoomsAutoWalk = {}
Functions.RoomsAutoWalk.GetNearestHidingSpot = function()
	local Nearest = { Distance = math.huge, Object = nil }
	for _, Object in Objects.HidingSpots do
		if Object.PrimaryPart and Object:FindFirstChild("HidePrompt") then
			local Distance = LocalPlayer:DistanceFromCharacter(Object.PrimaryPart.Position)
			if Distance < Nearest.Distance and Object.PrimaryPart.Position.Y > -10 then
				local HiddenPlayer = Object:FindFirstChild("HiddenPlayer", true)
				if HiddenPlayer and not HiddenPlayer.Value then
					Nearest.Distance = Distance
					Nearest.Object = Object
				end
			end
		end
	end
	return Nearest.Object
end

local RoomsEntityList = { "RushMoving","AmbushMoving","BackdoorRush","A60","A120","CustomEntity","GlitchRush","GlitchAmbush" }
Functions.RoomsAutoWalk.GetPathfindTarget = function()
	for _, Object in Services.Workspace:GetChildren() do
		if table.find(RoomsEntityList, Object.Name) and Object.PrimaryPart then
			local Y = Object.PrimaryPart.Position.Y
			if Y > -10 and Y < 150 then
				if Object.Name == "A60" and not Toggles.RoomsAutoWalkIgnoreA60.Value or Object.Name ~= "A60" then
					return Functions.RoomsAutoWalk.GetNearestHidingSpot() or CurrentRooms[tostring(LatestRoom.Value)]:FindFirstChild("RoomExit")
				end
			end
		end
	end
	return CurrentRooms[tostring(LatestRoom.Value)]:FindFirstChild("RoomExit")
end

Connections.RoomsAutoWalkHandler = Services.RunService.Heartbeat:Connect(function()
	if Floor ~= "Rooms" or not Toggles.RoomsAutoWalk.Value or Globals.RoomsAutoWalkActive or not CollisionPart or LatestRoom.Value >= 1000 then return end
	Globals.RoomsAutoWalkActive = true

	local Path = Services.PathfindingService:CreatePath({
		AgentCanJump = true, AgentCanClimb = false, WaypointSpacing = 4,
		AgentRadius = 1.5, AgentHeight = 1.5, Costs = { StuckPart = 8 }
	})

	if Toggles.RoomsAutoWalkIgnoreA60.Value and not Toggles.PositionSpoof.Value then
		Toggles.PositionSpoof:SetValue(true)
	end

	local TargetPart = Functions.RoomsAutoWalk.GetPathfindTarget()
	if not TargetPart then
		Globals.RoomsAutoWalkActive = false
		return
	end

	local TargetPosition
	if TargetPart.Name == "RoomExit" then
		TargetPosition = TargetPart.Position
	elseif TargetPart:FindFirstChild("HidePrompt") then
		for _, Part in TargetPart:GetDescendants() do
			if Part:IsA("BasePart") then Part.CanCollide = false end
		end
		TargetPosition = TargetPart.PrimaryPart.Position
	end

	if CollisionPart.Anchored and not TargetPart:FindFirstChild("HidePrompt") then
		Character:SetAttribute("Hiding", true)
		RemotesFolder.CamLock:FireServer()
		Character:SetAttribute("Hiding", false)
	end
	-- DontGroup
	local CurrentRoom = CurrentRooms[tostring(LatestRoom.Value)]
	if CurrentRoom:FindFirstChild("Door") then
		CurrentRoom.Door.Door.CanCollide = false
	end

	if not TargetPosition or LocalPlayer:DistanceFromCharacter(TargetPosition) >= 750 then
		Globals.RoomsAutoWalkActive = false
		return
	end

	Path:ComputeAsync(CollisionPart.Position, TargetPosition)
	local Waypoints = Path:GetWaypoints()

	if #Waypoints == 0 then
		local RoomExit = CurrentRoom:FindFirstChild("RoomExit")
		if RoomExit then Humanoid:MoveTo(RoomExit.Position) end
		Globals.RoomsAutoWalkActive = false
		return
	end

	for _, Node in Globals.RoomsNodesFolder:GetChildren() do
		if Node.Name == "PathNode" then Node:Destroy() end
	end

	for _, Waypoint in Waypoints do
		local Block = Instance.new("Part", Globals.RoomsNodesFolder)
		Block.Transparency = Toggles.RoomsAutoWalkShowPathToggle.Value and 0.5 or 1
		Block.Size = Vector3.one
		Block.Position = Waypoint.Position
		Block.Shape = Enum.PartType.Ball
		Block.CanCollide = false
		Block.Anchored = true
		Block.Name = "PathNode"
		Block.Color = Options.RoomsAutoWalkShowPathColor.Value
		Block.Material = Enum.Material.Neon
	end

	local Stuck = false
	for _, Waypoint in Waypoints do
		if Stuck or not Toggles.RoomsAutoWalk.Value then break end

		local Finished = false
		local Start = tick()

		local StepConnection = Services.RunService.RenderStepped:Connect(function()
			if Stuck or not Toggles.RoomsAutoWalk.Value then Finished = true return end

			local NewTarget = Functions.RoomsAutoWalk.GetPathfindTarget()
			if NewTarget and NewTarget:FindFirstChild("HidePrompt") and not TargetPart:FindFirstChild("HidePrompt") then
				Finished = true return
			end
			if TargetPart:FindFirstChild("HidePrompt") then
				local HidePrompt = TargetPart:FindFirstChild("HidePrompt")
				if LocalPlayer:DistanceFromCharacter(TargetPosition) < HidePrompt.MaxActivationDistance
					and Character:GetAttribute("Hiding") ~= true
				then
					Functions.ForceFirePrompt(HidePrompt)
				end
			end
			local FlatPos = Vector3.new(Waypoint.Position.X, RootPart.Position.Y, Waypoint.Position.Z)
			if LocalPlayer:DistanceFromCharacter(FlatPos) < 5 then Finished = true end
			Humanoid:MoveTo(Waypoint.Position)
		end)

		while not Finished do
			if tick() - Start > Options.RoomsAutoWalkPathfindTimeout.Value then
				local StuckBlock = Instance.new("Part", Globals.RoomsNodesFolder)
				StuckBlock.Transparency = 1
				StuckBlock.Size = Vector3.one
				StuckBlock.CFrame = Collision.CFrame
				StuckBlock.Shape = Enum.PartType.Ball
				StuckBlock.CanCollide = false
				StuckBlock.Anchored = true
				StuckBlock.Name = "StuckPart"
				local Modifier = Instance.new("PathfindingModifier", StuckBlock)
				Modifier.Label = "StuckPart"
				Stuck = true
				break
			end
			task.wait()
		end
		StepConnection:Disconnect()
		Humanoid:MoveTo(RootPart.Position)
	end

	Globals.RoomsAutoWalkActive = false
end)

Connections.RoomsHandler = CurrentRooms and CurrentRooms.ChildAdded:Connect(function(Room)
	for _, Object in Globals.RoomsNodesFolder:GetChildren() do
		if Object.Name == "StuckPart" then Object:Destroy() end
	end

	if Room:GetAttribute("RawName") and string.find(Room:GetAttribute("RawName"), "Eyestalk") then
        local PreviousNode = nil

		local function CreateEyestalkNode(WaypointPos)
			local NewNode = Instance.new("Part")
			NewNode.Size = Vector3.one
			NewNode.Transparency = 1
			NewNode.Parent = Globals.SeekNodesFolder
			NewNode.Anchored = true
			NewNode.Position = WaypointPos
			NewNode.CanCollide = false
			NewNode.Name = "SeekLightNode"

			local PrevNode = PreviousNode or NewNode
			PreviousNode = NewNode

			local NewBeam = Instance.new("Beam")
			NewBeam.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Options.ShowEyestalkPathColor.Value), ColorSequenceKeypoint.new(1, Options.ShowEyestalkPathColor.Value) })
			NewBeam.FaceCamera = true
			NewBeam.Width0 = 0.2
			NewBeam.Width1 = 0.2
			NewBeam.Brightness = 10
			NewBeam.LightInfluence = 0
			NewBeam.LightEmission = 0
			NewBeam.Enabled = true

			local Vis = Toggles.ShowEyestalkPathToggle.Value and 0 or 1
			NewBeam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, Vis), NumberSequenceKeypoint.new(1, Vis) })
			NewBeam.Parent = Globals.SeekNodesFolder

			local A0 = Instance.new("Attachment", NewNode)
			local A1 = Instance.new("Attachment", PrevNode)
			NewBeam.Attachment0 = A0
			NewBeam.Attachment1 = A1

			table.insert(Objects.EyestalkHighlights, NewBeam)
		end

		Room:WaitForChild("RoomEntrance", 9e9)
		Room:WaitForChild("RoomExit", 9e9)

		while not Room:GetAttribute("PathFound") do
			if Toggles.ShowEyestalkPathToggle.Value then
				local EyePath = game:GetService("PathfindingService"):CreatePath({
					AgentCanJump = false, AgentCanClimb = false, WaypointSpacing = 2, AgentRadius = 1, AgentHeight = 1
				})
				EyePath:ComputeAsync(RootPart.Position, Room.RoomExit.Position)
				if EyePath.Status == Enum.PathStatus.Success then
					Room:SetAttribute("PathFound", true)
					for _, Waypoint in EyePath:GetWaypoints() do
						CreateEyestalkNode(Waypoint.Position)
						task.wait()
					end
                    break
				end
			end
			task.wait(0.25)
		end
	end
end)

Groupboxes.Floors_Completion = Tabs.Floors:AddRightGroupbox("Completion")
Groupboxes.Floors_Completion._floorList = MinesFloors
Groupboxes.Floors_Completion:AddButton({
    Text = "Auto Complete Dam Seek",
    Tooltip = "Automatically teleports to and interacts with each water pump.",
    Func = function()
        if LatestRoom.Value < 100 or Floor ~= "Mines" then
            Functions.Notify({Title = "You must be in Room 200 to do this."})
            return
        end

		local IsCutscene = false
		local CutsceneConnection = RemotesFolder.Cutscene.OnClientEvent:Connect(function()
			IsCutscene = true
			task.wait(7)
			IsCutscene = false
		end)

        local function GetNextPump()
            local Highest = {
                Height = -69420,
                Object = nil
            }
            for _, Object in pairs(Objects.Objectives) do
                if Object.Name == "WaterPump" and Object:GetAttribute("Abysall_Completed") ~= true then
                    if Object.PrimaryPart and Object.PrimaryPart.Position.Y > Highest.Height then
                        Highest.Object = Object
                        Highest.Height = Object.PrimaryPart.Position.Y
                    end
                end
            end
            return Highest.Object
        end

        local function HandlePump(Pump)

            while task.wait(0.1) do
				if IsCutscene then
					continue
				end

                Character:PivotTo(Pump:GetPivot())

                local Prompt = Pump:FindFirstChild("ValvePrompt", true)
                if Prompt then
                    Functions.ForceFirePrompt(Prompt)
                end

                if Pump:GetAttribute("Abysall_Completed") then
                    break
                end
            end
        end

        Functions.Notify({Title = "Attempting to complete the valves.", Body = "Please wait."})
        while task.wait(0.1) do
            local Pump = GetNextPump()
            if Pump then
                HandlePump(Pump)
            else
                break
            end
        end
        Functions.Notify({Title = "Successfully completed the valves."})
    end
})

Groupboxes.Floors_Completion:AddButton({
    Text = "Auto Complete Cringle",
    Tooltip = "Instantly completes the quest.",
    Func = function()
        local TouchPart = CurrentRooms:FindFirstChild("RippleExitDoor", true)
        if TouchPart then
            Character:PivotTo(TouchPart:GetPivot())
        end
    end
})

Groupboxes.Floors_Visuals = Tabs.Floors:AddLeftGroupbox("Visuals")
Groupboxes.Floors_Visuals._floorList = MinesFloors
Groupboxes.Floors_Visuals:AddToggle("ShowSeekPathToggle", {
	Text = "Show Seek Path", Default = false, Tooltip = "Shows you the correct path in seek chases.",
	Floors = MinesFloors
})
Toggles.ShowSeekPathToggle:AddColorPicker("ShowSeekPathColor", { Text = "Seek Path", Default = Color3.fromRGB(0, 255, 0), Transparency = 0 })

local function UpdateBeamVisibility(BeamTable, ColorKey, Visible)
	local Vis = Visible and 0 or 1
	local Seq = NumberSequence.new({ NumberSequenceKeypoint.new(0, Vis), NumberSequenceKeypoint.new(1, Vis) })
	for _, Beam in BeamTable do Beam.Transparency = Seq end
end
local function UpdateBeamColor(BeamTable, Value)
	local Seq = ColorSequence.new({ ColorSequenceKeypoint.new(0, Value), ColorSequenceKeypoint.new(1, Value) })
	for _, Beam in BeamTable do Beam.Color = Seq end
end

Toggles.ShowSeekPathToggle:OnChanged(function(V)  UpdateBeamVisibility(Objects.SeekHighlights, "ShowSeekPathColor", V) end)
Options.ShowSeekPathColor:OnChanged(function(V)   UpdateBeamColor(Objects.SeekHighlights, V) end)

Groupboxes.Floors_Visuals:AddToggle("ShowEyestalkPathToggle", {
	Text = "Show Eyestalk Path", Default = false, Tooltip = "Shows you the correct path in the eyestalk chase.",
	Floors = { "Garden" }
})
Toggles.ShowEyestalkPathToggle:AddColorPicker("ShowEyestalkPathColor", { Text = "Eyestalk Path", Default = Color3.fromRGB(0, 255, 0), Transparency = 0 })
Toggles.ShowEyestalkPathToggle:OnChanged(function(V) UpdateBeamVisibility(Objects.EyestalkHighlights, "ShowEyestalkPathColor", V) end)
Options.ShowEyestalkPathColor:OnChanged(function(V)  UpdateBeamColor(Objects.EyestalkHighlights, V) end)

Groupboxes.Floors_Bypass = Tabs.Floors:AddLeftGroupbox("Bypass")
Groupboxes.Floors_Bypass._floorList = MinesFloors
Groupboxes.Floors_Bypass:AddToggle("RemoveSeekTrigger", {
	Text = "Delete Seek Trigger", Default = false, Tooltip = "Diables the 'Seek' chase trigger.",
	Risky = not (Floor == "Fools" or Floor == "OldHotel"),
	Disabled = not Functions.CheckCompatability({"firetouchinterest"}), DisabledTooltip = Globals.IncompatibleMessage
})
Groupboxes.Floors_Bypass:AddToggle("RemoveFigure", {
	Text = "Delete Figure", Default = false, Tooltip = "Completely removes the entity 'Figure' (doesn't always work).",
	Risky = not (Floor == "Fools" or Floor == "OldHotel" or Floor == "Mines"),
	Disabled = not Functions.CheckCompatability({"isnetworkowner"}), DisabledTooltip = Globals.IncompatibleMessage
})
Groupboxes.Floors_Bypass:AddToggle("AutoRevive", {
	Text = "Infinite Revives", Default = false, Tooltip = "Automatically revives after dying, with unlimited respawns.",
	Risky = not (Floor == "Fools" or Floor == "OldHotel")
})
Groupboxes.Floors_Bypass:AddToggle("FigureGodmode", {
	Text = "Figure Godmode", Default = false, Tooltip = "Prevents 'Figure' from hurting you.",
	Risky = not (Floor == "Fools" or Floor == "OldHotel")
})
Groupboxes.Floors_Bypass:AddDivider()
Groupboxes.Floors_Bypass:AddToggle("RemoveBasementGate",  { Text = "Remove Basement Gate",   Default = false, Tooltip = "Removes the gate from basement rooms.",            Risky = not (Floor == "Fools" or Floor == "OldHotel") })
Groupboxes.Floors_Bypass:AddToggle("RemovePaintingsDoor", { Text = "Remove Paintings Door",  Default = false, Tooltip = "Removes the fireplace doors from painting rooms.", Risky = not (Floor == "Fools" or Floor == "OldHotel") })
Groupboxes.Floors_Bypass:AddToggle("RemoveSkeletonDoor",  { Text = "Remove Skeleton Door",   Default = false, Tooltip = "Removes the skeleton door from the infirmary.",    Risky = Floor ~= "Fools" })

local ObstructionNames = { ThingToOpen = "RemoveBasementGate", MovingDoor = "RemovePaintingsDoor", Wax_Door = "RemoveSkeletonDoor" }
for ObjName, ToggleName in ObstructionNames do
	Toggles[ToggleName]:OnChanged(function(Value)
		for _, Object in Objects.Obstructions do
			if Object.Name == ObjName then
				Object:PivotTo(Value and CFrame.new(-10000, -10000, -10000) or Object:GetAttribute("OriginalPosition"))
			end
		end
	end)
end

Groupboxes.Floors_Farming = Tabs.Auto:AddLeftGroupbox("Farming")
Groupboxes.Floors_Farming:AddToggle("KnobFarm", {
    Text = "Knob Farm",
    Default = false,
    Tooltip = "Automatically gains knobs for you, dies and revives repeatedly.",
	Risky = Floor ~= "Ballz",
})

Groupboxes.Floors_Farming:AddButton({
    Text = "Start Knob Farm",
    Tooltip = "Starts farming knobs, click this when you have enough gold.",
    Func = function()
		if LatestRoom.Value ~= 0 then
			Functions.Notify({Title = "You must be in Room 0 to use this."})
			return
		end

		if LocalPlayer.PlayerGui:FindFirstChild("TopbarUI") then 
			local GoldCount = LocalPlayer.PlayerGui.TopbarUI.Topbar.StatsTopbarHandler.StatModules.Gold.GoldVal
			if GoldCount.Value <= 0 then
				Functions.Notify({Title = "You must have gold to do this."})
				return
			end
		end

        Globals.KnobFarmStarted = true
    end
})

Groupboxes.Floors_Farming:AddDivider()
Groupboxes.Floors_Farming:AddButton({
	Text = "Start Death Farm",
	DoubleClick = true,
	Tooltip = "Automatically farms deaths, joining new runs.",
	Func = function()
		loadstring(BHUB_DEATHFARM_SRC)()
	end,

	Disabled = not Functions.CheckCompatability({"fireproximityprompt", "firesignal"}),
	DisabledTooltip = Globals.ImcompatibleMessage
})
Toggles.KnobFarm:OnChanged(function(Value)
    if Value then
        Functions.Notify({Title = "Please collect some gold to earn knobs.", Body = "Click 'Start Knob Farm' when you're ready."})
	else
		Globals.KnobFarmStarted = false
    end
end)

Globals.KnobFarmActive = false
Globals.KnobFarmStarted = false
Connections.KnobFarm = Services.RunService.Heartbeat:Connect(function()
	if Toggles.KnobFarm.Value and Globals.KnobFarmStarted then
		if not Globals.KnobFarmActive then
			Globals.KnobFarmActive = true
			if Functions.CheckCompatability({"replicatesignal"}) then
				Abysall.Environment.replicatesignal(LocalPlayer.Kill)
			else
				LocalPlayer.Character.Humanoid.Health = 0
			end
			while task.wait() do
				if LocalPlayer:GetAttribute("Alive") then
					break
				end
			end
			RemotesFolder.Statistics:FireServer()
			task.wait(0.25)
			Globals.KnobFarmActive = false
		end
	end
end)

local MainHook
local OtherHook
if Functions.CheckCompatability({"hookmetamethod", "newcclosure", "getnamecallmethod"}) then
	MainHook = Abysall.Environment.hookmetamethod(game, "__namecall", Abysall.Environment.newcclosure(function(Self, ...)
		local Args = { ... }
		if Abysall and Abysall.Environment then
			local Method = Abysall.Environment.getnamecallmethod()

			if Self.Name == "Crouch" and Method == "FireServer" then
				if Toggles.CrouchSpoof.Value or Toggles.PositionSpoof.Value then
					Args[1] = true
				end
				Args[2] = true
			end

			if Self.Name == "ClutchHeartbeat" and Method == "FireServer" and Toggles.AutoHeartbeatMinigame.Value or Self.Name == "HideMonster" and Method == "FireServer" and Toggles.AutoHeartbeatMinigame.Value then
				return
			end

			if Self.Name == "MotorReplication" and Method == "FireServer" then
				local DoBypass = (Toggles.BypassEyes.Value and Globals.IsEyes) or (Toggles.BypassLookman.Value and Globals.IsLookman)
				if DoBypass then
					if Floor == "Fools" or Floor == "OldHotel" then
						Args[1] = 0 Args[2] = (Globals.SpoofOffset == 200 and 65 or -65) Args[3] = 0 Args[4] = false
					else
						Args[1] = -650
					end
				end
			end
		end
		return MainHook(Self, table.unpack(Args))
	end))

    OtherHook = Abysall.Environment.hookmetamethod(game, "__index", Abysall.Environment.newcclosure(function(Self, Property)
        local Real = OtherHook(Self, Property)

        if Property == "MoveDirection" and Self == Humanoid and Globals.RoomsAutoWalkActive and Toggles.RoomsAutoWalkSpoofFootsteps.Value and Floor == "Rooms" and not Character:GetAttribute("Hiding") then
            return RootPart.CFrame.LookVector
        end
        
        return Real
    end))
end

if Services.ReplicatedStorage:FindFirstChild("ModulesClient") then
	ClientModules = Services.ReplicatedStorage.ModulesClient
else
	ClientModules = Services.ReplicatedStorage:FindFirstChild("ClientModules")
end

local EntityModulesFolder = ClientModules and ClientModules:FindFirstChild("EntityModules")
Modules = {
	Glitch         = EntityModulesFolder and EntityModulesFolder:FindFirstChild("Glitch"),
	Shade          = EntityModulesFolder and EntityModulesFolder:FindFirstChild("Shade"),
	Void           = EntityModulesFolder and EntityModulesFolder:FindFirstChild("Void"),
	SpiderJumpscare = nil,
	A90            = nil,
	Screech        = nil,
	Dread          = nil,
	GlitchScreech  = nil,
}

local CharacterOldConnectionKeys = {
	"MainHandler", "JumpHandler", "SlideHandler", "LibraryCodeHandler1", "LibraryCodeHandler2",
	"OxygenConnection", "AnimationHandler", "AutoHideConnection", "AutoReviveHandler",
	"SHMFixer", "AnticheatDisabler", "AnticheatEnableDetector1", "AnticheatEnableDetector2",
	"AutoSteerMinecartDuckHandler", "AutoSolveAnchorsConnection", "InfiniteJumpsConnection1", "InfiniteJumpsConnection2",
	"FootstepHandler"
}

Globals.IsTyping = false
Connections.TextBoxConnection1 = Services.UserInputService.TextBoxFocused:Connect(function()
	Globals.IsTyping = true
end)
Connections.TextBoxConnection2 = Services.UserInputService.TextBoxFocusReleased:Connect(function()
	Globals.IsTyping = false
end)

Functions.HandleCharacter = function(NewCharacter)
	for _, Key in CharacterOldConnectionKeys do
		if Connections[Key] then
			Connections[Key]:Disconnect()
			Connections[Key] = nil
		end
	end

	while not LocalPlayer.PlayerGui:FindFirstChild("MainUI") do
		task.wait()
	end

	Character = NewCharacter
	Humanoid = NewCharacter:WaitForChild("Humanoid", 9e9)
	RootPart = NewCharacter:FindFirstChild("HumanoidRootPart")
	Camera   = Services.Workspace.CurrentCamera

	Globals.OldCamera = Camera
	Globals.MainUI = LocalPlayer.PlayerGui.MainUI

	Collision = NewCharacter:WaitForChild("Collision")
	CollisionPart  = NewCharacter:FindFirstChild("CollisionPart") or NewCharacter:FindFirstChild("Collision")
	CollisionClone = Collision:Clone()
	CollisionClone.Parent = NewCharacter
	CollisionClone.Name = "CollisionClone"
	CollisionClone.Massless = true

	CollisionPartClone = CollisionPart:Clone()
	CollisionPartClone.Parent = NewCharacter
	CollisionPartClone.Name = "CollisionPartClone"
	CollisionPartClone.CanCollide = false
	CollisionPartClone.Massless = true

	if CollisionPartClone:FindFirstChild("CollisionCrouch") then
		CollisionPartClone.CollisionCrouch:Destroy()
	end

	Character:SetAttribute("SpeedBoost", 0)
	Character:SetAttribute("SpeedBoostBehind", 0)
	Character:SetAttribute("SpeedBoostExtra", 0)
	if Toggles.SpeedBoostToggle and Toggles.SpeedBoostToggle.Value then
		Character:SetAttribute("SpeedBoost", Options.SpeedBoostSlider.Value)
	end

	OldJump  = NewCharacter:GetAttribute("CanJump")
	OldSlide = NewCharacter:GetAttribute("CanSlide")

	if Toggles.EnableCharacterJump.Value  then Character:SetAttribute("CanJump",  true) end
	if Toggles.EnableCharacterSlide.Value then Character:SetAttribute("CanSlide", true) end

	if Functions.CheckCompatability({"require"}) then
		Main_Game = Abysall.Environment.require(Globals.MainUI.Initiator.Main_Game)
	end

	if Main_Game and Toggles.RemoveCameraBobbing.Value then
		Main_Game.spring.Speed = 9e9
	end

	if Main_Game and Functions.CheckCompatability({"require"}) then
		local Controls = require(LocalPlayer.PlayerScripts.PlayerModule):GetControls()
		local OriginalGetMoveVector = Controls.GetMoveVector
		Globals.OriginalGetMoveVector = OriginalGetMoveVector
		Controls.GetMoveVector = function(...)
			if Toggles.AutoSteerMinecart.Value and Floor == "Mines" then
				local Node = Globals.NearestTurnNode
				if Node and Functions.GetMinecart() then
					local Turn = Node:GetAttribute("Turn")
					return Turn == "Left" and Vector3.new(-1, 0, 0) or Turn == "Right" and Vector3.new(1, 0, 0) or Vector3.zero
				end
			end
			return OriginalGetMoveVector(...)
		end
	end

	Globals.AutoMinecartDucked = false
	Globals.LastDuck = tick()
	Connections.AutoSteerMinecartDuckHandler = Services.RunService.Heartbeat:Connect(function()
		if not Toggles.AutoSteerMinecart.Value or not Functions.GetMinecart() or tick() - Globals.LastDuck < 0.1 then return end
		Globals.NearestTurnNode = Functions.GetNearestTurnNode()

		if not Globals.AutoMinecartDucked and Functions.GetNearestDuckBoard() then
			Main_Game.crouch(true)
			Globals.AutoMinecartDucked = true
		elseif not Functions.GetNearestDuckBoard() and Globals.AutoMinecartDucked then
			Main_Game.crouch(false)
			Globals.AutoMinecartDucked = false
		end
		if Main_Game then
			Main_Game.fovtarget = Options.FieldOfView.Value
		else
			Camera.FieldOfView = Options.FieldOfView.Value
		end
		Globals.LastDuck = tick()
	end)

	Globals.AnticheatDisabled = false

	local okModTweaks, errModTweaks = pcall(function()
	local UIModules = Globals.MainUI.Initiator.Main_Game.RemoteListener.Modules
		Modules.A90             = UIModules:FindFirstChild("A90")
		Modules.Screech         = UIModules.Screech
		Modules.Dread           = UIModules:FindFirstChild("Dread")
		Modules.SpiderJumpscare = UIModules.SpiderJumpscare
	
		if Toggles.RemoveScreech.Value    then Modules.Screech.Name = "Screech_Disabled" print ("screech gone") end
		if Toggles.RemoveA90.Value and Modules.A90   then Modules.A90.Name = "A90_Disabled" end
		if Toggles.RemoveDread.Value and Modules.Dread then Modules.Dread.Name = "Dread_Disabled" end
		if Toggles.DisableTimothyJumpscare.Value then Modules.SpiderJumpscare.Name = "SpiderJumpscare_Disabled" end
	
		if Toggles.DisableHideVignette.Value then
			local Vignette = Globals.MainUI:FindFirstChild("HideVignette") or Globals.MainUI.MainFrame:FindFirstChild("HideVignette")
			if Vignette then Vignette.Image = "Disabled" end
		end
		if Toggles.RemoveInteractingSounds.Value then
			local MainGameMod = Globals.MainUI.Initiator:FindFirstChild("Main_Game")
			local PS = MainGameMod and MainGameMod:FindFirstChild("PromptService")
			if PS then
				if PS:FindFirstChild("Triggered") then PS.Triggered.Volume = 0 end
				if PS:FindFirstChild("Holding") then PS.Holding.Volume = 0 end
				if PS:FindFirstChild("Notification") then PS.Notification.Volume = 0 end
			end
			local ReminderMod = MainGameMod and MainGameMod:FindFirstChild("Reminder")
			if ReminderMod and ReminderMod:FindFirstChild("Caption") then ReminderMod.Caption.Volume = 0 end
		end
		if Toggles.DisableEntityJumpscares.Value then
			local JS = Globals.MainUI.Initiator.Main_Game.RemoteListener:FindFirstChild("Jumpscares")
			if JS then JS.Name = "Jumpscares_Disabled" end
		end
	    local Cutscenes = Globals.MainUI.Initiator.Main_Game.RemoteListener.Cutscenes
	    for _, Object in pairs(Cutscenes:GetChildren()) do
	        if table.find(CutsceneNames, Object.Name) and Object:IsA("ModuleScript") then
	            Object:SetAttribute("OriginalName", Object.Name)
	            if Toggles.RemoveCutscenes.Value then
	                Object.Name = Object.Name .. "_Disabled"
	            end
	        end
	    end
	    for _, Object in pairs(FloorReplicated:GetChildren()) do
	        if table.find(CutsceneNames, Object.Name) and Object:IsA("ModuleScript") then
	            Object:SetAttribute("OriginalName", Object.Name)
	            if Toggles.RemoveCutscenes.Value then
	                Object.Name = Object.Name .. "_Disabled"
	            end
	        end
	    end
	
	end)
	if not okModTweaks then warn("[BHUB] module tweaks skipped: " .. tostring(errModTweaks)) end
	CustomPhysics = PhysicalProperties.new(
		100,
		RootPart.CustomPhysicalProperties.Friction,
		RootPart.CustomPhysicalProperties.Elasticity,
		RootPart.CustomPhysicalProperties.FrictionWeight,
		RootPart.CustomPhysicalProperties.ElasticityWeight
	)
	for _, Part in NewCharacter:GetDescendants() do
		if Part:IsA("BasePart") then
			PartProperties[Part] = Part.CustomPhysicalProperties
			if Toggles.RemoveAcceleration.Value then
				Part.CustomPhysicalProperties = CustomPhysics
			end
		end
	end

	Connections.LibraryCodeHandler1 = LocalPlayer.PlayerGui.PermUI.Hints.ChildAdded:Connect(function()
		if Toggles.NotifyLibraryCode.Value then
			local Code = Functions.GetLibraryCode()
			if Code and not Code:find("_") and not Globals.LibraryCodeFound then
				local Lock = Services.Workspace:FindFirstChild("Padlock", true)
				Functions.Notify({ Title = "Padlock code found!", Body = "The code is: '" .. Code .. "'", Time = Toggles.NotifyKeepNotifications.Value and Lock or 15 })
				Globals.LibraryCodeFound = true
			end
		end
	end)

	Connections.LibraryCodeHandler2 = Character.ChildAdded:Connect(function(Child)
		if (Child.Name == "LibraryHintPaper" or Child.Name == "LibraryHintPaperHard") and Toggles.NotifyLibraryCode.Value then
			local Code = Functions.GetLibraryCode()
			if Code and not Code:find("_") and not Globals.LibraryCodeFound then
				local Lock = Services.Workspace:FindFirstChild("Padlock", true)
				Functions.Notify({ Title = "Padlock code found!", Body = "The code is: '" .. Code .. "'", Time = Toggles.NotifyKeepNotifications.Value and Lock or 15 })
				Globals.LibraryCodeFound = true
			end
		end
	end)

	Connections.FootstepHandler = Character.ChildAdded:Connect(function(Object)
		if Object:IsA("Sound") and Object.Name == "Sound" and Toggles.RemoveFootstepSounds.Value then
			Object.Volume = 0
		end
	end)

	Globals.OldOxygen = Character:GetAttribute("Oxygen")
	Connections.OxygenConnection = Character:GetAttributeChangedSignal("Oxygen"):Connect(function()
		local NewOxy = Character:GetAttribute("Oxygen")
		if NewOxy < Globals.OldOxygen and Toggles.NotifyOxygen.Value then
			Functions.Caption(Functions.FormatOxygen(NewOxy), true)
		end
		Globals.OldOxygen = NewOxy
	end)

	Connections.AutoReviveHandler = LocalPlayer:GetAttributeChangedSignal("Alive"):Connect(function()
		if LocalPlayer:GetAttribute("Alive") == false and Toggles.AutoRevive.Value then
			if Floor == "Fools" or Floor == "OldHotel" then
				while LocalPlayer:GetAttribute("Alive") ~= true do
					RemotesFolder.Revive:FireServer()
					task.wait(0.5)
				end
			end
		end
	end)

	Connections.SHMFixer = RootPart:GetPropertyChangedSignal("Anchored"):Connect(function()
		task.wait()
		if Floor == "Fools" and RootPart.Anchored and Character:GetAttribute("Hiding") ~= true then
			RootPart.Anchored = false
		end
	end)

	Connections.AnticheatDisabler = Character:GetAttributeChangedSignal("Climbing"):Connect(function()
		if Character:GetAttribute("Climbing") == true and Toggles.DisableAnticheat.Value and not Globals.AnticheatDisabled then
			task.wait(0.25)
			Character:SetAttribute("Climbing", false)
			Functions.Notify({ Title = "Successfully disabled the anticheat.", Body = "It will be re-enabled after a cutscene or halt room." })
			Globals.AnticheatDisabled = true
		end
	end)

	Connections.AnticheatEnableDetector1 = RemotesFolder:WaitForChild("Cutscene").OnClientEvent:Connect(function(CutsceneName)
		if Globals.AnticheatDisabled and not CutsceneName:find("SewerSeek") then
			Globals.AnticheatDisabled = false
			Functions.Notify({ Title = "The anticheat has been re-enabled.", Body = "Interact with a ladder to disable it again." })
		end
	end)

	Connections.AnticheatEnableDetector2 = RemotesFolder:WaitForChild("UseEnemyModule").OnClientEvent:Connect(function(ModuleName)
		if ModuleName == "Void" or ModuleName == "Glitch" then
			if Globals.AnticheatDisabled then
				Globals.AnticheatDisabled = false
				Functions.Notify({ Title = "The anticheat has been re-enabled.", Body = "Interact with a ladder to disable it again." })
			end
			LocalPlayer:SetAttribute("CurrentRoom", LatestRoom.Value)
		end
	end)

	Connections.AnimationHandler = Character.ChildAdded:Connect(function()
		local ToolNames = { "Lockpick","Shears","SkeletonKey","Key","GeneratorFuse","KeyElectrical","KeyBackdoor","KeyIron", "Multitool" }
		local Tool
		for _, Name in ToolNames do
			Tool = Character:FindFirstChild(Name)
			if Tool then break end
		end
		if not Tool then return end

		local UseAnim = Tool:FindFirstChild("use", true) or Tool:FindFirstChild("promptanim", true)
		if UseAnim then
			UseAnim = Humanoid:LoadAnimation(UseAnim)
			UseAnim.Priority = Enum.AnimationPriority.Action4
			Globals.UseAnimation = UseAnim
		end
		local UseAnimBreak = Tool:FindFirstChild("usefinish", true) or Tool:FindFirstChild("promptanimend", true) or Tool:FindFirstChild("lockpickuse", true)
		if UseAnimBreak then
			UseAnimBreak = Humanoid:LoadAnimation(UseAnimBreak)
			UseAnimBreak.Priority = Enum.AnimationPriority.Action4
			Globals.UseAnimationBreak = UseAnimBreak
		end
	end)

	Connections.JumpHandler = Character:GetAttributeChangedSignal("CanJump"):Connect(function()
		local Val = Character:GetAttribute("CanJump")
		if Toggles.EnableCharacterJump.Value and Val ~= true or not Toggles.EnableCharacterJump.Value then
			OldJump = Val
		end
		if Toggles.EnableCharacterJump.Value then Character:SetAttribute("CanJump", true) end
	end)

	Connections.SlideHandler = Character:GetAttributeChangedSignal("CanSlide"):Connect(function()
		local Val = Character:GetAttribute("CanSlide")
		if Toggles.EnableCharacterSlide.Value and Val ~= true or not Toggles.EnableCharacterSlide.Value then
			OldSlide = Val
		end
		if Toggles.EnableCharacterSlide.Value then Character:SetAttribute("CanSlide", true) end
	end)

	Connections.InfiniteJumpsConnection1 = Services.UserInputService.InputBegan:Connect(function(Input)
		if Input.KeyCode == Enum.KeyCode.Space and Toggles.InfiniteJumps.Value and not Globals.IsTyping then
			Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end)

	local JumpButton = Globals.MainUI.MainFrame.MobileButtons:FindFirstChild("JumpButton")
	if JumpButton then
		Connections.InfiniteJumpsConnection2 = JumpButton.MouseButton1Down:Connect(function()
			if Toggles.InfiniteJumps.Value then
				Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
	end

	Globals.SpoofOffset = 0
	Globals.LastAutoHide = tick()
	Connections.AutoHideConnection = Services.RunService.Heartbeat:Connect(function()
		if not Toggles.AutoClosetToggle.Value or tick() - Globals.LastAutoHide <= 0.1 then
			Globals.AutoClosetActive = false
			return
		end
		local Entity = Functions.GetNearestEntity(true, Options.AutoClosetEntityList.Value)
		local EntityNearby = Entity and LocalPlayer:DistanceFromCharacter(Entity.PrimaryPart.Position) <= (EntityDistances[Entity.Name] or 150)
		if Character:GetAttribute("Hiding") == true then
			Globals.AutoClosetActive = false
			Globals.SpectateEntity = nil
			if not EntityNearby then
				RemotesFolder.CamLock:FireServer()
			end
			Globals.LastAutoHide = tick()
			return
		end
		if not Entity then
			Globals.SpectateEntity = nil
			Globals.AutoClosetActive = false
			Globals.LastAutoHide = tick()
			return
		end
		if not EntityNearby then
			Globals.SpectateEntity = nil
			Globals.AutoClosetActive = false
			Globals.LastAutoHide = tick()
			return
		end
		local Closet = Functions.GetNearestHidingSpot()
		if Character:GetAttribute("Hiding") ~= true and Closet then
			local Prompt = Closet:FindFirstChild("HidePrompt")
				or Closet:FindFirstChild("HidingPrompt")
				or Closet:FindFirstChild("HidePrompt", true)
				or Closet:FindFirstChild("HidingPrompt", true)

			if not Prompt then
				for _, Child in Closet:GetDescendants() do
					if (Child:IsA("ProximityPrompt") or Child:IsA("InteractPrompt"))
						and (Child.Name == "HidePrompt" or Child.Name == "HidingPrompt")
					then
						Prompt = Child
						break
					end
				end
			end

			if Prompt then
				Globals.AutoClosetActive = true
				Functions.ForceFirePrompt(Prompt)
			end
		end
		if Character:GetAttribute("Hiding") then
			if Toggles.SpectateEntityToggle.Value and Entity.PrimaryPart then
				Globals.SpectateEntity = Entity
			end
		end
		Globals.LastAutoHide = tick()
	end)

	Globals.LastAutoAnchor = tick()
	Connections.AutoSolveAnchorsConnection = Services.RunService.Heartbeat:Connect(function()
		if not Toggles.AutoSolveAnchors.Value then return end
		if not Globals.MainUI:FindFirstChild("AnchorHintFrame") then return end
		if tick() - Globals.LastAutoAnchor <= 0.1 then return end
		local Anchor = Functions.GetCurrentAnchor()
		if Anchor and LocalPlayer:DistanceFromCharacter(Anchor.PrimaryPart.Position) < Anchor.ActivateEventPrompt.MaxActivationDistance and not Anchor:GetAttribute("Activated") then
			Anchor:WaitForChild("AnchorRemote"):InvokeServer(Globals.MainUI.AnchorHintFrame.Code.Text)
		end
		Globals.LastAutoAnchor = tick()
	end)

	Globals.ManipulateBody = Instance.new("BodyVelocity")
	Globals.ManipulateBody.MaxForce = Vector3.new(9e9, 9e9, 9e9)

	Globals.FlyBody = Instance.new("BodyVelocity")
	Globals.FlyBody.MaxForce = Vector3.new(9e9, 9e9, 9e9)

	Globals.SelfKilled = false
	Globals.ThirdPersonParts = {}
	for _, Object in Character:GetDescendants() do
		if Object:IsA("Accessory") and Object:FindFirstChild("Handle") then
			table.insert(Globals.ThirdPersonParts, Object.Handle)
		end
	end
	table.insert(Globals.ThirdPersonParts, Character:WaitForChild("Head"))

	Globals.LastAnimationCheck = tick()
	Globals.LastCrouchFire = tick()
	Globals.OriginalC1 = Character.LowerTorso.Root.C1

	local RayParams = RaycastParams.new()
	RayParams.FilterType = Enum.RaycastFilterType.Exclude

	local MainFrame = Globals.MainUI:FindFirstChild("MainFrame")
	if MainFrame and MainFrame:FindFirstChild("SurgeVignette") then
		Globals.SurgeFrame = MainFrame.SurgeVignette
		if Toggles.RemoveSurge.Value then
			Globals.SurgeFrame.Name = "SurgeVignette_Disabled"
		end
	end

	Globals.FOVApplying = false
	Functions.ApplyFOV = function(Cam)
		if not Cam then return end
		if Cam.FieldOfView ~= Options.FieldOfView.Value then
			Globals.FOVApplying = true
			Cam.FieldOfView = Options.FieldOfView.Value
			Globals.FOVApplying = false
		end
		if Globals.FOVHookedCamera ~= Cam then
			Globals.FOVHookedCamera = Cam
			if Connections.FOVReapply then pcall(function() Connections.FOVReapply:Disconnect() end) Connections.FOVReapply = nil end
			Connections.FOVReapply = Cam:GetPropertyChangedSignal("FieldOfView"):Connect(function()
				if Globals.FOVApplying then return end
				if Toggles.FOVToggle.Value and Cam.FieldOfView ~= Options.FieldOfView.Value then
					Globals.FOVApplying = true
					Cam.FieldOfView = Options.FieldOfView.Value
					Globals.FOVApplying = false
				end
			end)
		end
	end

	do
		local __mhWarnAt = 0
		local function __MainHandlerBody()
		if Services.Workspace:FindFirstChild("Camera") then
			Camera = Services.Workspace:FindFirstChild("Camera")
		end

		if Toggles.SpeedBoostToggle.Value then
			if Character and Character:GetAttribute("SpeedBoost") ~= Options.SpeedBoostSlider.Value then
				Character:SetAttribute("SpeedBoost", Options.SpeedBoostSlider.Value)
			end
			local WantedSpeed = Functions.GetCurrentSpeed() + Options.SpeedBoostSlider.Value
			if Humanoid and Humanoid.WalkSpeed ~= WantedSpeed then
				Humanoid.WalkSpeed = WantedSpeed
			end
		end

		if Globals.Lagging or (Options.SpeedBoostSlider.Value <= 6 and Options.FlySpeed.Value <= 21) then
			CollisionPartClone.Massless = true
		end

		Globals.IsEyes    = Services.Workspace:FindFirstChild("Eyes") ~= nil or Services.Workspace:FindFirstChild("Lookman") ~= nil
		Globals.IsLookman = Services.Workspace:FindFirstChild("BackdoorLookman") ~= nil

		if Toggles.AmbientToggle.Value then
			Services.TweenService:Create(Services.Lighting, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), { Ambient = Options.AmbientColor.Value }):Play()
		end

		if Main_Game then
			if Toggles.RemoveCameraShake.Value     then Main_Game.csgo = CFrame.new() end
			if Toggles.ViewmodelOffsetToggle.Value then
				Main_Game.tooloffset = Vector3.new(Options.ViewmodelOffsetX.Value, Options.ViewmodelOffsetY.Value, Options.ViewmodelOffsetZ.Value)
			else
				Main_Game.tooloffset = Vector3.zero
			end
		end

		if Globals.SelfKilled and Globals.MainUI:FindFirstChild("Statistics") then
			Globals.MainUI.Statistics.Death.Text = "Died to BHUB"
		end

		if Globals.Deathing and Globals.MainUI:FindFirstChild("Statistics") then
			Globals.MainUI.Statistics.Death.Text = "Died to Verity"
		end

		local MainFrame = Globals.MainUI:FindFirstChild("MainFrame")
		if MainFrame then
			local Effects = MainFrame.Healthbar:FindFirstChild("Effects")
			if Effects and Effects:FindFirstChild("Crouching") then
				Effects.Crouching.Visible = Functions.IsCrouching()
			end
		end

		if (Toggles.CrouchSpoof.Value or Toggles.PositionSpoof.Value) and RemotesFolder:FindFirstChild("Crouch") then
			RemotesFolder.Crouch:FireServer(true, true)
		end

		if Floor ~= "Fools" and Floor ~= "OldHotel" and not Camera:FindFirstChild("MinecartRig") then
			RootPart.CanCollide = false
		end

		for _, Part in Character:GetChildren() do
			if Part:IsA("BasePart") then Part.CanCollide = false end
		end

		if LocalPlayer:GetAttribute("Alive") == true then
			Services.SoundService:WaitForChild("Main").Volume = 1
		end

		if Floor == "OldHotel" or Floor == "Fools" then
			local SpoofOffset = Toggles.PositionSpoof.Value and Functions.GetNearestEntity() and 200 or Toggles.FigureGodmode.Value and Functions.GetNearestFigure() and 200 or 0
			Globals.SpoofOffset = SpoofOffset
			Collision.Position = RootPart.Position + Vector3.new(0, SpoofOffset, 0)
			Collision.CanCollide = false
			if Floor == "Fools" then
				Collision.CollisionCrouch.CanCollide = false
				CollisionClone.CollisionCrouch.CanCollide = false
			end
			RootPart.CanCollide = not (Toggles.NoclipToggle.Value or Toggles.VelocityManipulationToggle.Value)
		else
			Collision.CanCollide = false
			if Collision:FindFirstChild("CollisionCrouch") then Collision.CollisionCrouch.CanCollide = false end

			if CollisionClone:FindFirstChild("CollisionCrouch") then
				local IsCrouch = Functions.IsCrouching()
				CollisionClone.CanCollide = not (Toggles.NoclipToggle.Value or Toggles.VelocityManipulationToggle.Value or IsCrouch)
				CollisionClone.CollisionCrouch.CanCollide = not (Toggles.NoclipToggle.Value or Toggles.VelocityManipulationToggle.Value or not IsCrouch)
			else
				RootPart.CanCollide = not (Toggles.NoclipToggle.Value or Toggles.VelocityManipulationToggle.Value)
			end

			local SpoofY = Toggles.PositionSpoof.Value and 2.328 or 0.18
			Collision.Position     = RootPart.Position + Vector3.new(0, SpoofY, 0)
			CollisionPart.Position = RootPart.Position + Vector3.new(0, SpoofY, 0)

			if Collision:FindFirstChild("CollisionCrouch") and CollisionClone:FindFirstChild("CollisionCrouch") then
				local CrouchY = Toggles.PositionSpoof.Value and 1.328 or -0.982
				Collision.CollisionCrouch.Position = RootPart.Position + Vector3.new(0, CrouchY, 0)
				CollisionClone.CollisionCrouch.CollisionGroup = Collision.CollisionCrouch.CollisionGroup
			end
			if CollisionClone:FindFirstChild("CollisionCrouch") then
				CollisionClone.CollisionCrouch.Position = RootPart.Position + Vector3.new(0, Toggles.PositionSpoof.Value and 0.75 or -0.982, 0)
			end
		end

		CollisionClone.CollisionGroup = Collision.CollisionGroup
		CollisionClone.Position = RootPart.Position + Vector3.new(0, Toggles.PositionSpoof.Value and 1.75 or 0.18, 0)

		if (Toggles.VelocityManipulationToggle.Value or Toggles.NoclipToggle.Value) and Options.VelocityManipulationMode.Value == "Velocity" then
			Globals.ManipulateBody.Parent = RootPart
			Globals.ManipulateBody.Velocity = RootPart.CFrame.LookVector * 2.25
		else
			Globals.ManipulateBody.Parent = nil
		end

		if Toggles.VelocityManipulationToggle.Value and Options.VelocityManipulationMode.Value == "Pivot" and Floor ~= "Fools" and Floor ~= "OldHotel" then
			Character:PivotTo(Camera:GetPivot() * CFrame.new(0, 0, 2560))
		end

		if Toggles.FlyToggle.Value then
			Globals.FlyBody.Parent = RootPart
			Globals.FlyBody.Velocity = Functions.GetFlyVelocity() * Options.FlySpeed.Value
		else
			Globals.FlyBody.Parent = nil
		end

		local DoEyesBypass = (Toggles.BypassEyes.Value and Globals.IsEyes) or (Toggles.BypassLookman.Value and Globals.IsLookman)
		if DoEyesBypass then
			if Floor == "Fools" or Floor == "OldHotel" then
				RemotesFolder.MotorReplication:FireServer(0, (Globals.SpoofOffset == 200 and 65 or -65), 0, false)
			else
				RemotesFolder.MotorReplication:FireServer(-650)
			end
		end

		if RemotesFolder:FindFirstChild("Crouch") and tick() - Globals.LastCrouchFire > 0.1 then
			local IsCrouch = Functions.IsCrouching()
			if Toggles.CrouchSpoof.Value or Toggles.PositionSpoof.Value then IsCrouch = true end
			RemotesFolder.Crouch:FireServer(IsCrouch, true)
			Globals.LastCrouchFire = tick()
		end

		if tick() - Globals.LastAnimationCheck > 0.1 then
			local Sliding = false
			for _, Anim in Humanoid:GetPlayingAnimationTracks() do
				if Anim.Name == "Slide" then Sliding = true break end
			end
			Globals.Sliding = Sliding
			Globals.LastAnimationCheck = tick()
		end

		Character:SetAttribute("Sliding", Globals.Sliding)
		if Character:GetAttribute("Crouching") ~= Functions.IsCrouching() then
			Character:SetAttribute("Crouching", Functions.IsCrouching())
		end

		RayParams.FilterDescendantsInstances = { Character }
		local TPOffset = CFrame.new(Options.ThirdPersonOffsetX.Value, Options.ThirdPersonOffsetY.Value, Options.ThirdPersonOffsetZ.Value)
		local Direction = (Camera.CFrame * TPOffset).Position - Camera.CFrame.Position
		local WallResult = Services.Workspace:Spherecast(Camera.CFrame.Position, 0.2, Direction, RayParams)

		if Toggles.ThirdPersonToggle.Value then
			if Toggles.ThirdPersonWallCheck.Value and WallResult and WallResult.Instance.CanCollide then
				local NewPos = Camera.CFrame.Position + Direction.Unit * WallResult.Distance
				Camera.CFrame = CFrame.new(NewPos, NewPos + Camera.CFrame.LookVector)
			else
				Camera.CFrame = Camera.CFrame * TPOffset
			end
		end

		for _, Part in Globals.ThirdPersonParts do
			Part.Transparency = Toggles.ThirdPersonToggle.Value and 0 or 1
			Part.LocalTransparencyModifier = Toggles.ThirdPersonToggle.Value and 0 or 1
		end

		if Globals.SpectateEntity and Toggles.AutoClosetToggle.Value and Toggles.SpectateEntityToggle.Value then
			local Entity = Globals.SpectateEntity

			local CamPosition
			if Options.SpecateEntityMode.Value == "Player to Entity" then
				CamPosition = CFrame.lookAt(Character.Head.Position, Entity.PrimaryPart.Position)
			else
				CamPosition = CFrame.lookAt(Entity.PrimaryPart.Position, Character.Head.Position)
			end

			Camera.CFrame = CamPosition
		end

		if Toggles.FOVToggle.Value then
			if Main_Game then Main_Game.fovtarget = Options.FieldOfView.Value end
			Functions.ApplyFOV(Camera)
		end

		if Toggles.RemoveClosetDelay.Value
			and Humanoid.MoveDirection ~= Vector3.zero
			and (CollisionPart.Anchored or RootPart.Anchored)
			and Character:GetAttribute("AnimatingClient") ~= true
			and Character:GetAttribute("Hiding") == true
		then
			RemotesFolder.CamLock:FireServer()
		end

		local ClosestPlayer = { Distance = math.huge, Object = nil }
		for _, Player in Services.Players:GetPlayers() do
			if Player.Character and Player ~= LocalPlayer then
				local Root = Player.Character:FindFirstChild("HumanoidRootPart")
				if Root then
					local D = (Camera.CFrame.Position - Root.Position).Magnitude
					if D < ClosestPlayer.Distance then
						ClosestPlayer.Distance = D
						ClosestPlayer.Object = Player
					end
				end
			end
		end
		if ClosestPlayer.Object and LocalPlayer:GetAttribute("Alive") ~= true then
			LocalPlayer:SetAttribute("CurrentRoom", ClosestPlayer.Object:GetAttribute("CurrentRoom"))
		end
		end
		Connections.MainHandler = Services.RunService.RenderStepped:Connect(function()
			local okML, errML = pcall(__MainHandlerBody)
			if not okML then
				if tick() - __mhWarnAt > 5 then
					__mhWarnAt = tick()
					warn("[BHUB] main loop error (скинь это мне): " .. tostring(errML))
				end
			end
		end)
	end

	task.wait(1)
	if Toggles.PositionSpoof.Value and Floor ~= "Fools" and Floor ~= "OldHotel" then
		RootPart.CFrame = RootPart.CFrame * CFrame.new(0, -2.346, 0)
		Humanoid.HipHeight = 0.05
		RemotesFolder.Crouch:FireServer(true, true)
	end

	local Jam = Globals.MainUI.Initiator.Main_Game.Health:FindFirstChild("Jam")
	if Jam and Toggles.RemoveJamminMusic.Value then
		Jam.Volume = 0
		Globals.JamMuffle.Enabled = false
	end
end

Functions.HandleHidingTransparency = function(Model)
	local Parts = {}
	for _, Part in Model:GetDescendants() do
		if Part:IsA("BasePart") then
			Part:SetAttribute("Transparency_Old", Part.Transparency)
			table.insert(Parts, Part)
		end
		if Part.Name == "HiddenPlayer" then
			local HideConn = Part:GetPropertyChangedSignal("Value"):Connect(function()
				for _, P in Parts do
					if P:GetAttribute("Transparency_Old") then
						Services.TweenService:Create(P, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
							Transparency = (Part.Value == Character and Toggles.TransparentHidingSpotsToggle.Value)
								and Options.TransparentHidingSpotsSlider.Value
								or P:GetAttribute("Transparency_Old")
						}):Play()
					end
				end
			end)
			table.insert(Connections, HideConn)
			Model.Destroying:Once(function()
				HideConn:Disconnect()
				local Pos = table.find(Connections, HideConn)
				if Pos then table.remove(Connections, Pos) end
			end)
		end
	end
end

local function BHubSeekNode(NodeCF)
	local NewNode = Instance.new("Part")
	NewNode.Size = Vector3.one
	NewNode.Transparency = 1
	NewNode.Parent = Globals.SeekNodesFolder
	NewNode.Anchored = true
	NewNode.CFrame = NodeCF
	NewNode.CanCollide = false
	NewNode.Name = "SeekLightNode"

	local PrevNode2 = Globals.SeekPreviousNode or NewNode
	Globals.SeekPreviousNode = NewNode

	local Beam = Instance.new("Beam")
	Beam.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Options.ShowSeekPathColor.Value), ColorSequenceKeypoint.new(1, Options.ShowSeekPathColor.Value) })
	Beam.FaceCamera = true
	Beam.Width0 = 0.2
	Beam.Width1 = 0.2
	Beam.Brightness = 10
	Beam.LightInfluence = 0
	Beam.LightEmission = 0
	Beam.Enabled = true
	local Vis = Toggles.ShowSeekPathToggle.Value and 0 or 1
	Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, Vis), NumberSequenceKeypoint.new(1, Vis) })
	Beam.Parent = Globals.SeekNodesFolder
	local A0 = Instance.new("Attachment", NewNode)
	local A1 = Instance.new("Attachment", PrevNode2)
	Beam.Attachment0 = A0
	Beam.Attachment1 = A1
	table.insert(Objects.SeekHighlights, Beam)
end

Functions.TrackSeekLight = function(Light, AnyName)
	if not AnyName and Light.Name ~= "SeekGuidingLight" then return end
	if Light:GetAttribute("BHUB_Tracked") then return end
	Light:SetAttribute("BHUB_Tracked", true)
	task.spawn(function()
		local LastPos = nil
		while task.wait(0.15) do
			if not Light.Parent then break end
			local okCF, CF = pcall(function()
				if Light:IsA("Model") then return Light:GetPivot() end
				return Light.CFrame
			end)
			if okCF and CF and (not LastPos or (CF.Position - LastPos).Magnitude > 3) then
				BHubSeekNode(CF)
				LastPos = CF.Position
			end
		end
	end)
end

Functions.CreateSeekNode = function(Light)
	Functions.TrackSeekLight(Light, false)
end

Functions.HandleObject = function(Object)
	for _, Room in CurrentRooms:GetChildren() do
		if Object:IsDescendantOf(Room) then
			Object:SetAttribute("ParentRoom", tonumber(Room.Name))
			break
		end
		task.wait()
	end

	if Object.Parent == CurrentRooms then
		local FiredampVal = Object:GetAttribute("Firedamp")
		Object:SetAttribute("Firedamp_Old", FiredampVal ~= nil and FiredampVal or false)
		if Toggles.DisableFiredampEffect.Value then
			Object:SetAttribute("Firedamp", false)
		end
	end

	local Name = Object.Name

	if Name == "KeyObtain" then
		task.spawn(function()
			task.wait(0.5)
			if Object.Parent then
				if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Door Key", Color = Options.ObjectiveESPColor.Value }, true) end
				table.insert(Objects.Objectives, Object)
			end
		end)
	elseif Name == "ElectricalKeyObtain" then
		task.spawn(function()
			task.wait(0.5)
			if Object.Parent then
				if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Electrical Key", Color = Options.ObjectiveESPColor.Value }, true) end
				table.insert(Objects.Objectives, Object)
			end
		end)
	elseif Name == "TimerLever" then
		task.spawn(function()
			task.wait(0.5)
			if Object.Parent then
				Object:SetAttribute("AddTime", Object.TakeTimer.TextLabel.Text == "01:00" and 60 or 30)
				if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Time Lever [+" .. Object:GetAttribute("AddTime") .. "s]", Color = Options.ObjectiveESPColor.Value }, true) end
				Object:WaitForChild("Main").SoundToPlay.Played:Once(function()
					Functions.RemoveESP(Object)
					Functions.BlacklistESP(Object)
				end)
				table.insert(Objects.Objectives, Object)
			end
		end)
	elseif Name == "DepotHalloween" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Candy Magic", Color = Options.ObjectiveESPColor.Value }, true) end
		table.insert(Objects.Objectives, Object)
	elseif Name == "StairwellLockpickDoor" then
		if Toggles.MiscESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Garage Door", Color = Options.MiscESPColor.Value }, true) end
		table.insert(Objects.Misc, Object)
	elseif Name == "Mirror" then
		if Toggles.MiscESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Mirror", Color = Options.MiscESPColor.Value }, true) end
		table.insert(Objects.Misc, Object)
	elseif Name == "StairwellFireAlarm" then
		if Toggles.MiscESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Fire Alarm", Color = Options.MiscESPColor.Value }, true) end
		table.insert(Objects.Misc, Object)
	elseif Name == "ShoppingCart" then
		if Toggles.MiscESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Shopping Cart", Color = Options.MiscESPColor.Value }, true) end
		table.insert(Objects.Misc, Object)
	elseif Name == "StairwellScrapper" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Scrapper", Color = Options.ObjectiveESPColor.Value }, true) end
		table.insert(Objects.Objectives, Object)
	elseif Name == "ArchivesPackageDeposit" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Package Deposit", Color = Options.ObjectiveESPColor.Value }, true) end
		table.insert(Objects.Objectives, Object)
	elseif Name == "Cellar" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Cellar", Color = Options.ObjectiveESPColor.Value }, true) end
		table.insert(Objects.Objectives, Object)
	elseif Name == "ArchivesFihTank" then
		if Toggles.MiscESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Fih Tank", Color = Options.MiscESPColor.Value }, true) end
		table.insert(Objects.Misc, Object)
	elseif Name == "LiveHintBook" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Hint Book", Color = Options.ObjectiveESPColor.Value }, true) end
		table.insert(Objects.Objectives, Object)
	elseif Name == "LiveBreakerPolePickup" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Fuse Breaker", Color = Options.ObjectiveESPColor.Value }, true) end
		for _, Child in Object:GetChildren() do
			if Child.Name == "ActivateEventPrompt" and (Child.MaxActivationDistance == 5 or Child:GetAttribute("MaxActivationDistance_Old") == 5) then
				Child:Destroy()
			end
		end
		table.insert(Objects.Objectives, Object)
	elseif Name == "LibraryHintPaper" or Name == "PickupItem" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Hint Paper", Color = Options.ObjectiveESPColor.Value }, true) end
		table.insert(Objects.Objectives, Object)
	elseif Name == "MinesAnchor" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Anchor [" .. Object:WaitForChild("Sign").TextLabel.Text .. "]", Color = Options.ObjectiveESPColor.Value }, true) end
		Object:GetAttributeChangedSignal("Activated"):Once(function()
			Functions.RemoveESP(Object)
			Functions.BlacklistESP(Object)
		end)
		table.insert(Objects.Objectives, Object)
	elseif Name == "WaterPump" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object:WaitForChild("Wheel"), Text = "Water Pump", Color = Options.ObjectiveESPColor.Value }, true) end
		Object:WaitForChild("Wheel").Sound.Played:Once(function()
			Object:SetAttribute("Abysall_Completed", true)

			Functions.RemoveESP(Object.Wheel)
			Functions.BlacklistESP(Object.Wheel)
		end)
		table.insert(Objects.Objectives, Object)
	elseif Name == "CringlePresent" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Present", Color = Options.ObjectiveESPColor.Value }, true) end
		Object:WaitForChild("ToolProp").Highlight:Destroy()
		table.insert(Objects.Objectives, Object)
	elseif Name == "LeverForGate" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Gate Lever", Color = Options.ObjectiveESPColor.Value }, true) end
		Object:WaitForChild("Main").SoundToPlay.Played:Once(function()
			Functions.RemoveESP(Object)
			Functions.BlacklistESP(Object)
		end)
		table.insert(Objects.Objectives, Object)
	elseif Name == "VineGuillotine" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object.Lever, Text = "Vine Lever", Color = Options.ObjectiveESPColor.Value }, true) end
		Object.Lever:WaitForChild("ActivateEventPrompt"):GetAttributeChangedSignal("Interactions"):Once(function()
			Functions.RemoveESP(Object)
			Functions.BlacklistESP(Object)
		end)
		table.insert(Objects.Objectives, Object)
	elseif Name == "MandrakeLive" then
		if Toggles.ObjectiveESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Mandrake Hole") then Functions.AddESP({ Object = Object.Hole, Text = "Mandrake Hole", Color = Options.EntityESPColor.Value }, true) end
		table.insert(Objects.Entities, Object.Hole)
	elseif Name == "MinesGenerator" then
		task.spawn(function()
			task.wait(0.75)
			if Object.Parent then
				if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Generator", Color = Options.ObjectiveESPColor.Value }, true) end
				Object:WaitForChild("Lever").Sound.Played:Once(function()
					Functions.RemoveESP(Object)
					Functions.BlacklistESP(Object)
				end)
				table.insert(Objects.Objectives, Object)
			end
		end)
	elseif Name == "FuseObtain" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Generator Fuse", Color = Options.ObjectiveESPColor.Value }, true) end
		Object:WaitForChild("Hitbox").FuseModel:GetPropertyChangedSignal("LocalTransparencyModifier"):Once(function()
			Functions.RemoveESP(Object)
			Functions.BlacklistESP(Object)
		end)
		table.insert(Objects.Objectives, Object)
	elseif Name == "MinesGateButton" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Gate Button", Color = Options.ObjectiveESPColor.Value }, true) end
		Object.Parent:WaitForChild("MinesGate").Main.SoundOpen.Played:Once(function()
			Functions.RemoveESP(Object)
			Functions.BlacklistESP(Object)
		end)
		table.insert(Objects.Objectives, Object)
	elseif Name == "GardenGateButton" then
		if Toggles.ObjectiveESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Gate Button", Color = Options.ObjectiveESPColor.Value }, true) end
		Object.Parent:WaitForChild("GardenGate").Collision.Sound.Played:Once(function()
			Functions.RemoveESP(Object)
			Functions.BlacklistESP(Object)
		end)
		table.insert(Objects.Objectives, Object)
	elseif Name == "Ladder" then
		if Toggles.LadderESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Ladder", Color = Options.LadderESPColor.Value }, true) end
		table.insert(Objects.Ladders, Object)
	elseif Name == "Door" and Object.Parent and tonumber(Object.Parent.Name) then
		local DoorParts = {}
		for _, Child in Object:GetChildren() do
			if Child.Name == "Door" and Child:IsA("BasePart") then
				table.insert(DoorParts, Child)
			end
		end

		if #DoorParts == 2 then
			local HighlightModel = Instance.new("Model", Object)
			HighlightModel.Name = "HighlightModel"
			Instance.new("Humanoid", HighlightModel).Name = "HighlightHumanoid"
			HighlightModel:SetAttribute("ParentRoom", tonumber(Object.Parent.Name))

			for _, DoorPart in DoorParts do
				local HP = Instance.new("Part", HighlightModel)
				HP.Transparency = 0.999
				HP.Size = DoorPart.Size
				HP.CanCollide = false
				HP.CFrame = DoorPart.CFrame
				HP.Name = "HighlightPart"
				HP.Material = Enum.Material.Plastic
				HP:SetAttribute("ParentRoom", tonumber(Object.Parent.Name))
				local W = Instance.new("WeldConstraint", HP)
				W.Part0 = HP W.Part1 = DoorPart W.Enabled = true
			end
			table.insert(Objects.Doors, HighlightModel)
			if Toggles.DoorESPToggle.Value then Functions.AddESP({ Object = HighlightModel, Text = "Door " .. Functions.GetDoorNumber(Object), Color = Options.DoorESPColor.Value }, true) end
		else
			local Root = Object:WaitForChild("Door", 9e9)
			local HP = Instance.new("Part", Object)
			HP.Transparency = 0.999
			HP.Size = Root.Size
			HP.CanCollide = false
			HP.CFrame = Root.CFrame
			HP.Name = "HighlightPart"
			HP.Material = Enum.Material.Plastic
			HP:SetAttribute("ParentRoom", tonumber(Object.Parent.Name))
			local W = Instance.new("WeldConstraint", HP)
			W.Part0 = HP W.Part1 = Root W.Enabled = true
			Instance.new("Humanoid", Object).Name = "HighlightHumanoid"
			table.insert(Objects.Doors, HP)
			if Toggles.DoorESPToggle.Value then Functions.AddESP({ Object = HP, Text = "Door " .. Functions.GetDoorNumber(Object), Color = Options.DoorESPColor.Value }, true) end
		end

		local LastDoorFire = tick()
		local DoorConn = Services.RunService.Heartbeat:Connect(function()
			if Object:FindFirstChild("Door") and Object:FindFirstChild("ClientOpen") then
				if LocalPlayer:DistanceFromCharacter(Object.Door.Position) < 75
					and tick() - LastDoorFire > 0.1
					and (Toggles.DoorReachToggle.Value or Functions.GetMinecart())
				then
					Object.ClientOpen:FireServer()
					LastDoorFire = tick()
				end
			end
		end)
		Object.Destroying:Once(function()
			DoorConn:Disconnect()
		end)
		Object:WaitForChild("Door"):WaitForChild("Open").Played:Once(function()
			DoorConn:Disconnect()
		end)
		table.insert(Connections, DoorConn)

	elseif Name == "PathLights" then
		Globals.SeekPreviousNode = nil
		for _, Child in Object:GetChildren() do task.spawn(Functions.TrackSeekLight, Child, true) end
		local PLConn = Object.ChildAdded:Connect(function(Child)
			task.spawn(Functions.TrackSeekLight, Child, true)
		end)

		table.insert(Connections, PLConn)
		table.insert(Objects.PathLights, Object)
		Object.Destroying:Once(function() PLConn:Disconnect() end)
	elseif Name == "SeekMovingNewClone" then
		Globals.SeekPreviousNode = nil
		local Connection = Object.Destroying:Connect(function()
			for _, Folder in pairs(Objects.PathLights) do
				Folder:ClearAllChildren()
			end
			Globals.SeekNodesFolder:ClearAllChildren()
		end)
		table.insert(Connections, Connection)
	elseif Name == "Bridge" then
		for _, Child in Object:GetChildren() do
			if Child.Name == "PlayerBarrier" and Child.Size.Y == 2.75 and (Child.Rotation.X == 0 or Child.Rotation.X == 180) then
				local NewBridge = Child:Clone()
				NewBridge.CFrame = NewBridge.CFrame * CFrame.new(0, 0, -5)
				NewBridge.Name = Abysall.ESPLibrary:GenerateRandomString()
				NewBridge.Size = Vector3.new(NewBridge.Size.X, NewBridge.Size.Y, 11)
				NewBridge.Parent = Object
				NewBridge.CanCollide = Toggles.BypassSeekObstructions.Value
				NewBridge.Color = Color3.fromRGB(0, 255, 255)
				NewBridge.Transparency = Toggles.BypassSeekObstructions.Value and 0 or 1
				NewBridge.Material = Enum.Material.ForceField
				table.insert(Objects.SeekBridges, NewBridge)
			end
			task.wait()
		end
    elseif Name == "MinecartRig" then
        Globals.Minecart = Object
	elseif Name == "RunnerNodes" then
		local function IsBehind(Part1, Part2)
			local P1 = (Part1.CFrame + Part1.CFrame.LookVector).Position
			local P2 = (Part1.CFrame + Part1.CFrame.LookVector * -1).Position
			return (P1 - Part2.Position).Magnitude > (P2 - Part2.Position).Magnitude
		end
		local function GetDirection(Part1, Part2)
			local RightDist = Part1.CFrame.RightVector:Dot(Part1.Position - Part2.Position)
			if RightDist > 0.5    then return IsBehind(Part1, Part2) and "Right" or "Left" end
			if RightDist < -0.5   then return IsBehind(Part1, Part2) and "Left" or "Right" end
			return "Straight"
		end
		local function GetClosestNode(Node)
			local Best, BestDist = nil, math.huge
			local NodeID2 = tonumber(Node.Name:split("MinecartNode")[2])
			for _, OtherNode in Object:GetChildren() do
				local OtherID = tonumber(OtherNode.Name:split("MinecartNode")[2])
				if OtherNode ~= Node and OtherID and NodeID2 and OtherID > NodeID2 then
					local D = (Node.Position - OtherNode.Position).Magnitude
					if D < BestDist and OtherNode:GetAttribute("DistanceBlacklist") ~= true then
						BestDist = D Best = OtherNode
					end
				end
			end
			return Best
		end

		for _, Node in Object:GetChildren() do
			local NodeID = tonumber(Node.Name:split("MinecartNode")[2])
			if Node:GetAttribute("DeathType") then Node:SetAttribute("DistanceBlacklist", true) end
			for I = 1, 20 do
				local NextNode = NodeID and Object:FindFirstChild("MinecartNode" .. NodeID + I)
				if NextNode and NextNode:GetAttribute("DeathType") ~= nil then
					Node:SetAttribute("DistanceBlacklist", true)
				end
			end
			local PrevNode3 = NodeID and Object:FindFirstChild("MinecartNode" .. NodeID - 1)
			if PrevNode3 and PrevNode3:GetAttribute("ForceConnect") then
				Node:SetAttribute("DistanceBlacklist", nil)
			end
			task.wait()
		end

		for _, Node in Object:GetChildren() do
			if Node:GetAttribute("ForceConnect") then
				local NextNode = GetClosestNode(Node)
				if NextNode then
					Node:SetAttribute("Turn", GetDirection(Node, NextNode))
					table.insert(Objects.SeekNodes, Node)
				end
			end
			task.wait()
		end

	elseif Name == "EyestalkEndCutscene" then
		Object.Name = "_EyestalkEndCutscene"
	elseif Name == "DuckBoard" then
		table.insert(Objects.SeekDuckBoards, Object)
	elseif HidingSpotLabels[Name] or string.find(string.lower(Name), "hidingspot") then
		local Label = HidingSpotLabels[Name] or (string.find(string.lower(Name), "hidingspot") and "Hiding Spot" or nil)
		if Label and Toggles.HidingSpotESPToggle.Value then Functions.AddESP({ Object = Object, Text = Label, Color = Options.HidingSpotESPColor.Value }, true) end
		Functions.HandleHidingTransparency(Object)
		table.insert(Objects.HidingSpots, Object)
	elseif Object:FindFirstChild("HidingPrompt") or Object:FindFirstChild("HidePrompt") then
		Functions.HandleHidingTransparency(Object)
		table.insert(Objects.HidingSpots, Object)
	elseif Name == "Lava" then
		if Toggles.BypassKillbricks.Value then Object.CanTouch = false end
		table.insert(Objects.Obstructions, Object)
	elseif Name == "ScaryWall" then
		for _, Part in Object:GetDescendants() do
			if Part:IsA("BasePart") then
				Part.CanTouch = not Toggles.BypassSeekingWall.Value
				Part.CanCollide = not Toggles.BypassSeekingWall.Value

                local Connection1 = Part:GetPropertyChangedSignal("CanTouch"):Connect(function()
                    if Part.CanTouch == Toggles.BypassSeekingWall.Value then
                        Part.CanTouch = not Toggles.BypassSeekingWall.Value
                    end
                end)
                local Connection2 = Part:GetPropertyChangedSignal("CanCollide"):Connect(function()
                    if Part.CanCollide == Toggles.BypassSeekingWall.Value then
                        Part.CanCollide = not Toggles.BypassSeekingWall.Value
                    end
                end)

                table.insert(Connections, Connection1)
                table.insert(Connections, Connection2)
            end
		end
		table.insert(Objects.Obstructions, Object)
	elseif Name == "ChestBox" or Name == "ChestBoxLocked" then
		if Toggles.ChestESPToggle.Value then Functions.AddESP({ Object = Object, Text = Object:GetAttribute("Locked") and "Locked Chest" or "Chest", Color = Options.ChestESPColor.Value }, true) end
		table.insert(Objects.Chests, Object)
	elseif Name == "Toolbox" or Name == "Toolbox_Locked" then
		if Toggles.ChestESPToggle.Value then Functions.AddESP({ Object = Object, Text = Object:GetAttribute("Locked") and "Locked Toolbox" or "Toolbox", Color = Options.ChestESPColor.Value }, true) end
		table.insert(Objects.Chests, Object)
	elseif Name == "Chest_Vine" then
		if Toggles.ChestESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Vine Chest", Color = Options.ChestESPColor.Value }, true) end
		table.insert(Objects.Chests, Object)
	elseif Name == "Toolshed_Small" then
		if Toggles.ChestESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Toolshed", Color = Options.ChestESPColor.Value }, true) end
		table.insert(Objects.Chests, Object)
	elseif Name == "Locker_Small_Locked" then
		if Toggles.ChestESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Locked Item Locker", Color = Options.ChestESPColor.Value }, true) end
		table.insert(Objects.Chests, Object)
	elseif Name == "MouseHole" then
		if Toggles.ChestESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Mouse", Color = Options.ChestESPColor.Value }, true) end
		table.insert(Objects.Chests, Object)
	elseif ItemNames[Name] then
		task.spawn(function()
			if not Object:FindFirstChild("ModulePrompt") then
				Object:WaitForChild("ModulePrompt", 10)
			end
			if not Object:FindFirstChild("ModulePrompt") or not Object.Parent then return end

			if Toggles.ItemESPToggle.Value then Functions.AddESP({ Object = Object, Text = ItemNames[Name], Color = Options.ItemESPColor.Value }, Object:GetAttribute("ParentRoom") ~= nil) end
			if Name == "LotusHolder" or Name == "LotusPetalPickup" then
				Object.Handle:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
					Abysall.ESPLibrary:RemoveESP(Object)
					Functions.BlacklistESP(Object)
				end)
			end

			if Toggles.NotifyItemsToggle.Value and ListAllows(Options.NotifyItemList.Value, ItemNames[Name]) and Object.Parent.Name ~= "Drops" then
				if Toggles.NotifyItemsShowDistance.Value then
					Functions.Notify({ Title = "Item '" .. ItemNames[Name] .. "' has spawned.", Body = "It is '" .. math.round(LocalPlayer:DistanceFromCharacter(Object.PrimaryPart.Position)) .. "' studs away from you.", SoundId = 137158819314398 })
				else
					Functions.Notify({ Title = "Item '" .. ItemNames[Name] .. "' has spawned.", SoundId = 137158819314398 })
				end
			end

			table.insert(Objects.Items, Object)
		end)
	elseif Name == "Green_Herb" then
		if Toggles.ItemESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Green Herb", Color = Options.ItemESPColor.Value }, true) end
		table.insert(Objects.Items, Object)
	elseif Name == "GoldPile" and Object:GetAttribute("GoldValue") then
		if Toggles.CurrencyESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Gold Pile [" .. Object:GetAttribute("GoldValue") .. "]", Color = Options.CurrencyESPColor.Value }, true) end
		table.insert(Objects.Currency, Object)
	elseif Name == "StardustPickup" then
		if Toggles.CurrencyESPToggle.Value then Functions.AddESP({ Object = Object, Text = "Stardust Pile", Color = Options.CurrencyESPColor.Value }, true) end
		table.insert(Objects.Currency, Object)
	elseif Name == "GiggleCeiling" then
		if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Giggle") then Functions.AddESP({ Object = Object, Text = "Giggle", Color = Options.EntityESPColor.Value }, true) end
		if Toggles.BypassGiggle.Value then Object:WaitForChild("Hitbox").CanTouch = false end
		table.insert(Objects.Entities, Object)
	elseif Name == "GloomPile" then
		if Toggles.BypassGloombatEggs.Value then
			for _, Part in Object:GetDescendants() do
				if Part:IsA("BasePart") then Part.CanTouch = false
				end
			end
		end
		local Connection = Object.DescendantAdded:Connect(function(Part)
			if Part:IsA("BasePart") then Part.CanTouch = false end
		end)

		if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Gloombat Eggs") then
			Functions.AddESP({ Object = Object, Text = "Gloombat Eggs", Color = Options.EntityESPColor.Value })
		end

		table.insert(Connections, Connection)
		table.insert(Objects.Entities, Object)
	elseif Name == "TriggerEventCollision" and Functions.CheckCompatability({"firetouchinterest"}) then
		if (Floor == "Fools" or Floor == "OldHotel") and Toggles.RemoveSeekTrigger.Value then
			task.spawn(function()
				while Object:IsDescendantOf(game) do
					for _, Part in Object:GetChildren() do
						if Part:IsA("BasePart") then
							Abysall.Environment.firetouchinterest(RootPart, Part, 0)
							task.wait()
							Abysall.Environment.firetouchinterest(RootPart, Part, 1)
						end
					end
					task.wait()
				end
			end)
		end
		table.insert(Objects.EventTriggers, Object)
	elseif Name == "DoorFake" or Name == "FakeDoor" then
		task.spawn(function()
			if not Object.Parent then return end
			local Hidden = Object:FindFirstChild("Hidden") or Object:WaitForChild("Hidden", 10)
			if not Hidden or not Object.Parent then return end
			if Toggles.BypassDupe.Value then
				Hidden.CanTouch = false
				local Lock = Object:FindFirstChild("Lock")
				if Lock and Lock:FindFirstChild("UnlockPrompt") then Lock.UnlockPrompt.Enabled = false end
			end
			if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Dupe") then
				Functions.AddESP({ Object = Object, Text = "Dupe", Color = Options.EntityESPColor.Value }, true)
			end
			table.insert(Objects.Entities, Object)
		end)
	elseif Name == "SideroomSpace" then
		if Toggles.BypassVacuum.Value then
			Object:WaitForChild("Collision").CanCollide = true
			Object:WaitForChild("Collision").CanTouch = false
		end
		table.insert(Objects.Entities, Object)
	elseif Name == "Snare" then
		if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Snare") then Functions.AddESP({ Object = Object, Text = "Snare", Color = Options.EntityESPColor.Value }, true) end
		for _, Part in Object:GetDescendants() do
			if Part:IsA("BasePart") then Part.CanTouch = not Toggles.BypassSnare.Value end
		end
		local Connection = Object.DescendantAdded:Connect(function(Part)
			if Part:IsA("BasePart") then Part.CanTouch = not Toggles.BypassSnare.Value end
		end)
		table.insert(Connections, Connection)
		table.insert(Objects.Entities, Object)

		if Object:FindFirstChild("Snare") then
			Object:WaitForChild("Snare"):WaitForChild("Roots").Transparency = 1
			Object:WaitForChild("Snare"):WaitForChild("SnareBase").Transparency = 1
		end
		if Object:FindFirstChild("Void") then
			Object.Void.Transparency = 0
			Object.Void.Color = Color3.fromRGB(76, 67, 55)
		end
	elseif Name == "Seek_Arm" or Name == "ChandelierObstruction" then
		for _, Part in Object:GetDescendants() do
			if Part:IsA("BasePart") then
				Part.CanTouch = not Toggles.BypassSeekObstructions.Value
				table.insert(Objects.SeekObstructions, Part)
			end
		end
	elseif Name == "SeekFloodline" then
		Object.CanCollide = Toggles.BypassSeekObstructions.Value
		local FloodConn = Object:GetPropertyChangedSignal("CanCollide"):Connect(function()
			if Object.CanCollide ~= Toggles.BypassSeekObstructions.Value then
				Object.CanCollide = Toggles.BypassSeekObstructions.Value
			end
		end)
		Object.Destroying:Once(function() FloodConn:Disconnect() end)
		table.insert(Objects.SeekObstructions, Object)
	elseif Object:GetAttribute("RawName") and Object:GetAttribute("RawName"):find("Halt") or Object:GetAttribute("Shade") == true then
		if Toggles.NotifyEntities.Value and ListAllows(Options.EntityList.Value, "Halt") then
			Functions.Notify({ Title = "Entity 'Halt' will spawn in the next room.", Image = EntityIcons["Halt"], SoundId = 609189496 })
			if Toggles.EntityChatToggle.Value then Functions.SendChat("Halt next room!") end
		end
		local HaltLogConn
		HaltLogConn = Services.LogService.MessageOut:Connect(function(Message)
			if Message == "client teleporting" then
				if Globals.AnticheatDisabled then
					Globals.AnticheatDisabled = false
					Functions.Notify({ Title = "The anticheat has been re-enabled.", Body = "Interact with a ladder to disable it again." })
				end
				HaltLogConn:Disconnect()
			end
		end)
	elseif Name == "BananaPeel" then
		if Toggles.BypassBanana.Value then Object.CanTouch = false end
		table.insert(Objects.Entities, Object)
	elseif Name == "JeffTheKiller" then
		if Toggles.BypassJeff.Value then
			for _, Part in Object:GetDescendants() do
				if Part:IsA("BasePart") then Part.CanCollide = false Part.CanTouch = false end
			end
			Object:WaitForChild("Humanoid").Health = 0
		end
	elseif Name == "GrumbleRig" then
		if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Grumble") then Functions.AddESP({ Object = Object, Text = "Grumble", Color = Options.EntityESPColor.Value }, true) end
		table.insert(Objects.Entities, Object)
	elseif Name == "LiveEntityBramble" then
		if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Bramble") then Functions.AddESP({ Object = Object, Text = "Bramble", Color = Options.EntityESPColor.Value }, true) end
		table.insert(Objects.Entities, Object)
	elseif Name == "Groundskeeper" then
		if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Groundskeeper") then Functions.AddESP({ Object = Object, Text = "Groundskeeper", Color = Options.EntityESPColor.Value }, true) end
		if Toggles.NotifyEntities.Value and ListAllows(Options.EntityList.Value, "Groundskeeper") then
			local ED = Entities["Groundskeeper"]
			Functions.Notify({ Title = ED.NotifyMessage.Title, Body = ED.NotifyMessage.Body, Image = EntityIcons["Groundskeeper"], SoundId = 609189496 })
		end
		table.insert(Objects.Entities, Object)
	elseif Name == "Figure" or Name == "FigureRig" or Name == "FigureRagdoll" then
		for _, Part in Object:GetDescendants() do
			if Part:IsA("BasePart") then
				Part.CanTouch = false
			end
		end
		if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, "Figure") then Functions.AddESP({ Object = Object, Text = "Figure", Color = Options.EntityESPColor.Value }, true) end
		table.insert(Objects.Entities, Object)
		if Toggles.RemoveFigure.Value and Functions.CheckCompatability({"isnetworkowner"}) then
			if Floor == "Mines" then
				for _, Part in Object:GetDescendants() do
					if Part:IsA("BasePart") then
						task.spawn(function()
							if Abysall.Environment.isnetworkowner(Part) then
								Part.Position = Vector3.new(-49999, -49999, -49999)
							end
						end)
					end
				end
			elseif Floor == "OldHotel" or Floor == "Fools" then
				CurrentRooms.ChildAdded:Wait()
				for _, Part in Object:GetDescendants() do
					if Part:IsA("BasePart") then
						Part.CanCollide = false
						task.spawn(function()
							while Abysall.Environment.isnetworkowner(Part) do
								Part.Position = Vector3.new(math.random(-29999,29999), math.random(-29999,29999), math.random(-29999,29999))
								task.wait()
							end
						end)
					end
				end
			end
		end
	elseif (Name == "ThingToOpen" or Name == "MovingDoor") and (Floor == "Fools" or Floor == "OldHotel")
		or Name == "Wax_Door" and Floor == "Fools"
	then
		Object:SetAttribute("OriginalPosition", Object:GetPivot())
		local ToggleMap = { ThingToOpen = "RemoveBasementGate", MovingDoor = "RemovePaintingsDoor", Wax_Door = "RemoveSkeletonDoor" }
		if ToggleMap[Name] and Toggles[ToggleMap[Name]].Value then
			Object:PivotTo(CFrame.new(-10000, -10000, -10000))
		end
		table.insert(Objects.Obstructions, Object)
	elseif Name == "ElevatorBreaker" then
		if Toggles.AutoBreakerBox.Value and not Globals.BreakerBoxNotified then
			Functions.Notify({ Title = "Interact with the breaker box.", Body = "It will be automatically solved." })
			Globals.BreakerBoxNotified = true
		end
		Connections.BreakerConnection = Object:WaitForChild("SurfaceGui").Frame.Code:GetPropertyChangedSignal("Text"):Connect(function()
			if Toggles.AutoBreakerBox.Value then
				if not Globals.BreakerBoxStartNotified and (Floor == "Fools" or Floor == "OldHotel") then
					Functions.Notify({ Title = "Attempting to solve the breaker box.", Body = "Please wait." })
					Globals.BreakerBoxStartNotified = true
				end
				RemotesFolder.EBF:FireServer()
			end
			Globals.BreakerBoxInteracted = true
		end)
	elseif Name == "ElevatorCar" then
		local ElevConn = Object.DescendantAdded:Connect(function(Desc)
			if Toggles.AutoBreakerBox.Value and Desc.Name == "TouchInterest" and not Globals.BreakerBoxFinishedNotified then
				Functions.Notify({ Title = "Successfully solved the breaker box.", Body = "Try going to the elevator!" })
				Globals.BreakerBoxFinishedNotified = true
			end
		end)
		Object.Destroying:Once(function() ElevConn:Disconnect() end)
	elseif Object.ClassName == "ProximityPrompt" and not Object:GetAttribute("FakePrompt") then
		if Object:HasTag("DisableWhenEnabledOnClient") then Object:RemoveTag("DisableWhenEnabledOnClient") end

		Object:SetAttribute("HoldDuration_Old", Object.HoldDuration)
		Object:SetAttribute("RequiresLineOfSight_Old", Object.RequiresLineOfSight)
		Object:SetAttribute("MaxActivationDistance_Old", Object.MaxActivationDistance)

		if Toggles.InstantPrompts.Value    then Object.HoldDuration = 0 end
		if Toggles.PromptClip.Value        then Object.RequiresLineOfSight = false end
		Object.MaxActivationDistance = Object:GetAttribute("MaxActivationDistance_Old") * Options.PromptReachSlider.Value

		local LockPromptNames = { UnlockPrompt=true, SkullPrompt=true, LockPrompt=true, ThingToEnable=true, FusesPrompt=true }

		if Functions.CheckCompatability({"fireproximityprompt"}) and Floor ~= "OldHotel" and Floor ~= "Fools" then
			local IsLockPrompt = LockPromptNames[Object.Name] and Object.Parent.Name ~= "Handle" and Object.Parent.Name ~= "LockHolder"
				or (Object.Parent and Object.Parent:GetAttribute("Locked") == true)
				or (Object.Parent and Object.Parent.Parent and Object.Parent.Parent.Name == "Locker_Small_Locked" and Object.Name == "ActivateEventPrompt")

			if IsLockPrompt then
				local FakePrompt = Object:Clone()
				FakePrompt:SetAttribute("FakePrompt", true)
				task.wait()
				FakePrompt.Parent = Object.Parent

				FakePrompt:SetAttribute("HoldDuration_Old", Object:GetAttribute("HoldDuration_Old"))
				FakePrompt:SetAttribute("RequiresLineOfSight_Old", Object:GetAttribute("RequiresLineOfSight_Old"))
				FakePrompt:SetAttribute("MaxActivationDistance_Old", Object:GetAttribute("MaxActivationDistance_Old"))

				FakePrompt.HoldDuration = Object.HoldDuration
				FakePrompt.RequiresLineOfSight = Object.RequiresLineOfSight
				FakePrompt.MaxActivationDistance = Object.MaxActivationDistance

				if Toggles.InstantPrompts.Value    then FakePrompt.HoldDuration = 0 end
				if Toggles.PromptClip.Value        then FakePrompt.RequiresLineOfSight = false end
				FakePrompt.MaxActivationDistance = FakePrompt:GetAttribute("MaxActivationDistance_Old") * Options.PromptReachSlider.Value

				FakePrompts[FakePrompt] = Object
				pcall(function() Object.Parent = Globals.PromptContainer end)

				local FPEnabledConn = Object:GetPropertyChangedSignal("Enabled"):Connect(function()
					FakePrompt.Enabled = Object.Enabled
				end)
				Object:GetPropertyChangedSignal("ActionText"):Once(function()
					Object.Parent = FakePrompt.Parent
					FakePrompt:Destroy()
					FPEnabledConn:Disconnect()
				end)
				Object.Destroying:Once(function()
					FakePrompt:Destroy()
					FPEnabledConn:Disconnect()
				end)
				table.insert(Connections, FPEnabledConn)
				table.insert(Objects.Prompts, FakePrompt)

				FakePrompt.Enabled = false
				task.wait()
				FakePrompt.Enabled = Object.Enabled
			end
		end
		table.insert(Objects.Prompts, Object)
	elseif Name == "Padlock" then
		local PadlockConn = Services.RunService.Heartbeat:Connect(function()
			if Object.PrimaryPart then
				local Distance = LocalPlayer:DistanceFromCharacter(Object.PrimaryPart.Position)
				if Toggles.AutoUnlockPadlockToggle.Value then
					local Code = Functions.GetLibraryCode()
					if Code and tonumber(Code) and Distance < Options.AutoUnlockPadlockSlider.Value then
						RemotesFolder.PL:FireServer(Code)
					end
				end
				if Toggles.AutoLibraryGuessCode.Value and LatestRoom.Value == 50 then
					local Code = Functions.GetRandomCode()
					if Code then RemotesFolder.PL:FireServer(Code) end
				end
			end
		end)
		Object.Destroying:Once(function()
			PadlockConn:Disconnect()
		end)
	end
end

Connections.PromptAnimationFixer1 = Services.ProximityPromptService.PromptButtonHoldBegan:Connect(function(Object)
	if not Object:GetAttribute("FakePrompt") then return end
	local ToolNames = { "Lockpick","Shears","SkeletonKey","Key","GeneratorFuse","KeyElectrical","KeyBackdoor","KeyIron", "Multitool" }
	local AnimateToolNames = { "Lockpick","Shears","SkeletonKey","Key","KeyElectrical","KeyBackdoor","KeyIron", "Multitool" }
	local Tool
	for _, N in ToolNames do Tool = Character:FindFirstChild(N) if Tool then break end end

	local Prompt = Object
	local LockPromptNames = { UnlockPrompt=true, SkullPrompt=true, LockPrompt=true, ThingToEnable=true, FusesPrompt=true }
	local IsLockPrompt = LockPromptNames[Object.Name]
		or (Object.Parent and Object.Parent:GetAttribute("Locked") == true)
		or (Object.Parent and Object.Parent.Parent and Object.Parent.Parent.Name == "Locker_Small_Locked" and Object.Name == "ActivateEventPrompt")
	if IsLockPrompt then
		if Options.AutoInteractIgnoreList.Value["Locks"] then return end
		local KeyItems = { "Key","GeneratorFuse","KeyBackdoor","KeyElectrical","KeyIron","Lockpick","SkeletonKey","Shears","Multitool" }
		local OffhandKeyItems = { "Key","GeneratorFuse","KeyElectrical","KeyIron" }
		local HasKey = false
		for _, K in KeyItems do if Functions.HasItem(K, true) then HasKey = true break end end
		for _, K in OffhandKeyItems do if Functions.HasItem(K) then HasKey = true break end end
		if not HasKey then return end
	end

	if Prompt.Parent.Name == "CuttableVines" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Chest_Vine" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Cellar" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) then return end
	if Prompt.Parent.Name == "SkullLock" and not Functions.HasItem("SkeletonKey", true) then return end
	if Prompt.Parent.Name == "Lock1" and not Functions.HasItem("Lockpick", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Lock2" and not Functions.HasItem("Lockpick", true) and not Functions.HasItem("Multitool", true) then return end
	if Functions.HasItem("Shears", true) and IsLockPrompt and Prompt.Parent.Name ~= "CuttableVines" and Prompt.Parent.Name ~= "Chest_Vine" and Prompt.Parent.Name ~= "Cellar" then return end
	
	if Tool and table.find(AnimateToolNames, Tool.Name) and Globals.UseAnimation then
		Globals.UseAnimationBreak:Stop()
		Globals.UseAnimation:Stop()
		Globals.UseAnimation:Play()
		if Tool.Name == "Shears" then Tool:WaitForChild("Handle"):WaitForChild("sound_prompt"):Play() end
	end
end)

Globals.ObjectQueue = {}
local AllowedInstances = {
	Lava=true, GoldPile=true, KeyObtain=true, Drakobloxxer=true, FuseObtain=true,
	MinesGenerator=true, JeffTheKiller=true, Snare=true, FakeDoor=true, DoorFake=true, SideroomSpace=true,
	ChestBox=true, ChestBoxLocked=true, Chest_Vine=true, Locker_Small_Locked=true, Toolbox=true,
	Toolbox_Locked=true, Wardrobe=true, ["Wardrobe-FOOLS26"]=true, Toolshed=true, Toolshed_Small=true,
	Bed=true, MinesAnchor=true, Double_Bed=true, RetroWardrobe=true, Backdoor_Wardrobe=true,
	Rooms_Locker=true, Rooms_Locker_Fridge=true, Locker_Large=true, FigureRig=true, FigureRagdoll=true,
	TimerLever=true, Lever=true, Seek_Arm=true, ChandelierObstruction=true, ScaryWall=true, Ladder=true,
	CircularVent=true, Dumpster=true, SquareGrate=true, TriggerEventCollision=true, GrumbleRig=true,
	GiggleCeiling=true, MinesGateButton=true, ElectricalKeyObtain=true, LibraryHintPaper=true,
	WaterPump=true, CringlePresent=true, Wheel=true, PickupItem=true, LiveHintBook=true,
	LiveBreakerPolePickup=true, LeverForGate=true, GloomPile=true, SeekFloodline=true, Door=true,
	Green_Herb=true, Bridge=true, MouseHole=true, BananaPeel=true, NannerPeel=true, PowerupPad=true,
	IndustrialGate=true, CollisionFloor=true, ElevatorCar=true, Wax_Door=true, ThingToOpen=true,
	MovingDoor=true, StardustPickup=true, Hole=true, Groundskeeper=true, MandrakeLive=true,
	GardenGateButton=true, LotusPetalPickup=true, VineGuillotine=true, LiveEntityBramble=true, ArchivesFihTank=true,
	RiftSpawn=true, ElevatorBreaker=true, RunnerNodes=true, PathLights=true, DuckBoard=true,
	Padlock=true, EyestalkEndCutscene=true, MinecartRig=true, SeekMovingNewClone=true, Cellar=true, ArchivesPackageDeposit=true, StairwellScrapper=true,
	StairwellFireAlarm=true, ShoppingCart=true, Mirror=true, StairwellLockpickDoor=true, DepotHalloween=true
}

local PriorityInstances = { DoorFake = true, FakeDoor = true, Snare = true, BananaPeel = true, NannerPeel = true, SeekFloodline = true, ["Seek_Arm"] = true, ChandelierObstruction = true }

Functions.QueueObject = function(Object)
	if TimeShowerClone and Object:IsDescendantOf(TimeShowerClone) then
		return
	end
	local IsHidingSpot = typeof(Object.Name) == "string" and string.find(string.lower(Object.Name), "hidingspot")
	if not AllowedInstances[Object.Name] and not IsHidingSpot and Object.ClassName ~= "ProximityPrompt" and Object.Parent ~= CurrentRooms and not ItemNames[Object.Name] then
		return
	end
	if PriorityInstances[Object.Name] then
		if Object:GetAttribute("BHUB_Handled") then return end
		Object:SetAttribute("BHUB_Handled", true)
		task.spawn(function()
			local ok = pcall(Functions.HandleObject, Object)
			if not ok and Object and Object.Parent then
				Object:SetAttribute("BHUB_Handled", false)
			end
		end)
		return
	end
	table.insert(Globals.ObjectQueue, Object)
end

Globals.QueueDone = true
local QueueIndex = 1
Connections.QueueConnection = Services.RunService.RenderStepped:Connect(function()
	local Queue = Globals.ObjectQueue
	local Budget = 250
	while Budget > 0 and QueueIndex <= #Queue do
		local Object = Queue[QueueIndex]
		QueueIndex = QueueIndex + 1
		Budget = Budget - 1
		pcall(function() Functions.HandleObject(Object) end)
	end
	if QueueIndex > 5000 and QueueIndex > #Queue / 2 then
		local Compacted = {}
		for I = QueueIndex, #Queue do Compacted[#Compacted + 1] = Queue[I] end
		Globals.ObjectQueue = Compacted
		QueueIndex = 1
	end
end)

for _, Object in Services.Workspace:GetDescendants() do
	Functions.QueueObject(Object)
end

Connections.InstanceHandler = Services.Workspace.DescendantAdded:Connect(function(Object)
	Functions.QueueObject(Object)
end)

Connections.SeekLightHandler = Services.Workspace.DescendantAdded:Connect(function(Obj)
	if Obj.Name == "SeekGuidingLight" then
		task.defer(function() pcall(Functions.TrackSeekLight, Obj, false) end)
	end
end)

for _, Player in Services.Players:GetPlayers() do
	if Player ~= LocalPlayer then
		if Player.Character and Toggles.PlayerESPToggle.Value then
			Functions.AddESP({ Object = Player.Character, Text = Player.Name, Color = Options.PlayerESPColor.Value })
		end
		local CharConn = Player.CharacterAdded:Connect(function(NewCharacter)
			if Toggles.PlayerESPToggle.Value then
				Functions.AddESP({ Object = NewCharacter, Text = Player.Name, Color = Options.PlayerESPColor.Value })
			end
		end)
		local DeadConn = Player:GetAttributeChangedSignal("Alive"):Connect(function()
			if Player:GetAttribute("Alive") ~= true and Player.Character then
				Functions.RemoveESP(Player.Character)
			end
		end)
		table.insert(Connections, CharConn)
		table.insert(Connections, DeadConn)
		Player.Destroying:Once(function()
			CharConn:Disconnect()
			DeadConn:Disconnect()
		end)
	end
end

Connections.PlayerHandler = Services.Players.PlayerAdded:Connect(function(Player)
	if Player == LocalPlayer then return end
	if Player.Character and Toggles.PlayerESPToggle.Value then
		Functions.AddESP({ Object = Player.Character, Text = Player.Name, Color = Options.PlayerESPColor.Value })
	end
	local CharConn = Player.CharacterAdded:Connect(function(NewCharacter)
		if Toggles.PlayerESPToggle.Value then
			Functions.AddESP({ Object = NewCharacter, Text = Player.Name, Color = Options.PlayerESPColor.Value })
		end
	end)
	local DeadConn = Player:GetAttributeChangedSignal("Alive"):Connect(function()
		if Player:GetAttribute("Alive") ~= true and Player.Character then
			Functions.RemoveESP(Player.Character)
		end
	end)
	table.insert(Connections, CharConn)
	table.insert(Connections, DeadConn)
	Player.Destroying:Once(function()
		CharConn:Disconnect()
		DeadConn:Disconnect()
	end)
end)

local PromptsToFire = {}
local PromptCooldown = {}

Functions.FirePrompt      = Abysall.Environment.fireproximityprompt
Functions.ForceFirePrompt = Abysall.Environment.fireproximityprompt

if not Functions.FirePrompt then
	Functions.FirePrompt = function(Prompt)
		if not Prompt:IsA("ProximityPrompt") or PromptCooldown[Prompt] or table.find(PromptsToFire, Prompt) or not Camera then return end
		table.insert(PromptsToFire, Prompt)
	end
	Functions.ForceFirePrompt = Functions.FirePrompt

	task.spawn(function()
		while task.wait() do
			local Prompt = table.remove(PromptsToFire, 1)
			if not Prompt then continue end
			PromptCooldown[Prompt] = true

			local OldDist   = Prompt.MaxActivationDistance
			local OldEnable = Prompt.Enabled
			local OldParent = Prompt.Parent
			local OldHold   = Prompt.HoldDuration
			local OldLOS    = Prompt.RequiresLineOfSight

			Prompt.MaxActivationDistance = 99999
			Prompt.Enabled = true
			Prompt.HoldDuration = 0
			Prompt.RequiresLineOfSight = false

			local TempPart = Instance.new("Part")
			TempPart.Parent = Services.Workspace
			TempPart.CanCollide = false TempPart.CanQuery = false TempPart.CanTouch = false
			TempPart.Anchored = true TempPart.Transparency = 1
			TempPart.Size = Vector3.new(0.001, 0.001, 0.001)
			TempPart.Position = Camera.CFrame:ToWorldSpace(CFrame.new(0, 0, -0.1)).Position

			if not Prompt or not OldParent then
				TempPart:Destroy()
				PromptCooldown[Prompt] = nil
				continue
			end

			pcall(function() Prompt.Parent = TempPart end)

			local Shown, Fired = false, false

			local ShownConn = Services.ProximityPromptService.PromptShown:Connect(function(P)
				if P == Prompt then Shown = true end
			end)
			local FiredConn = Prompt.Triggered:Connect(function() Fired = true end)

			local T1 = 0
			while not Shown and T1 < 5 do T1 += 1 task.wait() end

			local T2 = 0
			while not Fired and T2 < 5 do
				Prompt:InputHoldBegin()
				Prompt:InputHoldEnd()
				T2 += 1 task.wait()
			end

			Prompt.MaxActivationDistance = OldDist
			Prompt.Enabled = OldEnable
			Prompt.HoldDuration = OldHold
			Prompt.RequiresLineOfSight = OldLOS
			pcall(function() Prompt.Parent = OldParent end)
			task.wait()
			PromptCooldown[Prompt] = nil
			TempPart:Destroy()
			ShownConn:Disconnect()
			FiredConn:Disconnect()
		end
	end)
end

local AutoInteractBlacklist = {
	HidePrompt=true, RiftPrompt=true, StarRiftPrompt=true, InteractPrompt=true, ClimbPrompt=true,
	DonatePrompt=true, DialoguePrompt=true, RevivePrompt=true, EnterPrompt=true, AnimatePrompt=true,
	ToolEventPrompt=true, Prompt=true, PropPrompt=true
}

local TriggerDebounce = false

local function GetHidingSpotModel(Prompt)
	if not Prompt or not Prompt.Parent then return false end
	local Model = Prompt.Parent
	while Model and not Model:IsA("Model") do
		Model = Model.Parent
	end
	if not Model then return nil end

	local Name = string.lower(Model.Name)
	if not string.find(Name, "hidingspot") and not string.find(Name, "hiding_spot") then
		return nil
	end
	return Model
end

local function HasHidePrompt(Model)
	return Model and (Model:FindFirstChild("HidePrompt") or Model:FindFirstChild("HidingPrompt")) ~= nil
end

local function IsHidingSpotPrompt(Prompt)
	if not Prompt or not Prompt.Parent then return false end
	if Prompt.Name ~= "HidePrompt" and Prompt.Name ~= "HidingPrompt" then return false end
	return HasHidePrompt(GetHidingSpotModel(Prompt))
end

Functions.TriggerPrompt = function(Prompt)
	if not Prompt or not Prompt.Parent then return end
	if not Character or not Character.Parent then return end
	if Character:GetAttribute("Hiding") == true then return end
	local HidingSpot = GetHidingSpotModel(Prompt)
	if HidingSpot and Prompt.Name ~= "InteractPrompt" then return end
	local IsHidingSpotInteractPrompt = HidingSpot and Prompt.Name == "InteractPrompt"
	if AutoInteractBlacklist[Prompt.Name] and not IsHidingSpotPrompt(Prompt) and not IsHidingSpotInteractPrompt then return end
	if (Prompt.Name == "HidePrompt" or Prompt.Name == "HidingPrompt") and not IsHidingSpotPrompt(Prompt) then return end
	if (Prompt.Name == "HidePrompt" or Prompt.Name == "HidingPrompt" or IsHidingSpotPrompt(Prompt)) then
		if not Toggles.AutoClosetToggle.Value then return end
		local Entity = Functions.GetNearestEntity(true, Options.AutoClosetEntityList.Value)
		if not Entity then return end
		local EntityDistance = LocalPlayer:DistanceFromCharacter(Entity.PrimaryPart.Position)
		if EntityDistance > (EntityDistances[Entity.Name] or 150) then return end
	end
	if TriggerDebounce then return end

	local ParentItem = Functions.HasItem(Prompt.Parent.Name)
	if ParentItem and ParentItem:GetAttribute("Durability") and ParentItem:GetAttribute("DurabilityMax")
		and ParentItem:GetAttribute("Durability") >= ParentItem:GetAttribute("DurabilityMax")
	then return end

	local LockPromptNames = { UnlockPrompt=true, SkullPrompt=true, LockPrompt=true, ThingToEnable=true, FusesPrompt=true }
	local IsLockPrompt = LockPromptNames[Prompt.Name]
		or (Prompt.Parent and Prompt.Parent:GetAttribute("Locked") == true)
		or (Prompt.Parent and Prompt.Parent.Parent and Prompt.Parent.Parent.Name == "Locker_Small_Locked" and Prompt.Name == "ActivateEventPrompt")

	if IsLockPrompt then
		if Options.AutoInteractIgnoreList.Value["Locks"] then return end
		local KeyItems = { "Key","GeneratorFuse","KeyBackdoor","KeyElectrical","KeyIron","Lockpick","SkeletonKey","Shears","Multitool" }
		local OffhandKeyItems = { "Key","GeneratorFuse","KeyElectrical","KeyIron" }
		local HasKey = false
		for _, K in KeyItems do if Functions.HasItem(K, true) then HasKey = true break end end
		for _, K in OffhandKeyItems do if Functions.HasItem(K) then HasKey = true break end end
		if not HasKey then return end
	end

	if Prompt.Parent.Name == "CuttableVines" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Chest_Vine" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Cellar" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) then return end
	if Prompt.Parent.Name == "SkullLock" and not Functions.HasItem("SkeletonKey", true) then return end
	if Prompt.Parent.Name == "Lock1" and not Functions.HasItem("Lockpick", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Lock2" and not Functions.HasItem("Lockpick", true) and not Functions.HasItem("Multitool", true) then return end
	if Functions.HasItem("Shears", true) and IsLockPrompt and Prompt.Parent.Name ~= "CuttableVines" and Prompt.Parent.Name ~= "Chest_Vine" and Prompt.Parent.Name ~= "Cellar" then return end

	if Prompt.Parent.Name == "GlitchCube" and Options.AutoInteractIgnoreList.Value["Glitch Fragments"] then return end

	if (Prompt.Parent.Name == "KeyObtain" and (Functions.HasItem("Key") or Functions.HasItem("KeyBackdoor")))
		or (Prompt.Parent.Name == "ElectricalKeyObtain" and Functions.HasItem("KeyElectrical"))
	then return end

	if Prompt:IsDescendantOf(Drops) and Options.AutoInteractIgnoreList.Value["Dropped Items"] then return end
	if Prompt.Parent.Name == "TrackLever" then return end
	if Prompt.Name == "ActivateEventPrompt" and (Prompt.ActionText == "Close"
		or Prompt.Parent.Name == "ElevatorBreaker"
		or (Prompt.Parent.Parent and Prompt.Parent.Parent.Name == "IndustrialGate"))
	then return end
	if Prompt.Name == "ActivateEventPrompt" and (Prompt.Parent.Name == "Padlock" or Prompt.Parent.Name == "MinesAnchor") then return end
	if Prompt.Parent.Name == "LeverForGate" and Prompt:GetAttribute("Interactions") then return end
	if Prompt.Parent.Parent and (Prompt.Parent.Parent.Name == "DoorFake" or Prompt.Parent.Parent.Name == "FakeDoor") then return end
	if Prompt.Parent:GetAttribute("JeffShop") and Options.AutoInteractIgnoreList.Value["Jeff Items"] then return end
	if Prompt:GetAttribute("AutoInteractIgnore") then return end
	if Prompt.Name == "PushPrompt" and Options.AutoInteractIgnoreList.Value["Minecarts"] then return end
	if (Prompt.Parent.Name == "GoldPile" or Prompt.Parent.Name == "StardustPickup") and Options.AutoInteractIgnoreList.Value["Currency"] then return end

	if Prompt.Parent.Name == "Bandage" then
		local BPack = Functions.HasItem("BandagePack")
		if Humanoid.Health >= Humanoid.MaxHealth and not BPack then return end
		if BPack and BPack:GetAttribute("Durability") >= BPack:GetAttribute("DurabilityMax") then return end
	end

	if Prompt.Parent.Name == "Battery" then
		local Tool = Character:FindFirstChildOfClass("Tool")
		local BPack = Functions.HasItem("BatteryPack")
		if not Tool and not BPack then return end
		if Tool and Tool:GetAttribute("LightSource") then
			if Tool:GetAttribute("Durability") and Tool:GetAttribute("DurabilityMax")
				and Tool:GetAttribute("Durability") > Tool:GetAttribute("DurabilityMax")
			then return end
		elseif not BPack then
			return
		end
		if BPack and BPack:GetAttribute("Durability") >= BPack:GetAttribute("DurabilityMax") then return end
	end

	if Prompt.Name == "HerbPrompt" then
		local Effects = Globals.MainUI.MainFrame.Healthbar:FindFirstChild("Effects")
		if Effects and Effects.HerbGreenEffect.Visible then return end
	end

	if (Prompt.Parent.Name == "LibraryHintPaper" or Prompt.Parent.Name == "PickupItem") and (Functions.HasItem("LibraryHintPaper") or Functions.HasItem("LibraryHintPaperHard")) then return end
	if Prompt.Parent.Name == "AlarmClock" and Functions.HasItem("AlarmClock") then return end
	if Prompt.Parent.Name == "KeyObtainFake" or Prompt.Parent.Name == "TithingPlate" then return end
	if Prompt.Parent.Name == "StarBottle" then return end
    -- archives
	if Prompt.parent.Name == "ArchivesStorageBox" then return end
	if Prompt.Parent.Name == "Briefcase" then return end
	if Prompt.Name == "SinkPrompt" or Prompt.Parent.Name == "Faucet" then return end
	if Prompt.Parent.Name == "PaperPlanePickup" or Prompt.Parent.Name == "PaperPlane" then return end
	if Prompt.Name == "ManualOpenPrompt" or Prompt.Name == "EntryPrompt" then return end
	if Prompt.Parent.Parent.Name == "ArchivesLargePrinter" then return end
	if Prompt.Name == "TrashcanPrompt" then return end
	if Prompt.Parent.Name == "Keyboard" then return end
	if Prompt.Name == "CartPrompt" or Prompt.Parent.Parent.Name == "ArchivesOfficeChair" then return end
	if Prompt.Parent.Name == "ArchivesTerminal" then return end
	if Prompt.Name == "VendorPrompt" then return end
    if Prompt.Parent.Name == "SeatPart" or Prompt.Name == "SeatPrompt" then return end


	-- Stairwell
	if Prompt.Parent.Parent.Parent.Parent.Name == "CandyVault" then return end
	if Prompt.Parent.Name == "StairwellScrapper" then return end
	if Prompt.Name == "PortraitDupePrompt" or Prompt.Parent.Name == "MirrorTool" then return end
	if Prompt.Name == "LaptopPrompt" or Prompt.Parent.Name == "SecretLaptop" then return end
	if Prompt.Parent.Name == "StairwellFireAlarm" or Prompt.Parent.Parent.Name == "StairwellFireAlarm" then return end
	if Prompt.Parent.name == "CobblerFriendly" then return end
	if Prompt.Parent.Name == "StairwellTerminal" then return end
	if Prompt.Parent.Parent.Name == "MeldChord" then return end

	Functions.FirePrompt(Prompt)
	TriggerDebounce = true
	if Floor == "OldHotel" then task.wait() end
	TriggerDebounce = false
end

Globals.LastAutoInteractFire = tick()
Connections.AutoInteract = Services.RunService.Heartbeat:Connect(function()
	local Active = Toggles.AutoInteractToggle.Value or Options.AutoInteractKeybind:GetState()
    if not Active then return end
    if tick() - Globals.LastAutoInteractFire < 1/60 then return end

	for _, Prompt in Objects.Prompts do
        if Prompt:GetAttribute("ParentRoom") and tonumber(Prompt:GetAttribute("ParentRoom")) ~= tonumber(LocalPlayer:GetAttribute("CurrentRoom")) then continue end

		if Prompt.Parent and (Prompt.Parent:IsA("BasePart") or Prompt.Parent:IsA("Model")) then
			local Distance
			if Prompt.Parent:IsA("BasePart") then
				Distance = LocalPlayer:DistanceFromCharacter(Prompt.Parent.Position)
			else
				Distance = LocalPlayer:DistanceFromCharacter(Prompt.Parent:GetPivot().Position)
			end
			if Distance <= Prompt.MaxActivationDistance and Prompt.Enabled or Distance <= Prompt.MaxActivationDistance and Prompt.Name == "LongPushPrompt" or Distance <= Prompt.MaxActivationDistance and Prompt.Name == "BigPropPrompt" then
				task.spawn(Functions.TriggerPrompt, Prompt)
			end
		end
	end
    Globals.LastAutoInteractFire = tick()
end)

Globals.LastAutoDoorFire = tick()
Connections.AutoDoors = Services.RunService.Heartbeat:Connect(function()
	if not (Toggles.AutoDoorsToggle and Toggles.AutoDoorsToggle.Value) then return end
	if not Character or not Character.Parent then return end
	if tick() - Globals.LastAutoDoorFire < 0.15 then return end
	Globals.LastAutoDoorFire = tick()
	local Rooms = Services.Workspace:FindFirstChild("CurrentRooms")
	if not Rooms then return end
	for _, Room in Rooms:GetChildren() do
		local Door = Room:FindFirstChild("Door")
		if Door then
			local Prompt = Door:FindFirstChild("ManualOpenPrompt")
			local Hinge = Door:FindFirstChild("Hinge")
			local HingePos = nil
			pcall(function() HingePos = Hinge and Hinge.Position or (Door:FindFirstChild("Door") and Door.Door.Position) end)
			if Prompt and Prompt.Enabled and HingePos and LocalPlayer:DistanceFromCharacter(HingePos) <= 14 then
				Functions.FirePrompt(Prompt)
			end
		end
	end
end)

Connections.InfiniteItemsHandler = Services.ProximityPromptService.PromptTriggered:Connect(function(Object)
	if not Object:GetAttribute("FakePrompt") then return end

	local ToolNames = { "Lockpick","Shears","SkeletonKey","Key","GeneratorFuse","KeyElectrical","KeyBackdoor","KeyIron", "Multitool" }
	local AnimateToolNames = { "Lockpick","Shears","SkeletonKey","Key","KeyElectrical","KeyBackdoor","KeyIron", "Multitool" }
	local Tool
	for _, N in ToolNames do Tool = Character:FindFirstChild(N) if Tool then break end end

	local Prompt = Object
	local LockPromptNames = { UnlockPrompt=true, SkullPrompt=true, LockPrompt=true, ThingToEnable=true, FusesPrompt=true }
	local IsLockPrompt = LockPromptNames[Object.Name]
		or (Object.Parent and Object.Parent:GetAttribute("Locked") == true)
		or (Object.Parent and Object.Parent.Parent and Object.Parent.Parent.Name == "Locker_Small_Locked" and Object.Name == "ActivateEventPrompt")
	if IsLockPrompt then
		if Options.AutoInteractIgnoreList.Value["Locks"] then return end
		local KeyItems = { "Key","GeneratorFuse","KeyBackdoor","KeyElectrical","KeyIron","Lockpick","SkeletonKey","Shears","Multitool" }
		local OffhandKeyItems = { "Key","GeneratorFuse","KeyElectrical","KeyIron" }
		local HasKey = false
		for _, K in KeyItems do if Functions.HasItem(K, true) then HasKey = true break end end
		for _, K in OffhandKeyItems do if Functions.HasItem(K) then HasKey = true break end end
		if not HasKey then return end
	end

	if Prompt.Parent.Name == "CuttableVines" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Chest_Vine" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Cellar" and not Functions.HasItem("Shears", true) and not Functions.HasItem("Multitool", true) then return end
	if Prompt.Parent.Name == "SkullLock" and not Functions.HasItem("SkeletonKey", true) then return end
	if Prompt.Parent.Name == "Lock1" and not Functions.HasItem("Lockpick", true) and not Functions.HasItem("Multitool", true) or Prompt.Parent.Name == "Lock2" and not Functions.HasItem("Lockpick", true) and not Functions.HasItem("Multitool", true) then return end
	if Functions.HasItem("Shears", true) and IsLockPrompt and Prompt.Parent.Name ~= "CuttableVines" and Prompt.Parent.Name ~= "Chest_Vine" and Prompt.Parent.Name ~= "Cellar" then return end

	if Tool and table.find(AnimateToolNames, Tool.Name) and Globals.UseAnimation and Globals.UseAnimationBreak then
		Globals.UseAnimation:Stop()
		Globals.UseAnimationBreak:Stop()
		Globals.UseAnimationBreak:Play()
		if Tool.Name == "Shears" then Tool:WaitForChild("Handle"):WaitForChild("sound_prompt"):Play() end
	end

	local AnyTool = Character:FindFirstChildOfClass("Tool")
	local ToolData = AnyTool and ItemNames[AnyTool.Name]
	if AnyTool and ToolData and Toggles.InfiniteItemsToggle.Value and Options.InfiniteItemsList.Value[ToolData] then
		Drops.ChildAdded:Once(function(NewTool)
			local Prompt = NewTool:FindFirstChild("ModulePrompt")
			local RealPrompt = FakePrompts[Object]
			Functions.FirePrompt(Prompt)
			Functions.FirePrompt(RealPrompt)
		end)
		Character.ChildAdded:Once(function(NewTool)
			if NewTool.Name == "Shears" then NewTool:WaitForChild("Handle"):WaitForChild("sound_promptend"):Play() end
		end)
		RemotesFolder.DropItem:FireServer(AnyTool)
	else
		local RealPrompt = FakePrompts[Object]
		Functions.FirePrompt(RealPrompt)
	end
end)

Connections.FloorReplicatedHandler = FloorReplicated.DescendantAdded:Connect(function(Object)
	if Object.Name == "GlitchScreech" then
		Modules.GlitchScreech = Object
		if Toggles.RemoveScreech.Value then Object.Name = "GlitchScreech_Disabled" end
	end
	if Object.Name:find("Jumpscare") and Object:IsA("ModuleScript")
		and not Object.Name:find("Eyestalk") and not Object.Name:find("Groundskeeper") and not Object.Name:find("Monument")
	then
		Object:SetAttribute("OriginalName", Object.Name)
		if Toggles.DisableEntityJumpscares.Value then Object.Name = Object.Name .. "_Disabled" end
		table.insert(Objects.JumpscareModules, Object)
	end
end)

if FloorReplicated:FindFirstChild("DigitalTimer") then
	Connections.HasteTimerConnection = FloorReplicated.DigitalTimer:GetPropertyChangedSignal("Value"):Connect(function()
		if Toggles.NotifyHasteTime.Value then Functions.Caption(Functions.GetHasteTime(), true) end
	end)
end

Connections.FogHandler = Services.Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
	if Services.Lighting.FogEnd ~= 10000000 then
		Globals.OldFog = Services.Lighting.FogEnd
	end
	if Toggles.RemoveCameraFog.Value then
		Services.Lighting.FogEnd = 10000000
	end
end)

Connections.FogHandler2 = Services.Lighting.DescendantAdded:Connect(function(Object)
	if not Object:IsA("Atmosphere") then return end
	Object:SetAttribute("Density_Old", Object.Density)
	if Toggles.RemoveCameraFog.Value then Object.Density = 0 end

	local AtmoConn2 = Object:GetPropertyChangedSignal("Density"):Connect(function()
		if Object.Density ~= 0 then Object:SetAttribute("Density_Old", Object.Density) end
		if Toggles.RemoveCameraFog.Value then Object.Density = 0 end
	end)
	Object.Destroying:Once(function() AtmoConn2:Disconnect() end)
	table.insert(Connections, AtmoConn2)
	table.insert(Globals.FogInstances, Object)
end)

local RusherAliases = { Rush=true, Bash=true, Scribbles=true, DronesStampede=true, Ambush=true, Eyes=true, Lookman=true, Blitz=true, ["A-60"]=true, ["A-120"]=true, AR0xMBUSH=true, ["RNIUSHCG=="]=true, ["Custom Entity"]=true }

local function HandleEntitySpawn(Entity)
	if not Entity or typeof(Entity) ~= "Instance" then return end

	local Model = Entity
	if Entity:IsA("Humanoid") then
		Model = Entity.Parent
	end
	if not Model or not Model:IsA("Model") then return end

	local EntityData = Entities[Model.Name]
	if not EntityData then return end
	if Model:GetAttribute("Abysall_EntityHandled") then return end
	Model:SetAttribute("Abysall_EntityHandled", true)

	while not Model.PrimaryPart do
		for _, Child in Model:GetChildren() do
			if Child:IsA("BasePart") then Model.PrimaryPart = Child end
		end
		if not Model.PrimaryPart then task.wait() end
	end
	task.wait(0.1)

	if not Model.PrimaryPart or LocalPlayer:DistanceFromCharacter(Model.PrimaryPart.Position) >= 10000 then return end

	local Alias = EntityData.Alias
	local RealAlias = Alias
	if ListAllows(Options.EntityList.Value, Alias) and Toggles.NotifyEntities.Value then
		local NotifyTitle = EntityData.NotifyMessage.Title
		local NotifyBody  = EntityData.NotifyMessage.Body
		local NotifyImage = EntityIcons[Model.Name]

		if Model.Name == "RushMoving" and Model.PrimaryPart.Name ~= "RushNew" then
			NotifyTitle = NotifyTitle:gsub("Rush", Model.PrimaryPart.Name)
			NotifyImage = Model.PrimaryPart:WaitForChild("Attachment").ParticleEmitter.Texture
			Alias = Model.PrimaryPart.Name
		end

		Functions.Notify({ Title = NotifyTitle, Body = NotifyBody, Image = NotifyImage, Time = Toggles.NotifyKeepNotifications.Value and Model or nil, SoundId = 609189496 })

		if Toggles.EntityChatToggle.Value then
			Functions.SendChat(Alias .. " " .. Options.EntityChatMessage.Value)
		end
	end

	if Model.Name ~= "GloombatSwarm" then
		if Toggles.EntityESPToggle.Value and ListAllows(Options.EntityESPOptions.Value, RealAlias) then
			if Model.Name == "MonumentEntity" then
				Functions.AddESP({ Object = Model.Top, Text = Alias, Color = Options.EntityESPColor.Value })
			else
				Functions.AddESP({ Object = Model, Text = Alias, Color = Options.EntityESPColor.Value })
			end
		end
		table.insert(Objects.Entities, Model)
	end

	if RusherAliases[EntityData.Alias] then
		Instance.new("Humanoid", Model).Name = "HighlightHumanoid"
		local Root = Model.PrimaryPart
		if Root then Root.Transparency = 0.999 Root.Material = Enum.Material.Plastic end
	end

	if Model.Name == "Lookman" then
		CurrentRooms.ChildAdded:Wait()
		task.wait(10)
		Model:Destroy()
	end
end

Connections.EntityHandler = Services.Workspace.ChildAdded:Connect(HandleEntitySpawn)
Connections.EntityDescendantHandler = Services.Workspace.DescendantAdded:Connect(function(Descendant)
	local EntityModel = Descendant:IsA("Humanoid") and Descendant.Parent or Descendant
	if EntityModel and EntityModel:IsA("Model") and Entities[EntityModel.Name] then
		task.defer(function()
			HandleEntitySpawn(Descendant)
		end)
	end
end)

local LastClean = tick()
Connections.Cleaner = Services.RunService.Heartbeat:Connect(function()
	if tick() - LastClean <= 0.5 then return end
	LastClean = tick()

	for ArrayName, Array in Objects do
		local I = #Array
		while I >= 1 do
			local Object = Array[I]
			if Object == nil or not Object:IsDescendantOf(Services.Workspace) then
				table.remove(Array, I)
				local Conn = ESPConnections[Object]
				if Conn then
					Conn:Disconnect()
					ESPConnections[Object] = nil
					local Pos = table.find(Connections, Conn)
					if Pos then table.remove(Connections, Pos) end
				end
			end
			I -= 1
		end
	end
end)

local LastPromptFix = tick()
Connections.PromptFixer = Services.RunService.Heartbeat:Connect(function()
	if tick() - LastPromptFix <= 0.5 then return end
	LastPromptFix = tick()
	for _, Prompt in Objects.Prompts do
		if Prompt:HasTag("DisableWhenEnabledOnClient") then
			Prompt:RemoveTag("DisableWhenEnabledOnClient")
		end
	end
end)

if LocalPlayer.Character then
	task.spawn(function()
		local okHC, errHC = xpcall(function() Functions.HandleCharacter(LocalPlayer.Character) end, function(e) return tostring(e) end)
		if not okHC then warn("[BHUB] HandleCharacter error: " .. tostring(errHC)) end
	end)
end

LocalPlayer.CharacterAdded:Connect(function(NewCharacter)
	if Connections.MainHandler then
		Connections.MainHandler:Disconnect()
		Connections.MainHandler = nil
	end
	task.wait(0.5)
	local okHC, errHC = xpcall(function() Functions.HandleCharacter(NewCharacter) end, function(e) return tostring(e) end)
	if not okHC then warn("[BHUB] HandleCharacter error on respawn: " .. tostring(errHC)) end
end)

Library:OnUnload(function()
	StopTimeShower(true)
	for Key, Connection in Connections do
		if type(Key) == "string" then
			pcall(function() Connection:Disconnect() end)
		else
			pcall(function() Key:Disconnect() end)
			pcall(function() Connection:Disconnect() end)
		end
	end

	for _, Object in Objects.Entities do
		if Object.Name == "Snare" or Object.Name == "GiggleCeiling" then
			local Hitbox = Object:FindFirstChild("Hitbox")
			if Hitbox then Hitbox.CanTouch = true end
		end
		if Object.Name == "GloomPile" then
			for _, Part in Object:GetDescendants() do
				if Part:IsA("BasePart") then Part.CanTouch = true end
			end
		end
		if Object.Name == "FakeDoor" or Object.Name == "DoorFake" then
			local Hidden = Object:FindFirstChild("Hidden")
			if Hidden then Hidden.CanTouch = true end
			local Lock = Object:FindFirstChild("Lock")
			if Lock and Lock:FindFirstChild("UnlockPrompt") then Lock.UnlockPrompt.Enabled = true end
		end
		if Object.Name == "SideroomSpace" then
			local Coll = Object:FindFirstChild("Collision")
			if Coll then Coll.CanCollide = false Coll.CanTouch = true end
		end
	end

	for _, Object in Objects.SeekBridges do Object:Destroy() end

	for _, Fog in Globals.FogInstances do
		Fog.Density = Fog:GetAttribute("Density_Old")
	end
	Services.Lighting.FogEnd = Globals.OldFog

	local Vignette = Globals.MainUI:FindFirstChild("HideVignette") or Globals.MainUI.MainFrame:FindFirstChild("HideVignette")
	if Vignette then Vignette.Image = "rbxassetid://6100076320" end

	local ModuleRestores = {
		Screech = "Screech", Glitch = "Glitch", Shade = "Shade",
		SpiderJumpscare = "SpiderJumpscare", A90 = "A90", Dread = "Dread", Void = "Void"
	}
	for Key, OriginalName in ModuleRestores do
		if Modules[Key] then Modules[Key].Name = OriginalName end
	end

	FakeEvents.Screech:Destroy()
	FakeEvents.Screech_Real = FakeEvents.Screech_Real or BHUB_FindRemote("Screech")
	if FakeEvents.Screech_Real then FakeEvents.Screech_Real.Parent = RemotesFolder end
	FakeEvents.Shade:Destroy()
	FakeEvents.Shade_Real = FakeEvents.Shade_Real or BHUB_FindRemote("ShadeResult")
	if FakeEvents.Shade_Real then FakeEvents.Shade_Real.Parent = RemotesFolder end

	if FakeEvents.A90_Real then
		FakeEvents.A90:Destroy()
		FakeEvents.A90_Real = FakeEvents.A90_Real or BHUB_FindRemote("A90")
		if FakeEvents.A90_Real then FakeEvents.A90_Real.Parent = RemotesFolder end
	end
	if FakeEvents.Surge_Real then
		FakeEvents.Surge:Destroy()
		FakeEvents.Surge_Real = FakeEvents.Surge_Real or BHUB_FindRemote("SurgeRemote")
		if FakeEvents.Surge_Real then FakeEvents.Surge_Real.Parent = RemotesFolder end
	end

	Globals.SeekNodesFolder:Destroy()
	Globals.RoomsNodesFolder:Destroy()
	Globals.ManipulateBody:Destroy()

	local OldAmbient = CurrentRooms:FindFirstChild(tostring(LocalPlayer:GetAttribute("CurrentRoom"))):GetAttribute("Ambient")
	Services.TweenService:Create(Services.Lighting, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), { Ambient = OldAmbient }):Play()

	for _, Prompt in Objects.Prompts do
		if FakePrompts[Prompt] then
			FakePrompts[Prompt].Parent = Prompt.Parent
			Prompt:Destroy()
		end
		if Prompt.Parent then
			Prompt.HoldDuration = Prompt:GetAttribute("HoldDuration_Old") or Prompt.HoldDuration
			Prompt.RequiresLineOfSight = Prompt:GetAttribute("RequiresLineOfSight_Old") or Prompt.RequiresLineOfSight
			Prompt.MaxActivationDistance = Prompt:GetAttribute("MaxActivationDistance_Old") or Prompt.MaxActivationDistance
		end
	end

	Character:SetAttribute("CanJump",  OldJump)
	Character:SetAttribute("CanSlide", OldSlide)

	for _, Object in Services.Workspace:GetDescendants() do
		task.spawn(function() Functions.RemoveESP(Object) end)
	end

	Humanoid.WalkSpeed  = Functions.GetCurrentSpeed()
	Humanoid.JumpPower  = 5
	Humanoid.HipHeight  = 2.367

	local BaseY = 0.18
	Collision.Position          = RootPart.Position + Vector3.new(0, BaseY, 0)
	CollisionPart.Position      = RootPart.Position + Vector3.new(0, BaseY, 0)
	CollisionPartClone.Position = RootPart.Position + Vector3.new(0, BaseY, 0)

	if Collision:FindFirstChild("CollisionCrouch") then
		Collision.CollisionCrouch.Position = RootPart.Position + Vector3.new(0, -0.982, 0)
	end

	CollisionClone:Destroy()
	CollisionPartClone:Destroy()
	Abysall.ESPLibrary:Unload()

	if Main_Game then
		Main_Game.fovtarget   = 70
		Main_Game.spring.Speed = 8
		Main_Game.tooloffset   = Vector3.zero
	end

	if Globals.OriginalGetMoveVector then 
		local Controls = require(LocalPlayer.PlayerScripts.PlayerModule):GetControls()
		Controls.GetMoveVector = Globals.OriginalGetMoveVector
	end
	
	getgenv().Abysall = nil
	shared.Hastelepasta = false
end)




do
(function()

-- =====================================================
--  BHUB AUTO KNOB FARM + QUICK CONFIGS (v28)
-- =====================================================

local BHUB_BEST_CFG_JSON = [==[{"toggles":{"PromptClip":true,"BypassDrones":true,"InstantPrompts":true,"RemoveInteractingSounds":true,"RemoveCameraFog":true,"BypassWater":true,"AutoHotel":false,"RemoveSeekTrigger":false,"TransparentHidingSpotsToggle":false,"NotifyOxygen":true,"DisableAnticheat":true,"MeldRemover":false,"AutoLibraryGuessCode":true,"ShowSeekPathToggle":true,"UI_NoIntro":true,"LadderESPToggle":true,"RemoveA90":true,"CycleAchievements":false,"RoomsAutoWalkShowPathToggle":false,"BypassGloombatEggs":true,"VelocityManipulationToggle":false,"RemoveCutscenes":true,"SkipCutsenesHalloween":true,"AutoSteerMinecart":true,"AntiScribbles":true,"NoHaltDamage":true,"ESPRainbow":false,"SpeedBoostToggle":true,"InfiniteItemsToggle":false,"FlyToggle":false,"HidingSpotESPToggle":true,"DisableGlitchJumpscare":false,"CreakAggressionMeter":false,"Fullbright":true,"AutoHeartbeatMinigame":true,"PlayerESPToggle":true,"RemoveFootstepSounds":true,"AutoInteractToggle":false,"RoomsAutoWalkSpoofFootsteps":false,"BypassSeekObstructions":true,"AutoLibrary":false,"NotifyItemsToggle":true,"DisableEntityJumpscares":false,"NoSurgeDamage":true,"AutoClosetToggle":true,"TimeShower":true,"StairwellLandingSpam":false,"AutoUnlockPadlockToggle":true,"EnableCharacterSlide":false,"PositionSpoof":false,"BypassSeekingWall":true,"DoorESPToggle":true,"BypassJeff":true,"ThirdPersonToggle":false,"RoomsAutoWalkIgnoreA60":false,"NotifyEntities":true,"ChestESPToggle":true,"EntityESPToggle":true,"UI_HideOtherFloors":true,"NotifyHasteTime":true,"KillAllWithCart":false,"AutoDoorsToggle":true,"AutoBreakerRoom":false,"FOVToggle":true,"MiscESPToggle":true,"ForgetMeNotSolver":false,"BypassDronesStampede":true,"DisableFiredampEffect":false,"NotifyItemsShowDistance":true,"UI_HeadTag":true,"AntiClosetTrash":true,"DeleteStairwellCrusherExceptBasicWall":false,"NotifyLibraryCode":true,"RemoveHalt":true,"BypassDupe":true,"RemoveScreech":true,"SpectateEntityToggle":false,"BypassKillbricks":true,"AutoHotelIgnoreEntities":false,"RemoveSkeletonDoor":false,"InfiniteJumps":false,"RemoveDread":true,"ShowEntityPath":false,"DisableIdleKick":true,"RemoveBasementGate":false,"RemoveFogHalloween":true,"AmbientToggle":false,"BypassBanana":true,"AntiNoise":false,"InfCrucifix":false,"FlingCreak":false,"AutoJoinElevator":false,"BypassEyes":true,"ShowEyestalkPathToggle":false,"DroppedItemValue":false,"BypassLookman":true,"HonchoCorrectBoxESP":true,"SkipSeekHotel":false,"BypassGiggle":true,"RemoveFigure":false,"NoA90Damage":true,"CrouchSpoof":true,"EnableCharacterJump":true,"EnableDroppedItemsInterval":false,"BypassNoise":false,"AutoSolveAnchors":true,"RemoveSurge":true,"CurrencyESPToggle":true,"RemovePaintingsDoor":false,"ItemESPToggle":true,"DisableHideVignette":false,"ObjectiveESPToggle":true,"RemoveClosetDelay":false,"NotifyPlaySound":true,"OrbitDroppedItems":false,"DoorReachToggle":true,"AntiRansom":false,"ESPShowDistance":true,"AutoBreakerBox":true,"RemoveAcceleration":false,"EntityChatToggle":false,"DisableTimothyJumpscare":false,"RemoveJamminMusic":true,"ESPArrowsToggle":false,"AutoRevive":false,"NotifyKeepNotifications":false,"SkipSeekMines":false,"UI_LockGUI":true,"EnableDroppedItemsIntervalHalloween":false,"DisableStairwellCrusherCollision":false,"BypassVacuum":true,"FigureGodmode":false,"ThirdPersonWallCheck":false,"NoclipToggle":false,"BypassSnare":true,"NoScreechDamage":true,"RemoveCameraBobbing":true,"ViewmodelOffsetToggle":false,"DisableVoidJumpscare":false,"TpNextDoor":false,"RemoveCameraShake":true,"ESPTracersToggle":true,"RoomsAutoWalk":false,"BypassAlma":true,"KnobFarm":false},"options":{"ChestESPColor":{"b":0,"g":1,"_c":true,"r":1},"AutoSteerMinecartTurnDistance":30,"DroppedItemsIntervalHalloween":1,"EntityChatMessage":"spawned!","ObjectiveESPColor":{"b":0,"g":1,"_c":true,"r":0},"FlySpeed":59,"SpecateEntityMode":"Player to Entity","ThirdPersonOffsetZ":5,"DroppedItemsInterval":1,"ShoppingCartTarget":"JleJluk98","ThirdPersonOffsetX":1.5,"FlyKeybind":{"m":"Toggle","_kp":true,"v":"F"},"ShowEntityPathLineTransparency":0.15,"ESPArrowsRadius":250,"AutoInteractIgnoreList":{"Jeff Items":true,"Glitch Fragments":true,"Dropped Items":true},"ESPTextFont":"Highway","ESPFadeTime":0.25,"ViewmodelOffsetX":0,"NotifySoundVolume":1.5,"CurrencyESPColor":{"b":0,"g":1,"_c":true,"r":1},"AutoDoorsKeybind":{"m":"Toggle","_kp":true,"v":"J"},"FovToggle":{"m":"Toggle","_kp":true,"v":"O"},"ThirdPersonKeybind":{"m":"Toggle","_kp":true,"v":"T"},"ViewmodelOffsetY":0,"VelocityManipulationKeybind":{"m":"Toggle","_kp":true,"v":"V"},"ShowEntityPathNodeTransparency":0,"OrbitDroppedItemsSpeed":2,"AmbientColor":{"b":1,"g":1,"_c":true,"r":1},"EntityESPColor":{"b":0,"g":0,"_c":true,"r":1},"AutoClosetEntityList":[],"MenuKeybind":{"m":"Toggle","_kp":true,"v":"RightShift"},"AutoSteerMinecartDuckDistance":30,"OrbitDroppedItemsHeight":0.9,"ESPRoomRange":3,"AutoInteractKeybind":{"m":"Toggle","_kp":true,"v":"R"},"ESPRenderLimit":240,"ESPFillTransparency":0.75,"RoomsAutoWalkPathfindTimeout":1,"CycleAchievementsDelay":0.1,"SpeedBoostSlider":15,"ThirdPersonOffsetY":1,"ESPTracersOrigin":"Bottom","UI_BgIntensity":58,"FieldOfView":120,"ShowEyestalkPathColor":{"b":0,"g":1,"_c":true,"r":0},"EntityList":[],"EntityESPOptions":[],"RoomsAutoWalkShowPathColor":{"b":0,"g":1,"_c":true,"r":0},"ViewmodelOffsetZ":0,"ESPTracerThickness":0.75,"ESPTextSize":20,"UI_GuiScale":100,"HidingSpotESPColor":{"b":0,"g":0.6666666865348816,"_c":true,"r":1},"TransparentHidingSpotsSlider":0.5,"ShowSeekPathColor":{"b":0,"g":1,"_c":true,"r":0},"ESPOutlineTransparency":0,"NoclipKeybind":{"m":"Toggle","_kp":true,"v":"N"},"ESPTextTransparency":0,"MiscESPColor":{"b":1,"g":1,"_c":true,"r":1},"PlayerESPColor":{"b":1,"g":1,"_c":true,"r":1},"PromptReachSlider":1,"ShowEntityPathLineThickness":0.29,"AutoUnlockPadlockSlider":10,"UI_Language":"English","DoorESPColor":{"b":1,"g":0.7843137383460999,"_c":true,"r":0},"PositionSpoof":{"m":"Toggle","_kp":true,"v":"B"},"VelocityManipulationMode":"Velocity","AutoClosetKeybind":{"m":"Toggle","_kp":true,"v":"Q"},"ItemESPColor":{"b":1,"g":0,"_c":true,"r":0.6666666865348816},"InfiniteItemsList":[],"OrbitDroppedItemsDistance":5,"NotifyItemList":[],"LadderESPColor":{"b":0.27843138575553896,"g":0.26274511218070986,"_c":true,"r":0.0117647061124444},"ESPTextOutlineTransparency":0},"ui":{"my":-292,"mx":-676,"mys":1,"themeName":"WHITE","mxs":1,"hys":0.5,"hxs":1,"noIntro":true,"bgName":"new_yearPng3.jpg","hx":-178,"guiScale":1,"bgI":0.58,"locked":true,"hy":7,"lang":"EN","headTag":true}}]==]

local BHUB_IsLobby = (game.PlaceId == 6516141723)

-- ключи модификаторов вытащены из дампа лобби (CreateElevator.Modifiers)
local FARM_MODS = {
	Hotel = {
		{ "Lights Out", "LightsOut" }, { "Gone Fishing", "NoGuidingLight" }, { "Soundproofing", "NoKeySound" },
		{ "Dealt It", "FiredampMost" }, { "Jammin'", "Jammin" }, { "Injuries", "PlayerSlowHealth" },
		{ "Rush Hour", "RushMore" }, { "Battle Of Wits", "DupeMost" }, { "Think Faster", "ScreechFaster" },
		{ "Itchy", "TimothyMore" }, { "Seeing Double", "EyesTwice" }, { "Come Back Here", "FigureFaster" },
		{ "Destiny Still Arrives", "DreadMost" }, { "Bug Problem", "GloombatMore" },
	},
	Mines = {
		{ "Lights Out", "LightsOut" }, { "Gone Fishing", "NoGuidingLight" }, { "Soundproofing", "NoKeySound" },
		{ "Dealt It", "FiredampMost" }, { "Jammin'", "Jammin" }, { "Injuries", "PlayerSlowHealth" },
		{ "Rush Hour", "RushMore" }, { "Battle Of Wits", "DupeMost" }, { "Think Faster", "ScreechFaster" },
		{ "Four Eyes", "EyesFour" }, { "Come Back Here", "FigureFaster" },
		{ "Destiny Still Arrives", "DreadMost" }, { "Bug Problem", "GloombatMore" },
	},
}

local FARM_FLOORS = { "Hotel", "Mines" }

-- ---------- быстрые конфиги ----------

local function BHUB_ApplyConfigTable(cfg)
	if type(cfg) ~= "table" then return false end
	for k, v in pairs(cfg.toggles or {}) do
		pcall(function()
			local t = Toggles[k]
			if t and t.SetValue then t:SetValue(v == true) end
		end)
	end
	for k, v in pairs(cfg.options or {}) do
		pcall(function()
			local o = Options[k]
			if not o or not o.SetValue then return end
			if type(v) == "table" and v._c then
				o:SetValue(Color3.new(v.r or 1, v.g or 1, v.b or 1))
			elseif type(v) == "table" and v._kp then
				pcall(function() o:SetValue({ v.v, v.m }) end)
			else
				o:SetValue(v)
			end
		end)
	end
	return true
end

local function BHUB_ParseBestConfig()
	local ok, cfg = pcall(function() return Services.HttpService:JSONDecode(BHUB_BEST_CFG_JSON) end)
	if ok and type(cfg) == "table" then return cfg end
	return nil
end

Abysall.Interface.ApplyQuickConfig = function(name)
	local cfg = BHUB_ParseBestConfig()
	if not cfg then
		Functions.Notify({ Title = "BHUB CONFIG", Body = "Config parse error" })
		return false
	end
	BHUB_ApplyConfigTable(cfg)
	Functions.Notify({ Title = "BHUB CONFIG", Body = "Best Mobile & PC config applied!" })
	return true
end

-- ---------- фарм ----------

-- модификаторы фиксированные (FARM_MODS), пользовательский выбор не предусмотрен

local function BHUB_CreateElevatorWithMods(floor, mods)
	if not RemotesFolder then return false, "no remotes" end
	local remote = RemotesFolder:FindFirstChild("CreateElevator")
	if not remote then return false, "no CreateElevator" end
	local ok, err = pcall(function()
		remote:FireServer({
			FriendsOnly = true,
			Destination = floor,
			Mods = mods,
			MaxPlayers = "1",
		})
	end)
	return ok, err
end

local function BHUB_ApplyFarmConfig()
	local cfg = BHUB_ParseBestConfig()
	if cfg then BHUB_ApplyConfigTable(cfg) end
	-- обязательные перекрытия для авто-прохождения
	for _, name in ipairs({ "AutoInteractToggle", "AutoClosetToggle", "Fullbright", "InstantPrompts" }) do
		pcall(function()
			local t = Toggles[name]
			if t and t.SetValue then t:SetValue(true) end
		end)
	end
	-- ТП-боты ВЫКЛ: фарм ходит ногами своим мозгом
	for _, name in ipairs({ "AutoHotel", "AutoLibrary", "KnobFarm", "TpNextDoor", "AutoRooms", "RoomsAutoWalk", "NotifyEntities", "NotifyItems", "EntityChatMessage" }) do
		pcall(function()
			local t = Toggles[name]
			if t and t.SetValue then t:SetValue(false) end
		end)
	end
end

local function BHUB_ArmFarm(floor, mods)
	getgenv().BHUB_FARM = { active = true, floor = floor, mods = mods }
	pcall(function()
		local q = (type(queue_on_teleport) == "function" and queue_on_teleport)
			or (type(queueonteleport) == "function" and queueonteleport)
		if q then
			local modsJson = Services.HttpService:JSONEncode(mods)
			q(string.format(
				'getgenv().BHUB_FARM = { active = true, floor = %q, mods = game:GetService("HttpService"):JSONDecode(%q) }; loadstring(game:HttpGet("https://raw.githubusercontent.com/BALTIKAx13/BHUB-DOORS/main/Loader.luau"))()',
				floor, modsJson
			))
		end
	end)
end

function BHUB_StopFarm()
	getgenv().BHUB_FARM = nil
	pcall(function()
		if type(writefile) == "function" then
			pcall(function()
				if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("BHUB rework") then makefolder("BHUB rework") end
			end)
			writefile("BHUB rework/farm_stop.txt", "1")
		end
	end)
	Functions.Notify({ Title = "BHUB FARM", Body = "Auto farm stopped" })
end

-- ---------- фарм-бот v2: ходит НОГАМИ (без ТП), лутает, прячется, умирает на 15-й двери ----------

local BHUB_FARM_DIE_DOOR = 15
local BHUB_FARM_ENTITIES = {
	RushMoving = 130, AmbushMoving = 200, BashMoving = 170, DronesStampede = 130,
	A60 = 140, A120 = 110, GlitchRush = 120, GlitchAmbush = 200, BackdoorRush = 120,
	Scribbles = 120, BlitzMoving = 130,
}

local function farmAlive()
	local ok, v = pcall(function() return LocalPlayer:GetAttribute("Alive") end)
	return ok and v ~= false
end

local function farmHRP()
	local c = LocalPlayer.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end

local function farmHum()
	local c = LocalPlayer.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end

local function farmRooms()
	return Services.Workspace:FindFirstChild("CurrentRooms")
end

local function farmLatestRoom()
	local v = nil
	pcall(function()
		local gd = Services.ReplicatedStorage:FindFirstChild("GameData")
		local lr = gd and gd:FindFirstChild("LatestRoom")
		v = lr and lr.Value
	end)
	return tonumber(v) or 0
end

local function farmEntityNear()
	local hrp = farmHRP()
	if not hrp then return nil end
	local best, bd = nil, math.huge
	for _, ch in ipairs(Services.Workspace:GetChildren()) do
		local dist = BHUB_FARM_ENTITIES[ch.Name]
		if dist then
			local p = ch.PrimaryPart or ch:FindFirstChildOfClass("BasePart")
			if p then
				local d = (p.Position - hrp.Position).Magnitude
				if d <= dist and d < bd then
					local inact = nil
					pcall(function() inact = ch:GetAttribute("Inactive") end)
					if inact ~= true then best, bd = ch, d end
				end
			end
		end
	end
	return best
end

local function farmNearestHide()
	local hrp = farmHRP()
	local rooms = farmRooms()
	if not (hrp and rooms) then return nil end
	local best, bd = nil, 90
	for _, rm in ipairs(rooms:GetChildren()) do
		for _, d in ipairs(rm:GetDescendants()) do
			if d:IsA("ProximityPrompt") and d.Name == "HidePrompt" and d.Enabled then
				local holder = d.Parent
				local part = nil
				if holder then
					if holder:IsA("BasePart") then part = holder
					else part = holder:FindFirstChildOfClass("BasePart") end
				end
				if part then
					local dd = (part.Position - hrp.Position).Magnitude
					if dd < bd then best, bd = d, dd end
				end
			end
		end
	end
	return best
end

local function farmFirePrompt(prompt)
	if not prompt then return false end
	local ok = false
	pcall(function()
		if Functions.ForceFirePrompt then Functions.ForceFirePrompt(prompt); ok = true end
	end)
	if not ok then pcall(function()
		prompt.MaxActivationDistance = 999
		prompt.RequiresLineOfSight = false
		prompt.HoldDuration = 0
		if Abysall.Environment and Abysall.Environment.fireproximityprompt then
			Abysall.Environment.fireproximityprompt(prompt)
		end
	end) end
	return true
end

local PFService = nil
pcall(function() PFService = game:GetService("PathfindingService") end)

local VIM = nil
pcall(function() VIM = game:GetService("VirtualInputManager") end)
local farmWDown = false

local function farmHoldW(down)
	if farmWDown == down then return end
	farmWDown = down
	pcall(function()
		if not VIM then return end
		if down then
			VIM:SendKeyEvent(true, Enum.KeyCode.W, false, game)
		else
			VIM:SendKeyEvent(false, Enum.KeyCode.W, false, game)
		end
	end)
end

local function farmPressSpace()
	pcall(function()
		if VIM then
			VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
			task.wait(0.08)
			VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
		end
	end)
end

local function farmSteerCamera(targetPos)
	pcall(function()
		local cam = Services.Workspace.CurrentCamera or workspace.CurrentCamera
		local hrp = farmHRP()
		if not (cam and hrp) then return end
		local dir = targetPos - hrp.Position
		local flat = Vector3.new(dir.X, 0, dir.Z)
		if flat.Magnitude < 0.1 then return end
		local cf = cam.CFrame
		cam.CFrame = CFrame.new(cf.Position, cf.Position + flat.Unit)
	end)
end

local function farmPrepChar()
	local hum, hrp = farmHum(), farmHRP()
	if not (hum and hrp) then return nil end
	pcall(function() if hrp.Anchored then hrp.Anchored = false end end)
	pcall(function() hum.PlatformStand = false hum.Sit = false end)
	pcall(function() if hum.WalkSpeed < 12 then hum.WalkSpeed = 16 end end)
	pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
	return hum, hrp
end

-- ХОДЬБА: клавиша W (настоящий ввод) + камера рулит направлением.
-- Запасной путь: Humanoid:Move в МИРОВЫХ координатах.
local function farmWalkTo(targetPos, timeoutSec)
	local hum, hrp = farmPrepChar()
	if not (hum and hrp) then return false end
	local deadline = tick() + (timeoutSec or 25)
	local lastPos = hrp.Position
	local lastMoveT = tick()
	local path = nil
	local pathT = 0
	farmHoldW(true)
	local ok, res = pcall(function()
		while tick() < deadline do
			if not farmAlive() then return false end
			if not (getgenv().BHUB_FARM and getgenv().BHUB_FARM.active) then return false end
			if farmEntityNear() then return false end
			hrp = farmHRP()
			if not hrp then return false end
			local distNow = (hrp.Position - targetPos).Magnitude
			if distNow < 4.5 then return true end
			-- watchdog застревания
			if (hrp.Position - lastPos).Magnitude > 1.2 then
				lastPos = hrp.Position
				lastMoveT = tick()
			elseif tick() - lastMoveT > 1.6 then
				lastMoveT = tick()
				farmPressSpace()
				pcall(function() hum.Jump = true end)
				path = nil -- перепрокладка
			end
			-- путь раз в 1.5с
			if (not path or tick() - pathT > 1.5) and PFService then
				pathT = tick()
				pcall(function()
					local p = PFService:CreatePath({ AgentRadius = 2, AgentHeight = 4.5, AgentCanJump = true, WaypointSpacing = 4 })
					p:ComputeAsync(hrp.Position, targetPos)
					if p.Status == Enum.PathStatus.Success then path = p:GetWaypoints() end
				end)
			end
			-- целевая точка шага
			local stepTarget = targetPos
			if path and #path > 1 then
				local bi, bd = 1, math.huge
				for idx, wp in ipairs(path) do
					local dd = (wp.Position - hrp.Position).Magnitude
					if dd < bd then bi, bd = idx, dd end
				end
				local ni = math.min(bi + 1, #path)
				if bd > 3.2 then ni = bi end
				stepTarget = path[ni].Position
				if path[ni].Action == Enum.PathWaypointAction.Jump then
					pcall(function() hum.Jump = true end)
				end
			end
			-- рулим камерой + W; дублируем Humanoid:Move в мировых координатах
			farmSteerCamera(stepTarget)
			pcall(function()
				local dir = stepTarget - hrp.Position
				local flat = Vector3.new(dir.X, 0, dir.Z)
				if flat.Magnitude > 0.1 then hum:Move(flat.Unit, false) end
			end)
			task.wait(0.05)
		end
		return false
	end)
	farmHoldW(false)
	hrp = farmHRP()
	if ok and res then return true end
	return hrp and (hrp.Position - targetPos).Magnitude < 8
end

local function farmPromptPos(prompt)
	local holder = prompt and prompt.Parent
	if not holder then return nil end
	if holder:IsA("BasePart") then return holder.Position end
	local bp = holder:FindFirstChildOfClass("BasePart")
	if bp then return bp.Position end
	if holder:IsA("Model") then local ok, cf = pcall(function() return holder:GetPivot() end) if ok and cf then return cf.Position end end
	return nil
end

local farmLooted = {}

local function farmCollectLoot(roomModel)
	if not roomModel then return end
	for _, d in ipairs(roomModel:GetDescendants()) do
		if not farmAlive() then return end
		if not (getgenv().BHUB_FARM and getgenv().BHUB_FARM.active) then return end
		if farmEntityNear() then return end
		if d:IsA("ProximityPrompt") and d.Enabled and not farmLooted[d] then
			local n = d.Name
			local isLoot = false
			if n == "LootPrompt" then isLoot = true end -- GoldPile
			if n == "ActivateEventPrompt" then
				local p1 = d.Parent
				local p2 = p1 and p1.Parent
				local p3 = p2 and p2.Parent
				local pn1 = p1 and p1.Name or ""
				local pn2 = p2 and p2.Name or ""
				local pn3 = p3 and p3.Name or ""
				if pn2 == "DrawerContainer" or pn1 == "DrawerContainer" or pn3 == "DrawerContainer" then isLoot = true end
				if pn1 == "Door" and (pn2:find("Locker") or pn2:find("Chest")) then isLoot = true end
				if pn2:find("Locker") or pn2:find("Chest") then isLoot = true end
			end
			if isLoot then
				local pos = farmPromptPos(d)
				if pos then
					local hrp = farmHRP()
					if hrp and (hrp.Position - pos).Magnitude > 7 then
						farmWalkTo(pos, 12)
					end
					if farmAlive() and not farmEntityNear() then
						farmFirePrompt(d)
						farmLooted[d] = true
						task.wait(0.35)
					end
				end
			end
		end
	end
end

local function farmHandleGenerator(room)
	-- Шахты, комната 0: собрать предохранители, вставить, дёрнуть рычаг, нажать кнопку ворот
	local gen = nil
	for _, d in ipairs(room:GetDescendants()) do
		if d.Name == "MinesGenerator" and d:IsA("Model") then gen = d break end
	end
	if not gen then return end
	local hrp = farmHRP()
	if not hrp then return end
	-- только если генератор в текущей/ближайшей комнате
	local genPos = nil
	pcall(function() genPos = gen:GetPivot().Position end)
	if not genPos or (genPos - hrp.Position).Magnitude > 120 then return end

	for attempt = 1, 3 do
		if not farmAlive() then return end
		-- 1. подобрать предохранители в комнате
		for _, it in ipairs(room:GetDescendants()) do
			if not farmAlive() then return end
			local pk = nil
			pcall(function() pk = it:GetAttribute("Pickup") end)
			if pk == "GeneratorFuse" then
				local pr = it:FindFirstChildWhichIsA("ProximityPrompt", true)
				local pos = pr and farmPromptPos(pr)
				if pr and pos then
					farmWalkTo(pos, 15)
					farmFirePrompt(pr)
					task.wait(0.5)
				end
			end
		end
		-- 2. вставить в генератор
		local fuses = gen:FindFirstChild("Fuses")
		if fuses then
			for _, fp in ipairs(fuses:GetDescendants()) do
				if fp:IsA("ProximityPrompt") and fp.Enabled then
					local pos = farmPromptPos(fp)
					if pos then farmWalkTo(pos, 15) end
					farmFirePrompt(fp)
					task.wait(0.5)
				end
			end
		end
		-- 3. рычаг
		local lever = gen:FindFirstChild("Lever")
		local lp = lever and lever:FindFirstChildWhichIsA("ProximityPrompt", true)
		if lp and lp.Enabled then
			local pos = farmPromptPos(lp)
			if pos then farmWalkTo(pos, 15) end
			farmFirePrompt(lp)
			task.wait(0.8)
		end
		-- 4. кнопка ворот
		local gate = nil
		for _, d in ipairs(room:GetDescendants()) do
			if d.Name == "MinesGateButton" then gate = d break end
		end
		local gp = gate and gate:FindFirstChildWhichIsA("ProximityPrompt", true)
		if gp and gp.Enabled then
			local pos = farmPromptPos(gp)
			if pos then farmWalkTo(pos, 15) end
			farmFirePrompt(gp)
			task.wait(0.8)
		end
		-- проверка: если рычага/кнопок не осталось активных — выходим
		local anyLeft = false
		for _, d in ipairs(gen:GetDescendants()) do
			if d:IsA("ProximityPrompt") and d.Enabled then anyLeft = true break end
		end
		if not anyLeft then return end
	end
end

local function farmHandleLockedDoor(room)
	-- отель: ключ + замок; шахты: ManualOpenPrompt
	if not room then return end
	for _, d in ipairs(room:GetDescendants()) do
		if not farmAlive() then return end
		if d:IsA("ProximityPrompt") and d.Enabled and d.Name == "ModulePrompt" then
			local p = d.Parent
			if p and p.Name == "KeyObtain" then
				local pos = farmPromptPos(d)
				if pos then farmWalkTo(pos, 15) end
				farmFirePrompt(d)
				task.wait(0.5)
			end
		end
	end
	local door = room:FindFirstChild("Door")
	if door then
		for _, d in ipairs(door:GetDescendants()) do
			if d:IsA("ProximityPrompt") and d.Enabled and (d.Name == "UnlockPrompt" or d.Name == "ManualOpenPrompt") then
				farmFirePrompt(d)
				task.wait(0.3)
			end
		end
	end
end

local function farmNextDoor()
	local rooms = farmRooms()
	if not rooms then return nil end
	local latest = farmLatestRoom()
	local best, bn = nil, math.huge
	for _, rm in ipairs(rooms:GetChildren()) do
		local num = tonumber(rm.Name)
		local door = rm:FindFirstChild("Door")
		if num and door and num >= latest and num < bn then
			local openAttr = nil
			pcall(function() openAttr = door:GetAttribute("Open") end)
			if openAttr ~= true then best, bn = door, num end
		end
	end
	return best, bn
end

local function farmHideUntilSafe()
	farmHoldW(false)
	local prompt = farmNearestHide()
	if prompt then
		-- подойти к шкафу вплотную (сервер проверяет дистанцию)
		local pos = farmPromptPos(prompt)
		if pos then
			farmWalkTo(pos, 6)
		end
		farmFirePrompt(prompt)
		task.wait(0.3)
		farmFirePrompt(prompt)
		local t0 = tick()
		repeat task.wait(0.3) until not farmAlive() or (function()
			local h = nil
			pcall(function() h = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Hiding") end)
			return h == true
		end)() or tick() - t0 > 4
		-- ждём пока энтити уйдёт
		local t1 = tick()
		while farmAlive() and farmEntityNear() and tick() - t1 < 15 do task.wait(0.4) end
		task.wait(1.2)
		-- выйти из шкафа
		pcall(function()
			local h = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Hiding")
			if h == true and RemotesFolder and RemotesFolder:FindFirstChild("CamLock") then
				RemotesFolder.CamLock:FireServer()
			end
		end)
		task.wait(0.6)
	else
		-- шкафа нет: просто переждать
		local t1 = tick()
		while farmAlive() and farmEntityNear() and tick() - t1 < 12 do task.wait(0.4) end
	end
end

local function farmDieAndRequeue()
	Functions.Notify({ Title = "BHUB FARM", Body = "Door 15 reached - ending run, requeueing...", Time = 6 })
	-- ждём естественной смерти от энтити до 25с
	local t0 = tick()
	while farmAlive() and tick() - t0 < 25 do
		task.wait(0.5)
	end
	-- форс-смерть
	if farmAlive() then
		pcall(function()
			local hum = farmHum()
			if hum then hum.Health = 0 end
		end)
		task.wait(5)
	end
	if farmAlive() then
		pcall(function()
			local c = LocalPlayer.Character
			if c then
				local p = c:GetPivot()
				c:PivotTo(p + Vector3.new(0, -150 - p.Position.Y, 0))
			end
		end)
		task.wait(5)
	end
	BHUB_FarmDeathCleanup()
end

-- смерть -> скип катсцены -> ЛОББИ (реальный телепорт = реинжект через queue_on_teleport)
function BHUB_FarmDeathCleanup()
	for _ = 1, 8 do
		pcall(function()
			local fr = Services.ReplicatedStorage:FindFirstChild("FloorReplicated")
			local cr = fr and fr:FindFirstChild("ClientRemote")
			local sc = cr and cr:FindFirstChild("SkipCutscene")
			local rem = sc and sc:FindFirstChild("Remote")
			if rem then rem:FireServer() end
		end)
		task.wait(0.4)
	end
	task.wait(1.5)
	-- сразу в ЛОББИ: game->game телепорт (PlayAgain) не триггерит queue_on_teleport
	-- на мобильных экзекьютерах. Лобби->игра — всегда реинжектит.
	if getgenv().BHUB_FARM and getgenv().BHUB_FARM.active then
		print("[BHUB FARM] death -> lobby for reinject")
		pcall(function()
			if RemotesFolder and RemotesFolder:FindFirstChild("Lobby") then
				RemotesFolder.Lobby:FireServer()
			end
		end)
	end
end

-- ---------- фарм-мозг: запускается на КАЖДОЙ загрузке ----------

task.spawn(function()
	local F = getgenv().BHUB_FARM
	if not (F and F.active) then return end

	-- отмена между телепортами
	local stopped = false
	pcall(function()
		if type(isfile) == "function" and isfile("BHUB rework/farm_stop.txt") then
			stopped = true
			pcall(function() if type(delfile) == "function" then delfile("BHUB rework/farm_stop.txt") end end)
		end
	end)
	if stopped then
		getgenv().BHUB_FARM = nil
		return
	end

	if BHUB_IsLobby then
		task.wait(2)
		if not (getgenv().BHUB_FARM and getgenv().BHUB_FARM.active) then return end
		BHUB_ArmFarm(F.floor or "Hotel", F.mods or {}) -- перезарядка queue: сгорает после телепорта
		task.wait(1)
		BHUB_ApplyFarmConfig()
		local ok, err = BHUB_CreateElevatorWithMods(F.floor or "Hotel", F.mods or {})
		Functions.Notify({ Title = "BHUB FARM", Body = ok and ("Elevator created: " .. tostring(F.floor) .. " (+150% mods)") or ("Elevator failed: " .. tostring(err)), Time = 6 })
	else
		-- В ИГРЕ: конфиг + автономный бот
		task.wait(2)
		BHUB_ArmFarm(F.floor or "Hotel", F.mods or {}) -- перезарядка queue для прыжка смерть->лобби
		BHUB_ApplyFarmConfig()
		Functions.Notify({ Title = "BHUB FARM", Body = "AUTO FARM: walking, looting, hiding. Die at door " .. BHUB_FARM_DIE_DOOR .. ", then requeue.", Time = 7 })
		print("[BHUB FARM] brain started, floor:", F.floor)
		task.wait(3)
		local lastProgress = tick()
		local lastRoom = -1
		local lastAfk = tick()
		while getgenv().BHUB_FARM and getgenv().BHUB_FARM.active and farmAlive() do
			local okLoop, errLoop = pcall(function()
				-- анти-AFK каждые 60с
				if tick() - lastAfk > 60 then
					lastAfk = tick()
					pcall(function()
						local hum = farmHum()
						if hum then hum.Jump = true end
					end)
				end
				-- 1. энтити рядом -> прячемся
				if farmEntityNear() then
					farmHideUntilSafe()
					return
				end
				local latest = farmLatestRoom()
				-- 2. цель смерти
				if latest >= BHUB_FARM_DIE_DOOR then
					farmDieAndRequeue()
					return
				end
				if latest ~= lastRoom then
					lastRoom = latest
					lastProgress = tick()
					print("[BHUB FARM] room", latest)
					pcall(function()
						Functions.Notify({ Title = "BHUB FARM", Body = "Door " .. tostring(latest) .. " / " .. BHUB_FARM_DIE_DOOR, Time = 3 })
					end)
				end
				-- 3. текущая комната: сначала ЛУТ (открывает ящики -> видны фьюзы),
				--    потом генератор шахт, потом ключи
				local rooms = farmRooms()
				local room = rooms and rooms:FindFirstChild(tostring(latest))
				if room then
					farmCollectLoot(room)
					if F.floor == "Mines" or latest == 0 then
						farmHandleGenerator(room)
					end
					farmHandleLockedDoor(room)
				end
				-- 4. идём к следующей двери
				local door, doorNum = farmNextDoor()
				if door then
					local pos = nil
					pcall(function() pos = door:GetPivot().Position end)
					if pos then
						farmWalkTo(pos, 30)
						if farmAlive() and not farmEntityNear() then
							for _, d in ipairs(door:GetDescendants()) do
								if d:IsA("ProximityPrompt") and d.Enabled then
									farmFirePrompt(d)
								end
							end
						end
					end
				else
					task.wait(1)
				end
				-- 5. анти-застревание: комната не меняется 40с -> тряска + сброс кэша лута
				if tick() - lastProgress > 40 then
					lastProgress = tick()
					farmLooted = {}
					pcall(function()
						local hum, hrp = farmHum(), farmHRP()
						if hum and hrp then
							hum.Jump = true
							hum:MoveTo(hrp.Position + Vector3.new(math.random(-6, 6), 0, math.random(-6, 6)))
						end
					end)
				end
			end)
			if not okLoop then
				task.wait(1.5)
			end
			task.wait(0.3)
		end
		-- умерли вне плана (раньше 15-й) — тот же cleanup
		if getgenv().BHUB_FARM and getgenv().BHUB_FARM.active and not farmAlive() then
			task.wait(2)
			BHUB_FarmDeathCleanup()
		end
	end
end)

-- ---------- фарм UI ----------

local farmGui = nil
local farmFloor = "Hotel"

local function BHUB_DestroyFarmGui()
	if farmGui then
		pcall(function() farmGui:Destroy() end)
		farmGui = nil
	end
end

local function BHUB_OpenFarmUI()
	BHUB_DestroyFarmGui()

	-- палитра главного окна BHUB
	local C_BG = Color3.fromRGB(5, 5, 8)
	local C_PANEL = Color3.fromRGB(12, 12, 15)
	local C_ROW = Color3.fromRGB(18, 18, 22)
	local C_ROW2 = Color3.fromRGB(30, 30, 35)
	local C_SOFT = Color3.fromRGB(60, 60, 60)
	local C_TEXT = Color3.fromRGB(228, 228, 236)
	local C_DIM = Color3.fromRGB(170, 170, 180)
	local C_GOLD = Color3.fromRGB(255, 214, 0)
	local C_RED = Color3.fromRGB(255, 45, 45)
	local C_WHITE = Color3.fromRGB(245, 245, 247)

	local gui = Instance.new("ScreenGui")
	gui.Name = "BHUB_AUTOFARM"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 1000
	gui.IgnoreGuiInset = true
	pcall(function() gui.Parent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui") end)
	if not gui.Parent then pcall(function() gui.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui") end) end
	farmGui = gui

	local frame = Instance.new("Frame")
	frame.Name = "Main"
	frame.Size = UDim2.new(0, 330, 0, 430)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.new(0.5, 0, 0.5, 0)
	frame.BackgroundColor3 = C_BG
	frame.BorderSizePixel = 0
	frame.Active = true
	frame.ClipsDescendants = true
	frame.Parent = gui
	local fc = Instance.new("UICorner") fc.CornerRadius = UDim.new(0, 16) fc.Parent = frame
	-- авто-масштаб под экран
	pcall(function()
		local cam = Services.Workspace.CurrentCamera or workspace.CurrentCamera
		local vp = cam and cam.ViewportSize
		if vp then
			local sc = math.min(1, (vp.Y * 0.86) / 430, (vp.X * 0.52) / 330)
			if sc < 1 then
				local us = Instance.new("UIScale")
				us.Scale = sc
				us.Parent = frame
			end
		end
	end)
	-- пульсирующая рамка как у главного окна
	local fs = Instance.new("UIStroke") fs.Color = C_GOLD fs.Thickness = 1.8 fs.Transparency = 0.2 fs.Parent = frame
	task.spawn(function()
		local t0 = tick()
		while frame.Parent do
			local t = tick() - t0
			local pulse = 0.5 + 0.5 * math.sin(t * 3.2)
			fs.Thickness = 1.6 + pulse * 1.8
			fs.Transparency = 0.08 + (1 - pulse) * 0.35
			task.wait(0.04)
		end
	end)

	-- фон как у главного окна BHUB: картинка + вуаль
	pcall(function()
		local coreGui = game:GetService("CoreGui")
		local mainGui = nil
		for _, g in ipairs(coreGui:GetChildren()) do
			if g.Name == "BHUBDOORS" then mainGui = g break end
		end
		if not mainGui then
			local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
			if pg then
				for _, g in ipairs(pg:GetChildren()) do
					if g.Name == "BHUBDOORS" then mainGui = g break end
				end
			end
		end
		local bgAsset = mainGui and mainGui:FindFirstChild("Main") and mainGui.Main:FindFirstChild("BackgroundAsset")
		if bgAsset and bgAsset:IsA("ImageLabel") and bgAsset.Image ~= "" then
			local bg = Instance.new("ImageLabel")
			bg.Name = "BackgroundAsset"
			bg.Size = UDim2.new(1, 0, 1, 0)
			bg.BackgroundTransparency = 1
			bg.Image = bgAsset.Image
			bg.ImageTransparency = 0.15
			bg.ScaleType = Enum.ScaleType.Crop
			bg.BorderSizePixel = 0
			bg.Parent = frame
			local bgc = Instance.new("UICorner") bgc.CornerRadius = UDim.new(0, 16) bgc.Parent = bg
			local veil = Instance.new("Frame")
			veil.Name = "BackgroundVeil"
			veil.Size = UDim2.new(1, 0, 1, 0)
			veil.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
			veil.BackgroundTransparency = 0.45
			veil.BorderSizePixel = 0
			veil.Parent = frame
			local vc = Instance.new("UICorner") vc.CornerRadius = UDim.new(0, 16) vc.Parent = veil
		end
	end)

	-- заголовок как у главного окна
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -70, 0, 34)
	title.Position = UDim2.new(0, 14, 0, 4)
	title.BackgroundTransparency = 1
	title.Text = "BHUB <font color=\"#FFD600\">AUTO FARM</font>"
	title.RichText = true
	title.TextColor3 = C_RED
	title.Font = Enum.Font.GothamBold
	title.TextSize = 15
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Parent = frame

	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.new(0, 24, 0, 24)
	closeBtn.Position = UDim2.new(1, -32, 0, 9)
	closeBtn.BackgroundColor3 = C_ROW
	closeBtn.BackgroundTransparency = 0.28
	closeBtn.Text = "X"
	closeBtn.TextColor3 = C_RED
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.TextSize = 12
	closeBtn.BorderSizePixel = 0
	closeBtn.AutoButtonColor = false
	closeBtn.Parent = frame
	local cc = Instance.new("UICorner") cc.CornerRadius = UDim.new(0, 8) cc.Parent = closeBtn
	local cs = Instance.new("UIStroke") cs.Color = C_SOFT cs.Thickness = 1 cs.Transparency = 0.55 cs.Parent = closeBtn
	closeBtn.MouseButton1Click:Connect(function()
		BHUB_DestroyFarmGui()
		pcall(function() if Library.SetUiVisible then Library.SetUiVisible(true) end end)
	end)

	-- перетаскивание
	do
		local dragging, dragStart, startPos = false, nil, nil
		frame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true dragStart = input.Position startPos = frame.Position
			end
		end)
		Services.UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
				if dragStart and startPos then
					local d = input.Position - dragStart
					frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
				end
			end
		end)
		Services.UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
		end)
	end

	local div = Instance.new("Frame")
	div.Size = UDim2.new(1, -28, 0, 1)
	div.Position = UDim2.new(0, 14, 0, 40)
	div.BackgroundColor3 = C_GOLD
	div.BackgroundTransparency = 0.4
	div.BorderSizePixel = 0
	div.Parent = frame

	local sub = Instance.new("TextLabel")
	sub.Size = UDim2.new(1, -28, 0, 14)
	sub.Position = UDim2.new(0, 14, 0, 46)
	sub.BackgroundTransparency = 1
	sub.Text = "AUTO KNOB FARM · TAKES TIME · FARMS KNOBS"
	sub.TextColor3 = C_DIM
	sub.Font = Enum.Font.GothamBold
	sub.TextSize = 9
	sub.TextXAlignment = Enum.TextXAlignment.Left
	sub.Parent = frame

	-- выбор этажа: стиль кнопок-табов BHUB
	local modsScroll = nil
	local floorBtns = {}
	local function paintFloors()
		for n, bb in pairs(floorBtns) do
			local on = (n == farmFloor)
			bb.BackgroundColor3 = on and C_ROW2 or C_ROW
			bb.BackgroundTransparency = on and 0.05 or 0.28
			bb.TextColor3 = on and C_WHITE or C_DIM
			local st = bb:FindFirstChildOfClass("UIStroke")
			if st then
				st.Color = on and C_GOLD or C_SOFT
				st.Transparency = on and 0.25 or 0.65
			end
		end
	end
	for i, fl in ipairs(FARM_FLOORS) do
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0.5, -19, 0, 32)
		b.Position = UDim2.new(i == 1 and 0 or 0.5, i == 1 and 14 or 5, 0, 66)
		b.Text = fl:upper()
		b.Font = Enum.Font.GothamBold
		b.TextSize = 12
		b.BorderSizePixel = 0
		b.AutoButtonColor = false
		b.Parent = frame
		local bc = Instance.new("UICorner") bc.CornerRadius = UDim.new(0, 8) bc.Parent = b
		local bs = Instance.new("UIStroke") bs.Thickness = 1 bs.Parent = b
		floorBtns[fl] = b
		b.MouseButton1Click:Connect(function()
			farmFloor = fl
			paintFloors()
			for _, ch in ipairs(modsScroll:GetChildren()) do
				if ch:IsA("TextLabel") then
					ch.Visible = (string.sub(ch.Name, 1, string.find(ch.Name, "_") - 1) == fl)
				end
			end
			local st2 = frame:FindFirstChild("StatusLine")
			if st2 then
				st2.Text = string.upper(fl) .. " · " .. #FARM_MODS[fl] .. " MODS · " .. (fl == "Hotel" and "+150%" or "+140%") .. " KNOBS"
			end
		end)
	end
	paintFloors()

	local modsLbl = Instance.new("TextLabel")
	modsLbl.Size = UDim2.new(1, -28, 0, 16)
	modsLbl.Position = UDim2.new(0, 14, 0, 106)
	modsLbl.BackgroundTransparency = 1
	modsLbl.Text = "MODIFIERS LOCKED · +150% KNOBS"
	modsLbl.TextColor3 = C_GOLD
	modsLbl.Font = Enum.Font.GothamBold
	modsLbl.TextSize = 10
	modsLbl.TextXAlignment = Enum.TextXAlignment.Left
	modsLbl.Parent = frame

	-- панель модов как groupbox BHUB
	modsScroll = Instance.new("ScrollingFrame")
	modsScroll.Size = UDim2.new(1, -28, 1, -216)
	modsScroll.Position = UDim2.new(0, 14, 0, 126)
	modsScroll.BackgroundColor3 = C_PANEL
	modsScroll.BackgroundTransparency = 0
	modsScroll.BorderSizePixel = 0
	modsScroll.ScrollBarThickness = 3
	modsScroll.ScrollBarImageColor3 = C_GOLD
	modsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	modsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	modsScroll.Parent = frame
	local msc = Instance.new("UICorner") msc.CornerRadius = UDim.new(0, 10) msc.Parent = modsScroll
	local mss = Instance.new("UIStroke") mss.Color = C_SOFT mss.Thickness = 1 mss.Transparency = 0.55 mss.Parent = modsScroll

	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 8) pad.PaddingLeft = UDim.new(0, 8) pad.PaddingRight = UDim.new(0, 8) pad.PaddingBottom = UDim.new(0, 8)
	pad.Parent = modsScroll
	local grid = Instance.new("UIGridLayout")
	grid.CellSize = UDim2.new(0.5, -11, 0, 24)
	grid.CellPadding = UDim2.new(0, 6, 0, 6)
	grid.SortOrder = Enum.SortOrder.LayoutOrder
	grid.Parent = modsScroll

	for floor, list in pairs(FARM_MODS) do
		for i2, m in ipairs(list) do
			local cell = Instance.new("TextLabel")
			cell.Name = floor .. "_" .. i2
			cell.BackgroundColor3 = C_ROW
			cell.BackgroundTransparency = 0.28
			cell.BorderSizePixel = 0
			cell.Text = "  " .. m[1]
			cell.TextColor3 = C_TEXT
			cell.Font = Enum.Font.GothamBold
			cell.TextSize = 10
			cell.TextXAlignment = Enum.TextXAlignment.Left
			cell.Visible = (floor == farmFloor)
			cell.Parent = modsScroll
			local cellC = Instance.new("UICorner") cellC.CornerRadius = UDim.new(0, 6) cellC.Parent = cell
			local cellS = Instance.new("UIStroke") cellS.Color = C_SOFT cellS.Thickness = 1 cellS.Transparency = 0.7 cellS.Parent = cell
		end
	end
	grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		modsScroll.CanvasSize = UDim2.new(0, 0, 0, grid.AbsoluteContentSize.Y + 16)
	end)
	task.defer(function()
		pcall(function()
			modsScroll.CanvasSize = UDim2.new(0, 0, 0, grid.AbsoluteContentSize.Y + 16)
		end)
	end)

	-- старт: золотая кнопка
	local startBtn = Instance.new("TextButton")
	startBtn.Size = UDim2.new(1, -28, 0, 38)
	startBtn.Position = UDim2.new(0, 14, 1, -78)
	startBtn.BackgroundColor3 = C_GOLD
	startBtn.Text = "START AUTO FARM"
	startBtn.TextColor3 = Color3.fromRGB(20, 14, 0)
	startBtn.Font = Enum.Font.GothamBold
	startBtn.TextSize = 14
	startBtn.BorderSizePixel = 0
	startBtn.AutoButtonColor = false
	startBtn.Parent = frame
	local sc2 = Instance.new("UICorner") sc2.CornerRadius = UDim.new(0, 8) sc2.Parent = startBtn

	local hint = Instance.new("TextLabel")
	hint.Name = "StatusLine"
	hint.Size = UDim2.new(1, -28, 0, 24)
	hint.Position = UDim2.new(0, 14, 1, -34)
	hint.BackgroundTransparency = 1
	hint.Text = "HOTEL · 14 MODS · +150% KNOBS"
	hint.TextColor3 = C_DIM
	hint.Font = Enum.Font.GothamBold
	hint.TextSize = 10
	hint.Parent = frame

	startBtn.MouseButton1Click:Connect(function()
		local mods = {}
		for _, m in ipairs(FARM_MODS[farmFloor]) do
			table.insert(mods, m[2])
		end
		BHUB_ArmFarm(farmFloor, mods)
		BHUB_ApplyFarmConfig()
		local ok, err = BHUB_CreateElevatorWithMods(farmFloor, mods)
		Functions.Notify({
			Title = "BHUB FARM",
			Body = ok and (farmFloor .. " | mods: " .. #mods .. " | farm ARMED") or ("Failed: " .. tostring(err)),
			Time = 8,
		})
		if ok then
			BHUB_DestroyFarmGui()
		end
	end)
end

-- ---------- вкладка Auto Farm ----------

if BHUB_IsLobby then
Tabs.AutoFarm = Window:AddTab("Auto Farm", "earth")
-- лобби != игра: прячем игровые вкладки, оставляем Info / Auto Farm / Settings
task.defer(function()
	pcall(function()
		local keepBtn = { ["Auto Farm"] = true, ["Info"] = true, ["Settings"] = true }
		local all = (Library and Library._allTabs) or {}
		for _, t in ipairs(all) do
			local nm = t._name
			if t._btn then t._btn.Visible = keepBtn[nm] == true end
			if t._page then t._page.Visible = false end
		end
		local at = Tabs.AutoFarm
		if at and at._page then
			at._page.Visible = true
			if at._btn then
				at._btn.TextColor3 = Color3.fromRGB(245, 245, 247)
				at._btn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
				at._btn.BackgroundTransparency = 0.05
			end
		end
	end)
end)
do
	local farmGb = Tabs.AutoFarm:AddLeftGroupbox("BHUB UNIVERSAL DOORS AUTO KNOB FARM")
	farmGb:AddLabel("A premium auto-farm method in doors that TAKES time, but farms knobs!", true)
	farmGb:AddDivider()
	farmGb:AddLabel("The bot does NOT die: full bypass set + auto completion. It loots gold, hides in closets, solves puzzles and finishes the run by itself, then requeues.", true)
	farmGb:AddDivider()
	farmGb:AddButton({
		Text = "Start auto farm",
		Func = function()
			if not BHUB_IsLobby then
				Functions.Notify({ Title = "BHUB FARM", Body = "Open this in the LOBBY only!" })
				return
			end
			pcall(function() if Library.SetUiVisible then Library.SetUiVisible(false) end end)
			BHUB_OpenFarmUI()
		end,
	})
	farmGb:AddButton({
		Text = "Stop auto farm",
		Risky = true,
		DoubleClick = true,
		Func = function()
			BHUB_StopFarm()
		end,
	})

	local farmInfo = Tabs.AutoFarm:AddRightGroupbox("How it works")
	farmInfo:AddLabel("1. Press Start (lobby) - BHUB minimizes, farm UI opens.", true)
	farmInfo:AddLabel("2. Pick HOTEL or MINES and modifiers (+150% knobs).", true)
	farmInfo:AddLabel("3. START AUTO FARM creates the elevator with mods.", true)
	farmInfo:AddLabel("4. In game the bot loots gold, hides from entities and finishes the floor. On death/win it returns and requeues automatically.", true)
	farmInfo:AddLabel("Stop: Auto Farm tab -> Stop auto farm.", true)
end
end -- BHUB_IsLobby

pcall(function() getgenv().__BHUB_TEST_TABS = Tabs end)

getgenv().BHUB_FARM_DEBUG = {
	create = BHUB_CreateElevatorWithMods,
	applyCfg = function() return BHUB_ApplyConfigTable(BHUB_ParseBestConfig()) end,
	applyFarm = BHUB_ApplyFarmConfig,
	openUI = BHUB_OpenFarmUI,
	destroyUI = BHUB_DestroyFarmGui,
	mods = FARM_MODS,
	isLobby = BHUB_IsLobby,
}


end)()
end

Abysall.Interface.ApplySettingsTab(Window)
task.spawn(function()
	local okN = pcall(function()
		Functions.Notify({ Title = "BHUB " .. tostring(getgenv().BHUB_VERSION or "?") .. " loaded in " .. math.floor((tick() - LoadStart) * 1000) / 1000 .. "s", Body = "Press '" .. tostring(Options.MenuKeybind.Value) .. "' to toggle the UI.", Time = 8 })
	end)
	if not okN then task.delay(3, function() pcall(function() Functions.Notify({ Title = "BHUB " .. tostring(getgenv().BHUB_VERSION or "?") .. " loaded", Time = 8 }) end) end) end
end)

end

task.spawn(function()
    local ok, err = xpcall(BHUB_MAIN, function(e)
        if debug and debug.traceback then return debug.traceback(tostring(e), 1) end
        return tostring(e)
    end)
    if not ok then BHUB_REPORT(err) end
end)
