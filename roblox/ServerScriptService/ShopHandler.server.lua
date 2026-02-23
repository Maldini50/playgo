local ReplicatedStorage = game:GetService("ReplicatedStorage")

local buyItemEvent = ReplicatedStorage:WaitForChild("BuyItem")

local shopItems = {
    SpeedBoost = { price = 20 },
    DoubleJump = { price = 40 },
    TrailBlue = { price = 60 },
}

local function grantItem(player, itemName)
    -- مثال بسيط: نسجل العناصر المشتراة في Folder داخل اللاعب
    local owned = player:FindFirstChild("OwnedItems")
    if not owned then
        owned = Instance.new("Folder")
        owned.Name = "OwnedItems"
        owned.Parent = player
    end

    if owned:FindFirstChild(itemName) then
        return false, "Item already owned"
    end

    local tag = Instance.new("BoolValue")
    tag.Name = itemName
    tag.Value = true
    tag.Parent = owned
    return true
end

buyItemEvent.OnServerEvent:Connect(function(player, itemName)
    local itemData = shopItems[itemName]
    if not itemData then
        return
    end

    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end

    local coins = leaderstats:FindFirstChild("Coins")
    if not coins then return end

    if coins.Value < itemData.price then
        return
    end

    local success = grantItem(player, itemName)
    if not success then
        return
    end

    coins.Value -= itemData.price
end)
