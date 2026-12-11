-- [[ SIMPLE Z SPAMMER WITH UI ]] --

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local vim = game:GetService("VirtualInputManager")

local Window = Rayfield:CreateWindow({
   Name = "Z Spammer",
   LoadingTitle = "Loading Z Spammer...",
   LoadingSubtitle = "Simple & Fast",
   ConfigurationSaving = { Enabled = false },
   KeySystem = false
})

local MainTab = Window:CreateTab("Main", 4483362458) 

local Toggle = MainTab:CreateToggle({
   Name = "Spam Z",
   CurrentValue = false,
   Flag = "SpamZToggle", 
   Callback = function(Value)
       getgenv().SpamZ = Value
   end,
})

-- MAIN SPAM LOOP
task.spawn(function()
    while task.wait() do
        if getgenv().SpamZ then
            -- Press Z
            vim:SendKeyEvent(true, Enum.KeyCode.Z, false, game)
            task.wait(0.05)
            vim:SendKeyEvent(false, Enum.KeyCode.Z, false, game)
            task.wait(0.05)
        end
    end
end)