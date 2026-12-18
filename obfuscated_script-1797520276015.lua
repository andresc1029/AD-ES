if not game:IsLoaded() then
game.Loaded:Wait()
end
local _0xC9DC = 4
if _0xC9DC > 0 then
task.wait(_0xC9DC)
endif _G.AutoFarmStop then
pcall(_G.AutoFarmStop)
end
local _0x4A40 = game:GetService("Players")
local _0x3D63 = game:GetService("RunService")
local _0x3D8B = game:GetService("UserInputService")
local _0x24C4 = game:GetService("ReplicatedStorage")
local _0x2560 = game:GetService("HttpService")
local _0x3168 = game:GetService("TweenService")
local _0x4D9A = _0x4A40.LocalPlayer
local _0x608A = workspace:WaitForChild("Folders"):WaitForChild("Monsters")
local _0x3510 = workspace:WaitForChild("Folders"):WaitForChild("Debris")
local _0xA2B2 = _0x24C4:WaitForChild("RemoteEvents"):WaitForChild("MainRemoteEvent")
local _0x5AF4 = _0x4D9A.Character or _0x4D9A.CharacterAdded:Wait()
local _0xE809 = _0x5AF4:WaitForChild("HumanoidRootPart")
local _0xE098 = _0x5AF4:WaitForChild("Humanoid")local _0xB6F7 = false
local _0x7DF0 = true
local _0xE023 = true
local _0xB735 = 1.2local _0xAB1C ="NEAREST"local _0x46BB = true
local _0x354D = 0.65
local _0xE1C3 = 420
local _0x15D5 = 5.5
local _0xC918 = 20.0
local _0x5890 = _0x7DF0 and 0.22 or 0.14
local _0xD6AB = 196.2
local _0xDE72 = false
local _0x4F34 = true
local _0x45A5 = 0.15
local _0x9C82 = 16
local _0xC43A = 14
local _0xB498 = 0
local _0xA2C3 = 55local _0x12FF = true
local _0x97D3 = _0x7DF0 and 0.14 or 0.09
local _0xFD33 = 0.02
local _0xEA55 = _0x7DF0 and 0.045 or 0.02
local _0xEDCE = 4
local _0xFFFD = false
local _0xD594 = truelocal _0x3C12 = 35.0
local _0xCA90 = 5.0
local _0x9DD0 = 5.0
local _0xF4EB = 150.0
local _0xD10A = _0x7DF0 and 0.45 or 0.25
local _0xDE11 = 4
local _0xD039 = 3
local _0xC90B = 0
local _0x9A87 = true
local _0x5A20 = _0x7DF0 and 0.12 or 0.06
local _0x2637 = 0.02
local _0x33D2 = true
local _0xCA80 = true
local _0x1E5B = false
local _0x6EFD = true
local _0x1E43 = _0x7DF0 and 0.11 or 0.05
local _0x4A6F = _0x7DF0 and 2 or 3
local _0xF5B1 = _0x7DF0 and 0.035 or 0.02
local _0xBFA3 = _0x7DF0 and 0.075 or 0.03
local _0xDE7F = 0.015
local _0x2D7A = _0x7DF0 and 0.05 or 0.025
local _0x728C = true
local _0xB956 = 8.5
local _0x0F91 = 1.0
local _0xECCF = 2.0
local _0x4D9E = 120.0
local _0x874C = 0.35
local _0x990A = _0x7DF0 and 0.1 or 0.06
local _0xA612 = 0.01
local _0x7C0A = 0.6
local _0xC11F = true
local _0x4D42 = 1.5
local _0x26E1 = false
local _0xAD4C ="AutoFarm_RemoteUI_Config.json"local _0x30EB ="__AutoFarmRemoteSavedConfig"local _0xE0F5 = true
local _0x602D = 280
local _0xE3BD = 4
local _0x5905 = 2
local _0xE4BC = 1.5
local _0x6AB7 = 0.35
local _0x7BBD = true
local _0xAF11 = {3.5, 5.5, 7.5, 9.5}
local _0x7E04 = _0x7DF0 and 20 or 32
local _0x4A89 = {8, 14, 22, 32, 45, 60}
local _0xB0F9 = _0x7DF0 and 12 or 16local _0x8762 = 2
local _0x2AA1 = nil
local _0x395B = _0x7DF0 and 0.9 or 0.5local _0x71CF = truelocal _0x4688 = 6990129309
local _0xE3AB = false
local _0x8AA4 = 0.85
local _0x79E7 = 1.4
local _0xBA56 = true
local _0x221F = truelocal _0x6E6A = {
["Christmas Monarch"] = true,
["Christmas Nightmare"] = true,
["Gingerbread Alter"] = true,
}
local _0xF62C = {
{ name ="Spot_1", cframe = CFrame.new(-899.852, -28.430, -1334.399) * CFrame.fromOrientation(math.rad(-4.9), math.rad(-269.5), 0), fov = 70.0 },
{ name ="Spot_2", cframe = CFrame.new(-977.651, -12.878, -1270.020) * CFrame.fromOrientation(math.rad(-17.2), math.rad(-124.4), 0), fov = 70.0 },
{ name ="Spot_3", cframe = CFrame.new(-1037.536, -20.897, -1182.877) * CFrame.fromOrientation(math.rad(-17.1), math.rad(-194.4), 0), fov = 70.0 },
{ name ="Spot_4", cframe = CFrame.new(-1071.347, 11.254, -883.417) * CFrame.fromOrientation(math.rad(-21.6), math.rad(-148.3), 0), fov = 70.0 },
{ name ="Spot_5", cframe = CFrame.new(-1131.491, 25.114, -442.805) * CFrame.fromOrientation(math.rad(-10.1), math.rad(-66.6), 0), fov = 70.0 },
{ name ="Spot_6", cframe = CFrame.new(-775.684, 19.422, -528.116) * CFrame.fromOrientation(math.rad(-4.8), math.rad(-156.6), 0), fov = 70.0 },
{ name ="Spot_7", cframe = CFrame.new(-966.648, 8.971, -349.791) * CFrame.fromOrientation(math.rad(-6.5), math.rad(-140.7), 0), fov = 70.0 },
{ name ="Spot_8", cframe = CFrame.new(-894.548, 9.414, -118.722) * CFrame.fromOrientation(math.rad(-3.4), math.rad(-90.6), 0), fov = 70.0 },
{ name ="Spot_9", cframe = CFrame.new(-636.946, 61.902, -84.407) * CFrame.fromOrientation(math.rad(-42.2), math.rad(-36.0), 0), fov = 70.0 },
{ name ="Spot_10", cframe = CFrame.new(-413.861, 54.900, -165.438) * CFrame.fromOrientation(math.rad(-17.2), math.rad(-89.1), 0), fov = 70.0 },
}local _0xE0EE = true
local _0x7E42 = true
local _0x9BD5 = false
local _0x8622 = false
local _0x2253 = tick()
local _0x2B13 = (_0xC90B <= 0)
local _0x5267 = {}
local _0x2491 = {}
local _0x7F32 = {}
local _0x64D8 = setmetatable({}, {__mode ="k"})
local _0x51B4 = {}
local _0x5704 = setmetatable({}, {__mode ="k"})
local _0x2902 = {}
local _0xE974 = false
local _0x58A1 = nil
local _0x5B1D, _0x3CD0
local _0x149D, _0xEDAD, _0x35CC = 0, 0, 0
local _0xBF9E = Vector3.zero
local _0x299B = {}
local _0xC62F = setmetatable({}, {__mode ="k"})
local _0x6277 = 0
local _0x364D = false
local _0x1617 = 0
local _0x1F81 = 1
local _0x6CBF = nil
local _0x9CEE = 0
local _0xA9D2 = 1
local _0xCCB7 = 0
local _0x585F = false
local _0x5491 = nil
local _0x10B3 = nillocal function _0xA68D(signal, fn)
local _0x1E5D = signal:Connect(fn)
_0x5267[#_0x5267 + 1] = _0x1E5D
return _0x1E5D
end
local function _0xFE81()
for _, _0x1E5D in ipairs(_0x2491) do
pcall(function() _0x1E5D:Disconnect() end)
end
table.clear(_0x2491)
end
local function _0x1E72(signal, fn)
local _0x1E5D = signal:Connect(fn)
_0x2491[#_0x2491 + 1] = _0x1E5D
return _0x1E5D
end
local function _0xE874()
return _0x7E42
and _0x5AF4 ~= nil
and _0x5AF4.Parent ~= nil
and _0xE809 ~= nil
and _0xE809.Parent ~= nil
and _0xE098 ~= nil
and _0xE098.Parent ~= nil
and _0xE098.Health > 0
endlocal _0x6F3D = nil
local _0xEED2 = 70
local _0xFB5C = false
local _0x52BC ="AutoFarm_FreeCamTourLock"local function _0xFD94()
if _0xFB5C then
_0xFB5C = false
pcall(function()
_0x3D63:UnbindFromRenderStep(_0x52BC)
end)
end
end
local function _0x82D0()
if _0xFB5C then return end
_0xFB5C = true
_0x3D63:BindToRenderStep(_0x52BC, Enum.RenderPriority.Camera.Value + 1, function()
if not _0xE0EE or _0x9BD5 or not _0x71CF or not _0x585F then
return
end
local _0x4641 = workspace.CurrentCamera
if not _0x4641 then return end
if _0x4641.CameraType ~= Enum.CameraType.Scriptable then
_0x4641.CameraType = Enum.CameraType.Scriptable
end
if not _0x5491 and _0x6F3D then
_0x4641.CFrame = _0x6F3D
_0x4641.FieldOfView = _0xEED2
end
end)
end
local function _0xE243()
if _0x5491 then
pcall(function() _0x5491:Cancel() end)
_0x5491 = nil
end
end
local function _0xCBB7()
_0xE243()
_0xFD94()
_0x6F3D = nil
if _0x585F then
_0x585F = false
local _0x4641 = workspace.CurrentCamera
if _0x4641 then
pcall(function()
_0x4641.CameraType = Enum.CameraType.Custom
_0x4641.FieldOfView = 70
end)
end
end
end
local function _0xAD48()
if game.PlaceId ~= _0x4688 then
return false
end
if _0xE3AB then
local _0x21C8 = workspace:FindFirstChild("BossSpawner2", true)
if not _0x21C8 then
return false
end
end
for _, m in ipairs(_0x608A:GetChildren()) do
if _0x6E6A[m.Name] then
return true
end
end
return false
end
local function _0x64E9(sweepCount)
local _0xA39A = #_0xF62C
if _0xA39A == 0 then return 1 end
local _0xAEC1 = sweepCount + 1if _0xBA56 then
return ((_0xAEC1 - 1) % _0xA39A) + 1
end
return math.clamp(_0xAEC1, 1, _0xA39A)
end
local function _0x11E4(spot, instant)
if not spot or not _0x71CF or not _0xE0EE or _0x9BD5 then
return
end
local _0x4641 = workspace.CurrentCamera
if not _0x4641 then return end
_0xE243()
_0x585F = true
_0x6F3D = spot.cframe
_0xEED2 = spot.fov or 70
_0x4641.CameraType = Enum.CameraType.Scriptable
_0x82D0()
if instant or _0x79E7 <= 0 then
_0x4641.CFrame = spot.cframe
_0x4641.FieldOfView = spot.fov or 70
return
end
local _0x75E5 = TweenInfo.new(_0x79E7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local _0xDD5B = _0x3168:Create(_0x4641, _0x75E5, {
CFrame = spot.cframe,
FieldOfView = spot.fov or 70,
})
_0x5491 = _0xDD5B
_0xDD5B.Completed:Connect(function(state)
if _0x5491 == _0xDD5B then
_0x5491 = nil
end
if state == Enum.PlaybackState.Completed and _0x585F and _0x71CF then
_0x4641.CFrame = spot.cframe
_0x4641.FieldOfView = spot.fov or 70
end
end)
_0xDD5B:Play()
end
local function _0x5F1B(enabled: boolean)
_0x71CF = (enabled == true)
if not _0x71CF then
_0xCBB7()
elseif _0xAD48() and #_0xF62C > 0 then
_0xA9D2 = _0x221F and _0x64E9(_0xCCB7) or _0xA9D2
_0x11E4(_0xF62C[_0xA9D2], false)
else
_0xCBB7()
end
if type(_0x10B3) =="function"then
pcall(_0x10B3)
end
endlocal function _0xB7E7(_0xC43B)
if not _0xC43B:IsA("BasePart") or _0x5704[_0xC43B] ~= nil then
return
end
_0x5704[_0xC43B] = _0xC43B.CanCollide
_0x51B4[#_0x51B4 + 1] = _0xC43B
end
local function _0x8809()
for _0xC43B, originalState in pairs(_0x5704) do
if _0xC43B and _0xC43B.Parent then
pcall(function() _0xC43B.CanCollide = originalState end)
end
end
end
local function _0x5901()
if _0x8622 then
_0x8622 = false
_0x8809()
_0x58A1 = nil
_0xBF9E = Vector3.zero
if _0xE098 and _0xE098.Parent then
_0xE098.PlatformStand = false
_0xE098.AutoRotate = true
end
if _0xE809 and _0xE809.Parent then
pcall(function()
_0xE809.AssemblyLinearVelocity = Vector3.zero
_0xE809.AssemblyAngularVelocity = Vector3.zero
end)
end
end
end
local function _0x991A()
if not _0x8622 then
_0x8622 = true
if _0xE098 and _0xE098.Parent then
_0xE098.PlatformStand = true
_0xE098.AutoRotate = false
end
end
endlocal function _0xD48B(message)
if not _0x7E42 then return end
_0x7E42 = false
_0x8622 = false
_0x58A1 = nil
_0xBF9E = Vector3.zero
_0x364D = false
_0x5B1D = nil
_0x3CD0 = nil
_0x8809()
if _0xDE72 then
workspace.Gravity = _0xD6AB
end
if _0xE098 and _0xE098.Parent then
pcall(function()
_0xE098.PlatformStand = false
_0xE098.AutoRotate = true
end)
end
if message and _0xB6F7 then
print(message)
end
end
local function _0x6C23(message)
if not _0xE0EE and not _0x7E42 then return end
_0x9BD5 = true
_0xE0EE = false
_0x7E42 = false
_0x8622 = false
_0xCBB7()
if _G.AutoFarmStop == _0x6C23 then
_G.AutoFarmStop = nil
end
for _, _0x1E5D in ipairs(_0x5267) do
pcall(function() _0x1E5D:Disconnect() end)
end
_0xFE81()
for _, _0x1E5D in pairs(_0x7F32) do
pcall(function() _0x1E5D:Disconnect() end)
end
table.clear(_0x5267)
table.clear(_0x7F32)
table.clear(_0x2902)
_0xE974 = false
_0x8809()
if _0xDE72 then
workspace.Gravity = _0xD6AB
end
if _0xE098 and _0xE098.Parent then
_0xE098.PlatformStand = false
_0xE098.AutoRotate = true
end
if _0xE809 and _0xE809.Parent then
pcall(function()
_0xE809.AssemblyLinearVelocity = Vector3.zero
_0xE809.AssemblyAngularVelocity = Vector3.zero
end)
end
if _0x6CBF and _0x6CBF.Parent then
pcall(function() _0x6CBF:Destroy() end)
_0x6CBF = nil
end
_0x58A1 = nil
_0xBF9E = Vector3.zero
_0x364D = false
print(message or"[AutoFarm] Detenido.")
end
_G.AutoFarmStop = _0x6C23local function _0xC7D8(newChar)
if not _0xE0EE or _0x9BD5 or not newChar then
return
end
_0xFE81()
table.clear(_0x51B4)
_0x5704 = setmetatable({}, {__mode ="k"})
_0x5AF4 = newChar
_0xE809 = _0x5AF4:WaitForChild("HumanoidRootPart", 15)
_0xE098 = _0x5AF4:WaitForChild("Humanoid", 15)
if not _0xE0EE or _0x9BD5 or not _0xE809 or not _0xE098 then
return
end
for _, _0xC43B in ipairs(_0x5AF4:GetDescendants()) do
_0xB7E7(_0xC43B)
end
_0x1E72(_0x5AF4.DescendantAdded, function(d)
_0xB7E7(d)
end)
_0x1E72(_0xE098.Died, function()
_0xD48B("[AutoFarm] Personaje muerto, esperando reaparicion...")
end)
_0x1E72(_0x5AF4.AncestryChanged, function(_, parent)
if not parent then
_0xD48B("[AutoFarm] Personaje removido, esperando reaparicion...")
end
end)
if _0xDE72 then
workspace.Gravity = 0
end
_0x2253 = tick()
_0x2B13 = (_0xC90B <= 0)
if _0xC90B > 0 then
task.delay(_0xC90B, function()
if _0xE0EE and _0x7E42 then
_0x2B13 = true
end
end)
end
_0x5B1D = nil
_0x3CD0 = nil
_0x58A1 = nil
_0xBF9E = Vector3.zero
_0x8622 = false
_0x364D = false
_0x1617 = 0
_0xEDAD = 0
_0x35CC = 0
_0x149D = tick()
_0x7E42 = true
if _0xB6F7 then
print("[AutoFarm] Reactivado en nuevo personaje.")
end
end
_0xC7D8(_0x5AF4)
_0xA68D(_0x4D9A.CharacterAdded, function(newChar)
if not _0xE0EE or _0x9BD5 then
return
end
_0x9CEE += 1
local _0xA407 = _0x9CEE
_0xD48B()
if not _0xE023 then
_0x6C23("[AutoFarm] Personaje reaparecio, detenido.")
return
end
if _0xB735 > 0 then
task.wait(_0xB735)
end
if _0xE0EE and not _0x9BD5 and _0x9CEE == _0xA407 and newChar.Parent then
_0xC7D8(newChar)
end
end)local function _0xFEC8()
_0xE974 = (next(_0x2902) ~= nil)
end
local function _0xEDC6(_0xC43B)
return _0xC43B:IsA("PartOperation")
or (_0xC43B:IsA("Part") and _0xC43B.Shape == Enum.PartType.Cylinder)
end
local function _0x731A(inst)
if inst.Name ~="Telegraph"or not inst:IsA("BasePart") then
return
end
local _0x8E63 = 1
if inst:IsA("PartOperation") then
_0x8E63 = 2
elseif _0xEDC6(inst) then
_0x8E63 = 3
end
_0x2902[inst] = _0x8E63
_0xE974 = true
if _0xB6F7 then
print("[AutoFarm] Zona detectada:", inst.Size)
end
local _0x7675
_0x7675 = inst.AncestryChanged:Connect(function()
if not inst.Parent then
_0x2902[inst] = nil
_0x7F32[inst] = nil
_0xFEC8()
if _0x7675 then _0x7675:Disconnect() end
end
end)
_0x7F32[inst] = _0x7675
end
for _, obj in ipairs(_0x3510:GetChildren()) do
_0x731A(obj)
end
_0xA68D(_0x3510.ChildAdded, _0x731A)
local function _0x30BF(_0xC43B, point, margin, _0x8E63)
local _0x3118 = _0xC43B.Size
local _0x03D6 = _0xC43B.CFrame:PointToObjectSpace(point)
local _0xCBCE, _0x6AEE, _0xA690 = _0x3118.X, _0x3118.Y, _0x3118.Z
local _0x6517 = 1
if _0x6AEE < _0xCBCE then _0x6517 = 2 end
if _0xA690 < (_0x6517 == 1 and _0xCBCE or _0x6AEE) then _0x6517 = 3 end
local _0x6762, _0xCF5B, _0x498E, _0x7F78
if _0x6517 == 1 then
_0x6762, _0xCF5B, _0x498E, _0x7F78 = _0x03D6.Y, _0x03D6.Z, _0x6AEE, _0xA690
elseif _0x6517 == 2 then
_0x6762, _0xCF5B, _0x498E, _0x7F78 = _0x03D6.Z, _0x03D6.X, _0xA690, _0xCBCE
else
_0x6762, _0xCF5B, _0x498E, _0x7F78 = _0x03D6.X, _0x03D6.Y, _0xCBCE, _0x6AEE
end
if _0x8E63 ~= 1 then
local _0xF8AB = (_0x498E > _0x7F78 and _0x498E or _0x7F78) / 2
local _0xCDD1 = _0xF8AB + margin
local _0x25D5 = _0x6762 * _0x6762 + _0xCF5B * _0xCF5B
if _0x8E63 == 2 then
local _0x2D15 = _0xF8AB * _0x6AB7 - margin
if _0x2D15 > 2 and _0x25D5 < _0x2D15 * _0x2D15 then
return false
end
end
return _0x25D5 <= _0xCDD1 * _0xCDD1
end
return math.abs(_0x6762) <= _0x498E / 2 + margin
and math.abs(_0xCF5B) <= _0x7F78 / 2 + margin
end
local function _0x8DE8(point, margin)
if not _0xE974 then
return false
end
for _0xC43B, _0x8E63 in pairs(_0x2902) do
if _0xC43B.Parent and _0x30BF(_0xC43B, point, margin, _0x8E63) then
return true
end
end
return false
endlocal function _0xD18F(bossPos, _0x5E47, marginToUse)
local _0x0E4D, _0x5C72
local _0x355B = marginToUse or (_0xE3BD + _0x5905)
for _, radius in ipairs(_0xAF11) do
for i = 0, _0x7E04 - 1 do
local _0xE9B4 = (i / _0x7E04) * math.pi * 2
local _0x8770 = Vector3.new(
bossPos.X + math.cos(_0xE9B4) * radius,
bossPos.Y + _0xB498,
bossPos.Z + math.sin(_0xE9B4) * radius
)
if not _0x8DE8(_0x8770, _0x355B) then
local _0xF59B = (Vector3.new(_0x8770.X, 0, _0x8770.Z) - Vector3.new(bossPos.X, 0, bossPos.Z)).Magnitude
local _0xD06C = (_0x8770 - _0x5E47).Magnitude
local _0xDD5E = math.abs(_0xF59B - math.min(_0x15D5, radius)) * 2.2 + _0xD06C * 0.55
if not _0x5C72 or _0xDD5E < _0x5C72 then
_0x0E4D = _0x8770
_0x5C72 = _0xDD5E
end
end
end
if _0x0E4D then
return _0x0E4D
end
end
return nil
end
local function _0xB8C3(_0xFC7D)
for _, _0x1129 in ipairs(_0x4A89) do
local _0x0E4D, _0x5C72
for i = 0, _0xB0F9 - 1 do
local _0xE9B4 = (i / _0xB0F9) * math.pi * 2
local _0x8770 = _0xFC7D + Vector3.new(
math.cos(_0xE9B4) * _0x1129,
0,
math.sin(_0xE9B4) * _0x1129
)
if not _0x8DE8(_0x8770, _0xE3BD + _0x5905) then
local _0xDD5E = _0x3CD0
and (_0x8770 - _0x3CD0.Position).Magnitude
or 0
if not _0x5C72 or _0xDD5E < _0x5C72 then
_0x0E4D = _0x8770
_0x5C72 = _0xDD5E
end
end
end
if _0x0E4D then
return _0x0E4D
end
end
return nil
endlocal function _0xD94B(vec, degrees)
local _0x7C09 = math.rad(degrees)
local _0xA983 = math.cos(_0x7C09)
local _0x27FE = math.sin(_0x7C09)
return Vector3.new(
vec.X * _0xA983 - vec.Z * _0x27FE,
vec.Y,
vec.X * _0x27FE + vec.Z * _0xA983
)
end
local function _0x5203(_0xFC7D, desiredDir, stepDist)
if not _0xE0F5 or not _0xE974 then
return desiredDir
end
local _0xDCA7 = _0xFC7D + desiredDir * stepDist
if not _0x8DE8(_0xDCA7, _0xE3BD) then
return desiredDir
end
for _, sign in ipairs({1, -1}) do
local _0x7D45 = _0xD94B(desiredDir, _0xA2C3 * sign).Unit
local _0xA2F0 = _0xFC7D + _0x7D45 * stepDist
if not _0x8DE8(_0xA2F0, _0xE3BD) then
return _0x7D45
end
end
return nil
end
local function _0xA3DF(_0xFC7D, desiredVelocity, _0x2C7E, dt)
_0x991A()
local _0x1AEB = 1 - math.exp(-_0x9C82 * dt)
_0xBF9E = _0xBF9E:Lerp(desiredVelocity, _0x1AEB)
local _0x9402 = _0xFC7D + _0xBF9E * dt
local _0x2DB8 = _0xE809.CFrame.LookVector
local _0xCC8C = Vector3.new(_0x2DB8.X, 0, _0x2DB8.Z)
if _0xCC8C.Magnitude < 1e-4 then
_0xCC8C = Vector3.new(0, 0, -1)
else
_0xCC8C = _0xCC8C.Unit
end
local _0xF8BE = Vector3.new(_0x2C7E.X, 0, _0x2C7E.Z)
if _0xF8BE.Magnitude < 1e-4 then
_0xF8BE = _0xCC8C
else
_0xF8BE = _0xF8BE.Unit
end
local _0x7A82 = 1 - math.exp(-_0xC43A * dt)
local _0x2D2B = _0xCC8C:Lerp(_0xF8BE, _0x7A82)
if _0x2D2B.Magnitude < 1e-4 then
_0x2D2B = _0xF8BE
else
_0x2D2B = _0x2D2B.Unit
end
_0xE809.CFrame = CFrame.lookAt(_0x9402, _0x9402 + _0x2D2B)
_0xE809.AssemblyLinearVelocity = Vector3.zero
_0xE809.AssemblyAngularVelocity = Vector3.zero
endlocal function _0xDF5B(_0xC678)
return _0xC678.Parent ~= nil
and _0xC678:GetAttribute("IsDead") ~= true
end
local _0x34A9, _0x335E = {}, {}
local _0x7F5C, _0x6340, _0x7F06 = 0, 0, 0
local _0x02F6 = _0x7DF0 and 0.22 or 0.12
local function _0x8CDA(force)
local _0xA5E5 = tick()
if not force and (_0xA5E5 - _0x7F06) < _0x02F6 then
return
end
_0x7F06 = _0xA5E5
table.clear(_0x34A9)
table.clear(_0x335E)
local _0xC624, _0x92C9 = 0, 0
for _, m in ipairs(_0x608A:GetChildren()) do
if m:IsA("Model") and _0xDF5B(m) then
_0x92C9 = _0x92C9 + 1
local _0xD41B = m:FindFirstChild("HumanoidRootPart")
if _0xD41B then
_0xC624 = _0xC624 + 1
_0x34A9[_0xC624] = m
_0x335E[_0xC624] = _0xD41B
end
end
end
_0x7F5C, _0x6340 = _0xC624, _0x92C9
end
local function _0xA55F()
_0x8CDA()
for i = 1, _0x7F5C do
if not _0x64D8[_0x34A9[i]] then
return true
end
end
return false
end
local function _0x620C()
_0x8CDA()
return _0x6340
end
local _0x700D, _0xF6ED, _0x77C1 = 0, 0, 0
local function _0x0270()
local _0xA5E5 = tick()
if (_0xA5E5 - _0xF6ED) <= _0xD10A and _0x77C1 == _0x3C12 then
return _0x700D
end
_0x8CDA()
local _0x5E47 = (_0xE809 and _0xE809.Parent) and _0xE809.Position or Vector3.zero
local _0xDEB8 = (_0x3CD0 ~= nil and _0x3CD0.Parent ~= nil)
local _0x97F9 = _0xDEB8 and _0x3CD0.Position or _0x5E47
local _0xF8AB = math.max(1, tonumber(_0x3C12) or 35)
local _0x81B2 = _0xF8AB * _0xF8AB
local _0x01B1, _0xC2F7 = 0, 0
for i = 1, _0x7F5C do
local _0x5727 = _0x335E[i].Position
local _0x2E38, _0x2600, _0x271D = _0x5727.X - _0x5E47.X, _0x5727.Y - _0x5E47.Y, _0x5727.Z - _0x5E47.Z
if (_0x2E38 * _0x2E38 + _0x2600 * _0x2600 + _0x271D * _0x271D) <= _0x81B2 then
_0x01B1 = _0x01B1 + 1
end
if _0xDEB8 then
local _0x9E03, _0x2848, _0xE566 = _0x5727.X - _0x97F9.X, _0x5727.Y - _0x97F9.Y, _0x5727.Z - _0x97F9.Z
if (_0x9E03 * _0x9E03 + _0x2848 * _0x2848 + _0xE566 * _0xE566) <= _0x81B2 then
_0xC2F7 = _0xC2F7 + 1
end
end
end
local _0x0E4D = math.max(_0x01B1, _0xC2F7)
_0x700D = _0x0E4D
_0xF6ED = _0xA5E5
_0x77C1 = _0xF8AB
return _0x0E4D
end
local _0x03CE = setmetatable({}, {__mode ="k"})
local _0x193B = setmetatable({}, {__mode ="k"})
local function _0xBE13(model)
if not model then
return false
end
local _0xA5E5 = tick()
local _0x7D1F = _0x193B[model]
if _0x7D1F and (_0xA5E5 - _0x7D1F) < 1 then
return _0x03CE[model]
end
local _0x420D = false
if model:IsA("Model") then
if _0xC62F[model] ~= nil
or model:GetAttribute("IsBoss") == true
or model:GetAttribute("IsFinalBoss") == true then
_0x420D = true
else
local _0x5986 = string.lower(model.Name)
if _0x2AA1 and _0x5986 == string.lower(_0x2AA1) then
_0x420D = true
else
_0x420D = string.find(_0x5986,"boss", 1, true) ~= nil
or string.find(_0x5986,"jefe", 1, true) ~= nil
end
end
end
_0x03CE[model] = _0x420D
_0x193B[model] = _0xA5E5
return _0x420D
end
local function _0x19AD(ignore, reason)
if _0xB6F7 and _0x5B1D then
print("[AutoFarm] Objetivo perdido: ".. _0x5B1D.Name
.." | motivo: ".. (reason or"?")
)
end
if ignore and _0x5B1D then
_0x64D8[_0x5B1D] = true
end
_0x5B1D = nil
_0x3CD0 = nil
_0x35CC = 0
_0xEDAD = 0
end
local function _0xC9F5(val)
if type(val) =="string"then
local _0xBAC8 = string.upper(val)
if _0xBAC8 =="FARTHEST"or _0xBAC8 =="LEJANO"then
return"FARTHEST"end
end
return"NEAREST"end
local function _0xBFC7()
if not _0xE874() then
return
end
local _0xA5E5 = tick()
if _0x5B1D and _0xDF5B(_0x5B1D) and _0x3CD0 and _0x3CD0.Parent then
if not _0x64D8[_0x5B1D] and (_0xA5E5 - _0x35CC) < _0x354D then
return
end
end
_0x8CDA(true)
local _0x5E47 = _0xE809.Position
local _0xDE86 = _0xC9F5(_0xAB1C)
local _0x9E11, _0x4506, _0x5759 = nil, nil, math.huge
local _0xEEA2, _0xAEF9 = nil, nil
local _0x7A48 = (_0xDE86 =="FARTHEST") and -1 or math.huge
for i = 1, _0x7F5C do
local _0xC678 = _0x34A9[i]
if not _0x64D8[_0xC678] and _0xDF5B(_0xC678) then
local _0xD41B = _0x335E[i]
local _0x5727 = _0xD41B.Position
local _0x2E38, _0x2600, _0x271D = _0x5727.X - _0x5E47.X, _0x5727.Y - _0x5E47.Y, _0x5727.Z - _0x5E47.Z
local _0x25D5 = _0x2E38 * _0x2E38 + _0x2600 * _0x2600 + _0x271D * _0x271D
if _0x46BB and _0xBE13(_0xC678) then
if _0x25D5 < _0x5759 then
_0x5759 = _0x25D5
_0x9E11 = _0xC678
_0x4506 = _0xD41B
end
else
if _0xDE86 =="FARTHEST"then
if _0x25D5 > _0x7A48 then
_0x7A48 = _0x25D5
_0xEEA2 = _0xC678
_0xAEF9 = _0xD41B
end
else
if _0x25D5 < _0x7A48 then
_0x7A48 = _0x25D5
_0xEEA2 = _0xC678
_0xAEF9 = _0xD41B
end
end
end
end
end
if _0x9E11 and _0x4506 then
if _0x5B1D ~= _0x9E11 then
_0x149D = _0xA5E5
end
_0x5B1D = _0x9E11
_0x3CD0 = _0x4506
_0x35CC = _0xA5E5
if _0xB6F7 then
print(("[AutoFarm] Objetivo JEFE: %s (%.1f studs)"):format(_0x5B1D.Name, math.sqrt(_0x5759)))
end
return
end
if not _0xEEA2 or not _0xAEF9 then
_0x5B1D = nil
_0x3CD0 = nil
_0x35CC = 0
return
end
if _0x5B1D ~= _0xEEA2 then
_0x149D = _0xA5E5
end
_0x5B1D = _0xEEA2
_0x3CD0 = _0xAEF9
_0x35CC = _0xA5E5
if _0xB6F7 then
local _0x987C = (_0xDE86 =="FARTHEST") and"LEJANO"or"CERCA"print(("[AutoFarm] Nuevo objetivo [%s]: %s (%.1f studs)"):format(_0x987C, _0x5B1D.Name, math.sqrt(math.max(0, _0x7A48))))
end
end
local function _0xAF9D()
return _0x5B1D ~= nil
and _0xDF5B(_0x5B1D)
and _0x3CD0 ~= nil
and _0x3CD0.Parent ~= nil
endlocal function _0x8AD2()
if not _0xE874() then
return CFrame.identity
end
if _0xAF9D() and _0x3CD0 and _0x3CD0.Parent then
local _0x5E47 = _0xE809.Position
local _0x1D6C = Vector3.new(_0x3CD0.Position.X, _0x5E47.Y, _0x3CD0.Position.Z)
if (_0x1D6C - _0x5E47).Magnitude > 1e-3 then
return CFrame.lookAt(_0x5E47, _0x1D6C)
end
end
return _0xE809.CFrame
end
local function _0x261D(remoteName, skillArg, burstCount, burstInterval)
if not _0xE874() then
return false
end
local _0x410A = math.max(1, burstCount or 1)
local _0x9F7E = burstInterval or 0.02
for i = 1, _0x410A do
if not _0xE874() then
return false
end
local _0x6C38 = pcall(function()
_0xA2B2:FireServer(remoteName, {
hrpCFrame = _0x8AD2(),
}, skillArg)
end)
if not _0x6C38 then
return false
end
if i < _0x410A and _0x9F7E > 0 then
task.wait(_0x9F7E)
end
end
return true
end
local function _0xC7E1()
if not _0xE874() then
return false
end
local _0x6C38 = pcall(function()
_0xA2B2:FireServer("UseSkill", {
attackNumber = _0x1F81,
clientPlayedHit = false,
hrpCFrame = _0x8AD2(),
},"BasicAttack")
end)
if not _0x6C38 then
return false
end
_0x1F81 += 1
if _0x1F81 > math.max(1, _0xEDCE) then
_0x1F81 = 1
end
return true
end
local _0x597F, _0x5BAA = 0, false
local function _0x61C1()
if not _0xE874() then
return false
end
local _0xA5E5 = tick()
local _0xC9F9 = _0x7DF0 and 0.04 or 0.02
if (_0xA5E5 - _0x597F) < _0xC9F9 then
return _0x5BAA
end
_0x597F = _0xA5E5
local _0x420D = false
if _0xAF9D() and _0x3CD0 and _0x3CD0.Parent then
if _0x728C then
local _0xA0F3 = _0xE809.Position - _0x3CD0.Position
_0x420D = (_0xA0F3.X * _0xA0F3.X + _0xA0F3.Y * _0xA0F3.Y + _0xA0F3.Z * _0xA0F3.Z) <= (_0xB956 * _0xB956)
else
_0x420D = true
end
end
_0x5BAA = _0x420D
return _0x420D
end
local function _0x9286(_0xD744)
local _0x89B8 = math.max(0, math.floor(tonumber(_0xD744 and _0xD744.minEnemies) or 0))
if _0x89B8 <= 0 then
return true
end
if _0x5B1D and _0xBE13(_0x5B1D) then
return true
end
return _0x0270() >= _0x89B8
end
local function _0x5567()
if not _0x61C1() then
return false
end
if not _0x1E5B then
return true
end
if _0xBE13(_0x5B1D) then
return true
end
return _0x620C() > _0xDE11
end
local function _0xBE03()
if not _0x2B13 then
return false
end
if not _0x61C1() then
return false
end
if not _0x1E5B then
return true
end
if _0xBE13(_0x5B1D) then
return true
end
return _0x620C() > _0xD039
endlocal _0xD6BF = {
{ action ="Skill5", label ="Poder 5", ids = {"5"}, startDelay = 0, minEnemies = 0, cond = _0x61C1, isSkill5 = true, fire = function() return _0x261D("UseSkill", 5, 1) end },
{ action ="Skill1", label ="Poder 1", ids = {"1"}, startDelay = 0, minEnemies = 0, cond = _0x61C1, fire = function() return _0x261D("UseSkill", 1, _0x4A6F, _0xF5B1) end },
{ action ="Skill3", label ="Poder 3", ids = {"3"}, startDelay = 0, minEnemies = 0, cond = _0x61C1, fire = function() return _0x261D("UseSkill", 3, 1) end },
{ action ="Skill2", label ="Poder 2", ids = {"2"}, startDelay = 0, minEnemies = 0, cond = _0x61C1, fire = function() return _0x261D("UseSkill", 2, 1) end },
{ action ="Skill4", label ="Poder 4", ids = {"4"}, startDelay = 0, minEnemies = 2, cond = _0x61C1, fire = function() return _0x261D("UseSkill", 4, 1) end },
{ action ="Assist1", label ="Assist 1", ids = {"Assist1"}, startDelay = 0, minEnemies = 0, cond = _0x5567, isAssistOrFruit = true, fire = function() return _0x261D("UseAssistSkill", 1, 1) end },
{ action ="Assist2", label ="Assist 2", ids = {"Assist2"}, startDelay = 0, minEnemies = 0, cond = _0x5567, isAssistOrFruit = true, fire = function() return _0x261D("UseAssistSkill", 2, 1) end },
{ action ="Fruit1", label ="Fruit 1", ids = {"Fruit1","X"}, startDelay = 3, minEnemies = 0, cond = _0xBE03, isAssistOrFruit = true, fire = function() return _0x261D("UseFruitSkill", 1, 1) end },
{ action ="Fruit2", label ="Fruit 2", ids = {"Fruit2","Z"}, startDelay = 6, minEnemies = 0, cond = _0xBE03, isAssistOrFruit = true, fire = function() return _0x261D("UseFruitSkill", 2, 1) end },
}
local _0x5B7D = {}
local _0xA19C = {}
for _, _0xD744 in ipairs(_0xD6BF) do
_0xD744.readyAt = 0
_0xD744.seen = false
_0xD744.lastFire = 0
_0x5B7D[_0xD744.action] = _0xD744
for _, _0x69D9 in ipairs(_0xD744.ids) do
_0xA19C[_0x69D9] = _0xD744
end
end
local function _0x5BCC()
table.clear(_0xA19C)
for _, _0xD744 in ipairs(_0xD6BF) do
for _, _0x69D9 in ipairs(_0xD744.ids) do
_0xA19C[_0x69D9] = _0xD744
end
end
end
local function _0x8969(val)
local _0x56EC = tonumber(val) or _0xB956
_0x56EC = math.clamp(_0x56EC, _0xECCF, _0x4D9E)
return math.floor(_0x56EC * 10 + 0.5) / 10
end
local function _0x0F4C(val)
local _0x56EC = tonumber(val) or _0x3C12
_0x56EC = math.clamp(_0x56EC, _0x9DD0, _0xF4EB)
return math.floor(_0x56EC * 10 + 0.5) / 10
end
local function _0xB0AA()
_0xAB1C = _0xC9F5(_0xAB1C)
local _0x1443 = {}
local _0x3E3E = {}
local _0x8A65 = {}
for _, _0xD744 in ipairs(_0xD6BF) do
_0x1443[#_0x1443 + 1] = _0xD744.action
_0x3E3E[_0xD744.action] = tonumber(_0xD744.startDelay) or 0
_0x8A65[_0xD744.action] = math.max(0, math.floor(tonumber(_0xD744.minEnemies) or 0))
end
local _0xCDBF = {
order = _0x1443,
delays = _0x3E3E,
minEnemies = _0x8A65,
nearEnemiesRadius = _0x3C12,
spamAssistsFruits = _0x9A87,
ignoreCdAssistsFruits = _0x33D2,
assistFruitInterval = _0x5A20,
spamBasicAttack = _0x12FF,
basicAttackInterval = _0x97D3,
mobileOptimized = _0x7DF0,
respawnAutoReactivate = _0xE023,
targetMode = _0xAB1C,
squadGroupOnBoss = _0x46BB,
keyRange = _0xB956,
}
_G[_0x30EB] = _0xCDBF
if type(writefile) =="function"then
pcall(function()
writefile(_0xAD4C, _0x2560:JSONEncode(_0xCDBF))
end)
end
end
local function _0xCFAB()
local _0xC734 = nil
if type(isfile) =="function"and type(readfile) =="function"then
local _0x6490, _0x617A = pcall(isfile, _0xAD4C)
if _0x6490 and _0x617A then
local _0x8CBE, _0x873D = pcall(readfile, _0xAD4C)
if _0x8CBE and type(_0x873D) =="string"and #_0x873D > 0 then
local _0x99D3, _0x501F = pcall(function()
return _0x2560:JSONDecode(_0x873D)
end)
if _0x99D3 and type(_0x501F) =="table"then
_0xC734 = _0x501F
end
end
end
end
if not _0xC734 and type(_G[_0x30EB]) =="table"then
_0xC734 = _G[_0x30EB]
end
if type(_0xC734) ~="table"then
_0xAB1C = _0xC9F5(_0xAB1C)
return
end
if type(_0xC734.delays) =="table"then
for actionName, delayVal in pairs(_0xC734.delays) do
local _0xD744 = _0x5B7D[actionName]
if _0xD744 then
local _0x56EC = tonumber(delayVal)
if _0x56EC then
_0xD744.startDelay = math.max(0, _0x56EC)
end
end
end
end
if type(_0xC734.minEnemies) =="table"then
for actionName, minVal in pairs(_0xC734.minEnemies) do
local _0xD744 = _0x5B7D[actionName]
if _0xD744 then
local _0x56EC = tonumber(minVal)
if _0x56EC then
_0xD744.minEnemies = math.max(0, math.floor(_0x56EC))
end
end
end
end
if tonumber(_0xC734.nearEnemiesRadius) then
_0x3C12 = _0x0F4C(tonumber(_0xC734.nearEnemiesRadius))
end
if type(_0xC734.order) =="table"then
local _0x9872 = {}
local _0xAABC = {}
for _, actionName in ipairs(_0xC734.order) do
local _0xD744 = _0x5B7D[actionName]
if _0xD744 and not _0xAABC[_0xD744] then
_0x9872[#_0x9872 + 1] = _0xD744
_0xAABC[_0xD744] = true
end
end
for _, _0xD744 in ipairs(_0xD6BF) do
if not _0xAABC[_0xD744] then
_0x9872[#_0x9872 + 1] = _0xD744
end
end
_0xD6BF = _0x9872
_0x5BCC()
end
if type(_0xC734.spamAssistsFruits) =="boolean"then
_0x9A87 = _0xC734.spamAssistsFruits
end
if type(_0xC734.ignoreCdAssistsFruits) =="boolean"then
_0x33D2 = _0xC734.ignoreCdAssistsFruits
end
if tonumber(_0xC734.assistFruitInterval) then
_0x5A20 = math.max(0.01, tonumber(_0xC734.assistFruitInterval))
end
if type(_0xC734.spamBasicAttack) =="boolean"then
_0x12FF = _0xC734.spamBasicAttack
end
if tonumber(_0xC734.basicAttackInterval) then
_0x97D3 = math.max(0.01, tonumber(_0xC734.basicAttackInterval))
end
if type(_0xC734.mobileOptimized) =="boolean"then
_0x7DF0 = _0xC734.mobileOptimized
end
if type(_0xC734.respawnAutoReactivate) =="boolean"then
_0xE023 = _0xC734.respawnAutoReactivate
end
if type(_0xC734.targetMode) =="string"then
_0xAB1C = _0xC9F5(_0xC734.targetMode)
end
if type(_0xC734.squadGroupOnBoss) =="boolean"then
_0x46BB = _0xC734.squadGroupOnBoss
end
if tonumber(_0xC734.keyRange) then
_0xB956 = _0x8969(tonumber(_0xC734.keyRange))
end
_0xAB1C = _0xC9F5(_0xAB1C)
end
_0xCFAB()
local function _0xA56B()
return (_0xC9F5(_0xAB1C) =="FARTHEST") and"LEJANO"or"CERCA"end
local function _0xB465(_0xA5E5)
return math.max(0, _0xA5E5 - _0x2253)
end
local function _0xB818(_0xD744, _0xA5E5)
return _0xB465(_0xA5E5) >= (_0xD744.startDelay or 0)
end
local _0x2745, _0x5171 = nil, 0_0xA68D(_0xA2B2.OnClientEvent, function(name, _0x6762, _0xCF5B)
if not _0x7E42 then return end
if name =="SetSkillIsInUse"then
if _0x6762 == true then
if not _0x364D then
_0x1617 = tick()
end
_0x364D = true
else
_0x364D = false
end
elseif name =="SetSkillCooldown"then
local _0x69D9 = tostring(_0x6762)
local _0xD744 = _0xA19C[_0x69D9]
local _0xA5E5 = tick()
if not _0xD744 and _0x2745 and not _0x2745.seen
and (_0xA5E5 - _0x5171) < _0x7C0A then
_0xD744 = _0x2745
_0xA19C[_0x69D9] = _0xD744
if _0xB6F7 then
print(("[CD] id nuevo '%s' asignado a %s"):format(_0x69D9, _0xD744.action))
end
end
if _0xD744 then
_0xD744.seen = true
_0xD744.readyAt = _0xA5E5 + (tonumber(_0xCF5B) or 0)
elseif _0x26E1 then
print("[CD] cooldown sin asignar:", _0x69D9, _0xCF5B)
end
elseif name =="ResetSkillCooldown"then
local _0xD744 = _0xA19C[tostring(_0x6762)]
if _0xD744 then
_0xD744.readyAt = 0
end
elseif name =="SubtractSkillCooldown"then
local _0xD744 = _0xA19C[tostring(_0x6762)]
if _0xD744 and _0xD744.seen then
_0xD744.readyAt = _0xD744.readyAt - (tonumber(_0xCF5B) or 0)
end
end
end)local function _0xD428(_0xA5E5, _0xD744)
if _0xD744 and _0xD744.isAssistOrFruit and _0xCA80 then
return false
end
if not _0xC11F or not _0x364D then
return false
end
if (_0xA5E5 - _0x1617) >= _0x4D42 then
_0x364D = false
return false
end
return true
end
local function _0xB9AE(_0xD744, _0xA5E5)
if not _0xB818(_0xD744, _0xA5E5) then
return false
end
if not _0x9286(_0xD744) then
return false
end
if _0xD744.isSkill5 and _0x6EFD then
return (_0xA5E5 - _0xD744.lastFire) >= _0x1E43
end
if _0xD744.isAssistOrFruit and _0x33D2 then
return (_0xA5E5 - _0xD744.lastFire) >= _0x5A20
end
if _0xA5E5 - _0xD744.lastFire < _0x990A then
return false
end
if _0xD744.seen then
return _0xA5E5 >= _0xD744.readyAt + _0xA612
end
return (_0xA5E5 - _0xD744.lastFire) >= _0x874C
end
local function _0x8D13(_0xA5E5)
for _, _0xD744 in ipairs(_0xD6BF) do
if _0xD744.isAssistOrFruit and not _0x9A87 then
continue
end
if not _0xD428(_0xA5E5, _0xD744) and _0xD744.cond() and _0xB9AE(_0xD744, _0xA5E5) then
return true
end
end
return false
end
local function _0x46DC(_0xA5E5)
if not _0x12FF or not _0x61C1() then
return false
end
if _0xD594 and _0x8D13(_0xA5E5) then
return false
end
if not _0xFFFD and _0xC11F and _0x364D then
if (_0xA5E5 - _0x1617) >= _0x4D42 then
_0x364D = false
else
return false
end
end
return true
end
local function _0xE577(_0xD744, _0xA5E5)
if not _0xD744 or _0xD428(_0xA5E5, _0xD744) or not _0xD744.cond() or not _0xB9AE(_0xD744, _0xA5E5) then
return false
end
_0xD744.lastFire = tick()
if not _0xD744.isAssistOrFruit then
_0x2745 = _0xD744
_0x5171 = _0xD744.lastFire
end
if _0xD744.fire() then
if _0x26E1 then
print("[FIRE]", _0xD744.action)
end
return true
end
return false
end
task.spawn(function()
while _0xE0EE do
if not _0xE874() then
task.wait(0.1)
continue
end
local _0xA5E5 = tick()
if _0x46DC(_0xA5E5) and _0xC7E1() then
if _0x26E1 then
print("[BASIC]", _0x1F81)
end
task.wait(_0x97D3 + (math.random() * _0xFD33))
else
task.wait(_0xEA55)
end
end
end)
task.spawn(function()
while _0xE0EE do
if not _0xE874() then
task.wait(0.1)
continue
end
local _0xA5E5 = tick()
local _0xF048 = false
if _0x9A87 then
for _, _0xD744 in ipairs(_0xD6BF) do
if _0xD744.isAssistOrFruit and not _0xD428(_0xA5E5, _0xD744) and _0xD744.cond() and _0xB9AE(_0xD744, _0xA5E5) then
_0xD744.lastFire = tick()
if _0xD744.fire() then
_0xF048 = true
if _0x26E1 then
print("[SPAM-AF]", _0xD744.action)
end
end
end
end
end
if _0xF048 then
task.wait(_0x5A20 + (math.random() * _0x2637))
else
task.wait(_0x2D7A)
end
end
end)
task.spawn(function()
local _0xC98B = _0x5B7D["Skill5"]
while _0xE0EE do
if not _0xE874() then
task.wait(0.1)
continue
end
local _0xA5E5 = tick()
local _0x9DC6 = false
if _0x6EFD and _0xC98B and _0xE577(_0xC98B, _0xA5E5) then
_0x9DC6 = true
else
for _, _0xD744 in ipairs(_0xD6BF) do
if not _0xD744.isAssistOrFruit and _0xE577(_0xD744, _0xA5E5) then
_0x9DC6 = true
break
end
end
end
if _0x9DC6 then
task.wait(_0xBFA3 + (math.random() * _0xDE7F))
else
task.wait(_0x2D7A)
end
end
end)local _0x263B
local function _0xCCF3()
local _0xA859 = nil
pcall(function()
if type(gethui) =="function"then
_0xA859 = gethui()
end
end)
if not _0xA859 then
_0xA859 = _0x4D9A:WaitForChild("PlayerGui")
end
local _0xDE9A = _0xA859:FindFirstChild("AutoFarmRemoteConfigUI")
if _0xDE9A then
_0xDE9A:Destroy()
end
local _0x551A = Instance.new("ScreenGui")
_0x551A.Name ="AutoFarmRemoteConfigUI"_0x551A.ResetOnSpawn = false
_0x551A.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x551A.Parent = _0xA859
_0x6CBF = _0x551A
local _0x17DB = Instance.new("Frame")
_0x17DB.Name ="MainFrame"_0x17DB.Size = UDim2.new(0, 380, 0, 34)
_0x17DB.Position = UDim2.new(0.03, 0, 0.16, 0)
_0x17DB.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
_0x17DB.BorderSizePixel = 0
_0x17DB.Active = true
_0x17DB.Parent = _0x551A
local _0x5414 = Instance.new("UICorner")
_0x5414.CornerRadius = UDim.new(0, 8)
_0x5414.Parent = _0x17DB
local _0xDF5A = Instance.new("UIStroke")
_0xDF5A.Color = Color3.fromRGB(55, 62, 78)
_0xDF5A.Thickness = 1
_0xDF5A.Parent = _0x17DB
local _0x8E2E = Instance.new("Frame")
_0x8E2E.Name ="TopBar"_0x8E2E.Size = UDim2.new(1, 0, 0, 34)
_0x8E2E.BackgroundColor3 = Color3.fromRGB(32, 36, 46)
_0x8E2E.BorderSizePixel = 0
_0x8E2E.Active = true
_0x8E2E.Parent = _0x17DB
local _0xE789 = Instance.new("UICorner")
_0xE789.CornerRadius = UDim.new(0, 8)
_0xE789.Parent = _0x8E2E
local _0x9446 = Instance.new("TextLabel")
_0x9446.Size = UDim2.new(1, -76, 1, 0)
_0x9446.Position = UDim2.new(0, 10, 0, 0)
_0x9446.BackgroundTransparency = 1
_0x9446.Text ="Remote Spam, Cronómetro & Objetivos"_0x9446.TextColor3 = Color3.fromRGB(240, 244, 250)
_0x9446.TextSize = 12
_0x9446.Font = Enum.Font.GothamBold
_0x9446.TextXAlignment = Enum.TextXAlignment.Left
_0x9446.Parent = _0x8E2E
local _0x7F00 = Instance.new("TextButton")
_0x7F00.Size = UDim2.new(0, 26, 0, 24)
_0x7F00.Position = UDim2.new(1, -60, 0.5, -12)
_0x7F00.BackgroundColor3 = Color3.fromRGB(48, 54, 68)
_0x7F00.Text ="+"_0x7F00.TextColor3 = Color3.fromRGB(240, 244, 250)
_0x7F00.TextSize = 15
_0x7F00.Font = Enum.Font.GothamBold
_0x7F00.Parent = _0x8E2E
local _0x070D = Instance.new("UICorner")
_0x070D.CornerRadius = UDim.new(0, 5)
_0x070D.Parent = _0x7F00
local _0xBAE5 = Instance.new("TextButton")
_0xBAE5.Size = UDim2.new(0, 26, 0, 24)
_0xBAE5.Position = UDim2.new(1, -30, 0.5, -12)
_0xBAE5.BackgroundColor3 = Color3.fromRGB(130, 42, 48)
_0xBAE5.Text ="X"_0xBAE5.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xBAE5.TextSize = 12
_0xBAE5.Font = Enum.Font.GothamBold
_0xBAE5.Parent = _0x8E2E
local _0x0CE6 = Instance.new("UICorner")
_0x0CE6.CornerRadius = UDim.new(0, 5)
_0x0CE6.Parent = _0xBAE5
local _0xA9F8 = false
local _0x9539 = nil
local _0xA44D = Vector2.zero
local _0x6123 = UDim2.zero
_0x8E2E.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xA9F8 = true
_0xA44D = input.Position
_0x6123 = _0x17DB.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
_0xA9F8 = false
end
end)
end
end)
_0x8E2E.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
_0x9539 = input
end
end)
_0xA68D(_0x3D8B.InputChanged, function(input)
if _0xA9F8 and input == _0x9539 then
local _0xA0F3 = input.Position - _0xA44D
_0x17DB.Position = UDim2.new(
_0x6123.X.Scale,
_0x6123.X.Offset + _0xA0F3.X,
_0x6123.Y.Scale,
_0x6123.Y.Offset + _0xA0F3.Y
)
end
end)
local _0xED38 = Instance.new("Frame")
_0xED38.Name ="BodyFrame"_0xED38.Size = UDim2.new(1, 0, 1, -34)
_0xED38.Position = UDim2.new(0, 0, 0, 34)
_0xED38.BackgroundTransparency = 1
_0xED38.Visible = false
_0xED38.Parent = _0x17DB
local _0x757D = true
_0x7F00.MouseButton1Click:Connect(function()
_0x757D = not _0x757D
_0xED38.Visible = not _0x757D
_0x7F00.Text = _0x757D and"+"or"-"_0x17DB.Size = _0x757D and UDim2.new(0, 380, 0, 34) or UDim2.new(0, 380, 0, 465)
end)
_0xBAE5.MouseButton1Click:Connect(function()
_0x6C23("[AutoFarm] Detenido desde la UI.")
end)
local _0x4E2A = Instance.new("Frame")
_0x4E2A.Size = UDim2.new(1, -16, 0, 28)
_0x4E2A.Position = UDim2.new(0, 8, 0, 6)
_0x4E2A.BackgroundTransparency = 1
_0x4E2A.Parent = _0xED38
local _0xA0C0 = Instance.new("TextButton")
_0xA0C0.Size = UDim2.new(0.5, -3, 1, 0)
_0xA0C0.Position = UDim2.new(0, 0, 0, 0)
_0xA0C0.BackgroundColor3 = Color3.fromRGB(58, 105, 195)
_0xA0C0.Text ="Orden, Cronómetro y Enemigos"_0xA0C0.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xA0C0.TextSize = 11
_0xA0C0.Font = Enum.Font.GothamBold
_0xA0C0.Parent = _0x4E2A
local _0xE7D6 = Instance.new("TextButton")
_0xE7D6.Size = UDim2.new(0.5, -3, 1, 0)
_0xE7D6.Position = UDim2.new(0.5, 3, 0, 0)
_0xE7D6.BackgroundColor3 = Color3.fromRGB(38, 42, 54)
_0xE7D6.Text ="Spam, Modo y Rangos"_0xE7D6.TextColor3 = Color3.fromRGB(195, 202, 215)
_0xE7D6.TextSize = 11
_0xE7D6.Font = Enum.Font.GothamBold
_0xE7D6.Parent = _0x4E2A
local _0x7CCD = Instance.new("UICorner")
_0x7CCD.CornerRadius = UDim.new(0, 5)
_0x7CCD.Parent = _0xA0C0
local _0x3725 = Instance.new("UICorner")
_0x3725.CornerRadius = UDim.new(0, 5)
_0x3725.Parent = _0xE7D6
local _0xD0DF = Instance.new("TextLabel")
_0xD0DF.Size = UDim2.new(1, -16, 0, 22)
_0xD0DF.Position = UDim2.new(0, 8, 0, 38)
_0xD0DF.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
_0xD0DF.TextColor3 = Color3.fromRGB(145, 220, 175)
_0xD0DF.TextSize = 10
_0xD0DF.Font = Enum.Font.Code
_0xD0DF.Text = ("Tiempo: 0.0s | Cerca: 0 | Modo: %s"):format(_0xA56B())
_0xD0DF.Parent = _0xED38
local _0x9DB7 = Instance.new("UICorner")
_0x9DB7.CornerRadius = UDim.new(0, 5)
_0x9DB7.Parent = _0xD0DF
local _0x59D8 = Instance.new("Frame")
_0x59D8.Size = UDim2.new(1, -16, 1, -68)
_0x59D8.Position = UDim2.new(0, 8, 0, 64)
_0x59D8.BackgroundTransparency = 1
_0x59D8.Parent = _0xED38
local _0x51E2 = Instance.new("TextButton")
_0x51E2.Size = UDim2.new(1, 0, 0, 26)
_0x51E2.Position = UDim2.new(0, 0, 0, 0)
_0x51E2.BorderSizePixel = 0
_0x51E2.TextSize = 11
_0x51E2.Font = Enum.Font.GothamBold
_0x51E2.TextColor3 = Color3.fromRGB(245, 248, 255)
_0x51E2.Parent = _0x59D8
local _0x0F72 = Instance.new("UICorner")
_0x0F72.CornerRadius = UDim.new(0, 5)
_0x0F72.Parent = _0x51E2
_0x10B3 = function()
if not _0x51E2 or not _0x51E2.Parent then return end
if _0x71CF then
_0x51E2.Text = ("Free Cam Tour: ACTIVA (Spot #%d | Barridas: %d) — Desactivar"):format(_0xA9D2, _0xCCB7)
_0x51E2.BackgroundColor3 = Color3.fromRGB(42, 115, 72)
else
_0x51E2.Text ="Free Cam Tour: DESACTIVADA — Activar"_0x51E2.BackgroundColor3 = Color3.fromRGB(115, 46, 52)
end
end
_0x10B3()
_0x51E2.MouseButton1Click:Connect(function()
_0x5F1B(not _0x71CF)
end)
local _0x550E = Instance.new("TextLabel")
_0x550E.Size = UDim2.new(1, 0, 0, 18)
_0x550E.Position = UDim2.new(0, 0, 0, 28)
_0x550E.BackgroundTransparency = 1
_0x550E.Text ="min: enemigos cerca (libre en jefes) | seg: espera inicial"_0x550E.TextColor3 = Color3.fromRGB(165, 173, 188)
_0x550E.TextSize = 10
_0x550E.Font = Enum.Font.Gotham
_0x550E.TextXAlignment = Enum.TextXAlignment.Left
_0x550E.Parent = _0x59D8
local _0x7BFE = Instance.new("ScrollingFrame")
_0x7BFE.Size = UDim2.new(1, 0, 1, -48)
_0x7BFE.Position = UDim2.new(0, 0, 0, 48)
_0x7BFE.BackgroundColor3 = Color3.fromRGB(17, 19, 24)
_0x7BFE.BorderSizePixel = 0
_0x7BFE.ScrollBarThickness = 5
_0x7BFE.CanvasSize = UDim2.new(0, 0, 0, #_0xD6BF * 34 + 6)
_0x7BFE.Parent = _0x59D8
local _0xA1A5 = Instance.new("UICorner")
_0xA1A5.CornerRadius = UDim.new(0, 6)
_0xA1A5.Parent = _0x7BFE
local _0x066E = Instance.new("UIListLayout")
_0x066E.Padding = UDim.new(0, 4)
_0x066E.SortOrder = Enum.SortOrder.LayoutOrder
_0x066E.Parent = _0x7BFE
local _0x6BC4 = Instance.new("UIPadding")
_0x6BC4.PaddingTop = UDim.new(0, 4)
_0x6BC4.PaddingLeft = UDim.new(0, 4)
_0x6BC4.PaddingRight = UDim.new(0, 4)
_0x6BC4.Parent = _0x7BFE
local _0x12F9 = Instance.new("ScrollingFrame")
_0x12F9.Size = UDim2.new(1, -16, 1, -68)
_0x12F9.Position = UDim2.new(0, 8, 0, 64)
_0x12F9.BackgroundColor3 = Color3.fromRGB(17, 19, 24)
_0x12F9.BorderSizePixel = 0
_0x12F9.ScrollBarThickness = 5
_0x12F9.CanvasSize = UDim2.new(0, 0, 0, 326)
_0x12F9.Visible = false
_0x12F9.Parent = _0xED38
local _0xC5AA = Instance.new("UICorner")
_0xC5AA.CornerRadius = UDim.new(0, 6)
_0xC5AA.Parent = _0x12F9
_0xA0C0.MouseButton1Click:Connect(function()
_0x59D8.Visible = true
_0x12F9.Visible = false
_0xA0C0.BackgroundColor3 = Color3.fromRGB(58, 105, 195)
_0xA0C0.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xE7D6.BackgroundColor3 = Color3.fromRGB(38, 42, 54)
_0xE7D6.TextColor3 = Color3.fromRGB(195, 202, 215)
end)
_0xE7D6.MouseButton1Click:Connect(function()
_0x59D8.Visible = false
_0x12F9.Visible = true
_0xE7D6.BackgroundColor3 = Color3.fromRGB(58, 105, 195)
_0xE7D6.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xA0C0.BackgroundColor3 = Color3.fromRGB(38, 42, 54)
_0xA0C0.TextColor3 = Color3.fromRGB(195, 202, 215)
end)
local function _0x21D7(yPos, text, getter, setter)
local _0xF61C = Instance.new("TextButton")
_0xF61C.Size = UDim2.new(1, -8, 0, 28)
_0xF61C.Position = UDim2.new(0, 4, 0, yPos)
_0xF61C.BorderSizePixel = 0
_0xF61C.TextSize = 11
_0xF61C.Font = Enum.Font.GothamBold
_0xF61C.TextColor3 = Color3.fromRGB(245, 248, 255)
_0xF61C.Parent = _0x12F9
local _0x1E5D = Instance.new("UICorner")
_0x1E5D.CornerRadius = UDim.new(0, 5)
_0x1E5D.Parent = _0xF61C
local function _0x4ED7()
local _0xDE6A = getter()
_0xF61C.Text = text ..": ".. (_0xDE6A and"ACTIVADO"or"DESACTIVADO")
_0xF61C.BackgroundColor3 = _0xDE6A and Color3.fromRGB(42, 115, 72) or Color3.fromRGB(72, 44, 48)
end
_0x4ED7()
_0xF61C.MouseButton1Click:Connect(function()
setter(not getter())
_0x4ED7()
_0xB0AA()
end)
return _0xF61C
end
local function _0x6D03(yPos)
local _0xF61C = Instance.new("TextButton")
_0xF61C.Size = UDim2.new(1, -8, 0, 28)
_0xF61C.Position = UDim2.new(0, 4, 0, yPos)
_0xF61C.BorderSizePixel = 0
_0xF61C.TextSize = 11
_0xF61C.Font = Enum.Font.GothamBold
_0xF61C.TextColor3 = Color3.fromRGB(245, 248, 255)
_0xF61C.Parent = _0x12F9
local _0x1E5D = Instance.new("UICorner")
_0x1E5D.CornerRadius = UDim.new(0, 5)
_0x1E5D.Parent = _0xF61C
local function _0x4ED7()
local _0x0645 = (_0xC9F5(_0xAB1C) =="FARTHEST")
_0xF61C.Text ="Modo Objetivo: ".. (_0x0645 and"MÁS LEJANO"or"MÁS CERCANO")
_0xF61C.BackgroundColor3 = _0x0645 and Color3.fromRGB(122, 84, 34) or Color3.fromRGB(42, 96, 138)
end
_0x4ED7()
_0xF61C.MouseButton1Click:Connect(function()
local _0x0645 = (_0xC9F5(_0xAB1C) =="FARTHEST")
_0xAB1C = _0x0645 and"NEAREST"or"FARTHEST"_0x5B1D = nil
_0x3CD0 = nil
_0x35CC = 0
_0xEDAD = 0
_0x4ED7()
_0xB0AA()
_0xD0DF.Text = ("Tiempo: %.1fs | Cerca: %d | Modo: %s"):format(_0xB465(tick()), _0x0270(), _0xA56B())
end)
return _0xF61C
end
local function _0xF972(yPos, labelText, getVal, setVal, minV, maxV, integerOnly)
local _0x92CB = Instance.new("Frame")
_0x92CB.Size = UDim2.new(1, -8, 0, 28)
_0x92CB.Position = UDim2.new(0, 4, 0, yPos)
_0x92CB.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
_0x92CB.BorderSizePixel = 0
_0x92CB.Parent = _0x12F9
local _0x1E5D = Instance.new("UICorner")
_0x1E5D.CornerRadius = UDim.new(0, 5)
_0x1E5D.Parent = _0x92CB
local _0xDD9E = Instance.new("TextLabel")
_0xDD9E.Size = UDim2.new(0.62, -6, 1, 0)
_0xDD9E.Position = UDim2.new(0, 8, 0, 0)
_0xDD9E.BackgroundTransparency = 1
_0xDD9E.Text = labelText
_0xDD9E.TextColor3 = Color3.fromRGB(220, 225, 235)
_0xDD9E.TextSize = 11
_0xDD9E.Font = Enum.Font.Gotham
_0xDD9E.TextXAlignment = Enum.TextXAlignment.Left
_0xDD9E.Parent = _0x92CB
local _0xF4E7 = Instance.new("TextBox")
_0xF4E7.Size = UDim2.new(0.38, -6, 0, 22)
_0xF4E7.Position = UDim2.new(0.62, 0, 0.5, -11)
_0xF4E7.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
_0xF4E7.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xF4E7.TextSize = 11
_0xF4E7.Font = Enum.Font.Code
_0xF4E7.Text = tostring(getVal())
_0xF4E7.ClearTextOnFocus = false
_0xF4E7.Parent = _0x92CB
local _0x9F1F = Instance.new("UICorner")
_0x9F1F.CornerRadius = UDim.new(0, 4)
_0x9F1F.Parent = _0xF4E7
_0xF4E7.FocusLost:Connect(function()
local _0x56EC = tonumber(_0xF4E7.Text)
if not _0x56EC then
_0xF4E7.Text = tostring(getVal())
return
end
if integerOnly then
_0x56EC = math.floor(_0x56EC)
end
_0x56EC = math.max(minV or 0, _0x56EC)
if maxV then
_0x56EC = math.min(maxV, _0x56EC)
end
setVal(_0x56EC)
_0xF4E7.Text = tostring(getVal())
_0xB0AA()
end)
end
local function _0x8DE0(yPos, labelText, getVal, setVal, stepV, minV, maxV, color)
local _0x92CB = Instance.new("Frame")
_0x92CB.Size = UDim2.new(1, -8, 0, 30)
_0x92CB.Position = UDim2.new(0, 4, 0, yPos)
_0x92CB.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
_0x92CB.BorderSizePixel = 0
_0x92CB.Parent = _0x12F9
local _0x1E5D = Instance.new("UICorner")
_0x1E5D.CornerRadius = UDim.new(0, 5)
_0x1E5D.Parent = _0x92CB
local _0xDD9E = Instance.new("TextLabel")
_0xDD9E.Size = UDim2.new(0.46, -4, 1, 0)
_0xDD9E.Position = UDim2.new(0, 8, 0, 0)
_0xDD9E.BackgroundTransparency = 1
_0xDD9E.Text = labelText
_0xDD9E.TextColor3 = Color3.fromRGB(225, 232, 245)
_0xDD9E.TextSize = 11
_0xDD9E.Font = Enum.Font.GothamBold
_0xDD9E.TextXAlignment = Enum.TextXAlignment.Left
_0xDD9E.Parent = _0x92CB
local _0x06F4 = Instance.new("TextButton")
_0x06F4.Size = UDim2.new(0, 26, 0, 22)
_0x06F4.Position = UDim2.new(0.48, 0, 0.5, -11)
_0x06F4.BackgroundColor3 = Color3.fromRGB(52, 58, 74)
_0x06F4.Text ="-"_0x06F4.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x06F4.TextSize = 14
_0x06F4.Font = Enum.Font.GothamBold
_0x06F4.Parent = _0x92CB
local _0xF45F = Instance.new("UICorner")
_0xF45F.CornerRadius = UDim.new(0, 4)
_0xF45F.Parent = _0x06F4
local _0x93A5 = Instance.new("TextBox")
_0x93A5.Size = UDim2.new(0, 58, 0, 22)
_0x93A5.Position = UDim2.new(0.48, 30, 0.5, -11)
_0x93A5.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
_0x93A5.TextColor3 = color or Color3.fromRGB(130, 220, 255)
_0x93A5.TextSize = 11
_0x93A5.Font = Enum.Font.Code
_0x93A5.Text = tostring(getVal())
_0x93A5.ClearTextOnFocus = false
_0x93A5.Parent = _0x92CB
local _0xC435 = Instance.new("UICorner")
_0xC435.CornerRadius = UDim.new(0, 4)
_0xC435.Parent = _0x93A5
local _0x17DC = Instance.new("TextButton")
_0x17DC.Size = UDim2.new(0, 26, 0, 22)
_0x17DC.Position = UDim2.new(0.48, 92, 0.5, -11)
_0x17DC.BackgroundColor3 = Color3.fromRGB(52, 58, 74)
_0x17DC.Text ="+"_0x17DC.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x17DC.TextSize = 14
_0x17DC.Font = Enum.Font.GothamBold
_0x17DC.Parent = _0x92CB
local _0x9450 = Instance.new("UICorner")
_0x9450.CornerRadius = UDim.new(0, 4)
_0x9450.Parent = _0x17DC
local function _0xB07F(v)
local _0xC624 = tonumber(v) or getVal()
_0xC624 = math.clamp(_0xC624, minV, maxV)
_0xC624 = math.floor(_0xC624 * 10 + 0.5) / 10
setVal(_0xC624)
_0x93A5.Text = tostring(_0xC624)
_0xB0AA()
end
_0x06F4.MouseButton1Click:Connect(function()
_0xB07F(getVal() - stepV)
end)
_0x17DC.MouseButton1Click:Connect(function()
_0xB07F(getVal() + stepV)
end)
_0x93A5.FocusLost:Connect(function()
local _0x501F = tonumber(_0x93A5.Text)
if _0x501F then
_0xB07F(_0x501F)
else
_0x93A5.Text = tostring(getVal())
end
end)
end
_0x6D03(4)
_0x21D7(36,"Unirse en Jefes", function() return _0x46BB end, function(v) _0x46BB = v end)
_0x8DE0(68,"Dist. Ataque (studs)", function() return _0xB956 end, function(v) _0xB956 = v end, _0x0F91, _0xECCF, _0x4D9E, Color3.fromRGB(130, 220, 255))
_0x8DE0(102,"Radio Enemigos (studs)", function() return _0x3C12 end, function(v) _0x3C12 = v end, _0xCA90, _0x9DD0, _0xF4EB, Color3.fromRGB(255, 200, 115))
_0x21D7(136,"Spam Ataque Básico", function() return _0x12FF end, function(v) _0x12FF = v end)
_0xF972(168,"Intervalo Básico (s)", function() return _0x97D3 end, function(v) _0x97D3 = v end, 0.01)
_0x21D7(200,"Spam Assist & Fruit", function() return _0x9A87 end, function(v) _0x9A87 = v end)
_0x21D7(232,"Ignorar CD Assist/Fruit", function() return _0x33D2 end, function(v) _0x33D2 = v end)
_0xF972(264,"Intervalo Spam A/F (s)", function() return _0x5A20 end, function(v) _0x5A20 = v end, 0.01)
local _0x2F77 = Instance.new("TextButton")
_0x2F77.Size = UDim2.new(1, -8, 0, 28)
_0x2F77.Position = UDim2.new(0, 4, 0, 296)
_0x2F77.BackgroundColor3 = Color3.fromRGB(58, 76, 118)
_0x2F77.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x2F77.TextSize = 11
_0x2F77.Font = Enum.Font.GothamBold
_0x2F77.Text ="Reiniciar Cronómetro de Partida (0s)"_0x2F77.Parent = _0x12F9
local _0xB3B7 = Instance.new("UICorner")
_0xB3B7.CornerRadius = UDim.new(0, 5)
_0xB3B7.Parent = _0x2F77
_0x2F77.MouseButton1Click:Connect(function()
_0x2253 = tick()
_0xD0DF.Text = ("Tiempo: 0.0s | Cerca: %d | Modo: %s"):format(_0x0270(), _0xA56B())
end)
local _0x8B1D = {}
_0x263B = function()
table.clear(_0x8B1D)
for _, child in ipairs(_0x7BFE:GetChildren()) do
if child:IsA("Frame") then
child:Destroy()
end
end
_0x7BFE.CanvasSize = UDim2.new(0, 0, 0, #_0xD6BF * 34 + 8)
for idx, _0xD744 in ipairs(_0xD6BF) do
local _0x61CF = Instance.new("Frame")
_0x61CF.Size = UDim2.new(1, -6, 0, 30)
_0x61CF.LayoutOrder = idx
_0x61CF.BackgroundColor3 = Color3.fromRGB(28, 32, 42)
_0x61CF.BorderSizePixel = 0
_0x61CF.Parent = _0x7BFE
local _0x3F4D = Instance.new("UICorner")
_0x3F4D.CornerRadius = UDim.new(0, 5)
_0x3F4D.Parent = _0x61CF
local _0x27CF = Instance.new("TextButton")
_0x27CF.Size = UDim2.new(0, 22, 0, 22)
_0x27CF.Position = UDim2.new(0, 4, 0.5, -11)
_0x27CF.BackgroundColor3 = Color3.fromRGB(46, 52, 66)
_0x27CF.Text ="▲"_0x27CF.TextColor3 = Color3.fromRGB(235, 240, 250)
_0x27CF.TextSize = 10
_0x27CF.Font = Enum.Font.GothamBold
_0x27CF.Parent = _0x61CF
local _0x2E0A = Instance.new("TextButton")
_0x2E0A.Size = UDim2.new(0, 22, 0, 22)
_0x2E0A.Position = UDim2.new(0, 28, 0.5, -11)
_0x2E0A.BackgroundColor3 = Color3.fromRGB(46, 52, 66)
_0x2E0A.Text ="▼"_0x2E0A.TextColor3 = Color3.fromRGB(235, 240, 250)
_0x2E0A.TextSize = 10
_0x2E0A.Font = Enum.Font.GothamBold
_0x2E0A.Parent = _0x61CF
local _0x6F44 = Instance.new("TextLabel")
_0x6F44.Size = UDim2.new(0, 84, 1, 0)
_0x6F44.Position = UDim2.new(0, 54, 0, 0)
_0x6F44.BackgroundTransparency = 1
_0x6F44.Text = idx ..". ".. (_0xD744.label or _0xD744.action)
_0x6F44.TextColor3 = Color3.fromRGB(240, 244, 250)
_0x6F44.TextSize = 11
_0x6F44.Font = Enum.Font.GothamBold
_0x6F44.TextXAlignment = Enum.TextXAlignment.Left
_0x6F44.Parent = _0x61CF
local _0x49A1 = Instance.new("TextLabel")
_0x49A1.Size = UDim2.new(0, 52, 0, 20)
_0x49A1.Position = UDim2.new(0, 140, 0.5, -10)
_0x49A1.BackgroundTransparency = 1
_0x49A1.Text ="SPAM"_0x49A1.TextColor3 = Color3.fromRGB(120, 225, 155)
_0x49A1.TextSize = 10
_0x49A1.Font = Enum.Font.Code
_0x49A1.Parent = _0x61CF
_0x8B1D[_0xD744] = _0x49A1
local _0x159D = Instance.new("TextBox")
_0x159D.Size = UDim2.new(0, 28, 0, 22)
_0x159D.Position = UDim2.new(1, -92, 0.5, -11)
_0x159D.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
_0x159D.TextColor3 = Color3.fromRGB(130, 225, 255)
_0x159D.TextSize = 11
_0x159D.Font = Enum.Font.Code
_0x159D.Text = tostring(_0xD744.minEnemies or 0)
_0x159D.ClearTextOnFocus = false
_0x159D.Parent = _0x61CF
local _0xF45F = Instance.new("UICorner")
_0xF45F.CornerRadius = UDim.new(0, 4)
_0xF45F.Parent = _0x159D
local _0x8BC1 = Instance.new("TextLabel")
_0x8BC1.Size = UDim2.new(0, 24, 1, 0)
_0x8BC1.Position = UDim2.new(1, -116, 0, 0)
_0x8BC1.BackgroundTransparency = 1
_0x8BC1.Text ="min:"_0x8BC1.TextColor3 = Color3.fromRGB(165, 172, 185)
_0x8BC1.TextSize = 9
_0x8BC1.Font = Enum.Font.Gotham
_0x8BC1.Parent = _0x61CF
local _0x1844 = Instance.new("TextBox")
_0x1844.Size = UDim2.new(0, 34, 0, 22)
_0x1844.Position = UDim2.new(1, -38, 0.5, -11)
_0x1844.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
_0x1844.TextColor3 = Color3.fromRGB(255, 225, 130)
_0x1844.TextSize = 11
_0x1844.Font = Enum.Font.Code
_0x1844.Text = tostring(_0xD744.startDelay or 0)
_0x1844.ClearTextOnFocus = false
_0x1844.Parent = _0x61CF
local _0x912D = Instance.new("UICorner")
_0x912D.CornerRadius = UDim.new(0, 4)
_0x912D.Parent = _0x1844
local _0xF0FA = Instance.new("TextLabel")
_0xF0FA.Size = UDim2.new(0, 22, 1, 0)
_0xF0FA.Position = UDim2.new(1, -60, 0, 0)
_0xF0FA.BackgroundTransparency = 1
_0xF0FA.Text ="seg:"_0xF0FA.TextColor3 = Color3.fromRGB(165, 172, 185)
_0xF0FA.TextSize = 9
_0xF0FA.Font = Enum.Font.Gotham
_0xF0FA.Parent = _0x61CF
_0x159D.FocusLost:Connect(function()
local _0x501F = tonumber(_0x159D.Text)
if not _0x501F then
_0x159D.Text = tostring(_0xD744.minEnemies or 0)
return
end
_0xD744.minEnemies = math.max(0, math.floor(_0x501F))
_0x159D.Text = tostring(_0xD744.minEnemies)
_0xB0AA()
end)
_0x1844.FocusLost:Connect(function()
local _0x501F = tonumber(_0x1844.Text)
if not _0x501F then
_0x1844.Text = tostring(_0xD744.startDelay or 0)
return
end
_0xD744.startDelay = math.max(0, _0x501F)
_0x1844.Text = tostring(_0xD744.startDelay)
_0xB0AA()
end)
_0x27CF.MouseButton1Click:Connect(function()
if idx > 1 then
_0xD6BF[idx], _0xD6BF[idx - 1] = _0xD6BF[idx - 1], _0xD6BF[idx]
_0xB0AA()
_0x263B()
end
end)
_0x2E0A.MouseButton1Click:Connect(function()
if idx < #_0xD6BF then
_0xD6BF[idx], _0xD6BF[idx + 1] = _0xD6BF[idx + 1], _0xD6BF[idx]
_0xB0AA()
_0x263B()
end
end)
end
end
_0x263B()
task.spawn(function()
local _0xC451 = _0x7DF0 and 0.45 or 0.25
while _0xE0EE and _0x551A.Parent do
if _0x7E42 and not _0x757D then
local _0xB9F5 = _0xB465(tick())
local _0xB19B = _0x0270()
local _0x8586 = _0x5B1D and _0xBE13(_0x5B1D)
_0xD0DF.Text = ("Tiempo: %.1fs | Cerca: %d | Modo: %s"):format(_0xB9F5, _0xB19B, _0xA56B())
_0x10B3()
for _0xD744, badge in pairs(_0x8B1D) do
if badge and badge.Parent then
local _0x0B97 = (_0xD744.startDelay or 0) - _0xB9F5
local _0x71AF = math.max(0, math.floor(tonumber(_0xD744.minEnemies) or 0))
if _0x0B97 > 0 then
badge.Text = ("%.1fs"):format(_0x0B97)
badge.TextColor3 = Color3.fromRGB(245, 195, 95)
elseif not _0x8586 and _0x71AF > 0 and _0xB19B < _0x71AF then
badge.Text = ("< %d"):format(_0x71AF)
badge.TextColor3 = Color3.fromRGB(160, 175, 200)
else
badge.Text ="SPAM"badge.TextColor3 = Color3.fromRGB(125, 225, 160)
end
end
end
elseif not _0x7E42 and not _0x757D then
_0xD0DF.Text ="Esperando reaparicion del personaje..."_0x10B3()
end
task.wait(_0xC451)
end
end)
end
_0xCCF3()local function _0x7BBE(model)
if not model:IsA("Model") then
return false
end
local _0x5986 = string.lower(model.Name)
if _0x2AA1 then
return _0x5986 == string.lower(_0x2AA1)
end
if model:GetAttribute("IsBoss") == true
or model:GetAttribute("IsFinalBoss") == true then
return true
end
return string.find(_0x5986,"boss", 1, true) ~= nil
or string.find(_0x5986,"jefe", 1, true) ~= nil
end
local function _0x2C48(model)
if not _0x7BBE(model) then
return
end
if _0xC62F[model] then
return
end
_0x6277 = _0x6277 + 1
_0xC62F[model] = _0x6277
_0x299B[_0x6277] = model
if _0xB6F7 then
print("[AutoFarm] Jefe detectado:", model.Name,"| Numero:", _0x6277)
end
end
local function _0x51C1(model)
if not model then
return false
end
if model:GetAttribute("IsDead") == true then
return true
end
local _0x0A1E = model:FindFirstChildWhichIsA("Humanoid", true)
if _0x0A1E and _0x0A1E.Health <= 0 then
return true
end
local _0x1655 = {"Health","CurrentHealth","HP","BossHealth"}
for _, attributeName in ipairs(_0x1655) do
local _0x6964 = model:GetAttribute(attributeName)
if typeof(_0x6964) =="number"and _0x6964 <= 0 then
return true
end
end
for _, healthName in ipairs(_0x1655) do
local _0x1F49 = model:FindFirstChild(healthName, true)
if _0x1F49
and (_0x1F49:IsA("NumberValue") or _0x1F49:IsA("IntValue"))
and _0x1F49.Value <= 0 then
return true
end
end
return false
end
for _, model in ipairs(_0x608A:GetChildren()) do
_0x2C48(model)
end
_0xA68D(_0x608A.ChildAdded, function(model)
_0x2C48(model)
end)task.spawn(function()
local _0x2169 = 0
local _0x3649 = _0x7DF0 and 1.8 or 1.0
while _0xE0EE do
if not _0x7E42 then
task.wait(_0x395B)
continue
end
local _0xA5E5 = tick()
if not _0x2AA1 and (_0xA5E5 - _0x2169) >= _0x3649 then
_0x2169 = _0xA5E5
for _, model in ipairs(_0x608A:GetChildren()) do
_0x2C48(model)
end
end
local _0x055D = nil
if _0x2AA1 then
for _, model in ipairs(_0x608A:GetChildren()) do
if string.lower(model.Name) == string.lower(_0x2AA1) then
_0x055D = model
break
end
end
else
_0x055D = _0x299B[_0x8762]
end
if _0x055D and _0x51C1(_0x055D) then
print("[AutoFarm] Jefe final derrotado!")
print("[AutoFarm] Finalizando automatizacion...")
_0x6C23("[AutoFarm] Partida finalizada. Todo detenido.")
break
end
task.wait(_0x395B)
end
end)task.spawn(function()
local _0x0CCF = false
local _0xBD47 = nil
local _0x8054 = false
local _0xC131 = false
while _0xE0EE and not _0x9BD5 do
if not _0x71CF or #_0xF62C == 0 then
_0x0CCF = false
_0xBD47 = nil
_0xC131 = false
_0xCBB7()
task.wait(0.25)
continue
end
if game.PlaceId ~= _0x4688 then
_0x0CCF = false
_0xBD47 = nil
_0xC131 = false
_0xCBB7()
task.wait(0.5)
continue
end
if not _0xC131 then
if not _0xAD48() then
_0x0CCF = false
_0xBD47 = nil
_0xCBB7()
task.wait(0.5)
continue
end
_0xC131 = true
end
if _0x221F then
_0xA9D2 = _0x64E9(_0xCCB7)
end
local _0x4641 = workspace.CurrentCamera
local _0x6209 = (_0x4641 ~= nil and _0x4641.CameraType ~= Enum.CameraType.Scriptable and not _0x5491)
if not _0x8054 then
_0x8054 = true
_0x11E4(_0xF62C[_0xA9D2], true)
elseif not _0x585F or _0x6209 then
_0x11E4(_0xF62C[_0xA9D2], true)
end
local _0xB0E4 = 0
for _, m in ipairs(_0x608A:GetChildren()) do
if m:IsA("Model") and _0xDF5B(m) then
_0xB0E4 += 1
end
end
if _0xB0E4 > 0 then
_0x0CCF = true
_0xBD47 = nil
elseif _0x0CCF then
local _0xA5E5 = tick()
if not _0xBD47 then
_0xBD47 = _0xA5E5
elseif (_0xA5E5 - _0xBD47) >= _0x8AA4 then
_0x0CCF = false
_0xBD47 = nil
_0xCCB7 += 1
if _0x221F then
_0xA9D2 = _0x64E9(_0xCCB7)
elseif _0xA9D2 < #_0xF62C then
_0xA9D2 += 1
elseif _0xBA56 then
_0xA9D2 = 1
end
_0x11E4(_0xF62C[_0xA9D2], false)
if type(_0x10B3) =="function"then
pcall(_0x10B3)
end
end
end
task.wait(0.12)
end
_0xCBB7()
end)_0xA68D(_0x3D63.Stepped, function()
if not _0x7E42 or not _0x8622 or not _0xE874() then
return
end
for i = 1, #_0x51B4 do
local _0xC43B = _0x51B4[i]
if _0xC43B.Parent and _0xC43B.CanCollide then
_0xC43B.CanCollide = false
end
end
end)_0xA68D(_0x3D63.Heartbeat, function(dt)
if not _0x7E42 or _0x9BD5 then return end
if not _0xE874() then
_0xD48B()
return
end
dt = math.min(dt, 0.1)
local _0xFC7D = _0xE809.Positionif _0xE0F5 and _0xE974 then
if _0x8DE8(_0xFC7D, _0xE3BD) then
_0x991A()
if _0x58A1 and _0x8DE8(_0x58A1, _0xE3BD + _0x5905) then
_0x58A1 = nil
end
if _0x7BBD
and _0xAF9D()
and _0x3CD0
and _0x3CD0.Parent
and _0xBE13(_0x5B1D) then
local _0x2913 = _0xD18F(_0x3CD0.Position, _0xFC7D, _0xE3BD + _0x5905)
or _0xD18F(_0x3CD0.Position, _0xFC7D, _0xE4BC)
if _0x2913 then
_0x58A1 = _0x2913
end
end
_0x58A1 = _0x58A1 or _0xB8C3(_0xFC7D)
if _0x58A1 then
local _0x184C = _0x58A1 - _0xFC7D
local _0x1129 = _0x184C.Magnitude
if _0x1129 > 0.5 then
local _0xAEC1 = math.min(_0x602D * dt, _0x1129)
local _0xED3B = _0x184C / _0x1129
local _0x9402 = _0xFC7D + _0xED3B * _0xAEC1
local _0x2C7E
if _0xAF9D() and _0x3CD0 and _0x3CD0.Parent and _0xBE13(_0x5B1D) then
local _0xA14C = _0x3CD0.Position - _0x9402
_0x2C7E = Vector3.new(_0xA14C.X, 0, _0xA14C.Z)
else
_0x2C7E = Vector3.new(_0xED3B.X, 0, _0xED3B.Z)
end
if _0x2C7E.Magnitude < 1e-4 then
_0x2C7E = _0xE809.CFrame.LookVector
else
_0x2C7E = _0x2C7E.Unit
end
_0xBF9E = _0xED3B * _0x602D
_0xE809.CFrame = CFrame.lookAt(_0x9402, _0x9402 + _0x2C7E)
_0xE809.AssemblyLinearVelocity = Vector3.zero
_0xE809.AssemblyAngularVelocity = Vector3.zero
return
else
_0x58A1 = nil
end
end
_0xBF9E = Vector3.zero
_0xE809.AssemblyLinearVelocity = Vector3.zero
_0xE809.AssemblyAngularVelocity = Vector3.zero
return
else
_0x58A1 = nil
end
endif not _0xAF9D() then
if _0x5B1D then
_0x19AD(false,"muerto o removido")
end
local _0xA5E5 = tick()
if _0xA5E5 - _0xEDAD >= _0x5890 then
_0xEDAD = _0xA5E5
_0xBFC7()
end
if not _0x5B1D then
if not _0xA55F() then
_0x5901()
else
_0x991A()
_0xA3DF(_0xFC7D, Vector3.zero, _0xE809.CFrame.LookVector, dt)
end
return
end
end
_0x991A()local _0x0EA0 = _0x3CD0.Position + Vector3.new(0, _0xB498, 0)
local _0x184C = _0x0EA0 - _0xFC7D
local _0x1129 = _0x184C.Magnitude
if _0x1129 < 1e-3 then
_0xA3DF(_0xFC7D, Vector3.zero, _0xE809.CFrame.LookVector, dt)
return
end
local _0xED3B = _0x184C / _0x1129
local _0xFFEE = Vector3.new(_0xED3B.X, 0, _0xED3B.Z)
local _0xA735 = _0xFFEE.Magnitude > 1e-3
and _0xFFEE.Unit
or _0xE809.CFrame.LookVector
if _0x1129 > _0x15D5 then
local _0x44E4 = math.min(_0xE1C3 * dt, _0x1129 - _0x15D5)
local _0xA7D6 = math.min(_0xE1C3, _0x44E4 / math.max(dt, 1e-4))
local _0x1D92 = _0x5203(_0xFC7D, _0xED3B, math.max(_0x44E4, 2))
if _0x1D92 then
_0xA3DF(_0xFC7D, _0x1D92 * _0xA7D6, _0xA735, dt)
_0x149D = tick()
else
_0xA3DF(_0xFC7D, Vector3.zero, _0xA735, dt)
_0x149D = tick()
end
else
_0xA3DF(_0xFC7D, Vector3.zero, _0xA735, dt)
if tick() - _0x149D > _0xC918 then
_0x19AD(true,"STUCK_TIME")
end
end
end)_0xA68D(_0x3D8B.InputBegan, function(input, processed)
if processed then return end
if input.KeyCode == Enum.KeyCode.Q then
_0x6C23()
end
end)print("[AutoFarm] Iniciado (prioridad skills + BasicAttack + optimizado movil + auto-reactivacion + modo cerca/lejano + FreeCam Tour).")
print("[AutoFarm] Presiona Q para detener.")
