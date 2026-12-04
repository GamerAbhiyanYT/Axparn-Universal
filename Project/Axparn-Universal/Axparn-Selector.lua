--[[
    Copyright (c) GamerAbhiyan. All rights reserved.
]]

local SOURCES = {
	{
		Key     = "WindUI",
		Name    = "Wind UI",
		Desc    = "Neon panel · tabs & sections",
		Url     = "https://raw.githubusercontent.com/GamerAbhiyanYT/Axparn-Universal/refs/heads/main/Project/Axparn-Universal/Axparn-WindUI.lua",
		Accent  = Color3.fromRGB(10, 132, 255),
		Accent2 = Color3.fromRGB(0, 224, 255),
	},
	{
		Key     = "MacOS",
		Name    = "macOS",
		Desc    = "Glass window · traffic lights",
		IsNew   = true,
		Url     = "https://raw.githubusercontent.com/GamerAbhiyanYT/Axparn-Universal/refs/heads/main/Project/Axparn-Universal/Axparn-MacOS.lua",
		Accent  = Color3.fromRGB(191, 90, 242),
		Accent2 = Color3.fromRGB(255, 90, 170),
	},
}

local W          = 380
local H          = 206
local H_MIN      = 46
local RADIUS     = 22
local TITLEBAR   = 44

local GLASS_RIM_IMAGE  = "rbxassetid://131126436897551"
local GLASS_RIM_RADIUS = 310

local WHITE   = Color3.new(1, 1, 1)
local MUTED   = Color3.fromRGB(178, 186, 204)
local RED     = Color3.fromRGB(255, 95, 87)
local GREEN   = Color3.fromRGB(70, 235, 150)
local BLUE    = Color3.fromRGB(10, 132, 255)
local VIOLET  = Color3.fromRGB(191, 90, 242)

local DOT_RED    = Color3.fromHex("#FF5F57")
local DOT_YELLOW = Color3.fromHex("#FEBC2E")
local DOT_GREEN  = Color3.fromHex("#28C840")

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Lighting         = game:GetService("Lighting")

local GUI_NAME  = "AxparnSelector"
local BLUR_NAME = "AxparnSelectorBlur"

local function create(class, props, children)
	local inst = Instance.new(class)
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then
			parent = v
		else
			inst[k] = v
		end
	end
	for _, child in ipairs(children or {}) do
		child.Parent = inst
	end
	inst.Parent = parent
	return inst
end

local function tween(inst, time, props, style, dir)
	local tw = TweenService:Create(
		inst,
		TweenInfo.new(time, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		props
	)
	tw:Play()
	return tw
end

local function loop(inst, time, props, style, reverses, delay)
	local tw = TweenService:Create(
		inst,
		TweenInfo.new(time, style or Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, reverses or false, delay or 0),
		props
	)
	tw:Play()
	return tw
end

local function seq(...)
	return ColorSequence.new({ ... })
end

local function kp(t, c)
	return ColorSequenceKeypoint.new(t, c)
end

local function nseq(...)
	local pts = {}
	for _, p in ipairs({ ... }) do
		table.insert(pts, NumberSequenceKeypoint.new(p[1], p[2]))
	end
	return NumberSequence.new(pts)
end

do
	local roots = {}
	pcall(function() if gethui then table.insert(roots, gethui()) end end)
	pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
	pcall(function() table.insert(roots, Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")) end)
	for _, r in ipairs(roots) do
		pcall(function()
			local old = r:FindFirstChild(GUI_NAME)
			if old then old:Destroy() end
		end)
	end
	pcall(function()
		local b = Lighting:FindFirstChild(BLUR_NAME)
		if b then b:Destroy() end
	end)
end

local gui = create("ScreenGui", {
	Name = GUI_NAME,
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})

do
	local mounted = false
	if gethui then
		mounted = pcall(function() gui.Parent = gethui() end) and gui.Parent ~= nil
	end
	if not mounted then
		mounted = pcall(function() gui.Parent = game:GetService("CoreGui") end) and gui.Parent ~= nil
	end
	if not mounted then
		gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	end
end

local alive = true
local connections = {}
local function track(conn)
	table.insert(connections, conn)
	return conn
end

local container = create("Frame", {
	Name = "Container",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(W, H),
	BackgroundTransparency = 1,
	Parent = gui,
})

local zoomValue = create("NumberValue", { Value = 1 })
local fitScale = create("UIScale", { Parent = container })
local function fit()
	local vp = gui.AbsoluteSize
	if vp.X > 0 and vp.Y > 0 then
		local base = math.clamp(math.min(vp.X / (W + 40), vp.Y / (H + 40)), 0.55, 1)
		fitScale.Scale = base * zoomValue.Value
	end
end
fit()
track(gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit))
track(zoomValue:GetPropertyChangedSignal("Value"):Connect(fit))

local windowCorners = {}
local function corner(parent, radius)
	local c = create("UICorner", { CornerRadius = UDim.new(0, radius or RADIUS), Parent = parent })
	table.insert(windowCorners, c)
	return c
end

local shadows = {}
for _, s in ipairs({ { 6, 0.93 }, { 16, 0.955 }, { 28, 0.975 } }) do
	local f = create("Frame", {
		Name = "Shadow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 8),
		Size = UDim2.new(1, s[1], 1, s[1]),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 0,
		Parent = container,
	})
	corner(f, RADIUS + s[1] / 2)
	table.insert(shadows, { Frame = f, Target = s[2] })
end

local edgeStroke = create("UIStroke", {
	Color = Color3.new(0, 0, 0),
	Thickness = 2.4,
	Transparency = 1,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
})
local edge = create("Frame", {
	Name = "Edge",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 1,
	Parent = container,
}, { edgeStroke })
corner(edge)

local outlineStroke = create("UIStroke", {
	Color = WHITE,
	Thickness = 1,
	Transparency = 1,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	LineJoinMode = Enum.LineJoinMode.Round,
}, {
	create("UIGradient", {
		Rotation = 45,
		Transparency = nseq({ 0, 0.9 }, { 0.5, 0.97 }, { 1, 0.9 }),
	}),
})
local outline = create("Frame", {
	Name = "AmbientOutline",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 60,
	Parent = container,
}, { outlineStroke })
corner(outline)

local root = create("CanvasGroup", {
	Name = "Root",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	GroupTransparency = 1,
	ZIndex = 2,
	Parent = container,
})
corner(root)
local rootScale = create("UIScale", { Scale = 0.92, Parent = root })

create("Frame", {
	Name = "Base",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.fromRGB(22, 24, 32),
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	ZIndex = 0,
	Parent = root,
})

local function orb(color, px, py, size, driftX, driftY, time)
	local holder = create("Frame", {
		Name = "Orb",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(px, py),
		Size = UDim2.fromOffset(size, size),
		BackgroundTransparency = 1,
		ZIndex = 1,
		Parent = root,
	})
	for _, r in ipairs({ { 1, 0.965 }, { 0.78, 0.945 }, { 0.56, 0.92 }, { 0.34, 0.88 } }) do
		create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromScale(r[1], r[1]),
			BackgroundColor3 = color,
			BackgroundTransparency = r[2],
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = holder,
		}, { create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
	end
	loop(holder, time, { Position = UDim2.fromScale(px + driftX, py + driftY) }, Enum.EasingStyle.Sine, true)
end
orb(BLUE, 0.1, 0.2, 190, 0.14, 0.2, 6.2)
orb(VIOLET, 0.9, 0.85, 200, -0.16, -0.2, 7.4)

create("Frame", {
	Name = "Tint",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = WHITE,
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = root,
}, {
	create("UIGradient", {
		Rotation = 55,
		Transparency = nseq({ 0, 0.9 }, { 0.45, 0.975 }, { 1, 0.94 }),
	}),
})

local sheen = create("Frame", {
	Name = "Sheen",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(-0.25, 0.5),
	Size = UDim2.fromOffset(60, 360),
	Rotation = 24,
	BackgroundColor3 = WHITE,
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	ZIndex = 3,
	Parent = root,
}, {
	create("UIGradient", {
		Transparency = nseq({ 0, 1 }, { 0.5, 0.9 }, { 1, 1 }),
	}),
})
loop(sheen, 1.4, { Position = UDim2.fromScale(1.25, 0.5) }, Enum.EasingStyle.Quad, false, 3.6)

local RIM_SEQ     = nseq({ 0, 0.8 }, { 0.35, 1 }, { 0.6, 0.9 }, { 0.85, 0.25 }, { 1, 0 })
local OUTLINE_SEQ = nseq({ 0, 0.82 }, { 0.3, 1 }, { 0.58, 1 }, { 0.84, 0.2 }, { 1, 0 })

local function buildLight(name, zRim, zOutline)
	local L = { Name = name }
	L.RimGrad = create("UIGradient", { Rotation = 45, Transparency = RIM_SEQ })
	L.Rim = create("ImageLabel", {
		Name = name .. "Rim",
		Image = GLASS_RIM_IMAGE,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(512, 512, 512, 512),
		SliceScale = RADIUS / GLASS_RIM_RADIUS,
		BackgroundTransparency = 1,
		ImageColor3 = WHITE,
		ImageTransparency = 1,
		Visible = false,
		Size = UDim2.fromScale(1, 1),
		ZIndex = zRim,
		Parent = root,
	}, { L.RimGrad })

	L.StrokeGrad = create("UIGradient", { Rotation = 45, Transparency = OUTLINE_SEQ })
	L.Stroke = create("UIStroke", {
		Color = WHITE,
		Thickness = 1.6,
		Transparency = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		LineJoinMode = Enum.LineJoinMode.Round,
	}, { L.StrokeGrad })
	L.Outline = create("Frame", {
		Name = name .. "Outline",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = zOutline,
		Parent = container,
	}, { L.Stroke })
	corner(L.Outline)
	return L
end

local lightSun  = buildLight("Sun", 20, 62)
local lightMoon = buildLight("Moon", 21, 63)

local titlebar = create("Frame", {
	Name = "Titlebar",
	Size = UDim2.new(1, 0, 0, TITLEBAR),
	BackgroundTransparency = 1,
	Active = true,
	ZIndex = 5,
	Parent = root,
})

create("Frame", {
	Name = "TitleSeparator",
	Position = UDim2.fromOffset(0, TITLEBAR),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = WHITE,
	BackgroundTransparency = 0.92,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = root,
})

create("TextLabel", {
	Name = "Title",
	Text = "<b>Axparn</b> Universal",
	RichText = true,
	Font = Enum.Font.GothamMedium,
	TextSize = 13,
	TextColor3 = WHITE,
	TextTransparency = 0.12,
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.fromOffset(160, 20),
	ZIndex = 6,
	Parent = titlebar,
})

local glyphs = {}
local hoverCount = 0
local function showGlyphs(on)
	for _, g in ipairs(glyphs) do
		tween(g, 0.12, { TextTransparency = on and 0.18 or 1 })
	end
end

local function trafficLight(index, color, glyphText, onClick)
	local hit = create("TextButton", {
		Name = "Traffic" .. index,
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(10 + (index - 1) * 20, 7),
		Size = UDim2.fromOffset(24, 30),
		ZIndex = 8,
		Parent = titlebar,
	})
	local dotScale = create("UIScale", { Scale = 1 })
	local dotFrame = create("Frame", {
		Name = "Dot",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundColor3 = WHITE,
		ZIndex = 9,
		Parent = hit,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		create("UIGradient", {
			Rotation = 90,
			Color = seq(kp(0, color:Lerp(WHITE, 0.28)), kp(1, color)),
		}),
		create("UIStroke", {
			Color = Color3.new(0, 0, 0),
			Transparency = 0.76,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
		dotScale,
	})
	create("Frame", {
		Position = UDim2.fromOffset(2, 1),
		Size = UDim2.fromOffset(8, 4),
		BackgroundColor3 = WHITE,
		BackgroundTransparency = 0.6,
		BorderSizePixel = 0,
		ZIndex = 10,
		Parent = dotFrame,
	}, { create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

	local glyph = create("TextLabel", {
		Text = glyphText,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Color3.fromRGB(36, 18, 16),
		TextTransparency = 1,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 11,
		Parent = dotFrame,
	})
	table.insert(glyphs, glyph)

	hit.MouseEnter:Connect(function()
		hoverCount += 1
		showGlyphs(true)
	end)
	hit.MouseLeave:Connect(function()
		hoverCount = math.max(0, hoverCount - 1)
		if hoverCount == 0 then showGlyphs(false) end
	end)
	hit.MouseButton1Down:Connect(function()
		tween(dotScale, 0.12, { Scale = 0.86 })
	end)
	hit.InputEnded:Connect(function()
		tween(dotScale, 0.16, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
	end)
	hit.Activated:Connect(onClick)
	return hit
end

create("Frame", {
	Name = "FooterSeparator",
	Position = UDim2.new(0, 16, 0, 178),
	Size = UDim2.new(1, -32, 0, 1),
	BackgroundColor3 = WHITE,
	BackgroundTransparency = 0.92,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = root,
})

local dot = create("Frame", {
	Size = UDim2.fromOffset(6, 6),
	Position = UDim2.fromOffset(20, 189),
	BackgroundColor3 = BLUE,
	ZIndex = 6,
	Parent = root,
}, { create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
loop(dot, 1, { BackgroundTransparency = 0.7 }, Enum.EasingStyle.Sine, true)

local statusLabel = create("TextLabel", {
	Name = "Status",
	Text = "Select an interface to launch",
	Font = Enum.Font.GothamMedium,
	TextSize = 11,
	TextColor3 = MUTED,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(32, 184),
	Size = UDim2.new(1, -170, 0, 16),
	ZIndex = 6,
	Parent = root,
})

create("TextLabel", {
	Name = "Copyright",
	Text = "© GamerAbhiyan",
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextColor3 = Color3.fromRGB(140, 150, 172),
	TextXAlignment = Enum.TextXAlignment.Right,
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -20, 0, 184),
	Size = UDim2.fromOffset(120, 16),
	ZIndex = 6,
	Parent = root,
})

local function setStatus(text, color)
	statusLabel.Text = text
	tween(statusLabel, 0.25, { TextColor3 = color or MUTED })
	tween(dot, 0.25, { BackgroundColor3 = color or BLUE })
end

local busy = false
local closing = false

local function buildIcon(key, parent, a, b)
	local icon = create("Frame", {
		Name = "Icon",
		Position = UDim2.fromOffset(12, 10),
		Size = UDim2.fromOffset(36, 36),
		BackgroundColor3 = WHITE,
		ZIndex = 8,
		Parent = parent,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 10) }),
		create("UIGradient", { Rotation = 60, Color = seq(kp(0, a), kp(1, b)) }),
		create("UIStroke", { Color = WHITE, Transparency = 0.6, Thickness = 1 }),
	})

	if key == "WindUI" then
		for i, w in ipairs({ 20, 14, 17 }) do
			create("Frame", {
				Position = UDim2.fromOffset(8, 9 + (i - 1) * 7),
				Size = UDim2.fromOffset(w, 3),
				BackgroundColor3 = WHITE,
				BackgroundTransparency = (i == 1) and 0.05 or 0.25,
				BorderSizePixel = 0,
				ZIndex = 9,
				Parent = icon,
			}, { create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
		end
	else
		for i, c in ipairs({ DOT_RED, DOT_YELLOW, DOT_GREEN }) do
			create("Frame", {
				Position = UDim2.fromOffset(7 + (i - 1) * 7, 7),
				Size = UDim2.fromOffset(5, 5),
				BackgroundColor3 = c,
				ZIndex = 9,
				Parent = icon,
			}, { create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
		end
		create("Frame", {
			Position = UDim2.fromOffset(7, 16),
			Size = UDim2.fromOffset(22, 13),
			BackgroundColor3 = WHITE,
			BackgroundTransparency = 0.5,
			BorderSizePixel = 0,
			ZIndex = 9,
			Parent = icon,
		}, { create("UICorner", { CornerRadius = UDim.new(0, 3) }) })
	end

	create("Frame", {
		Position = UDim2.fromOffset(5, 2),
		Size = UDim2.fromOffset(18, 6),
		BackgroundColor3 = WHITE,
		BackgroundTransparency = 0.68,
		BorderSizePixel = 0,
		ZIndex = 10,
		Parent = icon,
	}, { create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
end

local cards = {}

local function buildCard(def, y)
	local scale = create("UIScale", { Scale = 1 })

	local stroke = create("UIStroke", {
		Color = WHITE,
		Thickness = 1,
		Transparency = 0.86,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})

	local btn = create("TextButton", {
		Name = def.Key,
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = WHITE,
		BackgroundTransparency = 0.91,
		Position = UDim2.fromOffset(14, y),
		Size = UDim2.new(1, -28, 0, 56),
		ZIndex = 6,
		Parent = root,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 14) }),
		stroke,
		scale,
	})

	create("Frame", {
		Position = UDim2.fromOffset(3, 2),
		Size = UDim2.new(1, -6, 0.5, -2),
		BackgroundColor3 = WHITE,
		BorderSizePixel = 0,
		ZIndex = 7,
		Parent = btn,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 12) }),
		create("UIGradient", { Rotation = 90, Transparency = nseq({ 0, 0.86 }, { 1, 1 }) }),
	})

	local selection = create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = def.Accent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 7,
		Parent = btn,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 14) }),
		create("UIGradient", {
			Rotation = 0,
			Transparency = nseq({ 0, 0 }, { 1, 0.45 }),
		}),
	})

	buildIcon(def.Key, btn, def.Accent, def.Accent2)

	local lightRims = {}
	for _, lname in ipairs({ "Sun", "Moon" }) do
		local grad = create("UIGradient", {
			Rotation = 45,
			Transparency = nseq({ 0, 0.8 }, { 0.3, 1 }, { 0.58, 1 }, { 0.84, 0.25 }, { 1, 0 }),
		})
		local strokeL = create("UIStroke", {
			Color = WHITE,
			Thickness = 1.4,
			Transparency = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, { grad })
		local fr = create("Frame", {
			Name = "LightRim" .. lname,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 12,
			Parent = btn,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 14) }),
			strokeL,
		})
		lightRims[lname] = { Frame = fr, Stroke = strokeL, Grad = grad }
	end

	create("TextLabel", {
		Text = def.Name,
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		TextColor3 = WHITE,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(60, 10),
		Size = UDim2.new(1, -100, 0, 18),
		ZIndex = 9,
		Parent = btn,
	})

	if def.IsNew then
		local newScale = create("UIScale", { Scale = 1 })
		create("Frame", {
			Name = "NewBadge",
			Position = UDim2.fromOffset(112, 11),
			Size = UDim2.fromOffset(34, 16),
			BackgroundColor3 = WHITE,
			BorderSizePixel = 0,
			ZIndex = 10,
			Parent = btn,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			create("UIGradient", { Rotation = 0, Color = seq(kp(0, def.Accent), kp(1, def.Accent2)) }),
			create("UIStroke", { Color = WHITE, Transparency = 0.55, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
			create("TextLabel", {
				Text = "NEW",
				Font = Enum.Font.GothamBold,
				TextSize = 9,
				TextColor3 = WHITE,
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				ZIndex = 11,
			}),
			newScale,
		})
		loop(newScale, 0.9, { Scale = 1.1 }, Enum.EasingStyle.Sine, true)
	end

	create("TextLabel", {
		Text = def.Desc,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextColor3 = MUTED,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(60, 29),
		Size = UDim2.new(1, -100, 0, 16),
		ZIndex = 9,
		Parent = btn,
	})

	local chevron = create("TextLabel", {
		Text = "›",
		Font = Enum.Font.GothamMedium,
		TextSize = 24,
		TextColor3 = WHITE,
		TextTransparency = 0.5,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, -2),
		Size = UDim2.fromOffset(16, 28),
		ZIndex = 9,
		Parent = btn,
	})

	local track = create("Frame", {
		Visible = false,
		Position = UDim2.new(0, 60, 1, -7),
		Size = UDim2.new(1, -100, 0, 2),
		BackgroundColor3 = WHITE,
		BackgroundTransparency = 0.85,
		ClipsDescendants = true,
		ZIndex = 9,
		Parent = btn,
	}, { create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
	local sweep = create("Frame", {
		Position = UDim2.fromScale(-0.4, 0),
		Size = UDim2.fromScale(0.4, 1),
		BackgroundColor3 = WHITE,
		ZIndex = 10,
		Parent = track,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		create("UIGradient", { Color = seq(kp(0, def.Accent), kp(1, def.Accent2)) }),
	})
	local sweepTween = TweenService:Create(
		sweep,
		TweenInfo.new(0.85, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
		{ Position = UDim2.fromScale(1, 0) }
	)

	local card = { Button = btn, Def = def, LightRims = lightRims }

	function card.StartLoading()
		track.Visible = true
		sweep.Position = UDim2.fromScale(-0.4, 0)
		sweepTween:Play()
		tween(stroke, 0.25, { Color = def.Accent, Transparency = 0.2 })
		tween(selection, 0.25, { BackgroundTransparency = 0.8 })
	end
	function card.StopLoading()
		sweepTween:Cancel()
		track.Visible = false
		tween(stroke, 0.25, { Color = WHITE, Transparency = 0.86 })
		tween(selection, 0.25, { BackgroundTransparency = 1 })
	end

	btn.MouseEnter:Connect(function()
		if busy then return end
		tween(btn, 0.2, { BackgroundTransparency = 0.86 })
		tween(selection, 0.2, { BackgroundTransparency = 0.78 })
		tween(stroke, 0.2, { Color = def.Accent, Transparency = 0.35 })
		tween(chevron, 0.2, { Position = UDim2.new(1, -8, 0.5, -2), TextTransparency = 0.1 })
	end)
	btn.MouseLeave:Connect(function()
		if busy then return end
		tween(btn, 0.3, { BackgroundTransparency = 0.91 })
		tween(selection, 0.3, { BackgroundTransparency = 1 })
		tween(stroke, 0.3, { Color = WHITE, Transparency = 0.86 })
		tween(chevron, 0.3, { Position = UDim2.new(1, -12, 0.5, -2), TextTransparency = 0.5 })
		tween(scale, 0.25, { Scale = 1 })
	end)
	btn.MouseButton1Down:Connect(function()
		if busy then return end
		tween(scale, 0.12, { Scale = 0.98 })
		tween(selection, 0.12, { BackgroundTransparency = 0.68 })
	end)
	btn.MouseButton1Up:Connect(function()
		tween(scale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
	end)

	table.insert(cards, card)
	return card
end

buildCard(SOURCES[1], 54)
buildCard(SOURCES[2], 116)

local function destroyAll()
	alive = false
	for _, c in ipairs(connections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(connections)
	pcall(function() zoomValue:Destroy() end)
	if gui then pcall(function() gui:Destroy() end) end
end

local function close()
	if closing then return end
	closing = true
	tween(rootScale, 0.3, { Scale = 0.94 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	tween(root, 0.25, { GroupTransparency = 1 })
	tween(outlineStroke, 0.25, { Transparency = 1 })
	tween(edgeStroke, 0.25, { Transparency = 1 })
	for _, s in ipairs(shadows) do
		tween(s.Frame, 0.25, { BackgroundTransparency = 1 })
	end
	task.delay(0.4, destroyAll)
end

local minimized = false
local zoomed = false

local function toggleMinimize()
	if closing then return end
	minimized = not minimized
	local newH = minimized and H_MIN or H
	local shift = (H - H_MIN) / 2 * fitScale.Scale
	local delta = minimized and -shift or shift
	local p = container.Position
	tween(container, 0.4, {
		Size = UDim2.fromOffset(W, newH),
		Position = UDim2.new(p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset + delta + (minimized and 0 or 0)),
	}, Enum.EasingStyle.Quint)
end

local function toggleZoom()
	if closing then return end
	zoomed = not zoomed
	tween(zoomValue, 0.35, { Value = zoomed and 1.14 or 1 }, Enum.EasingStyle.Quint)
end

trafficLight(1, DOT_RED, "×", close)
trafficLight(2, DOT_YELLOW, "–", toggleMinimize)
trafficLight(3, DOT_GREEN, "+", toggleZoom)

local function launch(card)
	if busy or closing then return end
	busy = true
	local def = card.Def

	card.StartLoading()
	setStatus("Fetching " .. def.Name .. "...", BLUE)

	local function fail(msg)
		card.StopLoading()
		setStatus(msg, RED)
		busy = false
		task.delay(3, function()
			if alive and not busy and not closing then
				setStatus("Select an interface to launch", MUTED)
			end
		end)
	end

	task.spawn(function()
		local okGet, src = pcall(function()
			return game:HttpGet(def.Url)
		end)
		if not okGet or type(src) ~= "string" or #src == 0 then
			return fail("Download failed - check your connection")
		end

		local fn, err = loadstring(src)
		if not fn then
			return fail("Script error: " .. tostring(err):sub(1, 40))
		end

		setStatus("Launching " .. def.Name .. "...", VIOLET)

		local failed = false
		task.spawn(function()
			local okRun, runErr = pcall(fn)
			if not okRun then
				failed = true
				fail("Runtime error: " .. tostring(runErr):sub(1, 40))
			end
		end)

		task.wait(0.6)
		if not failed then
			card.StopLoading()
			setStatus(def.Name .. " launched", GREEN)
			task.wait(0.35)
			close()
		end
	end)
end

for _, card in ipairs(cards) do
	card.Button.Activated:Connect(function()
		launch(card)
	end)
end

local dragging, dragStart, startPos = false, nil, nil

titlebar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = container.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

track(UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		local d = input.Position - dragStart
		container.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + d.X,
			startPos.Y.Scale, startPos.Y.Offset + d.Y
		)
	end
end))

local LIGHT = {
	Window  = 0.7,
	Outline = 0.85,
	Rows    = 0.85,
}
local SUN_WARM   = Color3.fromRGB(255, 241, 214)
local SUN_LOW    = Color3.fromRGB(255, 162, 96)
local MOON_COLOR = Color3.fromRGB(184, 208, 255)

local function smoothstep(a0, b0, x)
	local t = math.clamp((x - a0) / (b0 - a0), 0, 1)
	return t * t * (3 - 2 * t)
end

local function lerpAngle(a0, b0, t)
	local d = ((b0 - a0 + 180) % 360) - 180
	return a0 + d * t
end

local function newLightState()
	return { init = false, angle = 45, intensity = 0, facing = 0, strength = 0, color = WHITE }
end
local lightState = { Sun = newLightState(), Moon = newLightState() }
local lightFade = 1

local function updateLightState(st, isMoon, dir, camCF, dt)
	local rel = camCF:VectorToObjectSpace(dir)
	local look = -rel.Z
	local facing = math.clamp((look + 1) / 2, 0, 1)
	local vis = smoothstep(-0.06, 0.22, dir.Y)
	if isMoon then
		vis *= 0.65
	end
	local ang = math.deg(math.atan2(-rel.Y, rel.X))
	local sl = math.sqrt(rel.X * rel.X + rel.Y * rel.Y)

	if not st.init then
		st.init = true
		st.angle = ang
		st.facing = facing
	end

	local k = 1 - math.exp(-dt * 10)
	st.facing += (facing - st.facing) * k
	st.intensity += (vis - st.intensity) * k
	if sl > 0.04 then
		st.angle = lerpAngle(st.angle, ang, k)
	end
	st.strength = st.intensity * (0.3 + 0.7 * st.facing)
	st.color = isMoon and MOON_COLOR or SUN_LOW:Lerp(SUN_WARM, smoothstep(0.02, 0.45, dir.Y))
end

local function applyLight(L, st)
	local uiA = LIGHT.Window * st.strength * lightFade
	local uiVis = uiA > 0.003 and not minimized
	if L.Rim.Visible ~= uiVis then
		L.Rim.Visible = uiVis
	end
	if uiVis then
		L.Rim.ImageTransparency = 1 - math.clamp(uiA, 0, 1)
		L.Rim.ImageColor3 = st.color
		L.RimGrad.Rotation = st.angle
	end

	local olA = LIGHT.Outline * st.strength * lightFade
	local olVis = olA > 0.003
	if L.Outline.Visible ~= olVis then
		L.Outline.Visible = olVis
	end
	if olVis then
		L.Stroke.Color = st.color
		L.Stroke.Transparency = 1 - math.clamp(olA, 0, 1)
		L.StrokeGrad.Rotation = st.angle
	end

	local rowA = LIGHT.Rows * st.strength * lightFade
	local rowVis = rowA > 0.003
	for _, card in ipairs(cards) do
		local R = card.LightRims[L.Name]
		if R.Frame.Visible ~= rowVis then
			R.Frame.Visible = rowVis
		end
		if rowVis then
			R.Stroke.Color = st.color
			R.Stroke.Transparency = 1 - math.clamp(rowA, 0, 1)
			R.Grad.Rotation = st.angle
		end
	end
end

track(RunService.RenderStepped:Connect(function(dt)
	if closing then
		lightFade = math.max(0, lightFade - dt / 0.25)
	end

	local cam = workspace.CurrentCamera
	if cam then
		local okS, sunDir = pcall(Lighting.GetSunDirection, Lighting)
		local okM, moonDir = pcall(Lighting.GetMoonDirection, Lighting)
		if okS then updateLightState(lightState.Sun, false, sunDir, cam.CFrame, dt) end
		if okM then updateLightState(lightState.Moon, true, moonDir, cam.CFrame, dt) end
	end

	applyLight(lightSun, lightState.Sun)
	applyLight(lightMoon, lightState.Moon)
end))

tween(rootScale, 0.5, { Scale = 1 }, Enum.EasingStyle.Back)
tween(root, 0.4, { GroupTransparency = 0 })
tween(outlineStroke, 0.5, { Transparency = 0 })
tween(edgeStroke, 0.5, { Transparency = 0.6 })
for _, s in ipairs(shadows) do
	tween(s.Frame, 0.6, { BackgroundTransparency = s.Target })
end
