-- =========================================================
-- NATSUKI HUB - COMPLETO (ESP NO PEITO CORRIGIDO)
-- =========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local HttpService = game:GetService("HttpService")

local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera

local GEMINI_API_KEY = ""
local API_URL = "https://natsuki-keys.onrender.com/validar"
local LINK_KEY = "https://lootdest.org/s?InZ5UrCN"

local ID_FUNDO = "rbxassetid://7010820192"
local ID_NATSUKI_1 = "rbxassetid://6715372059"
local ID_NATSUKI_2 = "rbxassetid://1493633048"

local Cores = {
    {Nome = "Verde", Cor = Color3.fromRGB(0, 255, 100)},
    {Nome = "Ciano", Cor = Color3.fromRGB(0, 220, 255)},
    {Nome = "Vermelho", Cor = Color3.fromRGB(255, 50, 50)},
    {Nome = "Roxo", Cor = Color3.fromRGB(180, 50, 255)},
    {Nome = "Branco", Cor = Color3.fromRGB(255, 255, 255)}
}
local iF, iE = 1, 1
local Ativo = true

local Config = {
    Aimbot = false, OnePress = false, FOV = 400, FovAtivo = false,
    MostrarBolinha = false, Smoothness = 1,
    ESP = false, ESP_Box = false, ESP_Name = false, ESP_Health = false,
    ESP_Dist = false, ESP_Linhas = false,
    TeamCheck = false, WallCheck = false, KillCheck = false,
    MusicaTocando = false, AntiAFK = true
}

-- =========================================================
-- INTERFACE
-- =========================================================
local SG = Instance.new("ScreenGui")
SG.Name = "NatsukiHub"
SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() SG.Parent = CoreGui end)
if not SG.Parent then SG.Parent = LP:WaitForChild("PlayerGui") end

-- CÍRCULO DO FOV
local Circulo = Instance.new("Frame", SG)
Circulo.AnchorPoint = Vector2.new(0.5, 0.5)
Circulo.Position = UDim2.new(0.5, 0, 0.46, 0)
Circulo.Size = UDim2.new(0, Config.FOV * 2, 0, Config.FOV * 2)
Circulo.BackgroundTransparency = 1
Circulo.BorderSizePixel = 0
Circulo.Visible = Config.FovAtivo
local CS = Instance.new("UIStroke", Circulo)
CS.Color, CS.Thickness, CS.Transparency = Cores[iF].Cor, 2, 0.1
Instance.new("UICorner", Circulo).CornerRadius = UDim.new(1, 0)

-- TELA DE KEY
local KeyGui = Instance.new("Frame", SG)
KeyGui.Size = UDim2.new(0, 460, 0, 280)
KeyGui.Position = UDim2.new(0.5, -230, 0.5, -140)
KeyGui.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
KeyGui.BorderSizePixel = 0
KeyGui.Active = true
KeyGui.Draggable = true
KeyGui.ClipsDescendants = true
Instance.new("UICorner", KeyGui).CornerRadius = UDim.new(0, 10)

local KeyFundo = Instance.new("ImageLabel", KeyGui)
KeyFundo.Size = UDim2.new(1, 0, 1, 0)
KeyFundo.BackgroundTransparency = 1
KeyFundo.Image = ID_FUNDO
KeyFundo.ScaleType = Enum.ScaleType.Crop
KeyFundo.ZIndex = 0

local KeyEscuro = Instance.new("Frame", KeyGui)
KeyEscuro.Size = UDim2.new(1, 0, 1, 0)
KeyEscuro.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
KeyEscuro.BackgroundTransparency = 0.65
KeyEscuro.BorderSizePixel = 0
KeyEscuro.ZIndex = 1
Instance.new("UICorner", KeyEscuro).CornerRadius = UDim.new(0, 10)

local KeyTitle = Instance.new("TextLabel", KeyGui)
KeyTitle.Size = UDim2.new(1, -20, 0, 40)
KeyTitle.Position = UDim2.new(0, 10, 0, 10)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "Natsuki Hub - Key"
KeyTitle.TextColor3 = Color3.new(1, 1, 1)
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 22
KeyTitle.TextXAlignment = Enum.TextXAlignment.Left
KeyTitle.ZIndex = 3

local KeySub = Instance.new("TextLabel", KeyGui)
KeySub.Size = UDim2.new(1, -20, 0, 20)
KeySub.Position = UDim2.new(0, 10, 0, 52)
KeySub.BackgroundTransparency = 1
KeySub.Text = "Pegue sua key (vale 24h) e cole abaixo"
KeySub.TextColor3 = Color3.fromRGB(220, 220, 220)
KeySub.Font = Enum.Font.Gotham
KeySub.TextSize = 13
KeySub.TextXAlignment = Enum.TextXAlignment.Left
KeySub.ZIndex = 3

local KeyInput = Instance.new("TextBox", KeyGui)
KeyInput.Size = UDim2.new(1, -40, 0, 40)
KeyInput.Position = UDim2.new(0, 20, 0, 86)
KeyInput.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
KeyInput.BackgroundTransparency = 0.2
KeyInput.TextColor3 = Color3.new(1, 1, 1)
KeyInput.PlaceholderText = "Digite sua Key..."
KeyInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
KeyInput.Text = ""
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 14
KeyInput.ZIndex = 4
Instance.new("UICorner", KeyInput).CornerRadius = UDim.new(0, 6)

local KeyBtn = Instance.new("TextButton", KeyGui)
KeyBtn.Size = UDim2.new(0, 200, 0, 40)
KeyBtn.Position = UDim2.new(0, 20, 0, 140)
KeyBtn.BackgroundColor3 = Color3.fromRGB(45, 140, 65)
KeyBtn.BackgroundTransparency = 0.2
KeyBtn.TextColor3 = Color3.new(1, 1, 1)
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = 14
KeyBtn.Text = "Verificar Key"
KeyBtn.ZIndex = 4
Instance.new("UICorner", KeyBtn).CornerRadius = UDim.new(0, 6)

local LinkBtn = Instance.new("TextButton", KeyGui)
LinkBtn.Size = UDim2.new(0, 200, 0, 40)
LinkBtn.Position = UDim2.new(0, 240, 0, 140)
LinkBtn.BackgroundColor3 = Color3.fromRGB(50, 100, 180)
LinkBtn.BackgroundTransparency = 0.2
LinkBtn.TextColor3 = Color3.new(1, 1, 1)
LinkBtn.Font = Enum.Font.GothamBold
LinkBtn.TextSize = 14
LinkBtn.Text = "Pegar Key"
LinkBtn.ZIndex = 4
Instance.new("UICorner", LinkBtn).CornerRadius = UDim.new(0, 6)

local KeyStatus = Instance.new("TextLabel", KeyGui)
KeyStatus.Size = UDim2.new(1, -20, 0, 30)
KeyStatus.Position = UDim2.new(0, 10, 1, -40)
KeyStatus.BackgroundTransparency = 1
KeyStatus.Text = ""
KeyStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
KeyStatus.Font = Enum.Font.Gotham
KeyStatus.TextSize = 13
KeyStatus.ZIndex = 3

LinkBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(LINK_KEY) end)
    KeyStatus.Text = "Link copiado! Cole no navegador."
    KeyStatus.TextColor3 = Color3.fromRGB(80, 200, 255)
end)

-- MENU
local Main = Instance.new("Frame", SG)
Main.Size = UDim2.new(0, 560, 0, 420)
Main.Position = UDim2.new(0.5, -280, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Main.BorderSizePixel = 0
Main.Active, Main.Draggable, Main.ClipsDescendants = true, true, true
Main.Visible = false
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Fundo = Instance.new("ImageLabel", Main)
Fundo.Size = UDim2.new(1, 0, 1, 0)
Fundo.BackgroundTransparency = 1
Fundo.Image = ID_FUNDO
Fundo.ScaleType = Enum.ScaleType.Crop
Fundo.ZIndex = 0

local Escuro = Instance.new("Frame", Main)
Escuro.Size = UDim2.new(1, 0, 1, 0)
Escuro.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Escuro.BackgroundTransparency = 0.75
Escuro.BorderSizePixel = 0
Escuro.ZIndex = 1
Instance.new("UICorner", Escuro).CornerRadius = UDim.new(0, 10)

local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1, 0, 0, 32)
TopBar.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
TopBar.BackgroundTransparency = 0.2
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 2

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -90, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Natsuki"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 3

local BMin = Instance.new("TextButton", TopBar)
BMin.Size, BMin.Position = UDim2.new(0, 28, 0, 28), UDim2.new(1, -64, 0, 2)
BMin.BackgroundColor3, BMin.TextColor3 = Color3.fromRGB(50, 120, 200), Color3.new(1, 1, 1)
BMin.Text, BMin.Font, BMin.TextSize = "—", Enum.Font.GothamBold, 16
BMin.AutoButtonColor = false
BMin.ZIndex = 4
Instance.new("UICorner", BMin).CornerRadius = UDim.new(1, 0)

local BX = Instance.new("TextButton", TopBar)
BX.Size, BX.Position = UDim2.new(0, 28, 0, 28), UDim2.new(1, -32, 0, 2)
BX.BackgroundColor3, BX.TextColor3 = Color3.fromRGB(200, 40, 50), Color3.new(1, 1, 1)
BX.Text, BX.Font, BX.TextSize = "✕", Enum.Font.GothamBold, 14
BX.AutoButtonColor = false
BX.ZIndex = 4
Instance.new("UICorner", BX).CornerRadius = UDim.new(1, 0)

BX.MouseButton1Click:Connect(function()
    Ativo = false
    SG:Destroy()
end)

local BAbrir = Instance.new("TextButton", SG)
BAbrir.Size, BAbrir.Position = UDim2.new(0, 110, 0, 40), UDim2.new(0, 20, 0, 90)
BAbrir.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
BAbrir.BackgroundTransparency = 0.1
BAbrir.TextColor3 = Color3.fromRGB(255, 255, 255)
BAbrir.Text, BAbrir.Font, BAbrir.TextSize = "Natsuki", Enum.Font.GothamBold, 14
BAbrir.AutoButtonColor = false
BAbrir.Visible = false
Instance.new("UICorner", BAbrir).CornerRadius = UDim.new(0, 10)

BAbrir.MouseButton1Click:Connect(function()
    Main.Visible = true
    BAbrir.Visible = false
end)

BMin.MouseButton1Click:Connect(function()
    Main.Visible = false
    BAbrir.Visible = true
end)

local Natsuki1 = Instance.new("ImageLabel", Main)
Natsuki1.Size = UDim2.new(0, 100, 0, 120)
Natsuki1.Position = UDim2.new(0, 8, 1, -130)
Natsuki1.BackgroundTransparency = 1
Natsuki1.Image = ID_NATSUKI_1
Natsuki1.ScaleType = Enum.ScaleType.Fit
Natsuki1.ZIndex = 3

local Natsuki2 = Instance.new("ImageLabel", Main)
Natsuki2.Size = UDim2.new(0, 100, 0, 120)
Natsuki2.Position = UDim2.new(1, -108, 1, -130)
Natsuki2.BackgroundTransparency = 1
Natsuki2.Image = ID_NATSUKI_2
Natsuki2.ScaleType = Enum.ScaleType.Fit
Natsuki2.ZIndex = 3

local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 120, 1, -32)
Sidebar.Position = UDim2.new(0, 0, 0, 32)
Sidebar.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
Sidebar.BackgroundTransparency = 0.35
Sidebar.BorderSizePixel = 0
Sidebar.ZIndex = 2

local function CriarAba(nome, icone, posY)
    local Btn = Instance.new("TextButton", Sidebar)
    Btn.Size = UDim2.new(1, -10, 0, 36)
    Btn.Position = UDim2.new(0, 5, 0, posY)
    Btn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    Btn.BackgroundTransparency = 0.2
    Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    Btn.Font = Enum.Font.Gotham
    Btn.TextSize = 13
    Btn.Text = "  " .. icone .. "  " .. nome
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    Btn.ZIndex = 3
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    return Btn
end

local Abas = {
    Aimbot = CriarAba("Aimbot", "🎯", 10),
    Visuals = CriarAba("Visuals", "👁", 52),
    Checks = CriarAba("Checks", "✅", 94),
    NatsukiIA = CriarAba("Natsuki IA", "🤖", 136),
    Settings = CriarAba("Settings", "⚙", 178)
}

local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -120, 1, -32)
Content.Position = UDim2.new(0, 120, 0, 32)
Content.BackgroundTransparency = 1
Content.ClipsDescendants = true
Content.ZIndex = 2

local Paginas = {}
local function CriarPagina(nome, titulo)
    local Page = Instance.new("Frame", Content)
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.Visible = false
    Page.ZIndex = 2
    Paginas[nome] = Page

    local Tit = Instance.new("TextLabel", Page)
    Tit.Size = UDim2.new(1, -20, 0, 34)
    Tit.Position = UDim2.new(0, 10, 0, 6)
    Tit.BackgroundTransparency = 1
    Tit.Text = titulo
    Tit.TextColor3 = Color3.new(1, 1, 1)
    Tit.Font = Enum.Font.GothamBold
    Tit.TextSize = 18
    Tit.TextXAlignment = Enum.TextXAlignment.Left
    Tit.ZIndex = 3
end

CriarPagina("Aimbot", "Aimbot")
CriarPagina("Visuals", "Visuals")
CriarPagina("Checks", "Checks")
CriarPagina("NatsukiIA", "Natsuki IA")
CriarPagina("Settings", "Settings")

local function CriarCartao(parent, titulo, desc, posY, estado, callback)
    local Card = Instance.new("Frame", parent)
    Card.Size = UDim2.new(1, -20, 0, 52)
    Card.Position = UDim2.new(0, 10, 0, posY)
    Card.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    Card.BackgroundTransparency = 0.75
    Card.BorderSizePixel = 0
    Card.ZIndex = 3
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)
    local Stroke = Instance.new("UIStroke", Card)
    Stroke.Color, Stroke.Thickness, Stroke.Transparency = Color3.fromRGB(80, 80, 90), 1, 0.3

    local T = Instance.new("TextLabel", Card)
    T.Size = UDim2.new(1, -70, 0, 20)
    T.Position = UDim2.new(0, 10, 0, 6)
    T.BackgroundTransparency = 1
    T.Text = titulo
    T.TextColor3 = Color3.new(1, 1, 1)
    T.Font = Enum.Font.GothamBold
    T.TextSize = 13
    T.TextXAlignment = Enum.TextXAlignment.Left
    T.TextStrokeTransparency = 0.5
    T.TextStrokeColor3 = Color3.new(0, 0, 0)
    T.ZIndex = 4

    local D = Instance.new("TextLabel", Card)
    D.Size = UDim2.new(1, -70, 0, 16)
    D.Position = UDim2.new(0, 10, 0, 28)
    D.BackgroundTransparency = 1
    D.Text = desc
    D.TextColor3 = Color3.fromRGB(180, 180, 190)
    D.Font = Enum.Font.Gotham
    D.TextSize = 11
    D.TextXAlignment = Enum.TextXAlignment.Left
    D.TextStrokeTransparency = 0.6
    D.TextStrokeColor3 = Color3.new(0, 0, 0)
    D.ZIndex = 4

    local Switch = Instance.new("TextButton", Card)
    Switch.Size = UDim2.new(0, 40, 0, 20)
    Switch.Position = UDim2.new(1, -50, 0.5, -10)
    Switch.BackgroundColor3 = estado and Cores[iF].Cor or Color3.fromRGB(40, 40, 50)
    Switch.Text = ""
    Switch.AutoButtonColor = false
    Switch.ZIndex = 4
    Instance.new("UICorner", Switch).CornerRadius = UDim.new(1, 0)

    local Dot = Instance.new("Frame", Switch)
    Dot.Size = UDim2.new(0, 16, 0, 16)
    Dot.Position = estado and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    Dot.BackgroundColor3 = Color3.new(1, 1, 1)
    Dot.BorderSizePixel = 0
    Dot.ZIndex = 5
    Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

    local s = estado
    Switch.MouseButton1Click:Connect(function()
        s = not s
        TweenService:Create(Switch, TweenInfo.new(0.15), {
            BackgroundColor3 = s and Cores[iF].Cor or Color3.fromRGB(40, 40, 50)
        }):Play()
        TweenService:Create(Dot, TweenInfo.new(0.15), {
            Position = s and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        }):Play()
        callback(s)
    end)
end

-- Página Aimbot
CriarCartao(Paginas.Aimbot, "Aimbot", "Toggles the Aimbot", 44, Config.Aimbot, function(v) Config.Aimbot = v end)
CriarCartao(Paginas.Aimbot, "One-Press Mode", "Uses One-Press instead of Holding", 100, Config.OnePress, function(v) Config.OnePress = v end)
CriarCartao(Paginas.Aimbot, "FOV Ativo", "Mostra o círculo do FOV", 156, Config.FovAtivo, function(v)
    Config.FovAtivo = v
    Circulo.Visible = v
end)

local FovLabel = Instance.new("TextLabel", Paginas.Aimbot)
FovLabel.Size = UDim2.new(1, -20, 0, 20)
FovLabel.Position = UDim2.new(0, 10, 0, 220)
FovLabel.BackgroundTransparency = 1
FovLabel.Text = "FOV: " .. Config.FOV
FovLabel.TextColor3 = Color3.new(1, 1, 1)
FovLabel.Font = Enum.Font.GothamBold
FovLabel.TextSize = 13
FovLabel.TextXAlignment = Enum.TextXAlignment.Left
FovLabel.TextStrokeTransparency = 0.5
FovLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
FovLabel.ZIndex = 3

local FovBar = Instance.new("Frame", Paginas.Aimbot)
FovBar.Size = UDim2.new(1, -20, 0, 10)
FovBar.Position = UDim2.new(0, 10, 0, 244)
FovBar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
FovBar.BackgroundTransparency = 0.3
FovBar.BorderSizePixel = 0
FovBar.ZIndex = 3
Instance.new("UICorner", FovBar).CornerRadius = UDim.new(1, 0)

local Bolinha = Instance.new("TextButton", Paginas.Aimbot)
Bolinha.Size = UDim2.new(0, 28, 0, 28)
Bolinha.Position = UDim2.new((Config.FOV - 50) / 750, 10, 0, 235)
Bolinha.BackgroundColor3 = Color3.new(1, 1, 1)
Bolinha.Text = ""
Bolinha.BorderSizePixel = 0
Bolinha.Visible = Config.MostrarBolinha
Bolinha.Active = true
Bolinha.ZIndex = 10
Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(1, 0)

local StrokeBolinha = Instance.new("UIStroke", Bolinha)
StrokeBolinha.Color = Cores[iF].Cor
StrokeBolinha.Thickness = 1.5

CriarCartao(Paginas.Aimbot, "Mostrar Bolinha FOV", "Exibe a bolinha na barra", 276, Config.MostrarBolinha, function(v)
    Config.MostrarBolinha = v
    Bolinha.Visible = v
end)

local arrastando = false
local function AtualizarFov()
    local px = Bolinha.AbsolutePosition.X - FovBar.AbsolutePosition.X
    local l = FovBar.AbsoluteSize.X - Bolinha.AbsoluteSize.X
    local p = math.clamp(px / math.max(l, 1), 0, 1)
    Config.FOV = math.floor(50 + (800 - 50) * p)
    FovLabel.Text = "FOV: " .. Config.FOV
    Circulo.Size = UDim2.new(0, Config.FOV * 2, 0, Config.FOV * 2)
end

Bolinha.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        arrastando = true
    end
end)

UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        arrastando = false
    end
end)

UIS.InputChanged:Connect(function(i)
    if arrastando and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local p = math.clamp((i.Position.X - FovBar.AbsolutePosition.X) / math.max(FovBar.AbsoluteSize.X - Bolinha.AbsoluteSize.X, 1), 0, 1)
        Bolinha.Position = UDim2.new(p, 10, 0, 235)
        AtualizarFov()
    end
end)

CriarCartao(Paginas.Visuals, "Ativar ESP", "Mostra caixas nos inimigos", 44, Config.ESP, function(v) Config.ESP = v end)
CriarCartao(Paginas.Visuals, "ESP Box", "Mostra a caixa", 100, Config.ESP_Box, function(v) Config.ESP_Box = v end)
CriarCartao(Paginas.Visuals, "ESP Distância", "Mostra os studs", 156, Config.ESP_Dist, function(v) Config.ESP_Dist = v end)
CriarCartao(Paginas.Visuals, "ESP Health", "Mostra a barra de vida", 212, Config.ESP_Health, function(v) Config.ESP_Health = v end)
CriarCartao(Paginas.Visuals, "ESP Linhas", "Linhas do topo até o inimigo", 268, Config.ESP_Linhas, function(v) Config.ESP_Linhas = v end)

local BtnCorFOV = Instance.new("TextButton", Paginas.Visuals)
BtnCorFOV.Size, BtnCorFOV.Position = UDim2.new(1, -20, 0, 32), UDim2.new(0, 10, 0, 330)
BtnCorFOV.BackgroundColor3, BtnCorFOV.BackgroundTransparency = Color3.fromRGB(30, 30, 38), 0.75
BtnCorFOV.TextColor3 = Color3.new(1, 1, 1)
BtnCorFOV.Font, BtnCorFOV.TextSize = Enum.Font.Gotham, 12
BtnCorFOV.Text = "  Cor FOV: " .. Cores[iF].Nome
BtnCorFOV.ZIndex = 3
Instance.new("UICorner", BtnCorFOV).CornerRadius = UDim.new(0, 6)
BtnCorFOV.MouseButton1Click:Connect(function()
    iF = iF % #Cores + 1
    BtnCorFOV.Text = "  Cor FOV: " .. Cores[iF].Nome
    CS.Color = Cores[iF].Cor
    StrokeBolinha.Color = Cores[iF].Cor
end)

local BtnCorESP = Instance.new("TextButton", Paginas.Visuals)
BtnCorESP.Size, BtnCorESP.Position = UDim2.new(1, -20, 0, 32), UDim2.new(0, 10, 0, 368)
BtnCorESP.BackgroundColor3, BtnCorESP.BackgroundTransparency = Color3.fromRGB(30, 30, 38), 0.75
BtnCorESP.TextColor3 = Color3.new(1, 1, 1)
BtnCorESP.Font, BtnCorESP.TextSize = Enum.Font.Gotham, 12
BtnCorESP.Text = "  Cor ESP: " .. Cores[iE].Nome
BtnCorESP.ZIndex = 3
Instance.new("UICorner", BtnCorESP).CornerRadius = UDim.new(0, 6)
BtnCorESP.MouseButton1Click:Connect(function()
    iE = iE % #Cores + 1
    BtnCorESP.Text = "  Cor ESP: " .. Cores[iE].Nome
end)

CriarCartao(Paginas.Checks, "Team Check", "Ignora aliados", 44, Config.TeamCheck, function(v) Config.TeamCheck = v end)
CriarCartao(Paginas.Checks, "Wall Check", "Ignora atrás de paredes", 100, Config.WallCheck, function(v) Config.WallCheck = v end)
CriarCartao(Paginas.Checks, "Kill Check", "Ignora vida baixa", 156, Config.KillCheck, function(v) Config.KillCheck = v end)

-- =========================================================
-- PÁGINA NATSUKI IA (SEM FILTRO)
-- =========================================================
local lblIA = Instance.new("TextLabel", Paginas.NatsukiIA)
lblIA.Size, lblIA.Position = UDim2.new(1, -20, 0, 30), UDim2.new(0, 10, 0, 42)
lblIA.BackgroundTransparency = 1
lblIA.Text = "Converse com a Natsuki IA (tsundere/tímida)"
lblIA.TextColor3 = Color3.fromRGB(220, 220, 220)
lblIA.Font = Enum.Font.GothamBold
lblIA.TextSize = 13
lblIA.TextXAlignment = Enum.TextXAlignment.Left
lblIA.ZIndex = 3

local ChatFrame = Instance.new("ScrollingFrame", Paginas.NatsukiIA)
ChatFrame.Size = UDim2.new(1, -20, 0, 220)
ChatFrame.Position = UDim2.new(0, 10, 0, 76)
ChatFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
ChatFrame.BackgroundTransparency = 0.2
ChatFrame.BorderSizePixel = 0
ChatFrame.ScrollBarThickness = 4
ChatFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ChatFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ChatFrame.ScrollingDirection = Enum.ScrollingDirection.Y
ChatFrame.ZIndex = 4
Instance.new("UICorner", ChatFrame).CornerRadius = UDim.new(0, 8)

local ChatLayout = Instance.new("UIListLayout", ChatFrame)
ChatLayout.Padding = UDim.new(0, 6)
ChatLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function AdicionarMensagem(texto, remetente)
    local Msg = Instance.new("TextLabel", ChatFrame)
    Msg.Size = UDim2.new(1, -10, 0, 0)
    Msg.AutomaticSize = Enum.AutomaticSize.Y
    Msg.BackgroundColor3 = remetente == "user" and Color3.fromRGB(30, 60, 45) or Color3.fromRGB(40, 40, 50)
    Msg.BackgroundTransparency = 0.15
    Msg.TextColor3 = Color3.new(1, 1, 1)
    Msg.Font = Enum.Font.Gotham
    Msg.TextSize = 12
    Msg.TextWrapped = true
    Msg.TextXAlignment = Enum.TextXAlignment.Left
    Msg.Text = (remetente == "user" and "Você: " or "Natsuki: ") .. texto
    Msg.ZIndex = 5
    Instance.new("UICorner", Msg).CornerRadius = UDim.new(0, 6)
    Msg.Parent = ChatFrame

    task.wait(0.05)
    ChatFrame.CanvasPosition = Vector2.new(0, ChatFrame.AbsoluteCanvasSize.Y)
end

local InputBox = Instance.new("TextBox", Paginas.NatsukiIA)
InputBox.Size = UDim2.new(1, -110, 0, 36)
InputBox.Position = UDim2.new(0, 10, 0, 306)
InputBox.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
InputBox.BackgroundTransparency = 0.2
InputBox.TextColor3 = Color3.new(1, 1, 1)
InputBox.PlaceholderText = "Digite sua mensagem..."
InputBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
InputBox.Text = ""
InputBox.Font = Enum.Font.Gotham
InputBox.TextSize = 13
InputBox.ZIndex = 4
Instance.new("UICorner", InputBox).CornerRadius = UDim.new(0, 18)

local BtnEnviar = Instance.new("TextButton", Paginas.NatsukiIA)
BtnEnviar.Size = UDim2.new(0, 90, 0, 36)
BtnEnviar.Position = UDim2.new(1, -100, 0, 306)
BtnEnviar.BackgroundColor3 = Color3.fromRGB(45, 140, 65)
BtnEnviar.BackgroundTransparency = 0.2
BtnEnviar.TextColor3 = Color3.new(1, 1, 1)
BtnEnviar.Font = Enum.Font.GothamBold
BtnEnviar.TextSize = 13
BtnEnviar.Text = "Enviar"
BtnEnviar.ZIndex = 4
Instance.new("UICorner", BtnEnviar).CornerRadius = UDim.new(0, 18)

local function ResponderIA(mensagem)
    local prompt = "Você é a Natsuki, uma IA tsundere, tímida e marrenta. Chame o usuário de 'Senpai'. Responda em português, curto (máx 3 linhas), direto. Pergunta do Senpai: " .. mensagem
    local url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent"
    local body = HttpService:JSONEncode({ contents = {{ parts = {{ text = prompt }} }} })

    local ok, resposta = pcall(function()
        return HttpService:RequestAsync({
            Url = url,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json", ["x-goog-api-key"] = GEMINI_API_KEY },
            Body = body
        })
    end)

    if ok and resposta and resposta.Success then
        local data = HttpService:JSONDecode(resposta.Body)
        return data.candidates[1].content.parts[1].text
    else
        return "Hmph... deu erro na IA, Senpai. Tenta de novo depois, baka!"
    end
end

AdicionarMensagem("O-oi, Senpai... não tava te esperando não, baka!", "natsuki")

BtnEnviar.MouseButton1Click:Connect(function()
    local texto = InputBox.Text
    if texto == "" then return end
    AdicionarMensagem(texto, "user")
    InputBox.Text = ""
    AdicionarMensagem("Hmph... deixa eu ver, Senpai...", "natsuki")
    task.spawn(function()
        local resp = ResponderIA(texto)
        if ChatFrame and ChatFrame.Parent then
            AdicionarMensagem(resp, "natsuki")
        end
    end)
end)

-- =========================================================
-- PÁGINA SETTINGS + MÚSICA + ANTI-AFK
-- =========================================================
local lblSet = Instance.new("TextLabel", Paginas.Settings)
lblSet.Size, lblSet.Position = UDim2.new(1, -20, 0, 40), UDim2.new(0, 10, 0, 44)
lblSet.BackgroundTransparency = 1
lblSet.Text = "Tocar música pelo ID (rbxassetid)"
lblSet.TextColor3 = Color3.fromRGB(220, 220, 220)
lblSet.Font = Enum.Font.GothamBold
lblSet.TextSize = 13
lblSet.TextXAlignment = Enum.TextXAlignment.Left
lblSet.ZIndex = 3

local IDBox = Instance.new("TextBox", Paginas.Settings)
IDBox.Size = UDim2.new(1, -20, 0, 34)
IDBox.Position = UDim2.new(0, 10, 0, 80)
IDBox.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
IDBox.BackgroundTransparency = 0.2
IDBox.TextColor3 = Color3.new(1, 1, 1)
IDBox.PlaceholderText = "Digite o ID da música (ex: 1234567890)"
IDBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
IDBox.Text = ""
IDBox.Font = Enum.Font.Gotham
IDBox.TextSize = 13
IDBox.ZIndex = 4
Instance.new("UICorner", IDBox).CornerRadius = UDim.new(0, 6)

local BotaoMusica = Instance.new("TextButton", Paginas.Settings)
BotaoMusica.Size = UDim2.new(1, -20, 0, 34)
BotaoMusica.Position = UDim2.new(0, 10, 0, 124)
BotaoMusica.BackgroundColor3 = Color3.fromRGB(45, 140, 65)
BotaoMusica.BackgroundTransparency = 0.2
BotaoMusica.TextColor3 = Color3.new(1, 1, 1)
BotaoMusica.Font = Enum.Font.GothamBold
BotaoMusica.TextSize = 13
BotaoMusica.Text = "Tocar Música"
BotaoMusica.ZIndex = 4
Instance.new("UICorner", BotaoMusica).CornerRadius = UDim.new(0, 6)

local Som = Instance.new("Sound")
Som.Parent = SoundService
Som.Volume = 1
Som.Looped = true

BotaoMusica.MouseButton1Click:Connect(function()
    local id = string.gsub(IDBox.Text, "%D", "")
    if id == "" then return end

    if Config.MusicaTocando then
        Som:Stop()
        Config.MusicaTocando = false
        BotaoMusica.Text = "Tocar Música"
        BotaoMusica.BackgroundColor3 = Color3.fromRGB(45, 140, 65)
    else
        Som.SoundId = "rbxassetid://" .. id
        Som:Play()
        Config.MusicaTocando = true
        BotaoMusica.Text = "Parar Música"
        BotaoMusica.BackgroundColor3 = Color3.fromRGB(200, 40, 50)
    end
end)

local lblVol = Instance.new("TextLabel", Paginas.Settings)
lblVol.Size = UDim2.new(1, -20, 0, 20)
lblVol.Position = UDim2.new(0, 10, 0, 170)
lblVol.BackgroundTransparency = 1
lblVol.Text = "Volume: 1"
lblVol.TextColor3 = Color3.new(1, 1, 1)
lblVol.Font = Enum.Font.Gotham
lblVol.TextSize = 12
lblVol.TextXAlignment = Enum.TextXAlignment.Left
lblVol.ZIndex = 3

local VolBar = Instance.new("Frame", Paginas.Settings)
VolBar.Size = UDim2.new(1, -20, 0, 10)
VolBar.Position = UDim2.new(0, 10, 0, 194)
VolBar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
VolBar.BackgroundTransparency = 0.3
VolBar.BorderSizePixel = 0
VolBar.ZIndex = 3
Instance.new("UICorner", VolBar).CornerRadius = UDim.new(1, 0)

local VolBolinha = Instance.new("TextButton", Paginas.Settings)
VolBolinha.Size = UDim2.new(0, 24, 0, 24)
VolBolinha.Position = UDim2.new(1, -24, 0, 187)
VolBolinha.BackgroundColor3 = Color3.new(1, 1, 1)
VolBolinha.Text = ""
VolBolinha.BorderSizePixel = 0
VolBolinha.Active = true
VolBolinha.ZIndex = 10
Instance.new("UICorner", VolBolinha).CornerRadius = UDim.new(1, 0)

local arrastandoVol = false

VolBolinha.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        arrastandoVol = true
    end
end)

UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        arrastandoVol = false
    end
end)

UIS.InputChanged:Connect(function(i)
    if arrastandoVol and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local p = math.clamp((i.Position.X - VolBar.AbsolutePosition.X) / math.max(VolBar.AbsoluteSize.X, 1), 0, 1)
        VolBolinha.Position = UDim2.new(p, -12, 0, 187)
        Som.Volume = p
        lblVol.Text = "Volume: " .. string.format("%.1f", p)
    end
end)

CriarCartao(Paginas.Settings, "Anti-AFK", "Evita ser kickado por inatividade", 230, Config.AntiAFK, function(v)
    Config.AntiAFK = v
end)

task.spawn(function()
    local VirtualUser = game:GetService("VirtualUser")
    LP.Idled:Connect(function()
        if Config.AntiAFK then
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end
    end)
end)

local function MostrarPagina(nome)
    for k, v in pairs(Paginas) do v.Visible = (k == nome) end
    for k, b in pairs(Abas) do
        b.BackgroundColor3 = (k == nome) and Color3.fromRGB(30, 50, 70) or Color3.fromRGB(20, 20, 25)
        b.BackgroundTransparency = (k == nome) and 0.1 or 0.3
    end
end

for nome, btn in pairs(Abas) do
    btn.MouseButton1Click:Connect(function() MostrarPagina(nome) end)
end
MostrarPagina("Aimbot")

-- =========================================================
-- ESP + AIMBOT (CENTRALIZADO NO PEITO)
-- =========================================================
local ESPFolder = Instance.new("Folder", SG)
local ESPData = {}

local function CriarESP(j)
    local Linha = Instance.new("Frame", ESPFolder)
    Linha.BackgroundColor3 = Cores[iE].Cor
    Linha.BorderSizePixel = 0
    Linha.AnchorPoint = Vector2.new(0.5, 0)
    Linha.Visible = false
    Linha.ZIndex = 4

    local LinhaBrilho = Instance.new("Frame", Linha)
    LinhaBrilho.Size = UDim2.new(1, 2, 1, 0)
    LinhaBrilho.Position = UDim2.new(0.5, 0, 0, 0)
    LinhaBrilho.AnchorPoint = Vector2.new(0.5, 0)
    LinhaBrilho.BackgroundColor3 = Color3.new(1, 1, 1)
    LinhaBrilho.BackgroundTransparency = 0.7
    LinhaBrilho.BorderSizePixel = 0
    LinhaBrilho.ZIndex = 5

    local Box = Instance.new("Frame", ESPFolder)
    Box.BackgroundTransparency = 1
    Box.BorderSizePixel = 0
    Box.Visible = false
    Box.ZIndex = 5

    local Stroke = Instance.new("UIStroke", Box)
    Stroke.Color = Cores[iE].Cor
    Stroke.Thickness = 1.5
    Stroke.Transparency = 0
    Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local HealthBg = Instance.new("Frame", Box)
    HealthBg.Size = UDim2.new(0, 4, 1, 0)
    HealthBg.Position = UDim2.new(0, -7, 0, 0)
    HealthBg.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    HealthBg.BorderSizePixel = 0
    HealthBg.ZIndex = 6

    local Health = Instance.new("Frame", HealthBg)
    Health.Size = UDim2.new(1, 0, 1, 0)
    Health.Position = UDim2.new(0, 0, 1, 0)
    Health.AnchorPoint = Vector2.new(0, 1)
    Health.BackgroundColor3 = Cores[iE].Cor
    Health.BorderSizePixel = 0
    Health.ZIndex = 7

    local Dist = Instance.new("TextLabel", Box)
    Dist.Size = UDim2.new(1, 40, 0, 16)
    Dist.Position = UDim2.new(0.5, 0, 1, 6)
    Dist.AnchorPoint = Vector2.new(0.5, 0)
    Dist.BackgroundTransparency = 1
    Dist.TextColor3 = Color3.new(1, 1, 1)
    Dist.Font = Enum.Font.GothamBold
    Dist.TextSize = 13
    Dist.TextStrokeTransparency = 0.4
    Dist.TextStrokeColor3 = Color3.new(0, 0, 0)
    Dist.Text = ""
    Dist.ZIndex = 10
    Dist.Visible = Config.ESP_Dist

    local Nome = Instance.new("TextLabel", Box)
    Nome.Size = UDim2.new(1, 40, 0, 14)
    Nome.Position = UDim2.new(0.5, 0, 0, -16)
    Nome.AnchorPoint = Vector2.new(0.5, 1)
    Nome.BackgroundTransparency = 1
    Nome.TextColor3 = Color3.new(1, 1, 1)
    Nome.Font = Enum.Font.GothamBold
    Nome.TextSize = 11
    Nome.TextStrokeTransparency = 0.5
    Nome.TextStrokeColor3 = Color3.new(0, 0, 0)
    Nome.Text = j.Name
    Nome.ZIndex = 10
    Nome.Visible = Config.ESP_Name

    return {Box = Box, Stroke = Stroke, Health = Health, Dist = Dist, Nome = Nome, Linha = Linha}
end

for _, j in pairs(Players:GetPlayers()) do
    if j ~= LP then ESPData[j] = CriarESP(j) end
end
Players.PlayerAdded:Connect(function(j)
    if j ~= LP then ESPData[j] = CriarESP(j) end
end)
Players.PlayerRemoving:Connect(function(j)
    if ESPData[j] then
        ESPData[j].Box:Destroy()
        ESPData[j].Linha:Destroy()
        ESPData[j] = nil
    end
end)

local function Visivel(parte)
    local r = RaycastParams.new()
    r.FilterType = Enum.RaycastFilterType.Exclude
    r.FilterDescendantsInstances = {LP.Character, Cam}
    local res = workspace:Raycast(Cam.CFrame.Position, parte.Position - Cam.CFrame.Position, r)
    return not res or res.Instance:IsDescendantOf(parte.Parent)
end

local function EncontrarAlvo()
    local melhor, menor = nil, Config.FovAtivo and Config.FOV or math.huge
    for _, j in pairs(Players:GetPlayers()) do
        if j ~= LP and j.Character then
            local h = j.Character:FindFirstChildOfClass("Humanoid")
            local cabeca = j.Character:FindFirstChild("Head") or j.Character:FindFirstChild("UpperTorso")
            if h and cabeca and h.Health > 0 and not (Config.TeamCheck and j.Team == LP.Team) then
                local p, na = Cam:WorldToViewportPoint(cabeca.Position)
                if na then
                    local d = (Vector2.new(p.X, p.Y) - Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)).Magnitude
                    if d <= menor and (not Config.WallCheck or Visivel(cabeca)) then
                        menor, melhor = d, cabeca
                    end
                end
            end
        end
    end
    return melhor
end

RunService.RenderStepped:Connect(function()
    if not Ativo then return end

    if Config.Aimbot then
        local alvo = EncontrarAlvo()
        if alvo then
            Cam.CFrame = Cam.CFrame:Lerp(CFrame.new(Cam.CFrame.Position, alvo.Position), 0.5 / math.max(Config.Smoothness, 1))
        end
    end

    for j, d in pairs(ESPData) do
        local char = j.Character
        if Config.ESP and char then
            local h = char:FindFirstChildOfClass("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local cabeca = char:FindFirstChild("Head")

            if h and hrp and cabeca and h.Health > 0 then
                -- Topo: cabeça | Base: cintura (HRP) - só 0.5 abaixo
                local posTopo = cabeca.Position + Vector3.new(0, 0.4, 0)
                local posBase = hrp.Position - Vector3.new(0, 0.5, 0)
                local posCentro = (posTopo + posBase) / 2

                local telaTopo, naTopo = Cam:WorldToViewportPoint(posTopo)
                local telaBase, naBase = Cam:WorldToViewportPoint(posBase)
                local telaCentro, naCentro = Cam:WorldToViewportPoint(posCentro)

                if naTopo and naBase and naCentro then
                    local altura = math.abs(telaBase.Y - telaTopo.Y)
                    altura = math.clamp(altura, 45, 400)
                    local largura = math.clamp(altura * 0.75, 30, 300)

                    d.Box.Visible = Config.ESP_Box or Config.ESP_Dist or Config.ESP_Name
                    d.Box.Size = UDim2.new(0, largura, 0, altura)
                    d.Box.Position = UDim2.new(0, telaCentro.X - largura / 2, 0, telaCentro.Y - altura / 2)

                    d.Nome.Visible = Config.ESP_Name
                    d.Nome.Text = j.Name

                    local pct = math.clamp(h.Health / h.MaxHealth, 0, 1)
                    d.Health.Size = UDim2.new(1, 0, pct, 0)
                    d.Health.BackgroundColor3 = Cores[iE].Cor

                    local distStuds = math.floor((hrp.Position - Cam.CFrame.Position).Magnitude)
                    d.Dist.Visible = Config.ESP_Dist
                    d.Dist.Text = distStuds .. " studs"

                    d.Stroke.Color = Cores[iE].Cor

                    if Config.ESP_Linhas then
                        local inicioX = Cam.ViewportSize.X / 2
                        local inicioY = 0
                        local fimX = telaCentro.X
                        local fimY = telaCentro.Y
                        local dx = fimX - inicioX
                        local dy = fimY - inicioY
                        local comprimento = math.sqrt(dx * dx + dy * dy)
                        local angulo = math.deg(math.atan2(dy, dx)) - 90

                        d.Linha.Visible = true
                        d.Linha.Size = UDim2.new(0, 3, 0, comprimento)
                        d.Linha.Position = UDim2.new(0, inicioX, 0, inicioY)
                        d.Linha.AnchorPoint = Vector2.new(0.5, 0)
                        d.Linha.Rotation = angulo
                        d.Linha.BackgroundColor3 = Cores[iE].Cor
                    else
                        d.Linha.Visible = false
                    end
                else
                    d.Box.Visible = false
                    d.Linha.Visible = false
                end
            else
                d.Box.Visible = false
                d.Linha.Visible = false
            end
        else
            d.Box.Visible = false
            d.Linha.Visible = false
        end
    end
end)

-- =========================================================
-- VALIDAÇÃO DA KEY
-- =========================================================
KeyBtn.MouseButton1Click:Connect(function()
    local key = KeyInput.Text
    if key == "" then
        KeyStatus.Text = "Digite uma key primeiro!"
        return
    end

    KeyStatus.Text = "Verificando..."
    KeyStatus.TextColor3 = Color3.fromRGB(255, 200, 80)

    local body = HttpService:JSONEncode({ key = key })

    local ok, res = pcall(function()
        return HttpService:RequestAsync({
            Url = API_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = body
        })
    end)

    if ok and res and res.Success then
        local data = HttpService:JSONDecode(res.Body)
        if data and data.valida then
            KeyStatus.Text = "Key válida! Abrindo..."
            KeyStatus.TextColor3 = Color3.fromRGB(80, 255, 120)
            task.wait(0.8)
            KeyGui:Destroy()
            Main.Visible = true
        else
            KeyStatus.Text = (data and data.motivo == "expirada") and "Key expirada! Pegue outra." or "Key inválida!"
            KeyStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
    else
        KeyStatus.Text = "Erro ao conectar com o servidor."
        KeyStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end)
