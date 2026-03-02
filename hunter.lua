-- Hunter_best script menu (ПОЛНАЯ ВЕРСИЯ)
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- Главное меню (кружок с тянкой)
local hubGui = Instance.new("ScreenGui")
local hubButton = Instance.new("ImageButton")

hubGui.Name = "Hunter_best_script"
hubGui.ResetOnSpawn = false
hubGui.Parent = player.PlayerGui
hubGui.IgnoreGuiInset = true
hubGui.DisplayOrder = 999

-- Кружок с тянкой
hubButton.Parent = hubGui
hubButton.Size = UDim2.new(0, 70, 0, 70)
hubButton.Position = UDim2.new(0, 15, 0.5, -35)
hubButton.BackgroundColor3 = Color3.fromRGB(255, 180, 200)
hubButton.BackgroundTransparency = 0.1
hubButton.Image = "rbxassetid://14013115306" -- Тянка
hubButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
hubButton.ScaleType = Enum.ScaleType.Fit
hubButton.Draggable = true
hubButton.Active = true
hubButton.BorderSizePixel = 0

-- Фрейм с меню
local menuFrame = Instance.new("Frame")
menuFrame.Parent = hubGui
menuFrame.Size = UDim2.new(0, 250, 0, 300)
menuFrame.Position = UDim2.new(0, 100, 0.5, -150)
menuFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
menuFrame.BackgroundTransparency = 0.1
menuFrame.BorderSizePixel = 0
menuFrame.Visible = false
menuFrame.Active = true
menuFrame.Draggable = true

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 15)
menuCorner.Parent = menuFrame

-- Заголовок меню
local menuTitle = Instance.new("Frame")
menuTitle.Parent = menuFrame
menuTitle.Size = UDim2.new(1, 0, 0, 45)
menuTitle.BackgroundColor3 = Color3.fromRGB(255, 150, 170)
menuTitle.BorderSizePixel = 0

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 15)
titleCorner.Parent = menuTitle

local titleText = Instance.new("TextLabel")
titleText.Parent = menuTitle
titleText.Size = UDim2.new(1, -40, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.Text = "✨ HUNTER BEST ✨"
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.BackgroundTransparency = 1
titleText.Font = Enum.Font.GothamBold
titleText.TextSize = 16
titleText.TextXAlignment = Enum.TextXAlignment.Left

-- Маленькая тянка в углу
local miniWaifu = Instance.new("ImageLabel")
miniWaifu.Parent = menuTitle
miniWaifu.Size = UDim2.new(0, 30, 0, 30)
miniWaifu.Position = UDim2.new(1, -35, 0, 7)
miniWaifu.BackgroundTransparency = 1
miniWaifu.Image = "rbxassetid://14013115306"
miniWaifu.ImageColor3 = Color3.fromRGB(255, 255, 255)
miniWaifu.ScaleType = Enum.ScaleType.Fit

-- Кнопка закрытия
local closeMenu = Instance.new("TextButton")
closeMenu.Parent = menuTitle
closeMenu.Size = UDim2.new(0, 25, 0, 25)
closeMenu.Position = UDim2.new(1, -30, 0, 10)
closeMenu.Text = "✕"
closeMenu.TextColor3 = Color3.fromRGB(255, 255, 255)
closeMenu.BackgroundTransparency = 1
closeMenu.Font = Enum.Font.GothamBold
closeMenu.TextSize = 16
closeMenu.BorderSizePixel = 0
closeMenu.MouseButton1Click:Connect(function()
    menuFrame.Visible = false
end)

-- Список скриптов
local scriptList = Instance.new("ScrollingFrame")
scriptList.Parent = menuFrame
scriptList.Size = UDim2.new(1, -10, 1, -55)
scriptList.Position = UDim2.new(0, 5, 0, 50)
scriptList.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
scriptList.BackgroundTransparency = 0
scriptList.BorderSizePixel = 0
scriptList.ScrollBarThickness = 4
scriptList.CanvasSize = UDim2.new(0, 0, 0, 0)
scriptList.AutomaticCanvasSize = Enum.AutomaticSize.Y

local listCorner = Instance.new("UICorner")
listCorner.CornerRadius = UDim.new(0, 10)
listCorner.Parent = scriptList

local listLayout = Instance.new("UIListLayout")
listLayout.Parent = scriptList
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding = UDim.new(0, 5)

local listPadding = Instance.new("UIPadding")
listPadding.Parent = scriptList
listPadding.PaddingTop = UDim.new(0, 5)
listPadding.PaddingLeft = UDim.new(0, 5)
listPadding.PaddingRight = UDim.new(0, 5)

-- Функция создания кнопки скрипта
local function createScriptButton(name, color, scriptFunction)
    local btn = Instance.new("TextButton")
    btn.Parent = scriptList
    btn.Size = UDim2.new(1, 0, 0, 45)
    btn.BackgroundColor3 = color
    btn.Text = ""
    btn.BorderSizePixel = 0
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn
    
    local btnText = Instance.new("TextLabel")
    btnText.Parent = btn
    btnText.Size = UDim2.new(1, -40, 1, 0)
    btnText.Position = UDim2.new(0, 10, 0, 0)
    btnText.Text = name
    btnText.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnText.BackgroundTransparency = 1
    btnText.Font = Enum.Font.GothamBold
    btnText.TextSize = 14
    btnText.TextXAlignment = Enum.TextXAlignment.Left
    
    local btnIcon = Instance.new("TextLabel")
    btnIcon.Parent = btn
    btnIcon.Size = UDim2.new(0, 30, 1, 0)
    btnIcon.Position = UDim2.new(1, -35, 0, 0)
    btnIcon.Text = "▶"
    btnIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnIcon.BackgroundTransparency = 1
    btnIcon.Font = Enum.Font.GothamBold
    btnIcon.TextSize = 16
    
    -- Эффект при наведении
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = color:Lerp(Color3.fromRGB(255, 255, 255), 0.3)}):Play()
    end)
    
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = color}):Play()
    end)
    
    btn.MouseButton1Click:Connect(function()
        menuFrame.Visible = false
        scriptFunction()
    end)
    
    return btn
end

-- ================= ТВОИ СКРИПТЫ =================

-- 1. Hunter_Best script (AIM с поиском)
local function loadHunterAim()
    loadstring([[
        -- AIM ASSIST С ПОИСКОМ ПО НИКУ (автодополнение)
        local player = game.Players.LocalPlayer
        local camera = workspace.CurrentCamera
        local RunService = game:GetService("RunService")
        local UserInputService = game:GetService("UserInputService")

        -- GUI
        local gui = Instance.new("ScreenGui")
        local frame = Instance.new("Frame")
        local title = Instance.new("TextLabel")
        local statusLabel = Instance.new("TextLabel")
        local modeLabel = Instance.new("TextLabel")
        local targetLabel = Instance.new("TextLabel")
        local inputBox = Instance.new("TextBox")
        local suggestionsFrame = Instance.new("ScrollingFrame")
        local setTargetBtn = Instance.new("TextButton")
        local clearTargetBtn = Instance.new("TextButton")
        local modeBtn = Instance.new("TextButton")
        local partBtn = Instance.new("TextButton")
        local aimBtn = Instance.new("TextButton")
        local closeBtn = Instance.new("TextButton")
        local infoLabel = Instance.new("TextLabel")

        gui.Name = "HunterAim"
        gui.ResetOnSpawn = false
        gui.Parent = player.PlayerGui

        -- Основное окно
        frame.Parent = gui
        frame.Size = UDim2.new(0, 300, 0, 380)
        frame.Position = UDim2.new(0.5, -150, 0.25, 0)
        frame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
        frame.BackgroundTransparency = 0.1
        frame.Active = true
        frame.Draggable = true
        frame.BorderSizePixel = 0

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 10)
        corner.Parent = frame

        -- Заголовок
        title.Parent = frame
        title.Size = UDim2.new(1, -30, 0, 35)
        title.Position = UDim2.new(0, 10, 0, 5)
        title.Text = "🎯 AIM С ПОИСКОМ"
        title.TextColor3 = Color3.fromRGB(255, 70, 70)
        title.BackgroundTransparency = 1
        title.Font = Enum.Font.GothamBold
        title.TextSize = 18
        title.TextXAlignment = Enum.TextXAlignment.Left

        -- Кнопка закрытия
        closeBtn.Parent = frame
        closeBtn.Size = UDim2.new(0, 30, 0, 30)
        closeBtn.Position = UDim2.new(1, -35, 0, 5)
        closeBtn.Text = "✕"
        closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
        closeBtn.BackgroundTransparency = 1
        closeBtn.Font = Enum.Font.GothamBold
        closeBtn.TextSize = 20
        closeBtn.MouseButton1Click:Connect(function() 
            gui:Destroy()
            print("❌ AIM ASSIST ВЫКЛЮЧЕН")
        end)

        -- Статус
        statusLabel.Parent = frame
        statusLabel.Size = UDim2.new(1, -20, 0, 25)
        statusLabel.Position = UDim2.new(0, 10, 0, 45)
        statusLabel.Text = "СТАТУС: ВКЛ"
        statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        statusLabel.BackgroundTransparency = 1
        statusLabel.Font = Enum.Font.GothamBold
        statusLabel.TextSize = 14
        statusLabel.TextXAlignment = Enum.TextXAlignment.Left

        -- Режим
        modeLabel.Parent = frame
        modeLabel.Size = UDim2.new(1, -20, 0, 20)
        modeLabel.Position = UDim2.new(0, 10, 0, 70)
        modeLabel.Text = "РЕЖИМ: АВТО"
        modeLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
        modeLabel.BackgroundTransparency = 1
        modeLabel.Font = Enum.Font.GothamBold
        modeLabel.TextSize = 12
        modeLabel.TextXAlignment = Enum.TextXAlignment.Left

        -- Текущая цель
        targetLabel.Parent = frame
        targetLabel.Size = UDim2.new(1, -20, 0, 20)
        targetLabel.Position = UDim2.new(0, 10, 0, 90)
        targetLabel.Text = "ЦЕЛЬ: НЕТ"
        targetLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
        targetLabel.BackgroundTransparency = 1
        targetLabel.Font = Enum.Font.Gotham
        targetLabel.TextSize = 12
        targetLabel.TextXAlignment = Enum.TextXAlignment.Left

        -- Поле для ввода
        local inputFrame = Instance.new("Frame")
        inputFrame.Parent = frame
        inputFrame.Size = UDim2.new(1, -20, 0, 35)
        inputFrame.Position = UDim2.new(0, 10, 0, 115)
        inputFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        inputFrame.BackgroundTransparency = 0.3
        inputFrame.BorderSizePixel = 0
        inputFrame.ZIndex = 2

        local inputCorner = Instance.new("UICorner")
        inputCorner.CornerRadius = UDim.new(0, 5)
        inputCorner.Parent = inputFrame

        inputBox.Parent = inputFrame
        inputBox.Size = UDim2.new(1, -10, 1, -10)
        inputBox.Position = UDim2.new(0, 5, 0, 5)
        inputBox.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        inputBox.BackgroundTransparency = 0
        inputBox.Text = ""
        inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        inputBox.PlaceholderText = "начни писать ник..."
        inputBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
        inputBox.Font = Enum.Font.Gotham
        inputBox.TextSize = 13
        inputBox.ClearTextOnFocus = true
        inputBox.BorderSizePixel = 0
        inputBox.ZIndex = 2

        local boxCorner = Instance.new("UICorner")
        boxCorner.CornerRadius = UDim.new(0, 3)
        boxCorner.Parent = inputBox

        -- Фрейм с предложениями
        suggestionsFrame.Parent = frame
        suggestionsFrame.Size = UDim2.new(1, -20, 0, 100)
        suggestionsFrame.Position = UDim2.new(0, 10, 0, 152)
        suggestionsFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        suggestionsFrame.BackgroundTransparency = 0
        suggestionsFrame.BorderSizePixel = 0
        suggestionsFrame.Visible = false
        suggestionsFrame.ZIndex = 3
        suggestionsFrame.ScrollBarThickness = 4
        suggestionsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        suggestionsFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y

        local suggestionsCorner = Instance.new("UICorner")
        suggestionsCorner.CornerRadius = UDim.new(0, 5)
        suggestionsCorner.Parent = suggestionsFrame

        local suggestionsLayout = Instance.new("UIListLayout")
        suggestionsLayout.Parent = suggestionsFrame
        suggestionsLayout.SortOrder = Enum.SortOrder.Name
        suggestionsLayout.Padding = UDim.new(0, 2)

        local suggestionsPadding = Instance.new("UIPadding")
        suggestionsPadding.Parent = suggestionsFrame
        suggestionsPadding.PaddingTop = UDim.new(0, 5)
        suggestionsPadding.PaddingLeft = UDim.new(0, 5)
        suggestionsPadding.PaddingRight = UDim.new(0, 5)

        -- Кнопки
        setTargetBtn.Parent = frame
        setTargetBtn.Size = UDim2.new(0.45, 0, 0, 30)
        setTargetBtn.Position = UDim2.new(0.05, 0, 0.7, 0)
        setTargetBtn.Text = "ЦЕЛИТЬСЯ"
        setTargetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        setTargetBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
        setTargetBtn.Font = Enum.Font.GothamBold
        setTargetBtn.TextSize = 12
        setTargetBtn.BorderSizePixel = 0
        setTargetBtn.ZIndex = 2

        local setCorner = Instance.new("UICorner")
        setCorner.CornerRadius = UDim.new(0, 5)
        setCorner.Parent = setTargetBtn

        clearTargetBtn.Parent = frame
        clearTargetBtn.Size = UDim2.new(0.4, 0, 0, 30)
        clearTargetBtn.Position = UDim2.new(0.55, 0, 0.7, 0)
        clearTargetBtn.Text = "СБРОС"
        clearTargetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        clearTargetBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        clearTargetBtn.Font = Enum.Font.Gotham
        clearTargetBtn.TextSize = 12
        clearTargetBtn.BorderSizePixel = 0
        clearTargetBtn.ZIndex = 2

        local clearCorner = Instance.new("UICorner")
        clearCorner.CornerRadius = UDim.new(0, 5)
        clearCorner.Parent = clearTargetBtn

        -- Кнопка режима
        modeBtn.Parent = frame
        modeBtn.Size = UDim2.new(0.45, 0, 0, 30)
        modeBtn.Position = UDim2.new(0.05, 0, 0.8, 0)
        modeBtn.Text = "АВТО"
        modeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        modeBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 100)
        modeBtn.Font = Enum.Font.Gotham
        modeBtn.TextSize = 11
        modeBtn.BorderSizePixel = 0
        modeBtn.ZIndex = 2

        local modeCorner = Instance.new("UICorner")
        modeCorner.CornerRadius = UDim.new(0, 5)
        modeCorner.Parent = modeBtn

        -- Часть тела
        partBtn.Parent = frame
        partBtn.Size = UDim2.new(0.4, 0, 0, 30)
        partBtn.Position = UDim2.new(0.55, 0, 0.8, 0)
        partBtn.Text = "ГОЛОВА"
        partBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        partBtn.BackgroundColor3 = Color3.fromRGB(100, 50, 150)
        partBtn.Font = Enum.Font.Gotham
        partBtn.TextSize = 11
        partBtn.BorderSizePixel = 0
        partBtn.ZIndex = 2

        local partCorner = Instance.new("UICorner")
        partCorner.CornerRadius = UDim.new(0, 5)
        partCorner.Parent = partBtn

        -- Вкл/Выкл аим
        aimBtn.Parent = frame
        aimBtn.Size = UDim2.new(0.9, 0, 0, 35)
        aimBtn.Position = UDim2.new(0.05, 0, 0.9, 0)
        aimBtn.Text = "ВЫКЛ"
        aimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        aimBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        aimBtn.Font = Enum.Font.GothamBold
        aimBtn.TextSize = 14
        aimBtn.BorderSizePixel = 0
        aimBtn.ZIndex = 2

        local aimCorner = Instance.new("UICorner")
        aimCorner.CornerRadius = UDim.new(0, 5)
        aimCorner.Parent = aimBtn

        -- Переменные
        local aimEnabled = true
        local aimMode = 1 -- 1=АВТО, 2=ПО НИКУ
        local targetPlayer = nil
        local targetName = ""
        local aimPart = 1 -- 1=голова, 2=туловище, 3=корень
        local parts = {"ГОЛОВА", "ТУЛОВИЩЕ", "КОРЕНЬ"}

        -- Функция обновления предложений
        local function updateSuggestions()
            for _, child in pairs(suggestionsFrame:GetChildren()) do
                if child:IsA("TextButton") then
                    child:Destroy()
                end
            end
            
            local searchText = inputBox.Text:lower()
            if searchText == "" then
                suggestionsFrame.Visible = false
                return
            end
            
            local matches = {}
            
            for _, plr in pairs(game.Players:GetPlayers()) do
                if plr ~= player then
                    local name = plr.Name:lower()
                    local displayName = plr.DisplayName:lower()
                    
                    if name:find(searchText) or displayName:find(searchText) then
                        table.insert(matches, plr)
                    end
                end
            end
            
            if #matches > 0 then
                suggestionsFrame.Visible = true
                
                table.sort(matches, function(a, b)
                    local aName = a.Name:lower()
                    local bName = b.Name:lower()
                    local aDisplay = a.DisplayName:lower()
                    local bDisplay = b.DisplayName:lower()
                    
                    local aPos = aName:find(searchText) or aDisplay:find(searchText) or 999
                    local bPos = bName:find(searchText) or bDisplay:find(searchText) or 999
                    return aPos < bPos
                end)
                
                for _, plr in pairs(matches) do
                    local btn = Instance.new("TextButton")
                    btn.Parent = suggestionsFrame
                    btn.Size = UDim2.new(1, 0, 0, 25)
                    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
                    btn.BackgroundTransparency = 0
                    btn.Text = plr.Name .. " [" .. plr.DisplayName .. "]"
                    btn.TextColor3 = Color3.fromRGB(200, 200, 255)
                    btn.Font = Enum.Font.Gotham
                    btn.TextSize = 12
                    btn.TextXAlignment = Enum.TextXAlignment.Left
                    btn.BorderSizePixel = 0
                    btn.ZIndex = 4
                    
                    local btnCorner = Instance.new("UICorner")
                    btnCorner.CornerRadius = UDim.new(0, 3)
                    btnCorner.Parent = btn
                    
                    btn.MouseEnter:Connect(function()
                        btn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
                    end)
                    
                    btn.MouseLeave:Connect(function()
                        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
                    end)
                    
                    btn.MouseButton1Click:Connect(function()
                        inputBox.Text = plr.Name
                        suggestionsFrame.Visible = false
                        setTargetByName(plr.Name)
                    end)
                end
            else
                suggestionsFrame.Visible = false
            end
        end

        -- Функция установки цели по имени
        local function setTargetByName(name)
            local plr = game.Players:FindFirstChild(name)
            if plr and plr ~= player then
                targetPlayer = plr
                targetName = plr.Name
                targetLabel.Text = "ЦЕЛЬ: " .. plr.Name
                targetLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
                aimMode = 2
                modeLabel.Text = "РЕЖИМ: ПО НИКУ"
                modeBtn.Text = "ПО НИКУ"
                suggestionsFrame.Visible = false
            else
                targetLabel.Text = "ИГРОК НЕ НАЙДЕН"
                targetLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
            end
        end

        -- Функция поиска ближайшего игрока
        local function findClosestPlayer()
            local closest = nil
            local shortestDist = math.huge
            local myPos = camera.CFrame.Position
            
            for _, plr in pairs(game.Players:GetPlayers()) do
                if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local root = plr.Character.HumanoidRootPart
                    local dist = (root.Position - myPos).Magnitude
                    
                    local ray = Ray.new(myPos, (root.Position - myPos).Unit * dist)
                    local hit = workspace:FindPartOnRayWithIgnoreList(ray, {player.Character})
                    
                    if not hit or hit:IsDescendantOf(plr.Character) then
                        if dist < shortestDist then
                            shortestDist = dist
                            closest = plr
                        end
                    end
                end
            end
            
            return closest
        end

        -- Функция проверки жив ли игрок
        local function isPlayerAlive(plr)
            if not plr or not plr.Character then return false end
            local humanoid = plr.Character:FindFirstChild("Humanoid")
            return humanoid and humanoid.Health > 0
        end

        -- Функция получения части для аима
        local function getTargetPart(plr)
            if not plr or not plr.Character then return nil end
            
            if aimPart == 1 then
                return plr.Character:FindFirstChild("Head") or plr.Character:FindFirstChild("HumanoidRootPart")
            elseif aimPart == 2 then
                return plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Torso") or plr.Character:FindFirstChild("UpperTorso")
            else
                return plr.Character:FindFirstChild("HumanoidRootPart")
            end
        end

        -- Очистка цели
        local function clearTarget()
            targetPlayer = nil
            targetName = ""
            aimMode = 1
            modeLabel.Text = "РЕЖИМ: АВТО"
            modeBtn.Text = "АВТО"
            targetLabel.Text = "ЦЕЛЬ: АВТО"
            targetLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
            inputBox.Text = ""
            suggestionsFrame.Visible = false
        end

        -- События ввода
        inputBox.Changed:Connect(function()
            if inputBox.Text ~= "" then
                updateSuggestions()
            else
                suggestionsFrame.Visible = false
            end
        end)

        inputBox.FocusLost:Connect(function(enterPressed)
            if enterPressed and inputBox.Text ~= "" then
                setTargetByName(inputBox.Text)
            end
            task.wait(0.2)
            suggestionsFrame.Visible = false
        end)

        -- Кнопки
        setTargetBtn.MouseButton1Click:Connect(function()
            if inputBox.Text ~= "" then
                setTargetByName(inputBox.Text)
            end
        end)

        clearTargetBtn.MouseButton1Click:Connect(clearTarget)

        -- Смена режима
        modeBtn.MouseButton1Click:Connect(function()
            if aimMode == 1 then
                aimMode = 2
                modeLabel.Text = "РЕЖИМ: ПО НИКУ"
                modeBtn.Text = "ПО НИКУ"
                if not targetPlayer then
                    targetLabel.Text = "ВВЕДИ НИК"
                    targetLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
                end
            else
                aimMode = 1
                modeLabel.Text = "РЕЖИМ: АВТО"
                modeBtn.Text = "АВТО"
                targetLabel.Text = "ЦЕЛЬ: АВТО"
                targetLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
            end
        end)

        -- Смена части тела
        partBtn.MouseButton1Click:Connect(function()
            aimPart = aimPart + 1
            if aimPart > 3 then aimPart = 1 end
            partBtn.Text = parts[aimPart]
        end)

        -- Вкл/Выкл аим
        aimBtn.MouseButton1Click:Connect(function()
            aimEnabled = not aimEnabled
            if aimEnabled then
                aimBtn.Text = "ВЫКЛ"
                aimBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
                statusLabel.Text = "СТАТУС: ВКЛ"
                statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
            else
                aimBtn.Text = "ВКЛ"
                aimBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
                statusLabel.Text = "СТАТУС: ВЫКЛ"
                statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
            end
        end)

        -- Главный цикл аима
        RunService.RenderStepped:Connect(function()
            if not aimEnabled then return end
            
            local currentTarget = nil
            
            if aimMode == 1 then
                currentTarget = findClosestPlayer()
                if currentTarget then
                    targetLabel.Text = "ЦЕЛЬ: " .. currentTarget.Name
                    targetLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
                end
            else
                if targetPlayer and isPlayerAlive(targetPlayer) then
                    currentTarget = targetPlayer
                elseif targetPlayer then
                    targetLabel.Text = "ЦЕЛЬ УМЕР: " .. targetName
                    targetLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                    targetPlayer = nil
                end
            end
            
            if currentTarget then
                local part = getTargetPart(currentTarget)
                if part then
                    local targetCF = CFrame.lookAt(camera.CFrame.Position, part.Position)
                    camera.CFrame = camera.CFrame:Lerp(targetCF, 0.25)
                end
            end
        end)

        -- Горячая клавиша F4
        UserInputService.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.KeyCode == Enum.KeyCode.F4 then
                aimEnabled = not aimEnabled
                if aimEnabled then
                    aimBtn.Text = "ВЫКЛ"
                    aimBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
                    statusLabel.Text = "СТАТУС: ВКЛ"
                    statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
                else
                    aimBtn.Text = "ВКЛ"
                    aimBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
                    statusLabel.Text = "СТАТУС: ВЫКЛ"
                    statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                end
            end
        end)

        print("✅ AIM С ПОИСКОМ загружен")
        print("🔍 Начни писать ник - появятся предложения")
    ]])()
end

-- 2. KILASIK Multi-Fling (ТВОЙ ФЛИНГ)
local function loadKilaFling()
    loadstring([[
        -- KILASIK's Multi-Target Fling Exploit
        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local Player = Players.LocalPlayer
        
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "KilasikFlingGUI"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.Parent = game:GetService("CoreGui")
        
        local MainFrame = Instance.new("Frame")
        MainFrame.Size = UDim2.new(0, 300, 0, 350)
        MainFrame.Position = UDim2.new(0.5, -150, 0.5, -175)
        MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        MainFrame.BorderSizePixel = 0
        MainFrame.Active = true
        MainFrame.Draggable = true
        MainFrame.Parent = ScreenGui
        
        local TitleBar = Instance.new("Frame")
        TitleBar.Size = UDim2.new(1, 0, 0, 30)
        TitleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        TitleBar.BorderSizePixel = 0
        TitleBar.Parent = MainFrame
        
        local Title = Instance.new("TextLabel")
        Title.Size = UDim2.new(1, -30, 1, 0)
        Title.BackgroundTransparency = 1
        Title.Text = "KILASIK'S MULTI-FLING"
        Title.TextColor3 = Color3.fromRGB(255, 80, 80)
        Title.Font = Enum.Font.SourceSansBold
        Title.TextSize = 18
        Title.Parent = TitleBar
        
        local CloseButton = Instance.new("TextButton")
        CloseButton.Position = UDim2.new(1, -30, 0, 0)
        CloseButton.Size = UDim2.new(0, 30, 0, 30)
        CloseButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        CloseButton.BorderSizePixel = 0
        CloseButton.Text = "X"
        CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        CloseButton.Font = Enum.Font.SourceSansBold
        CloseButton.TextSize = 18
        CloseButton.Parent = TitleBar
        CloseButton.MouseButton1Click:Connect(function()
            ScreenGui:Destroy()
        end)
        
        local StatusLabel = Instance.new("TextLabel")
        StatusLabel.Position = UDim2.new(0, 10, 0, 40)
        StatusLabel.Size = UDim2.new(1, -20, 0, 25)
        StatusLabel.BackgroundTransparency = 1
        StatusLabel.Text = "Select targets to fling"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        StatusLabel.Font = Enum.Font.SourceSans
        StatusLabel.TextSize = 16
        StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
        StatusLabel.Parent = MainFrame
        
        local SelectionFrame = Instance.new("Frame")
        SelectionFrame.Position = UDim2.new(0, 10, 0, 70)
        SelectionFrame.Size = UDim2.new(1, -20, 0, 200)
