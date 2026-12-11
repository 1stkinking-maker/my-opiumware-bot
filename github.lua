-- [[ SIMPLE SKILL SPAMMER + 30s TIMER ]] --

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local vim = game:GetService("VirtualInputManager")

local Window = Rayfield:CreateWindow({
   Name = "Skill Spammer",
   LoadingTitle = "Loading Spammer...",
   LoadingSubtitle = "Spams Z, X, C, V + 2 every 30s",
   ConfigurationSaving = { Enabled = false },
   KeySystem = false
})

local MainTab = Window:CreateTab("Main", 4483362458) 

local Toggle = MainTab:CreateToggle({
   Name = "Enable Spam",
   CurrentValue = false,
   Flag = "SpamToggle", 
   Callback = function(Value)
       getgenv().SpamSkills = Value
       getgenv().LastPressTime = tick() -- Reset the timer when turned on
   end,
})

-- 1. SKILL SPAM LOOP (Z, C, X, V)
task.spawn(function()
    while task.wait() do
        if getgenv().SpamSkills then
            -- Press Z
            vim:SendKeyEvent(true, Enum.KeyCode.Z, false, game)
            task.wait(0.05)
            vim:SendKeyEvent(false, Enum.KeyCode.Z, false, game)
            task.wait(0.05)
            
            -- Press C
            vim:SendKeyEvent(true, Enum.KeyCode.C, false, game)
            task.wait(0.05)
            vim:SendKeyEvent(false, Enum.KeyCode.C, false, game)
            task.wait(0.05)
            
            -- Press X
            vim:SendKeyEvent(true, Enum.KeyCode.X, false, game)
            task.wait(0.05)
            vim:SendKeyEvent(false, Enum.KeyCode.X, false, game)
            task.wait(0.05)
            
            -- Press V
            vim:SendKeyEvent(true, Enum.KeyCode.V, false, game)
            task.wait(0.05)
            vim:SendKeyEvent(false, Enum.KeyCode.V, false, game)
            task.wait(0.05)
        end
    end
end)

-- 2. 30-SECOND TIMER LOOP (Presses '2')
task.spawn(function()
    while task.wait(0.1) do
        if getgenv().SpamSkills then
            -- Check if 30 seconds have passed
            if tick() - (getgenv().LastPressTime or 0) >= 30 then
                -- Press '2'
                vim:SendKeyEvent(true, Enum.KeyCode.Two, false, game)
                task.wait(0.1)
                vim:SendKeyEvent(false, Enum.KeyCode.Two, false, game)
                
                -- Reset the timer
                getgenv().LastPressTime = tick()
            end
        else
            -- Keep the timer updated even when turned off, so it doesn't instantly trigger when turned back on
            getgenv().LastPressTime = tick() 
        end
    end
end)