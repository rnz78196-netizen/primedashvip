
-- SYBER SCRIPTS | PRIME DASH
-- PREMIUM COMPACT | DELTA EXECUTOR

local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local LINK = "https://www.roblox.com/users/8973239177/profile"

local RED = Color3.fromRGB(255,25,55)
local DARK = Color3.fromRGB(10,10,14)
local PANEL = Color3.fromRGB(23,23,30)
local WHITE = Color3.fromRGB(255,255,255)
local GRAY = Color3.fromRGB(160,160,170)

local parent = (gethui and gethui()) or game:GetService("CoreGui")

local old = parent:FindFirstChild("SYBER_SCRIPTS")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "SYBER_SCRIPTS"
gui.ResetOnSpawn = false
gui.Parent = parent

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(285,350)
main.Position = UDim2.new(.5,-142,.5,-175)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner",main).CornerRadius = UDim.new(0,13)

local stroke = Instance.new("UIStroke",main)
stroke.Color = RED
stroke.Thickness = 2

local function corner(obj,r)
    Instance.new("UICorner",obj).CornerRadius = UDim.new(0,r)
end

local function label(parentObj,txt,pos,size,color,font,textSize)
    local obj = Instance.new("TextLabel")
    obj.Size = size
    obj.Position = pos
    obj.BackgroundTransparency = 1
    obj.Text = txt
    obj.TextColor3 = color or WHITE
    obj.Font = font or Enum.Font.Gotham
    obj.TextSize = textSize or 11
    obj.TextWrapped = true
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.TextYAlignment = Enum.TextYAlignment.Center
    obj.Parent = parentObj
    return obj
end

-- HEADER

local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,57)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main
corner(header,13)

label(header,"SYBER SCRIPTS",
    UDim2.fromOffset(10,5),
    UDim2.new(1,-45,0,27),
    RED,Enum.Font.GothamBlack,19)

label(header,"PRIME DASH PREMIUM",
    UDim2.fromOffset(12,32),
    UDim2.new(1,-45,0,17),
    GRAY,Enum.Font.GothamBold,9)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(25,25)
close.Position = UDim2.new(1,-32,0,10)
close.BackgroundColor3 = RED
close.Text = "X"
close.TextColor3 = WHITE
close.Font = Enum.Font.GothamBold
close.TextSize = 12
close.Parent = header
corner(close,6)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- ARRASTAR

local dragging = false
local dragStart,startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position-dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- MENSAGEM DESTACADA

local banner = Instance.new("Frame")
banner.Size = UDim2.new(1,-16,0,43)
banner.Position = UDim2.fromOffset(8,65)
banner.BackgroundColor3 = RED
banner.Parent = main
corner(banner,8)

local bannerText = label(banner,
    "COPIE O LINK E SIGA O TUTORIAL PARA LIBERAR O ACESSO",
    UDim2.fromOffset(7,3),
    UDim2.new(1,-14,1,-6),
    WHITE,Enum.Font.GothamBlack,10)

bannerText.TextXAlignment = Enum.TextXAlignment.Center

-- ABAS

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1,-16,0,29)
tabBar.Position = UDim2.fromOffset(8,116)
tabBar.BackgroundColor3 = PANEL
tabBar.Parent = main
corner(tabBar,6)

local content = Instance.new("Frame")
content.Size = UDim2.new(1,-16,0,190)
content.Position = UDim2.fromOffset(8,153)
content.BackgroundTransparency = 1
content.Parent = main

local pages = {}

local function page(name)
    local p = Instance.new("Frame")
    p.Size = UDim2.fromScale(1,1)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = content
    pages[name] = p
    return p
end

local home = page("INÍCIO")
local tutorial = page("TUTORIAL")

-- INÍCIO

label(home,"BEM-VINDO!",
    UDim2.fromOffset(4,12),
    UDim2.new(1,-8,0,30),
    RED,Enum.Font.GothamBlack,17)

label(home,
    "Você está usando a versão PRIME DASH da SYBER SCRIPTS.",
    UDim2.fromOffset(4,48),
    UDim2.new(1,-8,0,50),
    WHITE,Enum.Font.Gotham,12)

-- TUTORIAL

label(tutorial,"COMO LIBERAR",
    UDim2.fromOffset(3,0),
    UDim2.new(1,-6,0,23),
    RED,Enum.Font.GothamBlack,14)

local steps = {
    "01 - Copie o link do perfil.",
    "02 - Abra o link no Roblox.",
    "03 - Clique nos tres pontinhos (...).",
    "04 - Selecione a opcao SEGUIR.",
    "05 - Volte ao painel."
}

for i,v in ipairs(steps) do
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1,0,0,26)
    card.Position = UDim2.fromOffset(0,25+(i-1)*28)
    card.BackgroundColor3 = PANEL
    card.Parent = tutorial
    corner(card,6)

    label(card,v,
        UDim2.fromOffset(8,2),
        UDim2.new(1,-16,1,-4),
        WHITE,Enum.Font.GothamMedium,9)
end

-- EXPLICACAO

local explanation = Instance.new("Frame")
explanation.Size = UDim2.new(1,0,0,38)
explanation.Position = UDim2.fromOffset(0,169)
explanation.BackgroundColor3 = PANEL
explanation.Parent = tutorial
corner(explanation,6)

local exp = label(explanation,
    "Depois de abrir o perfil, clique nos tres pontinhos e selecione SEGUIR para acompanhar a SYBER SCRIPTS.",
    UDim2.fromOffset(7,2),
    UDim2.new(1,-14,1,-4),
    GRAY,Enum.Font.Gotham,9)

exp.TextXAlignment = Enum.TextXAlignment.Center

-- BOTAO COPIAR

local copy = Instance.new("TextButton")
copy.Size = UDim2.new(1,-16,0,37)
copy.Position = UDim2.fromOffset(8,307)
copy.BackgroundColor3 = RED
copy.Text = "COPIAR LINK"
copy.TextColor3 = WHITE
copy.Font = Enum.Font.GothamBlack
copy.TextSize = 12
copy.Parent = main
corner(copy,8)

copy.MouseButton1Click:Connect(function()
    if typeof(setclipboard) == "function" then
        local ok = pcall(setclipboard,LINK)
        copy.Text = ok and "LINK COPIADO!" or "COPIE MANUALMENTE"
    else
        copy.Text = LINK
    end

    task.delay(2,function()
        if copy.Parent then
            copy.Text = "COPIAR LINK"
        end
    end)
end)

-- NAVEGACAO

local names = {"INÍCIO","TUTORIAL"}

for i,name in ipairs(names) do
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(.5,-4,1,-4)
    tab.Position = UDim2.new((i-1)*.5,3,0,2)
    tab.BackgroundColor3 = i == 1 and RED or PANEL
    tab.Text = name
    tab.TextColor3 = WHITE
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 10
    tab.Parent = tabBar
    corner(tab,5)

    tab.MouseButton1Click:Connect(function()
        for pageName,p in pairs(pages) do
            p.Visible = pageName == name
        end

        for _,other in ipairs(tabBar:GetChildren()) do
            if other:IsA("TextButton") then
                TweenService:Create(other,
                    TweenInfo.new(.2),
                    {BackgroundColor3 = other == tab and RED or PANEL}
                ):Play()
            end
        end
    end)
end

pages["INÍCIO"].Visible = true

-- ANIMAÇÃO

local original = main.Size
main.Size = UDim2.fromOffset(0,0)

TweenService:Create(main,
    TweenInfo.new(.35,Enum.EasingStyle.Back),
    {Size=original}
):Play()

print("SYBER SCRIPTS PRIME DASH CARREGADO!")
