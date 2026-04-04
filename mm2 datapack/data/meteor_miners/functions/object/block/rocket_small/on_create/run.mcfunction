function meteor_miners:object/block/on_create

scoreboard players set @s BlockType 11
scoreboard players set @s BlockPurpose 4
scoreboard players set @s BlockHealth 350

scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp1 CubeId = *Counter CubeId
scoreboard players operation *Temp2 CubeId = *Counter CubeId
scoreboard players add *Temp2 CubeId 1

function meteor_miners:object/block/core_on_create_before

scoreboard players operation @s CubeId = *Temp2 CubeId

function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/rocket_small/on_create/cube1
function meteor_miners:object/cube/create/marked_core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/rocket_small/on_create/core

function meteor_miners:object/block/block_on_create_after