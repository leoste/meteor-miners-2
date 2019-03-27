execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connect_to] run function meteor_miners:object/cube/update_connection/finishing_cube
tag @e remove connect_to
tag @e remove connect_from
tag @e remove potential_to
tag @e remove potential_From