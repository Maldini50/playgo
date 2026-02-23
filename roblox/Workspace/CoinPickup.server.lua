local coinPart = script.Parent
local debounce = {}
local POINTS_PER_TOUCH = 1
local TOUCH_COOLDOWN = 1.0

local function onTouched(otherPart)
    local character = otherPart.Parent
    if not character then return end

    local player = game.Players:GetPlayerFromCharacter(character)
    if not player then return end

    local now = os.clock()
    local lastTouch = debounce[player.UserId] or 0
    if now - lastTouch < TOUCH_COOLDOWN then
        return
    end
    debounce[player.UserId] = now

    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end

    local points = leaderstats:FindFirstChild("Points")
    if not points then return end

    points.Value += POINTS_PER_TOUCH
end

coinPart.Touched:Connect(onTouched)
