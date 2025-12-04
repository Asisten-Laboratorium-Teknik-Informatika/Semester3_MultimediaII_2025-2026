local Players = game:GetService("Players")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Buat sound di HumanoidRootPart
local jumpSound = Instance.new("Sound")
jumpSound.SoundId = "rbxassetid://2428506580" -- asset ID lompat
jumpSound.Volume = 0.05
jumpSound.Parent = character:WaitForChild("HumanoidRootPart")

-- Event saat lompat
humanoid.Jumping:Connect(function(active)
	if active then
		jumpSound:Play()
	end
end)