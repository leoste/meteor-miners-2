scoreboard players operation *Temp CubeCoreId = @s CubeCoreId
scoreboard players operation *Temp CubeCoreX = @s CubeCoreX
scoreboard players operation *Temp CubeCoreY = @s CubeCoreY
scoreboard players operation *Temp CubeCoreZ = @s CubeCoreZ
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side