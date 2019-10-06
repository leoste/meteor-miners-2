function meteor_miners:object/block/on_create

scoreboard players set @s BlockType 6
scoreboard players set @s BlockPurpose 2
scoreboard players set @s BlockData 0

scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp1 CubeId = *Counter CubeId

scoreboard players operation @s CubeId = *Temp1 CubeId

scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockPurpose = @s BlockPurpose

function meteor_miners:object/cube/create/marked_core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/corner/on_create/core