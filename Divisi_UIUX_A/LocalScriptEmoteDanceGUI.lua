local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Sound = script.Parent:WaitForChild("Click")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local EmoteModule = require(ReplicatedStorage:WaitForChild("ModuleEmotes"))

local mainFrame = script.Parent
local optionFrame = mainFrame:WaitForChild("OptionFrame")
local emoteFrame = mainFrame:WaitForChild("Emote")
local danceFrame = mainFrame:WaitForChild("Dance")

emoteFrame.Visible = true
danceFrame.Visible = false
emoteFrame.BackgroundTransparency = 1
danceFrame.BackgroundTransparency = 1

local emoteButton = optionFrame:WaitForChild("EmoteButton")
local danceButton = optionFrame:WaitForChild("DanceButton")

-- Simpan warna original dari template option buttons
local emoteIdleColor = emoteButton.BackgroundColor3
local emoteIdleTextColor = emoteButton.TextColor3
local danceIdleColor = danceButton.BackgroundColor3
local danceIdleTextColor = danceButton.TextColor3

-- Warna selected bisa diset di sini atau pakai warna berbeda
local selectedColor = Color3.fromRGB(255, 255, 255)
local selectedTextColor = Color3.fromRGB(65, 67, 69)

local selectedOption = emoteButton
selectedOption.BackgroundColor3 = selectedColor
selectedOption.TextColor3 = selectedTextColor

local function toggleFrame(category)
	if category == "Emote" then
		TweenService:Create(danceFrame, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
		task.wait(0.1)
		danceFrame.Visible = false
		emoteFrame.Visible = true
		TweenService:Create(emoteFrame, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
	elseif category == "Dance" then
		TweenService:Create(emoteFrame, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
		task.wait(0.1)
		emoteFrame.Visible = false
		danceFrame.Visible = true
		TweenService:Create(danceFrame, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
	end
end

local function selectOption(button)
	if selectedOption then
		-- Kembalikan ke warna original masing-masing button
		if selectedOption == emoteButton then
			TweenService:Create(selectedOption, TweenInfo.new(0.15), {
				BackgroundColor3 = emoteIdleColor,
				TextColor3 = emoteIdleTextColor
			}):Play()
		else
			TweenService:Create(selectedOption, TweenInfo.new(0.15), {
				BackgroundColor3 = danceIdleColor,
				TextColor3 = danceIdleTextColor
			}):Play()
		end
	end
	selectedOption = button
	TweenService:Create(selectedOption, TweenInfo.new(0.15), {
		BackgroundColor3 = selectedColor,
		TextColor3 = selectedTextColor
	}):Play()
end

emoteButton.MouseButton1Click:Connect(function()
	Sound:Play()
	selectOption(emoteButton)
	toggleFrame("Emote")
end)

danceButton.MouseButton1Click:Connect(function()
	Sound:Play()
	selectOption(danceButton)
	toggleFrame("Dance")
end)

local selectedCategoryButton = nil

local function populateButtons(frame, categoryData, animator)
	local loadedTracks = {}

	for _, child in pairs(frame:GetChildren()) do
		if (child:IsA("TextButton") or child:IsA("ImageButton")) and child.Name ~= "Template" then
			child:Destroy()
		end
	end

	local template = frame:FindFirstChild("Template")
	if not template then
		warn("Template ga ketemu di "..frame.Name)
		return
	end
	template.Visible = false

	-- Simpan warna original dari template untuk hover effects
	local templateIdleColor = template.BackgroundColor3
	local templateIdleTextColor = template.TextColor3

	-- Hitung warna hover/pressed dari template (sedikit lebih terang/gelap)
	local function adjustColor(color, amount)
		return Color3.new(
			math.clamp(color.R + amount, 0, 1),
			math.clamp(color.G + amount, 0, 1),
			math.clamp(color.B + amount, 0, 1)
		)
	end

	local templateHoverColor = adjustColor(templateIdleColor, 0.05)
	local templatePressedColor = adjustColor(templateIdleColor, -0.05)

	for name, animationId in pairs(categoryData) do
		local button = template:Clone()
		button.Name = name
		button.Text = name
		button.Visible = true
		button.Parent = frame

		-- TIDAK hardcode warna, pakai template color
		-- Button akan pakai warna dari template secara otomatis

		local animation = Instance.new("Animation")
		animation.AnimationId = animationId
		local track = animator:LoadAnimation(animation)
		track.Looped = true
		track:SetAttribute("IsEmote", true)
		loadedTracks[name] = track

		button.MouseEnter:Connect(function()
			
			if selectedCategoryButton ~= button then
				button.BackgroundColor3 = templateHoverColor
			end
		end)
		button.MouseLeave:Connect(function()
			if selectedCategoryButton ~= button then
				button.BackgroundColor3 = templateIdleColor
			end
		end)
		button.MouseButton1Down:Connect(function()
			if selectedCategoryButton ~= button then
				button.BackgroundColor3 = templatePressedColor
			end
		end)
		button.MouseButton1Up:Connect(function()
			if selectedCategoryButton ~= button then
				button.BackgroundColor3 = templateHoverColor
			end
		end)

		button.MouseButton1Click:Connect(function()
			Sound:Play()
			if selectedCategoryButton == button then
				selectedCategoryButton.BackgroundColor3 = templateIdleColor
				selectedCategoryButton.TextColor3 = templateIdleTextColor
				selectedCategoryButton = nil

				-- Stop semua animation dengan fade
				for _, t in pairs(animator:GetPlayingAnimationTracks()) do
					t:Stop(0.3)
				end

				-- Reset pose character
				task.wait(0.1)
				local humanoid = animator.Parent
				if humanoid and humanoid:IsA("Humanoid") then
					humanoid:ChangeState(Enum.HumanoidStateType.Landed)
				end
				return
			end

			if selectedCategoryButton then
				selectedCategoryButton.BackgroundColor3 = templateIdleColor
				selectedCategoryButton.TextColor3 = templateIdleTextColor
			end

			selectedCategoryButton = button
			button.BackgroundColor3 = selectedColor
			button.TextColor3 = selectedTextColor

			-- Stop animation lama dengan fade
			for _, t in pairs(animator:GetPlayingAnimationTracks()) do
				t:Stop(0.2)
			end

			-- Play animation baru
			track:Play(0.2)
		end)
	end
end

local function setupCharacter(char)
	local humanoid = char:WaitForChild("Humanoid")
	local animator = humanoid:WaitForChild("Animator")

	-- Reset selected button pas respawn
	if selectedCategoryButton then
		local template = selectedCategoryButton.Parent:FindFirstChild("Template")
		if template then
			selectedCategoryButton.BackgroundColor3 = template.BackgroundColor3
			selectedCategoryButton.TextColor3 = template.TextColor3
		end
		selectedCategoryButton = nil
	end

	populateButtons(emoteFrame, EmoteModule.Emote, animator)
	populateButtons(danceFrame, EmoteModule.Dance, animator)
end

setupCharacter(character)

player.CharacterAdded:Connect(setupCharacter)



-- Batalkan emote/dance ketika player lompat
local humanoid = character:WaitForChild("Humanoid")

humanoid.StateChanged:Connect(function(old, new)
	if new == Enum.HumanoidStateType.Jumping then

		-- Stop semua animasi emote/dance
		for _, track in pairs(humanoid.Animator:GetPlayingAnimationTracks()) do
			if track:GetAttribute("IsEmote") then
				track:Stop(0.2)
			end
		end

		-- Reset tombol yang sedang terpilih
		if selectedCategoryButton then
			local template = selectedCategoryButton.Parent:FindFirstChild("Template")
			if template then
				selectedCategoryButton.BackgroundColor3 = template.BackgroundColor3
				selectedCategoryButton.TextColor3 = template.TextColor3
			end
			selectedCategoryButton = nil
		end
	end
end)



