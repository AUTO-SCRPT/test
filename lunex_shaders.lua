local _A = Color3.fromRGB
local lxLighting = game:GetService('Lighting')
local lxTerrain = workspace.Terrain
local lxRunService = game:GetService('RunService')
local lxPlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
local ShaderDefaults = {
    TimeOfDay = 14,
    VBright = 2,
    VExposure = 0,
    VAmbient = _A(70,70,70),
    VOutdoor = _A(140,140,140),
    VShift = _A(0,0,0),
    VShadows = true,
    VFullbright = false,
    VFogOn = false,
    VRainbow = false,
    VEnvDiff = 1,
    VEnvSpec = 1,
    VSoft = 0.2,
    LightTech = "Default",
    AtmOn = true,
    AtmDensity = 0.3,
    AtmOffset = 0,
    AtmHaze = 1,
    AtmGlare = 0,
    AtmColor = _A(199,170,107),
    AtmDecay = _A(92,60,13),
    CCOn = true,
    CCBright = 0,
    CCContrast = 0,
    CCSat = 0,
    CCTint = _A(255,255,255),
    BloomOn = true,
    BloomI = 0.4,
    BloomS = 24,
    BloomT = 1,
    RaysOn = true,
    RaysI = 0.1,
    RaysS = 0.7,
    DoFOn = false,
    WeatherOn = false,
    VigOn = false,
    BlurOn = false,
    LightningOn = false,
    SkyOn = true,
    SkyPack = "Morning",
    SkyStars = 0,
    SkyBodies = true,
    SkySun = 21,
    SkyMoon = 11,
    SkyAutoRot = false,
    CloudsOn = false,
    CloudCover = 0.5,
    CloudDensity = 0.5,
    CloudColor = _A(255,255,255),
    WaterOn = false,
}

local ShaderExtraDefaults = {
    FogColor = _A(180,190,210),
    FogStart = 0,
    FogEnd = 1500,
    DoFDist = 40,
    DoFRadius = 30,
    DoFNear = 0.1,
    DoFFar = 0.3,
    WaterColor = _A(40,120,200),
    WaterTrans = 0.6,
    WaterRefl = 0.3,
    WaterWave = 0.3,
    WaterSpeed = 10,
    SkyRotX = 0,
    SkyRotY = 0,
    SkyRotZ = 0,
    VigColor = _A(0,0,0),
    VigStrength = 0.6,
    VigSize = 0.25,
    BlurSize = 8,
    WeatherInt = 1,
    WeatherArea = 80,
    WeatherHeight = 45,
    LightningFreq = 12,
}

local SkyPacks = {
    Morning = {
        Bk = 6444884337,
        Dn = 6444884785,
        Ft = 6444884337,
        Lf = 6444884337,
        Rt = 6444884337,
        Up = 6412503613,
    },
    Evening = {
        Bk = 16136021536,
        Dn = 16136025360,
        Ft = 16136021536,
        Lf = 16136021536,
        Rt = 16136021536,
        Up = 16136023362,
    },
    Night = {
        Bk = 15536110634,
        Dn = 15536112543,
        Ft = 15536116141,
        Lf = 15536114370,
        Rt = 15536118762,
        Up = 15536117282,
    },
    Planet = {
        Bk = 11844076072,
        Dn = 11844069700,
        Ft = 11844067209,
        Lf = 11844063543,
        Rt = 11844058446,
        Up = 11844053742,
        Sun = 7060747225,
    },
    ["Roblox Default"] = {
        Bk = "rbxasset://textures/sky/sky512_bk.tex",
        Dn = "rbxasset://textures/sky/sky512_dn.tex",
        Ft = "rbxasset://textures/sky/sky512_ft.tex",
        Lf = "rbxasset://textures/sky/sky512_lf.tex",
        Rt = "rbxasset://textures/sky/sky512_rt.tex",
        Up = "rbxasset://textures/sky/sky512_up.tex",
    },
    ["Deep Space"] = {},
}

local ShaderPresets = {
    ["Neon Night"] = {
        SkyPack = "Night",
        TimeOfDay = 0,
        VBright = 1,
        VAmbient = _A(40,20,90),
        VOutdoor = _A(60,30,130),
        VShift = _A(120,60,255),
        AtmDensity = 0.45,
        AtmHaze = 2,
        AtmColor = _A(90,40,200),
        AtmDecay = _A(40,10,120),
        CCTint = _A(200,180,255),
        CCSat = 0.4,
        CCContrast = 0.2,
        BloomI = 1.2,
        BloomS = 40,
        BloomT = 0.7,
        RaysI = 0,
        SkyStars = 4000,
        SkyMoon = 15,
        CloudsOn = true,
        CloudCover = 0.4,
        CloudColor = _A(150,100,255),
    },
    Cyberpunk = {
        SkyPack = "Night",
        TimeOfDay = 21,
        VBright = 1.5,
        VAmbient = _A(10,60,80),
        VOutdoor = _A(255,0,120),
        VShift = _A(0,255,220),
        AtmDensity = 0.5,
        AtmHaze = 2.5,
        AtmGlare = 0.2,
        AtmColor = _A(255,0,140),
        AtmDecay = _A(0,200,255),
        CCTint = _A(255,200,255),
        CCSat = 0.6,
        CCContrast = 0.3,
        BloomI = 1.5,
        BloomS = 50,
        BloomT = 0.6,
        RaysI = 0.05,
        SkyStars = 1500,
        VRainbow = true,
    },
    Toxic = {
        SkyPack = "Night",
        TimeOfDay = 22,
        VBright = 1.2,
        VAmbient = _A(30,70,20),
        VOutdoor = _A(80,160,40),
        VShift = _A(120,255,60),
        AtmDensity = 0.5,
        AtmHaze = 3,
        AtmColor = _A(120,220,60),
        AtmDecay = _A(40,90,20),
        CCTint = _A(200,255,190),
        CCSat = 0.3,
        CCContrast = 0.25,
        BloomI = 0.9,
        BloomT = 0.8,
        SkyStars = 2000,
        CloudsOn = true,
        CloudColor = _A(130,255,90),
        CloudCover = 0.7,
        WeatherOn = true,
        WeatherType = "Bubbles",
        WeatherInt = 0.6,
    },
    Vaporwave = {
        SkyPack = "Evening",
        TimeOfDay = 18.5,
        VAmbient = _A(110,60,150),
        VOutdoor = _A(255,110,200),
        VShift = _A(80,220,255),
        AtmDensity = 0.4,
        AtmHaze = 2.2,
        AtmGlare = 0.5,
        AtmColor = _A(255,120,210),
        AtmDecay = _A(90,200,255),
        CCTint = _A(255,210,255),
        CCSat = 0.55,
        CCContrast = 0.2,
        BloomI = 1,
        BloomS = 40,
        BloomT = 0.75,
        SkyStars = 1200,
        CloudsOn = true,
        CloudColor = _A(255,150,230),
    },
    ["Blood Moon"] = {
        SkyPack = "Evening",
        TimeOfDay = 1,
        VBright = 1,
        VAmbient = _A(80,20,20),
        VOutdoor = _A(150,30,30),
        VShift = _A(255,60,40),
        AtmDensity = 0.45,
        AtmHaze = 2.5,
        AtmColor = _A(200,40,30),
        AtmDecay = _A(90,10,10),
        CCTint = _A(255,190,180),
        CCSat = 0.2,
        CCContrast = 0.3,
        BloomI = 0.8,
        SkyStars = 3000,
        SkyMoon = 30,
        VFogOn = true,
        FogStart = 30,
        FogEnd = 1000,
        FogColor = _A(120,20,20),
    },
    ["Morning Mist"] = {
        SkyPack = "Morning",
        TimeOfDay = 6.8,
        VBright = 2.4,
        AtmDensity = 0.5,
        AtmHaze = 3.2,
        AtmColor = _A(215,225,235),
        AtmDecay = _A(255,210,170),
        CCTint = _A(235,240,250),
        CCSat = -0.05,
        CCContrast = 0.12,
        BloomI = 0.5,
        RaysI = 0.22,
        VFogOn = true,
        FogColor = _A(210,220,230),
        FogStart = 10,
        FogEnd = 700,
        LightTech = "Future",
        CloudsOn = true,
        CloudCover = 0.65,
    },
    ["Cotton Candy"] = {
        SkyPack = "Evening",
        TimeOfDay = 15,
        VBright = 2.8,
        VAmbient = _A(170,140,170),
        VOutdoor = _A(230,175,215),
        VShift = _A(255,190,230),
        AtmDensity = 0.35,
        AtmHaze = 1.8,
        AtmGlare = 0.4,
        AtmColor = _A(255,205,230),
        AtmDecay = _A(220,170,255),
        CCTint = _A(255,235,248),
        CCSat = 0.35,
        CCContrast = 0.08,
        CCBright = 0.03,
        BloomI = 0.9,
        BloomS = 38,
        BloomT = 0.8,
        RaysI = 0.15,
        CloudsOn = true,
        CloudColor = _A(255,210,235),
        LightTech = "Future",
    },
    ["Crimson Dusk"] = {
        SkyPack = "Evening",
        TimeOfDay = 18.2,
        VBright = 2.2,
        VAmbient = _A(110,40,35),
        VOutdoor = _A(190,70,50),
        VShift = _A(255,90,60),
        AtmDensity = 0.45,
        AtmHaze = 2.4,
        AtmGlare = 0.5,
        AtmColor = _A(230,80,60),
        AtmDecay = _A(110,20,20),
        CCTint = _A(255,205,190),
        CCSat = 0.25,
        CCContrast = 0.3,
        BloomI = 0.8,
        RaysI = 0.22,
        SkySun = 34,
        VFogOn = true,
        FogColor = _A(150,50,40),
        FogStart = 40,
        FogEnd = 1400,
        LightTech = "Future",
        WeatherOn = true,
        WeatherType = "Ash",
        WeatherInt = 0.5,
    },
    ["Alien Planet"] = {
        SkyPack = "Planet",
        TimeOfDay = 13,
        VBright = 2.4,
        VAmbient = _A(70,85,110),
        VOutdoor = _A(130,150,190),
        VShift = _A(140,255,220),
        AtmDensity = 0.3,
        AtmHaze = 1.4,
        AtmColor = _A(120,200,210),
        AtmDecay = _A(40,80,120),
        CCTint = _A(215,245,255),
        CCSat = 0.3,
        CCContrast = 0.22,
        BloomI = 0.7,
        RaysI = 0.1,
        SkyAutoRot = true,
        LightTech = "Future",
    },
    Nebula = {
        SkyPack = "Deep Space",
        TimeOfDay = 0,
        VBright = 1.2,
        VAmbient = _A(55,35,95),
        VOutdoor = _A(90,60,150),
        VShift = _A(150,100,255),
        AtmOn = false,
        CCTint = _A(225,210,255),
        CCSat = 0.35,
        CCContrast = 0.25,
        BloomI = 1.1,
        BloomT = 0.75,
        RaysI = 0,
        SkyStars = 3500,
        SkyBodies = false,
        SkyAutoRot = true,
        LightTech = "Future",
    },
    Starfield = {
        SkyPack = "Deep Space",
        TimeOfDay = 0,
        VBright = 1,
        VAmbient = _A(25,25,45),
        VOutdoor = _A(45,45,80),
        VShift = _A(120,120,255),
        AtmOn = false,
        CCTint = _A(210,215,255),
        CCSat = 0.2,
        CCContrast = 0.3,
        BloomI = 0.9,
        RaysI = 0,
        SkyStars = 5000,
        SkyBodies = false,
        LightTech = "Future",
    },
    ["Winter Sunrise"] = {
        SkyPack = "Morning",
        TimeOfDay = 7.2,
        VBright = 2.6,
        VAmbient = _A(130,150,185),
        VOutdoor = _A(185,205,235),
        VShift = _A(255,210,190),
        AtmDensity = 0.5,
        AtmHaze = 3,
        AtmColor = _A(225,235,250),
        AtmDecay = _A(255,190,160),
        CCTint = _A(215,232,255),
        CCSat = -0.05,
        CCContrast = 0.15,
        BloomI = 0.6,
        RaysI = 0.28,
        VFogOn = true,
        FogColor = _A(220,230,245),
        FogStart = 15,
        FogEnd = 800,
        CloudsOn = true,
        CloudCover = 0.7,
        LightTech = "Future",
        WeatherOn = true,
        WeatherType = "Snow",
        WeatherInt = 0.7,
    },
    ["Tropical Noon"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 12.5,
        VBright = 3.6,
        VAmbient = _A(95,110,120),
        VOutdoor = _A(160,185,190),
        VShift = _A(255,245,210),
        AtmDensity = 0.22,
        AtmHaze = 0.9,
        AtmColor = _A(180,225,240),
        AtmDecay = _A(110,170,200),
        CCTint = _A(255,250,235),
        CCSat = 0.4,
        CCContrast = 0.2,
        BloomI = 0.45,
        RaysI = 0.18,
        WaterOn = true,
        WaterColor = _A(15,170,190),
        WaterTrans = 0.75,
        WaterRefl = 0.4,
        WaterWave = 0.25,
        CloudsOn = true,
        CloudCover = 0.35,
        LightTech = "Future",
    },
    ["Cinematic Dusk"] = {
        SkyPack = "Evening",
        TimeOfDay = 18.5,
        VBright = 2.6,
        VAmbient = _A(60,85,105),
        VOutdoor = _A(150,110,90),
        VShift = _A(255,160,90),
        AtmDensity = 0.35,
        AtmHaze = 1.8,
        AtmGlare = 0.5,
        AtmColor = _A(255,175,120),
        AtmDecay = _A(60,130,150),
        CCTint = _A(255,225,200),
        CCSat = 0.15,
        CCContrast = 0.4,
        BloomI = 0.65,
        RaysI = 0.22,
        DoFOn = true,
        DoFDist = 50,
        DoFRadius = 40,
        DoFFar = 0.25,
        CloudsOn = true,
        LightTech = "Future",
        VSoft = 0.4,
        VigOn = true,
        VigStrength = 0.45,
    },
    ["Photoreal Day"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 13.5,
        VBright = 3,
        VExposure = 0,
        VAmbient = _A(85,92,105),
        VOutdoor = _A(125,135,150),
        VShift = _A(255,250,240),
        AtmDensity = 0.32,
        AtmOffset = 0.25,
        AtmHaze = 1.2,
        AtmGlare = 0.1,
        AtmColor = _A(190,205,225),
        AtmDecay = _A(120,130,150),
        CCTint = _A(255,252,245),
        CCSat = 0.1,
        CCContrast = 0.12,
        BloomI = 0.25,
        BloomS = 20,
        BloomT = 1.2,
        RaysI = 0.12,
        RaysS = 0.75,
        CloudsOn = true,
        CloudCover = 0.55,
        CloudDensity = 0.55,
        LightTech = "Future",
        VSoft = 0.3,
    },
    ["Photoreal Golden Hour"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 17.6,
        VBright = 3,
        VExposure = 0.05,
        VAmbient = _A(95,80,75),
        VOutdoor = _A(150,115,95),
        VShift = _A(255,190,130),
        AtmDensity = 0.38,
        AtmOffset = 0.2,
        AtmHaze = 2,
        AtmGlare = 0.8,
        AtmColor = _A(255,200,160),
        AtmDecay = _A(255,140,90),
        CCTint = _A(255,235,215),
        CCSat = 0.18,
        CCContrast = 0.18,
        BloomI = 0.45,
        BloomS = 28,
        BloomT = 1,
        RaysI = 0.3,
        RaysS = 0.95,
        SkySun = 26,
        CloudsOn = true,
        CloudCover = 0.5,
        CloudColor = _A(255,205,170),
        LightTech = "Future",
        VSoft = 0.35,
    },
    ["Photoreal Overcast"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 12,
        VBright = 2.2,
        VExposure = -0.1,
        VAmbient = _A(100,105,112),
        VOutdoor = _A(140,145,152),
        VShift = _A(215,220,230),
        AtmDensity = 0.5,
        AtmOffset = 0.15,
        AtmHaze = 3.5,
        AtmGlare = 0,
        AtmColor = _A(180,186,196),
        AtmDecay = _A(140,146,158),
        CCTint = _A(235,238,245),
        CCSat = -0.15,
        CCContrast = 0.08,
        BloomI = 0.12,
        RaysI = 0,
        VFogOn = true,
        FogColor = _A(175,180,190),
        FogStart = 0,
        FogEnd = 2500,
        CloudsOn = true,
        CloudCover = 0.95,
        CloudDensity = 0.85,
        CloudColor = _A(160,165,175),
        LightTech = "Future",
        VSoft = 0.45,
    },
    ["Photoreal Dusk"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 18.7,
        VBright = 1.8,
        VAmbient = _A(60,60,85),
        VOutdoor = _A(110,95,130),
        VShift = _A(230,150,170),
        AtmDensity = 0.4,
        AtmOffset = 0.25,
        AtmHaze = 2.2,
        AtmGlare = 0.5,
        AtmColor = _A(200,150,180),
        AtmDecay = _A(255,110,120),
        CCTint = _A(255,220,225),
        CCSat = 0.2,
        CCContrast = 0.22,
        BloomI = 0.5,
        BloomS = 26,
        RaysI = 0.2,
        SkyStars = 600,
        CloudsOn = true,
        CloudCover = 0.45,
        CloudColor = _A(255,170,170),
        LightTech = "Future",
        VSoft = 0.3,
    },
    ["Photoreal Night"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 0.5,
        VBright = 1,
        VAmbient = _A(30,38,60),
        VOutdoor = _A(45,55,85),
        VShift = _A(90,120,200),
        AtmDensity = 0.3,
        AtmOffset = 0.1,
        AtmHaze = 0.8,
        AtmColor = _A(30,40,70),
        AtmDecay = _A(15,20,40),
        CCTint = _A(200,215,255),
        CCSat = 0.1,
        CCContrast = 0.2,
        BloomI = 0.6,
        BloomS = 30,
        BloomT = 0.9,
        RaysI = 0,
        SkyStars = 4000,
        SkyMoon = 14,
        CloudsOn = true,
        CloudCover = 0.3,
        CloudColor = _A(90,100,130),
        LightTech = "Future",
        VSoft = 0.25,
    },
    ["Photoreal Ocean"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 14,
        VBright = 3.2,
        VAmbient = _A(90,100,110),
        VOutdoor = _A(135,150,165),
        VShift = _A(255,250,235),
        AtmDensity = 0.28,
        AtmOffset = 0.2,
        AtmHaze = 1,
        AtmGlare = 0.2,
        AtmColor = _A(180,210,230),
        AtmDecay = _A(110,140,170),
        CCTint = _A(255,252,245),
        CCSat = 0.15,
        CCContrast = 0.14,
        BloomI = 0.3,
        RaysI = 0.14,
        WaterOn = true,
        WaterColor = _A(14,81,99),
        WaterTrans = 0.85,
        WaterRefl = 0.85,
        WaterWave = 0.45,
        WaterSpeed = 14,
        CloudsOn = true,
        CloudCover = 0.45,
        LightTech = "Future",
        VSoft = 0.3,
    },
    Autumn = {
        SkyPack = "Roblox Default",
        TimeOfDay = 16.2,
        VBright = 2.8,
        VAmbient = _A(110,85,65),
        VOutdoor = _A(170,125,85),
        VShift = _A(255,190,120),
        AtmDensity = 0.35,
        AtmOffset = 0.2,
        AtmHaze = 1.8,
        AtmGlare = 0.5,
        AtmColor = _A(255,200,150),
        AtmDecay = _A(200,110,60),
        CCTint = _A(255,230,200),
        CCSat = 0.25,
        CCContrast = 0.15,
        BloomI = 0.4,
        RaysI = 0.22,
        RaysS = 0.85,
        CloudsOn = true,
        CloudCover = 0.55,
        CloudColor = _A(255,215,180),
        LightTech = "Future",
        VSoft = 0.3,
        WeatherOn = true,
        WeatherType = "Leaves",
        WeatherInt = 0.8,
    },
    ["Spring Bloom"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 10.5,
        VBright = 3,
        VAmbient = _A(110,125,105),
        VOutdoor = _A(165,185,155),
        VShift = _A(255,250,220),
        AtmDensity = 0.3,
        AtmHaze = 1.1,
        AtmColor = _A(200,225,240),
        AtmDecay = _A(150,175,200),
        CCTint = _A(255,250,240),
        CCSat = 0.3,
        CCContrast = 0.1,
        BloomI = 0.35,
        RaysI = 0.15,
        CloudsOn = true,
        CloudCover = 0.45,
        LightTech = "Future",
        VSoft = 0.3,
        WeatherOn = true,
        WeatherType = "Petals",
        WeatherInt = 0.7,
    },
    ["Desert Noon"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 12.5,
        VBright = 3.6,
        VExposure = 0.1,
        VAmbient = _A(140,115,85),
        VOutdoor = _A(200,170,125),
        VShift = _A(255,235,190),
        AtmDensity = 0.25,
        AtmHaze = 2.5,
        AtmGlare = 0.4,
        AtmColor = _A(235,205,160),
        AtmDecay = _A(190,140,90),
        CCTint = _A(255,240,215),
        CCSat = 0.1,
        CCContrast = 0.2,
        BloomI = 0.5,
        BloomS = 28,
        BloomT = 0.95,
        RaysI = 0.2,
        VFogOn = true,
        FogColor = _A(225,200,160),
        FogStart = 100,
        FogEnd = 2500,
        CloudsOn = true,
        CloudCover = 0.15,
        LightTech = "Future",
        WeatherOn = true,
        WeatherType = "Dust Motes",
        WeatherInt = 0.8,
    },
    Mars = {
        SkyPack = "Roblox Default",
        TimeOfDay = 14,
        VBright = 2.6,
        VAmbient = _A(120,70,50),
        VOutdoor = _A(190,110,75),
        VShift = _A(255,150,100),
        AtmDensity = 0.5,
        AtmHaze = 3,
        AtmGlare = 0.1,
        AtmColor = _A(220,130,90),
        AtmDecay = _A(140,70,50),
        CCTint = _A(255,200,170),
        CCSat = 0.15,
        CCContrast = 0.25,
        BloomI = 0.3,
        RaysI = 0.1,
        VFogOn = true,
        FogColor = _A(200,120,85),
        FogStart = 30,
        FogEnd = 1500,
        LightTech = "Future",
    },
    ["Arctic Night"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 23,
        VBright = 1,
        VAmbient = _A(35,50,80),
        VOutdoor = _A(55,80,120),
        VShift = _A(120,200,255),
        AtmDensity = 0.3,
        AtmHaze = 1,
        AtmColor = _A(60,100,150),
        AtmDecay = _A(20,40,80),
        CCTint = _A(190,220,255),
        CCSat = 0.1,
        CCContrast = 0.2,
        BloomI = 0.8,
        BloomS = 36,
        BloomT = 0.8,
        RaysI = 0,
        SkyStars = 4500,
        SkyMoon = 18,
        CloudsOn = true,
        CloudCover = 0.35,
        CloudColor = _A(130,160,200),
        VFogOn = true,
        FogColor = _A(60,90,130),
        FogStart = 20,
        FogEnd = 1200,
        LightTech = "Future",
        WeatherOn = true,
        WeatherType = "Snow",
        WeatherInt = 0.8,
        VigOn = true,
        VigStrength = 0.4,
    },
    Rainforest = {
        SkyPack = "Roblox Default",
        TimeOfDay = 11,
        VBright = 2.4,
        VAmbient = _A(60,90,60),
        VOutdoor = _A(100,150,100),
        VShift = _A(220,255,200),
        AtmDensity = 0.5,
        AtmOffset = 0.2,
        AtmHaze = 3.5,
        AtmGlare = 0.2,
        AtmColor = _A(160,200,170),
        AtmDecay = _A(80,120,90),
        CCTint = _A(235,255,235),
        CCSat = 0.35,
        CCContrast = 0.12,
        BloomI = 0.35,
        RaysI = 0.25,
        CloudsOn = true,
        CloudCover = 0.7,
        CloudDensity = 0.7,
        VFogOn = true,
        FogColor = _A(150,190,160),
        FogStart = 0,
        FogEnd = 1100,
        LightTech = "Future",
        WeatherOn = true,
        WeatherType = "Drizzle",
        WeatherInt = 0.8,
    },
    ["Sci-Fi Lab"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 12,
        VBright = 2.2,
        VAmbient = _A(120,135,150),
        VOutdoor = _A(170,190,210),
        VShift = _A(190,230,255),
        AtmOn = false,
        CCTint = _A(220,240,255),
        CCSat = -0.1,
        CCContrast = 0.3,
        BloomI = 1.1,
        BloomS = 40,
        BloomT = 0.75,
        RaysI = 0,
        LightTech = "Future",
        VSoft = 0.1,
    },
    Horror = {
        SkyPack = "Roblox Default",
        TimeOfDay = 0.2,
        VBright = 0.6,
        VAmbient = _A(20,22,28),
        VOutdoor = _A(35,38,48),
        VShift = _A(60,70,90),
        AtmDensity = 0.55,
        AtmHaze = 4,
        AtmColor = _A(40,45,55),
        AtmDecay = _A(15,15,20),
        CCTint = _A(190,205,215),
        CCSat = -0.4,
        CCContrast = 0.35,
        BloomI = 0.3,
        RaysI = 0,
        SkyStars = 800,
        SkyMoon = 22,
        VFogOn = true,
        FogColor = _A(25,28,35),
        FogStart = 0,
        FogEnd = 220,
        CloudsOn = true,
        CloudCover = 0.8,
        CloudColor = _A(50,55,65),
        LightTech = "Future",
        VSoft = 0.1,
        VigOn = true,
        VigStrength = 0.75,
        VigSize = 0.32,
        WeatherOn = true,
        WeatherType = "Fireflies",
        WeatherInt = 0.5,
    },
    Noir = {
        SkyPack = "Roblox Default",
        TimeOfDay = 15,
        VBright = 2.6,
        VAmbient = _A(80,80,80),
        VOutdoor = _A(140,140,140),
        VShift = _A(255,255,255),
        AtmDensity = 0.3,
        AtmHaze = 1.5,
        AtmColor = _A(190,190,190),
        AtmDecay = _A(110,110,110),
        CCTint = _A(255,255,255),
        CCSat = -1,
        CCContrast = 0.45,
        CCBright = -0.02,
        BloomI = 0.3,
        RaysI = 0.2,
        CloudsOn = true,
        CloudCover = 0.5,
        CloudColor = _A(210,210,210),
        LightTech = "Future",
        VigOn = true,
        VigStrength = 0.55,
    },
    ["Sepia Memory"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 16,
        VBright = 2.4,
        VAmbient = _A(105,85,65),
        VOutdoor = _A(165,135,100),
        VShift = _A(255,220,170),
        AtmDensity = 0.35,
        AtmHaze = 2,
        AtmColor = _A(220,190,150),
        AtmDecay = _A(170,130,90),
        CCTint = _A(255,225,180),
        CCSat = -0.55,
        CCContrast = 0.2,
        CCBright = 0.03,
        BloomI = 0.5,
        BloomS = 30,
        BloomT = 0.9,
        RaysI = 0.15,
        CloudsOn = true,
        CloudCover = 0.4,
        CloudColor = _A(235,210,175),
        LightTech = "Future",
        VigOn = true,
        VigStrength = 0.5,
    },
    Volcano = {
        SkyPack = "Roblox Default",
        TimeOfDay = 20,
        VBright = 1.4,
        VAmbient = _A(90,35,20),
        VOutdoor = _A(170,60,30),
        VShift = _A(255,100,40),
        AtmDensity = 0.55,
        AtmHaze = 3.5,
        AtmGlare = 0.6,
        AtmColor = _A(220,80,40),
        AtmDecay = _A(120,30,15),
        CCTint = _A(255,190,150),
        CCSat = 0.3,
        CCContrast = 0.35,
        BloomI = 1.2,
        BloomS = 44,
        BloomT = 0.7,
        RaysI = 0.15,
        VFogOn = true,
        FogColor = _A(110,35,20),
        FogStart = 20,
        FogEnd = 700,
        CloudsOn = true,
        CloudCover = 0.85,
        CloudColor = _A(90,40,30),
        LightTech = "Future",
        WeatherOn = true,
        WeatherType = "Embers",
        WeatherInt = 1.2,
    },
    ["Deep Sea"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 12,
        VBright = 1.6,
        VAmbient = _A(10,60,80),
        VOutdoor = _A(25,100,130),
        VShift = _A(80,200,230),
        AtmDensity = 0.6,
        AtmHaze = 5,
        AtmColor = _A(15,90,120),
        AtmDecay = _A(5,40,70),
        CCTint = _A(140,225,240),
        CCSat = 0.25,
        CCContrast = 0.15,
        CCBright = -0.05,
        BloomI = 0.6,
        RaysI = 0.35,
        RaysS = 1,
        VFogOn = true,
        FogColor = _A(10,70,100),
        FogStart = 0,
        FogEnd = 260,
        WaterOn = true,
        WaterColor = _A(10,70,95),
        WaterTrans = 0.5,
        WaterRefl = 0.6,
        WaterWave = 0.3,
        WaterSpeed = 10,
        LightTech = "Future",
    },
    ["Snowy Village"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 17.0,
        VBright = 2.4,
        VAmbient = _A(110,120,150),
        VOutdoor = _A(170,180,210),
        VShift = _A(255,210,170),
        AtmDensity = 0.45,
        AtmHaze = 2.6,
        AtmGlare = 0.5,
        AtmColor = _A(230,215,235),
        AtmDecay = _A(255,170,140),
        CCTint = _A(235,240,255),
        CCSat = 0.1,
        CCContrast = 0.15,
        BloomI = 0.6,
        BloomS = 30,
        BloomT = 0.9,
        RaysI = 0.2,
        VFogOn = true,
        FogColor = _A(205,215,235),
        FogStart = 20,
        FogEnd = 900,
        CloudsOn = true,
        CloudCover = 0.7,
        CloudColor = _A(220,215,235),
        WeatherOn = true,
        WeatherType = "Snow",
        WeatherInt = 1.2,
        VigOn = true,
        VigStrength = 0.35,
        LightTech = "Future",
        VSoft = 0.3,
    },
    ["Sakura Dusk"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 18.2,
        VBright = 2.4,
        VAmbient = _A(130,90,110),
        VOutdoor = _A(210,140,160),
        VShift = _A(255,170,190),
        AtmDensity = 0.4,
        AtmHaze = 2.2,
        AtmGlare = 0.6,
        AtmColor = _A(255,190,205),
        AtmDecay = _A(255,130,150),
        CCTint = _A(255,225,235),
        CCSat = 0.3,
        CCContrast = 0.15,
        BloomI = 0.7,
        BloomS = 32,
        BloomT = 0.85,
        RaysI = 0.22,
        CloudsOn = true,
        CloudCover = 0.5,
        CloudColor = _A(255,200,215),
        WeatherOn = true,
        WeatherType = "Petals",
        WeatherInt = 1.4,
        VigOn = true,
        VigStrength = 0.4,
        LightTech = "Future",
    },
    Thunderstorm = {
        SkyPack = "Roblox Default",
        TimeOfDay = 15,
        VBright = 1.4,
        VExposure = -0.2,
        VAmbient = _A(60,66,78),
        VOutdoor = _A(95,102,115),
        VShift = _A(150,160,185),
        AtmDensity = 0.6,
        AtmHaze = 4.5,
        AtmColor = _A(110,118,130),
        AtmDecay = _A(70,75,88),
        CCTint = _A(205,215,230),
        CCSat = -0.25,
        CCContrast = 0.3,
        BloomI = 0.3,
        RaysI = 0,
        VFogOn = true,
        FogColor = _A(100,108,120),
        FogStart = 0,
        FogEnd = 700,
        CloudsOn = true,
        CloudCover = 1,
        CloudDensity = 0.95,
        CloudColor = _A(80,85,95),
        WeatherOn = true,
        WeatherType = "Thunderstorm",
        WeatherInt = 1.2,
        LightningOn = true,
        VigOn = true,
        VigStrength = 0.5,
        LightTech = "Future",
        VSoft = 0.4,
    },
    ["Aurora Night"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 1,
        VBright = 1,
        VAmbient = _A(25,45,60),
        VOutdoor = _A(40,90,100),
        VShift = _A(90,255,190),
        AtmDensity = 0.25,
        AtmHaze = 1,
        AtmColor = _A(40,120,110),
        AtmDecay = _A(80,40,140),
        CCTint = _A(190,255,230),
        CCSat = 0.35,
        CCContrast = 0.25,
        BloomI = 1,
        BloomS = 40,
        BloomT = 0.75,
        RaysI = 0,
        SkyStars = 5000,
        SkyMoon = 14,
        CloudsOn = true,
        CloudCover = 0.3,
        CloudColor = _A(90,220,170),
        VigOn = true,
        VigStrength = 0.45,
        LightTech = "Future",
    },
    ["Moonlit Forest"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 0.5,
        VBright = 1,
        VAmbient = _A(30,50,60),
        VOutdoor = _A(50,80,95),
        VShift = _A(110,170,210),
        AtmDensity = 0.5,
        AtmHaze = 3,
        AtmColor = _A(45,75,95),
        AtmDecay = _A(20,35,50),
        CCTint = _A(190,215,235),
        CCSat = 0.15,
        CCContrast = 0.25,
        BloomI = 0.7,
        BloomS = 32,
        BloomT = 0.85,
        RaysI = 0.08,
        SkyStars = 3500,
        SkyMoon = 22,
        VFogOn = true,
        FogColor = _A(35,55,70),
        FogStart = 0,
        FogEnd = 500,
        WeatherOn = true,
        WeatherType = "Fireflies",
        WeatherInt = 1.4,
        VigOn = true,
        VigStrength = 0.55,
        LightTech = "Future",
        VSoft = 0.2,
    },
    ["Retro Arcade"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 21.5,
        VBright = 1.6,
        VAmbient = _A(70,30,120),
        VOutdoor = _A(255,60,170),
        VShift = _A(60,230,255),
        AtmDensity = 0.35,
        AtmHaze = 2,
        AtmGlare = 0.3,
        AtmColor = _A(255,60,180),
        AtmDecay = _A(60,200,255),
        CCTint = _A(255,215,255),
        CCSat = 0.9,
        CCContrast = 0.35,
        BloomI = 1.4,
        BloomS = 48,
        BloomT = 0.6,
        RaysI = 0,
        SkyStars = 2500,
        VigOn = true,
        VigStrength = 0.6,
        VigSize = 0.3,
        VRainbow = true,
        LightTech = "Future",
    },
    ["Dust Storm"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 14,
        VBright = 2.2,
        VAmbient = _A(150,115,80),
        VOutdoor = _A(205,160,110),
        VShift = _A(255,205,150),
        AtmDensity = 0.65,
        AtmHaze = 5,
        AtmGlare = 0.2,
        AtmColor = _A(215,170,115),
        AtmDecay = _A(160,110,70),
        CCTint = _A(255,225,190),
        CCSat = 0.1,
        CCContrast = 0.2,
        BloomI = 0.4,
        RaysI = 0.05,
        VFogOn = true,
        FogColor = _A(200,155,105),
        FogStart = 0,
        FogEnd = 260,
        CloudsOn = true,
        CloudCover = 0.6,
        CloudColor = _A(190,150,105),
        WeatherOn = true,
        WeatherType = "Sandstorm",
        WeatherInt = 1.6,
        VigOn = true,
        VigStrength = 0.45,
        LightTech = "Future",
    },
    ["Misty Mountains"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 8.5,
        VBright = 2.2,
        VAmbient = _A(105,120,135),
        VOutdoor = _A(155,170,190),
        VShift = _A(235,240,255),
        AtmDensity = 0.55,
        AtmOffset = 0.25,
        AtmHaze = 3.8,
        AtmGlare = 0.1,
        AtmColor = _A(195,205,220),
        AtmDecay = _A(150,160,180),
        CCTint = _A(235,242,255),
        CCSat = -0.05,
        CCContrast = 0.15,
        BloomI = 0.3,
        RaysI = 0.2,
        VFogOn = true,
        FogColor = _A(195,205,220),
        FogStart = 30,
        FogEnd = 1100,
        CloudsOn = true,
        CloudCover = 0.8,
        CloudDensity = 0.7,
        DoFOn = true,
        DoFFar = 0.35,
        VigOn = true,
        VigStrength = 0.3,
        LightTech = "Future",
    },
    ["Cyber Rain"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 22,
        VBright = 1.2,
        VAmbient = _A(30,40,90),
        VOutdoor = _A(80,60,160),
        VShift = _A(0,230,255),
        AtmDensity = 0.5,
        AtmHaze = 3,
        AtmColor = _A(70,50,160),
        AtmDecay = _A(255,0,140),
        CCTint = _A(200,215,255),
        CCSat = 0.5,
        CCContrast = 0.35,
        BloomI = 1.2,
        BloomS = 44,
        BloomT = 0.65,
        RaysI = 0,
        VFogOn = true,
        FogColor = _A(40,30,90),
        FogStart = 0,
        FogEnd = 600,
        CloudsOn = true,
        CloudCover = 0.9,
        CloudColor = _A(70,60,130),
        WeatherOn = true,
        WeatherType = "Rain",
        WeatherInt = 1.4,
        VigOn = true,
        VigStrength = 0.5,
        LightTech = "Future",
    },
    ["Golden Savanna"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 17.2,
        VBright = 3,
        VAmbient = _A(130,95,60),
        VOutdoor = _A(220,160,90),
        VShift = _A(255,190,110),
        AtmDensity = 0.35,
        AtmHaze = 2.4,
        AtmGlare = 0.9,
        AtmColor = _A(255,200,130),
        AtmDecay = _A(235,120,60),
        CCTint = _A(255,230,190),
        CCSat = 0.25,
        CCContrast = 0.2,
        BloomI = 0.5,
        BloomS = 28,
        BloomT = 0.9,
        RaysI = 0.35,
        RaysS = 0.95,
        SkySun = 30,
        CloudsOn = true,
        CloudCover = 0.25,
        CloudColor = _A(255,215,170),
        WeatherOn = true,
        WeatherType = "Dust Motes",
        WeatherInt = 1.5,
        VigOn = true,
        VigStrength = 0.35,
        LightTech = "Future",
    },
    ["Frozen Lake"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 10,
        VBright = 3,
        VAmbient = _A(120,140,170),
        VOutdoor = _A(180,205,235),
        VShift = _A(215,235,255),
        AtmDensity = 0.4,
        AtmHaze = 2.2,
        AtmColor = _A(200,225,250),
        AtmDecay = _A(160,190,230),
        CCTint = _A(215,235,255),
        CCSat = -0.05,
        CCContrast = 0.15,
        BloomI = 0.45,
        RaysI = 0.2,
        WaterOn = true,
        WaterColor = _A(140,200,225),
        WaterTrans = 0.7,
        WaterRefl = 1,
        WaterWave = 0.1,
        WaterSpeed = 4,
        VFogOn = true,
        FogColor = _A(210,228,245),
        FogStart = 60,
        FogEnd = 1300,
        WeatherOn = true,
        WeatherType = "Blizzard",
        WeatherInt = 0.6,
        LightTech = "Future",
    },
    ["Ember Night"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 23.5,
        VBright = 0.8,
        VAmbient = _A(60,30,20),
        VOutdoor = _A(110,55,30),
        VShift = _A(255,140,70),
        AtmDensity = 0.4,
        AtmHaze = 2.5,
        AtmColor = _A(120,55,30),
        AtmDecay = _A(60,20,10),
        CCTint = _A(255,205,170),
        CCSat = 0.2,
        CCContrast = 0.3,
        BloomI = 0.9,
        BloomS = 36,
        BloomT = 0.8,
        RaysI = 0,
        SkyStars = 2800,
        SkyMoon = 12,
        VFogOn = true,
        FogColor = _A(50,25,15),
        FogStart = 0,
        FogEnd = 500,
        WeatherOn = true,
        WeatherType = "Embers",
        WeatherInt = 1.6,
        VigOn = true,
        VigStrength = 0.6,
        LightTech = "Future",
        VSoft = 0.2,
    },
    Eclipse = {
        SkyPack = "Roblox Default",
        TimeOfDay = 12.5,
        VBright = 1.1,
        VExposure = -0.3,
        VAmbient = _A(55,45,60),
        VOutdoor = _A(100,75,70),
        VShift = _A(255,120,60),
        AtmDensity = 0.55,
        AtmOffset = 0.2,
        AtmHaze = 3.5,
        AtmGlare = 1.2,
        AtmColor = _A(240,110,50),
        AtmDecay = _A(90,30,60),
        CCTint = _A(255,200,170),
        CCSat = 0.1,
        CCContrast = 0.4,
        BloomI = 0.9,
        BloomS = 40,
        BloomT = 0.8,
        RaysI = 0.4,
        RaysS = 1,
        SkyStars = 1500,
        SkySun = 40,
        VigOn = true,
        VigStrength = 0.65,
        VigSize = 0.3,
        LightTech = "Future",
    },
    ["Dreamy Haze"] = {
        SkyPack = "Roblox Default",
        TimeOfDay = 9.5,
        VBright = 2.8,
        VExposure = 0.1,
        VAmbient = _A(150,140,170),
        VOutdoor = _A(215,195,225),
        VShift = _A(255,235,245),
        AtmDensity = 0.5,
        AtmHaze = 3.2,
        AtmGlare = 0.5,
        AtmColor = _A(245,225,245),
        AtmDecay = _A(210,185,240),
        CCTint = _A(255,240,250),
        CCSat = 0.25,
        CCContrast = -0.05,
        CCBright = 0.08,
        BloomI = 1.4,
        BloomS = 52,
        BloomT = 0.6,
        RaysI = 0.3,
        RaysS = 1,
        CloudsOn = true,
        CloudCover = 0.6,
        CloudColor = _A(255,235,250),
        DoFOn = true,
        DoFFar = 0.3,
        VigOn = true,
        VigStrength = 0.3,
        LightTech = "Future",
    },
}

local ShaderPresetNames = {
    "Photoreal Day",
    "Photoreal Golden Hour",
    "Photoreal Overcast",
    "Photoreal Dusk",
    "Photoreal Night",
    "Photoreal Ocean",
    "Neon Night",
    "Cyberpunk",
    "Toxic",
    "Vaporwave",
    "Blood Moon",
    "Morning Mist",
    "Cotton Candy",
    "Crimson Dusk",
    "Alien Planet",
    "Nebula",
    "Starfield",
    "Winter Sunrise",
    "Tropical Noon",
    "Cinematic Dusk",
    "Autumn",
    "Spring Bloom",
    "Desert Noon",
    "Mars",
    "Arctic Night",
    "Rainforest",
    "Sci-Fi Lab",
    "Horror",
    "Noir",
    "Sepia Memory",
    "Volcano",
    "Deep Sea",
    "Snowy Village",
    "Sakura Dusk",
    "Thunderstorm",
    "Aurora Night",
    "Moonlit Forest",
    "Retro Arcade",
    "Dust Storm",
    "Misty Mountains",
    "Cyber Rain",
    "Golden Savanna",
    "Frozen Lake",
    "Ember Night",
    "Eclipse",
    "Dreamy Haze",
}

local lxState = { saved = nil, generated = {}, connections = {}, sky = nil, rotation = 0 }
local lxEffectClasses = { Atmosphere = true, ColorCorrectionEffect = true, BloomEffect = true, SunRaysEffect = true, DepthOfFieldEffect = true, BlurEffect = true, Clouds = true }
local lxLightingProperties = { 'Brightness', 'ExposureCompensation', 'Ambient', 'OutdoorAmbient', 'ColorShift_Top', 'ColorShift_Bottom', 'GlobalShadows', 'FogColor', 'FogStart', 'FogEnd', 'EnvironmentDiffuseScale', 'EnvironmentSpecularScale', 'ShadowSoftness', 'ClockTime' }
local lxSkyProperties = { 'SkyboxBk', 'SkyboxDn', 'SkyboxFt', 'SkyboxLf', 'SkyboxRt', 'SkyboxUp', 'SunTextureId', 'MoonTextureId', 'StarCount', 'CelestialBodiesShown', 'SunAngularSize', 'MoonAngularSize', 'SkyboxOrientation' }
local lxWaterProperties = { 'WaterColor', 'WaterTransparency', 'WaterReflectance', 'WaterWaveSize', 'WaterWaveSpeed' }

local function lxClearTable(target)
    for key in pairs(target) do
        target[key] = nil
    end
end

local function lxCopy(source)
    local result = {}
    for key, value in pairs(source) do
        result[key] = value
    end
    return result
end

local function lxMerge(target, source)
    for key, value in pairs(source) do
        target[key] = value
    end
end

local function lxSet(object, key, value)
    if object == nil or value == nil then
        return
    end
    pcall(function()
        object[key] = value
    end)
end

local function lxSaveProperties(object, properties)
    local result = {}
    if object == nil then
        return result
    end
    for _, key in ipairs(properties) do
        pcall(function()
            result[key] = object[key]
        end)
    end
    return result
end

local function lxRestoreProperties(object, properties)
    if object == nil then
        return
    end
    for key, value in pairs(properties) do
        lxSet(object, key, value)
    end
end

local function lxAsset(value)
    if value == nil then
        return ''
    end
    local text = tostring(value)
    if text == '' then
        return ''
    end
    if text:match('^%d+$') then
        return 'rbxassetid://' .. text
    end
    return text
end

local function lxDisconnectAll()
    for _, connection in ipairs(lxState.connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end
    lxState.connections = {}
end

local function lxClearGenerated()
    lxDisconnectAll()
    for index = #lxState.generated, 1, -1 do
        local object = lxState.generated[index]
        pcall(function()
            object:Destroy()
        end)
        lxState.generated[index] = nil
    end
    lxState.sky = nil
end

local function lxBegin()
    if lxState.saved then
        return
    end
    local saved = {
        lighting = lxSaveProperties(lxLighting, lxLightingProperties),
        effects = {},
        clouds = {},
        water = lxSaveProperties(lxTerrain, lxWaterProperties),
    }
    for _, child in ipairs(lxLighting:GetChildren()) do
        if lxEffectClasses[child.ClassName] then
            table.insert(saved.effects, child)
            child.Parent = nil
        end
    end
    if lxTerrain then
        for _, child in ipairs(lxTerrain:GetChildren()) do
            if child:IsA('Clouds') then
                table.insert(saved.clouds, child)
                child.Parent = nil
            end
        end
    end
    local sky = lxLighting:FindFirstChildOfClass('Sky')
    local createdSky = false
    if not sky then
        sky = Instance.new('Sky')
        sky.Name = 'FTAP_Lunex_Sky'
        sky.Parent = lxLighting
        createdSky = true
    end
    saved.sky = sky
    saved.skyProperties = lxSaveProperties(sky, lxSkyProperties)
    saved.createdSky = createdSky
    lxState.saved = saved
    lxState.sky = sky
end

local function lxResetShader()
    lxClearGenerated()
    local saved = lxState.saved
    if not saved then
        return
    end
    lxRestoreProperties(lxLighting, saved.lighting)
    for _, object in ipairs(saved.effects) do
        pcall(function()
            object.Parent = lxLighting
        end)
    end
    if lxTerrain then
        for _, object in ipairs(saved.clouds) do
            pcall(function()
                object.Parent = lxTerrain
            end)
        end
    end
    lxRestoreProperties(saved.sky, saved.skyProperties)
    if saved.createdSky and saved.sky then
        pcall(function()
            saved.sky:Destroy()
        end)
    end
    lxRestoreProperties(lxTerrain, saved.water)
    lxState.saved = nil
    lxState.sky = nil
    lxState.rotation = 0
end

local function lxNew(className, name, properties, parent)
    local object = Instance.new(className)
    object.Name = name
    table.insert(lxState.generated, object)
    for key, value in pairs(properties) do
        lxSet(object, key, value)
    end
    object.Parent = parent
    return object
end

local function lxApplyVignette(values)
    if not values.VigOn or not lxPlayerGui then
        return
    end
    local gui = Instance.new('ScreenGui')
    gui.Name = 'FTAP_Lunex_Vignette'
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    table.insert(lxState.generated, gui)
    gui.Parent = lxPlayerGui
    local strength = math.clamp(tonumber(values.VigStrength) or 0.6, 0.05, 1)
    local size = math.clamp(tonumber(values.VigSize) or 0.25, 0.05, 0.5)
    local color = values.VigColor or _A(0, 0, 0)
    local transparency = 1 - strength
    local definitions = {
        { UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, size, 0), 90 },
        { UDim2.new(0, 0, 1 - size, 0), UDim2.new(1, 0, size, 0), 90 },
        { UDim2.new(0, 0, 0, 0), UDim2.new(size, 0, 1, 0), 0 },
        { UDim2.new(1 - size, 0, 0, 0), UDim2.new(size, 0, 1, 0), 0 },
    }
    for index, definition in ipairs(definitions) do
        local frame = Instance.new('Frame')
        frame.Name = 'Vignette' .. index
        frame.BorderSizePixel = 0
        frame.BackgroundColor3 = color
        frame.Position = definition[1]
        frame.Size = definition[2]
        frame.Parent = gui
        local gradient = Instance.new('UIGradient')
        gradient.Rotation = definition[3]
        gradient.Transparency = NumberSequence.new(transparency, 1)
        gradient.Parent = frame
    end
end

local function lxApplyShader(presetName)
    local preset = ShaderPresets[presetName]
    if not preset then
        error('Unknown shader preset: ' .. tostring(presetName), 2)
    end
    lxBegin()
    lxClearGenerated()
    local values = lxCopy(ShaderDefaults)
    lxMerge(values, ShaderExtraDefaults)
    lxMerge(values, preset)
    lxSet(lxLighting, 'ClockTime', values.TimeOfDay)
    lxSet(lxLighting, 'Brightness', values.VBright)
    lxSet(lxLighting, 'ExposureCompensation', values.VExposure)
    if values.VFullbright then
        lxSet(lxLighting, 'Ambient', Color3.new(1, 1, 1))
        lxSet(lxLighting, 'OutdoorAmbient', Color3.new(1, 1, 1))
    else
        lxSet(lxLighting, 'Ambient', values.VAmbient)
        lxSet(lxLighting, 'OutdoorAmbient', values.VOutdoor)
    end
    if not values.VRainbow then
        lxSet(lxLighting, 'ColorShift_Top', values.VShift)
    end
    lxSet(lxLighting, 'GlobalShadows', values.VShadows)
    lxSet(lxLighting, 'EnvironmentDiffuseScale', values.VEnvDiff)
    lxSet(lxLighting, 'EnvironmentSpecularScale', values.VEnvSpec)
    lxSet(lxLighting, 'ShadowSoftness', values.VSoft)
    if values.VFogOn then
        lxSet(lxLighting, 'FogColor', values.FogColor)
        lxSet(lxLighting, 'FogStart', values.FogStart)
        lxSet(lxLighting, 'FogEnd', values.FogEnd)
    else
        lxSet(lxLighting, 'FogColor', lxState.saved.lighting.FogColor)
        lxSet(lxLighting, 'FogStart', lxState.saved.lighting.FogStart)
        lxSet(lxLighting, 'FogEnd', lxState.saved.lighting.FogEnd)
    end
    if values.LightTech and values.LightTech ~= 'Default' and Enum.Technology and Enum.Technology[values.LightTech] then
        pcall(function()
            sethiddenproperty(lxLighting, 'Technology', Enum.Technology[values.LightTech])
        end)
    end
    lxNew('Atmosphere', 'FTAP_Lunex_Atmosphere', {
        Density = values.AtmDensity,
        Offset = values.AtmOffset,
        Haze = values.AtmHaze,
        Glare = values.AtmGlare,
        Color = values.AtmColor,
        Decay = values.AtmDecay,
    }, values.AtmOn and lxLighting or nil)
    lxNew('ColorCorrectionEffect', 'FTAP_Lunex_ColorCorrection', {
        Enabled = values.CCOn,
        Brightness = values.CCBright,
        Contrast = values.CCContrast,
        Saturation = values.CCSat,
        TintColor = values.CCTint,
    }, lxLighting)
    lxNew('BloomEffect', 'FTAP_Lunex_Bloom', {
        Enabled = values.BloomOn,
        Intensity = values.BloomI,
        Size = values.BloomS,
        Threshold = values.BloomT,
    }, lxLighting)
    lxNew('SunRaysEffect', 'FTAP_Lunex_SunRays', {
        Enabled = values.RaysOn,
        Intensity = values.RaysI,
        Spread = values.RaysS,
    }, lxLighting)
    lxNew('DepthOfFieldEffect', 'FTAP_Lunex_DepthOfField', {
        Enabled = values.DoFOn,
        FocusDistance = values.DoFDist,
        InFocusRadius = values.DoFRadius,
        NearIntensity = values.DoFNear,
        FarIntensity = values.DoFFar,
    }, lxLighting)
    if values.BlurOn then
        lxNew('BlurEffect', 'FTAP_Lunex_Blur', { Size = values.BlurSize }, lxLighting)
    end
    local sky = lxState.sky
    if sky and values.SkyOn ~= false then
        local pack = SkyPacks[values.SkyPack] or {}
        for _, face in ipairs({ 'Bk', 'Dn', 'Ft', 'Lf', 'Rt', 'Up' }) do
            lxSet(sky, 'Skybox' .. face, lxAsset(pack[face]))
        end
        local sunTexture = lxAsset(pack.Sun or values.SkySunTex)
        local moonTexture = lxAsset(values.SkyMoonTex)
        if sunTexture == '' then
            sunTexture = 'rbxasset://sky/sun.jpg'
        end
        if moonTexture == '' then
            moonTexture = 'rbxasset://sky/moon.jpg'
        end
        lxSet(sky, 'SunTextureId', sunTexture)
        lxSet(sky, 'MoonTextureId', moonTexture)
        lxSet(sky, 'StarCount', values.SkyStars)
        lxSet(sky, 'CelestialBodiesShown', values.SkyBodies)
        lxSet(sky, 'SunAngularSize', values.SkySun)
        lxSet(sky, 'MoonAngularSize', values.SkyMoon)
        lxSet(sky, 'SkyboxOrientation', Vector3.new(values.SkyRotX or 0, values.SkyRotY or 0, values.SkyRotZ or 0))
        if values.SkyAutoRot and lxRunService then
            table.insert(lxState.connections, lxRunService.Heartbeat:Connect(function(deltaTime)
                if not lxState.sky then
                    return
                end
                lxState.rotation = (lxState.rotation + deltaTime * 3) % 360
                lxSet(lxState.sky, 'SkyboxOrientation', Vector3.new(values.SkyRotX or 0, ((values.SkyRotY or 0) + lxState.rotation) % 360, values.SkyRotZ or 0))
            end))
        end
    end
    if values.CloudsOn and lxTerrain then
        lxNew('Clouds', 'FTAP_Lunex_Clouds', {
            Cover = values.CloudCover,
            Density = values.CloudDensity,
            Color = values.CloudColor,
            Enabled = true,
        }, lxTerrain)
    end
    if values.WaterOn and lxTerrain then
        lxSet(lxTerrain, 'WaterColor', values.WaterColor)
        lxSet(lxTerrain, 'WaterTransparency', values.WaterTrans)
        lxSet(lxTerrain, 'WaterReflectance', values.WaterRefl)
        lxSet(lxTerrain, 'WaterWaveSize', values.WaterWave)
        lxSet(lxTerrain, 'WaterWaveSpeed', values.WaterSpeed)
    else
        lxRestoreProperties(lxTerrain, lxState.saved.water)
    end
    lxApplyVignette(values)
    if values.VRainbow and lxRunService then
        table.insert(lxState.connections, lxRunService.Heartbeat:Connect(function()
            lxSet(lxLighting, 'ColorShift_Top', Color3.fromHSV((tick() % 8) / 8, 0.7, 1))
        end))
    end
    print('Applied shader: ' .. tostring(presetName))
    return true
end

function ApplyShader(presetName)
    return lxApplyShader(presetName)
end
function ResetShader()
    return lxResetShader()
end
ApplyShader("Cyberpunk")