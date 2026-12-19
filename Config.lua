local Config = {}

Config.FieldName = "Pine Tree Forest"

Config.ScanInterval = 0.25
Config.TargetRange = 65
Config.TargetLockBonus = 20
Config.SwitchThreshold = 15

Config.Movement = {
    ArrivalDistance = 4,
    RepathInterval = 0.5,
}

Config.Priority = {
    BlueToken = 100,
    Bubble = 90,
    UsefulToken = 75,
    PollenToken = 40,
}

Config.Balloon = {
    BackpackConvertThreshold = 0.95,
    DesiredBalloonFill = 0.80,
}

return Config