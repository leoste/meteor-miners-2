tag @s remove updatingcore
tag @s remove core
execute if score *Temp CubeId = @s CubeWestId run scoreboard players operation @s CubeCoreId = *Temp CubeCoreId
execute if score *Temp CubeId = @s CubeEastId run scoreboard players operation @s CubeCoreId = *Temp CubeCoreId
execute if score *Temp CubeId = @s CubeNorthId run scoreboard players operation @s CubeCoreId = *Temp CubeCoreId
execute if score *Temp CubeId = @s CubeSouthId run scoreboard players operation @s CubeCoreId = *Temp CubeCoreId
execute if score *Temp CubeId = @s CubeDownId run scoreboard players operation @s CubeCoreId = *Temp CubeCoreId
execute if score *Temp CubeId = @s CubeUpId run scoreboard players operation @s CubeCoreId = *Temp CubeCoreId

scoreboard players operation @s CubeIdTemp = *Temp2 CubeId
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side
scoreboard players operation *Temp CubeId = @s CubeIdTemp