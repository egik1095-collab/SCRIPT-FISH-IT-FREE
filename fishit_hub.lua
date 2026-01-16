-- Fish It Script Hub Advanced
-- By Egik Hub

-- SERVICES
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

-- SAVE SETTINGS
local Folder = "EgikFishIt"
local File = Folder.."/settings.json"

if not isfolder(Folder) then
	makefolder(Folder)
end

local Settings = {
	AutoFish = false,
	AutoSell = false,
	AutoPerfect = false
}

if isfile(File) then
	Settings = HttpService:JSONDecode(readfile(File))
end

local function Save()
	writefile(File, HttpService:JSONEncode(Settings))
end

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,320,0,320)
main.Position = UDim2.new(0.35,0,0.25,0)
main.BackgroundColor3 = Color3.fromRGB(25,25,25)
main.Active = true
main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "🎣 Fish It Script Hub"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

-- BUTTON MAKER
local function button(txt,y)
	local b = Instance.new("TextButton", main)
	b.Size = UDim2.new(0.9,0,0,36)
	b.Position = UDim2.new(0.05,0,0,y)
	b.BackgroundColor3 = Color3.fromRGB(45,45,45)
	b.TextColor3 = Color3.new(1,1,1)
	b.Text = txt
	b.Font = Enum.Font.Gotham
	b.TextSize = 14
	Instance.new("UICorner", b)
	return b
end

-- BUTTONS
local AF = button("Auto Fish",50)
local AP = button("Auto Perfect",95)
local AS = button("Auto Sell All Fish",140)
local TP = button("Teleport All Fishing Spot",185)
local CL = button("Close",240)

-- UPDATE TEXT
local function refresh()
	AF.Text = "Auto Fish : "..(Settings.AutoFish and "ON" or "OFF")
	AP.Text = "Auto Perfect : "..(Settings.AutoPerfect and "ON" or "OFF")
	AS.Text = "Auto Sell : "..(Settings.AutoSell and "ON" or "OFF")
end
refresh()

-- AUTO FISH
task.spawn(function()
	while task.wait(1) do
		if Settings.AutoFish then
			pcall(function()
				local tool = Character:FindFirstChildOfClass("Tool")
				if tool then
					tool:Activate()
				end
			end)
		end
	end
end)

AF.MouseButton1Click:Connect(function()
	Settings.AutoFish = not Settings.AutoFish
	Save()
	refresh()
end)

-- AUTO PERFECT
task.spawn(function()
	while task.wait(0.5) do
		if Settings.AutoPerfect then
			pcall(function()
				local perfect = game:GetService("ReplicatedStorage"):FindFirstChild("PerfectCatch")
				if perfect then
					perfect:FireServer()
				end
			end)
		end
	end
end)

AP.MouseButton1Click:Connect(function()
	Settings.AutoPerfect = not Settings.AutoPerfect
	Save()
	refresh()
end)

-- AUTO SELL
task.spawn(function()
	while task.wait(3) do
		if Settings.AutoSell then
			pcall(function()
				local sell = game:GetService("ReplicatedStorage"):FindFirstChild("SellAllFish")
				if sell then
					sell:FireServer()
				end
			end)
		end
	end
end)

AS.MouseButton1Click:Connect(function()
	Settings.AutoSell = not Settings.AutoSell
	Save()
	refresh()
end)

-- TELEPORT ALL SPOT
local Spots = {
	Vector3.new(120,10,-80),
	Vector3.new(200,12,-150),
	Vector3.new(-50,8,90)
}

TP.MouseButton1Click:Connect(function()
	for _,pos in pairs(Spots) do
		Character:MoveTo(pos)
		task.wait(1)
	end
end)

-- CLOSE
CL.MouseButton1Click:Connect(function()
	gui:Destroy()
end)
