local tombolEmoji = script.Parent:WaitForChild("EmojiButton")
local tombolEmojiPressed = script.Parent:WaitForChild("EmojiButtonPressed")
local tombolPiala = script.Parent:WaitForChild("PialaButton")
local tombolPialaPressed = script.Parent:WaitForChild("PialaButtonPressed")
local tombolCaraDapatUang = script.Parent:WaitForChild("PlusMoney")
local tombolCaraDapatUangPressed = script.Parent:WaitForChild("PlusMoneyPressed")
local tombolQuest = script.Parent:WaitForChild("QuestButton")
local tombolQuestPressed = script.Parent:WaitForChild("QuestButtonPressed")


local Sound = script.Parent:WaitForChild("Click")


local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local emoteGui = playerGui:WaitForChild("EmoteDanceGui")
local mainFrameEmoji = emoteGui:WaitForChild("EmoteFrame")

local framebatalemote = playerGui.EmoteDanceGui.CancelEmojiFrameButton:WaitForChild("cancelEmojiButton")
local cancelFolder = playerGui.EmoteDanceGui:WaitForChild("CancelEmojiFrameButton")

local AchieveScreenGUI = playerGui:WaitForChild("Achievement")
local frameAchieve = playerGui.Achievement:WaitForChild("AchievementFrame")
local backbuttonAchieveFrame = frameAchieve:WaitForChild("BackAchieve")


local QuestScreenGUI = playerGui:WaitForChild("Quest")
local frameMainQuest = playerGui.Quest:WaitForChild("Main Quest")
local frameSideQuest = playerGui.Quest:WaitForChild("Side Quest")



local function klikTombolEmojiPasbukamenulain()
	mainFrameEmoji:TweenPosition(
		UDim2.new(1.2, 0, 0.45, 0),
		"In",
		"Quad",
		1,
		true
	)

	task.wait(1)
	tombolEmoji.Active = true
	tombolEmoji.Interactable = true
	tombolEmoji.Visible = true

	tombolEmojiPressed.Active = false
	tombolEmojiPressed.Interactable = false
	tombolEmojiPressed.Visible = false

	emoteGui.Enabled = false
	mainFrameEmoji.Visible = false
end

local function klikTombolEmoji()
	Sound:Play()
	emoteGui.Enabled = true
	mainFrameEmoji.Visible = true
	--framebatalemote.Visible = true
	
	tombolEmoji.Active = false
	tombolEmoji.Interactable = false
	tombolEmoji.Visible = false
	
	tombolEmojiPressed.Active = true
	tombolEmojiPressed.Interactable = true
	tombolEmojiPressed.Visible = true
	
	mainFrameEmoji.Position = UDim2.new(1.2, 0, 0.45, 0)
	mainFrameEmoji:TweenPosition(
		UDim2.new(0.85, 0, 0.45, 0),
		"Out",
		"Quad",
		1,
		true
	)
	
end

tombolEmoji.MouseButton1Click:Connect(klikTombolEmoji)

local function klikTombolEmojiPressed()
	Sound:Play()
		
	mainFrameEmoji:TweenPosition(
		UDim2.new(1.2, 0, 0.45, 0),
		"In",
		"Quad",
		1,
		true
	)
	
	task.wait(1)
	tombolEmoji.Active = true
	tombolEmoji.Interactable = true
	tombolEmoji.Visible = true
	
	tombolEmojiPressed.Active = false
	tombolEmojiPressed.Interactable = false
	tombolEmojiPressed.Visible = false
	
	emoteGui.Enabled = false
	mainFrameEmoji.Visible = false

end

tombolEmojiPressed.MouseButton1Click:Connect(klikTombolEmojiPressed)
framebatalemote.MouseButton1Click:Connect(klikTombolEmojiPressed)

for _, button in ipairs(cancelFolder:GetChildren()) do
	if button:IsA("ImageButton") then
		button.MouseButton1Click:Connect(function()
			klikTombolEmojiPressed() -- atau fungsi apapun untuk membatalkan
		end)
	end
end





local function klikTombolPiala()
	Sound:Play()
	tombolPiala.Active = false
	tombolPiala.Interactable = false
	tombolPiala.Visible = false
	
	tombolPialaPressed.Active = true
	tombolPialaPressed.Interactable = true
	tombolPialaPressed.Visible = true
	
	frameAchieve.Position = UDim2.new(0, 0, 1, 0)
	frameAchieve:TweenPosition(
		UDim2.new(0, 0, 0, 0),
		"Out",
		"Quad",
		1,
		true
	)
	
	AchieveScreenGUI.Enabled = true
	
	task.wait(1)
	
	
	playerGui:WaitForChild("EmoteDanceGui").Enabled = false
	playerGui:WaitForChild("CustomInventoryUI").Enabled = false
	playerGui:WaitForChild("Map UI").Enabled = false
	playerGui:WaitForChild("Mute Ui").Enabled = false
	playerGui:WaitForChild("HudBarAtasKanan").Enabled = false
	
	
	
	klikTombolEmojiPasbukamenulain()
	
end

tombolPiala.MouseButton1Click:Connect(klikTombolPiala)

local function klikTombolPialaPressed()
	--Sound:Play()
	tombolPiala.Active = true
	tombolPiala.Interactable = true
	tombolPiala.Visible = true
	
	tombolPialaPressed.Active = false
	tombolPialaPressed.Interactable = false
	tombolPialaPressed.Visible = false
	
	frameAchieve:TweenPosition(
		UDim2.new(0, 0, 1.2, 0),
		"In",
		"Quad",
		1,
		true
	)
	
	AchieveScreenGUI.Enabled = false
	
	
	
	--playerGui:WaitForChild("EmoteDanceGui").Enabled = false
	playerGui:WaitForChild("CustomInventoryUI").Enabled = true
	playerGui:WaitForChild("Map UI").Enabled = true
	playerGui:WaitForChild("Mute Ui").Enabled = true
	playerGui:WaitForChild("HudBarAtasKanan").Enabled = true

	
	
end

tombolPialaPressed.MouseButton1Click:Connect(klikTombolPialaPressed)
--backbuttonAchieveFrame.MouseButton1Click:Connect(klikTombolPialaPressed)






local function klikTombolCaraDapatUang()
	Sound:Play()
	
	tombolCaraDapatUang.Active = false
	tombolCaraDapatUang.Interactable = false
	tombolCaraDapatUang.Visible = false
	
	tombolCaraDapatUangPressed.Active = true
	tombolCaraDapatUangPressed.Interactable = true
	tombolCaraDapatUangPressed.Visible = true
	
	klikTombolEmojiPasbukamenulain()
end
tombolCaraDapatUang.MouseButton1Click:Connect(klikTombolCaraDapatUang)

local function klikTombolCaraDapatUangPressed()
	Sound:Play()
	tombolCaraDapatUang.Active = true
	tombolCaraDapatUang.Interactable = true
	tombolCaraDapatUang.Visible = true

	tombolCaraDapatUangPressed.Active = false
	tombolCaraDapatUangPressed.Interactable = false
	tombolCaraDapatUangPressed.Visible = false
end
tombolCaraDapatUangPressed.MouseButton1Click:Connect(klikTombolCaraDapatUangPressed)




local function klikTombolQuest()
	Sound:Play()
	
	frameMainQuest.Position = UDim2.new(0, 0, -1, 0)
	frameMainQuest:TweenPosition(
		UDim2.new(0, 0, 0, 0),
		"Out",
		"Quad",
		1,
		true
	)
	
	frameSideQuest.Position = UDim2.new(0, 0, -1, 0)
	frameSideQuest:TweenPosition(
		UDim2.new(0, 0, 0, 0),
		"Out",
		"Quad",
		1,
		true
	)
	
	QuestScreenGUI.Enabled = true
	task.wait(1)
	
	tombolQuest.Active = false
	tombolQuest.Interactable = false
	tombolQuest.Visible = false
	
	playerGui:WaitForChild("EmoteDanceGui").Enabled = false
	playerGui:WaitForChild("CustomInventoryUI").Enabled = false
	playerGui:WaitForChild("Map UI").Enabled = false
	playerGui:WaitForChild("Mute Ui").Enabled = false
	playerGui:WaitForChild("HudBarAtasKanan").Enabled = false
	
	

	tombolQuestPressed.Active = true
	tombolQuestPressed.Interactable = true
	tombolQuestPressed.Visible = true
	
	klikTombolEmojiPasbukamenulain()
end

tombolQuest.MouseButton1Click:Connect(klikTombolQuest)

local function klikTombolQuestPressed()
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

	task.wait(1)
	
	tombolQuest.Active = true
	tombolQuest.Interactable = true
	tombolQuest.Visible = true
	
	QuestScreenGUI.Enabled = false

	tombolQuestPressed.Active = false
	tombolQuestPressed.Interactable = false
	tombolQuestPressed.Visible = false
	
end

tombolQuestPressed.MouseButton1Click:Connect(klikTombolQuestPressed)