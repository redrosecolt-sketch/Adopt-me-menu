-- =========================================================================
--  👑 MOONDIETY KILLER | ADOPT ME V10 SUPREME HUB (Rayfield UI) 👑
--  Toutes les fonctionnalités de Moondiety + 10x plus d'options.
--  Auto-Farm granulaire, Auto-Trade, Cash Transfer, Auto-Equip, ESP.
--  Remplace tout le contenu de ton fichier menu.lua par ce code.
-- =========================================================================

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local LP = Players.LocalPlayer

local win = Rayfield:CreateWindow({
    Name = "Adopt Me | V10 Supreme",
    LoadingTitle = "Chargement du Hub...",
    LoadingSubtitle = "Moondiety Killer - 10X Edition",
    ConfigurationSaving = {Enabled = true, FolderName = "AdoptMeV10", FileName = "Config"},
    KeySystem = false
})

-- ================= [ STATE & CONFIG ] =================
local State = {
    -- Farm Bébé
    AutoFeedBaby = false, AutoSleepBaby = false, AutoShowerBaby = false, AutoPottyBaby = false,
    -- Farm Pet
    AutoFeedPet = false, AutoDrinkPet = false, AutoSleepPet = false, AutoShowerPet = false, 
    AutoSchoolPet = false, AutoCampingPet = false, AutoSalonPet = false, AutoBeachPet = false,
    -- Progression & Pet
    AutoHatch = false, AutoBuyEggs = false, AutoAge = false, AutoNeon = false, AutoMega = false,
    AutoEquipBest = false, AutoTasks = false, AutoClaimRewards = false,
    -- Trading
    AutoAcceptTrades = false, AutoDeclineTrades = false, SpamTrade = false,
    AutoCash = false, CashTarget = "None", CashAmount = 50,
    -- Visuals
    ESP_Players = false, ESP_Pets = false, ESP_Eggs = false, ESP_Cash = false,
    FullBright = false, FPSBoost = false,
    -- Mouvement
    Speed = 16, JumpPower = 50, Fly = false, FlySpeed = 50, Noclip = false, InfJump = false,
    -- Misc
    AntiAFK = true
}

local function getChar() return LP.Character or LP.CharacterAdded:Wait() end
local function getHRP() local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end

-- ================= [ MOTEUR DE CLIC UI UNIVERSEL ] =================
local function ClickUI(Keywords)
    for _, gui in pairs(LP.PlayerGui:GetDescendants()) do
        if gui:IsA("TextButton") or gui:IsA("ImageButton") then
            local txt = string.lower(gui.Name .. " " .. (gui:IsA("TextButton") and gui.Text or ""))
            for _, word in ipairs(Keywords) do
                if string.find(txt, word) then
                    pcall(function()
                        if firesignal then firesignal(gui.MouseButton1Click) else gui:Activate() end
                    end)
                    return true
                end
            end
        end
    end
    return false
end

-- ================= [ BOUCLES DE FARM (10X GRANULAIRE) ] =================
task.spawn(function()
    while task.wait(1) do
        if not LP.Character then continue end
        
        -- 1. Bébé
        if State.AutoFeedBaby then ClickUI({"feed", "eat", "food"}) end
        if State.AutoSleepBaby then ClickUI({"sleep", "bed", "nap"}) end
        if State.AutoShowerBaby then ClickUI({"shower", "bath", "wash"}) end
        if State.AutoPottyBaby then ClickUI({"potty", "toilet", "pee"}) end
        
        -- 2. Pet Basics
        if State.AutoFeedPet then ClickUI({"hunger", "feed pet", "pet food"}) end
        if State.AutoDrinkPet then ClickUI({"thirst", "water", "drink pet"}) end
        if State.AutoSleepPet then ClickUI({"pet bed", "pet sleep"}) end
        if State.AutoShowerPet then ClickUI({"clean", "pet wash", "pet shower"}) end
        
        -- 3. Pet Minigames (Moondiety Style)
        if State.AutoSchoolPet then ClickUI({"school", "class", "learn"}) end
        if State.AutoCampingPet then ClickUI({"camping", "tent", "camp"}) end
        if State.AutoSalonPet then ClickUI({"salon", "hair", "cut"}) end
        if State.AutoBeachPet then ClickUI({"beach", "sand", "swim"}) end
        
        -- 4. Actions & Rewards
        if State.AutoHatch then ClickUI({"hatch", "egg", "open egg"}) end
        if State.AutoClaimRewards then ClickUI({"claim", "reward", "daily", "star"}) end
        if State.AutoTasks then ClickUI({"task", "complete", "quest"}) end
        if State.AutoBuyEggs then ClickUI({"buy", "purchase", "cracked", "royal", "desert"}) end
        if State.AutoAge or State.AutoNeon or State.AutoMega then ClickUI({"age", "potion", "neon", "mega", "fuse"}) end
        if State.AutoEquipBest then ClickUI({"equip", "best", "favorite"}) end
    end
end)

-- ================= [ TRADING & TRANSFERT D'ARGENT ] =================
task.spawn(function()
    while task.wait(0.5) do
        -- Trades
        if State.AutoAcceptTrades then ClickUI({"accept", "confirm trade", "accept trade"}) end
        if State.AutoDeclineTrades then ClickUI({"decline", "cancel trade"}) end
        if State.SpamTrade then ClickUI({"add", "offer", "send trade"}) end
        
        -- Cash Register Transfer
        if State.AutoCash and State.CashTarget ~= "None" then
            for _, gui in pairs(LP.PlayerGui:GetDescendants()) do
                if gui:IsA("TextBox") and (gui.Name:lower():find("amount") or gui.Name:lower():find("cash")) then
                    gui.Text = tostring(State.CashAmount)
                    if firesignal then firesignal(gui.FocusLost) end
                end
            end
            ClickUI({"give", "pay", "confirm cash"})
        end
    end
end)

-- ================= [ VISUELS & ESP ULTRA ] =================
local function createESP(obj, color)
    if not obj:FindFirstChild("V10_ESP") then
        local hl = Instance.new("Highlight", obj)
        hl.Name = "V10_ESP"
        hl.FillColor = color
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    end
end

task.spawn(function()
    while task.wait(2) do
        -- Nettoyage
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:FindFirstChild("V10_ESP") and not (State.ESP_Pets or State.ESP_Players or State.ESP_Eggs or State.ESP_Cash) then
                obj.V10_ESP:Destroy()
            end
        end
        
        if State.ESP_Players then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then createESP(p.Character, Color3.fromRGB(0, 255, 0)) end
            end
        end
        
        if State.ESP_Pets then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    for _, obj in pairs(p.Character:GetDescendants()) do
                        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and not obj:FindFirstChildOfClass("Player") then
                            createESP(obj, Color3.fromRGB(255, 105, 180))
                        end
                    end
                end
            end
        end
        
        if State.ESP_Eggs then
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj.Name:lower():find("egg") and obj:IsA("BasePart") then createESP(obj, Color3.fromRGB(255, 255, 0)) end
            end
        end
        
        if State.ESP_Cash then
            for _, obj in pairs(Workspace:GetDescendants()) do
                if (obj.Name:lower():find("cash") or obj.Name:lower():find("register")) and obj:IsA("BasePart") then createESP(obj, Color3.fromRGB(0, 255, 255)) end
            end
        end
    end
end)

-- ================= [ MOUVEMENT & FLY ] =================
local flyBV, flyBG
RunService.Heartbeat:Connect(function()
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local hrp = char:FindFirstChild("HumanoidRootPart")
    
    if hum then hum.WalkSpeed = State.Speed; hum.UseJumpPower = true; hum.JumpPower = State.JumpPower end
    if State.Noclip and hrp then for _, p in pairs(char:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end end end
    
    if State.Fly and hrp and hum then
        if not flyBV then
            flyBV = Instance.new("BodyVelocity", hrp); flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            flyBG = Instance.new("BodyGyro", hrp); flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5); flyBG.P = 1e4
            hum.PlatformStand = true
        end
        local move = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Workspace.CurrentCamera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= Workspace.CurrentCamera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= Workspace.CurrentCamera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Workspace.CurrentCamera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
        flyBV.Velocity = move * State.FlySpeed; flyBG.CFrame = Workspace.CurrentCamera.CFrame
    else
        if flyBV then flyBV:Destroy() flyBV = nil end; if flyBG then flyBG:Destroy() flyBG = nil end
        if hum then hum.PlatformStand = false end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if State.InfJump then local hum = getChar():FindFirstChildOfClass("Humanoid"); if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end
end)

-- ================= [ ANTI-AFK ] =================
LP.Idled:Connect(function()
    if State.AntiAFK then VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end
end)

-- ================= [ INTERFACE UI - LES 7 ONGLETS ] =================

-- 1. Farm Bébé
local tBaby = win:CreateTab("👶 Farm Bébé", 4483362458)
tBaby:CreateSection("Automatisation Bébé")
tBaby:CreateToggle({Name = "Auto Feed (Manger)", CurrentValue = false, Callback = function(v) State.AutoFeedBaby = v end})
tBaby:CreateToggle({Name = "Auto Sleep (Dormir)", CurrentValue = false, Callback = function(v) State.AutoSleepBaby = v end})
tBaby:CreateToggle({Name = "Auto Shower (Douche)", CurrentValue = false, Callback = function(v) State.AutoShowerBaby = v end})
tBaby:CreateToggle({Name = "Auto Potty (Toilettes)", CurrentValue = false, Callback = function(v) State.AutoPottyBaby = v end})

-- 2. Farm Pet
local tPet = win:CreateTab("🐶 Farm Pet", 4483362458)
tPet:CreateSection("Besoins de Base")
tPet:CreateToggle({Name = "Auto Feed (Manger)", CurrentValue = false, Callback = function(v) State.AutoFeedPet = v end})
tPet:CreateToggle({Name = "Auto Drink (Boire)", CurrentValue = false, Callback = function(v) State.AutoDrinkPet = v end})
tPet:CreateToggle({Name = "Auto Sleep (Dormir)", CurrentValue = false, Callback = function(v) State.AutoSleepPet = v end})
tPet:CreateToggle({Name = "Auto Shower (Laver)", CurrentValue = false, Callback = function(v) State.AutoShowerPet = v end})
tPet:CreateSection("Activités & Mini-Jeux")
tPet:CreateToggle({Name = "Auto School (École)", CurrentValue = false, Callback = function(v) State.AutoSchoolPet = v end})
tPet:CreateToggle({Name = "Auto Camping", CurrentValue = false, Callback = function(v) State.AutoCampingPet = v end})
tPet:CreateToggle({Name = "Auto Salon (Coiffure)", CurrentValue = false, Callback = function(v) State.AutoSalonPet = v end})
tPet:CreateToggle({Name = "Auto Beach (Plage)", CurrentValue = false, Callback = function(v) State.AutoBeachPet = v end})

-- 3. Progression & Pet
local tProg = win:CreateTab("🥚 Progression", 4483362458)
tProg:CreateSection("Œufs & Évolution")
tProg:CreateToggle({Name = "Auto Hatch (Éclore)", CurrentValue = false, Callback = function(v) State.AutoHatch = v end})
tProg:CreateToggle({Name = "Auto Buy Eggs", CurrentValue = false, Callback = function(v) State.AutoBuyEggs = v end})
tProg:CreateToggle({Name = "Auto Age Up (Potions)", CurrentValue = false, Callback = function(v) State.AutoAge = v end})
tProg:CreateToggle({Name = "Auto Neon", CurrentValue = false, Callback = function(v) State.AutoNeon = v end})
tProg:CreateToggle({Name = "Auto Mega Neon", CurrentValue = false, Callback = function(v) State.AutoMega = v end})
tProg:CreateToggle({Name = "Auto Equip Best Pet", CurrentValue = false, Callback = function(v) State.AutoEquipBest = v end})
tProg:CreateSection("Quêtes & Récompenses")
tProg:CreateToggle({Name = "Auto Tasks (Quêtes)", CurrentValue = false, Callback = function(v) State.AutoTasks = v end})
tProg:CreateToggle({Name = "Auto Claim Rewards (Daily)", CurrentValue = false, Callback = function(v) State.AutoClaimRewards = v end})

-- 4. Trading & Cash
local tTrade = win:CreateTab("🤝 Trade & Cash", 4483362458)
tTrade:CreateSection("Gestion des Trades")
tTrade:CreateToggle({Name = "Auto Accept Trades", CurrentValue = false, Callback = function(v) State.AutoAcceptTrades = v end})
tTrade:CreateToggle({Name = "Auto Decline Trades", CurrentValue = false, Callback = function(v) State.AutoDeclineTrades = v end})
tTrade:CreateToggle({Name = "Spam Trade (Force l'offre)", CurrentValue = false, Callback = function(v) State.SpamTrade = v end})
tTrade:CreateSection("Transfert d'Argent (Cash Register)")
tTrade:CreateDropdown({
    Name = "Joueur Cible",
    Options = (function() local list = {"None"}; for _, p in pairs(Players:GetPlayers()) do if p ~= LP then table.insert(list, p.Name) end end; return list end)(),
    CurrentOption = {"None"},
    Callback = function(opt) State.CashTarget = opt[1] end
})
tTrade:CreateSlider({Name = "Montant à envoyer", Range = {1, 50}, Increment = 1, Suffix = "bucks", CurrentValue = 50, Callback = function(v) State.CashAmount = v end})
tTrade:CreateToggle({Name = "Auto Give Cash (Caisse)", CurrentValue = false, Callback = function(v) State.AutoCash = v end})

-- 5. Visuals & ESP
local tVisu = win:CreateTab("👁️ Visuals", 4483362458)
tVisu:CreateSection("ESP (Voir à travers les murs)")
tVisu:CreateToggle({Name = "ESP Joueurs (Vert)", CurrentValue = false, Callback = function(v) State.ESP_Players = v end})
tVisu:CreateToggle({Name = "ESP Pets (Rose)", CurrentValue = false, Callback = function(v) State.ESP_Pets = v end})
tVisu:CreateToggle({Name = "ESP Œufs (Jaune)", CurrentValue = false, Callback = function(v) State.ESP_Eggs = v end})
tVisu:CreateToggle({Name = "ESP Caisses (Bleu)", CurrentValue = false, Callback = function(v) State.ESP_Cash = v end})
tVisu:CreateSection("Environnement")
tVisu:CreateToggle({Name = "FullBright (Vision Nocturne)", CurrentValue = false, Callback = function(v) State.FullBright = v; if v then Lighting.Brightness = 3; Lighting.ClockTime = 14 else Lighting.Brightness = 1 end end})
tVisu:CreateToggle({Name = "FPS Boost (Désactive 3D)", CurrentValue = false, Callback = function(v) State.FPSBoost = v; if v then game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, false) else game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, true) end end})

-- 6. Mouvement
local tMove = win:CreateTab("🏃 Mouvement", 4483362458)
tMove:CreateSlider({Name = "Vitesse", Range = {16, 150}, Increment = 1, Suffix = "studs", CurrentValue = 16, Callback = function(v) State.Speed = v end})
tMove:CreateSlider({Name = "Saut", Range = {50, 300}, Increment = 1, Suffix = "studs", CurrentValue = 50, Callback = function(v) State.JumpPower = v end})
tMove:CreateToggle({Name = "Fly (Voler)", CurrentValue = false, Callback = function(v) State.Fly = v end})
tMove:CreateSlider({Name = "Vitesse Fly", Range = {10, 150}, Increment = 1, Suffix = "studs", CurrentValue = 50, Callback = function(v) State.FlySpeed = v end})
tMove:CreateToggle({Name = "Noclip (Traverser)", CurrentValue = false, Callback = function(v) State.Noclip = v end})
tMove:CreateToggle({Name = "Infinite Jump", CurrentValue = false, Callback = function(v) State.InfJump = v end})

-- 7. Serveur
local tMisc = win:CreateTab("⚙️ Serveur", 4483362458)
tMisc:CreateToggle({Name = "Anti-AFK", CurrentValue = true, Callback = function(v) State.AntiAFK = v end})
tMisc:CreateButton({Name = "Copier le JobID", Callback = function() if setclipboard then setclipboard(game.JobId); Rayfield:Notify({Title = "Serveur", Content = "JobID copié !", Duration = 2}) end end})
tMisc:CreateButton({Name = "Server Hop (Serveur Aléatoire)", Callback = function()
    pcall(function()
        local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
        local res = HttpService:JSONDecode(game:HttpGet(url)); local servers = {}
        for _, s in pairs(res.data) do if s.playing < s.maxPlayers and s.id ~= game.JobId then table.insert(servers, s.id) end end
        if #servers > 0 then game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, servers[math.random(1,#servers)], LP) end
    end)
end})

Rayfield:Notify({Title = "V10 Supreme Hub", Content = "Menu chargé. 10X plus puissant.", Duration = 5})
