-- BSS FARM - Main Entry Point

local Players = game:GetService("Players")

local Modules = script.Parent

-- Load modules
local Config = require(Modules.Config)
local Scanner = require(Modules.TargetScanner)
local Movement = require(Modules.Movement)
local BalloonManager = require(Modules.BalloonManager)
local Controller = require(Modules.FarmController)

local player = Players.LocalPlayer

-- Initialize
print("BSS FARM loaded")
print("Field: " .. Config.FieldName)
print("Profile: Endgame Blue Hive")

-- Start farming controller
Controller:Start(player)

-- Stop function
_G.StopBSSFarm = function()
    Controller:Stop(player)
    print("BSS FARM stopped")
end