local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Noclip = Instance.new("ScreenGui")
local BG = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Toggle = Instance.new("TextButton")
local MinimizeBtn = Instance.new("TextButton") -- Кнопка сворачивания
local StatusPF = Instance.new("TextLabel")
local Status = Instance.new("TextLabel")

local Plr = Players.LocalPlayer
local Clipon = false
local IsMinimized = false -- Переменная состояния меню
local Stepped

Noclip.Name = "OcelHub"
Noclip.Parent = CoreGui
Noclip.ResetOnSpawn = false

-- Главный фрейм
BG.Name = "BG"
BG.Parent = Noclip
BG.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
BG.BorderColor3 = Color3.fromRGB(15, 15, 15)
BG.BorderSizePixel = 2
BG.Position = UDim2.new(0.15, 0, 0.82, 0)
BG.Size = UDim2.new(0, 210, 0, 127)
BG.Active = true
BG.Draggable = true

-- Заголовок
Title.Name = "Title"
Title.Parent = BG
Title.BackgroundColor3 = Color3.fromRGB(68, 1, 160)
Title.BorderColor3 = Color3.fromRGB(46, 0, 110)
Title.BorderSizePixel = 2
Title.Size = UDim2.new(0, 210, 0, 33)
Title.Font = Enum.Font.Highway
Title.Text = "Ocel-hub"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 25
Title.TextStrokeColor3 = Color3.fromRGB(46, 0, 110)
Title.TextStrokeTransparency = 0

-- Кнопка сворачивания "_"
MinimizeBtn.Name = "MinimizeBtn"
MinimizeBtn.Parent = Title
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(46, 0, 110)
MinimizeBtn.BackgroundTransparency = 1
MinimizeBtn.Position = UDim2.new(0.85, 0, 0, 0)
MinimizeBtn.Size = UDim2.new(0, 30, 0, 33)
MinimizeBtn.Font = Enum.Font.Highway
MinimizeBtn.Text = "_"
MinimizeBtn.TextColor3 = Color3.new(1, 1, 1)
MinimizeBtn.TextSize = 25

-- Кнопка Ноклипа
Toggle.Parent = BG
Toggle.BackgroundColor3 = Color3.fromRGB(68, 1, 160)
Toggle.BorderColor3 = Color3.fromRGB(46, 0, 110)
Toggle.BorderSizePixel = 2
Toggle.Position = UDim2.new(0.152, 0, 0.374, 0)
Toggle.Size = UDim2.new(0, 146, 0, 36)
Toggle.Font = Enum.Font.Highway
Toggle.Text = "Toggle Noclip"
Toggle.TextColor3 = Color3.new(1, 1, 1)
Toggle.TextSize = 20
Toggle.TextStrokeColor3 = Color3.fromRGB(46, 0, 110)
Toggle.TextStrokeTransparency = 0

-- Текст "Status:"
StatusPF.Name = "StatusPF"
StatusPF.Parent = BG
StatusPF.BackgroundColor3 = Color3.new(1, 1, 1)
StatusPF.BackgroundTransparency = 1
StatusPF.Position = UDim2.new(0.2, 0, 0.7, 0)
StatusPF.Size = UDim2.new(0, 56, 0, 20)
StatusPF.Font = Enum.Font.Highway
StatusPF.Text = "Status:"
StatusPF.TextColor3 = Color3.new(1, 1, 1)
StatusPF.TextSize = 20
StatusPF.TextStrokeColor3 = Color3.fromRGB(85, 85, 85)
StatusPF.TextStrokeTransparency = 0

-- Значение статуса (on/off)
Status.Name = "Status"
Status.Parent = BG
Status.BackgroundColor3 = Color3.new(1, 1, 1)
Status.BackgroundTransparency = 1
Status.Position = UDim2.new(0.55, 0, 0.7, 0)
Status.Size = UDim2.new(0, 56, 0, 20)
Status.Font = Enum.Font.Highway
Status.Text = "off"
Status.TextColor3 = Color3.fromRGB(170, 0, 0)
Status.TextSize = 20
Status.TextStrokeColor3 = Color3.fromRGB(46, 0, 110)
Status.TextXAlignment = Enum.TextXAlignment.Left

--- ЛОГИКА ---

-- Функционал Ноклипа
Toggle.MouseButton1Click:Connect(function()
	if not Clipon then
		Clipon = true
		Status.Text = "on"
		Status.TextColor3 = Color3.fromRGB(0, 185, 0)
		
		Stepped = RunService.Stepped:Connect(function()
			if Clipon then
				local Character = Plr.Character
				if Character then
					for _, part in pairs(Character:GetChildren()) do
						if part:IsA("BasePart") then
							part.CanCollide = false
						end
					end
				end
			else
				if Stepped then Stepped:Disconnect() end
			end
		end)
	else
		Clipon = false
		Status.Text = "off"
		Status.TextColor3 = Color3.fromRGB(170, 0, 0)
	end
end)

-- Логика сворачивания меню
MinimizeBtn.MouseButton1Click:Connect(function()
	if not IsMinimized then
		IsMinimized = true
		MinimizeBtn.Text = "+"
		-- Прячем элементы управления
		Toggle.Visible = false
		StatusPF.Visible = false
		Status.Visible = false
		-- Сворачиваем рамку до размеров заголовка
		BG.Size = UDim2.new(0, 210, 0, 33)
	else
		IsMinimized = false
		MinimizeBtn.Text = "_"
		-- Возвращаем рамку в исходный размер
		BG.Size = UDim2.new(0, 210, 0, 127)
		-- Показываем элементы управления
		Toggle.Visible = true
		StatusPF.Visible = true
		Status.Visible = true
	end
end)
