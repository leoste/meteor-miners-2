scoreboard players set @s BlockType 0

scoreboard players operation *Temp1 CubeId = *Counter CubeId
function meteor_miners:object/cube/create/core
scoreboard players operation *Temp2 CubeId = *Counter CubeId
function meteor_miners:object/cube/create/cube
scoreboard players operation *Temp3 CubeId = *Counter CubeId
function meteor_miners:object/cube/create/cube
scoreboard players operation *Temp4 CubeId = *Counter CubeId
function meteor_miners:object/cube/create/cube

execute as @e[type=minecraft:area_effect_cloud,name=cube] run function meteor_miners:object/block/medium/on_create/compare_cube
function meteor_miners:object/cube/update_coreid/run

function meteor_miners:object/block/on_create
