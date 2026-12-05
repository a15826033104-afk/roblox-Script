local CONFIG = {
    -- 窗口
    WindowName   = "ER_47 脚本加载器",
    ConfigFolder = "ER_47_Loader",
    SaveConfig   = false,
    IntroEnabled = true,
    IntroText    = "ER_47 脚本加载器",
    WindowIcon   = "rbxassetid://8834748103",

    -- 公告（窗口打开后第一屏显示）
    Announce = {
        Title = "公告",
        Lines = {
            "ER_47 脚本加载器",
            "署名：ER_47",
            "多脚本统一入口，点按钮加载，同一地址不重复执行",
        },
    },

    -- UI 库（Orion 或任何同 API 的 Orion 衍生版）
    UILibrary    = "https://gitee.com/RobloxMolilu/GhostlyPilotRBX/raw/master/baloksxinui.lua",

    -- 通知
    NotifyTime   = 3,

    -- 脚本清单：按 Section 分组，每组下面挂若干 Item
    -- Item 支持字段：Name(必填) / Url(必填) / Icon / Note(备注，会拼到按钮文字后)
    Sections = {
        {
            Name = "ER 脚本",
            Items = {
                {
                    Name = "ERorion版",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/orion.lua",
                    Icon = "rbxassetid://3944703587",
                },
                {
                    Name = "ERwindUI",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/windui.lua",
                    Icon = "rbxassetid://3944703587",
                },
                {
                    Name = "ERUI",
                    Url  = "https://raw.githubusercontent.com/a15826033104-afk/roblox-Script/main/erUI.lua",
                    Icon = "rbxassetid://3944703587",
                },
            },
        },
    },

    -- 页脚（署名 / 联系方式），留 nil 就不显示
    Footer = { Text = "署名", Value = "ER_47", Copy = true },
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
})

local MainTab = Window:MakeTab({ Name = "脚本", Icon = "home" })
local CacheTab = Window:MakeTab({ Name = "运行记录", Icon = "list" })

-- 3) 执行器：去重 + 报错隔离，失败可重试
local loaded, history, loadedCount = {}, {}, 0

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
    else
        loaded[url] = nil                       -- 失败允许重试
        table.insert(history, { url = url, ok = false, t = os.time(), err = tostring(err) })
        notify("加载失败", tostring(err):sub(1, 90), 5)
    end
    return ok, err
end

-- 4) 公告
if CONFIG.Announce and CONFIG.Announce.Lines then
    MainTab:AddSection({ Name = CONFIG.Announce.Title or "公告" })
    for _, line in ipairs(CONFIG.Announce.Lines) do
        MainTab:AddLabel(tostring(line))
    end
end

-- 5) 按 CONFIG 生成按钮
for _, section in ipairs(CONFIG.Sections or {}) do
    MainTab:AddSection({ Name = section.Name or "未命名分组" })
    for _, item in ipairs(section.Items or {}) do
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

-- 6) 页脚（可选）
if CONFIG.Footer and CONFIG.Footer.Value then
    MainTab:AddSection({ Name = CONFIG.Footer.Text or "联系" })
    local value = tostring(CONFIG.Footer.Value)
    MainTab:AddLabel(value)
    if CONFIG.Footer.Copy ~= false then
        MainTab:AddButton({
            Name = "复制 " .. value,
            Icon = "rbxassetid://3944703587",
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
end

-- 7) 运行记录页 + 退出
CacheTab:AddLabel("本窗口共加载：" .. tostring(loadedCount))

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

CacheTab:AddButton({
    Name = "退出并销毁窗口",
    Callback = function()
        pcall(function() OrionLib:Destroy() end)
    end,
})

OrionLib:Init()
