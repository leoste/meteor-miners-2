tag @s remove updatingcore
scoreboard players operation @s CubeCoreId = *Temp CubeCoreId
scoreboard players operation @s CubeCoreX = *Temp CubeCoreX
scoreboard players operation @s CubeCoreY = *Temp CubeCoreY
scoreboard players operation @s CubeCoreZ = *Temp CubeCoreZ

scoreboard players operation *Temp CubeTotalWeight += @s CubeWeight

# do block-specific stuff such as adding onto booster forces etc and getting seat id etc
execute if score @s BlockPurpose matches 3 run function meteor_miners:object/cube/update_coreid/tagged_block/cabin
execute if score @s BlockPurpose matches 4 run function meteor_miners:object/cube/update_coreid/tagged_block/emp
# this is for block stuff, see what i wrote in core.mcfunction
execute if entity @s[tag=block] run function meteor_miners:object/cube/update_coreid/tagged_block/core_block

execute if score @s CubeCoreX <= *Temp CubeCoreMinX run function meteor_miners:object/cube/update_coreid/setminx
execute if score @s CubeCoreX >= *Temp CubeCoreMaxX run function meteor_miners:object/cube/update_coreid/setmaxx
execute if score @s CubeCoreY <= *Temp CubeCoreMinY run function meteor_miners:object/cube/update_coreid/setminy
execute if score @s CubeCoreY >= *Temp CubeCoreMaxY run function meteor_miners:object/cube/update_coreid/setmaxy
execute if score @s CubeCoreZ <= *Temp CubeCoreMinZ run function meteor_miners:object/cube/update_coreid/setminz
execute if score @s CubeCoreZ >= *Temp CubeCoreMaxZ run function meteor_miners:object/cube/update_coreid/setmaxz

scoreboard players operation @s CubeIdTemp = *Temp CubeId
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=updatingcore] run function meteor_miners:object/cube/update_coreid/compare_side
scoreboard players operation *Temp CubeId = @s CubeIdTemp