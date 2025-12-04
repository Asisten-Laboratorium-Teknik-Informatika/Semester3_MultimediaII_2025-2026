local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Sound = script.Parent:WaitForChild("Click")

local QuestFrame = playerGui:WaitForChild("Quest")
local frameMainQuest = playerGui.Quest:WaitForChild("Main Quest")
local frameSideQuest = playerGui.Quest:WaitForChild("Side Quest")

local tombolBackQuest = script.Parent["Main Quest"]:WaitForChild("Back")
local tombolBackQuestSideQuest = script.Parent["Side Quest"]:WaitForChild("Back")

local tombolQuest = playerGui.HudBarAtasKanan:WaitForChild("QuestButton")
local tombolQuestPressed = playerGui.HudBarAtasKanan:WaitForChild("QuestButtonPressed")

local function kliktombolkembali()
	Sound:Play()
	
	frameMainQuest:TweenPosition(
		UDim2.new(0, 0, -1, 0),
		"In",
		"Quad",
		1,
		true
	)

	frameSideQuest:TweenPosition(
		UDim2.new(0, 0, -1, 0),
		"In",
		"Quad",
		1,
		true
	)
	
	tombolQuest.Active = true
	tombolQuest.Interactable = true
	tombolQuest.Visible = true

	playerGui:WaitForChild("CustomInventoryUI").Enabled = true
	playerGui:WaitForChild("Map UI").Enabled = true
	playerGui:WaitForChild("Mute Ui").Enabled = true
	playerGui:WaitForChild("HudBarAtasKanan").Enabled = true

	tombolQuestPressed.Active = false
	tombolQuestPressed.Interactable = false
	tombolQuestPressed.Visible = false
	
	task.wait(1)
	QuestFrame.Enabled = false
end

tombolBackQuest.MouseButton1Click:Connect(kliktombolkembali)
tombolBackQuestSideQuest.MouseButton1Click:Connect(kliktombolkembali)


local MainQuestFrame = playerGui.Quest:WaitForChild("Main Quest")
	--script.Parent:WaitForChild("Main Quest")
local SideQuestFrame = playerGui.Quest:WaitForChild("Side Quest")
	--script.Parent:WaitForChild("Side Quest")
local tombolSideQuest = playerGui.Quest["Main Quest"]:WaitForChild("Side Quest")
	--script.Parent["Main Quest"]:WaitForChild("Side Quest")
local tombolMainQuest = playerGui.Quest["Side Quest"]:WaitForChild("MainQuest_Pudar")
	--script.Parent["Side Quest"]:WaitForChild("MainQuest_Pudar")

local function kliktombolmenujusidequest()
	Sound:Play()
	
	MainQuestFrame.Visible = false
	MainQuestFrame.Interactable = false
	
	SideQuestFrame.Visible = true
	SideQuestFrame.Interactable = true
end

tombolSideQuest.MouseButton1Click:Connect(kliktombolmenujusidequest)


local function kliktombolmenujumainquest()
	Sound:Play()

	MainQuestFrame.Visible = true
	MainQuestFrame.Interactable = true

	SideQuestFrame.Visible = false
	SideQuestFrame.Interactable = false
end

tombolMainQuest.MouseButton1Click:Connect(kliktombolmenujumainquest)