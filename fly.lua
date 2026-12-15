local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local speed = 60
local active = false
local flyUp = false
local flyDown = false
local isClosing = false

local conn, lv, ao, att, charConn

local parentGui = pcall(function() return CoreGui.Name end) and CoreGui or player:WaitForChild("PlayerGui")

if parentGui:FindFirstChild("NonaShopFlyHUD") then
	parentGui.NonaShopFlyHUD:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NonaShopFlyHUD"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = parentGui

local introLabel = Instance.new("TextLabel")
introLabel.Size = UDim2.new(1, 0, 0, 90)
introLabel.Position = UDim2.new(0, 0, 0.44, 0)
introLabel.BackgroundTransparency = 1
introLabel.Text = "For Nona"
introLabel.Font = Enum.Font.FredokaOne
introLabel.TextSize = 58
introLabel.TextColor3 = Color3.fromRGB(255, 190, 228)
introLabel.TextTransparency = 1
introLabel.Parent = screenGui

local introScale = Instance.new("UIScale")
introScale.Scale = 0.85
introScale.Parent = introLabel

local introStroke = Instance.new("UIStroke")
introStroke.Color = Color3.fromRGB(236, 72, 153)
introStroke.Thickness = 3
introStroke.Transparency = 1
introStroke.Parent = introLabel

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 276, 0, 206)
mainFrame.Position = UDim2.new(0.5, -138, 0.06, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(36, 12, 28)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local mainScale = Instance.new("UIScale")
mainScale.Scale = 0.85
mainScale.Parent = mainFrame

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 20)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(255, 105, 180)
mainStroke.Thickness = 2
mainStroke.Transparency = 0.15
mainStroke.Parent = mainFrame

local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(78, 22, 58)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(45, 13, 34)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 8, 20))
})
mainGradient.Rotation = 135
mainGradient.Parent = mainFrame

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 44)
topBar.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
topBar.BackgroundTransparency = 0.9
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -78, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Нонас шоп самый крутой"
titleLabel.Font = Enum.Font.FredokaOne
titleLabel.TextSize = 15
titleLabel.TextColor3 = Color3.fromRGB(255, 205, 235)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local titleStroke = Instance.new("UIStroke")
titleStroke.Color = Color3.fromRGB(157, 23, 77)
titleStroke.Thickness = 1.2
titleStroke.Transparency = 0.3
titleStroke.Parent = titleLabel

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 26, 0, 26)
minBtn.Position = UDim2.new(1, -64, 0.5, -13)
minBtn.BackgroundColor3 = Color3.fromRGB(236, 72, 153)
minBtn.Text = "−"
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.AutoButtonColor = false
minBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 9)
minCorner.Parent = minBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 26, 0, 26)
closeBtn.Position = UDim2.new(1, -33, 0.5, -13)
closeBtn.BackgroundColor3 = Color3.fromRGB(190, 24, 93)
closeBtn.Text = "×"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.AutoButtonColor = false
closeBtn.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 9)
closeCorner.Parent = closeBtn

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -24, 1, -54)
contentFrame.Position = UDim2.new(0, 12, 0, 48)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

local statusBanner = Instance.new("Frame")
statusBanner.Size = UDim2.new(1, 0, 0, 26)
statusBanner.Position = UDim2.new(0, 0, 0, 0)
statusBanner.BackgroundColor3 = Color3.fromRGB(66, 18, 48)
statusBanner.BorderSizePixel = 0
statusBanner.Parent = contentFrame

local statusCorner = Instance.new("UICorner")
statusCorner.CornerRadius = UDim.new(0, 8)
statusCorner.Parent = statusBanner

local statusStroke = Instance.new("UIStroke")
statusStroke.Color = Color3.fromRGB(244, 114, 182)
statusStroke.Thickness = 1
statusStroke.Transparency = 0.65
statusStroke.Parent = statusBanner

local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(1, -16, 1, 0)
statusText.Position = UDim2.new(0, 8, 0, 0)
statusText.BackgroundTransparency = 1
statusText.Text = "● СТАТУС: ПОЛЁТ ВЫКЛЮЧЕН"
statusText.Font = Enum.Font.GothamBold
statusText.TextSize = 11
statusText.TextColor3 = Color3.fromRGB(255, 182, 222)
statusText.TextXAlignment = Enum.TextXAlignment.Left
statusText.Parent = statusBanner

local onBtn = Instance.new("TextButton")
onBtn.Size = UDim2.new(0.485, 0, 0, 40)
onBtn.Position = UDim2.new(0, 0, 0, 32)
onBtn.BackgroundColor3 = Color3.fromRGB(236, 72, 153)
onBtn.Text = "Включить"
onBtn.Font = Enum.Font.GothamBold
onBtn.TextSize = 14
onBtn.TextColor3 = Color3.new(1, 1, 1)
onBtn.AutoButtonColor = false
onBtn.Parent = contentFrame

local onCorner = Instance.new("UICorner")
onCorner.CornerRadius = UDim.new(0, 12)
onCorner.Parent = onBtn

local onStroke = Instance.new("UIStroke")
onStroke.Color = Color3.fromRGB(255, 182, 222)
onStroke.Thickness = 1.2
onStroke.Transparency = 0.5
onStroke.Parent = onBtn

local offBtn = Instance.new("TextButton")
offBtn.Size = UDim2.new(0.485, 0, 0, 40)
offBtn.Position = UDim2.new(0.515, 0, 0, 32)
offBtn.BackgroundColor3 = Color3.fromRGB(131, 24, 67)
offBtn.Text = "Выключить"
offBtn.Font = Enum.Font.GothamBold
offBtn.TextSize = 14
offBtn.TextColor3 = Color3.new(1, 1, 1)
offBtn.AutoButtonColor = false
offBtn.Parent = contentFrame

local offCorner = Instance.new("UICorner")
offCorner.CornerRadius = UDim.new(0, 12)
offCorner.Parent = offBtn

local offStroke = Instance.new("UIStroke")
offStroke.Color = Color3.fromRGB(244, 114, 182)
offStroke.Thickness = 1.2
offStroke.Transparency = 0.7
offStroke.Parent = offBtn

local upBtn = Instance.new("TextButton")
upBtn.Size = UDim2.new(0.485, 0, 0, 34)
upBtn.Position = UDim2.new(0, 0, 0, 78)
upBtn.BackgroundColor3 = Color3.fromRGB(157, 23, 77)
upBtn.Text = "▲ Вверх"
upBtn.Font = Enum.Font.GothamBold
upBtn.TextSize = 13
upBtn.TextColor3 = Color3.fromRGB(255, 228, 242)
upBtn.AutoButtonColor = false
upBtn.Parent = contentFrame

local upCorner = Instance.new("UICorner")
upCorner.CornerRadius = UDim.new(0, 10)
upCorner.Parent = upBtn

local downBtn = Instance.new("TextButton")
downBtn.Size = UDim2.new(0.485, 0, 0, 34)
downBtn.Position = UDim2.new(0.515, 0, 0, 78)
downBtn.BackgroundColor3 = Color3.fromRGB(157, 23, 77)
downBtn.Text = "▼ Вниз"
downBtn.Font = Enum.Font.GothamBold
downBtn.TextSize = 13
downBtn.TextColor3 = Color3.fromRGB(255, 228, 242)
downBtn.AutoButtonColor = false
downBtn.Parent = contentFrame

local downCorner = Instance.new("UICorner")
downCorner.CornerRadius = UDim.new(0, 10)
downCorner.Parent = downBtn

local speedDown = Instance.new("TextButton")
speedDown.Size = UDim2.new(0.22, 0, 0, 32)
speedDown.Position = UDim2.new(0, 0, 0, 118)
speedDown.BackgroundColor3 = Color3.fromRGB(219, 39, 119)
speedDown.Text = "−15"
speedDown.Font = Enum.Font.GothamBold
speedDown.TextSize = 13
speedDown.TextColor3 = Color3.new(1, 1, 1)
speedDown.AutoButtonColor = false
speedDown.Parent = contentFrame

local sdCorner = Instance.new("UICorner")
sdCorner.CornerRadius = UDim.new(0, 9)
sdCorner.Parent = speedDown

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.52, 0, 0, 32)
speedLabel.Position = UDim2.new(0.24, 0, 0, 118)
speedLabel.BackgroundColor3 = Color3.fromRGB(74, 18, 52)
speedLabel.Text = "Скорость: " .. speed
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextSize = 13
speedLabel.TextColor3 = Color3.fromRGB(255, 205, 235)
speedLabel.Parent = contentFrame

local slCorner = Instance.new("UICorner")
slCorner.CornerRadius = UDim.new(0, 9)
slCorner.Parent = speedLabel

local speedUp = Instance.new("TextButton")
speedUp.Size = UDim2.new(0.22, 0, 0, 32)
speedUp.Position = UDim2.new(0.78, 0, 0, 118)
speedUp.BackgroundColor3 = Color3.fromRGB(219, 39, 119)
speedUp.Text = "+15"
speedUp.Font = Enum.Font.GothamBold
speedUp.TextSize = 13
speedUp.TextColor3 = Color3.new(1, 1, 1)
speedUp.AutoButtonColor = false
speedUp.Parent = contentFrame

local suCorner = Instance.new("UICorner")
suCorner.CornerRadius = UDim.new(0, 9)
suCorner.Parent = speedUp

local function addPressAnim(btn)
	local scale = Instance.new("UIScale")
	scale.Scale = 1
	scale.Parent = btn

	local function pressIn()
		TweenService:Create(scale, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.93}):Play()
	end

	local function pressOut()
		TweenService:Create(scale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	end

	btn.MouseButton1Down:Connect(pressIn)
	btn.MouseButton1Up:Connect(pressOut)
	btn.MouseLeave:Connect(pressOut)
end

for _, b in ipairs({onBtn, offBtn, upBtn, downBtn, speedDown, speedUp, minBtn, closeBtn}) do
	addPressAnim(b)
end

local function cleanupPhysics()
	if conn then conn:Disconnect() conn = nil end
	if lv then lv:Destroy() lv = nil end
	if ao then ao:Destroy() ao = nil end
	if att then att:Destroy() att = nil end
	if charConn then charConn:Disconnect() charConn = nil end

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.PlatformStand = false
	end
	if char then
		for _, p in ipairs(char:GetDescendants()) do
			if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
				p.CanCollide = true
			end
		end
	end
end

local function updateButtons()
	local tweenInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	if active then
		TweenService:Create(onBtn, tweenInfo, {BackgroundColor3 = Color3.fromRGB(255, 20, 147)}):Play()
		TweenService:Create(onStroke, tweenInfo, {Transparency = 0.1}):Play()
		TweenService:Create(offBtn, tweenInfo, {BackgroundColor3 = Color3.fromRGB(92, 16, 48)}):Play()
		TweenService:Create(offStroke, tweenInfo, {Transparency = 0.75}):Play()
		TweenService:Create(statusBanner, tweenInfo, {BackgroundColor3 = Color3.fromRGB(115, 20, 74)}):Play()
		TweenService:Create(statusStroke, tweenInfo, {Transparency = 0.15}):Play()
		statusText.Text = "● СТАТУС: ПОЛЁТ ВКЛЮЧЕН"
		statusText.TextColor3 = Color3.fromRGB(255, 220, 242)
	else
		TweenService:Create(onBtn, tweenInfo, {BackgroundColor3 = Color3.fromRGB(219, 39, 119)}):Play()
		TweenService:Create(onStroke, tweenInfo, {Transparency = 0.55}):Play()
		TweenService:Create(offBtn, tweenInfo, {BackgroundColor3 = Color3.fromRGB(157, 23, 77)}):Play()
		TweenService:Create(offStroke, tweenInfo, {Transparency = 0.35}):Play()
		TweenService:Create(statusBanner, tweenInfo, {BackgroundColor3 = Color3.fromRGB(66, 18, 48)}):Play()
		TweenService:Create(statusStroke, tweenInfo, {Transparency = 0.65}):Play()
		statusText.Text = "● СТАТУС: ПОЛЁТ ВЫКЛЮЧЕН"
		statusText.TextColor3 = Color3.fromRGB(255, 182, 222)
	end
end

local function toggle(state)
	if active == state then return end
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not root or not hum then
		active = false
		updateButtons()
		return
	end

	active = state
	updateButtons()

	if active then
		hum.PlatformStand = true

		att = Instance.new("Attachment")
		att.Parent = root

		lv = Instance.new("LinearVelocity")
		lv.Attachment0 = att
		lv.MaxForce = math.huge
		lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
		lv.VectorVelocity = Vector3.zero
		lv.Parent = root

		ao = Instance.new("AlignOrientation")
		ao.Attachment0 = att
		ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
		ao.MaxTorque = math.huge
		ao.Responsiveness = 50
		ao.Parent = root

		charConn = hum.Died:Connect(function()
			active = false
			updateButtons()
			cleanupPhysics()
		end)

		conn = RunService.RenderStepped:Connect(function()
			if not char or not char.Parent or not root or not root.Parent then
				active = false
				updateButtons()
				cleanupPhysics()
				return
			end

			for _, p in ipairs(char:GetDescendants()) do
				if p:IsA("BasePart") then
					p.CanCollide = false
				end
			end

			local moveDir = hum.MoveDirection
			local forward = camera.CFrame.LookVector
			local right = camera.CFrame.RightVector
			local flatForward = Vector3.new(forward.X, 0, forward.Z)
			local flatRight = Vector3.new(right.X, 0, right.Z)

			if flatForward.Magnitude > 0 then flatForward = flatForward.Unit end
			if flatRight.Magnitude > 0 then flatRight = flatRight.Unit end

			local fInput = moveDir:Dot(flatForward)
			local rInput = moveDir:Dot(flatRight)
			local move = (forward * fInput) + (right * rInput)

			if UserInputService:IsKeyDown(Enum.KeyCode.Space) or flyUp then
				move += Vector3.yAxis
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or flyDown then
				move -= Vector3.yAxis
			end

			if move.Magnitude > 0 then
				lv.VectorVelocity = move.Unit * speed
			else
				lv.VectorVelocity = Vector3.zero
			end

			ao.CFrame = camera.CFrame
		end)
	else
		cleanupPhysics()
	end
end

onBtn.MouseButton1Click:Connect(function() toggle(true) end)
offBtn.MouseButton1Click:Connect(function() toggle(false) end)

upBtn.MouseButton1Down:Connect(function()
	flyUp = true
	TweenService:Create(upBtn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(244, 114, 182)}):Play()
end)
upBtn.MouseButton1Up:Connect(function()
	flyUp = false
	TweenService:Create(upBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(157, 23, 77)}):Play()
end)
upBtn.MouseLeave:Connect(function()
	flyUp = false
	TweenService:Create(upBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(157, 23, 77)}):Play()
end)

downBtn.MouseButton1Down:Connect(function()
	flyDown = true
	TweenService:Create(downBtn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(244, 114, 182)}):Play()
end)
downBtn.MouseButton1Up:Connect(function()
	flyDown = false
	TweenService:Create(downBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(157, 23, 77)}):Play()
end)
downBtn.MouseLeave:Connect(function()
	flyDown = false
	TweenService:Create(downBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(157, 23, 77)}):Play()
end)

local function pulseSpeedLabel()
	speedLabel.Text = "Скорость: " .. speed
	local sScale = speedLabel:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", speedLabel)
	sScale.Scale = 1.1
	TweenService:Create(sScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
end

speedUp.MouseButton1Click:Connect(function()
	speed = math.min(speed + 15, 300)
	pulseSpeedLabel()
end)

speedDown.MouseButton1Click:Connect(function()
	speed = math.max(speed - 15, 15)
	pulseSpeedLabel()
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
	if isClosing then return end
	minimized = not minimized
	minBtn.Text = minimized and "+" or "−"
	if not minimized then
		contentFrame.Visible = true
	end
	local tw = TweenService:Create(mainFrame, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Size = minimized and UDim2.new(0, 276, 0, 44) or UDim2.new(0, 276, 0, 206)
	})
	tw:Play()
	if minimized then
		tw.Completed:Connect(function()
			if minimized then
				contentFrame.Visible = false
			end
		end)
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	if isClosing then return end
	isClosing = true
	active = false
	cleanupPhysics()
	local closeTween = TweenService:Create(mainScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0.7})
	closeTween:Play()
	closeTween.Completed:Wait()
	screenGui:Destroy()
end)

local dragging, dragInput, dragStart, startPos
topBar.InputBegan:Connect(function(input)
	if isClosing then return end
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

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if gp or isClosing then return end
	if input.KeyCode == Enum.KeyCode.Z then
		toggle(true)
	elseif input.KeyCode == Enum.KeyCode.X then
		toggle(false)
	end
end)

updateButtons()

task.spawn(function()
	local inText = TweenService:Create(introLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0})
	local inStroke = TweenService:Create(introStroke, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 0.1})
	local inScale = TweenService:Create(introScale, TweenInfo.new(0.75, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1})
	inText:Play()
	inStroke:Play()
	inScale:Play()
	task.wait(1.55)

	local outText = TweenService:Create(introLabel, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {TextTransparency = 1})
	local outStroke = TweenService:Create(introStroke, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Transparency = 1})
	local outScale = TweenService:Create(introScale, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Scale = 1.15})
	outText:Play()
	outStroke:Play()
	outScale:Play()
	outText.Completed:Wait()
	introLabel:Destroy()

	mainFrame.Visible = true
	TweenService:Create(mainScale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
end)
