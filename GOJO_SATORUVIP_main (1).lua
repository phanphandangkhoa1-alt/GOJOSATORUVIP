-- GOJO SATORUVIP 👑
-- TikTok: @jujutsukaisenvnedit
-- Main.lua - giao dien mau cho Roblox executor.
-- Luu y: Cac nut farm ben duoi la cong tac giao dien; can viet logic game rieng.
-- He thong GET KEY can API xac thuc phia may chu; trang web hien tai chi duoc gan lam lien ket.

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")

local KEY_PAGE = "https://sixth-tracker-o9byj.ship.place/"
local EXPECTED_KEY = "ADMINVIP" -- Doi thanh co che xac thuc API khi website co API that.

local player = Players.LocalPlayer
local parent = (gethui and gethui()) or CoreGui

pcall(function()
    local old = parent:FindFirstChild("GOJO_SATORUVIP")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "GOJO_SATORUVIP"
gui.ResetOnSpawn = false
gui.Parent = parent

local function make(className, props, parentObject)
    local obj = Instance.new(className)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parentObject
    return obj
end

local main = make("Frame", {
    Size = UDim2.fromOffset(340, 420),
    Position = UDim2.new(0.5, -170, 0.5, -210),
    BackgroundColor3 = Color3.fromRGB(13, 18, 43),
    BorderSizePixel = 0
}, gui)
make("UICorner", {CornerRadius = UDim.new(0, 12)}, main)
make("UIStroke", {Color = Color3.fromRGB(75, 145, 255), Thickness = 1.5}, main)

local title = make("TextLabel", {
    Size = UDim2.new(1, -20, 0, 38),
    Position = UDim2.fromOffset(10, 8),
    BackgroundTransparency = 1,
    Text = "GOJO SATORUVIP 👑",
    TextColor3 = Color3.fromRGB(115, 195, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 21
}, main)

make("TextLabel", {
    Size = UDim2.new(1, -20, 0, 22),
    Position = UDim2.fromOffset(10, 43),
    BackgroundTransparency = 1,
    Text = "TikTok: @jujutsukaisenvnedit",
    TextColor3 = Color3.fromRGB(220, 230, 255),
    Font = Enum.Font.Gotham,
    TextSize = 12
}, main)

local keyBox = make("TextBox", {
    Size = UDim2.new(1, -30, 0, 34),
    Position = UDim2.fromOffset(15, 76),
    BackgroundColor3 = Color3.fromRGB(27, 37, 75),
    TextColor3 = Color3.new(1, 1, 1),
    PlaceholderText = "Nhap key nhan tu GET KEY...",
    PlaceholderColor3 = Color3.fromRGB(160, 170, 200),
    Text = "",
    Font = Enum.Font.Gotham,
    TextSize = 13,
    ClearTextOnFocus = false
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, keyBox)

local status = make("TextLabel", {
    Size = UDim2.new(1, -30, 0, 22),
    Position = UDim2.fromOffset(15, 113),
    BackgroundTransparency = 1,
    Text = "Hay lay key tren trang GET KEY.",
    TextColor3 = Color3.fromRGB(255, 220, 130),
    Font = Enum.Font.Gotham,
    TextSize = 11
}, main)

local getButton = make("TextButton", {
    Size = UDim2.new(0.47, 0, 0, 34),
    Position = UDim2.fromOffset(15, 140),
    BackgroundColor3 = Color3.fromRGB(42, 92, 180),
    Text = "GET KEY",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    TextSize = 13
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, getButton)

local checkButton = make("TextButton", {
    Size = UDim2.new(0.47, 0, 0, 34),
    Position = UDim2.new(0.53, 0, 0, 140),
    BackgroundColor3 = Color3.fromRGB(35, 130, 105),
    Text = "CHECK KEY",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    TextSize = 13
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, checkButton)

local featureFrame = make("Frame", {
    Size = UDim2.new(1, -30, 0, 205),
    Position = UDim2.fromOffset(15, 185),
    BackgroundTransparency = 1,
    Visible = false
}, main)

local featureTitle = make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    BackgroundTransparency = 1,
    Text = "MAIN FEATURES",
    TextColor3 = Color3.fromRGB(115, 195, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 14
}, featureFrame)

local featureNames = {
    "Auto Farm Level",
    "Auto Nhiem Vu An",
    "Auto Katakuri V1",
    "Auto Katakuri V2",
    "Auto Farm Boss",
    "Auto Qua Giang Sinh",
    "Auto Stats",
    "Auto Buy Items",
    "Settings"
}

local y = 29
for _, featureName in ipairs(featureNames) do
    local enabled = false
    local button = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 19),
        Position = UDim2.fromOffset(0, y),
        BackgroundColor3 = Color3.fromRGB(28, 43, 78),
        TextColor3 = Color3.new(1, 1, 1),
        Font = Enum.Font.Gotham,
        TextSize = 11,
        Text = featureName .. "  [OFF]"
    }, featureFrame)
    make("UICorner", {CornerRadius = UDim.new(0, 5)}, button)
    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = featureName .. (enabled and "  [ON]" or "  [OFF]")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(25, 115, 95)
            or Color3.fromRGB(28, 43, 78)
        status.Text = featureName .. (enabled and ": da bat cong tac giao dien" or ": da tat")
    end)
    y = y + 21
end

getButton.MouseButton1Click:Connect(function()
    status.Text = "Dang mo trang GET KEY..."
    pcall(function()
        GuiService:OpenBrowserWindow(KEY_PAGE)
    end)
    if setclipboard then
        pcall(setclipboard, KEY_PAGE)
        status.Text = "Da copy link GET KEY."
    else
        status.Text = "Neu khong mo duoc, hay copy link trong ghi chu."
    end
end)

checkButton.MouseButton1Click:Connect(function()
    if keyBox.Text == EXPECTED_KEY then
        status.Text = "Key mau hop le. Mo menu giao dien."
        status.TextColor3 = Color3.fromRGB(120, 255, 180)
        featureFrame.Visible = true
        keyBox.Visible = false
        getButton.Visible = false
        checkButton.Visible = false
    else
        status.Text = "Key khong dung. Hay lay key tren trang."
        status.TextColor3 = Color3.fromRGB(255, 120, 120)
    end
end)
