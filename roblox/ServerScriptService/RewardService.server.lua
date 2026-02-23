local Players = game:GetService("Players")

-- كلما وصل اللاعب لهذه العتبات يحصل على Coins مرة واحدة لكل عتبة.
local rewardTiers = {
    { requiredPoints = 10, rewardCoins = 5 },
    { requiredPoints = 25, rewardCoins = 15 },
    { requiredPoints = 50, rewardCoins = 35 },
    { requiredPoints = 100, rewardCoins = 80 },
}

local function applyTierRewards(player)
    local leaderstats = player:FindFirstChild("leaderstats")
    local claimedTier = player:FindFirstChild("ClaimedTier")
    if not leaderstats or not claimedTier then return end

    local points = leaderstats:FindFirstChild("Points")
    local coins = leaderstats:FindFirstChild("Coins")
    if not points or not coins then return end

    local nextTier = claimedTier.Value + 1
    while rewardTiers[nextTier] and points.Value >= rewardTiers[nextTier].requiredPoints do
        coins.Value += rewardTiers[nextTier].rewardCoins
        claimedTier.Value = nextTier
        nextTier += 1
    end
end

local function trackPlayer(player)
    local leaderstats = player:WaitForChild("leaderstats")
    local points = leaderstats:WaitForChild("Points")

    points.Changed:Connect(function()
        applyTierRewards(player)
    end)
end

Players.PlayerAdded:Connect(trackPlayer)
