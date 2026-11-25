-- =================================================================
-- COMBINED OBSERVATION GRIND & SERVER HOP SCRIPT
-- Uses Observation logic from Basic Hub & Hop logic from Fruit Finder
-- =================================================================

-- Services
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

-- =================================================================
-- PART 1: CORE FUNCTIONS (from Basic Hub & Fruit Finder)
-- =================================================================

-- Function to count active dodges (Reliable method)
local function getDodgeCount()
    local char = LocalPlayer.Character
    if not char then return 0 end
    local count = 0
    for _, child in ipairs(char:GetChildren()) do
        if child.Name == "Dodge" then
            count = count + 1
        end
    end
    return count
end

-- Function to press a key (from Basic Hub)
local function pressKey(key)
    VirtualUser:CaptureController()
    VirtualUser:SetKeyDown(key)
    task.wait(0.1)
    VirtualUser:SetKeyUp(key)
end

-- Server Hop function (Modeled from Fruit Finder logic)
local function serverHop()
    print("[Auto Grind] Dodges reached zero. Hopping to a new server...")
    
    local serverList = {}
    local success, err = pcall(function()
        -- Fetch public servers for the current place
        local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
        serverList = HttpService:JSONDecode(game:HttpGet(url))
    end)

    if success and serverList.data then
        for _, server in ipairs(serverList.data) do
            -- Find a server that isn't full and isn't the current one
            if server.playing < server.maxPlayers and server.id ~= game.JobId then
                pcall(function()
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, LocalPlayer)
                end)
                return -- Exit after finding the first valid server
            end
        end
    else
        warn("[Auto Grind] Could not fetch server list. Trying a basic rejoin.")
        pcall(function()
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end)
    end
end

-- =================================================================
-- PART 2: MAIN EXECUTION LOOP
-- =================================================================

-- Main loop that runs continuously
task.spawn(function()
    while task.wait(0.1) do
        -- Ensure the character exists and is alive
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") or not char:FindFirstChildOfClass("Humanoid") or char:FindFirstChildOfClass("Humanoid").Health <= 0 then
            continue
        end

        local currentDodges = getDodgeCount()

        if currentDodges > 0 then
            -- --- STATE: DODGES AVAILABLE, GRIND OBSERVATION ---
            print("[Auto Grind] Dodges: " .. currentDodges .. ". Activating Ken and dodging.")
            
            -- Activate Ken (Press E) - Logic from Basic Hub
            pressKey('0x45') -- 'E' key
            task.wait(0.5) -- Wait for Ken to activate

            -- Use a dodge (Press Space) - Logic from Basic Hub
            pressKey('0x20') -- 'Space' key
            task.wait(0.2) -- Small delay before the loop re-evaluates

        elseif currentDodges == 0 then
            -- --- STATE: NO DODGES LEFT, HOP SERVER ---
            print("[Auto Grind] Dodges are zero. Initiating server hop.")
            serverHop()
            
            -- Pause the loop while the teleport happens to avoid spamming
            task.wait(10)
        end
    end
end)

print("✅ Combined Observation Grind & Auto-Hop Script Loaded!")