tag @e[type=minecraft:area_effect_cloud,name=cube,tag=!core] add updatingcore
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=core] at @s run function meteor_miners:object/cube/update_coreid/core
tag @e remove updatingcore