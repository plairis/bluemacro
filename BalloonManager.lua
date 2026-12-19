local Config = require(script.Parent.Config)

local BalloonManager = {}

function BalloonManager:GetDecision(player)
    local backpack = player:GetAttribute("BackpackFill") or 0
    local balloon = player:GetAttribute("BalloonFill") or 0

    local threshold =
        Config.Balloon.BackpackConvertThreshold

    local desired =
        Config.Balloon.DesiredBalloonFill

    if backpack < threshold then
        return "FARM"
    end

    if balloon < desired then
        return "FARM"
    end

    return "CONVERT"
end

return BalloonManager