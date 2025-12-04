local button = script.Parent
local Sound = script.Click

button.MouseButton1Click:Connect(function()
	Sound:Play()
end)