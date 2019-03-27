scoreboard players operation *Temp2 CubeCoreX = @s CubeCoreX
scoreboard players operation *Temp2 CubeCoreY = @s CubeCoreY
scoreboard players operation *Temp2 CubeCoreZ = @s CubeCoreZ
scoreboard players operation *Temp2 CubeCoreId = @s CubeCoreId
scoreboard players operation *Temp CubeCoreX -= *Temp2 CubeCoreX
scoreboard players operation *Temp CubeCoreX += *Temp1 CubeCoreX
scoreboard players operation *Temp CubeCoreY -= *Temp2 CubeCoreY
scoreboard players operation *Temp CubeCoreY += *Temp1 CubeCoreY
scoreboard players operation *Temp CubeCoreZ -= *Temp2 CubeCoreZ
scoreboard players operation *Temp CubeCoreZ += *Temp1 CubeCoreZ
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeCoreId = *Temp2 CubeCoreId run function meteor_miners:object/cube/connect/from_cube