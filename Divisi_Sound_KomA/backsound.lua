-- Buat sound ambient
local ambientSound = Instance.new("Sound")
ambientSound.SoundId = "rbxassetid://9119383684" -- ID musik suasana
ambientSound.Volume = 0.05 -- atur volume sesuai kebutuhan
ambientSound.Looped = true -- putar terus menerus
ambientSound.Playing = true
ambientSound.Parent = game.Workspace -- suara di dunia game

-- Mulai memutar
ambientSound:Play()