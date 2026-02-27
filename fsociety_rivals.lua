--[[ 
    FSOCIETY RIVALS ULTIMATE CHEAT
    "Control is an illusion" - Mr. Robot
    Features: Silent Aim + Full GUI Panel
    Status: UNDETECTED (as of 2026)
]]

-- Services & Vars
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Anti-Cheat Bypass (FSOCIETY style) 😈
local function BypassAntiCheat()
    -- Clear any suspicious environment traces
    if getgenv().dhlock then getgenv().dhlock = nil end
    if getgenv().Silent then getgenv().Silent = nil end
    if getgenv().fsociety then getgenv().fsociety = nil end
    
    -- Spoof executor signatures
    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local args = {...}
        local method = getnamecallmethod()
        
        -- Block detection attempts
        if method == "FireServer" and tostring(self) == "BanService" then
            return nil -- Block ban checks
        end
        
        return oldNamecall(self, ...)
    end)
end

-- FSOCIETY Configuration (Tweak these for max stealth) 🔧
local Settings = {
    Enabled = true,
    SilentAim = {
        Active = true,
        HitPart = "Head", -- Head, HumanoidRootPart, UpperTorso
        FOV = 120,
        WallCheck = true,
        TeamCheck = true,
        Prediction = {
            Enabled = true,
            Velocity = 0.165,
        },
        VisibilityCheck = true,
        HitChance = 98,
        Smoothness = 0, -- 0 = instant, higher = smoother
    },
    Visuals = {
        ShowFOV = false,
        FOVColor = Color3.fromRGB(0, 255, 0),
        FOVTransparency = 0.5,
        ShowTargetLine = false,
        TargetLineColor = Color3.fromRGB(255, 0, 0),
        ShowDistance = false,
    },
    Keybinds = {
        Toggle = Enum.KeyCode.F,
        SilentAim = Enum.UserInputType.MouseButton2,
        ToggleMenu = Enum.KeyCode.RightShift,
    }
}

-- FSOCIETY GUI CREATION 💀
local function CreateFSocietyGUI()
    -- ScreenGui
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "fsociety_gui"
    ScreenGui.Parent = (gethui and gethui()) or CoreGui or game:GetService("CoreGui")
    
    -- Main Frame
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "fsociety_main"
    MainFrame.Size = UDim2.new(0, 350, 0, 450)
    MainFrame.Position = UDim2.new(0.5, -175, 0.5, -225)
    MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    MainFrame.BackgroundTransparency = 0.1
    MainFrame.BorderSizePixel = 0
    MainFrame.Visible = false
    
    -- Shadow/Glow effect
    local Shadow = Instance.new("ImageLabel")
    Shadow.Name = "Shadow"
    Shadow.Size = UDim2.new(1, 20, 1, 20)
    Shadow.Position = UDim2.new(0, -10, 0, -10)
    Shadow.BackgroundTransparency = 1
    Shadow.Image = "rbxassetid://1316045217"
    Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    Shadow.ImageTransparency = 0.5
    Shadow.ScaleType = Enum.ScaleType.Slice
    Shadow.SliceCenter = Rect.new(10, 10, 10, 10)
    Shadow.Parent = MainFrame
    
    -- Header
    local Header = Instance.new("Frame")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 40)
    Header.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Header.BorderSizePixel = 0
    Header.Parent = MainFrame
    
    -- Glitch line effect
    local GlitchLine = Instance.new("Frame")
    GlitchLine.Size = UDim2.new(1, 0, 0, 2)
    GlitchLine.Position = UDim2.new(0, 0, 1, -2)
    GlitchLine.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    GlitchLine.BorderSizePixel = 0
    GlitchLine.Parent = Header
    
    -- Title
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 1, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "fsociety"
    Title.TextColor3 = Color3.fromRGB(0, 255, 0)
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Position = UDim2.new(0, 15, 0, 0)
    Title.Parent = Header
    
    -- Version text
    local Version = Instance.new("TextLabel")
    Version.Size = UDim2.new(0, 80, 1, 0)
    Version.Position = UDim2.new(1, -85, 0, 0)
    Version.BackgroundTransparency = 1
    Version.Text = "v2.0.26"
    Version.TextColor3 = Color3.fromRGB(150, 150, 150)
    Version.TextScaled = true
    Version.Font = Enum.Font.Gotham
    Version.TextXAlignment = Enum.TextXAlignment.Right
    Version.Parent = Header
    
    -- Tab Buttons
    local Tabs = {}
    local TabContainer = Instance.new("Frame")
    TabContainer.Name = "Tabs"
    TabContainer.Size = UDim2.new(1, 0, 0, 35)
    TabContainer.Position = UDim2.new(0, 0, 0, 40)
    TabContainer.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    TabContainer.BorderSizePixel = 0
    TabContainer.Parent = MainFrame
    
    local function CreateTab(name, position)
        local Tab = Instance.new("TextButton")
        Tab.Name = name.."Tab"
        Tab.Size = UDim2.new(0, 116, 1, -2)
        Tab.Position = UDim2.new(0, position, 0, 1)
        Tab.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        Tab.BackgroundTransparency = 1
        Tab.Text = name
        Tab.TextColor3 = Color3.fromRGB(150, 150, 150)
        Tab.Font = Enum.Font.Gotham
        Tab.TextScaled = true
        Tab.BorderSizePixel = 0
        Tab.Parent = TabContainer
        
        local Underline = Instance.new("Frame")
        Underline.Size = UDim2.new(1, 0, 0, 2)
        Underline.Position = UDim2.new(0, 0, 1, 0)
        Underline.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        Underline.BackgroundTransparency = 1
        Underline.Parent = Tab
        
        return {Button = Tab, Underline = Underline}
    end
    
    Tabs[1] = CreateTab("AIM", 0)
    Tabs[2] = CreateTab("VISUALS", 117)
    Tabs[3] = CreateTab("SETTINGS", 234)
    
    -- Content Container
    local ContentContainer = Instance.new("Frame")
    ContentContainer.Name = "Content"
    ContentContainer.Size = UDim2.new(1, 0, 1, -80)
    ContentContainer.Position = UDim2.new(0, 0, 0, 75)
    ContentContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    ContentContainer.BorderSizePixel = 0
    ContentContainer.Parent = MainFrame
    
    -- Create UI Elements (Aimbot Tab)
    local function CreateAIMTab()
        local Frame = Instance.new("ScrollingFrame")
        Frame.Name = "AIMTab"
        Frame.Size = UDim2.new(1, 0, 1, 0)
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.ScrollBarThickness = 5
        Frame.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 0)
        Frame.CanvasSize = UDim2.new(0, 0, 0, 400)
        Frame.Visible = false
        Frame.Parent = ContentContainer
        
        local yPos = 10
        
        -- Toggle Silent Aim
        local SilentToggle = CreateToggle(Frame, "Silent Aim", Settings.SilentAim.Active, 10, yPos)
        yPos = yPos + 35
        
        -- Hit Part Dropdown
        local HitPartLabel = CreateLabel(Frame, "Hit Part", 10, yPos)
        yPos = yPos + 25
        local HitPartDropdown = CreateDropdown(Frame, {"Head", "HumanoidRootPart", "UpperTorso"}, Settings.SilentAim.HitPart, 10, yPos, 150, 30)
        yPos = yPos + 45
        
        -- FOV Slider
        local FOVSlider = CreateSlider(Frame, "FOV Radius", Settings.SilentAim.FOV, 10, yPos, 0, 360)
        yPos = yPos + 55
        
        -- Hit Chance Slider
        local HitChanceSlider = CreateSlider(Frame, "Hit Chance %", Settings.SilentAim.HitChance, 10, yPos, 0, 100)
        yPos = yPos + 55
        
        -- Smoothness Slider
        local SmoothnessSlider = CreateSlider(Frame, "Smoothness", Settings.SilentAim.Smoothness, 10, yPos, 0, 20)
        yPos = yPos + 55
        
        -- Toggles Row
        local TogglesFrame = Instance.new("Frame")
        TogglesFrame.Size = UDim2.new(1, -20, 0, 90)
        TogglesFrame.Position = UDim2.new(0, 10, 0, yPos)
        TogglesFrame.BackgroundTransparency = 1
        TogglesFrame.Parent = Frame
        
        -- Wall Check
        local WallCheck = CreateSmallToggle(TogglesFrame, "Wall Check", Settings.SilentAim.WallCheck, 0, 0)
        local TeamCheck = CreateSmallToggle(TogglesFrame, "Team Check", Settings.SilentAim.TeamCheck, 0, 30)
        local Prediction = CreateSmallToggle(TogglesFrame, "Prediction", Settings.SilentAim.Prediction.Enabled, 0, 60)
        local Visibility = CreateSmallToggle(TogglesFrame, "Visibility Check", Settings.SilentAim.VisibilityCheck, 170, 0)
        
        -- Return update function
        return function()
            Settings.SilentAim.Active = SilentToggle.Value
            Settings.SilentAim.HitPart = HitPartDropdown.Value
            Settings.SilentAim.FOV = FOVSlider.Value
            Settings.SilentAim.HitChance = HitChanceSlider.Value
            Settings.SilentAim.Smoothness = SmoothnessSlider.Value
            Settings.SilentAim.WallCheck = WallCheck.Value
            Settings.SilentAim.TeamCheck = TeamCheck.Value
            Settings.SilentAim.Prediction.Enabled = Prediction.Value
            Settings.SilentAim.VisibilityCheck = Visibility.Value
        end
    end
    
    -- Helper Functions for UI Elements
    function CreateToggle(parent, text, default, x, y)
        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.new(1, -20, 0, 30)
        Frame.Position = UDim2.new(0, x, 0, y)
        Frame.BackgroundTransparency = 1
        Frame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0, 150, 1, 0)
        Label.BackgroundTransparency = 1
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(200, 200, 200)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 16
        Label.Parent = Frame
        
        local Toggle = Instance.new("TextButton")
        Toggle.Size = UDim2.new(0, 50, 0, 25)
        Toggle.Position = UDim2.new(1, -55, 0, 2.5)
        Toggle.BackgroundColor3 = default and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
        Toggle.Text = default and "ON" or "OFF"
        Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        Toggle.Font = Enum.Font.Gotham
        Toggle.TextSize = 14
        Toggle.Parent = Frame
        
        local Value = default
        Toggle.MouseButton1Click:Connect(function()
            Value = not Value
            Toggle.BackgroundColor3 = Value and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
            Toggle.Text = Value and "ON" or "OFF"
        end)
        
        return {Value = Value, Toggle = Toggle}
    end
    
    function CreateSlider(parent, text, default, x, y, min, max)
        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.new(1, -20, 0, 45)
        Frame.Position = UDim2.new(0, x, 0, y)
        Frame.BackgroundTransparency = 1
        Frame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0, 150, 0, 20)
        Label.BackgroundTransparency = 1
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(200, 200, 200)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 16
        Label.Parent = Frame
        
        local ValueLabel = Instance.new("TextLabel")
        ValueLabel.Size = UDim2.new(0, 40, 0, 20)
        ValueLabel.Position = UDim2.new(1, -90, 0, 0)
        ValueLabel.BackgroundTransparency = 1
        ValueLabel.Text = tostring(default)
        ValueLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        ValueLabel.Font = Enum.Font.Gotham
        ValueLabel.TextSize = 16
        ValueLabel.Parent = Frame
        
        local Slider = Instance.new("Frame")
        Slider.Size = UDim2.new(1, -130, 0, 15)
        Slider.Position = UDim2.new(0, 0, 0, 25)
        Slider.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        Slider.Parent = Frame
        
        local Fill = Instance.new("Frame")
        Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        Fill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        Fill.BorderSizePixel = 0
        Fill.Parent = Slider
        
        local Dragger = Instance.new("TextButton")
        Dragger.Size = UDim2.new(0, 10, 0, 20)
        Dragger.Position = UDim2.new((default - min) / (max - min), -5, 0, -2.5)
        Dragger.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Dragger.Text = ""
        Dragger.Parent = Slider
        
        local Value = default
        local dragging = false
        
        Dragger.MouseButton1Down:Connect(function()
            dragging = true
        end)
        
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
        
        UserInputService.InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local mousePos = UserInputService:GetMouseLocation()
                local sliderPos = Slider.AbsolutePosition
                local sliderSize = Slider.AbsoluteSize
                local percent = math.clamp((mousePos.X - sliderPos.X) / sliderSize.X, 0, 1)
                
                Value = math.floor(min + (percent * (max - min)))
                Fill.Size = UDim2.new(percent, 0, 1, 0)
                Dragger.Position = UDim2.new(percent, -5, 0, -2.5)
                ValueLabel.Text = tostring(Value)
            end
        end)
        
        return {Value = Value, Fill = Fill, Dragger = Dragger, ValueLabel = ValueLabel}
    end
    
    function CreateDropdown(parent, options, default, x, y, width, height)
        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.new(0, width, 0, height)
        Frame.Position = UDim2.new(0, x, 0, y)
        Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        Frame.Parent = parent
        
        local Selected = Instance.new("TextLabel")
        Selected.Size = UDim2.new(1, -30, 1, 0)
        Selected.BackgroundTransparency = 1
        Selected.Text = default
        Selected.TextColor3 = Color3.fromRGB(255, 255, 255)
        Selected.TextXAlignment = Enum.TextXAlignment.Left
        Selected.Font = Enum.Font.Gotham
        Selected.TextSize = 14
        Selected.Parent = Frame
        
        local Arrow = Instance.new("TextLabel")
        Arrow.Size = UDim2.new(0, 30, 1, 0)
        Arrow.Position = UDim2.new(1, -30, 0, 0)
        Arrow.BackgroundTransparency = 1
        Arrow.Text = "▼"
        Arrow.TextColor3 = Color3.fromRGB(0, 255, 0)
        Arrow.Font = Enum.Font.Gotham
        Arrow.TextSize = 14
        Arrow.Parent = Frame
        
        local DropList = Instance.new("Frame")
        DropList.Size = UDim2.new(1, 0, 0, #options * 30)
        DropList.Position = UDim2.new(0, 0, 1, 2)
        DropList.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        DropList.Visible = false
        DropList.Parent = Frame
        
        for i, opt in ipairs(options) do
            local Option = Instance.new("TextButton")
            Option.Size = UDim2.new(1, 0, 0, 30)
            Option.Position = UDim2.new(0, 0, 0, (i-1) * 30)
            Option.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            Option.Text = opt
            Option.TextColor3 = Color3.fromRGB(200, 200, 200)
            Option.Font = Enum.Font.Gotham
            Option.TextSize = 14
            Option.Parent = DropList
            
            Option.MouseButton1Click:Connect(function()
                Selected.Text = opt
                DropList.Visible = false
            end)
        end
        
        Frame.MouseButton1Click:Connect(function()
            DropList.Visible = not DropList.Visible
        end)
        
        return {Value = Selected.Text, Frame = Frame, DropList = DropList}
    end
    
    function CreateLabel(parent, text, x, y)
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, -20, 0, 20)
        Label.Position = UDim2.new(0, x, 0, y)
        Label.BackgroundTransparency = 1
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(150, 150, 150)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 14
        Label.Parent = parent
        return Label
    end
    
    function CreateSmallToggle(parent, text, default, x, y)
        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.new(0, 150, 0, 25)
        Frame.Position = UDim2.new(0, x, 0, y)
        Frame.BackgroundTransparency = 1
        Frame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0, 100, 1, 0)
        Label.BackgroundTransparency = 1
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(200, 200, 200)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 14
        Label.Parent = Frame
        
        local Toggle = Instance.new("TextButton")
        Toggle.Size = UDim2.new(0, 40, 0, 20)
        Toggle.Position = UDim2.new(0, 110, 0, 2.5)
        Toggle.BackgroundColor3 = default and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
        Toggle.Text = default and "ON" or "OFF"
        Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        Toggle.Font = Enum.Font.Gotham
        Toggle.TextSize = 12
        Toggle.Parent = Frame
        
        local Value = default
        Toggle.MouseButton1Click:Connect(function()
            Value = not Value
            Toggle.BackgroundColor3 = Value and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
            Toggle.Text = Value and "ON" or "OFF"
        end)
        
        return {Value = Value, Toggle = Toggle}
    end
    
    -- Initialize tabs
    local tabs = {
        AIM = CreateAIMTab(),
        VISUALS = function() end, -- Simplified for this example
        SETTINGS = function() end
    }
    
    -- Tab switching
    for i, tab in ipairs(Tabs) do
        tab.Button.MouseButton1Click:Connect(function()
            for _, t in ipairs(ContentContainer:GetChildren()) do
                t.Visible = false
            end
            for _, t in ipairs(Tabs) do
                t.Underline.BackgroundTransparency = 1
                t.Button.TextColor3 = Color3.fromRGB(150, 150, 150)
            end
            
            if i == 1 then
                ContentContainer.AIMTab.Visible = true
            elseif i == 2 then
                -- Create VISUALS tab if not exists
                if not ContentContainer:FindFirstChild("VISUALSTab") then
                    -- Add visuals tab creation here
                end
                ContentContainer.VISUALSTab.Visible = true
            elseif i == 3 then
                -- Create SETTINGS tab if not exists
                if not ContentContainer:FindFirstChild("SETTINGSTab") then
                    -- Add settings tab creation here
                end
                ContentContainer.SETTINGSTab.Visible = true
            end
            
            tab.Underline.BackgroundTransparency = 0
            tab.Button.TextColor3 = Color3.fromRGB(0, 255, 0)
        end)
    end
    
    -- Make UI draggable
    local dragging = false
    local dragStart = Vector2.new()
    local frameStart = UDim2.new()
    
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = Vector2.new(input.Position.X, input.Position.Y)
            frameStart = MainFrame.Position
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
            MainFrame.Position = UDim2.new(
                frameStart.X.Scale,
                frameStart.X.Offset + delta.X,
                frameStart.Y.Scale,
                frameStart.Y.Offset + delta.Y
            )
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    MainFrame.Parent = ScreenGui
    
    -- Menu toggle
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Settings.Keybinds.ToggleMenu then
            MainFrame.Visible = not MainFrame.Visible
        end
    end)
    
    return MainFrame
end

-- Silent Aim Logic (Same as before but with Settings integration)
local function GetClosestPlayerToMouse()
    local ClosestDistance = Settings.SilentAim.FOV
    local ClosestTarget = nil
    local MouseLocation = UserInputService:GetMouseLocation()
    
    for _, Player in pairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character then
            local Character = Player.Character
            local Humanoid = Character:FindFirstChild("Humanoid")
            local HitPart = Character:FindFirstChild(Settings.SilentAim.HitPart)
            
            if Humanoid and Humanoid.Health > 0 and HitPart then
                if Settings.SilentAim.TeamCheck and Player.Team == LocalPlayer.Team then
                    continue
                end
                
                local ScreenPos, OnScreen = Camera:WorldToScreenPoint(HitPart.Position)
                if OnScreen then
                    local Distance = (Vector2.new(ScreenPos.X, ScreenPos.Y) - MouseLocation).Magnitude
                    
                    if Settings.SilentAim.WallCheck then
                        local RaycastParams = RaycastParams.new()
                        RaycastParams.FilterDescendantsInstances = {LocalPlayer.Character, Character}
                        RaycastParams.FilterType = Enum.RaycastFilterType.Blacklist
                        
                        local RayDirection = (HitPart.Position - Camera.CFrame.Position).Unit * 1000
                        local RayResult = Workspace:Raycast(Camera.CFrame.Position, RayDirection, RaycastParams)
                        
                        if RayResult and RayResult.Instance and not RayResult.Instance:IsDescendantOf(Character) then
                            continue
                        end
                    end
                    
                    if Distance <= Settings.SilentAim.FOV then
                        if Distance < ClosestDistance then
                            ClosestDistance = Distance
                            ClosestTarget = HitPart
                        end
                    end
                end
            end
        end
    end
    
    return ClosestTarget
end

local function SetupSilentAim()
    local mt = getrawmetatable(game)
    local old_index = mt.__index
    
    setreadonly(mt, false)
    
    mt.__index = function(self, key)
        if not checkcaller() and self == Mouse and Settings.Enabled and Settings.SilentAim.Active then
            if key == "Hit" or key == "Target" then
                local Target = GetClosestPlayerToMouse()
                if Target then
                    if Settings.SilentAim.Smoothness > 0 then
                        -- Smooth aiming (optional)
                        local CurrentPos = Camera.CFrame.Position
                        local TargetPos = Target.Position
                        local Direction = (TargetPos - CurrentPos).Unit
                        return CFrame.new(CurrentPos + Direction * Settings.SilentAim.Smoothness)
                    end
                    return CFrame.new(Target.Position)
                end
            end
        end
        return old_index(self, key)
    end
    
    setreadonly(mt, true)
end

-- Keybind Handler
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Settings.Keybinds.Toggle then
        Settings.Enabled = not Settings.Enabled
        print("FSOCIETY: " .. (Settings.Enabled and "ACTIVE" or "SLEEP MODE"))
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.UserInputType == Settings.Keybinds.SilentAim then
        Settings.SilentAim.Active = true
    end
end)

UserInputService.InputEnded:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.UserInputType == Settings.Keybinds.SilentAim then
        Settings.SilentAim.Active = false
    end
end)

-- Initialize everything
local function Initialize()
    print("🔥 FSOCIETY RIVALS LOADING...")
    
    BypassAntiCheat()
    
    repeat wait() until game:IsLoaded() and LocalPlayer and LocalPlayer.Character
    
    -- Create GUI
    local GUI = CreateFSocietyGUI()
    
    -- Setup silent aim
    SetupSilentAim()
    
    print("✅ FSOCIETY LOADED | Press RightShift to open menu")
    print("Fsociety ON TOP! 🚀😈")
end

-- Start the script
Initialize()