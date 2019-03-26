tag @s remove updatingcore
scoreboard players operation *Temp CubeId = @s CubeId
scoreboard players operation *Temp CubeCoreId = @s CubeId
scoreboard players operation @s CubeCoreId = @s CubeId
scoreboard players set @s CubeCoreX 0
scoreboard players set @s CubeCoreY 0
scoreboard players set @s CubeCoreZ 0
scoreboard players set *Temp CubeCoreX 0
scoreboard players set *Temp CubeCoreY 0
scoreboard players set *Temp CubeCoreZ 0
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side