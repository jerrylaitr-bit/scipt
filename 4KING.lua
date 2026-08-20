-- Mahanakhon War - Rayfield UI Script
-- ใช้ข้อมูลจาก ReplicatedStorage Dump (PlaceId: 123727621107421)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HRP = Character:WaitForChild("HumanoidRootPart")

-- โหลด Rayfield UI
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "👑 4 KING - Mahanakhon War",
    LoadingTitle = "กำลังโหลดระบบ...",
    LoadingSubtitle = "by NBTHUB | ไทย",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "MahanakhonWar",
        FileName = "Config"
    },
    Discord = {
        Enabled = false,
        Invite = "",
        RememberJoins = true
    },
    KeySystem = false
})

-- ==================== ตัวแปรหลัก ====================
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local CombatRemotes = Remotes:WaitForChild("CombatRemotes")

-- Remote Events/Functions หลัก
local RemoteEvents = {
    -- เงิน/ไอเทม
    RequestDropBaht = Remotes:WaitForChild("RequestDropBaht"),
    MoneyPopup = Remotes:WaitForChild("MoneyPopup"),
    
    -- ร้านค้า
    ShopBuyRequest = Remotes:WaitForChild("ShopBuyRequest"),
    ShopCatalogRequest = Remotes:WaitForChild("ShopCatalogRequest"),
    QuickShopRequest = Remotes:WaitForChild("QuickShopRequest"),
    
    -- อาหาร
    FoodNotifyEvent = Remotes:WaitForChild("FoodNotifyEvent"),
    FoodHealFX = Remotes:WaitForChild("FoodHealFX"),
    FoodHealEffectEvent = Remotes:WaitForChild("FoodHealEffectEvent"),
    
    -- ต่อสู้
    DamageNumberEvent = CombatRemotes:WaitForChild("DamageNumberEvent"),
    PlayerHitEffectEvent = CombatRemotes:WaitForChild("PlayerHitEffectEvent"),
    LowHealthWarningEvent = CombatRemotes:WaitForChild("LowHealthWarningEvent"),
    MeleeHitConfirmEvent = CombatRemotes:WaitForChild("MeleeHitConfirmEvent"),
    MeleeHitEvent = ReplicatedStorage:WaitForChild("MeleeHitEvent"),
    
    -- ปืน
    SimpleGunFire = Remotes:WaitForChild("SimpleGunFire"),
    SimpleGunReload = Remotes:WaitForChild("SimpleGunReload"),
    SimpleGunHit = Remotes:WaitForChild("SimpleGunHit"),
    SimpleGunAmmo = Remotes:WaitForChild("SimpleGunAmmo"),
    SimpleGunEquip = Remotes:WaitForChild("SimpleGunEquip"),
    SimpleGunMuzzle = Remotes:WaitForChild("SimpleGunMuzzle"),
    SimpleGunTracer = Remotes:WaitForChild("SimpleGunTracer"),
    AimTelemetry = Remotes:WaitForChild("AimTelemetry"),
    
    -- ปล้น/อาชีพ
    RobberyRewardEvent = Remotes:WaitForChild("RobberyRewardEvent"),
    DeliveryJobEvent = Remotes:WaitForChild("DeliveryJobEvent"),
    HitmanJobAction = Remotes:WaitForChild("HitmanJobAction"),
    HitmanJobUpdate = Remotes:WaitForChild("HitmanJobUpdate"),
    BlackJobRemote = Remotes:WaitForChild("BlackJobRemote"),
    BlackJobBagRemote = Remotes:WaitForChild("BlackJobBagRemote"),
    BlackJobWorkbenchRemote = Remotes:WaitForChild("BlackJobWorkbenchRemote"),
    BlackJobWorkbenchEvent = Remotes:WaitForChild("BlackJobWorkbenchEvent"),
    
    -- ตกปลา
    FishingStartEvent = Remotes:WaitForChild("FishingStartEvent"),
    FishingResultEvent = Remotes:WaitForChild("FishingResultEvent"),
    FishingNotifyEvent = Remotes:WaitForChild("FishingNotifyEvent"),
    
    -- ศัตรู/บอส
    EnemyHitEffectEvent = Remotes:WaitForChild("EnemyHitEffectEvent"),
    EnemyRewardNotifyEvent = Remotes:WaitForChild("EnemyRewardNotifyEvent"),
    BossEvent = Remotes:WaitForChild("BossEvent"),
    BossRateInfoRequest = Remotes:WaitForChild("BossRateInfoRequest"),
    BossCrystalUpdate = Remotes:WaitForChild("BossCrystalUpdate"),
    BossCrystalShopRequest = Remotes:WaitForChild("BossCrystalShopRequest"),
    BossCrystalShopUpdate = Remotes:WaitForChild("BossCrystalShopUpdate"),
    
    -- สัตว์เลี้ยง
    PetEvent = Remotes:WaitForChild("PetEvent"),
    PetTraitEvent = Remotes:WaitForChild("PetTraitEvent"),
    PetRateInfoRequest = Remotes:WaitForChild("PetRateInfoRequest"),
    LimitedPetGachaEvent = Remotes:WaitForChild("LimitedPetGachaEvent"),
    
    -- กาชา/สุ่ม
    RingGachaRequestEvent = Remotes:WaitForChild("RingGachaRequestEvent"),
    RingGachaResultEvent = Remotes:WaitForChild("RingGachaResultEvent"),
    RingGachaStateEvent = Remotes:WaitForChild("RingGachaStateEvent"),
    RingGachaOpenEvent = Remotes:WaitForChild("RingGachaOpenEvent"),
    PendantGachaRequestEvent = Remotes:WaitForChild("PendantGachaRequestEvent"),
    PendantGachaResultEvent = Remotes:WaitForChild("PendantGachaResultEvent"),
    PendantGachaStateEvent = Remotes:WaitForChild("PendantGachaStateEvent"),
    PendantGachaOpenEvent = Remotes:WaitForChild("PendantGachaOpenEvent"),
    CritNecklaceGachaRequestEvent = Remotes:WaitForChild("CritNecklaceGachaRequestEvent"),
    CritNecklaceGachaResultEvent = Remotes:WaitForChild("CritNecklaceGachaResultEvent"),
    CritNecklaceGachaStateEvent = Remotes:WaitForChild("CritNecklaceGachaStateEvent"),
    CritNecklaceGachaOpenEvent = Remotes:WaitForChild("CritNecklaceGachaOpenEvent"),
    MysteryCrateOpen = Remotes:WaitForChild("MysteryCrateOpen"),
    MysteryCrateReward = Remotes:WaitForChild("MysteryCrateReward"),
    GoldenboxRollEvent = Remotes:WaitForChild("GoldenboxRollEvent"),
    
    -- อาวุธ/ตู้เซฟ
    WeaponEnhanceRequest = Remotes:WaitForChild("WeaponEnhanceRequest"),
    WeaponEnhancePush = Remotes:WaitForChild("WeaponEnhancePush"),
    WeaponSellAction = Remotes:WaitForChild("WeaponSellAction"),
    WeaponSellEvent = Remotes:WaitForChild("WeaponSellEvent"),
    GunSafeStoreGun = Remotes:WaitForChild("GunSafeStoreGun"),
    GunSafeWithdrawGun = Remotes:WaitForChild("GunSafeWithdrawGun"),
    GunSafeBuyBahtSlot = Remotes:WaitForChild("GunSafeBuyBahtSlot"),
    GunSafeBuyRobuxSlot = Remotes:WaitForChild("GunSafeBuyRobuxSlot"),
    GunSafeOpen = Remotes:WaitForChild("GunSafeOpen"),
    GunSafeRequestData = Remotes:WaitForChild("GunSafeRequestData"),
    GunLootOpen = Remotes:WaitForChild("GunLootOpen"),
    GunLootTake = Remotes:WaitForChild("GunLootTake"),
    GunSellOpen = Remotes:WaitForChild("GunSellOpen"),
    GunSellRequestData = Remotes:WaitForChild("GunSellRequestData"),
    GunSellSellGun = Remotes:WaitForChild("GunSellSellGun"),
    
    -- PvP/Arena
    ArenaPvPRemote = Remotes:WaitForChild("ArenaPvPRemote"),
    BattleRoyaleEventRemote = Remotes:WaitForChild("BattleRoyaleEventRemote"),
    
    -- กิลด์/แก๊ง
    GuildAction = Remotes:WaitForChild("GuildAction"),
    GangAction = Remotes:WaitForChild("GangAction"),
    GuildUpdate = Remotes:WaitForChild("GuildUpdate"),
    GangUpdate = Remotes:WaitForChild("GangUpdate"),
    
    -- อื่นๆ
    AirDrop_Loot = Remotes:WaitForChild("AirDrop_Loot"),
    AirDrop_Announce = Remotes:WaitForChild("AirDrop_Announce"),
    CashboxEventRemote = Remotes:WaitForChild("CashboxEventRemote"),
    DailyLoginRewardRemote = Remotes:WaitForChild("DailyLoginRewardRemote"),
    EmoteAction = Remotes:WaitForChild("EmoteAction"),
    PartyAction = Remotes:WaitForChild("PartyAction"),
    PartyUpdate = Remotes:WaitForChild("PartyUpdate"),
    PartyInvite = Remotes:WaitForChild("PartyInvite"),
    TitleAction = Remotes:WaitForChild("TitleAction"),
    TitleUpdate = Remotes:WaitForChild("TitleUpdate"),
    SchoolChangeAsk = Remotes:WaitForChild("SchoolChangeAsk"),
    SchoolChangeConfirm = Remotes:WaitForChild("SchoolChangeConfirm"),
    SchoolChangeResult = Remotes:WaitForChild("SchoolChangeResult"),
    Pok9Open = Remotes:WaitForChild("Pok9Open"),
    Pok9Action = Remotes:WaitForChild("Pok9Action"),
    CardMatchOpen = Remotes:WaitForChild("CardMatchOpen"),
    CardMatchAction = Remotes:WaitForChild("CardMatchAction"),
    TreasureBoxOpen = Remotes:WaitForChild("TreasureBoxOpen"),
    TreasureBoxAction = Remotes:WaitForChild("TreasureBoxAction"),
    DiamondMineOpen = Remotes:WaitForChild("DiamondMineOpen"),
    DiamondMineAction = Remotes:WaitForChild("DiamondMineAction"),
    HerbBuyerNPCOpen = Remotes:WaitForChild("HerbBuyerNPCOpen"),
    HerbBuyerNPCAction = Remotes:WaitForChild("HerbBuyerNPCAction"),
    HerbPillCraftOpen = Remotes:WaitForChild("HerbPillCraftOpen"),
    HerbPillCraftAction = Remotes:WaitForChild("HerbPillCraftAction"),
    BountyBoardOpenRemote = Remotes:WaitForChild("BountyBoardOpenRemote"),
    SitSeatExitRemote = Remotes:WaitForChild("SitSeatExitRemote"),
    NormalToolToggleRemote = Remotes:WaitForChild("NormalToolToggleRemote"),
    GamePassToolToggleRemote = Remotes:WaitForChild("GamePassToolToggleRemote"),
    SprayWallNotifyEvent = Remotes:WaitForChild("SprayWallNotifyEvent"),
    SkateboardRemote = Remotes:WaitForChild("SkateboardRemote"),
    BicycleRemote = Remotes:WaitForChild("BicycleRemote"),
    SpeakerEvent = Remotes:WaitForChild("SpeakerEvent"),
    SecretMerchantRemote = Remotes:WaitForChild("SecretMerchantRemote"),
    SafeZoneNotify = Remotes:WaitForChild("SafeZoneNotify"),
    NewbieBuffNotify = Remotes:WaitForChild("NewbieBuffNotify"),
    CandyEvent = Remotes:WaitForChild("CandyEvent"),
    CandyAction = Remotes:WaitForChild("CandyAction"),
    PoisonCandyEvent = Remotes:WaitForChild("PoisonCandyEvent"),
    BattlePassEvent = Remotes:WaitForChild("BattlePassEvent"),
    SpawnLootVisualEvent = Remotes:WaitForChild("SpawnLootVisualEvent"),
    DayNightEvent = Remotes:WaitForChild("DayNightEvent"),
    GlobalAnnounce = Remotes:WaitForChild("GlobalAnnounce"),
    JoinDekBanEvent = Remotes:WaitForChild("JoinDekBanEvent"),
    BankRobberyAnnounce = Remotes:WaitForChild("BankRobberyAnnounce"),
    BankDamageFlash = Remotes:WaitForChild("BankDamageFlash"),
    SinKarmaSubtitle = Remotes:WaitForChild("SinKarmaSubtitle"),
    LifeStealNumberEvent = ReplicatedStorage:WaitForChild("LifeStealNumberEvent"),
    CriticalHitEvent = ReplicatedStorage:WaitForChild("CriticalHitEvent"),
    VisualEvent = ReplicatedStorage:WaitForChild("VisualEvent"),
    ZoneAnnounceEvent = ReplicatedStorage:WaitForChild("ZoneAnnounceEvent"),
    KillFeedEvent = ReplicatedStorage:WaitForChild("KillFeedEvent"),
    TeamSelectEvent = ReplicatedStorage:WaitForChild("TeamSelectEvent"),
    TeamSelectResult = ReplicatedStorage:WaitForChild("TeamSelectResult"),
    Rank_OpenGui = ReplicatedStorage:WaitForChild("Rank_OpenGui"),
    Rank_RequestPromote = ReplicatedStorage:WaitForChild("Rank_RequestPromote"),
    Rank_PromoteResult = ReplicatedStorage:WaitForChild("Rank_PromoteResult"),
    FavoritePromptRemote = ReplicatedStorage:WaitForChild("FavoritePromptRemote"),
    R6HeadLookRemote = ReplicatedStorage:WaitForChild("R6HeadLookRemote"),
    GuitarMusicEvent = ReplicatedStorage:WaitForChild("GuitarMusicEvent"),
    PickupFX = Remotes:WaitForChild("PickupFX"),
}

-- ==================== แท็บหลัก ====================

-- แท็บ: ผู้เล่น
local PlayerTab = Window:CreateTab("🎮 ผู้เล่น", "user")
local PlayerSection = PlayerTab:CreateSection("⚡ สถานะผู้เล่น")

PlayerTab:CreateToggle({
    Name = "🛡️ อมตะ (God Mode)",
    CurrentValue = false,
    Flag = "GodMode",
    Callback = function(Value)
        if Value then
            local conn
            conn = RunService.Heartbeat:Connect(function()
                if Character and Humanoid then
                    Humanoid.Health = Humanoid.MaxHealth
                end
            end)
            getgenv().GodModeConnection = conn
            Rayfield:Notify({
                Title = "✅ เปิดใช้งาน",
                Content = "โหมดอมตะทำงานอยู่",
                Duration = 3,
                Image = "shield"
            })
        else
            if getgenv().GodModeConnection then
                getgenv().GodModeConnection:Disconnect()
                getgenv().GodModeConnection = nil
            end
            Rayfield:Notify({
                Title = "❌ ปิดใช้งาน",
                Content = "ปิดโหมดอมตะแล้ว",
                Duration = 3,
                Image = "shield-off"
            })
        end
    end
})

PlayerTab:CreateSlider({
    Name = "🏃 ความเร็วการเดิน",
    Range = {16, 500},
    Increment = 5,
    Suffix = " studs",
    CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(Value)
        if Humanoid then
            Humanoid.WalkSpeed = Value
        end
    end
})

PlayerTab:CreateSlider({
    Name = "🦘 พลังกระโดด",
    Range = {50, 500},
    Increment = 10,
    Suffix = " power",
    CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(Value)
        if Humanoid then
            Humanoid.JumpPower = Value
        end
    end
})

PlayerTab:CreateToggle({
    Name = "👻 ล่องหน (Noclip)",
    CurrentValue = false,
    Flag = "Noclip",
    Callback = function(Value)
        getgenv().Noclip = Value
        if Value then
            getgenv().NoclipConnection = RunService.Stepped:Connect(function()
                if Character then
                    for _, part in pairs(Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        else
            if getgenv().NoclipConnection then
                getgenv().NoclipConnection:Disconnect()
            end
            if Character then
                for _, part in pairs(Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = true
                    end
                end
            end
        end
    end
})

PlayerTab:CreateButton({
    Name = "💉 ฮีลเลือดเต็ม",
    Callback = function()
        if Humanoid then
            Humanoid.Health = Humanoid.MaxHealth
            Rayfield:Notify({
                Title = "💚 ฮีลสำเร็จ",
                Content = "เลือดเต็มแล้ว!",
                Duration = 2,
                Image = "heart"
            })
        end
    end
})

PlayerTab:CreateButton({
    Name = "🔄 รีเซ็ตตัวละคร",
    Callback = function()
        if Humanoid then
            Humanoid.Health = 0
        end
    end
})

-- แท็บ: เงิน/ไอเทม
local MoneyTab = Window:CreateTab("💰 เงิน & ไอเทม", "banknote")
local MoneySection = MoneyTab:CreateSection("💵 ระบบเงิน")

MoneyTab:CreateButton({
    Name = "💸 ขอเงินบาท (Drop Baht)",
    Callback = function()
        local success, err = pcall(function()
            RemoteEvents.RequestDropBaht:InvokeServer()
        end)
        if success then
            Rayfield:Notify({Title = "✅ สำเร็จ", Content = "ขอเงินสำเร็จ", Duration = 2, Image = "check"})
        else
            Rayfield:Notify({Title = "❌ ผิดพลาด", Content = tostring(err), Duration = 3, Image = "x"})
        end
    end
})

MoneyTab:CreateToggle({
    Name = "💵 ออโต้ขอเงิน (Auto Drop Baht)",
    CurrentValue = false,
    Flag = "AutoDropBaht",
    Callback = function(Value)
        getgenv().AutoDropBaht = Value
        while getgenv().AutoDropBaht do
            pcall(function()
                RemoteEvents.RequestDropBaht:InvokeServer()
            end)
            task.wait(0.5)
        end
    end
})

MoneyTab:CreateSection("🎁 กล่องสมบัติ")

MoneyTab:CreateButton({
    Name = "📦 เปิด Mystery Crate",
    Callback = function()
        pcall(function()
            RemoteEvents.MysteryCrateOpen:FireServer()
        end)
        Rayfield:Notify({Title = "📦 สำเร็จ", Content = "เปิด Mystery Crate แล้ว", Duration = 2, Image = "package"})
    end
})

MoneyTab:CreateButton({
    Name = "🎰 สุ่ม Golden Box",
    Callback = function()
        pcall(function()
            RemoteEvents.GoldenboxRollEvent:FireServer()
        end)
        Rayfield:Notify({Title = "🎰 สำเร็จ", Content = "สุ่ม Golden Box แล้ว", Duration = 2, Image = "dice"})
    end
})

MoneyTab:CreateSection("🏧 ตู้เซฟปืน")

MoneyTab:CreateButton({
    Name = "🔓 เปิดตู้เซฟปืน",
    Callback = function()
        pcall(function()
            RemoteEvents.GunSafeOpen:FireServer()
            RemoteEvents.GunSafeRequestData:InvokeServer()
        end)
        Rayfield:Notify({Title = "🏧 สำเร็จ", Content = "เปิดตู้เซฟแล้ว", Duration = 2, Image = "lock"})
    end
})

MoneyTab:CreateButton({
    Name = "💎 ซื้อช่องตู้เซฟ (Baht)",
    Callback = function()
        pcall(function()
            RemoteEvents.GunSafeBuyBahtSlot:InvokeServer()
        end)
    end
})

MoneyTab:CreateSection("📦 ระบบ Loot")

MoneyTab:CreateToggle({
    Name = "🎯 ออโต้เปิดกระเป๋าปืน",
    CurrentValue = false,
    Flag = "AutoGunLoot",
    Callback = function(Value)
        getgenv().AutoGunLoot = Value
        while getgenv().AutoGunLoot do
            pcall(function()
                RemoteEvents.GunLootOpen:FireServer()
            end)
            task.wait(1)
        end
    end
})

MoneyTab:CreateButton({
    Name = "🎁 รับของจากกระเป๋าปืน",
    Callback = function()
        pcall(function()
            RemoteEvents.GunLootTake:InvokeServer()
        end)
    end
})

MoneyTab:CreateSection("🎁 ของขวัญประจำวัน")

MoneyTab:CreateButton({
    Name = "🎁 รับรางวัลล็อกอิน",
    Callback = function()
        pcall(function()
            RemoteEvents.DailyLoginRewardRemote:InvokeServer()
        end)
        Rayfield:Notify({Title = "🎁 สำเร็จ", Content = "รับรางวัลล็อกอินแล้ว", Duration = 2, Image = "gift"})
    end
})

-- แท็บ: อาวุธ/ปืน
local WeaponTab = Window:CreateTab("🔫 อาวุธ & ปืน", "swords")
local WeaponSection = WeaponTab:CreateSection("🔫 ระบบปืน")

WeaponTab:CreateButton({
    Name = "🔫 ยิงปืน (Fire)",
    Callback = function()
        pcall(function()
            RemoteEvents.SimpleGunFire:FireServer()
        end)
    end
})

WeaponTab:CreateButton({
    Name = "🔄 รีโหลดปืน (Reload)",
    Callback = function()
        pcall(function()
            RemoteEvents.SimpleGunReload:FireServer()
        end)
    end
})

WeaponTab:CreateToggle({
    Name = "🔫 ออโต้ยิงปืน (Rapid Fire)",
    CurrentValue = false,
    Flag = "AutoFire",
    Callback = function(Value)
        getgenv().AutoFire = Value
        while getgenv().AutoFire do
            pcall(function()
                RemoteEvents.SimpleGunFire:FireServer()
                RemoteEvents.SimpleGunTracer:FireServer()
            end)
            task.wait(0.05)
        end
    end
})

WeaponTab:CreateToggle({
    Name = "🎯 ออโต้รีโหลด",
    CurrentValue = false,
    Flag = "AutoReload",
    Callback = function(Value)
        getgenv().AutoReload = Value
        while getgenv().AutoReload do
            pcall(function()
                RemoteEvents.SimpleGunReload:FireServer()
            end)
            task.wait(3)
        end
    end
})

WeaponTab:CreateSection("⚔️ ระบบต่อสู้ระยะประชิด")

WeaponTab:CreateButton({
    Name = "⚔️ โจมตีระยะประชิด (Melee)",
    Callback = function()
        pcall(function()
            RemoteEvents.MeleeHitEvent:FireServer()
            RemoteEvents.MeleeHitConfirmEvent:FireServer()
        end)
    end
})

WeaponTab:CreateToggle({
    Name = "⚔️ ออโต้โจมตีระยะประชิด",
    CurrentValue = false,
    Flag = "AutoMelee",
    Callback = function(Value)
        getgenv().AutoMelee = Value
        while getgenv().AutoMelee do
            pcall(function()
                RemoteEvents.MeleeHitEvent:FireServer()
                RemoteEvents.MeleeHitConfirmEvent:FireServer()
            end)
            task.wait(0.2)
        end
    end
})

WeaponTab:CreateSection("⬆️ อัปเกรดอาวุธ")

WeaponTab:CreateButton({
    Name = "⬆️ อัปเกรดอาวุธ (Enhance)",
    Callback = function()
        pcall(function()
            RemoteEvents.WeaponEnhanceRequest:InvokeServer()
            RemoteEvents.WeaponEnhancePush:FireServer()
        end)
        Rayfield:Notify({Title = "⬆️ สำเร็จ", Content = "อัปเกรดอาวุธแล้ว", Duration = 2, Image = "arrow-up"})
    end
})

WeaponTab:CreateToggle({
    Name = "⬆️ ออโต้อัปเกรดอาวุธ",
    CurrentValue = false,
    Flag = "AutoEnhance",
    Callback = function(Value)
        getgenv().AutoEnhance = Value
        while getgenv().AutoEnhance do
            pcall(function()
                RemoteEvents.WeaponEnhanceRequest:InvokeServer()
            end)
            task.wait(1)
        end
    end
})

WeaponTab:CreateSection("💰 ขายอาวุธ")

WeaponTab:CreateButton({
    Name = "💰 เปิดร้านขายปืน",
    Callback = function()
        pcall(function()
            RemoteEvents.GunSellOpen:FireServer()
            RemoteEvents.GunSellRequestData:InvokeServer()
        end)
    end
})

WeaponTab:CreateButton({
    Name = "💰 ขายปืนทั้งหมด",
    Callback = function()
        pcall(function()
            RemoteEvents.GunSellSellGun:InvokeServer()
        end)
        Rayfield:Notify({Title = "💰 สำเร็จ", Content = "ขายปืนแล้ว", Duration = 2, Image = "dollar-sign"})
    end
})

WeaponTab:CreateButton({
    Name = "🏪 เปิดร้านขายอาวุธ",
    Callback = function()
        pcall(function()
            RemoteEvents.WeaponSellEvent:FireServer()
        end)
    end
})

-- แท็บ: กาชา/สุ่ม
local GachaTab = Window:CreateTab("🎰 กาชา & สุ่ม", "dices")
local GachaSection = GachaTab:CreateSection("💍 กาชาแหวน")

GachaTab:CreateButton({
    Name = "💍 เปิดกาชาแหวน",
    Callback = function()
        pcall(function()
            RemoteEvents.RingGachaOpenEvent:FireServer()
        end)
    end
})

GachaTab:CreateButton({
    Name = "🎲 สุ่มแหวน (1 ครั้ง)",
    Callback = function()
        pcall(function()
            RemoteEvents.RingGachaRequestEvent:FireServer()
        end)
    end
})

GachaTab:CreateToggle({
    Name = "💍 ออโต้สุ่มแหวน",
    CurrentValue = false,
    Flag = "AutoRingGacha",
    Callback = function(Value)
        getgenv().AutoRingGacha = Value
        while getgenv().AutoRingGacha do
            pcall(function()
                RemoteEvents.RingGachaRequestEvent:FireServer()
            end)
            task.wait(0.5)
        end
    end
})

GachaTab:CreateSection("📿 กาชาจี้")

GachaTab:CreateButton({
    Name = "📿 เปิดกาชาจี้",
    Callback = function()
        pcall(function()
            RemoteEvents.PendantGachaOpenEvent:FireServer()
        end)
    end
})

GachaTab:CreateButton({
    Name = "🎲 สุ่มจี้",
    Callback = function()
        pcall(function()
            RemoteEvents.PendantGachaRequestEvent:FireServer()
        end)
    end
})

GachaTab:CreateToggle({
    Name = "📿 ออโต้สุ่มจี้",
    CurrentValue = false,
    Flag = "AutoPendantGacha",
    Callback = function(Value)
        getgenv().AutoPendantGacha = Value
        while getgenv().AutoPendantGacha do
            pcall(function()
                RemoteEvents.PendantGachaRequestEvent:FireServer()
            end)
            task.wait(0.5)
        end
    end
})

GachaTab:CreateSection("📿 กาชาสร้อยคอ")

GachaTab:CreateButton({
    Name = "📿 เปิดกาชาสร้อยคอ Crit",
    Callback = function()
        pcall(function()
            RemoteEvents.CritNecklaceGachaOpenEvent:FireServer()
        end)
    end
})

GachaTab:CreateButton({
    Name = "🎲 สุ่มสร้อยคอ Crit",
    Callback = function()
        pcall(function()
            RemoteEvents.CritNecklaceGachaRequestEvent:FireServer()
        end)
    end
})

GachaTab:CreateToggle({
    Name = "📿 ออโต้สุ่มสร้อยคอ",
    CurrentValue = false,
    Flag = "AutoNecklaceGacha",
    Callback = function(Value)
        getgenv().AutoNecklaceGacha = Value
        while getgenv().AutoNecklaceGacha do
            pcall(function()
                RemoteEvents.CritNecklaceGachaRequestEvent:FireServer()
            end)
            task.wait(0.5)
        end
    end
})

GachaTab:CreateSection("🐾 กาชาสัตว์เลี้ยง")

GachaTab:CreateButton({
    Name = "🐾 สุ่มสัตว์เลี้ยง Limited",
    Callback = function()
        pcall(function()
            RemoteEvents.LimitedPetGachaEvent:FireServer()
        end)
    end
})

GachaTab:CreateToggle({
    Name = "🐾 ออโต้สุ่มสัตว์เลี้ยง",
    CurrentValue = false,
    Flag = "AutoPetGacha",
    Callback = function(Value)
        getgenv().AutoPetGacha = Value
        while getgenv().AutoPetGacha do
            pcall(function()
                RemoteEvents.LimitedPetGachaEvent:FireServer()
            end)
            task.wait(0.5)
        end
    end
})

-- แท็บ: สัตว์เลี้ยง
local PetTab = Window:CreateTab("🐾 สัตว์เลี้ยง", "cat")
local PetSection = PetTab:CreateSection("🐕 ระบบสัตว์เลี้ยง")

PetTab:CreateButton({
    Name = "🎾 เรียกสัตว์เลี้ยง (Pet Event)",
    Callback = function()
        pcall(function()
            RemoteEvents.PetEvent:FireServer()
        end)
    end
})

PetTab:CreateButton({
    Name = "✨ ดูข้อมูลสัตว์เลี้ยง",
    Callback = function()
        pcall(function()
            RemoteEvents.PetRateInfoRequest:InvokeServer()
        end)
    end
})

PetTab:CreateButton({
    Name = "🎲 สุ่มคุณสมบัติสัตว์เลี้ยง (Trait)",
    Callback = function()
        pcall(function()
            RemoteEvents.PetTraitEvent:FireServer()
        end)
    end
})

PetTab:CreateToggle({
    Name = "🔄 ออโต้สุ่ม Trait",
    CurrentValue = false,
    Flag = "AutoPetTrait",
    Callback = function(Value)
        getgenv().AutoPetTrait = Value
        while getgenv().AutoPetTrait do
            pcall(function()
                RemoteEvents.PetTraitEvent:FireServer()
            end)
            task.wait(1)
        end
    end
})

-- แท็บ: อาชีพ/ภารกิจ
local JobTab = Window:CreateTab("💼 อาชีพ & ภารกิจ", "briefcase")
local JobSection = JobTab:CreateSection("🚚 อาชีพส่งของ")

JobTab:CreateButton({
    Name = "🚚 เริ่มงานส่งของ",
    Callback = function()
        pcall(function()
            RemoteEvents.DeliveryJobEvent:FireServer("Start")
        end)
    end
})

JobTab:CreateToggle({
    Name = "🚚 ออโต้ทำงานส่งของ",
    CurrentValue = false,
    Flag = "AutoDelivery",
    Callback = function(Value)
        getgenv().AutoDelivery = Value
        while getgenv().AutoDelivery do
            pcall(function()
                RemoteEvents.DeliveryJobEvent:FireServer("Deliver")
            end)
            task.wait(1)
        end
    end
})

JobTab:CreateSection("🎯 อาชีพมือปืน (Hitman)")

JobTab:CreateButton({
    Name = "🎯 เปิดเมนู Hitman",
    Callback = function()
        pcall(function()
            RemoteEvents.HitmanJobOpen:FireServer()
            RemoteEvents.HitmanJobUpdate:FireServer()
        end)
    end
})

JobTab:CreateButton({
    Name = "🎯 รับภารกิจ Hitman",
    Callback = function()
        pcall(function()
            RemoteEvents.HitmanJobAction:InvokeServer("Accept")
        end)
    end
})

JobTab:CreateSection("⚫ งานมืด (Black Job)")

JobTab:CreateButton({
    Name = "⚫ เปิดงานมืด",
    Callback = function()
        pcall(function()
            RemoteEvents.BlackJobRemote:FireServer()
        end)
    end
})

JobTab:CreateButton({
    Name = "⚫ ใช้โต๊ะงานมืด",
    Callback = function()
        pcall(function()
            RemoteEvents.BlackJobWorkbenchEvent:FireServer()
            RemoteEvents.BlackJobWorkbenchRemote:InvokeServer()
        end)
    end
})

JobTab:CreateButton({
    Name = "⚫ ใช้กระเป๋างานมืด",
    Callback = function()
        pcall(function()
            RemoteEvents.BlackJobBagRemote:InvokeServer()
        end)
    end
})

JobTab:CreateSection("🎣 ตกปลา")

JobTab:CreateButton({
    Name = "🎣 เริ่มตกปลา",
    Callback = function()
        pcall(function()
            RemoteEvents.FishingStartEvent:FireServer()
        end)
    end
})

JobTab:CreateToggle({
    Name = "🎣 ออโต้ตกปลา",
    CurrentValue = false,
    Flag = "AutoFishing",
    Callback = function(Value)
        getgenv().AutoFishing = Value
        while getgenv().AutoFishing do
            pcall(function()
                RemoteEvents.FishingStartEvent:FireServer()
                task.wait(2)
                RemoteEvents.FishingResultEvent:FireServer()
            end)
            task.wait(3)
        end
    end
})

JobTab:CreateSection("🌿 ระบบสมุนไพร")

JobTab:CreateButton({
    Name = "🌿 เปิดร้านซื้อสมุนไพร",
    Callback = function()
        pcall(function()
            RemoteEvents.HerbBuyerNPCOpen:FireServer()
        end)
    end
})

JobTab:CreateButton({
    Name = "🌿 ซื้อสมุนไพร",
    Callback = function()
        pcall(function()
            RemoteEvents.HerbBuyerNPCAction:InvokeServer("Buy")
        end)
    end
})

JobTab:CreateButton({
    Name = "💊 เปิดระบบปั้นยา",
    Callback = function()
        pcall(function()
            RemoteEvents.HerbPillCraftOpen:FireServer()
        end)
    end
})

JobTab:CreateButton({
    Name = "💊 ปั้นยา",
    Callback = function()
        pcall(function()
            RemoteEvents.HerbPillCraftAction:InvokeServer("Craft")
        end)
    end
})

-- แท็บ: บอส/ศัตรู
local BossTab = Window:CreateTab("👹 บอส & ศัตรู", "skull")
local BossSection = BossTab:CreateSection("👹 ระบบบอส")

BossTab:CreateButton({
    Name = "👹 ข้อมูลเรทบอส",
    Callback = function()
        pcall(function()
            RemoteEvents.BossRateInfoRequest:InvokeServer()
        end)
    end
})

BossTab:CreateButton({
    Name = "⚔️ โจมตีบอส (Boss Event)",
    Callback = function()
        pcall(function()
            RemoteEvents.BossEvent:FireServer("Attack")
        end)
    end
})

BossTab:CreateToggle({
    Name = "⚔️ ออโต้โจมตีบอส",
    CurrentValue = false,
    Flag = "AutoBoss",
    Callback = function(Value)
        getgenv().AutoBoss = Value
        while getgenv().AutoBoss do
            pcall(function()
                RemoteEvents.BossEvent:FireServer("Attack")
                RemoteEvents.MeleeHitEvent:FireServer()
            end)
            task.wait(0.3)
        end
    end
})

BossTab:CreateSection("💎 ร้านค้าคริสตัลบอส")

BossTab:CreateButton({
    Name = "🏪 เปิดร้านคริสตัลบอส",
    Callback = function()
        pcall(function()
            RemoteEvents.BossCrystalShopUpdate:FireServer()
            RemoteEvents.BossCrystalShopRequest:InvokeServer()
        end)
    end
})

BossTab:CreateSection("💰 กิจกรรม Cashbox")

BossTab:CreateButton({
    Name = "💰 รับ Cashbox",
    Callback = function()
        pcall(function()
            RemoteEvents.CashboxEventRemote:FireServer()
        end)
    end
})

BossTab:CreateToggle({
    Name = "💰 ออโต้รับ Cashbox",
    CurrentValue = false,
    Flag = "AutoCashbox",
    Callback = function(Value)
        getgenv().AutoCashbox = Value
        while getgenv().AutoCashbox do
            pcall(function()
                RemoteEvents.CashboxEventRemote:FireServer()
            end)
            task.wait(1)
        end
    end
})

-- แท็บ: PvP/Arena
local PvPTab = Window:CreateTab("⚔️ PvP & อารีน่า", "swords")
local PvPSection = PvPTab:CreateSection("🏟️ ระบบ PvP")

PvPTab:CreateButton({
    Name = "🏟️ เข้าร่วม Arena PvP",
    Callback = function()
        pcall(function()
            RemoteEvents.ArenaPvPRemote:FireServer("Join")
        end)
    end
})

PvPTab:CreateButton({
    Name = "🏟️ ออกจาก Arena",
    Callback = function()
        pcall(function()
            RemoteEvents.ArenaPvPRemote:FireServer("Leave")
        end)
    end
})

PvPTab:CreateSection("🔥 Battle Royale")

PvPTab:CreateButton({
    Name = "🔥 เข้าร่วม Battle Royale",
    Callback = function()
        pcall(function()
            RemoteEvents.BattleRoyaleEventRemote:FireServer("Join")
        end)
    end
})

PvPTab:CreateButton({
    Name = "🔥 ออกจาก Battle Royale",
    Callback = function()
        pcall(function()
            RemoteEvents.BattleRoyaleEventRemote:FireServer("Leave")
        end)
    end
})

PvPTab:CreateSection("✈️ AirDrop")

PvPTab:CreateButton({
    Name = "✈️ ปล้น AirDrop",
    Callback = function()
        pcall(function()
            RemoteEvents.AirDrop_Loot:FireServer()
            RemoteEvents.AirDrop_Announce:FireServer()
        end)
    end
})

PvPTab:CreateToggle({
    Name = "✈️ ออโต้ปล้น AirDrop",
    CurrentValue = false,
    Flag = "AutoAirDrop",
    Callback = function(Value)
        getgenv().AutoAirDrop = Value
        while getgenv().AutoAirDrop do
            pcall(function()
                RemoteEvents.AirDrop_Loot:FireServer()
            end)
            task.wait(1)
        end
    end
})

-- แท็บ: กิลด์/แก๊ง
local GuildTab = Window:CreateTab("🏰 กิลด์ & แก๊ง", "shield")
local GuildSection = GuildTab:CreateSection("🏰 ระบบกิลด์")

GuildTab:CreateButton({
    Name = "🏰 ข้อมูลกิลด์",
    Callback = function()
        pcall(function()
            RemoteEvents.GuildUpdate:FireServer()
        end)
    end
})

GuildTab:CreateButton({
    Name = "🏰 จัดการกิลด์",
    Callback = function()
        pcall(function()
            RemoteEvents.GuildAction:InvokeServer("Info")
        end)
    end
})

GuildTab:CreateSection("🔫 ระบบแก๊ง")

GuildTab:CreateButton({
    Name = "🔫 ข้อมูลแก๊ง",
    Callback = function()
        pcall(function()
            RemoteEvents.GangUpdate:FireServer()
        end)
    end
})

GuildTab:CreateButton({
    Name = "🔫 จัดการแก๊ง",
    Callback = function()
        pcall(function()
            RemoteEvents.GangAction:InvokeServer("Info")
        end)
    end
})

GuildTab:CreateSection("⭐ ระบบยศ")

GuildTab:CreateButton({
    Name = "⭐ เปิดเมนูยศ",
    Callback = function()
        pcall(function()
            RemoteEvents.Rank_OpenGui:FireServer()
        end)
    end
})

GuildTab:CreateButton({
    Name = "⭐ ขอเลื่อนยศ",
    Callback = function()
        pcall(function()
            RemoteEvents.Rank_RequestPromote:FireServer()
        end)
    end
})

-- แท็บ: มินิเกม/กิจกรรม
local MiniTab = Window:CreateTab("🎮 มินิเกม", "gamepad-2")
local MiniSection = MiniTab:CreateSection("🎲 มินิเกมต่างๆ")

MiniTab:CreateButton({
    Name = "🎴 เปิดป๊อกเก้า (Pok9)",
    Callback = function()
        pcall(function()
            RemoteEvents.Pok9Open:FireServer()
        end)
    end
})

MiniTab:CreateButton({
    Name = "🎴 เล่นป๊อกเก้า",
    Callback = function()
        pcall(function()
            RemoteEvents.Pok9Action:InvokeServer("Play")
        end)
    end
})

MiniTab:CreateButton({
    Name = "🃏 เปิดจับคู่ไพ่",
    Callback = function()
        pcall(function()
            RemoteEvents.CardMatchOpen:FireServer()
        end)
    end
})

MiniTab:CreateButton({
    Name = "🃏 เล่นจับคู่ไพ่",
    Callback = function()
        pcall(function()
            RemoteEvents.CardMatchAction:InvokeServer("Match")
        end)
    end
})

MiniTab:CreateButton({
    Name = "💎 เปิดเหมืองเพชร",
    Callback = function()
        pcall(function()
            RemoteEvents.DiamondMineOpen:FireServer()
        end)
    end
})

MiniTab:CreateButton({
    Name = "⛏️ ขุดเพชร",
    Callback = function()
        pcall(function()
            RemoteEvents.DiamondMineAction:InvokeServer("Mine")
        end)
    end
})

MiniTab:CreateToggle({
    Name = "⛏️ ออโต้ขุดเพชร",
    CurrentValue = false,
    Flag = "AutoDiamond",
    Callback = function(Value)
        getgenv().AutoDiamond = Value
        while getgenv().AutoDiamond do
            pcall(function()
                RemoteEvents.DiamondMineAction:InvokeServer("Mine")
            end)
            task.wait(0.5)
        end
    end
})

MiniTab:CreateButton({
    Name = "📦 เปิดกล่องสมบัติ",
    Callback = function()
        pcall(function()
            RemoteEvents.TreasureBoxOpen:FireServer()
        end)
    end
})

MiniTab:CreateButton({
    Name = "🔓 ปลดล็อกกล่องสมบัติ",
    Callback = function()
        pcall(function()
            RemoteEvents.TreasureBoxAction:InvokeServer("Unlock")
        end)
    end
})

MiniTab:CreateSection("🎭 อิโมจิ/ท่าทาง")

MiniTab:CreateButton({
    Name = "🎭 เปิดเมนูท่าทาง",
    Callback = function()
        pcall(function()
            RemoteEvents.EmoteAction:InvokeServer("Open")
        end)
    end
})

MiniTab:CreateButton({
    Name = "🎭 เล่นท่าทางสุ่ม",
    Callback = function()
        pcall(function()
            RemoteEvents.EmoteAction:InvokeServer("Random")
        end)
    end
})

-- แท็บ: ร้านค้า/ไอเทม
local ShopTab = Window:CreateTab("🏪 ร้านค้า", "shopping-cart")
local ShopSection = ShopTab:CreateSection("🛒 ระบบร้านค้า")

ShopTab:CreateButton({
    Name = "📋 ดูรายการสินค้า",
    Callback = function()
        pcall(function()
            RemoteEvents.ShopCatalogRequest:InvokeServer()
        end)
    end
})

ShopTab:CreateButton({
    Name = "🛒 ซื้อสินค้า",
    Callback = function()
        pcall(function()
            RemoteEvents.ShopBuyRequest:InvokeServer("Item")
        end)
    end
})

ShopTab:CreateButton({
    Name = "⚡ เปิดร้านค้าด่วน",
    Callback = function()
        pcall(function()
            RemoteEvents.QuickShopRequest:InvokeServer()
            RemoteEvents.QuickShopUpdate:FireServer()
        end)
    end
})

ShopTab:CreateSection("🍔 ร้านอาหาร")

ShopTab:CreateButton({
    Name = "🍔 ซื้ออาหาร",
    Callback = function()
        pcall(function()
            RemoteEvents.FoodNotifyEvent:FireServer("Buy")
        end)
    end
})

ShopTab:CreateButton({
    Name = "💚 ฮีลจากอาหาร",
    Callback = function()
        pcall(function()
            RemoteEvents.FoodHealFX:FireServer()
            RemoteEvents.FoodHealEffectEvent:FireServer()
        end)
    end
})

ShopTab:CreateSection("🎁 ของขวัญ/GamePass")

ShopTab:CreateButton({
    Name = "🎁 ส่งของขวัญ GamePass",
    Callback = function()
        pcall(function()
            RemoteEvents.GiftGamePassRequest:InvokeServer()
            RemoteEvents.GiftGamePassMessage:FireServer()
        end)
    end
})

-- แท็บ: การเคลื่อนที่/ยานพาหนะ
local MoveTab = Window:CreateTab("🚗 เคลื่อนที่", "car")
local MoveSection = MoveTab:CreateSection("🛹 ยานพาหนะ")

MoveTab:CreateButton({
    Name = "🛹 เรียกสเก็ตบอร์ด",
    Callback = function()
        pcall(function()
            RemoteEvents.SkateboardRemote:FireServer("Equip")
        end)
    end
})

MoveTab:CreateButton({
    Name = "🚲 เรียกจักรยาน",
    Callback = function()
        pcall(function()
            RemoteEvents.BicycleRemote:FireServer("Equip")
        end)
    end
})

MoveTab:CreateSection("🎒 ไอเทมใช้งาน")

MoveTab:CreateButton({
    Name = "🔧 สลับอุปกรณ์",
    Callback = function()
        pcall(function()
            RemoteEvents.NormalToolToggleRemote:InvokeServer("Toggle")
        end)
    end
})

MoveTab:CreateButton({
    Name = "💎 สลับ GamePass Tool",
    Callback = function()
        pcall(function()
            RemoteEvents.GamePassToolToggleRemote:InvokeServer("Toggle")
        end)
    end
})

MoveTab:CreateSection("⚡ วาร์ป/เคลื่อนที่")

MoveTab:CreateButton({
    Name = "🏠 วาร์ปไปจุดเกิดโรงเรียน",
    Callback = function()
        local spawnPoints = ReplicatedStorage:FindFirstChild("SchoolSelectionSpawnPoints")
        if spawnPoints then
            local schools = {"อิน", "ประชา", "กนก", "ประทุม"}
            for _, school in ipairs(schools) do
                local point = spawnPoints:FindFirstChild(school)
                if point and point:IsA("Vector3Value") then
                    if HRP then
                        HRP.CFrame = CFrame.new(point.Value + Vector3.new(0, 5, 0))
                        Rayfield:Notify({
                            Title = "🏠 วาร์ปสำเร็จ",
                            Content = "ไปยังโรงเรียน " .. school,
                            Duration = 2,
                            Image = "map-pin"
                        })
                        break
                    end
                end
            end
        end
    end
})

MoveTab:CreateButton({
    Name = "🪑 ลุกจากที่นั่ง",
    Callback = function()
        pcall(function()
            RemoteEvents.SitSeatExitRemote:FireServer()
        end)
    end
})

-- แท็บ: อื่นๆ/ทั่วไป
local MiscTab = Window:CreateTab("🔧 อื่นๆ", "settings")
local MiscSection = MiscTab:CreateSection("📢 ระบบประกาศ")

MiscTab:CreateButton({
    Name = "📢 ประกาศทั่วไป",
    Callback = function()
        pcall(function()
            RemoteEvents.GlobalAnnounce:FireServer("Hello!")
        end)
    end
})

MiscTab:CreateButton({
    Name = "🎤 ใช้ลำโพง",
    Callback = function()
        pcall(function()
            RemoteEvents.SpeakerEvent:FireServer("Speak")
        end)
    end
})

MiscTab:CreateSection("🏦 ระบบธนาคาร")

MiscTab:CreateButton({
    Name = "🏦 ประกาศปล้นธนาคาร",
    Callback = function()
        pcall(function()
            RemoteEvents.BankRobberyAnnounce:FireServer()
            RemoteEvents.BankDamageFlash:FireServer()
        end)
    end
})

MiscTab:CreateSection("🎓 ระบบโรงเรียน")

MiscTab:CreateButton({
    Name = "🎓 ขอย้ายโรงเรียน",
    Callback = function()
        pcall(function()
            RemoteEvents.SchoolChangeAsk:FireServer()
        end)
    end
})

MiscTab:CreateButton({
    Name = "✅ ยืนยันย้ายโรงเรียน",
    Callback = function()
        pcall(function()
            RemoteEvents.SchoolChangeConfirm:FireServer()
        end)
    end
})

MiscTab:CreateSection("🎉 ปาร์ตี้")

MiscTab:CreateButton({
    Name = "🎉 สร้างปาร์ตี้",
    Callback = function()
        pcall(function()
            RemoteEvents.PartyAction:InvokeServer("Create")
        end)
    end
})

MiscTab:CreateButton({
    Name = "📨 เชิญปาร์ตี้",
    Callback = function()
        pcall(function()
            RemoteEvents.PartyInvite:FireServer()
        end)
    end
})

MiscTab:CreateSection("🎯 ระบบตำรวจ/พระ")

MiscTab:CreateButton({
    Name = "👮 เปิดรับสมัครตำรวจ",
    Callback = function()
        pcall(function()
            RemoteEvents.PoliceRecruitOpenEvent:FireServer()
        end)
    end
})

MiscTab:CreateButton({
    Name = "👮 ตอบรับเป็นตำรวจ",
    Callback = function()
        pcall(function()
            RemoteEvents.PoliceRecruitResponseEvent:FireServer("Accept")
        end)
    end
})

MiscTab:CreateButton({
    Name = "🙏 เปิดรับสมัครพระ",
    Callback = function()
        pcall(function()
            RemoteEvents.MonkRecruitOpenEvent:FireServer()
        end
    end
})

MiscTab:CreateButton({
    Name = "🙏 ตอบรับเป็นพระ",
    Callback = function()
        pcall(function()
            RemoteEvents.MonkRecruitResponseEvent:FireServer("Accept")
        end)
    end
})

MiscTab:CreateSection("🎨 อื่นๆ")

MiscTab:CreateButton({
    Name = "🎨 สเปรย์กำแพง",
    Callback = function()
        pcall(function()
            RemoteEvents.SprayWallNotifyEvent:FireServer()
        end)
    end
})

MiscTab:CreateButton({
    Name = "🎸 เล่นกีตาร์",
    Callback = function()
        pcall(function()
            RemoteEvents.GuitarMusicEvent:FireServer("Play")
        end)
    end
})

MiscTab:CreateButton({
    Name = "🍬 กินลูกอม",
    Callback = function()
        pcall(function()
            RemoteEvents.CandyEvent:FireServer()
        end)
    end
})

MiscTab:CreateButton({
    Name = "☠️ กินลูกอมพิษ",
    Callback = function()
        pcall(function()
            RemoteEvents.PoisonCandyEvent:FireServer()
        end)
    end
})

MiscTab:CreateButton({
    Name = "🎯 เปิดกระดานค่าหัว",
    Callback = function()
        pcall(function()
            RemoteEvents.BountyBoardOpenRemote:FireServer()
        end
    end
})

MiscTab:CreateButton({
    Name = "🎖️ เปลี่ยนตำแหน่ง",
    Callback = function()
        pcall(function()
            RemoteEvents.TitleAction:InvokeServer("Change")
        end)
    end
})

MiscTab:CreateSection("🔒 ระบบเซฟโซน")

MiscTab:CreateButton({
    Name = "🛡️ เข้าเซฟโซน",
    Callback = function()
        pcall(function()
            RemoteEvents.SafeZoneNotify:FireServer("Enter")
        end)
    end
})

-- แท็บ: ตั้งค่า
local SettingsTab = Window:CreateTab("⚙️ ตั้งค่า", "settings")
local SettingsSection = SettingsTab:CreateSection("🎨 ธีม")

SettingsTab:CreateDropdown({
    Name = "🎨 ธีมสี",
    Options = {"Default", "Ocean", "Midnight", "Sentinel", "Synapse", "Serenity"},
    CurrentOption = "Default",
    Flag = "Theme",
    Callback = function(Option)
        Rayfield:SetTheme(Option)
    end
})

SettingsTab:CreateSection("⚡ การทำงาน")

SettingsTab:CreateKeybind({
    Name = "🔘 ปิด/เปิด UI",
    CurrentKeybind = "RightShift",
    HoldToInteract = false,
    Flag = "ToggleUI",
    Callback = function(Keybind)
        Rayfield:ToggleUI()
    end
})

SettingsTab:CreateButton({
    Name = "🗑️ ปิดทุกฟีเจอร์ออโต้",
    Callback = function()
        getgenv().AutoDropBaht = false
        getgenv().AutoFire = false
        getgenv().AutoReload = false
        getgenv().AutoMelee = false
        getgenv().AutoEnhance = false
        getgenv().AutoRingGacha = false
        getgenv().AutoPendantGacha = false
        getgenv().AutoNecklaceGacha = false
        getgenv().AutoPetGacha = false
        getgenv().AutoPetTrait = false
        getgenv().AutoDelivery = false
        getgenv().AutoFishing = false
        getgenv().AutoBoss = false
        getgenv().AutoCashbox = false
        getgenv().AutoAirDrop = false
        getgenv().AutoDiamond = false
        getgenv().AutoGunLoot = false
        getgenv().Noclip = false
        getgenv().AutoDropBaht = false
        
        if getgenv().GodModeConnection then
            getgenv().GodModeConnection:Disconnect()
        end
        if getgenv().NoclipConnection then
            getgenv().NoclipConnection:Disconnect()
        end
        
        Rayfield:Notify({
            Title = "🛑 หยุดทำงาน",
            Content = "ปิดฟีเจอร์ออโต้ทั้งหมดแล้ว",
            Duration = 3,
            Image = "power"
        })
    end
})

SettingsTab:CreateButton({
    Name = "❌ ปิดสคริปต์",
    Callback = function()
        Rayfield:Destroy()
    end
})

-- แจ้งเตือนเริ่มต้น
Rayfield:Notify({
    Title = "👑 4 KING - Mahanakhon War",
    Content = "โหลดสคริปต์สำเร็จ! พร้อมใช้งาน " .. #Window.Tabs .. " เมนูหลัก",
    Duration = 5,
    Image = "crown"
})

Rayfield:Notify({
    Title = "⚠️ คำเตือน",
    Content = "ใช้ด้วยความระมัดระวัง อาจมีความเสี่ยงถูกแบน",
    Duration = 5,
    Image = "alert-triangle"
})
