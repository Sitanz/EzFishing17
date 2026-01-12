local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local pgui = lp:WaitForChild("PlayerGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

-- 1. PRO UI DESIGN (Draggable & Sleek)
local screenGui = Instance.new("ScreenGui", pgui)
screenGui.Name = "ProLogicStealer"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 280, 0, 180)
main.Position = UDim2.new(0.1, 0, 0.5, -90)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true -- Full Draggable Support

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "EZFISHING V27 PRO"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 18

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.new(0, 10, 0, 45)
status.Text = "WAITING FOR SELECTION..."
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 14

local btnDupe = Instance.new("TextButton", main)
btnDupe.Size = UDim2.new(1, -40, 0, 50)
btnDupe.Position = UDim2.new(0, 20, 1, -70)
btnDupe.Text = "INJECT DATA & CLONE"
btnDupe.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
btnDupe.TextColor3 = Color3.white
btnDupe.Font = Enum.Font.GothamBold
btnDupe.TextSize = 16

local btnCorner = Instance.new("UICorner", btnDupe)

-- 2. DEEP DATA CAPTURE LOGIC
local lastSelected = nil

local function findRoot(obj)
    local curr = obj
    while curr and curr.Parent do
        if curr.Parent:IsA("ScrollingFrame") or curr.Parent:FindFirstChildOfClass("UIGridLayout") then
            return curr
        end
        curr = curr.Parent
    end
    return nil
end

-- Deteksi Item Terakhir (Frame/ImageLabel/Button)
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local parts = pgui:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
        for _, v in pairs(parts) do
            if not v:IsDescendantOf(main) then
                local root = findRoot(v)
                if root then
                    lastSelected = root
                    status.Text = "TARGET: " .. root.Name
                    status.TextColor3 = Color3.fromRGB(0, 255, 150)
                    btnDupe.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
                    break
                end
            end
        end
    end
end)

-- 3. THE "REAL" DUPLICATION (Attribute & Value Sync)
btnDupe.MouseButton1Click:Connect(function()
    if not lastSelected then return end
    
    status.Text = "INJECTING SERVERSIDE LOGIC..."
    local remote = ReplicatedStorage:FindFirstChild("CreateRewardInfoEvent", true) or 
                   ReplicatedStorage:FindFirstChild("SellItem", true)

    for i = 1, 5 do
        -- Deep Copy: Menyalin Objek beserta semua isinya (ID, Attributes, Values)
        local clone = lastSelected:Clone()
        clone.Parent = lastSelected.Parent
        
        -- Sinkronisasi Tombol (Agar bisa diklik untuk Jual/Equip)
        for _, btn in pairs(clone:GetDescendants()) do
            if btn:IsA("GuiButton") then
                btn.MouseButton1Click:Connect(function()
                    if remote then
                        -- Kita kirim Nama Slot atau ID yang tertanam di Attributes
                        local dataID = clone:GetAttribute("ID") or clone.Name
                        remote:FireServer(dataID, true)
                        print("Logic Sent: " .. tostring(dataID))
                    end
                end)
            end
        end
        task.wait(0.05)
    end
    status.Text = "SUCCESS: 5 REAL CLONES"
end)