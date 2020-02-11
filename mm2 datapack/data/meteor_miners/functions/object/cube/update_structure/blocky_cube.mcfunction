# do block-specific stuff such as updating booster position
execute if score @s BlockPurpose matches 3 run function meteor_miners:object/cube/update_structure/cube_block/cabin
# this is mainly noises and particles
execute if score @s BlockPurpose matches 4 run function meteor_miners:object/cube/update_structure/cube_block/rocket
# this is firing particles i think yeah
execute if score @s BlockPurpose matches 5 run function meteor_miners:object/cube/update_structure/cube_block/weapon

function meteor_miners:object/block/update_structure/cube