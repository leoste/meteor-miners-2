scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp CubeCoreId = @s CubeCoreId
execute unless entity @s[tag=lock] run scoreboard players set *TempLock Calc 0
execute if entity @s[tag=lock] run scoreboard players set *TempLock Calc 1