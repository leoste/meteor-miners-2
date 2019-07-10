execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s BlockId = *Temp BlockId run function meteor_miners:player/tools/grab/cube_connected

# take CubeCoreId and force that cube to recalculate
# reset own CubeCoreId to right one, maybe just recalculate on core
execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=core] run function meteor_miners:player/tools/grab/core_disconnected

function meteor_miners:player/tools/block/lock/add