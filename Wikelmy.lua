createButton("Plataforma Voladora ULTRA", function()

    local player = game.Players.LocalPlayer
    local char = player.Character
    local hrp = char:WaitForChild("HumanoidRootPart")
    local UIS = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local RunService = game:GetService("RunService")
    local Players = game:GetService("Players")

    -- Crear plataforma
    local platform = Instance.new("Part")
    platform.Size = Vector3.new(8,1,8)
    platform.Anchored = true
    platform.CanCollide = false
    platform.Material = Enum.Material.Neon
    platform.Shape = Enum.PartType.Cylinder
    platform.Name = "UltraFlyingPlatform"
    platform.CFrame = CFrame.new(hrp.Position - Vector3.new(0,4,0)) * CFrame.Angles(0,0,math.rad(90))
    platform.Parent = workspace

    -- Luz dinámica
    local glow = Instance.new("PointLight")
    glow.Range = 18
    glow.Brightness = 3
    glow.Color = Color3.fromRGB(0,180,255)
    glow.Parent = platform

    -- Partículas avanzadas
    local particles = Instance.new("ParticleEmitter")
    particles.Rate = 50
    particles.Texture = "rbxassetid://243660364"
    particles.Speed = NumberRange.new(1,3)
    particles.Lifetime = NumberRange.new(0.5,1)
    particles.Rotation = NumberRange.new(0,360)
    particles.RotSpeed = NumberRange.new(30,50)
    particles.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)})
    particles.Parent = platform

    -- Sonido motor
    local motorSound = Instance.new("Sound")
    motorSound.SoundId = "rbxassetid://9120888563"
    motorSound.Volume = 1
    motorSound.Looped = true
    motorSound.Playing = true
    motorSound.Parent = platform

    -- Variables de movimiento
    local speed = 2
    local upSpeed = 1.5
    local turboMultiplier = 2.5
    local moveVector = Vector3.new()
    local turbo = false
    local moving = false

    -- Arcoiris dinámico
    task.spawn(function()
        local hue = 0
        while platform.Parent do
            hue = (hue + 1) % 360
            platform.Color = Color3.fromHSV(hue/360,1,1)
            glow.Color = platform.Color
            task.wait(0.05)
        end
    end)

    -- Movimiento y rotación suave
    RunService.RenderStepped:Connect(function()
        moveVector = Vector3.new()
        -- Teclas PC
        if UIS:IsKeyDown(Enum.KeyCode.W) then moveVector = moveVector + hrp.CFrame.LookVector * speed end
        if UIS:IsKeyDown(Enum.KeyCode.S) then moveVector = moveVector - hrp.CFrame.LookVector * speed end
        if UIS:IsKeyDown(Enum.KeyCode.A) then moveVector = moveVector - hrp.CFrame.RightVector * speed end
        if UIS:IsKeyDown(Enum.KeyCode.D) then moveVector = moveVector + hrp.CFrame.RightVector * speed end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then moveVector = moveVector + Vector3.new(0,upSpeed,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then moveVector = moveVector - Vector3.new(0,upSpeed,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then turbo = true else turbo = false end

        local finalMove = turbo and moveVector * turboMultiplier or moveVector
        platform.CFrame = platform.CFrame + finalMove * 0.35

        -- Rotación suave
        if finalMove.Magnitude > 0 then
            local angle = math.sin(tick()*3) * math.rad(5)
            platform.CFrame = platform.CFrame * CFrame.Angles(0,angle,0)
        end
    end)

    -- Botones móviles
    local gui = Instance.new("ScreenGui", player.PlayerGui)

    local upBtn = Instance.new("TextButton")
    upBtn.Size = UDim2.new(0,80,0,80)
    upBtn.Position = UDim2.new(0.85,0,0.6,0)
    upBtn.BackgroundColor3 = Color3.fromRGB(0,180,255)
    upBtn.Text = "↑"
    upBtn.TextScaled = true
    upBtn.Parent = gui

    local downBtn = Instance.new("TextButton")
    downBtn.Size = UDim2.new(0,80,0,80)
    downBtn.Position = UDim2.new(0.85,0,0.75,0)
    downBtn.BackgroundColor3 = Color3.fromRGB(0,180,255)
    downBtn.Text = "↓"
    downBtn.TextScaled = true
    downBtn.Parent = gui

    upBtn.MouseButton1Down:Connect(function()
        platform.Position = platform.Position + Vector3.new(0,2,0)
    end)

    downBtn.MouseButton1Down:Connect(function()
        platform.Position = platform.Position - Vector3.new(0,2,0)
    end)

    -- Botón para desaparecer/aparecer
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0,120,0,50)
    toggleBtn.Position = UDim2.new(0.05,0,0.85,0)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(0,150,255)
    toggleBtn.Text = "Desaparecer"
    toggleBtn.TextScaled = true
    toggleBtn.Parent = gui

    local visible = true
    toggleBtn.MouseButton1Click:Connect(function()
        visible = not visible
        platform.Transparency = visible and 0 or 1
        toggleBtn.Text = visible and "Desaparecer" or "Aparecer"
    end)
end)
