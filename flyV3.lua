-- flyV3.lua   (Un1v3r54l fly – w0rk5 0n m05t 2024-2026 3xpl01t5)

local Plr = game.Players.LocalPlayer
local Mouse = Plr:GetMouse()
local Hum = Plr.Character and Plr.Character:FindFirstChildWhichIsA("Humanoid")
local Root = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")

if not Hum or not Root then return end

local Flying = false
local Speed = 50
local MaxSpeed = 250
local Controls = { W = 0, A = 0, S = 0, D = 0, Space = 0, Ctrl = 0 }

local function UpdateBodyVelocity()
    if not Root:FindFirstChild("FlyBV") then
        local bv = Instance.new("BodyVelocity")
        bv.Name = "FlyBV"
        bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        bv.Velocity = Vector3.new()
        bv.Parent = Root
    end
end

local function StartFly()
    if Flying then return end
    Flying = true
    UpdateBodyVelocity()
    
    spawn(function()
        while Flying and Root and Root.Parent do
            local moveDir = Vector3.new(Controls.D - Controls.A, Controls.Space - Controls.Ctrl, Controls.S - Controls.W)
            local camLook = workspace.CurrentCamera.CFrame.LookVector
            local camRight = workspace.CurrentCamera.CFrame.RightVector
            
            local velocity = (camLook * -moveDir.Z + camRight * moveDir.X).Unit * Speed
            velocity = velocity + Vector3.new(0, moveDir.Y * Speed * 1.4, 0)
            
            if Root:FindFirstChild("FlyBV") then
                Root.FlyBV.Velocity = velocity
            end
            
            task.wait()
        end
    end)
end

local function StopFly()
    Flying = false
    if Root and Root:FindFirstChild("FlyBV") then
        Root.FlyBV:Destroy()
    end
end

Mouse.KeyDown:Connect(function(key)
    key = key:lower()
    if key == "w" then Controls.W = 1
    elseif key == "a" then Controls.A = 1
    elseif key == "s" then Controls.S = 1
    elseif key == "d" then Controls.D = 1
    elseif key == " " then Controls.Space = 1
    elseif key == string.char(17) or key == "leftcontrol" then Controls.Ctrl = 1   -- ctrl
    elseif key == "e" then     -- toggl3 w1th E
        if Flying then StopFly() else StartFly() end
    end
end)

Mouse.KeyUp:Connect(function(key)
    key = key:lower()
    if key == "w" then Controls.W = 0
    elseif key == "a" then Controls.A = 0
    elseif key == "s" then Controls.S = 0
    elseif key == "d" then Controls.D = 0
    elseif key == " " then Controls.Space = 0
    elseif key == string.char(17) or key == "leftcontrol" then Controls.Ctrl = 0
    end
end)

-- 5p33d c0ntr0l w1th m0u53 wh33l 0r +/- (0pt10n4l)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseWheel then
        if input.Position.Z > 0 then
            Speed = math.min(MaxSpeed, Speed + 10)
        else
            Speed = math.max(10, Speed - 10)
        end
        print("Fly speed: " .. Speed)
    end
end)

print("Fly l04d3d – pr355 E t0 t0ggl3 | 5cr0ll wh33l = 5p33d | W4SD + 5p4c3 + CTRL")