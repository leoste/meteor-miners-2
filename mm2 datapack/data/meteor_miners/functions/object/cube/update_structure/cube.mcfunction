tag @s remove structuring
tag @s add structured
scoreboard players operation @s CubeIdTemp = *Temp CubeId
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=structuring] run function meteor_miners:object/cube/update_structure/compare_side
scoreboard players operation *Temp CubeId = @s CubeIdTemp

execute if entity @s[tag=block] run function meteor_miners:object/cube/update_structure/blocky_cube