execute as @e[type=minecraft:area_effect_cloud,name=cube,tag=core] if score @s BlockId = *Temp BlockId run function meteor_miners:object/block/disconnect/core

function meteor_miners:player/tools/block/lock/add

# player feedback
function meteor_miners:text/actionbar/tools/block/disconnect