-- 启动静默：构建期的回调通知全部丢弃，只留开场一条
_G.__wuiQuiet = true

-- ===================== 启动卡（WindUI 分支专用） =====================
-- 右下角小卡片：显示加载阶段 / 缓存命中 / 来源 / 耗时，成功后自动淡出
-- 不依赖任何 UI 库，纯 Instance 构建；CoreGui 被禁时自动退到 PlayerGui

local function CreateStartCard()
	local Players = game:GetService("Players")
	local TweenService = game:GetService("TweenService")
	local LP = Players.LocalPlayer

	local parent = nil
	local okCore, coreGui = pcall(function()
		return game:GetService("CoreGui")
	end)
	if okCore and coreGui then
		local okSet = pcall(function()
			local g = Instance.new("ScreenGui")
			g.Name = "FatalApesStartCard"
			g.ResetOnSpawn = false
			g.IgnoreGuiInset = true
			g.DisplayOrder = 999999
			g.Parent = coreGui
			parent = g
		end)
		if not okSet then parent = nil end
	end
	if not parent then
		local pg = LP:WaitForChild("PlayerGui")
		local g = Instance.new("ScreenGui")
		g.Name = "FatalApesStartCard"
		g.ResetOnSpawn = false
		g.IgnoreGuiInset = true
		g.DisplayOrder = 999999
		g.Parent = pg
		parent = g
	end

	local gui = parent

	local card = Instance.new("Frame")
	card.Name = "Card"
	card.AnchorPoint = Vector2.new(1, 1)
	card.Position = UDim2.new(1, -18, 1, -18)
	card.Size = UDim2.new(0, 296, 0, 74)
	card.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
	card.BackgroundTransparency = 0.08
	card.BorderSizePixel = 0
	card.Parent = gui
	local cc = Instance.new("UICorner", card)
	cc.CornerRadius = UDim.new(0, 12)
	local cs = Instance.new("UIStroke", card)
	cs.Color = Color3.fromRGB(70, 70, 150)
	cs.Thickness = 1

	local dot = Instance.new("Frame", card)
	dot.Size = UDim2.new(0, 8, 0, 8)
	dot.Position = UDim2.new(0, 14, 0, 18)
	dot.BackgroundColor3 = Color3.fromRGB(110, 110, 255)
	dot.BorderSizePixel = 0
	local dc = Instance.new("UICorner", dot)
	dc.CornerRadius = UDim.new(1, 0)

	local title = Instance.new("TextLabel", card)
	title.Size = UDim2.new(1, -44, 0, 18)
	title.Position = UDim2.new(0, 30, 0, 13)
	title.BackgroundTransparency = 1
	title.Text = "致命猿猴 · 启动中"
	title.TextColor3 = Color3.fromRGB(232, 232, 248)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 13
	title.TextXAlignment = Enum.TextXAlignment.Left

	local status = Instance.new("TextLabel", card)
	status.Size = UDim2.new(1, -44, 0, 16)
	status.Position = UDim2.new(0, 30, 0, 31)
	status.BackgroundTransparency = 1
	status.Text = "准备中…"
	status.TextColor3 = Color3.fromRGB(150, 150, 178)
	status.Font = Enum.Font.Gotham
	status.TextSize = 11
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.TextTruncate = Enum.TextTruncate.AtEnd

	local track = Instance.new("Frame", card)
	track.Size = UDim2.new(1, -28, 0, 3)
	track.Position = UDim2.new(0, 14, 1, -12)
	track.BackgroundColor3 = Color3.fromRGB(46, 46, 66)
	track.BorderSizePixel = 0
	local tc = Instance.new("UICorner", track)
	tc.CornerRadius = UDim.new(1, 0)

	local fill = Instance.new("Frame", track)
	fill.Size = UDim2.new(0, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(110, 110, 255)
	fill.BorderSizePixel = 0
	local fc = Instance.new("UICorner", fill)
	fc.CornerRadius = UDim.new(1, 0)

	local spinnerConn = nil
	local function stopSpinner()
		if spinnerConn then
			spinnerConn:Disconnect()
			spinnerConn = nil
		end
	end
	local t0 = os.clock()
	spinnerConn = game:GetService("RunService").Heartbeat:Connect(function()
		local a = (os.clock() - t0) % 1
		dot.BackgroundColor3 = Color3.fromHSV((a * 0.4 + 0.62) % 1, 0.75, 1)
	end)

	local api = {}

	local lastText = "准备中…"

	function api:status(text, progress)
		if not gui.Parent then return end
		lastText = tostring(text or "")
		status.Text = lastText
		if progress then
			fill.Size = UDim2.new(math.clamp(progress, 0, 1), 0, 1, 0)
		end
	end

	-- 只更新右侧耗时，不覆盖当前阶段文字
	function api:elapsed(seconds)
		if not gui.Parent then return end
		status.Text = string.format("%s   %.1fs", lastText, tonumber(seconds) or 0)
	end

	function api:done(meta)
		if not gui.Parent then return end
		stopSpinner()
		dot.BackgroundColor3 = Color3.fromRGB(70, 200, 130)
		fill.BackgroundColor3 = Color3.fromRGB(70, 200, 130)
		fill.Size = UDim2.new(1, 0, 1, 0)
		title.Text = "致命猿猴 · 已就绪"
		status.Text = string.format("%s · %d KB · %d ms", meta.winner or "?", math.floor((meta.bytes or 0) / 1024), meta.ms or 0)
		task.delay(2.4, function()
			if not gui.Parent then return end
			TweenService:Create(card, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
			TweenService:Create(title, TweenInfo.new(0.5), { TextTransparency = 1 }):Play()
			TweenService:Create(status, TweenInfo.new(0.5), { TextTransparency = 1 }):Play()
			TweenService:Create(track, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
			TweenService:Create(fill, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
			TweenService:Create(dot, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
			task.wait(0.55)
			gui:Destroy()
		end)
	end

	function api:fail(text)
		if not gui.Parent then return end
		stopSpinner()
		dot.BackgroundColor3 = Color3.fromRGB(230, 80, 90)
		fill.BackgroundColor3 = Color3.fromRGB(230, 80, 90)
		title.Text = "致命猿猴 · 加载失败"
		status.Text = tostring(text or "网络异常")
	end

	return api
end


-- ===================== WindUI 加载器：本地缓存优先 + 六源并发竞速 =====================
-- 顺序：内存缓存 → 本地文件缓存（命中即秒启动）→ 六源并发，谁先成功用谁 → 写回缓存
-- 缓存放 FatalApesWUI/windui_cache_wind_v1.lua，体积门槛 150KB，读坏了自动忽略
-- 用法：local WindUI, meta = LoadWindUI(18, function(text, progress) end)

local SOURCES = {
	{ name = "仓库 raw",   url = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/wind.lua" },
	{ name = "仓库 jsD",   url = "https://cdn.jsdelivr.net/gh/a15826033104-afk/roblox-Script@main/wind.lua" },
	{ name = "仓库 proxy", url = "https://gh-proxy.com/https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/wind.lua" },
	{ name = "官方 jsD",   url = "https://cdn.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua" },
	{ name = "官方 gcore", url = "https://gcore.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua" },
	{ name = "官方 raw",   url = "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua" },
}

-- 缓存放执行器根目录，不建子文件夹（部分执行器 writefile 不能带目录）
local CACHE_FILE = "windui_cache_wind_v1.lua"
local CACHE_MIN_BYTES = 150000
local CACHE_MIN_ACCEPT = 5000   -- 体积偏小也先试 loadstring，成了就用

local hasFS = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"

local function looksLikeWindUI(v)
	return type(v) == "table" and (type(v.CreateWindow) == "function" or type(v.Window) == "table")
end

-- 返回 body, 说明文字
local function readCache()
	if not hasFS then return nil, "执行器不支持文件读写" end
	local ok, body = pcall(function()
		if isfile(CACHE_FILE) then
			return readfile(CACHE_FILE)
		end
		return nil
	end)
	if not ok then return nil, "读缓存报错：" .. tostring(body) end
	if type(body) ~= "string" then return nil, "无缓存文件" end
	if #body < CACHE_MIN_ACCEPT then return nil, string.format("缓存过小 %dB", #body) end
	return body, string.format("缓存 %d KB", math.floor(#body / 1024))
end

-- 返回 ok, 说明
local function writeCache(body)
	if type(body) ~= "string" or #body < CACHE_MIN_BYTES then return false, "内容过小不写" end
	if not hasFS then return false, "执行器不支持写文件" end
	local ok, err = pcall(writefile, CACHE_FILE, body)
	if not ok then return false, "写入报错：" .. tostring(err) end
	local size = 0
	pcall(function()
		if isfile(CACHE_FILE) then size = #readfile(CACHE_FILE) end
	end)
	if size < CACHE_MIN_BYTES then
		return false, string.format("写入后校验失败 %dB", size)
	end
	return true, string.format("已写入 %d KB", math.floor(size / 1024))
end

-- 单次取文本：先 game:HttpGet（两种签名都试），再退到 request/syn.request
local function rawGet(url)
	local ok, res = pcall(function()
		return game:HttpGet(url, true)
	end)
	if ok and type(res) == "string" then return res end
	ok, res = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and type(res) == "string" then return res end

	local req = (syn and syn.request) or (http and http.request) or http_request or request
	if type(req) == "function" then
		local ok3, resp = pcall(req, { Url = url, Method = "GET" })
		if ok3 and type(resp) == "table" and type(resp.Body) == "string" then
			return resp.Body
		end
	end
	return nil
end

local function fetchWithTimeout(url, seconds)
	local done, body = false, nil
	task.spawn(function()
		local ok, res = pcall(rawGet, url)
		if ok and type(res) == "string" then
			body = res
		end
		done = true
	end)
	local waited = 0
	while not done and waited < seconds do
		task.wait(0.05)
		waited = waited + 0.05
	end
	return body
end

-- ===== 图标包磁盘缓存：WindUI 每次启动都会从 GitHub 顺序拉 6 个图标包（约 1.2MB），
-- 这一步比读缓存文件慢得多，这里把它也缓存到本地，第二次起直接读盘 =====
local ICON_PACK_TAG = "wui_iconpack_v1_"
local function iconCacheFile(url)
	-- 取包名：.../main/lucide/dist/Icons.lua → lucide；.../main/Main-v2.lua → Main-v2
	local pack = url:match("/([%w%-]+)/dist/") or url:match("/([%w%-]+)%.lua$") or "pack"
	return string.format("%s%d_%s.lua", ICON_PACK_TAG, #url, pack)
end

local function installIconHttpCache()
	if type(game.HttpGet) ~= "function" then return false end
	if _G.__ER_ICON_HTTP_PATCHED then return true end
	local real = game.HttpGet
	local ok = pcall(function()
		game.HttpGet = function(url, ...)
			if type(url) ~= "string" or not url:find("Footagesus/Icons", 1, true) then
				return real(url, ...)
			end
			local key = iconCacheFile(url)
			if hasFS then
				local okRead, body = pcall(function()
					if isfile(key) then return readfile(key) end
					return nil
				end)
				if okRead and type(body) == "string" and #body > 500 then
					return body
				end
			end
			local body = real(url, ...)
			if hasFS and type(body) == "string" and #body > 500 then
				pcall(writefile, key, body)
			end
			return body
		end
	end)
	if ok then _G.__ER_ICON_HTTP_PATCHED = true end
	return ok
end

function LoadWindUI(timeout, onStatus)
	local say = function(text, progress)
		if type(text) ~= "string" then
			text = tostring(text)
		end
		print("[WindUI] " .. text)
		if onStatus then
			pcall(onStatus, text, progress)
		end
	end

	if looksLikeWindUI(_G.__WindUI) then
		say("内存缓存命中", 0.6)
		return _G.__WindUI, { winner = "内存缓存", bytes = 0, ms = 0 }
	end

	local t0 = os.clock()

	-- 1) 本地缓存：命中即秒启动
	local cached, cacheInfo = readCache()
	if cached then
		say("读取本地缓存（" .. tostring(cacheInfo) .. "）…", 0.2)
		local patched = installIconHttpCache()
		say(patched and "缓存已读，执行库（图标走本地缓存）…" or "缓存已读，执行库（初始化图标）…", 0.15)
		local okLib, lib = pcall(function()
			return loadstring(cached)()
		end)
		if okLib and looksLikeWindUI(lib) then
			_G.__WindUI = lib
			local ms = math.floor((os.clock() - t0) * 1000)
			say(string.format("缓存命中（%d KB / %d ms）", math.floor(#cached / 1024), ms), 1)
			return lib, { winner = "本地缓存", bytes = #cached, ms = ms, cached = true }
		end
		say("缓存内容损坏，改走网络", 0.25)
	else
		say("缓存不可用：" .. tostring(cacheInfo), 0.22)
	end

	pcall(installIconHttpCache)

	-- 2) 六源并发竞速
	timeout = tonumber(timeout) or 18
	say(string.format("并发连接 %d 个源…", #SOURCES), 0.3)
	local state = { done = false, lib = nil, winner = nil, bytes = 0, body = nil }
	local doneCount = 0

	for i, src in ipairs(SOURCES) do
		task.spawn(function()
			task.wait((i - 1) * 0.08)
			if state.done then return end
			local body = fetchWithTimeout(src.url, 12)
			doneCount = doneCount + 1
			if type(body) ~= "string" or #body < 5000 then
				say(string.format("源失败：%s（%d/%d）", src.name, doneCount, #SOURCES), 0.3 + doneCount * 0.05)
				return
			end
			if state.done then return end
			local ok2, lib = pcall(function()
				return loadstring(body)()
			end)
			if ok2 and looksLikeWindUI(lib) and not state.done then
				state.done = true
				state.lib = lib
				state.winner = src.name
				state.bytes = #body
				state.body = body
			end
		end)
	end

	local waited = 0
	while not state.done and waited < timeout do
		task.wait(0.05)
		waited = waited + 0.05
	end

	if not state.lib then
		return nil, { winner = "全部失败", bytes = 0, ms = math.floor((os.clock() - t0) * 1000), reason = "六源全挂" }
	end

	-- 3) 强制写回缓存（下次秒启动）
	local saved, saveInfo = writeCache(state.body)
	say("缓存：" .. tostring(saveInfo), 0.95)
	warn("[WindUI] 缓存写入结果：" .. tostring(saveInfo))
	_G.__WindUI = state.lib
	return state.lib, {
		winner = state.winner,
		bytes = state.bytes,
		ms = math.floor((os.clock() - t0) * 1000),
		cached = false,
		saved = saved,
		cacheInfo = saveInfo,
	}
end

-- ===================== OrionLib → WindUI 兼容层 =====================
-- 只做转译，不改业务：脚本里所有 Orion 风格调用（MakeWindow / MakeTab / AddSection /
-- AddToggle / AddButton / AddSlider / AddDropdown / AddTextbox / AddLabel / MakeNotification）
-- 全部转到 WindUI 的对应控件，业务代码一行不动。
-- 返回一张和 OrionLib 同形的表，直接当 OrionLib 用。

-- ===================== OrionLib → WindUI 兼容层 =====================
-- 只做转译，不改业务：脚本里所有 Orion 风格调用（MakeWindow / MakeTab / AddSection /
-- AddToggle / AddButton / AddSlider / AddDropdown / AddTextbox / AddLabel / MakeNotification）
-- 全部转到 WindUI 的对应控件，业务代码一行不动。
-- 返回一张和 OrionLib 同形的表，直接当 OrionLib 用。

local function BuildOrionShim(WindUI)
	-- Orion 图标名 → WindUI(lucide) 图标名；不在表里的直接不给图标，避免库报错
	-- lucide 图标包里的真实键名（home 在 lucide 里叫 house，带 -linear 的是另一套，不能混用）
	local ICON_MAP = {
		home = "house", eye = "eye", sword = "sword", swords = "swords",
		activity = "activity", shield = "shield", ["file-code"] = "file-code",
		users = "users", settings = "settings", skull = "skull",
		star = "star", map = "map", zap = "zap", user = "user",
		info = "info", lock = "lock", heart = "heart", key = "key",
		trash = "trash-2", ["refresh-cw"] = "refresh-cw", palette = "palette",
		target = "target", dot = "circle", wind = "wind", chevron = "chevron-right",
		check = "check", bolt = "zap",
	}
	local function mapIcon(name)
		if type(name) ~= "string" then return nil end
		if name:find("rbxassetid://") then return name end
		return ICON_MAP[name]
	end

	local shim = {}
	local RealWindow = nil
	local queuedNotifications = {}

	-- 危险操作二次确认：cfg.Confirm 为 true 或 {Title=,Content=,Yes=,No=}
	local function runGuarded(cfg)
		cfg = cfg or {}
		local cb = cfg.Callback
		local conf = cfg.Confirm
		if not conf then
			if cb then pcall(cb) end
			return
		end
		local title, content, yes, no = "确认操作", "确定要执行这个操作吗？", "确定", "取消"
		if type(conf) == "string" then
			content = conf
		elseif type(conf) == "table" then
			title = tostring(conf.Title or title)
			content = tostring(conf.Content or content)
			yes = tostring(conf.Yes or yes)
			no = tostring(conf.No or no)
		end
		local ok = pcall(function()
			RealWindow:Dialog({
				Title = title,
				Content = content,
				Buttons = {
					{ Title = yes, Callback = function() if cb then pcall(cb) end end },
					{ Title = no },
				},
			})
		end)
		if not ok then
			if cb then pcall(cb) end
		end
	end

	--＝＝＝＝＝ 通知 ＝＝＝＝＝
	local function pushNotify(title, content, duration)
		if _G.__wuiQuiet then return end
		local cfg = {
			Title = tostring(title or "提示"),
			Content = tostring(content or ""),
			Duration = tonumber(duration) or 3,
		}
		local ok = pcall(function()
			if RealWindow and RealWindow.Notify then
				RealWindow:Notify(cfg)
			else
				WindUI:Notify(cfg)
			end
		end)
		if not ok then
			print(string.format("[通知] %s | %s", cfg.Title, cfg.Content))
		end
	end

	function shim:MakeNotification(cfg)
		cfg = cfg or {}
		local title, content, dur = cfg.Name, cfg.Content, cfg.Time
		if not RealWindow then
			table.insert(queuedNotifications, { title, content, dur })
			return
		end
		pushNotify(title, content, dur)
	end

	--＝＝＝＝＝ 控件包装 ＝＝＝＝＝
	local function wrapToggle(el)
		return {
			Set = function(_, v)
				pcall(function() el:Set(not not v) end)
			end,
		}
	end

	local function wrapSlider(el, cfg)
		return {
			Set = function(_, v)
				pcall(function() el:Set(tonumber(v) or cfg.Default) end)
			end,
		}
	end

	local function wrapDropdown(el)
		return {
			Refresh = function() end,
			Set = function(_, v)
				pcall(function() el:Set(v) end)
			end,
		}
	end

	-- WindUI 的 Paragraph 没有可更新句柄，这里自己抓内部 TextLabel，让 :Set 真的能改文字
	local function makeLabelHandle(frame, text)
		local txt = tostring(text or "")
		local el
		local okBuild = pcall(function()
			el = frame:Paragraph({ Title = txt })
		end)
		if not okBuild or not el then
			pcall(function() frame:Section({ Title = txt }) end)
			return { Set = function() end }
		end

		local target
		local function scan()
			local para = el.ParagraphFrame
			if not para then return end
			for _, d in ipairs(para:GetDescendants()) do
				if d:IsA("TextLabel") and d.Text == txt then target = d return end
			end
			for _, d in ipairs(para:GetDescendants()) do
				if d:IsA("TextLabel") then target = d return end
			end
		end
		pcall(scan)
		if not target then task.defer(function() pcall(scan) end) end

		return {
			Object = el,
			Set = function(_, newText)
				newText = tostring(newText or "")
				if not target or not target.Parent then pcall(scan) end
				if target and target.Parent then
					target.Text = newText
				elseif type(el.SetTitle) == "function" then
					pcall(function() el:SetTitle(newText) end)
				end
			end,
		}
	end

	local function wrapSection(sec, tab)
		local S = {}
		local host = sec or tab

		function S:AddToggle(cfg)
			cfg = cfg or {}
			local el = host:Toggle({
				Title = tostring(cfg.Name or "开关"),
				Value = not not cfg.Default,
				Callback = function(v)
					if cfg.Callback then
						pcall(cfg.Callback, v)
					end
				end,
			})
			return wrapToggle(el)
		end

		function S:AddButton(cfg)
			cfg = cfg or {}
			host:Button({
				Title = tostring(cfg.Name or "按钮"),
				Callback = function()
					runGuarded(cfg)
				end,
			})
			return { Set = function() end }
		end

		function S:AddSlider(cfg)
			cfg = cfg or {}
			local min = tonumber(cfg.Min) or 0
			local max = tonumber(cfg.Max) or 100
			local def = tonumber(cfg.Default) or min
			local el = host:Slider({
				Title = tostring(cfg.Name or "滑杆"),
				Value = { Min = min, Max = max, Default = def },
				Step = cfg.Increment,
				Callback = function(v)
					if cfg.Callback then
						pcall(cfg.Callback, v)
					end
					if cfg.Name == "UI 界面缩放" then
						pcall(function() RealWindow:SetUIScale(tonumber(v) or 1) end)
					end
				end,
			})
			return wrapSlider(el, cfg)
		end

		function S:AddDropdown(cfg)
			cfg = cfg or {}
			local el = host:Dropdown({
				Title = tostring(cfg.Name or "下拉"),
				Values = cfg.Options or {},
				Value = cfg.Default,
				Callback = function(v)
					if cfg.Callback then
						pcall(cfg.Callback, v)
					end
				end,
			})
			return wrapDropdown(el)
		end

		function S:AddTextbox(cfg)
			cfg = cfg or {}
			local el = host:Input({
				Title = tostring(cfg.Name or "输入"),
				Value = tostring(cfg.Default or ""),
				Placeholder = "输入后回车",
				Callback = function(v)
					if cfg.Callback then
						pcall(cfg.Callback, v)
					end
				end,
			})
			return { Set = function(_, v) pcall(function() el:Set(tostring(v or "")) end) end }
		end

		function S:AddLabel(text)
			return makeLabelHandle(host, text)
		end

		function S:AddSection(cfg)
			cfg = cfg or {}
			local inner = host:Section({ Title = tostring(cfg.Name or "分区"), Opened = true, TextSize = 15 })
			return wrapSection(inner, tab)
		end

		return S
	end

	local function wrapTab(tab)
		local T = {}
		function T:AddSection(cfg)
			cfg = cfg or {}
			local sec = tab:Section({ Title = tostring(cfg.Name or "分区"), Opened = true, TextSize = 15 })
			return wrapSection(sec, tab)
		end
		function T:AddLabel(text)
			return makeLabelHandle(tab, text)
		end
		function T:AddButton(cfg)
			cfg = cfg or {}
			tab:Button({
				Title = tostring(cfg.Name or "按钮"),
				Callback = function()
					runGuarded(cfg)
				end,
			})
			return { Set = function() end }
		end
		return T
	end

	--＝＝＝＝＝ 窗口 ＝＝＝＝＝
	function shim:MakeWindow(cfg)
		cfg = cfg or {}
		local cam = workspace.CurrentCamera
		local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
		local winW = math.clamp(math.floor(vp.X * 0.66), 360, 680)
		local winH = math.clamp(math.floor(vp.Y * 0.82), 260, 500)
		RealWindow = WindUI:CreateWindow({
			Title = tostring(cfg.Name or "ER SCRIPT"),
			Folder = tostring(cfg.ConfigFolder or "FatalApes"),
			Icon = "bird",
			Author = "by ER_47",
			Size = UDim2.fromOffset(winW, winH),
			AutoScale = true,
			HideSearchBar = false,
			User = { Enabled = true },
			Acrylic = true,
			Transparent = true,
		})
		for _, item in ipairs(queuedNotifications) do
			pushNotify(item[1], item[2], item[3])
		end
		queuedNotifications = {}
		local W = {}
		function W:MakeTab(tc)
			tc = tc or {}
			local tab = RealWindow:Tab({
				Title = tostring(tc.Name or "页签"),
				Icon = mapIcon(tc.Icon),
			})
			return wrapTab(tab)
		end
		function W:AddButton(bc)
			bc = bc or {}
			RealWindow:Button({
				Title = tostring(bc.Name or "按钮"),
				Callback = function()
					runGuarded(bc)
				end,
			})
			return { Set = function() end }
		end
		_G.__WuiBridge = {
			Window = RealWindow,
			MakeTab = function(tc) return W:MakeTab(tc) end,
			SetTheme = function(name) return pcall(function() WindUI:SetTheme(name) end) end,
			ToggleAcrylic = function(on) return pcall(function() WindUI:ToggleAcrylic(not not on) end) end,
		}
		return W
	end

	function shim:Init()
		return true
	end

	return shim
end

-- ===================== UI 引擎：启动卡 + 缓存优先 + 多源竞速 =====================
local StartCard = CreateStartCard()
StartCard:status("启动中…", 0.05)

local __loadDone = false
task.spawn(function()
	local t0 = os.clock()
	while not __loadDone do
		task.wait(0.4)
		if __loadDone then break end
		StartCard:elapsed(os.clock() - t0)
	end
end)

local WindUI, WINDUI_META = LoadWindUI(18, function(text, progress)
	StartCard:status(text, progress)
end)

local OrionLib = nil

if WindUI then
	StartCard:status("构建兼容层…", 0.95)
	local okShim, shimLib = pcall(BuildOrionShim, WindUI)
	if okShim and shimLib then
		OrionLib = shimLib
		StartCard:status("构建界面…", 1)
	else
		warn("[兼容层] 构建失败：" .. tostring(shimLib))
		WindUI = nil
	end
end

if not OrionLib then
	local __why = tostring((WINDUI_META and WINDUI_META.reason) or "未知原因")
	warn("[WindUI] 三源均失败：" .. __why)
	StartCard:status("WindUI 六源均失败，回退 OrionLib：" .. __why:sub(1, 40), 0.9)
	local FALLBACK_URL = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/UI.lua"
	local body = fetchWithTimeout(FALLBACK_URL, 10)
	if body then
		local ok, lib = pcall(function()
			return loadstring(body)()
		end)
		if ok and lib then
			OrionLib = lib
			WINDUI_META = { winner = "OrionLib 回退", bytes = #body, ms = 0 }
		end
	end
	if not OrionLib then
		__loadDone = true
		StartCard:fail("WindUI 与 Orion 均加载失败，请检查网络后重置")
		warn("[加载失败] WindUI 六源均失败，Orion 回退也失败。已保留在游戏内，未踢人。")
		OrionLib = { MakeNotification = function() end, MakeWindow = function() error("UI 未加载") end }
		__loadDone = true
		return
	end
end

__loadDone = true
StartCard:done(WINDUI_META)

OrionLib:MakeNotification({
	Name = "加载成功",
	Content = string.format("UI 引擎：%s · %d ms", WINDUI_META.winner or "?", WINDUI_META.ms or 0),
	Time = 5,
})

-- ===================== 核心功能服务 =====================
local Players, RunService, Workspace, UserInputService, Lighting = game:GetService("Players"), game:GetService("RunService"), game:GetService("Workspace"), game:GetService("UserInputService"), game:GetService("Lighting")
local LocalPlayer, Camera, Mouse = Players.LocalPlayer, Workspace.CurrentCamera, Players.LocalPlayer:GetMouse()
Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() Camera = Workspace.CurrentCamera end)
local OrigLighting = { Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, ClockTime = Lighting.ClockTime, GlobalShadows = Lighting.GlobalShadows, FogEnd = Lighting.FogEnd }
local OrigCamera = { MinZoom = LocalPlayer.CameraMinZoomDistance, MaxZoom = LocalPlayer.CameraMaxZoomDistance, Mode = LocalPlayer.CameraMode }
local initialSpeed, initialJump = 16, 50
if LocalPlayer.Character then local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid") if hum then initialSpeed, initialJump = hum.WalkSpeed, hum.UseJumpPower and hum.JumpPower or 50 end end

local State = {
    WalkSpeed = initialSpeed, JumpPower = initialJump, Noclip = false, Fly = false, FlySpeed = 60, FlyMode = "Smooth", InfiniteJump = false, ThirdPerson = false, Invisible = false, AutoPickup = false, AutoFollow = false, SafeEggLoop = false, SafeEggInterval = 2.0, ThreatDistance = 50, NightVis = false, LockBloodman = false, LockBloodmanMode = "锁定视角", LockBloodmanDistance = 9999, EggKeywords = {"egg", "event", "halloween", "portal", "gate", "altar", "unlock", "badge", "mode"}, TracerOrigin = "屏幕底部", TracerColor = Color3.fromRGB(0, 255, 100), SpeedEn = false, PlayerESP = false, ShowNames = false, ShowTracers = false, PlayerHighlight = false, MonkeyESP = false, EarGameESP = false, ScrapESP = false, CardESP = false, RecyclerESP = false, AutoGold = false, AntiSlippery = false, HideBodies = false, InfStamina = false, InstantInteract = false, FreezeSelf = false, SpinSelf = false, SpinSpeed = 1, SpinDir = 1, TargetPlayerESPObj = nil,
    Fullbright = false, MonsterNotify = false, NotifyDistance = 80, ShowMonsterDistance = false, AutoEscape = false, EscapeDangerDistance = 35, AutoFarmPauseOnThreat = false, ESPRainbow = false, RainbowSpeed = 1, ESPDistance = false, ControlMonster = false, FixBlackScreen = false,
}
-- ===== 速度修改（BKU 版：每帧压制，抗游戏端重置 / 抗重生）=====
local SpeedCtrl = { value = initialSpeed, original = initialSpeed, enabled = false, conn = nil, respawn = nil }
local function spdHumanoid() local c = LocalPlayer.Character if not c then return nil end return c:FindFirstChildOfClass("Humanoid") end
local function spdClamp(v) v = tonumber(v) or initialSpeed if v < 0 then v = 0 elseif v > 500 then v = 500 end return v end
local function spdApply() local h = spdHumanoid() if not h then return end h.WalkSpeed = SpeedCtrl.enabled and SpeedCtrl.value or SpeedCtrl.original end
local function spdSetValue(v) SpeedCtrl.value = spdClamp(v) State.WalkSpeed = SpeedCtrl.value if SpeedCtrl.enabled then spdApply() end end
local function spdSetEnabled(on)
    SpeedCtrl.enabled = on and true or false
    State.SpeedEn = SpeedCtrl.enabled
    spdApply()
    if not SpeedCtrl.enabled then return end
    if not SpeedCtrl.conn then SpeedCtrl.conn = RunService.RenderStepped:Connect(function() if not SpeedCtrl.enabled then return end local h = spdHumanoid() if h and h.WalkSpeed ~= SpeedCtrl.value then h.WalkSpeed = SpeedCtrl.value end end) end
    if not SpeedCtrl.respawn then SpeedCtrl.respawn = LocalPlayer.CharacterAdded:Connect(function() task.wait(0.1) if SpeedCtrl.enabled then spdApply() end end) end
end
local function spdRestore() SpeedCtrl.enabled = false State.SpeedEn = false if SpeedCtrl.conn then SpeedCtrl.conn:Disconnect() SpeedCtrl.conn = nil end if SpeedCtrl.respawn then SpeedCtrl.respawn:Disconnect() SpeedCtrl.respawn = nil end spdApply() end
RunService.RenderStepped:Connect(function()
    if State.ThirdPerson then LocalPlayer.CameraMode = Enum.CameraMode.Classic LocalPlayer.CameraMinZoomDistance = 0.5 LocalPlayer.CameraMaxZoomDistance = 128 end
    if State.NightVis then Lighting.Brightness, Lighting.Ambient, Lighting.ClockTime = 2, Color3.new(1, 1, 1), 12 end
    if State.Fullbright then
        Lighting.Ambient = Color3.new(1, 1, 1)
        Lighting.Brightness = 2
        Lighting.ClockTime = 12
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
    end
end)

local antiSlipperyConnection = nil
local function antiSlippery()
    local char = LocalPlayer.Character if not char then return end local humanoid, rootPart = char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart") if not humanoid or not rootPart or humanoid.Health <= 0 then return end
    local currentVel, moveDir, walkSpeed = rootPart.AssemblyLinearVelocity, humanoid.MoveDirection, humanoid.WalkSpeed if walkSpeed <= 0 or walkSpeed > 500 then return end
    if moveDir.Magnitude < 0.05 then if math.abs(currentVel.X) > 0.01 or math.abs(currentVel.Z) > 0.01 then rootPart.AssemblyLinearVelocity = Vector3.new(0, currentVel.Y, 0) end else local targetHorizontal = moveDir.Unit * walkSpeed rootPart.AssemblyLinearVelocity = Vector3.new(targetHorizontal.X, currentVel.Y, targetHorizontal.Z) end
end
local function toggleAntiSlippery(bool) State.AntiSlippery = bool if bool then if not antiSlipperyConnection then antiSlipperyConnection = RunService.Heartbeat:Connect(antiSlippery) end else if antiSlipperyConnection then antiSlipperyConnection:Disconnect() antiSlipperyConnection = nil end end end

local ActiveCards = {}
local ItemPriority = { ["Screw"]=1, ["Pipe"]=1, ["Bucket"]=1, ["Baterry"]=1, ["Gear"]=1, ["Cleaner"]=1, ["Emerald"]=14, ["Diamond"]=7, ["Gold"]=2, ["Copper"]=1, ["Meat"]=3, ["Scrap"]=1 }
local function isScrapItem(v) if not v or not (v:IsA("BasePart") or v:IsA("Model")) then return false end local name = v.Name:lower() for key, _ in pairs(ItemPriority) do if name:find(key:lower(), 1, true) then return true end end return false end

local METHOD_NAMES = {
	[1] = "提示轻按",
	[2] = "提示长按",
	[3] = "点击器",
	[4] = "触碰",
	[5] = "E 键",
	[6] = "鼠标点击",
}

local methodMap = {} -- 货名 -> 生效的交互方式编号

local function PartOf(obj)
	if obj:IsA("BasePart") then return obj end
	return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
end

local function PromptOf(obj)
	return obj:FindFirstChildOfClass("ProximityPrompt")
		or obj:FindFirstChildWhichIsA("ProximityPrompt", true)
end

local function ClickOf(obj)
	return obj:FindFirstChildOfClass("ClickDetector")
		or obj:FindFirstChildWhichIsA("ClickDetector", true)
end

local function TryMethod(obj, id)
	local prompt = PromptOf(obj)
	local cd = ClickOf(obj)
	local part = PartOf(obj)
	local root = getRoot()
	if id == 1 then
		if prompt and type(fireproximityprompt) == "function" then
			return pcall(fireproximityprompt, prompt)
		end
		return false
	elseif id == 2 then
		if prompt then
			pcall(function()
				prompt:InputHoldBegin()
				task.wait(math.min((prompt.HoldDuration or 0.4) + 0.08, 1.2))
				prompt:InputHoldEnd()
			end)
			return true
		end
		return false
	elseif id == 3 then
		if cd and type(fireclickdetector) == "function" then
			return pcall(fireclickdetector, cd)
		end
		return false
	elseif id == 4 then
		if part and root and type(firetouchinterest) == "function" then
			pcall(firetouchinterest, part, root, 0)
			task.wait(0.04)
			pcall(firetouchinterest, part, root, 1)
			return true
		end
		return false
	elseif id == 5 then
		local vim = game:GetService("VirtualInputManager")
		if vim then
			pcall(function()
				vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
				task.wait(0.05)
				vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
			end)
			return true
		end
		return false
	elseif id == 6 then
		local cam = workspace.CurrentCamera
		if cam and part then
			local ok, sp = pcall(function() return cam:WorldToViewportPoint(part.Position) end)
			if ok and sp and sp.Z > 0 then
				local vim = game:GetService("VirtualInputManager")
				if vim then
					pcall(function()
						vim:SendMouseButtonEvent(math.floor(sp.X), math.floor(sp.Y), 0, true, game, 0)
						vim:SendMouseButtonEvent(math.floor(sp.X), math.floor(sp.Y), 0, false, game, 0)
					end)
					return true
				end
			end
		end
		return false
	end
	return false
end

local function InteractWithObject(obj)
    local prompt = obj:FindFirstChildOfClass("ProximityPrompt") or obj:FindFirstChildWhichIsA("ProximityPrompt", true)
    if prompt then
        pcall(function() fireproximityprompt(prompt) end)
    end
    local vim = game:GetService("VirtualInputManager")
    pcall(function()
        vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        task.wait(0.05)
        vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    end)
end

local function IsValidGroundItem(obj) local allPlayers = Players:GetPlayers() for i = 1, #allPlayers do local p = allPlayers[i] if p.Character and obj:IsDescendantOf(p.Character) then return false end local bp = p:FindFirstChild("Backpack") if bp and obj:IsDescendantOf(bp) then return false end end if obj:IsA("BasePart") then if obj.Transparency > 0.5 or obj.Position.Y < -50 then return false end else if obj:GetPivot().Position.Y < -50 then return false end end return true end

local TargetMonkeys = { ["Lurker"]=true, ["Kus"]=true, ["Dus"]=true, ["Gus"]=true, ["SandMan"]=true, ["Ashy"]=true, ["Lost"]=true, ["Scar"]=true, ["Billy"]=true, ["SangGuy"]=true, ["Meat"]=true, ["???"]=true, ["Taller"]=true, ["Slender"]=true, ["BloodMan"]=true, ["Lengthy"]=true, ["Gooba"]=true }
local TargetEarMonkeys = { ["SawRunner"]=true, ["Crawly"]=true, ["Claw"]=true, ["slender"]=true }


local MonsterCache, _monsterScanAt, _monsterScanned = {}, 0, false
local function RefreshMonsterCache(force)
    local now = tick()
    if not force and _monsterScanned and now - _monsterScanAt < 0.4 then return end
    _monsterScanAt, _monsterScanned = now, true
    MonsterCache = {}
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    for _, model in ipairs(Workspace:GetDescendants()) do
        if model:IsA("Model") and model ~= char then
            local name = model.Name
            if TargetMonkeys[name] or TargetEarMonkeys[name] then
                local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head") or model:FindFirstChildOfClass("BasePart")
                if root then table.insert(MonsterCache, { Model = model, Root = root, Distance = (root.Position - hrp.Position).Magnitude }) end
            end
        end
    end
end

-- ===================== 强制开启跳跃（解锁 Jumping 状态 + 跳跃按钮） =====================
local JumpEnforce = { Enabled = false, Thread = nil, BtnGui = nil }

local function JumpHum()
	local char = LocalPlayer.Character
	return char and char:FindFirstChildOfClass("Humanoid") or nil
end

local function JumpEnsurePower()
	local hum = JumpHum()
	if not hum then return end
	pcall(function()
		hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		if hum.UseJumpPower then
			if hum.JumpPower <= 0 then hum.JumpPower = 32 end
		else
			if hum.JumpHeight <= 0 then hum.JumpHeight = 7 end
		end
	end)
end

local function JumpBuildButton(pg)
	if not UserInputService.TouchEnabled then return nil end
	local gui = Instance.new("ScreenGui")
	gui.Name = "ForceJumpGui"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 10000
	gui.IgnoreGuiInset = true
	gui.Parent = pg

	local btn = Instance.new("TextButton")
	btn.Name = "JumpBtn"
	btn.Size = UDim2.new(0, 74, 0, 74)
	btn.Position = UDim2.new(1, -120, 1, -150)
	btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	btn.BackgroundTransparency = 0.55
	btn.Text = "跳"
	btn.TextSize = 26
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamBold
	btn.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = btn

	btn.MouseButton1Click:Connect(function()
		pcall(JumpEnsurePower)
		local hum = JumpHum()
		if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end) end
	end)
	return gui
end

local function JumpTrySystemButton()
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	if not pg then return false end
	local touchGui = pg:FindFirstChild("TouchGui")
	if not touchGui then return false end
	pcall(function() touchGui.Enabled = true end)
	local frame = touchGui:FindFirstChild("TouchControlFrame")
	if not frame then return false end
	local jumpBtn = frame:FindFirstChild("JumpButton")
	if not jumpBtn then return false end
	pcall(function() jumpBtn.Visible = true end)
	return jumpBtn.Visible == true
end

local function toggleForceJump(on)
	JumpEnforce.Enabled = on and true or false
	if not on then
		if JumpEnforce.BtnGui then
			JumpEnforce.BtnGui:Destroy()
			JumpEnforce.BtnGui = nil
		end
		JumpEnforce.Thread = nil
		return "已关闭强制开启跳跃"
	end
	JumpEnforce.Thread = task.spawn(function()
		while JumpEnforce.Enabled do
			pcall(JumpEnsurePower)
			local ok = false
			pcall(function() ok = JumpTrySystemButton() end)
			if not ok then
				local pg = LocalPlayer:FindFirstChild("PlayerGui")
				if pg and (not JumpEnforce.BtnGui or not JumpEnforce.BtnGui.Parent) then
					JumpEnforce.BtnGui = JumpBuildButton(pg)
				end
			elseif JumpEnforce.BtnGui then
				JumpEnforce.BtnGui:Destroy()
				JumpEnforce.BtnGui = nil
			end
			task.wait(0.3)
		end
	end)
	return "已开启：Jumping 状态解锁 + JumpPower/JumpHeight 保底 + 跳跃按钮"
end

-- ===================== 黑屏修复 =====================
local blackFixEnabled = false
local blackFixThread = nil
-- MoveTo 的 namecall 拦截默认关闭：装钩那一下如果原函数还没接上，
-- 任何一次 namecall 都会调 nil 崩掉（刷钱线程最先倒霉，报 attempt to call a nil value）
local UseNamecallHook = false
local _origNamecallFn = nil
local controlledHumanoids = {}
local walkToHooked = {}
local walkToResetting = {}
local origNamecall, inNamecall

local function isPlayerCharacter(model)
	if not model then return false end
	for _, p in ipairs(Players:GetPlayers()) do
		if p.Character == model then return true end
	end
	return false
end

-- 游戏自带的 Damage 脚本：怪物被 MoveTo/WalkToPoint 驱动时会触发黑屏，直接停用
local function SetDamageScriptsEnabled(on)
	local ps = LocalPlayer:FindFirstChild("PlayerScripts")
	if not ps then return 0 end
	local n = 0
	for _, child in ipairs(ps:GetChildren()) do
		if child.Name == "Damage" and child:IsA("LocalScript") then
			pcall(function() child.Enabled = on end)
			n = n + 1
		end
	end
	return n
end

local function updateControlledHumanoids()
	table.clear(controlledHumanoids)
	local charHum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if charHum then controlledHumanoids[charHum] = true end
	local cam = workspace.CurrentCamera
	local subject = cam and cam.CameraSubject
	if subject then
		local hum
		if subject.ClassName == "Humanoid" then
			hum = subject
		else
			local model = subject:IsA("Model") and subject or subject:FindFirstAncestorWhichIsA("Model")
			hum = model and model:FindFirstChildOfClass("Humanoid")
		end
		if hum and not isPlayerCharacter(hum.Parent) then controlledHumanoids[hum] = true end
	end
end

local function isControlledHumanoid(h)
	return h and controlledHumanoids[h] == true
end

local function hookWalkTo(humanoid)
	if walkToHooked[humanoid] then return end
	walkToHooked[humanoid] = true
	walkToResetting[humanoid] = false
	pcall(function()
		humanoid:GetPropertyChangedSignal("WalkToPoint"):Connect(function()
			if not blackFixEnabled or walkToResetting[humanoid] then return end
			if not isControlledHumanoid(humanoid) then return end
			walkToResetting[humanoid] = true
			local root = humanoid.RootPart or (humanoid.Parent and humanoid.Parent:FindFirstChild("HumanoidRootPart"))
			humanoid.WalkToPoint = root and root.Position or Vector3.new()
			humanoid.WalkToPart = nil
			walkToResetting[humanoid] = false
		end)
		humanoid:GetPropertyChangedSignal("WalkToPart"):Connect(function()
			if not blackFixEnabled or walkToResetting[humanoid] then return end
			if not isControlledHumanoid(humanoid) then return end
			walkToResetting[humanoid] = true
			humanoid.WalkToPart = nil
			walkToResetting[humanoid] = false
		end)
	end)
end

local function InstallMoveToHook()
	if origNamecall then return true end
	if not UseNamecallHook then return false end
	local ok = pcall(function()
		local mt = getrawmetatable and getrawmetatable(game)
		if not mt or not mt.__namecall then error("no metatable") end
		local old = mt.__namecall          -- 先抓住原函数，闭包里只引用这个非空引用
		if type(old) ~= "function" then error("bad __namecall") end
		local wrapped = function(...)
			if not blackFixEnabled or inNamecall then
				return old(...)
			end
			inNamecall = true
			local method = getnamecallmethod()
			local self = (...)
			inNamecall = false
			if method == "MoveTo" and isControlledHumanoid(self) then
				return
			end
			return old(...)
		end
		if newcclosure then wrapped = newcclosure(wrapped) end
		if setreadonly then setreadonly(mt, false) end
		mt.__namecall = wrapped
		if setreadonly then setreadonly(mt, true) end
		_origNamecallFn = old
		origNamecall = wrapped
	end)
	return ok and origNamecall ~= nil
end

local function toggleBlackFix(on)
	blackFixEnabled = on and true or false
	State.FixBlackScreen = blackFixEnabled
	if not blackFixEnabled then
		pcall(function() SetDamageScriptsEnabled(true) end)
		return
	end
	if blackFixThread then return end
	blackFixThread = task.spawn(function()
		local hooked = InstallMoveToHook()
		while blackFixEnabled do
			pcall(updateControlledHumanoids)
			for hum in pairs(controlledHumanoids) do hookWalkTo(hum) end
			pcall(function() SetDamageScriptsEnabled(false) end)
			task.wait(0.5)
		end
		pcall(function() SetDamageScriptsEnabled(true) end)
		blackFixThread = nil
	end)
end

-- 一次性处理：停用 Damage 脚本 + 装 MoveTo 拦截 + 立刻冻结当前受控怪物的 WalkTo
local function BlackFixOnce()
	local n = 0
	pcall(function() n = SetDamageScriptsEnabled(false) end)
	local hooked = InstallMoveToHook()
	local frozen = 0
	pcall(function()
		updateControlledHumanoids()
		for hum in pairs(controlledHumanoids) do
			hookWalkTo(hum)
			local root = hum.RootPart or (hum.Parent and hum.Parent:FindFirstChild("HumanoidRootPart"))
			pcall(function()
				hum.WalkToPoint = root and root.Position or Vector3.new()
				hum.WalkToPart = nil
			end)
			frozen = frozen + 1
		end
	end)
	return n, hooked, frozen
end

-- ===================== 删除安全阻挡 =====================
-- 安全阻挡：safe / SafeZone / AntiVoid，控制怪物或穿墙时的隐形墙
local function RemoveSafeZones()
	local removed = 0
	for _, obj in ipairs(workspace:GetDescendants()) do
		local ok = pcall(function()
			if obj:IsA("BasePart") or obj:IsA("MeshPart") then
				if obj.Name == "safe" or obj.Name == "SafeZone" then
					obj:Destroy()
					removed = removed + 1
				end
			elseif obj:IsA("Folder") and (obj.Name == "SafeZone" or obj.Name == "AntiVoid") then
				obj:Destroy()
				removed = removed + 1
			end
		end)
	end
	return removed
end


local bodyConnection = nil
local function hideBody(model) if model:IsA("Model") then local name = model.Name if name == "dead" or name == "ChimpRagdoll" then task.defer(function() if model and model.Parent then model.Archivable = true model.Parent = nil end end) end end end
RunService.RenderStepped:Connect(function()
    if not State.AutoFollow then return end
    local char = LocalPlayer.Character if not char or not char:FindFirstChild("HumanoidRootPart") then return end local hrp = char.HumanoidRootPart
    local closest, dist = nil, math.huge
    RefreshMonsterCache()
    for _, entry in ipairs(MonsterCache) do if entry.Distance < dist and entry.Distance < 500 then closest, dist = entry.Root, entry.Distance end end
    if closest then Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(Camera.CFrame.Position, closest.Position), 0.15) end
end)

-- 固定自己：每帧维持锚定，死亡重生/被服务器重置后自动补上
RunService.Heartbeat:Connect(function()
    if not State.FreezeSelf then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp and not hrp.Anchored then hrp.Anchored = true end
end)


-- ===================== 自动朝向 BloodMan（新版引擎） =====================
local BloodAim = {
    Config = { TargetName = "BloodMan", RequireLineOfSight = true, TargetRefresh = 1, SmoothCamera = 0.2 },
    Target = nil,
}
local _aimTargetAt, _aimLocked = 0, false
local aimParams = RaycastParams.new()
aimParams.FilterType = Enum.RaycastFilterType.Blacklist
aimParams.FilterDescendantsInstances = {}

local function aimRelease()
    if not _aimLocked then return end
    _aimLocked = false
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.AutoRotate = true end
end

local function isAimTarget(v)
    if not v or not v.Parent or not v:IsA("Model") then return false end
    if v.Name ~= BloodAim.Config.TargetName then return false end
    if not v:FindFirstChildOfClass("Humanoid") then return false end
    return true
end

local function findAimTarget()
    local direct = Workspace:FindFirstChild(BloodAim.Config.TargetName, true)
    if isAimTarget(direct) then return direct end
    for _, v in ipairs(Workspace:GetDescendants()) do
        if isAimTarget(v) then return v end
    end
    return nil
end

local function refreshAimTarget(force)
    local now = tick()
    if not force and (now - _aimTargetAt) < BloodAim.Config.TargetRefresh then return BloodAim.Target end
    _aimTargetAt = now
    if isAimTarget(BloodAim.Target) then return BloodAim.Target end
    BloodAim.Target = findAimTarget()
    return BloodAim.Target
end

local function aimTargetPart(model)
    if not model then return nil end
    return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head") or model:FindFirstChildWhichIsA("BasePart")
end

-- 单帧执行
local function AimBloodManStep()
    if not State.LockBloodman then aimRelease() return end
    local char = LocalPlayer.Character
    if not char then aimRelease() return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 then aimRelease() return end

    local target = refreshAimTarget(false)
    if not target then aimRelease() return end
    local part = aimTargetPart(target)
    if not part then aimRelease() return end

    local origin = hrp.Position + Vector3.new(0, 1, 0)
    local dest = part.Position + Vector3.new(0, 1, 0)
    local delta = dest - origin
    local distance = delta.Magnitude
    if distance < 0.5 then aimRelease() return end

    local maxDist = State.LockBloodmanDistance or 0
    if maxDist >= 9999 then maxDist = 0 end
    if maxDist > 0 and distance > maxDist then aimRelease() return end

    -- 视线判定：射线打到角色和目标之外的任何东西，就算被挡
    if BloodAim.Config.RequireLineOfSight then
        aimParams.FilterDescendantsInstances = { char, target }
        if Workspace:Raycast(origin, delta.Unit * distance, aimParams) then aimRelease() return end
    end

    hum.AutoRotate = false
    _aimLocked = true
    if State.LockBloodmanMode == "锁定视角" then
        local camPos = Camera.CFrame.Position
        if (dest - camPos).Magnitude > 0.5 then
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(camPos, dest), BloodAim.Config.SmoothCamera)
        end
    else
        hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(dest.X, hrp.Position.Y, dest.Z))
    end
end

RunService.RenderStepped:Connect(function()
    if not State.LockBloodman and not _aimLocked then return end
    if not pcall(AimBloodManStep) then aimRelease() end
end)

task.spawn(function() while task.wait(0.5) do if State.InfStamina then pcall(function() if LocalPlayer.PlayerGui and LocalPlayer.PlayerGui:FindFirstChild("Stamina") then local staminaGui = LocalPlayer.PlayerGui.Stamina if staminaGui:FindFirstChild("Handler") and staminaGui.Handler:FindFirstChild("Stamina") then local s = staminaGui.Handler.Stamina if s.Value < 100 then s.Value = 100 end end end end) end end end)
local function UpdatePrompts(state) State.InstantInteract = state for _, v in pairs(Workspace:GetDescendants()) do if v:IsA("ProximityPrompt") then v.HoldDuration = state and 0 or 0.5 end end end
Workspace.DescendantAdded:Connect(function(v) if State.InstantInteract and v:IsA("ProximityPrompt") then v.HoldDuration = 0 end end)

local spinConnection = nil
local function startSpin() if spinConnection then spinConnection:Disconnect() end if not State.SpinSelf then local char = LocalPlayer.Character if char and char:FindFirstChildOfClass("Humanoid") then char.Humanoid.AutoRotate = true end return end local char = LocalPlayer.Character if char and char:FindFirstChildOfClass("Humanoid") then char.Humanoid.AutoRotate = false end spinConnection = RunService.RenderStepped:Connect(function() if not State.SpinSelf then return end local char = LocalPlayer.Character if not char or not char:FindFirstChild("HumanoidRootPart") then return end local hrp = char.HumanoidRootPart local angle = math.rad(State.SpinSpeed * State.SpinDir) hrp.CFrame = hrp.CFrame * CFrame.Angles(0, angle, 0) end) end
LocalPlayer.CharacterAdded:Connect(function() task.wait(0.5) if State.SpinSelf then startSpin() end end)

local NoclipSnapshot = {}
local function _applyNoclip() local char = LocalPlayer.Character if not char then return end for _, v in pairs(char:GetDescendants()) do if v:IsA("BasePart") then if NoclipSnapshot[v] == nil then NoclipSnapshot[v] = v.CanCollide end v.CanCollide = false end end end
local function _restoreNoclip() for part, original in pairs(NoclipSnapshot) do if part and part.Parent then part.CanCollide = original end end table.clear(NoclipSnapshot) end
local function toggleNoclip(bool) State.Noclip = bool if bool then if not State._noclipConn then _applyNoclip() State._noclipConn = RunService.Stepped:Connect(_applyNoclip) end else if State._noclipConn then State._noclipConn:Disconnect() State._noclipConn = nil end _restoreNoclip() end end

-- ===================== 新飞行内核（用户提供 · 逻辑原样） =====================
local FlyEngineAPI = (function()
	local flySpeed = 60
	local minSpeed = 30
	local maxSpeed = 500

	local Players = game:GetService("Players")
	local rs = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local plr = Players.LocalPlayer

	local keys = { W = false, A = false, S = false, D = false }

	local function getRoot(char)
		if not char then
			return nil
		end
		return char:FindFirstChild("HumanoidRootPart")
			or char:FindFirstChild("Torso")
			or char:FindFirstChild("UpperTorso")
			or char.PrimaryPart
	end

	local function getHumanoid(char)
		return char and char:FindFirstChildOfClass("Humanoid")
	end

	local function getCamera()
		return workspace.CurrentCamera
	end

	local function getMoveVector()
		if controlModule then
			local ok, dir = pcall(function()
				return controlModule:GetMoveVector()
			end)
			if ok and typeof(dir) == "Vector3" and dir.Magnitude > 0.01 then
				return Vector3.new(dir.X, 0, dir.Z)
			end
		end
		local x, z = 0, 0
		if keys.D then
			x += 1
		end
		if keys.A then
			x -= 1
		end
		if keys.W then
			z -= 1
		end
		if keys.S then
			z += 1
		end
		if x ~= 0 or z ~= 0 then
			return Vector3.new(x, 0, z)
		end
		local hum = getHumanoid(plr.Character)
		local cam = getCamera()
		if hum and cam and hum.MoveDirection.Magnitude > 0.01 then
			local md = hum.MoveDirection
			local look = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
			local right = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z)
			if look.Magnitude < 0.01 then
				look = Vector3.new(0, 0, -1)
			else
				look = look.Unit
			end
			if right.Magnitude < 0.01 then
				right = Vector3.new(1, 0, 0)
			else
				right = right.Unit
			end
			local flat = Vector3.new(md.X, 0, md.Z)
			if flat.Magnitude > 0.01 then
				flat = flat.Unit
				return Vector3.new(flat:Dot(right), 0, -flat:Dot(look))
			end
		end
		return Vector3.zero
	end

	local function clearMovers(root)
		if not root then
			return
		end
		for _, name in ipairs({ "VelocityHandler", "GyroHandler", "FlyLinearVelocity", "FlyAttachment", "FlyAlign" }) do
			local obj = root:FindFirstChild(name)
			if obj then
				obj:Destroy()
			end
		end
		for _, child in ipairs(root:GetChildren()) do
			if child:IsA("BodyVelocity") or child:IsA("BodyGyro") or child:IsA("LinearVelocity") or child:IsA("AlignOrientation") then
				if child.Name:find("Fly") or child.Name:find("VelocityHandler") or child.Name:find("GyroHandler") then
					child:Destroy()
				end
			end
		end
	end

	local function makeMovers(root)
		clearMovers(root)
		local attach = Instance.new("Attachment")
		attach.Name = "FlyAttachment"
		attach.Parent = root

		local lv = Instance.new("LinearVelocity")
		lv.Name = "FlyLinearVelocity"
		lv.Attachment0 = attach
		lv.MaxForce = 1e9
		lv.VectorVelocity = Vector3.zero
		lv.RelativeTo = Enum.ActuatorRelativeTo.World
		lv.Parent = root

		local ao = Instance.new("AlignOrientation")
		ao.Name = "FlyAlign"
		ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
		ao.Attachment0 = attach
		ao.MaxTorque = 1e9
		ao.Responsiveness = 200
		ao.Parent = root

		return lv, ao, attach
	end

	local function setVelocity(root, lv, velocity)
		if lv and lv.Parent then
			pcall(function()
				lv.VectorVelocity = velocity
			end)
		end
		pcall(function()
			root.AssemblyLinearVelocity = velocity
		end)
	end
	UserInputService.InputBegan:Connect(function(input, gp)
		if gp then
			return
		end
		local k = input.KeyCode
		if k == Enum.KeyCode.W then
			keys.W = true
		elseif k == Enum.KeyCode.A then
			keys.A = true
		elseif k == Enum.KeyCode.S then
			keys.S = true
		elseif k == Enum.KeyCode.D then
			keys.D = true
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		local k = input.KeyCode
		if k == Enum.KeyCode.W then
			keys.W = false
		elseif k == Enum.KeyCode.A then
			keys.A = false
		elseif k == Enum.KeyCode.S then
			keys.S = false
		elseif k == Enum.KeyCode.D then
			keys.D = false
		end
	end)

	local flying = false
	local flyConnection = nil

	local function disableFlight()
		if not flying then
			return
		end
		flying = false

		if flyConnection then
			flyConnection:Disconnect()
			flyConnection = nil
		end

		local char = plr.Character
		local hum = getHumanoid(char)
		local root = getRoot(char)
		if hum then
			hum.PlatformStand = false
			pcall(function()
				hum:ChangeState(Enum.HumanoidStateType.GettingUp)
			end)
		end
		if root then
			clearMovers(root)
			pcall(function()
				root.AssemblyLinearVelocity = Vector3.zero
			end)
		end
	end

	local function enableFlight()
		if flying then
			return
		end
		local char = plr.Character
		local hum = getHumanoid(char)
		local root = getRoot(char)
		if not (char and hum and root and hum.Health > 0) then
			return false
		end

		flying = true

		local lv, ao = makeMovers(root)
		hum.PlatformStand = true
		pcall(function()
			hum:ChangeState(Enum.HumanoidStateType.Physics)
		end)
		pcall(function()
			hum.AutoRotate = false
		end)

		flyConnection = rs.Heartbeat:Connect(function(dt)
			if not flying then
				return
			end
			char = plr.Character
			hum = getHumanoid(char)
			root = getRoot(char)
			if not (char and hum and root and hum.Health > 0) then
				disableFlight()
				return
			end
			if not (lv and lv.Parent == root) then
				lv, ao = makeMovers(root)
			end

			local cam = getCamera()
			if not cam then
				return
			end

			local direction = getMoveVector()
			local vel = Vector3.zero
			local look = cam.CFrame.LookVector
			local right = cam.CFrame.RightVector

			if direction.Magnitude > 0.01 then
				vel = vel + right * (direction.X * flySpeed)
				vel = vel - look * (direction.Z * flySpeed)
			end
			if vel.Magnitude > flySpeed * 1.5 then
				vel = vel.Unit * (flySpeed * 1.5)
			end

			setVelocity(root, lv, vel)
			if ao and ao.Parent then
				pcall(function()
					ao.CFrame = cam.CFrame
				end)
			end
			hum.PlatformStand = true
		end)
		return true
	end

	plr.CharacterAdded:Connect(function()
		if flying then
			disableFlight()
		end
	end)

	_G.FlyEngine = {
		enable = function()
			return enableFlight()
		end,
		disable = function()
			disableFlight()
		end,
		toggle = function()
			if flying then
				disableFlight()
				return false
			else
				return enableFlight() ~= false
			end
		end,
		isOn = function()
			return flying
		end,
		setSpeed = function(v)
			v = tonumber(v) or flySpeed
			flySpeed = math.clamp(math.floor(v), minSpeed, maxSpeed)
			return flySpeed
		end,
		speed = function()
			return flySpeed
		end,
	}
	return _G.FlyEngine
end)()

local flyConn, flyObjects = nil, {}
local function clearFlyObjects() if flyConn then flyConn:Disconnect() flyConn = nil end for _, obj in pairs(flyObjects) do if obj and obj.Destroy then obj:Destroy() end end table.clear(flyObjects) end
local function toggleFly(bool)
    State.Fly = bool
    local char, hrp, hum = LocalPlayer.Character, LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"), LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    clearFlyObjects() if not char or not hrp or not hum then return end
    if bool then
        State._origNoclip = State.Noclip if not State.Noclip then toggleNoclip(true) end hum.AutoRotate, hum.PlatformStand = false, false hrp.AssemblyLinearVelocity, hrp.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
        local cam = Workspace.CurrentCamera
        local function getMoveVelocity() local moveDir = hum.MoveDirection local velocity = Vector3.zero if moveDir.Magnitude > 0 then local objMove = cam.CFrame:VectorToObjectSpace(moveDir) local dir = (cam.CFrame.LookVector * -objMove.Z + cam.CFrame.RightVector * objMove.X) if dir.Magnitude > 0.01 then velocity = dir.Unit * State.FlySpeed end end if UserInputService:IsKeyDown(Enum.KeyCode.Space) or (UserInputService.TouchEnabled and hum.Jump) then velocity = velocity + Vector3.new(0, State.FlySpeed, 0) end return velocity end
        local function getTargetCFrame() local camLook = cam.CFrame.LookVector local flatLook = Vector3.new(camLook.X, 0, camLook.Z) if flatLook.Magnitude > 0.01 then return CFrame.lookAt(hrp.Position, hrp.Position + flatLook.Unit) end return hrp.CFrame end
        if State.FlyMode == "Smooth" then
            FlyEngineAPI.setSpeed(State.FlySpeed)
            if FlyEngineAPI.enable() == false then State.Fly = false if State._origNoclip == false then toggleNoclip(false) end State._origNoclip = nil end
        elseif State.FlyMode == "CFrame" then
            local bf = Instance.new("BodyForce") bf.Force, bf.Parent = Vector3.new(0, Workspace.Gravity * hrp:GetMass(), 0), hrp table.insert(flyObjects, bf)
            flyConn = RunService.RenderStepped:Connect(function(dt) if not hrp.Parent or not State.Fly then return end local v3 = getMoveVelocity() local newPos = hrp.Position + (v3 * dt) hrp.CFrame = CFrame.new(newPos, newPos + getTargetCFrame().LookVector) hrp.AssemblyLinearVelocity, hrp.AssemblyAngularVelocity = Vector3.zero, Vector3.zero end)
        elseif State.FlyMode == "Classic" then
            local bv = Instance.new("BodyVelocity") bv.Name, bv.MaxForce, bv.P, bv.Velocity, bv.Parent = "FlyBodyVel", Vector3.new(math.huge, math.huge, math.huge), 12500, Vector3.zero, hrp
            local bg = Instance.new("BodyGyro") bg.Name, bg.MaxTorque, bg.D, bg.P, bg.Parent = "FlyBodyGyro", Vector3.new(math.huge, math.huge, math.huge), 50, 3000, hrp
            table.insert(flyObjects, bv) table.insert(flyObjects, bg)
            flyConn = RunService.RenderStepped:Connect(function() if not hrp.Parent or not State.Fly then return end bg.CFrame = bg.CFrame:Lerp(getTargetCFrame(), 0.4) bv.Velocity = getMoveVelocity() end)
        end
    else
        FlyEngineAPI.disable()
        if hrp and hum then
            hum.AutoRotate, hum.PlatformStand = true, false hrp.AssemblyLinearVelocity, hrp.AssemblyAngularVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0), Vector3.zero if State._origNoclip == false then toggleNoclip(false) end State._origNoclip = nil
            task.spawn(function() task.wait(0.1) if hum.Parent and hum.Health > 0 and not State.Fly then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end) end end)
        end
    end
end

-- 死亡自动关闭飞行（含新引擎）
local function _bindFlyDeath(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    hum.Died:Connect(function()
        if State.Fly then pcall(function() toggleFly(false) end) end
        pcall(function() if FlyEngineAPI.isOn() then FlyEngineAPI.disable() end end)
    end)
end
if LocalPlayer.Character then _bindFlyDeath(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(function(c) task.wait(0.4) if c then _bindFlyDeath(c) end end)

local infJumpConn
local function toggleInfJump(bool) State.InfiniteJump = bool if bool then if not infJumpConn then infJumpConn = UserInputService.JumpRequest:Connect(function() local char = LocalPlayer.Character if char then local hum = char:FindFirstChildOfClass("Humanoid") if hum and State.InfiniteJump then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end end) end elseif infJumpConn then infJumpConn:Disconnect() infJumpConn = nil end end
local invisConn
local function toggleInvisibility(bool)
    State.Invisible = bool local char = LocalPlayer.Character if not char then return end
    if bool then
        if not invisConn then invisConn = RunService.Stepped:Connect(function() local c = LocalPlayer.Character if c then for _, v in pairs(c:GetDescendants()) do if v:IsA("BasePart") then v.Transparency = 1 elseif v:IsA("Decal") then v.Transparency = 1 end end end end) end
    else
        if invisConn then invisConn:Disconnect() invisConn = nil end for _, v in pairs(char:GetDescendants()) do if v:IsA("BasePart") then v.Transparency = 0 elseif v:IsA("Decal") then v.Transparency = 0 end end
    end
end

-- ===================== BTM 工具（碰撞箱 / 视觉净化 / 一键清图） =====================
local BTM = (function()
    local Config = {
        CollisionSize = 8,
        ShowCollisionBox = true,
        CollisionColor = Color3.fromRGB(100, 180, 230),
        CollisionLoopInterval = 0.5,
        ClearLoopInterval = 0.3,
        MonsterTeam = "Monsters",
        ApeTeam = "Apes",
        Effects = { "GusBlind", "DusAura", "NãoChoraxkus", "NãoChorax", "NãoChorax2" },
        ForceEnable = false,
    }

    local state = { Collision = false, Effects = false, Clearing = false, status = "待命", hitCount = 0 }
    local origSize, origCollide = {}, {}
    local affectedScripts = {}
    local collisionThread, clearThread = nil, nil

    local function setStatus(s) state.status = s end

    local function isBTM()
        if game.PlaceId == 121604956428343 then return true end
        local ok, name = pcall(function() return game.Name end)
        if ok and type(name) == "string" then
            local lower = string.lower(name)
            if name == "BTM" or string.find(lower, "be the monster", 1, true) then return true end
        end
        return false
    end

    local function cleanupStale()
        for hrp in pairs(origSize) do
            if not hrp or not hrp.Parent then origSize[hrp] = nil origCollide[hrp] = nil end
        end
    end

    local function applyOne(hrp)
        if not hrp or not hrp.Parent then return end
        if not origSize[hrp] then
            origSize[hrp] = hrp.Size
            origCollide[hrp] = hrp.CanCollide
        end
        local s = Config.CollisionSize
        hrp.Size = Vector3.new(s, s, s)
        hrp.CanCollide = true
        if Config.ShowCollisionBox then
            local box = hrp:FindFirstChild("CollisionVisual")
            if not box then
                box = Instance.new("Part")
                box.Name = "CollisionVisual"
                box.Anchored = false
                box.CanCollide = false
                box.Transparency = 0.6
                pcall(function() box.Material = Enum.Material.ForceField end)
                box.Color = Config.CollisionColor
                box.CFrame = hrp.CFrame
                local weld = Instance.new("WeldConstraint")
                weld.Part0, weld.Part1, weld.Parent = hrp, box, box
                box.Parent = hrp
            end
            box.Size = Vector3.new(s, s, s)
        end
        state.hitCount = state.hitCount + 1
    end

    local function restoreOne(hrp)
        local size, collide = origSize[hrp], origCollide[hrp]
        if hrp and hrp.Parent then
            if size then hrp.Size = size end
            if collide ~= nil then hrp.CanCollide = collide end
            local box = hrp:FindFirstChild("CollisionVisual")
            if box then box:Destroy() end
        end
        origSize[hrp] = nil
        origCollide[hrp] = nil
    end

    local function restoreAllCollision()
        for hrp in pairs(origSize) do restoreOne(hrp) end
        origSize, origCollide = {}, {}
    end

    local function startCollision()
        if state.Collision then return end
        state.Collision = true
        if collisionThread then return end
        collisionThread = task.spawn(function()
            while state.Collision do
                cleanupStale()
                local ok, err = pcall(function()
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and p.Character then
                            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                            if hrp then applyOne(hrp) end
                        end
                    end
                end)
                if not ok then setStatus("碰撞箱出错：" .. tostring(err)) end
                task.wait(Config.CollisionLoopInterval)
            end
            collisionThread = nil
        end)
    end

    local function stopCollision()
        state.Collision = false
        restoreAllCollision()
        state.hitCount = 0
    end

    local function findLocalScript(scriptName)
        local ps = LocalPlayer:FindFirstChild("PlayerScripts")
        if not ps then return nil end
        local sc = ps:FindFirstChild(scriptName)
        if sc and sc:IsA("LocalScript") then return sc end
        return nil
    end

    local function setOneEffect(scriptName, enabled)
        local sc = findLocalScript(scriptName)
        if not sc then return false end
        if affectedScripts[sc] == nil then affectedScripts[sc] = sc.Enabled end
        sc.Enabled = enabled
        return true
    end

    local function applyEffects()
        local found = 0
        for _, name in ipairs(Config.Effects) do
            if setOneEffect(name, false) then found = found + 1 end
        end
        state.Effects = true
        return found
    end

    local function restoreEffects()
        for sc, was in pairs(affectedScripts) do
            if sc and sc.Parent then sc.Enabled = was end
        end
        affectedScripts = {}
        state.Effects = false
    end

    local function canClear()
        local team = LocalPlayer.Team
        if not team then return false end
        return team.Name == Config.MonsterTeam
    end

    local function startClear()
        if state.Clearing then return true end
        if not canClear() then
            setStatus("你不在 " .. Config.MonsterTeam .. " 队伍")
            return false
        end
        state.Clearing = true
        setStatus("清图中…")
        clearThread = task.spawn(function()
            while state.Clearing do
                local target = nil
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Team and p.Team.Name == Config.ApeTeam and p.Character then
                        local thrp = p.Character:FindFirstChild("HumanoidRootPart")
                        if thrp then target = thrp break end
                    end
                end
                if not target then
                    state.Clearing = false
                    setStatus("已清除")
                    break
                end
                local ok = pcall(function()
                    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then hrp.CFrame = target.CFrame * CFrame.new(0, 0, 2) end
                end)
                if not ok then setStatus("传送失败（可能被固定）") end
                task.wait(Config.ClearLoopInterval)
            end
            clearThread = nil
        end)
        return true
    end

    local function stopClear()
        state.Clearing = false
        clearThread = nil
        setStatus("清图已停止")
    end

    local BTM = { Config = Config, State = state }
    function BTM.IsBTM() return isBTM() end
    function BTM.StartCollision() return startCollision() end
    function BTM.StopCollision() return stopCollision() end
    function BTM.SetCollision(on)
        if on then
            if not (Config.ForceEnable or isBTM()) then
                setStatus("不是 BTM 环境（可开强制启用）")
                return false
            end
            startCollision()
        else
            stopCollision()
        end
        return state.Collision
    end
    function BTM.SetEffects(on)
        if on then return applyEffects() end
        restoreEffects()
        return 0
    end
    function BTM.SetCollisionSize(n)
        n = tonumber(n)
        if not n or n <= 0 then return false end
        Config.CollisionSize = n
        return true
    end
    function BTM.ClearApes() return startClear() end
    function BTM.StopClear() stopClear() end
    function BTM.GetStatus() return state.status end
    function BTM.GetEffectsFound()
        local n = 0
        for _, name in ipairs(Config.Effects) do
            if findLocalScript(name) then n = n + 1 end
        end
        return n
    end
    return BTM
end)()

-- ===================== 复活（原样接入，逻辑未改） =====================
-- 来源：用户提供的 ER 脚本复活模块。fireRespawn / clickGameRespawnButton /
-- tryRespawn / setAutoRespawn 四个函数逐字保留，只把打印用的 notify 桩
-- 换成 OrionLib 通知，其余一行未动。
local RespawnAPI = (function()
    local Players = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local LocalPlayer = Players.LocalPlayer
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    local StatusLabel
    local StatusStamp = 0
    local function notify(title, content, duration)
        if StatusLabel then
            StatusLabel.Text = tostring(content or title or "")
            StatusLabel.TextColor3 = Color3.fromRGB(150, 215, 255)
            StatusStamp = StatusStamp + 1
            local stamp = StatusStamp
            task.delay(duration or 3, function()
                if stamp == StatusStamp and StatusLabel then
                    StatusLabel.Text = "就绪"
                    StatusLabel.TextColor3 = Color3.fromRGB(130, 130, 155)
                end
            end)
        end
        pcall(function()
            OrionLib:MakeNotification({ Name = tostring(title), Content = tostring(content), Time = duration or 3 })
        end)
    end

    local function fireRespawn()
        local evt = ReplicatedStorage:FindFirstChild("RequestRespawn") or ReplicatedStorage:WaitForChild("RequestRespawn", 3)
        if not evt then
            notify("致命猴子", "未找到 RequestRespawn", 3)
            return false
        end
        return pcall(function()
            if evt:IsA("RemoteEvent") then
                evt:FireServer()
            elseif evt:IsA("RemoteFunction") then
                evt:InvokeServer()
            elseif evt:IsA("BindableEvent") then
                evt:Fire()
            end
        end)
    end

    local function clickGameRespawnButton()
        local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if not playerGui then return false end
        local target = nil
        local ok = pcall(function()
            for _, obj in ipairs(playerGui:GetDescendants()) do
                if obj:IsA("GuiButton") and obj.Visible then
                    local nm = string.lower(obj.Name)
                    local txt = ""
                    if obj:IsA("TextButton") then
                        txt = string.lower(obj.Text or "")
                    end
                    if nm:find("respawn") or nm:find("revive") or nm:find("rebirth") or txt:find("复活") or txt:find("重生") or txt:find("respawn") or txt:find("revive") then
                        target = obj
                        break
                    end
                end
            end
        end)
        if ok and target then
            local fired = pcall(function()
                target.MouseButton1Click:Fire()
                target.Activated:Fire()
            end)
            return fired
        end
        return false
    end

    local function tryRespawn()
        if clickGameRespawnButton() then return true end
        return fireRespawn()
    end

    local autoRespawnConn = nil
    local function setAutoRespawn(state)
        if state then
            if autoRespawnConn then return end
            autoRespawnConn = LocalPlayer.CharacterAdded:Connect(function(char)
                local hum = char:WaitForChild("Humanoid", 5)
                if not hum then return end
                hum.Died:Connect(function()
                    task.wait(0.5)
                    fireRespawn()
                end)
            end)
        elseif autoRespawnConn then
            autoRespawnConn:Disconnect()
            autoRespawnConn = nil
        end
    end

    -- 角色已经在场时也要挂上（原模块只在 CharacterAdded 之后生效）
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.Died:Connect(function()
                if autoRespawnConn then
                    task.wait(0.5)
                    fireRespawn()
                end
            end)
        end
    end

    return {
        Respawn = tryRespawn,
        ClickGameButton = clickGameRespawnButton,
        FireRemote = fireRespawn,
        SetAuto = setAutoRespawn,
        IsAuto = function() return autoRespawnConn ~= nil end,
    }
end)()

-- ===================== 防NPC乱动（ER 原样提取，核心逐字节未改） =====================
-- 来源：ER 主脚本 →「控制NPC」页 →「防NPC乱动」按钮内联代码
-- 只剥掉了外层 makeButton 与末尾 notify 这两个纯 UI 壳，pcall 包裹保留，
-- 中间所有逻辑、变量名、判断顺序一个字符没动。
local AntiNpcMoveLoaded = false

local function EnableAntiNpcMove()
	if not getgenv then getgenv = function() return _G end end
	pcall(function()
		local Players = game:GetService("Players")
		local Workspace = game:GetService("Workspace")
		local LocalPlayer = Players.LocalPlayer

		getgenv().DisableWalkTo = true

		local origNamecall
		local inNamecall = false
		local controlledHumanoids = {}

		local function isPlayerCharacter(model)
			if not model then return false end
			if model == LocalPlayer.Character then return true end
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LocalPlayer and p.Character == model then
					return true
				end
			end
			return false
		end

		local function updateControlledHumanoids()
			table.clear(controlledHumanoids)
			local charHum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if charHum then
				controlledHumanoids[charHum] = true
			end
			local cam = Workspace.CurrentCamera
			local subject = cam and cam.CameraSubject
			if subject then
				local hum = (subject.ClassName == "Humanoid") and subject or (subject:IsA("Model") and subject:FindFirstChildOfClass("Humanoid"))
				if not hum and subject.Parent then
					hum = subject.Parent:FindFirstChildOfClass("Humanoid")
				end
				if hum and hum.Parent and not isPlayerCharacter(hum.Parent) then
					controlledHumanoids[hum] = true
				end
			end
		end

		task.spawn(function()
			while true do
				updateControlledHumanoids()
				task.wait(1)
			end
		end)

		-- 预置原函数：hookmetamethod 安装过程中若有 namecall 回调进来，
		-- origNamecall 不能还是 nil，否则就是之前那个 attempt to call a nil value
		pcall(function()
			if getrawmetatable then
				local mt = getrawmetatable(game)
				if mt and mt.__namecall then origNamecall = mt.__namecall end
			end
		end)

		origNamecall = hookmetamethod(game, "__namecall", function(...)
			if not getgenv().DisableWalkTo or inNamecall then
				return origNamecall(...)
			end
			inNamecall = true
			local method = getnamecallmethod()
			local self = (...)
			inNamecall = false
			if method == "MoveTo" then
				if controlledHumanoids[self] then
					return
				end
				if typeof(self) == "Instance" and self:IsA("Model") then
					local hum = self:FindFirstChildOfClass("Humanoid")
					if hum and controlledHumanoids[hum] then
						return
					end
				end
			end
			return origNamecall(...)
		end)

		local walkToResetting = {}
		local walkToHooked = {}

		local function hookWalkTo(humanoid)
			if walkToHooked[humanoid] then return end
			walkToHooked[humanoid] = true
			walkToResetting[humanoid] = false

			humanoid:GetPropertyChangedSignal("WalkToPoint"):Connect(function()
				if not getgenv().DisableWalkTo or walkToResetting[humanoid] then return end
				if not controlledHumanoids[humanoid] then return end
				walkToResetting[humanoid] = true
				task.defer(function()
					if humanoid.Parent then
						local root = humanoid.RootPart or (humanoid.Parent and humanoid.Parent:FindFirstChild("HumanoidRootPart"))
						humanoid.WalkToPoint = root and root.Position or Vector3.new()
						humanoid.WalkToPart = nil
					end
					walkToResetting[humanoid] = false
				end)
			end)

			humanoid:GetPropertyChangedSignal("WalkToPart"):Connect(function()
				if not getgenv().DisableWalkTo or walkToResetting[humanoid] then return end
				if not controlledHumanoids[humanoid] then return end
				walkToResetting[humanoid] = true
				task.defer(function()
					if humanoid.Parent then
						humanoid.WalkToPart = nil
					end
					walkToResetting[humanoid] = false
				end)
			end)
		end

		task.spawn(function()
			while true do
				for hum in pairs(controlledHumanoids) do
					if hum.Parent then
						hookWalkTo(hum)
					end
				end
				task.wait(1)
			end
		end)
	end)
end

local function SetAntiNpcMove(on)
	if on then
		if not getgenv then getgenv = function() return _G end end
		if AntiNpcMoveLoaded then
			getgenv().DisableWalkTo = true
			return true
		end
		AntiNpcMoveLoaded = true
		EnableAntiNpcMove()
		return true
	end
	if getgenv then getgenv().DisableWalkTo = false end
	return false
end

-- ===================== ER 防摔倒（AntiRagdoll）· 独立版内核 =====================
-- 来源：ER 致命猴子 明文 → 玩家功能 →「防摔倒」（第 2042–2225 行）
-- 原样：防摔倒核心逐字节照抄 —— 15 个 Motor6D 名表、清 BallSocket/AnimationConstraint、
--       StateChanged 回正、PlatformStand 强制 false、每个玩家单独建连、死亡自动解绑、退出时清理
-- 本文件不含网络请求，也不建任何浮窗；UI 由调用方（主线页签 / ERUI 页签）提供
-- 说明：启用时会把 AntiRagdoll 表挂到 _G.AntiRagdoll（保留原行为）
local AntiRagdollAPI = (function()
	local Players = game:GetService("Players")

	local antiRagdollEnabled = false
	local antiRagdollActiveChars = {}
	local antiRagdollPlayerConns = {}
	local antiRagdollPlayerAddedConn = nil

	local AntiRagdoll = {}
	local RAGDOLL_MOTORS = {
		Neck = "UpperTorso",
		Waist = "LowerTorso",
		Root = "LowerTorso",
		LeftShoulder = "LeftUpperArm",
		LeftElbow = "LeftLowerArm",
		LeftWrist = "LeftHand",
		RightShoulder = "RightUpperArm",
		RightElbow = "RightLowerArm",
		RightWrist = "RightHand",
		LeftHip = "LeftUpperLeg",
		LeftKnee = "LeftLowerLeg",
		LeftAnkle = "LeftFoot",
		RightHip = "RightUpperLeg",
		RightKnee = "RightLowerLeg",
		RightAnkle = "RightFoot",
	}

	local ragdollStates = {
		[Enum.HumanoidStateType.FallingDown] = true,
		[Enum.HumanoidStateType.Ragdoll] = true,
		[Enum.HumanoidStateType.Physics] = true,
	}

	local function isRagdollConstraint(obj)
		if obj:IsA("BallSocketConstraint") then
			return obj.Name:find("Ragdoll") ~= nil
		end
		if obj:IsA("AnimationConstraint") then
			return obj.Name:find("Ragdoll") ~= nil
		end
		return false
	end

	local function fixMotors(character)
		for name, parentName in pairs(RAGDOLL_MOTORS) do
			local parent = character:FindFirstChild(parentName)
			if parent then
				local motor = parent:FindFirstChild(name)
				if motor and motor:IsA("Motor6D") and not motor.Enabled then
					motor.Enabled = true
				end
			end
		end
	end

	local function clearRagdoll(character)
		for _, obj in ipairs(character:GetDescendants()) do
			if isRagdollConstraint(obj) then
				pcall(function() obj:Destroy() end)
			end
		end
	end

	local function unstick(humanoid)
		if ragdollStates[humanoid:GetState()] then
			humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
		if humanoid.PlatformStand then
			humanoid.PlatformStand = false
		end
	end

	function AntiRagdoll.restore(character)
		if not character or not character.Parent then return end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid or humanoid.Health <= 0 then return end
		clearRagdoll(character)
		fixMotors(character)
		unstick(humanoid)
	end

	function AntiRagdoll.protect(character)
		if not character or antiRagdollActiveChars[character] then return end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			humanoid = character:WaitForChild("Humanoid", 10)
		end
		if not humanoid or not character.Parent then return end
		local conns = {}
		conns[#conns + 1] = character.DescendantAdded:Connect(function(obj)
			if isRagdollConstraint(obj) then
				obj:Destroy()
			elseif obj:IsA("Motor6D") and not obj.Enabled then
				obj.Enabled = true
			end
		end)
		conns[#conns + 1] = humanoid.StateChanged:Connect(function(_, new)
			if ragdollStates[new] then
				task.defer(function()
					if humanoid.Parent and humanoid.Health > 0 then
						humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
					end
				end)
			end
		end)
		conns[#conns + 1] = humanoid:GetPropertyChangedSignal("PlatformStand"):Connect(function()
			if humanoid.PlatformStand and humanoid.Health > 0 then
				humanoid.PlatformStand = false
			end
		end)
		conns[#conns + 1] = humanoid.Died:Connect(function()
			AntiRagdoll.unprotect(character)
		end)
		antiRagdollActiveChars[character] = conns
		AntiRagdoll.restore(character)
	end

	function AntiRagdoll.unprotect(character)
		local conns = antiRagdollActiveChars[character]
		if not conns then return end
		antiRagdollActiveChars[character] = nil
		for _, c in ipairs(conns) do
			if c.Connected then c:Disconnect() end
		end
	end

	local function setupAntiRagdollPlayer(player)
		if antiRagdollPlayerConns[player] then return end
		local conns = {}
		conns[#conns + 1] = player.CharacterAdded:Connect(function(char)
			if antiRagdollEnabled then
				task.spawn(function() AntiRagdoll.protect(char) end)
			end
		end)
		conns[#conns + 1] = player.CharacterRemoving:Connect(function(char)
			AntiRagdoll.unprotect(char)
		end)
		antiRagdollPlayerConns[player] = conns
		if player.Character and antiRagdollEnabled then
			task.spawn(function() AntiRagdoll.protect(player.Character) end)
		end
	end

	local function clearAntiRagdollPlayer(player)
		local conns = antiRagdollPlayerConns[player]
		if conns then
			for _, c in ipairs(conns) do
				if c.Connected then c:Disconnect() end
			end
			antiRagdollPlayerConns[player] = nil
		end
		if player.Character then
			AntiRagdoll.unprotect(player.Character)
		end
	end

	local function setAntiRagdoll(state)
		antiRagdollEnabled = state
		if state then
			if antiRagdollPlayerAddedConn then return end
			_G.AntiRagdoll = AntiRagdoll
			for _, p in ipairs(Players:GetPlayers()) do
				setupAntiRagdollPlayer(p)
			end
			antiRagdollPlayerAddedConn = Players.PlayerAdded:Connect(setupAntiRagdollPlayer)
		else
			if antiRagdollPlayerAddedConn then
				antiRagdollPlayerAddedConn:Disconnect()
				antiRagdollPlayerAddedConn = nil
			end
			for _, p in ipairs(Players:GetPlayers()) do
				clearAntiRagdollPlayer(p)
			end
			local chars = {}
			for char in pairs(antiRagdollActiveChars) do
				table.insert(chars, char)
			end
			for _, char in ipairs(chars) do
				AntiRagdoll.unprotect(char)
			end
			_G.AntiRagdoll = nil
		end
	end

	Players.PlayerRemoving:Connect(function(plr)
		clearAntiRagdollPlayer(plr)
	end)

	return {
		set = setAntiRagdoll,
		get = function() return antiRagdollEnabled end,
		core = AntiRagdoll,
	}
end)()

-- 对外编程入口（与独立版同形）
_G.ERAntiRagdoll = {
	enable = function() AntiRagdollAPI.set(true) return true end,
	disable = function() AntiRagdollAPI.set(false) return false end,
	toggle = function()
		local v = not AntiRagdollAPI.get()
		AntiRagdollAPI.set(v)
		return v
	end,
	isOn = function() return AntiRagdollAPI.get() end,
}

-- ===================== 怪物逼近提醒（v1.8.0 重做） =====================
-- 思路：不再每帧遍历全图，改成「1 秒重建一次怪物索引 + 每 0.2 秒只算距离」。
-- 提示只在「刚进入警戒圈」时触发一次，退出用 1.3 倍半径做迟滞，
-- 单只怪有冷却、全局还有 1.2 秒最小间隔，所以不会刷屏。
-- 输出形如：血人 逼近 · 32 米 · 右后方
local MonsterAlertAPI = (function()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local Workspace = game:GetService("Workspace")
	local LocalPlayer = Players.LocalPlayer

	local MONSTER_NAMES = {
		"Lurker", "Kus", "Dus", "Gus", "SandMan", "Ashy", "Scar", "BloodMan",
		"Lost", "SandGuy", "Noxar", "Meat", "Fearful", "Billy", "Stalker", "John",
	}
	local MONSTER_SET = {}
	for _, n in ipairs(MONSTER_NAMES) do
		MONSTER_SET[n] = true
	end
	local CN = {
		Lurker = "潜伏者", Kus = "库斯", Dus = "达斯", Gus = "格斯", SandMan = "沙人",
		Ashy = "灰烬", Scar = "疤痕", BloodMan = "血人", Lost = "迷失者", SandGuy = "沙佬",
		Noxar = "诺克萨", Meat = "肉块", Fearful = "惊惧者", Billy = "比利",
		Stalker = "潜行怪", John = "约翰",
	}

	local enabled = false
	local radius = 120
	local cooldown = 3
	local EXIT_RATIO = 1.35
	local GLOBAL_GAP = 1.2

	local notifyFn = nil
	local index = {}
	local indexAt = 0
	local inside = {}
	local lastAt = {}
	local lastNotify = 0
	local conn = nil
	local acc = 0

	local function say(title, content)
		if notifyFn then
			pcall(notifyFn, title, content)
		end
		print(string.format("[MonsterAlert] %s | %s", tostring(title), tostring(content)))
	end

	local function selfAlive()
		local char = LocalPlayer.Character
		if not char then return nil, nil end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum or hum.Health <= 0 then return nil, char end
		return hrp, char
	end

	local function belongsToPlayer(obj)
		for _, plr in ipairs(Players:GetPlayers()) do
			local c = plr.Character
			if c and obj:IsDescendantOf(c) then return true end
		end
		return false
	end

	local function refreshIndex()
		local found = {}
		local ok = pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("Model") and MONSTER_SET[obj.Name] and not belongsToPlayer(obj) then
					found[obj.Name] = obj
				end
			end
		end)
		if ok then
			index = found
			indexAt = os.clock()
		end
	end

	local function monsterPart(model)
		return model:FindFirstChild("HumanoidRootPart")
			or model:FindFirstChild("Head")
			or model.PrimaryPart
	end

	-- 相对当前镜头朝向的方位词
	local function bearing(myPos, targetPos)
		local cam = Workspace.CurrentCamera
		if not cam then return "" end
		local d = targetPos - myPos
		local flat = Vector3.new(d.X, 0, d.Z)
		if flat.Magnitude < 0.05 then return "" end
		local look = cam.CFrame.LookVector
		local lookFlat = Vector3.new(look.X, 0, look.Z)
		if lookFlat.Magnitude < 0.01 then return "" end
		lookFlat = lookFlat.Unit
		local rightFlat = Vector3.new(-lookFlat.Z, 0, lookFlat.X)
		local ang = math.deg(math.atan2(flat.Unit:Dot(rightFlat), flat.Unit:Dot(lookFlat)))
		if math.abs(ang) <= 45 then
			return "正前方"
		elseif ang > 45 and ang <= 135 then
			return "右侧"
		elseif ang < -45 and ang >= -135 then
			return "左侧"
		end
		return "背后"
	end

	local function tick()
		local hrp, char = selfAlive()
		if not hrp then return end
		if os.clock() - indexAt > 1 then
			refreshIndex()
		end
		local now = os.clock()
		for name in pairs(MONSTER_SET) do
			local model = index[name]
			if model and model.Parent then
				local part = monsterPart(model)
				if part then
					local dist = (hrp.Position - part.Position).Magnitude
					local was = inside[name] or false
					if dist <= radius then
						if not was then
							inside[name] = true
							local last = lastAt[name] or 0
							if now - last >= cooldown and now - lastNotify >= GLOBAL_GAP then
								lastAt[name] = now
								lastNotify = now
								local dir = bearing(hrp.Position, part.Position)
								local label = CN[name] or name
								local text = string.format("%s 逼近 · %.0f 米", label, dist)
								if dir ~= "" then
									text = text .. " · " .. dir
								end
								say("⚠ 怪物靠近", text)
							end
						end
					elseif dist > radius * EXIT_RATIO then
						inside[name] = false
					end
				end
			else
				inside[name] = false
			end
		end
	end

	local function start()
		if conn then return end
		refreshIndex()
		acc = 0
		conn = RunService.Heartbeat:Connect(function(dt)
			acc = acc + dt
			if acc < 0.2 then return end
			acc = 0
			pcall(tick)
		end)
	end

	local function stop()
		if conn then
			conn:Disconnect()
			conn = nil
		end
		inside = {}
	end

	local api = {}
	function api.setNotify(fn)
		notifyFn = fn
	end
	function api.set(state)
		enabled = not not state
		if enabled then
			start()
		else
			stop()
		end
		return enabled
	end
	function api.get()
		return enabled
	end
	function api.setRadius(v)
		radius = math.clamp(tonumber(v) or radius, 30, 800)
		inside = {}
		return radius
	end
	function api.getRadius()
		return radius
	end
	function api.setCooldown(v)
		cooldown = math.clamp(tonumber(v) or cooldown, 1, 15)
		return cooldown
	end
	function api.getCooldown()
		return cooldown
	end
	function api.isInside(name)
		return inside[name] == true
	end
	return api
end)()

_G.ERMonsterAlert = {
	on = function() return MonsterAlertAPI.set(true) end,
	off = function() return MonsterAlertAPI.set(false) end,
	isOn = function() return MonsterAlertAPI.get() end,
	setRadius = function(v) return MonsterAlertAPI.setRadius(v) end,
	setCooldown = function(v) return MonsterAlertAPI.setCooldown(v) end,
}

-- ===================== UI 构建 =====================
local Window = OrionLib:MakeWindow({ 
    Name = "ER SCRIPT", 
    SubTitle = "by ER_47", 
    HidePremium = false, 
    SaveConfig = false, 
    ConfigFolder = "LethalApeUltimate" 
})

local HomeTab = Window:MakeTab({ Name = "主页", Icon = "home" })
local H_Left, H_Right = HomeTab:AddSection({ Name = "快捷功能" }), HomeTab:AddSection({ Name = "系统状态与信息" })
H_Left:AddLabel("当前版本：v1.8.12 / wui v0.3.20（ER 全透视 / 防摔倒 / 无敌外链 / 怪物逼近提醒）")
H_Left:AddLabel("🌟 此脚本由 AI 配合制作，不要倒卖，已停止开源")
H_Left:AddButton({ Name = "一键复制作者 UID", Callback = function() local ok = pcall(function() setclipboard("3493115679738813") end) if ok then OrionLib:MakeNotification({ Name = "复制成功", Content = "作者 UID 已复制！", Time = 4 }) else OrionLib:MakeNotification({ Name = "复制失败", Content = "执行器不支持剪贴板。", Time = 4 }) end end })
H_Left:AddButton({ Name = "一键重进当前服务器", Confirm = "会重连当前服务器，确定重进？", Callback = function() OrionLib:MakeNotification({ Name = "服务器", Content = "正在尝试重新连接...", Time = 3 }) task.wait(1) game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer) end })
local SysText = H_Right:AddLabel("实时系统状态: 正在获取性能数据...")
local function __setSys(text)
	pcall(function()
		if type(SysText) == "table" and type(SysText.Set) == "function" then
			SysText:Set(text)
		elseif type(SysText) == "table" and SysText.Text ~= nil then
			SysText.Text = text
		end
	end)
end
local _fpsCount = 0
RunService.RenderStepped:Connect(function() _fpsCount = _fpsCount + 1 end)
task.spawn(function()
	while task.wait(1) do
		local fps = _fpsCount
		_fpsCount = 0
		local ping = "--"
		pcall(function()
			local stats = game:GetService("Stats")
			ping = math.floor(stats.Network.ServerStatsItem["Data Ping"]:GetValue()) .. " ms"
		end)
		if ping == "--" then
			pcall(function() ping = math.floor(LocalPlayer:GetNetworkPing() * 1000) .. " ms" end)
		end
		local job = tostring(game.JobId or "?")
		if #job > 10 then job = job:sub(1, 10) end
		__setSys(string.format("当前 FPS: %d | 延迟: %s\n服务器: %s", fps, ping, job))
	end
end)
H_Right:AddSlider({ Name = "UI 界面缩放", Min = 0.5, Max = 1.5, Default = 1.0, Increment = 0.1, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) local gui = game:GetService("CoreGui"):FindFirstChild("Orion") if not gui then return end local root = gui:FindFirstAncestorOfClass("ScreenGui") or gui local scale = root:FindFirstChild("GlobalUIScale") if not scale then scale = Instance.new("UIScale") scale.Name = "GlobalUIScale" scale.Parent = root end scale.Scale = v end })
H_Right:AddLabel("更新日志 (v1.8.0):\n1. 新增「怪物逼近提醒」：方位 + 距离 + 冷却，只在刚进圈提示一次\n2. v1.7.8 防摔倒、v1.7.9 无敌（godmode.lua 外链）\n3. v1.7.5–1.7.7 ER 全透视替换 / 45 帧修复 / 删跳杀\n4. v1.7.0–1.7.4 删刷钱改外链、飞行裂内核、删生存与逃脱页、记忆点传送")

-- ===================== ER 全透视引擎（用户提供原版，整体包裹为独立命名空间） =====================
local ERSeeAllAPI = (function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local AUTHOR_NAME = "zz99kk14"
local monsterConfig = {
    { name = "Gus", parentPath = "GusMonster", childName = "Gus" },
    { name = "Kus", parentPath = "KusMonster", childName = "Kus" },
    { name = "Scar", parentPath = "Sandman/Ashy", childName = "Scar" },
    { name = "SandMan", parentPath = "Sandman/Ashy", childName = "SandMan" },
    { name = "Lurker", parentPath = "Sandman/Ashy", childName = "Lurker" },
    { name = "BloodMan", parentPath = "BloodmanMonster", childName = "BloodMan" },
    { name = "Ashy", parentPath = "Sandman/Ashy", childName = "Ashy" },
    { name = "Lost", parentPath = "LostMonster", childName = "Lost" },
    { name = "Dus", parentPath = "DusMonster", childName = "Dus" },
    { name = "SandGuy", parentPath = "Monsters", childName = "SandGuy" },
    { name = "Noxar", parentPath = "Monsters", childName = "Noxar" },
    { name = "Meat", parentPath = "Monsters", childName = "Meat" },
    { name = "Fearful", parentPath = "Monsters", childName = "Fearful" },
    { name = "Billy", parentPath = "Monsters", childName = "Billy" },
    { name = "Stalker", parentPath = "Stalker", childName = "Stalker" },
    { name = "John", parentPath = "Monsters", childName = "John" },
}

local espSettings = {
    enabled = false,
    highlightEnabled = true,
    nameEnabled = true,
    distanceEnabled = true,
    maxDistance = 500,
    highlightColor = Color3.fromRGB(255, 0, 0),
    outlineColor = Color3.fromRGB(255, 255, 255),
    nameColor = Color3.fromRGB(255, 255, 255),
    distanceColor = Color3.fromRGB(255, 235, 59),
    textSize = 14,
    fillTransparency = 0.5,
}

local monsterToggles = {}
for _, m in ipairs(monsterConfig) do
    monsterToggles[m.name] = true
end

local function resolveParent(parentPath)
    local ok, obj = pcall(function() return Workspace:FindFirstChild(parentPath, true) end)
    if ok and obj then return obj end
    if parentPath:find("/") then
        local current = Workspace
        for _, part in ipairs(string.split(parentPath, "/")) do
            current = current:FindFirstChild(part, true)
            if not current then return nil end
        end
        return current
    end
    return nil
end

local function getMonsterModel(monster)
    local parent = resolveParent(monster.parentPath)
    if not parent then return nil end
    local child = parent:FindFirstChild(monster.childName, true)
    if child and child:IsA("Model") then return child end
    if parent:IsA("Model") and parent.Name == monster.childName then return parent end
    if child then return child end
    return nil
end

local function getMonsterPart(model)
    if not model or not model:IsA("Model") then return nil end
    return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head") or model.PrimaryPart
end

local espObjects = {}

local function clearMonsterESP(name)
    local cache = espObjects[name]
    if cache then
        if cache.highlight and cache.highlight.Parent then cache.highlight:Destroy() end
        if cache.billboard and cache.billboard.Parent then cache.billboard:Destroy() end
        espObjects[name] = nil
    end
end

local function clearAllESP()
    for name in pairs(espObjects) do
        clearMonsterESP(name)
    end
end

local function createHighlight(model, name)
    local hl = Instance.new("Highlight")
    hl.Name = "ESPHighlight_" .. name
    hl.Adornee = model
    hl.FillColor = espSettings.highlightColor
    hl.OutlineColor = espSettings.outlineColor
    hl.FillTransparency = espSettings.fillTransparency
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = model
    return hl
end

local function createBillboard(model, name)
    local head = model:FindFirstChild("Head") or getMonsterPart(model)
    if not head then return nil, nil end
    local bb = Instance.new("BillboardGui")
    bb.Name = "ESPBoard_" .. name
    bb.Adornee = head
    bb.Size = UDim2.new(0, 200, 0, 44)
    bb.StudsOffset = Vector3.new(0, 3, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = espSettings.maxDistance * 10
    bb.Parent = head
    local nl = Instance.new("TextLabel")
    nl.Size = UDim2.new(1, 0, 0, 22)
    nl.BackgroundTransparency = 1
    nl.Text = name
    nl.TextColor3 = espSettings.nameColor
    nl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nl.TextStrokeTransparency = 0
    nl.Font = Enum.Font.GothamBold
    nl.TextSize = espSettings.textSize
    nl.Visible = espSettings.nameEnabled
    nl.Parent = bb
    local dl = Instance.new("TextLabel")
    dl.Size = UDim2.new(1, 0, 0, 18)
    dl.Position = UDim2.new(0, 0, 0, 22)
    dl.BackgroundTransparency = 1
    dl.Text = "0m"
    dl.TextColor3 = espSettings.distanceColor
    dl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    dl.TextStrokeTransparency = 0
    dl.Font = Enum.Font.GothamSemibold
    dl.TextSize = espSettings.textSize - 2
    dl.Visible = espSettings.distanceEnabled
    dl.Parent = bb
    return bb, { nameLabel = nl, distLabel = dl }
end

local function updateMonsterESP(monster)
    local name = monster.name
    local model = getMonsterModel(monster)
    if not model then clearMonsterESP(name) return end
    if not espSettings.enabled or not monsterToggles[name] then
        clearMonsterESP(name)
        return
    end
    local part = getMonsterPart(model)
    if not part then
        clearMonsterESP(name)
        return
    end
    local distance = (Camera.CFrame.Position - part.Position).Magnitude
    if distance > espSettings.maxDistance then
        clearMonsterESP(name)
        return
    end
    local cache = espObjects[name]
    if not cache then
        cache = {}
        espObjects[name] = cache
    end
    if espSettings.highlightEnabled then
        if not cache.highlight or not cache.highlight.Parent then
            cache.highlight = createHighlight(model, name)
        else
            cache.highlight.FillColor = espSettings.highlightColor
            cache.highlight.OutlineColor = espSettings.outlineColor
            cache.highlight.FillTransparency = espSettings.fillTransparency
        end
    elseif cache.highlight then
        cache.highlight:Destroy()
        cache.highlight = nil
    end
    if espSettings.nameEnabled or espSettings.distanceEnabled then
        if not cache.billboard or not cache.billboard.Parent then
            cache.billboard, cache.labels = createBillboard(model, name)
        end
        if cache.labels then
            local nl, dl = cache.labels.nameLabel, cache.labels.distLabel
            if nl then
                nl.Text = name
                nl.TextColor3 = espSettings.nameColor
                nl.TextSize = espSettings.textSize
                nl.Visible = espSettings.nameEnabled
            end
            if dl then
                dl.Text = string.format("%.0f m", distance)
                dl.TextColor3 = espSettings.distanceColor
                dl.Visible = espSettings.distanceEnabled
            end
        end
    elseif cache.billboard then
        cache.billboard:Destroy()
        cache.billboard = nil
    end
end

local function updateAllESP()
    for _, m in ipairs(monsterConfig) do
        updateMonsterESP(m)
    end
end

local playerEspSettings = {
    enabled = false,
    highlightEnabled = true,
    nameEnabled = true,
    distanceEnabled = true,
    maxDistance = 1000,
    highlightColor = Color3.fromRGB(0, 255, 127),
    outlineColor = Color3.fromRGB(255, 255, 255),
    nameColor = Color3.fromRGB(0, 255, 127),
    distanceColor = Color3.fromRGB(255, 235, 59),
    textSize = 14,
    fillTransparency = 0.5,
    showSelf = false,
}

local playerEspObjects = {}

local function clearPlayerESP(plr)
    local cache = playerEspObjects[plr]
    if cache then
        if cache.highlight and cache.highlight.Parent then cache.highlight:Destroy() end
        if cache.billboard and cache.billboard.Parent then cache.billboard:Destroy() end
        playerEspObjects[plr] = nil
    end
end

local function clearAllPlayerESP()
    for plr in pairs(playerEspObjects) do
        clearPlayerESP(plr)
    end
end

local function createPlayerHighlight(char, plrName)
    local hl = Instance.new("Highlight")
    hl.Name = "PlayerESP_HL_" .. plrName
    hl.Adornee = char
    hl.FillColor = playerEspSettings.highlightColor
    hl.OutlineColor = playerEspSettings.outlineColor
    hl.FillTransparency = playerEspSettings.fillTransparency
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = char
    return hl
end

local function createPlayerBillboard(char, plrName)
    local head = char:FindFirstChild("Head")
    if not head then return nil, nil end
    local bb = Instance.new("BillboardGui")
    bb.Name = "PlayerESP_Board_" .. plrName
    bb.Adornee = head
    bb.Size = UDim2.new(0, 200, 0, 44)
    bb.StudsOffset = Vector3.new(0, 3, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = playerEspSettings.maxDistance * 10
    bb.Parent = head
    local nl = Instance.new("TextLabel")
    nl.Size = UDim2.new(1, 0, 0, 22)
    nl.BackgroundTransparency = 1
    nl.Text = plrName
    nl.TextColor3 = playerEspSettings.nameColor
    nl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nl.TextStrokeTransparency = 0
    nl.Font = Enum.Font.GothamBold
    nl.TextSize = playerEspSettings.textSize
    nl.Visible = playerEspSettings.nameEnabled
    nl.Parent = bb
    local dl = Instance.new("TextLabel")
    dl.Size = UDim2.new(1, 0, 0, 18)
    dl.Position = UDim2.new(0, 0, 0, 22)
    dl.BackgroundTransparency = 1
    dl.Text = "0m"
    dl.TextColor3 = playerEspSettings.distanceColor
    dl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    dl.TextStrokeTransparency = 0
    dl.Font = Enum.Font.GothamSemibold
    dl.TextSize = playerEspSettings.textSize - 2
    dl.Visible = playerEspSettings.distanceEnabled
    dl.Parent = bb
    return bb, { nameLbl = nl, distLbl = dl }
end

local function updateSinglePlayerESP(plr)
    if plr == LocalPlayer and not playerEspSettings.showSelf then
        clearPlayerESP(plr)
        return
    end
    local char = plr.Character
    if not char or not char:IsA("Model") then
        clearPlayerESP(plr)
        return
    end
    local hrp = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    if not hrp then
        clearPlayerESP(plr)
        return
    end
    local distance = (Camera.CFrame.Position - hrp.Position).Magnitude
    if distance > playerEspSettings.maxDistance then
        clearPlayerESP(plr)
        return
    end
    local cache = playerEspObjects[plr]
    if not cache then
        cache = {}
        playerEspObjects[plr] = cache
    end
    if playerEspSettings.highlightEnabled then
        if not cache.highlight or not cache.highlight.Parent then
            cache.highlight = createPlayerHighlight(char, plr.Name)
        else
            cache.highlight.FillColor = playerEspSettings.highlightColor
            cache.highlight.OutlineColor = playerEspSettings.outlineColor
            cache.highlight.FillTransparency = playerEspSettings.fillTransparency
        end
    elseif cache.highlight then
        cache.highlight:Destroy()
        cache.highlight = nil
    end
    if playerEspSettings.nameEnabled or playerEspSettings.distanceEnabled then
        if not cache.billboard or not cache.billboard.Parent then
            cache.billboard, cache.labels = createPlayerBillboard(char, plr.Name)
        end
        if cache.labels then
            local nl, dl = cache.labels.nameLbl, cache.labels.distLbl
            if nl then
                nl.Text = plr.Name
                nl.TextColor3 = playerEspSettings.nameColor
                nl.TextSize = playerEspSettings.textSize
                nl.Visible = playerEspSettings.nameEnabled
            end
            if dl then
                dl.Text = string.format("%.0f m", distance)
                dl.TextColor3 = playerEspSettings.distanceColor
                dl.Visible = playerEspSettings.distanceEnabled
            end
        end
    elseif cache.billboard then
        cache.billboard:Destroy()
        cache.billboard = nil
        cache.labels = nil
    end
end

local function updateAllPlayerESP()
    if not playerEspSettings.enabled then
        clearAllPlayerESP()
        return
    end
    local all = Players:GetPlayers()
    for plr in pairs(playerEspObjects) do
        if not table.find(all, plr) then
            clearPlayerESP(plr)
        end
    end
    for _, plr in ipairs(all) do
        updateSinglePlayerESP(plr)
    end
end

local authorEspObjects = {}

local function clearAuthorESP(plr)
    if authorEspObjects[plr] then
        for _, o in ipairs(authorEspObjects[plr]) do
            if o and o.Parent then o:Destroy() end
        end
        authorEspObjects[plr] = nil
    end
end

local function isAuthorPlayer(plr)
    return plr and string.lower(plr.Name) == string.lower(AUTHOR_NAME)
end

local authorAccum = 0
RunService.Heartbeat:Connect(function(dt)
    authorAccum = authorAccum + dt
    if authorAccum < 0.25 then return end
    authorAccum = 0
    pcall(function()
        for plr in pairs(authorEspObjects) do
            if not plr.Parent or not isAuthorPlayer(plr) then
                clearAuthorESP(plr)
            end
        end
        for _, plr in ipairs(Players:GetPlayers()) do
            if isAuthorPlayer(plr) and plr ~= LocalPlayer then
                local char = plr.Character
                if char and char:IsA("Model") then
                    local hrp = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
                    local head = char:FindFirstChild("Head")
                    if hrp and head then
                        if not authorEspObjects[plr] then
                            authorEspObjects[plr] = {}
                        end
                        local hl = char:FindFirstChild("AuthorESP_HL_" .. plr.Name)
                        if not hl then
                            hl = Instance.new("Highlight")
                            hl.Name = "AuthorESP_HL_" .. plr.Name
                            hl.Adornee = char
                            hl.FillColor = Color3.fromRGB(255, 215, 0)
                            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                            hl.FillTransparency = 0.45
                            hl.OutlineTransparency = 0
                            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            hl.Parent = char
                            table.insert(authorEspObjects[plr], hl)
                        end
                        local bb = head:FindFirstChild("AuthorESP_Board_" .. plr.Name)
                        local distance = (Camera.CFrame.Position - hrp.Position).Magnitude
                        if not bb then
                            bb = Instance.new("BillboardGui")
                            bb.Name = "AuthorESP_Board_" .. plr.Name
                            bb.Adornee = head
                            bb.Size = UDim2.new(0, 220, 0, 60)
                            bb.StudsOffset = Vector3.new(0, 3, 0)
                            bb.AlwaysOnTop = true
                            bb.LightInfluence = 0
                            bb.Parent = head
                            local ttl = Instance.new("TextLabel")
                            ttl.Size = UDim2.new(1, 0, 0, 26)
                            ttl.BackgroundTransparency = 1
                            ttl.Text = "ER脚本作者"
                            ttl.TextColor3 = Color3.fromRGB(255, 215, 0)
                            ttl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            ttl.TextStrokeTransparency = 0
                            ttl.Font = Enum.Font.GothamBold
                            ttl.TextSize = 20
                            ttl.Parent = bb
                            local sub = Instance.new("TextLabel")
                            sub.Size = UDim2.new(1, 0, 0, 18)
                            sub.Position = UDim2.new(0, 0, 0, 26)
                            sub.BackgroundTransparency = 1
                            sub.Text = plr.Name
                            sub.TextColor3 = Color3.fromRGB(255, 255, 255)
                            sub.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            sub.TextStrokeTransparency = 0
                            sub.Font = Enum.Font.GothamSemibold
                            sub.TextSize = 14
                            sub.Parent = bb
                            local dist = Instance.new("TextLabel")
                            dist.Name = "DistLabel"
                            dist.Size = UDim2.new(1, 0, 0, 16)
                            dist.Position = UDim2.new(0, 0, 0, 44)
                            dist.BackgroundTransparency = 1
                            dist.Text = "0m"
                            dist.TextColor3 = Color3.fromRGB(255, 235, 59)
                            dist.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            dist.TextStrokeTransparency = 0
                            dist.Font = Enum.Font.GothamSemibold
                            dist.TextSize = 12
                            dist.Parent = bb
                            table.insert(authorEspObjects[plr], bb)
                        else
                            local dist = bb:FindFirstChild("DistLabel")
                            if dist then
                                dist.Text = string.format("%.0f m", distance)
                            end
                        end
                    end
                else
                    clearAuthorESP(plr)
                end
            end
        end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    clearPlayerESP(plr)
    clearAuthorESP(plr)
end)

local espAccum, pAccum = 0, 0
local _hbESP = nil
local function onHeartbeatESP(dt)
    if not espSettings.enabled and not playerEspSettings.enabled then return end
    if espSettings.enabled then
        espAccum = espAccum + dt
        if espAccum >= 0.1 then
            espAccum = 0
            updateAllESP()
        end
    end
    if playerEspSettings.enabled then
        pAccum = pAccum + dt
        if pAccum >= 0.1 then
            pAccum = 0
            updateAllPlayerESP()
        end
    end
end

--＝＝＝＝＝ 原样段 2 / 2：变卖物透视（ScrapRecycler 分类 + 0.3s 校验 / 2s 全扫） ＝＝＝＝＝
local scrapEspSettings = {
    enabled = false,
    highlightEnabled = true,
    nameEnabled = true,
    distanceEnabled = true,
    recyclerEnabled = true,
    maxDistance = 500,
    highlightColor = Color3.fromRGB(0, 255, 100),
    outlineColor = Color3.fromRGB(255, 255, 255),
    nameColor = Color3.fromRGB(0, 255, 100),
    distanceColor = Color3.fromRGB(255, 235, 59),
    textSize = 14,
    fillTransparency = 0.5,
}

local RECYCLER_COLOR = Color3.fromRGB(170, 85, 255)
local SCRAP_NAME_SET = {
    Screw = true, Pipe = true, Bucket = true, Baterry = true, Battery = true,
    Gear = true, Cleaner = true, Emerald = true, Amethyst = true, AmethystCrystal = true,
    Diamond = true, Gold = true, Copper = true, Meat = true,
}

local scrapsFolderCache = nil
local goldsFolderCache = nil

local function getScrapsFolder()
    if scrapsFolderCache and scrapsFolderCache.Parent == Workspace then return scrapsFolderCache end
    scrapsFolderCache = Workspace:FindFirstChild("Scraps")
    return scrapsFolderCache
end

local function getGoldsFolder()
    if goldsFolderCache and goldsFolderCache.Parent == Workspace then return goldsFolderCache end
    goldsFolderCache = Workspace:FindFirstChild("Golds")
    return goldsFolderCache
end

local function getScrapAnchor(obj)
    if obj:IsA("BasePart") then return obj end
    if obj:IsA("Model") or obj:IsA("Tool") then
        return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
    end
    return nil
end

local function getScrapRoot(obj)
    local scraps = getScrapsFolder()
    local golds = getGoldsFolder()
    local root = obj
    local p = obj.Parent
    while p and p ~= Workspace and p ~= scraps and p ~= golds do
        if SCRAP_NAME_SET[p.Name] or p.Name == "ScrapRecycler" then
            return p
        end
        root = p
        p = p.Parent
    end
    return root
end

local function classifyScrap(obj)
    if not (obj:IsA("BasePart") or obj:IsA("Model") or obj:IsA("Tool")) then return nil end
    if obj.Name == "ScrapRecycler" then
        if getScrapRoot(obj) ~= obj then return nil end
        return "recycler"
    end
    local kind = nil
    if SCRAP_NAME_SET[obj.Name] then
        kind = "scrap"
    else
        local scraps = getScrapsFolder()
        if scraps and obj ~= scraps and obj:IsDescendantOf(scraps) then
            kind = "scrap"
        end
        if not kind then
            local golds = getGoldsFolder()
            if golds and obj ~= golds and obj:IsDescendantOf(golds) then
                kind = "scrap"
            end
        end
    end
    if not kind then return nil end
    local root = getScrapRoot(obj)
    if root ~= obj then return nil end
    return kind
end

local scrapEspObjects = {}

local function isScrapTargetValid(obj)
    if not obj or not obj.Parent then return false end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.Character and obj:IsDescendantOf(plr.Character) then return false end
        local bp = plr:FindFirstChild("Backpack")
        if bp and obj:IsDescendantOf(bp) then return false end
    end
    local anchor = getScrapAnchor(obj)
    if not anchor then return false end
    if anchor.Transparency >= 0.99 then return false end
    if anchor.Position.Y < -500 then return false end
    return true
end

local function clearScrapESP(obj)
    local cache = scrapEspObjects[obj]
    if not cache then return end
    if cache.ancestryConn then
        pcall(function() cache.ancestryConn:Disconnect() end)
        cache.ancestryConn = nil
    end
    if cache.highlight then
        pcall(function() cache.highlight:Destroy() end)
        cache.highlight = nil
    end
    if cache.billboard then
        pcall(function() cache.billboard:Destroy() end)
        cache.billboard = nil
    end
    cache.labels = nil
    scrapEspObjects[obj] = nil
end

local function clearAllScrapESP()
    for obj in pairs(scrapEspObjects) do
        clearScrapESP(obj)
    end
end

local function updateSingleScrapESP(obj)
    local cache = scrapEspObjects[obj]
    local kind = classifyScrap(obj)
    if not scrapEspSettings.enabled or not kind then
        if cache then clearScrapESP(obj) end
        return
    end
    if kind == "recycler" and not scrapEspSettings.recyclerEnabled then
        if cache then clearScrapESP(obj) end
        return
    end
    if not isScrapTargetValid(obj) then
        if cache then clearScrapESP(obj) end
        return
    end
    local anchor = getScrapAnchor(obj)
    if not anchor then
        if cache then clearScrapESP(obj) end
        return
    end
    local distance = (Camera.CFrame.Position - anchor.Position).Magnitude
    if distance > scrapEspSettings.maxDistance then
        if cache then clearScrapESP(obj) end
        return
    end
    if not cache then
        cache = { kind = kind }
        scrapEspObjects[obj] = cache
        cache.ancestryConn = obj.AncestryChanged:Connect(function()
            pcall(updateSingleScrapESP, obj)
        end)
    end
    cache.kind = kind
    if scrapEspSettings.highlightEnabled then
        local fillColor = (kind == "recycler") and RECYCLER_COLOR or scrapEspSettings.highlightColor
        if not cache.highlight or not cache.highlight.Parent then
            local hl = Instance.new("Highlight")
            hl.Name = "ScrapESP_HL"
            hl.Adornee = obj
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.OutlineTransparency = 0
            hl.Parent = obj
            cache.highlight = hl
        end
        cache.highlight.FillColor = fillColor
        cache.highlight.OutlineColor = scrapEspSettings.outlineColor
        cache.highlight.FillTransparency = scrapEspSettings.fillTransparency
    elseif cache.highlight then
        pcall(function() cache.highlight:Destroy() end)
        cache.highlight = nil
    end
    if scrapEspSettings.nameEnabled or scrapEspSettings.distanceEnabled then
        if not cache.billboard or not cache.billboard.Parent then
            local bb = Instance.new("BillboardGui")
            bb.Name = "ScrapESP_Board"
            bb.Adornee = anchor
            bb.Size = UDim2.new(0, 200, 0, 44)
            bb.StudsOffset = Vector3.new(0, 2.5, 0)
            bb.AlwaysOnTop = true
            bb.LightInfluence = 0
            bb.MaxDistance = scrapEspSettings.maxDistance * 10
            bb.Parent = anchor
            local nl = Instance.new("TextLabel")
            nl.Name = "NameLabel"
            nl.Size = UDim2.new(1, 0, 0, 22)
            nl.BackgroundTransparency = 1
            nl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            nl.TextStrokeTransparency = 0
            nl.Font = Enum.Font.GothamBold
            nl.Parent = bb
            local dl = Instance.new("TextLabel")
            dl.Name = "DistLabel"
            dl.Size = UDim2.new(1, 0, 0, 18)
            dl.Position = UDim2.new(0, 0, 0, 22)
            dl.BackgroundTransparency = 1
            dl.Text = "0m"
            dl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            dl.TextStrokeTransparency = 0
            dl.Font = Enum.Font.GothamSemibold
            dl.Parent = bb
            cache.billboard = bb
            cache.labels = { name = nl, dist = dl }
        end
        local nl = cache.labels and cache.labels.name
        local dl = cache.labels and cache.labels.dist
        if nl then
            nl.Text = (kind == "recycler") and "废品回收机" or obj.Name
            nl.TextColor3 = (kind == "recycler") and RECYCLER_COLOR or scrapEspSettings.nameColor
            nl.TextSize = scrapEspSettings.textSize
            nl.Visible = scrapEspSettings.nameEnabled
        end
        if dl then
            dl.Text = string.format("%.0f m", distance)
            dl.TextColor3 = scrapEspSettings.distanceColor
            dl.TextSize = math.max(scrapEspSettings.textSize - 2, 8)
            dl.Visible = scrapEspSettings.distanceEnabled
        end
    elseif cache.billboard then
        pcall(function() cache.billboard:Destroy() end)
        cache.billboard = nil
        cache.labels = nil
    end
end

local function updateAllScrapESP()
    for obj in pairs(scrapEspObjects) do
        pcall(updateSingleScrapESP, obj)
    end
end

local function scanAllScraps()
    pcall(function()
        for _, d in ipairs(Workspace:GetDescendants()) do
            if classifyScrap(d) then
                updateSingleScrapESP(d)
            end
        end
    end)
end

local _daScrap = nil
local function onDescendantScrap(d)
    if not scrapEspSettings.enabled then return end
    task.defer(function()
        if classifyScrap(d) then
            pcall(updateSingleScrapESP, d)
        else
            local root = getScrapRoot(d)
            if root and classifyScrap(root) then
                pcall(updateSingleScrapESP, root)
            end
        end
    end)
end

local scrapValidateAccum, scrapScanAccum = 0, 0
local _hbScrap = nil
local function onHeartbeatScrap(dt)
    if not scrapEspSettings.enabled then
        if next(scrapEspObjects) then clearAllScrapESP() end
        return
    end
    scrapValidateAccum = scrapValidateAccum + dt
    scrapScanAccum = scrapScanAccum + dt
    if scrapValidateAccum >= 0.3 then
        scrapValidateAccum = 0
        updateAllScrapESP()
    end
    if scrapScanAccum >= 2 then
        scrapScanAccum = 0
        scanAllScraps()
    end
end

--＝＝＝＝＝ 循环按需连接：三项全关时脚本不再挂任何每帧回调 ＝＝＝＝＝
local ER_CONN = { hbESP = nil, hbScrap = nil, da = nil }
local function ER_Sync()
	local wantScrap = scrapEspSettings.enabled
	local wantESP = espSettings.enabled or playerEspSettings.enabled
	if wantESP and not ER_CONN.hbESP then ER_CONN.hbESP = RunService.Heartbeat:Connect(onHeartbeatESP) end
	if (not wantESP) and ER_CONN.hbESP then ER_CONN.hbESP:Disconnect() ER_CONN.hbESP = nil end
	if wantScrap and not ER_CONN.hbScrap then ER_CONN.hbScrap = RunService.Heartbeat:Connect(onHeartbeatScrap) end
	if (not wantScrap) and ER_CONN.hbScrap then ER_CONN.hbScrap:Disconnect() ER_CONN.hbScrap = nil end
	if wantScrap and not ER_CONN.da then ER_CONN.da = Workspace.DescendantAdded:Connect(onDescendantScrap) end
	if (not wantScrap) and ER_CONN.da then ER_CONN.da:Disconnect() ER_CONN.da = nil end
end

--＝＝＝＝＝ 面板（新写，只用于开关原版逻辑） ＝＝＝＝＝
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui")
gui.Name = "ER全透视"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999998
gui.Enabled = false
gui.Parent = PlayerGui

local box = Instance.new("Frame")
box.Name = "Box"
box.AnchorPoint = Vector2.new(0.5, 0.5)
box.Position = UDim2.new(0.5, 0, 0.5, 0)
box.Size = UDim2.new(0, 212, 0, 232)
box.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
box.BorderSizePixel = 0
box.ClipsDescendants = true
box.Active = true
box.Parent = gui
local boxCorner = Instance.new("UICorner", box)
boxCorner.CornerRadius = UDim.new(0, 10)
local boxStroke = Instance.new("UIStroke", box)
boxStroke.Color = Color3.fromRGB(70, 70, 150)
boxStroke.Thickness = 1

local header = Instance.new("Frame", box)
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 32)
header.BackgroundColor3 = Color3.fromRGB(28, 28, 40)
header.BorderSizePixel = 0
local headerCorner = Instance.new("UICorner", header)
headerCorner.CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -40, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "ER 全透视"
title.TextColor3 = Color3.fromRGB(225, 225, 245)
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -28, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(50, 30, 38)
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(220, 90, 120)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.AutoButtonColor = false
local closeCorner = Instance.new("UICorner", closeBtn)
closeCorner.CornerRadius = UDim.new(0, 6)

local body = Instance.new("Frame", box)
body.Size = UDim2.new(1, -16, 1, -42)
body.Position = UDim2.new(0, 8, 0, 38)
body.BackgroundTransparency = 1
local bodyLayout = Instance.new("UIListLayout", body)
bodyLayout.Padding = UDim.new(0, 6)
bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function newRow(text, order)
    local row = Instance.new("Frame", body)
    row.Size = UDim2.new(1, 0, 0, 34)
    row.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    local c = Instance.new("UICorner", row)
    c.CornerRadius = UDim.new(0, 7)
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 235)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    return row
end

local function makeSwitch(parent, default, callback)
    local track = Instance.new("Frame", parent)
    track.Size = UDim2.new(0, 36, 0, 18)
    track.Position = UDim2.new(1, -46, 0.5, -9)
    track.BackgroundColor3 = default and Color3.fromRGB(70, 160, 110) or Color3.fromRGB(50, 50, 70)
    track.BorderSizePixel = 0
    local tc = Instance.new("UICorner", track)
    tc.CornerRadius = UDim.new(0, 9)
    local knob = Instance.new("Frame", track)
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = default and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    local kc = Instance.new("UICorner", knob)
    kc.CornerRadius = UDim.new(0, 7)
    local hit = Instance.new("TextButton", parent)
    hit.Size = UDim2.new(1, 0, 1, 0)
    hit.BackgroundTransparency = 1
    hit.Text = ""
    local state = default
    local function render()
        track.BackgroundColor3 = state and Color3.fromRGB(70, 160, 110) or Color3.fromRGB(50, 50, 70)
        knob.Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
    end
    hit.MouseButton1Click:Connect(function()
        state = not state
        render()
        if callback then callback(state) end
    end)
    return {
        set = function(v)
            state = v
            render()
        end,
    }
end

local rangeRow = Instance.new("Frame", body)
rangeRow.Size = UDim2.new(1, 0, 0, 48)
rangeRow.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
rangeRow.BorderSizePixel = 0
rangeRow.LayoutOrder = 4
local rc = Instance.new("UICorner", rangeRow)
rc.CornerRadius = UDim.new(0, 7)
local rangeLbl = Instance.new("TextLabel", rangeRow)
rangeLbl.Size = UDim2.new(1, -20, 0, 18)
rangeLbl.Position = UDim2.new(0, 10, 0, 4)
rangeLbl.BackgroundTransparency = 1
rangeLbl.Text = "显示距离 500"
rangeLbl.TextColor3 = Color3.fromRGB(220, 220, 235)
rangeLbl.Font = Enum.Font.Gotham
rangeLbl.TextSize = 12
rangeLbl.TextXAlignment = Enum.TextXAlignment.Left
local bar = Instance.new("Frame", rangeRow)
bar.Size = UDim2.new(1, -24, 0, 6)
bar.Position = UDim2.new(0, 12, 0, 32)
bar.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
bar.BorderSizePixel = 0
local bc = Instance.new("UICorner", bar)
bc.CornerRadius = UDim.new(0, 3)
local fill = Instance.new("Frame", bar)
fill.Size = UDim2.new((500 - 50) / 1950, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(110, 110, 255)
fill.BorderSizePixel = 0
local fc = Instance.new("UICorner", fill)
fc.CornerRadius = UDim.new(0, 3)
local knob2 = Instance.new("TextButton", bar)
knob2.Size = UDim2.new(0, 14, 0, 14)
knob2.Position = UDim2.new((500 - 50) / 1950, -7, 0.5, -7)
knob2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
knob2.Text = ""
knob2.BorderSizePixel = 0
local kc2 = Instance.new("UICorner", knob2)
kc2.CornerRadius = UDim.new(0, 7)

local hint = Instance.new("TextLabel", body)
hint.Size = UDim2.new(1, 0, 0, 14)
hint.BackgroundTransparency = 1
hint.LayoutOrder = 5
hint.Text = "拖标题栏移动 · 距离对三种透视同时生效"
hint.TextColor3 = Color3.fromRGB(140, 140, 170)
hint.Font = Enum.Font.Gotham
hint.TextSize = 10
hint.TextWrapped = true

-- 拖动
do
    local dragging, dragStart, startPos
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = box.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            local d = input.Position - dragStart
            box.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end


--＝＝＝＝＝ 开关与 API ＝＝＝＝＝
local function setRange(v)
    v = math.clamp(math.floor(tonumber(v) or 500), 50, 2000)
    espSettings.maxDistance = v
    playerEspSettings.maxDistance = v
    scrapEspSettings.maxDistance = v
    local alpha = (v - 50) / 1950
    fill.Size = UDim2.new(alpha, 0, 1, 0)
    knob2.Position = UDim2.new(alpha, -7, 0.5, -7)
    rangeLbl.Text = "显示距离 " .. v
    return v
end

local sw = {}

sw.monsters = makeSwitch(newRow("怪物透视", 1), false, function(v)
    espSettings.enabled = v
    if not v then clearAllESP() end
    ER_Sync()
end)

sw.players = makeSwitch(newRow("玩家透视", 2), false, function(v)
    playerEspSettings.enabled = v
    if not v then clearAllPlayerESP() end
    ER_Sync()
end)

sw.scraps = makeSwitch(newRow("变卖物透视", 3), false, function(v)
    scrapEspSettings.enabled = v
    if v then
        scanAllScraps()
    else
        clearAllScrapESP()
    end
    ER_Sync()
end)

do
    local sliding = false
    local function update(input)
        if not sliding then return end
        local pos = (input.UserInputType == Enum.UserInputType.Touch) and input.Position or UserInputService:GetMouseLocation()
        local rel = math.clamp((pos.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        setRange(50 + rel * 1950)
    end
    knob2.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = true
        end
    end)
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = true
            update(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = false
        end
    end)
    UserInputService.InputChanged:Connect(update)
end

closeBtn.MouseButton1Click:Connect(function()
    gui.Enabled = false
end)

_G.ERSeeAll = {
    monsters = function(v)
        sw.monsters.set(not not v)
        espSettings.enabled = not not v
        if not v then clearAllESP() end
        ER_Sync()
    end,
    players = function(v)
        sw.players.set(not not v)
        playerEspSettings.enabled = not not v
        if not v then clearAllPlayerESP() end
        ER_Sync()
    end,
    scraps = function(v)
        sw.scraps.set(not not v)
        scrapEspSettings.enabled = not not v
        if v then scanAllScraps() else clearAllScrapESP() end
        ER_Sync()
    end,
    setRange = setRange,
    state = function()
        return {
            monsters = espSettings.enabled,
            players = playerEspSettings.enabled,
            scraps = scrapEspSettings.enabled,
            range = espSettings.maxDistance,
        }
    end,
}

print("[ERSeeAll] 已加载：怪物/玩家/变卖物透视，_G.ERSeeAll 可编程开关")
	return _G.ERSeeAll
end)()

function _GetERPanel()
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	return pg and pg:FindFirstChild("ER全透视") or nil
end

local Tab1 = Window:MakeTab({ Name = "视觉与ESP", Icon = "eye" })
local T1_Left, T1_Right = Tab1:AddSection({ Name = "透视（ER 引擎）" }), Tab1:AddSection({ Name = "环境与显示" })

T1_Left:AddToggle({ Name = "★ 怪物透视", Default = false, Callback = function(v) ERSeeAllAPI.monsters(v) end })
T1_Left:AddToggle({ Name = "★ 玩家透视", Default = false, Callback = function(v) ERSeeAllAPI.players(v) end })
T1_Left:AddToggle({ Name = "★ 变卖物透视", Default = false, Callback = function(v) ERSeeAllAPI.scraps(v) end })
T1_Left:AddSlider({ Name = "透视显示距离", Min = 50, Max = 2000, Default = 500, Increment = 50, Color = Color3.fromRGB(110, 110, 255), Callback = function(v) ERSeeAllAPI.setRange(v) end })
T1_Left:AddButton({ Name = "显示 / 隐藏 透视面板", Callback = function()
	local g = _GetERPanel()
	if g then g.Enabled = not g.Enabled else OrionLib:MakeNotification({ Name = "透视面板", Content = "未找到 ER全透视 面板", Time = 3 }) end
end })
T1_Left:AddLabel("透视已换成 ER 引擎：怪物 / 玩家 / 变卖物 / 回收机。自带独立面板，可拖动、可关。")

T1_Left:AddToggle({ Name = "隐藏尸体", Default = false, Callback = function(v) State.HideBodies = v if v then for _, model in ipairs(Workspace:GetDescendants()) do hideBody(model) end if not bodyConnection then bodyConnection = Workspace.DescendantAdded:Connect(function(model) if State.HideBodies then hideBody(model) end end) end else if bodyConnection then bodyConnection:Disconnect() bodyConnection = nil end end end })
T1_Right:AddToggle({ Name = "夜视模式 (BKU原生)", Default = false, Callback = function(v) State.NightVis = v if not v then Lighting.Brightness, Lighting.Ambient, Lighting.ClockTime = OrigLighting.Brightness, OrigLighting.Ambient, OrigLighting.ClockTime end end })
T1_Right:AddToggle({ Name = "第三人称强开 (自由缩放)", Default = false, Callback = function(v) State.ThirdPerson = v if not v then LocalPlayer.CameraMinZoomDistance = OrigCamera.MinZoom LocalPlayer.CameraMaxZoomDistance = OrigCamera.MaxZoom LocalPlayer.CameraMode = OrigCamera.Mode end end })
T1_Right:AddButton({ Name = "微亮模式", Callback = function() Lighting.Ambient = Color3.fromRGB(100,100,100) Lighting.Brightness = 1 end })
T1_Right:AddButton({ Name = "极亮模式", Callback = function() Lighting.Ambient = Color3.fromRGB(255,255,255) Lighting.Brightness = 2 end })
T1_Right:AddSlider({ Name = "时间调节 (0-24)", Min = 0, Max = 24, Default = 14, Increment = 1, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) Lighting.ClockTime = v end })
T1_Right:AddSlider({ Name = "相机视野 FOV", Min = 70, Max = 120, Default = 70, Increment = 5, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) if Camera then Camera.FieldOfView = v end end })

-- ===================== ER 删跳杀动画（怪物突脸清理，原样引擎 + 按需启停） =====================
local JumpscareKill = (function()
	local PlayersSvc = game:GetService("Players")
	local WorkspaceSvc = game:GetService("Workspace")
	local LP = PlayersSvc.LocalPlayer

	local jumpscareActive = false
	local jumpscareObjectNames = {
		"ScarJumpscare","SandmanJumpscare","LurkerKill","LostJumpscare","KusJumpscare","GusJumpscare","DusJumpscare","BloodManKill","AshyJumpscare",
		"SandGuyJumpscare","NoxarJumpscare","MeatJumpscare","FearfulJumpscare","BillyJumpscare","StalkerJumpscare","JohnJumpscare"
	}
	local jumpscareScriptNames = {
		"PlayScarJumpscareAnimLocal","PlaySawRunnerJumpscareAnimLocal","PlaySandmanJumpscareAnimLocal","PlayLurkerJumpscareAnimLocal","PlayLostJumpscareAnimLocal","PlayKusJumpscareAnimLocal","PlayGusJumpscareAnimLocal","PlayDusJumpscareAnimLocal","PlayBloodManJumpscareAnimLocal","PlayAshyJumpscareAnimLocal",
		"PlaySandGuyJumpscareAnimLocal","PlayNoxarJumpscareAnimLocal","PlayMeatJumpscareAnimLocal","PlayFearfulJumpscareAnimLocal","PlayBillyJumpscareAnimLocal","PlayStalkerJumpscareAnimLocal","PlayJohnJumpscareAnimLocal"
	}

	local function purgeJumpscare()
		local jumpscares = WorkspaceSvc:FindFirstChild("Jumpscares")
		if jumpscares then
			for _, n in ipairs(jumpscareObjectNames) do
				local obj = jumpscares:FindFirstChild(n)
				if obj then
					pcall(function() obj:Destroy() end)
				end
			end
			for _, obj in ipairs(jumpscares:GetChildren()) do
				local nm = obj.Name
				if nm:match("Jumpscare") or nm:match("Kill") or nm:match("Scare") then
					pcall(function() obj:Destroy() end)
				end
			end
		end
		local playerScripts = LP:FindFirstChild("PlayerScripts")
		if playerScripts then
			for _, obj in ipairs(playerScripts:GetChildren()) do
				if table.find(jumpscareScriptNames, obj.Name) then
					pcall(function()
						if obj:IsA("LocalScript") or obj:IsA("Script") then
							obj.Enabled = false
						end
						obj:Destroy()
					end)
				end
			end
		end
		local playerGui = LP:FindFirstChild("PlayerGui")
		if playerGui then
			for _, gui in ipairs(playerGui:GetChildren()) do
				local nm = gui.Name
				if nm:match("Jumpscare") or nm:match("Scare") or nm:match("JumpScare") then
					pcall(function() gui:Destroy() end)
				end
			end
		end
	end

	local function setJumpscareBlock(state)
		if state then
			if jumpscareActive then return end
			jumpscareActive = true
			purgeJumpscare()
			task.spawn(function()
				while jumpscareActive do
					purgeJumpscare()
					task.wait(0.3)
				end
			end)
		else
			jumpscareActive = false
		end
	end

	local api = {
		purge = purgeJumpscare,
		enable = function() setJumpscareBlock(true) return true end,
		disable = function() setJumpscareBlock(false) return false end,
		toggle = function() setJumpscareBlock(not jumpscareActive) return jumpscareActive end,
		isOn = function() return jumpscareActive end,
	}
	_G.ERNoJumpscare = api
	return api
end)()

local TabFight = Window:MakeTab({ Name = "战斗与实用", Icon = "sword" }) local F_Left, F_Right = TabFight:AddSection({ Name = "战斗" }), TabFight:AddSection({ Name = "安全彩蛋破解" })
-- ===== 反NPC：仓库外链加载（文件名带 %0D%0A，必须编码）=====
local AntiNPC_URLS = {
    "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/Script/%E5%8F%8DNPC.lua%0D%0A",
    "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/Script/%E5%8F%8DNPC.lua",
}
local AntiNPC_Loaded = false
local AntiNPC_Label = F_Left:AddLabel("反NPC：未加载")
local function AntiNPC_Fetch(url, sec)
    local done, body = false, nil
    task.spawn(function()
        local ok, res = pcall(function() return game:HttpGet(url) end)
        if ok and type(res) == "string" then body = res end
        done = true
    end)
    local waited = 0
    while not done and waited < (sec or 12) do task.wait(0.05) waited = waited + 0.05 end
    return body
end
local function AntiNPC_Load()
    if AntiNPC_Loaded then
        OrionLib:MakeNotification({ Name = "反NPC", Content = "已经加载过了，重进服务器再加载", Time = 3 })
        return
    end
    OrionLib:MakeNotification({ Name = "反NPC", Content = "正在从仓库拉取…", Time = 3 })
    task.spawn(function()
        for _, url in ipairs(AntiNPC_URLS) do
            local body = AntiNPC_Fetch(url, 12)
            if type(body) == "string" and #body > 200 then
                local fn, cerr = loadstring(body)
                if type(fn) ~= "function" then
                    AntiNPC_Label:Set("反NPC：源码解析失败")
                    OrionLib:MakeNotification({ Name = "反NPC 解析失败", Content = tostring(cerr):sub(1, 90), Time = 6 })
                    return
                end
                local ok, err = pcall(fn)
                if ok then
                    AntiNPC_Loaded = true
                    AntiNPC_Label:Set("反NPC：已加载（" .. math.floor(#body / 1024) .. "KB）")
                    OrionLib:MakeNotification({ Name = "反NPC", Content = "加载成功", Time = 3 })
                else
                    AntiNPC_Label:Set("反NPC：执行报错")
                    OrionLib:MakeNotification({ Name = "反NPC 执行报错", Content = tostring(err):sub(1, 90), Time = 6 })
                end
                return
            end
        end
        AntiNPC_Label:Set("反NPC：仓库里没找到文件")
        OrionLib:MakeNotification({ Name = "反NPC", Content = "两个路径都 404，确认文件已推到仓库", Time = 6 })
    end)
end
F_Left:AddButton({ Name = "★ 加载反NPC", Callback = function() AntiNPC_Load() end })

F_Left:AddButton({ Name = "★ 启动刷钱 (money.lua)", Callback = function()
    OrionLib:MakeNotification({ Name = "刷钱", Content = "正在加载 money.lua …", Time = 3 })
    task.spawn(function()
        local ok, err = pcall(function()
            local src = game:HttpGet("https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/money.lua")
            if not src or src == "" then error("获取源码失败，为空。") end
            local fn, ce = loadstring(src)
            if not fn then error("编译失败: " .. tostring(ce)) end
            fn()
        end)
        if ok then
            OrionLib:MakeNotification({ Name = "刷钱已启动", Content = "money.lua 已加载，用它自己的界面操作。", Time = 5 })
        else
            OrionLib:MakeNotification({ Name = "刷钱加载失败", Content = "请查看控制台报错。", Time = 5 })
            warn("[刷钱] " .. tostring(err))
        end
    end)
end })
F_Left:AddLabel("刷钱已改为独立脚本（money.lua），点上面按钮加载，界面由它自带；本脚本不再内置任何刷钱逻辑。")
F_Left:AddToggle({ Name = "★ 防脚滑 (消除惯性)", Default = false, Callback = function(v) toggleAntiSlippery(v) end })
F_Left:AddToggle({ Name = "立即互动 (秒开箱子)", Default = false, Callback = function(v) UpdatePrompts(v) end })
F_Left:AddToggle({ Name = "★ 视角平滑追踪 (最近怪物)", Default = false, Callback = function(v) State.AutoFollow = v end })
F_Left:AddToggle({ Name = "★ 自动朝向 BloodMan (视线)", Default = false, Callback = function(v) State.LockBloodman = v if v then OrionLib:MakeNotification({ Name = "朝向锁定", Content = "已开启：有视线时自动面向 BloodMan。", Time = 4 }) end end })
F_Left:AddDropdown({ Name = "锁定模式", Default = "锁定视角", Options = {"锁定视角", "锁定身体"}, Callback = function(opt) State.LockBloodmanMode = opt end })
F_Left:AddSlider({ Name = "锁定距离上限 (9999=不限)", Min = 200, Max = 9999, Default = 9999, Increment = 100, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) State.LockBloodmanDistance = v end })
F_Left:AddToggle({ Name = "物理隐身 (服务器同步)", Default = false, Callback = function(v) toggleInvisibility(v) end })
F_Right:AddToggle({ Name = "循环安全破解彩蛋门槛", Default = false, Callback = function(v) State.SafeEggLoop = v if v then if not State._eggThread or coroutine.status(State._eggThread) == "dead" then State._eggThread = coroutine.create(function() while State.SafeEggLoop do local rs = game:GetService("ReplicatedStorage") for _, obj in ipairs(rs:GetDescendants()) do if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then local name = obj.Name:lower() local isTarget = false for _, kw in ipairs(State.EggKeywords) do if name:find(kw, 1, true) then isTarget = true break end end if isTarget then if obj:IsA("RemoteEvent") then pcall(function() obj:FireServer("unlock") end) pcall(function() obj:FireServer(true) end) elseif obj:IsA("RemoteFunction") then pcall(function() obj:InvokeServer("unlock") end) end end end end task.wait(State.SafeEggInterval) end end) coroutine.resume(State._eggThread) end OrionLib:MakeNotification({ Name = "安全破解", Content = "已开启，仅针对关键 Remote 发包。", Time = 3 }) end end })
F_Right:AddSlider({ Name = "破解循环间隔 (秒)", Min = 0.5, Max = 5, Default = 2.0, Increment = 0.5, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) State.SafeEggInterval = v end })
F_Right:AddTextbox({ Name = "自定义彩蛋关键词", Default = "egg,event,halloween,portal,gate,altar,unlock,badge,mode", TextDisappear = false, Callback = function(t) local new = {} for w in string.gmatch(t, "([^,]+)") do table.insert(new, string.lower(w):gsub("%s+", "")) end State.EggKeywords = new end })
F_Right:AddToggle({ Name = "删除怪物突脸 (跳杀清理)", Default = false, Callback = function(v)
	if v then JumpscareKill.enable() else JumpscareKill.disable() end
	if v then OrionLib:MakeNotification({ Name = "删跳杀", Content = "已开启：每 0.3 秒清空突脸物件与动画脚本", Time = 3 }) end
end })
F_Right:AddButton({ Name = "立即清一次突脸", Callback = function()
	JumpscareKill.purge()
	OrionLib:MakeNotification({ Name = "删跳杀", Content = "已执行一次突脸清理", Time = 2 })
end })

local Tab2 = Window:MakeTab({ Name = "移动与物理", Icon = "activity" }) local T2_Left, T2_Right = Tab2:AddSection({ Name = "移动与飞行" }), Tab2:AddSection({ Name = "物理与环境" })
T2_Left:AddSlider({ Name = "行走速度", Min = 0, Max = 500, Default = initialSpeed, Increment = 1, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) spdSetValue(v) end })
T2_Left:AddToggle({ Name = "开启速度修改", Default = false, Callback = function(v) spdSetEnabled(v) end })
T2_Left:AddSlider({ Name = "跳跃高度", Min = 50, Max = 300, Default = initialJump, Increment = 5, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) local char = LocalPlayer.Character if char and char:FindFirstChild("Humanoid") then char.Humanoid.JumpPower = v end end })
T2_Left:AddToggle({ Name = "穿墙 (Noclip)", Default = false, Callback = function(v) toggleNoclip(v) end })
T2_Left:AddToggle({ Name = "无限跳跃", Default = false, Callback = function(v) toggleInfJump(v) end })
T2_Left:AddToggle({ Name = "★ 强制开启跳跃 (显示跳跃按钮)", Default = false, Callback = function(v)
    local msg = toggleForceJump(v)
    OrionLib:MakeNotification({ Name = "强制跳跃", Content = msg, Time = 4 })
end })
T2_Left:AddDropdown({ Name = "飞行内核选择", Default = "Smooth", Options = {"Smooth", "CFrame", "Classic"}, Callback = function(opt) State.FlyMode = opt if State.Fly then toggleFly(false) task.wait(0.1) toggleFly(true) end end })
T2_Left:AddToggle({ Name = "自研无感飞行 (视线版)", Default = false, Callback = function(v) toggleFly(v) end })
T2_Left:AddSlider({ Name = "飞行速度", Min = 20, Max = 150, Default = 60, Increment = 10, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) State.FlySpeed = v FlyEngineAPI.setSpeed(v) end })
T2_Right:AddSlider({ Name = "全局重力调节", Min = 0, Max = 196, Default = 196, Increment = 5, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) Workspace.Gravity = v end })
T2_Right:AddToggle({ Name = "固定自己 (防拖拽)", Default = false, Callback = function(v) State.FreezeSelf = v local char = LocalPlayer.Character local hrp = char and char:FindFirstChild("HumanoidRootPart") if hrp then hrp.Anchored = v end end })
T2_Right:AddToggle({ Name = "★ 防摔倒 (被束缚自动解绑)", Default = false, Callback = function(v) AntiRagdollAPI.set(v) end })

local Tab3 = Window:MakeTab({ Name = "传送与保命", Icon = "shield" }) local T3_Left, T3_Right = Tab3:AddSection({ Name = "快捷传送" }), Tab3:AddSection({ Name = "极限生存" })
T3_Left:AddButton({ Name = "传送到准星位置", Callback = function() local char = LocalPlayer.Character if char and char:FindFirstChild("HumanoidRootPart") and Mouse.Hit then char.HumanoidRootPart.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0)) end end })
T3_Left:AddButton({ Name = "传送到出生点", Callback = function() local sp = Workspace:FindFirstChildOfClass("SpawnLocation") local char = LocalPlayer.Character if sp and char and char:FindFirstChild("HumanoidRootPart") then char.HumanoidRootPart.CFrame = sp.CFrame + Vector3.new(0, 3, 0) end end })
local MemoryPoint = nil
T3_Left:AddButton({ Name = "记录当前位置 (记忆点)", Callback = function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then OrionLib:MakeNotification({ Name = "记忆点", Content = "角色未就绪", Time = 3 }) return end
    MemoryPoint = hrp.CFrame
    OrionLib:MakeNotification({ Name = "记忆点", Content = string.format("已记录：%.0f, %.0f, %.0f", MemoryPoint.X, MemoryPoint.Y, MemoryPoint.Z), Time = 4 })
end })
T3_Left:AddButton({ Name = "传送到记忆点", Callback = function()
    if not MemoryPoint then OrionLib:MakeNotification({ Name = "记忆点", Content = "还没记录过位置，先点上面那个", Time = 4 }) return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then OrionLib:MakeNotification({ Name = "记忆点", Content = "角色未就绪", Time = 3 }) return end
    pcall(function()
        hrp.CFrame = MemoryPoint + Vector3.new(0, 3, 0)
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end)
    OrionLib:MakeNotification({ Name = "记忆点", Content = "已传送到记忆点", Time = 3 })
end })
T3_Left:AddButton({ Name = "清除记忆点", Callback = function()
    MemoryPoint = nil
    OrionLib:MakeNotification({ Name = "记忆点", Content = "已清除", Time = 3 })
end })
T3_Right:AddToggle({ Name = "无限体力", Default = false, Callback = function(v) State.InfStamina = v end })
T3_Right:AddButton({ Name = "立即复活", Callback = function()
    local ok = RespawnAPI.Respawn()
    OrionLib:MakeNotification({ Name = "复活", Content = ok and "已点击复活" or "复活失败", Time = 3 })
end })
T3_Right:AddToggle({ Name = "★ 快速复活 (死亡自动复活)", Default = false, Callback = function(v)
    RespawnAPI.SetAuto(v)
    OrionLib:MakeNotification({ Name = "复活", Content = v and "快速复活已开启" or "快速复活已关闭", Time = 3 })
end })
T3_Right:AddToggle({ Name = "性能模式 (关特效)", Default = false, Callback = function(v) if v then State._perfShadow = Lighting.GlobalShadows State._perfOff = {} Lighting.GlobalShadows = false for _, obj in pairs(Workspace:GetDescendants()) do if obj:IsA("ParticleEmitter") or obj:IsA("Smoke") or obj:IsA("Fire") then if obj.Enabled then obj.Enabled = false table.insert(State._perfOff, obj) end end end else if State._perfShadow ~= nil then Lighting.GlobalShadows = State._perfShadow end for _, obj in ipairs(State._perfOff or {}) do pcall(function() if obj.Parent then obj.Enabled = true end end) end State._perfOff = nil end end })
T3_Right:AddButton({ Name = "★ 开启无敌 (godmode.lua)", Callback = function()
    OrionLib:MakeNotification({ Name = "无敌", Content = "正在加载 godmode.lua …", Time = 3 })
    task.spawn(function()
        local SOURCES = {
            "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/godmode.lua",
            "https://cdn.jsdelivr.net/gh/a15826033104-afk/roblox-Script@main/godmode.lua",
            "https://gh-proxy.com/https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/godmode.lua",
        }
        local src, used = nil, nil
        for _, u in ipairs(SOURCES) do
            local ok, res = pcall(function() return game:HttpGet(u) end)
            if ok and type(res) == "string" and #res > 1000 then
                src, used = res, u
                break
            end
        end
        if not src then
            OrionLib:MakeNotification({ Name = "无敌加载失败", Content = "三个源都拉不到 godmode.lua，检查网络。", Time = 6 })
            return
        end
        local ok, err = pcall(function()
            local fn, ce = loadstring(src)
            if not fn then error("编译失败: " .. tostring(ce)) end
            fn()
        end)
        if ok then
            OrionLib:MakeNotification({ Name = "无敌已启动", Content = string.format("godmode.lua 已加载（%.0f KB），开关在它自己的界面里。", #src / 1024), Time = 6 })
        else
            OrionLib:MakeNotification({ Name = "无敌加载失败", Content = tostring(err):sub(1, 120), Time = 8 })
        end
    end)
end })
T3_Right:AddLabel("无敌由独立脚本（godmode.lua）提供，点上面按钮加载；开关与界面由它自带，本脚本不内置无敌逻辑。")

T3_Right:AddToggle({ Name = "★ 怪物逼近提醒", Default = false, Callback = function(v)
    MonsterAlertAPI.setNotify(function(title, content)
        OrionLib:MakeNotification({ Name = tostring(title), Content = tostring(content), Time = 4 })
    end)
    MonsterAlertAPI.set(v)
    if v then
        OrionLib:MakeNotification({ Name = "怪物提醒", Content = string.format("已开启：警戒半径 %.0f 米，冷却 %.0f 秒", MonsterAlertAPI.getRadius(), MonsterAlertAPI.getCooldown()), Time = 4 })
    end
end })
T3_Right:AddSlider({ Name = "警戒半径 (米)", Min = 30, Max = 500, Default = 120, Increment = 10, Color = Color3.fromRGB(255, 80, 80), Callback = function(v) MonsterAlertAPI.setRadius(v) end })
T3_Right:AddSlider({ Name = "提醒冷却 (秒)", Min = 1, Max = 15, Default = 3, Increment = 1, Color = Color3.fromRGB(255, 80, 80), Callback = function(v) MonsterAlertAPI.setCooldown(v) end })
T3_Right:AddButton({ Name = "关闭脚本 UI", Callback = function() Workspace.Gravity = 196 if Camera then Camera.FieldOfView = 70 end if OrionLib then OrionLib:Destroy() end end })

local TabExternal = Window:MakeTab({ Name = "外部脚本注入", Icon = "file-code" }) local Ext_Left, Ext_Right = TabExternal:AddSection({ Name = "一键注入功能" }), TabExternal:AddSection({ Name = "说明" })
local function injectExternalScript(scriptName, url) OrionLib:MakeNotification({ Name = "外部脚本", Content = "正在请求加载 " .. scriptName .. " ...", Time = 3 }) task.spawn(function() local ok, err = pcall(function() local source = game:HttpGet(url) if not source or source == "" then error("获取源码失败，为空。") end local func, compileErr = loadstring(source) if not func then error("编译失败: " .. tostring(compileErr)) end func() end) if ok then OrionLib:MakeNotification({ Name = "注入成功", Content = scriptName .. " 已成功运行！", Time = 4 }) else OrionLib:MakeNotification({ Name = "注入失败", Content = scriptName .. " 加载报错，请查看控制台。", Time = 5 }) warn("[" .. scriptName .. "] 注入失败: " .. tostring(err)) end end) end
Ext_Left:AddButton({ Name = "打开监控 (看摄像头)", Callback = function() injectExternalScript("看监控", "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/%E7%9B%91%E6%8E%A7.lua") end })
Ext_Left:AddButton({ Name = "注入 茉莉璐 脚本", Callback = function() injectExternalScript("茉莉璐", "https://raw.githubusercontent.com/M0Li1u/GhostlyPilot--/refs/heads/main/LETHAL-APE.lua") end })
Ext_Left:AddButton({ Name = "注入 BKU 最新版", Callback = function() injectExternalScript("BKU 最新版", "https://raw.githubusercontent.com/Baloksxin/ROBLOX-BKU-SCRIPT/refs/heads/main/BKU%20SCRIPT.LUA") end })
Ext_Left:AddButton({ Name = "注入 BKU 旧版", Callback = function() injectExternalScript("BKU 旧版", "https://flowauth.net/v1/loaders/BKU-script-legacy.lua") end })
Ext_Right:AddLabel("1. 点击左侧按钮即可自动下载并注入对应的外部脚本。\n2. 你的主 UI 与本脚本功能不受影响，两者可同时运行。\n3. 「打开监控」进入后可点 < 上一个相机 / 下一个相机 > 切换，点「退出查看」还原视角。\n4. 监控会加一层模糊与 CRT 效果，属正常现象，退出即恢复。\n5. 如果提示注入失败，通常是对方服务器暂时抽风，稍后再试即可。")

-- ===================== 彩色猴子 =====================
local ColorMonkey = { Running = false, Parts = 0, Thread = nil, Conns = {}, MuteSound = false, Speed = 5, Interval = 0.08 }

-- 变色速度：1-10，越大越快；5 = 0.08 秒（与旧版手感一致）
local function CM_ApplySpeed(v)
    v = tonumber(v) or 5
    if v < 1 then v = 1 elseif v > 10 then v = 10 end
    ColorMonkey.Speed = v
    ColorMonkey.Interval = 0.4 / v
end
CM_ApplySpeed(5)

local function CM_Collect()
    local list = {}
    local folder = Workspace:FindFirstChild("Colors") or Workspace:FindFirstChild("ColorCustomizations")
    if folder then
        for _, c in ipairs(folder:GetChildren()) do
            if c:IsA("BasePart") and c.Name ~= "Vip" and c.Name ~= "ButtonRainbow" then table.insert(list, c) end
        end
    else
        for _, c in ipairs(Workspace:GetDescendants()) do
            if c:IsA("BasePart") then
                local n = c.Name
                if (string.match(n, "^Button.+") or n == "Colorir") and n ~= "Vip" and n ~= "ButtonRainbow" then
                    table.insert(list, c)
                end
            end
        end
    end
    if #list == 0 then return {} end
    table.sort(list, function(a, b) return a.Color:ToHSV() < b.Color:ToHSV() end)
    local uniq, lastHue = {}, -1
    for _, part in ipairs(list) do
        local h = part.Color:ToHSV()
        if lastHue == -1 or math.abs(h - lastHue) > 0.04 then
            table.insert(uniq, part)
            lastHue = h
        end
    end
    if #uniq == 0 then uniq = list end
    return uniq
end

function ColorMonkey.Start()
    if ColorMonkey.Running then return true end
    local parts = CM_Collect()
    if #parts == 0 then
        OrionLib:MakeNotification({ Name = "彩色猴子", Content = "没找到可点击的色块（要进对应游戏才有）", Time = 5 })
        return false
    end
    ColorMonkey.Parts = #parts
    ColorMonkey.Running = true
    if ColorMonkey.MuteSound then
        for _, p in ipairs(parts) do
            for _, d in ipairs(p:GetDescendants()) do
                if d:IsA("Sound") then pcall(function() d:Destroy() end) end
            end
            table.insert(ColorMonkey.Conns, p.DescendantAdded:Connect(function(d)
                if d:IsA("Sound") then pcall(function() d:Destroy() end) end
            end))
        end
    end
    ColorMonkey.Thread = task.spawn(function()
        while ColorMonkey.Running do
            for _, p in ipairs(parts) do
                if not ColorMonkey.Running then break end
                if p and p.Parent then
                    local cd = p:FindFirstChildOfClass("ClickDetector")
                    if cd and fireclickdetector then
                        pcall(fireclickdetector, cd)
                    else
                        local ch = LocalPlayer.Character
                        local root = ch and ch:FindFirstChild("HumanoidRootPart")
                        if root and firetouchinterest then
                            pcall(firetouchinterest, p, root, 0)
                            task.wait()
                            pcall(firetouchinterest, p, root, 1)
                        end
                    end
                end
                task.wait(ColorMonkey.Interval or 0.08)
            end
        end
        ColorMonkey.Thread = nil
    end)
    return true
end

function ColorMonkey.Stop()
    ColorMonkey.Running = false
    for _, c in ipairs(ColorMonkey.Conns) do pcall(function() c:Disconnect() end) end
    ColorMonkey.Conns = {}
    return true
end

-- ===================== 控制NPC Tab =====================
local TabNPC = Window:MakeTab({ Name = "控制NPC", Icon = "users" })
local NPC_Left, NPC_Right = TabNPC:AddSection({ Name = "NPC 控制" }), TabNPC:AddSection({ Name = "防乱动 / 黑屏" })

NPC_Left:AddButton({ Name = "注入 NPC 控制 (qwerty38)", Callback = function() injectExternalScript("NPC 控制", "https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty38.lua") end })
NPC_Left:AddButton({ Name = "固定在 NPC 脚下 (Below.lua)", Callback = function()
    OrionLib:MakeNotification({ Name = "Below", Content = "正在加载固定在 NPC 脚下 …", Time = 3 })
    task.spawn(function()
        local ok, err = pcall(function()
            local src = game:HttpGet("https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/Below.lua")
            if not src or src == "" then error("源码为空（网络或文件路径问题）") end
            local fn, ce = loadstring(src)
            if not fn then error("编译失败: " .. tostring(ce)) end
            fn()
        end)
        if ok then
            OrionLib:MakeNotification({ Name = "Below", Content = "已执行，固定在 NPC 脚下。", Time = 4 })
        else
            OrionLib:MakeNotification({ Name = "Below", Content = "加载失败：" .. tostring(err), Time = 8 })
        end
    end)
end })
NPC_Left:AddButton({ Name = "删除安全阻挡 (控制NPC用)", Confirm = "删掉安全阻挡可能导致角色被卡住，确定？", Callback = function()
    local n = RemoveSafeZones()
    OrionLib:MakeNotification({ Name = "安全阻挡", Content = "已删除 " .. tostring(n) .. " 个（safe / SafeZone / AntiVoid）", Time = 4 })
end })

NPC_Right:AddToggle({ Name = "★ 防NPC乱动 (压住 MoveTo / WalkToPoint)", Default = false, Callback = function(v)
    if v and type(hookmetamethod) ~= "function" then
        OrionLib:MakeNotification({ Name = "防NPC乱动", Content = "执行器没有 hookmetamethod，已改用黑屏修复里的 WalkTo 冻结", Time = 6 })
        toggleBlackFix(true)
        return
    end
    SetAntiNpcMove(v)
    OrionLib:MakeNotification({ Name = "防NPC乱动", Content = v and "已开启：受控 NPC 的 MoveTo / WalkToPoint 会被压住" or "已关闭：不再压住 NPC 走位", Time = 4 })
end })
NPC_Right:AddToggle({ Name = "控制怪物黑屏修复 (停用 Damage + 拦 MoveTo)", Default = false, Callback = function(v)
    toggleBlackFix(v)
    OrionLib:MakeNotification({ Name = "黑屏修复", Content = v and "已开启：已停用 PlayerScripts/Damage，拦截 MoveTo 与 WalkToPoint" or "已关闭：Damage 脚本已恢复", Time = 5 })
end })
NPC_Right:AddToggle({ Name = "额外拦截 MoveTo (需要执行器支持)", Default = false, Callback = function(v)
    UseNamecallHook = v and true or false
    if v then
        local ok = InstallMoveToHook()
        OrionLib:MakeNotification({ Name = "MoveTo 拦截", Content = ok and "已安装" or "执行器不支持 getrawmetatable，已跳过（不影响去黑屏）", Time = 5 })
    end
end })
NPC_Right:AddButton({ Name = "一键去黑屏 (立即执行)", Callback = function()
    local n, hooked, frozen = BlackFixOnce()
    OrionLib:MakeNotification({ Name = "去黑屏", Content = "Damage 停用 " .. tostring(n) .. " 个｜MoveTo 拦截 " .. (hooked and "已装" or "失败") .. "｜冻结受控怪物 " .. tostring(frozen) .. " 个", Time = 6 })
end })

-- ===================== 杂项 Tab =====================
local TabMisc = Window:MakeTab({ Name = "杂项", Icon = "settings" }) 
local Misc_Left, Misc_Right = TabMisc:AddSection({ Name = "实用工具" }), TabMisc:AddSection({ Name = "自定义踢出 / 退出" })
-- 彩色猴子（1.6.12 重建杂项时被误删，此处恢复并新增「变色速度」）
local CMCountLabel = Misc_Left:AddLabel("色块数量：0（未扫描）")
local function CM_SetCount(n)
    pcall(function()
        if CMCountLabel and CMCountLabel.Set then
            CMCountLabel:Set("色块数量：" .. tostring(n))
        elseif CMCountLabel then
            CMCountLabel.Text = "色块数量：" .. tostring(n)
        end
    end)
end
Misc_Left:AddToggle({ Name = "★ 彩色猴子 (自动点满色块)", Default = false, Callback = function(v)
    if v then
        local okk = ColorMonkey.Start()
        if okk then
            CM_SetCount(ColorMonkey.Parts)
            OrionLib:MakeNotification({ Name = "彩色猴子", Content = "已启动，正在点 " .. tostring(ColorMonkey.Parts) .. " 个色块", Time = 4 })
        end
    else
        ColorMonkey.Stop()
    end
end })
Misc_Left:AddSlider({ Name = "变色速度 (越大越快)", Min = 1, Max = 10, Default = 5, Increment = 1, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) CM_ApplySpeed(v) end })
Misc_Left:AddToggle({ Name = "静音色块点击声 (破坏性·需重进恢复)", Default = false, Callback = function(v)
    ColorMonkey.MuteSound = v
    if v then
        OrionLib:MakeNotification({ Name = "注意", Content = "已删除色块下的声音，恢复只能重进服务器。", Time = 5 })
        if ColorMonkey.Running then
            for _, p in ipairs(CM_Collect()) do
                for _, d in ipairs(p:GetDescendants()) do
                    if d:IsA("Sound") then pcall(function() d:Destroy() end) end
                end
            end
        end
    end
end })
Misc_Left:AddButton({ Name = "扫描/刷新色块数量", Callback = function()
    local parts = CM_Collect()
    CM_SetCount(#parts)
    if ColorMonkey.Running then
        ColorMonkey.Stop()
        ColorMonkey.Start()
    end
    OrionLib:MakeNotification({ Name = "色块扫描", Content = #parts > 0 and ("找到 " .. tostring(#parts) .. " 个可点色块") or "当前场景没找到可点色块", Time = 4 })
end })

Misc_Left:AddButton({ Name = "清理内存垃圾 (防卡顿)", Callback = function() pcall(function() collectgarbage() end) OrionLib:MakeNotification({ Name = "清理完成", Content = "已强制回收内存垃圾。", Time = 3 }) end })

-- 原「整活/旋转」页并入这里，页签总数保持 11 个
Misc_Left:AddToggle({ Name = "开启原地自旋", Default = false, Callback = function(v) State.SpinSelf = v startSpin() end })
Misc_Left:AddSlider({ Name = "旋转速度", Min = 1, Max = 100, Default = 5, Increment = 1, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) State.SpinSpeed = v end })
Misc_Left:AddDropdown({ Name = "旋转方向", Default = "顺时针", Options = { "顺时针", "逆时针" }, Callback = function(v) State.SpinDir = (v == "顺时针") and 1 or -1 end })

local customKickReason = "手动退出游戏"
Misc_Right:AddTextbox({ Name = "输入踢出理由 (仅 Kick 模式有效)", Default = "手动退出游戏", TextDisappear = false, Callback = function(t) if t == "" then customKickReason = "手动退出游戏" else customKickReason = t end end })
local kickMode = "Player:Kick (带理由)"
Misc_Right:AddDropdown({ Name = "选择退出方式", Default = "Player:Kick (带理由)", Options = {"Player:Kick (带理由)", "game:Shutdown (瞬间闪退)", "断网模拟 (回主界面)"}, Callback = function(opt) kickMode = opt end })
Misc_Right:AddButton({ Name = "⚠ 执行退出/踢出", Confirm = "会立刻离开当前服务器，确定执行？", Callback = function() if kickMode == "Player:Kick (带理由)" then pcall(function() LocalPlayer:Kick(customKickReason) end) elseif kickMode == "game:Shutdown (瞬间闪退)" then pcall(function() game:Shutdown() end) elseif kickMode == "断网模拟 (回主界面)" then pcall(function() game:GetService("NetworkClient"):Disconnect() end) end end })

-- ===================== 114514：死亡爆炸 + 血迹（模块内嵌版） =====================
local M114514 = (function()
    local M = {}

    local Players = game:GetService("Players")
    local LPlr = Players.LocalPlayer
    local Workspace = workspace

    local Config = {
    	Enabled = false,
    	BlastRadius = 15,
    	BlastPressure = 0,
    	DecalCount = 30,
    	DecalRadiusMin = 5,
    	DecalRadiusMax = 16,
    	HeightMin = -3,
    	HeightMax = 4,
    	DecalLifetime = 45,
    	DecalColor = Color3.fromRGB(120, 0, 0),
    	ExplosionDelay = 0.15,
    	OnlySelf = false,
    }

    local trackedPlayers = {}
    local activeDecals = {}
    local cleanupConn = nil
    local playerAddedConn = nil

    local function removeDecal(part)
    	activeDecals[part] = nil
    	if part and part.Parent then
    		part:Destroy()
    	end
    end

    local function spawnDecals(character, deathPosition)
    	local raycastParams = RaycastParams.new()
    	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    	raycastParams.IgnoreWater = true

    	local filterList = {}
    	local overlapParams = OverlapParams.new()
    	overlapParams.FilterType = Enum.RaycastFilterType.Exclude

    	local function rebuildFilter()
    		table.clear(filterList)
    		if character then
    			table.insert(filterList, character)
    			for _, desc in ipairs(character:GetDescendants()) do
    				table.insert(filterList, desc)
    			end
    		end
    		overlapParams.FilterDescendantsInstances = filterList
    		local nearbyParts = Workspace:GetPartBoundsInRadius(deathPosition, 12, overlapParams)
    		for _, part in ipairs(nearbyParts) do
    			if part.Name == "HumanoidRootPart" or string.lower(part.Name) == "camera" then
    				table.insert(filterList, part)
    			end
    		end
    		raycastParams.FilterDescendantsInstances = filterList
    	end

    	rebuildFilter()

    	local centerPos = deathPosition + Vector3.new(0, 1, 0)

    	for i = 1, Config.DecalCount do
    		local baseAngle = (i / Config.DecalCount) * math.pi * 2
    		local angle = baseAngle + (math.random() - 0.5) * 0.3
    		local radius = math.random(Config.DecalRadiusMin, Config.DecalRadiusMax)
    		local direction = Vector3.new(math.cos(angle), 0, math.sin(angle))

    		local startPos = centerPos + direction * 1.0
    		local targetPos = centerPos
    			+ Vector3.new(
    				direction.X * radius,
    				math.random(Config.HeightMin, Config.HeightMax),
    				direction.Z * radius
    			)

    		local rayResult = Workspace:Raycast(startPos, targetPos - startPos, raycastParams)
    		if rayResult and rayResult.Instance then
    			local hitPart = rayResult.Instance
    			if
    				hitPart:IsA("BasePart")
    				and (not character or not hitPart:IsDescendantOf(character))
    				and string.lower(hitPart.Name) ~= "camera"
    				and hitPart ~= Workspace.Terrain
    			then
    				local hitPos = rayResult.Position
    				local hitNormal = rayResult.Normal

    				local bloodMark = Instance.new("Part")
    				bloodMark.Name = "ER47_BloodMark"
    				bloodMark.Size = Vector3.new(
    					math.random(6, 18) / 10,
    					0.04,
    					math.random(6, 18) / 10
    				)
    				local shade = math.random(-20, 20)
    				bloodMark.Color = Color3.fromRGB(
    					math.clamp(Config.DecalColor.R * 255 + shade, 0, 255),
    					0,
    					0
    				)
    				bloodMark.Material = Enum.Material.SmoothPlastic
    				bloodMark.Anchored = false
    				bloodMark.Massless = true
    				bloodMark.CanCollide = false
    				bloodMark.CastShadow = false

    				local mesh = Instance.new("SpecialMesh")
    				mesh.MeshType = Enum.MeshType.Sphere
    				mesh.Scale = Vector3.new(
    					1 + math.random(-3, 3) / 10,
    					0.15,
    					1 + math.random(-3, 3) / 10
    				)
    				mesh.Parent = bloodMark

    				bloodMark.CFrame = CFrame.new(
    					hitPos + hitNormal * 0.02,
    					hitPos + hitNormal * 0.02 + hitNormal
    				) * CFrame.Angles(math.pi / 2, math.random() * math.pi * 2, math.random() * 0.3)
    				bloodMark.Parent = Workspace

    				local weld = Instance.new("WeldConstraint")
    				weld.Part0 = bloodMark
    				weld.Part1 = hitPart
    				weld.Parent = bloodMark

    				activeDecals[bloodMark] = true
    				task.delay(Config.DecalLifetime, function()
    					removeDecal(bloodMark)
    				end)
    			end
    		end
    	end
    end

    function M.Burst(deathPosition, character)
    	if typeof(deathPosition) ~= "Vector3" then
    		return
    	end

    	local explosion = Instance.new("Explosion")
    	explosion.Position = deathPosition
    	explosion.BlastRadius = Config.BlastRadius
    	explosion.BlastPressure = Config.BlastPressure
    	explosion.DestroyJointRadiusPercent = 0
    	explosion.Parent = Workspace

    	task.delay(Config.ExplosionDelay, function()
    		spawnDecals(character, deathPosition)
    	end)
    end

    local function bindCharacter(player, character)
    	local humanoid = character:WaitForChild("Humanoid", 5)
    	local rootPart = character:WaitForChild("HumanoidRootPart", 5)
    	if not humanoid or not rootPart then
    		return
    	end

    	humanoid.Died:Connect(function()
    		if not Config.Enabled then
    			return
    		end
    		if Config.OnlySelf and player ~= LPlr then
    			return
    		end
    		M.Burst(rootPart.Position, character)
    	end)
    end

    local function watch(player)
    	if trackedPlayers[player] then
    		return
    	end
    	trackedPlayers[player] = true

    	if player.Character then
    		task.spawn(bindCharacter, player, player.Character)
    	end
    	player.CharacterAdded:Connect(function(character)
    		task.spawn(bindCharacter, player, character)
    	end)
    end

    function M.SetEnabled(state)
    	Config.Enabled = state and true or false
    	return Config.Enabled
    end

    function M.IsEnabled()
    	return Config.Enabled
    end

    function M.ClearDecals()
    	for part in pairs(activeDecals) do
    		if part and part.Parent then
    			part:Destroy()
    		end
    	end
    	table.clear(activeDecals)
    end

    function M.GetConfig()
    	return Config
    end

    function M.Start()
    	for _, player in ipairs(Players:GetPlayers()) do
    		watch(player)
    	end
    	if not playerAddedConn then
    		playerAddedConn = Players.PlayerAdded:Connect(watch)
    	end

    	if not cleanupConn then
    		cleanupConn = Workspace.DescendantRemoving:Connect(function(obj)
    			activeDecals[obj] = nil
    		end)
    	end
    end

    function M.Stop()
    	if playerAddedConn then
    		playerAddedConn:Disconnect()
    		playerAddedConn = nil
    	end
    	for player in pairs(trackedPlayers) do
    		trackedPlayers[player] = nil
    	end
    	if cleanupConn then
    		cleanupConn:Disconnect()
    		cleanupConn = nil
    	end
    	M.ClearDecals()
    	Config.Enabled = false
    end

    M.Start()

    return M
end)()

local Misc114 = TabMisc:AddSection({ Name = "114514" })
Misc114:AddToggle({ Name = "开启死亡爆炸 + 血迹", Default = false, Callback = function(v) M114514.SetEnabled(v) end })
Misc114:AddButton({ Name = "立即在脚下测试", Callback = function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then M114514.Burst(hrp.Position, char) end
end })
Misc114:AddButton({ Name = "清掉场上血迹", Callback = function() M114514.ClearDecals() end })
Misc114:AddSlider({ Name = "血迹数量", Min = 5, Max = 80, Default = 30, Increment = 5, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) M114514.GetConfig().DecalCount = v end })
Misc114:AddSlider({ Name = "爆炸半径", Min = 5, Max = 40, Default = 15, Increment = 1, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) M114514.GetConfig().BlastRadius = v end })
Misc114:AddToggle({ Name = "只对自己生效", Default = false, Callback = function(v) M114514.GetConfig().OnlySelf = v end })
_G.ER_114514 = M114514



-- ===================== BTM 页签 =====================
local TabBTM = Window:MakeTab({ Name = "BTM", Icon = "skull" })
local BT_Left, BT_Right = TabBTM:AddSection({ Name = "碰撞箱" }), TabBTM:AddSection({ Name = "净化与清图" })
local BTMEnvLabel = BT_Left:AddLabel(BTM.IsBTM() and "环境：BTM 已识别" or "环境：非 BTM（需开强制启用）")
local BTMStatusLabel = BT_Left:AddLabel("状态：待命")
BT_Left:AddToggle({ Name = "★ 扩大碰撞箱", Default = false, Callback = function(v)
    local okk = BTM.SetCollision(v)
    if v and not BTM.State.Collision then
        OrionLib:MakeNotification({ Name = "碰撞箱", Content = "不是 BTM 环境，需先开下面那个强制启用。", Time = 4 })
    elseif v then
        OrionLib:MakeNotification({ Name = "碰撞箱", Content = "已开启，边长 " .. tostring(BTM.Config.CollisionSize), Time = 3 })
    end
end })
BT_Left:AddSlider({ Name = "碰撞箱边长", Min = 2, Max = 20, Default = 8, Increment = 1, Color = Color3.fromRGB(0, 150, 255), Callback = function(v) BTM.SetCollisionSize(v) end })
BT_Left:AddToggle({ Name = "强制启用（非 BTM 环境）", Default = false, Callback = function(v) BTM.Config.ForceEnable = v end })
BT_Left:AddToggle({ Name = "显示碰撞箱可视化", Default = true, Callback = function(v) BTM.Config.ShowCollisionBox = v end })

BT_Right:AddToggle({ Name = "★ 关闭画面干扰 (Gus盲/Dus光环)", Default = false, Callback = function(v)
    local n = BTM.SetEffects(v)
    if v then
        OrionLib:MakeNotification({ Name = "视觉净化", Content = "已关闭 " .. tostring(n) .. "/" .. tostring(#BTM.Config.Effects) .. " 个干扰脚本", Time = 4 })
    end
end })
BT_Right:AddButton({ Name = "一键清图 (仅 Monsters 队)", Confirm = "会删掉全图 Monsters 队的物件，确定清空？", Callback = function()
    if BTM.State.Clearing then
        BTM.StopClear()
    else
        local okk = BTM.ClearApes()
        if not okk then
            OrionLib:MakeNotification({ Name = "一键清图", Content = "只在 Monsters 队伍可用。", Time = 4 })
        end
    end
end })
BT_Right:AddButton({ Name = "刷新净化脚本计数", Callback = function()
    OrionLib:MakeNotification({ Name = "净化脚本", Content = "当前找到 " .. tostring(BTM.GetEffectsFound()) .. "/" .. tostring(#BTM.Config.Effects), Time = 4 })
end })

task.spawn(function()
    while task.wait(0.5) do
        if BTMStatusLabel and BTMStatusLabel.Text then
            pcall(function()
                BTMStatusLabel.Text = "状态：" .. tostring(BTM.GetStatus()) ..
                    (BTM.State.Collision and (" ｜ 已维持 " .. tostring(BTM.State.hitCount) .. " 次") or "")
            end)
        end
    end
end)

OrionLib:Init()

-- 构建结束，解除静默；之后只剩开场这一条
task.delay(1.2, function()
    _G.__wuiQuiet = false
end)

-- 开场提示：UI 出来之后只弹这一次，持续 15 秒
task.delay(1.5, function()
    pcall(function()
        OrionLib:MakeNotification({ Name = "ER SCRIPT", Content = "ER_47 is not gaygay🤔", Time = 15 })
    end)
end)


-- ===================== 外观（主题 / 毛玻璃 / 对话框演示） =====================
do
	local B = _G.__WuiBridge
	local function reportFail(step, e)
		warn(string.format("[外观页] %s 失败：%s", step, tostring(e)))
		pcall(function()
			OrionLib:MakeNotification({ Name = "外观页", Content = step .. " 失败：" .. tostring(e):sub(1, 80), Time = 5 })
		end)
	end

	if not (B and B.Window) then
		reportFail("获取窗口", "桥为空")
	else
		local okTab, tabA = pcall(function()
			return B.Window:Tab({ Title = "外观", Icon = "palette" })
		end)
		if not okTab then
			reportFail("建页签", tabA)
		else
			local steps = {
				{
					name = "分区",
					fn = function() tabA:Section({ Title = "界面" }) end,
				},
				{
					name = "主题下拉",
					fn = function()
						local THEME_MAP = { ["深色"] = "Dark", ["浅色"] = "Light", ["玫瑰"] = "Rose", ["紫罗兰"] = "Violet" }
						tabA:Dropdown({
							Title = "主题配色",
							Values = { "深色", "浅色", "玫瑰", "紫罗兰" },
							Value = "深色",
							Callback = function(v)
								local key = THEME_MAP[tostring(v)] or "Dark"
								local ok = B.SetTheme(key)
								pcall(function()
									OrionLib:MakeNotification({
										Name = "主题",
										Content = ok and ("已切换：" .. tostring(v)) or ("切换失败：" .. tostring(key)),
										Time = 2,
									})
								end)
							end,
						})
					end,
				},
				{
					name = "毛玻璃开关",
					fn = function()
						tabA:Toggle({
							Title = "毛玻璃（Acrylic）",
							Value = true,
							Callback = function(v)
								local ok = B.ToggleAcrylic(v)
								pcall(function()
									OrionLib:MakeNotification({
										Name = "毛玻璃",
										Content = ok and (v and "已开启" or "已关闭") or "切换失败（库接口不可用）",
										Time = 2,
									})
								end)
							end,
						})
					end,
				},
				{
					name = "说明",
					fn = function()
						tabA:Paragraph({ Title = "窗口效果", Content = "毛玻璃用 WindUI:ToggleAcrylic 实时开关，不用重启窗口" })
					end,
				},
				{
					name = "确认框测试按钮",
					fn = function()
						tabA:Button({
							Title = "测试确认对话框",
							Callback = function()
								pcall(function()
									B.Window:Dialog({
										Title = "对话框测试",
										Content = "这是危险操作的二次确认效果",
										Buttons = {
											{ Title = "确定", Callback = function()
												pcall(function() OrionLib:MakeNotification({ Name = "对话框", Content = "点了确定", Time = 2 }) end)
											end },
											{ Title = "取消" },
										},
									})
								end)
							end,
						})
					end,
				},
			}
			for _, st in ipairs(steps) do
				local ok, err = pcall(st.fn)
				if not ok then
					reportFail(st.name, err)
				end
			end
		end
	end
end