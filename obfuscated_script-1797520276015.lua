--==================================================
-- AUTOFARM + AUTO DODGE + REMOTE SPAM + BASIC ATTACK + UI PERSISTENTE
-- OPTIMIZADO PARA MOVIL + AUTO-REACTIVACION + MODO CERCA / LEJANO
-- + FREECAM TOUR POR BARRIDAS (FILTRO DIMENSION 6990129309)
--==================================================

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local STARTUP_DELAY = 4
if STARTUP_DELAY > 0 then
	task.wait(STARTUP_DELAY)
end

-- ANTI-DUPLICADOS
if _G.AutoFarmStop then
	pcall(_G.AutoFarmStop)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")

local localPlayer = Players.LocalPlayer
local monstersFolder = workspace:WaitForChild("Folders"):WaitForChild("Monsters")
local debris = workspace:WaitForChild("Folders"):WaitForChild("Debris")
local Event = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("MainRemoteEvent")

local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

--==================================================
-- CONFIGURACION GENERAL, MODO MOVIL, REACTIVACION Y OBJETIVO
--==================================================

local DEBUG = false
local MOBILE_OPTIMIZED = true
local RESPAWN_AUTO_REACTIVATE = true
local RESPAWN_REACTIVATE_DELAY = 1.2

-- "NEAREST" = enemigo mas cercano | "FARTHEST" = enemigo mas lejano
local TARGET_MODE = "NEAREST"
local SQUAD_GROUP_ON_BOSS = true
local TARGET_STICKY_TIME = 0.65

local FLY_SPEED = 420
local STOP_DISTANCE = 5.5
local STUCK_TIME = 20.0

local RETARGET_INTERVAL = MOBILE_OPTIMIZED and 0.22 or 0.14
local DEFAULT_GRAVITY = 196.2
local SET_GLOBAL_GRAVITY_ZERO = false

local WAIT_FOR_WAVE = true
local WAVE_WAIT_DELAY = 0.15

local FLIGHT_ACCEL = 16
local TURN_SPEED = 14
local HOVER_HEIGHT_OFFSET = 0
local STRAFE_AVOID_ANGLE = 55

--==================================================
-- CONFIGURACION DE ATAQUE BASICO
--==================================================

local BASIC_ATTACK_ENABLED = true
local BASIC_ATTACK_INTERVAL = MOBILE_OPTIMIZED and 0.14 or 0.09
local BASIC_ATTACK_JITTER = 0.02
local BASIC_ATTACK_IDLE_DELAY = MOBILE_OPTIMIZED and 0.045 or 0.02
local MAX_BASIC_COMBO = 4
local BASIC_ATTACK_IGNORE_IN_USE = false
local BASIC_ATTACK_YIELD_TO_READY_SKILLS = true

--==================================================
-- CONFIGURACION DE HABILIDADES, CONTEO CERCANO Y SPAM
--==================================================

local NEAR_ENEMIES_RADIUS = 35.0
local NEAR_ENEMIES_STEP = 5.0
local NEAR_ENEMIES_MIN = 5.0
local NEAR_ENEMIES_MAX = 150.0
local NEAR_ENEMIES_CACHE_TTL = MOBILE_OPTIMIZED and 0.45 or 0.25

local MIN_ENEMIES_FOR_ER = 4
local MIN_ENEMIES_FOR_XZ = 3
local FRUIT_UNLOCK_DELAY = 0

local SPAM_ASSISTS_AND_FRUITS = true
local ASSIST_FRUIT_SPAM_INTERVAL = MOBILE_OPTIMIZED and 0.12 or 0.06
local ASSIST_FRUIT_SPAM_JITTER = 0.02
local IGNORE_COOLDOWN_ON_ASSISTS_AND_FRUITS = true
local IGNORE_IN_USE_ON_ASSISTS_AND_FRUITS = true
local ASSIST_FRUIT_REQUIRE_BOSS_OR_COUNT = false

local SKILL5_PRIORITY_ENABLED = true
local SKILL5_PRIORITY_INTERVAL = MOBILE_OPTIMIZED and 0.11 or 0.05

local SKILL1_BURST_COUNT = MOBILE_OPTIMIZED and 2 or 3
local SKILL1_BURST_INTERVAL = MOBILE_OPTIMIZED and 0.035 or 0.02

local REMOTE_SPAM_DELAY = MOBILE_OPTIMIZED and 0.075 or 0.03
local REMOTE_SPAM_JITTER = 0.015
local REMOTE_IDLE_DELAY = MOBILE_OPTIMIZED and 0.05 or 0.025
local REQUIRE_TARGET = true
local KEY_RANGE = 8.5
local KEY_RANGE_STEP = 1.0
local KEY_RANGE_MIN = 2.0
local KEY_RANGE_MAX = 120.0

local FALLBACK_INTERVAL = 0.35
local RETRY_INTERVAL = MOBILE_OPTIMIZED and 0.1 or 0.06
local READY_MARGIN = 0.01
local LEARN_WINDOW = 0.6

local RESPECT_IN_USE = true
local IN_USE_TIMEOUT = 1.5
local LOG_FIRES = false

local CONFIG_FILE = "AutoFarm_RemoteUI_Config.json"
local MEMORY_CONFIG_KEY = "__AutoFarmRemoteSavedConfig"

--==================================================
-- CONFIGURACION DE ESQUIVE
--==================================================

local DODGE = true

local DODGE_SPEED = 280
local ZONE_MARGIN = 4
local SAFE_EXTRA = 2
local BOSS_RELAXED_MARGIN = 1.5
local RING_INNER_HOLE_RATIO = 0.35
local PRIORITIZE_BOSS_ATTACK_SPACE = true
local BOSS_RING_RADII = {3.5, 5.5, 7.5, 9.5}
local BOSS_RING_ANGLES = MOBILE_OPTIMIZED and 20 or 32

local ESCAPE_DISTANCES = {8, 14, 22, 32, 45, 60}
local ESCAPE_ANGLES = MOBILE_OPTIMIZED and 12 or 16

--==================================================
-- DETECCION DEL JEFE FINAL
--==================================================

local BOSS_NUMBER_TO_WATCH = 2
local FINAL_BOSS_NAME = nil
local BOSS_CHECK_INTERVAL = MOBILE_OPTIMIZED and 0.9 or 0.5

--==================================================
-- FREECAM TOUR POR BARRIDAS (DIMENSION ESPECIFICA)
--==================================================

local FREECAM_TOUR_ENABLED = true -- Siempre inicia activa al cargar
local FREECAM_TARGET_PLACE_ID = 6990129309
local FREECAM_REQUIRE_SPAWNER2 = false
local FREECAM_SWEEP_CLEAR_DELAY = 0.85
local FREECAM_TWEEN_TIME = 1.4
local FREECAM_LOOP_SPOTS = true
local FREECAM_SWEEP_LOCK_TO_COUNT = true -- Spot = barrida exacta (sin saltos por jefe)

local FREECAM_DIMENSION_MOBS = {
	["Christmas Monarch"] = true,
	["Christmas Nightmare"] = true,
	["Gingerbread Alter"] = true,
}

local FREECAM_SPOTS = {
	{ name = "Spot_1",  cframe = CFrame.new(-899.852, -28.430, -1334.399) * CFrame.fromOrientation(math.rad(-4.9),  math.rad(-269.5), 0), fov = 70.0 },
	{ name = "Spot_2",  cframe = CFrame.new(-977.651, -12.878, -1270.020) * CFrame.fromOrientation(math.rad(-17.2), math.rad(-124.4), 0), fov = 70.0 },
	{ name = "Spot_3",  cframe = CFrame.new(-1037.536, -20.897, -1182.877) * CFrame.fromOrientation(math.rad(-17.1), math.rad(-194.4), 0), fov = 70.0 },
	{ name = "Spot_4",  cframe = CFrame.new(-1071.347, 11.254, -883.417)   * CFrame.fromOrientation(math.rad(-21.6), math.rad(-148.3), 0), fov = 70.0 },
	{ name = "Spot_5",  cframe = CFrame.new(-1131.491, 25.114, -442.805)   * CFrame.fromOrientation(math.rad(-10.1), math.rad(-66.6),  0), fov = 70.0 },
	{ name = "Spot_6",  cframe = CFrame.new(-775.684, 19.422, -528.116)    * CFrame.fromOrientation(math.rad(-4.8),  math.rad(-156.6), 0), fov = 70.0 },
	{ name = "Spot_7",  cframe = CFrame.new(-966.648, 8.971, -349.791)     * CFrame.fromOrientation(math.rad(-6.5),  math.rad(-140.7), 0), fov = 70.0 },
	{ name = "Spot_8",  cframe = CFrame.new(-894.548, 9.414, -118.722)     * CFrame.fromOrientation(math.rad(-3.4),  math.rad(-90.6),  0), fov = 70.0 },
	{ name = "Spot_9", cframe = CFrame.new(-636.946, 61.902, -84.407)     * CFrame.fromOrientation(math.rad(-42.2), math.rad(-36.0),  0), fov = 70.0 },
	{ name = "Spot_10", cframe = CFrame.new(-413.861, 54.900, -165.438)    * CFrame.fromOrientation(math.rad(-17.2), math.rad(-89.1),  0), fov = 70.0 },
}
--==================================================
-- ESTADO
--==================================================

local scriptRunning = true
local active = true
local manualStopped = false
local flightEngaged = false
local runStartTime = tick()
local fruitsUnlocked = (FRUIT_UNLOCK_DELAY <= 0)
local connections = {}
local characterConnections = {}
local zoneConnections = {}

local blacklist = setmetatable({}, {__mode = "k"})
local charParts = {}
local originalCanCollide = setmetatable({}, {__mode = "k"})

local zones = {}
local hasActiveZones = false
local dodgeGoal = nil

local currentTarget, targetHrp
local arriveTime, lastSearch, targetAcquiredAt = 0, 0, 0
local currentVelocity = Vector3.zero

local bossOrder = {}
local bossIndex = setmetatable({}, {__mode = "k"})
local bossCounter = 0

local skillInUse = false
local inUseSince = 0
local currentBasicAttackNumber = 1
local uiGui = nil
local respawnGeneration = 0

local tourSpotIndex = 1
local tourSweepCount = 0
local tourActiveCamera = false
local tourActiveTween = nil
local syncFreeCamUI = nil

--==================================================
-- CONEXIONES
--==================================================

local function connect(signal, fn)
	local c = signal:Connect(fn)
	connections[#connections + 1] = c
	return c
end

local function clearCharacterConnections()
	for _, c in ipairs(characterConnections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(characterConnections)
end

local function connectCharacter(signal, fn)
	local c = signal:Connect(fn)
	characterConnections[#characterConnections + 1] = c
	return c
end

local function hasValidCharacter()
	return active
		and character ~= nil
		and character.Parent ~= nil
		and hrp ~= nil
		and hrp.Parent ~= nil
		and humanoid ~= nil
		and humanoid.Parent ~= nil
		and humanoid.Health > 0
end

--==================================================
-- FREECAM TOUR: FILTRO DE DIMENSION Y CONTROL DE CAMARA
--==================================================

local tourHoldCFrame = nil
local tourHoldFov = 70
local tourRenderBound = false
local TOUR_BIND_NAME = "AutoFarm_FreeCamTourLock"

local function stopTourRenderLock()
	if tourRenderBound then
		tourRenderBound = false
		pcall(function()
			RunService:UnbindFromRenderStep(TOUR_BIND_NAME)
		end)
	end
end

local function ensureTourRenderLock()
	if tourRenderBound then return end
	tourRenderBound = true
	RunService:BindToRenderStep(TOUR_BIND_NAME, Enum.RenderPriority.Camera.Value + 1, function()
		if not scriptRunning or manualStopped or not FREECAM_TOUR_ENABLED or not tourActiveCamera then
			return
		end
		local cam = workspace.CurrentCamera
		if not cam then return end
		if cam.CameraType ~= Enum.CameraType.Scriptable then
			cam.CameraType = Enum.CameraType.Scriptable
		end
		if not tourActiveTween and tourHoldCFrame then
			cam.CFrame = tourHoldCFrame
			cam.FieldOfView = tourHoldFov
		end
	end)
end

local function cancelTourTween()
	if tourActiveTween then
		pcall(function() tourActiveTween:Cancel() end)
		tourActiveTween = nil
	end
end

local function releaseTourCamera()
	cancelTourTween()
	stopTourRenderLock()
	tourHoldCFrame = nil
	if tourActiveCamera then
		tourActiveCamera = false
		local cam = workspace.CurrentCamera
		if cam then
			pcall(function()
				cam.CameraType = Enum.CameraType.Custom
				cam.FieldOfView = 70
			end)
		end
	end
end

local function isInTargetDimension()
	if game.PlaceId ~= FREECAM_TARGET_PLACE_ID then
		return false
	end

	if FREECAM_REQUIRE_SPAWNER2 then
		local spawner = workspace:FindFirstChild("BossSpawner2", true)
		if not spawner then
			return false
		end
	end

	for _, m in ipairs(monstersFolder:GetChildren()) do
		if FREECAM_DIMENSION_MOBS[m.Name] then
			return true
		end
	end

	return false
end

local function getSpotIndexForSweep(sweepCount)
	local total = #FREECAM_SPOTS
	if total == 0 then return 1 end
	local step = sweepCount + 1 -- Barrida 0 -> Spot 1, Barrida 3 -> Spot 4 (jefe)
	if FREECAM_LOOP_SPOTS then
		return ((step - 1) % total) + 1
	end
	return math.clamp(step, 1, total)
end

local function applyTourSpot(spot, instant)
	if not spot or not FREECAM_TOUR_ENABLED or not scriptRunning or manualStopped then
		return
	end

	local cam = workspace.CurrentCamera
	if not cam then return end

	cancelTourTween()
	tourActiveCamera = true
	tourHoldCFrame = spot.cframe
	tourHoldFov = spot.fov or 70
	cam.CameraType = Enum.CameraType.Scriptable
	ensureTourRenderLock()

	if instant or FREECAM_TWEEN_TIME <= 0 then
		cam.CFrame = spot.cframe
		cam.FieldOfView = spot.fov or 70
		return
	end

	local tweenInfo = TweenInfo.new(FREECAM_TWEEN_TIME, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	local tween = TweenService:Create(cam, tweenInfo, {
		CFrame = spot.cframe,
		FieldOfView = spot.fov or 70,
	})
	tourActiveTween = tween
	tween.Completed:Connect(function(state)
		if tourActiveTween == tween then
			tourActiveTween = nil
		end
		if state == Enum.PlaybackState.Completed and tourActiveCamera and FREECAM_TOUR_ENABLED then
			cam.CFrame = spot.cframe
			cam.FieldOfView = spot.fov or 70
		end
	end)
	tween:Play()
end

local function setFreeCamTourEnabled(enabled: boolean)
	FREECAM_TOUR_ENABLED = (enabled == true)
	if not FREECAM_TOUR_ENABLED then
		releaseTourCamera()
	elseif isInTargetDimension() and #FREECAM_SPOTS > 0 then
		tourSpotIndex = FREECAM_SWEEP_LOCK_TO_COUNT and getSpotIndexForSweep(tourSweepCount) or tourSpotIndex
		applyTourSpot(FREECAM_SPOTS[tourSpotIndex], false)
	else
		releaseTourCamera()
	end
	if type(syncFreeCamUI) == "function" then
		pcall(syncFreeCamUI)
	end
end
--==================================================
-- NOCLIP Y ESTADO DE VUELO / TIERRA
--==================================================

local function cacheCharacterPart(part)
	if not part:IsA("BasePart") or originalCanCollide[part] ~= nil then
		return
	end

	originalCanCollide[part] = part.CanCollide
	charParts[#charParts + 1] = part
end

local function restoreCollisions()
	for part, originalState in pairs(originalCanCollide) do
		if part and part.Parent then
			pcall(function() part.CanCollide = originalState end)
		end
	end
end

local function setGroundedIdleState()
	if flightEngaged then
		flightEngaged = false
		restoreCollisions()
		dodgeGoal = nil
		currentVelocity = Vector3.zero

		if humanoid and humanoid.Parent then
			humanoid.PlatformStand = false
			humanoid.AutoRotate = true
		end

		if hrp and hrp.Parent then
			pcall(function()
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
			end)
		end
	end
end

local function setFlightActiveState()
	if not flightEngaged then
		flightEngaged = true
		if humanoid and humanoid.Parent then
			humanoid.PlatformStand = true
			humanoid.AutoRotate = false
		end
	end
end

--==================================================
-- DETENER / PAUSAR POR MUERTE O CIERRE MANUAL
--==================================================

local function pauseForDeath(message)
	if not active then return end

	active = false
	flightEngaged = false
	dodgeGoal = nil
	currentVelocity = Vector3.zero
	skillInUse = false
	currentTarget = nil
	targetHrp = nil

	restoreCollisions()

	if SET_GLOBAL_GRAVITY_ZERO then
		workspace.Gravity = DEFAULT_GRAVITY
	end

	if humanoid and humanoid.Parent then
		pcall(function()
			humanoid.PlatformStand = false
			humanoid.AutoRotate = true
		end)
	end

	if message and DEBUG then
		print(message)
	end
end

local function stop(message)
	if not scriptRunning and not active then return end

	manualStopped = true
	scriptRunning = false
	active = false
	flightEngaged = false

	releaseTourCamera()

	if _G.AutoFarmStop == stop then
		_G.AutoFarmStop = nil
	end

	for _, c in ipairs(connections) do
		pcall(function() c:Disconnect() end)
	end

	clearCharacterConnections()

	for _, c in pairs(zoneConnections) do
		pcall(function() c:Disconnect() end)
	end

	table.clear(connections)
	table.clear(zoneConnections)
	table.clear(zones)
	hasActiveZones = false

	restoreCollisions()

	if SET_GLOBAL_GRAVITY_ZERO then
		workspace.Gravity = DEFAULT_GRAVITY
	end

	if humanoid and humanoid.Parent then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
	end

	if hrp and hrp.Parent then
		pcall(function()
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.AssemblyAngularVelocity = Vector3.zero
		end)
	end

	if uiGui and uiGui.Parent then
		pcall(function() uiGui:Destroy() end)
		uiGui = nil
	end

	dodgeGoal = nil
	currentVelocity = Vector3.zero
	skillInUse = false

	print(message or "[AutoFarm] Detenido.")
end

_G.AutoFarmStop = stop

--==================================================
-- VINCULAR PERSONAJE Y REACTIVAR AL REAPARECER
--==================================================

local function bindCharacter(newChar)
	if not scriptRunning or manualStopped or not newChar then
		return
	end

	clearCharacterConnections()
	table.clear(charParts)
	originalCanCollide = setmetatable({}, {__mode = "k"})

	character = newChar
	hrp = character:WaitForChild("HumanoidRootPart", 15)
	humanoid = character:WaitForChild("Humanoid", 15)

	if not scriptRunning or manualStopped or not hrp or not humanoid then
		return
	end

	for _, part in ipairs(character:GetDescendants()) do
		cacheCharacterPart(part)
	end

	connectCharacter(character.DescendantAdded, function(d)
		cacheCharacterPart(d)
	end)

	connectCharacter(humanoid.Died, function()
		pauseForDeath("[AutoFarm] Personaje muerto, esperando reaparicion...")
	end)

	connectCharacter(character.AncestryChanged, function(_, parent)
		if not parent then
			pauseForDeath("[AutoFarm] Personaje removido, esperando reaparicion...")
		end
	end)

	if SET_GLOBAL_GRAVITY_ZERO then
		workspace.Gravity = 0
	end

	runStartTime = tick()
	fruitsUnlocked = (FRUIT_UNLOCK_DELAY <= 0)
	if FRUIT_UNLOCK_DELAY > 0 then
		task.delay(FRUIT_UNLOCK_DELAY, function()
			if scriptRunning and active then
				fruitsUnlocked = true
			end
		end)
	end

	currentTarget = nil
	targetHrp = nil
	dodgeGoal = nil
	currentVelocity = Vector3.zero
	flightEngaged = false
	skillInUse = false
	inUseSince = 0
	lastSearch = 0
	targetAcquiredAt = 0
	arriveTime = tick()
	active = true

	if DEBUG then
		print("[AutoFarm] Reactivado en nuevo personaje.")
	end
end

bindCharacter(character)

connect(localPlayer.CharacterAdded, function(newChar)
	if not scriptRunning or manualStopped then
		return
	end

	respawnGeneration += 1
	local gen = respawnGeneration

	pauseForDeath()

	if not RESPAWN_AUTO_REACTIVATE then
		stop("[AutoFarm] Personaje reaparecio, detenido.")
		return
	end

	if RESPAWN_REACTIVATE_DELAY > 0 then
		task.wait(RESPAWN_REACTIVATE_DELAY)
	end

	if scriptRunning and not manualStopped and respawnGeneration == gen and newChar.Parent then
		bindCharacter(newChar)
	end
end)

--==================================================
-- DETECCION DE ZONAS TELEGRAPH
--==================================================

local function refreshHasActiveZones()
	hasActiveZones = (next(zones) ~= nil)
end

local function isCircularZone(part)
	return part:IsA("PartOperation")
		or (part:IsA("Part") and part.Shape == Enum.PartType.Cylinder)
end

local function registerZone(inst)
	if inst.Name ~= "Telegraph" or not inst:IsA("BasePart") then
		return
	end

	local kind = 1
	if inst:IsA("PartOperation") then
		kind = 2
	elseif isCircularZone(inst) then
		kind = 3
	end
	zones[inst] = kind
	hasActiveZones = true

	if DEBUG then
		print("[AutoFarm] Zona detectada:", inst.Size)
	end

	local conn
	conn = inst.AncestryChanged:Connect(function()
		if not inst.Parent then
			zones[inst] = nil
			zoneConnections[inst] = nil
			refreshHasActiveZones()
			if conn then conn:Disconnect() end
		end
	end)
	zoneConnections[inst] = conn
end

for _, obj in ipairs(debris:GetChildren()) do
	registerZone(obj)
end

connect(debris.ChildAdded, registerZone)

local function inZone(part, point, margin, kind)
	local size = part.Size
	local lp = part.CFrame:PointToObjectSpace(point)
	local sx, sy, sz = size.X, size.Y, size.Z

	local thin = 1
	if sy < sx then thin = 2 end
	if sz < (thin == 1 and sx or sy) then thin = 3 end

	local a, b, da, db
	if thin == 1 then
		a, b, da, db = lp.Y, lp.Z, sy, sz
	elseif thin == 2 then
		a, b, da, db = lp.Z, lp.X, sz, sx
	else
		a, b, da, db = lp.X, lp.Y, sx, sy
	end

	if kind ~= 1 then
		local r = (da > db and da or db) / 2
		local outerR = r + margin
		local distSq = a * a + b * b
		if kind == 2 then
			local innerR = r * RING_INNER_HOLE_RATIO - margin
			if innerR > 2 and distSq < innerR * innerR then
				return false
			end
		end
		return distSq <= outerR * outerR
	end

	return math.abs(a) <= da / 2 + margin
		and math.abs(b) <= db / 2 + margin
end

local function inAnyZone(point, margin)
	if not hasActiveZones then
		return false
	end

	for part, kind in pairs(zones) do
		if part.Parent and inZone(part, point, margin, kind) then
			return true
		end
	end

	return false
end

--==================================================
-- BUSCAR PUNTO SEGURO
--==================================================

local function pickSafePointNearBoss(bossPos, myPos, marginToUse)
	local best, bestScore
	local checkMargin = marginToUse or (ZONE_MARGIN + SAFE_EXTRA)

	for _, radius in ipairs(BOSS_RING_RADII) do
		for i = 0, BOSS_RING_ANGLES - 1 do
			local angle = (i / BOSS_RING_ANGLES) * math.pi * 2
			local candidate = Vector3.new(
				bossPos.X + math.cos(angle) * radius,
				bossPos.Y + HOVER_HEIGHT_OFFSET,
				bossPos.Z + math.sin(angle) * radius
			)

			if not inAnyZone(candidate, checkMargin) then
				local distFromBoss = (Vector3.new(candidate.X, 0, candidate.Z) - Vector3.new(bossPos.X, 0, bossPos.Z)).Magnitude
				local distFromMe = (candidate - myPos).Magnitude
				local score = math.abs(distFromBoss - math.min(STOP_DISTANCE, radius)) * 2.2 + distFromMe * 0.55

				if not bestScore or score < bestScore then
					best = candidate
					bestScore = score
				end
			end
		end

		if best then
			return best
		end
	end

	return nil
end

local function pickSafePoint(pos)
	for _, distance in ipairs(ESCAPE_DISTANCES) do
		local best, bestScore

		for i = 0, ESCAPE_ANGLES - 1 do
			local angle = (i / ESCAPE_ANGLES) * math.pi * 2

			local candidate = pos + Vector3.new(
				math.cos(angle) * distance,
				0,
				math.sin(angle) * distance
			)

			if not inAnyZone(candidate, ZONE_MARGIN + SAFE_EXTRA) then
				local score = targetHrp
					and (candidate - targetHrp.Position).Magnitude
					or 0

				if not bestScore or score < bestScore then
					best = candidate
					bestScore = score
				end
			end
		end

		if best then
			return best
		end
	end

	return nil
end

--==================================================
-- AYUDANTES DE VUELO SUAVE Y DESVIO
--==================================================

local function rotateVectorY(vec, degrees)
	local rad = math.rad(degrees)
	local cosA = math.cos(rad)
	local sinA = math.sin(rad)
	return Vector3.new(
		vec.X * cosA - vec.Z * sinA,
		vec.Y,
		vec.X * sinA + vec.Z * cosA
	)
end

local function findClearFlightDir(pos, desiredDir, stepDist)
	if not DODGE or not hasActiveZones then
		return desiredDir
	end

	local testPos = pos + desiredDir * stepDist
	if not inAnyZone(testPos, ZONE_MARGIN) then
		return desiredDir
	end

	for _, sign in ipairs({1, -1}) do
		local candidateDir = rotateVectorY(desiredDir, STRAFE_AVOID_ANGLE * sign).Unit
		local candidatePos = pos + candidateDir * stepDist
		if not inAnyZone(candidatePos, ZONE_MARGIN) then
			return candidateDir
		end
	end

	return nil
end

local function applySmoothFlight(pos, desiredVelocity, lookDir, dt)
	setFlightActiveState()

	local alphaVel = 1 - math.exp(-FLIGHT_ACCEL * dt)
	currentVelocity = currentVelocity:Lerp(desiredVelocity, alphaVel)

	local nextPos = pos + currentVelocity * dt

	local currentLook = hrp.CFrame.LookVector
	local flatCurrentLook = Vector3.new(currentLook.X, 0, currentLook.Z)
	if flatCurrentLook.Magnitude < 1e-4 then
		flatCurrentLook = Vector3.new(0, 0, -1)
	else
		flatCurrentLook = flatCurrentLook.Unit
	end

	local flatDesiredLook = Vector3.new(lookDir.X, 0, lookDir.Z)
	if flatDesiredLook.Magnitude < 1e-4 then
		flatDesiredLook = flatCurrentLook
	else
		flatDesiredLook = flatDesiredLook.Unit
	end

	local alphaRot = 1 - math.exp(-TURN_SPEED * dt)
	local smoothLook = flatCurrentLook:Lerp(flatDesiredLook, alphaRot)
	if smoothLook.Magnitude < 1e-4 then
		smoothLook = flatDesiredLook
	else
		smoothLook = smoothLook.Unit
	end

	hrp.CFrame = CFrame.lookAt(nextPos, nextPos + smoothLook)
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
end

--==================================================
-- SISTEMA DE OBJETIVOS (CERCA / LEJANO) Y CONTEO CERCANO
--==================================================

local function isAlive(monster)
	return monster.Parent ~= nil
		and monster:GetAttribute("IsDead") ~= true
end

local snapModels, snapHrps = {}, {}
local snapCount, snapAlive, snapAt = 0, 0, 0
local SNAP_TTL = MOBILE_OPTIMIZED and 0.22 or 0.12

local function refreshMonsters(force)
	local now = tick()
	if not force and (now - snapAt) < SNAP_TTL then
		return
	end

	snapAt = now
	table.clear(snapModels)
	table.clear(snapHrps)
	local n, alive = 0, 0

	for _, m in ipairs(monstersFolder:GetChildren()) do
		if m:IsA("Model") and isAlive(m) then
			alive = alive + 1
			local h = m:FindFirstChild("HumanoidRootPart")
			if h then
				n = n + 1
				snapModels[n] = m
				snapHrps[n] = h
			end
		end
	end
	snapCount, snapAlive = n, alive
end

local function hasAnyValidMonster()
	refreshMonsters()
	for i = 1, snapCount do
		if not blacklist[snapModels[i]] then
			return true
		end
	end
	return false
end

local function aliveCount()
	refreshMonsters()
	return snapAlive
end

local nearEnemiesCache, nearEnemiesAt, nearEnemiesRadiusCached = 0, 0, 0
local function getNearbyEnemiesCount()
	local now = tick()
	if (now - nearEnemiesAt) <= NEAR_ENEMIES_CACHE_TTL and nearEnemiesRadiusCached == NEAR_ENEMIES_RADIUS then
		return nearEnemiesCache
	end

	refreshMonsters()

	local myPos = (hrp and hrp.Parent) and hrp.Position or Vector3.zero
	local hasTargetPos = (targetHrp ~= nil and targetHrp.Parent ~= nil)
	local tgtPos = hasTargetPos and targetHrp.Position or myPos
	local r = math.max(1, tonumber(NEAR_ENEMIES_RADIUS) or 35)
	local rSq = r * r

	local nearMe, nearTarget = 0, 0

	for i = 1, snapCount do
		local p = snapHrps[i].Position

		local dx, dy, dz = p.X - myPos.X, p.Y - myPos.Y, p.Z - myPos.Z
		if (dx * dx + dy * dy + dz * dz) <= rSq then
			nearMe = nearMe + 1
		end

		if hasTargetPos then
			local tx, ty, tz = p.X - tgtPos.X, p.Y - tgtPos.Y, p.Z - tgtPos.Z
			if (tx * tx + ty * ty + tz * tz) <= rSq then
				nearTarget = nearTarget + 1
			end
		end
	end

	local best = math.max(nearMe, nearTarget)
	nearEnemiesCache = best
	nearEnemiesAt = now
	nearEnemiesRadiusCached = r
	return best
end

local bossVal = setmetatable({}, {__mode = "k"})
local bossValAt = setmetatable({}, {__mode = "k"})

local function isBossModel(model)
	if not model then
		return false
	end

	local now = tick()
	local at = bossValAt[model]
	if at and (now - at) < 1 then
		return bossVal[model]
	end

	local result = false
	if model:IsA("Model") then
		if bossIndex[model] ~= nil
			or model:GetAttribute("IsBoss") == true
			or model:GetAttribute("IsFinalBoss") == true then
			result = true
		else
			local lowerName = string.lower(model.Name)
			if FINAL_BOSS_NAME and lowerName == string.lower(FINAL_BOSS_NAME) then
				result = true
			else
				result = string.find(lowerName, "boss", 1, true) ~= nil
					or string.find(lowerName, "jefe", 1, true) ~= nil
			end
		end
	end

	bossVal[model] = result
	bossValAt[model] = now
	return result
end

local function dropTarget(ignore, reason)
	if DEBUG and currentTarget then
		print(
			"[AutoFarm] Objetivo perdido: "
			.. currentTarget.Name
			.. " | motivo: "
			.. (reason or "?")
		)
	end

	if ignore and currentTarget then
		blacklist[currentTarget] = true
	end

	currentTarget = nil
	targetHrp = nil
	targetAcquiredAt = 0
	lastSearch = 0
end

local function normalizeTargetMode(val)
	if type(val) == "string" then
		local upper = string.upper(val)
		if upper == "FARTHEST" or upper == "LEJANO" then
			return "FARTHEST"
		end
	end
	return "NEAREST"
end

local function findNextTarget()
	if not hasValidCharacter() then
		return
	end

	local now = tick()
	if currentTarget and isAlive(currentTarget) and targetHrp and targetHrp.Parent then
		if not blacklist[currentTarget] and (now - targetAcquiredAt) < TARGET_STICKY_TIME then
			return
		end
	end

	refreshMonsters(true)

	local myPos = hrp.Position
	local mode = normalizeTargetMode(TARGET_MODE)

	local bossModel, bossHrp, bossDistSq = nil, nil, math.huge
	local bestMobModel, bestMobHrp = nil, nil
	local bestMobDistSq = (mode == "FARTHEST") and -1 or math.huge

	for i = 1, snapCount do
		local monster = snapModels[i]
		if not blacklist[monster] and isAlive(monster) then
			local h = snapHrps[i]
			local p = h.Position
			local dx, dy, dz = p.X - myPos.X, p.Y - myPos.Y, p.Z - myPos.Z
			local distSq = dx * dx + dy * dy + dz * dz

			if SQUAD_GROUP_ON_BOSS and isBossModel(monster) then
				if distSq < bossDistSq then
					bossDistSq = distSq
					bossModel = monster
					bossHrp = h
				end
			else
				if mode == "FARTHEST" then
					if distSq > bestMobDistSq then
						bestMobDistSq = distSq
						bestMobModel = monster
						bestMobHrp = h
					end
				else
					if distSq < bestMobDistSq then
						bestMobDistSq = distSq
						bestMobModel = monster
						bestMobHrp = h
					end
				end
			end
		end
	end

	if bossModel and bossHrp then
		if currentTarget ~= bossModel then
			arriveTime = now
		end
		currentTarget = bossModel
		targetHrp = bossHrp
		targetAcquiredAt = now
		if DEBUG then
			print(("[AutoFarm] Objetivo JEFE: %s (%.1f studs)"):format(currentTarget.Name, math.sqrt(bossDistSq)))
		end
		return
	end

	if not bestMobModel or not bestMobHrp then
		currentTarget = nil
		targetHrp = nil
		targetAcquiredAt = 0
		return
	end

	if currentTarget ~= bestMobModel then
		arriveTime = now
	end
	currentTarget = bestMobModel
	targetHrp = bestMobHrp
	targetAcquiredAt = now

	if DEBUG then
		local modeLabel = (mode == "FARTHEST") and "LEJANO" or "CERCA"
		print(("[AutoFarm] Nuevo objetivo [%s]: %s (%.1f studs)"):format(modeLabel, currentTarget.Name, math.sqrt(math.max(0, bestMobDistSq))))
	end
end

local function targetValid()
	return currentTarget ~= nil
		and isAlive(currentTarget)
		and targetHrp ~= nil
		and targetHrp.Parent ~= nil
end

--==================================================
-- DISPARO POR REMOTE, ATAQUE BASICO Y CONDICIONES
--==================================================

local function getAttackCFrame()
	if not hasValidCharacter() then
		return CFrame.identity
	end

	if targetValid() and targetHrp and targetHrp.Parent then
		local myPos = hrp.Position
		local lookTarget = Vector3.new(targetHrp.Position.X, myPos.Y, targetHrp.Position.Z)
		if (lookTarget - myPos).Magnitude > 1e-3 then
			return CFrame.lookAt(myPos, lookTarget)
		end
	end

	return hrp.CFrame
end

local function fireRemoteSkill(remoteName, skillArg, burstCount, burstInterval)
	if not hasValidCharacter() then
		return false
	end

	local count = math.max(1, burstCount or 1)
	local interval = burstInterval or 0.02

	for i = 1, count do
		if not hasValidCharacter() then
			return false
		end

		local ok = pcall(function()
			Event:FireServer(remoteName, {
				hrpCFrame = getAttackCFrame(),
			}, skillArg)
		end)

		if not ok then
			return false
		end

		if i < count and interval > 0 then
			task.wait(interval)
		end
	end

	return true
end

local function fireBasicAttack()
	if not hasValidCharacter() then
		return false
	end

	local ok = pcall(function()
		Event:FireServer("UseSkill", {
			attackNumber = currentBasicAttackNumber,
			clientPlayedHit = false,
			hrpCFrame = getAttackCFrame(),
		}, "BasicAttack")
	end)

	if not ok then
		return false
	end

	currentBasicAttackNumber += 1
	if currentBasicAttackNumber > math.max(1, MAX_BASIC_COMBO) then
		currentBasicAttackNumber = 1
	end

	return true
end

local btcAt, btcVal = 0, false

local function baseTargetCheck()
	if not hasValidCharacter() then
		return false
	end

	local now = tick()
	local cacheGap = MOBILE_OPTIMIZED and 0.04 or 0.02
	if (now - btcAt) < cacheGap then
		return btcVal
	end
	btcAt = now

	local result = false
	if targetValid() and targetHrp and targetHrp.Parent then
		if REQUIRE_TARGET then
			local delta = hrp.Position - targetHrp.Position
			result = (delta.X * delta.X + delta.Y * delta.Y + delta.Z * delta.Z) <= (KEY_RANGE * KEY_RANGE)
		else
			result = true
		end
	end
	btcVal = result
	return result
end

local function hasEnoughNearEnemies(s)
	local req = math.max(0, math.floor(tonumber(s and s.minEnemies) or 0))
	if req <= 0 then
		return true
	end
	if currentTarget and isBossModel(currentTarget) then
		return true
	end
	return getNearbyEnemiesCount() >= req
end

local function canSpamER()
	if not baseTargetCheck() then
		return false
	end

	if not ASSIST_FRUIT_REQUIRE_BOSS_OR_COUNT then
		return true
	end

	if isBossModel(currentTarget) then
		return true
	end

	return aliveCount() > MIN_ENEMIES_FOR_ER
end

local function canSpamXZ()
	if not fruitsUnlocked then
		return false
	end

	if not baseTargetCheck() then
		return false
	end

	if not ASSIST_FRUIT_REQUIRE_BOSS_OR_COUNT then
		return true
	end

	if isBossModel(currentTarget) then
		return true
	end

	return aliveCount() > MIN_ENEMIES_FOR_XZ
end

--==================================================
-- LISTA DE HABILIDADES + CRONOMETRO + MIN ENEMIGOS + PERSISTENCIA
--==================================================

local SKILLS = {
	{ action = "Skill5",      label = "Poder 5",   ids = {"5"},           startDelay = 0, minEnemies = 0, cond = baseTargetCheck,  isSkill5 = true, fire = function() return fireRemoteSkill("UseSkill", 5, 1) end },
	{ action = "Skill1",      label = "Poder 1",   ids = {"1"},           startDelay = 0, minEnemies = 0, cond = baseTargetCheck,  fire = function() return fireRemoteSkill("UseSkill", 1, SKILL1_BURST_COUNT, SKILL1_BURST_INTERVAL) end },
	{ action = "Skill3",      label = "Poder 3",   ids = {"3"},           startDelay = 0, minEnemies = 0, cond = baseTargetCheck,  fire = function() return fireRemoteSkill("UseSkill", 3, 1) end },
	{ action = "Skill2",      label = "Poder 2",   ids = {"2"},           startDelay = 0, minEnemies = 0, cond = baseTargetCheck,  fire = function() return fireRemoteSkill("UseSkill", 2, 1) end },
	{ action = "Skill4",      label = "Poder 4",   ids = {"4"},           startDelay = 0, minEnemies = 2, cond = baseTargetCheck,  fire = function() return fireRemoteSkill("UseSkill", 4, 1) end },
	{ action = "Assist1",     label = "Assist 1",  ids = {"Assist1"},     startDelay = 0, minEnemies = 0, cond = canSpamER,        isAssistOrFruit = true, fire = function() return fireRemoteSkill("UseAssistSkill", 1, 1) end },
	{ action = "Assist2",     label = "Assist 2",  ids = {"Assist2"},     startDelay = 0, minEnemies = 0, cond = canSpamER,        isAssistOrFruit = true, fire = function() return fireRemoteSkill("UseAssistSkill", 2, 1) end },
	{ action = "Fruit1",      label = "Fruit 1",   ids = {"Fruit1", "X"}, startDelay = 3, minEnemies = 0, cond = canSpamXZ,        isAssistOrFruit = true, fire = function() return fireRemoteSkill("UseFruitSkill", 1, 1) end },
	{ action = "Fruit2",      label = "Fruit 2",   ids = {"Fruit2", "Z"}, startDelay = 6, minEnemies = 0, cond = canSpamXZ,        isAssistOrFruit = true, fire = function() return fireRemoteSkill("UseFruitSkill", 2, 1) end },
}

local skillByAction = {}
local idToSkill = {}
for _, s in ipairs(SKILLS) do
	s.readyAt = 0
	s.seen = false
	s.lastFire = 0
	skillByAction[s.action] = s
	for _, id in ipairs(s.ids) do
		idToSkill[id] = s
	end
end

local function rebuildIdMap()
	table.clear(idToSkill)
	for _, s in ipairs(SKILLS) do
		for _, id in ipairs(s.ids) do
			idToSkill[id] = s
		end
	end
end

local function clampKeyRange(val)
	local num = tonumber(val) or KEY_RANGE
	num = math.clamp(num, KEY_RANGE_MIN, KEY_RANGE_MAX)
	return math.floor(num * 10 + 0.5) / 10
end

local function clampNearRadius(val)
	local num = tonumber(val) or NEAR_ENEMIES_RADIUS
	num = math.clamp(num, NEAR_ENEMIES_MIN, NEAR_ENEMIES_MAX)
	return math.floor(num * 10 + 0.5) / 10
end

local function saveConfig()
	TARGET_MODE = normalizeTargetMode(TARGET_MODE)

	local orderList = {}
	local delaysMap = {}
	local minEnemiesMap = {}

	for _, s in ipairs(SKILLS) do
		orderList[#orderList + 1] = s.action
		delaysMap[s.action] = tonumber(s.startDelay) or 0
		minEnemiesMap[s.action] = math.max(0, math.floor(tonumber(s.minEnemies) or 0))
	end

	local payload = {
		order = orderList,
		delays = delaysMap,
		minEnemies = minEnemiesMap,
		nearEnemiesRadius = NEAR_ENEMIES_RADIUS,
		spamAssistsFruits = SPAM_ASSISTS_AND_FRUITS,
		ignoreCdAssistsFruits = IGNORE_COOLDOWN_ON_ASSISTS_AND_FRUITS,
		assistFruitInterval = ASSIST_FRUIT_SPAM_INTERVAL,
		spamBasicAttack = BASIC_ATTACK_ENABLED,
		basicAttackInterval = BASIC_ATTACK_INTERVAL,
		mobileOptimized = MOBILE_OPTIMIZED,
		respawnAutoReactivate = RESPAWN_AUTO_REACTIVATE,
		targetMode = TARGET_MODE,
		squadGroupOnBoss = SQUAD_GROUP_ON_BOSS,
		keyRange = KEY_RANGE,
	}

	_G[MEMORY_CONFIG_KEY] = payload

	if type(writefile) == "function" then
		pcall(function()
			writefile(CONFIG_FILE, HttpService:JSONEncode(payload))
		end)
	end
end

local function loadConfig()
	local decoded = nil

	if type(isfile) == "function" and type(readfile) == "function" then
		local okExists, exists = pcall(isfile, CONFIG_FILE)
		if okExists and exists then
			local okRead, raw = pcall(readfile, CONFIG_FILE)
			if okRead and type(raw) == "string" and #raw > 0 then
				local okJson, parsed = pcall(function()
					return HttpService:JSONDecode(raw)
				end)
				if okJson and type(parsed) == "table" then
					decoded = parsed
				end
			end
		end
	end

	if not decoded and type(_G[MEMORY_CONFIG_KEY]) == "table" then
		decoded = _G[MEMORY_CONFIG_KEY]
	end

	if type(decoded) ~= "table" then
		TARGET_MODE = normalizeTargetMode(TARGET_MODE)
		return
	end

	if type(decoded.delays) == "table" then
		for actionName, delayVal in pairs(decoded.delays) do
			local s = skillByAction[actionName]
			if s then
				local num = tonumber(delayVal)
				if num then
					s.startDelay = math.max(0, num)
				end
			end
		end
	end

	if type(decoded.minEnemies) == "table" then
		for actionName, minVal in pairs(decoded.minEnemies) do
			local s = skillByAction[actionName]
			if s then
				local num = tonumber(minVal)
				if num then
					s.minEnemies = math.max(0, math.floor(num))
				end
			end
		end
	end

	if tonumber(decoded.nearEnemiesRadius) then
		NEAR_ENEMIES_RADIUS = clampNearRadius(tonumber(decoded.nearEnemiesRadius))
	end

	if type(decoded.order) == "table" then
		local newOrder = {}
		local used = {}

		for _, actionName in ipairs(decoded.order) do
			local s = skillByAction[actionName]
			if s and not used[s] then
				newOrder[#newOrder + 1] = s
				used[s] = true
			end
		end

		for _, s in ipairs(SKILLS) do
			if not used[s] then
				newOrder[#newOrder + 1] = s
			end
		end

		SKILLS = newOrder
		rebuildIdMap()
	end

	if type(decoded.spamAssistsFruits) == "boolean" then
		SPAM_ASSISTS_AND_FRUITS = decoded.spamAssistsFruits
	end
	if type(decoded.ignoreCdAssistsFruits) == "boolean" then
		IGNORE_COOLDOWN_ON_ASSISTS_AND_FRUITS = decoded.ignoreCdAssistsFruits
	end
	if tonumber(decoded.assistFruitInterval) then
		ASSIST_FRUIT_SPAM_INTERVAL = math.max(0.01, tonumber(decoded.assistFruitInterval))
	end
	if type(decoded.spamBasicAttack) == "boolean" then
		BASIC_ATTACK_ENABLED = decoded.spamBasicAttack
	end
	if tonumber(decoded.basicAttackInterval) then
		BASIC_ATTACK_INTERVAL = math.max(0.01, tonumber(decoded.basicAttackInterval))
	end
	if type(decoded.mobileOptimized) == "boolean" then
		MOBILE_OPTIMIZED = decoded.mobileOptimized
	end
	if type(decoded.respawnAutoReactivate) == "boolean" then
		RESPAWN_AUTO_REACTIVATE = decoded.respawnAutoReactivate
	end
	if type(decoded.targetMode) == "string" then
		TARGET_MODE = normalizeTargetMode(decoded.targetMode)
	end
	if type(decoded.squadGroupOnBoss) == "boolean" then
		SQUAD_GROUP_ON_BOSS = decoded.squadGroupOnBoss
	end
	if tonumber(decoded.keyRange) then
		KEY_RANGE = clampKeyRange(tonumber(decoded.keyRange))
	end

	TARGET_MODE = normalizeTargetMode(TARGET_MODE)
end

loadConfig()

local function getTargetModeLabel()
	return (normalizeTargetMode(TARGET_MODE) == "FARTHEST") and "LEJANO" or "CERCA"
end

local function elapsedFromStart(now)
	return math.max(0, now - runStartTime)
end

local function isCronometroReady(s, now)
	return elapsedFromStart(now) >= (s.startDelay or 0)
end

local lastFiredSkill, lastFiredAt = nil, 0

--==================================================
-- ESCUCHAR COOLDOWNS Y ESTADO "EN USO" DEL SERVIDOR
--==================================================

connect(Event.OnClientEvent, function(name, a, b)
	if not active then return end

	if name == "SetSkillIsInUse" then
		if a == true then
			if not skillInUse then
				inUseSince = tick()
			end
			skillInUse = true
		else
			skillInUse = false
		end

	elseif name == "SetSkillCooldown" then
		local id = tostring(a)
		local s = idToSkill[id]
		local now = tick()

		if not s and lastFiredSkill and not lastFiredSkill.seen
			and (now - lastFiredAt) < LEARN_WINDOW then
			s = lastFiredSkill
			idToSkill[id] = s
			if DEBUG then
				print(("[CD] id nuevo '%s' asignado a %s"):format(id, s.action))
			end
		end

		if s then
			s.seen = true
			s.readyAt = now + (tonumber(b) or 0)
		elseif LOG_FIRES then
			print("[CD] cooldown sin asignar:", id, b)
		end

	elseif name == "ResetSkillCooldown" then
		local s = idToSkill[tostring(a)]
		if s then
			s.readyAt = 0
		end

	elseif name == "SubtractSkillCooldown" then
		local s = idToSkill[tostring(a)]
		if s and s.seen then
			s.readyAt = s.readyAt - (tonumber(b) or 0)
		end
	end
end)

--==================================================
-- CICLO DE DISPARO: PRIORIDAD DE HABILIDADES SOBRE ATAQUE BASICO
--==================================================

local function blockedByInUse(now, s)
	if s and s.isAssistOrFruit and IGNORE_IN_USE_ON_ASSISTS_AND_FRUITS then
		return false
	end
	if not RESPECT_IN_USE or not skillInUse then
		return false
	end
	if (now - inUseSince) >= IN_USE_TIMEOUT then
		skillInUse = false
		return false
	end
	return true
end

local function skillReady(s, now)
	if not isCronometroReady(s, now) then
		return false
	end

	if not hasEnoughNearEnemies(s) then
		return false
	end

	if s.isSkill5 and SKILL5_PRIORITY_ENABLED then
		return (now - s.lastFire) >= SKILL5_PRIORITY_INTERVAL
	end

	if s.isAssistOrFruit and IGNORE_COOLDOWN_ON_ASSISTS_AND_FRUITS then
		return (now - s.lastFire) >= ASSIST_FRUIT_SPAM_INTERVAL
	end

	if now - s.lastFire < RETRY_INTERVAL then
		return false
	end

	if s.seen then
		return now >= s.readyAt + READY_MARGIN
	end

	return (now - s.lastFire) >= FALLBACK_INTERVAL
end

local function hasAnyReadySkillNow(now)
	for _, s in ipairs(SKILLS) do
		if s.isAssistOrFruit and not SPAM_ASSISTS_AND_FRUITS then
			continue
		end
		if not blockedByInUse(now, s) and s.cond() and skillReady(s, now) then
			return true
		end
	end
	return false
end

local function canFireBasicAttack(now)
	if not BASIC_ATTACK_ENABLED or not baseTargetCheck() then
		return false
	end

	if BASIC_ATTACK_YIELD_TO_READY_SKILLS and hasAnyReadySkillNow(now) then
		return false
	end

	if not BASIC_ATTACK_IGNORE_IN_USE and RESPECT_IN_USE and skillInUse then
		if (now - inUseSince) >= IN_USE_TIMEOUT then
			skillInUse = false
		else
			return false
		end
	end

	return true
end

local function tryFireSkill(s, now)
	if not s or blockedByInUse(now, s) or not s.cond() or not skillReady(s, now) then
		return false
	end

	s.lastFire = tick()
	if not s.isAssistOrFruit then
		lastFiredSkill = s
		lastFiredAt = s.lastFire
	end

	if s.fire() then
		if LOG_FIRES then
			print("[FIRE]", s.action)
		end
		return true
	end

	return false
end

task.spawn(function()
	while scriptRunning do
		if not hasValidCharacter() then
			task.wait(0.1)
			continue
		end

		local now = tick()
		if canFireBasicAttack(now) and fireBasicAttack() then
			if LOG_FIRES then
				print("[BASIC]", currentBasicAttackNumber)
			end
			task.wait(BASIC_ATTACK_INTERVAL + (math.random() * BASIC_ATTACK_JITTER))
		else
			task.wait(BASIC_ATTACK_IDLE_DELAY)
		end
	end
end)

task.spawn(function()
	while scriptRunning do
		if not hasValidCharacter() then
			task.wait(0.1)
			continue
		end

		local now = tick()
		local firedAny = false

		if SPAM_ASSISTS_AND_FRUITS then
			for _, s in ipairs(SKILLS) do
				if s.isAssistOrFruit and not blockedByInUse(now, s) and s.cond() and skillReady(s, now) then
					s.lastFire = tick()
					if s.fire() then
						firedAny = true
						if LOG_FIRES then
							print("[SPAM-AF]", s.action)
						end
					end
				end
			end
		end

		if firedAny then
			task.wait(ASSIST_FRUIT_SPAM_INTERVAL + (math.random() * ASSIST_FRUIT_SPAM_JITTER))
		else
			task.wait(REMOTE_IDLE_DELAY)
		end
	end
end)

task.spawn(function()
	local s5 = skillByAction["Skill5"]

	while scriptRunning do
		if not hasValidCharacter() then
			task.wait(0.1)
			continue
		end

		local now = tick()
		local firedSkill = false

		if SKILL5_PRIORITY_ENABLED and s5 and tryFireSkill(s5, now) then
			firedSkill = true
		else
			for _, s in ipairs(SKILLS) do
				if not s.isAssistOrFruit and tryFireSkill(s, now) then
					firedSkill = true
					break
				end
			end
		end

		if firedSkill then
			task.wait(REMOTE_SPAM_DELAY + (math.random() * REMOTE_SPAM_JITTER))
		else
			task.wait(REMOTE_IDLE_DELAY)
		end
	end
end)

--==================================================
-- UI SENCILLA, ARRASTRABLE Y MINIMIZABLE (SIN LIBRERIAS)
--==================================================

local refreshOrderUI

local function buildUI()
	local parentGui = nil
	pcall(function()
		if type(gethui) == "function" then
			parentGui = gethui()
		end
	end)
	if not parentGui then
		parentGui = localPlayer:WaitForChild("PlayerGui")
	end

	local existing = parentGui:FindFirstChild("AutoFarmRemoteConfigUI")
	if existing then
		existing:Destroy()
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "AutoFarmRemoteConfigUI"
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = parentGui
	uiGui = screenGui

	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "MainFrame"
	mainFrame.Size = UDim2.new(0, 380, 0, 34)
	mainFrame.Position = UDim2.new(0.03, 0, 0.16, 0)
	mainFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
	mainFrame.BorderSizePixel = 0
	mainFrame.Active = true
	mainFrame.Parent = screenGui

	local mainCorner = Instance.new("UICorner")
	mainCorner.CornerRadius = UDim.new(0, 8)
	mainCorner.Parent = mainFrame

	local mainStroke = Instance.new("UIStroke")
	mainStroke.Color = Color3.fromRGB(55, 62, 78)
	mainStroke.Thickness = 1
	mainStroke.Parent = mainFrame

	local topBar = Instance.new("Frame")
	topBar.Name = "TopBar"
	topBar.Size = UDim2.new(1, 0, 0, 34)
	topBar.BackgroundColor3 = Color3.fromRGB(32, 36, 46)
	topBar.BorderSizePixel = 0
	topBar.Active = true
	topBar.Parent = mainFrame

	local topCorner = Instance.new("UICorner")
	topCorner.CornerRadius = UDim.new(0, 8)
	topCorner.Parent = topBar

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, -76, 1, 0)
	titleLabel.Position = UDim2.new(0, 10, 0, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = "Remote Spam, Cronómetro & Objetivos"
	titleLabel.TextColor3 = Color3.fromRGB(240, 244, 250)
	titleLabel.TextSize = 12
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Parent = topBar

	local minBtn = Instance.new("TextButton")
	minBtn.Size = UDim2.new(0, 26, 0, 24)
	minBtn.Position = UDim2.new(1, -60, 0.5, -12)
	minBtn.BackgroundColor3 = Color3.fromRGB(48, 54, 68)
	minBtn.Text = "+"
	minBtn.TextColor3 = Color3.fromRGB(240, 244, 250)
	minBtn.TextSize = 15
	minBtn.Font = Enum.Font.GothamBold
	minBtn.Parent = topBar

	local minCorner = Instance.new("UICorner")
	minCorner.CornerRadius = UDim.new(0, 5)
	minCorner.Parent = minBtn

	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.new(0, 26, 0, 24)
	closeBtn.Position = UDim2.new(1, -30, 0.5, -12)
	closeBtn.BackgroundColor3 = Color3.fromRGB(130, 42, 48)
	closeBtn.Text = "X"
	closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	closeBtn.TextSize = 12
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.Parent = topBar

	local closeCorner = Instance.new("UICorner")
	closeCorner.CornerRadius = UDim.new(0, 5)
	closeCorner.Parent = closeBtn

	local dragging = false
	local dragInput = nil
	local dragStart = Vector2.zero
	local startPos = UDim2.zero

	topBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = mainFrame.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	topBar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	connect(UserInputService.InputChanged, function(input)
		if dragging and input == dragInput then
			local delta = input.Position - dragStart
			mainFrame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)

	local bodyFrame = Instance.new("Frame")
	bodyFrame.Name = "BodyFrame"
	bodyFrame.Size = UDim2.new(1, 0, 1, -34)
	bodyFrame.Position = UDim2.new(0, 0, 0, 34)
	bodyFrame.BackgroundTransparency = 1
	bodyFrame.Visible = false
	bodyFrame.Parent = mainFrame

	local minimized = true
	minBtn.MouseButton1Click:Connect(function()
		minimized = not minimized
		bodyFrame.Visible = not minimized
		minBtn.Text = minimized and "+" or "-"
		mainFrame.Size = minimized and UDim2.new(0, 380, 0, 34) or UDim2.new(0, 380, 0, 465)
	end)

	closeBtn.MouseButton1Click:Connect(function()
		stop("[AutoFarm] Detenido desde la UI.")
	end)

	local tabBar = Instance.new("Frame")
	tabBar.Size = UDim2.new(1, -16, 0, 28)
	tabBar.Position = UDim2.new(0, 8, 0, 6)
	tabBar.BackgroundTransparency = 1
	tabBar.Parent = bodyFrame

	local tabOrderBtn = Instance.new("TextButton")
	tabOrderBtn.Size = UDim2.new(0.5, -3, 1, 0)
	tabOrderBtn.Position = UDim2.new(0, 0, 0, 0)
	tabOrderBtn.BackgroundColor3 = Color3.fromRGB(58, 105, 195)
	tabOrderBtn.Text = "Orden, Cronómetro y Enemigos"
	tabOrderBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	tabOrderBtn.TextSize = 11
	tabOrderBtn.Font = Enum.Font.GothamBold
	tabOrderBtn.Parent = tabBar

	local tabSpamBtn = Instance.new("TextButton")
	tabSpamBtn.Size = UDim2.new(0.5, -3, 1, 0)
	tabSpamBtn.Position = UDim2.new(0.5, 3, 0, 0)
	tabSpamBtn.BackgroundColor3 = Color3.fromRGB(38, 42, 54)
	tabSpamBtn.Text = "Spam, Modo y Rangos"
	tabSpamBtn.TextColor3 = Color3.fromRGB(195, 202, 215)
	tabSpamBtn.TextSize = 11
	tabSpamBtn.Font = Enum.Font.GothamBold
	tabSpamBtn.Parent = tabBar

	local t1Corner = Instance.new("UICorner")
	t1Corner.CornerRadius = UDim.new(0, 5)
	t1Corner.Parent = tabOrderBtn

	local t2Corner = Instance.new("UICorner")
	t2Corner.CornerRadius = UDim.new(0, 5)
	t2Corner.Parent = tabSpamBtn

	local timerBanner = Instance.new("TextLabel")
	timerBanner.Size = UDim2.new(1, -16, 0, 22)
	timerBanner.Position = UDim2.new(0, 8, 0, 38)
	timerBanner.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
	timerBanner.TextColor3 = Color3.fromRGB(145, 220, 175)
	timerBanner.TextSize = 10
	timerBanner.Font = Enum.Font.Code
	timerBanner.Text = ("Tiempo: 0.0s | Cerca: 0 | Modo: %s"):format(getTargetModeLabel())
	timerBanner.Parent = bodyFrame

	local timerCorner = Instance.new("UICorner")
	timerCorner.CornerRadius = UDim.new(0, 5)
	timerCorner.Parent = timerBanner

	local orderPanel = Instance.new("Frame")
	orderPanel.Size = UDim2.new(1, -16, 1, -68)
	orderPanel.Position = UDim2.new(0, 8, 0, 64)
	orderPanel.BackgroundTransparency = 1
	orderPanel.Parent = bodyFrame

	local freeCamBtn = Instance.new("TextButton")
	freeCamBtn.Size = UDim2.new(1, 0, 0, 26)
	freeCamBtn.Position = UDim2.new(0, 0, 0, 0)
	freeCamBtn.BorderSizePixel = 0
	freeCamBtn.TextSize = 11
	freeCamBtn.Font = Enum.Font.GothamBold
	freeCamBtn.TextColor3 = Color3.fromRGB(245, 248, 255)
	freeCamBtn.Parent = orderPanel

	local fcCorner = Instance.new("UICorner")
	fcCorner.CornerRadius = UDim.new(0, 5)
	fcCorner.Parent = freeCamBtn

	syncFreeCamUI = function()
		if not freeCamBtn or not freeCamBtn.Parent then return end
		if FREECAM_TOUR_ENABLED then
			freeCamBtn.Text = ("Free Cam Tour: ACTIVA (Spot #%d | Barridas: %d) — Desactivar"):format(tourSpotIndex, tourSweepCount)
			freeCamBtn.BackgroundColor3 = Color3.fromRGB(42, 115, 72)
		else
			freeCamBtn.Text = "Free Cam Tour: DESACTIVADA — Activar"
			freeCamBtn.BackgroundColor3 = Color3.fromRGB(115, 46, 52)
		end
	end

	syncFreeCamUI()
	freeCamBtn.MouseButton1Click:Connect(function()
		setFreeCamTourEnabled(not FREECAM_TOUR_ENABLED)
	end)

	local headerHint = Instance.new("TextLabel")
	headerHint.Size = UDim2.new(1, 0, 0, 18)
	headerHint.Position = UDim2.new(0, 0, 0, 28)
	headerHint.BackgroundTransparency = 1
	headerHint.Text = "min: enemigos cerca (libre en jefes) | seg: espera inicial"
	headerHint.TextColor3 = Color3.fromRGB(165, 173, 188)
	headerHint.TextSize = 10
	headerHint.Font = Enum.Font.Gotham
	headerHint.TextXAlignment = Enum.TextXAlignment.Left
	headerHint.Parent = orderPanel

	local scrollList = Instance.new("ScrollingFrame")
	scrollList.Size = UDim2.new(1, 0, 1, -48)
	scrollList.Position = UDim2.new(0, 0, 0, 48)
	scrollList.BackgroundColor3 = Color3.fromRGB(17, 19, 24)
	scrollList.BorderSizePixel = 0
	scrollList.ScrollBarThickness = 5
	scrollList.CanvasSize = UDim2.new(0, 0, 0, #SKILLS * 34 + 6)
	scrollList.Parent = orderPanel

	local scrollCorner = Instance.new("UICorner")
	scrollCorner.CornerRadius = UDim.new(0, 6)
	scrollCorner.Parent = scrollList

	local listLayout = Instance.new("UIListLayout")
	listLayout.Padding = UDim.new(0, 4)
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Parent = scrollList

	local listPad = Instance.new("UIPadding")
	listPad.PaddingTop = UDim.new(0, 4)
	listPad.PaddingLeft = UDim.new(0, 4)
	listPad.PaddingRight = UDim.new(0, 4)
	listPad.Parent = scrollList

	local spamPanel = Instance.new("ScrollingFrame")
	spamPanel.Size = UDim2.new(1, -16, 1, -68)
	spamPanel.Position = UDim2.new(0, 8, 0, 64)
	spamPanel.BackgroundColor3 = Color3.fromRGB(17, 19, 24)
	spamPanel.BorderSizePixel = 0
	spamPanel.ScrollBarThickness = 5
	spamPanel.CanvasSize = UDim2.new(0, 0, 0, 326)
	spamPanel.Visible = false
	spamPanel.Parent = bodyFrame

	local spamCorner = Instance.new("UICorner")
	spamCorner.CornerRadius = UDim.new(0, 6)
	spamCorner.Parent = spamPanel

	tabOrderBtn.MouseButton1Click:Connect(function()
		orderPanel.Visible = true
		spamPanel.Visible = false
		tabOrderBtn.BackgroundColor3 = Color3.fromRGB(58, 105, 195)
		tabOrderBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		tabSpamBtn.BackgroundColor3 = Color3.fromRGB(38, 42, 54)
		tabSpamBtn.TextColor3 = Color3.fromRGB(195, 202, 215)
	end)

	tabSpamBtn.MouseButton1Click:Connect(function()
		orderPanel.Visible = false
		spamPanel.Visible = true
		tabSpamBtn.BackgroundColor3 = Color3.fromRGB(58, 105, 195)
		tabSpamBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		tabOrderBtn.BackgroundColor3 = Color3.fromRGB(38, 42, 54)
		tabOrderBtn.TextColor3 = Color3.fromRGB(195, 202, 215)
	end)

	local function makeToggleRow(yPos, text, getter, setter)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -8, 0, 28)
		btn.Position = UDim2.new(0, 4, 0, yPos)
		btn.BorderSizePixel = 0
		btn.TextSize = 11
		btn.Font = Enum.Font.GothamBold
		btn.TextColor3 = Color3.fromRGB(245, 248, 255)
		btn.Parent = spamPanel

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 5)
		c.Parent = btn

		local function syncText()
			local on = getter()
			btn.Text = text .. ": " .. (on and "ACTIVADO" or "DESACTIVADO")
			btn.BackgroundColor3 = on and Color3.fromRGB(42, 115, 72) or Color3.fromRGB(72, 44, 48)
		end

		syncText()
		btn.MouseButton1Click:Connect(function()
			setter(not getter())
			syncText()
			saveConfig()
		end)
		return btn
	end

	local function makeModeToggleRow(yPos)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -8, 0, 28)
		btn.Position = UDim2.new(0, 4, 0, yPos)
		btn.BorderSizePixel = 0
		btn.TextSize = 11
		btn.Font = Enum.Font.GothamBold
		btn.TextColor3 = Color3.fromRGB(245, 248, 255)
		btn.Parent = spamPanel

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 5)
		c.Parent = btn

		local function syncText()
			local isFar = (normalizeTargetMode(TARGET_MODE) == "FARTHEST")
			btn.Text = "Modo Objetivo: " .. (isFar and "MÁS LEJANO" or "MÁS CERCANO")
			btn.BackgroundColor3 = isFar and Color3.fromRGB(122, 84, 34) or Color3.fromRGB(42, 96, 138)
		end

		syncText()
		btn.MouseButton1Click:Connect(function()
			local isFar = (normalizeTargetMode(TARGET_MODE) == "FARTHEST")
			TARGET_MODE = isFar and "NEAREST" or "FARTHEST"
			currentTarget = nil
			targetHrp = nil
			targetAcquiredAt = 0
			lastSearch = 0
			syncText()
			saveConfig()
			timerBanner.Text = ("Tiempo: %.1fs | Cerca: %d | Modo: %s"):format(elapsedFromStart(tick()), getNearbyEnemiesCount(), getTargetModeLabel())
		end)
		return btn
	end

	local function makeNumberRow(yPos, labelText, getVal, setVal, minV, maxV, integerOnly)
		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, -8, 0, 28)
		row.Position = UDim2.new(0, 4, 0, yPos)
		row.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
		row.BorderSizePixel = 0
		row.Parent = spamPanel

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 5)
		c.Parent = row

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(0.62, -6, 1, 0)
		lbl.Position = UDim2.new(0, 8, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = labelText
		lbl.TextColor3 = Color3.fromRGB(220, 225, 235)
		lbl.TextSize = 11
		lbl.Font = Enum.Font.Gotham
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = row

		local box = Instance.new("TextBox")
		box.Size = UDim2.new(0.38, -6, 0, 22)
		box.Position = UDim2.new(0.62, 0, 0.5, -11)
		box.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
		box.TextColor3 = Color3.fromRGB(255, 255, 255)
		box.TextSize = 11
		box.Font = Enum.Font.Code
		box.Text = tostring(getVal())
		box.ClearTextOnFocus = false
		box.Parent = row

		local bc = Instance.new("UICorner")
		bc.CornerRadius = UDim.new(0, 4)
		bc.Parent = box

		box.FocusLost:Connect(function()
			local num = tonumber(box.Text)
			if not num then
				box.Text = tostring(getVal())
				return
			end
			if integerOnly then
				num = math.floor(num)
			end
			num = math.max(minV or 0, num)
			if maxV then
				num = math.min(maxV, num)
			end
			setVal(num)
			box.Text = tostring(getVal())
			saveConfig()
		end)
	end

	local function makeStepNumberRow(yPos, labelText, getVal, setVal, stepV, minV, maxV, color)
		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, -8, 0, 30)
		row.Position = UDim2.new(0, 4, 0, yPos)
		row.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
		row.BorderSizePixel = 0
		row.Parent = spamPanel

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 5)
		c.Parent = row

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(0.46, -4, 1, 0)
		lbl.Position = UDim2.new(0, 8, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = labelText
		lbl.TextColor3 = Color3.fromRGB(225, 232, 245)
		lbl.TextSize = 11
		lbl.Font = Enum.Font.GothamBold
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = row

		local minusBtn = Instance.new("TextButton")
		minusBtn.Size = UDim2.new(0, 26, 0, 22)
		minusBtn.Position = UDim2.new(0.48, 0, 0.5, -11)
		minusBtn.BackgroundColor3 = Color3.fromRGB(52, 58, 74)
		minusBtn.Text = "-"
		minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		minusBtn.TextSize = 14
		minusBtn.Font = Enum.Font.GothamBold
		minusBtn.Parent = row

		local mc = Instance.new("UICorner")
		mc.CornerRadius = UDim.new(0, 4)
		mc.Parent = minusBtn

		local valBox = Instance.new("TextBox")
		valBox.Size = UDim2.new(0, 58, 0, 22)
		valBox.Position = UDim2.new(0.48, 30, 0.5, -11)
		valBox.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
		valBox.TextColor3 = color or Color3.fromRGB(130, 220, 255)
		valBox.TextSize = 11
		valBox.Font = Enum.Font.Code
		valBox.Text = tostring(getVal())
		valBox.ClearTextOnFocus = false
		valBox.Parent = row

		local vc = Instance.new("UICorner")
		vc.CornerRadius = UDim.new(0, 4)
		vc.Parent = valBox

		local plusBtn = Instance.new("TextButton")
		plusBtn.Size = UDim2.new(0, 26, 0, 22)
		plusBtn.Position = UDim2.new(0.48, 92, 0.5, -11)
		plusBtn.BackgroundColor3 = Color3.fromRGB(52, 58, 74)
		plusBtn.Text = "+"
		plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		plusBtn.TextSize = 14
		plusBtn.Font = Enum.Font.GothamBold
		plusBtn.Parent = row

		local pc = Instance.new("UICorner")
		pc.CornerRadius = UDim.new(0, 4)
		pc.Parent = plusBtn

		local function applyVal(v)
			local n = tonumber(v) or getVal()
			n = math.clamp(n, minV, maxV)
			n = math.floor(n * 10 + 0.5) / 10
			setVal(n)
			valBox.Text = tostring(n)
			saveConfig()
		end

		minusBtn.MouseButton1Click:Connect(function()
			applyVal(getVal() - stepV)
		end)

		plusBtn.MouseButton1Click:Connect(function()
			applyVal(getVal() + stepV)
		end)

		valBox.FocusLost:Connect(function()
			local parsed = tonumber(valBox.Text)
			if parsed then
				applyVal(parsed)
			else
				valBox.Text = tostring(getVal())
			end
		end)
	end

	makeModeToggleRow(4)
	makeToggleRow(36, "Unirse en Jefes", function() return SQUAD_GROUP_ON_BOSS end, function(v) SQUAD_GROUP_ON_BOSS = v end)

	makeStepNumberRow(68, "Dist. Ataque (studs)", function() return KEY_RANGE end, function(v) KEY_RANGE = v end, KEY_RANGE_STEP, KEY_RANGE_MIN, KEY_RANGE_MAX, Color3.fromRGB(130, 220, 255))
	makeStepNumberRow(102, "Radio Enemigos (studs)", function() return NEAR_ENEMIES_RADIUS end, function(v) NEAR_ENEMIES_RADIUS = v end, NEAR_ENEMIES_STEP, NEAR_ENEMIES_MIN, NEAR_ENEMIES_MAX, Color3.fromRGB(255, 200, 115))

	makeToggleRow(136, "Spam Ataque Básico", function() return BASIC_ATTACK_ENABLED end, function(v) BASIC_ATTACK_ENABLED = v end)
	makeNumberRow(168, "Intervalo Básico (s)", function() return BASIC_ATTACK_INTERVAL end, function(v) BASIC_ATTACK_INTERVAL = v end, 0.01)
	makeToggleRow(200, "Spam Assist & Fruit", function() return SPAM_ASSISTS_AND_FRUITS end, function(v) SPAM_ASSISTS_AND_FRUITS = v end)
	makeToggleRow(232, "Ignorar CD Assist/Fruit", function() return IGNORE_COOLDOWN_ON_ASSISTS_AND_FRUITS end, function(v) IGNORE_COOLDOWN_ON_ASSISTS_AND_FRUITS = v end)
	makeNumberRow(264, "Intervalo Spam A/F (s)", function() return ASSIST_FRUIT_SPAM_INTERVAL end, function(v) ASSIST_FRUIT_SPAM_INTERVAL = v end, 0.01)

	local resetTimerBtn = Instance.new("TextButton")
	resetTimerBtn.Size = UDim2.new(1, -8, 0, 28)
	resetTimerBtn.Position = UDim2.new(0, 4, 0, 296)
	resetTimerBtn.BackgroundColor3 = Color3.fromRGB(58, 76, 118)
	resetTimerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	resetTimerBtn.TextSize = 11
	resetTimerBtn.Font = Enum.Font.GothamBold
	resetTimerBtn.Text = "Reiniciar Cronómetro de Partida (0s)"
	resetTimerBtn.Parent = spamPanel

	local rc = Instance.new("UICorner")
	rc.CornerRadius = UDim.new(0, 5)
	rc.Parent = resetTimerBtn

	resetTimerBtn.MouseButton1Click:Connect(function()
		runStartTime = tick()
		timerBanner.Text = ("Tiempo: 0.0s | Cerca: %d | Modo: %s"):format(getNearbyEnemiesCount(), getTargetModeLabel())
	end)

	local rowBadges = {}

	refreshOrderUI = function()
		table.clear(rowBadges)
		for _, child in ipairs(scrollList:GetChildren()) do
			if child:IsA("Frame") then
				child:Destroy()
			end
		end

		scrollList.CanvasSize = UDim2.new(0, 0, 0, #SKILLS * 34 + 8)

		for idx, s in ipairs(SKILLS) do
			local itemFrame = Instance.new("Frame")
			itemFrame.Size = UDim2.new(1, -6, 0, 30)
			itemFrame.LayoutOrder = idx
			itemFrame.BackgroundColor3 = Color3.fromRGB(28, 32, 42)
			itemFrame.BorderSizePixel = 0
			itemFrame.Parent = scrollList

			local ic = Instance.new("UICorner")
			ic.CornerRadius = UDim.new(0, 5)
			ic.Parent = itemFrame

			local upBtn = Instance.new("TextButton")
			upBtn.Size = UDim2.new(0, 22, 0, 22)
			upBtn.Position = UDim2.new(0, 4, 0.5, -11)
			upBtn.BackgroundColor3 = Color3.fromRGB(46, 52, 66)
			upBtn.Text = "▲"
			upBtn.TextColor3 = Color3.fromRGB(235, 240, 250)
			upBtn.TextSize = 10
			upBtn.Font = Enum.Font.GothamBold
			upBtn.Parent = itemFrame

			local downBtn = Instance.new("TextButton")
			downBtn.Size = UDim2.new(0, 22, 0, 22)
			downBtn.Position = UDim2.new(0, 28, 0.5, -11)
			downBtn.BackgroundColor3 = Color3.fromRGB(46, 52, 66)
			downBtn.Text = "▼"
			downBtn.TextColor3 = Color3.fromRGB(235, 240, 250)
			downBtn.TextSize = 10
			downBtn.Font = Enum.Font.GothamBold
			downBtn.Parent = itemFrame

			local nameLbl = Instance.new("TextLabel")
			nameLbl.Size = UDim2.new(0, 84, 1, 0)
			nameLbl.Position = UDim2.new(0, 54, 0, 0)
			nameLbl.BackgroundTransparency = 1
			nameLbl.Text = idx .. ". " .. (s.label or s.action)
			nameLbl.TextColor3 = Color3.fromRGB(240, 244, 250)
			nameLbl.TextSize = 11
			nameLbl.Font = Enum.Font.GothamBold
			nameLbl.TextXAlignment = Enum.TextXAlignment.Left
			nameLbl.Parent = itemFrame

			local statusBadge = Instance.new("TextLabel")
			statusBadge.Size = UDim2.new(0, 52, 0, 20)
			statusBadge.Position = UDim2.new(0, 140, 0.5, -10)
			statusBadge.BackgroundTransparency = 1
			statusBadge.Text = "SPAM"
			statusBadge.TextColor3 = Color3.fromRGB(120, 225, 155)
			statusBadge.TextSize = 10
			statusBadge.Font = Enum.Font.Code
			statusBadge.Parent = itemFrame
			rowBadges[s] = statusBadge

			local minBox = Instance.new("TextBox")
			minBox.Size = UDim2.new(0, 28, 0, 22)
			minBox.Position = UDim2.new(1, -92, 0.5, -11)
			minBox.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
			minBox.TextColor3 = Color3.fromRGB(130, 225, 255)
			minBox.TextSize = 11
			minBox.Font = Enum.Font.Code
			minBox.Text = tostring(s.minEnemies or 0)
			minBox.ClearTextOnFocus = false
			minBox.Parent = itemFrame

			local mc = Instance.new("UICorner")
			mc.CornerRadius = UDim.new(0, 4)
			mc.Parent = minBox

			local mTag = Instance.new("TextLabel")
			mTag.Size = UDim2.new(0, 24, 1, 0)
			mTag.Position = UDim2.new(1, -116, 0, 0)
			mTag.BackgroundTransparency = 1
			mTag.Text = "min:"
			mTag.TextColor3 = Color3.fromRGB(165, 172, 185)
			mTag.TextSize = 9
			mTag.Font = Enum.Font.Gotham
			mTag.Parent = itemFrame

			local delayBox = Instance.new("TextBox")
			delayBox.Size = UDim2.new(0, 34, 0, 22)
			delayBox.Position = UDim2.new(1, -38, 0.5, -11)
			delayBox.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
			delayBox.TextColor3 = Color3.fromRGB(255, 225, 130)
			delayBox.TextSize = 11
			delayBox.Font = Enum.Font.Code
			delayBox.Text = tostring(s.startDelay or 0)
			delayBox.ClearTextOnFocus = false
			delayBox.Parent = itemFrame

			local dc = Instance.new("UICorner")
			dc.CornerRadius = UDim.new(0, 4)
			dc.Parent = delayBox

			local dTag = Instance.new("TextLabel")
			dTag.Size = UDim2.new(0, 22, 1, 0)
			dTag.Position = UDim2.new(1, -60, 0, 0)
			dTag.BackgroundTransparency = 1
			dTag.Text = "seg:"
			dTag.TextColor3 = Color3.fromRGB(165, 172, 185)
			dTag.TextSize = 9
			dTag.Font = Enum.Font.Gotham
			dTag.Parent = itemFrame

			minBox.FocusLost:Connect(function()
				local parsed = tonumber(minBox.Text)
				if not parsed then
					minBox.Text = tostring(s.minEnemies or 0)
					return
				end
				s.minEnemies = math.max(0, math.floor(parsed))
				minBox.Text = tostring(s.minEnemies)
				saveConfig()
			end)

			delayBox.FocusLost:Connect(function()
				local parsed = tonumber(delayBox.Text)
				if not parsed then
					delayBox.Text = tostring(s.startDelay or 0)
					return
				end
				s.startDelay = math.max(0, parsed)
				delayBox.Text = tostring(s.startDelay)
				saveConfig()
			end)

			upBtn.MouseButton1Click:Connect(function()
				if idx > 1 then
					SKILLS[idx], SKILLS[idx - 1] = SKILLS[idx - 1], SKILLS[idx]
					saveConfig()
					refreshOrderUI()
				end
			end)

			downBtn.MouseButton1Click:Connect(function()
				if idx < #SKILLS then
					SKILLS[idx], SKILLS[idx + 1] = SKILLS[idx + 1], SKILLS[idx]
					saveConfig()
					refreshOrderUI()
				end
			end)
		end
	end

	refreshOrderUI()

	task.spawn(function()
		local uiInterval = MOBILE_OPTIMIZED and 0.45 or 0.25
		while scriptRunning and screenGui.Parent do
			if active and not minimized then
				local elapsed = elapsedFromStart(tick())
				local nearCount = getNearbyEnemiesCount()
				local targetIsBoss = currentTarget and isBossModel(currentTarget)
				timerBanner.Text = ("Tiempo: %.1fs | Cerca: %d | Modo: %s"):format(elapsed, nearCount, getTargetModeLabel())
				syncFreeCamUI()

				for s, badge in pairs(rowBadges) do
					if badge and badge.Parent then
						local rem = (s.startDelay or 0) - elapsed
						local reqMin = math.max(0, math.floor(tonumber(s.minEnemies) or 0))
						if rem > 0 then
							badge.Text = ("%.1fs"):format(rem)
							badge.TextColor3 = Color3.fromRGB(245, 195, 95)
						elseif not targetIsBoss and reqMin > 0 and nearCount < reqMin then
							badge.Text = ("< %d"):format(reqMin)
							badge.TextColor3 = Color3.fromRGB(160, 175, 200)
						else
							badge.Text = "SPAM"
							badge.TextColor3 = Color3.fromRGB(125, 225, 160)
						end
					end
				end
			elseif not active and not minimized then
				timerBanner.Text = "Esperando reaparicion del personaje..."
				syncFreeCamUI()
			end

			task.wait(uiInterval)
		end
	end)
end

buildUI()
--==================================================
-- DETECTOR DE JEFES
--==================================================

local function isBossCandidate(model)
	if not model:IsA("Model") then
		return false
	end

	local lowerName = string.lower(model.Name)

	if FINAL_BOSS_NAME then
		return lowerName == string.lower(FINAL_BOSS_NAME)
	end

	if model:GetAttribute("IsBoss") == true
		or model:GetAttribute("IsFinalBoss") == true then
		return true
	end

	return string.find(lowerName, "boss", 1, true) ~= nil
		or string.find(lowerName, "jefe", 1, true) ~= nil
end

local function registerBoss(model)
	if not isBossCandidate(model) then
		return
	end

	if bossIndex[model] then
		return
	end

	bossCounter = bossCounter + 1

	bossIndex[model] = bossCounter
	bossOrder[bossCounter] = model

	if DEBUG then
		print("[AutoFarm] Jefe detectado:", model.Name, "| Numero:", bossCounter)
	end
end

local function bossDefeated(model)
	if not model then
		return false
	end

	if model:GetAttribute("IsDead") == true then
		return true
	end

	local bossHumanoid = model:FindFirstChildWhichIsA("Humanoid", true)

	if bossHumanoid and bossHumanoid.Health <= 0 then
		return true
	end

	local names = { "Health", "CurrentHealth", "HP", "BossHealth" }

	for _, attributeName in ipairs(names) do
		local health = model:GetAttribute(attributeName)

		if typeof(health) == "number" and health <= 0 then
			return true
		end
	end

	for _, healthName in ipairs(names) do
		local healthObject = model:FindFirstChild(healthName, true)

		if healthObject
			and (healthObject:IsA("NumberValue") or healthObject:IsA("IntValue"))
			and healthObject.Value <= 0 then
			return true
		end
	end

	return false
end

for _, model in ipairs(monstersFolder:GetChildren()) do
	registerBoss(model)
end

connect(monstersFolder.ChildAdded, function(model)
	registerBoss(model)
end)

--==================================================
-- VIGILAR LA MUERTE DEL SEGUNDO JEFE
--==================================================

task.spawn(function()
	local lastScan = 0
	local scanGap = MOBILE_OPTIMIZED and 1.8 or 1.0

	while scriptRunning do
		if not active then
			task.wait(BOSS_CHECK_INTERVAL)
			continue
		end

		local now = tick()
		if not FINAL_BOSS_NAME and (now - lastScan) >= scanGap then
			lastScan = now
			for _, model in ipairs(monstersFolder:GetChildren()) do
				registerBoss(model)
			end
		end

		local bossToWatch = nil

		if FINAL_BOSS_NAME then
			for _, model in ipairs(monstersFolder:GetChildren()) do
				if string.lower(model.Name) == string.lower(FINAL_BOSS_NAME) then
					bossToWatch = model
					break
				end
			end
		else
			bossToWatch = bossOrder[BOSS_NUMBER_TO_WATCH]
		end

		if bossToWatch and bossDefeated(bossToWatch) then
			print("[AutoFarm] Jefe final derrotado!")
			print("[AutoFarm] Finalizando automatizacion...")

			stop("[AutoFarm] Partida finalizada. Todo detenido.")

			break
		end

		task.wait(BOSS_CHECK_INTERVAL)
	end
end)

--==================================================
-- CICLO FREECAM TOUR POR BARRIDAS (NO BLOQUEA AUTOFARM)
--==================================================

task.spawn(function()
	local armedWave = false
	local emptySince = nil
	local initializedSpot = false
	local dimensionLockedInRun = false

	while scriptRunning and not manualStopped do
		if not FREECAM_TOUR_ENABLED or #FREECAM_SPOTS == 0 then
			armedWave = false
			emptySince = nil
			dimensionLockedInRun = false
			releaseTourCamera()
			task.wait(0.25)
			continue
		end

		if game.PlaceId ~= FREECAM_TARGET_PLACE_ID then
			armedWave = false
			emptySince = nil
			dimensionLockedInRun = false
			releaseTourCamera()
			task.wait(0.5)
			continue
		end

		if not dimensionLockedInRun then
			if not isInTargetDimension() then
				armedWave = false
				emptySince = nil
				releaseTourCamera()
				task.wait(0.5)
				continue
			end
			dimensionLockedInRun = true
		end

		if FREECAM_SWEEP_LOCK_TO_COUNT then
			tourSpotIndex = getSpotIndexForSweep(tourSweepCount)
		end

		local cam = workspace.CurrentCamera
		local lostLock = (cam ~= nil and cam.CameraType ~= Enum.CameraType.Scriptable and not tourActiveTween)

		if not initializedSpot then
			initializedSpot = true
			applyTourSpot(FREECAM_SPOTS[tourSpotIndex], true)
		elseif not tourActiveCamera or lostLock then
			applyTourSpot(FREECAM_SPOTS[tourSpotIndex], true)
		end

		local liveMobs = 0
		for _, m in ipairs(monstersFolder:GetChildren()) do
			if m:IsA("Model") and isAlive(m) then
				liveMobs += 1
			end
		end

		if liveMobs > 0 then
			armedWave = true
			emptySince = nil
		elseif armedWave then
			local now = tick()
			if not emptySince then
				emptySince = now
			elseif (now - emptySince) >= FREECAM_SWEEP_CLEAR_DELAY then
				armedWave = false
				emptySince = nil
				tourSweepCount += 1

				if FREECAM_SWEEP_LOCK_TO_COUNT then
					tourSpotIndex = getSpotIndexForSweep(tourSweepCount)
				elseif tourSpotIndex < #FREECAM_SPOTS then
					tourSpotIndex += 1
				elseif FREECAM_LOOP_SPOTS then
					tourSpotIndex = 1
				end

				applyTourSpot(FREECAM_SPOTS[tourSpotIndex], false)
				if type(syncFreeCamUI) == "function" then
					pcall(syncFreeCamUI)
				end
			end
		end

		task.wait(0.12)
	end

	releaseTourCamera()
end)
--==================================================
-- NOCLIP SOLO MIENTRAS VUELA
--==================================================

connect(RunService.Stepped, function()
	if not active or not flightEngaged or not hasValidCharacter() then
		return
	end

	for i = 1, #charParts do
		local part = charParts[i]

		if part.Parent and part.CanCollide then
			part.CanCollide = false
		end
	end
end)

--==================================================
-- VUELO MEJORADO + ESQUIVE + REPOSO SIN ENEMIGOS
--==================================================

connect(RunService.Heartbeat, function(dt)
	if not active or manualStopped then return end

	if not hasValidCharacter() then
		pauseForDeath()
		return
	end

	dt = math.min(dt, 0.1)
	local pos = hrp.Position

	-- 1. ESQUIVAR
	if DODGE and hasActiveZones then
		if inAnyZone(pos, ZONE_MARGIN) then
			setFlightActiveState()

			if dodgeGoal and inAnyZone(dodgeGoal, ZONE_MARGIN + SAFE_EXTRA) then
				dodgeGoal = nil
			end

			if PRIORITIZE_BOSS_ATTACK_SPACE
				and targetValid()
				and targetHrp
				and targetHrp.Parent
				and isBossModel(currentTarget) then

				local bossNearGoal = pickSafePointNearBoss(targetHrp.Position, pos, ZONE_MARGIN + SAFE_EXTRA)
					or pickSafePointNearBoss(targetHrp.Position, pos, BOSS_RELAXED_MARGIN)

				if bossNearGoal then
					dodgeGoal = bossNearGoal
				end
			end

			dodgeGoal = dodgeGoal or pickSafePoint(pos)

			if dodgeGoal then
				local offset = dodgeGoal - pos
				local distance = offset.Magnitude

				if distance > 0.5 then
					local step = math.min(DODGE_SPEED * dt, distance)
					local dir = offset / distance
					local nextPos = pos + dir * step

					local lookDir
					if targetValid() and targetHrp and targetHrp.Parent and isBossModel(currentTarget) then
						local toBoss = targetHrp.Position - nextPos
						lookDir = Vector3.new(toBoss.X, 0, toBoss.Z)
					else
						lookDir = Vector3.new(dir.X, 0, dir.Z)
					end

					if lookDir.Magnitude < 1e-4 then
						lookDir = hrp.CFrame.LookVector
					else
						lookDir = lookDir.Unit
					end

					currentVelocity = dir * DODGE_SPEED
					hrp.CFrame = CFrame.lookAt(nextPos, nextPos + lookDir)
					hrp.AssemblyLinearVelocity = Vector3.zero
					hrp.AssemblyAngularVelocity = Vector3.zero

					return
				else
					dodgeGoal = nil
				end
			end

			currentVelocity = Vector3.zero
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.AssemblyAngularVelocity = Vector3.zero
			return
		else
			dodgeGoal = nil
		end
	end

	-- 2. VALIDAR OBJETIVO
	if not targetValid() then
		if currentTarget then
			dropTarget(false, "muerto o removido")
		end

		local now = tick()

		if now - lastSearch >= RETARGET_INTERVAL then
			lastSearch = now
			findNextTarget()
		end

		if not currentTarget then
			if not hasAnyValidMonster() then
				setGroundedIdleState()
			else
				setFlightActiveState()
				applySmoothFlight(pos, Vector3.zero, hrp.CFrame.LookVector, dt)
			end
			return
		end
	end

	setFlightActiveState()

	-- 3. MOVIMIENTO HACIA EL ENEMIGO
	local desiredTargetPos = targetHrp.Position + Vector3.new(0, HOVER_HEIGHT_OFFSET, 0)
	local offset = desiredTargetPos - pos
	local distance = offset.Magnitude

	if distance < 1e-3 then
		applySmoothFlight(pos, Vector3.zero, hrp.CFrame.LookVector, dt)
		return
	end

	local dir = offset / distance
	local flat = Vector3.new(dir.X, 0, dir.Z)
	local look = flat.Magnitude > 1e-3
		and flat.Unit
		or hrp.CFrame.LookVector

	if distance > STOP_DISTANCE then
		local maxStep = math.min(FLY_SPEED * dt, distance - STOP_DISTANCE)
		local desiredSpeed = math.min(FLY_SPEED, maxStep / math.max(dt, 1e-4))
		local moveDir = findClearFlightDir(pos, dir, math.max(maxStep, 2))

		if moveDir then
			applySmoothFlight(pos, moveDir * desiredSpeed, look, dt)
			arriveTime = tick()
		else
			applySmoothFlight(pos, Vector3.zero, look, dt)
			arriveTime = tick()
		end
	else
		applySmoothFlight(pos, Vector3.zero, look, dt)

		if tick() - arriveTime > STUCK_TIME then
			dropTarget(true, "STUCK_TIME")
		end
	end
end)

--==================================================
-- TECLAS DE CONTROL (Q = DETENER)
--==================================================

connect(UserInputService.InputBegan, function(input, processed)
	if processed then return end

	if input.KeyCode == Enum.KeyCode.Q then
		stop()
	end
end)

--==================================================
-- INICIADO
--==================================================

print("[AutoFarm] Iniciado (prioridad skills + BasicAttack + optimizado movil + auto-reactivacion + modo cerca/lejano + FreeCam Tour).")
print("[AutoFarm] Presiona Q para detener.")
