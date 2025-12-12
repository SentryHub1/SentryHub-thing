-- Create ScreenGui
local gui = Instance.new("ScreenGui")
gui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 250)
frame.Position = UDim2.new(0.5, -150, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

-- Key Box
local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0, 260, 0, 40)
keyBox.Position = UDim2.new(0.5, -130, 0, 20)
keyBox.PlaceholderText = "Enter Key"
keyBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.Parent = frame

local corner2 = Instance.new("UICorner")
corner2.CornerRadius = UDim.new(0, 10)
corner2.Parent = keyBox

-- Verify Key Button
local verifyBtn = Instance.new("TextButton")
verifyBtn.Size = UDim2.new(0, 260, 0, 40)
verifyBtn.Position = UDim2.new(0.5, -130, 0, 70)
verifyBtn.Text = "Verify Key"
verifyBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
verifyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
verifyBtn.Parent = frame

local corner3 = Instance.new("UICorner")
corner3.CornerRadius = UDim.new(0, 10)
corner3.Parent = verifyBtn

-- Get Key Button
local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0, 260, 0, 40)
getKeyBtn.Position = UDim2.new(0.5, -130, 0, 120)
getKeyBtn.Text = "Get Key"
getKeyBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
getKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
getKeyBtn.Parent = frame

local corner4 = Instance.new("UICorner")
corner4.CornerRadius = UDim.new(0, 10)
corner4.Parent = getKeyBtn

-- Join Discord Button
local discordBtn = Instance.new("TextButton")
discordBtn.Size = UDim2.new(0, 260, 0, 40)
discordBtn.Position = UDim2.new(0.5, -130, 0, 170)
discordBtn.Text = "Join Discord"
discordBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
discordBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
discordBtn.Parent = frame

local corner5 = Instance.new("UICorner")
corner5.CornerRadius = UDim.new(0, 10)
corner5.Parent = discordBtn

-- Status Text
local status = Instance.new("TextLabel")
status.Size = UDim2.new(0, 260, 0, 30)
status.Position = UDim2.new(0.5, -130, 0, 215)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(255, 255, 255)
status.Text = ""
status.Parent = frame

------------------------------------------------
-- Logic
------------------------------------------------

local Key = "SENTRY"
local keyLink = "https://rekonise.com/sentryhub-get-key-kehty"
local discordLink = "https://discord.gg/X2WBMt2pS"

-- Get Key Copies the NEW Link
getKeyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(keyLink)
        status.Text = "Copied key link!"
    elseif toclipboard then
        toclipboard(keyLink)
        status.Text = "Copied key link!"
    else
        status.Text = "Clipboard not supported."
    end
end)

-- Join Discord Button
discordBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(discordLink)
        status.Text = "Discord link copied!"
    elseif toclipboard then
        toclipboard(discordLink)
        status.Text = "Discord link copied!"
    else
        status.Text = "Clipboard not supported."
    end
end)

-- Verify Key Button
verifyBtn.MouseButton1Click:Connect(function()
    if keyBox.Text == Key then
        status.Text = "Correct key!"
        -- Put your real GUI opening code here (safe)
    else
        status.Text = "Wrong key."
    end
end)