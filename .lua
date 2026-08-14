local Rayfield = loadstring(game:HttpGet('https://sirius.menu'))()

local Window = Rayfield:CreateWindow({
   Name = "Brookhaven Premium Hub",
   LoadingTitle = "Arayüz Yükleniyor...",
   LoadingSubtitle = "by Hazır Altyapı",
   ConfigurationSaving = {
      Enabled = false
   }
})

-- ANA SEKMELER
local PremiumTab = Window:CreateTab("Premium Üyelik", 4483362458)
local WorldTab = Window:CreateTab("Karakter & Dünya", 4483362458)

-- PREMIUM SEKMESİ BUTONLARI (TIKLANABİLİR)
local VipButton = PremiumTab:CreateButton({
   Name = "FREE VIP & PREMIUM AKTİF ET",
   Callback = function()
       -- Tıklandığında sağ altta bildirim penceresi açar
       Rayfield:Notify({
          Title = "Sistem Aktif!",
          Content = "Ücretsiz Premium ve VIP modu başarıyla simüle edildi.",
          Duration = 4,
          Image = 4483362458,
       })
       -- İleride ekleyeceğiniz VIP kodlarını buraya yazabilirsiniz
   end,
})

local VehicleButton = PremiumTab:CreateButton({
   Name = "Tüm Premium Araçların Kilidini Aç",
   Callback = function()
       Rayfield:Notify({
          Title = "Araç Paketi",
          Content = "Premium araç kilitleri yerel olarak açıldı!",
          Duration = 4,
          Image = 4483362458,
       })
       -- İleride ekleyeceğiniz araç kodlarını buraya yazabilirsiniz
   end,
})

local HouseButton = PremiumTab:CreateButton({
   Name = "Özel Premium Evleri Aktif Et",
   Callback = function()
       Rayfield:Notify({
          Title = "Ev Paketi",
          Content = "Tüm premium ev arazileri erişilebilir durumda.",
          Duration = 4,
          Image = 4483362458,
       })
       -- İleride ekleyeceğiniz ev kodlarını buraya yazabilirsiniz
   end,
})

-- DÜNYA SEKMESİ BUTONLARI
local SpeedButton = WorldTab:CreateButton({
   Name = "Hızlı Koşma (Speed 50)",
   Callback = function()
       game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 50
   end,
})

local JumpButton = WorldTab:CreateButton({
   Name = "Yüksek Zıplama (Jump 100)",
   Callback = function()
       game.Players.LocalPlayer.Character.Humanoid.JumpPower = 100
   end,
})
