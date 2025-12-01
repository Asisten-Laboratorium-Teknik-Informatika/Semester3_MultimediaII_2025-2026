local UserInputService = game:GetService("UserInputService")

local gambarvolume = script.Parent:WaitForChild("Volume")
gambarvolume.Image = "rbxassetid://89158925307810"

local gambarvolumeMati = script.Parent:WaitForChild("VolumeMuted")
gambarvolumeMati.Image = "rbxassetid://139585759366129"

local Sound = script.Parent:WaitForChild("Click")

local SEAmbientBird = game.Workspace:WaitForChild("Sound")
--local laguIstanaMaimun = game.Workspace["soundbox_melayu"]:WaitForChild("Sound")
local laguIstanaMaimun1 = game.Workspace:WaitForChild("Jangan_DIhapus! Ini Sound_Melayu"):WaitForChild("Sound_Melayu")
--local laguIstanaMaimun3 = game.Workspace:WaitForChild("lancang-kuning-instrumental-lagu-melayu-riau_J6f4DtSB")

local function putarBGSound()
	Sound:Play()
	
	gambarvolumeMati.Visible = false
	gambarvolumeMati.Interactable = false
	gambarvolumeMati.Active = false
	SEAmbientBird.Volume = 0.05
	--laguIstanaMaimun.Volume = 0.05
	laguIstanaMaimun1.Volume = 0.5
	--laguIstanaMaimun3.Volume = 0.05

	gambarvolume.Visible = true
	gambarvolume.Interactable = true
	gambarvolume.Active = true
end

local function muteBGSound()
	Sound:Play()
	gambarvolume.Visible = false
	gambarvolume.Active = false
	gambarvolume.Interactable = false
	SEAmbientBird.Volume = 0.0

	gambarvolumeMati.Visible = true
	gambarvolumeMati.Active = true
	gambarvolumeMati.Interactable = true
	
	--laguIstanaMaimun.Volume = 0.0
	laguIstanaMaimun1.Volume = 0.0
	--laguIstanaMaimun3.Volume = 0.0
end

gambarvolume.MouseButton1Click:Connect(muteBGSound)
gambarvolumeMati.MouseButton1Click:Connect(putarBGSound)

isMuted = false

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end

	-- m+shift atau shift +m
	if input.KeyCode == Enum.KeyCode.M and
		(UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
			or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)) then

		isMuted = not isMuted
		if isMuted then
			muteBGSound()
		else
			putarBGSound()
		end
	end
end)