-- Delta Simulator Executor by Nexuszen
-- Put this LocalScript under StarterPlayerScripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local plr = Players.LocalPlayer
local gui = Instance.new("ScreenGui", plr:WaitForChild("PlayerGui"))
gui.Name = "DeltaSimExecutor"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true

-- Helper Functions
local function isLoadstringEnabled()
    local enabled = false
    pcall(function()
        loadstring("return true")()
        enabled = true
    end)
    return enabled
end

-- UI Styling
local blur = Instance.new("BlurEffect", game:GetService("Lighting"))
blur.Size = 10

-- Main Frame
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0.7, 0, 0.7, 0)
main.Position = UDim2.new(0.15, 0, 0.15, 0)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
main.BackgroundTransparency = 0.05
main.BorderSizePixel = 0
main.Name = "ExecutorMain"

-- Title Bar
local title = Instance.new("TextLabel", main)
title.Text = isLoadstringEnabled() and "Delta Simulator ⚡ Loadstring Enabled" or "Delta Simulator ⚠️ Loadstring Disabled"
title.Size = UDim2.new(1, 0, 0.1, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.new(1, 1, 1)

-- Tab Holder
local tabHolder = Instance.new("Frame", main)
tabHolder.Size = UDim2.new(1, 0, 0.1, 0)
tabHolder.Position = UDim2.new(0, 0, 0.1, 0)
tabHolder.BackgroundTransparency = 1

-- Code Area
local codeBox = Instance.new("TextBox", main)
codeBox.Size = UDim2.new(1, -10, 0.5, 0)
codeBox.Position = UDim2.new(0, 5, 0.2, 0)
codeBox.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
codeBox.TextColor3 = Color3.new(1, 1, 1)
codeBox.TextXAlignment = Enum.TextXAlignment.Left
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.ClearTextOnFocus = false
codeBox.Font = Enum.Font.Code
codeBox.TextSize = 14
codeBox.TextWrapped = true
codeBox.MultiLine = true
codeBox.Text = "-- Write your script here..."

-- Execute Button
local execBtn = Instance.new("TextButton", main)
execBtn.Size = UDim2.new(0.3, 0, 0.07, 0)
execBtn.Position = UDim2.new(0.02, 0, 0.72, 0)
execBtn.Text = "Execute"
execBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
execBtn.Font = Enum.Font.Gotham
execBtn.TextSize = 16
execBtn.TextColor3 = Color3.new(1, 1, 1)

-- Console Output
local console = Instance.new("TextLabel", main)
console.Size = UDim2.new(0.96, 0, 0.2, 0)
console.Position = UDim2.new(0.02, 0, 0.8, 0)
console.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
console.TextColor3 = Color3.new(0, 1, 0)
console.Font = Enum.Font.Code
console.TextSize = 14
console.TextXAlignment = Enum.TextXAlignment.Left
console.TextYAlignment = Enum.TextYAlignment.Top
console.TextWrapped = true
console.Text = "Console Ready"
console.ClipsDescendants = true

-- Execute Logic
execBtn.MouseButton1Click:Connect(function()
    local code = codeBox.Text
    if isLoadstringEnabled() then
        local success, result = pcall(loadstring(code))
        if success then
            console.Text = "✅ Executed Successfully: " .. tostring(result)
            console.TextColor3 = Color3.new(0, 1, 0)
        else
            console.Text = "❌ Error: " .. tostring(result)
            console.TextColor3 = Color3.new(1, 0.2, 0.2)
        end
    else
        console.Text = "⚠️ Loadstring is not enabled in this game."
        console.TextColor3 = Color3.new(1, 0.7, 0)
    end
end)
