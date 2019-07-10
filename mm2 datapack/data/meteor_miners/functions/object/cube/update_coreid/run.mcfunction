tag @e[type=minecraft:area_effect_cloud,name=cube] add updatingcore
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=core] if score @s CubeCoreId = @s CubeId at @s run function meteor_miners:object/cube/update_coreid/core
tag @e remove updatingcore