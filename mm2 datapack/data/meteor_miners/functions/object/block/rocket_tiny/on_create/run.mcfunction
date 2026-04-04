function meteor_miners:object/block/on_create

scoreboard players set @s BlockType 12
scoreboard players set @s BlockPurpose 4
scoreboard players set @s BlockHealth 150

scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp1 CubeId = *Counter CubeId

function meteor_miners:object/block/core_on_create_before

scoreboard players operation @s CubeId = *Temp1 CubeId

function meteor_miners:object/cube/create/marked_core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/rocket_tiny/on_create/core

function meteor_miners:object/block/block_on_create_after