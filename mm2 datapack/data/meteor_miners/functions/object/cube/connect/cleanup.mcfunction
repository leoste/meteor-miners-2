execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp3 CubeCoreId run function meteor_miners:object/cube/update_coreid/core
tag @e remove connect_to
tag @e remove connect_from
tag @e remove potential_to
tag @e remove potential_from