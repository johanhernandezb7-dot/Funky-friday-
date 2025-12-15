-- FUNKY FRIDAY – MOBILE MODE (NORMAL)

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

pcall(function()
	local gs = UserSettings().GameSettings
	gs.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
	settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)

Lighting.GlobalShadows = false
Lighting.Brightness = 1
Lighting.FogEnd = 9e9
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0

for _, v in pairs(Lighting:GetChildren()) do
	if v:IsA("PostEffect") then
		v.Enabled = false
	end
end

for _, v in pairs(workspace:GetDescendants()) do
	if v:IsA("BasePart") then
		v.CastShadow = false
		v.Reflectance = 0
	elseif v:IsA("ParticleEmitter")
	or v:IsA("Trail")
	or v:IsA("Smoke")
	or v:IsA("Fire")
	or v:IsA("Sparkles")
	or v:IsA("Beam") then
		v.Enabled = false
	end
end

UserInputService.TouchTapInWorldEnabled = false

RunService.RenderStepped:Connect(function()
	settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
