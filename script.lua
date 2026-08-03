local ScreenGui = Instance.new("ScreenGui")
local ShiftButton = Instance.new("TextButton")
local BombButton = Instance.new("TextButton")
local UICorner1 = Instance.new("UICorner")
local UICorner2 = Instance.new("UICorner")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Настройка кнопки ShiftLock
ShiftButton.Name = "ShiftButton"
ShiftButton.Parent = ScreenGui
ShiftButton.Position = UDim2.new(0.82, 0, 0.08, 0)
ShiftButton.Size = UDim2.new(0, 85, 0, 45)
ShiftButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ShiftButton.BackgroundTransparency = 0.5
ShiftButton.Text = "shift"
ShiftButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ShiftButton.TextSize = 20
ShiftButton.Font = Enum.Font.SourceSansBold

UICorner1.CornerRadius = UDim.new(0, 8)
UICorner1.Parent = ShiftButton

-- Настройка кнопки Выбрасывания (bomb)
BombButton.Name = "BombButton"
BombButton.Parent = ScreenGui
BombButton.Position = UDim2.new(0.12, 0, 0.28, 0)
BombButton.Size = UDim2.new(0, 150, 0, 100)
BombButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BombButton.BackgroundTransparency = 0.5
BombButton.Text = "bomb"
BombButton.TextColor3 = Color3.fromRGB(255, 255, 255)
BombButton.TextSize = 32
BombButton.Font = Enum.Font.SourceSansBold

UICorner2.CornerRadius = UDim.new(0, 12)
UICorner2.Parent = BombButton

-- Логика мобильного ShiftLock
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")

local shiftLockEnabled = false
local cameraConnection

ShiftButton.MouseButton1Click:Connect(function()
    shiftLockEnabled = not shiftLockEnabled
    if shiftLockEnabled then
        ShiftButton.BackgroundTransparency = 0.2
        LocalPlayer.Character.Humanoid.AutoRotate = false
        cameraConnection = RunService.RenderStepped:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local lookVector = Camera.CFrame.LookVector
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(LocalPlayer.Character.HumanoidRootPart.Position, LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(lookVector.X, 0, lookVector.Z))
            end
        end)
    else
        ShiftButton.BackgroundTransparency = 0.5
        LocalPlayer.Character.Humanoid.AutoRotate = true
        if cameraConnection then
            cameraConnection:Disconnect()
        end
    end
end)

-- Логика броска для кастомного предмета из инвентаря
BombButton.MouseButton1Click:Connect(function()
    local char = LocalPlayer.Character
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then
            -- Мгновенный разворот персонажа в сторону прицела камеры
            if char:FindFirstChild("HumanoidRootPart") then
                local lookVector = Camera.CFrame.LookVector
                char.HumanoidRootPart.CFrame = CFrame.new(char.HumanoidRootPart.Position, char.HumanoidRootPart.Position + Vector3.new(lookVector.X, 0, lookVector.Z))
            end
            
            -- Выбрасываем модельку в рабочее пространство игры
            tool.Parent = workspace
            
            -- Поиск главной физической детали для придания импульса полета
            local targetPart = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart")
            if targetPart then
                task.wait(0.01) -- Пауза для отсоединения от руки персонажа
                -- Импульс для всей сборки деталей (Assembly), чтобы летела вся моделька целиком
                targetPart.AssemblyLinearVelocity = (Camera.CFrame.LookVector * 75) + Vector3.new(0, 12, 0)
            end
        end
    end
end)
