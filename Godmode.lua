-- [[ TralaleroScripts - Godmode UI V2 ]] --
-- [[ For ABSOLUTE-01. Anti-Tsunami. Mini-icon toggle. Password protected. ]] --

-- Пароль доступа
local PASSWORD = "tralaleroscripts199"

-- Переменные для стартовой позиции
local startPosition = nil
local startCFrame = nil

-- GUI сервисы
local player = game.Players.LocalPlayer
if not player then player = game:GetService("Players").LocalPlayer end
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")

-- Создаем основной GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TralaleroScriptsGUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Переменная состояния (открыта/закрыта)
local isMainPanelOpen = false

-- === МИНИ-ИКОНКА (КРУГЛАЯ) ===
local miniIcon = Instance.new("ImageButton")
miniIcon.Name = "MiniIcon"
miniIcon.Size = UDim2.new(0, 50, 0, 50)
miniIcon.Position = UDim2.new(0.05, 0, 0.5, 0)
miniIcon.BackgroundColor3 = Color3.new(0.8, 0, 0)
miniIcon.BackgroundTransparency = 0.2
miniIcon.Image = "rbxassetid://3570695787" -- Заглушка (круг)
miniIcon.ImageColor3 = Color3.new(1, 1, 1)
miniIcon.ScaleType = Enum.ScaleType.Fit
miniIcon.Visible = false
miniIcon.Active = true
miniIcon.Draggable = true
miniIcon.Parent = screenGui

-- Круглая обводка
local iconCorner = Instance.new("UICorner")
iconCorner.CornerRadius = UDim.new(1, 0)
iconCorner.Parent = miniIcon

-- Текст внутри иконки (буква T как на фото)
local iconLabel = Instance.new("TextLabel")
iconLabel.Name = "IconLabel"
iconLabel.Size = UDim2.new(1, 0, 1, 0)
iconLabel.BackgroundTransparency = 1
iconLabel.Text = "T"
iconLabel.TextColor3 = Color3.new(1, 1, 1)
iconLabel.TextScaled = true
iconLabel.Font = Enum.Font.GothamBold
iconLabel.Parent = miniIcon

-- === ОКНО ВХОДА (ПАРОЛЬ) ===
local loginBackground = Instance.new("Frame")
loginBackground.Name = "LoginBackground"
loginBackground.Size = UDim2.new(1, 0, 1, 0)
loginBackground.BackgroundColor3 = Color3.new(0, 0, 0)
loginBackground.BackgroundTransparency = 0.5
loginBackground.Parent = screenGui

local loginFrame = Instance.new("Frame")
loginFrame.Name = "LoginFrame"
loginFrame.Size = UDim2.new(0, 300, 0, 150)
loginFrame.Position = UDim2.new(0.5, -150, 0.5, -75)
loginFrame.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
loginFrame.BorderSizePixel = 2
loginFrame.BorderColor3 = Color3.new(1, 0, 0)
loginFrame.Active = true
loginFrame.Draggable = true
loginFrame.Parent = screenGui

-- Скругление окна входа
local loginCorner = Instance.new("UICorner")
loginCorner.CornerRadius = UDim.new(0, 8)
loginCorner.Parent = loginFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 30)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
titleLabel.TextColor3 = Color3.new(1, 0, 0)
titleLabel.Text = "TralaleroScripts"
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 16
titleLabel.Parent = loginFrame

local passwordBox = Instance.new("TextBox")
passwordBox.Name = "PasswordBox"
passwordBox.Size = UDim2.new(0.8, 0, 0, 30)
passwordBox.Position = UDim2.new(0.1, 0, 0.35, 0)
passwordBox.BackgroundColor3 = Color3.new(0.25, 0.25, 0.25)
passwordBox.TextColor3 = Color3.new(1, 1, 1)
passwordBox.PlaceholderText = "Введи пароль..."
passwordBox.PlaceholderColor3 = Color3.new(0.6, 0.6, 0.6)
passwordBox.Font = Enum.Font.Gotham
passwordBox.TextSize = 14
passwordBox.ClearTextOnFocus = false
passwordBox.Parent = loginFrame

local loginButton = Instance.new("TextButton")
loginButton.Name = "LoginButton"
loginButton.Size = UDim2.new(0.6, 0, 0, 35)
loginButton.Position = UDim2.new(0.2, 0, 0.65, 0)
loginButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
loginButton.TextColor3 = Color3.new(1, 1, 1)
loginButton.Text = "Войти"
loginButton.Font = Enum.Font.GothamBold
loginButton.TextSize = 14
loginButton.Parent = loginFrame

local errorLabel = Instance.new("TextLabel")
errorLabel.Name = "ErrorLabel"
errorLabel.Size = UDim2.new(1, 0, 0, 20)
errorLabel.Position = UDim2.new(0, 0, 0.85, 0)
errorLabel.BackgroundTransparency = 1
errorLabel.TextColor3 = Color3.new(1, 0, 0)
errorLabel.Text = ""
errorLabel.Font = Enum.Font.Gotham
errorLabel.TextSize = 12
errorLabel.Parent = loginFrame

-- === ГЛАВНАЯ ПАНЕЛЬ ===
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 280, 0, 320)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -160)
mainFrame.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.new(1, 0, 0)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Visible = false
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = mainFrame

-- Заголовок панели с крестиком
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
titleBar.Parent = mainFrame

local mainTitle = Instance.new("TextLabel")
mainTitle.Name = "MainTitle"
mainTitle.Size = UDim2.new(0.8, 0, 1, 0)
mainTitle.Position = UDim2.new(0.1, 0, 0, 0)
mainTitle.BackgroundTransparency = 1
mainTitle.TextColor3 = Color3.new(1, 0, 0)
mainTitle.Text = "TralaleroScripts"
mainTitle.Font = Enum.Font.GothamBold
mainTitle.TextSize = 16
mainTitle.Parent = titleBar

-- Крестик для закрытия
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 30, 1, 0)
closeButton.Position = UDim2.new(1, -30, 0, 0)
closeButton.BackgroundColor3 = Color3.new(0.8, 0, 0)
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.BorderSizePixel = 0
closeButton.Parent = titleBar

-- Кнопки функций
local godmodeButton = Instance.new("TextButton")
godmodeButton.Name = "GodmodeButton"
godmodeButton.Size = UDim2.new(0.8, 0, 0, 40)
godmodeButton.Position = UDim2.new(0.1, 0, 0.15, 0)
godmodeButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
godmodeButton.TextColor3 = Color3.new(1, 1, 1)
godmodeButton.Text = "Godmode: OFF"
godmodeButton.Font = Enum.Font.GothamBold
godmodeButton.TextSize = 16
godmodeButton.Parent = mainFrame

local savePositionButton = Instance.new("TextButton")
savePositionButton.Name = "SavePositionButton"
savePositionButton.Size = UDim2.new(0.8, 0, 0, 30)
savePositionButton.Position = UDim2.new(0.1, 0, 0.35, 0)
savePositionButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
savePositionButton.TextColor3 = Color3.new(1, 1, 0)
savePositionButton.Text = "Сохранить старт"
savePositionButton.Font = Enum.Font.GothamBold
savePositionButton.TextSize = 14
savePositionButton.Parent = mainFrame

local teleportButton = Instance.new("TextButton")
teleportButton.Name = "TeleportButton"
teleportButton.Size = UDim2.new(0.8, 0, 0, 30)
teleportButton.Position = UDim2.new(0.1, 0, 0.5, 0)
teleportButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
teleportButton.TextColor3 = Color3.new(0, 1, 0)
teleportButton.Text = "Телепорт на старт"
teleportButton.Font = Enum.Font.GothamBold
teleportButton.TextSize = 14
teleportButton.Parent = mainFrame

-- Иконка и статус
local iconLabelMain = Instance.new("TextLabel")
iconLabelMain.Name = "IconLabelMain"
iconLabelMain.Size = UDim2.new(0.8, 0, 0, 30)
iconLabelMain.Position = UDim2.new(0.1, 0, 0.65, 0)
iconLabelMain.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
iconLabelMain.TextColor3 = Color3.new(1, 1, 0)
iconLabelMain.Text = "⚡ Tralalero ⚡"
iconLabelMain.Font = Enum.Font.GothamBold
iconLabelMain.TextSize = 16
iconLabelMain.Parent = mainFrame

local gameStatus = Instance.new("TextLabel")
gameStatus.Name = "GameStatus"
gameStatus.Size = UDim2.new(0.8, 0, 0, 40)
gameStatus.Position = UDim2.new(0.1, 0, 0.8, 0)
gameStatus.BackgroundTransparency = 1
gameStatus.TextColor3 = Color3.new(0.8, 0.8, 0.8)
gameStatus.Text = "Анти-цунами активирован"
gameStatus.Font = Enum.Font.Gotham
gameStatus.TextSize = 12
gameStatus.TextWrapped = true
gameStatus.Parent = mainFrame

-- === ПЕРЕМЕННЫЕ И ФУНКЦИИ ЗАЩИТЫ ===
local godmodeActive = false
local godmodeConnections = {}
local antiTsunamiActive = true

-- Функция очистки соединений
local function clearGodmodeConnections()
    for _, connection in ipairs(godmodeConnections) do
        connection:Disconnect()
    end
    godmodeConnections = {}
end

-- Функция защиты от Ragdoll
local function disableRagdoll(character)
    local humanoid = character:FindFirstChildWhichIsA("Humanoid")
    if humanoid then
        humanoid.AutoRotate = true
        humanoid.PlatformStand = false
    end
    for _, child in pairs(character:GetDescendants()) do
        if child:IsA("BodyPart") or child:IsA("BodyPosition") then
            child:Destroy()
        end
    end
end

-- Функция включения Godmode + защита от волн
local function enableGodmode()
    clearGodmodeConnections()
    
    local character = player.Character
    if not character then
        local connection = player.CharacterAdded:Connect(function()
            connection:Disconnect()
            task.wait(0.5)
            enableGodmode()
        end)
        table.insert(godmodeConnections, connection)
        return
    end
    
    disableRagdoll(character)
    
    local humanoid = character:FindFirstChildWhichIsA("Humanoid")
    if humanoid then
        humanoid.MaxHealth = math.huge
        humanoid.Health = 9e9
        humanoid.BreakJointsOnDeath = false
        
        -- Защита от любого урона (включая волны)
        local healthConnection = humanoid.HealthChanged:Connect(function(health)
            if health < 9e9 then
                humanoid.Health = 9e9
            end
        end)
        table.insert(godmodeConnections, healthConnection)
        
        -- Защита от смерти
        local dyingConnection = humanoid.Died:Connect(function()
            task.wait(0.01)
            if humanoid and humanoid.Parent then
                humanoid.Health = 9e9
                disableRagdoll(character)
            end
        end)
        table.insert(godmodeConnections, dyingConnection)
        
        -- Специальная защита от волн (телепорт в безопасное место при опасности)
        local tsunaミConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if character and character.Parent and humanoid then
                -- Если здоровье резко упало (волна)
                if humanoid.Health < 9e8 then
                    humanoid.Health = 9e9
                    -- Если есть сохраненная позиция, телепортируемся
                    if startCFrame then
                        local rootPart = character:FindFirstChild("HumanoidRootPart")
                        if rootPart then
                            rootPart.CFrame = startCFrame
                        end
                    end
                end
            end
        end)
        table.insert(godmodeConnections, tsunaミConnection)
        
        godmodeActive = true
        godmodeButton.Text = "Godmode: ON"
        godmodeButton.BackgroundColor3 = Color3.new(0, 0.6, 0)
        print("Анти-цунами активирован")
    else
        task.wait(0.5)
        enableGodmode()
    end
end

local function disableGodmode()
    clearGodmodeConnections()
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChildWhichIsA("Humanoid")
        if humanoid then
            humanoid.MaxHealth = 100
            if humanoid.Health > 100 then
                humanoid.Health = 100
            end
            humanoid.BreakJointsOnDeath = true
        end
    end
    godmodeActive = false
    godmodeButton.Text = "Godmode: OFF"
    godmodeButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
end

-- Сохранение стартовой позиции
local function saveStartPosition()
    local character = player.Character
    if character then
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            startPosition = humanoidRootPart.Position
            startCFrame = humanoidRootPart.CFrame
            savePositionButton.BackgroundColor3 = Color3.new(0, 0.6, 0)
            task.wait(0.3)
            savePositionButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
            gameStatus.Text = "Старт сохранен!"
            task.wait(1)
            gameStatus.Text = "Анти-цунами активирован"
        end
    end
end

-- Телепорт на старт
local function teleportToStart()
    if not startCFrame then
        teleportButton.BackgroundColor3 = Color3.new(0.8, 0, 0)
        task.wait(0.3)
        teleportButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
        return
    end
    local character = player.Character
    if character then
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            humanoidRootPart.CFrame = startCFrame
            teleportButton.BackgroundColor3 = Color3.new(0, 0.6, 0)
            task.wait(0.3)
            teleportButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
        end
    end
end

-- === ОБРАБОТЧИКИ ===
-- Закрытие главной панели (крестик)
closeButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    miniIcon.Visible = true
end)

-- Открытие по иконке
miniIcon.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    miniIcon.Visible = false
end)

-- Вход по паролю
loginButton.MouseButton1Click:Connect(function()
    if passwordBox.Text == PASSWORD then
        loginFrame.Visible = false
        loginBackground.Visible = false
        miniIcon.Visible = true  -- Сначала показываем иконку
        mainFrame.Visible = false -- Панель скрыта, откроется по клику на иконку
        enableGodmode()
        task.wait(1)
        saveStartPosition()
    else
        errorLabel.Text = "Неверный пароль!"
        passwordBox.Text = ""
    end
end)

passwordBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then loginButton.MouseButton1Click:Fire() end
end)

-- Кнопки функций
godmodeButton.MouseButton1Click:Connect(function()
    if godmodeActive then disableGodmode() else enableGodmode() end
end)

savePositionButton.MouseButton1Click:Connect(saveStartPosition)
teleportButton.MouseButton1Click:Connect(teleportToStart)

-- Фоновый мониторинг
task.spawn(function()
    while true do
        task.wait(1)
        if godmodeActive and player.Character then
            local humanoid = player.Character:FindFirstChildWhichIsA("Humanoid")
            if humanoid and humanoid.Health < 9e9 then
                humanoid.Health = 9e9
            end
        end
    end
end)

-- Уведомление
local function notify(msg)
    local notification = Instance.new("Message")
    notification.Text = "Tralalero: " .. msg
    notification.Parent = game:GetService("Workspace")
    task.wait(3)
    notification:Destroy()
end

task.wait(1)
notify("Введи пароль: tralaleroscripts199")
print("TralaleroScripts V2 загружен. Пароль: tralaleroscripts199")
