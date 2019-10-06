function meteor_miners:object/block/on_create

scoreboard players set @s BlockType 9
scoreboard players set @s BlockPurpose 3
scoreboard players set @s BlockData 0

scoreboard players operation *Temp BlockId = @s BlockId
scoreboard players operation *Temp1 CubeId = *Counter CubeId
scoreboard players operation *Temp2 CubeId = *Counter CubeId
scoreboard players operation *Temp3 CubeId = *Counter CubeId
scoreboard players operation *Temp4 CubeId = *Counter CubeId
scoreboard players operation *Temp5 CubeId = *Counter CubeId
scoreboard players operation *Temp6 CubeId = *Counter CubeId
scoreboard players operation *Temp7 CubeId = *Counter CubeId
scoreboard players operation *Temp8 CubeId = *Counter CubeId
scoreboard players add *Temp2 CubeId 1
scoreboard players add *Temp3 CubeId 2
scoreboard players add *Temp4 CubeId 3
scoreboard players add *Temp5 CubeId 4
scoreboard players add *Temp6 CubeId 5
scoreboard players add *Temp7 CubeId 6
scoreboard players add *Temp8 CubeId 7

scoreboard players operation *Temp BlockType = @s BlockType
scoreboard players operation *Temp BlockPurpose = @s BlockPurpose

scoreboard players operation @s CubeId = *Temp8 CubeId

function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/cabin/on_create/cube1
function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/cabin/on_create/cube2
function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/cabin/on_create/cube3
function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/cabin/on_create/cube4
function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/cabin/on_create/cube5
function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/cabin/on_create/cube6
function meteor_miners:object/cube/create/marked_cube
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/cabin/on_create/cube7
function meteor_miners:object/cube/create/marked_core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=marked] run function meteor_miners:object/block/cabin/on_create/core