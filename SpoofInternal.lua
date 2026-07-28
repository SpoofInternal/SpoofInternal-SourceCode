local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ─── Colors (Cyber/Hacker Theme) ───
local COL_BG = Color3.fromRGB(8, 10, 12)
local COL_TOPBAR = Color3.fromRGB(12, 16, 20)
local COL_FRAME = Color3.fromRGB(4, 6, 8)
local COL_BTN = Color3.fromRGB(12, 24, 18)
local COL_BTN_HOVER = Color3.fromRGB(18, 42, 28)
local COL_EXEC = Color3.fromRGB(0, 160, 70)
local COL_EXEC_HOVER = Color3.fromRGB(0, 220, 100)
local COL_CLEAR = Color3.fromRGB(70, 15, 25)
local COL_CLEAR_HOVER = Color3.fromRGB(110, 25, 45)
local COL_CLOSE = Color3.fromRGB(70, 15, 15)
local COL_CLOSE_HOVER = Color3.fromRGB(130, 25, 25)
local COL_TEXT = Color3.fromRGB(0, 255, 120)
local COL_TEXT_DIM = Color3.fromRGB(0, 120, 60)
local COL_NEON = Color3.fromRGB(0, 255, 120)
local COL_NEON_CYAN = Color3.fromRGB(0, 220, 255)

-- ─── Build UI ───
local gui = Instance.new("ScreenGui")
gui.Name = "DevConsole"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 520, 0, 400)
main.Position = UDim2.new(0.5, -260, 0.5, -200)
main.BackgroundColor3 = COL_BG
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 3)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = COL_NEON
mainStroke.Thickness = 2
mainStroke.Transparency = 0.3
mainStroke.Parent = main

-- Top bar
local topbar = Instance.new("Frame")
topbar.Name = "TopBar"
topbar.Size = UDim2.new(1, 0, 0, 38)
topbar.BackgroundColor3 = COL_TOPBAR
topbar.BorderSizePixel = 0
topbar.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 3)
topCorner.Parent = topbar

-- Cyber gradient on top bar
local topGradient = Instance.new("UIGradient")
topGradient.Rotation = 90
topGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 30, 28)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 14, 16))
})
topGradient.Parent = topbar

-- Fix bottom corners of topbar
local topBarFix = Instance.new("Frame")
topBarFix.Size = UDim2.new(1, 0, 0, 10)
topBarFix.Position = UDim2.new(0, 0, 1, -10)
topBarFix.BackgroundColor3 = COL_TOPBAR
topBarFix.BorderSizePixel = 0
topBarFix.Parent = topbar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 200, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.Code
title.Text = "_> SpoofInternal-V1"
title.TextColor3 = COL_NEON
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topbar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 32, 0, 28)
closeBtn.Position = UDim2.new(1, -38, 0.5, -14)
closeBtn.BackgroundColor3 = COL_CLOSE
closeBtn.BorderSizePixel = 0
closeBtn.Font = Enum.Font.Code
closeBtn.Text = "[X]"
closeBtn.TextColor3 = COL_TEXT
closeBtn.TextSize = 14
closeBtn.Parent = topbar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 2)
closeCorner.Parent = closeBtn

local keybindLabel = Instance.new("TextLabel")
keybindLabel.Size = UDim2.new(0, 60, 0, 20)
keybindLabel.Position = UDim2.new(1, -80, 0.5, -10)
keybindLabel.BackgroundTransparency = 1
keybindLabel.Font = Enum.Font.Code
keybindLabel.Text = "[F8]"
keybindLabel.TextColor3 = COL_TEXT_DIM
keybindLabel.TextSize = 12
keybindLabel.Parent = topbar

-- Source scroll container (scrollable X and Y)
local sourceScroll = Instance.new("ScrollingFrame")
sourceScroll.Name = "SourceScroll"
sourceScroll.Size = UDim2.new(1, -24, 1, -94)
sourceScroll.Position = UDim2.new(0, 12, 0, 50)
sourceScroll.BackgroundColor3 = COL_FRAME
sourceScroll.BorderSizePixel = 0
sourceScroll.ScrollBarThickness = 6
sourceScroll.ScrollBarImageColor3 = COL_NEON
sourceScroll.ScrollingDirection = Enum.ScrollingDirection.XY
sourceScroll.AutomaticCanvasSize = Enum.AutomaticSize.XY
sourceScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
sourceScroll.Parent = main

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 3)
scrollCorner.Parent = sourceScroll

local scrollStroke = Instance.new("UIStroke")
scrollStroke.Color = COL_NEON
scrollStroke.Thickness = 1.5
scrollStroke.Transparency = 0.4
scrollStroke.Parent = sourceScroll

-- Source text box (inside scrolling frame, auto-sizes to content)
local sourceBox = Instance.new("TextBox")
sourceBox.Name = "Source"
sourceBox.Size = UDim2.new(1, 0, 1, 0)
sourceBox.AutomaticSize = Enum.AutomaticSize.XY
sourceBox.BackgroundColor3 = COL_FRAME
sourceBox.BorderSizePixel = 0
sourceBox.Font = Enum.Font.Code
sourceBox.Text = ""
sourceBox.PlaceholderText = "// Entrez votre code Luau ici...\n// Ctrl+Entrée pour exécuter"
sourceBox.PlaceholderColor3 = COL_TEXT_DIM
sourceBox.TextColor3 = COL_NEON
sourceBox.TextSize = 14
sourceBox.TextWrapped = false
sourceBox.TextXAlignment = Enum.TextXAlignment.Left
sourceBox.TextYAlignment = Enum.TextYAlignment.Top
sourceBox.ClearTextOnFocus = false
sourceBox.MultiLine = true
sourceBox.Parent = sourceScroll

local sourcePadding = Instance.new("UIPadding")
sourcePadding.PaddingLeft = UDim.new(0, 8)
sourcePadding.PaddingRight = UDim.new(0, 8)
sourcePadding.PaddingTop = UDim.new(0, 6)
sourcePadding.PaddingBottom = UDim.new(0, 6)
sourcePadding.Parent = sourceBox

-- Buttons row
local btnRow = Instance.new("Frame")
btnRow.Size = UDim2.new(1, -24, 0, 36)
btnRow.Position = UDim2.new(0, 12, 1, -44)
btnRow.BackgroundTransparency = 1
btnRow.BorderSizePixel = 0
btnRow.Parent = main

local executeBtn = Instance.new("TextButton")
executeBtn.Size = UDim2.new(0, 160, 1, 0)
executeBtn.Position = UDim2.new(0, 0, 0, 0)
executeBtn.BackgroundColor3 = COL_EXEC
executeBtn.BorderSizePixel = 0
executeBtn.Font = Enum.Font.Code
executeBtn.Text = ">_ EXEC"
executeBtn.TextColor3 = COL_TEXT
executeBtn.TextSize = 14
executeBtn.Parent = btnRow

local execCorner = Instance.new("UICorner")
execCorner.CornerRadius = UDim.new(0, 2)
execCorner.Parent = executeBtn

local execStroke = Instance.new("UIStroke")
execStroke.Color = COL_NEON
execStroke.Thickness = 1.5
execStroke.Transparency = 0.5
execStroke.Parent = executeBtn

local clearBtn = Instance.new("TextButton")
clearBtn.Size = UDim2.new(0, 160, 1, 0)
clearBtn.Position = UDim2.new(0, 180, 0, 0)
clearBtn.BackgroundColor3 = COL_CLEAR
clearBtn.BorderSizePixel = 0
clearBtn.Font = Enum.Font.Code
clearBtn.Text = "[CLR]"
clearBtn.TextColor3 = COL_TEXT
clearBtn.TextSize = 14
clearBtn.Parent = btnRow

local clearCorner = Instance.new("UICorner")
clearCorner.CornerRadius = UDim.new(0, 2)
clearCorner.Parent = clearBtn

local clearStroke = Instance.new("UIStroke")
clearStroke.Color = Color3.fromRGB(255, 60, 80)
clearStroke.Thickness = 1.5
clearStroke.Transparency = 0.5
clearStroke.Parent = clearBtn

-- SimpleGUI button (bottom right of button row)
local simpleGuiBtn = Instance.new("TextButton")
simpleGuiBtn.Size = UDim2.new(0, 130, 1, 0)
simpleGuiBtn.Position = UDim2.new(1, -130, 0, 0)
simpleGuiBtn.AnchorPoint = Vector2.new(0, 0)
simpleGuiBtn.BackgroundColor3 = COL_BTN
simpleGuiBtn.BorderSizePixel = 0
simpleGuiBtn.Font = Enum.Font.Code
simpleGuiBtn.Text = "[GUI]"
simpleGuiBtn.TextColor3 = COL_TEXT
simpleGuiBtn.TextSize = 14
simpleGuiBtn.Parent = btnRow

local simpleCorner = Instance.new("UICorner")
simpleCorner.CornerRadius = UDim.new(0, 2)
simpleCorner.Parent = simpleGuiBtn

local simpleBtnStroke = Instance.new("UIStroke")
simpleBtnStroke.Color = COL_NEON_CYAN
simpleBtnStroke.Thickness = 1.5
simpleBtnStroke.Transparency = 0.5
simpleBtnStroke.Parent = simpleGuiBtn

-- ─── SimpleGUI (second window) ───
local simpleGui = Instance.new("Frame")
simpleGui.Name = "SimpleGUI"
simpleGui.Size = UDim2.new(0, 300, 0, 220)
simpleGui.Position = UDim2.new(0.5, -150, 0.5, -110)
simpleGui.BackgroundColor3 = COL_BG
simpleGui.BorderSizePixel = 0
simpleGui.Visible = false
simpleGui.Parent = gui

local simpleCorner2 = Instance.new("UICorner")
simpleCorner2.CornerRadius = UDim.new(0, 3)
simpleCorner2.Parent = simpleGui

-- Cyber grid background for SimpleGUI
local simpleGrid = Instance.new("Frame")
simpleGrid.Name = "GridBG"
simpleGrid.Size = UDim2.new(1, 0, 1, -38)
simpleGrid.Position = UDim2.new(0, 0, 0, 38)
simpleGrid.BackgroundColor3 = Color3.fromRGB(6, 8, 10)
simpleGrid.BorderSizePixel = 0
simpleGrid.Parent = simpleGui

local simpleStroke = Instance.new("UIStroke")
simpleStroke.Color = COL_NEON_CYAN
simpleStroke.Thickness = 2
simpleStroke.Transparency = 0.3
simpleStroke.Parent = simpleGui

-- SimpleGUI topbar
local simpleTopbar = Instance.new("Frame")
simpleTopbar.Name = "TopBar"
simpleTopbar.Size = UDim2.new(1, 0, 0, 38)
simpleTopbar.BackgroundColor3 = COL_TOPBAR
simpleTopbar.BorderSizePixel = 0
simpleTopbar.Parent = simpleGui

local simpleTopCorner = Instance.new("UICorner")
simpleTopCorner.CornerRadius = UDim.new(0, 3)
simpleTopCorner.Parent = simpleTopbar

local simpleTopFix = Instance.new("Frame")
simpleTopFix.Size = UDim2.new(1, 0, 0, 10)
simpleTopFix.Position = UDim2.new(0, 0, 1, -10)
simpleTopFix.BackgroundColor3 = COL_TOPBAR
simpleTopFix.BorderSizePixel = 0
simpleTopFix.Parent = simpleTopbar

local simpleTitle = Instance.new("TextLabel")
simpleTitle.Size = UDim2.new(0, 200, 1, 0)
simpleTitle.Position = UDim2.new(0, 14, 0, 0)
simpleTitle.BackgroundTransparency = 1
simpleTitle.Font = Enum.Font.Code
simpleTitle.Text = "_> SimpleGUI"
simpleTitle.TextColor3 = COL_NEON_CYAN
simpleTitle.TextSize = 16
simpleTitle.TextXAlignment = Enum.TextXAlignment.Left
simpleTitle.Parent = simpleTopbar

local simpleCloseBtn = Instance.new("TextButton")
simpleCloseBtn.Size = UDim2.new(0, 32, 0, 28)
simpleCloseBtn.Position = UDim2.new(1, -38, 0.5, -14)
simpleCloseBtn.BackgroundColor3 = COL_CLOSE
simpleCloseBtn.BorderSizePixel = 0
simpleCloseBtn.Font = Enum.Font.Code
simpleCloseBtn.Text = "[X]"
simpleCloseBtn.TextColor3 = COL_TEXT
simpleCloseBtn.TextSize = 14
simpleCloseBtn.Parent = simpleTopbar

local simpleCloseCorner = Instance.new("UICorner")
simpleCloseCorner.CornerRadius = UDim.new(0, 2)
simpleCloseCorner.Parent = simpleCloseBtn

-- Infinite Yield button
local iyBtn = Instance.new("TextButton")
iyBtn.Size = UDim2.new(1, -24, 0, 44)
iyBtn.Position = UDim2.new(0, 12, 0, 52)
iyBtn.BackgroundColor3 = COL_EXEC
iyBtn.BorderSizePixel = 0
iyBtn.Font = Enum.Font.Code
iyBtn.Text = ">_ Infinite Yield"
iyBtn.TextColor3 = COL_TEXT
iyBtn.TextSize = 15
iyBtn.Parent = simpleGui

local iyCorner = Instance.new("UICorner")
iyCorner.CornerRadius = UDim.new(0, 2)
iyCorner.Parent = iyBtn

local iyStroke = Instance.new("UIStroke")
iyStroke.Color = COL_NEON
iyStroke.Thickness = 1.5
iyStroke.Transparency = 0.5
iyStroke.Parent = iyBtn

-- Dex Explorer button
local dexBtn = Instance.new("TextButton")
dexBtn.Size = UDim2.new(1, -24, 0, 44)
dexBtn.Position = UDim2.new(0, 12, 0, 106)
dexBtn.BackgroundColor3 = COL_BTN
dexBtn.BorderSizePixel = 0
dexBtn.Font = Enum.Font.Code
dexBtn.Text = ">_ Dex Explorer"
dexBtn.TextColor3 = COL_TEXT
dexBtn.TextSize = 15
dexBtn.Parent = simpleGui

local dexCorner = Instance.new("UICorner")
dexCorner.CornerRadius = UDim.new(0, 2)
dexCorner.Parent = dexBtn

local dexStroke = Instance.new("UIStroke")
dexStroke.Color = COL_NEON_CYAN
dexStroke.Thickness = 1.5
dexStroke.Transparency = 0.5
dexStroke.Parent = dexBtn

-- ─── Key Authentication System ───
local isAuthed = false
local ACCESS_KEY = "KEY_KJHJbHJBE726b"

-- Auth overlay (covers entire main console, blocks access)
local authOverlay = Instance.new("Frame")
authOverlay.Name = "AuthOverlay"
authOverlay.Size = UDim2.new(1, 0, 1, 0)
authOverlay.BackgroundColor3 = COL_BG
authOverlay.BorderSizePixel = 0
authOverlay.ZIndex = 50
authOverlay.Parent = main

local authCorner = Instance.new("UICorner")
authCorner.CornerRadius = UDim.new(0, 3)
authCorner.Parent = authOverlay

local authStroke = Instance.new("UIStroke")
authStroke.Color = COL_NEON
authStroke.Thickness = 2
authStroke.Transparency = 0.2
authStroke.Parent = authOverlay

-- Auth title
local authTitle = Instance.new("TextLabel")
authTitle.Size = UDim2.new(1, -24, 0, 36)
authTitle.Position = UDim2.new(0, 12, 0, 24)
authTitle.BackgroundTransparency = 1
authTitle.Font = Enum.Font.Code
authTitle.Text = "_> ACCESS REQUIRED"
authTitle.TextColor3 = COL_NEON
authTitle.TextSize = 18
authTitle.ZIndex = 51
authTitle.Parent = authOverlay

-- Auth subtitle
local authSubtitle = Instance.new("TextLabel")
authSubtitle.Size = UDim2.new(1, -24, 0, 20)
authSubtitle.Position = UDim2.new(0, 12, 0, 64)
authSubtitle.BackgroundTransparency = 1
authSubtitle.Font = Enum.Font.Code
authSubtitle.Text = "// Entrez une clé valide pour continuer"
authSubtitle.TextColor3 = COL_TEXT_DIM
authSubtitle.TextSize = 13
authSubtitle.ZIndex = 51
authSubtitle.Parent = authOverlay

-- Key input field
local keyInput = Instance.new("TextBox")
keyInput.Size = UDim2.new(1, -154, 0, 36)
keyInput.Position = UDim2.new(0, 12, 0, 104)
keyInput.BackgroundColor3 = COL_FRAME
keyInput.BorderSizePixel = 0
keyInput.Font = Enum.Font.Code
keyInput.Text = ""
keyInput.PlaceholderText = "KEY_XXXXXXXXXX"
keyInput.PlaceholderColor3 = COL_TEXT_DIM
keyInput.TextColor3 = COL_NEON
keyInput.TextSize = 14
keyInput.ClearTextOnFocus = false
keyInput.ZIndex = 51
keyInput.Parent = authOverlay

local keyInputCorner = Instance.new("UICorner")
keyInputCorner.CornerRadius = UDim.new(0, 2)
keyInputCorner.Parent = keyInput

local keyInputStroke = Instance.new("UIStroke")
keyInputStroke.Color = COL_NEON
keyInputStroke.Thickness = 1.5
keyInputStroke.Transparency = 0.4
keyInputStroke.Parent = keyInput

-- Redeem Key button
local redeemBtn = Instance.new("TextButton")
redeemBtn.Size = UDim2.new(0, 130, 0, 36)
redeemBtn.Position = UDim2.new(1, -142, 0, 104)
redeemBtn.BackgroundColor3 = COL_EXEC
redeemBtn.BorderSizePixel = 0
redeemBtn.Font = Enum.Font.Code
redeemBtn.Text = ">_ Redeem Key"
redeemBtn.TextColor3 = COL_TEXT
redeemBtn.TextSize = 13
redeemBtn.ZIndex = 51
redeemBtn.Parent = authOverlay

local redeemCorner = Instance.new("UICorner")
redeemCorner.CornerRadius = UDim.new(0, 2)
redeemCorner.Parent = redeemBtn

local redeemStroke = Instance.new("UIStroke")
redeemStroke.Color = COL_NEON
redeemStroke.Thickness = 1.5
redeemStroke.Transparency = 0.5
redeemStroke.Parent = redeemBtn

-- Key Link button
local keyLinkBtn = Instance.new("TextButton")
keyLinkBtn.Size = UDim2.new(1, -24, 0, 38)
keyLinkBtn.Position = UDim2.new(0, 12, 0, 156)
keyLinkBtn.BackgroundColor3 = COL_BTN
keyLinkBtn.BorderSizePixel = 0
keyLinkBtn.Font = Enum.Font.Code
keyLinkBtn.Text = ">_ Key Link"
keyLinkBtn.TextColor3 = COL_TEXT
keyLinkBtn.TextSize = 14
keyLinkBtn.ZIndex = 51
keyLinkBtn.Parent = authOverlay

local keyLinkCorner = Instance.new("UICorner")
keyLinkCorner.CornerRadius = UDim.new(0, 2)
keyLinkCorner.Parent = keyLinkBtn

local keyLinkStroke = Instance.new("UIStroke")
keyLinkStroke.Color = COL_NEON_CYAN
keyLinkStroke.Thickness = 1.5
keyLinkStroke.Transparency = 0.5
keyLinkStroke.Parent = keyLinkBtn

-- Auth message label
local authMsg = Instance.new("TextLabel")
authMsg.Size = UDim2.new(1, -24, 0, 24)
authMsg.Position = UDim2.new(0, 12, 0, 206)
authMsg.BackgroundTransparency = 1
authMsg.Font = Enum.Font.Code
authMsg.Text = ""
authMsg.TextColor3 = COL_TEXT_DIM
authMsg.TextSize = 12
authMsg.TextXAlignment = Enum.TextXAlignment.Left
authMsg.ZIndex = 51
authMsg.Parent = authOverlay

-- Redeem Key logic
redeemBtn.MouseButton1Click:Connect(function()
	local enteredKey = keyInput.Text
	if enteredKey == ACCESS_KEY then
		isAuthed = true
		authOverlay.Visible = false
		print("[SpoofInternal-V1] :: ACCESS GRANTED ::")
	else
		authMsg.Text = "// Clé invalide."
		authMsg.TextColor3 = Color3.fromRGB(255, 80, 80)
		keyInput.Text = ""
	end
end)

-- Key Link logic
keyLinkBtn.MouseButton1Click:Connect(function()
	local link = "https://discord.gg/qebc4SAF"
	pcall(function()
		if setclipboard then
			setclipboard(link)
		elseif writeclipboard then
			writeclipboard(link)
		end
	end)
	authMsg.Text = "// Lien Discord copié dans le presse-papiers"
	authMsg.TextColor3 = COL_NEON_CYAN
end)

-- ─── Blinking cursor on title ───
task.spawn(function()
	while true do
		title.Text = "_> SpoofInternal-V1|"
		task.wait(0.5)
		title.Text = "_> SpoofInternal-V1 "
		task.wait(0.5)
	end
end)

-- ─── Execute logic ───
local function executeCode()
	if not isAuthed then
		warn("[SpoofInternal-V1] :: ACCESS DENIED :: Clé requise.")
		return
	end
	local code = sourceBox.Text
	if code == "" or code:match("^%s*$") then
		warn("[SpoofInternal-V1] :: ERROR :: Aucun code à exécuter.")
		return
	end
	
	local fn, loadErr = loadstring(code)
	if not fn then
		warn("[SpoofInternal-V1] :: SYNTAX ERROR :: " .. tostring(loadErr))
		return
	end
	
	local ok, runErr = pcall(fn)
	if ok then
		print("[SpoofInternal-V1] :: EXEC SUCCESS ::")
	else
		warn("[SpoofInternal-V1] :: RUNTIME ERROR :: " .. tostring(runErr))
	end
end

-- ─── Button connections ───
executeBtn.MouseButton1Click:Connect(executeCode)

clearBtn.MouseButton1Click:Connect(function()
	sourceBox.Text = ""
end)

-- ─── Hover effects ───
local function setupHover(btn, normalColor, hoverColor)
	local stroke = btn:FindFirstChildOfClass("UIStroke")
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = hoverColor}):Play()
		if stroke then
			TweenService:Create(stroke, TweenInfo.new(0.15), {Transparency = 0.1, Thickness = 2.5}):Play()
		end
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = normalColor}):Play()
		if stroke then
			TweenService:Create(stroke, TweenInfo.new(0.15), {Transparency = 0.5, Thickness = 1.5}):Play()
		end
	end)
end

setupHover(executeBtn, COL_EXEC, COL_EXEC_HOVER)
setupHover(clearBtn, COL_CLEAR, COL_CLEAR_HOVER)
setupHover(closeBtn, COL_CLOSE, COL_CLOSE_HOVER)
setupHover(simpleGuiBtn, COL_BTN, COL_BTN_HOVER)
setupHover(simpleCloseBtn, COL_CLOSE, COL_CLOSE_HOVER)
setupHover(iyBtn, COL_EXEC, COL_EXEC_HOVER)
setupHover(dexBtn, COL_BTN, COL_BTN_HOVER)
setupHover(redeemBtn, COL_EXEC, COL_EXEC_HOVER)
setupHover(keyLinkBtn, COL_BTN, COL_BTN_HOVER)

-- ─── Close button + visibility state ───
local isVisible = true

closeBtn.MouseButton1Click:Connect(function()
	isVisible = false
	main.Visible = false
end)

-- ─── Dragging (direct, no nested scripts) ───
local dragging = false
local dragStart, startPos

topbar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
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

topbar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		if dragging then
			local delta = input.Position - dragStart
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end
end)

-- ─── Keyboard shortcuts (F8 toggle, Ctrl+Enter execute) ───
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	-- F8: toggle console
	if input.KeyCode == Enum.KeyCode.F8 then
		isVisible = not isVisible
		main.Visible = isVisible
	end
	
	-- Ctrl+Enter: execute code
	if input.KeyCode == Enum.KeyCode.Return and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
		executeCode()
	end
end)

-- ─── Startup ───
print("[SpoofInternal-V1] :: SYSTEM READY :: Ctrl+Entrée = EXEC | F8 = TOGGLE")

-- ─── SimpleGUI connections ───
simpleGuiBtn.MouseButton1Click:Connect(function()
	simpleGui.Visible = true
end)

simpleCloseBtn.MouseButton1Click:Connect(function()
	simpleGui.Visible = false
end)

iyBtn.MouseButton1Click:Connect(function()
	local ok, err = pcall(function()
		loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Infinite-Yield-43437"))()
	end)
	if not ok then
		warn("[SpoofInternal-V1] Infinite Yield error: " .. tostring(err))
	end
end)

dexBtn.MouseButton1Click:Connect(function()
	local ok, err = pcall(function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/Diffone7/r/refs/heads/main/tsb/dex"))()
	end)
	if not ok then
		warn("[SpoofInternal-V1] Dex Explorer error: " .. tostring(err))
	end
end)

-- SimpleGUI dragging
local sDragging = false
local sDragStart, sStartPos

simpleTopbar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		sDragging = true
		sDragStart = input.Position
		sStartPos = simpleGui.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				sDragging = false
			end
		end)
	end
end)

simpleTopbar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		if sDragging then
			local delta = input.Position - sDragStart
			simpleGui.Position = UDim2.new(sStartPos.X.Scale, sStartPos.X.Offset + delta.X, sStartPos.Y.Scale, sStartPos.Y.Offset + delta.Y)
		end
	end
end)