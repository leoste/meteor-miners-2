tag @s remove updatingcore
tag @s remove core
scoreboard players operation @s CubeCoreId = *Temp CubeCoreId
scoreboard players operation @s CubeCoreX = *Temp CubeCoreX
scoreboard players operation @s CubeCoreY = *Temp CubeCoreY
scoreboard players operation @s CubeCoreZ = *Temp CubeCoreZ

scoreboard players operation @s CubeIdTemp = *Temp CubeId
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side
scoreboard players operation *Temp CubeId = @s CubeIdTemp