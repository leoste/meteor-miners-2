scoreboard players operation *Temp1 CubeCoreX = @s CubeCoreX
scoreboard players operation *Temp1 CubeCoreY = @s CubeCoreY
scoreboard players operation *Temp1 CubeCoreZ = @s CubeCoreZ
scoreboard players operation *Temp1 CubeCoreId = @s CubeCoreId
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeCoreId = *Temp1 CubeCoreId if score @s CubeCoreZ = *Temp1 CubeCoreZ run tag @s add potential_to