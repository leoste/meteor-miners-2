# 6 blocks or 384 1/64-nths
scoreboard players set *Temp FindDistance 384
scoreboard players set *Temp FindCubeId -1
scoreboard players set *Temp FindCubeSide -1
scoreboard players set *Temp CubeId -1
execute at @s anchored eyes rotated as @s run function meteor_miners:player/cubefinder/recurse
# execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp FindCubeId at @s run particle minecraft:campfire_cosy_smoke ^ ^ ^ 0 0 0 0.1 20