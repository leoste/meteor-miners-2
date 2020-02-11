tag @s remove structuring
tag @s add structured
scoreboard players operation @s CubeIdTemp = *Temp CubeId
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=structuring] run function meteor_miners:object/cube/update_structure/compare_side
scoreboard players operation *Temp CubeId = @s CubeIdTemp

# do block-specific stuff such as updating booster position
execute if score @s BlockPurpose matches 3 run function meteor_miners:object/cube/update_structure/cube_block/cabin
# this is mainly noises and particles
execute if score @s BlockPurpose matches 4 run function meteor_miners:object/cube/update_structure/cube_block/rocket
# this is firing particles i think yeah
execute if score @s BlockPurpose matches 5 run function meteor_miners:object/cube/update_structure/cube_block/weapon

execute if entity @s[tag=block] run function meteor_miners:object/cube/update_structure/blocky_cube