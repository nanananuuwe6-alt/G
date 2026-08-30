-- Safe draw-history tracker for Blox Fruits-style fruit rolls
-- This does NOT change the game or manipulate results.

local drawHistory = {}
local maxHistory = 50

local fruitPool = {
    {name = "Bomb", rarity = "Common"},
    {name = "Spike", rarity = "Common"},
    {name = "Shadow", rarity = "Rare"},
    {name = "Rumble", rarity = "Rare"},
    {name = "Light", rarity = "Legendary"},
    {name = "Dragon", rarity = "Mythic"}
}

local function addDraw(fruitName)
    table.insert(drawHistory, fruitName)
    if #drawHistory > maxHistory then
        table.remove(drawHistory, 1)
    end
end

local function getStats()
    local counts = {}
    for _, fruit in ipairs(drawHistory) do
        counts[fruit] = (counts[fruit] or 0) + 1
    end

    local mostSeen = nil
    local highest = 0
    for fruit, count in pairs(counts) do
        if count > highest then
            highest = count
            mostSeen = fruit
        end
    end

    return {
        total = #drawHistory,
        mostSeen = mostSeen or "None",
        highestCount = highest
    }
end

-- Example usage:
addDraw("Bomb")
addDraw("Shadow")
addDraw("Light")
addDraw("Bomb")
addDraw("Dragon")

local stats = getStats()
print("Total draws:", stats.total)
print("Most seen:", stats.mostSeen)
print("Count:", stats.highestCount)
print("History:", table.concat(drawHistory, ", "))
