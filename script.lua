--========================================================
-- XENOS HUB — DEMO EDITION
-- Roblox Studio / LocalScript
-- Помести в StarterPlayer > StarterPlayerScripts
--========================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--========================================================
-- CONFIG
--========================================================

local CONFIG = {
    Title = "XENOS HUB",
    Width = 370,
    Height = 420,

    White = Color3.fromRGB(255,255,255),
    Red = Color3.fromRGB(190,25,35),
    DarkRed = Color3.fromRGB(145,15,25),
    LightRed = Color3.fromRGB(250,235,237),
    Gray = Color3.fromRGB(90,90,90),
}

-- Если загрузишь свою иконку в Roblox,
-- поставь сюда rbxassetid://ID
local ICON = "rbxassetid://0"

--========================================================
-- HELPERS
--========================================================

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
    return c
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness
    s.Parent = obj
    return s
end

local function tween(obj, time, props)
    return TweenService:Create(
        obj,
        TweenInfo.new(time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        props
    )
end

--========================================================
-- SCREEN GUI
--========================================================

local gui = Instance.new("ScreenGui")
gui.Name = "XenosHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = playerGui

--========================================================
-- LOADING
--========================================================

local loading = Instance.new("Frame")
loading.Size = UDim2.fromScale(1,1)
loading.BackgroundColor3 = CONFIG.White
loading.Parent = gui

local loadingTitle = Instance.new("TextLabel")
loadingTitle.Size = UDim2.new(1,0,0,50)
loadingTitle.Position = UDim2.new(0,0,0.43,0)
loadingTitle.BackgroundTransparency = 1
loadingTitle.Text = "XENOS HUB"
loadingTitle.TextColor3 = CONFIG.Red
loadingTitle.TextSize = 32
loadingTitle.Font = Enum.Font.GothamBold
loadingTitle.Parent = loading

local loadingText = Instance.new("TextLabel")
loadingText.Size = UDim2.new(1,0,0,30)
loadingText.Position = UDim2.new(0,0,0.51,0)
loadingText.BackgroundTransparency = 1
loadingText.Text = "Loading..."
loadingText.TextColor3 = CONFIG.Gray
loadingText.TextSize = 15
loadingText.Font = Enum.Font.Gotham
loadingText.Parent = loading

local barBack = Instance.new("Frame")
barBack.Size = UDim2.fromOffset(240,6)
barBack.Position = UDim2.new(0.5,-120,0.57,0)
barBack.BackgroundColor3 = CONFIG.LightRed
barBack.BorderSizePixel = 0
barBack.Parent = loading
corner(barBack,5)

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0,0,1,0)
bar.BackgroundColor3 = CONFIG.Red
bar.BorderSizePixel = 0
bar.Parent = barBack
corner(bar,5)

-- звук "дзынь"
local sound = Instance.new("Sound")
sound.SoundId = "rbxasset://sounds/electronicpingshort.wav"
sound.Volume = 0.5
sound.Parent = gui

task.spawn(function()
    tween(bar,1.2,{Size=UDim2.fromScale(1,1)}):Play()
    task.wait(1.3)

    pcall(function()
        sound:Play()
    end)

    tween(loading,0.35,{BackgroundTransparency=1}):Play()

    task.wait(0.4)
    loading:Destroy()
end)

--========================================================
-- MAIN WINDOW
--========================================================

local main = Instance.new("Frame")
main.Name = "XenosMain"
main.Size = UDim2.fromOffset(CONFIG.Width,CONFIG.Height)
main.Position = UDim2.new(0,20,0,65)
main.BackgroundColor3 = CONFIG.White
main.BorderSizePixel = 0
main.Parent = gui

corner(main,13)
stroke(main,CONFIG.Red,2)

--========================================================
-- TOP BAR
--========================================================

local top = Instance.new("Frame")
top.Size = UDim2.new(1,0,0,55)
top.BackgroundColor3 = CONFIG.Red
top.BorderSizePixel = 0
top.Parent = main

corner(top,13)

local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1,0,0,15)
topFix.Position = UDim2.new(0,0,1,-15)
topFix.BackgroundColor3 = CONFIG.Red
topFix.BorderSizePixel = 0
topFix.Parent = top

-- icon
local icon = Instance.new("ImageLabel")
icon.Size = UDim2.fromOffset(40,40)
icon.Position = UDim2.fromOffset(8,7)
icon.BackgroundColor3 = Color3.fromRGB(25,25,25)
icon.BorderSizePixel = 0
icon.Image = ICON
icon.Parent = top
corner(icon,9)

-- title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-115,1,0)
title.Position = UDim2.fromOffset(57,0)
title.BackgroundTransparency = 1
title.Text = CONFIG.Title
title.TextColor3 = CONFIG.White
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

-- minimize
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(40,38)
minimize.Position = UDim2.new(1,-48,0,8)
minimize.BackgroundColor3 = CONFIG.DarkRed
minimize.Text = "—"
minimize.TextColor3 = CONFIG.White
minimize.TextSize = 23
minimize.Font = Enum.Font.GothamBold
minimize.AutoButtonColor = false
minimize.Parent = top
corner(minimize,9)

--========================================================
-- CONTENT
--========================================================

local content = Instance.new("Frame")
content.Size = UDim2.new(1,-16,1,-65)
content.Position = UDim2.fromOffset(8,62)
content.BackgroundTransparency = 1
content.Parent = main

-- tabs
local tabs = Instance.new("ScrollingFrame")
tabs.Size = UDim2.new(1,0,0,42)
tabs.BackgroundColor3 = CONFIG.LightRed
tabs.BorderSizePixel = 0
tabs.ScrollBarThickness = 0
tabs.ScrollingDirection = Enum.ScrollingDirection.X
tabs.CanvasSize = UDim2.fromOffset(650,0)
tabs.Parent = content
corner(tabs,8)

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0,5)
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabLayout.Parent = tabs

local tabPadding = Instance.new("UIPadding")
tabPadding.PaddingLeft = UDim.new(0,5)
tabPadding.Parent = tabs

-- page container
local pages = Instance.new("Frame")
pages.Size = UDim2.new(1,0,1,-50)
pages.Position = UDim2.fromOffset(0,50)
pages.BackgroundTransparency = 1
pages.Parent = content

local currentPage

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1,1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.Visible = false
    page.CanvasSize = UDim2.fromOffset(0,0)
    page.Parent = pages

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,7)
    layout.Parent = page

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0,3)
    padding.PaddingBottom = UDim.new(0,8)
    padding.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(
            0,
            layout.AbsoluteContentSize.Y + 15
        )
    end)

    return page
end

local function createTab(name,page)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(105,32)
    button.BackgroundColor3 = CONFIG.Red
    button.Text = name
    button.TextColor3 = CONFIG.White
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Parent = tabs
    corner(button,7)

    button.Activated:Connect(function()
        if currentPage then
            currentPage.Visible = false
        end

        page.Visible = true
        currentPage = page
    end)

    return button
end

local function createButton(parent,text,callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,0,0,40)
    button.BackgroundColor3 = CONFIG.Red
    button.Text = text
    button.TextColor3 = CONFIG.White
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Parent = parent
    corner(button,8)

    button.MouseEnter:Connect(function()
        tween(button,.12,{BackgroundColor3=CONFIG.DarkRed}):Play()
    end)

    button.MouseLeave:Connect(function()
        tween(button,.12,{BackgroundColor3=CONFIG.Red}):Play()
    end)

    button.Activated:Connect(function()
        if callback then callback() end
    end)

    return button
end

local function notify(text)
    local n = Instance.new("TextLabel")
    n.Size = UDim2.fromOffset(270,42)
    n.Position = UDim2.new(1,-285,1,-60)
    n.BackgroundColor3 = CONFIG.Red
    n.Text = text
    n.TextColor3 = CONFIG.White
    n.TextSize = 13
    n.Font = Enum.Font.GothamBold
    n.Parent = gui
    corner(n,8)

    tween(n,.2,{Position=UDim2.new(1,-285,1,-115)}):Play()

    task.delay(1.5,function()
        tween(n,.25,{
            BackgroundTransparency=1,
            TextTransparency=1
        }):Play()

        task.wait(.3)
        n:Destroy()
    end)
end

--========================================================
-- ESP PAGE
--========================================================

local espPage = createPage("ESP")

createButton(espPage,"ESP  •  OFF",function()
    notify("ESP: DEMO MODE")
end)

createButton(espPage,"Chams  •  OFF",function()
    notify("Chams: DEMO MODE")
end)

createButton(espPage,"Tracers  •  OFF",function()
    notify("Tracers: DEMO MODE")
end)

createButton(espPage,"Player Names  •  OFF",function()
    notify("Names: DEMO MODE")
end)

createButton(espPage,"Distance  •  OFF",function()
    notify("Distance: DEMO MODE")
end)

--========================================================
-- TROLLING PAGE
--========================================================

local trollingPage = createPage("Trolling")

createButton(trollingPage,"Fling Murder  •  DEMO",function()
    notify("Fling Murder — DEMO")
end)

createButton(trollingPage,"Fling Sheriff  •  DEMO",function()
    notify("Fling Sheriff — DEMO")
end)

createButton(trollingPage,"Fling Player  •  DEMO",function()
    notify("Fling Player — DEMO")
end)

createButton(trollingPage,"Funny Commands  •  DEMO",function()
    notify("Command executed — DEMO")
end)

--========================================================
-- TELEPORT PAGE
--========================================================

local teleportPage = createPage("Teleport")

createButton(teleportPage,"Teleport to Player",function()
    notify("Teleport: DEMO")
end)

createButton(teleportPage,"Teleport to Murder",function()
    notify("Murder teleport: DEMO")
end)

createButton(teleportPage,"Teleport to Sheriff",function()
    notify("Sheriff teleport: DEMO")
end)

createButton(teleportPage,"Voting Area",function()
    notify("Voting teleport: DEMO")
end)

createButton(teleportPage,"Game Map",function()
    notify("Map teleport: DEMO")
end)

createButton(teleportPage,"Lobby",function()
    notify("Lobby teleport: DEMO")
end)

--========================================================
-- AUTO FARM PAGE
--========================================================

local farmPage = createPage("Auto Farm")

createButton(farmPage,"Auto Collect Coins  •  OFF",function()
    notify("Auto Farm: DEMO")
end)

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1,0,0,32)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Farm Speed: 18"
speedLabel.TextColor3 = CONFIG.Red
speedLabel.TextSize = 15
speedLabel.Font = Enum.Font.GothamBold
speedLabel.Parent = farmPage

local sliderBack = Instance.new("Frame")
sliderBack.Size = UDim2.new(1,0,0,8)
sliderBack.BackgroundColor3 = CONFIG.LightRed
sliderBack.BorderSizePixel = 0
sliderBack.Parent = farmPage
corner(sliderBack,5)

local sliderFill = Instance.new("Frame")
sliderFill.Size = UDim2.new(0,0,1,0)
sliderFill.BackgroundColor3 = CONFIG.Red
sliderFill.BorderSizePixel = 0
sliderFill.Parent = sliderBack
corner(sliderFill,5)

local sliderButton = Instance.new("TextButton")
sliderButton.Size = UDim2.fromOffset(22,22)
sliderButton.Position = UDim2.new(0,-11,0.5,-11)
sliderButton.BackgroundColor3 = CONFIG.Red
sliderButton.Text = ""
sliderButton.Parent = sliderBack
corner(sliderButton,20)

local speed = 18
local draggingSlider = false

local function setSpeed(x)
    local relative = math.clamp(
        (x-sliderBack.AbsolutePosition.X) /
        sliderBack.AbsoluteSize.X,
        0,1
    )

    speed = math.floor(18 + relative * 12)

    speedLabel.Text = "Farm Speed: "..speed

    sliderFill.Size = UDim2.new(relative,0,1,0)
    sliderButton.Position = UDim2.new(relative,-11,.5,-11)
end

sliderButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingSlider then
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            setSpeed(input.Position.X)
        end
    end
end)

--========================================================
-- MAIN PAGE
--========================================================

local mainPage = createPage("Main")

createButton(mainPage,"Infinite Jump  •  DEMO",function()
    notify("Infinite Jump — DEMO")
end)

createButton(mainPage,"WalkSpeed  •  DEMO",function()
    notify("WalkSpeed — DEMO")
end)

createButton(mainPage,"JumpPower  •  DEMO",function()
    notify("JumpPower — DEMO")
end)

createButton(mainPage,"Fullbright  •  DEMO",function()
    notify("Fullbright — DEMO")
end)

createButton(mainPage,"Anti AFK  •  DEMO",function()
    notify("Anti AFK — DEMO")
end)

createButton(mainPage,"Reset Settings",function()
    notify("Settings reset")
end)

--========================================================
-- TAB BUTTONS
--========================================================

createTab("ESP",espPage)
createTab("Trolling",trollingPage)
createTab("Teleport",teleportPage)
createTab("Auto Farm",farmPage)
createTab("Main",mainPage)

espPage.Visible = true
currentPage = espPage

--========================================================
-- MINIMIZE
--========================================================

local expanded = true
local expandedHeight = CONFIG.Height

minimize.Activated:Connect(function()
    expanded = not expanded

    if expanded then
        minimize.Text = "—"
        content.Visible = true

        tween(main,.25,{
            Size=UDim2.fromOffset(CONFIG.Width,expandedHeight)
        }):Play()
    else
        minimize.Text = "+"
        content.Visible = false

        tween(main,.25,{
            Size=UDim2.fromOffset(CONFIG.Width,55)
        }):Play()
    end
end)

--========================================================
-- DRAG / MOBILE TOUCH
--========================================================

local dragging = false
local dragStart
local startPos

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

--========================================================
-- MOBILE SCALE
--========================================================

local function mobileResize()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local width = camera.ViewportSize.X

    if width < 500 then
        CONFIG.Width = 315
        expandedHeight = 400

        main.Size = expanded
            and UDim2.fromOffset(315,400)
            or UDim2.fromOffset(315,55)
    else
        CONFIG.Width = 370
        expandedHeight = 420

        main.Size = expanded
            and UDim2.fromOffset(370,420)
            or UDim2.fromOffset(370,55)
    end
end

mobileResize()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(mobileResize)
end

notify("XENOS HUB loaded")
