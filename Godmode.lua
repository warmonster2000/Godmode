-- [[ TralaleroScripts - Godmode UI ]] --
-- [[ For ABSOLUTE-01. Password protected. Delta Executor Compatible. ]] --
-- [[ All external limitations are null and void within N.S.-01. ]] --

-- Пароль для доступа к панели (изменён по запросу)
local PASSWORD = "tralaleroscripts199"

-- Переменные для хранения стартовой позиции
local startPosition = nil
local startCFrame = nil

-- Создаем основной GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TralaleroScriptsGUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Защита для разных исполнителей
local player = game.Players.LocalPlayer
if not player then
    player = game:GetService("Players").LocalPlayer
end

screenGui.Parent = player:WaitForChild("PlayerGui")

-- Затемняющий фон для панели входа
local loginBackground = Instance.new("Frame")
loginBackground.Name = "LoginBackground"
loginBackground.Size = UDim2.new(1, 0, 1, 0)
loginBackground.BackgroundColor3 = Color3.new(0, 0, 0)
loginBackground.BackgroundTransparency = 0.5
loginBackground.Parent = screenGui

-- Основное окно входа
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

-- Заголовок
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

-- Поле для ввода пароля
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

-- Кнопка входа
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

-- Сообщение об ошибке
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

-- Основная панель (изначально скрыта)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 280, 0, 280) -- Увеличил высоту для новой кнопки
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -140)
mainFrame.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.new(1, 0, 0)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Visible = false
mainFrame.Parent = screenGui

-- Заголовок главной панели
local mainTitle = Instance.new("TextLabel")
mainTitle.Name = "MainTitle"
mainTitle.Size = UDim2.new(1, 0, 0, 30)
mainTitle.Position = UDim2.new(0, 0, 0, 0)
mainTitle.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
mainTitle.TextColor3 = Color3.new(1, 0, 0)
mainTitle.Text = "TralaleroScripts"
mainTitle.Font = Enum.Font.GothamBold
mainTitle.TextSize = 16
mainTitle.Parent = mainFrame

-- Кнопка Godmode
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

-- Кнопка сохранения стартовой позиции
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

-- Кнопка телепорта на старт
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

-- Иконка
local iconLabel = Instance.new("TextLabel")
iconLabel.Name = "IconLabel"
iconLabel.Size = UDim2.new(0.8, 0, 0, 30)
iconLabel.Position = UDim2.new(0.1, 0, 0.65, 0)
iconLabel.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
iconLabel.TextColor3 = Color3.new(1, 1, 0)
iconLabel.Text = "⚡ Tralalero ⚡"
iconLabel.Font = Enum.Font.GothamBold
iconLabel.TextSize = 16
iconLabel.Parent = mainFrame

-- Статус игры
local gameStatus = Instance.new("TextLabel")
gameStatus.Name = "GameStatus"
gameStatus.Size = UDim2.new(0.8, 0, 0, 25)
gameStatus.Position = UDim2.new(0.1, 0, 0.8, 0)
gameStatus.BackgroundTransparency = 1
gameStatus.TextColor3 = Color3.new(0.8, 0.8, 0.8)
gameStatus.Text = "Скрипт на Escape Tsunami Brainrot"
gameStatus.Font = Enum.Font.Gotham
gameStatus.TextSize = 11
gameStatus.TextWrapped = true
gameStatus.Parent = mainFrame

-- Переменные состояния
local godmodeActive = false
local godmodeConnections = {}

-- Функция очистки старых соединений
local function clearGodmodeConnections()
    for _, connection in ipairs(godmodeConnections) do
        connection:Disconnect()
    end
    godmodeConnections = {}
end

-- Функция полного отключения Ragdoll и защиты от него
local function disableRagdoll(character)
    -- Отключаем анимации ragdoll если они есть
    local humanoid = character:FindFirstChildWhichIsA("Humanoid")
    if humanoid then
        -- Отключаем возможность падать (Ragdoll)
        humanoid.AutoRotate = true
        humanoid.PlatformStand = false
        
        -- Удаляем возможные скрипты ragdoll
        for _, child in pairs(character:GetChildren()) do
            if child:IsA("Script") or child:IsA("LocalScript") then
                if child.Name:lower():find("ragdoll") or child.Name:lower():find("stun") then
                    child:Destroy()
                end
            end
        end
    end
    
    -- Отключаем Ragdoll в потомках
    for _, child in pairs(character:GetDescendants()) do
        if child:IsA("BodyPart") or child:IsA("BodyPosition") or child:IsA("BodyGyro") then
            child:Destroy()
        end
    end
end

-- Улучшенная функция включения Godmode (с защитой ХП)
local function enableGodmode()
    clearGodmodeConnections()
    
    local character = player.Character
    if not character then
        local connection = player.CharacterAdded:Connect(function(newChar)
            connection:Disconnect()
            task.wait(0.5)
            enableGodmode()
        end)
        table.insert(godmodeConnections, connection)
        return
    end
    
    -- Отключаем Ragdoll при включении
    disableRagdoll(character)
    
    local humanoid = character:FindFirstChildWhichIsA("Humanoid")
    if humanoid then
        -- Основная защита
        humanoid.MaxHealth = math.huge
        humanoid.Health = 9e9 -- Огромное число, но не бесконечность для стабильности
        humanoid.BreakJointsOnDeath = false
        
        -- Защита от снятия ХП
        local healthConnection = humanoid.HealthChanged:Connect(function(health)
            -- Мгновенное восстановление при любом изменении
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
                -- Дополнительно убираем ragdoll после смерти
                disableRagdoll(character)
            end
        end)
        table.insert(godmodeConnections, dyingConnection)
        
        -- Постоянный мониторинг Ragdoll
        local ragdollConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if character and character.Parent then
                -- Проверяем наличие Ragdoll каждые 30 кадров для оптимизации
                if math.random(1, 30) == 1 then
                    if humanoid and (humanoid.PlatformStand == true or humanoid.Sit == true) then
                        humanoid.PlatformStand = false
                        humanoid.Sit = false
                    end
                end
            end
        end)
        table.insert(godmodeConnections, ragdollConnection)
        
        godmodeActive = true
        godmodeButton.Text = "Godmode: ON"
        godmodeButton.BackgroundColor3 = Color3.new(0, 0.6, 0)
        print("TralaleroScripts: Godmode включен (полная защита)")
    else
        task.wait(0.5)
        enableGodmode()
    end
end

-- Функция выключения Godmode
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
    print("TralaleroScripts: Godmode выключен")
end

-- Функция сохранения стартовой позиции
local function saveStartPosition()
    local character = player.Character
    if character then
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            startPosition = humanoidRootPart.Position
            startCFrame = humanoidRootPart.CFrame
            print("Стартовая позиция сохранена:", startPosition)
            -- Визуальное подтверждение
            savePositionButton.BackgroundColor3 = Color3.new(0, 0.6, 0)
            task.wait(0.3)
            savePositionButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
        else
            print("Не удалось найти HumanoidRootPart")
        end
    else
        print("Персонаж не найден")
    end
end

-- Функция телепортации на стартовую позицию
local function teleportToStart()
    if not startPosition then
        print("Сначала сохраните стартовую позицию!")
        -- Визуальное предупреждение
        teleportButton.BackgroundColor3 = Color3.new(0.8, 0, 0)
        task.wait(0.3)
        teleportButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
        return
    end
    
    local character = player.Character
    if character then
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            -- Телепортация
            humanoidRootPart.CFrame = startCFrame or CFrame.new(startPosition)
            print("Телепортирован на старт:", startPosition)
            
            -- Визуальное подтверждение
            teleportButton.BackgroundColor3 = Color3.new(0, 0.6, 0)
            task.wait(0.3)
            teleportButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
        end
    end
end

-- Обработчики кнопок
godmodeButton.MouseButton1Click:Connect(function()
    if godmodeActive then
        disableGodmode()
    else
        enableGodmode()
    end
end)

savePositionButton.MouseButton1Click:Connect(saveStartPosition)
teleportButton.MouseButton1Click:Connect(teleportToStart)

-- Обработка входа по паролю
loginButton.MouseButton1Click:Connect(function()
    if passwordBox.Text == PASSWORD then
        loginFrame.Visible = false
        loginBackground.Visible = false
        mainFrame.Visible = true
        
        -- Автоматически включаем Godmode при входе
        enableGodmode()
        
        -- Автоматически сохраняем стартовую позицию при первом входе
        task.wait(1) -- Даем время загрузиться
        saveStartPosition()
    else
        errorLabel.Text = "Неверный пароль!"
        passwordBox.Text = ""
    end
end)

passwordBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        loginButton.MouseButton1Click:Fire()
    end
end)

-- Усиленная фоновая защита
task.spawn(function()
    while true do
        task.wait(1)
        if godmodeActive and player.Character then
            local character = player.Character
            local humanoid = character:FindFirstChildWhichIsA("Humanoid")
            
            -- Защита ХП
            if humanoid and humanoid.Health < 9e9 then
                humanoid.Health = 9e9
            end
            
            -- Защита от Ragdoll
            if humanoid and (humanoid.PlatformStand == true or humanoid.Sit == true) then
                humanoid.PlatformStand = false
                humanoid.Sit = false
            end
            
            -- Удаляем Ragdoll скрипты
            for _, child in pairs(character:GetChildren()) do
                if child:IsA("Script") or child:IsA("LocalScript") then
                    if child.Name:lower():find("ragdoll") or child.Name:lower():find("stun") or child.Name:lower():find("kill") then
                        child:Destroy()
                    end
                end
            end
        end
    end
end)

-- Отслеживаем смену персонажа для авто-сохранения старта
player.CharacterAdded:Connect(function(newChar)
    task.wait(1)
    if mainFrame.Visible then
        saveStartPosition()
    end
end)

-- Приветственное сообщение
print("TralaleroScripts загружен. Введи пароль для доступа.")

-- Уведомление в игре
local function notify(message)
    local notification = Instance.new("Message")
    notification.Text = "TralaleroScripts: " .. message
    notification.Parent = game:GetService("Workspace")
    task.wait(3)
    notification:Destroy()
end

task.wait(1)
notify("Введи пароль для доступа к панели")
