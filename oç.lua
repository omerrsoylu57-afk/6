-- REYF HACK - KESİN GÖRÜNEN GUI
-- Delta Mobil için özel

local player = game:GetService("Players").LocalPlayer

-- GUI'yi oluştur ve PlayerGui'ye ekle (Delta'da en güvenlisi)
local gui = Instance.new("ScreenGui")
gui.Name = "ReyfHackGUI"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999 -- En önde görünsün
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

-- Eğer PlayerGui'ye eklenmezse CoreGui'ye dene
if not gui.Parent then
    gui.Parent = game:GetService("CoreGui")
end

-- Ana panel (büyük ve ortada)
local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 380, 0, 550)
panel.Position = UDim2.new(0.5, -190, 0.5, -275)
panel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
panel.BackgroundTransparency = 0.1
panel.BorderSizePixel = 0
panel.Active = true
panel.Draggable = true
panel.Visible = true
panel.Parent = gui

-- Başlık çubuğu
local baslik = Instance.new("Frame")
baslik.Size = UDim2.new(1, 0, 0, 45)
baslik.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
baslik.BorderSizePixel = 0
baslik.Parent = panel

local baslikText = Instance.new("TextLabel")
baslikText.Size = UDim2.new(1, -45, 1, 0)
baslikText.Position = UDim2.new(0, 10, 0, 0)
baslikText.BackgroundTransparency = 1
baslikText.Text = "🔴 REYF HACK"
baslikText.TextColor3 = Color3.fromRGB(255, 255, 255)
baslikText.TextSize = 20
baslikText.Font = Enum.Font.GothamBold
baslikText.TextXAlignment = Enum.TextXAlignment.Left
baslikText.Parent = baslik

local kapat = Instance.new("TextButton")
kapat.Size = UDim2.new(0, 45, 1, 0)
kapat.Position = UDim2.new(1, -45, 0, 0)
kapat.BackgroundTransparency = 1
kapat.Text = "✕"
kapat.TextColor3 = Color3.fromRGB(255, 255, 255)
kapat.TextSize = 24
kapat.Font = Enum.Font.GothamBold
kapat.MouseButton1Click:Connect(function()
    gui:Destroy()
end)
kapat.Parent = baslik

-- İçerik alanı
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -20, 1, -65)
content.Position = UDim2.new(0, 10, 0, 55)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 6
content.ScrollBarImageColor3 = Color3.fromRGB(200, 0, 0)
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.Parent = panel

-- Buton oluşturma fonksiyonu
local y = 5
function buton(text, renk, callback, boyut)
    boyut = boyut or 45
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, boyut)
    btn.Position = UDim2.new(0, 5, 0, y)
    btn.BackgroundColor3 = renk
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.Parent = content
    
    btn.MouseButton1Click:Connect(callback)
    y = y + boyut + 5
    content.CanvasSize = UDim2.new(0, 0, 0, y + 10)
    return btn
end

-- ========== PARA BUTONLARI ==========
buton("💰 5 MİLYON DOLAR YAP", Color3.fromRGB(200, 0, 0), function()
    local dollars = player:FindFirstChild("leaderstats") and 
                    player.leaderstats:FindFirstChild("Dollars") or
                    player:FindFirstChild("Dollars")
    
    if dollars then
        dollars.Value = 5000000
        print("✅ Para 5 milyon yapıldı!")
    else
        print("❌ Dollars bulunamadı! Remote deneniyor...")
        for i = 1, 500 do
            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.Functions.ClaimRewards2:InvokeServer()
            end)
            wait()
        end
        print("✅ 500x claim denendi!")
    end
end)

buton("💰 10 MİLYON DOLAR YAP", Color3.fromRGB(255, 50, 0), function()
    local dollars = player:FindFirstChild("leaderstats") and 
                    player.leaderstats:FindFirstChild("Dollars") or
                    player:FindFirstChild("Dollars")
    if dollars then
        dollars.Value = 10000000
        print("✅ Para 10 milyon yapıldı!")
    end
end)

buton("💰 100 MİLYON DOLAR YAP", Color3.fromRGB(255, 100, 0), function()
    local dollars = player:FindFirstChild("leaderstats") and 
                    player.leaderstats:FindFirstChild("Dollars") or
                    player:FindFirstChild("Dollars")
    if dollars then
        dollars.Value = 100000000
        print("✅ Para 100 milyon yapıldı!")
    end
end)

-- ========== KARAKTER ALMA ==========
buton("━━━ KARAKTER AL ━━━", Color3.fromRGB(40, 40, 40), function() end, 30)

buton("🎯 Upgraded Titan Cameraguy", Color3.fromRGB(255, 200, 0), function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.Functions.Purchase:InvokeServer("Upgraded Titan Cameraguy")
        print("✅ Upgraded Titan Cameraguy alındı!")
    end)
end)

buton("🎯 Titan Cameraguy", Color3.fromRGB(200, 150, 0), function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.Functions.Purchase:InvokeServer("Titan Cameraguy")
    end)
end)

buton("🎯 Upgraded Titan Speakerman", Color3.fromRGB(0, 150, 255), function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.Functions.Purchase:InvokeServer("Upgraded Titan Speakerman")
    end)
end)

buton("🎯 Titan Speakerman", Color3.fromRGB(0, 100, 200), function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.Functions.Purchase:InvokeServer("Titan Speakerman")
    end)
end)

buton("🎯 Upgraded Titan TV Man", Color3.fromRGB(150, 0, 255), function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.Functions.Purchase:InvokeServer("Upgraded Titan TV Man")
    end)
end)

buton("🎯 Titan TV Man", Color3.fromRGB(100, 0, 200), function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.Functions.Purchase:InvokeServer("Titan TV Man")
    end)
end)

-- ========== OTOMATİK ==========
local otomatik = false
local otomatikBtn = buton("🤖 OTOMATİK PARA: KAPALI", Color3.fromRGB(50, 50, 50), function()
    otomatik = not otomatik
    if otomatik then
        otomatikBtn.Text = "🤖 OTOMATİK PARA: AÇIK"
        otomatikBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
        spawn(function()
            while otomatik do
                local dollars = player:FindFirstChild("leaderstats") and 
                                player.leaderstats:FindFirstChild("Dollars") or
                                player:FindFirstChild("Dollars")
                if dollars then
                    dollars.Value = dollars.Value + 10000
                else
                    pcall(function()
                        game:GetService("ReplicatedStorage").Remotes.Functions.ClaimRewards2:InvokeServer()
                    end)
                end
                wait(0.5)
            end
        end)
    else
        otomatikBtn.Text = "🤖 OTOMATİK PARA: KAPALI"
        otomatikBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end
end)

print("✅ REYF HACK YÜKLENDİ!")
print("💡 GUI ekranda görünüyor mu?")
