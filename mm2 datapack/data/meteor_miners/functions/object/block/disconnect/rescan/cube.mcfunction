tag @s remove disconnecting

scoreboard players operation *Temp CubeId = @s CubeId

execute as @e[type=minecraft:area_effect_cloud,tag=cube,tag=disconnecting] run function meteor_miners:object/block/disconnect/rescan/try_tag