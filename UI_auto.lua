-- ==============================================================
-- 魔改版 Orion UI 引擎 (BKU特供)
-- 修复：空气墙拖拽、头像乱码、标签图标丢失
-- 新增：内置紫罗兰主题、动态换肤 API
-- ==============================================================
local CoreGui = game:GetService("CoreGui")
local OrionLib = (function()
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local RunService = game:GetService("RunService")
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local Mouse = LocalPlayer:GetMouse()
    local HttpService = game:GetService("HttpService")
    
    local OrionLib = { 
        Elements = {}, ThemeObjects = {}, Connections = {}, Flags = {}, 
        Themes = { 
            Default = { 
                Main = Color3.fromRGB(20, 30, 45), 
                Second = Color3.fromRGB(30, 50, 70), 
                Stroke = Color3.fromRGB(100, 180, 230), 
                Divider = Color3.fromRGB(50, 80, 110), 
                Text = Color3.fromRGB(230, 245, 255), 
                TextDark = Color3.fromRGB(150, 190, 220) 
            },
            Purple = {
                Main = Color3.fromRGB(25, 15, 35),
                Second = Color3.fromRGB(40, 25, 55),
                Stroke = Color3.fromRGB(180, 100, 255),
                Divider = Color3.fromRGB(70, 40, 90),
                Text = Color3.fromRGB(245, 235, 255),
                TextDark = Color3.fromRGB(200, 170, 220)
            }
        }, 
        SelectedTheme = "Default", Folder = nil, SaveCfg = false, LastDragEnd = 0 
    }
    OrionLib.ThemeHooks = {}
    
    function OrionLib:Toggle()
        if tick() - self.LastDragEnd < 0.2 then return end
        local UI = game:GetService("CoreGui"):FindFirstChild("Orion") or (gethui and gethui():FindFirstChild("Orion"))
        if UI then
            local MainWindow, OpenToggleBtn = UI:FindFirstChild("Main"), UI:FindFirstChild("OrionOpenToggle")
            if MainWindow and OpenToggleBtn then
                local Visible = not MainWindow.Visible
                MainWindow.Visible, OpenToggleBtn.Visible = Visible, not Visible
            end
        end
    end

    -- ===================== 图标加载与强力兜底 =====================
    -- 图标表：原 evoincorp 源已 404，改从 Footagesus/Icons(lucide) 拉，拉到就用它，拉不到退回下面的硬编码表
    local Icons = {}
    local ICON_ALIAS = { home = "house", trash = "trash-2", ["file-code"] = "file-code", ["refresh-cw"] = "refresh-cw" }
    -- 图标源：两套都是 lucide 图，但 id 与覆盖不同，先取键多的那套
    -- 1) Footagesus/Icons 的 lucide Lua 表（1715 键，含 sword/zap/house 等）
    local iconLoaded = false
    for _, __url in ipairs({
        "https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua",
        "https://cdn.jsdelivr.net/gh/Footagesus/Icons@main/lucide/dist/Icons.lua",
    }) do
        local ok, data = pcall(function()
            return loadstring(game:HttpGet(__url))()
        end)
        if ok and type(data) == "table" and next(data) ~= nil then
            Icons = data
            iconLoaded = true
            break
        end
    end
    -- 2) 备用：frappedevs/lucideblox 的 icons.json（565 键）
    if not iconLoaded then
        for _, __url in ipairs({
            "https://raw.githubusercontent.com/frappedevs/lucideblox/master/src/modules/util/icons.json",
            "https://cdn.jsdelivr.net/gh/frappedevs/lucideblox@master/src/modules/util/icons.json",
        }) do
            local ok, data = pcall(function()
                local raw = game:HttpGet(__url)
                if type(raw) ~= "string" or #raw < 100 then return nil end
                local decoded = HttpService:JSONDecode(raw)
                return type(decoded) == "table" and decoded.icons or nil
            end)
            if ok and type(data) == "table" and next(data) ~= nil then
                Icons = data
                break
            end
        end
    end

    -- 内置图标表：565 个经典 lucide（离线可用，不依赖网络，不会串成别的图）
    local FallbackIcons = {
        ["CD"] = "rbxassetid://7734110220",
        ["activity"] = "rbxassetid://7733655755",
        ["airplay"] = "rbxassetid://7733655834",
        ["alarm-check"] = "rbxassetid://7733655912",
        ["alarm-clock"] = "rbxassetid://7733656100",
        ["alarm-clock-off"] = "rbxassetid://7733656003",
        ["alarm-minus"] = "rbxassetid://7733656164",
        ["alarm-plus"] = "rbxassetid://7733658066",
        ["album"] = "rbxassetid://7733658133",
        ["alert-circle"] = "rbxassetid://7733658271",
        ["alert-octagon"] = "rbxassetid://7733658335",
        ["alert-triangle"] = "rbxassetid://7733658504",
        ["align-center"] = "rbxassetid://7733909776",
        ["align-center-horizontal"] = "rbxassetid://8997380477",
        ["align-center-vertical"] = "rbxassetid://8997380737",
        ["align-end-horizontal"] = "rbxassetid://8997380820",
        ["align-end-vertical"] = "rbxassetid://8997380907",
        ["align-horizonal-distribute-center"] = "rbxassetid://8997381028",
        ["align-horizonal-distribute-end"] = "rbxassetid://8997381144",
        ["align-horizonal-distribute-start"] = "rbxassetid://8997381290",
        ["align-horizontal-justify-center"] = "rbxassetid://8997381461",
        ["align-horizontal-justify-end"] = "rbxassetid://8997381549",
        ["align-horizontal-justify-start"] = "rbxassetid://8997381652",
        ["align-horizontal-space-around"] = "rbxassetid://8997381738",
        ["align-horizontal-space-between"] = "rbxassetid://8997381854",
        ["align-justify"] = "rbxassetid://7733661326",
        ["align-left"] = "rbxassetid://7733911357",
        ["align-right"] = "rbxassetid://7733663582",
        ["align-start-horizontal"] = "rbxassetid://8997381965",
        ["align-start-vertical"] = "rbxassetid://8997382085",
        ["align-vertical-distribute-center"] = "rbxassetid://8997382212",
        ["align-vertical-distribute-end"] = "rbxassetid://8997382326",
        ["align-vertical-distribute-start"] = "rbxassetid://8997382428",
        ["align-vertical-justify-center"] = "rbxassetid://8997382502",
        ["align-vertical-justify-end"] = "rbxassetid://8997382584",
        ["align-vertical-justify-start"] = "rbxassetid://8997382639",
        ["align-vertical-space-around"] = "rbxassetid://8997382708",
        ["align-vertical-space-between"] = "rbxassetid://8997382793",
        ["anchor"] = "rbxassetid://7733911490",
        ["aperture"] = "rbxassetid://7733666258",
        ["archive"] = "rbxassetid://7733911621",
        ["arrow-big-down"] = "rbxassetid://7733668653",
        ["arrow-big-left"] = "rbxassetid://7733911731",
        ["arrow-big-right"] = "rbxassetid://7733671493",
        ["arrow-big-up"] = "rbxassetid://7733671663",
        ["arrow-down"] = "rbxassetid://7733672933",
        ["arrow-down-circle"] = "rbxassetid://7733671763",
        ["arrow-down-left"] = "rbxassetid://7733672282",
        ["arrow-down-right"] = "rbxassetid://7733672831",
        ["arrow-left"] = "rbxassetid://7733673136",
        ["arrow-left-circle"] = "rbxassetid://7733673056",
        ["arrow-left-right"] = "rbxassetid://8997382869",
        ["arrow-right"] = "rbxassetid://7733673345",
        ["arrow-right-circle"] = "rbxassetid://7733673229",
        ["arrow-up"] = "rbxassetid://7733673717",
        ["arrow-up-circle"] = "rbxassetid://7733673466",
        ["arrow-up-left"] = "rbxassetid://7733673539",
        ["arrow-up-right"] = "rbxassetid://7733673646",
        ["asterisk"] = "rbxassetid://7733673800",
        ["at-sign"] = "rbxassetid://7733673907",
        ["award"] = "rbxassetid://7733673987",
        ["axe"] = "rbxassetid://7733674079",
        ["banknote"] = "rbxassetid://7733674153",
        ["bar-chart"] = "rbxassetid://7733674319",
        ["bar-chart-2"] = "rbxassetid://7733674239",
        ["battery"] = "rbxassetid://7733674820",
        ["battery-charging"] = "rbxassetid://7733674402",
        ["battery-full"] = "rbxassetid://7733674503",
        ["battery-low"] = "rbxassetid://7733674589",
        ["battery-medium"] = "rbxassetid://7733674731",
        ["beaker"] = "rbxassetid://7733674922",
        ["bell"] = "rbxassetid://7733911828",
        ["bell-minus"] = "rbxassetid://7733675028",
        ["bell-off"] = "rbxassetid://7733675107",
        ["bell-plus"] = "rbxassetid://7733675181",
        ["bell-ring"] = "rbxassetid://7733675275",
        ["bike"] = "rbxassetid://7733678330",
        ["binary"] = "rbxassetid://7733678388",
        ["bluetooth"] = "rbxassetid://7733687147",
        ["bluetooth-connected"] = "rbxassetid://7734110952",
        ["bluetooth-off"] = "rbxassetid://7733914252",
        ["bluetooth-searching"] = "rbxassetid://7733914320",
        ["bold"] = "rbxassetid://7733687211",
        ["book"] = "rbxassetid://7733914390",
        ["book-open"] = "rbxassetid://7733687281",
        ["bookmark"] = "rbxassetid://7733692043",
        ["bookmark-minus"] = "rbxassetid://7733689754",
        ["bookmark-plus"] = "rbxassetid://7734111084",
        ["bot"] = "rbxassetid://7733916988",
        ["box"] = "rbxassetid://7733917120",
        ["box-select"] = "rbxassetid://7733696665",
        ["briefcase"] = "rbxassetid://7733919017",
        ["brush"] = "rbxassetid://7733701455",
        ["bug"] = "rbxassetid://7733701545",
        ["building"] = "rbxassetid://7733701625",
        ["bus"] = "rbxassetid://7733701715",
        ["calculator"] = "rbxassetid://7733919105",
        ["calendar"] = "rbxassetid://7733919198",
        ["camera"] = "rbxassetid://7733708692",
        ["camera-off"] = "rbxassetid://7733919260",
        ["car"] = "rbxassetid://7733708835",
        ["carrot"] = "rbxassetid://8997382987",
        ["cast"] = "rbxassetid://7733919326",
        ["charge"] = "rbxassetid://8997383136",
        ["check"] = "rbxassetid://7733715400",
        ["check-circle"] = "rbxassetid://7733919427",
        ["check-circle-2"] = "rbxassetid://7733710700",
        ["check-square"] = "rbxassetid://7733919526",
        ["chevron-down"] = "rbxassetid://7733717447",
        ["chevron-first"] = "rbxassetid://8997383275",
        ["chevron-last"] = "rbxassetid://8997383390",
        ["chevron-left"] = "rbxassetid://7733717651",
        ["chevron-right"] = "rbxassetid://7733717755",
        ["chevron-up"] = "rbxassetid://7733919605",
        ["chevrons-down"] = "rbxassetid://7733720604",
        ["chevrons-down-up"] = "rbxassetid://7733720483",
        ["chevrons-left"] = "rbxassetid://7733720701",
        ["chevrons-right"] = "rbxassetid://7733919682",
        ["chevrons-up"] = "rbxassetid://7733723433",
        ["chevrons-up-down"] = "rbxassetid://7733723321",
        ["chrome"] = "rbxassetid://7733919783",
        ["circle"] = "rbxassetid://7733919881",
        ["circle-slashed"] = "rbxassetid://8997383530",
        ["clipboard"] = "rbxassetid://7733734762",
        ["clipboard-check"] = "rbxassetid://7733919947",
        ["clipboard-copy"] = "rbxassetid://7733920037",
        ["clipboard-list"] = "rbxassetid://7733920117",
        ["clipboard-x"] = "rbxassetid://7733734668",
        ["clock"] = "rbxassetid://7733734848",
        ["clock-1"] = "rbxassetid://8997383694",
        ["clock-10"] = "rbxassetid://8997383876",
        ["clock-11"] = "rbxassetid://8997384034",
        ["clock-12"] = "rbxassetid://8997384150",
        ["clock-2"] = "rbxassetid://8997384295",
        ["clock-3"] = "rbxassetid://8997384456",
        ["clock-4"] = "rbxassetid://8997384603",
        ["clock-5"] = "rbxassetid://8997384798",
        ["clock-6"] = "rbxassetid://8997384977",
        ["clock-7"] = "rbxassetid://8997385147",
        ["clock-8"] = "rbxassetid://8997385352",
        ["clock-9"] = "rbxassetid://8997385485",
        ["cloud"] = "rbxassetid://7733746980",
        ["cloud-drizzle"] = "rbxassetid://7733920226",
        ["cloud-fog"] = "rbxassetid://7733920317",
        ["cloud-hail"] = "rbxassetid://7733920444",
        ["cloud-lightning"] = "rbxassetid://7733741741",
        ["cloud-moon"] = "rbxassetid://7733920519",
        ["cloud-off"] = "rbxassetid://7733745572",
        ["cloud-rain"] = "rbxassetid://7733746651",
        ["cloud-rain-wind"] = "rbxassetid://7733746456",
        ["cloud-snow"] = "rbxassetid://7733746798",
        ["cloud-sun"] = "rbxassetid://7733746880",
        ["cloudy"] = "rbxassetid://7733747106",
        ["clover"] = "rbxassetid://7733747233",
        ["code"] = "rbxassetid://7733749837",
        ["code-2"] = "rbxassetid://7733920644",
        ["codepen"] = "rbxassetid://7733920768",
        ["codesandbox"] = "rbxassetid://7733752575",
        ["coffee"] = "rbxassetid://7733752630",
        ["coins"] = "rbxassetid://7743866529",
        ["columns"] = "rbxassetid://7733757178",
        ["command"] = "rbxassetid://7733924046",
        ["compass"] = "rbxassetid://7733924216",
        ["contact"] = "rbxassetid://7743866666",
        ["contrast"] = "rbxassetid://7733764005",
        ["cookie"] = "rbxassetid://8997385628",
        ["copy"] = "rbxassetid://7733764083",
        ["copyleft"] = "rbxassetid://7733764196",
        ["copyright"] = "rbxassetid://7733764275",
        ["corner-down-left"] = "rbxassetid://7733764327",
        ["corner-down-right"] = "rbxassetid://7733764385",
        ["corner-left-down"] = "rbxassetid://7733764448",
        ["corner-left-up"] = "rbxassetid://7733764536",
        ["corner-right-down"] = "rbxassetid://7733764605",
        ["corner-right-up"] = "rbxassetid://7733764680",
        ["corner-up-left"] = "rbxassetid://7733764800",
        ["corner-up-right"] = "rbxassetid://7733764915",
        ["cpu"] = "rbxassetid://7733765045",
        ["crop"] = "rbxassetid://7733765140",
        ["cross"] = "rbxassetid://7733765224",
        ["crosshair"] = "rbxassetid://7733765307",
        ["crown"] = "rbxassetid://7733765398",
        ["currency"] = "rbxassetid://7733765592",
        ["database"] = "rbxassetid://7743866778",
        ["delete"] = "rbxassetid://7733768142",
        ["divide"] = "rbxassetid://7733769365",
        ["divide-circle"] = "rbxassetid://7733769152",
        ["divide-square"] = "rbxassetid://7733769261",
        ["dollar-sign"] = "rbxassetid://7733770599",
        ["download"] = "rbxassetid://7733770755",
        ["download-cloud"] = "rbxassetid://7733770689",
        ["dribbble"] = "rbxassetid://7733770843",
        ["droplet"] = "rbxassetid://7733770982",
        ["droplets"] = "rbxassetid://7733771078",
        ["drumstick"] = "rbxassetid://8997385789",
        ["edit"] = "rbxassetid://7733771472",
        ["edit-2"] = "rbxassetid://7733771217",
        ["edit-3"] = "rbxassetid://7733771361",
        ["egg"] = "rbxassetid://8997385940",
        ["electricity"] = "rbxassetid://7733771628",
        ["electricity-off"] = "rbxassetid://7733771563",
        ["equal"] = "rbxassetid://7733771811",
        ["equal-not"] = "rbxassetid://7733771726",
        ["euro"] = "rbxassetid://7733771891",
        ["expand"] = "rbxassetid://7733771982",
        ["external-link"] = "rbxassetid://7743866903",
        ["eye"] = "rbxassetid://7733774602",
        ["eye-off"] = "rbxassetid://7733774495",
        ["fast-forward"] = "rbxassetid://7743867090",
        ["feather"] = "rbxassetid://7733777166",
        ["figma"] = "rbxassetid://7743867310",
        ["file"] = "rbxassetid://7733793319",
        ["file-check"] = "rbxassetid://7733779668",
        ["file-check-2"] = "rbxassetid://7733779610",
        ["file-code"] = "rbxassetid://7733779730",
        ["file-digit"] = "rbxassetid://7733935829",
        ["file-input"] = "rbxassetid://7733935917",
        ["file-minus"] = "rbxassetid://7733936115",
        ["file-minus-2"] = "rbxassetid://7733936010",
        ["file-output"] = "rbxassetid://7733788742",
        ["file-plus"] = "rbxassetid://7733788885",
        ["file-plus-2"] = "rbxassetid://7733788816",
        ["file-search"] = "rbxassetid://7733788966",
        ["file-text"] = "rbxassetid://7733789088",
        ["file-x"] = "rbxassetid://7733938136",
        ["file-x-2"] = "rbxassetid://7743867554",
        ["files"] = "rbxassetid://7743867811",
        ["film"] = "rbxassetid://7733942579",
        ["filter"] = "rbxassetid://7733798407",
        ["flag"] = "rbxassetid://7733798691",
        ["flag-triangle-left"] = "rbxassetid://7733798509",
        ["flag-triangle-right"] = "rbxassetid://7733798634",
        ["flame"] = "rbxassetid://7733798747",
        ["flashlight"] = "rbxassetid://7733798851",
        ["flashlight-off"] = "rbxassetid://7733798799",
        ["flask-conical"] = "rbxassetid://7733798901",
        ["flask-round"] = "rbxassetid://7733798957",
        ["folder"] = "rbxassetid://7733799185",
        ["folder-minus"] = "rbxassetid://7733799022",
        ["folder-open"] = "rbxassetid://8997386062",
        ["folder-plus"] = "rbxassetid://7733799092",
        ["form-input"] = "rbxassetid://7733799275",
        ["forward"] = "rbxassetid://7733799371",
        ["framer"] = "rbxassetid://7733799486",
        ["frown"] = "rbxassetid://7733799591",
        ["function-square"] = "rbxassetid://7733799682",
        ["gamepad"] = "rbxassetid://7733799901",
        ["gamepad-2"] = "rbxassetid://7733799795",
        ["gauge"] = "rbxassetid://7733799969",
        ["gavel"] = "rbxassetid://7733800044",
        ["gem"] = "rbxassetid://7733942651",
        ["ghost"] = "rbxassetid://7743868000",
        ["gift"] = "rbxassetid://7733946818",
        ["gift-card"] = "rbxassetid://7733945018",
        ["git-branch"] = "rbxassetid://7733949149",
        ["git-branch-plus"] = "rbxassetid://7743868200",
        ["git-commit"] = "rbxassetid://7743868360",
        ["git-merge"] = "rbxassetid://7733952195",
        ["git-pull-request"] = "rbxassetid://7733952287",
        ["github"] = "rbxassetid://7733954058",
        ["gitlab"] = "rbxassetid://7733954246",
        ["glasses"] = "rbxassetid://7733954403",
        ["globe"] = "rbxassetid://7733954760",
        ["globe-2"] = "rbxassetid://7733954611",
        ["grab"] = "rbxassetid://7733954884",
        ["graduation-cap"] = "rbxassetid://7733955058",
        ["grid"] = "rbxassetid://7733955179",
        ["grip-horizontal"] = "rbxassetid://7733955302",
        ["grip-vertical"] = "rbxassetid://7733955410",
        ["hammer"] = "rbxassetid://7733955511",
        ["hand"] = "rbxassetid://7733955740",
        ["hand-metal"] = "rbxassetid://7733955664",
        ["hard-drive"] = "rbxassetid://7733955793",
        ["hard-hat"] = "rbxassetid://7733955850",
        ["hash"] = "rbxassetid://7733955906",
        ["haze"] = "rbxassetid://7733955969",
        ["headphones"] = "rbxassetid://7733956063",
        ["heart"] = "rbxassetid://7733956134",
        ["help-circle"] = "rbxassetid://7733956210",
        ["hexagon"] = "rbxassetid://7743868527",
        ["highlighter"] = "rbxassetid://7743868648",
        ["history"] = "rbxassetid://7733960880",
        ["home"] = "rbxassetid://7733960981",
        ["image"] = "rbxassetid://7733964126",
        ["image-minus"] = "rbxassetid://7733963797",
        ["image-off"] = "rbxassetid://7733963907",
        ["image-plus"] = "rbxassetid://7733964016",
        ["import"] = "rbxassetid://7733964240",
        ["inbox"] = "rbxassetid://7733964370",
        ["indent"] = "rbxassetid://7733964452",
        ["indian-rupee"] = "rbxassetid://7733964536",
        ["infinity"] = "rbxassetid://7733964640",
        ["info"] = "rbxassetid://7733964719",
        ["inspect"] = "rbxassetid://7733964808",
        ["italic"] = "rbxassetid://7733964917",
        ["jersey-pound"] = "rbxassetid://7733965029",
        ["key"] = "rbxassetid://7733965118",
        ["landmark"] = "rbxassetid://7733965184",
        ["languages"] = "rbxassetid://7733965249",
        ["laptop"] = "rbxassetid://7733965386",
        ["laptop-2"] = "rbxassetid://7733965313",
        ["lasso"] = "rbxassetid://7733967892",
        ["lasso-select"] = "rbxassetid://7743868832",
        ["layers"] = "rbxassetid://7743868936",
        ["layout"] = "rbxassetid://7733970543",
        ["layout-dashboard"] = "rbxassetid://7733970318",
        ["layout-grid"] = "rbxassetid://7733970390",
        ["layout-list"] = "rbxassetid://7733970442",
        ["layout-template"] = "rbxassetid://7733970494",
        ["library"] = "rbxassetid://7743869054",
        ["life-buoy"] = "rbxassetid://7733973479",
        ["lightbulb"] = "rbxassetid://7733975185",
        ["lightbulb-off"] = "rbxassetid://7733975123",
        ["link"] = "rbxassetid://7733978098",
        ["link-2"] = "rbxassetid://7743869163",
        ["link-2-off"] = "rbxassetid://7733975283",
        ["list"] = "rbxassetid://7743869612",
        ["list-checks"] = "rbxassetid://7743869317",
        ["list-minus"] = "rbxassetid://7733980795",
        ["list-ordered"] = "rbxassetid://7743869411",
        ["list-plus"] = "rbxassetid://7733984995",
        ["list-x"] = "rbxassetid://7743869517",
        ["loader"] = "rbxassetid://7733992358",
        ["loader-2"] = "rbxassetid://7733989869",
        ["locate"] = "rbxassetid://7733992469",
        ["locate-fixed"] = "rbxassetid://7733992424",
        ["lock"] = "rbxassetid://7733992528",
        ["log-in"] = "rbxassetid://7733992604",
        ["log-out"] = "rbxassetid://7733992677",
        ["mail"] = "rbxassetid://7733992732",
        ["map"] = "rbxassetid://7733992829",
        ["map-pin"] = "rbxassetid://7733992789",
        ["maximize"] = "rbxassetid://7733992982",
        ["maximize-2"] = "rbxassetid://7733992901",
        ["megaphone"] = "rbxassetid://7733993049",
        ["meh"] = "rbxassetid://7733993147",
        ["menu"] = "rbxassetid://7733993211",
        ["message-circle"] = "rbxassetid://7733993311",
        ["message-square"] = "rbxassetid://7733993369",
        ["mic"] = "rbxassetid://7743869805",
        ["mic-off"] = "rbxassetid://7743869714",
        ["minimize"] = "rbxassetid://7733997941",
        ["minimize-2"] = "rbxassetid://7733997870",
        ["minus"] = "rbxassetid://7734000129",
        ["minus-circle"] = "rbxassetid://7733998053",
        ["minus-square"] = "rbxassetid://7743869899",
        ["monitor"] = "rbxassetid://7734002839",
        ["monitor-off"] = "rbxassetid://7734000184",
        ["monitor-speaker"] = "rbxassetid://7743869988",
        ["moon"] = "rbxassetid://7743870134",
        ["more-horizontal"] = "rbxassetid://7734006080",
        ["more-vertical"] = "rbxassetid://7734006187",
        ["mountain"] = "rbxassetid://7734008868",
        ["mountain-snow"] = "rbxassetid://7743870286",
        ["mouse-pointer"] = "rbxassetid://7743870392",
        ["mouse-pointer-2"] = "rbxassetid://7734010405",
        ["mouse-pointer-click"] = "rbxassetid://7734010488",
        ["move"] = "rbxassetid://7743870731",
        ["move-diagonal"] = "rbxassetid://7743870505",
        ["move-diagonal-2"] = "rbxassetid://7734013178",
        ["move-horizontal"] = "rbxassetid://7734016210",
        ["move-vertical"] = "rbxassetid://7743870608",
        ["music"] = "rbxassetid://7734020554",
        ["navigation"] = "rbxassetid://7734020989",
        ["navigation-2"] = "rbxassetid://7734020942",
        ["network"] = "rbxassetid://7734021047",
        ["no_entry"] = "rbxassetid://7734021118",
        ["octagon"] = "rbxassetid://7734021165",
        ["on-charge"] = "rbxassetid://7734021231",
        ["option"] = "rbxassetid://7734021300",
        ["outdent"] = "rbxassetid://7734021384",
        ["package"] = "rbxassetid://7734021469",
        ["package-check"] = "rbxassetid://8997386143",
        ["package-minus"] = "rbxassetid://8997386266",
        ["package-plus"] = "rbxassetid://8997386355",
        ["package-search"] = "rbxassetid://8997386448",
        ["package-x"] = "rbxassetid://8997386545",
        ["palette"] = "rbxassetid://7734021595",
        ["paperclip"] = "rbxassetid://7734021680",
        ["pause"] = "rbxassetid://7734021897",
        ["pause-circle"] = "rbxassetid://7734021767",
        ["pause-octagon"] = "rbxassetid://7734021827",
        ["pen-tool"] = "rbxassetid://7734022041",
        ["pencil"] = "rbxassetid://7734022107",
        ["percent"] = "rbxassetid://7743870852",
        ["person-standing"] = "rbxassetid://7743871002",
        ["phone"] = "rbxassetid://7734032056",
        ["phone-call"] = "rbxassetid://7734027264",
        ["phone-forwarded"] = "rbxassetid://7734027345",
        ["phone-incoming"] = "rbxassetid://7743871120",
        ["phone-missed"] = "rbxassetid://7734029465",
        ["phone-off"] = "rbxassetid://7734029534",
        ["phone-outgoing"] = "rbxassetid://7743871253",
        ["pie-chart"] = "rbxassetid://7734034378",
        ["piggy-bank"] = "rbxassetid://7734034513",
        ["pin"] = "rbxassetid://8997386648",
        ["pipette"] = "rbxassetid://7743871384",
        ["plane"] = "rbxassetid://7734037723",
        ["play"] = "rbxassetid://7743871480",
        ["play-circle"] = "rbxassetid://7734037784",
        ["plus"] = "rbxassetid://7734042071",
        ["plus-circle"] = "rbxassetid://7734040271",
        ["plus-square"] = "rbxassetid://7734040369",
        ["pocket"] = "rbxassetid://7734042139",
        ["podcast"] = "rbxassetid://7734042234",
        ["pointer"] = "rbxassetid://7734042307",
        ["pound-sterling"] = "rbxassetid://7734042354",
        ["power"] = "rbxassetid://7734042493",
        ["power-off"] = "rbxassetid://7734042423",
        ["printer"] = "rbxassetid://7734042580",
        ["qr-code"] = "rbxassetid://7743871575",
        ["quote"] = "rbxassetid://7734045100",
        ["radio"] = "rbxassetid://7743871662",
        ["radio-receiver"] = "rbxassetid://7734045155",
        ["redo"] = "rbxassetid://7743871739",
        ["refresh-ccw"] = "rbxassetid://7734050715",
        ["refresh-cw"] = "rbxassetid://7734051052",
        ["regex"] = "rbxassetid://7734051188",
        ["repeat"] = "rbxassetid://7734051454",
        ["repeat-1"] = "rbxassetid://7734051342",
        ["reply"] = "rbxassetid://7734051594",
        ["reply-all"] = "rbxassetid://7734051524",
        ["rewind"] = "rbxassetid://7734051670",
        ["rocking-chair"] = "rbxassetid://7734051769",
        ["rotate-ccw"] = "rbxassetid://7734051861",
        ["rotate-cw"] = "rbxassetid://7734051957",
        ["rss"] = "rbxassetid://7734052075",
        ["ruler"] = "rbxassetid://7734052157",
        ["russian-ruble"] = "rbxassetid://7734052248",
        ["save"] = "rbxassetid://7734052335",
        ["scale"] = "rbxassetid://7734052454",
        ["scan"] = "rbxassetid://8997386861",
        ["scan-line"] = "rbxassetid://8997386772",
        ["scissors"] = "rbxassetid://7734052570",
        ["screen-share"] = "rbxassetid://7734052814",
        ["screen-share-off"] = "rbxassetid://7734052653",
        ["search"] = "rbxassetid://7734052925",
        ["send"] = "rbxassetid://7734053039",
        ["separator-horizontal"] = "rbxassetid://7734053146",
        ["separator-vertical"] = "rbxassetid://7734053213",
        ["server"] = "rbxassetid://7734053426",
        ["server-crash"] = "rbxassetid://7734053281",
        ["server-off"] = "rbxassetid://7734053361",
        ["settings"] = "rbxassetid://7734053495",
        ["settings-2"] = "rbxassetid://8997386997",
        ["share"] = "rbxassetid://7734053697",
        ["share-2"] = "rbxassetid://7734053595",
        ["sheet"] = "rbxassetid://7743871876",
        ["shield"] = "rbxassetid://7734056608",
        ["shield-alert"] = "rbxassetid://7734056326",
        ["shield-check"] = "rbxassetid://7734056411",
        ["shield-close"] = "rbxassetid://7734056470",
        ["shield-off"] = "rbxassetid://7734056540",
        ["shirt"] = "rbxassetid://7734056672",
        ["shopping-bag"] = "rbxassetid://7734056747",
        ["shopping-cart"] = "rbxassetid://7734056813",
        ["shovel"] = "rbxassetid://7734056878",
        ["shrink"] = "rbxassetid://7734056971",
        ["shuffle"] = "rbxassetid://7734057059",
        ["sidebar"] = "rbxassetid://7734058260",
        ["sidebar-close"] = "rbxassetid://7734058092",
        ["sidebar-open"] = "rbxassetid://7734058165",
        ["sigma"] = "rbxassetid://7734058345",
        ["signal"] = "rbxassetid://8997387546",
        ["signal-high"] = "rbxassetid://8997387110",
        ["signal-low"] = "rbxassetid://8997387189",
        ["signal-medium"] = "rbxassetid://8997387319",
        ["signal-zero"] = "rbxassetid://8997387434",
        ["skip-back"] = "rbxassetid://7734058404",
        ["skip-forward"] = "rbxassetid://7734058495",
        ["skull"] = "rbxassetid://7734058599",
        ["slash"] = "rbxassetid://8997387644",
        ["sliders"] = "rbxassetid://7734058803",
        ["smartphone"] = "rbxassetid://7734058979",
        ["smartphone-charging"] = "rbxassetid://7734058894",
        ["smile"] = "rbxassetid://7734059095",
        ["snowflake"] = "rbxassetid://7734059180",
        ["sort-asc"] = "rbxassetid://7734060715",
        ["sort-desc"] = "rbxassetid://7743871973",
        ["speaker"] = "rbxassetid://7734063416",
        ["sprout"] = "rbxassetid://7743872071",
        ["square"] = "rbxassetid://7743872181",
        ["star"] = "rbxassetid://7734068321",
        ["star-half"] = "rbxassetid://7734068258",
        ["stop-circle"] = "rbxassetid://7734068379",
        ["stretch-horizontal"] = "rbxassetid://8997387754",
        ["stretch-vertical"] = "rbxassetid://8997387862",
        ["strikethrough"] = "rbxassetid://7734068425",
        ["subscript"] = "rbxassetid://8997387937",
        ["sun"] = "rbxassetid://7734068495",
        ["sunrise"] = "rbxassetid://7743872365",
        ["sunset"] = "rbxassetid://7734070982",
        ["superscript"] = "rbxassetid://8997388036",
        ["swiss-franc"] = "rbxassetid://7734071038",
        ["switch-camera"] = "rbxassetid://7743872492",
        ["table"] = "rbxassetid://7734073253",
        ["tablet"] = "rbxassetid://7743872620",
        ["tag"] = "rbxassetid://7734075797",
        ["target"] = "rbxassetid://7743872758",
        ["tent"] = "rbxassetid://7734078943",
        ["terminal"] = "rbxassetid://7743872929",
        ["terminal-square"] = "rbxassetid://7734079055",
        ["text-cursor"] = "rbxassetid://8997388195",
        ["text-cursor-input"] = "rbxassetid://8997388094",
        ["thermometer"] = "rbxassetid://7734084149",
        ["thermometer-snowflake"] = "rbxassetid://7743873074",
        ["thermometer-sun"] = "rbxassetid://7734084018",
        ["thumbs-down"] = "rbxassetid://7734084236",
        ["thumbs-up"] = "rbxassetid://7743873212",
        ["ticket"] = "rbxassetid://7734086558",
        ["timer"] = "rbxassetid://7743873443",
        ["timer-off"] = "rbxassetid://8997388325",
        ["timer-reset"] = "rbxassetid://7743873336",
        ["toggle-left"] = "rbxassetid://7734091286",
        ["toggle-right"] = "rbxassetid://7743873539",
        ["tornado"] = "rbxassetid://7743873633",
        ["trash"] = "rbxassetid://7743873871",
        ["trash-2"] = "rbxassetid://7743873772",
        ["trello"] = "rbxassetid://7743873996",
        ["trending-down"] = "rbxassetid://7743874143",
        ["trending-up"] = "rbxassetid://7743874262",
        ["triangle"] = "rbxassetid://7743874367",
        ["truck"] = "rbxassetid://7743874482",
        ["tv"] = "rbxassetid://7743874674",
        ["tv-2"] = "rbxassetid://7743874599",
        ["type"] = "rbxassetid://7743874740",
        ["umbrella"] = "rbxassetid://7743874820",
        ["underline"] = "rbxassetid://7743874904",
        ["undo"] = "rbxassetid://7743874974",
        ["unlink"] = "rbxassetid://7743875149",
        ["unlink-2"] = "rbxassetid://7743875069",
        ["unlock"] = "rbxassetid://7743875263",
        ["upload"] = "rbxassetid://7743875428",
        ["upload-cloud"] = "rbxassetid://7743875358",
        ["user"] = "rbxassetid://7743875962",
        ["user-check"] = "rbxassetid://7743875503",
        ["user-minus"] = "rbxassetid://7743875629",
        ["user-plus"] = "rbxassetid://7743875759",
        ["user-x"] = "rbxassetid://7743875879",
        ["users"] = "rbxassetid://7743876054",
        ["verified"] = "rbxassetid://7743876142",
        ["vibrate"] = "rbxassetid://7743876302",
        ["video"] = "rbxassetid://7743876610",
        ["video-off"] = "rbxassetid://7743876466",
        ["view"] = "rbxassetid://7743876754",
        ["voicemail"] = "rbxassetid://7743876916",
        ["volume"] = "rbxassetid://7743877487",
        ["volume-1"] = "rbxassetid://7743877081",
        ["volume-2"] = "rbxassetid://7743877250",
        ["volume-x"] = "rbxassetid://7743877381",
        ["wallet"] = "rbxassetid://7743877573",
        ["wand"] = "rbxassetid://8997388430",
        ["watch"] = "rbxassetid://7743877668",
        ["webcam"] = "rbxassetid://7743877896",
        ["wifi"] = "rbxassetid://7743878148",
        ["wifi-off"] = "rbxassetid://7743878056",
        ["wind"] = "rbxassetid://7743878264",
        ["wrap-text"] = "rbxassetid://8997388548",
        ["wrench"] = "rbxassetid://7743878358",
        ["x"] = "rbxassetid://7743878857",
        ["x-circle"] = "rbxassetid://7743878496",
        ["x-octagon"] = "rbxassetid://7743878618",
        ["x-square"] = "rbxassetid://7743878737",
        ["zoom-in"] = "rbxassetid://7743878977",
        ["zoom-out"] = "rbxassetid://7743879082",
        ["house"] = "rbxassetid://98755624629571",   -- 1715 表补位
        ["sword"] = "rbxassetid://124448418211665",   -- 1715 表补位
        ["swords"] = "rbxassetid://81872698913435",   -- 1715 表补位
        ["zap"] = "rbxassetid://130551565616516",   -- 1715 表补位
        ["bolt"] = "rbxassetid://102881251417484",   -- 1715 表补位
        ["paw-print"] = "rbxassetid://112218825427601",   -- 1715 表补位
    }
    FallbackIcons.trash = FallbackIcons.trash or FallbackIcons["trash-2"]
    FallbackIcons.home = FallbackIcons.home or FallbackIcons.house

    -- 取不到图标时的最终兜底（Orion 库原值）
    local DEFAULT_ICON = "rbxassetid://7734053426"

    local function GetIcon(IconName)
        if type(IconName) ~= "string" then return DEFAULT_ICON end
        if IconName:find("rbxassetid://") or IconName:find("rbxthumb://") or IconName:find("http") then
            return IconName
        end
        -- 兼容带前缀的写法：lucide/eye、lucide:eye 都按 eye 查
        IconName = IconName:gsub("^lucide[/:]", "")
        local Alias = ICON_ALIAS[IconName]
        -- 先查内置表：固定、离线、每次启动都一样；远端表只作补充
        if Alias and FallbackIcons[Alias] ~= nil then return FallbackIcons[Alias] end
        if FallbackIcons[IconName] ~= nil then return FallbackIcons[IconName] end
        if Alias and Icons[Alias] ~= nil then return Icons[Alias] end
        if Icons[IconName] ~= nil then return Icons[IconName] end
        return DEFAULT_ICON
    end

    local Orion = Instance.new("ScreenGui") 
    Orion.Name = "Orion"
    if syn then syn.protect_gui(Orion) Orion.Parent = game.CoreGui else Orion.Parent = gethui() or game.CoreGui end
    if gethui then for _, Interface in ipairs(gethui():GetChildren()) do if Interface.Name == Orion.Name and Interface ~= Orion then Interface:Destroy() end end else for _, Interface in ipairs(game.CoreGui:GetChildren()) do if Interface.Name == Orion.Name and Interface ~= Orion then Interface:Destroy() end end end
    
    function OrionLib:IsRunning() 
        if gethui then return Orion.Parent == gethui() else return Orion.Parent == game:GetService("CoreGui") end 
    end
    
    local function AddConnection(Signal, Function) 
        if not OrionLib:IsRunning() then return end 
        local SignalConnect = Signal:Connect(Function) 
        table.insert(OrionLib.Connections, SignalConnect) 
        return SignalConnect 
    end
    
    task.spawn(function() 
        while OrionLib:IsRunning() do wait() end 
        for _, Connection in next, OrionLib.Connections do Connection:Disconnect() end 
    end)
    
    local LastDragEnd = 0
    
    -- 极度自由的拖拽函数（无空气墙）
    local function MakeDraggable(DragPoint, Main)
        pcall(function()
            local Dragging, MousePos, FramePos = false, nil, nil
            AddConnection(DragPoint.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Dragging, MousePos, FramePos = true, Input.Position, Main.Position
                    Input.Changed:Connect(function() 
                        if Input.UserInputState == Enum.UserInputState.End then 
                            Dragging = false 
                            LastDragEnd = tick() 
                        end 
                    end)
                end
            end)
            AddConnection(UserInputService.InputChanged, function(Input)
                if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
                    local Delta = Input.Position - MousePos
                    local ViewportSize = workspace.CurrentCamera.ViewportSize
                    local RawX = FramePos.X.Scale * ViewportSize.X + FramePos.X.Offset + Delta.X
                    local RawY = FramePos.Y.Scale * ViewportSize.Y + FramePos.Y.Offset + Delta.Y
                    
                    local Size = Main.AbsoluteSize
                    
                    local MinX = -(Size.X - 50)
                    local MaxX = ViewportSize.X - 50
                    local MinY = -(Size.Y - 20)
                    local MaxY = ViewportSize.Y - 20
                    
                    if MinX > 0 then MinX = 0 end
                    if MaxX < ViewportSize.X then MaxX = ViewportSize.X end
                    if MinY > 0 then MinY = 0 end
                    if MaxY < ViewportSize.Y then MaxY = ViewportSize.Y end
                    if MinX > MaxX then local t = MinX; MinX = MaxX; MaxX = t end
                    if MinY > MaxY then local t = MinY; MinY = MaxY; MaxY = t end

                    Main.Position = UDim2.new(0, math.clamp(RawX, MinX, MaxX), 0, math.clamp(RawY, MinY, MaxY))
                end
            end)
        end)
    end
    
    local function Create(Name, Properties, Children) 
        local Object = Instance.new(Name) 
        for i, v in next, Properties or {} do Object[i] = v end 
        for i, v in next, Children or {} do v.Parent = Object end 
        return Object 
    end
    
    local function CreateElement(ElementName, ElementFunction) 
        OrionLib.Elements[ElementName] = function(...) return ElementFunction(...) end 
    end
    
    local function MakeElement(ElementName, ...) return OrionLib.Elements[ElementName](...) end
    local function SetProps(Element, Props) for Property, Value in pairs(Props or {}) do Element[Property] = Value end return Element end
    local function SetChildren(Element, Children) for _, Child in pairs(Children or {}) do Child.Parent = Element end return Element end
    local function Round(Number, Factor) local Result = math.floor(Number / Factor + (math.sign(Number) * 0.5)) * Factor if Result < 0 then Result = Result + Factor end return Result end
    
    local function ReturnProperty(Object)
        if Object:IsA("Frame") or Object:IsA("TextButton") then return "BackgroundColor3" end
        if Object:IsA("ScrollingFrame") then return "ScrollBarImageColor3" end
        if Object:IsA("UIStroke") then return "Color" end
        if Object:IsA("TextLabel") or Object:IsA("TextBox") then return "TextColor3" end
        if Object:IsA("ImageLabel") or Object:IsA("ImageButton") then return "ImageColor3" end
    end
    
    local function AddThemeObject(Object, Type) 
        if not OrionLib.ThemeObjects[Type] then OrionLib.ThemeObjects[Type] = {} end 
        table.insert(OrionLib.ThemeObjects[Type], Object) 
        Object[ReturnProperty(Object)] = OrionLib.Themes[OrionLib.SelectedTheme][Type] 
        if Type == "Main" then Object.BackgroundTransparency = 0.15 elseif Type == "Second" then Object.BackgroundTransparency = 0.25 end 
        return Object 
    end

    -- ★ 动态切换主题 API
    function OrionLib:ChangeTheme(ThemeName)
        if not self.Themes[ThemeName] then return end
        self.SelectedTheme = ThemeName
        local Theme = self.Themes[ThemeName]
        
        for Type, Objects in pairs(self.ThemeObjects) do
            for _, Object in pairs(Objects) do
                if Object and Object.Parent then
                    local Prop = ReturnProperty(Object)
                    if Prop and Theme[Type] then
                        TweenService:Create(Object, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { [Prop] = Theme[Type] }):Play()
                    end
                    if Type == "Main" then
                        TweenService:Create(Object, TweenInfo.new(0.3), { BackgroundTransparency = 0.15 }):Play()
                    elseif Type == "Second" then
                        TweenService:Create(Object, TweenInfo.new(0.3), { BackgroundTransparency = 0.25 }):Play()
                    end
                end
            end
        end
        -- 悬浮开关、通知这类不走 ThemeObjects 的对象，用钩子一起换色
        for _, Hook in ipairs(self.ThemeHooks or {}) do
            pcall(Hook, Theme)
        end
    end

    function OrionLib:AddThemeHook(Fn)
        if type(Fn) == "function" then table.insert(self.ThemeHooks, Fn) end
    end
    
    local function PackColor(Color) return { R = Color.R * 255, G = Color.G * 255, B = Color.B * 255 } end
    local function UnpackColor(Color) return Color3.fromRGB(Color.R, Color.G, Color.B) end
    
    local function LoadCfg(Config) 
        local Data = HttpService:JSONDecode(Config) 
        for a, b in pairs(Data) do 
            if OrionLib.Flags[a] then 
                spawn(function() if OrionLib.Flags[a].Type == "Colorpicker" then OrionLib.Flags[a]:Set(UnpackColor(b)) else OrionLib.Flags[a]:Set(b) end end) 
            end 
        end 
    end
    
    local function SaveCfg(Name) 
        if not OrionLib.SaveCfg then return end 
        local Data = {} 
        for i, v in pairs(OrionLib.Flags) do 
            if v.Save then 
                if v.Type == "Colorpicker" then Data[i] = PackColor(v.Value) else Data[i] = v.Value end 
            end 
        end 
        pcall(function() writefile(OrionLib.Folder .. "/" .. Name .. ".lua", tostring(HttpService:JSONEncode(Data))) end)
    end
    
    CreateElement("Corner", function(Scale, Offset) return Create("UICorner", { CornerRadius = UDim.new(Scale or 0, Offset or 10) }) end)
    CreateElement("Stroke", function(Color, Thickness) return Create("UIStroke", { Color = Color or Color3.fromRGB(255, 255, 255), Thickness = Thickness or 1 }) end)
    CreateElement("List", function(Scale, Offset) return Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(Scale or 0, Offset or 0) }) end)
    CreateElement("Padding", function(Bottom, Left, Right, Top) return Create("UIPadding", { PaddingBottom = UDim.new(0, Bottom or 4), PaddingLeft = UDim.new(0, Left or 4), PaddingRight = UDim.new(0, Right or 4), PaddingTop = UDim.new(0, Top or 4) }) end)
    CreateElement("TFrame", function() return Create("Frame", { BackgroundTransparency = 1 }) end)
    CreateElement("Frame", function(Color) return Create("Frame", { BackgroundColor3 = Color or Color3.fromRGB(255, 255, 255), BorderSizePixel = 0 }) end)
    CreateElement("RoundFrame", function(Color, Scale, Offset) return Create("Frame", { BackgroundColor3 = Color or Color3.fromRGB(255, 255, 255), BorderSizePixel = 0 }, { Create("UICorner", { CornerRadius = UDim.new(Scale, Offset) }) }) end)
    CreateElement("Button", function() return Create("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0 }) end)
    CreateElement("ScrollFrame", function(Color, Width) return Create("ScrollingFrame", { BackgroundTransparency = 1, MidImage = "rbxassetid://7445543667", BottomImage = "rbxassetid://7445543667", TopImage = "rbxassetid://7445543667", ScrollBarImageColor3 = Color, BorderSizePixel = 0, ScrollBarThickness = Width, CanvasSize = UDim2.new(0, 0, 0, 0) }) end)
    CreateElement("Image", function(ImageID) return Create("ImageLabel", { Image = GetIcon(ImageID), BackgroundTransparency = 1 }) end)
    CreateElement("Label", function(Text, TextSize, Transparency) return Create("TextLabel", { Text = Text or "", TextColor3 = Color3.fromRGB(240, 240, 240), TextTransparency = Transparency or 0, TextSize = TextSize or 15, Font = Enum.Font.Gotham, RichText = true, BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left }) end)
    
    local NotificationHolder = SetProps(SetChildren(MakeElement("TFrame"), { SetProps(MakeElement("List"), { HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Top, Padding = UDim.new(0, 5) }) }), { Position = UDim2.new(0.5, 0, 0, 25), Size = UDim2.new(0, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.XY, AnchorPoint = Vector2.new(0.5, 0), Parent = Orion })
    
    function OrionLib:MakeNotification(NotificationConfig)
        spawn(function()
            NotificationConfig.Name = NotificationConfig.Name or "Notification" 
            NotificationConfig.Content = NotificationConfig.Content or "Test" 
            NotificationConfig.Image = NotificationConfig.Image or "rbxassetid://4384403532" 
            NotificationConfig.Time = NotificationConfig.Time or 15
            local ScreenSize, NotifWidth = Orion.AbsoluteSize, math.min(400, Orion.AbsoluteSize.X * 0.35)
            local NotificationParent = SetProps(MakeElement("TFrame"), { Size = UDim2.new(0, NotifWidth, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = NotificationHolder })
            local NotificationFrame = SetChildren(SetProps(MakeElement("RoundFrame", OrionLib.Themes[OrionLib.SelectedTheme].Main, 0, 10), { Parent = NotificationParent, Size = UDim2.new(1, 0, 0, 0), Position = UDim2.new(0, 0, 0, -ScreenSize.Y * 0.3), BackgroundTransparency = 0, AutomaticSize = Enum.AutomaticSize.Y }), { MakeElement("Stroke", OrionLib.Themes[OrionLib.SelectedTheme].Stroke, 1.2), MakeElement("Padding", 12, 12, 12, 12), SetProps(MakeElement("Image", NotificationConfig.Image), { Size = UDim2.new(0, 20, 0, 20), ImageColor3 = OrionLib.Themes[OrionLib.SelectedTheme].Text, Name = "Icon" }), SetProps(MakeElement("Label", NotificationConfig.Name, 15), { Size = UDim2.new(1, -30, 0, 20), Position = UDim2.new(0, 30, 0, 0), Font = Enum.Font.GothamBold, Name = "Title" }), SetProps(MakeElement("Label", NotificationConfig.Content, 14), { Size = UDim2.new(1, 0, 0, 0), Position = UDim2.new(0, 0, 0, 25), Font = Enum.Font.GothamSemibold, Name = "Content", AutomaticSize = Enum.AutomaticSize.Y, TextColor3 = OrionLib.Themes[OrionLib.SelectedTheme].TextDark, TextWrapped = true }) })
            TweenService:Create(NotificationFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quint), { Position = UDim2.new(0, 0, 0, 0) }):Play() wait(NotificationConfig.Time - 0.88)
            TweenService:Create(NotificationFrame.Icon, TweenInfo.new(0.4, Enum.EasingStyle.Quint), { ImageTransparency = 1 }):Play() TweenService:Create(NotificationFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quint), { BackgroundTransparency = 0.6 }):Play() wait(0.3)
            TweenService:Create(NotificationFrame.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Quint), { Transparency = 0.9 }):Play() TweenService:Create(NotificationFrame.Title, TweenInfo.new(0.6, Enum.EasingStyle.Quint), { TextTransparency = 0.4 }):Play() TweenService:Create(NotificationFrame.Content, TweenInfo.new(0.6, Enum.EasingStyle.Quint), { TextTransparency = 0.5 }):Play() wait(0.05)
            TweenService:Create(NotificationFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quint), { Position = UDim2.new(0, 0, 0, -ScreenSize.Y * 0.5) }):Play() wait(1.0) NotificationFrame:Destroy()
        end)
    end
    
    function OrionLib:Init() 
        if OrionLib.SaveCfg then pcall(function() if isfile(OrionLib.Folder .. "/" .. game.GameId .. ".lua") then LoadCfg(readfile(OrionLib.Folder .. "/" .. game.GameId .. ".lua")) OrionLib:MakeNotification({ Name = "配置", Content = "自动载入游戏配置" .. game.GameId .. ".", Time = 5 }) end end) end 
    end
    
    function OrionLib:MakeWindow(WindowConfig)
        local FirstTab, Minimized, UIHidden = true, false, false
        WindowConfig = WindowConfig or {} 
        WindowConfig.Name = WindowConfig.Name or "Orion Library" 
        WindowConfig.ConfigFolder = WindowConfig.ConfigFolder or WindowConfig.Name 
        WindowConfig.SaveConfig = WindowConfig.SaveConfig or false 
        WindowConfig.HidePremium = WindowConfig.HidePremium or false
        if WindowConfig.IntroEnabled == nil then WindowConfig.IntroEnabled = true end
        WindowConfig.IntroText = WindowConfig.IntroText or "Orion Library" 
        WindowConfig.CloseCallback = WindowConfig.CloseCallback or function() end 
        WindowConfig.ShowIcon = WindowConfig.ShowIcon or false 
        WindowConfig.Icon = WindowConfig.Icon or "rbxassetid://8834748103" 
        WindowConfig.IntroIcon = WindowConfig.IntroIcon or "rbxassetid://8834748103"
        OrionLib.Folder, OrionLib.SaveCfg = WindowConfig.ConfigFolder, WindowConfig.SaveConfig
        if WindowConfig.SaveConfig then if not isfolder(WindowConfig.ConfigFolder) then makefolder(WindowConfig.ConfigFolder) end end
        
        local DragPoint = SetProps(MakeElement("TFrame"), { Size = UDim2.new(1, 0, 0, 50), Position = UDim2.new(0, 0, 0, 0), ZIndex = 2 })
        
        local TabHolder = AddThemeObject(SetChildren(SetProps(MakeElement("ScrollFrame", Color3.fromRGB(255, 255, 255), 4), { Size = UDim2.new(1, 0, 1, -50) }), { MakeElement("List"), MakeElement("Padding", 8, 0, 0, 8) }), "Divider")
        AddConnection(TabHolder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function() TabHolder.CanvasSize = UDim2.new(0, 0, 0, TabHolder.UIListLayout.AbsoluteContentSize.Y + 16) end)
        local CloseBtn = SetChildren(SetProps(MakeElement("Button"), { Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0), BackgroundTransparency = 1, ZIndex = 3 }), { AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://7072725342"), { Position = UDim2.new(0, 9, 0, 6), Size = UDim2.new(0, 18, 0, 18) }), "Text") })
        local MinimizeBtn = SetChildren(SetProps(MakeElement("Button"), { Size = UDim2.new(0.5, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 3 }), { AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://7072719338"), { Position = UDim2.new(0, 9, 0, 6), Size = UDim2.new(0, 18, 0, 18), Name = "Ico" }), "Text") })
        
        local WindowStuff = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 10), { Size = UDim2.new(0, 150, 1, -50), Position = UDim2.new(0, 0, 0, 50) }), { AddThemeObject(SetProps(MakeElement("Frame"), { Size = UDim2.new(1, 0, 0, 10), Position = UDim2.new(0, 0, 0, 0) }), "Second"), AddThemeObject(SetProps(MakeElement("Frame"), { Size = UDim2.new(0, 10, 1, 0), Position = UDim2.new(1, -10, 0, 0) }), "Second"), AddThemeObject(SetProps(MakeElement("Frame"), { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0) }), "Stroke"), TabHolder, SetChildren(SetProps(MakeElement("TFrame"), { Size = UDim2.new(1, 0, 0, 50), Position = UDim2.new(0, 0, 1, -50) }), { AddThemeObject(SetProps(MakeElement("Frame"), { Size = UDim2.new(1, 0, 0, 1) }), "Stroke"), 
            AddThemeObject(SetChildren(SetProps(MakeElement("Frame"), { AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(0, 10, 0.5, 0) }), { 
                SetProps(MakeElement("Image", "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150"), { Size = UDim2.new(1, 0, 1, 0) }), 
                AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://4031889928"), { Size = UDim2.new(1, 0, 1, 0) }), "Second"), 
                MakeElement("Corner", 1) 
            }), "Divider"), 
            SetChildren(SetProps(MakeElement("TFrame"), { AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(0, 10, 0.5, 0) }), { AddThemeObject(MakeElement("Stroke"), "Stroke"), MakeElement("Corner", 1) }), AddThemeObject(SetProps(MakeElement("Label", LocalPlayer.DisplayName, WindowConfig.HidePremium and 14 or 13), { Size = UDim2.new(1, -60, 0, 13), Position = WindowConfig.HidePremium and UDim2.new(0, 50, 0, 19) or UDim2.new(0, 50, 0, 12), Font = Enum.Font.GothamBold, ClipsDescendants = true }), "Text"), AddThemeObject(SetProps(MakeElement("Label", "", 12), { Size = UDim2.new(1, -60, 0, 12), Position = UDim2.new(0, 50, 1, -25), Visible = not WindowConfig.HidePremium }), "TextDark") }) }), "Second")
        
        local WindowName = AddThemeObject(SetProps(MakeElement("Label", WindowConfig.Name, 14), { Size = UDim2.new(1, -120, 0, 22), Position = UDim2.new(0, 25, 0, 4), Font = Enum.Font.GothamBlack, TextSize = 18 }), "Text")
        local WindowSubTitle = nil 
        if WindowConfig.SubTitle and WindowConfig.SubTitle ~= "" then 
            WindowSubTitle = SetProps(MakeElement("Label", WindowConfig.SubTitle, 12), { Size = UDim2.new(1, -120, 0, 14), Position = UDim2.new(0, 25, 0, 26), Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(160, 190, 210), TextXAlignment = Enum.TextXAlignment.Left }) 
        end
        
        local WindowTopBarLine = AddThemeObject(SetProps(MakeElement("Frame"), { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1) }), "Stroke")
        
        local MainWindow = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 10), { Parent = Orion, Position = UDim2.new(0.5, -307, 0, 50), Size = UDim2.new(0, 615, 0, 344), ClipsDescendants = true, Active = true, Draggable = false }), { SetChildren(SetProps(MakeElement("TFrame"), { Size = UDim2.new(1, 0, 0, 50), Name = "TopBar" }), { WindowName, WindowSubTitle, WindowTopBarLine, AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 7), { Size = UDim2.new(0, 70, 0, 30), Position = UDim2.new(1, -90, 0, 10) }), { AddThemeObject(MakeElement("Stroke"), "Stroke"), AddThemeObject(SetProps(MakeElement("Frame"), { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(0.5, 0, 0, 0) }), "Stroke"), CloseBtn, MinimizeBtn }), "Second") }), DragPoint, WindowStuff }), "Main")
        
        if WindowConfig.ShowIcon then WindowName.Position = UDim2.new(0, 50, 0, -24) local WindowIcon = SetProps(MakeElement("Image", WindowConfig.Icon), { Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(0, 25, 0, 15) }) WindowIcon.Parent = MainWindow.TopBar end
        
        MakeDraggable(DragPoint, MainWindow)
        
        local OpenToggleBtn = Create("TextButton", { Name = "OrionOpenToggle", Size = UDim2.new(0, 50, 0, 50), Position = UDim2.new(0, 20, 0.5, -25), BackgroundColor3 = OrionLib.Themes[OrionLib.SelectedTheme].Main, Text = "UI", TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBold, TextSize = 14, Visible = false, Active = true, Parent = Orion })
        Instance.new("UICorner", OpenToggleBtn).CornerRadius = UDim.new(0, 12)
        local Gradient = Instance.new("UIGradient", OpenToggleBtn) Gradient.Color = ColorSequence.new(OrionLib.Themes[OrionLib.SelectedTheme].Stroke, OrionLib.Themes[OrionLib.SelectedTheme].Second) Gradient.Rotation = 45
        local Stroke = Instance.new("UIStroke", OpenToggleBtn) Stroke.Color = OrionLib.Themes[OrionLib.SelectedTheme].Text Stroke.Transparency = 0.5 Stroke.Thickness = 1.5
        OrionLib:AddThemeHook(function(Theme)
            TweenService:Create(OpenToggleBtn, TweenInfo.new(0.3, Enum.EasingStyle.Quad), { BackgroundColor3 = Theme.Main }):Play()
            TweenService:Create(Stroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad), { Color = Theme.Text }):Play()
            Gradient.Color = ColorSequence.new(Theme.Stroke, Theme.Second)
        end)
        OpenToggleBtn.MouseEnter:Connect(function() TweenService:Create(OpenToggleBtn, TweenInfo.new(0.3), { Size = UDim2.new(0, 55, 0, 55) }):Play() end) OpenToggleBtn.MouseLeave:Connect(function() TweenService:Create(OpenToggleBtn, TweenInfo.new(0.3), { Size = UDim2.new(0, 50, 0, 50) }):Play() end) OpenToggleBtn.MouseButton1Click:Connect(function() OrionLib:Toggle() end)
        MakeDraggable(OpenToggleBtn, OpenToggleBtn)
        
        local function SetUIVisibility(visible) MainWindow.Visible = visible UIHidden = not visible OpenToggleBtn.Visible = not visible end
        AddConnection(CloseBtn.MouseButton1Up, function() SetUIVisibility(false) OrionLib:MakeNotification({ Name = "界面隐藏", Content = "点击左侧开关或右Shift重新打开界面", Time = 5 }) local Sound = Instance.new("Sound") Sound.SoundId = "rbxassetid://4590662766" Sound.Parent = game:GetService("SoundService") Sound.Volume = 5 Sound:Play() spawn(function() Sound.Ended:Wait() Sound:Destroy() end) WindowConfig.CloseCallback() end)
        AddConnection(OpenToggleBtn.MouseButton1Click, function() SetUIVisibility(true) end) 
        AddConnection(UserInputService.InputBegan, function(Input) if Input.KeyCode == Enum.KeyCode.RightShift and UIHidden then SetUIVisibility(true) end end)
        AddConnection(MinimizeBtn.MouseButton1Up, function() if Minimized then TweenService:Create(MainWindow, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.new(0, 615, 0, 344) }):Play() MinimizeBtn.Ico.Image = "rbxassetid://7072719338" wait(0.02) MainWindow.ClipsDescendants = false WindowStuff.Visible = true WindowTopBarLine.Visible = true else MainWindow.ClipsDescendants = true WindowTopBarLine.Visible = false MinimizeBtn.Ico.Image = "rbxassetid://7072720870" TweenService:Create(MainWindow, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.new(0, WindowName.TextBounds.X + 140, 0, 50) }):Play() wait(0.1) WindowStuff.Visible = false end Minimized = not Minimized end)
        
        local function LoadSequence() MainWindow.Visible = false local LoadSequenceLogo = SetProps(MakeElement("Image", WindowConfig.IntroIcon), { Parent = Orion, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.4, 0), Size = UDim2.new(0, 28, 0, 28), ImageColor3 = Color3.fromRGB(255, 255, 255), ImageTransparency = 1 }) local LoadSequenceText = SetProps(MakeElement("Label", WindowConfig.IntroText, 14), { Parent = Orion, Size = UDim2.new(1, 0, 1, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 19, 0.5, 0), TextXAlignment = Enum.TextXAlignment.Center, Font = Enum.Font.GothamBold, TextTransparency = 1 }) TweenService:Create(LoadSequenceLogo, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { ImageTransparency = 0, Position = UDim2.new(0.5, 0, 0.5, 0) }):Play() wait(0.8) TweenService:Create(LoadSequenceLogo, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, -(LoadSequenceText.TextBounds.X / 2), 0.5, 0) }):Play() wait(0.3) TweenService:Create(LoadSequenceText, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play() wait(2) TweenService:Create(LoadSequenceText, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 1 }):Play() MainWindow.Visible = true LoadSequenceLogo:Destroy() LoadSequenceText:Destroy() end
        if WindowConfig.IntroEnabled then LoadSequence() end
        
        local TabFunction = {}
        function TabFunction:MakeTab(TabConfig)
            TabConfig = TabConfig or {} TabConfig.Name = TabConfig.Name or "Tab" TabConfig.Icon = TabConfig.Icon or "" TabConfig.PremiumOnly = TabConfig.PremiumOnly or false
            local TabFrame = SetChildren(SetProps(MakeElement("Button"), { Size = UDim2.new(1, 0, 0, 30), Parent = TabHolder }), { AddThemeObject(SetProps(MakeElement("Image", "rbxthumb://type=Asset&id=77348087165494&w=150&h=150"), { AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, 10, 0.5, 0), ImageTransparency = 0.4, Name = "Ico" }), "Text"), AddThemeObject(SetProps(MakeElement("Label", TabConfig.Name, 14), { Size = UDim2.new(1, -35, 1, 0), Position = UDim2.new(0, 35, 0, 0), Font = Enum.Font.GothamSemibold, TextTransparency = 0.4, Name = "Title" }), "Text") })
            local Container = AddThemeObject(SetChildren(SetProps(MakeElement("ScrollFrame", Color3.fromRGB(255, 255, 255), 5), { Size = UDim2.new(1, -150, 1, -50), Position = UDim2.new(0, 150, 0, 50), Parent = MainWindow, Visible = false, Name = "ItemContainer" }), { MakeElement("List", 0, 6), MakeElement("Padding", 15, 10, 10, 15) }), "Divider")
            AddConnection(Container.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function() Container.CanvasSize = UDim2.new(0, 0, 0, Container.UIListLayout.AbsoluteContentSize.Y + 30) end)
            if FirstTab then FirstTab = false TabFrame.Ico.ImageTransparency = 0 TabFrame.Title.TextTransparency = 0 TabFrame.Title.Font = Enum.Font.GothamBlack Container.Visible = true end
            AddConnection(TabFrame.MouseButton1Click, function() for _, Tab in next, TabHolder:GetChildren() do if Tab:IsA("TextButton") then Tab.Title.Font = Enum.Font.GothamSemibold TweenService:Create(Tab.Ico, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { ImageTransparency = 0.4 }):Play() TweenService:Create(Tab.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { TextTransparency = 0.4 }):Play() end end for _, ItemContainer in next, MainWindow:GetChildren() do if ItemContainer.Name == "ItemContainer" then ItemContainer.Visible = false end end TweenService:Create(TabFrame.Ico, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { ImageTransparency = 0 }):Play() TweenService:Create(TabFrame.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play() TabFrame.Title.Font = Enum.Font.GothamBlack Container.Visible = true end)
            local function GetElements(ItemParent)
                local ElementFunction = {}
                function ElementFunction:AddLabel(Text)
    local LabelFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 0.7,
        Parent = ItemParent,
    }), {
        AddThemeObject(SetProps(MakeElement("Label", Text, 15), {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.new(0, 0, 0, 0),
            Font = Enum.Font.GothamBold,
            Name = "Content",
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
        }), "Text"),
        AddThemeObject(MakeElement("Stroke"), "Stroke"),
    }), "Second")
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 12)
    pad.PaddingRight = UDim.new(0, 12)
    pad.PaddingTop = UDim.new(0, 7)
    pad.PaddingBottom = UDim.new(0, 7)
    pad.Parent = LabelFrame
    local LabelFunction = {}
    function LabelFunction:Set(ToChange)
        LabelFrame.Content.Text = ToChange
    end
    return LabelFunction
end
                function ElementFunction:AddButton(ButtonConfig) ButtonConfig = ButtonConfig or {} ButtonConfig.Name = ButtonConfig.Name or "Button" ButtonConfig.Callback = ButtonConfig.Callback or function() end ButtonConfig.Icon = ButtonConfig.Icon or "rbxassetid://3944703587" local Button = {} local Click = SetProps(MakeElement("Button"), { Size = UDim2.new(1, 0, 1, 0) }) local ButtonFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), { Size = UDim2.new(1, 0, 0, 33), Parent = ItemParent }), { AddThemeObject(SetProps(MakeElement("Label", ButtonConfig.Name, 15), { Size = UDim2.new(1, -12, 1, 0), Position = UDim2.new(0, 12, 0, 0), Font = Enum.Font.GothamBold, Name = "Content" }), "Text"), AddThemeObject(SetProps(MakeElement("Image", ButtonConfig.Icon), { Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(1, -30, 0, 7) }), "TextDark"), AddThemeObject(MakeElement("Stroke"), "Stroke"), Click }), "Second") AddConnection(Click.MouseButton1Up, function() TweenService:Create(ButtonFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(OrionLib.Themes[OrionLib.SelectedTheme].Second.R * 255 + 3, OrionLib.Themes[OrionLib.SelectedTheme].Second.G * 255 + 3, OrionLib.Themes[OrionLib.SelectedTheme].Second.B * 255 + 3) }):Play() spawn(function() ButtonConfig.Callback() end) end) function Button:Set(ButtonText) ButtonFrame.Content.Text = ButtonText end return Button end
                function ElementFunction:AddToggle(ToggleConfig) ToggleConfig = ToggleConfig or {} ToggleConfig.Name = ToggleConfig.Name or "Toggle" ToggleConfig.Default = ToggleConfig.Default or false ToggleConfig.Callback = ToggleConfig.Callback or function() end ToggleConfig.Color = ToggleConfig.Color or Color3.fromRGB(9, 99, 195) ToggleConfig.Flag = ToggleConfig.Flag or nil ToggleConfig.Save = ToggleConfig.Save or false local Toggle = { Value = ToggleConfig.Default, Save = ToggleConfig.Save } local Click = SetProps(MakeElement("Button"), { Size = UDim2.new(1, 0, 1, 0) }) local ToggleBox = SetChildren(SetProps(MakeElement("RoundFrame", ToggleConfig.Color, 0, 4), { Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, -24, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5) }), { SetProps(MakeElement("Stroke"), { Color = ToggleConfig.Color, Name = "Stroke", Transparency = 0.5 }), SetProps(MakeElement("Image", "rbxassetid://3944680095"), { Size = UDim2.new(0, 20, 0, 20), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ImageColor3 = Color3.fromRGB(255, 255, 255), Name = "Ico" }) }) local ToggleFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), { Size = UDim2.new(1, 0, 0, 38), Parent = ItemParent }), { AddThemeObject(SetProps(MakeElement("Label", ToggleConfig.Name, 15), { Size = UDim2.new(1, -12, 1, 0), Position = UDim2.new(0, 12, 0, 0), Font = Enum.Font.GothamBold, Name = "Content" }), "Text"), AddThemeObject(MakeElement("Stroke"), "Stroke"), ToggleBox, Click }), "Second") function Toggle:Set(Value) Toggle.Value = Value TweenService:Create(ToggleBox, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { BackgroundColor3 = Toggle.Value and ToggleConfig.Color or OrionLib.Themes[OrionLib.SelectedTheme].Divider }):Play() TweenService:Create(ToggleBox.Stroke, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Color = Toggle.Value and ToggleConfig.Color or OrionLib.Themes[OrionLib.SelectedTheme].Stroke }):Play() TweenService:Create(ToggleBox.Ico, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { ImageTransparency = Toggle.Value and 0 or 1, Size = Toggle.Value and UDim2.new(0, 20, 0, 20) or UDim2.new(0, 8, 0, 8) }):Play() ToggleConfig.Callback(Toggle.Value) end Toggle:Set(Toggle.Value) AddConnection(Click.MouseButton1Up, function() TweenService:Create(ToggleFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(OrionLib.Themes[OrionLib.SelectedTheme].Second.R * 255 + 3, OrionLib.Themes[OrionLib.SelectedTheme].Second.G * 255 + 3, OrionLib.Themes[OrionLib.SelectedTheme].Second.B * 255 + 3) }):Play() SaveCfg(game.GameId) Toggle:Set(not Toggle.Value) end) if ToggleConfig.Flag then OrionLib.Flags[ToggleConfig.Flag] = Toggle end return Toggle end
                function ElementFunction:AddSlider(SliderConfig) SliderConfig = SliderConfig or {} SliderConfig.Name = SliderConfig.Name or "Slider" SliderConfig.Min = SliderConfig.Min or 0 SliderConfig.Max = SliderConfig.Max or 100 SliderConfig.Increment = SliderConfig.Increment or 1 SliderConfig.Default = SliderConfig.Default or 50 SliderConfig.Callback = SliderConfig.Callback or function() end SliderConfig.ValueName = SliderConfig.ValueName or "" SliderConfig.Color = SliderConfig.Color or Color3.fromRGB(9, 149, 98) SliderConfig.Flag = SliderConfig.Flag or nil SliderConfig.Save = SliderConfig.Save or false local Slider = { Value = SliderConfig.Default, Save = SliderConfig.Save } local Dragging = false local SliderDrag = SetChildren(SetProps(MakeElement("RoundFrame", OrionLib.Themes[OrionLib.SelectedTheme].Stroke, 0, 5), { Size = UDim2.new(0, 0, 1, 0), BackgroundTransparency = 0.3, ClipsDescendants = true }), { AddThemeObject(SetProps(MakeElement("Label", "value", 13), { Size = UDim2.new(1, -12, 0, 14), Position = UDim2.new(0, 12, 0, 6), Font = Enum.Font.GothamBold, Name = "Value", TextTransparency = 0 }), "Text") }) local SliderBar = SetChildren(SetProps(MakeElement("RoundFrame", OrionLib.Themes[OrionLib.SelectedTheme].Stroke, 0, 5), { Size = UDim2.new(1, -24, 0, 26), Position = UDim2.new(0, 12, 0, 30), BackgroundTransparency = 0.9 }), { SetProps(MakeElement("Stroke"), { Color = OrionLib.Themes[OrionLib.SelectedTheme].Stroke }), AddThemeObject(SetProps(MakeElement("Label", "value", 13), { Size = UDim2.new(1, -12, 0, 14), Position = UDim2.new(0, 12, 0, 6), Font = Enum.Font.GothamBold, Name = "Value", TextTransparency = 0.8 }), "Text"), SliderDrag }) local SliderFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 4), { Size = UDim2.new(1, 0, 0, 65), Parent = ItemParent }), { AddThemeObject(SetProps(MakeElement("Label", SliderConfig.Name, 15), { Size = UDim2.new(1, -12, 0, 14), Position = UDim2.new(0, 12, 0, 10), Font = Enum.Font.GothamBold, Name = "Content" }), "Text"), AddThemeObject(MakeElement("Stroke"), "Stroke"), SliderBar }), "Second") SliderBar.InputBegan:Connect(function(Input) if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then Dragging = true local SizeScale = math.clamp((Input.Position.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X, 0, 1) Slider:Set(SliderConfig.Min + ((SliderConfig.Max - SliderConfig.Min) * SizeScale)) SaveCfg(game.GameId) end end) SliderBar.InputEnded:Connect(function(Input) if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then Dragging = false end end) UserInputService.InputChanged:Connect(function(Input) if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then local SizeScale = math.clamp((Input.Position.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X, 0, 1) Slider:Set(SliderConfig.Min + ((SliderConfig.Max - SliderConfig.Min) * SizeScale)) SaveCfg(game.GameId) end end) OrionLib:AddThemeHook(function(Theme)
            pcall(function()
                SliderDrag.BackgroundColor3 = Theme.Stroke
                SliderBar.BackgroundColor3 = Theme.Stroke
                local St = SliderBar:FindFirstChildOfClass("UIStroke")
                if St then St.Color = Theme.Stroke end
            end)
        end) function Slider:Set(Value) self.Value = math.clamp(Round(Value, SliderConfig.Increment), SliderConfig.Min, SliderConfig.Max) TweenService:Create(SliderDrag, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.fromScale((self.Value - SliderConfig.Min) / (SliderConfig.Max - SliderConfig.Min), 1) }):Play() SliderBar.Value.Text = tostring(self.Value) .. " " .. SliderConfig.ValueName SliderDrag.Value.Text = tostring(self.Value) .. " " .. SliderConfig.ValueName SliderConfig.Callback(self.Value) end Slider:Set(Slider.Value) if SliderConfig.Flag then OrionLib.Flags[SliderConfig.Flag] = Slider end return Slider end
                function ElementFunction:AddTextbox(TextboxConfig) TextboxConfig = TextboxConfig or {} TextboxConfig.Name = TextboxConfig.Name or "Textbox" TextboxConfig.Default = TextboxConfig.Default or "" TextboxConfig.TextDisappear = TextboxConfig.TextDisappear or false TextboxConfig.Callback = TextboxConfig.Callback or function() end local Click = SetProps(MakeElement("Button"), { Size = UDim2.new(1, 0, 1, 0) }) local TextboxActual = AddThemeObject(Create("TextBox", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(255, 255, 255), PlaceholderColor3 = Color3.fromRGB(210, 210, 210), PlaceholderText = "点击输入", Font = Enum.Font.GothamSemibold, TextXAlignment = Enum.TextXAlignment.Center, TextSize = 14, ClearTextOnFocus = false }), "Text") local TextContainer = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 4), { Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, -12, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5) }), { AddThemeObject(MakeElement("Stroke"), "Stroke"), TextboxActual }), "Main") local TextboxFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), { Size = UDim2.new(1, 0, 0, 38), Parent = ItemParent }), { AddThemeObject(SetProps(MakeElement("Label", TextboxConfig.Name, 15), { Size = UDim2.new(1, -12, 1, 0), Position = UDim2.new(0, 12, 0, 0), Font = Enum.Font.GothamBold, Name = "Content" }), "Text"), AddThemeObject(MakeElement("Stroke"), "Stroke"), TextContainer, Click }), "Second") AddConnection(TextboxActual:GetPropertyChangedSignal("Text"), function() TweenService:Create(TextContainer, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.new(0, TextboxActual.TextBounds.X + 16, 0, 24) }):Play() end) AddConnection(TextboxActual.FocusLost, function() TextboxConfig.Callback(TextboxActual.Text) if TextboxConfig.TextDisappear then TextboxActual.Text = "" end end) TextboxActual.Text = TextboxConfig.Default AddConnection(Click.MouseButton1Up, function() TextboxActual:CaptureFocus() end) end
                function ElementFunction:AddDropdown(DropdownConfig) DropdownConfig = DropdownConfig or {} DropdownConfig.Name = DropdownConfig.Name or "Dropdown" DropdownConfig.Options = DropdownConfig.Options or {} DropdownConfig.Default = DropdownConfig.Default or "" DropdownConfig.Callback = DropdownConfig.Callback or function() end local Dropdown = { Value = DropdownConfig.Default, Options = DropdownConfig.Options, Buttons = {}, Toggled = false, Type = "Dropdown", Save = DropdownConfig.Save } local MaxElements = 5 if not table.find(Dropdown.Options, Dropdown.Value) then Dropdown.Value = "..." end local DropdownList = MakeElement("List") local DropdownContainer = AddThemeObject(SetProps(SetChildren(MakeElement("ScrollFrame", Color3.fromRGB(40, 40, 40), 4), { DropdownList }), { Parent = ItemParent, Position = UDim2.new(0, 0, 0, 38), Size = UDim2.new(1, 0, 1, -38), ClipsDescendants = true }), "Divider") local Click = SetProps(MakeElement("Button"), { Size = UDim2.new(1, 0, 1, 0) }) local DropdownFrame = AddThemeObject(SetChildren(SetProps(MakeElement("RoundFrame", Color3.fromRGB(255, 255, 255), 0, 5), { Size = UDim2.new(1, 0, 0, 38), Parent = ItemParent, ClipsDescendants = true }), { DropdownContainer, SetProps(SetChildren(MakeElement("TFrame"), { AddThemeObject(SetProps(MakeElement("Label", DropdownConfig.Name, 15), { Size = UDim2.new(1, -12, 1, 0), Position = UDim2.new(0, 12, 0, 0), Font = Enum.Font.GothamBold, Name = "Content" }), "Text"), AddThemeObject(SetProps(MakeElement("Image", "rbxassetid://7072706796"), { Size = UDim2.new(0, 20, 0, 20), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(1, -30, 0.5, 0), ImageColor3 = Color3.fromRGB(240, 240, 240), Name = "Ico" }), "TextDark"), AddThemeObject(SetProps(MakeElement("Label", "Selected", 13), { Size = UDim2.new(1, -40, 1, 0), Font = Enum.Font.Gotham, Name = "Selected", TextXAlignment = Enum.TextXAlignment.Right }), "TextDark"), AddThemeObject(SetProps(MakeElement("Frame"), { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), Name = "Line", Visible = false }), "Stroke"), Click }), { Size = UDim2.new(1, 0, 0, 38), ClipsDescendants = true, Name = "F" }), AddThemeObject(MakeElement("Stroke"), "Stroke"), MakeElement("Corner") }), "Second") AddConnection(DropdownList:GetPropertyChangedSignal("AbsoluteContentSize"), function() DropdownContainer.CanvasSize = UDim2.new(0, 0, 0, DropdownList.AbsoluteContentSize.Y) end) local function AddOptions(Options) for _, Option in pairs(Options) do local OptionBtn = AddThemeObject(SetProps(SetChildren(MakeElement("Button", Color3.fromRGB(40, 40, 40)), { MakeElement("Corner", 0, 6), AddThemeObject(SetProps(MakeElement("Label", Option, 13, 0.4), { Position = UDim2.new(0, 8, 0, 0), Size = UDim2.new(1, -8, 1, 0), Name = "Title" }), "Text") }), { Parent = DropdownContainer, Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, ClipsDescendants = true }), "Divider") AddConnection(OptionBtn.MouseButton1Click, function() Dropdown:Set(Option) SaveCfg(game.GameId) end) Dropdown.Buttons[Option] = OptionBtn end end function Dropdown:Refresh(Options, Delete) if Delete then for _, v in pairs(Dropdown.Buttons) do v:Destroy() end table.clear(Dropdown.Options) table.clear(Dropdown.Buttons) end Dropdown.Options = Options AddOptions(Dropdown.Options) end function Dropdown:Set(Value) if not table.find(Dropdown.Options, Value) then Dropdown.Value = "..." DropdownFrame.F.Selected.Text = Dropdown.Value for _, v in pairs(Dropdown.Buttons) do TweenService:Create(v, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 1 }):Play() TweenService:Create(v.Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0.4 }):Play() end return end Dropdown.Value = Value DropdownFrame.F.Selected.Text = Dropdown.Value for _, v in pairs(Dropdown.Buttons) do TweenService:Create(v, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 1 }):Play() TweenService:Create(v.Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0.4 }):Play() end TweenService:Create(Dropdown.Buttons[Value], TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 }):Play() TweenService:Create(Dropdown.Buttons[Value].Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play() return DropdownConfig.Callback(Dropdown.Value) end AddConnection(Click.MouseButton1Click, function() Dropdown.Toggled = not Dropdown.Toggled DropdownFrame.F.Line.Visible = Dropdown.Toggled TweenService:Create(DropdownFrame.F.Ico, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Rotation = Dropdown.Toggled and 180 or 0 }):Play() if #Dropdown.Options > MaxElements then TweenService:Create(DropdownFrame, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = Dropdown.Toggled and UDim2.new(1, 0, 0, 38 + (MaxElements * 28)) or UDim2.new(1, 0, 0, 38) }):Play() else TweenService:Create(DropdownFrame, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = Dropdown.Toggled and UDim2.new(1, 0, 0, DropdownList.AbsoluteContentSize.Y + 38) or UDim2.new(1, 0, 0, 38) }):Play() end end) Dropdown:Refresh(Dropdown.Options, false) Dropdown:Set(Dropdown.Value) if DropdownConfig.Flag then OrionLib.Flags[DropdownConfig.Flag] = Dropdown end return Dropdown end
                return ElementFunction
            end
            local ElementFunction = {}
            function ElementFunction:AddSection(SectionConfig) SectionConfig.Name = SectionConfig.Name or "Section" local SectionFrame = SetChildren(SetProps(MakeElement("TFrame"), { Size = UDim2.new(1, 0, 0, 26), Parent = Container }), { AddThemeObject(SetProps(MakeElement("Label", SectionConfig.Name, 14), { Size = UDim2.new(1, -12, 0, 16), Position = UDim2.new(0, 0, 0, 3), Font = Enum.Font.GothamSemibold }), "TextDark"), SetChildren(SetProps(MakeElement("TFrame"), { AnchorPoint = Vector2.new(0, 0), Size = UDim2.new(1, 0, 1, -24), Position = UDim2.new(0, 0, 0, 23), Name = "Holder" }), { MakeElement("List", 0, 6) }) }) AddConnection(SectionFrame.Holder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function() SectionFrame.Size = UDim2.new(1, 0, 0, SectionFrame.Holder.UIListLayout.AbsoluteContentSize.Y + 31) SectionFrame.Holder.Size = UDim2.new(1, 0, 0, SectionFrame.Holder.UIListLayout.AbsoluteContentSize.Y) end) local SectionFunction = {} for i, v in next, GetElements(SectionFrame.Holder) do SectionFunction[i] = v end return SectionFunction end
            for i, v in next, GetElements(Container) do ElementFunction[i] = v end
            if TabConfig.PremiumOnly then for i, v in next, ElementFunction do ElementFunction[i] = function() end end Container:FindFirstChild("UIListLayout"):Destroy() Container:FindFirstChild("UIPadding"):Destroy() end
            return ElementFunction
        end
        return TabFunction
    end
    function OrionLib:Destroy() Orion:Destroy() end
    return OrionLib
end)()

return OrionLib