function meteor_miners:object/block/on_create

scoreboard players set @s BlockType 8
scoreboard players set @s BlockPurpose 1
scoreboard players set @s BlockHealth 600

scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp1 CubeId = *Counter CubeId
scoreboard players operation *Temp2 CubeId = *Counter CubeId
scoreboard players add *Temp2 CubeId 1

# because of particular things override core_on_create_before lol
#function meteor_miners:object/block/core_on_create_before
scoreboard players set @s BlockData 0
scoreboard players operation @s BlockStyle = *Temp BlockStyle
scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockPurpose = @s BlockPurpose

scoreboard players operation @s CubeId = *Temp2 CubeId

function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/core/on_create/cube1
function meteor_miners:object/cube/create/marked_core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/core/on_create/core

function meteor_miners:object/block/block_on_create_after