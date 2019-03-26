# two and only two cubes should be previously prepped with connect_from and connect_to respectively before this function can be called.
# this function will scan through these two prepped cubes' structures to determine which parts of them can be merged and merge them.

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connect_to] run function meteor_miners:object/cube/update_connection_northsouth/prepare_to
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connect_from] run function meteor_miners:object/cube/update_connection_northsouth/prepare_from
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=potential_to] run function meteor_miners:object/cube/update_connection_northsouth/compare_side
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connect_to] run function meteor_miners:object/cube/update_connection_northsouth/finishing_cube

tag @e remove connect_to
tag @e remove connect_from
tag @e remove potential_to
tag @e remove potential_From