scoreboard players operation *Temp CubeId = @s CubeId
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=!core] if score @s CubeCoreId = *Temp CubeId run tag @s add structuring
execute at @s run function meteor_miners:object/cube/update_structure/cube