-- MM2 ULTRA MOBILE EDITION v2.0
local players = game:GetService("Players")
local lp = players.LocalPlayer
local runService = game:GetService("RunService")
local userInput = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local guiService = game:GetService("GuiService")

-- Переменные
local murderer = nil
local sheriff = nil
local gun = nil
local isFlying = false
local flySpeed = 30
local menuOpen = false
local farmActive = false
local infJumpActive = false
local invisActive = false

-- Создание основной кнопки
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MM2Menu"
screenGui.Parent = lp.PlayerGui
screenGui.ResetOnSpawn = false

-- Плавающая кнопка
local mainButton = Instance.new("ImageButton")
mainButton.Size = UDim2.new(0, 50, 0, 50)
mainButton.Position = UDim2.new(0, 20, 0, 100)
mainButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainButton.BackgroundTransparency = 0.2
mainButton.BorderSizePixel = 0
mainButton.Image = "rbxassetid://3926305904"
mainButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
mainButton.Parent = screenGui

-- Сделать кнопку перетаскиваемой
local dragging = false
local dragStart = nil
local startPos = nil

mainButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainButton.Position
    end
end)

mainButton.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        mainButton.Position = UDim2.new(
            startPos.X.Scale, 
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

mainButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Создание меню
local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.new(0, 350, 0, 500)
menuFrame.Position = UDim2.new(0.5, -175, 0.5, -250)
menuFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
menuFrame.BackgroundTransparency = 0.05
menuFrame.BorderSizePixel = 0
menuFrame.Visible = false
menuFrame.Parent = screenGui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
title.BackgroundTransparency = 0.3
title.Text = "MM2 ULTRA MENU"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = menuFrame

-- Кнопка закрытия
local closeBtn = Instance.new("ImageButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
closeBtn.BackgroundTransparency = 0.3
closeBtn.Image = "rbxassetid://3926305904"
closeBtn.ImageColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Parent = menuFrame

-- Скроллинг для меню
local scrollingFrame = Instance.new("ScrollingFrame")
scrollingFrame.Size = UDim2.new(1, -10, 1, -50)
scrollingFrame.Position = UDim2.new(0, 5, 0, 45)
scrollingFrame.BackgroundTransparency = 1
scrollingFrame.BorderSizePixel = 0
scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 800)
scrollingFrame.ScrollBarThickness = 5
scrollingFrame.Parent = menuFrame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.Parent = scrollingFrame

-- Функция создания кнопки в меню
local function createMenuButton(text, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 40)
    btn.BackgroundColor3 = color or Color3.fromRGB(50, 50, 70)
    btn.BackgroundTransparency = 0.3
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamMedium
    btn.BorderSizePixel = 0
    btn.Parent = scrollingFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(callback)
    btn.TouchTap:Connect(callback)
    
    return btn
end

-- Функция создания переключателя
local function createToggle(text, color, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 40)
    frame.BackgroundColor3 = color or Color3.fromRGB(50, 50, 70)
    frame.BackgroundTransparency = 0.3
    frame.Parent = scrollingFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggleBtn = Instance.new("ImageButton")
    toggleBtn.Size = UDim2.new(0, 40, 0, 30)
    toggleBtn.Position = UDim2.new(1, -45, 0.5, -15)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    toggleBtn.BackgroundTransparency = 0.5
    toggleBtn.Image = "rbxassetid://3926305904"
    toggleBtn.ImageColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.Parent = frame
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggleBtn
    
    local state = false
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        toggleBtn.BackgroundColor3 = state and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(100, 100, 100)
        callback(state)
    end)
    toggleBtn.TouchTap:Connect(function()
        state = not state
        toggleBtn.BackgroundColor3 = state and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(100, 100, 100)
        callback(state)
    end)
    
    return frame
end

-- Функции телепортации
local function teleportTo(target)
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = target.Character.HumanoidRootPart
        lp.Character.HumanoidRootPart.CFrame = hrp.CFrame + Vector3.new(0, 3, 0)
        return true
    end
    return false
end

-- Поиск ролей
local function findRoles()
    murderer = nil
    sheriff = nil
    gun = nil
    
    for _, v in pairs(players:GetPlayers()) do
        if v ~= lp and v.Character and v.Character:FindFirstChild("Humanoid") then
            local hasKnife = false
            local hasGun = false
            
            for _, item in pairs(v.Character:GetChildren()) do
                if item:IsA("Tool") then
                    if item.Name == "Knife" then hasKnife = true end
                    if item.Name == "Gun" then hasGun = true end
                end
            end
            
            if hasKnife then 
                murderer = v
                -- Подсветка красным
                if v.Character:FindFirstChild("Head") then
                    local highlight = v.Character.Head:FindFirstChild("Highlight")
                    if not highlight then
                        highlight = Instance.new("BillboardGui")
                        highlight.Name = "Highlight"
                        highlight.Size = UDim2.new(0, 50, 0, 50)
                        highlight.AlwaysOnTop = true
                        highlight.Parent = v.Character.Head
                        
                        local frame = Instance.new("Frame")
                        frame.Size = UDim2.new(1, 0, 1, 0)
                        frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        frame.BackgroundTransparency = 0.5
                        frame.Parent = highlight
                    end
                end
            end
            
            if hasGun then 
                sheriff = v
                -- Подсветка синим
                if v.Character:FindFirstChild("Head") then
                    local highlight = v.Character.Head:FindFirstChild("Highlight")
                    if not highlight then
                        highlight = Instance.new("BillboardGui")
                        highlight.Name = "Highlight"
                        highlight.Size = UDim2.new(0, 50, 0, 50)
                        highlight.AlwaysOnTop = true
                        highlight.Parent = v.Character.Head
                        
                        local frame = Instance.new("Frame")
                        frame.Size = UDim2.new(1, 0, 1, 0)
                        frame.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
                        frame.BackgroundTransparency = 0.5
                        frame.Parent = highlight
                    end
                end
            end
        end
    end
    
    -- Поиск пистолета
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Tool") and v.Name == "Gun" and v.Parent and v.Parent:FindFirstChild("Handle") then
            gun = v
            -- Подсветка желтым
            if v.Parent:FindFirstChild("Handle") then
                local highlight = v.Parent.Handle:FindFirstChild("Highlight")
                if not highlight then
                    highlight = Instance.new("BillboardGui")
                    highlight.Name = "Highlight"
                    highlight.Size = UDim2.new(0, 30, 0, 30)
                    highlight.AlwaysOnTop = true
                    highlight.Parent = v.Parent.Handle
                    
                    local frame = Instance.new("Frame")
                    frame.Size = UDim2.new(1, 0, 1, 0)
                    frame.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
                    frame.BackgroundTransparency = 0.5
                    frame.Parent = highlight
                end
            end
        end
    end
end

-- Флай система
local function toggleFly()
    isFlying = not isFlying
    local char = lp.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.PlatformStand = isFlying
        if not isFlying then
            char.HumanoidRootPart.Velocity = Vector3.new(0,0,0)
        end
    end
end

-- Создание кнопок меню
createMenuButton("🔄 ОБНОВИТЬ РОЛИ", Color3.fromRGB(40, 40, 80), function()
    findRoles()
    print("Роли обновлены!")
end)

createMenuButton("🔴 ТП К УБИЙЦЕ", Color3.fromRGB(80, 0, 0), function()
    if not teleportTo(murderer) then
        print("Убийца не найден!")
    end
end)

createMenuButton("🔵 ТП К ШЕРИФУ", Color3.fromRGB(0, 50, 150), function()
    if not teleportTo(sheriff) then
        print("Шериф не найден!")
    end
end)

createMenuButton("🟡 ТП К ПИСТОЛЕТУ", Color3.fromRGB(120, 120, 0), function()
    if gun and gun.Parent and gun.Parent:FindFirstChild("Handle") then
        lp.Character.HumanoidRootPart.CFrame = gun.Parent.Handle.CFrame + Vector3.new(0, 3, 0)
    else
        print("Пистолет не найден!")
    end
end)

createMenuButton("🏠 ТП В ЛОББИ", Color3.fromRGB(0, 80, 0), function()
    local lobby = workspace:FindFirstChild("Lobby")
    if lobby and lobby:FindFirstChild("SpawnLocation") then
        lp.Character.HumanoidRootPart.CFrame = lobby.SpawnLocation.CFrame + Vector3.new(0, 3, 0)
    end
end)

createMenuButton("🗺️ ТП НА КАРТУ", Color3.fromRGB(0, 80, 80), function()
    local map = workspace:FindFirstChild("Map")
    if map then
        lp.Character.HumanoidRootPart.CFrame = map.CFrame + Vector3.new(0, 10, 0)
    end
end)

createMenuButton("💀 ВЫКИНУТЬ УБИЙЦУ", Color3.fromRGB(100, 0, 0), function()
    if murderer and murderer.Character and murderer.Character:FindFirstChild("HumanoidRootPart") then
        murderer.Character.HumanoidRootPart.CFrame = CFrame.new(0, -1000, 0)
    end
end)

createMenuButton("👮 ВЫКИНУТЬ ШЕРИФА", Color3.fromRGB(0, 0, 100), function()
    if sheriff and sheriff.Character and sheriff.Character:FindFirstChild("HumanoidRootPart") then
        sheriff.Character.HumanoidRootPart.CFrame = CFrame.new(0, -1000, 0)
    end
end)

-- Переключатели
createToggle("✈️ РЕЖИМ ПОЛЕТА", Color3.fromRGB(0, 80, 120), function(state)
    toggleFly()
end)

createToggle("👻 НЕВИДИМКА", Color3.fromRGB(80, 0, 80), function(state)
    invisActive = state
    if lp.Character then
        for _, v in pairs(lp.Character:GetChildren()) do
            if v:IsA("BasePart") then
                v.Transparency = state and 1 or 0
            end
        end
    end
end)

createToggle("🪙 АВТО-ФАРМ", Color3.fromRGB(0, 100, 0), function(state)
    farmActive = state
end)

createToggle("⬆️ БЕСКОНЕЧНЫЕ ПРЫЖКИ", Color3.fromRGB(100, 100, 0), function(state)
    infJumpActive = state
end)

-- Слайдер скорости
local speedFrame = Instance.new("Frame")
speedFrame.Size = UDim2.new(1, -10, 0, 60)
speedFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
speedFrame.BackgroundTransparency = 0.3
speedFrame.Parent = scrollingFrame

local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 8)
speedCorner.Parent = speedFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 20)
speedLabel.Position = UDim2.new(0, 0, 0, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Скорость бега: 16"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.GothamMedium
speedLabel.Parent = speedFrame

local speedSlider = Instance.new("Frame")
speedSlider.Size = UDim2.new(1, -10, 0, 20)
speedSlider.Position = UDim2.new(0, 5, 0, 25)
speedSlider.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
speedSlider.BackgroundTransparency = 0.5
speedSlider.Parent = speedFrame

local speedSliderCorner = Instance.new("UICorner")
speedSliderCorner.CornerRadius = UDim.new(1, 0)
speedSliderCorner.Parent = speedSlider

local speedFill = Instance.new("Frame")
speedFill.Size = UDim2.new(0.16, 0, 1, 0)
speedFill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
speedFill.BorderSizePixel = 0
speedFill.Parent = speedSlider

local speedFillCorner = Instance.new("UICorner")
speedFillCorner.CornerRadius = UDim.new(1, 0)
speedFillCorner.Parent = speedFill

speedSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        local pos = input.Position.X - speedSlider.AbsolutePosition.X
        local value = math.clamp(pos / speedSlider.AbsoluteSize.X, 0, 1)
        speedFill.Size = UDim2.new(value, 0, 1, 0)
        local speed = math.floor(value * 1000)
        speedLabel.Text = "Скорость бега: " .. speed
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.WalkSpeed = speed
        end
    end
end)

-- Слайдер прыжка
local jumpFrame = Instance.new("Frame")
jumpFrame.Size = UDim2.new(1, -10, 0, 60)
jumpFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
jumpFrame.BackgroundTransparency = 0.3
jumpFrame.Parent = scrollingFrame

local jumpCorner = Instance.new("UICorner")
jumpCorner.CornerRadius = UDim.new(0, 8)
jumpCorner.Parent = jumpFrame

local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.new(1, 0, 0, 20)
jumpLabel.Position = UDim2.new(0, 0, 0, 0)
jumpLabel.BackgroundTransparency = 1
jumpLabel.Text = "Высота прыжка: 50"
jumpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpLabel.TextScaled = true
jumpLabel.Font = Enum.Font.GothamMedium
jumpLabel.Parent = jumpFrame

local jumpSlider = Instance.new("Frame")
jumpSlider.Size = UDim2.new(1, -10, 0, 20)
jumpSlider.Position = UDim2.new(0, 5, 0, 25)
jumpSlider.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
jumpSlider.BackgroundTransparency = 0.5
jumpSlider.Parent = jumpFrame

local jumpSliderCorner = Instance.new("UICorner")
jumpSliderCorner.CornerRadius = UDim.new(1, 0)
jumpSliderCorner.Parent = jumpSlider

local jumpFill = Instance.new("Frame")
jumpFill.Size = UDim2.new(0.05, 0, 1, 0)
jumpFill.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
jumpFill.BorderSizePixel = 0
jumpFill.Parent = jumpSlider

local jumpFillCorner = Instance.new("UICorner")
jumpFillCorner.CornerRadius = UDim.new(1, 0)
jumpFillCorner.Parent = jumpFill

jumpSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        local pos = input.Position.X - jumpSlider.AbsolutePosition.X
        local value = math.clamp(pos / jumpSlider.AbsoluteSize.X, 0, 1)
        jumpFill.Size = UDim2.new(value, 0, 1, 0)
        local jumpPower = math.floor(value * 1000)
        jumpLabel.Text = "Высота прыжка: " .. jumpPower
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.JumpPower = jumpPower
        end
    end
end)

-- Открытие/закрытие меню
mainButton.MouseButton1Click:Connect(function()
    menuOpen = not menuOpen
    menuFrame.Visible = menuOpen
end)

mainButton.TouchTap:Connect(function()
    menuOpen = not menuOpen
    menuFrame.Visible = menuOpen
end)

closeBtn.MouseButton1Click:Connect(function()
    menuFrame.Visible = false
    menuOpen = false
end)

closeBtn.TouchTap:Connect(function()
    menuFrame.Visible = false
    menuOpen = false
end)

-- Основной цикл
runService.RenderStepped:Connect(function()
    -- Авто-фарм
    if farmActive and lp.Character then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Name == "Coin" and v.Parent then
                local dist = (v.Position - lp.Character.HumanoidRootPart.Position).Magnitude
                if dist < 30 and not v.Parent:FindFirstChild("Humanoid") then
                    lp.Character.HumanoidRootPart.CFrame = v.CFrame + Vector3.new(0, 2, 0)
                    break
                end
            end
        end
    end
    
    -- Бесконечные прыжки
    if infJumpActive and lp.Character and lp.Character:FindFirstChild("Humanoid") then
        if lp.Character.Humanoid:GetState() == Enum.HumanoidStateType.Landed then
            lp.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
    
    -- Флай
    if isFlying and lp.Character then
        local move = Vector3.new(0,0,0)
        if userInput:IsKeyDown(Enum.KeyCode.W) then move = move + Vector3.new(0,0,-flySpeed) end
        if userInput:IsKeyDown(Enum.KeyCode.S) then move = move + Vector3.new(0,0,flySpeed) end
        if userInput:IsKeyDown(Enum.KeyCode.A) then move = move + Vector3.new(-flySpeed,0,0) end
        if userInput:IsKeyDown(Enum.KeyCode.D) then move = move + Vector3.new(flySpeed,0,0) end
        if userInput:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0,flySpeed,0) end
        if userInput:IsKeyDown(Enum.KeyCode.LeftShift) then move = move + Vector3.new(0,-flySpeed,0) end
        
        local cam = workspace.CurrentCamera
        local forward = cam.CFrame.LookVector
        local right = cam.CFrame.RightVector
        local up = cam.CFrame.UpVector
        
        local velocity = (forward * -move.Z) + (right * move.X) + (up * move.Y)
        lp.Character.HumanoidRootPart.Velocity = velocity
    end
end)

-- Авто-обновление ролей каждые 5 секунд
spawn(function()
    while wait(5) do
        findRoles()
    end
end)

-- Первый поиск
wait(1)
findRoles()

print("✅ MM2 ULTRA MOBILE загружен!")
print("📱 Нажми на иконку в левом верхнем углу для открытия меню")
