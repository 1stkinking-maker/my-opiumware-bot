-- [[ SIMPLE '2' SPAMMER ]] --

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local vim = game:GetService("VirtualInputManager")

local Window = Rayfield:CreateWindow({
   Name = "2 Spammer",
   LoadingTitle = "Loading Spammer...",
   LoadingSubtitle = "Spams 2 every 1 second",
   ConfigurationSaving = { Enabled = false },
   KeySystem = false
})

local MainTab = Window:CreateTab("Main", 4483362458) 

local Toggle = MainTab:CreateToggle({
   Name = "Spam 2",
   CurrentValue = false,
   Flag = "SpamTwoToggle", 
   Callback = function(Value)
       getgenv().SpamTwo = Value
   end,
})

-- MAIN SPAM LOOP
task.spawn(function()
    while task.wait() do
        if getgenv().SpamTwo then
            -- Press 2
            vim:SendKeyEvent(true, Enum.KeyCode.Two, false, game)
            task.wait(0.1)
            vim:SendKeyEvent(false, Enum.KeyCode.Two, false, game)
            
            -- Wait for the rest of the 1 second
            task.wait(0.9)
        end
    end
end)