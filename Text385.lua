--------------------------------------------------
-- TOGGLE
--------------------------------------------------
if getgenv().CAM_FIX then
	getgenv().CAM_FIX = false

	local player = game.Players.LocalPlayer

	-- 🔥 restaurar valores originales
	if getgenv().OLD_CAM_MODE then
		player.CameraMode = getgenv().OLD_CAM_MODE
	end

	if getgenv().OLD_MAX then
		player.CameraMaxZoomDistance = getgenv().OLD_MAX
	end

	if getgenv().OLD_MIN then
		player.CameraMinZoomDistance = getgenv().OLD_MIN
	end

	return
end

getgenv().CAM_FIX = true
--------------------------------------------------

local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")

--------------------------------------------------
-- GUARDAR VALORES
--------------------------------------------------
getgenv().OLD_CAM_MODE = player.CameraMode
getgenv().OLD_MAX = player.CameraMaxZoomDistance
getgenv().OLD_MIN = player.CameraMinZoomDistance

--------------------------------------------------
-- APLICAR FIX
--------------------------------------------------
player.CameraMode = Enum.CameraMode.Classic
player.CameraMaxZoomDistance = 30
player.CameraMinZoomDistance = 15

RunService.RenderStepped:Wait()

-- 🔥 desbloquear zoom
if getgenv().CAM_FIX then
	player.CameraMinZoomDistance = 0
end
