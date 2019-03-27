# two and only two cubes should be previously prepped with connect_from and connect_to respectively before this function can be called.
# this function will scan through these two prepped cubes' structures to determine which parts of them can be merged and merge them.

execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connect_to] run function meteor_miners:object/cube/connect/prepare_to
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=connect_from] run function meteor_miners:object/cube/connect/northsouth/prepare_from
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=potential_to] run function meteor_miners:object/cube/connect/compare_side
function meteor_miners:object/cube/connect/cleanup