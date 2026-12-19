local Config = require(script.Parent.Config)

local Movement = {}

function Movement:Follow(humanoid, target)
    if not humanoid or humanoid.Health <= 0 then
        return
    end

    if not target or not target.Parent then
        return
    end

    local position

    if target:IsA("BasePart") then
        position = target.Position
    elseif target:IsA("Model") then
        position = target:GetPivot().Position
    end

    if position then
        humanoid:MoveTo(position)
    end
end

function Movement:Stop(humanoid)
    if humanoid then
        humanoid:MoveTo(
            humanoid.RootPart.Position
        )
    end
end

return Movement