local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function setMageAnimations(character)
    task.wait(0.5)
    local humanoid = character:WaitForChild("Humanoid", 10)
    local animate = character:WaitForChild("Animate", 10)

    if not humanoid or humanoid.RigType ~= Enum.HumanoidRigType.R15 or not animate then 
        return 
    end

    local function refresh()
        humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
        task.wait(0.1)
        humanoid:ChangeState(Enum.HumanoidStateType.Running)
    end

    local mageData = {
        ["idle"] = {"707742142", "707855907"},
        ["walk"] = "707897309",
        ["run"] = "10921148209",
        ["jump"] = "10921149743",
        ["fall"] = "707829716",
        ["climb"] = "707826056",
        ["swim"] = "707876443"
    }

    pcall(function()
        animate.idle.Animation1.AnimationId = "http://www.roblox.com/asset/?id=" .. mageData.idle[1]
        animate.idle.Animation2.AnimationId = "http://www.roblox.com/asset/?id=" .. mageData.idle[2]
        animate.walk.WalkAnim.AnimationId = "http://www.roblox.com/asset/?id=" .. mageData.walk
        animate.run.RunAnim.AnimationId = "http://www.roblox.com/asset/?id=" .. mageData.run
        animate.jump.JumpAnim.AnimationId = "http://www.roblox.com/asset/?id=" .. mageData.jump
        animate.fall.FallAnim.AnimationId = "http://www.roblox.com/asset/?id=" .. mageData.fall
        animate.climb.ClimbAnim.AnimationId = "http://www.roblox.com/asset/?id=" .. mageData.climb
        if animate:FindFirstChild("swim") then
            animate.swim.Swim.AnimationId = "http://www.roblox.com/asset/?id=" .. mageData.swim
        end
    end)

    refresh()
end

if player.Character then
    task.spawn(setMageAnimations, player.Character)
end

player.CharacterAdded:Connect(setMageAnimations)
