RedzTab:AddToggle({
    Name = "مضاد قلتشات",
    Default = false,
    Callback = function(enabled)
        local RunService = game:GetService("RunService")

        if _G.__AntiBugConn then
            _G.__AntiBugConn:Disconnect()
            _G.__AntiBugConn = nil
        end

        if enabled then
            _G.__AntiBugConn = RunService.Stepped:Connect(function()
                local cam = workspace.CurrentCamera
                if not cam then return end

                for _, obj in ipairs(cam:GetChildren()) do
                    if obj:IsA("BasePart") and string.lower(obj.Name) == "water" then
                        pcall(function()
                            obj:Destroy()
                        end)
                    end
                end
            end)
        end
    end
})
