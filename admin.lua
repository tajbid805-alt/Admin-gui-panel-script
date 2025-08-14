local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local commands = {}

commands["kick"] = function(targetName)
    local target = game.Players:FindFirstChild(targetName)
    if target then
        target:Kick("Kicked by admin command.")
    else
        warn("Player not found: "..targetName)
    end
end

commands["ban"] = function(targetName)
    -- Example ban logic (store banned players somewhere)
    print(targetName.." banned. (You need to implement ban list storage)")
end

commands["unban"] = function(targetName)
    -- Remove from ban list (you'll need to implement it)
    print(targetName.." unbanned.")
end

commands["fly"] = function()
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if hrp then
        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.P = 9e4
        bodyGyro.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
        bodyGyro.CFrame = hrp.CFrame
        bodyGyro.Parent = hrp

        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Velocity = Vector3.new(0,0,0)
        bodyVelocity.MaxForce = Vector3.new(9e4, 9e4, 9e4)
        bodyVelocity.Parent = hrp

        print("Fly mode enabled.")
    end
end

commands["unfly"] = function()
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if hrp then
        for _, child in pairs(hrp:GetChildren()) do
            if child:IsA("BodyGyro") or child:IsA("BodyVelocity") then
                child:Destroy()
            end
        end
        print("Fly mode disabled.")
    end
end

commands["speed"] = function(speed)
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    speed = tonumber(speed) or 16
    if humanoid then
        humanoid.WalkSpeed = speed
        print("Speed set to "..speed)
    end
end

commands["teleport"] = function(targetName)
    local target = game.Players:FindFirstChild(targetName)
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if target and target.Character and hrp then
        local targetHRP = target.Character:FindFirstChild("HumanoidRootPart")
        if targetHRP then
            hrp.CFrame = targetHRP.CFrame + Vector3.new(0, 5, 0)
            print("Teleported to "..targetName)
        else
            warn("Target humanoid root part not found.")
        end
    else
        warn("Target player not found or no character.")
    end
end

commands["bring"] = function(targetName)
    local target = game.Players:FindFirstChild(targetName)
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if target and target.Character and hrp then
        local targetHRP = target.Character:FindFirstChild("HumanoidRootPart")
        if targetHRP then
            targetHRP.CFrame = hrp.CFrame + Vector3.new(0, 5, 0)
            print("Brought "..targetName)
        else
            warn("Target humanoid root part not found.")
        end
    else
        warn("Target player not found or no character.")
    end
end

commands["freeze"] = function(targetName)
    local target = game.Players:FindFirstChild(targetName)
    if target and target.Character then
        local humanoid = target.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 0
            humanoid.JumpPower = 0
            print(targetName.." is frozen.")
        else
            warn("Target humanoid not found.")
        end
    else
        warn("Target player not found.")
    end
end

commands["unfreeze"] = function(targetName)
    local target = game.Players:FindFirstChild(targetName)
    if target and target.Character then
        local humanoid = target.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 16
            humanoid.JumpPower = 50
            print(targetName.." is unfrozen.")
        else
            warn("Target humanoid not found.")
        end
    else
        warn("Target player not found.")
    end
end

-- Command runner supporting args (example: "kick PlayerName")
local function runCommand(cmdText)
    local args = {}
    for word in cmdText:gmatch("%S+") do
        table.insert(args, word)
    end
    local cmd = table.remove(args, 1):lower()
    if commands[cmd] then
        commands[cmd](table.unpack(args))
    else
        warn("Unknown command: "..cmd)
    end
end

-- Example usage:
-- runCommand("kick PlayerName")
-- runCommand("fly")
