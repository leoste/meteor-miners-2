tag @s remove updatingcore
scoreboard players operation @s CubeCoreId = *Temp CubeCoreId
scoreboard players operation @s CubeCoreX = *Temp CubeCoreX
scoreboard players operation @s CubeCoreY = *Temp CubeCoreY
scoreboard players operation @s CubeCoreZ = *Temp CubeCoreZ

execute if score @s CubeCoreX < *Temp CubeCoreMinX run scoreboard players operation *Temp CubeCoreMinX = @s CubeCoreX
execute if score @s CubeCoreX > *Temp CubeCoreMaxX run scoreboard players operation *Temp CubeCoreMaxX = @s CubeCoreX
execute if score @s CubeCoreY < *Temp CubeCoreMinY run scoreboard players operation *Temp CubeCoreMinY = @s CubeCoreY
execute if score @s CubeCoreY > *Temp CubeCoreMaxY run scoreboard players operation *Temp CubeCoreMaxY = @s CubeCoreY
execute if score @s CubeCoreZ < *Temp CubeCoreMinZ run scoreboard players operation *Temp CubeCoreMinZ = @s CubeCoreZ
execute if score @s CubeCoreZ > *Temp CubeCoreMaxZ run scoreboard players operation *Temp CubeCoreMaxZ = @s CubeCoreZ

scoreboard players operation @s CubeIdTemp = *Temp CubeId
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side
scoreboard players operation *Temp CubeId = @s CubeIdTemp