local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Lighting         = game:GetService("Lighting")
local player           = Players.LocalPlayer
local playerGui        = player:WaitForChild("PlayerGui")
local Camera           = workspace.CurrentCamera
local HttpService      = game:GetService("HttpService")

local LOGO_ASSET_ID = "rbxassetid://123123"
local HUB_NAME      = "D3epCry HUB"
local LOAD_TIME     = 4

local THEMES = {
    Dark = {
        bg        = Color3.fromRGB(24, 24, 26),
        bgLight   = Color3.fromRGB(38, 38, 42),
        bgDark    = Color3.fromRGB(16, 16, 18),
        accent    = Color3.fromRGB(180, 180, 185),
        accentDim = Color3.fromRGB(120, 120, 125),
        text      = Color3.fromRGB(240, 240, 240),
        textDim   = Color3.fromRGB(150, 150, 155),
        border    = Color3.fromRGB(70, 70, 75),
        danger    = Color3.fromRGB(220, 90, 90),
        glass     = false,
    },
    Light = {
        bg        = Color3.fromRGB(235, 235, 238),
        bgLight   = Color3.fromRGB(250, 250, 252),
        bgDark    = Color3.fromRGB(210, 210, 215),
        accent    = Color3.fromRGB(90, 90, 95),
        accentDim = Color3.fromRGB(140, 140, 145),
        text      = Color3.fromRGB(30, 30, 35),
        textDim   = Color3.fromRGB(110, 110, 115),
        border    = Color3.fromRGB(180, 180, 185),
        danger    = Color3.fromRGB(200, 60, 60),
        glass     = false,
    },
    Midnight = {
        bg        = Color3.fromRGB(18, 22, 34),
        bgLight   = Color3.fromRGB(28, 34, 52),
        bgDark    = Color3.fromRGB(10, 13, 22),
        accent    = Color3.fromRGB(120, 170, 230),
        accentDim = Color3.fromRGB(80, 120, 170),
        text      = Color3.fromRGB(225, 235, 250),
        textDim   = Color3.fromRGB(140, 155, 180),
        border    = Color3.fromRGB(55, 70, 100),
        danger    = Color3.fromRGB(230, 100, 110),
        glass     = false,
    },
    Forest = {
        bg        = Color3.fromRGB(18, 28, 24),
        bgLight   = Color3.fromRGB(28, 42, 36),
        bgDark    = Color3.fromRGB(10, 16, 14),
        accent    = Color3.fromRGB(130, 200, 160),
        accentDim = Color3.fromRGB(85, 140, 110),
        text      = Color3.fromRGB(225, 245, 235),
        textDim   = Color3.fromRGB(140, 170, 155),
        border    = Color3.fromRGB(55, 85, 70),
        danger    = Color3.fromRGB(230, 100, 100),
        glass     = false,
    },
    Sunset = {
        bg        = Color3.fromRGB(28, 20, 26),
        bgLight   = Color3.fromRGB(42, 30, 38),
        bgDark    = Color3.fromRGB(16, 11, 15),
        accent    = Color3.fromRGB(230, 150, 140),
        accentDim = Color3.fromRGB(170, 105, 100),
        text      = Color3.fromRGB(250, 235, 235),
        textDim   = Color3.fromRGB(180, 155, 155),
        border    = Color3.fromRGB(85, 60, 65),
        danger    = Color3.fromRGB(255, 100, 100),
        glass     = false,
    },
    Lavender = {
        bg        = Color3.fromRGB(24, 20, 34),
        bgLight   = Color3.fromRGB(36, 30, 52),
        bgDark    = Color3.fromRGB(14, 11, 22),
        accent    = Color3.fromRGB(180, 150, 240),
        accentDim = Color3.fromRGB(130, 105, 180),
        text      = Color3.fromRGB(240, 235, 255),
        textDim   = Color3.fromRGB(165, 155, 190),
        border    = Color3.fromRGB(70, 60, 100),
        danger    = Color3.fromRGB(255, 110, 130),
        glass     = false,
    },
    Glass = {
        bg        = Color3.fromRGB(40, 44, 56),
        bgLight   = Color3.fromRGB(60, 66, 84),
        bgDark    = Color3.fromRGB(28, 30, 40),
        accent    = Color3.fromRGB(160, 190, 230),
        accentDim = Color3.fromRGB(110, 135, 170),
        text      = Color3.fromRGB(240, 245, 255),
        textDim   = Color3.fromRGB(170, 180, 200),
        border    = Color3.fromRGB(110, 125, 155),
        danger    = Color3.fromRGB(255, 110, 110),
        glass     = true,
    },
}

local themeOrder = {"Dark", "Light", "Midnight", "Forest", "Sunset", "Lavender", "Glass"}
local themeName = "Dark"

local function loadJSON(name, default)
    local ok, data = pcall(function()
        return HttpService:JSONDecode(readfile(name))
    end)
    if ok and type(data) == "table" then return data end
    return default
end

local function saveJSON(name, data)
    pcall(function()
        writefile(name, HttpService:JSONEncode(data))
    end)
end

do
    local cfg = loadJSON("d3epcry_config.json", {})
    if cfg.theme and THEMES[cfg.theme] then themeName = cfg.theme end
end

local T = THEMES[themeName]

local WINDOW_SIZE   = UDim2.fromOffset(520, 420)
local WINDOW_MIN    = Vector2.new(420, 300)
local TOPBAR_HEIGHT = 40
local SIDEBAR_WIDTH = 130

local AnimButtons = {
    131775634784551, "C-walk",
    92249489340640,  "Stomp",
    133394554631338, "Fortnite 1",
    99662142344622,  "Fortnite 2",
    79480770273758,  "AntiAim",
    85916053135662,  "CSGO",
    139130639469681, "RAMPAGE",
    101146444263984, "RAMPAGE 2",
    134295207779349, "RAMPAGE 3",
    134919149950950, "RAMPAGE 4",
    129200076968240, "RAMPAGE 5",
    112342491908786, "RAMPAGE 6",
    74430100028293,  "L",
    95136975995298,  "JumpStyle",
    81913798511136, "GetRiddy",
    95127716920692,  "Orange Juice",
    113042652554029, "Death",
    87282442358351,  "XD DANCE",
    85747723394567,  "Xaviersobased",
    82501710348206,  "BALENCI",
    87923249128716, "BALENCI 2",
    90018336892195, "Nervy",
    82037604042515, "Hood",
    77495170519075, "Fancy",
    129444129354806, "DOG XDD"
    104415085160740, "Lean",
    74856973485900, "Lean 2",
    120299714490840, "Yes",
    119822440796584, "No"
}

local SkyboxData = {
    SunSkybox             = { Bk="rbxassetid://541743453", Dn="rbxassetid://541743443", Ft="rbxassetid://541743446", Lf="rbxassetid://541743436", Rt="rbxassetid://541743435", Up="rbxassetid://541743441" },
    MoonSkybox            = { Bk="rbxassetid://4498828382", Dn="rbxassetid://4498828812", Ft="rbxassetid://4498829917", Lf="rbxassetid://4498830911", Rt="rbxassetid://4498830417", Up="rbxassetid://4498831746" },
    NightSkybox           = { Bk="rbxassetid://48020371", Dn="rbxassetid://48020144", Ft="rbxassetid://48020234", Lf="rbxassetid://48020211", Rt="rbxassetid://48020254", Up="rbxassetid://48020383" },
    SnowyPlainsSkybox     = { Bk="rbxassetid://155657655", Dn="rbxassetid://155674246", Ft="rbxassetid://155657609", Lf="rbxassetid://155657671", Rt="rbxassetid://155657619", Up="rbxassetid://155674931" },
    PurpleDaySkybox       = { Bk="rbxassetid://296908715", Dn="rbxassetid://296908724", Ft="rbxassetid://296908740", Lf="rbxassetid://296908755", Rt="rbxassetid://296908764", Up="rbxassetid://296908769" },
    AnimeIslandSkybox     = { Bk="rbxassetid://14753804949", Dn="rbxassetid://14753795573", Ft="rbxassetid://14753807625", Lf="rbxassetid://14753797417", Rt="rbxassetid://14753799966", Up="rbxassetid://14753810287" },
    CloudySkybox          = { Bk="rbxassetid://225469345", Dn="rbxassetid://225469349", Ft="rbxassetid://225469359", Lf="rbxassetid://225469364", Rt="rbxassetid://225469372", Up="rbxassetid://225469380" },
    YellowDaySkybox       = { Bk="rbxassetid://2651432901", Dn="rbxassetid://2651434974", Ft="rbxassetid://2651435990", Lf="rbxassetid://2651436494", Rt="rbxassetid://2651436979", Up="rbxassetid://2651437350" },
    MountainsSkybox       = { Bk="rbxassetid://324014980", Dn="rbxassetid://324015477", Ft="rbxassetid://324014995", Lf="rbxassetid://324014679", Rt="rbxassetid://324015013", Up="rbxassetid://324015409" },
    LargeForestSkybox     = { Bk="rbxassetid://17428978603", Dn="rbxassetid://17428977445", Ft="rbxassetid://17428977114", Lf="rbxassetid://17428978399", Rt="rbxassetid://17428976828", Up="rbxassetid://17428976669" },
    CrimsonSkybox         = { Bk="rbxassetid://15832429892", Dn="rbxassetid://15832430998", Ft="rbxassetid://15832430210", Lf="rbxassetid://15832430671", Rt="rbxassetid://15832431198", Up="rbxassetid://15832429401" },
    GreenCloudySkybox     = { Bk="rbxassetid://921882045", Dn="rbxassetid://921881907", Ft="rbxassetid://921882121", Lf="rbxassetid://921881811", Rt="rbxassetid://921881989", Up="rbxassetid://921882259" },
    OrangeGradientSkybox  = { Bk="rbxassetid://6902754982", Dn="rbxassetid://6902795826", Ft="rbxassetid://6902754982", Lf="rbxassetid://6902754982", Rt="rbxassetid://6902754982", Up="rbxassetid://6902796078" },
    PurpleDayClearSkybox  = { Bk="rbxassetid://6847607535", Dn="rbxassetid://6847607977", Ft="rbxassetid://6847608302", Lf="rbxassetid://6847608608", Rt="rbxassetid://6847608986", Up="rbxassetid://6847609323" },
    MinecraftSkySkybox    = { Bk="rbxassetid://8735166756", Dn="rbxassetid://8735166707", Ft="rbxassetid://8735231668", Lf="rbxassetid://8735166755", Rt="rbxassetid://8735166751", Up="rbxassetid://8735166729" },
    WallsOfAutumnSkybox   = { Bk="rbxassetid://7123244709", Dn="rbxassetid://7123246497", Ft="rbxassetid://7123255895", Lf="rbxassetid://7123257992", Rt="rbxassetid://7123279103", Up="rbxassetid://7123281828" },
    ColdWinternessSkybox  = { Bk="rbxassetid://7123754562", Dn="rbxassetid://7123756028", Ft="rbxassetid://7123757422", Lf="rbxassetid://7123758897", Rt="rbxassetid://7123760563", Up="rbxassetid://7123762364" },
    UnderwaterSkybox      = { Bk="rbxassetid://227635868", Dn="rbxassetid://227635921", Ft="rbxassetid://227635954", Lf="rbxassetid://227635974", Rt="rbxassetid://227635990", Up="rbxassetid://227636031" },
    PoisonSkybox          = { Bk="rbxassetid://1370716695", Dn="rbxassetid://1370716766", Ft="rbxassetid://1370716833", Lf="rbxassetid://1370716898", Rt="rbxassetid://1370716955", Up="rbxassetid://1370717024" },
    PumpkinHillSkybox     = { Bk="rbxassetid://11202510597", Dn="rbxassetid://11202510255", Ft="rbxassetid://11202509993", Lf="rbxassetid://11202510806", Rt="rbxassetid://11202511066", Up="rbxassetid://11202509704" },
    SpongebobSkybox       = { Bk="rbxassetid://10287764626", Dn="rbxassetid://10287766382", Ft="rbxassetid://10287764626", Lf="rbxassetid://10287763421", Rt="rbxassetid://10287764626", Up="rbxassetid://10287767597" },
    ForestSkybox          = { Bk="rbxassetid://70945545", Dn="rbxassetid://70945449", Ft="rbxassetid://70945487", Lf="rbxassetid://70945523", Rt="rbxassetid://70945508", Up="rbxassetid://70945531" },
    YellowGradientSkybox  = { Bk="rbxassetid://159005370", Dn="rbxassetid://858422412", Ft="rbxassetid://159005370", Lf="rbxassetid://159005370", Rt="rbxassetid://159005370", Up="rbxassetid://159006363" },
    ClassicSkySkybox      = { Bk="rbxassetid://672345740", Dn="rbxassetid://672345828", Ft="rbxassetid://672345879", Lf="rbxassetid://672345927", Rt="rbxassetid://672346006", Up="rbxassetid://672346072" },
    SnowyMountainsSkybox  = { Bk="rbxassetid://368385273", Dn="rbxassetid://48015300", Ft="rbxassetid://368388290", Lf="rbxassetid://368390615", Rt="rbxassetid://368385190", Up="rbxassetid://48015387" },
    VibeNightSkybox       = { Bk="rbxassetid://5084575798", Dn="rbxassetid://5084575916", Ft="rbxassetid://5103949679", Lf="rbxassetid://5103948542", Rt="rbxassetid://5103948784", Up="rbxassetid://5084576400" },
    PinkGradientSkybox    = { Bk="rbxassetid://5371541816", Dn="rbxassetid://5371541154", Ft="rbxassetid://5371541816", Lf="rbxassetid://5371541816", Rt="rbxassetid://5371541816", Up="rbxassetid://5371540604" },
    AnimeMountainsSkybox  = { Bk="rbxassetid://12849370744", Dn="rbxassetid://12849378890", Ft="rbxassetid://12849390276", Lf="rbxassetid://12849405549", Rt="rbxassetid://12849398428", Up="rbxassetid://12849426002" },
    BlueAbyssSkybox       = { Bk="rbxassetid://16269815885", Dn="rbxassetid://16269839652", Ft="rbxassetid://16269798011", Lf="rbxassetid://16269813852", Rt="rbxassetid://16269814948", Up="rbxassetid://16269829700" },
    GreenNebulaSkybox     = { Bk="rbxassetid://47974894", Dn="rbxassetid://47974690", Ft="rbxassetid://47974821", Lf="rbxassetid://47974776", Rt="rbxassetid://47974859", Up="rbxassetid://47974909" },
    GreenSpaceSkybox      = { Bk="rbxassetid://159248188", Dn="rbxassetid://159248183", Ft="rbxassetid://159248187", Lf="rbxassetid://159248173", Rt="rbxassetid://159248192", Up="rbxassetid://159248176" },
    BlueSpaceSkybox       = { Bk="rbxassetid://1127563035", Dn="rbxassetid://1127563006", Ft="rbxassetid://1127563026", Lf="rbxassetid://1127563216", Rt="rbxassetid://1127563115", Up="rbxassetid://1127562999" },
    VibeMorningSkybox     = { Bk="rbxassetid://1417494030", Dn="rbxassetid://1417494146", Ft="rbxassetid://1417494253", Lf="rbxassetid://1417494402", Rt="rbxassetid://1417494499", Up="rbxassetid://1417494643" },
    GreenAuroraSkybox     = { Bk="rbxassetid://16563478983", Dn="rbxassetid://16563481302", Ft="rbxassetid://16563484084", Lf="rbxassetid://16563485362", Rt="rbxassetid://16563487078", Up="rbxassetid://16563489821" },
    PurpleFogSkybox       = { Bk="rbxassetid://17279854976", Dn="rbxassetid://17279856318", Ft="rbxassetid://17279858447", Lf="rbxassetid://17279860360", Rt="rbxassetid://17279862234", Up="rbxassetid://17279864507" },
    CartoonSkySkybox      = { Bk="rbxassetid://6778646360", Dn="rbxassetid://6778658683", Ft="rbxassetid://6778648039", Lf="rbxassetid://6778649136", Rt="rbxassetid://6778650519", Up="rbxassetid://6778658364" },
    EarthSpaceSkybox      = { Bk="rbxassetid://15753305495", Dn="rbxassetid://15753362674", Ft="rbxassetid://15753305823", Lf="rbxassetid://15753310707", Rt="rbxassetid://15753304774", Up="rbxassetid://15753304473" },
    AlienRedSkybox        = { Bk="rbxassetid://1012890", Dn="rbxassetid://1012891", Ft="rbxassetid://1012887", Lf="rbxassetid://1012889", Rt="rbxassetid://1012888", Up="rbxassetid://1014449" },
    FadeNightSkybox       = { Bk="rbxassetid://16888843486", Dn="rbxassetid://16888845693", Ft="rbxassetid://16888848245", Lf="rbxassetid://16888850949", Rt="rbxassetid://16888854243", Up="rbxassetid://16888857144" },
    RedNightSkybox        = { Bk="rbxassetid://401664839", Dn="rbxassetid://401664862", Ft="rbxassetid://401664960", Lf="rbxassetid://401664881", Rt="rbxassetid://401664901", Up="rbxassetid://401664936" },
    SpaceSkybox           = { Bk="rbxassetid://149397692", Dn="rbxassetid://149397686", Ft="rbxassetid://149397697", Lf="rbxassetid://149397684", Rt="rbxassetid://149397688", Up="rbxassetid://149397702" },
    OrangeFogSkybox       = { Bk="rbxassetid://458016711", Dn="rbxassetid://458016826", Ft="rbxassetid://458016532", Lf="rbxassetid://458016655", Rt="rbxassetid://458016782", Up="rbxassetid://458016792" },
    IslandSkybox          = { Bk="rbxassetid://319343577", Dn="rbxassetid://319343653", Ft="rbxassetid://319343666", Lf="rbxassetid://319343686", Rt="rbxassetid://319343631", Up="rbxassetid://319343614" },
    DesertSkybox          = { Bk="rbxassetid://161319957", Dn="rbxassetid://161319965", Ft="rbxassetid://161319970", Lf="rbxassetid://161319983", Rt="rbxassetid://161319989", Up="rbxassetid://161319996" },
    BlueGradientSkybox    = { Bk="rbxassetid://4628466090", Dn="rbxassetid://4628471901", Ft="rbxassetid://4628466090", Lf="rbxassetid://4628466090", Rt="rbxassetid://4628466090", Up="rbxassetid://4628472152" },
    SummerDaySkybox       = { Bk="rbxassetid://135483466", Dn="rbxassetid://135483484", Ft="rbxassetid://135483461", Lf="rbxassetid://135483495", Rt="rbxassetid://135483499", Up="rbxassetid://135483475" },
    PurpleSplashSkybox    = { Bk="rbxassetid://8539982183", Dn="rbxassetid://8539981943", Ft="rbxassetid://8539981721", Lf="rbxassetid://8539981424", Rt="rbxassetid://8539980766", Up="rbxassetid://8539981085" },
    SnowySkybox           = { Bk="rbxassetid://155657655", Dn="rbxassetid://155674246", Ft="rbxassetid://155657609", Lf="rbxassetid://155657671", Rt="rbxassetid://155657619", Up="rbxassetid://155674931" },
    SunsetSkybox          = { Bk="rbxassetid://150939022", Dn="rbxassetid://150939038", Ft="rbxassetid://150939047", Lf="rbxassetid://150939056", Rt="rbxassetid://150939063", Up="rbxassetid://150939082" },
    ClearDaySkybox        = { Bk="rbxassetid://591058823", Dn="rbxassetid://591059876", Ft="rbxassetid://591058104", Lf="rbxassetid://591057861", Rt="rbxassetid://591057625", Up="rbxassetid://591059642" },
    OblivionSkybox        = { Bk="rbxassetid://7123654189", Dn="rbxassetid://7123657455", Ft="rbxassetid://7123662047", Lf="rbxassetid://7123664533", Rt="rbxassetid://7123666598", Up="rbxassetid://7123668994" },
    PinkDaySkybox         = { Bk="rbxassetid://271042516", Dn="rbxassetid://271077243", Ft="rbxassetid://271042556", Lf="rbxassetid://271042310", Rt="rbxassetid://271042467", Up="rbxassetid://271077958" },
    MinecraftSkybox       = { Bk="rbxassetid://1876545003", Dn="rbxassetid://1876544331", Ft="rbxassetid://1876542941", Lf="rbxassetid://1876543392", Rt="rbxassetid://1876543764", Up="rbxassetid://1876544642" },
    StarryNightSkybox     = { Bk="rbxassetid://8291078911", Dn="rbxassetid://8291077403", Ft="rbxassetid://8291081613", Lf="rbxassetid://8291074004", Rt="rbxassetid://8291080353", Up="rbxassetid://8291075054" },
    PurpleNightSkybox     = { Bk="rbxassetid://5084575798", Dn="rbxassetid://5084575916", Ft="rbxassetid://5103949679", Lf="rbxassetid://5103948542", Rt="rbxassetid://5103948784", Up="rbxassetid://5084576400" },
}

local SkyboxOrder = {
    "SunSkybox","MoonSkybox","NightSkybox","SnowyPlainsSkybox","PurpleDaySkybox","AnimeIslandSkybox",
    "CloudySkybox","YellowDaySkybox","MountainsSkybox","LargeForestSkybox","CrimsonSkybox","GreenCloudySkybox",
    "OrangeGradientSkybox","PurpleDayClearSkybox","MinecraftSkySkybox","WallsOfAutumnSkybox","ColdWinternessSkybox",
    "UnderwaterSkybox","PoisonSkybox","PumpkinHillSkybox","SpongebobSkybox","ForestSkybox","YellowGradientSkybox",
    "ClassicSkySkybox","SnowyMountainsSkybox","VibeNightSkybox","PinkGradientSkybox","AnimeMountainsSkybox",
    "BlueAbyssSkybox","GreenNebulaSkybox","GreenSpaceSkybox","BlueSpaceSkybox","VibeMorningSkybox","GreenAuroraSkybox",
    "PurpleFogSkybox","CartoonSkySkybox","EarthSpaceSkybox","AlienRedSkybox","FadeNightSkybox","RedNightSkybox",
    "SpaceSkybox","OrangeFogSkybox","IslandSkybox","DesertSkybox","BlueGradientSkybox","SummerDaySkybox",
    "PurpleSplashSkybox","SnowySkybox","SunsetSkybox","ClearDaySkybox","OblivionSkybox","PinkDaySkybox",
    "MinecraftSkybox","StarryNightSkybox","PurpleNightSkybox"
}

local CurrentSky = nil
local Favorites = { emotions = {}, skyboxes = {} }

do
    local cfg = loadJSON("d3epcry_config.json", {})
    if type(cfg.favorites) == "table" then
        if type(cfg.favorites.emotions) == "table" then Favorites.emotions = cfg.favorites.emotions end
        if type(cfg.favorites.skyboxes) == "table" then Favorites.skyboxes = cfg.favorites.skyboxes end
    end
end

local function saveFavorites()
    local cfg = loadJSON("d3epcry_config.json", {})
    cfg.favorites = Favorites
    saveJSON("d3epcry_config.json", cfg)
end

local function isFav(list, name)
    return list[name] == true
end

local function toggleFav(list, name)
    list[name] = not list[name]
    if not list[name] then list[name] = nil end
    saveFavorites()
end

local function create(parent, className, name, properties)
    local obj = Instance.new(className)
    obj.Name = name
    for k, v in pairs(properties) do
        local ok, err = pcall(function() obj[k] = v end)
        if not ok then warn(("[GUI] %s.%s: %s"):format(obj:GetFullName(), k, tostring(err))) end
    end
    obj.Parent = parent
    return obj
end

local function Tween(inst, prop, value, time, style, dir)
    TweenService:Create(inst,
        TweenInfo.new(time or 0.25, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
        { [prop] = value }
    ):Play()
end

local function TweenProps(inst, props, time, style, dir)
    TweenService:Create(inst,
        TweenInfo.new(time or 0.25, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
        props
    ):Play()
end

local function corner(parent, r)
    return create(parent, "UICorner", "UICorner", { CornerRadius = UDim.new(0, r) })
end

local function stroke(parent, color, thickness, transparency)
    return create(parent, "UIStroke", "UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

local function padding(parent, p)
    return create(parent, "UIPadding", "UIPadding", {
        PaddingTop    = UDim.new(0, p),
        PaddingBottom = UDim.new(0, p),
        PaddingLeft   = UDim.new(0, p),
        PaddingRight  = UDim.new(0, p),
    })
end

local guiRoot = create(playerGui, "ScreenGui", "D3epCryHUB", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
guiRoot:SetAttribute("ThemeName", themeName)

local blur = create(guiRoot, "BlurEffect", "Blur", { Size = 10, Enabled = true })

local loader = create(guiRoot, "Frame", "Loader", {
    BackgroundColor3 = T.bgDark,
    BorderSizePixel = 0,
    Size = UDim2.fromScale(1, 1),
    ZIndex = 100,
})

local loaderLogo = create(loader, "ImageLabel", "Logo", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.38, 0),
    Size = UDim2.fromOffset(120, 120),
    Image = LOGO_ASSET_ID,
    ImageTransparency = 0,
    ScaleType = Enum.ScaleType.Fit,
})
stroke(loaderLogo, T.accent, 2, 0.6)
corner(loaderLogo, 20)

local loaderTitle = create(loader, "TextLabel", "Title", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.55, 0),
    Size = UDim2.new(0, 300, 0, 40),
    Font = Enum.Font.GothamBold,
    Text = HUB_NAME,
    TextColor3 = T.text,
    TextSize = 26,
    TextTransparency = 1,
})

local loaderBarBg = create(loader, "Frame", "BarBg", {
    BackgroundColor3 = T.bgLight,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.68, 0),
    Size = UDim2.fromOffset(260, 8),
    ZIndex = 101,
})
corner(loaderBarBg, 4)

local loaderBar = create(loaderBarBg, "Frame", "Bar", {
    BackgroundColor3 = T.accent,
    BorderSizePixel = 0,
    Size = UDim2.new(0, 0, 1, 0),
    ZIndex = 102,
})
corner(loaderBar, 4)

local loaderStatus = create(loader, "TextLabel", "Status", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.73, 0),
    Size = UDim2.new(0, 300, 0, 20),
    Font = Enum.Font.Gotham,
    Text = "Loading…",
    TextColor3 = T.textDim,
    TextSize = 12,
    TextTransparency = 1,
})

local rootFrame = create(guiRoot, "Frame", "RootFrame", {
    BackgroundColor3 = T.bg,
    BackgroundTransparency = T.glass and 0.55 or 0.05,
    BorderSizePixel = 0,
    Position = UDim2.new(0.5, -WINDOW_SIZE.X.Offset / 2, 0.5, -WINDOW_SIZE.Y.Offset / 2),
    Size = WINDOW_SIZE,
    ClipsDescendants = true,
    Visible = false,
})
corner(rootFrame, 12)
create(rootFrame, "UISizeConstraint", "SizeConstraint", {
    MinSize = WINDOW_MIN,
    MaxSize = Vector2.new(1000, 1000),
})
local rootStroke = stroke(rootFrame, T.border, 1, T.glass and 0.5 or 0.3)

local topBar = create(rootFrame, "Frame", "topbar", {
    BackgroundColor3 = T.bgLight,
    BackgroundTransparency = T.glass and 0.55 or 0.1,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, TOPBAR_HEIGHT),
    ZIndex = 2,
})
create(topBar, "UICorner", "TopCorner", {
    TopLeftRadius = UDim.new(0, 12),
    TopRightRadius = UDim.new(0, 12),
})
local topBarStroke = stroke(topBar, T.border, 1, T.glass and 0.7 or 0.5)

create(topBar, "ImageLabel", "HubLogo", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 10, 0.5, -12),
    Size = UDim2.fromOffset(24, 24),
    Image = LOGO_ASSET_ID,
    ScaleType = Enum.ScaleType.Fit,
})

local title = create(topBar, "TextLabel", "title", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 40, 0, 0),
    Size = UDim2.new(1, -170, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = HUB_NAME,
    TextColor3 = T.text,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
})

local closeButton = create(topBar, "TextButton", "close", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -8, 0.5, 0),
    Size = UDim2.new(0, 22, 0, 22),
    Text = "×",
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextColor3 = T.text,
    AutoButtonColor = false,
})
corner(closeButton, 6)

local themeBtn = create(topBar, "TextButton", "themeBtn", {
    BackgroundColor3 = T.bgDark,
    BackgroundTransparency = T.glass and 0.5 or 0.2,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -38, 0.5, 0),
    Size = UDim2.fromOffset(28, 22),
    Text = "◐",
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = T.text,
    AutoButtonColor = false,
})
corner(themeBtn, 6)
stroke(themeBtn, T.border, 1, 0.4)

local favBtnTop = create(topBar, "TextButton", "favBtnTop", {
    BackgroundColor3 = T.bgDark,
    BackgroundTransparency = T.glass and 0.5 or 0.2,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -70, 0.5, 0),
    Size = UDim2.fromOffset(28, 22),
    Text = "★",
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = Color3.fromRGB(255, 215, 80),
    AutoButtonColor = false,
    Visible = false,
})
corner(favBtnTop, 6)
stroke(favBtnTop, T.border, 1, 0.4)

local resetSkyTopBtn = create(topBar, "TextButton", "resetSkyTopBtn", {
    BackgroundColor3 = T.bgDark,
    BackgroundTransparency = T.glass and 0.5 or 0.2,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -102, 0.5, 0),
    Size = UDim2.fromOffset(28, 22),
    Text = "↺",
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = T.danger,
    AutoButtonColor = false,
    Visible = false,
})
corner(resetSkyTopBtn, 6)
stroke(resetSkyTopBtn, T.border, 1, 0.4)

local sidebar = create(rootFrame, "Frame", "Sidebar", {
    BackgroundColor3 = T.bgLight,
    BackgroundTransparency = T.glass and 0.6 or 0.2,
    BorderSizePixel = 0,
    Position = UDim2.new(0, 0, 0, TOPBAR_HEIGHT),
    Size = UDim2.new(0, SIDEBAR_WIDTH, 1, -TOPBAR_HEIGHT),
    ZIndex = 3,
})
local sidebarStroke = stroke(sidebar, T.border, 1, T.glass and 0.7 or 0.6)

create(sidebar, "UIListLayout", "LL", {
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 6),
})
padding(sidebar, 8)

local contentFrame = create(rootFrame, "Frame", "content", {
    BackgroundColor3 = T.bg,
    BackgroundTransparency = 0,
    Position = UDim2.new(0, SIDEBAR_WIDTH, 0, TOPBAR_HEIGHT),
    Size = UDim2.new(1, -SIDEBAR_WIDTH, 1, -TOPBAR_HEIGHT),
    ZIndex = 1,
})
create(contentFrame, "UICorner", "ContentCorner", {
    BottomRightRadius = UDim.new(0, 12),
})

local startPage = create(contentFrame, "Frame", "StartPage", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
})

local avatar = create(startPage, "ImageLabel", "Avatar", {
    BackgroundColor3 = T.bgLight,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 16),
    Size = UDim2.fromOffset(84, 84),
    Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150",
    ScaleType = Enum.ScaleType.Crop,
})
corner(avatar, 42)
stroke(avatar, T.accent, 2, 0.3)

local nickLabel = create(startPage, "TextLabel", "Nick", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 108),
    Size = UDim2.new(1, -20, 0, 24),
    Font = Enum.Font.GothamBold,
    Text = player.DisplayName or player.Name,
    TextColor3 = T.text,
    TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Center,
})

local userLabel = create(startPage, "TextLabel", "User", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 132),
    Size = UDim2.new(1, -20, 0, 16),
    Font = Enum.Font.Gotham,
    Text = "@" .. player.Name,
    TextColor3 = T.textDim,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Center,
})

local timeLabel = create(startPage, "TextLabel", "Time", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 152),
    Size = UDim2.new(1, -20, 0, 18),
    Font = Enum.Font.GothamMedium,
    Text = os.date("%H:%M:%S"),
    TextColor3 = T.accent,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Center,
})

local creditsLabel = create(startPage, "TextLabel", "Credits", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -12),
    Size = UDim2.new(1, -20, 0, 18),
    Font = Enum.Font.Gotham,
    Text = "Credits: Telegram: @D3epCry",
    TextColor3 = T.textDim,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Center,
})

task.spawn(function()
    while guiRoot.Parent do
        if timeLabel.Parent then timeLabel.Text = os.date("%H:%M:%S") end
        task.wait(1)
    end
end)

local function makePage(name)
    local p = create(contentFrame, "ScrollingFrame", name, {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = T.accent,
        ScrollBarImageTransparency = 0.3,
        ScrollingEnabled = true,
        ClipsDescendants = true,
        Visible = false,
    })
    padding(p, 10)
    create(p, "UIListLayout", "LL", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 6),
    })
    return p
end

local emotionsPage = makePage("EmotionsPage")
local favoritesEmotionsPage = makePage("FavoritesEmotionsPage")
local favoritesSkyPage = makePage("FavoritesSkyPage")
local skyPage = makePage("SkyboxPage")
local themesPage = makePage("ThemesPage")
local scriptsPage = makePage("ScriptsPage")
local miscPage = makePage("MiscPage")

local emotionsSearch = create(emotionsPage, "TextBox", "SearchBox", {
    BackgroundColor3 = T.bgDark,
    BackgroundTransparency = T.glass and 0.55 or 0.3,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 26),
    PlaceholderText = "Search emotions…",
    PlaceholderColor3 = T.accentDim,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = T.text,
    TextXAlignment = Enum.TextXAlignment.Center,
    ClearTextOnFocus = false,
    Text = "",
    LayoutOrder = -1,
})
corner(emotionsSearch, 6)
stroke(emotionsSearch, T.border, 1, 0.4)

local loggerPage = create(contentFrame, "Frame", "LoggerPage", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 0, 0, 0),
    Size = UDim2.new(1, 0, 1, 0),
    Visible = false,
})

local loggerHeader = create(loggerPage, "Frame", "LoggerHeader", {
    BackgroundColor3 = T.bgLight,
    BackgroundTransparency = T.glass and 0.55 or 0.2,
    BorderSizePixel = 0,
    Position = UDim2.new(0, 0, 0, 0),
    Size = UDim2.new(1, 0, 0, 30),
})
corner(loggerHeader, 8)
stroke(loggerHeader, T.border, 1, 0.4)

create(loggerHeader, "TextLabel", "Title", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 10, 0, 0),
    Size = UDim2.new(1, -80, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "ANIMATION LOGGER",
    TextColor3 = T.text,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
})

local clearBtn = create(loggerHeader, "TextButton", "ClearBtn", {
    BackgroundColor3 = T.bgDark,
    BackgroundTransparency = T.glass and 0.5 or 0.2,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -6, 0.5, 0),
    Size = UDim2.fromOffset(50, 20),
    Text = "CLEAR",
    Font = Enum.Font.GothamBold,
    TextSize = 9,
    TextColor3 = T.danger,
    AutoButtonColor = false,
})
corner(clearBtn, 6)
stroke(clearBtn, T.danger, 1, 0.5)

local loggerList = create(loggerPage, "ScrollingFrame", "LoggerList", {
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Position = UDim2.new(0, 0, 0, 36),
    Size = UDim2.new(1, 0, 1, -36),
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = T.accent,
    ScrollBarImageTransparency = 0.3,
    ScrollingEnabled = true,
    ClipsDescendants = true,
})
padding(loggerList, 6)
create(loggerList, "UIListLayout", "LL", {
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 4),
})

local AnimationClipProvider = game:GetService("AnimationClipProvider")
local seenIds = {}
local MAX_LOG_ENTRIES = 50

local function FetchAnimationName(assetId)
    local ok, clip = pcall(function()
        return AnimationClipProvider:GetAnimationClipAsync("rbxassetid://" .. assetId)
    end)
    if ok and clip and clip.Name and clip.Name ~= "" then return clip.Name end
    return "Unknown"
end

local function AddLogEntry(assetId, name)
    local entry = create(loggerList, "TextButton", "Entry", {
        BackgroundColor3 = T.bgLight,
        BackgroundTransparency = T.glass and 0.55 or 0.2,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 26),
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = #loggerList:GetChildren(),
    })
    corner(entry, 6)
    stroke(entry, T.border, 1, 0.5)
    create(entry, "UIListLayout", "LL", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })
    padding(entry, 6)
    create(entry, "TextLabel", "Name", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.45, 0, 1, 0),
        Text = name,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextColor3 = T.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = 1,
    })
    create(entry, "TextLabel", "Id", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.55, 0, 1, 0),
        Text = assetId,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextColor3 = T.text,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = 2,
    })
    entry.MouseEnter:Connect(function() Tween(entry, "BackgroundTransparency", 0, 0.15) end)
    entry.MouseLeave:Connect(function() Tween(entry, "BackgroundTransparency", 0.2, 0.15) end)
    entry.MouseButton1Click:Connect(function()
        pcall(function() setclipboard(assetId) end)
        local idLabel = entry:FindFirstChild("Id")
        if idLabel then
            idLabel.Text = "COPIED!"
            Tween(idLabel, "TextColor3", Color3.fromRGB(120, 255, 150), 0.15)
            task.delay(0.8, function()
                if idLabel.Parent then
                    idLabel.Text = assetId
                    Tween(idLabel, "TextColor3", T.text, 0.15)
                end
            end)
        end
    end)
end

local function hookCharacter(char)
    local hum = char:WaitForChild("Humanoid")
    hum.AnimationPlayed:Connect(function(animTrack)
        local id = animTrack.Animation and animTrack.Animation.AnimationId or ""
        if id == "" then return end
        local assetId = id:match("rbxassetid://(%d+)") or id
        if seenIds[assetId] then return end
        seenIds[assetId] = true
        task.spawn(function()
            local name = FetchAnimationName(assetId)
            AddLogEntry(assetId, name)
            local entries = {}
            for _, c in ipairs(loggerList:GetChildren()) do
                if c:IsA("TextButton") then entries[#entries+1] = c end
            end
            if #entries > MAX_LOG_ENTRIES then entries[1]:Destroy() end
            loggerList.CanvasPosition = Vector2.new(0, loggerList.AbsoluteCanvasSize.Y)
        end)
    end)
end

if player.Character then hookCharacter(player.Character) end
player.CharacterAdded:Connect(hookCharacter)

clearBtn.MouseButton1Click:Connect(function()
    for _, c in ipairs(loggerList:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    seenIds = {}
end)

local Anim = Instance.new("Animation", script)
local Track
local PlayingId = 0

local function MassUnToggle(current)
    for _, row in emotionsPage:GetChildren() do
        if row:IsA("Frame") then
            local b = row:FindFirstChild("AnimButton")
            if b and b:IsA("TextButton") and b ~= current then
                Tween(row, "BackgroundTransparency", 1, 0.25)
                Tween(b, "TextColor3", T.accent, 0.25)
                b:SetAttribute("Toggled", false)
                local st = row:FindFirstChild("UIStroke")
                if st then Tween(st, "Transparency", 1, 0.25) end
            end
        end
    end
end

local function PlayAnimation(ID, Speed)
    local Character = player.Character
    if not Character then return end
    Anim.AnimationId = ID
    Track = Character:WaitForChild("Humanoid"):LoadAnimation(Anim)
    Track:Play()
    Track.Looped = true
    Track:AdjustSpeed(tonumber(Speed) or 1)
    Track.Priority = Enum.AnimationPriority.Action
end

local RebuildFavorites

local function CreateAnimRow(parent, name, id, order, showFav)
    local row = create(parent, "Frame", "Row_" .. name, {
        BackgroundColor3 = T.bgLight,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 30),
        LayoutOrder = order,
    })
    corner(row, 8)
    local rowStroke = stroke(row, T.border, 1, 1)

    create(row, "UIListLayout", "LL", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })
    padding(row, 8)

    local fav = nil
    if showFav then
        fav = create(row, "TextButton", "FavBtn", {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 18, 0, 18),
            Text = isFav(Favorites.emotions, name) and "★" or "☆",
            Font = Enum.Font.GothamBold,
            TextSize = 16,
            TextColor3 = isFav(Favorites.emotions, name) and Color3.fromRGB(255, 215, 80) or T.accentDim,
            AutoButtonColor = false,
            LayoutOrder = 0,
        })
    end

    local btn = create(row, "TextButton", "AnimButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, showFav and -110 or -90, 1, 0),
        Text = name,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = T.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        AutoButtonColor = false,
        LayoutOrder = 1,
    })

    local speed = create(row, "TextBox", "AnimSpeed", {
        BackgroundColor3 = T.bgDark,
        BackgroundTransparency = T.glass and 0.55 or 0.3,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 64, 1, -6),
        Text = "",
        PlaceholderText = "x1",
        PlaceholderColor3 = T.accentDim,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = T.text,
        TextXAlignment = Enum.TextXAlignment.Center,
        LayoutOrder = 2,
        ClearTextOnFocus = true,
    })
    corner(speed, 6)
    stroke(speed, T.border, 1, 0.4)

    if fav then
        fav.MouseButton1Click:Connect(function()
            toggleFav(Favorites.emotions, name)
            local on = isFav(Favorites.emotions, name)
            fav.Text = on and "★" or "☆"
            Tween(fav, "TextColor3", on and Color3.fromRGB(255, 215, 80) or T.accentDim, 0.15)
            if type(RebuildFavorites) == "function" then RebuildFavorites() end
        end)
    end

    btn.MouseEnter:Connect(function()
        if not btn:GetAttribute("Toggled") then
            Tween(row, "BackgroundTransparency", 0.6, 0.15)
            Tween(btn, "TextColor3", T.text, 0.15)
            Tween(rowStroke, "Transparency", 0.5, 0.15)
        end
    end)
    btn.MouseLeave:Connect(function()
        if not btn:GetAttribute("Toggled") then
            Tween(row, "BackgroundTransparency", 1, 0.15)
            Tween(btn, "TextColor3", T.accent, 0.15)
            Tween(rowStroke, "Transparency", 1, 0.15)
        end
    end)
    btn.MouseButton1Click:Connect(function()
        local toggled = not btn:GetAttribute("Toggled")
        btn:SetAttribute("Toggled", toggled)
        if Track then Track:Stop() end
        if toggled then
            MassUnToggle(btn)
            Tween(row, "BackgroundTransparency", 0, 0.25)
            Tween(btn, "TextColor3", T.text, 0.25)
            Tween(rowStroke, "Transparency", 0, 0.25)
            PlayingId = id
            PlayAnimation(id, tonumber(speed.Text) or 1)
        else
            Tween(row, "BackgroundTransparency", 1, 0.25)
            Tween(btn, "TextColor3", T.accent, 0.25)
            Tween(rowStroke, "Transparency", 1, 0.25)
            PlayingId = 0
        end
    end)
    speed.FocusLost:Connect(function()
        if not (PlayingId == id or PlayingId == 0) then return end
        if Track then Track:AdjustSpeed(tonumber(speed.Text) or 1) end
    end)

    row:SetAttribute("SearchText", string.lower(name))
    return row, btn, fav
end

do
    local counter = 0
    for i = 1, #AnimButtons / 2 do
        local id   = AnimButtons[counter + 1]
        local name = AnimButtons[counter + 2]
        CreateAnimRow(emotionsPage, name, "rbxassetid://" .. id, i, true)
        counter += 2
    end
end

emotionsSearch:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(emotionsSearch.Text)
    for _, child in ipairs(emotionsPage:GetChildren()) do
        if child:IsA("Frame") then
            local s = child:GetAttribute("SearchText") or ""
            child.Visible = (q == "" or string.find(s, q, 1, true) ~= nil)
        end
    end
end)

local function ApplySkybox(name)
    local data = SkyboxData[name]
    if not data then return end
    if CurrentSky and CurrentSky.Parent then CurrentSky:Destroy() end

    local sky = Instance.new("Sky")
    sky.Name = name
    sky.SkyboxBk = data.Bk
    sky.SkyboxDn = data.Dn
    sky.SkyboxFt = data.Ft
    sky.SkyboxLf = data.Lf
    sky.SkyboxRt = data.Rt
    sky.SkyboxUp = data.Up
    sky.SunTextureId = "rbxasset://sky/sun.jpg"
    sky.MoonTextureId = "rbxasset://sky/moon.jpg"
    sky.StarCount = 3000
    sky.CelestialBodiesShown = true
    sky.Parent = Lighting

    CurrentSky = sky

    local atm = Lighting:FindFirstChildOfClass("Atmosphere")
    if not atm then
        atm = Instance.new("Atmosphere")
        atm.Parent = Lighting
    end
    atm.Density = 0.3
    atm.Offset = 0.25
    atm.Color = Color3.fromRGB(199, 199, 199)
    atm.Decay = Color3.fromRGB(106, 112, 125)
    atm.Glare = 0
    atm.Haze = 0

    Lighting.Ambient = Color3.fromRGB(70, 70, 70)
    Lighting.FogColor = Color3.fromRGB(191, 191, 191)
end

local function ResetSkybox()
    if CurrentSky and CurrentSky.Parent then
        CurrentSky:Destroy()
        CurrentSky = nil
    end
    local existing = Lighting:FindFirstChildOfClass("Sky")
    if existing then existing:Destroy() end
end

local function CreateSkyRow(parent, name, order, showFav)
    local row = create(parent, "Frame", "SkyRow_" .. name, {
        BackgroundColor3 = T.bgLight,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 30),
        LayoutOrder = order,
    })
    corner(row, 8)
    local rowStroke = stroke(row, T.border, 1, 0.5)
    padding(row, 8)

    create(row, "UIListLayout", "LL", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })

    local fav = nil
    if showFav then
        fav = create(row, "TextButton", "FavBtn", {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 18, 0, 18),
            Text = isFav(Favorites.skyboxes, name) and "★" or "☆",
            Font = Enum.Font.GothamBold,
            TextSize = 16,
            TextColor3 = isFav(Favorites.skyboxes, name) and Color3.fromRGB(255, 215, 80) or T.accentDim,
            AutoButtonColor = false,
            LayoutOrder = 0,
        })
    end

    local lbl = create(row, "TextButton", "Label", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, showFav and -30 or -10, 1, 0),
        Text = name,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = T.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        AutoButtonColor = false,
        LayoutOrder = 1,
    })

    if fav then
        fav.MouseButton1Click:Connect(function()
            toggleFav(Favorites.skyboxes, name)
            local on = isFav(Favorites.skyboxes, name)
            fav.Text = on and "★" or "☆"
            Tween(fav, "TextColor3", on and Color3.fromRGB(255, 215, 80) or T.accentDim, 0.15)
            if type(RebuildFavorites) == "function" then RebuildFavorites() end
        end)
    end
    lbl.MouseButton1Click:Connect(function()
        ApplySkybox(name)
    end)
    lbl.MouseEnter:Connect(function()
        Tween(row, "BackgroundTransparency", 0, 0.15)
        Tween(lbl, "TextColor3", T.text, 0.15)
    end)
    lbl.MouseLeave:Connect(function()
        Tween(row, "BackgroundTransparency", 0.15, 0.15)
        Tween(lbl, "TextColor3", T.accent, 0.15)
    end)
    row:SetAttribute("SearchText", string.lower(name))
    return row, lbl, fav
end

for i, name in ipairs(SkyboxOrder) do
    CreateSkyRow(skyPage, name, i, true)
end

local resetSkyBtn = create(skyPage, "TextButton", "ResetSkyBtn", {
    BackgroundColor3 = Color3.fromRGB(60, 20, 20),
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 30),
    Text = "RESET SKYBOX",
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextColor3 = T.danger,
    AutoButtonColor = false,
    LayoutOrder = 999,
})
corner(resetSkyBtn, 8)
stroke(resetSkyBtn, T.danger, 1, 0.5)
resetSkyBtn.MouseButton1Click:Connect(ResetSkybox)

local function createSectionHeader(parent, text, order)
    return create(parent, "TextLabel", "Section_" .. text, {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 20),
        Text = text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = T.textDim,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = order,
    })
end

RebuildFavorites = function()
    for _, page in ipairs({favoritesEmotionsPage, favoritesSkyPage}) do
        for _, c in ipairs(page:GetChildren()) do
            if c:IsA("Frame") or c:IsA("TextButton") or c:IsA("TextLabel") then
                c:Destroy()
            end
        end
    end

    local orderE = 1
    for i = 1, #AnimButtons / 2 do
        local id   = AnimButtons[(i - 1) * 2 + 1]
        local name = AnimButtons[(i - 1) * 2 + 2]
        if isFav(Favorites.emotions, name) then
            CreateAnimRow(favoritesEmotionsPage, name, "rbxassetid://" .. id, orderE, false)
            orderE += 1
        end
    end
    if orderE == 1 then
        createSectionHeader(favoritesEmotionsPage, "No favorite emotions", 1)
    end

    local orderS = 1
    for _, name in ipairs(SkyboxOrder) do
        if isFav(Favorites.skyboxes, name) then
            CreateSkyRow(favoritesSkyPage, name, orderS, false)
            orderS += 1
        end
    end
    if orderS == 1 then
        createSectionHeader(favoritesSkyPage, "No favorite skyboxes", 1)
    end
end

RebuildFavorites()

local function sidebarButton(text, order, callback)
    local b = create(sidebar, "TextButton", "SideBtn_" .. text, {
        BackgroundColor3 = T.bgDark,
        BackgroundTransparency = T.glass and 0.55 or 0.3,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 34),
        Text = text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = T.text,
        AutoButtonColor = false,
        LayoutOrder = order,
    })
    corner(b, 8)
    local s = stroke(b, T.border, 1, 0.5)

    b.MouseEnter:Connect(function()
        Tween(b, "BackgroundTransparency", 0, 0.15)
        Tween(b, "TextColor3", T.accent, 0.15)
        Tween(s, "Color", T.accent, 0.15)
    end)
    b.MouseLeave:Connect(function()
        Tween(b, "BackgroundTransparency", 0.3, 0.15)
        Tween(b, "TextColor3", T.text, 0.15)
        Tween(s, "Color", T.border, 0.15)
    end)
    b.MouseButton1Click:Connect(callback)
    return b
end

local currentPage = startPage

local function ShowPage(page)
    if page == currentPage then return end
    local pages = {startPage, emotionsPage, loggerPage, themesPage, skyPage, favoritesEmotionsPage, favoritesSkyPage, scriptsPage, miscPage}
    for _, p in ipairs(pages) do
        if p ~= page then p.Visible = false end
    end
    page.Visible = true
    page.Position = UDim2.new(0, 30, 0, 0)
    Tween(page, "Position", UDim2.new(0, 0, 0, 0), 0.2)

    currentPage = page

    favBtnTop.Visible = (page == emotionsPage or page == skyPage)
    resetSkyTopBtn.Visible = (page == skyPage)
end

sidebarButton("HOME", 1, function() ShowPage(startPage) end)
sidebarButton("EMOTIONS", 2, function() ShowPage(emotionsPage) end)
sidebarButton("LOGGER", 3, function() ShowPage(loggerPage) end)
sidebarButton("SKYBOXES", 4, function() ShowPage(skyPage) end)
sidebarButton("SCRIPTS", 5, function() ShowPage(scriptsPage) end)
sidebarButton("MISC", 6, function() ShowPage(miscPage) end)

local applyTheme

local function makeThemeButton(tname, order)
    local t = THEMES[tname]
    local b = create(themesPage, "TextButton", "ThemeBtn_" .. tname, {
        BackgroundColor3 = t.bg,
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 44),
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = order,
    })
    corner(b, 10)
    local s = stroke(b, t.border, 1, 0.3)

    local preview = create(b, "Frame", "Preview", {
        BackgroundColor3 = t.bgLight,
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 10, 0.5, -14),
        Size = UDim2.fromOffset(48, 28),
    })
    corner(preview, 6)
    stroke(preview, t.accent, 1, 0.4)

    create(preview, "Frame", "AccentDot", {
        BackgroundColor3 = t.accent,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 6, 0.5, -4),
        Size = UDim2.fromOffset(8, 8),
    })
    corner(preview:FindFirstChild("AccentDot"), 4)

    create(b, "TextLabel", "Name", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 70, 0, 0),
        Size = UDim2.new(1, -80, 0.6, 0),
        Text = tname,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = t.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    })
    create(b, "TextLabel", "Desc", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 70, 0.55, 0),
        Size = UDim2.new(1, -80, 0.45, 0),
        Text = t.glass and "Glass · translucent" or "Solid theme",
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextColor3 = t.textDim,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    })

    b.MouseEnter:Connect(function()
        Tween(b, "BackgroundTransparency", 0, 0.15)
        Tween(s, "Color", t.accent, 0.15)
    end)
    b.MouseLeave:Connect(function()
        Tween(b, "BackgroundTransparency", 0.05, 0.15)
        Tween(s, "Color", t.border, 0.15)
    end)
    b.MouseButton1Click:Connect(function()
        applyTheme(tname)
    end)
    return b
end

applyTheme = function(tname)
    T = THEMES[tname]
    themeName = tname
    local cfg = loadJSON("d3epcry_config.json", {})
    cfg.theme = tname
    saveJSON("d3epcry_config.json", cfg)
    guiRoot:SetAttribute("ThemeName", tname)

    rootFrame.BackgroundColor3 = T.bg
    rootFrame.BackgroundTransparency = T.glass and 0.55 or 0.05
    rootStroke.Color = T.border
    rootStroke.Transparency = T.glass and 0.5 or 0.3

    contentFrame.BackgroundColor3 = T.bg
    contentFrame.BackgroundTransparency = 0

    topBar.BackgroundColor3 = T.bgLight
    topBar.BackgroundTransparency = T.glass and 0.55 or 0.1
    topBarStroke.Color = T.border
    topBarStroke.Transparency = T.glass and 0.7 or 0.5

    title.TextColor3 = T.text
    closeButton.TextColor3 = T.text
    themeBtn.BackgroundColor3 = T.bgDark
    themeBtn.BackgroundTransparency = T.glass and 0.5 or 0.2
    themeBtn.TextColor3 = T.text

    favBtnTop.BackgroundColor3 = T.bgDark
    favBtnTop.BackgroundTransparency = T.glass and 0.5 or 0.2

    resetSkyTopBtn.BackgroundColor3 = T.bgDark
    resetSkyTopBtn.BackgroundTransparency = T.glass and 0.5 or 0.2

    sidebar.BackgroundColor3 = T.bgLight
    sidebar.BackgroundTransparency = T.glass and 0.6 or 0.2
    sidebarStroke.Color = T.border
    sidebarStroke.Transparency = T.glass and 0.7 or 0.6

    avatar.BackgroundColor3 = T.bgLight
    nickLabel.TextColor3 = T.text
    userLabel.TextColor3 = T.textDim
    timeLabel.TextColor3 = T.accent
    creditsLabel.TextColor3 = T.textDim

    loggerHeader.BackgroundColor3 = T.bgLight
    loggerHeader.BackgroundTransparency = T.glass and 0.55 or 0.2
    clearBtn.BackgroundColor3 = T.bgDark
    clearBtn.BackgroundTransparency = T.glass and 0.5 or 0.2
    clearBtn.TextColor3 = T.danger

    emotionsPage.ScrollBarImageColor3 = T.accent
    loggerList.ScrollBarImageColor3 = T.accent
    themesPage.ScrollBarImageColor3 = T.accent
    skyPage.ScrollBarImageColor3 = T.accent
    favoritesEmotionsPage.ScrollBarImageColor3 = T.accent
    favoritesSkyPage.ScrollBarImageColor3 = T.accent
    scriptsPage.ScrollBarImageColor3 = T.accent
    miscPage.ScrollBarImageColor3 = T.accent

    for _, child in ipairs(sidebar:GetChildren()) do
        if child:IsA("TextButton") then
            child.BackgroundColor3 = T.bgDark
            child.BackgroundTransparency = T.glass and 0.55 or 0.3
            child.TextColor3 = T.text
            local s = child:FindFirstChild("UIStroke")
            if s then s.Color = T.border end
        end
    end

    for _, page in ipairs({emotionsPage, skyPage, favoritesEmotionsPage, favoritesSkyPage}) do
        for _, child in ipairs(page:GetChildren()) do
            if child:IsA("Frame") then
                child.BackgroundColor3 = T.bgLight
                local btn = child:FindFirstChild("AnimButton") or child:FindFirstChild("Label")
                if btn and btn:IsA("TextButton") and not btn:GetAttribute("Toggled") then
                    btn.TextColor3 = T.accent
                elseif btn and btn:IsA("TextLabel") then
                    btn.TextColor3 = T.accent
                end
                local speed = child:FindFirstChild("AnimSpeed")
                if speed then
                    speed.BackgroundColor3 = T.bgDark
                    speed.BackgroundTransparency = T.glass and 0.55 or 0.3
                    speed.TextColor3 = T.text
                    local s = speed:FindFirstChild("UIStroke")
                    if s then s.Color = T.border end
                end
                local fav = child:FindFirstChild("FavBtn")
                if fav then
                    local name = (child.Name:gsub("Row_", ""):gsub("SkyRow_", ""))
                    local on = isFav(Favorites.emotions, name) or isFav(Favorites.skyboxes, name)
                    fav.TextColor3 = on and Color3.fromRGB(255, 215, 80) or T.accentDim
                end
                local s2 = child:FindFirstChild("UIStroke")
                if s2 then s2.Color = T.border end
            elseif child:IsA("TextButton") and child.Name == "ResetSkyBtn" then
                child.TextColor3 = T.danger
            elseif child:IsA("TextLabel") then
                child.TextColor3 = T.textDim
            end
        end
    end

    for _, child in ipairs(loggerList:GetChildren()) do
        if child:IsA("TextButton") then
            child.BackgroundColor3 = T.bgLight
            child.BackgroundTransparency = T.glass and 0.55 or 0.2
            local nameL = child:FindFirstChild("Name")
            local idL = child:FindFirstChild("Id")
            if nameL then nameL.TextColor3 = T.accent end
            if idL then idL.TextColor3 = T.text end
        end
    end

    for _, child in ipairs(themesPage:GetChildren()) do
        if child:IsA("TextButton") then
            local tname2 = child.Name:gsub("ThemeBtn_", "")
            local t = THEMES[tname2]
            if t then
                child.BackgroundColor3 = t.bg
                local preview = child:FindFirstChild("Preview")
                if preview then
                    preview.BackgroundColor3 = t.bgLight
                    local dot = preview:FindFirstChild("AccentDot")
                    if dot then dot.BackgroundColor3 = t.accent end
                end
                local nameL = child:FindFirstChild("Name")
                local descL = child:FindFirstChild("Desc")
                if nameL then nameL.TextColor3 = t.text end
                if descL then descL.TextColor3 = t.textDim end
            end
        end
    end

    if emotionsSearch then
        emotionsSearch.BackgroundColor3 = T.bgDark
        emotionsSearch.BackgroundTransparency = T.glass and 0.55 or 0.3
        emotionsSearch.TextColor3 = T.text
        emotionsSearch.PlaceholderColor3 = T.accentDim
        local s = emotionsSearch:FindFirstChild("UIStroke")
        if s then s.Color = T.border end
    end

    if scriptsPage then
        for _, child in ipairs(scriptsPage:GetDescendants()) do
            if child:IsA("TextLabel") then
                if child.Name == "ParamTitle" then child.TextColor3 = T.text
                elseif child.Name == "ParamDesc" then child.TextColor3 = T.textDim
                end
            elseif child:IsA("TextButton") and child.Name == "BindBtn" then
                child.TextColor3 = T.accent
                local s = child:FindFirstChild("UIStroke")
                if s then s.Color = T.border end
            elseif child:IsA("Frame") and child.Name == "ParamCard" then
                child.BackgroundColor3 = T.bgLight
                local s = child:FindFirstChild("UIStroke")
                if s then s.Color = T.border end
            end
        end
    end

    if miscPage then
        for _, child in ipairs(miscPage:GetDescendants()) do
            if child:IsA("Frame") and child.Name == "ParamCard" then
                child.BackgroundColor3 = T.bgLight
                local s = child:FindFirstChild("UIStroke")
                if s then s.Color = T.border end
            elseif child:IsA("TextButton") and child.Name == "BindBtn" then
                child.TextColor3 = T.accent
                local s = child:FindFirstChild("UIStroke")
                if s then s.Color = T.border end
            end
        end
    end

    blur.Enabled = T.glass
end

do
    local idx = 1
    for _, tname in ipairs(themeOrder) do
        makeThemeButton(tname, idx)
        idx += 1
    end
end

themeBtn.MouseEnter:Connect(function() Tween(themeBtn, "BackgroundTransparency", 0, 0.15) end)
themeBtn.MouseLeave:Connect(function()
    Tween(themeBtn, "BackgroundTransparency", T.glass and 0.5 or 0.2, 0.15)
end)
themeBtn.MouseButton1Click:Connect(function()
    ShowPage(themesPage)
end)

favBtnTop.MouseEnter:Connect(function() Tween(favBtnTop, "BackgroundTransparency", 0, 0.15) end)
favBtnTop.MouseLeave:Connect(function()
    Tween(favBtnTop, "BackgroundTransparency", T.glass and 0.5 or 0.2, 0.15)
end)
favBtnTop.MouseButton1Click:Connect(function()
    RebuildFavorites()
    if currentPage == emotionsPage then
        ShowPage(favoritesEmotionsPage)
    elseif currentPage == skyPage then
        ShowPage(favoritesSkyPage)
    end
end)

resetSkyTopBtn.MouseEnter:Connect(function() Tween(resetSkyTopBtn, "BackgroundTransparency", 0, 0.15) end)
resetSkyTopBtn.MouseLeave:Connect(function()
    Tween(resetSkyTopBtn, "BackgroundTransparency", T.glass and 0.5 or 0.2, 0.15)
end)
resetSkyTopBtn.MouseButton1Click:Connect(function()
    ResetSkybox()
end)

closeButton.MouseEnter:Connect(function() Tween(closeButton, "TextColor3", T.danger, 0.1) end)
closeButton.MouseLeave:Connect(function() Tween(closeButton, "TextColor3", T.text, 0.1) end)
closeButton.MouseButton1Click:Connect(function()
    TweenProps(rootFrame, { BackgroundTransparency = 1 }, 0.2)
    task.wait(0.25)
    guiRoot:Destroy()
    script:Destroy()
end)

local dragConnection
local dragStartMouse, dragStartPos

topBar.InputBegan:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
    dragStartMouse = UserInputService:GetMouseLocation()
    dragStartPos = rootFrame.Position

    if dragConnection then dragConnection:Disconnect() end
    dragConnection = UserInputService.InputChanged:Connect(function(move)
        if move.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            dragConnection:Disconnect()
            dragConnection = nil
            return
        end
        local cur = UserInputService:GetMouseLocation()
        local dx = cur.X - dragStartMouse.X
        local dy = cur.Y - dragStartMouse.Y
        rootFrame.Position = UDim2.new(
            dragStartPos.X.Scale, dragStartPos.X.Offset + dx,
            dragStartPos.Y.Scale, dragStartPos.Y.Offset + dy
        )
    end)
end)

local ScriptsState = {
    esp = { enabled = false, box = true, name = true, skeleton = false, glow = false, expanded = false, bind = nil },
    speed = { enabled = false, value = 16, max = 500, bind = nil },
    strafe = { enabled = false, bind = nil },
    fly = { enabled = false, value = 50, max = 200, bind = nil },
    noclip = { enabled = false, bind = nil },
    unlockmouse = { enabled = false, bind = nil },
    hidegui = { enabled = false, bind = nil },
}

local function keyToName(key)
    if key == nil then return "BIND" end
    if typeof(key) == "EnumItem" then
        local ok, name = pcall(function() return key.Name end)
        if ok and name then return name end
    end
    return tostring(key)
end

local function nameToKey(name)
    if not name or name == "" or name == "nil" then return nil end
    local ok, key = pcall(function() return Enum.KeyCode[name] end)
    if ok and key then return key end
    local ok2, uin = pcall(function() return Enum.UserInputType[name] end)
    if ok2 and uin then return uin end
    return nil
end

do
    local cfg = loadJSON("d3epcry_config.json", {})
    if type(cfg.scripts) == "table" then
        for k, saved in pairs(cfg.scripts) do
            if ScriptsState[k] and type(saved) == "table" then
                if saved.bind then
                    ScriptsState[k].bind = nameToKey(saved.bind)
                end
                if saved.value then ScriptsState[k].value = saved.value end
                if saved.enabled ~= nil then ScriptsState[k].enabled = saved.enabled end
                if saved.box ~= nil and k == "esp" then ScriptsState[k].box = saved.box end
                if saved.name ~= nil and k == "esp" then ScriptsState[k].name = saved.name end
                if saved.skeleton ~= nil and k == "esp" then ScriptsState[k].skeleton = saved.skeleton end
                if saved.glow ~= nil and k == "esp" then ScriptsState[k].glow = saved.glow end
            end
        end
    end
end

local function saveScripts()
    local cfg = loadJSON("d3epcry_config.json", {})
    local out = {}
    for k, st in pairs(ScriptsState) do
        out[k] = {
            enabled = st.enabled,
            value = st.value,
            bind = st.bind and keyToName(st.bind) or nil,
            box = st.box,
            name = st.name,
            skeleton = st.skeleton,
            glow = st.glow,
        }
    end
    cfg.scripts = out
    saveJSON("d3epcry_config.json", cfg)
end

local function makeParamCard(parent, title, desc, order)
    local card = create(parent, "Frame", "ParamCard", {
        BackgroundColor3 = T.bgLight,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 44),
        LayoutOrder = order,
    })
    corner(card, 8)
    stroke(card, T.border, 1, 0.5)

    create(card, "TextLabel", "ParamTitle", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 6),
        Size = UDim2.new(1, -120, 0, 14),
        Text = title,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = T.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    create(card, "TextLabel", "ParamDesc", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 22),
        Size = UDim2.new(1, -120, 0, 12),
        Text = desc,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextColor3 = T.textDim,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    local toggle = create(card, "TextButton", "Toggle", {
        BackgroundColor3 = T.bgDark,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(38, 20),
        Text = "OFF",
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = T.textDim,
        AutoButtonColor = false,
    })
    corner(toggle, 10)
    stroke(toggle, T.border, 1, 0.5)

    local bindBtn = create(card, "TextButton", "BindBtn", {
        BackgroundColor3 = T.bgDark,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -56, 0.5, 0),
        Size = UDim2.fromOffset(44, 20),
        Text = "BIND",
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = T.accent,
        AutoButtonColor = false,
    })
    corner(bindBtn, 6)
    stroke(bindBtn, T.border, 1, 0.5)

    return card, toggle, bindBtn
end

local function applyToggleVisual(toggle, on)
    toggle.Text = on and "ON" or "OFF"
    Tween(toggle, "BackgroundColor3", on and T.accent or T.bgDark, 0.15)
    toggle.TextColor3 = on and Color3.fromRGB(20, 20, 20) or T.textDim
end

local EspGui = Instance.new("ScreenGui")
EspGui.Name = "D3epEspGui"
EspGui.ResetOnSpawn = false
EspGui.IgnoreGuiInset = true
EspGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
EspGui.Parent = playerGui

local EspHolders = {}
local ESP_WHITE = Color3.fromRGB(255, 255, 255)

local function project(pos)
    local screen, onScreen = Camera:WorldToViewportPoint(pos)
    return screen, onScreen
end

local function ensureEspHolder(plr)
    if EspHolders[plr] then return EspHolders[plr] end
    local holder = create(EspGui, "Frame", "Holder_" .. plr.Name, {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 0, 0),
        Visible = false,
    })
    local box = create(holder, "Frame", "Box", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        Visible = false,
    })
    stroke(box, ESP_WHITE, 1.5, 0)
    local nameLbl = create(holder, "TextLabel", "NameLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 14),
        Position = UDim2.new(0.5, 0, 0, -16),
        AnchorPoint = Vector2.new(0.5, 0),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = ESP_WHITE,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        TextStrokeTransparency = 0.4,
        Text = plr.DisplayName,
        Visible = false,
    })
    local skelHolder = create(EspGui, "Frame", "Skeleton_" .. plr.Name, {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(0, 0),
        Position = UDim2.fromOffset(0, 0),
        Visible = false,
        ZIndex = 5,
    })
    local lines = {}
    for i = 1, 8 do
        local ln = create(skelHolder, "Frame", "SkelLine", {
            BackgroundColor3 = ESP_WHITE,
            BorderSizePixel = 0,
            BackgroundTransparency = 0.1,
            Size = UDim2.new(0, 0, 0, 2),
            Visible = false,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ZIndex = 5,
        })
        lines[i] = ln
    end
    local glow = Instance.new("Highlight")
    glow.Name = "Glow"
    glow.FillColor = ESP_WHITE
    glow.OutlineColor = ESP_WHITE
    glow.FillTransparency = 0.6
    glow.OutlineTransparency = 0.3
    glow.Enabled = false
    glow.Adornee = plr.Character
    glow.Parent = holder

    local hold = {
        holder = holder,
        box = box,
        name = nameLbl,
        skel = skelHolder,
        glow = glow,
        lines = lines,
    }
    EspHolders[plr] = hold
    return hold
end

local function removeEspHolder(plr)
    local h = EspHolders[plr]
    if h then
        if h.holder then h.holder:Destroy() end
        if h.skel then h.skel:Destroy() end
    end
    EspHolders[plr] = nil
end

local function setLine(line, p1, p2)
    local dx = p2.X - p1.X
    local dy = p2.Y - p1.Y
    local len = math.sqrt(dx * dx + dy * dy)
    if len < 2 then
        line.Visible = false
        return
    end
    local angle = math.deg(math.atan2(dy, dx))
    line.Visible = true
    line.Position = UDim2.fromOffset((p1.X + p2.X) / 2, (p1.Y + p2.Y) / 2)
    line.Size = UDim2.fromOffset(len, 2)
    line.Rotation = angle
end

local function drawSkeleton(h, char)
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then
        for _, ln in ipairs(h.lines) do ln.Visible = false end
        return
    end

    local function getPart(names)
        for _, n in ipairs(names) do
            local p = char:FindFirstChild(n)
            if p and p:IsA("BasePart") then return p end
        end
        return nil
    end

    local head = getPart({"Head"})
    local torso = getPart({"UpperTorso", "Torso"})
    local lArm = getPart({"LeftUpperArm", "Left Arm"})
    local rArm = getPart({"RightUpperArm", "Right Arm"})
    local lLeg = getPart({"LeftUpperLeg", "Left Leg"})
    local rLeg = getPart({"RightUpperLeg", "Right Leg"})

    local function sp(part)
        if not part then return nil end
        local pos, vis = project(part.Position)
        if not vis then return nil end
        return Vector2.new(pos.X, pos.Y)
    end

    local sHead = sp(head)
    local sTorso = sp(torso)
    local sLArm = sp(lArm)
    local sRArm = sp(rArm)
    local sLLeg = sp(lLeg)
    local sRLeg = sp(rLeg)

    local pairsList = {
        {sHead, sTorso},
        {sTorso, sLArm},
        {sTorso, sRArm},
        {sTorso, sLLeg},
        {sTorso, sRLeg},
    }

    h.skel.Visible = true
    h.skel.Position = UDim2.fromOffset(0, 0)
    h.skel.Size = UDim2.fromOffset(0, 0)

    for i, pair in ipairs(pairsList) do
        local ln = h.lines[i]
        local a, b = pair[1], pair[2]
        if a and b then
            setLine(ln, a, b)
        else
            ln.Visible = false
        end
    end
    for i = #pairsList + 1, #h.lines do
        h.lines[i].Visible = false
    end
end

local function updateEspForPlayer(plr)
    if plr == player then
        local h = EspHolders[plr]
        if h then removeEspHolder(plr) end
        return
    end
    local h = ensureEspHolder(plr)
    local char = plr.Character
    if not char or not ScriptsState.esp.enabled then
        h.holder.Visible = false
        h.skel.Visible = false
        h.glow.Enabled = false
        for _, ln in ipairs(h.lines) do ln.Visible = false end
        return
    end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then
        h.holder.Visible = false
        h.skel.Visible = false
        return
    end

    local headPos = root.Position
    local topPos = headPos + Vector3.new(0, 3, 0)
    local bottomPos = headPos - Vector3.new(0, 3, 0)
    local topScreen, topVis = Camera:WorldToViewportPoint(topPos)
    local botScreen, botVis = Camera:WorldToViewportPoint(bottomPos)

    if not topVis or not botVis then
        h.holder.Visible = false
        h.skel.Visible = false
        for _, ln in ipairs(h.lines) do ln.Visible = false end
        return
    end

    local height = math.abs(botScreen.Y - topScreen.Y)
    local width = height * 0.55
    local posX = topScreen.X - width / 2
    local posY = topScreen.Y

    h.holder.Visible = ScriptsState.esp.enabled
    h.holder.Position = UDim2.fromOffset(posX, posY)
    h.holder.Size = UDim2.fromOffset(width, height)

    h.box.Visible = ScriptsState.esp.box
    h.name.Visible = ScriptsState.esp.name
    h.name.Text = plr.DisplayName
    h.glow.Enabled = ScriptsState.esp.glow
    h.glow.Adornee = char

    if ScriptsState.esp.skeleton then
        drawSkeleton(h, char)
    else
        h.skel.Visible = false
        for _, ln in ipairs(h.lines) do ln.Visible = false end
    end
end

local espToggle, espArrow, espSub, espBoxT, espNameT, espSkelT, espGlowT
local espBind, espCard
local speedToggle, speedBind
local strafeToggle, strafeBind
local flyToggle, flyBind
local noclipToggle, noclipBind
local unlockToggle, unlockBind
local hideGuiToggle, hideGuiBind

local function buildEspSub()
    espSub = create(scriptsPage, "Frame", "EspSub", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = 2,
        Visible = false,
    })
    create(espSub, "UIListLayout", "LL", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
    })
    local function sub(title, order, callback)
        local b = create(espSub, "TextButton", "Sub_" .. title, {
            BackgroundColor3 = T.bgDark,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            Size = UDim2.new(1, -16, 0, 24),
            Text = "  " .. title .. "  : OFF",
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextColor3 = T.textDim,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutoButtonColor = false,
            LayoutOrder = order,
        })
        corner(b, 6)
        stroke(b, T.border, 1, 0.5)
        b.MouseButton1Click:Connect(function()
            callback(b)
        end)
        return b
    end

    espBoxT  = sub("Box", 1, function(b)
        ScriptsState.esp.box = not ScriptsState.esp.box
        b.Text = "  Box  : " .. (ScriptsState.esp.box and "ON" or "OFF")
        b.TextColor3 = ScriptsState.esp.box and T.accent or T.textDim
        saveScripts()
    end)
    espNameT = sub("Name", 2, function(b)
        ScriptsState.esp.name = not ScriptsState.esp.name
        b.Text = "  Name  : " .. (ScriptsState.esp.name and "ON" or "OFF")
        b.TextColor3 = ScriptsState.esp.name and T.accent or T.textDim
        saveScripts()
    end)
    espSkelT = sub("Skeleton", 3, function(b)
        ScriptsState.esp.skeleton = not ScriptsState.esp.skeleton
        b.Text = "  Skeleton  : " .. (ScriptsState.esp.skeleton and "ON" or "OFF")
        b.TextColor3 = ScriptsState.esp.skeleton and T.accent or T.textDim
        saveScripts()
    end)
    espGlowT = sub("Glow", 4, function(b)
        ScriptsState.esp.glow = not ScriptsState.esp.glow
        b.Text = "  Glow  : " .. (ScriptsState.esp.glow and "ON" or "OFF")
        b.TextColor3 = ScriptsState.esp.glow and T.accent or T.textDim
        saveScripts()
    end)
end

local function buildScriptsProper()
    local card1, toggle1, bind1 = makeParamCard(scriptsPage, "ESP", "Box, Name, Skeleton, Glow", 1)
    espCard, espToggle, espBind = card1, toggle1, bind1

    buildEspSub()
    espCard.ClipsDescendants = false
    espCard.Size = UDim2.new(1, 0, 0, 44)
    espSub.Parent = scriptsPage

    local arrow = create(espCard, "TextButton", "Arrow", {
        BackgroundColor3 = T.bgDark,
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -100, 0.5, 0),
        Size = UDim2.fromOffset(24, 24),
        Text = "▼",
        Font = Enum.Font.GothamBold,
        TextSize = 16,
        TextColor3 = T.accent,
        AutoButtonColor = false,
    })
    corner(arrow, 6)
    stroke(arrow, T.accent, 1, 0.4)
    espArrow = arrow

    espToggle.MouseButton1Click:Connect(function()
        ScriptsState.esp.enabled = not ScriptsState.esp.enabled
        applyToggleVisual(espToggle, ScriptsState.esp.enabled)
        saveScripts()
    end)

    arrow.MouseButton1Click:Connect(function()
        ScriptsState.esp.expanded = not ScriptsState.esp.expanded
        espSub.Visible = ScriptsState.esp.expanded
        arrow.Text = ScriptsState.esp.expanded and "▲" or "▼"
        if ScriptsState.esp.expanded then
            espCard.Size = UDim2.new(1, 0, 0, 44)
            espSub.Size = UDim2.new(1, 0, 0, 0)
            task.wait()
            local h = 0
            for _, c in ipairs(espSub:GetChildren()) do
                if c:IsA("GuiObject") then h += c.AbsoluteSize.Y + 4 end
            end
            espSub.Size = UDim2.new(1, 0, 0, h)
        else
            espSub.Size = UDim2.new(1, 0, 0, 0)
        end
    end)

    local speedCard, speedT, speedB = makeParamCard(scriptsPage, "SPEED", "Player walk speed", 3)
    speedCard.Size = UDim2.new(1, 0, 0, 70)
    speedToggle, speedBind = speedT, speedB

    local speedNum = create(speedCard, "TextLabel", "ParamDesc", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 44),
        Size = UDim2.new(0, 40, 0, 16),
        Text = tostring(math.floor(ScriptsState.speed.value)),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = T.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    local speedSlider = create(speedCard, "Frame", "Slider", {
        BackgroundColor3 = T.bgDark,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 54, 0, 50),
        Size = UDim2.new(1, -64, 0, 6),
    })
    corner(speedSlider, 3)
    local speedFill = create(speedSlider, "Frame", "Fill", {
        BackgroundColor3 = T.accent,
        BorderSizePixel = 0,
        Size = UDim2.new(ScriptsState.speed.value / 500, 0, 1, 0),
    })
    corner(speedFill, 3)

    local function setSpeed(v, silent)
        ScriptsState.speed.value = math.clamp(v, 16, 500)
        speedNum.Text = tostring(math.floor(ScriptsState.speed.value))
        speedFill.Size = UDim2.new(ScriptsState.speed.value / 500, 0, 1, 0)
        if not silent then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and ScriptsState.speed.enabled then
                hum.WalkSpeed = ScriptsState.speed.value
            end
            saveScripts()
        end
    end
    setSpeed(ScriptsState.speed.value, true)

    speedT.MouseButton1Click:Connect(function()
        ScriptsState.speed.enabled = not ScriptsState.speed.enabled
        applyToggleVisual(speedT, ScriptsState.speed.enabled)
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = ScriptsState.speed.enabled and ScriptsState.speed.value or 16
        end
        saveScripts()
    end)

    local draggingSpeed = false
    speedSlider.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingSpeed = true end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingSpeed = false end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if not draggingSpeed or i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        local m = UserInputService:GetMouseLocation()
        local abs = speedSlider.AbsolutePosition
        local size = speedSlider.AbsoluteSize
        local rel = math.clamp((m.X - abs.X) / size.X, 0, 1)
        setSpeed(rel * 500)
    end)

    local strafeCard, strafeT, strafeB = makeParamCard(scriptsPage, "STRAFE", "Instant direction change", 4)
    strafeToggle, strafeBind = strafeT, strafeB

    strafeT.MouseButton1Click:Connect(function()
        ScriptsState.strafe.enabled = not ScriptsState.strafe.enabled
        applyToggleVisual(strafeT, ScriptsState.strafe.enabled)
        saveScripts()
    end)

    local flyCard, flyT, flyB = makeParamCard(scriptsPage, "FLY", "Y = up, H = down", 5)
    flyCard.Size = UDim2.new(1, 0, 0, 70)
    flyToggle, flyBind = flyT, flyB

    local flyNum = create(flyCard, "TextLabel", "ParamDesc", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 44),
        Size = UDim2.new(0, 40, 0, 16),
        Text = tostring(math.floor(ScriptsState.fly.value)),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = T.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    local flySlider = create(flyCard, "Frame", "Slider", {
        BackgroundColor3 = T.bgDark,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 54, 0, 50),
        Size = UDim2.new(1, -64, 0, 6),
    })
    corner(flySlider, 3)
    local flyFill = create(flySlider, "Frame", "Fill", {
        BackgroundColor3 = T.accent,
        BorderSizePixel = 0,
        Size = UDim2.new(ScriptsState.fly.value / 200, 0, 1, 0),
    })
    corner(flyFill, 3)

    local function setFly(v, silent)
        ScriptsState.fly.value = math.clamp(v, 10, 200)
        flyNum.Text = tostring(math.floor(ScriptsState.fly.value))
        flyFill.Size = UDim2.new(ScriptsState.fly.value / 200, 0, 1, 0)
        if not silent then saveScripts() end
    end
    setFly(ScriptsState.fly.value, true)

    flyT.MouseButton1Click:Connect(function()
        ScriptsState.fly.enabled = not ScriptsState.fly.enabled
        applyToggleVisual(flyT, ScriptsState.fly.enabled)
        if ScriptsState.fly.enabled then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
                    t:Stop()
                end
            end
        end
        saveScripts()
    end)

    local draggingFly = false
    flySlider.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingFly = true end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingFly = false end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if not draggingFly or i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        local m = UserInputService:GetMouseLocation()
        local abs = flySlider.AbsolutePosition
        local size = flySlider.AbsoluteSize
        local rel = math.clamp((m.X - abs.X) / size.X, 0, 1)
        setFly(rel * 200)
    end)

    local noclipCard, noclipT, noclipB = makeParamCard(scriptsPage, "NOCLIP", "Walk through walls", 6)
    noclipToggle, noclipBind = noclipT, noclipB

    noclipT.MouseButton1Click:Connect(function()
        ScriptsState.noclip.enabled = not ScriptsState.noclip.enabled
        applyToggleVisual(noclipT, ScriptsState.noclip.enabled)
        saveScripts()
    end)

    applyToggleVisual(espToggle, ScriptsState.esp.enabled)
    applyToggleVisual(speedToggle, ScriptsState.speed.enabled)
    applyToggleVisual(strafeToggle, ScriptsState.strafe.enabled)
    applyToggleVisual(flyToggle, ScriptsState.fly.enabled)
    applyToggleVisual(noclipToggle, ScriptsState.noclip.enabled)

    espBind.Text = ScriptsState.esp.bind and keyToName(ScriptsState.esp.bind) or "BIND"
    speedBind.Text = ScriptsState.speed.bind and keyToName(ScriptsState.speed.bind) or "BIND"
    strafeBind.Text = ScriptsState.strafe.bind and keyToName(ScriptsState.strafe.bind) or "BIND"
    flyBind.Text = ScriptsState.fly.bind and keyToName(ScriptsState.fly.bind) or "BIND"
    noclipBind.Text = ScriptsState.noclip.bind and keyToName(ScriptsState.noclip.bind) or "BIND"

    espBoxT.Text = "  Box  : " .. (ScriptsState.esp.box and "ON" or "OFF")
    espBoxT.TextColor3 = ScriptsState.esp.box and T.accent or T.textDim
    espNameT.Text = "  Name  : " .. (ScriptsState.esp.name and "ON" or "OFF")
    espNameT.TextColor3 = ScriptsState.esp.name and T.accent or T.textDim
    espSkelT.Text = "  Skeleton  : " .. (ScriptsState.esp.skeleton and "ON" or "OFF")
    espSkelT.TextColor3 = ScriptsState.esp.skeleton and T.accent or T.textDim
    espGlowT.Text = "  Glow  : " .. (ScriptsState.esp.glow and "ON" or "OFF")
    espGlowT.TextColor3 = ScriptsState.esp.glow and T.accent or T.textDim

    local bindingTarget = nil
    local function startBind(btn, key)
        bindingTarget = { btn = btn, key = key }
        btn.Text = "..."
    end

    local function finishBind(input)
        if not bindingTarget then return end
        local k = bindingTarget.key
        if input.UserInputType == Enum.UserInputType.Keyboard then
            local key = input.KeyCode
            if key == Enum.KeyCode.Delete then
                ScriptsState[k].bind = nil
            else
                ScriptsState[k].bind = key
            end
        elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
            ScriptsState[k].bind = Enum.UserInputType.MouseButton1
        end
        local b = bindingTarget.btn
        local bind = ScriptsState[k].bind
        b.Text = bind and keyToName(bind) or "BIND"
        bindingTarget = nil
        saveScripts()
    end

    espBind.MouseButton1Click:Connect(function() startBind(espBind, "esp") end)
    speedBind.MouseButton1Click:Connect(function() startBind(speedBind, "speed") end)
    strafeBind.MouseButton1Click:Connect(function() startBind(strafeBind, "strafe") end)
    flyBind.MouseButton1Click:Connect(function() startBind(flyBind, "fly") end)
    noclipBind.MouseButton1Click:Connect(function() startBind(noclipBind, "noclip") end)

    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if bindingTarget then
            finishBind(input)
            return
        end
        for k, st in pairs(ScriptsState) do
            if st.bind and input.KeyCode == st.bind then
                if k == "esp" then
                    st.enabled = not st.enabled
                    applyToggleVisual(espToggle, st.enabled)
                elseif k == "speed" then
                    st.enabled = not st.enabled
                    applyToggleVisual(speedToggle, st.enabled)
                    local char = player.Character
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then hum.WalkSpeed = st.enabled and st.value or 16 end
                elseif k == "strafe" then
                    st.enabled = not st.enabled
                    applyToggleVisual(strafeToggle, st.enabled)
                elseif k == "fly" then
                    st.enabled = not st.enabled
                    applyToggleVisual(flyToggle, st.enabled)
                    if st.enabled then
                        local char = player.Character
                        local hum = char and char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
                                t:Stop()
                            end
                        end
                    end
                elseif k == "noclip" then
                    st.enabled = not st.enabled
                    applyToggleVisual(noclipToggle, st.enabled)
                elseif k == "unlockmouse" then
                    st.enabled = not st.enabled
                    applyToggleVisual(unlockToggle, st.enabled)
                    if st.enabled then
                        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                    else
                        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                    end
                elseif k == "hidegui" then
                    st.enabled = not st.enabled
                    applyToggleVisual(hideGuiToggle, st.enabled)
                    rootFrame.Visible = not st.enabled
                end
                saveScripts()
            end
        end
    end)
end

buildScriptsProper()

local function buildMisc()
    local unlockCard, unlockT, unlockB = makeParamCard(miscPage, "UNLOCK MOUSE", "Free the mouse cursor", 1)
    unlockToggle, unlockBind = unlockT, unlockB

    unlockT.MouseButton1Click:Connect(function()
        ScriptsState.unlockmouse.enabled = not ScriptsState.unlockmouse.enabled
        applyToggleVisual(unlockT, ScriptsState.unlockmouse.enabled)
        if ScriptsState.unlockmouse.enabled then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        else
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end
        saveScripts()
    end)

    local hideCard, hideT, hideB = makeParamCard(miscPage, "SHOW / HIDE GUI", "Toggle GUI visibility", 2)
    hideGuiToggle, hideGuiBind = hideT, hideB

    hideT.MouseButton1Click:Connect(function()
        ScriptsState.hidegui.enabled = not ScriptsState.hidegui.enabled
        applyToggleVisual(hideT, ScriptsState.hidegui.enabled)
        rootFrame.Visible = not ScriptsState.hidegui.enabled
        saveScripts()
    end)

    applyToggleVisual(unlockT, ScriptsState.unlockmouse.enabled)
    unlockB.Text = ScriptsState.unlockmouse.bind and keyToName(ScriptsState.unlockmouse.bind) or "BIND"

    applyToggleVisual(hideT, ScriptsState.hidegui.enabled)
    hideB.Text = ScriptsState.hidegui.bind and keyToName(ScriptsState.hidegui.bind) or "BIND"

    local bindingTarget = nil
    local function startBind(btn, key)
        bindingTarget = { btn = btn, key = key }
        btn.Text = "..."
    end

    unlockB.MouseButton1Click:Connect(function() startBind(unlockB, "unlockmouse") end)
    hideB.MouseButton1Click:Connect(function() startBind(hideB, "hidegui") end)

    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if bindingTarget then
            local k = bindingTarget.key
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local key = input.KeyCode
                if key == Enum.KeyCode.Delete then
                    ScriptsState[k].bind = nil
                else
                    ScriptsState[k].bind = key
                end
            elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                ScriptsState[k].bind = Enum.UserInputType.MouseButton1
            end
            local b = ScriptsState[k].bind
            bindingTarget.btn.Text = b and keyToName(b) or "BIND"
            bindingTarget = nil
            saveScripts()
        end
    end)
end

buildMisc()

local function applyNoclip(char, on)
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not on
        end
    end
end

local function applyLoop()
    RunService.RenderStepped:Connect(function()
        for plr in pairs(EspHolders) do
            updateEspForPlayer(plr)
        end
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= player and ScriptsState.esp.enabled then
                updateEspForPlayer(plr)
            end
        end

        local char = player.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            local root = char:FindFirstChild("HumanoidRootPart")

            if hum then
                if ScriptsState.speed.enabled then
                    if hum.WalkSpeed ~= ScriptsState.speed.value then
                        hum.WalkSpeed = ScriptsState.speed.value
                    end
                end
            end

            if root then
                if ScriptsState.fly.enabled then
                    hum.PlatformStand = true
                    local v = ScriptsState.fly.value
                    local move = Vector3.new(0, 0, 0)
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= Camera.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= Camera.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Camera.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Y) then move += Vector3.new(0, 1, 0) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.H) then move -= Vector3.new(0, 1, 0) end
                    if move.Magnitude > 0 then
                        root.Velocity = move.Unit * v
                    else
                        root.Velocity = Vector3.new(0, 0, 0)
                    end
                    root.CFrame = CFrame.new(root.Position, root.Position + Camera.CFrame.LookVector)
                else
                    if hum.PlatformStand then
                        hum.PlatformStand = false
                    end
                end

                if ScriptsState.strafe.enabled then
                    local move = Vector3.new(0, 0, 0)
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= Camera.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= Camera.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Camera.CFrame.RightVector end
                    if move.Magnitude > 0 then
                        local dir = Vector3.new(move.Unit.X, 0, move.Unit.Z)
                        if dir.Magnitude > 0.01 then
                            local speedVal = ScriptsState.speed.enabled and ScriptsState.speed.value or 16
                            local vel = dir.Unit * speedVal
                            root.Velocity = Vector3.new(vel.X, root.Velocity.Y, vel.Z)
                        end
                    else
                        root.Velocity = Vector3.new(0, root.Velocity.Y, 0)
                    end
                end
            end
        end
    end)
end

applyLoop()

player.CharacterAdded:Connect(function(char)
    task.wait(0.2)
    if ScriptsState.noclip.enabled then
        applyNoclip(char, true)
    end
end)

local noclipWatcher = false
task.spawn(function()
    while guiRoot.Parent do
        local char = player.Character
        if char and ScriptsState.noclip.enabled ~= noclipWatcher then
            noclipWatcher = ScriptsState.noclip.enabled
            applyNoclip(char, noclipWatcher)
        end
        task.wait(0.1)
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        rootFrame.Visible = not rootFrame.Visible
    end
end)

local function PlayIntro()
    loaderLogo.Size = UDim2.fromOffset(60, 60)
    loaderLogo.ImageTransparency = 1
    loaderTitle.TextTransparency = 1
    loaderBarBg.BackgroundTransparency = 1
    loaderBar.BackgroundTransparency = 1
    loaderStatus.TextTransparency = 1

    TweenProps(loaderLogo, {
        Size = UDim2.fromOffset(120, 120),
        ImageTransparency = 0,
    }, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    task.wait(0.15)
    Tween(loaderTitle, "TextTransparency", 0, 0.5)
    Tween(loaderBarBg, "BackgroundTransparency", 0, 0.4)
    Tween(loaderBar, "BackgroundTransparency", 0, 0.4)
    Tween(loaderStatus, "TextTransparency", 0, 0.4)

    Tween(loaderBar, "Size", UDim2.new(1, 0, 1, 0), LOAD_TIME, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
    task.wait(LOAD_TIME * 0.35)
    loaderStatus.Text = "Loading assets…"
    task.wait(LOAD_TIME * 0.3)
    loaderStatus.Text = "Preparing interface…"
    task.wait(LOAD_TIME * 0.25)
    loaderStatus.Text = "Almost ready…"
    task.wait(LOAD_TIME * 0.1)

    TweenProps(loader, { BackgroundTransparency = 1 }, 0.4)
    Tween(loaderLogo, "ImageTransparency", 1, 0.3)
    Tween(loaderTitle, "TextTransparency", 1, 0.3)
    Tween(loaderBarBg, "BackgroundTransparency", 1, 0.3)
    Tween(loaderBar, "BackgroundTransparency", 1, 0.3)
    Tween(loaderStatus, "TextTransparency", 1, 0.3)
    task.wait(0.4)
    loader:Destroy()

    rootFrame.Visible = true
    rootFrame.Size = UDim2.fromOffset(WINDOW_SIZE.X.Offset * 0.7, WINDOW_SIZE.Y.Offset * 0.7)
    rootFrame.BackgroundTransparency = 1
    TweenProps(rootFrame, {
        Size = WINDOW_SIZE,
        BackgroundTransparency = T.glass and 0.55 or 0.05,
    }, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

applyTheme(themeName)
PlayIntro()
