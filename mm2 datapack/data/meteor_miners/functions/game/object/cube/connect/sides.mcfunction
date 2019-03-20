tag @s remove connecting
scoreboard players operation @s CubeIdTemp = *Temp CubeId
scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connecting] run function meteor_miners:game/object/cube/connect/side
scoreboard players operation *Temp CubeId = @s CubeIdTemp