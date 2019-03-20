scoreboard players set @s BlockType 0

scoreboard players operation *Temp1 CubeId = *Counter CubeId
function meteor_miners:game/object/cube/create
scoreboard players operation *Temp2 CubeId = *Counter CubeId
function meteor_miners:game/object/cube/create
scoreboard players operation *Temp3 CubeId = *Counter CubeId
function meteor_miners:game/object/cube/create
scoreboard players operation *Temp4 CubeId = *Counter CubeId
function meteor_miners:game/object/cube/create

execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp1 CubeId run function meteor_miners:game/object/block/medium/create/cube1
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp2 CubeId run function meteor_miners:game/object/block/medium/create/cube2
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp3 CubeId run function meteor_miners:game/object/block/medium/create/cube3
execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp4 CubeId run function meteor_miners:game/object/block/medium/create/cube4

function meteor_miners:game/object/block/on_create
