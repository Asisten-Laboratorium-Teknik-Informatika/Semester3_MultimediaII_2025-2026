local UserInputService = game:GetService("UserInputService")

local mapiconpress = script.Parent:WaitForChild("MapIconPressed")
local mapicon = script.Parent:WaitForChild("MapIcon")
local Sound = script.Parent:WaitForChild("Click")
local makasar = script.Parent:WaitForChild("MapKasar")
local ContMap = script.Parent:WaitForChild("ContainerMap")


local function openMap()
	Sound:Play()

	mapicon.Visible = false
	mapicon.Interactable = false
	mapicon.Active = false

	mapiconpress.Visible = true
	mapiconpress.Interactable = true
	mapiconpress.Active = true

	makasar.Position = UDim2.new(0.3, 0, -1, 0)
	makasar.Visible = true 
	makasar.Interactable = true
	makasar.Active = true

	makasar:TweenPosition(
		UDim2.new(0.3, 0, 0.1, 0),
		"Out",
		"Quad",
		1,
		true
	)

	ContMap.Position = UDim2.new(0, 0, -0.5, 0)
	ContMap.Visible = true 
	ContMap.Interactable = true
	ContMap.Active = true

	ContMap:TweenPosition(
		UDim2.new(0, 0, 0, 0),
		"Out",
		"Quad",
		1,
		true
	)
end


local function closeMap()
	Sound:Play()

	mapiconpress.Visible = false
	mapiconpress.Interactable = false
	mapiconpress.Active = false

	mapicon.Visible = true
	mapicon.Interactable = true
	mapicon.Active = true

	makasar:TweenPosition(
		UDim2.new(0.3, 0, -1, 0),
		"In",
		"Quad",
		1,
		true
	)

	ContMap:TweenPosition(
		UDim2.new(0, 0, -1, 0),
		"In",
		"Quad",
		1,
		true
	)

	task.wait(1)
	makasar.Visible = false 
	makasar.Interactable = false
	makasar.Active = false

	ContMap.Visible = false 
	ContMap.Interactable = false
	ContMap.Active = false
end


mapicon.MouseButton1Click:Connect(openMap)
mapiconpress.MouseButton1Click:Connect(closeMap)

-- agar player bisa close map langsung setelah klik diluar map, biar cepet aja
ContMap.MouseButton1Click:Connect(function()
	closeMap()
end)

-- shortcut M buat close/open map
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	
	if input.KeyCode == Enum.KeyCode.M 
	and not (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) 
	or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)) then
		if ContMap.Visible then
			closeMap()
		else
			openMap()
		end
	end
end)

