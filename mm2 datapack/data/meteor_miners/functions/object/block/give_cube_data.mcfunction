scoreboard players operation *Temp BlockData = @s BlockData
scoreboard players operation *Temp BlockId = @s BlockId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=core,tag=block] if score @s BlockId = *Temp BlockId run scoreboard players operation @s BlockData = *Temp BlockData