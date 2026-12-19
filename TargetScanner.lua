local CollectionService =
    game:GetService("CollectionService")

local Config = require(script.Parent.Config)

local Scanner = {}

function Scanner:GetTargets(character)
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return {} end

    local results = {}

    for _, object in ipairs(
        CollectionService:GetTagged("FarmTarget")
    ) do
        if not object:IsDescendantOf(workspace) then
            continue
        end

        local position

        if object:IsA("BasePart") then
            position = object.Position
        elseif object:IsA("Model") then
            position = object:GetPivot().Position
        end

        if not position then continue end

        local distance = (root.Position - position).Magnitude

        if distance > Config.TargetRange then
            continue
        end

        local targetType = object:GetAttribute("TargetType")
        local priority = Config.Priority[targetType] or 0

        if priority > 0 then
            table.insert(results, {
                Object = object,
                Position = position,
                Distance = distance,
                Priority = priority,
            })
        end
    end

    table.sort(results, function(a, b)
        local scoreA = a.Priority - a.Distance
        local scoreB = b.Priority - b.Distance

        return scoreA > scoreB
    end)

    return results
end

return Scanner