local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Sound = script.Parent:WaitForChild("Click")

local AchieveScreenGUI = playerGui:WaitForChild("Achievement")
local frameAchieve = playerGui.Achievement:WaitForChild("AchievementFrame")
local BackButtonAchieve = AchieveScreenGUI.AchievementFrame:WaitForChild("BackAchieve")

local tombolPiala = playerGui.HudBarAtasKanan:WaitForChild("PialaButton")
local tombolPialaTerpencet = playerGui.HudBarAtasKanan:WaitForChild("PialaButtonPressed")

local function matikanAchieveScript()
	Sound:Play()
	
	frameAchieve:TweenPosition(
		UDim2.new(0, 0, 1.2, 0),
		"In",
		"Quad",
		1,
		true
	)

	
	tombolPiala.Active = true
	tombolPiala.Visible = true
	tombolPiala.Interactable = true
	
	tombolPialaTerpencet.Active = false
	tombolPialaTerpencet.Visible = false
	tombolPialaTerpencet.Interactable = false
	--task.wait(0.3)
	--playerGui:WaitForChild("EmoteDanceGui").Enabled = true
	--playerGui:WaitForChild("EmoteDanceGui").Enabled = true
	playerGui:WaitForChild("CustomInventoryUI").Enabled = true
	playerGui:WaitForChild("Map UI").Enabled = true
	playerGui:WaitForChild("Mute Ui").Enabled = true
	playerGui:WaitForChild("HudBarAtasKanan").Enabled = true
	
	--playerGui:WaitForChild("HudBarAtasKanan").Enabled = true
	----task.wait(0.2)
	--playerGui:WaitForChild("InventoryUI").Enabled = true
	----task.wait(0.1)
	--playerGui:WaitForChild("Map UI").Enabled = true
	----task.wait(0.3)
	--playerGui:WaitForChild("Mute Ui").Enabled = true
	task.wait(1)
	
	
	--task.wait(0.9)
	AchieveScreenGUI.Enabled = false
	
end

BackButtonAchieve.MouseButton1Click:Connect(matikanAchieveScript)