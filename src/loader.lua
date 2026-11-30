-- Fling Things and People (v1.8.5) — Luau Module Loader (build ee62c00a)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "Fling Things and People",
    Version = "v1.8.5",
    BuildHash = "ee62c00a",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 188,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
