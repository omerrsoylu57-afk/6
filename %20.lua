-- Servisler
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()

-- GUI Kurulumu (image_0.png baz alınarak)
local ScreenGui = Instance.new("ScreenGui", Player:WaitForChild("PlayerGui"))
ScreenGui.Name = "ProToolGui"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "Container"
MainFrame.Size = UDim2.new(0, 300, 0, 350)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

-- Başlık
local TitleLabel = Instance.new("TextLabel", MainFrame)
TitleLabel.Name = "Title"
TitleLabel.Text = "ATÖLYE" -- İsim değiştirildi
TitleLabel.Size = UDim2.new(1, 0, 0, 50)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 22

-- Giriş Alanı
local InputBox = Instance.new("TextBox", MainFrame)
InputBox.Name = "CoinInput"
InputBox.Size = UDim2.new(0.85, 0, 0, 45)
InputBox.Position = UDim2.new(0.075, 0, 0.20, 0)
InputBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
InputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
InputBox.PlaceholderText = "Coin Miktarı"
InputBox.Text = "1000000000000000"
InputBox.Font = Enum.Font.SourceSans
InputBox.TextSize = 20
Instance.new("UICorner", InputBox).CornerRadius = UDim.new(0, 8)

-- Butonlar
local function createBtn(name, pos, color)
	local btn = Instance.new("TextButton", MainFrame)
	btn.Name = name
	btn.Text = name
	btn.Size = UDim2.new(0.85, 0, 0, 60)
	btn.Position = pos
	btn.BackgroundColor3 = color
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.SourceSansBold
	btn.TextSize = 22
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
	return btn
end

local TeleportBtn = createBtn("Son Adaya Işınlan", UDim2.new(0.075, 0, 0.45, 0), Color3.fromRGB(17, 153, 254))
local BuyPetsBtn = createBtn("Tüm Petleri Al", UDim2.new(0.075, 0, 0.70, 0), Color3.fromRGB(0, 200, 0))

-- HAREKET ETTİRME (DRAGGING) MANTIĞI
local dragging, dragInput, dragStart, startPos
local function update(input)
	local delta = input.Position - dragStart
	MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
TitleLabel.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = MainFrame.Position
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
	end
end)
TitleLabel.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then update(input) end
end)

-------------------------------------------
-- OYUN İÇİ İŞLEVLER
-------------------------------------------

local function TeleportToLastIsland()
	local mapFolders = {Workspace:FindFirstChild("Islands"), Workspace:FindFirstChild("Map"), Workspace:FindFirstChild("Worlds")}
	local targetFolder
	for _, folder in pairs(mapFolders) do if folder then targetFolder = folder break end end
	if targetFolder then
		local islands = targetFolder:GetChildren()
		local lastIsland = islands[#islands]
		if lastIsland and lastIsland:FindFirstChild("HumanoidRootPart") then
			Character.HumanoidRootPart.CFrame = lastIsland.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0)
		end
	end
end

local function BuyAllPets()
	local buyEvent = ReplicatedStorage:FindFirstChild("BuyPetEvent") or ReplicatedStorage:FindFirstChild("RequestBuyAll")
	if buyEvent then buyEvent:FireServer("All") end
end

TeleportBtn.MouseButton1Click:Connect(TeleportToLastIsland)
BuyPetsBtn.MouseButton1Click:Connect(BuyAllPets)
