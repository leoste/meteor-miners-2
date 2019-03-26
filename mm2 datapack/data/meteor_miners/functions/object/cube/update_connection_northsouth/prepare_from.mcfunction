scoreboard players operation *Temp2 CubeCoreX = @s CubeCoreX
scoreboard players operation *Temp2 CubeCoreY = @s CubeCoreY
scoreboard players operation *Temp2 CubeCoreZ = @s CubeCoreZ
scoreboard players operation *Temp2 CubeCoreId = @s CubeCoreId

scoreboard players set *Temp CubeCoreX 0
scoreboard players operation *Temp CubeCoreX -= *Temp2 CubeCoreX
scoreboard players operation *Temp CubeCoreX += *Temp1 CubeCoreX
scoreboard players set *Temp CubeCoreY 0
scoreboard players operation *Temp CubeCoreY -= *Temp2 CubeCoreY
scoreboard players operation *Temp CubeCoreY += *Temp1 CubeCoreY

execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeCoreId = *Temp2 CubeCoreId run function meteor_miners:object/cube/update_connection_northsouth/compare_from_cube