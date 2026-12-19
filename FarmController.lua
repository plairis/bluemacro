local Config = require(script.Parent.Config)
local Scanner = require(script.Parent.TargetScanner)
local Movement = require(script.Parent.Movement)
local BalloonManager = require(script.Parent.BalloonManager)

local Controller = {}

Controller.Running = false
Controller.CurrentTarget = nil

function Controller:Start(player)
    if self.Running then return end

    self.Running = true

    task.spawn(function()
        while self.Running do
            local character = player.Character
            local humanoid = character
                and character:FindFirstChildOfClass("Humanoid")

            if humanoid and humanoid.Health > 0 then
                local decision =
                    BalloonManager:GetDecision(player)

                if decision == "CONVERT" then
                    -- Conversion is intentionally left
                    -- to your own game's server logic.
                    self.CurrentTarget = nil
                else
                    local targets = Scanner:GetTargets(character)

                    local best = targets[1]

                    if self.CurrentTarget
                        and self.CurrentTarget.Parent then

                        local currentScore = nil

                        for _, item in ipairs(targets) do
                            if item.Object == self.CurrentTarget then
                                currentScore =
                                    item.Priority - item.Distance
                                break
                            end
                        end

                        local bestScore = best
                            and best.Priority - best.Distance
                            or -math.huge

                        if currentScore
                            and bestScore <
                            currentScore + Config.SwitchThreshold then
                            best = nil
                        end
                    end

                    if best then
                        self.CurrentTarget = best.Object
                    end

                    if self.CurrentTarget then
                        Movement:Follow(
                            humanoid,
                            self.CurrentTarget
                        )
                    end
                end
            end

            task.wait(Config.ScanInterval)
        end
    end)
end

function Controller:Stop(player)
    self.Running = false
    self.CurrentTarget = nil

    local character = player.Character
    local humanoid = character
        and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        Movement:Stop(humanoid)
    end
end

return Controller