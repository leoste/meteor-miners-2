function meteor_miners:object/block/on_create

scoreboard players set @s BlockType 6
scoreboard players set @s BlockPurpose 2
scoreboard players set @s BlockHealth 50

scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp1 CubeId = *Counter CubeId

scoreboard players operation @s CubeId = *Temp1 CubeId

function meteor_miners:object/block/core_on_create_before

function meteor_miners:object/cube/create/marked_core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/corner/on_create/core

function meteor_miners:object/block/block_on_create_after