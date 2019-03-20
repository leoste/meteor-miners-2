tag @s remove structuring
scoreboard players operation @s CubeIdTemp = *Temp CubeId
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=structuring] run function meteor_miners:game/object/cube/update_structure/compare_side
scoreboard players operation *Temp CubeId = @s CubeIdTemp