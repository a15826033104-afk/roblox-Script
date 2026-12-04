local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local LoadStartTime = tick()
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

for _, gui in ipairs(PlayerGui:GetChildren()) do
    if gui:IsA("ScreenGui") and gui.Name:find("ERHub_") then
        gui:Destroy()
    end
end

local Theme = {
    Bg = Color3.fromRGB(16, 16, 22),
    Panel = Color3.fromRGB(22, 22, 30),
    TabBar = Color3.fromRGB(20, 20, 28),
    Item = Color3.fromRGB(30, 30, 42),
    ItemHover = Color3.fromRGB(40, 40, 56),
    Accent = Color3.fromRGB(110, 110, 255),
    AccentDim = Color3.fromRGB(60, 60, 130),
    Text = Color3.fromRGB(225, 225, 245),
    SubText = Color3.fromRGB(150, 150, 180),
    Stroke = Color3.fromRGB(70, 70, 160),
    Close = Color3.fromRGB(220, 80, 110),
    Open = Color3.fromRGB(70, 160, 110),
}

local UI_ID = tostring(math.floor(tick() * 1000) % 100000000)
local function uid(name) return name .. "_" .. UI_ID end
local AccentObjects = {}
local Locked = false
local function registerAccent(obj, prop) table.insert(AccentObjects, { obj = obj, prop = prop }) end
local function corner(parent, radius)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, radius or 6)
    return c
end
local function stroke(parent, color, thickness)
    local s = Instance.new("UIStroke", parent)
    s.Color = color or Theme.Stroke
    s.Thickness = thickness or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    return s
end
local function tween(obj, time, props, style, dir)
    local info = TweenInfo.new(time or 0.25, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out)
    local t = TweenService:Create(obj, info, props)
    t:Play()
    return t
end

local function getViewportSize()
    if Camera then return Camera.ViewportSize end
    return Vector2.new(1280, 720)
end
local function getDefaultUISize()
    local vp = getViewportSize()
    local w = math.clamp(vp.X * 0.92, 320, 580)
    local h = math.clamp(vp.Y * 0.80, 240, 360)
    return Vector2.new(math.floor(w), math.floor(h))
end
local SavedSize = getDefaultUISize()

local function makeDraggable(handle, frame, onClick)
    local dragging = false
    local dragStart, startPos
    local pressPos, pressTime
    local moved = false
    local function onPressStart(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            pressPos = input.Position
            pressTime = tick()
            moved = false
            if Locked then return end
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end
    local function onPressEnd(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if pressPos and pressTime then
                local delta = input.Position - pressPos
                local dist = math.sqrt(delta.X * delta.X + delta.Y * delta.Y)
                local elapsed = tick() - pressTime
                if dist <= 6 and elapsed <= 0.6 and onClick then onClick() end
            end
            dragging = false
            pressPos = nil
            pressTime = nil
        end
    end
    handle.InputBegan:Connect(onPressStart)
    handle.InputEnded:Connect(onPressEnd)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if pressPos and pressTime and dragging then
                local delta = input.Position - pressPos
                local dist = math.sqrt(delta.X * delta.X + delta.Y * delta.Y)
                local elapsed = tick() - pressTime
                if dist <= 6 and elapsed <= 0.6 and onClick then onClick() end
            end
            dragging = false
            pressPos = nil
            pressTime = nil
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if math.abs(delta.X) > 3 or math.abs(delta.Y) > 3 then moved = true end
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local function makeResizable(handle, frame, minSize, maxSize)
    minSize = minSize or Vector2.new(320, 240)
    maxSize = maxSize or Vector2.new(1200, 800)
    local resizing = false
    local startSize, startInputPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if Locked then return end
            resizing = true
            startInputPos = input.Position
            startSize = frame.AbsoluteSize
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            resizing = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local vp = getViewportSize()
            local dynMaxX = math.max(minSize.X, vp.X - 24)
            local dynMaxY = math.max(minSize.Y, vp.Y - 24)
            local maxX = math.min(maxSize.X, dynMaxX)
            local maxY = math.min(maxSize.Y, dynMaxY)
            local delta = input.Position - startInputPos
            local newWidth = math.clamp(startSize.X + delta.X, minSize.X, maxX)
            local newHeight = math.clamp(startSize.Y + delta.Y, minSize.Y, maxY)
            frame.Size = UDim2.new(0, newWidth, 0, newHeight)
            SavedSize = Vector2.new(newWidth, newHeight)
        end
    end)
end

local function addHover(btn, normal, hover)
    btn.MouseEnter:Connect(function() tween(btn, 0.15, { BackgroundColor3 = hover }) end)
    btn.MouseLeave:Connect(function() tween(btn, 0.15, { BackgroundColor3 = normal }) end)
end

local function playSound(id, volume)
    local s = Instance.new("Sound", SoundService)
    s.SoundId = id
    s.Volume = volume or 0.5
    s:Play()
    task.delay(3, function() s:Destroy() end)
end

local function drawX(parent, size, color, position)
    local holder = Instance.new("Frame", parent)
    holder.Name = uid("XIcon")
    holder.Size = UDim2.new(0, size, 0, size)
    holder.Position = position or UDim2.new(0.5, -size / 2, 0.5, -size / 2)
    holder.BackgroundTransparency = 1
    local a = Instance.new("Frame", holder)
    a.Size = UDim2.new(1, 0, 0, 2)
    a.Position = UDim2.new(0, 0, 0.5, -1)
    a.BackgroundColor3 = color
    a.BorderSizePixel = 0
    a.Rotation = 45
    corner(a, 1)
    local b = Instance.new("Frame", holder)
    b.Size = UDim2.new(1, 0, 0, 2)
    b.Position = UDim2.new(0, 0, 0.5, -1)
    b.BackgroundColor3 = color
    b.BorderSizePixel = 0
    b.Rotation = -45
    corner(b, 1)
    return holder
end

local function drawMin(parent, size, color, position)
    local holder = Instance.new("Frame", parent)
    holder.Name = uid("MinIcon")
    holder.Size = UDim2.new(0, size, 0, size)
    holder.Position = position or UDim2.new(0.5, -size / 2, 0.5, -size / 2)
    holder.BackgroundTransparency = 1
    local bar = Instance.new("Frame", holder)
    bar.Size = UDim2.new(1, -4, 0, 2)
    bar.Position = UDim2.new(0, 2, 0.5, -1)
    bar.BackgroundColor3 = color
    bar.BorderSizePixel = 0
    corner(bar, 1)
    return holder
end

local function drawIcon(parent, name, size, color, position)
    local holder = Instance.new("Frame", parent)
    holder.Name = uid("Icon_" .. name)
    holder.Size = UDim2.new(0, size or 16, 0, size or 16)
    holder.Position = position or UDim2.new(0, 0, 0.5, -(size or 16) / 2)
    holder.BackgroundTransparency = 1
    local s = size or 16
    local c = color or Theme.Accent
    local function bar(x, y, w, h, col, rot)
        local f = Instance.new("Frame", holder)
        f.Size = UDim2.new(0, w, 0, h)
        f.Position = UDim2.new(0, x, 0, y)
        f.BackgroundColor3 = col or c
        f.BorderSizePixel = 0
        if rot then f.Rotation = rot end
        corner(f, math.min(w, h) / 2)
        return f
    end
    if name == "dot" then
        local d = Instance.new("Frame", holder)
        d.Size = UDim2.new(0, s, 0, s)
        d.BackgroundColor3 = c
        d.BorderSizePixel = 0
        corner(d, s / 2)
    elseif name == "home" then
        bar(s / 2 - 1, 2, 2, s - 4, c)
        bar(2, s / 2 - 2, s - 4, 2, c)
    elseif name == "bolt" or name == "zap" then
        local a = bar(s / 2 - 1, 1, 3, s / 2, c)
        a.Rotation = 25
        local b = bar(s / 2 - 2, s / 2 - 1, 3, s / 2, c)
        b.Rotation = 25
    elseif name == "settings" then
        local d = Instance.new("Frame", holder)
        d.Size = UDim2.new(0, s - 6, 0, s - 6)
        d.Position = UDim2.new(0, 3, 0, 3)
        d.BackgroundTransparency = 1
        d.BorderSizePixel = 0
        local ds = Instance.new("UIStroke", d)
        ds.Color = c
        ds.Thickness = 2
        corner(d, (s - 6) / 2)
        local dot = Instance.new("Frame", holder)
        dot.Size = UDim2.new(0, 3, 0, 3)
        dot.Position = UDim2.new(0, s / 2 - 1.5, 0, s / 2 - 1.5)
        dot.BackgroundColor3 = c
        dot.BorderSizePixel = 0
        corner(dot, 2)
    elseif name == "shield" then
        bar(s / 2 - 1, 2, 2, s - 4, c)
        bar(3, s / 2 - 1, s - 6, 2, c)
    elseif name == "check" then
        local a = bar(2, s / 2, s / 2 - 1, 2, c)
        a.Rotation = 45
        local b = bar(s / 2 - 1, s / 2 - 2, s - 3, 2, c)
        b.Rotation = -45
    elseif name == "chevron" then
        local a = bar(s / 2 - 1, s / 2 - 2, 2, s / 2 - 1, c)
        a.Rotation = 45
        local b = bar(s / 2 - 2, s / 2 - 1, 2, s / 2 - 1, c)
        b.Rotation = -45
    elseif name == "arrowRight" then
        bar(3, s / 2 - 1, s - 6, 2, c)
        local a = bar(s - 6, s / 2 - 3, 2, 4, c)
        a.Rotation = 45
        local b = bar(s - 6, s / 2 - 1, 2, 4, c)
        b.Rotation = -45
    elseif name == "palette" then
        bar(2, 2, 4, 4, c)
        bar(s - 6, 2, 4, 4, Color3.fromRGB(255, 100, 100))
        bar(2, s - 6, 4, 4, Color3.fromRGB(100, 255, 100))
    elseif name == "user" or name == "users" then
        local h = Instance.new("Frame", holder)
        h.Size = UDim2.new(0, 6, 0, 6)
        h.Position = UDim2.new(0, s / 2 - 3, 0, 2)
        h.BackgroundColor3 = c
        h.BorderSizePixel = 0
        corner(h, 3)
        bar(3, s - 5, s - 6, 3, c)
    elseif name == "wind" then
        bar(2, 4, s - 6, 2, c)
        bar(4, s / 2, s - 6, 2, c)
        bar(2, s - 6, s - 8, 2, c)
    end
    return holder
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = uid("ERHub")
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999999
ScreenGui.Parent = PlayerGui

local MiniBox = Instance.new("TextButton")
MiniBox.Name = uid("MiniBox")
MiniBox.Size = UDim2.new(0, 60, 0, 60)
MiniBox.Position = UDim2.new(1, -76, 0.5, -30)
MiniBox.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
MiniBox.Text = ""
MiniBox.AutoButtonColor = false
MiniBox.Visible = true
MiniBox.Parent = ScreenGui
corner(MiniBox, 18)
local miniStroke = stroke(MiniBox, Theme.Accent, 1.5)
miniStroke.Transparency = 0.8

local MiniGlow = Instance.new("Frame")
MiniGlow.Name = uid("MiniGlow")
MiniGlow.Size = UDim2.new(1, -6, 1, -6)
MiniGlow.Position = UDim2.new(0, 3, 0, 3)
MiniGlow.BackgroundTransparency = 1
MiniGlow.Parent = MiniBox
corner(MiniGlow, 15)

local miniGlowStroke = Instance.new("UIStroke")
miniGlowStroke.Color = Theme.Accent
miniGlowStroke.Thickness = 4
miniGlowStroke.Transparency = 0.75
miniGlowStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
miniGlowStroke.Parent = MiniGlow
registerAccent(miniGlowStroke, "Color")

local MiniBorder = Instance.new("Frame")
MiniBorder.Name = uid("MiniBorder")
MiniBorder.Size = UDim2.new(1, -12, 1, -12)
MiniBorder.Position = UDim2.new(0, 6, 0, 6)
MiniBorder.BackgroundTransparency = 1
MiniBorder.Parent = MiniBox
corner(MiniBorder, 12)

local miniBorderStroke = Instance.new("UIStroke")
miniBorderStroke.Color = Theme.Accent
miniBorderStroke.Thickness = 2
miniBorderStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
miniBorderStroke.Parent = MiniBorder
registerAccent(miniBorderStroke, "Color")

local MiniER = Instance.new("TextLabel")
MiniER.Size = UDim2.new(1, 0, 0, 22)
MiniER.Position = UDim2.new(0, 0, 0, 14)
MiniER.BackgroundTransparency = 1
MiniER.Text = "ER"
MiniER.TextColor3 = Theme.Accent
MiniER.Font = Enum.Font.GothamBlack
MiniER.TextSize = 20
MiniER.Parent = MiniBox
registerAccent(MiniER, "TextColor3")

local MiniScript = Instance.new("TextLabel")
MiniScript.Size = UDim2.new(1, 0, 0, 9)
MiniScript.Position = UDim2.new(0, 0, 0, 36)
MiniScript.BackgroundTransparency = 1
MiniScript.Text = "S C R I P T"
MiniScript.TextColor3 = Color3.fromRGB(235, 235, 245)
MiniScript.Font = Enum.Font.GothamBold
MiniScript.TextSize = 8
MiniScript.Parent = MiniBox

addHover(MiniBox, Color3.fromRGB(10, 10, 18), Color3.fromRGB(24, 24, 38))

task.spawn(function()
    while MiniBox.Parent do
        tween(miniGlowStroke, 1.4, { Transparency = 0.55 }, Enum.EasingStyle.Sine)
        task.wait(1.4)
        tween(miniGlowStroke, 1.4, { Transparency = 0.8 }, Enum.EasingStyle.Sine)
        task.wait(1.4)
    end
end)

local Main = Instance.new("Frame")
Main.Name = uid("Main")
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.Size = UDim2.new(0, 0, 0, 0)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.BackgroundColor3 = Theme.Bg
Main.Visible = false
Main.ClipsDescendants = true
Main.Parent = ScreenGui
corner(Main, 12)
local mainStroke = stroke(Main, Theme.Accent, 1.5)

local TopBar = Instance.new("Frame")
TopBar.Name = uid("TopBar")
TopBar.Size = UDim2.new(1, 0, 0, 52)
TopBar.BackgroundColor3 = Theme.TabBar
TopBar.Parent = Main
corner(TopBar, 12)

local TitleDot = Instance.new("Frame")
TitleDot.Size = UDim2.new(0, 8, 0, 8)
TitleDot.Position = UDim2.new(0, 20, 0, 12)
TitleDot.BackgroundColor3 = Theme.Accent
TitleDot.Parent = TopBar
corner(TitleDot, 4)
registerAccent(TitleDot, "BackgroundColor3")

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -120, 0, 18)
Title.Position = UDim2.new(0, 40, 0, 8)
Title.BackgroundTransparency = 1
Title.Text = "ER致命猴子"
Title.TextColor3 = Theme.Text
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, -120, 0, 14)
SubTitle.Position = UDim2.new(0, 40, 0, 28)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "By Kela_er"
SubTitle.TextColor3 = Theme.SubText
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextSize = 11
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = TopBar

local BtnRow = Instance.new("Frame")
BtnRow.Name = uid("BtnRow")
BtnRow.Size = UDim2.new(0, 68, 0, 28)
BtnRow.Position = UDim2.new(1, -76, 0, 12)
BtnRow.BackgroundTransparency = 1
BtnRow.Parent = TopBar
local BtnRowLayout = Instance.new("UIListLayout", BtnRow)
BtnRowLayout.FillDirection = Enum.FillDirection.Horizontal
BtnRowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
BtnRowLayout.VerticalAlignment = Enum.VerticalAlignment.Center
BtnRowLayout.Padding = UDim.new(0, 6)
BtnRowLayout.SortOrder = Enum.SortOrder.LayoutOrder

local MinBtn = Instance.new("TextButton")
MinBtn.Name = uid("MinBtn")
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.LayoutOrder = 1
MinBtn.BackgroundColor3 = Theme.Item
MinBtn.Text = ""
MinBtn.AutoButtonColor = false
MinBtn.Parent = BtnRow
corner(MinBtn, 8)
stroke(MinBtn, Theme.Accent, 1.2)
addHover(MinBtn, Theme.Item, Theme.AccentDim)
drawMin(MinBtn, 14, Theme.SubText)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = uid("CloseBtn")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.LayoutOrder = 2
CloseBtn.BackgroundColor3 = Theme.Item
CloseBtn.Text = ""
CloseBtn.AutoButtonColor = false
CloseBtn.Parent = BtnRow
corner(CloseBtn, 8)
stroke(CloseBtn, Theme.Close, 1.2)
addHover(CloseBtn, Theme.Item, Color3.fromRGB(70, 30, 45))
drawX(CloseBtn, 12, Theme.Close)

makeDraggable(TopBar, Main)

local TabBar = Instance.new("ScrollingFrame")
TabBar.Name = uid("TabBar")
TabBar.Size = UDim2.new(0, 148, 1, -62)
TabBar.Position = UDim2.new(0, 8, 0, 58)
TabBar.BackgroundColor3 = Theme.TabBar
TabBar.Parent = Main
TabBar.ScrollBarThickness = 4
TabBar.ScrollBarImageColor3 = Theme.Accent
TabBar.CanvasSize = UDim2.new(0, 0, 0, 0)
TabBar.AutomaticCanvasSize = Enum.AutomaticSize.Y
TabBar.ScrollingDirection = Enum.ScrollingDirection.Y
TabBar.ScrollingEnabled = true
TabBar.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
TabBar.BorderSizePixel = 0
corner(TabBar, 10)
stroke(TabBar, Theme.Stroke, 1)

local TabList = Instance.new("UIListLayout", TabBar)
TabList.Padding = UDim.new(0, 6)
TabList.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabList.SortOrder = Enum.SortOrder.LayoutOrder

local TabPadding = Instance.new("UIPadding", TabBar)
TabPadding.PaddingTop = UDim.new(0, 8)
TabPadding.PaddingBottom = UDim.new(0, 8)

local Content = Instance.new("Frame")
Content.Name = uid("Content")
Content.Size = UDim2.new(1, -172, 1, -62)
Content.Position = UDim2.new(0, 164, 0, 58)
Content.BackgroundColor3 = Theme.Panel
Content.Parent = Main
corner(Content, 10)
stroke(Content, Theme.Stroke, 1)

local ResizeHandle = Instance.new("TextButton")
ResizeHandle.Name = uid("ResizeHandle")
ResizeHandle.Size = UDim2.new(0, 18, 0, 18)
ResizeHandle.Position = UDim2.new(1, -20, 1, -20)
ResizeHandle.BackgroundTransparency = 1
ResizeHandle.Text = ""
ResizeHandle.AutoButtonColor = false
ResizeHandle.ZIndex = 5
ResizeHandle.Parent = Main

local resizeLines = {}
for i = 1, 3 do
    local line = Instance.new("Frame", ResizeHandle)
    line.Size = UDim2.new(0, 2, 0, 3 + i * 2)
    line.Position = UDim2.new(0, 12 - i * 3, 0, 14 - i * 3)
    line.AnchorPoint = Vector2.new(1, 1)
    line.BackgroundColor3 = Theme.SubText
    line.BorderSizePixel = 0
    line.Rotation = 45
    corner(line, 1)
    registerAccent(line, "BackgroundColor3")
    table.insert(resizeLines, line)
end

ResizeHandle.MouseEnter:Connect(function()
    for _, line in ipairs(resizeLines) do
        tween(line, 0.15, { BackgroundColor3 = Theme.Accent })
    end
end)
ResizeHandle.MouseLeave:Connect(function()
    for _, line in ipairs(resizeLines) do
        tween(line, 0.15, { BackgroundColor3 = Theme.SubText })
    end
end)

makeResizable(ResizeHandle, Main, Vector2.new(320, 240), Vector2.new(1200, 800))

local ContentScroll = Instance.new("ScrollingFrame", Content)
ContentScroll.Size = UDim2.new(1, -16, 1, -16)
ContentScroll.Position = UDim2.new(0, 8, 0, 8)
ContentScroll.BackgroundTransparency = 1
ContentScroll.BorderSizePixel = 0
ContentScroll.ScrollBarThickness = 3
ContentScroll.ScrollBarImageColor3 = Theme.Accent
ContentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y

local ContentList = Instance.new("UIListLayout", ContentScroll)
ContentList.Padding = UDim.new(0, 8)
ContentList.SortOrder = Enum.SortOrder.LayoutOrder

local function makeSectionTitle(parent, text, iconName)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, 0, 0, 22)
    row.BackgroundTransparency = 1
    if iconName then
        local icon = drawIcon(row, iconName, 14, Theme.Accent, UDim2.new(0, 0, 0.5, -7))
        for _, f in ipairs(icon:GetChildren()) do
            if f:IsA("Frame") then
                registerAccent(f, "BackgroundColor3")
            elseif f:IsA("UIStroke") then
                registerAccent(f, "Color")
            end
        end
    end
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, iconName and -20 or 0, 1, 0)
    lbl.Position = UDim2.new(0, iconName and 20 or 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Theme.Accent
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    registerAccent(lbl, "TextColor3")
    return row
end

local function makeParagraph(parent, text)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, 0, 0, 46)
    row.BackgroundColor3 = Theme.Item
    corner(row, 8)
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -20, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Theme.SubText
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextWrapped = true
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextYAlignment = Enum.TextYAlignment.Center
    return row
end

local function makeToggle(parent, text, default, callback)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, 0, 0, 34)
    row.BackgroundColor3 = Theme.Item
    corner(row, 8)
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -70, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Theme.Text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local track = Instance.new("Frame", row)
    track.Size = UDim2.new(0, 40, 0, 20)
    track.Position = UDim2.new(1, -50, 0.5, -10)
    track.BackgroundColor3 = default and Theme.Open or Color3.fromRGB(50, 50, 70)
    corner(track, 10)
    local knob = Instance.new("Frame", track)
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = default and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    corner(knob, 8)
    local btn = Instance.new("TextButton", row)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        tween(track, 0.2, { BackgroundColor3 = state and Theme.Open or Color3.fromRGB(50, 50, 70) })
        tween(knob, 0.2, { Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8) })
        if callback then callback(state) end
    end)
    return row
end

local function makeSlider(parent, text, min, max, default, callback)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, 0, 0, 50)
    row.BackgroundColor3 = Theme.Item
    corner(row, 8)
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -20, 0, 20)
    lbl.Position = UDim2.new(0, 12, 0, 6)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. " " .. tostring(default)
    lbl.TextColor3 = Theme.Text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local track = Instance.new("Frame", row)
    track.Size = UDim2.new(1, -24, 0, 6)
    track.Position = UDim2.new(0, 12, 0, 34)
    track.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    corner(track, 3)
    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Theme.Accent
    corner(fill, 3)
    registerAccent(fill, "BackgroundColor3")
    local knob = Instance.new("TextButton", track)
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = UDim2.new((default - min) / (max - min), -7, 0.5, -7)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.Text = ""
    corner(knob, 7)
    local knobStroke = stroke(knob, Theme.Accent, 1.5)
    registerAccent(knobStroke, "Color")
    local dragging = false
    local function update(input)
        local alpha = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + alpha * (max - min) + 0.5)
        knob.Position = UDim2.new(alpha, -7, 0.5, -7)
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        lbl.Text = text .. " " .. tostring(value)
        if callback then callback(value) end
    end
    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            tween(knob, 0.12, { Size = UDim2.new(0, 18, 0, 18) })
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            tween(knob, 0.12, { Size = UDim2.new(0, 14, 0, 14) })
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
    return row
end

local function makeButton(parent, text, iconName, callback)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(1, 0, 0, 34)
    btn.BackgroundColor3 = Theme.Item
    btn.Text = ""
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.AutoButtonColor = false
    corner(btn, 8)
    stroke(btn, Theme.Stroke, 1)
    if iconName then
        drawIcon(btn, iconName, 14, Theme.Accent, UDim2.new(0, 12, 0.5, -7))
    end
    local lbl = Instance.new("TextLabel", btn)
    lbl.Size = UDim2.new(1, -50, 1, 0)
    lbl.Position = UDim2.new(0, iconName and 36 or 14, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Theme.Text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    addHover(btn, Theme.Item, Theme.ItemHover)
    btn.MouseButton1Click:Connect(function()
        tween(btn, 0.1, { BackgroundColor3 = Theme.AccentDim })
        task.delay(0.12, function()
            tween(btn, 0.2, { BackgroundColor3 = Theme.Item })
        end)
        if callback then callback() end
    end)
    return btn
end

local function makeDropdown(parent, text, options, default, callback)
    local wrapper = Instance.new("Frame", parent)
    wrapper.Size = UDim2.new(1, 0, 0, 34)
    wrapper.BackgroundTransparency = 1
    wrapper.ClipsDescendants = false
    local row = Instance.new("Frame", wrapper)
    row.Size = UDim2.new(1, 0, 0, 34)
    row.Position = UDim2.new(0, 0, 0, 0)
    row.BackgroundColor3 = Theme.Item
    row.ZIndex = 2
    corner(row, 8)
    local btn = Instance.new("TextButton", row)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.AutoButtonColor = false
    local lbl = Instance.new("TextLabel", btn)
    lbl.Size = UDim2.new(1, -50, 1, 0)
    lbl.Position = UDim2.new(0, 14, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = default or options[1]
    lbl.TextColor3 = Theme.Text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local arrow = drawIcon(btn, "arrowRight", 12, Theme.SubText, UDim2.new(1, -26, 0.5, -6))
    arrow.Rotation = 90
    local list = Instance.new("Frame", wrapper)
    list.Size = UDim2.new(1, 0, 0, 0)
    list.Position = UDim2.new(0, 0, 0, 38)
    list.BackgroundColor3 = Theme.Panel
    list.Visible = false
    list.ClipsDescendants = true
    list.ZIndex = 1
    corner(list, 8)
    stroke(list, Theme.Stroke, 1)
    local listLayout = Instance.new("UIListLayout", list)
    listLayout.Padding = UDim.new(0, 2)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    local open = false
    local itemHeight = 28
    local padding = 8
    local function closeList()
        open = false
        tween(list, 0.2, { Size = UDim2.new(1, 0, 0, 0) })
        tween(arrow, 0.25, { Rotation = 90 })
        tween(wrapper, 0.25, { Size = UDim2.new(1, 0, 0, 34) })
        task.delay(0.22, function() list.Visible = false end)
    end
    for _, option in ipairs(options) do
        local item = Instance.new("TextButton", list)
        item.Size = UDim2.new(1, -8, 0, 26)
        item.Position = UDim2.new(0, 4, 0, 0)
        item.BackgroundColor3 = Theme.Item
        item.Text = option
        item.TextColor3 = Theme.Text
        item.Font = Enum.Font.Gotham
        item.TextSize = 13
        item.AutoButtonColor = false
        corner(item, 6)
        addHover(item, Theme.Item, Theme.ItemHover)
        item.MouseButton1Click:Connect(function()
            lbl.Text = option
            if open then closeList() end
            if callback then callback(option) end
        end)
    end
    btn.MouseButton1Click:Connect(function()
        open = not open
        if open then
            local listHeight = #options * itemHeight + padding
            list.Visible = true
            list.Size = UDim2.new(1, 0, 0, 0)
            tween(list, 0.25, { Size = UDim2.new(1, 0, 0, listHeight) })
            tween(arrow, 0.25, { Rotation = 270 })
            tween(wrapper, 0.25, { Size = UDim2.new(1, 0, 0, 34 + listHeight + 4) })
        else
            closeList()
        end
    end)
    return wrapper
end

local function makeColorDropdown(parent, text, colors, callback)
    local wrapper = Instance.new("Frame", parent)
    wrapper.Size = UDim2.new(1, 0, 0, 34)
    wrapper.BackgroundTransparency = 1
    wrapper.ClipsDescendants = false
    local row = Instance.new("Frame", wrapper)
    row.Size = UDim2.new(1, 0, 0, 34)
    row.Position = UDim2.new(0, 0, 0, 0)
    row.BackgroundColor3 = Theme.Item
    row.ZIndex = 2
    corner(row, 8)
    local btn = Instance.new("TextButton", row)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.AutoButtonColor = false
    local swatch = Instance.new("Frame", btn)
    swatch.Size = UDim2.new(0, 14, 0, 14)
    swatch.Position = UDim2.new(0, 12, 0.5, -7)
    swatch.BackgroundColor3 = colors[1].color
    corner(swatch, 4)
    stroke(swatch, Color3.fromRGB(255, 255, 255), 1)
    local lbl = Instance.new("TextLabel", btn)
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Position = UDim2.new(0, 36, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = colors[1].name
    lbl.TextColor3 = Theme.Text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local arrow = drawIcon(btn, "arrowRight", 12, Theme.SubText, UDim2.new(1, -26, 0.5, -6))
    arrow.Rotation = 90
    local list = Instance.new("Frame", wrapper)
    list.Size = UDim2.new(1, 0, 0, 0)
    list.Position = UDim2.new(0, 0, 0, 38)
    list.BackgroundColor3 = Theme.Panel
    list.Visible = false
    list.ClipsDescendants = true
    list.ZIndex = 1
    corner(list, 8)
    stroke(list, Theme.Stroke, 1)
    local listLayout = Instance.new("UIListLayout", list)
    listLayout.Padding = UDim.new(0, 2)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    local open = false
    local itemHeight = 28
    local padding = 8
    local function closeList()
        open = false
        tween(list, 0.2, { Size = UDim2.new(1, 0, 0, 0) })
        tween(arrow, 0.25, { Rotation = 90 })
        tween(wrapper, 0.25, { Size = UDim2.new(1, 0, 0, 34) })
        task.delay(0.22, function() list.Visible = false end)
    end
    for _, entry in ipairs(colors) do
        local item = Instance.new("TextButton", list)
        item.Size = UDim2.new(1, -8, 0, 26)
        item.Position = UDim2.new(0, 4, 0, 0)
        item.BackgroundColor3 = Theme.Item
        item.Text = ""
        item.AutoButtonColor = false
        corner(item, 6)
        addHover(item, Theme.Item, Theme.ItemHover)
        local itemSwatch = Instance.new("Frame", item)
        itemSwatch.Size = UDim2.new(0, 12, 0, 12)
        itemSwatch.Position = UDim2.new(0, 8, 0.5, -6)
        itemSwatch.BackgroundColor3 = entry.color
        corner(itemSwatch, 3)
        stroke(itemSwatch, Color3.fromRGB(255, 255, 255), 1)
        if entry.rainbow then
            local grad = Instance.new("UIGradient", itemSwatch)
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 200, 0)),
                ColorSequenceKeypoint.new(0.4, Color3.fromRGB(0, 255, 100)),
                ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 200, 255)),
                ColorSequenceKeypoint.new(0.8, Color3.fromRGB(150, 0, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
            })
        end
        local itemLbl = Instance.new("TextLabel", item)
        itemLbl.Size = UDim2.new(1, -40, 1, 0)
        itemLbl.Position = UDim2.new(0, 30, 0, 0)
        itemLbl.BackgroundTransparency = 1
        itemLbl.Text = entry.name
        itemLbl.TextColor3 = Theme.Text
        itemLbl.Font = Enum.Font.Gotham
        itemLbl.TextSize = 13
        itemLbl.TextXAlignment = Enum.TextXAlignment.Left
        item.MouseButton1Click:Connect(function()
            lbl.Text = entry.name
            if entry.rainbow then
                swatch.BackgroundColor3 = Color3.fromRGB(180, 180, 180)
            else
                swatch.BackgroundColor3 = entry.color
            end
            if open then closeList() end
            if callback then callback(entry) end
        end)
    end
    btn.MouseButton1Click:Connect(function()
        open = not open
        if open then
            local listHeight = #colors * itemHeight + padding
            list.Visible = true
            list.Size = UDim2.new(1, 0, 0, 0)
            tween(list, 0.25, { Size = UDim2.new(1, 0, 0, listHeight) })
            tween(arrow, 0.25, { Rotation = 270 })
            tween(wrapper, 0.25, { Size = UDim2.new(1, 0, 0, 34 + listHeight + 4) })
        else
            closeList()
        end
    end)
    return wrapper
end

local NotifyHolder = Instance.new("Frame", ScreenGui)
NotifyHolder.Name = uid("NotifyHolder")
NotifyHolder.AnchorPoint = Vector2.new(1, 0)
NotifyHolder.Position = UDim2.new(1, -16, 0, 16)
NotifyHolder.Size = UDim2.new(0, 250, 0, 0)
NotifyHolder.BackgroundTransparency = 1
NotifyHolder.ZIndex = 10

local NotifyLayout = Instance.new("UIListLayout", NotifyHolder)
NotifyLayout.SortOrder = Enum.SortOrder.LayoutOrder
NotifyLayout.Padding = UDim.new(0, 8)
NotifyLayout.VerticalAlignment = Enum.VerticalAlignment.Top

local function notify(title, content, duration)
    local note = Instance.new("Frame", NotifyHolder)
    note.Name = uid("Notify")
    note.Size = UDim2.new(1, 0, 0, 68)
    note.BackgroundColor3 = Theme.Panel
    note.ZIndex = 10
    note.LayoutOrder = -math.floor(tick() * 1000)
    corner(note, 10)
    local noteStroke = stroke(note, Theme.Accent, 1.5)
    local accentBar = Instance.new("Frame", note)
    accentBar.Size = UDim2.new(0, 3, 1, -16)
    accentBar.Position = UDim2.new(0, 8, 0, 8)
    accentBar.BackgroundColor3 = Theme.Accent
    corner(accentBar, 2)
    local t = Instance.new("TextLabel", note)
    t.Size = UDim2.new(1, -60, 0, 22)
    t.Position = UDim2.new(0, 20, 0, 8)
    t.BackgroundTransparency = 1
    t.Text = title
    t.TextColor3 = Theme.Text
    t.Font = Enum.Font.GothamBold
    t.TextSize = 14
    t.TextXAlignment = Enum.TextXAlignment.Left
    local c = Instance.new("TextLabel", note)
    c.Size = UDim2.new(1, -30, 0, 28)
    c.Position = UDim2.new(0, 20, 0, 30)
    c.BackgroundTransparency = 1
    c.Text = content
    c.TextColor3 = Theme.SubText
    c.Font = Enum.Font.Gotham
    c.TextSize = 12
    c.TextXAlignment = Enum.TextXAlignment.Left
    c.TextWrapped = true
    local closeNote = Instance.new("TextButton", note)
    closeNote.Size = UDim2.new(0, 22, 0, 22)
    closeNote.Position = UDim2.new(1, -30, 0, 8)
    closeNote.BackgroundColor3 = Theme.Item
    closeNote.Text = ""
    closeNote.AutoButtonColor = false
    corner(closeNote, 5)
    local closeNoteStroke = stroke(closeNote, Theme.Close, 1)
    addHover(closeNote, Theme.Item, Color3.fromRGB(60, 30, 40))
    drawX(closeNote, 10, Theme.Close)
    note.Position = UDim2.new(1, 280, 0, 0)
    note.BackgroundTransparency = 1
    accentBar.BackgroundTransparency = 1
    tween(note, 0.4, { Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0, }, Enum.EasingStyle.Back)
    tween(accentBar, 0.4, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quart)
    local closed = false
    local function closeNoteNow()
        if closed then return end
        closed = true
        tween(noteStroke, 0.25, { Transparency = 1 })
        tween(accentBar, 0.25, { BackgroundTransparency = 1 })
        tween(t, 0.22, { TextTransparency = 1 })
        tween(c, 0.22, { TextTransparency = 1 })
        tween(closeNote, 0.22, { BackgroundTransparency = 1 })
        tween(closeNoteStroke, 0.22, { Transparency = 1 })
        for _, f in ipairs(closeNote:GetChildren()) do
            if f:IsA("Frame") then
                tween(f, 0.22, { BackgroundTransparency = 1 })
            end
        end
        local out = tween(note, 0.3, { Position = UDim2.new(1, 280, 0, 0), BackgroundTransparency = 1, }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        out.Completed:Connect(function() note:Destroy() end)
    end
    closeNote.MouseButton1Click:Connect(closeNoteNow)
    task.delay(duration or 3, closeNoteNow)
    return note
end

local Tabs = {}
local ActiveTab = nil
local function createTab(name, iconName)
    local btn = Instance.new("TextButton", TabBar)
    btn.Size = UDim2.new(0.9, 0, 0, 34)
    btn.BackgroundColor3 = Theme.Item
    btn.Text = ""
    btn.AutoButtonColor = false
    corner(btn, 8)
    local highlight = Instance.new("Frame", btn)
    highlight.Name = uid("Highlight")
    highlight.Size = UDim2.new(0, 3, 0.6, 0)
    highlight.Position = UDim2.new(0, 0, 0.5, 0)
    highlight.AnchorPoint = Vector2.new(0, 0.5)
    highlight.BackgroundColor3 = Theme.Accent
    highlight.Visible = false
    corner(highlight, 2)
    registerAccent(highlight, "BackgroundColor3")
    if iconName then
        local icon = drawIcon(btn, iconName, 14, Theme.Accent, UDim2.new(0, 12, 0.5, -7))
        for _, f in ipairs(icon:GetChildren()) do
            if f:IsA("Frame") then
                registerAccent(f, "BackgroundColor3")
            elseif f:IsA("UIStroke") then
                registerAccent(f, "Color")
            end
        end
    end
    local lbl = Instance.new("TextLabel", btn)
    lbl.Size = UDim2.new(1, -40, 1, 0)
    lbl.Position = UDim2.new(0, 36, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Theme.SubText
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local page = Instance.new("Frame", ContentScroll)
    page.Size = UDim2.new(1, 0, 0, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.AutomaticSize = Enum.AutomaticSize.Y
    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    local tab = { Button = btn, Page = page, Label = lbl, Highlight = highlight, Name = name }
    local function activate()
        ActiveTab = tab
        for _, other in pairs(Tabs) do
            tween(other.Button, 0.2, { BackgroundColor3 = Theme.Item })
            tween(other.Label, 0.2, { TextColor3 = Theme.SubText })
            other.Page.Visible = false
            other.Highlight.Visible = false
        end
        tween(btn, 0.2, { BackgroundColor3 = Theme.AccentDim })
        tween(lbl, 0.2, { TextColor3 = Theme.Text })
        highlight.Visible = true
        page.Visible = true
    end
    tab.Activate = activate
    btn.MouseEnter:Connect(function()
        if ActiveTab ~= tab then
            tween(btn, 0.15, { BackgroundColor3 = Theme.ItemHover })
        end
    end)
    btn.MouseLeave:Connect(function()
        if ActiveTab ~= tab then
            tween(btn, 0.15, { BackgroundColor3 = Theme.Item })
        end
    end)
    btn.MouseButton1Click:Connect(activate)
    Tabs[name] = tab
    return tab
end

local function applyAccent(color)
    Theme.Accent = color
    Theme.AccentDim = Color3.new(color.R * 0.55, color.G * 0.55, color.B * 0.55)
    Theme.Stroke = Color3.new(color.R * 0.65, color.G * 0.65, color.B * 0.65)
    for _, entry in ipairs(AccentObjects) do
        if entry.obj and entry.obj.Parent then
            tween(entry.obj, 0.25, { [entry.prop] = color })
        end
    end
    tween(mainStroke, 0.25, { Color = color })
    tween(miniStroke, 0.25, { Color = color })
end

-- 从业务区搬回来：只操作 Theme / AccentObjects，属于 UI 层
local rainbowActive = false
local rainbowConnection = nil
local function setRainbow(state)
    rainbowActive = state
    if rainbowConnection then
        rainbowConnection:Disconnect()
        rainbowConnection = nil
    end
    if state then
        local hue = 0
        rainbowConnection = RunService.Heartbeat:Connect(function(dt)
            hue = (hue + dt * 0.15) % 1
            local c = Color3.fromHSV(hue, 0.7, 1)
            Theme.Accent = c
            Theme.AccentDim = Color3.new(c.R * 0.55, c.G * 0.55, c.B * 0.55)
            Theme.Stroke = Color3.new(c.R * 0.65, c.G * 0.65, c.B * 0.65)
            for _, entry in ipairs(AccentObjects) do
                if entry.obj and entry.obj.Parent then
                    entry.obj[entry.prop] = c
                end
            end
            mainStroke.Color = c
            miniStroke.Color = c
        end)
    end
end

--==================== 窗口开关（原文末尾）====================
local function openMain()
    MiniBox.Visible = false
    Main.Visible = true
    Main.Size = UDim2.new(0, 0, 0, 0)
    Main.BackgroundTransparency = 1
    local target = SavedSize
    tween(Main, 0.45, {
        Size = UDim2.new(0, target.X, 0, target.Y),
        BackgroundTransparency = 0,
    }, Enum.EasingStyle.Back)
end

local function minimizeMain()
    local out = tween(Main, 0.3, {
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
    }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    out.Completed:Connect(function()
        Main.Visible = false
        MiniBox.Visible = true
        MiniBox.Size = UDim2.new(0, 0, 0, 0)
        tween(MiniBox, 0.35, { Size = UDim2.new(0, 60, 0, 60) }, Enum.EasingStyle.Back)
    end)
end

local function closeUI()
    playSound("rbxassetid://6042053626", 0.5)
    task.delay(0.3, function()
        local out = tween(Main, 0.3, {
            Size = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1,
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        out.Completed:Connect(function()
            ScreenGui:Destroy()
        end)
    end)
end

local function handleMiniBoxClick()
    if not Main.Visible then openMain() end
end

makeDraggable(MiniBox, MiniBox, handleMiniBoxClick)
MinBtn.MouseButton1Click:Connect(minimizeMain)
CloseBtn.MouseButton1Click:Connect(closeUI)

MiniBox.Visible = true
Main.Visible = false

--==================== 导出层 ====================
_G.ERUI = {
    -- 主题与外观
    Theme = Theme,
    ApplyAccent = applyAccent,
    SetRainbow = setRainbow,
    -- 窗口
    Open = openMain,
    Minimize = minimizeMain,
    Close = closeUI,
    SetTitle = function(text, sub)
        Title.Text = text
        if sub then SubTitle.Text = sub end
    end,
    SetDefaultSize = function(w, h) SavedSize = Vector2.new(w, h) end,
    GetSize = function() return SavedSize end,
    -- 锁定拖拽 / 缩放
    SetLocked = function(v)
        Locked = v
        return Locked
    end,
    IsLocked = function() return Locked end,
    -- 标签页
    CreateTab = createTab,
    SelectTab = function(tab)
        if tab and tab.Activate then tab.Activate() end
    end,
    GetTabs = function() return Tabs end,
    GetActiveTab = function() return ActiveTab end,
    -- 控件
    SectionTitle = makeSectionTitle,
    Paragraph = makeParagraph,
    Toggle = makeToggle,
    Slider = makeSlider,
    Button = makeButton,
    Dropdown = makeDropdown,
    ColorDropdown = makeColorDropdown,
    -- 通知
    Notify = notify,
}

task.spawn(function()
    playSound("rbxassetid://6042053626", 0.4)
    local loadTime = math.floor((tick() - LoadStartTime) * 1000)
    notify("ER UI", "UI 层已加载，用时 " .. loadTime .. " ms，点击右侧 ER 打开", 4)
end)

print("[ERUI] 已加载。ERUI.CreateTab(name, icon) 开始建界面。")
