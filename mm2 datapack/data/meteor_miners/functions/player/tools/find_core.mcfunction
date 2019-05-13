scoreboard players set *Temp BlockId -1
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp CubeId run scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players set *Temp CubeId -1
execute as @e[type=minecraft:armor_stand,name=block] if score @s BlockId = *Temp BlockId run scoreboard players operation *Temp CubeId = @s CubeId