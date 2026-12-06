local CONFIG = {
    -- 窗口
    WindowName   = "ER_47 脚本面板",
    ConfigFolder = "ER_47_Loader",
    SaveConfig   = false,
    IntroEnabled = true,
    IntroText    = "ER_47 脚本面板",
    WindowIcon   = "rbxassetid://8834748103",

    -- 署名（窗口打开后显示在标题下方第一行）
    Signature    = "ER_47",

    -- 公告（署名下方紧接显示）
    Announce = {
        Title = "公告",
        Lines = {
            "所有脚本统一从这里进：点一次加载，同一地址不会重复执行",
            "失败可直接再点一次重试",
            "Orion / WindUI 战斗页都有「加载反NPC」，Orion 版开场会弹 15 秒提示",
        },
    },

    -- UI 库（Orion 或任何同 API 的 Orion 衍生版）
    UILibrary    = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/UI.lua",

    -- 通知
    NotifyTime   = 3,

    -- 脚本清单：按 Section 分组，每组下面挂若干 Item
    -- Item 支持字段：Name(必填) / Url(必填) / Icon / Note(备注，会拼到按钮文字后)
    Sections = {
        {
            Name = "致命猿猴 · v1.8.11",
            Items = {
                {
                    Name = "Orion 版",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/orion.lua",
                    Note = "Orion · 154KB",
                    Icon = "shield",
                },
                {
                    Name = "WindUI 版",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/windui.lua",
                    Note = "v0.3.19 · 179KB",
                    Icon = "star",
                },
                {
                    Name = "ERUI 版",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/erUI.lua",
                    Note = "测试线 · 165KB",
                    Icon = "user",
                },
            },
        },
        {
            Name = "窗脚本",
            Items = {
                {
                    Name = "窗脚本",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/chuang/main/%E7%AA%97%E8%84%9A%E6%9C%AC.lua",
                    Note = "Fluent",
                    Icon = "file-code",
                },
            },
        },
        {
            Name = "其他脚本",
            Items = {
                {
                    Name = "最新的致命猴子111",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/Script/%E6%9C%80%E6%96%B0%E7%9A%84%E8%87%B4%E5%91%BD%E7%8C%B4%E5%AD%90111.lua",
                    Note = "ER SCRIPT · 72KB",
                    Icon = "skull",
                },
                {
                    Name = "money.lua",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/money.lua",
                    Note = "刷钱 · 102KB",
                    Icon = "zap",
                },
                {
                    Name = "godmode.lua",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/godmode.lua",
                    Note = "无敌 · 37KB",
                    Icon = "shield",
                },
                {
                    Name = "Below.lua",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/Below.lua",
                    Note = "固定在NPC下方 · 11KB",
                    Icon = "map",
                },
            },
        },
    },
}

-- ============================ 以下不用改 ============================

local function notify(name, content, time)
    local ok = pcall(function()
        OrionLib:MakeNotification({ Name = name, Content = content, Time = time or CONFIG.NotifyTime })
    end)
    if not ok then warn(string.format("[Loader] %s: %s", tostring(name), tostring(content))) end
end

-- 1) 取 UI 库
local okUI, OrionLib = pcall(function()
    local src = game:HttpGet(CONFIG.UILibrary)
    local fn, err = loadstring(src)
    if type(fn) ~= "function" then error(tostring(err or "loadstring 失败"), 0) end
    return fn()
end)

if not okUI or type(OrionLib) ~= "table" then
    warn("[Loader] UI 库加载失败：" .. tostring(OrionLib))
    return
end

-- 2) 建窗
local Window = OrionLib:MakeWindow({
    Name         = CONFIG.WindowName,
    HidePremium  = false,
    SaveConfig   = CONFIG.SaveConfig,
    ConfigFolder = CONFIG.ConfigFolder,
    IntroEnabled = CONFIG.IntroEnabled == true,
    IntroText    = CONFIG.IntroText,
    IntroIcon    = CONFIG.WindowIcon,
    Icon         = CONFIG.WindowIcon,
    -- 标题下方的小字副标题（库原生支持，跟主脚本一样显示 by ER_47）
    SubTitle     = (CONFIG.Signature and #tostring(CONFIG.Signature) > 0)
        and ("by " .. tostring(CONFIG.Signature)) or nil,
})

local MainTab = Window:MakeTab({ Name = "脚本", Icon = "home" })
local CacheTab = Window:MakeTab({ Name = "运行记录", Icon = "refresh-cw" })

-- 4) 执行器：去重 + 报错隔离，失败可重试
local loaded, history, loadedCount = {}, {}, 0
local autoDestroy = false   -- 注入成功后自动销毁本 UI
local CountLabel, totalItems = nil, 0

local function RefreshCount()
    if CountLabel then
        pcall(function()
            CountLabel:Set("本窗口已加载：" .. tostring(loadedCount) .. " / 共 " .. tostring(totalItems))
        end)
    end
end

local function ExecuteScript(url)
    if type(url) ~= "string" or #url == 0 then return false, "URL 为空" end
    if loaded[url] then
        notify("已加载过", "同一地址不会重复执行", 2)
        return false, "duplicate"
    end
    loaded[url] = true

    local ok, err = pcall(function()
        local src = game:HttpGet(url)
        if type(src) ~= "string" or #src == 0 then error("返回内容为空", 0) end
        local fn, cerr = loadstring(src)
        if type(fn) ~= "function" then error(tostring(cerr or "loadstring 失败"), 0) end
        fn()
    end)

    if ok then
        loadedCount = loadedCount + 1
        table.insert(history, { url = url, ok = true, t = os.time() })
        notify("加载成功", "第 " .. loadedCount .. " 个脚本已注入", CONFIG.NotifyTime)
        if autoDestroy then
            -- 留一点时间让通知画出来，再把本面板整个销毁
            task.delay(0.8, function()
                pcall(function()
                    if OrionLib and type(OrionLib.Destroy) == "function" then OrionLib:Destroy() end
                end)
            end)
        end
    else
        loaded[url] = nil                       -- 失败允许重试
        table.insert(history, { url = url, ok = false, t = os.time(), err = tostring(err) })
        notify("加载失败", tostring(err):sub(1, 90), 5)
    end
    RefreshCount()
    return ok, err
end

-- 5) 公告
if CONFIG.Announce and CONFIG.Announce.Lines then
    MainTab:AddSection({ Name = CONFIG.Announce.Title or "公告" })
    for _, line in ipairs(CONFIG.Announce.Lines) do
        MainTab:AddLabel(tostring(line))
    end
end

-- 6) 按 CONFIG 生成按钮
for _, section in ipairs(CONFIG.Sections or {}) do
    MainTab:AddSection({ Name = section.Name or "未命名分组" })
    for _, item in ipairs(section.Items or {}) do
        totalItems = totalItems + 1
        local label = item.Name or "未命名"
        if item.Note and #item.Note > 0 then
            label = label .. "  ·  " .. item.Note
        end
        MainTab:AddButton({
            Name     = label,
            Icon     = item.Icon or "rbxassetid://3944703587",
            Callback = function()
                ExecuteScript(item.Url)
            end,
        })
    end
end

-- 7) 运行记录页
CountLabel = CacheTab:AddLabel("本窗口已加载：0 / 共 " .. tostring(totalItems))

CacheTab:AddToggle({
    Name = "注入脚本后自动销毁本 UI",
    Default = false,
    Callback = function(v)
        autoDestroy = v and true or false
    end,
})

CacheTab:AddButton({
    Name = "打印运行记录到控制台",
    Callback = function()
        if #history == 0 then
            notify("暂无记录", "还没点过任何脚本", 2)
            return
        end
        for i, h in ipairs(history) do
            print(string.format("[Loader] #%d %s %s%s", i, h.ok and "OK " or "FAIL",
                h.url, h.ok and "" or ("  <- " .. tostring(h.err))))
        end
        notify("已输出", #history .. " 条记录，见控制台", 3)
    end,
})

-- 署名复制收在记录页，主页只留一行署名，保持干净
if CONFIG.Signature and #tostring(CONFIG.Signature) > 0 then
    local value = tostring(CONFIG.Signature)
    CacheTab:AddButton({
        Name = "复制署名：" .. value,
        Icon = "key",
        Callback = function()
            if type(setclipboard) ~= "function" then
                notify("复制失败", "执行器不支持剪贴板", 3)
                return
            end
            setclipboard(value)
            notify("已复制", value, 2)
        end,
    })
end

CacheTab:AddButton({
    Name = "退出并销毁窗口",
    Callback = function()
        pcall(function() OrionLib:Destroy() end)
    end,
})

OrionLib:Init()
