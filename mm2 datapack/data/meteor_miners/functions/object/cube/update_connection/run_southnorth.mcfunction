# two and only two cubes should be previously prepped with connect_from and connect_to respectively before this function can be called.
# this function will scan through these two prepped cubes' structures to determine which parts of them can be merged and merge them.

function meteor_miners:object/cube/update_connection/z/prepare
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=potential_to] run function meteor_miners:object/cube/update_connection/southnorth/compare_side
function meteor_miners:object/cube/update_connection/cleanup