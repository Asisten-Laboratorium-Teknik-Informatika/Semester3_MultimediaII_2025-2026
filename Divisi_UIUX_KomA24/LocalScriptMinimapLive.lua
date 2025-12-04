local cs = game:GetService('CollectionService')
local run = game:GetService('RunService')

local player = game:GetService('Players').LocalPlayer
local vp = script.Parent:WaitForChild('ViewportFrame')

local objname = 'obj'
local height = 30
local playercolor = Color3.fromRGB(129, 215, 255)
local objcolor = Color3.fromRGB(255, 255, 255)

local cam = Instance.new('Camera')
cam.Parent = vp
cam.CFrame = CFrame.new(0, height, 0) * CFrame.Angles(math.rad(-90), 0, 0)

local pl = Instance.new('Part')
pl.Color = playercolor
pl.Parent = vp
pl.Position = Vector3.zero
pl.Size = Vector3.one * 2

vp.CurrentCamera = cam

for _, obj: Model in cs:GetTagged(objname) do
	local clone = obj:Clone()
	clone.Parent = vp
end

run.Heartbeat:Connect(function()
	pl.Position = player.Character.PrimaryPart.Position
	cam.CFrame = player.Character:GetPivot() * CFrame.new(0, height, 0) * CFrame.Angles(math.rad(-90), 0, 0)
end)