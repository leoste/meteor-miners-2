function meteor_miners:object/block/on_create

scoreboard players set @s BlockType 2
scoreboard players set @s BlockPurpose 2
scoreboard players set @s BlockData 0

scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp1 CubeId = *Counter CubeId
scoreboard players operation *Temp2 CubeId = *Counter CubeId
scoreboard players operation *Temp3 CubeId = *Counter CubeId
scoreboard players operation *Temp4 CubeId = *Counter CubeId
scoreboard players add *Temp2 CubeId 1
scoreboard players add *Temp3 CubeId 2
scoreboard players add *Temp4 CubeId 3

scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockPurpose = @s BlockPurpose

scoreboard players operation @s CubeId = *Temp4 CubeId

function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/medium/on_create/cube1
function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/medium/on_create/cube2
function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/medium/on_create/cube3
function meteor_miners:object/cube/create/marked_core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/medium/on_create/core